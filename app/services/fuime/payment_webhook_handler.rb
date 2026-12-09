# frozen_string_literal: true

# Fuime: money-in on the PLATFORM Stripe account.
#
# Under merchant-of-record (production, `FEATURE_MERCHANT_OF_RECORD=true`) this
# is the PRIMARY money-in path: the customer paid Fuime, and the ledger line is
# how a teenager sees the sale. Under Connect, sibling Fuime::ConnectPaymentRecorder
# records direct charges that arrive on `/fuime/webhooks/stripe/connect`. With
# both flags off this class is the test-mode pooled simulator (see #simulator_mode?).
#
# The paying venture is identified by `fuime_event_id` in Checkout / PaymentIntent
# metadata (stamped by Fuime::PaymentLinkService on both objects).
#
# This handler feeds those payments into HCB's EXISTING ledger
# pipeline rather than reimplementing any of it (CLAUDE.md Rule 3):
#
#   RawPendingDonationTransaction   <- narrowest legitimate "money in" source
#     -> CanonicalPendingTransaction (creates HcbCode + ledger item on commit)
#       -> CanonicalPendingEventMapping (assigns it to the business)
#
# Donation is the correct analogue: an outside party sending money into an
# org. We do not touch the pipeline internals — only its public entry points.
#
# Idempotency: keyed on the Stripe object id. Replaying the same webhook does
# not double-post, which Stripe relies on since it retries on any non-2xx.
module Fuime
  class PaymentWebhookHandler
    class MissingEventError < StandardError; end
    # Raised only to carry a stack trace into error reporting — never to callers.
    # See #simulator_mode?.
    class LivePooledPaymentRefused < StandardError; end

    # Events this class will post (or reverse) a ledger line for.
    #
    # Register ALL of these on the platform webhook endpoint
    # (`/fuime/webhooks/stripe`). A Checkout Dashboard default that only ticks
    # `checkout.session.completed` used to silently drop every first sale: we
    # ignored that event to avoid double-posting, and if `payment_intent.succeeded`
    # was not registered nothing ever landed. Either success event is now
    # sufficient; both together are a no-op. See docs/fuime/archive/MOR_WEBHOOK_PASS.md.
    HANDLED_TYPES = %w[
      payment_intent.succeeded
      checkout.session.completed
      checkout.session.async_payment_succeeded
      charge.refunded
      charge.dispute.created
      charge.dispute.updated
      charge.dispute.closed
      invoice.paid
    ].freeze

    def initialize(event:)
      @stripe_event = event
    end

    def handle
      return nil unless simulator_mode?

      case @stripe_event.type
      # A Checkout payment fires BOTH checkout.session.completed and
      # payment_intent.succeeded, with different object ids. Keying idempotency
      # on the object that arrived therefore posted the same payment twice
      # (session id vs intent id). We still post from either event — a Dashboard
      # that only forwards Checkout events is a real production config — but the
      # ledger key is always the PaymentIntent id, so the second delivery is a
      # no-op.
      when "payment_intent.succeeded"
        record_payment(
          object: @stripe_event.data.object,
          amount_cents: @stripe_event.data.object.amount_received
        )
      when "checkout.session.completed", "checkout.session.async_payment_succeeded"
        record_checkout_session(@stripe_event.data.object)
      # The failure half of the lifecycle. Without these, a refunded or disputed
      # payment stays on a teen's ledger as income and inflates the tax number
      # Fuime shows their family.
      # Every payment of an operator's SUBSCRIPTION — the first one and every
      # renewal after it. See #record_subscription_invoice for why this is the
      # entry point rather than the Checkout Session or the PaymentIntent.
      when "invoice.paid"
        record_subscription_invoice(@stripe_event.data.object)
      when "charge.refunded"
        record_reversal(
          object: @stripe_event.data.object,
          amount_cents: @stripe_event.data.object.amount_refunded,
          kind: :refund
        )
      # A chargeback's whole life. `created` is not the only event that can move
      # money — see #debit_for_dispute — and until `closed` was handled a dispute
      # Fuime WON left the operator debited forever (Fuime::DisputeRecorder).
      when "charge.dispute.created", "charge.dispute.updated", "charge.dispute.closed"
        dispute = @stripe_event.data.object
        reversal = debit_for_dispute(dispute)
        record_dispute_case(dispute)
        reversal
      else
        Rails.logger.info("[Fuime] Ignoring webhook event: #{@stripe_event.type}")
        nil
      end
    end

    private

    # Fuime: this handler is a TEST-MODE SIMULATOR and nothing else.
    #
    # Everything below records a payment that landed in Fuime's OWN platform
    # balance and then credits a venture's ledger for it — which is precisely the
    # pooled-account model CLAUDE.md L1 retires. In production that is unlicensed
    # money transmission (18 U.S.C. § 1960, criminal) and aggregation outside
    # Connect, which also breaches Stripe's ToS. The production path is
    # Fuime::ConnectPaymentRecorder: direct charges on the guardian-owned account,
    # where Fuime takes an application fee and never touches the funds.
    #
    # The code is kept rather than deleted because it is the only end-to-end
    # exercise of the ledger pipeline that does not require a connected account,
    # which makes it genuinely useful in development. Keeping it *safe* means it
    # must be structurally impossible to run against real money — hence this
    # guard, rather than a comment asking future readers not to.
    #
    # Keyed on the EVENT's `livemode`, not on StripeService.mode. The event is the
    # authoritative statement about the money that actually moved; a
    # misconfiguration that pointed live webhooks at this endpoint while the app
    # believed it was in test mode is exactly the scenario worth failing closed on,
    # and consulting our own config would agree with the misconfiguration.
    def simulator_mode?
      # Fuime: under merchant-of-record this class is no longer a simulator — it
      # is the PRIMARY money-in path, and live events are exactly what it is for.
      #
      # The refusal below exists because money arriving in Fuime's platform balance
      # used to mean Fuime was holding a stranger's funds. Once Fuime is the legal
      # seller, the identical event means Fuime received its own revenue from its
      # own sale. Same balance, same webhook, different legal object — which is why
      # the gate is the flag rather than anything observable in the payload.
      #
      # FEATURE_MERCHANT_OF_RECORD cannot be set without the boot guard's counsel
      # memo (config/initializers/fuime_safety_check.rb check 6), so this cannot be
      # the thing that quietly re-enables pooled custody.
      return true if ::Fuime::Features.merchant_of_record?

      return true unless @stripe_event.respond_to?(:livemode)
      return true unless @stripe_event.livemode

      # Loud, because a live event reaching here means real customer money is
      # sitting in Fuime's platform balance and something upstream is badly
      # misconfigured. Refusing to write the ledger line does not un-take the
      # money — it stops Fuime from also representing itself as its custodian.
      Rails.error.report(
        LivePooledPaymentRefused.new(
          "Refused to record live-mode event #{@stripe_event.id} (#{@stripe_event.type}) through the " \
          "pooled-account simulator. Pooled custody is money transmission (CLAUDE.md L1); live payments " \
          "must arrive on the Connect endpoint as direct charges."
        ),
        handled: true,
        context: { stripe_event_id: @stripe_event.id, stripe_event_type: @stripe_event.type }
      )

      false
    end

    # Checkout Session → the same posting as payment_intent.succeeded.
    #
    # A session's own id must never be the ledger key: Stripe also fires
    # payment_intent.succeeded for the same card payment, and those ids differ.
    # We lift the PaymentIntent id (string or expanded object) and the amount
    # the customer actually paid (`amount_total`, not `amount_received` — a
    # session does not have the latter, and treating a missing field as 0
    # silently dropped the sale).
    #
    # Unpaid / subscription / setup sessions are not sales. Family-plan Billing
    # Checkout is `mode: subscription` and is mirrored by
    # Fuime::SubscriptionWebhookHandler from `customer.subscription.*`.
    def record_checkout_session(session)
      unless checkout_session_payable?(session)
        Rails.logger.info(
          "[Fuime] Ignoring #{@stripe_event.type} for #{session.id} " \
          "(mode=#{session.try(:mode).inspect} payment_status=#{session.try(:payment_status).inspect})"
        )
        return nil
      end

      intent_id = checkout_payment_intent_id(session)
      if intent_id.blank?
        Rails.logger.warn(
          "[Fuime] #{@stripe_event.type} #{session.id} has no payment_intent; cannot post"
        )
        return nil
      end

      amount_cents = session.try(:amount_total)
      record_payment(
        object: payment_view_from_checkout(session, intent_id:, amount_cents:),
        amount_cents:
      )
    end

    def checkout_session_payable?(session)
      mode = session.try(:mode).to_s
      return false if ["subscription", "setup"].include?(mode)

      return true if @stripe_event.type == "checkout.session.async_payment_succeeded"

      session.try(:payment_status).to_s == "paid"
    end

    def checkout_payment_intent_id(session)
      raw = session.try(:payment_intent)
      return if raw.blank?
      return raw if raw.is_a?(String)

      # Expanded objects arrive as a StripeObject (`.id`) or, after a shallow
      # Hash merge in tests / some payloads, as a Hash. Never `to_s` the whole
      # value — that produced a ledger key of "{:id=>\"pi_…\"}" and broke
      # idempotency against payment_intent.succeeded.
      id = raw.try(:id)
      id = raw[:id] || raw["id"] if id.blank? && raw.respond_to?(:[])
      id.to_s.presence
    end

    # Thin PI-shaped object so #record_payment and #record_platform_fee key on
    # the intent, not the session, and still read metadata / description / created
    # the way they already do.
    PaymentView = Struct.new(
      :id, :created, :description, :metadata, :amount_received, :buyer_address,
      :buyer_email, :buyer_name, :stripe_customer_id, keyword_init: true
    )

    def payment_view_from_checkout(session, intent_id:, amount_cents:)
      PaymentView.new(
        id: intent_id,
        created: session.created,
        description: session.try(:description),
        metadata: session.metadata,
        amount_received: amount_cents,
        # The whole reason `billing_address_collection: "required"` is set on
        # every MoR checkout. This event is the only one of the two success
        # events that carries it — see Fuime::Sale.record!.
        buyer_address: session.try(:customer_details).try(:address),
        # Arriving on every Checkout session and, until now, dropped on the
        # floor — the same shape as the address was. A founder who cannot
        # contact a customer cannot deliver the thing they sold.
        buyer_email: session.try(:customer_details).try(:email),
        buyer_name: session.try(:customer_details).try(:name),
        stripe_customer_id: stripe_customer_id_from(session)
      )
    end

    # A subscription always produces one; a one-time Checkout may not. Present
    # or absent, it is what a billing-portal session is opened against — so it
    # is the difference between a buyer cancelling a subscription themselves and
    # having to email support.
    def stripe_customer_id_from(object)
      raw = object.try(:customer)
      return raw if raw.is_a?(String)

      raw.try(:id).presence
    end

    def record_payment(object:, amount_cents:)
      metadata = object.metadata
      event_id = metadata && (metadata["fuime_event_id"] || metadata[:fuime_event_id])
      return nil if event_id.blank?
      return nil if amount_cents.to_i <= 0

      event = ::Event.find_by(id: event_id)
      unless event
        Rails.logger.warn("[Fuime] Webhook references unknown event_id=#{event_id}")
        return nil
      end

      # Before the idempotency check below, deliberately.
      #
      # The same sale arrives as two events and only `checkout.session.completed`
      # carries the buyer's address. If this sat after the early return, then
      # every time `payment_intent.succeeded` arrived first the session event
      # would short-circuit as "already recorded" and the address would be lost
      # — on exactly the sales this record exists to count. Recording is
      # idempotent and enriching, so running it on both events is correct.
      customer = record_customer(object:, event:)
      record_jurisdiction(object:, event:, amount_cents:, customer:)

      # Tell the founder's own server, if they asked to be told. Emitted here —
      # beside the jurisdiction record and before the ledger idempotency check —
      # rather than after the ledger write, so the emitter's own idempotency (one
      # delivery row per event id per endpoint) is what prevents duplicates,
      # not the accident of where this line sits. Never raises: see
      # Fuime::WebhookEmitter.
      emit_sale_webhook(object:, event:, amount_cents:)

      # One ledger line per Stripe object, no matter how often Stripe retries.
      transaction_key = ::Fuime::VentureLedger.payment_key(object.id)

      existing = ::Fuime::VentureLedger.find_row(transaction_key)
      if existing
        Rails.logger.info("[Fuime] Webhook #{object.id} already recorded; skipping")
        return existing
      end

      # The check above is the fast path, not the guarantee. Stripe sends
      # `checkout.session.completed` and `payment_intent.succeeded` for the same
      # sale milliseconds apart and both are keyed to the PaymentIntent, so two
      # Puma threads can both find nothing and both insert. The unique index
      # added in 20260912090000 is what actually decides; `already_recorded`
      # turns the loser's violation back into the winner's row.
      already_recorded(transaction_key) do
        # `requires_new`, so this is a real transaction when nothing wraps it and
        # a SAVEPOINT when something does. A constraint violation inside a plain
        # nested block poisons the enclosing transaction instead of rolling back
        # to a point the rescue can recover from — which would turn one duplicate
        # webhook into a failure of whatever else that outer transaction was doing.
        ActiveRecord::Base.transaction(requires_new: true) do
          raw = ::RawPendingDonationTransaction.create!(
            donation_transaction_id: transaction_key,
            amount_cents: amount_cents.to_i,
            date_posted: Time.at(object.created).to_date
          )

          cpt = ::CanonicalPendingTransaction.create!(
            date: raw.date,
            memo: memo_for(object, event),
            amount_cents: raw.amount_cents,
            raw_pending_donation_transaction_id: raw.id,
            # NOT fronted. In HCB, `fronted` means the platform advances the org
            # spendable credit against money that hasn't settled — a balance-sheet
            # decision backed by Hack Club's reserves. Fuime has no reserves, and
            # Stripe settlement is T+2 with refund and chargeback risk after that,
            # so fronting here would let a teen spend money Fuime does not hold.
            fronted: false
          )

          ::CanonicalPendingEventMapping.create!(
            canonical_pending_transaction_id: cpt.id,
            event_id: event.id
          )

          Rails.logger.info(
            "[Fuime] Recorded payment #{object.id} for #{event.name}: " \
            "$#{amount_cents.to_i / 100.0} (cpt=#{cpt.id})"
          )

          record_platform_fee(object:, event:, gross_cents: raw.amount_cents)

          raw
        end
      end
    end

    # An operator's subscription got paid — for the first time, or again.
    #
    # ── Why the invoice, and not the events that already work ────────────────
    #
    # A one-time sale is posted from `payment_intent.succeeded` or
    # `checkout.session.completed`, and neither serves a subscription:
    #
    #   * `checkout.session.completed` is explicitly refused for
    #     `mode: "subscription"` (#checkout_session_payable?), and in any case it
    #     fires once at signup and never again — a renewal twelve months later
    #     has no session.
    #   * `payment_intent.succeeded` does fire for each renewal, but Stripe does
    #     not copy the Subscription's metadata onto the invoice's PaymentIntent,
    #     so the intent arrives with no `fuime_event_id` and #record_payment
    #     drops it. That is why renewals would otherwise vanish silently rather
    #     than land on the wrong ledger.
    #
    # `invoice.paid` is the one event that fires for every payment of the
    # subscription's life AND carries the subscription's metadata. So one path
    # handles signup and renewal identically, which is also the reason a
    # founder's month-two revenue cannot behave differently from month one.
    #
    # Keyed on the invoice's PaymentIntent where there is one, so the ledger key
    # stays a PaymentIntent id exactly as it is for every other sale.
    def record_subscription_invoice(invoice)
      metadata = subscription_metadata_from(invoice)
      unless operator_sale?(metadata)
        # Fuime's own family-plan invoices land here too. They are Fuime billing
        # a parent for software, not a venture earning revenue, and posting them
        # to a ledger would credit a founder with money Fuime charged them.
        Rails.logger.info("[Fuime] invoice.paid #{invoice.try(:id)} is not an operator sale; ignoring")
        return nil
      end

      amount_cents = invoice.try(:amount_paid).to_i
      # A $0 invoice is a real thing — a fully discounted period, a trial
      # converting. It is not revenue, and #record_payment would refuse it
      # anyway; saying so here keeps the reason readable.
      return nil if amount_cents <= 0

      key = invoice_payment_key(invoice)
      return nil if key.blank?

      record_payment(
        object: PaymentView.new(
          id: key,
          created: invoice.try(:created) || Time.current.to_i,
          description: invoice_memo(invoice, metadata),
          # `fuime_fee_cents` is deliberately NOT carried over from the
          # subscription. It was stamped at signup, and #platform_fee_cents
          # prefers metadata precisely so a one-time sale matches what the payer
          # was quoted. A renewal is a new sale months or years later, and the
          # venture's plan may have changed since — freezing the signup rate
          # would bill a Founders-plan venture at the rate it had when it
          # signed up. Omitting it makes #platform_fee_cents recompute from the
          # plan the money actually came from.
          metadata: metadata.except("fuime_fee_cents", :fuime_fee_cents),
          amount_received: amount_cents,
          # Subscriptions do not go through Checkout on renewal, so there is no
          # `customer_details` here. The jurisdiction was captured at signup and
          # #record_jurisdiction records the renewal with whatever it can find.
          buyer_address: invoice.try(:customer_address)
        ),
        amount_cents:
      )
    end

    # Stripe puts the Subscription's metadata in different places depending on
    # API version and how the invoice was produced. Checked in order of how
    # specific each one is to this subscription.
    def subscription_metadata_from(invoice)
      candidates = [
        invoice.try(:subscription_details).try(:metadata),
        invoice.try(:lines).try(:data)&.first.try(:metadata),
        invoice.try(:metadata)
      ]

      found = candidates.compact.find { |m| operator_sale?(m) }
      (found || {}).to_h.transform_keys(&:to_s)
    end

    def operator_sale?(metadata)
      return false if metadata.blank?

      kind = metadata.try(:[], "fuime_subscription_kind") ||
             metadata.try(:[], :fuime_subscription_kind)
      kind.to_s == ::Fuime::PaymentLinkService::OPERATOR_SALE_KIND
    end

    # A renewal that reads "Payment to Sunset Lawn" for the twelfth time is not
    # a ledger a founder can reconcile, so the memo says which period this was.
    def invoice_memo(invoice, metadata)
      base = metadata["fuime_offer_name"].presence ||
             invoice.try(:lines).try(:data)&.first.try(:description).presence
      period_end = invoice.try(:period_end)
      return base if period_end.blank?

      [base, "— billing period ending #{Time.at(period_end).to_date.strftime('%-d %b %Y')}"]
        .compact.join(" ").presence
    end

    def invoice_payment_key(invoice)
      raw = invoice.try(:payment_intent)
      id = raw.is_a?(String) ? raw : raw.try(:id)
      id = raw[:id] || raw["id"] if id.blank? && raw.respond_to?(:[]) && !raw.is_a?(String)

      # An invoice paid out of band has no PaymentIntent. Its own id is then the
      # only stable key, and it is still unique per payment.
      id.to_s.presence || invoice.try(:id).to_s.presence
    end

    # Keyed on the PaymentIntent id, the same key the ledger dedupes on, so a
    # replayed Stripe event produces no second delivery.
    def emit_sale_webhook(object:, event:, amount_cents:)
      ::Fuime::WebhookEmitter.emit(
        event:,
        event_type: ::Fuime::WebhookEmitter::SALE_COMPLETED,
        idempotency_key: "evt_sale_#{object.id}",
        data: {
          payment_id: object.id,
          amount_cents: amount_cents.to_i,
          currency: "usd",
          offer_id: offer_id_from(object),
          description: memo_for(object, event)
        }
      )
    end

    # Fuime: where the buyer was, for the nexus report Fuime owes itself.
    #
    # Under merchant-of-record every operator's sales aggregate under ONE legal
    # entity, so economic nexus accrues against Fuime rather than against each
    # teenager (MOR_RISK_ACCEPTANCE.md §7). Nexus is measured on history, and
    # history cannot be backfilled once Stripe's records age out — so the
    # capture belongs here, at the moment the sale is known, rather than in the
    # report that will eventually read it.
    #
    # Only under MoR. On the Connect path the seller is the merchant and the
    # nexus is theirs, not Fuime's.
    # Who bought. Written before the sale so the sale can point at it; a nil
    # customer (a wallet payment with no email, or a write that failed) still
    # produces a sale, because a sale is a fact about money and a customer
    # record is not a precondition for it.
    def record_customer(object:, event:)
      return nil unless ::Fuime::Features.merchant_of_record?

      ::Fuime::Customer.record!(
        event:,
        email: object.try(:buyer_email),
        name: object.try(:buyer_name),
        stripe_customer_id: object.try(:stripe_customer_id),
        purchased_at: (Time.at(object.created) if object.created.present?)
      )
    end

    def record_jurisdiction(object:, event:, amount_cents:, customer: nil)
      return unless ::Fuime::Features.merchant_of_record?

      ::Fuime::Sale.record!(
        payment_intent_id: object.id,
        event:,
        amount_cents: amount_cents.to_i,
        address: buyer_address_from(object),
        occurred_at: (Time.at(object.created) if object.created.present?),
        # Stamped by Fuime::PaymentLinkService on every sale that has one.
        # Stored rather than re-read from Stripe metadata at report time: that
        # would be a network call per row, and for a subscription the offer may
        # have been archived or renamed since.
        offer_id: offer_id_from(object),
        customer_id: customer&.id
      )
    end

    # `buyer_address` is set on the PaymentView built from a Checkout Session.
    # A raw PaymentIntent carries no `customer_details`; `shipping` is the only
    # address it may have, and it is usually absent too. An unknown jurisdiction
    # is recorded as such rather than guessed at — Fuime::Sale has a
    # scope for exactly those rows, because a sale Fuime cannot place is a thing
    # the nexus report must be able to see.
    def offer_id_from(object)
      metadata = object.try(:metadata)
      return nil if metadata.blank?

      (metadata["fuime_offer_id"] || metadata[:fuime_offer_id]).presence
    end

    def buyer_address_from(object)
      object.try(:buyer_address) ||
        object.try(:customer_details).try(:address) ||
        object.try(:shipping).try(:address)
    end

    # Fuime's cut, posted as its own negative ledger line.
    #
    # The fee was previously only written into Stripe metadata, so a business's
    # ledger showed the gross payment and the teen's net was never reduced —
    # which also overstated the income the Tax Tracker reported to their family.
    # Posting it as a visible line means the ledger reconciles to what actually
    # lands, and the teen can see exactly what Fuime charged.
    #
    # Runs inside the caller's transaction: a payment and its fee post together
    # or not at all.
    def record_platform_fee(object:, event:, gross_cents:)
      fee_cents = platform_fee_cents(object, gross_cents, event)
      return nil if fee_cents <= 0

      fee_key = ::Fuime::VentureLedger.fee_key(object.id)
      existing = ::Fuime::VentureLedger.find_row(fee_key)
      return existing if existing

      raw = ::RawPendingDonationTransaction.create!(
        donation_transaction_id: fee_key,
        amount_cents: -fee_cents,
        date_posted: Time.at(object.created).to_date
      )

      cpt = ::CanonicalPendingTransaction.create!(
        date: raw.date,
        memo: fee_memo_for(event, fee_cents, gross_cents),
        amount_cents: raw.amount_cents,
        raw_pending_donation_transaction_id: raw.id,
        fronted: false
      )

      ::CanonicalPendingEventMapping.create!(
        canonical_pending_transaction_id: cpt.id,
        event_id: event.id
      )

      Rails.logger.info(
        "[Fuime] Recorded platform fee for #{event.name}: -$#{fee_cents / 100.0} (cpt=#{cpt.id})"
      )

      raw
    end

    # What the fee line says it charged — which must be what it actually charged.
    #
    # This read Fuime::PaymentLinkService::FUIME_PLATFORM_FEE_PERCENT, the HEADLINE
    # rate, on every venture. That constant is prose for the FAQ and the Terms; it
    # knows nothing about the venture's plan. A venture on Free (7%) was charged
    # $1.75 on a $25 sale and shown a line reading "Fuime platform fee (5%)" — the
    # right money under a wrong label, which is the more corrosive half, because the
    # label is what a teenager checks the maths against.
    #
    # Exactly the bug #platform_fee_cents was already fixed for once: the amount was
    # moved onto Event#fuime_fee_cents_on and the label was left behind. So this
    # reads the same plan the money came from.
    #
    # The floor gets its own wording rather than a computed percentage. When
    # Event::Plan::MINIMUM_FEE_CENTS bites, the effective rate on a $5 sale is 10%,
    # and printing "10.0%" would describe a rate Fuime does not charge and cannot be
    # found on any pricing page. Naming the minimum is both true and answers the
    # question the reader actually has.
    def fee_memo_for(event, fee_cents, gross_cents)
      percentage_fee = (gross_cents * event.revenue_fee).round

      if fee_cents > percentage_fee
        "Fuime platform fee (#{ActionController::Base.helpers.number_to_currency(fee_cents / 100.0)} minimum)"
      else
        # Event#revenue_fee, not plan.revenue_fee_label: inside a school programme
        # the school's terms govern and the student sub org's own plan says
        # something different. Same resolution the money used. See Event#billing_plan.
        "Fuime platform fee (#{ActionController::Base.helpers.number_to_percentage(event.revenue_fee * 100, precision: 1)})"
      end
    end

    # Prefer the fee Stripe recorded at checkout, so the ledger matches what the
    # payer was quoted even if the rate changes later. Fall back to computing it
    # for payments created before the fee was stamped into metadata.
    def platform_fee_cents(object, gross_cents, event)
      from_metadata = object.metadata && object.metadata["fuime_fee_cents"]
      fee = from_metadata.presence&.to_i
      fee = nil if fee&.negative?

      # Fuime: the fallback must agree with what the checkout actually charged, so
      # it goes through the same definition rather than re-deriving the number
      # from the headline percentage. That old fallback read
      # FUIME_PLATFORM_FEE_PERCENT — the *prose* rate — which ignored the
      # venture's plan entirely and knew nothing about the minimum, so a payment
      # arriving without fee metadata was billed at a different rate from one that
      # had it. See Event#fuime_fee_cents_on.
      fee ||= event.fuime_fee_cents_on(gross_cents)

      # Never let a bad metadata value claw back more than the payment.
      [fee, gross_cents].min
    end

    # Post a negative ledger line reversing a payment that was refunded or
    # disputed. Booked against the same business as the original payment, which
    # we locate via the originating payment intent.
    #
    # Idempotent on the reversal's own key, so Stripe retries — and the several
    # refund events a partially-refunded charge can emit — don't stack up.
    def record_reversal(object:, amount_cents:, kind:, payment_intent_id: nil)
      amount_cents = amount_cents.to_i
      return nil if amount_cents <= 0

      intent_id = payment_intent_id.presence || (object.respond_to?(:payment_intent) ? object.payment_intent : nil)
      if intent_id.blank?
        Rails.logger.warn("[Fuime] #{kind} #{object.id} has no payment_intent; cannot map to a business")
        return nil
      end

      original = ::Fuime::VentureLedger.find_row(::Fuime::VentureLedger.payment_key(intent_id))
      unless original
        Rails.logger.warn("[Fuime] #{kind} #{object.id} references unrecorded payment #{intent_id}; ignoring")
        return nil
      end

      event = event_for_raw(original)
      unless event
        Rails.logger.warn("[Fuime] #{kind} #{object.id}: original payment #{intent_id} has no event mapping")
        return nil
      end

      # A charge can be refunded in several increments; key on the cumulative
      # refunded amount so each distinct total posts exactly once. The intent id
      # is embedded so all reversals of one payment can be summed by prefix.
      reversal_key = ::Fuime::VentureLedger.reversal_key(
        intent_id:, kind:, object_id: object.id, amount_cents:
      )

      existing = ::Fuime::VentureLedger.find_row(reversal_key)
      if existing
        Rails.logger.info("[Fuime] #{kind} #{reversal_key} already recorded; skipping")
        return existing
      end

      # What this event adds, not what it reports.
      #
      # `charge.amount_refunded` is CUMULATIVE — the running total refunded on
      # that charge, not the size of this refund. Booking it whole meant a second
      # $10 refund on a $35 sale arrived as 20, was reduced only by the
      # outstanding cap, and posted -$20 on top of the first -$10: $30 taken off
      # a teenager's earnings for $20 actually refunded. So subtract what this
      # KIND has already booked, and let the outstanding balance cap the result.
      #
      # Per kind, because a dispute amount is not cumulative with refunds: a $25
      # chargeback after a $10 refund is a further $25 of exposure, not $15.
      # The outstanding cap still stops the two together exceeding the sale.
      already_of_kind = reversed_cents_for(intent_id, kind:)
      already_reversed = reversed_cents_for(intent_id)
      outstanding = original.amount_cents - already_reversed
      reversal_cents = [amount_cents - already_of_kind, outstanding].min

      if reversal_cents <= 0
        Rails.logger.info("[Fuime] #{kind} #{object.id}: payment #{intent_id} already fully reversed")
        return nil
      end

      already_recorded(reversal_key) do
        # Savepoint when nested — see #record_payment.
        ActiveRecord::Base.transaction(requires_new: true) do
          raw = ::RawPendingDonationTransaction.create!(
            donation_transaction_id: reversal_key,
            amount_cents: -reversal_cents,
            date_posted: Time.at(object.created).to_date
          )

          cpt = ::CanonicalPendingTransaction.create!(
            date: raw.date,
            memo: kind == :dispute ? "Disputed payment (chargeback)" : "Refunded payment",
            amount_cents: raw.amount_cents,
            raw_pending_donation_transaction_id: raw.id,
            fronted: false
          )

          ::CanonicalPendingEventMapping.create!(
            canonical_pending_transaction_id: cpt.id,
            event_id: event.id
          )

          Rails.logger.info(
            "[Fuime] Recorded #{kind} #{object.id} for #{event.name}: " \
            "-$#{reversal_cents / 100.0} (cpt=#{cpt.id})"
          )

          refund_platform_fee(
            object:, event:, intent_id:,
            reversal_cents:, gross_cents: original.amount_cents
          )

          raw
        end
      end
    end

    # Give back Fuime's cut in proportion to what was refunded or charged back.
    #
    # Without this the fee is charged on money the business never kept: a fully
    # refunded payment would leave the teen's ledger negative by the fee, and a
    # chargeback would have them pay Fuime for the privilege of being defrauded.
    def refund_platform_fee(object:, event:, intent_id:, reversal_cents:, gross_cents:)
      return nil if gross_cents <= 0

      fee_raw = ::Fuime::VentureLedger.find_row(::Fuime::VentureLedger.fee_key(intent_id))
      return nil if fee_raw.nil?

      original_fee = fee_raw.amount_cents.abs
      return nil if original_fee <= 0

      # Proportional to this increment, then capped by whatever fee is left so
      # incremental refunds can never rebate more than was charged.
      rebate = (original_fee * reversal_cents / gross_cents.to_f).round
      already_rebated = fee_rebated_cents_for(intent_id)
      rebate = [rebate, original_fee - already_rebated].min
      return nil if rebate <= 0

      rebate_key = ::Fuime::VentureLedger.fee_rebate_key(
        intent_id:, object_id: object.id, reversal_cents:
      )
      existing = ::Fuime::VentureLedger.find_row(rebate_key)
      return existing if existing

      raw = ::RawPendingDonationTransaction.create!(
        donation_transaction_id: rebate_key,
        amount_cents: rebate,
        date_posted: Time.at(object.created).to_date
      )

      cpt = ::CanonicalPendingTransaction.create!(
        date: raw.date,
        memo: "Fuime platform fee refunded",
        amount_cents: raw.amount_cents,
        raw_pending_donation_transaction_id: raw.id,
        fronted: false
      )

      ::CanonicalPendingEventMapping.create!(
        canonical_pending_transaction_id: cpt.id,
        event_id: event.id
      )

      Rails.logger.info(
        "[Fuime] Refunded platform fee for #{event.name}: +$#{rebate / 100.0} (cpt=#{cpt.id})"
      )

      raw
    end

    # ── Ledger keys are NOT defined here ────────────────────────────────────
    #
    # They all delegate to Fuime::VentureLedger, which is the single owner of the
    # key scheme. That matters for a specific reason: the Connect money-in path
    # (Fuime::ConnectPaymentRecorder) posts with the SAME keys on purpose, so that
    # if a Stripe webhook endpoint is ever misconfigured to receive both platform
    # and connected-account events, a payment delivered twice produces one ledger
    # line instead of two. If this class kept its own copies of these strings, one
    # of them could be changed without the other and that protection would
    # disappear silently. See VentureLedger's header.
    #
    # The posting bodies above are still duplicated between the two handlers. That
    # is accepted rather than overlooked: this class serves the pooled-account
    # simulator, which L1 retires to test mode permanently, so it is code with a
    # scheduled end. The keys are shared because getting them wrong double-posts
    # real money; the boilerplate is not, because it is going away.
    def fee_rebate_key_prefix(intent_id)
      ::Fuime::VentureLedger.fee_rebate_key_prefix(intent_id)
    end

    def fee_rebated_cents_for(intent_id)
      ::Fuime::VentureLedger.fee_rebated_cents_for(intent_id)
    end

    def reversal_key_prefix(intent_id)
      ::Fuime::VentureLedger.reversal_key_prefix(intent_id)
    end

    # Run a posting block, and if the database says that ledger key already
    # exists, return the row that won instead of raising.
    #
    # Every caller already checks `find_row` first; this is what happens when two
    # deliveries of the same sale clear that check together. The unique index
    # (migration 20260912090000) makes exactly one of them commit, and the loser
    # arrives here. Postgres blocks the loser on the index until the winner
    # commits, so by the time the violation is raised the winner's row is
    # visible and `find_row` returns it — the duplicate delivery ends as the
    # no-op the handler always claimed it was, and Stripe still gets its 200.
    #
    # The rescue is deliberately OUTSIDE the transaction the block opens: a
    # constraint violation poisons its own transaction, so it can only be
    # answered after that transaction has rolled back.
    def already_recorded(key)
      yield
    rescue ActiveRecord::RecordNotUnique
      row = ::Fuime::VentureLedger.find_row(key)
      Rails.logger.info("[Fuime] Ledger key #{key} was posted concurrently; keeping the first row")
      row
    end

    # Take the money off the operator — but only once Stripe has actually taken
    # it off Fuime.
    #
    # ── Why this is not simply "on created" ─────────────────────────────────
    #
    # A Stripe dispute object in a `warning_*` status is an INQUIRY: the issuer
    # is asking a question and **no funds have been withdrawn**. Posting a
    # reversal then debits a teenager for money nobody has taken, on a case that
    # usually closes with no chargeback at all.
    #
    # But an inquiry can escalate, and when it does the SAME dispute object
    # transitions to `needs_response` and arrives as `charge.dispute.updated` —
    # so refusing to post on anything but `created` would mean a real chargeback
    # that began as an inquiry never debits at all, and Fuime pays out money it
    # has lost. That is the more expensive half of the mistake.
    #
    # So the rule is about the STATE, not the event: post unless the dispute is an
    # inquiry or already closed. The reversal key carries the dispute id and the
    # amount, so posting from three different events is idempotent by
    # construction — the second call finds the row and returns it.
    #
    # Closed states never post. `lost` already debited while it was open, and
    # `won` is about to have its debit declined.
    #
    # Phrased as "unless it is one of these" rather than "only if it is open",
    # deliberately. An inquiry is an explicit `warning_*` state; anything else,
    # including a status we do not recognise or one Stripe adds later, is a
    # dispute against money that has left Fuime's balance. Failing open here
    # keeps an unknown status debiting the operator, which is recoverable — a won
    # dispute declines the line — where failing closed would have Fuime paying
    # out money it has already lost, which is not.
    def debit_for_dispute(dispute)
      status = dispute.try(:status).to_s
      return nil if status.start_with?("warning_")
      return nil if ::Fuime::Dispute::WON_STATUSES.include?(status)
      return nil if ::Fuime::Dispute::LOST_STATUSES.include?(status)

      record_reversal(
        object: dispute,
        amount_cents: dispute.amount,
        kind: :dispute,
        payment_intent_id: dispute.payment_intent
      )
    end

    # The case file behind a chargeback: reason, deadline, outcome, and the
    # alert. Separate from the reversal above because the two answer different
    # questions — that one is "what does the operator's payable become", this one
    # is "what does a person at Fuime have to do, and by when".
    #
    # Best-effort, and deliberately so: the ledger reversal is the money and has
    # already been posted by the time this runs. A dispute whose case file could
    # not be written must still leave the operator correctly debited, and must
    # still return 2xx so Stripe stops retrying a webhook we did act on.
    def record_dispute_case(dispute)
      intent_id = dispute.try(:payment_intent)
      return nil if intent_id.blank?

      original = ::Fuime::VentureLedger.find_row(::Fuime::VentureLedger.payment_key(intent_id))
      event = original && event_for_raw(original)
      if event.nil?
        Rails.logger.warn("[Fuime] dispute #{dispute.id}: payment #{intent_id} maps to no business; no case recorded")
        return nil
      end

      ::Fuime::DisputeRecorder.record(stripe_dispute: dispute, event:)
    rescue => e
      Rails.error.report(e, handled: true, context: { stripe_dispute_id: dispute.try(:id) })
      Rails.logger.error("[Fuime] dispute #{dispute.try(:id)} case file failed: #{e.class}: #{e.message}")
      nil
    end

    # Total already reversed against a payment intent, as a positive number.
    # With `kind:`, only refunds or only disputes.
    def reversed_cents_for(intent_id, kind: nil)
      ::Fuime::VentureLedger.reversed_cents_for(intent_id, kind:)
    end

    def event_for_raw(raw)
      ::Fuime::VentureLedger.event_for_row(raw)
    end

    def memo_for(object, event)
      description = object.respond_to?(:description) ? object.description : nil
      description.presence || "Payment to #{event.name}"
    end

  end
end
