# frozen_string_literal: true

require "net/http"

class StaticPagesController < ApplicationController
  skip_after_action :verify_authorized # do not force pundit

  # Fuime: the legal pages must be readable by someone who has not signed up —
  # you cannot ask a parent to accept terms they can only see from inside an
  # account they do not have.
  LEGAL_PAGES = [:privacy, :terms, :guardian_agreement, :faq].freeze

  skip_before_action :signed_in_user, only: [:index, :mobile, :branding, :roles, :security, *LEGAL_PAGES]
  skip_before_action :redirect_to_onboarding, only: [:mobile, :branding, :roles, :security, *LEGAL_PAGES]

  after_action only: [:index, :branding, :security, *LEGAL_PAGES] do
    # Allow indexing home, branding, and the legal pages
    response.delete_header("X-Robots-Tag")
  end

  def index
    # Fuime: the FIRST Robotics dashboard this redirected to is gone (see
    # config/routes.rb). A user carrying an inherited `first` affiliation now
    # lands on the normal Fuime home page like everybody else.
    return redirect_to auth_users_path(require_reload: true, signup: params[:signup]) unless signed_in?

    @service = StaticPageService::Index.new(current_user:)

    @events = @service.events
    # Fuime: ventures this user oversees as a guardian. A parent has no
    # organizer position by design, so without this their home page listed
    # nothing at all — see StaticPageService::Index#overseen_events.
    @overseen_events = @service.overseen_events

    featured_event_ids = %w[org_MpJurQ org_Y0zun7 org_Y1ZuDz org_DyuReR org_Jounxy org_0zuXDP org_1Zu4Jr org_5Gu7Lo org_E1uGdn org_G3uq7b]

    @featured_events = featured_event_ids.map do |id|
      Event.find_by_public_id(id)
    end.select do |event|
      event&.is_public? && event.is_indexable?
    end.sample(6)

    @organizer_positions = @service.organizer_positions.not_hidden
    @invites = @service.invites
    @invite_requests = @service.invite_requests
    @applications = @service.applications

    if auditor_signed_in? && cookies[:admin_activities] == "everyone"
      @activities = PublicActivity::Activity.all.order(created_at: :desc).page(params[:page]).per(25)
    else
      @activities = PublicActivity::Activity.for_user(current_user).order(created_at: :desc).page(params[:page]).per(25)
    end

    @show_event_reorder_tip = current_user.organizer_positions.where.not(sort_index: nil).none?

    @hcb_expansion = Rails.cache.read("hcb_acronym_expansions")&.sample || "Hack Club Buckaroos"
  end

  def first
  end

  def admin_tools
    unless auditor_signed_in?
      redirect_to(root_path, flash: { error: "You are not authorized to visit this page." })
      return
    end

    @transaction_volume = CanonicalTransaction.included_in_stats.sum("abs(amount_cents)")
  end

  def mobile
    if request.user_agent&.match("iPhone")
      redirect_to "https://apps.apple.com/us/app/hcb-by-hack-club/id6465424810", allow_other_host: true
    elsif request.user_agent&.match("Android")
      redirect_to "https://play.google.com/store/apps/details?id=com.hackclub.hcb", allow_other_host: true
    else
      redirect_to "https://hackclub.com/hcb", allow_other_host: true
    end
  end

  def branding
    # Fuime's own marks. The previous lists described HCB's four-logo brand kit
    # and served Hack Club's actual logo files out of /brand/hcb-icon-*
    # (CLAUDE.md Rule 7: their trademarks come out of our UI).
    @marks = [
      { name: "Mark", criteria: "The arch monogram. For light backgrounds.",
        background: "smoke", svg: "/brand/fuime-mark.svg", png: "/brand/fuime-logo-light.png"
},
      { name: "Mark, white", criteria: "The arch monogram for dark backgrounds.",
        background: "black", svg: "/brand/fuime-mark-white.svg", png: "/brand/fuime-logo-dark.png"
},
      { name: "App icon", criteria: "The mark on its blue tile. For avatars and app listings.",
        background: "smoke", svg: "/brand/fuime-icon.svg", png: "/android-chrome-512x512.png"
}
    ]
    @event_name = signed_in? && current_user.events.first&.name || "Ada's Print Shop"
    @event_slug = signed_in? && current_user.events.first&.slug || "adas-print-shop"

    render layout: "docs"
  end

  # Fuime: the pre-launch legal set.
  #
  # These describe what Fuime actually does *today* — a beta in which no real
  # money moves — and their whole value is that they are true. Before Fuime
  # handles real funds they must be replaced by counsel-drafted documents
  # (docs/fuime/archive/LAUNCH_SPEC.md §1.3); until then, saying less and saying it
  # accurately beats a template that promises a product that does not exist.
  def privacy
  end

  def terms
  end

  # The guardian agreement, published at a stable public URL so a parent can
  # read it *before* clicking accept in an emailed invite.
  #
  # This renders the same versioned partial the signing flow renders, so the
  # published text cannot drift from the text that is actually binding.
  def guardian_agreement
    @agreement_version = Guardianship::CURRENT_AGREEMENT_VERSION
    @agreement_partial = Guardianship.agreement_partial_for(@agreement_version)

    # The agreement names the specific minor when a guardian signs it. A public
    # reading has no minor, so it gets a stand-in rather than a half-rendered
    # sentence. Passing a stand-in — rather than editing the partial to handle
    # nil — keeps the versioned agreement file untouched, which is the rule its
    # own header sets: that text is a record of what people signed.
    @specimen_minor = Struct.new(:name, :email).new("your child", nil)
  end

  def faq
  end

  def roles
    # Ironically, don't put prefaces at the start of a hash here.
    # (It'll erroneously offset the title padding top calculation.)
    @perms = {
      Team: {
        "Invite a user": :manager,
        "Request removal of a user": :manager,
        "Cancel invite made by another user": :manager,
        "Cancel invite made by yourself": :member,
        "Change another user's role": :manager,
      },
      Transfers: {
        Checks: {
          "Send a mailed check": :manager,
          "View a mailed check": :reader,
        },
        "Check deposits": {
          "Deposit a check": :member,
          "View a check deposit": :reader,
          "View images of a check deposit": :manager,
          _preface: "For depositing a check by taking a picture of it"
        },
        "ACH transfers": {
          "Send an ACH Transfer": :manager,
          "Cancel an ACH Transfer": :manager,
          "View an ACH Transfer": :reader,
          "View recipient's payment details": :manager,
        },
        "Account & routing numbers": {
          "View the organization's account & routing numbers": :manager
        },
        "Fuime transfers": {
          "Create an Fuime Transfer": :manager,
          "Cancel an Fuime Transfer": :manager,
          "View an Fuime Transfer": :reader
        },
        Payments: {
          "Send a payment": :manager,
          "Cancel a payment": :manager,
          "View a payment": :reader,
          "View the organization's recipients": :manager,
          "Add a recipient": :manager,
          "Edit or archive a recipient": :manager,
          _preface: "For paying people & vendors"
        },
        _preface: "As a general rule, only managers can create/modify financial transfers"
      },
      Contractors: {
        "View the list of contractors": :reader,
        "View a contractor's details, rate, and invoices": :reader,
        "Invite a contractor": :manager,
        "Approve or reject a contractor's invoice": :manager,
      },
      Cards: {
        "Order a card": :member,
        "Freeze/defrost your own card": :member,
        "Freeze/defrost another user's card": :manager,
        "Rename your own card": :member,
        "Rename another user's card": :manager,
        "View another user's card number": :manager,
        "View card expiration date": :reader,
        "View card billing address": :reader,
      },
      Reimbursements: {
        "Get reimbursed through Fuime": :member,
        "View reimbursement reports": :reader,
        "Review, approve, and reject reports": :manager,
      },
      Announcements: {
        "Create or delete an announcement": :manager,
        "Publish an announcement": :manager,
        "View announcements": :reader,
        "View followers": :reader,
        "Remove followers": :manager
      },
      "Google Workspace": {
        "Create an account": :manager,
        "Suspend an account": :manager,
        "Reset an account's password": :manager,
      },
      Documents: {
        "View documents": :reader
      },
      "Settings": {
        "View settings": :reader,
        "Edit settings": :manager,
      }
    }

    render layout: "docs"
  end

  def security
    render layout: "docs"
  end

  def suggested_pairings
    render partial: "static_pages/suggested_pairings", locals: {
      pairings: current_user.receipt_bin.suggested_receipt_pairings,
      current_slide: 0
    }
  end

  def receipt
    if params[:file] # Ignore if no files were uploaded
      ::ReceiptService::Create.new(
        uploader: current_user,
        attachments: params[:file],
        upload_method: params[:upload_method]
      ).run!

      if params[:show_link]
        flash[:success] = { text: "#{"Receipt".pluralize(params[:file].length)} added!", link: hcb_code_path(@hcb_code), link_text: "View" }
      else
        flash[:success] = "#{"Receipt".pluralize(params[:file].length)} added!"
      end
    end

    return redirect_to url_from(params[:redirect_url]) || root_path if params[:redirect_url]

    redirect_back

  rescue => e
    Rails.error.report(e)

    flash[:error] = e.message
    return redirect_to url_from(params[:redirect_url]) || root_path if params[:redirect_url]

    redirect_back
  end

  def stripe_charge_lookup
    charge_id = params[:id]
    @payment = Invoice.find_by(stripe_charge_id: charge_id)

    # No invoice with that charge id? Maybe we can find a donation payment with that charge?
    # Donations don't store charge id, but they store payment intent, and we can link it with the charge's payment intent on stripe
    unless @payment
      payment_intent_id = StripeService::Charge.retrieve(charge_id)["payment_intent"]
      @payment = Donation.find_by(stripe_payment_intent_id: payment_intent_id)
    end

    @event = @payment.event

    render json: {
      event_id: @event.id,
      event_name: @event.name,
      payment_type: @payment.class.name,
      payment_id: @payment.id
    }
  rescue StripeService::InvalidRequestError => e
    render json: {
      event_id: nil
    }
  end

end
