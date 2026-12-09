# frozen_string_literal: true

require "rails_helper"

# Fuime: this handler writes to business ledgers from an external webhook, so
# idempotency and reversal handling are correctness-critical.
# See docs/fuime/archive/PRODUCTION_READINESS.md §1.4.
RSpec.describe Fuime::PaymentWebhookHandler do
  # A plan that actually charges. The factory defaults to FeeWaived (0%), and
  # these examples are about how a fee is posted — on a fee-waived venture the
  # correct behaviour is to post no fee at all, which is asserted separately below.
  let(:event) { create(:event, plan_type: Event::Plan::Standard) }

  def stripe_event(type, object)
    Stripe::Event.construct_from(type:, data: { object: })
  end

  def payment_intent(id: "pi_test_1", amount: 10_000, event_id: event.id)
    {
      id:,
      object: "payment_intent",
      amount_received: amount,
      created: Time.current.to_i,
      description: "Print order",
      metadata: { "fuime_event_id" => event_id.to_s },
    }
  end

  def checkout_session(intent_id: "pi_test_1", amount: 10_000, event_id: event.id,
                       payment_status: "paid", mode: "payment", id: "cs_test_1")
    {
      id:,
      object: "checkout.session",
      amount_total: amount,
      payment_intent: intent_id,
      payment_status:,
      status: "complete",
      mode:,
      created: Time.current.to_i,
      metadata: { "fuime_event_id" => event_id.to_s, "fuime_fee_cents" => fee_on(amount).to_s },
    }
  end

  def handle(type, object)
    described_class.new(event: stripe_event(type, object)).handle
  end

  def ledger_lines
    CanonicalPendingEventMapping
      .where(event_id: event.id)
      .map(&:canonical_pending_transaction)
  end

  # The business's net after Fuime's cut — what the teen actually keeps.
  def net_cents
    ledger_lines.sum(&:amount_cents)
  end

  # Fuime: derived from the configured rate, never restated as a literal.
  #
  # These examples are about the SHAPE of the posting — gross and fee as separate
  # lines, one fee per payment, a proportional rebate that never exceeds what was
  # charged. None of that depends on the number, and hardcoding it meant a pricing
  # decision surfaced as eight failing tests that looked like a regression.
  # Delegates to the model so the minimum-fee floor is included. Re-deriving it
  # here as `rate * cents` would drift the moment the floor bites.
  def fee_on(cents) = event.fuime_fee_cents_on(cents)

  def fee_lines
    ledger_lines.select { |l| l.memo.to_s.match?(/platform fee/i) }
  end

  describe "recording a payment" do
    it "posts the gross payment and Fuime's fee as separate lines" do
      handle("payment_intent.succeeded", payment_intent)

      expect(ledger_lines.size).to eq(2)
      expect(ledger_lines.map(&:amount_cents)).to contain_exactly(10_000, -fee_on(10_000))
      # The business keeps the gross less Fuime's cut, whatever that rate is.
      expect(net_cents).to eq(10_000 - fee_on(10_000))
    end

    # Regression: the fallback used to compute the fee from the HEADLINE rate
    # constant, which ignored the venture's plan entirely — so a venture whose
    # whole promise is 0% was charged anyway whenever a payment arrived without
    # fee metadata. Same bug PaymentLinkService's header describes, in the other
    # half of the flow.
    it "charges no fee to a fee-waived venture, even with no fee metadata" do
      waived = create(:event, plan_type: Event::Plan::FeeWaived)
      handle("payment_intent.succeeded", payment_intent(event_id: waived.id))

      lines = CanonicalPendingEventMapping.where(event_id: waived.id)
                                          .map(&:canonical_pending_transaction)

      expect(lines.size).to eq(1)
      expect(lines.map(&:amount_cents)).to contain_exactly(10_000)
    end

    # Regression: this asserted the HEADLINE rate constant, which is prose for the
    # FAQ and knows nothing about the venture's plan. A Free-plan venture (7%) was
    # charged $1.75 on a $25 sale and shown a line reading "Fuime platform fee
    # (5%)" — right money, wrong label, and the label is what a teenager checks
    # their maths against. Asserted against the venture's own rate now, so the
    # label cannot drift from the money again.
    it "labels the fee with the rate the venture was actually charged" do
      handle("payment_intent.succeeded", payment_intent)

      expect(fee_lines.size).to eq(1)
      expect(fee_lines.first.memo).to eq(
        "Fuime platform fee (#{ActionController::Base.helpers.number_to_percentage(event.revenue_fee * 100, precision: 1)})"
      )
      expect(fee_lines.first.fronted).to be false
    end

    # The floor is not a rate, so it must not be printed as one. On a $5 sale at
    # 5% the fee is 50c, an effective 10% — a number that appears on no pricing
    # page and would read as a mistake or a rip-off.
    it "names the minimum rather than an effective rate when the floor applies", :merchant_of_record do
      small = create(:event, plan_type: Event::Plan::Standard)
      handle("payment_intent.succeeded", payment_intent(event_id: small.id, amount: 500))

      lines = CanonicalPendingEventMapping.where(event_id: small.id)
                                          .map(&:canonical_pending_transaction)
      fee = lines.find { |l| l.amount_cents.negative? }

      expect(fee.amount_cents).to eq(-Event::Plan::MINIMUM_FEE_CENTS)
      expect(fee.memo).to eq("Fuime platform fee ($0.50 minimum)")
    end

    # Fronting means advancing spendable credit against unsettled money. Fuime
    # has no reserves to back that.
    it "does not mark the transaction as fronted" do
      handle("payment_intent.succeeded", payment_intent)

      expect(ledger_lines.first.fronted).to be false
    end

    it "ignores payments with no business in metadata" do
      handle("payment_intent.succeeded", payment_intent(event_id: "").merge(metadata: {}))

      expect(ledger_lines).to be_empty
    end

    it "ignores payments referencing an unknown business" do
      handle("payment_intent.succeeded", payment_intent(event_id: 0))

      expect(ledger_lines).to be_empty
    end

    it "ignores non-positive amounts" do
      handle("payment_intent.succeeded", payment_intent(amount: 0))

      expect(ledger_lines).to be_empty
    end
  end

  describe "idempotency" do
    it "does not double-post when Stripe retries the same event" do
      3.times { handle("payment_intent.succeeded", payment_intent) }

      # One payment line + one fee line, however many times Stripe retries.
      expect(ledger_lines.size).to eq(2)
      expect(fee_lines.size).to eq(1)
      expect(net_cents).to eq(10_000 - fee_on(10_000))
    end

    # A Checkout payment emits BOTH events with different object ids. The
    # ledger key is the PaymentIntent id either way, so either event is
    # enough and both together stay one sale.
    it "does not double-post when checkout.session.completed follows the intent" do
      handle("payment_intent.succeeded", payment_intent)
      handle("checkout.session.completed", checkout_session)

      expect(ledger_lines.size).to eq(2)
      expect(net_cents).to eq(10_000 - fee_on(10_000))
    end
  end

  describe "checkout.session.completed" do
    it "posts the sale from the session alone, keyed on the PaymentIntent" do
      handle("checkout.session.completed", checkout_session)

      expect(ledger_lines.size).to eq(2)
      expect(ledger_lines.map(&:amount_cents)).to contain_exactly(10_000, -fee_on(10_000))
      expect(Fuime::VentureLedger.find_row(Fuime::VentureLedger.payment_key("pi_test_1"))).to be_present
      expect(Fuime::VentureLedger.find_row(Fuime::VentureLedger.payment_key("cs_test_1"))).to be_nil
    end

    it "still posts once when the session event arrives before the intent" do
      handle("checkout.session.completed", checkout_session)
      handle("payment_intent.succeeded", payment_intent)

      expect(ledger_lines.size).to eq(2)
      expect(net_cents).to eq(10_000 - fee_on(10_000))
    end

    it "posts from an expanded payment_intent object" do
      handle("checkout.session.completed", checkout_session.merge(
                                             payment_intent: { id: "pi_test_1", object: "payment_intent", amount: 10_000 }
                                           ))

      expect(Fuime::VentureLedger.find_row(Fuime::VentureLedger.payment_key("pi_test_1"))).to be_present
    end

    it "ignores an unpaid session (async methods are not sales yet)" do
      handle("checkout.session.completed", checkout_session(payment_status: "unpaid"))

      expect(ledger_lines).to be_empty
    end

    it "ignores a family-plan Billing session" do
      handle("checkout.session.completed", checkout_session(mode: "subscription"))

      expect(ledger_lines).to be_empty
    end

    it "posts checkout.session.async_payment_succeeded" do
      handle("checkout.session.async_payment_succeeded", checkout_session(payment_status: "paid"))

      expect(ledger_lines.size).to eq(2)
      expect(net_cents).to eq(10_000 - fee_on(10_000))
    end

    it "ignores a completed session with no payment_intent" do
      handle("checkout.session.completed", checkout_session.merge(payment_intent: nil))

      expect(ledger_lines).to be_empty
    end

    # Regression: falling back to Hash#to_s keyed the sale as
    # `fuime_{:id=>"pi_…"}` and the later payment_intent.succeeded posted again.
    it "does not invent a ledger key from an expanded object that has no id" do
      handle("checkout.session.completed", checkout_session.merge(
                                             payment_intent: { object: "payment_intent", amount: 10_000 }
                                           ))

      expect(ledger_lines).to be_empty
      expect(RawPendingDonationTransaction.where("donation_transaction_id LIKE ?", "fuime_{%")).to be_empty
    end
  end

  # ── Two deliveries of one sale, arriving together ─────────────────────────
  #
  # Stripe fires `checkout.session.completed` and `payment_intent.succeeded` for
  # the same card payment, milliseconds apart, and both are deliberately keyed to
  # the PaymentIntent so the second is a no-op. That "no-op" was a `find_row`
  # check standing outside the transaction that inserts, on a column with no
  # index — a read-then-write with nothing underneath it. Production Puma serves
  # the two deliveries on different threads, so both could find nothing and both
  # insert: one $100 sale on a teenager's ledger twice, the fee twice, and the
  # Friday run paying for a sale that happened once.
  #
  # Real threads are not the way to pin this: the race is in the database, and
  # asserting it through Rails' connection pool would buy flakiness rather than
  # confidence. Instead the check is made to miss — exactly what it does when it
  # loses the race — so the assertion is about what the DATABASE guarantees.
  describe "when the same sale is delivered twice at once" do
    it "posts one gross line and one fee line, not two of each" do
      handle("payment_intent.succeeded", payment_intent)

      # The loser's view of the world: the row is not there yet.
      allow(Fuime::VentureLedger).to receive(:find_row).and_wrap_original do |original, key|
        key.to_s.start_with?("fuime_pi_", "fuime_fee_pi_") ? nil : original.call(key)
      end

      expect { handle("checkout.session.completed", checkout_session) }
        .not_to(change { ledger_lines.size })

      expect(net_cents).to eq(10_000 - fee_on(10_000))
    end

    it "does not raise, so Stripe still gets its 200 and stops retrying" do
      handle("payment_intent.succeeded", payment_intent)

      allow(Fuime::VentureLedger).to receive(:find_row).and_wrap_original do |original, key|
        key.to_s.start_with?("fuime_pi_") ? nil : original.call(key)
      end

      expect { handle("payment_intent.succeeded", payment_intent) }.not_to raise_error
    end

    # The guarantee itself, stated against the database rather than the handler,
    # because this is the thing the handler is now allowed to rely on.
    it "refuses a duplicate Fuime ledger key at the database level" do
      handle("payment_intent.succeeded", payment_intent)

      expect {
        RawPendingDonationTransaction.create!(
          donation_transaction_id: Fuime::VentureLedger.payment_key("pi_test_1"),
          amount_cents: 10_000,
          date_posted: Date.current
        )
      }.to raise_error(ActiveRecord::RecordNotUnique)
    end
  end

  describe "refunds" do
    before { handle("payment_intent.succeeded", payment_intent) }

    def charge(amount_refunded:, id: "ch_test_1")
      {
        id:,
        object: "charge",
        payment_intent: "pi_test_1",
        amount_refunded:,
        created: Time.current.to_i,
      }
    end

    # A fully refunded payment must leave the business exactly where it started.
    # Fuime keeping its fee on money the teen never got would leave them net
    # NEGATIVE on a refund.
    it "posts a negative line reversing the payment and gives back the fee" do
      handle("charge.refunded", charge(amount_refunded: 10_000))

      expect(net_cents).to eq(0)
      expect(ledger_lines.map(&:memo)).to include(/fee refunded/i)
    end

    it "handles a partial refund, rebating the fee in proportion" do
      handle("charge.refunded", charge(amount_refunded: 4_000))

      # $40 of $100 refunded → 40% of the fee returned, whatever the rate is.
      # Spelled as the four postings rather than as a total, so a wrong number
      # says which leg is wrong: gross, fee, reversal, rebate.
      expect(net_cents).to eq(10_000 - fee_on(10_000) - 4_000 + fee_on(4_000))
    end

    it "is idempotent on retries of the same refund" do
      3.times { handle("charge.refunded", charge(amount_refunded: 10_000)) }

      expect(net_cents).to eq(0)
    end

    # Stripe emits a fresh charge.refunded per increment, each carrying the
    # CUMULATIVE amount_refunded — so reversals must not stack.
    it "never reverses more than the original payment across increments" do
      handle("charge.refunded", charge(amount_refunded: 4_000))
      handle("charge.refunded", charge(amount_refunded: 10_000))

      expect(net_cents).to eq(0)
    end

    it "never rebates more fee than it charged across increments" do
      handle("charge.refunded", charge(amount_refunded: 4_000))
      handle("charge.refunded", charge(amount_refunded: 10_000))

      rebated = ledger_lines.select { |l| l.memo.to_s.match?(/fee refunded/i) }.sum(&:amount_cents)
      expect(rebated).to eq(fee_on(10_000))
    end

    # ── The bug the two examples above could not see ──────────────────────────
    #
    # Both of them end on a FULL refund, and a full refund is saved by the
    # outstanding cap no matter how the arithmetic is done. The error only shows
    # when the increments stop short of the whole sale.
    #
    # `amount_refunded` is Stripe's running total, not the size of this refund.
    # Booking it whole meant the second $30 arrived as 70, was capped only by
    # what was left, and posted -$60 on top of the first -$40: $100 taken off a
    # teenager's earnings for $70 actually refunded, and the ledger silently
    # reconciling because the residual absorbs it.
    it "books only what each increment adds, not Stripe's running total" do
      handle("charge.refunded", charge(amount_refunded: 4_000))
      handle("charge.refunded", charge(amount_refunded: 7_000))

      reversed = ledger_lines.select { |l| l.memo.to_s.match?(/refunded payment/i) }.sum(&:amount_cents)
      expect(reversed).to eq(-7_000)
      expect(net_cents).to eq(10_000 - fee_on(10_000) - 7_000 + fee_on(7_000))
    end

    # The same correction must not start netting a chargeback against an earlier
    # refund: a dispute amount is its own number, not a cumulative one. $40
    # refunded and then a $60 chargeback is $100 of exposure, which is also
    # exactly what the outstanding cap allows — no more.
    it "does not net a chargeback against an earlier refund" do
      handle("charge.refunded", charge(amount_refunded: 4_000))
      handle("charge.dispute.created", {
               id: "dp_test_1",
               object: "dispute",
               payment_intent: "pi_test_1",
               amount: 6_000,
               created: Time.current.to_i,
             })

      disputed = ledger_lines.select { |l| l.memo.to_s.match?(/chargeback/i) }.sum(&:amount_cents)
      expect(disputed).to eq(-6_000)
      expect(net_cents).to eq(0)
    end

    it "ignores a refund for a payment it never recorded" do
      expect {
        handle("charge.refunded", charge(amount_refunded: 5_000, id: "ch_other").merge(payment_intent: "pi_unknown"))
      }.not_to(change { ledger_lines.size })
    end
  end

  describe "disputes" do
    before { handle("payment_intent.succeeded", payment_intent) }

    it "posts a chargeback reversal" do
      handle("charge.dispute.created", {
               id: "dp_test_1",
               object: "dispute",
               payment_intent: "pi_test_1",
               amount: 10_000,
               created: Time.current.to_i,
             })

      # A chargeback must not leave the teen paying Fuime a fee on money that
      # was taken back from them.
      expect(net_cents).to eq(0)
      expect(ledger_lines.map(&:memo)).to include(/chargeback/i)
      expect(ledger_lines.map(&:memo)).to include(/fee refunded/i)
    end
  end

  it "ignores unrelated event types" do
    expect { handle("customer.created", { id: "cus_1", object: "customer" }) }
      .not_to(change { ledger_lines.size })
  end

  # The Dashboard checkbox list. Dropping checkout.session.completed from this
  # constant is how the first-sale gap comes back — the runbook registers
  # exactly these names.
  it "documents the events the platform endpoint must register" do
    expect(described_class::HANDLED_TYPES).to include(
      "payment_intent.succeeded",
      "checkout.session.completed",
      "checkout.session.async_payment_succeeded",
      "charge.refunded",
      "charge.dispute.created"
    )
  end
end
