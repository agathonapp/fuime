# frozen_string_literal: true

require "rails_helper"

# Fuime: the buyer has to be able to see who they are contracting with.
#
# Under FEATURE_MERCHANT_OF_RECORD, customer money lands in Fuime's own Stripe
# balance. That is Fuime's own revenue — and so lawful without a money-transmitter
# licence — only if Fuime is genuinely the seller: Fuime's terms of sale, Fuime's
# name on the receipt, Fuime carrying the refund and chargeback obligation
# (docs/fuime/archive/MOR_RISK_ACCEPTANCE.md §2 Q1).
#
# Until 2026-08-19 that claim appeared ONLY in operator-facing and admin copy.
# Every screen asserting "Fuime LLC is the seller of record" faced an operator or
# an admin; the customer handing over money was told nothing. The claim was made
# everywhere except to the party it is about.
#
# This spec exists because that is a legal position held up by page copy, and page
# copy is the easiest thing in a codebase to delete by accident.
RSpec.describe "seller of record disclosure", type: :request do
  let(:venture) do
    create(:event, business_category: "services", is_public: true, name: "Sunset Lawn Care").tap do |e|
      e.update!(operator_vetting_status: "approved")
    end
  end

  let!(:offer) do
    create(:fuime_offer, event: venture, name: "Lawn mowing", price_cents: 4000).tap(&:publish!)
  end

  context "under merchant-of-record", :merchant_of_record do
    it "names Ninth Street Labs, LLC as the seller on the storefront" do
      get fuime_storefront_path(slug: venture.slug)

      expect(response.body).to include("Sold by")
      expect(response.body).to include("Ninth Street Labs, LLC")
      expect(response.body).not_to include("Fuime LLC")
      expect(response.body).to match(/fulfilled by/i)
    end

    it "names Ninth Street Labs, LLC as the seller on the page where the buyer actually pays" do
      get fuime_payment_page_path(event_slug: venture.slug, offer: offer.to_param)

      expect(response.body).to include("Sold by")
      expect(response.body).to include("Ninth Street Labs, LLC")
      expect(response.body).not_to include("Fuime LLC")
    end

    # The refund obligation is the substance of the claim. A page that says Fuime
    # sells but sends refund questions to a fifteen-year-old would assert the
    # structure and then contradict it.
    it "points payment problems at Fuime rather than at the young founder" do
      get terms_path

      expect(response.body).to include("support@fuime.com")
      expect(response.body).to match(/Ninth Street Labs, LLC is the\s+seller/i)
      expect(response.body).not_to include("Fuime LLC")
      # \s+ rather than a literal space: the sentence wraps in the ERB source, so
      # the rendered HTML carries a newline and indentation mid-phrase. A literal
      # space here fails for a reason that has nothing to do with the copy.
      expect(response.body).to match(/chargeback is ours to\s+answer/i)
    end
  end

  # Under Connect the guardian's own connected account is the merchant, so this
  # disclosure would be false. Asserting the negative because a partial that
  # renders unconditionally is the likely shape of a future mistake.
  context "under Connect, where the guardian's account is the merchant" do
    it "does not claim Fuime is the seller on the storefront" do
      get fuime_storefront_path(slug: venture.slug)

      expect(response.body).not_to match(/Sold by\s*<strong>Ninth Street Labs, LLC/i)
    end
  end

  # The beta-era sentence "no real payments are processed, so no real fees are
  # charged" was true in test mode and became false the moment STRIPE_MODE=live.
  # L8 exists because Fuime has already once shipped copy describing a product it
  # did not have; this is the same failure pointed at customers.
  it "no longer tells customers that no real payments are processed" do
    get terms_path

    expect(response.body).not_to match(/no\s+real payments are processed/i)
  end

  # Fuime: and the teen seller has to know it too.
  #
  # The seller-of-record reasoning existed in this codebase before today — in ERB
  # comments and admin screens. An operator publishing an offer was told the price
  # was theirs and nothing else: not that Fuime is the legal seller, not that a
  # customer can refund within 14 days, not that a refund debits what they are
  # owed, not that a chargeback is Fuime's to answer. They would have found out
  # when a number moved.
  #
  # It is also the contractor characterisation (MOR_RISK_ACCEPTANCE.md §2 Q2): "you
  # set your price, you choose your customers" is the fact that keeps an operator a
  # vendor rather than an employee, and a fact nobody is told is a fact nobody can
  # rely on.
  describe "what the operator is told", :merchant_of_record do
    let(:operator) { create(:user, birthday: 15.years.ago.to_date) }

    before do
      create(:organizer_position, event: venture, user: operator)
      post logins_path, params: { email: operator.email, login: { purpose: "" } }
      login = Login.order(:id).last
      post email_login_path(login)
      code = LoginCode.active.where(user: operator).order(:id).last
      post complete_login_path(login), params: { method: "email", login_code: code.code }
    end

    it "explains the arrangement where they publish, before an offer can go live" do
      get fuime_offers_path(event_slug: venture.slug)

      expect(response.body).to match(/Ninth Street Labs, LLC is the\s+legal seller/i)
      expect(response.body).to match(/refund within 14 days/i)
      expect(response.body).to match(/comes off what Fuime owes you/i)
      expect(response.body).to include("support@fuime.com")
    end

    # The price fact is the contractor fact. It is asserted separately because it
    # protects the operator's status, not Fuime's revenue.
    it "tells them the price is theirs and that Fuime never sets it" do
      get fuime_offers_path(event_slug: venture.slug)

      expect(response.body).to match(/You set your own price/i)
      expect(response.body).to match(/not Fuime's employee/i)
    end

    # Repeated on the earnings screen deliberately: that is the page somebody opens
    # when a figure has dropped.
    it "explains it again next to the earnings a refund would reduce" do
      get fuime_payouts_path(event_slug: venture.slug)

      expect(response.body).to match(/comes off what Fuime owes you/i)
    end
  end

  # Fuime: the acknowledgement gate.
  #
  # There is no signed vendor agreement anywhere — no DocuSeal template is
  # configured, so Event::Application#send_contract returns nil, and the
  # application flow has no terms checkbox. A cohort-admitted 13-year-old could
  # therefore publish, sell as Fuime's vendor, and have agreed to nothing.
  #
  # This is not a contract and these specs do not treat it as one. What is asserted
  # is that the record exists, names a person and a version, and that publishing is
  # actually blocked without it — a gate only enforced in a view is not a gate.
  describe "the sale-terms acknowledgement", :merchant_of_record do
    # 17, not 15. These examples publish, and publishing runs the FULL eligibility
    # check — spec/support/operator_age_floor.rb clears FUIME_MINIMUM_OPERATOR_AGE
    # so the default of 16 applies, and a 15-year-old is refused by the age floor
    # before the acknowledgement gate is ever reached. Using 15 here made this file
    # assert that the gate works when what actually blocked the publish was the age
    # check, which is the wrong test passing for the wrong reason.
    let(:operator) { create(:user, birthday: 17.years.ago.to_date) }
    let!(:draft) { create(:fuime_offer, event: venture, name: "Dog walking") }

    before do
      create(:organizer_position, event: venture, user: operator)
      post logins_path, params: { email: operator.email, login: { purpose: "" } }
      login = Login.order(:id).last
      post email_login_path(login)
      code = LoginCode.active.where(user: operator).order(:id).last
      post complete_login_path(login), params: { method: "email", login_code: code.code }
    end

    it "refuses to publish before the operator has confirmed" do
      post fuime_offer_publish_path(event_slug: venture.slug, id: draft.id)

      expect(draft.reload).not_to be_published
      expect(flash[:alert]).to match(/confirm how selling through Fuime works/i)
    end

    it "records who confirmed, when, and which version" do
      post fuime_offers_acknowledge_sale_terms_path(event_slug: venture.slug),
           params: { acknowledged: "1" }

      venture.reload
      expect(venture.sale_terms_acknowledged_at).to be_present
      expect(venture.sale_terms_acknowledged_by_id).to eq(operator.id)
      expect(venture.sale_terms_version).to eq(Event::SALE_TERMS_VERSION)
      expect(venture.sale_terms_acknowledged?).to be(true)
    end

    it "lets them publish once confirmed" do
      post fuime_offers_acknowledge_sale_terms_path(event_slug: venture.slug),
           params: { acknowledged: "1" }
      post fuime_offer_publish_path(event_slug: venture.slug, id: draft.id)

      expect(draft.reload).to be_published
    end

    it "does not record anything when the box is left unticked" do
      post fuime_offers_acknowledge_sale_terms_path(event_slug: venture.slug),
           params: { acknowledged: "0" }

      expect(venture.reload.sale_terms_acknowledged_at).to be_nil
    end

    # The API is the other door. `Fuime::Offer.for_amount!` calls `publish!` itself,
    # so it never touches Fuime::OffersController#publish — without its own check an
    # API key could mint a live payable link for a venture that has affirmed
    # nothing, and a control with a second door is not a control.
    it "refuses to mint a payment link over the API before confirmation" do
      _key, plaintext = ::Fuime::ApiKey.mint!(event: venture, created_by: operator, name: "test")

      post "/api/fuime/v1/payment_links",
           params: { amount: "45.00", name: "Consult" },
           headers: { "Authorization" => "Bearer #{plaintext}" }

      expect(response).to have_http_status(:conflict)
      expect(response.parsed_body["error"]).to eq("terms_not_acknowledged")
    end

    # A substantive change to the terms re-asks rather than resting on agreement to
    # a different document.
    it "stops counting when the terms version moves on" do
      venture.update_columns(sale_terms_acknowledged_at: Time.current,
                             sale_terms_acknowledged_by_id: operator.id,
                             sale_terms_version: "1999-01-01")

      expect(venture.reload.sale_terms_acknowledged?).to be(false)
    end
  end

  # Under Connect the guardian owns the account, signed Stripe's own terms and
  # carries the chargeback, so there is no Fuime-as-seller relationship to
  # acknowledge and the gate must not block anybody.
  it "does not gate publishing under Connect" do
    expect(venture.sale_terms_acknowledged?).to be(true)
  end
end
