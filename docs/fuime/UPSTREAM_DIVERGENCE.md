# Fuime Upstream Divergence Log

This document tracks all intentional divergences from the upstream HCB codebase.
Purpose: preserve ability to merge upstream ledger/security fixes later.

## M1: Identity Rebrand

| Change | Why | Files |
|--------|-----|-------|
| Title suffix "HCB" → "Fuime" | Brand identity | `app/views/layouts/_head.html.erb` |
| Console ASCII art updated | Brand identity | `app/views/layouts/_head.html.erb` |
| Primary color #ec3750 → #2242FF | Fuime blue branding | `app/views/layouts/_head.html.erb`, `app/assets/stylesheets/_variables.scss` |
| Removed Plausible analytics | Points to hcb.hackclub.com | `app/views/layouts/_head.html.erb` |
| Footer text updated | Attribution to HCB/Hack Club | `app/views/application/_footer.html.erb` |
| Logo alt text "HCB" → "Fuime" | Brand identity | `app/views/application/_logo.html.erb` |
| Removed seasonal Hack Club CDN logos | External dependency | `app/views/application/_logo.html.erb` |
| Welcome text updated | Brand identity | `app/views/layouts/application.html.erb` |
| Login page copy updated | Teen business focus | `app/views/layouts/login.html.erb` |
| README rewritten | Fuime description + HCB attribution | `README.md` |
| Deleted hcb_laser.gif | Hack Club branding | `hcb_laser.gif` |
| Added $fuime-blue color variable | Primary accent color | `app/assets/stylesheets/_variables.scss` |

## M2: Guardianship System

| Change | Why | Files |
|--------|-----|-------|
| Created guardianships table | Parent-teen linking | `db/migrate/20260801100000_create_guardianships.rb` |
| Added Guardianship model | Core guardianship logic | `app/models/guardianship.rb` |
| Added guardianship associations to User | Link guardians and minors | `app/models/user.rb` |
| Added guardian helper methods to User | Check guardian status | `app/models/user.rb` |
| Under-13 validation | COPPA compliance | `app/models/user.rb` |
| Guardianship controller | Invite/accept flows | `app/controllers/guardianships_controller.rb` |
| Guardianship policy | Pundit authorization | `app/policies/guardianship_policy.rb` |
| Guardian routes | Invite/accept URLs | `config/routes.rb` |
| Guardian views | new.html.erb, show.html.erb | `app/views/guardianships/` |
| Guardianship mailer | Invite/accepted emails | `app/mailers/guardianship_mailer.rb` |
| Mailer views | invite.html.erb, accepted.html.erb | `app/views/guardianship_mailer/` |
| Redirect minors to guardian invite | Onboarding flow | `app/controllers/users_controller.rb` |
| Application mailer rebranding | HCB → Fuime emails | `app/mailers/application_mailer.rb` |
| Onboarding button text | "Start using HCB" → "Start using Fuime" → "Let's go" (2026-09-11, onboarding Phase A) | `app/views/users/edit.html.erb` |
| Settings data sharing text | HCB → Fuime | `app/views/users/edit.html.erb` |

## M4: Account UI + Payment Links

| Change | Why | Files |
|--------|-----|-------|
| Dashboard rebranding | HCB → Fuime, organizations → businesses | `app/views/static_pages/index.html.erb` |
| Onboarded email rebranding | HCB → Fuime | `app/views/user_mailer/onboarded.html.erb` |
| Payment link service | Generate Stripe Checkout sessions | `app/services/fuime/payment_link_service.rb` |
| Payment webhook handler | Map payments to business ledgers | `app/services/fuime/payment_webhook_handler.rb` |
| Fuime webhooks controller | Handle Stripe webhook events | `app/controllers/fuime/webhooks_controller.rb` |
| Fuime webhook route | POST /fuime/webhooks/stripe | `config/routes.rb` |

## M3: Business Creation Flow

| Change | Why | Files |
|--------|-----|-------|
| Added business_category + storefront_tagline to events | Business categorization | `db/migrate/20260801110000_add_fuime_business_fields_to_events.rb` |
| Added BUSINESS_CATEGORIES constant | Category validation | `app/models/event.rb` |
| Restrung _begin.html.erb | HCB → Fuime, nonprofit → business | `app/views/event/applications/_begin.html.erb` |
| Restrung project_info.html.erb | Project → Business terminology | `app/views/event/applications/project_info.html.erb` |
| Restrung _title.html.erb | Organization → Business | `app/views/events/_title.html.erb` |
| Restrung settings details | Organization → Business | `app/views/events/settings/_details.html.erb` |

## M5: Ledger Strings + Event Page Rebranding

| Change | Why | Files |
|--------|-----|-------|
| OG meta tags HCB → Fuime | Brand identity | `app/views/events/show.html.erb` |
| Removed HCB OG image URL | External dependency | `app/views/events/show.html.erb` |
| Onboarding message HCB → Fuime | Brand identity | `app/views/events/show.html.erb` |

## M6: Tax Tracker

| Change | Why | Files |
|--------|-----|-------|
| Tax Tracker service | Compute net income, $400 threshold | `app/services/fuime/tax_tracker_service.rb` |
| Tax Tracker controller | /taxes page + CSV download | `app/controllers/fuime/taxes_controller.rb` |
| Tax Tracker page view | Full tax details + packet download | `app/views/fuime/taxes/show.html.erb` |
| Tax Tracker card | Home page summary card | `app/views/events/home/_tax_tracker.html.erb` |
| Added Tax Tracker card to home | Demo visibility | `app/views/events/show.html.erb` |
| Added Taxes nav item | Navigation | `app/helpers/events_helper.rb` |
| Tax routes | /taxes, /taxes/download | `config/routes.rb` |

## M7: Public Storefront

| Change | Why | Files |
|--------|-----|-------|
| Storefront controller | Public /b/:slug page | `app/controllers/fuime/storefronts_controller.rb` |
| Storefront view | Official badge, payment button, public ledger | `app/views/fuime/storefronts/show.html.erb` |
| Storefront route | GET /b/:slug | `config/routes.rb` |

## M8: Login Page Rebrand

| Change | Why | Files |
|--------|-----|-------|
| Login page HCB → Fuime | Brand identity | `app/views/logins/new.html.erb` |
| Login header HCB → Fuime | Brand identity | `app/views/logins/_header.html.erb` |
| Removed "What's HCB?" link | Brand identity | `app/views/logins/_footer.html.erb` |
| Removed right side image panel | Simpler login UI | `app/views/layouts/login.html.erb` |
| Logout page HCB → Fuime | Brand identity | `app/views/users/logout.html.erb` |
| User nav HCB → Fuime | Brand identity | `app/views/users/_nav.html.erb` |
| Removed HCB Wrapped promo | HCB-specific feature | `app/views/users/_nav.html.erb` |

## Render Deployment

| Change | Why | Files |
|--------|-----|-------|
| Added render.yaml Blueprint | Render deployment | `render.yaml` |
| Ruby version 3.4.7 → 3.4.9 | Match .ruby-version | `production.Dockerfile` |
| Active Storage default to local | No S3 required for initial deploy | `config/environments/production.rb` |

## Login + Email Delivery Fix (Render)

Root cause: `config/application.rb` built `smtp_settings` purely from
`Credentials.fetch(:SMTP, ...)` with no fallbacks. On Render only
`SMTP__PASSWORD` is `sync: false`, but `credentials.yml.enc` contains just
`secret_key_base` — so any unset SMTP var resolved to `nil`, producing
`address: nil` and `Errno::ECONNREFUSED ... for nil port 25`.

Because `LoginCodeService::Request` calls `deliver_now` inline, that SMTP
exception surfaced as a failed login, not merely a missing email. Both
reported symptoms were the same bug.

| Change | Why | Files |
|--------|-----|-------|
| SMTP defaults for Resend + integer port + `enable_starttls_auto` | Missing env vars no longer yield `address: nil`; String port can leave STARTTLS off | `config/application.rb` |
| Rescue delivery errors in login code service | SMTP outage returns a readable error via the existing `resp[:error]` path instead of a 500 on login | `app/services/login_code_service/request.rb` |
| Spec for unreachable SMTP | Regression cover for the login-breaks-on-mail-failure path | `spec/services/login_code_service/request_spec.rb` |
| Boot-time SMTP warning | Surfaces the misconfiguration in logs instead of as a buried request error | `config/initializers/smtp_check.rb` |
| Login code subject HCB → Fuime | Brand | `app/mailers/login_code_mailer.rb` |

Operator action required: set `SMTP__PASSWORD` to the Resend API key in the
Render dashboard for BOTH `fuime-web` and `fuime-worker`, and verify the
`fuime.com` domain in Resend so `no-reply@fuime.com` is an allowed sender.

## Mailer Host + Redis Fixes (Render)

Two further production bugs found after the SMTP fix, both diagnosed by running
`rails runner` one-off jobs against the live service.

**1. Missing mailer host.** SMTP was correctly configured (verified against
Resend: `address=smtp.resend.com port=587 user=resend pw_set=true`), but
`LIVE_URL_HOST` was unset. Mailer templates build absolute URLs, so rendering
raised `Missing host to link to!` *before* SMTP was contacted. Because login
codes send inline via `deliver_now`, this broke login itself.

**2. `REDIS_CACHE_URL` never set.** `config/cable.yml` and the production
`cache_store` both read `REDIS_CACHE_URL`, but `render.yaml` only provided
`REDIS_URL`. Both fell back to `redis://localhost:6379/1`. ActionCable failed
loudly — every `Turbo::Streams::ActionBroadcastJob` died with
`Redis::CannotConnectError` — which broke guardian invite emails
(`deliver_later`) and signed-in page rendering. The cache store failed silently
with `url: nil`.

| Change | Why | Files |
|--------|-----|-------|
| Mailer host falls back to `RENDER_EXTERNAL_HOSTNAME` | Render always injects it; removes dependence on a hand-set var | `config/environments/production.rb`, `config/application.rb` |
| Boot warning when no mailer host configured | Missing host breaks email at render time, not send time | `config/initializers/smtp_check.rb` |
| `REDIS_CACHE_URL` added to web + worker | cable.yml and cache_store read it | `render.yaml` |
| cable.yml / cache_store fall back to `REDIS_URL` | Works whether or not the Blueprint is re-synced | `config/cable.yml`, `config/environments/production.rb` |

Verified on production: login code emails accepted by Resend; both guardianship
mailers deliver; previously-failing broadcast jobs now report `done` with zero
`CannotConnectError`.

Note: `render.yaml` is a Blueprint — the `REDIS_CACHE_URL` entry only reaches
Render on a manual Blueprint re-sync. The code fallbacks make that optional.

## Homepage 500 + Error Visibility

**The homepage returned 500 on every request.** The exception was invisible
because `config.lograge.logger` pointed at Appsignal, which has no
`APPSIGNAL_PUSH_API_KEY` set — so request logs and stack traces went nowhere,
and the `ERR-xxxxxxxx` reference codes shown to users could not be traced.

Once lograge was pointed at stdout, the cause appeared immediately:

```
ActionView::SyntaxErrorInTemplate
app/views/static_pages/index.html.erb:241: unexpected 'end', ignoring it
```

An ERB comment tag ends at the *first* closing delimiter. The `<%#` used to
disable the announcement block was terminated by the very next line, so the
`<% if %>` / `<% end %>` inside the "commented" region still compiled. The
unmatched `end` broke the entire template — and with it, `/` and `/guardian`
(which is `guardianships#new`, routed via `path: "guardian"`).

| Change | Why | Files |
|--------|-----|-------|
| lograge → stdout unless Appsignal configured | Exceptions were invisible in `render logs` | `config/environments/production.rb` |
| Log exception class/message/backtrace via lograge | Make ERR- codes traceable | `config/environments/production.rb` |
| Log ERR- reference next to the exception | `render logs --text ERR-XXXXXXXX` finds the trace | `app/controllers/errors_controller.rb` |
| Rewrite broken ERB comment block | Stray `end` broke the homepage template | `app/views/static_pages/index.html.erb` |

Verified: all 9 `static_pages` views compile under Rails' Erubi handler
(`broken=0`); `/` and `/guardian` return 302 instead of 500; zero `status=500`
in the logs.

Note: `app/views/card_grants/transaction_index.html.erb` has a similar
`<%# <%= ... %>` pattern, but it leaves only stray text rather than an
unbalanced `end`, so it does not break that template. Left as upstream code
per Rule 6.

## Guardian Invite Submission 500

With request logging finally visible, submitting the invite form surfaced:

```
POST /guardian → 500
ActiveModel::UnknownAttributeError: unknown attribute 'guardian_email'
for Guardianship. (guardianships_controller.rb:17)
```

`guardian_email` is a form-only field used to find or create the guardian
User — it is not a column on `guardianships`. Passing the permitted params
straight into `Guardianship.new` raised on every submission. `/guardian/new`
rendered fine (200), so only the POST failed.

| Change | Why | Files |
|--------|-----|-------|
| Build record from `minor:` only; read guardian_email from params | `guardian_email` is not a model attribute | `app/controllers/guardianships_controller.rb` |
| `params.fetch` instead of `params.require` | Missing key returned 500 instead of a form error | `app/controllers/guardianships_controller.rb` |
| `formats: [:html]` on error re-renders | Form posts as turbo_stream; no turbo_stream template exists for `new` | `app/controllers/guardianships_controller.rb` |

Verified on production: the old constructor call still raises
`ActiveModel::UnknownAttributeError`, while the new flow creates the guardian,
saves the guardianship, and enqueues the invite (`NEW_FLOW=OK`, `enqueue=OK`).

## Guardian Link Host + Hack Club Branding Removal

**Guardian link.** A delivered invite pointed at `https://guardian/<token>` —
no host. This was an email generated *before* the `LIVE_URL_HOST` fix
deployed; with the mailer host set, `guardianship_url(token)` now correctly
produces `https://fuime-web.onrender.com/guardian/<token>` (verified on
production for positional, `id:`, and explicit-host forms). No code change
needed — old emails contain the bad link, new ones do not.

**Branding.** The signed-in homepage rendered an "Explore Hack Club" card grid
(Stardance, Macondo, Outpost, Hack Club Slack, Hack Clubs, Boba Drops) plus a
Hack Club teenager raffle promo.

| Change | Why | Files |
|--------|-----|-------|
| Stop rendering `_explore` | "Explore Hack Club" promo grid | `app/views/static_pages/index.html.erb` |
| Stop rendering `_teenager_raffle` | Hack Club raffle promo | `app/views/static_pages/index.html.erb` |

Partials left on disk per Rule 2, tagged `FUIME-DISABLED`.

The footer attribution ("Fuime is a fork of HCB by Hack Club (AGPL-3.0)")
**stays** — Rule 7 requires it.

Remaining `Hack Club` references live in marketing pages, PDF templates
(`verification_letter`, `fiscal_sponsorship_letter`, transfer confirmations),
`static_pages/branding`, and disabled modules — none render in the current
teen flow. A full sweep is Milestone 3 work.

## Production Data Reset (fresh state for demo)

The admin console showed inherited HCB seed state: $17,994,358.00 in
transactions, 15 organizations, and several 9999-count queues.

**What was deleted** (via `rails runner` on production, not a code change):
all canonical transactions / pending transactions / hcb_codes / fees /
ledger_items, 48 activity records, the 3 demo events (DevHacks, ExpensiCon,
Hack The Seas), and the `admin@bank.engineering` seed user.

**What was deliberately kept:**

- The **12 HCB system orgs** — `EventMappingEngine::EventIds` references them
  by hardcoded id (fee routing in `HcbCode`, `StripeServiceFee`, grant-fund
  qualifiers in `Disbursement`). Deleting them breaks the ledger, so they are
  hidden from the admin count instead.
- `bank@hackclub.com` (id 2891) — this is `User::SYSTEM_USER_ID`, required by
  the app, not a seed account.
- All three real user accounts.

**Gotchas hit** (worth knowing before any future reset):

- `TRUNCATE ... CASCADE` on ledger tables also empties `ledgers`, which is
  only populated by `Event#after_create :create_ledger`. Every surviving event
  had to have its primary ledger recreated (`missing_ledger=0` confirmed).
- `admin@bank.engineering` was `point_of_contact` on all 12 system orgs; the
  FK had to be reassigned (to `rushilchopra@gmail.com`) before deletion.
- `organizer_position_invites` must be deleted before `organizer_positions`.

| Change | Why | Files |
|--------|-----|-------|
| Exclude system orgs from Organizations badge | 12 inherited orgs aren't real Fuime businesses | `app/views/static_pages/admin_tools.html.erb` |
| Hide Airtable/identity cards | `admin_controller.rb:1789` returns 9999 when the Hack Club Airtable base is unreachable — permanently broken counters in this fork | `app/views/static_pages/admin_tools.html.erb` |

Verified: volume `$0`, org badge `0`, 0 transactions, 0 activities,
12/12 ledgers intact, admin_tools template compiles.

## Money Loop: Stripe → Ledger

`Fuime::PaymentWebhookHandler` was a stub — it logged incoming payments and
returned, with `# TODO: Create canonical pending transaction` where the ledger
write belonged. A test payment would succeed in Stripe and never appear on the
business's page.

Implemented using HCB's existing pipeline entry points (Rule 3 — feed the
ledger, never modify it):

```
RawPendingDonationTransaction  (narrowest legitimate "money in" source)
  -> CanonicalPendingTransaction   (callbacks create HcbCode + ledger item)
    -> CanonicalPendingEventMapping (assigns the line to the business)
```

Donation is the correct analogue: an outside party sending money into an org.
Because the HcbCode is created by the normal callbacks, receipts and comments
work on the resulting line.

Idempotency is keyed on the Stripe object id (`fuime_<id>`), so Stripe's
retries cannot double-post.

| Change | Why | Files |
|--------|-----|-------|
| Implement webhook → ledger | Payments never reached the ledger | `app/services/fuime/payment_webhook_handler.rb` |
| Guard `likely_event_id` | Fuime rows have no Donation record; shared pipeline would raise | `app/models/raw_pending_donation_transaction.rb` |
| Memo "Payment" for Fuime rows | These are customer payments, not donations | `app/models/raw_pending_donation_transaction.rb` |
| Fix missing icons | `inline_icon` reads SVGs off disk; `money-dollar-box` / `alert-triangle` don't exist and 500'd the storefront + tax tracker | `app/views/fuime/storefronts/show.html.erb`, `app/views/fuime/taxes/show.html.erb`, `app/views/events/home/_tax_tracker.html.erb` |
| Rebrand transparency banner | Customer-facing page said "This HCB organization…" | `app/views/application/_banner_container.html.erb`, `app/views/layouts/docs.html.erb` |

Verified on production: a simulated `checkout.session.completed` produced a
ledger line (`$45.00`, memo from the Stripe description, HcbCode present);
replaying the same event kept the count at 1; `/b/sunset-cookies` returns 200
showing a `$41.85` balance (net of the 4% fee) and a public ledger.

**Still required for a live payment:** `STRIPE__TEST__SECRET_KEY`,
`STRIPE__TEST__PUBLISHABLE_KEY`, and `FUIME_STRIPE_WEBHOOK_SECRET` are unset in
Render, so no real Checkout session can be created yet.

Audited all 137 `inline_icon` names across `app/views`: no missing icons.

## Production Hardening (real-user readiness)

Driven by the full sweep in `docs/fuime/PRODUCTION_READINESS.md`. This is the
work that turns a working demo into something that can face real teenagers and
real parents. Engineering blockers only — the legal items (§1.2 identity
verification, §1.5 money transmission, §1.6 CPA review) remain open and gate
launch independently of any code here.

### Guardianship is now an enforced control, not a redirect (§1.1, §1.2)

Previously `needs_guardian?` was consulted in exactly one place — a redirect
after profile creation. A teen could dismiss it and then create, own, and
transact on a business freely. Two further bypasses compounded it: `is_minor?`
returns **nil** when no birthday is recorded (falsy, so every guard passed), and
the under-13 COPPA validation only ran `if birthday.present?` — so omitting the
date of birth disabled both controls at once.

| Change | Why | Files |
|--------|-----|-------|
| `minor_or_unknown_age?` / `known_adult?` / `permitted_to_operate_business?` | Fail closed: unknown age is treated as a minor. `is_minor?` keeps its upstream tri-state so HCB code is unaffected | `app/models/user.rb` |
| Request-level `GuardianshipEnforcement` filter (deny-by-default allowlist) | A redirect on one happy path is a suggestion; this blocks every URL | `app/controllers/concerns/fuime/guardianship_enforcement.rb`, `app/controllers/application_controller.rb` |
| Gate `member?` / `manager?` in EventPolicy | Every write path resolves through these two, so one change covers ~40 predicates and any added later. Read access deliberately NOT gated | `app/policies/event_policy.rb` |
| Birthday required to finish onboarding (`:onboarding` context) | Closes the "skip the DOB field" bypass. Scoped to the user's own onboarding so invites, guardian stubs, and seeds still work | `app/models/user.rb`, `app/controllers/users_controller.rb` |
| `activation_blockers` / `activatable?`; `accept!` refuses unless guardian is a confirmed adult | A stub guardian with no birthday could previously sign as the responsible adult | `app/models/guardianship.rb`, `app/controllers/guardianships_controller.rb` |
| Consent record: agreement version, IP, user agent | "They clicked accept" is not evidence of informed consent | `db/migrate/20260801170000_*`, `..._170001_*`, `..._170002_*` |
| Invite token expiry (7 days) + `resend_invite!` | Invite links are bearer tokens over a minor's account; they never expired | `app/models/guardianship.rb` |
| `revoke!` records who and when | Withdrawing consent is a legal requirement and must be auditable | `app/models/guardianship.rb` |

### Money path (§1.3, §1.4)

| Change | Why | Files |
|--------|-----|-------|
| `STRIPE_MODE` env var; default `:test` everywhere incl. production | Upstream hardcoded `:live` in production, but only `STRIPE__TEST__*` keys exist — so every Stripe call in production read credentials that were never set | `app/services/stripe_service.rb`, `render.yaml` |
| Handle `payment_intent.succeeded` only; ignore `checkout.session.completed` | Both fire for one Checkout payment with different object ids, so keying idempotency on the object id **double-posted every payment** | `app/services/fuime/payment_webhook_handler.rb` |
| `fronted: false` | `fronted` means the platform advances spendable credit against unsettled money — backed by Hack Club's reserves upstream. Fuime has none, and Stripe is T+2 with refund/chargeback risk after | `app/services/fuime/payment_webhook_handler.rb` |
| Handle `charge.refunded` and `charge.dispute.created` | A refunded payment stayed on the ledger as income and inflated the family's tax number. Reversals are capped at the outstanding amount so cumulative refund events don't stack | `app/services/fuime/payment_webhook_handler.rb` |
| Refuse unsigned webhooks (503, not "accept anything") | This endpoint writes to business ledgers; an unverified event is an attacker-controlled ledger line | `app/controllers/fuime/webhooks_controller.rb` |
| `FUIME_STRIPE_WEBHOOK_SECRET` added to Render | Was never set, so production rejected **every** Stripe webhook | `render.yaml` |

### Data durability + boot safety (§1.7)

| Change | Why | Files |
|--------|-----|-------|
| `ACTIVE_STORAGE_SERVICE=amazon` + `S3__*` on web and worker | Default was `:local` with no persistent disk on Render — every deploy **permanently destroyed every uploaded receipt**, silently and unrecoverably | `render.yaml` |
| Boot-time safety check: raises on `:local` storage, half-configured live keys, or a hackclub.com host; warns on test mode and missing webhook secret | CLAUDE.md Milestone 2. Misconfiguration here is data loss or unauthorised money movement, not degraded service | `config/initializers/fuime_safety_check.rb` |

### Honest claims + privacy (§1.6, §2.2, §2.4)

| Change | Why | Files |
|--------|-----|-------|
| Tax threshold applied to **net earnings** (net profit x 92.35%), not raw net income | IRS Schedule SE. The $400 test bites at ~$433.14 of profit; businesses between $400 and $433 were told they owed when they may not | `app/services/fuime/tax_tracker_service.rb` |
| Income classification excludes transfers, owner deposits, refund/dispute reversals | Every positive ledger line counted as taxable income | `app/services/fuime/tax_tracker_service.rb` |
| Copy reframed from determinations to estimates; disclaimer + quarterly-estimates warning | Fuime is not a tax preparer and must not state obligations as fact | `app/services/fuime/tax_tracker_service.rb`, `app/views/fuime/taxes/show.html.erb`, `app/controllers/fuime/taxes_controller.rb` |
| Progress bar reads net earnings | It compared net income to $400 while the verdict used net earnings — the two disagreed | `app/views/fuime/taxes/show.html.erb` |
| Storefront: balance removed, owner name shown only for adult owners, tax figures never public | A minor's first name + live balance + ledger is a targeting profile. HCB's transparency page was built for nonprofit *organisations* | `app/controllers/fuime/storefronts_controller.rb`, `app/views/fuime/storefronts/show.html.erb` |
| Badge "Parent-signed account" → "Guardian on account" | Accepting an invite proves control of an email and a self-asserted birthday, not a verified parental relationship. Restore when §1.2 ships | `app/views/fuime/storefronts/show.html.erb` |
| Comment mailer `from`/`reply_to`/`Message-ID` moved off hcb.hackclub.com | Fuime users' replies were routed into Hack Club's inbound parser | `app/mailers/comment_mailer.rb` |
| `receipt_upload_email` returns nil unless `FUIME_RECEIPT_PARSE_DOMAIN` is set | Was advertising an hcb.hackclub.com address that delivered Fuime users' receipts to a third party | `app/models/hcb_code.rb`, `app/views/hcb_codes/show.html.erb` |
| Admin alert recipients from `FUIME_ENGINEER_EMAILS` | Was a hardcoded list of Hack Club staff | `app/mailers/admin_mailer.rb` |

### Disabled modules are actually blocked (§2.3)

Upstream money-out modules were "disabled" by not rendering nav links, leaving
~60 routes live to anyone who types a URL — and the people typing URLs here are
teenagers. Now blocked at the request level (admins exempt); nothing deleted,
per Rule 2.

| Change | Why | Files |
|--------|-----|-------|
| `DisabledModules` filter: ACH, checks, wires, disbursements, reimbursements, donations, card grants, G Suite, card issuing | Nav hiding is not enforcement | `app/controllers/concerns/fuime/disabled_modules.rb`, `app/controllers/application_controller.rb` |

Deliberately still enabled: invoices (Fuime's money-in), receipts, comments,
the ledger, transparency mode, admin console, auth.

### Secrets hygiene (§2.6)

| Change | Why | Files |
|--------|-----|-------|
| Removed the real-looking 64-hex `LOCKBOX` value | Anyone copying the example inherited a publicly-known encryption key | `.env.development.example` |
| `LIVE_URL_HOST` example no longer hcb.hackclub.com | Pointed local dev at Hack Club production (Rule 4) | `.env.development.example` |
| Documented the new Fuime env vars | Setup was undiscoverable | `.env.development.example` |

### Tests (§2.7)

Fuime previously had **zero** specs — no coverage on guardianship, payments,
taxes, or the storefront, despite Prime Directive #1. Added 68:

- `spec/models/guardianship_spec.rb` — activation preconditions, consent record, token expiry, revocation
- `spec/models/user_guardianship_spec.rb` — fail-closed age logic, COPPA floor, onboarding DOB requirement
- `spec/services/fuime/tax_tracker_service_spec.rb` — threshold arithmetic against hand-computed values, incl. the $400/$433 boundary
- `spec/services/fuime/payment_webhook_handler_spec.rb` — idempotency, no double-post, refunds/disputes, cumulative-refund capping
- `spec/controllers/fuime/guardianship_enforcement_spec.rb` — the control actually blocks, at request and policy level
- `spec/controllers/fuime/disabled_modules_spec.rb` — blocked list is real and doesn't over-reach

`spec/factories/user_factory.rb` now defaults users to adults (with `:minor`,
`:minor_with_guardian`, `:unknown_age` traits). Without this, every unrelated
spec would silently become a test of the guardianship gate.

---

## Parent/child roles, admin visibility, and the guardian agreement

### Role vocabulary (§3.x, Rule 6-compliant)

The `role` enum keeps upstream's values — `reader` / `member` / `manager` are
woven through policies, `OrganizerPosition.role_at_least?`, spending controls,
invites, and team filters, and renaming them would end our ability to merge
upstream fixes. Only the words a teenager or parent reads changed.

| Change | Why | Files |
|--------|-----|-------|
| New `RolesHelper` mapping manager→Owner, member→Team member, reader→Parent | Role names were rendered ad-hoc with `.capitalize` / `.humanize` / `.titleize` in five partials, so a rename would land half-applied | `app/helpers/roles_helper.rb` |
| Replaced every ad-hoc role render with `role_label` | Single source of truth | `organizer_positions/_organizer_position*.html.erb`, `organizer_position_invites/_organizer_position_invite.html.erb`, `_role_and_control_form.html.erb`, `organizer_position_mailer/role_change.html.erb` |
| Team filter tabs relabelled; `filter` **param values unchanged** | `EventsController` maps the param to a role enum value — only the tab text is Fuime's | `app/views/events/team.html.erb` |
| Rewrote the roles explainer, which was an HCB changelog post from March 2024 | Described a feature launch to HCB users, in HCB's vocabulary | `app/views/static_pages/roles.html.erb` |
| `helper :roles` added to `ApplicationMailer` | `role_change.html.erb` needs `role_label`; mailers only had `:application` and `:logo` | `app/mailers/application_mailer.rb` |

Deliberately NOT done: a real guardianship-derived "Parent" seat on an org. The
Parent role is a read-only view, not proof of guardianship — the actual legal
link is the `Guardianship` record. Noted so nobody later mistakes the seat for
the control.

### Admin user page (§5 — "no guardian revocation UI")

| Change | Why | Files |
|--------|-----|-------|
| `User#account_type` / `#account_type_label` / `#primary_guardianship` | `/users/:id/admin` could not answer "is this a parent or a kid?" — admins reverse-engineered it from a birthday and two association counts, which is how you revoke the wrong person's guardianship | `app/models/user.rb` |
| Guardianship panel: account type, age, status, guardian/wards, consent record, resend + revoke | Closes the §5 gap. A parent could not withdraw consent through any UI, though `revoke!` existed on the model | `app/views/users/_admin_guardianship.html.erb`, `users/edit_admin.html.erb` |
| `revoke` / `resend_invite` / `record` actions + policies | Revoke excludes the **minor** by design: a teen must not be able to remove their own supervision | `guardianships_controller.rb`, `guardianship_policy.rb`, `config/routes.rb` |

`:show` and `:accept` stay token-addressed (a guardian follows them from email
before having an account); the three new actions are id-addressed and
authenticated.

### Guardian agreement (in-app, no DocuSeal)

HCB's `Contract` machinery is DocuSeal-backed, which needs a third-party
credential Phase 0 forbids (Rule 4), so the guardian agreement is in-app.

| Change | Why | Files |
|--------|-----|-------|
| Versioned agreement text as a partial per version | The schema already stored `agreement_version` / `_ip` / `_user_agent` / `_signed_at`, but no agreement text existed anywhere — "Accept & Sign" was a JS `confirm()` | `app/views/guardianships/agreements/_2026_08_01_v1.html.erb` |
| `Guardianship.agreement_partial_for` resolves a version to its file | A guardian who signed v1 must always see v1, not today's terms. Version strings come from the DB, so the slug is allowlisted (`/\A[a-z0-9_]+\z/`) before being interpolated into a path | `app/models/guardianship.rb` |
| Accept page renders the agreement + a checkbox, re-checked server-side | `required` is a client-side hint; consent is the entire legal product of the action | `guardianships/show.html.erb`, `guardianships_controller.rb` |
| `record` page — permanent, re-readable proof of what was signed | Consent you cannot review is not meaningful consent. Stays readable after revocation | `app/views/guardianships/record.html.erb` |

**Bug fixed:** `guardianships.revoked_by_id` and its foreign key shipped in
migration `20260801170001` with **no `belongs_to :revoked_by`**, so any
`guardianship.revoked_by` call raised `NoMethodError`. Added the association
(`optional: true`) and refreshed the stale schema annotation on the model.

### Tests

- `spec/models/user_account_type_spec.rb` — classification incl. fail-closed unknown age and guardian-before-teen ordering
- `spec/models/guardianship_agreement_spec.rb` — version resolution, path-traversal rejection, historical versions, `revoked_by`
- `spec/policies/guardianship_policy_spec.rb` — added `#record?` coverage

**Also fixed:** two `return_to` redirects pointed at `accept_guardianship_path`,
which is POST-only — a guardian who signed out, or who had to go add a date of
birth first, would be GET-redirected there and 404. Both now return to the
invite page.

## Airtable Removal (HCB admin is the only system of record)

Upstream HCB mirrored applications, user PII, and ops queues into Hack Club's
Airtable bases via the `airrecord` gem. Fuime reviews business applications
entirely in the HCB admin console, so Airtable is gone rather than disabled.

**Why removal, not a feature flag:** the five table constants in
`config/initializers/airrecord.rb` were *hardcoded Hack Club base IDs*. Left in
place, any `AIRTABLE` credential entering the environment would have made this
fork read and write Hack Club's production Airtable — a Prime Directive 4
violation waiting on a single env var. Deleting the initializer removes the
possibility, not just the default.

Airtable was only ever a mirror: approve/reject/activate already operated on
Postgres `aasm_state`, and the admin list at `admin#applications` already
queried `Event::Application` directly. Nothing about the review workflow moved.

| Change | Why | Files |
|---|---|---|
| Deleted `airrecord` gem + the 5-table initializer | Hardcoded Hack Club base IDs; see above | `Gemfile`, `Gemfile.lock`, `config/initializers/airrecord.rb` |
| Deleted the 3 sync jobs and the nightly cron | Mirror had no consumer in Fuime | `app/jobs/event/*_airtable*.rb`, `app/jobs/event/sync_to_airtable*.rb`, `config/schedule.yml` |
| Dropped the `after_commit :schedule_airtable_sync` hook | Every application save enqueued a doomed outbound job | `app/models/event/application.rb` |
| Removed `set_airtable_status` / `sync_to_airtable` / `airtable_record` / `airtable_url` | Writers to a mirror that no longer exists | `app/models/event.rb`, `app/models/event/application.rb`, `app/controllers/events_controller.rb` |
| Removed the `airtable` redirect action, route, and policy method | Pointed at a Hack Club Airtable record | `app/controllers/event/applications_controller.rb`, `config/routes.rb`, `app/policies/event/application_policy.rb` |
| Removed `event_new/create_from_airtable` | Orgs come from approving an application; `event_create` (manual) already exists | `app/controllers/admin_controller.rb`, `config/routes.rb`, `app/views/admin/event_new_from_airtable.html.erb`, `app/views/admin/events.html.erb` |
| Removed `airtable_task_size` + all `*_airtable` pending-task badges | Each badge was a live authenticated call to Hack Club's Airtable API on admin dashboard load | `app/controllers/admin_controller.rb` |
| Removed `airtable_info` / `link_to_airtable_task` (12 Hack Club base IDs) | Hack Club perk queues with no Fuime equivalent | `app/helpers/static_pages_helper.rb` |
| Command bar: "Applications (Airtable)" → in-app `/admin/applications`; dropped 8 Hack Club perk entries | Admin actions are all in-app now | `app/javascript/components/command_bar/actions.js`, `app/views/application/_command_bar.html.erb` |
| Also removed `hackathons_task_size` | Orphaned with the badge block, and called `dash.hackathons.hackclub.com` with TLS verification disabled | `app/controllers/admin_controller.rb` |

### Behaviour changes (not just deletions)

- **Submission page admin panel** showed Airtable ID / status / last-synced.
  Now shows application ID, `aasm.human_state`, and `submitted_at` — the real
  Postgres state, which is strictly more accurate than the mirror ever was.
- **Contract reminder job** skipped reminders when the Airtable status was
  "Interview Scheduled"/"Invited to Interview". Interview state existed *only*
  in Airtable and has no Postgres equivalent, so the check is gone and reminders
  always send. Left as-is, `airtable_record["Status"]` would have raised
  `NoMethodError` on nil and killed every contract reminder.
- **`UserService::SyncWithLoops`** sent teenagers' legal name, date of birth and
  home address to a Hack Club Airtable base, and only adults to Loops. Since
  every Fuime user is a teenager, that was the hot path *and* the worst leak.
  All users now sync to Loops; `userGroup` is `"Teen"`/`"Adult"`, source `"Fuime"`.
- **`OrganizerPositionInvite#send_contract`** prefilled the contract description
  from Airtable's "Tell us about your event". Now uses `event.description`.
- **`Event#onboarding_scheduling_link`** returned a Hack Club onboarder's
  scheduling link; stubbed to `nil` (Fuime has no onboarding calls).
- **G Suite waitlist** check (`GWaitlistTable`) now `false`; G Suite is a
  Milestone 5 DISABLE target anyway.

### Tests

- `spec/models/event/application_spec.rb` — rewritten: the file previously tested
  only the Airtable sync. Now asserts saving enqueues **no** background job and
  that `Event::ApplicationSyncToAirtableJob` is undefined, so the outbound sync
  cannot be reintroduced silently.
- `spec/controllers/organizer_position_invites_controller_spec.rb` — dropped the
  `ApplicationsTable` stub; only Docuseal is stubbed now.
- `bundle exec rails zeitwerk:check` passes (whole app eager-loads), RuboCop
  clean on all touched files.

### Known remaining Hack Club endpoints (NOT part of this change)

- `disputed_transactions_airtable_form_url` (`app/helpers/hcb_code_helper.rb`)
  and `paypal_transfers_airtable_form_url` (`app/helpers/events_helper.rb`) send
  users to `forms.hackclub.com`. Despite the names these hit Hack Club's form
  host, not the Airtable API, and the dispute flow is live and user-facing —
  replacing it is its own task.
- `pending_identity_vault_verifications_task_size` calls
  `identity.hackclub.com`. Already `FUIME-DISABLED` in the admin_tools view, but
  the method remains.

## Loops.so Contact Sync Removal (Resend is the only email service)

Fuime already sends **all** transactional email through Resend via SMTP
(`config/application.rb` defaults to `smtp.resend.com`). Loops.so was never an
email sender in this codebase — it was a separate **marketing-CRM contact sync**
that pushed user profiles outbound and subscribed people to a mailing list.

**Why not "port Loops to Resend":** they are not equivalent services. Resend
Audiences stores only email, first name, last name, and unsubscribe status — it
has no custom fields. Most of what this sync pushed (birthday, last-seen,
last-login, billing address, `hasActiveOrg`, `hasCardGrant`, mailing-list
segmentation) has nowhere to land in Resend. Rather than ship a lossy port of a
CRM Fuime does not use, the sync is removed. Resend keeps doing what it already
does: sending the actual mail.

This also closes the last outbound path for teen PII. The Airtable removal above
had already rerouted teenagers' legal name / date of birth / home address from
Hack Club's Airtable into Loops; now that data does not leave Postgres at all.

| Change | Why | Files |
|---|---|---|
| Deleted `UserService::SyncWithLoops` | Pushed name, birthday, address, last-seen/login and org+card flags to Loops | `app/services/user_service/sync_with_loops.rb` |
| Deleted `User::SyncUserToLoopsJob` and `User::SyncToLoopsJob` | Per-user and nightly-backfill wrappers with nothing left to call | `app/jobs/user/sync_user_to_loops_job.rb`, `app/jobs/user/sync_to_loops_job.rb` |
| Removed the `user_sync_to_loops_job` cron (daily 07:00) | Walked **every** user and synced each one outbound | `config/schedule.yml` |
| Removed `after_update :queue_sync_with_loops_job, if: :verified?` and its method | Every verified-user update enqueued an outbound sync | `app/models/user.rb` |
| Deleted `spec/models/user_loops_sync_spec.rb` | Tested only the enqueue-gating of a job that no longer exists | `spec/models/user_loops_sync_spec.rb` |

**Kept deliberately:** the `users.subscribed_to_loops_at` column. Prime Directive 5
is new-migrations-only, and dropping a column is irreversible; it is now simply
unread. `was_onboarding?` also stays — `send_onboarded_email` still uses it.

`LOOPS` / `LOOPS__MAILING_LIST` credentials are now referenced nowhere in the app.

### Tests

- `bundle exec rails zeitwerk:check` passes (whole app eager-loads).
- `config/schedule.yml` parses; 65 jobs remain, none referencing Loops or Airtable.
- `spec/models/user_spec.rb` + `spec/models/user_account_type_spec.rb`: 72 examples, 0 failures.
- RuboCop on `app/models/user.rb`: the 2 remaining `Layout/ExtraSpacing` offenses
  (lines 128–129, guardianship associations) are **pre-existing** — verified
  identical on a clean stash — and were left alone.

## Auth: Security Keys, Phone Verification, Email Verification

**Security keys were broken in production.** WebAuthn validates the browser's
origin against `config.allowed_origins`, which was built from `LIVE_URL_HOST`.
That variable is unset on Render, so the allowed origin was the bare string
`"https://"` and every registration and sign-in attempt failed.

`rp_name` was also still `"Hack Club Bank"` — the name the browser/OS shows in
the passkey prompt, so it was user-visible branding.

**Phone verification hidden.** SMS login codes and phone 2FA go through Twilio
Verify. `TWILIO__SMS_VERIFY__*` are unset, so "verify your phone number" could
only ever fail. Gated behind `phone_verification_available?`; setting the
Twilio credentials restores the UI automatically. The phone *field* remains, so
a number can still be stored.

**Email verification: none exists.** There is no email-verification flow in
this codebase and no mailer for one. `User#verified` is set in
`LoginsController#complete` when a login completes — receiving the login code
*is* the verification. Nothing was missing or misdelivered.

| Change | Why | Files |
|--------|-----|-------|
| WebAuthn origin falls back to `RENDER_EXTERNAL_HOSTNAME` | `LIVE_URL_HOST` unset ⇒ origin `"https://"` ⇒ all keys fail | `config/initializers/webauthn.rb` |
| `rp_name` → "Fuime" | Shown in the OS passkey prompt | `config/initializers/webauthn.rb` |
| `phone_verification_available?` helper | Single switch for all phone UI | `app/helpers/users_helper.rb` |
| Gate SMS/2FA card, warning, and modals | Twilio unconfigured; controls could not work | `app/views/users/edit_security.html.erb`, `app/views/users/edit.html.erb` |
| "Sign in to HCB" → Fuime | Branding on the security page | `app/views/users/edit_security.html.erb` |

Verified on production: `allowed_origins=["https://fuime-web.onrender.com"]`,
`rp_name="Fuime"`, challenge generation succeeds, both settings templates
compile, zero 500s.

Note: keys registered against the Render hostname stop working if the site
moves to a custom domain — WebAuthn credentials are bound to the RP ID. Both
hosts are listed once `LIVE_URL_HOST` is set, but existing keys must be
re-registered after a domain change.

## Canonical Domain: fuime.com

`LIVE_URL_HOST=fuime.com` is set on both services, so mailer links, route
URL generation, WebAuthn origins, and markdown link handling all follow it.

`fuime-web.onrender.com` stays resolvable (Render owns that DNS), so instead
of serving the app there, `CanonicalHost` middleware 301s it to fuime.com.
That leaves one address for search, cookies, and WebAuthn.

Middleware rather than a controller filter, so it also covers routes that skip
ApplicationController's callbacks. Path and query string are preserved.

**Deliberately exempt** — these must answer on any hostname:
- `/up` — Render probes the health check on the internal hostname. Redirecting
  it fails the check and takes the service down.
- `/fuime/webhooks/stripe` — a 301 on a POST can drop the body, and Stripe's
  signature covers the original request. The endpoint verifies its own
  signature, so leaving it reachable is safe.

The middleware only activates when `LIVE_URL_HOST` is set AND differs from
`RENDER_EXTERNAL_HOSTNAME`, so it cannot redirect to itself in a loop.

| Change | Why | Files |
|--------|-----|-------|
| `CanonicalHost` middleware | Old URL served a full second copy of the app | `app/middleware/canonical_host.rb`, `config/application.rb` |
| Rebrand SEO meta tags | Every page shipped HCB nonprofit marketing copy and a hardcoded `og:url` of `hcb.hackclub.com` | `app/views/application/_seo_meta_tags.html.erb` |
| Disable brand download menu | `/brand/fuime-logo-{light,dark}.png` never existed; the links 404'd on the public storefront | `app/views/application/_logo.html.erb` |

Verified: old host 301s in a single hop with path+query intact; `/up` still
200 on the old host; fuime.com serves without redirecting; `og:url` is
`https://fuime.com/`; zero `hcb.hackclub.com` references in storefront HTML.

**Before launch:**
- Add real logo PNGs to `public/brand/` and restore the download menu.
- Replace the social image with a 1200x630 card (currently reuses
  `apple-touch-icon.png`, which exists but is small and square).
- WebAuthn credentials bind to the domain. `allowed_origins` lists both hosts,
  but any key registered on the Render hostname must be re-registered on
  fuime.com. Currently zero keys exist, so there is nothing to migrate.

## Regression coverage: impersonation activity feed

The fix in `189cdfeab` (dashboard 500 after impersonating an unverified user)
landed without a spec. Added one, since the failure mode is high blast radius:
the partial renders inside the dashboard activity feed, so a single
unrenderable row 500s every load of `/` for the admin.

| Change | Why | Files |
|--------|-----|-------|
| Add view spec for the session-create activity partial | The nil-user crash had no test pinning it and could silently return | `spec/views/public_activity/user_session/create_spec.rb` |

Verified by reverting the guard to `activity.trackable.user.name`: 3 of 5
examples fail with the original `undefined method 'name' for nil`. Restored the
guard; all 5 pass, plus the existing `spec/requests/users/unimpersonate_spec.rb`.

Notes for future sessions:
- `spec/rails_helper.rb:21` sets `PublicActivity.enabled = false` suite-wide, so
  any spec asserting on activity records must wrap them in
  `PublicActivity.with_tracking { ... }`.
- Tested at the view layer, not through `StaticPagesController`: the dashboard
  layout requires a compiled `bundle.js`, which the test environment does not
  build, so a `render_views` controller spec fails on the asset pipeline before
  reaching the partial.
- `user(allow_unverified: true)` resolves an unverified target's real name, so
  the `|| "an account"` fallback only fires for a session with no user row at
  all. Both branches are covered.
- `SessionSupport#create_session` writes `cookies.encrypted[...]` with an
  options hash, which only controller-spec cookie jars accept — it does not work
  in `type: :request` specs.

## 2026-08-01 — Milestone 3: surface rebrand (`fuime/m3-surface-rebrand`)

User-facing identity becomes Fuime; internals untouched per Rule 6. 336 files.

| Change | Why | Files |
|---|---|---|
| `hcb@hackclub.com` → `support@fuime.com` (62 sites) | Support mail was routed to Hack Club's inbox. Matches the existing `ApplicationMailer::OPERATIONS_EMAIL` convention already used by the guardianship code | `app/views`, `app/mailers`, `app/models`, `app/api`, `app/services`, `app/controllers`, `app/mailboxes`, `app/jobs` |
| `help_email` reads `OPERATIONS_EMAIL`; `help_phone` removed | Single source of truth. The phone number was Hack Club's support line — routing Fuime users there sends them to another org's desk. Removed rather than re-pointed; Fuime has no line | `app/helpers/application_helper.rb`, `app/views/layouts/apply.html.erb` |
| Standalone `HCB` → `Fuime` in display text (703 sites) | Brand surface. Applied only to the bare uppercase word; `hcb_code`, `HcbCode`, `hcb_*` helpers and `*.hcb.hackclub.com` domains excluded by the pattern and verified intact afterwards (2181 `hcb_code` refs still present) | `app/views`, `app/mailers` |
| Static location maps gated behind `STATIC_MAP_URL`, default off | **Privacy leak.** `maps.hackclub.com` is a private Hack Club Vercel project; every session list and login-notification email shipped the user's lat/long to another org's infrastructure on render. Now returns nil and callers omit the map (Prime Directive 4) | `app/helpers/application_helper.rb`, `app/helpers/stripe_cards_helper.rb`, `app/views/users/_user_session.html.erb`, `app/views/users/_oauth_authorization.html.erb`, `app/views/user/session_mailer/new_login.html.erb` |
| Login-alert security link → `settings_security_url` | Pointed at `hcb.hackclub.com/my/settings/security` — sent Fuime users to a different company's site to secure their account | `app/views/user/session_mailer/new_login.html.erb` |
| Removed "see how we do X on HQ!" promo captions (8 sites) | Linked into Hack Club's live production orgs. No Fuime equivalent exists, so removed rather than repointed | `app/views/events/*`, `app/views/invoices/index.html.erb`, `app/views/my/cards.html.erb` |

### Reverted mid-pass — do not redo

The blanket `HCB → Fuime` pass rewrote text where "HCB" named the *upstream
project* or Hack Club's *legal entity*. Both were correct before and false
after. Restored verbatim:

- **Attribution** (Rule 7, AGPL): `app/views/application/_footer.html.erb`,
  `app/views/layouts/_head.html.erb`, `app/views/layouts/mailer/_footer.html.erb`
  had become "Fuime is a fork of **Fuime** by Hack Club". These three lines name
  the upstream project and must never be rebranded.
- **Legal disclosure** (12 mailers): "fiscally sponsored by The Hack Foundation
  (d.b.a. **Fuime**), a 501(c)(3) nonprofit (EIN: 81-2908499)" asserted Fuime is
  a d.b.a. of Hack Club's charity and claimed their EIN. Restored to
  "d.b.a. Hack Club".

Lesson: a find-and-replace over brand strings cannot distinguish "our product"
from "the upstream project" or "the sponsoring legal entity". Audit any such
pass for proper nouns and legal text before trusting it.

### Still outstanding (NOT done in this pass)

- **~90 `Hack Club` literals and the fiscal-sponsorship copy remain.** These
  describe a 501(c)(3) fiscal-sponsorship product Fuime is not — the FAQ at
  `app/views/contract/parties/_fs_contract_faq.html.erb`, the marketing pages
  under `app/views/marketing/`, and the contract mailers. Rewriting them is a
  product/legal decision about what Fuime actually offers, not a string swap.
- `help.hcb.hackclub.com` article links, `blog.hcb.hackclub.com`,
  `graph.hcb.hackclub.com`, and `cdn.hackclub.com/rescue` still point upstream.
- Logos/favicons not swapped; `docs/fuime/BRAND_STRINGS.md` not yet written.

### Verification

Baseline measured from a clean worktree at `16a003485` (**not** the working
tree — mounting the edited tree invalidates the comparison):

| Scope | Baseline @ `16a003485` | After this change |
|---|---|---|
| `spec/views spec/mailers spec/helpers` | 37 examples, **19 failures** | 37 examples, **18 failures** |

Failure sets diffed by example id: **zero new failures.** The one fixed example
is `spec/views/public_activity/user_session/create_spec.rb:107`, from
uncommitted work already in the tree, not from this pass.

Most baseline failures are environmental — `cannot load such file -- sassc` in
the mailer specs' `stylesheet_link_tag`. The test image is missing that gem;
this is the toolchain problem `known-failures.md` describes, still unresolved.

All 303 modified ERB templates compile through Rails' own ERB handler. Three
layouts report "Invalid yield" both before and after the change — an artifact of
compiling a layout outside a render context, confirmed against pristine copies.

## 2026-08-01 — Milestone 3 (cont.): contract flow, FAQ, and marketing copy

| Change | Why | Files |
|---|---|---|
| DocuSeal template id now `ENV["FUIME_DOCUSEAL_TEMPLATE_ID"]`, unset by default; six hardcoded per-plan ids removed | Upstream served template 487784 (and five others) from **Hack Club's** DocuSeal account — their real fiscal sponsorship agreements. The flow was live, so a teen or guardian could sign another organization's binding legal document | `app/models/event/plan.rb`, `app/models/event/plan/*.rb` |
| `contract_available?` guards; flow completes with no contract | Without a template, applications stalled in `submitted` forever and `mark_approved`/`activate_event!`/`agreement` raised `NoMethodError` on nil | `app/models/event/application.rb`, `app/models/organizer_position_invite.rb`, `app/controllers/event/applications_controller.rb` |
| Contract FAQ rewritten for Fuime | Explained 501(c)(3) sponsorship, IP assignment to Hack Club's EIN, and IRS Determination Letters — beside a live signature field | `app/views/contract/parties/_fs_contract_faq.html.erb` |
| Onboarding videos behind `FUIME_ONBOARDING_VIDEO_IDS`, empty default; step auto-skips | A mandatory step titled "Watch Fuime's onboarding videos" played Hack Club's videos about HCB's rules | `app/models/event/application.rb`, `app/views/event/applications/videos.html.erb`, `app/controllers/event/applications_controller.rb`, `app/views/contract/party_mailer/notify_signee.html.erb` |
| Cosigner email rewritten | The parent-facing email claimed 501(c)(3) status, cited Hack Club's founding and real customer orgs as Fuime's, and advertised four features Fuime blocks at the request level | `app/views/contract/party_mailer/notify_cosigner.html.erb` |
| "…but will not have access or control" → guardians *can* see activity | Directly contradicted the Fuime guardian agreement ("You can see everything… cannot be turned off by the minor"). The application form was telling teens the opposite of what their guardian signs | `app/views/event/applications/{personal_info,show,edit}.html.erb` |
| `orpheus@hackclub.com` → `parent@example.com` (7 sites) | Placeholder emails pointed at a Hack Club address | `app/views/**` |
| "fiscal sponsorship agreement" → "the Fuime agreement"; remaining display `HCB` → `Fuime` in controllers/models/helpers/services/jobs | Copy surface my first pass didn't reach (it covered views/mailers only) | ~40 files |
| Testimonials, funder team, and funder marquee emptied | Real named people (Jasmine Sun, Isaac Sevier, Richard Littauer) quoted about HCB; three Hack Club staff shown as Fuime's team; Ford/Omidyar/Hewlett/Sloan/SoftBank/Founders Fund logos under "Major funders already back organizations on Fuime" — false, and on an indexable page | `app/helpers/marketing_helper.rb`, `app/views/marketing/funders.html.erb` |
| `/for/funders*` FUIME-DISABLED (redirect for humans, 404 otherwise) | JSON-LD declared `"legalName": "The Hack Foundation"` with `taxID: 81-2908499`, telling search engines Fuime *is* Hack Club's 501(c)(3). Public, indexable, and orphaned — nothing in the app links to it | `app/controllers/marketing_controller.rb`, `spec/requests/marketing_spec.rb` |

### Ledger regression — caught pre-commit, worth reading before the next sweep

Applying the `HCB → Fuime` word replacement to `.rb` files corrupted ledger
internals, because `HCB` is not only a brand there — it is a **stored data
prefix**. The sweep rewrote:

- `TransactionGroupingEngine::Calculate::HcbCode::HCB_CODE = "HCB"` → `"Fuime"`
  — the prefix every HCB code in the database is built from. This alone
  orphaned all existing ledger data and broke 10 `statement_of_activity` specs.
- `ilike 'HCB-000%'`, `memo ~ '.*HCB-\w{5}.*'`, `CONCAT('HCB-300-', ...)` and
  ~30 similar SQL literals — scopes that would silently match **nothing**.
- `statement_descriptor: "HCB-#{short_code}"` — the text printed on a
  customer's bank statement for real Stripe payouts.
- `'%COLUMN*THE HACK HCB-SWEEP%'` — a literal bank memo string.

Every ledger-critical file was restored to HEAD and verified byte-identical:
`hcb_code.rb` (grouping engine), `canonical_transaction.rb`,
`canonical_pending_transaction.rb`, `hcb_code.rb`, `transaction.rb`,
`statement_of_activity.rb`, `ledger/item.rb`.

One instance of this bug **shipped in the previous commit** (`b9c5e2b6e`):
`app/views/admin/unknown_merchants.html.erb` linked to `hcb_code_path("Fuime-600-…")`,
a code that cannot resolve. Fixed here.

Rule for future passes: before replacing `HCB` in a `.rb` file, check whether
the literal is *compared against or written to the database*. `HCB-` followed by
digits, an interpolation, or `\w{5}` is data, never branding. Rule 3 covers more
than the pipeline classes — it covers the string constants they build codes from.

### Verification

Same scope, clean-worktree baseline at `33b11bfb8`:

| Scope | Baseline | After |
|---|---|---|
| `spec/models/event spec/views spec/mailers spec/helpers spec/requests` | 161 examples, **51 failures** | 143 examples, **8 failures** |

Failure sets diffed by example id: **zero new failures.** The example-count drop
is the 22 upstream funders-page examples replaced by 4 that pin the disabled
state (including one asserting Hack Club's EIN and legal name cannot reach a
visitor).

### Still outstanding

- **DocuSeal is wired but not set up.** It needs a Fuime DocuSeal account, the
  `DOCUSEAL` + webhook credentials, and — the real blocker — an actual Fuime
  agreement document. Drafting that is a legal task, not a code change
  (CLAUDE.md puts the merchant-of-record structure in Phase 2). Until
  `FUIME_DOCUSEAL_TEMPLATE_ID` is set, no one signs anything.
- `static_pages/branding.html.erb` still describes fiscal sponsorship, restricted
  funds, and Column backing.
- `documents/fiscal_sponsorship_letter.pdf.erb`, `verification_letter.pdf.erb`,
  and `events/termination.pdf.erb` are unreviewed legal documents.
- `help.hcb.hackclub.com` / `blog.hcb.hackclub.com` / `graph.hcb.hackclub.com`
  links, and `cdn.hackclub.com` assets (fonts, images) still load from Hack Club.
- Logos/favicons partially done; `docs/fuime/BRAND_STRINGS.md` still not written.

---

## Application flow: unblock submission and finish the rebrand (2026-08-01)

The apply flow could not be completed by the users Fuime exists for. Three
independent defects, two of them hard blockers.

### 1. Guardianship enforcement deadlocked the application flow (hard blocker)

**Files:** `app/controllers/concerns/fuime/guardianship_enforcement.rb`

`GuardianshipEnforcement` is a deny-by-default filter: any signed-in user who is
a minor (or whose age is unknown) without an *accepted* guardianship is
redirected to `/guardian/new`. `event/applications` was not on the allowlist, so
every page of the apply flow bounced.

That is a closed loop for Fuime's core user. A teen cannot apply without an
active guardianship, and the application *is* where the parent's email is
collected and the agreement is sent — so they cannot obtain one either. The
platform's primary onboarding path was unreachable for 13–17 year olds.

Allowlisted `event/applications`, `event/affiliations` (the affiliations subform),
`contracts`, and `contract/parties` (signing the agreement that produces the
guardianship). The control is **not** weakened: `events` stays blocked,
`EventPolicy` still denies writes to an unguarded minor, and `activate_event!`
still requires the signed contract. A teen can now fill in an application but
still cannot operate a business until a guardian actually signs.

### 2. `teen_led` was never persisted, so no teen could submit (hard blocker)

**Files:** `app/controllers/event/applications_controller.rb`

The intro screen's "Are you under 18?" radio is rendered by `form_with model:`,
so it posts as `event_application[teen_led]`. `create` read only the bare
`params[:teen_led]`, which was always nil — every application was created
`teen_led: false`.

Consequence: teens were silently routed down the *adult* branch of
`application_ready_to_submit?`, which additionally requires `planning_duration`,
`team_size`, `annual_budget_cents`, and `committed_amount_cents`. The teen form
never renders those four fields, so they could never be filled — the submit
button stayed disabled forever with no explanation. Reproduced and pinned in
`spec/controllers/event/applications_spec.rb`.

`create` now reads the nested field, still accepting the bare param used by the
post-sign-in `start` redirect.

### 3. The submit gate gave no reason for refusing

**Files:** `app/models/event/application.rb`, `app/views/event/applications/review.html.erb`

`may_mark_submitted?` returns only a boolean, so the review page disabled the
button and pointed at a summary that marks missing fields but omits cross-field
rules entirely. Added `Event::Application#submission_blockers`, which returns
human-readable labels for each unmet requirement including the disallowed-country
and cosigner-email-collision rules. The review page renders them as a checklist.

`application_ready_to_submit?` and `submission_blockers` now share one
`required_submission_fields` list, so the displayed checklist and the actual gate
cannot drift apart — pinned by a spec asserting the two agree.

### 4. Residual Hack Club branding in the apply flow

Rule 6 respected throughout: user-facing strings only, no class/table/route renames.

| File | Change |
|---|---|
| `applications/_summary.html.erb` | "No affiliations added for any VEX teams, FIRST teams, or Hack Club chapters" → "No affiliations added" |
| `applications/project_info.html.erb` | `https://hackclub.com` placeholder → `https://mayasartprints.com` |
| `applications/edit.html.erb` | `hackclub.com` placeholder; "Project name"/"Leosia Hacks" → business framing; nonprofit "charitable purpose" description → "What does your business do?"; "applied for fiscal sponsorship with Fuime" → "used Fuime before" |
| `applications/show.html.erb` | "fiscal sponsorship agreement" → "Fuime agreement"; fixed "your contact" → "your contract" typo |
| `application_mailer/confirmation.html.erb` | "Fuime, Hack Club's fiscal sponsorship program" → "the financial platform for teen-run businesses"; "Fuime Fiscal Sponsorship Agreement" → "Fuime agreement" |
| `application_mailer/under_review.html.erb` | same rebrand; removed P.S. linking `hackclub.com/fiscal-sponsorship/directory` |
| `application_mailer/approved.html.erb` | "activate your organization"/"Fiscal Sponsorship Agreement" → "activate your business"/"Fuime agreement" |
| `application_mailer/incomplete.html.erb` | removed "Learn more about Fuime's features" → `hackclub.com/fiscal-sponsorship` |
| `application_mailer/activated.html.erb` | removed the tag-conditional block promoting Hack Club's hackathon guide, Discord bot, and club toolbox; dropped the donation-page bullet (donations are a disabled module) |

**Also fixed a latent crash** in `activated.html.erb`: it called
`@application.contract.document` unguarded. With no DocuSeal template configured
(the current state — see "Still outstanding") `contract` is nil, so activating an
application would raise. Now guarded on `contract&.document`.

### Verification

Docker, clean-worktree baseline at `d7645cf4b` vs. working tree, same scopes,
failure sets diffed by example id:

| Scope | Baseline | After |
|---|---|---|
| `spec/models spec/controllers spec/policies spec/mailers` | 1390 examples, **38 failures** | 1409 examples, **38 failures** |
| `spec/requests spec/jobs spec/services spec/helpers spec/views` | 512 examples, **14 failures** | 512 examples, **14 failures** |

**Failure sets are identical — zero regressions.** The 38 and 14 are pre-existing
(ACH, payroll/DocuSeal, wires, G Suite, invoices, FIRST, logins). The +19 examples
are the new application specs, all passing.

New specs: `spec/controllers/event/applications_spec.rb` (7), additions to
`spec/models/event/application_spec.rb` (10) and
`spec/controllers/fuime/guardianship_enforcement_spec.rb` (2).

## 2026-08-02 — Milestone 3 (close-out): the rest of the brand surface (`fuime/m3-finish-brand-sweep`)

Closes the three items the previous M3 pass recorded as outstanding (residual
`Hack Club` literals, upstream `hcb.hackclub.com` links, missing
`BRAND_STRINGS.md`) and, in the process, four things that were worse than
branding. `docs/fuime/BRAND_STRINGS.md` is the full classification; this is the
change log.

### Documents that made claims Fuime cannot make

| Change | Why | Files |
|---|---|---|
| `fiscal_sponsorship_letter` + `verification_letter` routes removed; Documents-page tiles removed | Two downloadable PDFs on **Hack Club letterhead** — their logo, a real employee's scanned signature, EIN 81-2908499 — certifying The Hack Foundation as the business's fiscal sponsor. The verification letter also attested an account "in good standing with **Column N.A.**, a Member of the FDIC" and printed the account + routing numbers: a bank-verification document. Both were linked from every org's Documents page. The half-finished rebrand had made it worse — the contact line read `support@fuime.com` under Hack Club's letterhead, so anyone calling to verify reached Fuime about a claim only Hack Club could make | `config/routes.rb`, `app/views/documents/index.html.erb` |
| `EventPolicy#termination?` → false | Generates a legal agreement terminating "the Agreement between The Hack Foundation ('Hack Club') and \<business\>", under which "Hack Club shall… transfer the balance of assets in Hack Club's restricted Fund" — successor defaulting to The Hack Foundation. Auditor-gated and unlinked, so never teen-reachable, but the same class of document as the letters above | `app/policies/event_policy.rb` |
| `zach_signature.png` removed as prefilled countersignature | The scanned signature of Hack Club's founder was the `default_value` on the "Signature" field of Fuime's contracts, fetched from `hcb.hackclub.com`, and was drawn on the check template. Latent (DocuSeal is gated off by default) but configuring a template would have countersigned Fuime agreements on his behalf | `app/models/contract/fiscal_sponsorship.rb`, `app/models/contract/payroll_position.rb`, `app/views/increase_checks/_paper_check.html.erb` |

### Live calls to Hack Club infrastructure (Prime Directive 4)

| Change | Why | Files |
|---|---|---|
| Changelog widget renders nothing; `blog_controller#updateBadge` no-ops | The widget sat in the header of **every authenticated page** plus the admin layout, user menu and docs header. It iframed `blog.hcb.hackclub.com/embed` and fetched `/api/unreads` **with `credentials: 'include'`** on every page load — a credentialed cross-origin request to another organization's server, showing HCB's changelog under the label "See what's new with Fuime" | `app/views/application/_blog_widget.html.erb`, `app/javascript/controllers/blog_controller.js` |
| Phantom Sans `@font-face` removed; marketing headings fall back to the system stack | Hack Club's brand typeface, fetched from `assets.hackclub.com` on every marketing page load. A trademark use the AGPL does not license (Rule 7) as well as a Prime Directive 4 violation. The preconnect/preload pair went with it | `app/assets/stylesheets/components/_marketing.scss`, `app/views/marketing/funders.html.erb` |
| Default avatar now `icons/person.svg`, served locally | `profile_picture_for` defaulted to a `cdn.hackclub.com` placeholder, so nearly every authenticated page requested an image from Hack Club's CDN | `app/helpers/users_helper.rb`, `app/views/public_activity/_common.html.erb`, `app/views/reimbursement/reports/_conversation.html.erb` |
| ~40 `cdn.hackclub.com` images/backgrounds neutralised | Promo card backgrounds, the `card--sunset` pair (no callers), the seasonal "witch orpheus" sprite (also their mascot), the FIRST dashboard screenshot, the Wise and Discord logos, and 3 flavor-text images. Tailwind arbitrary-value classes compiled some of these into **all three CSS bundles**, so they shipped to pages that never rendered them | `_promos.scss`, `_cards.scss`, `_dark.scss`, `components/_marketing.scss`, `layouts/_seasonal.html.erb`, `users/first/index.html.erb`, `integrations/_discord_integration.html.erb`, `reimbursement/reports/wise_transfer_breakdown.html.erb` |
| `LoginsHelper::HACKATHONS` emptied | A `cdn.hackclub.com` photo of their 2022 "Assemble" hackathon, used as a login background, linking to a `/assemble` route that does not exist here. `sample_hackathon` has zero callers, so nothing rendered either way | `app/helpers/logins_helper.rb` |

After this pass `grep -c hackclub app/assets/builds/*.css` is **1 per bundle** —
a `github.com/hackclub/hcb` issue link in a source comment (legitimate attribution).

### URLs and copy pointing users at HCB

| Change | Why | Files |
|---|---|---|
| CSV export URL columns derive from `root_url` | The `comma` blocks hardcoded `https://hcb.hackclub.com/…`, so a Fuime user's CSV export handed them links into Hack Club's app, where their records do not exist. **Scoped strictly to the export blocks** — `HCB_CODE = "HCB"` and every ledger scope are untouched | `app/models/event.rb`, `app/models/hcb_code.rb`, `app/models/user.rb` |
| Twilio SMS + Discord notification links derive from `root_url` | A teen texting in a receipt was told to visit `hcb.hackclub.com/my/settings`; the receipt-bin confirmation linked to `hcb.hackclub.com/my/inbox`; Discord notifications rewrote relative hrefs to absolute HCB URLs. The Twilio job already `include`d `url_helpers` and used `hcb_code_url` elsewhere, so the hardcoded strings were inconsistent with the file's own convention | `app/jobs/twilio/process_webhook_job.rb`, `app/jobs/discord/process_notification_job.rb`, `app/models/announcement/templates/monthly.rb` |
| ~20 "Learn more … **on Fuime** →" links removed | Every one pointed at `help.hcb.hackclub.com` — a Fuime label on Hack Club's help centre, documenting HCB's products. Removed rather than repointed; Fuime has no help centre. Also the transfer wizard's four per-answer article links, whose "learn more" element is now hidden rather than rendering `href="undefined"` | 13 files, listed in `BRAND_STRINGS.md` |
| One-pager empty states: `screenshots:` and `support_article:` now optional | All 13 callers passed screenshots **of hcb.hackclub.com** hosted on `cdn.hackclub.com` / `user-cdn.hackclub-assets.com`. On Invoices — Fuime's own money-in feature — a teen saw a picture of a different product. The copy column now widens to fill the row when absent | `app/views/events/_one_pager.html.erb` + 13 callers |
| 29 flavor-text entries removed | Dashboard taglines that were Hack Club in-jokes ("The Hack Club Federal Reserve", "From the makers of Hack Club"), links to zephyr/assemble.hackclub.com, or `cdn.hackclub.com` images. One read "Here's a secret: **Fuime** stands for Hack Club Bonk" — a half-applied rebrand | `app/services/flavor_text_service.rb` |
| `onboarding_gallery` emptied; panel hidden when empty | 8 screenshots of real Hack Club organizations on the signup screen, each linking to that org on `hcb.hackclub.com` — reading as Fuime's own customers, and sending a teenager mid-signup to another company's product | `app/helpers/users_helper.rb`, `app/views/users/edit.html.erb` |

### The "trap page" pattern — three nav items for products Fuime does not offer

`Fuime::DisabledModules` blocks **writes only**, by design, to preserve read
access to inherited records. But the nav entries for Cards, Donations and
Google Workspace were gated on `EventPolicy` predicates checking only plan
features — and `Event::Plan::Standard`, the default for every new org via
`EventService::Create`, enables all three.

So a normal member saw three sidebar entries for products Fuime does not offer,
clicked through to fully-rendered pages, and found out only when a submission
bounced with "That feature isn't available on Fuime."

| Change | Why |
|---|---|
| `card_overview?`, `donation_overview?`, `g_suite_overview?`, `promotions?` → false | Gating at the policy closes the page *and* the nav link together, because each controller action authorizes on the predicate the nav is built from. Cards specifically is "hide, don't delete" per CLAUDE.md Milestone 5 |

The Perks page (`promotions?`) had the loosest gate in the app —
`auditor_or_reader?` — and every perk on it is a Hack Club program Fuime cannot
deliver: HCB stickers, their 1Password / StickerNinja / StickerMule / Replit /
GitHub partnerships, hackathon grants, free domains. The PVSA card told the
user "Since you run on Fuime, you can issue Presidential Volunteer Service
Awards" — eligibility that depends on 501(c)(3) status Fuime does not have.

Section headers survive: "Spend" still has Reimbursements, "Receive" still has
Invoices. `donation_overview?` is distinct from `donation_page?`, so the public
donation page is unaffected.

### Bug fix: the admin header logo covered the page

Reported mid-session with a screenshot — the Fuime wordmark rendering at full
size over the admin console.

`admin.scss` does not import `components/_header.scss`, so the `.logo {
display: block }` half of the light/dark pair never existed in that bundle —
only `.logo-dark { display: none }`. Two failures followed:

1. The admin bundle's preflight reset sets `img { max-width: 100%; height:
   auto }`. A CSS declaration **beats the presentational `height="36"`
   attribute** the logo partial sets, so the mark rendered at its intrinsic
   512×425.
2. In dark mode `_dark.scss` sets `.logo-dark { display: block }`, overriding
   the local `display: none` and showing that unsized image.

`application.css` has no such `img … height: auto` reset, which is why the logo
only broke in admin. Fixed by pinning `height: 36px; width: auto` on both
variants and adding the missing `.logo { display: block }`. The dark-mode swap
still wins on specificity (`html[data-dark=true] .logo` is 0,2,0 vs 0,1,0).

Verified against the rebuilt bundle by enumerating every `.logo` rule in
declaration order.

### Not mine: `app/controllers/event/applications_controller.rb`

This file was already modified in the working tree at the start of the session
— leftover uncommitted work from `cafd73bba`, adding a `contract&.party(:hcb)`
nil-guard consistent with the `contract_available?` gating in
`app/models/event/application.rb:288`. Correct and complementary, so it is
carried along rather than reverted, but it is not part of this change.

### Verification

Executed in Docker against a clean worktree baseline at `cafd73bba`. **Both
trees had assets built from their own source** (`yarn build && yarn build:css`)
— without that, the missing-stylesheet artifact described in
`known-failures.md` swamps every view-rendering spec and the comparison says
nothing.

| Scope | Baseline `cafd73bba` | This branch |
|---|---|---|
| `spec/models spec/controllers spec/policies spec/mailers` | 1409 examples, **38 failures** | 1416 examples, **38 failures** |
| `spec/requests spec/jobs spec/helpers spec/views` (seed 1234) | 99 examples, **4 failures** | 104 examples, **4 failures** |
| The 9 `spec/services` files that fail at baseline, + their siblings (seed 1234) | 79 examples, **10 failures** | 79 examples, **10 failures** |

**Failure sets diffed by example id in all three scopes: zero new, zero fixed.**
The +7 and +5 examples are the new specs below, all passing. The pre-existing
failures are the usual set — ACH/outgoing-ach import, G Suite mailers, invoices,
payroll/DocuSeal, wires, FIRST, logins.

New specs, executed:

| Spec | Result |
|---|---|
| `spec/requests/documents_letters_spec.rb` (new, 5) | **0 failures** |
| `spec/policies/event_policy_spec.rb` (+6, file total 24) | **0 failures** |

`documents_letters_spec` pins both letter routes as removed and asserts no route
helper matching either name exists. The policy specs pin the five disabled
predicates false **for the subject upstream would have allowed** — a manager on
an approved Standard-plan org, and an auditor for `termination?` — assert the
plan really does enable each feature so the examples cannot pass vacuously, and
check `show?` / `reimbursements?` still pass so the denial is not overbroad.

Non-suite checks:

| Check | Result |
|---|---|
| `ruby -c` on all 15 modified `.rb` files; `node --check` on both `.js` | pass |
| ERB compile, **differentially** vs each file's pristine `HEAD` version | **0 regressions** across 28 templates |
| `yarn build` + `yarn build:css` | both compile; `hackclub` refs 20 → 1 in `application.css`, 1 per bundle overall |
| Every `.logo` rule enumerated in the rebuilt `admin.css` in declaration order, specificity checked | correct in both colour schemes |
| Grep audits: no dangling letter path helpers; no callers of the disabled predicates outside nav gates; `HCB_CODE` and all ledger scopes byte-identical | pass |

#### Two measurement traps hit on the way — read before trusting a run

1. **A naive ERB checker reports 28 false failures.**
   `ERB.new(src, trim_mode: "-")` fails on 28 templates *that fail identically
   before any edit*: Rails uses its own Erubi handler with different trim
   semantics, and `action_view` will not load on this host (the Ruby version
   mismatch in SETUP_NOTES). Comparing each file to its own pristine version
   under the same checker is the sound test. Never read a raw count from it.

2. **A run can end early and still print a clean summary.** One
   `spec/services` run reported "33 examples, 3 failures" with no error and no
   DB disconnect; `--dry-run` confirmed the same selection loads **79**. Re-run
   with `--seed 1234` gave 79/10, matching baseline exactly. An example count
   that disagrees with the baseline's is the tell — **compare counts before
   comparing failures**, and pin the seed on both sides.

   Relatedly: `spec/services` alone exceeds a 10-minute timeout, and
   backgrounding `docker run` with `nohup … &` from a tool shell dies with the
   parent, leaving an empty log that reads as "0 failures". Both cost a round
   here.

---

## Approval flow: nil-contract crash + the DocuSeal path back on

Clicking **Approve** on a teen-led application 500'd (`ERR-54A66FEA`). The
approval itself succeeded — state moved to `approved`, the mailer fired — and
then the redirect raised, which is why the error page carried a green
"Application approved." flash.

| Change | Why | Files |
|---|---|---|
| `admin_approve` nil-guards the contract | It did `@application.contract.party :hcb` whenever `teen_led?`. Since `send_contract` returns nil while no template is configured, teen-led applications have no contract and this dereferenced nil. The model's own `mark_approved` callback already guards with `teen_led? && contract.present?` — the controller was the one place that missed it | `app/controllers/event/applications_controller.rb` |
| `next_step` returns a string when approved-but-not-activated | Every branch missed that state, so it returned nil and `_application_card` fell through to its hardcoded "We're reviewing your application" — displayed directly beside an **Approved** badge | `app/models/event/application.rb` |
| `docs/fuime/DOCUSEAL_SETUP.md` written | `Event::Plan#contract_docuseal_template_id` already told readers to "see docs/fuime/DOCUSEAL_SETUP.md". The file did not exist | new file |
| Three DocuSeal vars added to the env example | `FUIME_DOCUSEAL_TEMPLATE_ID`, `DOCUSEAL`, `DOCUSEAL__WEBHOOK_SECRET`, all blank | `.env.development.example` |

**No integration code was written.** The DocuSeal client, webhook receiver,
party sync, reminders, and document archival are all upstream and intact; the
only things missing were the template and the credentials. The setup doc pins
the exact role strings (`Contract Signee` / `Cosigner` / `Fuime`) and field
names the code matches literally, because a mismatch fails at send or webhook
time rather than at template creation.

**Known gap, unresolved by these changes:** with no contract configured, an
approved application has no route to activation. The Activate button lives on
the contract-party page, and the submission page's fallback branch requires
`contract.present?` (`submission.html.erb:108`). Configuring DocuSeal per the
new doc closes this. Leaving it unconfigured means approval is terminal in the
UI — `admin_activate` works but has no button.

### Verification

| Check | Result |
|---|---|
| `ruby -c` on both modified `.rb` files | pass |
| Grepped `spec/` for `next_step`, `contract_available`, `FUIME_DOCUSEAL` | no specs assert on these; nothing to update |
| Audited every `contract.` dereference in the application flow | `submission.html.erb` (52, 108) and `applications_controller#show` (46) are already guarded; no other unguarded call sites |

Not executed: the suite and the flow itself. The Gemfile pins Ruby 3.4.9; this
host has 3.4.6 / 3.4.10 / 4.0.6 and Bundler rejects the patch mismatch, and the
Docker daemon is not running. Both changes are verified by reading and syntax
check only — re-run the approval once a working environment is up.

---

## Money-in wired up: the storefront can actually take a payment

`PaymentLinkService` and `PaymentWebhookHandler` were both already written and
correct, but **nothing called the service** — the storefront's Pay button was
hardcoded `disabled` with "(Payment links coming soon)". The receiving half of
the payment flow existed; the sending half did not. This closes
PRODUCTION_READINESS §2.1.

| Change | Why | Files |
|---|---|---|
| New `Fuime::CheckoutsController` + `POST /b/:slug/pay` | The missing entry point. Public and unauthenticated (the payer is a customer, not a user), so it validates: storefront must be published, amount clamped to $1–$10,000, non-numeric input rejected rather than raising, and Stripe errors are logged but never surfaced to the payer | `app/controllers/fuime/checkouts_controller.rb`, `config/routes.rb` |
| Storefront Pay form replaces the disabled button | Amount + description, composed from existing HCB form partials and classes per spec §4. Shows the fee up front, and a test-mode hint with card 4242 while `STRIPE_MODE=test` | `app/views/fuime/storefronts/show.html.erb` |
| Payer-supplied description is bounded and sanitised | It reaches the Stripe product and then the ledger memo a teenager reads. Control characters stripped, truncated to 120 chars, so an anonymous stranger cannot write arbitrary text onto a child's ledger | `app/controllers/fuime/checkouts_controller.rb` |
| The 4% fee posts as its own ledger line | It was only ever written into Stripe metadata. The teen's ledger showed the gross, so their net was overstated — and so was the income the Tax Tracker reported to their family. Now visible, labelled, and `fronted: false` like every other Fuime line | `app/services/fuime/payment_webhook_handler.rb` |
| Refunds and chargebacks rebate the fee proportionally | Without it, a fully refunded payment left the business **net negative by the fee** — a teen would pay Fuime for being defrauded on a chargeback. Keyed `fuime_feerev_*` (distinct from the `fuime_rev_*` reversal prefix, so the two prefix-sums can't contaminate each other) and capped at the fee actually charged | `app/services/fuime/payment_webhook_handler.rb` |
| `"platform fee refunded"` added to `EXCLUDED_MEMO_PATTERNS` | The rebate is the reversal of an expense, not revenue. Counting it as income would inflate a teen's taxable income. The fee **charge** is deliberately NOT excluded — it is a genuine deductible business expense | `app/services/fuime/tax_tracker_service.rb` |

### Verification — all executed, in Docker on the pinned Ruby 3.4.9

| Suite | Result |
|---|---|
| `spec/services/fuime/payment_webhook_handler_spec.rb` | **16 examples, 0 failures** |
| `spec/services/fuime/tax_tracker_service_spec.rb` | **15 examples, 0 failures** |
| `spec/controllers/fuime/checkouts_controller_spec.rb` (new, 10) | **0 failures** |
| `spec/controllers/fuime/storefronts_controller_spec.rb` (new, 7, `render_views`) | **0 failures** |
| `spec/services/fuime/payment_flow_integration_spec.rb` (new, 3) | **0 failures** |
| `spec/controllers/event/applications_controller_spec.rb` (new, 3) | **0 failures** |
| Fuime feature suite (guardianship, services, controllers) | **81 examples, 0 failures** |

Eight webhook specs asserted exact ledger-line counts and legitimately failed
when the fee added a line. They were rewritten to assert the business's **net**
rather than a raw count — a stronger assertion, since it pins what the teen
actually keeps.

The approval-crash fix from the previous entry is now **executed-verified**: the
new regression spec was run against the reverted code and reproduces
`NoMethodError: undefined method 'party' for nil` exactly, then passes against
the fix.

### Still open

- The storefront renders `render_views`-clean, but the flow has **not** been
  clicked through against live test-mode Stripe — that needs `STRIPE__TEST__*`
  keys and `stripe listen`, which this environment doesn't have.
- Everything in PRODUCTION_READINESS §1.5 (money transmission) is untouched and
  still gates real money. Posting the fee as a ledger line does not make the
  pooled-custody model lawful; it only makes it honest on screen.

---

## The other half of the outage: approved applications never became businesses

The nil-contract guard in `admin_approve` stopped the 500, but the flow was
still dead one step later — an approved application could not be activated, so
no `Event` was ever created. Four separate defects, all downstream of the same
assumption that a contract always exists.

| Change | Why | Files |
|---|---|---|
| `activate_event!` nil-guards `contract.create_document!` | Only a signed contract yields a countersigned PDF to file. On nil this raised **inside `with_lock`**, so `Event.create!` rolled back with it — the visible symptom being "approval worked but no business appeared" | `app/models/event/application.rb` |
| Point-of-contact fallback nil-guarded, with an explicit error | `point_of_contact.presence \|\| contract.party(:hcb).user` raised on nil rather than saying what was missing | `app/models/event/application.rb` |
| `tags:` defaults to `nil`, coerced with `Array()` | The controller passes `params[:tags]`, which is **nil** when an admin selects no tags. A Ruby default only applies to an *omitted* argument, never an explicit nil, so `tags.filter` raised `undefined method 'filter' for nil`. This one bit even when a contract existed | `app/models/event/application.rb` |
| Inline Activate form on the submission page | The only Activate control in the app lived on the contract-party page (`submission.html.erb:108` required `contract.present?`). With no contract there was no page and no button — `admin_activate` was reachable only by hand-crafting a POST | `app/views/event/applications/submission.html.erb` |

The tags bug is worth singling out: it was not specific to the no-contract path
and would have failed any activation where the admin picked no tags.

### Verification

| Check | Result |
|---|---|
| `spec/controllers/event/applications_controller_spec.rb` (5, incl. `Event.count` change) | **0 failures** |
| `spec/controllers/guardianships_render_spec.rb` (new, 6, `render_views`) | **0 failures** |
| `submission.html.erb` ERB compile | OK |

The guardianship specs are new coverage for demo steps 2–3: the invite and
accept screens had thorough model and policy specs but **nothing that rendered
them**, the same blind spot the storefront had.

### Note on the reported symptom

The dashboard card reading "We're reviewing your application" beside an
**Approved** badge was reproduced from the deployed Render app, which does not
carry any of this work. The `next_step` fix addresses it; it needs deploying,
not further debugging.

---

## Security keys could not be registered by anyone

Reported as "I can't register a security key as an admin." It was not
admin-specific: **every** request to `WebauthnCredentialsController` raised
before reaching an action, so no user could register a key at all.

| Change | Why | Files |
|---|---|---|
| Removed two `skip_*_action ... only: [:auth_options]` callbacks | The controller has no `auth_options` action — it lives on `UsersController` as `webauthn_options`. Rails 7.1 raises `AbstractController::ActionNotFound` when a callback names an action the controller does not define, so the whole controller was dead. All three actions require a signed-in user and authorize, so the skips had nothing to do anyway | `app/controllers/webauthn_credentials_controller.rb` |
| Normalise `params[:type]` before the enum | The form radio posts `cross_platform`; the Stimulus controller overwrites it with `cross-platform`, the hyphenated spelling the WebAuthn API requires for `authenticator_attachment`. Passing that to the enum raised `'cross-platform' is not a valid authenticator_type`, so **roaming keys (YubiKey, phone) failed while platform keys worked** | `app/controllers/webauthn_credentials_controller.rb` |
| New `UserPolicy#manage_webauthn_credentials?` (self-only) | Both actions authorized on `edit?`, which is `auditor? \|\| record == user`. An auditor could mint registration options for another user and **attach their own security key to that user's login** — a persistent authentication backdoor. Registering a credential is an auth change, not a read; `edit?` is correct for read-oriented settings views and too broad here | `app/policies/user_policy.rb`, `app/controllers/webauthn_credentials_controller.rb` |

`WebauthnCredentialPolicy#destroy?` (`admin? || record.user == user`) was
reviewed and left alone — deleting a key is recoverable and admins legitimately
need it for account recovery.

### Verification

`spec/controllers/webauthn_credentials_controller_spec.rb` (new, 5) — **0
failures**. Two of the five pin the auditor privilege boundary and fail against
the old policy. `logins_controller`, `users_controller`, and
`sudo_mode_handler` re-run: the only failures are the 3 pre-existing
`logins_controller` ones in the baseline's 34 (stale copy asserting "Your HCB
account has been locked").

Not verified: a physical key against a browser. The fake client covers the
protocol, not the hardware.

## Crash test — 500s found by crawling every route as every persona

Method: seeded a teen/guardian/adult/unguarded-minor/admin scenario with an
approved business, signed in as each through the app's own `sign_in`, and
requested all 314 reachable GET routes per persona, recording every 5xx.
All of these were live on `main`, i.e. on the deployed app.

| Change | Why | Files |
|--------|-----|-------|
| Guardianship filter exempts admins and auditors | `minor_or_unknown_age?` treats a nil birthday as a minor, so every staff account (no birthday on file) was redirected to `/guardian/new` on **every** page, including the admin console. `EventPolicy` already exempted staff; the request filter did not. | `app/controllers/concerns/fuime/guardianship_enforcement.rb` |
| `include RolesHelper` in ApplicationHelper | `include_all_helpers = false`, so `role_label` (added by the brand sweep) was undefined in the 5 views that call it — `/:business/team`, `/:business/invites/new` and `/roles` all 500'd. | `app/helpers/application_helper.rb` |
| `edit_address` authorizes before redirecting | Redirect-then-`authorize` meant a non-owner got redirect → NotAuthorized → second redirect = `AbstractController::DoubleRenderError`. | `app/controllers/users_controller.rb` |
| `email_updates` rescues redirect and `skip_authorization` | An expired email-change link 500'd: `#verify` set a flash but never redirected and has no template (`MissingExactTemplate`), and `find_by!` raises before `authorize`, so Pundit's `verify_authorized` fired too. | `app/controllers/users/email_updates_controller.rb` |
| `SponsorPolicy#record_event` guards class-vs-instance | `index?` authorizes the Sponsor **class**, which has no `#event`; `record.event` raised NoMethodError so any non-admin got a 500 instead of a denial. | `app/policies/sponsor_policy.rb` |
| Added `SponsorsController#new` | The action did not exist though the route and the index's "New Sponsor" link did, so Rails rendered the view with `@sponsor` nil → 500 for everyone, admins included. | `app/controllers/sponsors_controller.rb` |
| `wise_transfers` added to disabled modules | Wise is outbound international transfer — the same category as `wires`, and the only member of it missing, so Fuime could still originate one. It also 500'd on a live Wise API call rather than being refused. | `app/controllers/concerns/fuime/disabled_modules.rb` |
| Storefront attribution says "HCB by Hack Club" | The brand sweep replaced "HCB" inside the attribution itself, leaving the public-facing "Fuime is forked from Fuime by Hack Club" — nonsense, and it stopped the attribution naming what it attributes (Rule 7). | `app/views/fuime/storefronts/show.html.erb` |

Regression specs: `spec/controllers/fuime/crash_regressions_spec.rb` (new) and
two admin/auditor cases in `spec/controllers/fuime/guardianship_enforcement_spec.rb`.
Each was confirmed to fail before its fix.

**Not fixed, deliberately** — these 500 only when requested with no params,
which no view does (`/receipts/link_modal`, `/:id/comments/new`,
`/admin_task_size`); or they are island-mode artifacts with no credentials
configured (`/discord/unlink_user`), or a deliberate test endpoint (`/timeout`).

**Measurement trap:** `bin/dev` runs Rails under foreman with the JS/CSS
watchers. Under sustained crawling the CSS watcher OOMs
(`Reached heap limit`), foreman SIGTERMs the whole group, and Rails dies with
it — 244 of 314 URLs then return connection-refused, which looks like a mass
regression. Crawl against `bundle exec rails server` with prebuilt assets. A
killed foreman also leaves a stale `tmp/pids/server.pid` that blocks the next boot.

## Security keys, take three: a nil RP ID and an unreachable 2FA toggle (2026-08-02)

Reported as "security keys aint working", from behind the red "Admin users are
required to enable two-factor authentication" banner. Two independent bugs, both
invisible to the suite.

**1. The RP ID was `nil` in production, so every key failed.**
`webauthn-ruby` only infers the Relying Party ID from the origin when *exactly
one* origin is allowed — `AuthenticatorResponse#rp_id_from_origin` returns `nil`
for a list of two or more. The previous fix (`6161f48ef`) listed both the custom
domain and `RENDER_EXTERNAL_HOSTNAME`, hoping keys registered on the Render URL
would survive the move to a custom domain. They can't: the RP ID is baked into
the credential at registration. Listing both made the inferred RP ID `nil`,
`valid_rp_id?` returned false, and every registration *and* sign-in raised
`WebAuthn::RpIdVerificationError`. The test environment only ever has one origin
— precisely the case where inference works — so nothing caught it.

**2. The 2FA toggle was inside a card that Fuime never renders.**
`use_two_factor_authentication`'s only control lived in the SMS/"Login
preferences" card, which `6161f48ef` gated behind `phone_verification_available?`
— false for Fuime, which has no Twilio and isn't getting any. So the banner
pointed admins at a page with no way to enable 2FA, and `admins_cannot_disable_2fa`
kept nagging no matter how many keys they registered. Registering a key worked;
it just never became a second factor and was never demanded at login
(`Login#required_authentication_factors_count` reads the flag, not the keys).

| Change | Why | Files |
|--------|-----|-------|
| Set `config.rp_id` explicitly from a single canonical origin | Removes the dependency on origin-count inference that broke every key. `CanonicalHost` already 301s every other hostname, so one origin is the design, not a limitation. RP IDs are bare domains, so the host is parsed out of the origin (`TEST_URL_HOST` carries `:3000`). | `config/initializers/webauthn.rb` |
| Moved the 2FA toggle into its own "Two-factor authentication" card | A security key or TOTP is a second factor on its own; the toggle has no business depending on Twilio. Shows explanatory copy until a factor exists, since the validation would reject the change anyway. | `app/views/users/edit_security.html.erb` |
| Added `User#second_factor_available?` | The view needs the same rule `second_factor_present_for_2fa` enforces; the validation now calls it instead of duplicating the condition. | `app/models/user.rb` |
| Left the SMS card gated, minus the 2FA toggle | Rule 2 — Twilio stays disabled, not deleted. It renders again if credentials ever appear. | `app/views/users/edit_security.html.erb` |
| Fixed three stale rebrand assertions | `logins_controller_spec` still asserted "Sign in to HCB", "signed into HCB", and "Your HCB account has been locked" against copy Milestone 3 already changed. Sanctioned by Milestone 3's verification step. | `spec/controllers/logins_controller_spec.rb` |

New specs, each verified to fail against the old code:
`spec/config/webauthn_configuration_spec.rb` (5, three of which fail with the old
initializer — one reproducing `WebAuthn::RpIdVerificationError` directly),
`UsersController#edit_security` (2, both fail against the old view), and two
`User#use_two_factor_authentication` cases covering enabling 2FA with only a
security key and with only TOTP.

157 examples across `spec/config`, `webauthn_credentials_controller`,
`logins_controller`, `sudo_mode_handler`, `users_controller`,
`process_login_service`, `user`, and `login` specs: 0 failures.

**Not verified:** a physical key against the deployed app. The fake client covers
the protocol, not the hardware. **Consequence of the RP ID fix:** any key
registered on the deployed app before this change was stored under a `nil`-RP-ID
verification path or a different host and must be re-registered.

## Playground org seed: a funded sandbox to demo (2026-08-02)

Playground Mode itself is **upstream**, not new: it is HCB's `Event#demo_mode`
boolean, renamed in the UI to "Playground Mode" in 2022 with the column left
alone (which is also our Rule 6 position — do not rename it). It is per-org, not
a global app mode: the ledger, balances, receipts and comments render normally
while everything that touches money is refused (account numbers, disbursements,
invoices, check deposits, reimbursements, card actions), and demo orgs are
excluded from `Event.indexable`. Turning it off is what stamps `activated_at`.

| Change | Why | Files |
|--------|-----|-------|
| Added `script/seed_playground_org.rb` | There was no Fuime playground org and nothing in the app had a believable balance — `devhacks` (HCB's demo seed) is empty, and the two HCB seed orgs holding money are nonprofit-flavoured with $7M in them. Creates `fuime-playground`, demo_mode on, owned by the same demo teen + guardian as `seed_demo_business.rb`, and funds it with 8 teen-scale ledger lines. | `script/seed_playground_org.rb` |

Money is fed in through the ledger's front door — `RawCsvTransactionService::Create`
→ `HashedTransactionService::RawCsvTransaction::Import` →
`CanonicalTransactionService::Import::All` → `CanonicalEventMapping` — the same
path `db/seeds.rb` uses, so no pipeline internals are touched (Rule 3).

Deliberately kept apart from `script/seed_demo_business.rb`: fake rows go in the
org that cannot move money, and `mayas-cookies` keeps its real test-mode Stripe
payment. Idempotent — it will not fund an org that already has mappings.

Two things that bite when writing seeds against this pipeline:

* `RawCsvTransactionService::Create`'s `amount:` is **monetized — dollars, not
  cents**. `db/seeds.rb` passes `8992898` and thereby books an $8.9M donation.
* Resolve each canonical transaction from its raw row
  (`raw.reload.canonical_transaction`), not via `CanonicalTransaction.last` as
  the seeds do — that only holds if nothing else imported in between.

Verified on the dev database: balance $417.88, available $373.46 (the gap is
HCB's 7% plan revenue fee, posted automatically by `FeeEngine` on mapping);
`/fuime-playground` and its ledger both 200 with the Playground Mode badge, all
8 memos render in the `transactions_list` frame, and the transaction detail page
opens. A second run added nothing.

**Worth a decision, not fixed here:** a real sale is charged twice — Fuime's 4%
platform fee line from the webhook handler *and* HCB's 7% plan revenue fee from
`FeeEngine` (visible on `mayas-cookies`: a $45 payment leaves $41.85 available).


## v4 card-grant activation issued cards to unverified phone numbers (2026-08-02)

| Change | Why | Files |
|--------|-----|-------|
| `Api::V4::CardGrantsController#activate` checks the grantee's `phone_number_verified?` | Activation issues a real Stripe card to the grantee. Every sibling path enforces this — the HTML `CardGrantsController#activate`, `StripeCardsController#create`, and `Api::V4::StripeCardsController#create` — but the v4 grant activation called `create_stripe_card` directly with no check. Upstream inconsistency; Fuime is where it matters, because the people being issued cards here are minors. | `app/controllers/api/v4/card_grants_controller.rb` |

Regression coverage: two examples in
`spec/controllers/api/v4/card_grants_controller_spec.rb` (`#activate`). The
refusal case was confirmed to fail with the guard stashed and pass with it.

**Who could actually reach it, precisely** — worth recording, because the first
reading was wider than the truth:

* A non-admin grantee cannot: `api/v4/card_grants` is in
  `Fuime::DisabledModules::DISABLED_CONTROLLER_PREFIXES` and activation is a
  POST. Upstream, with no such filter, any cardholder could.
* An admin holding an ordinary API token cannot either: `ApiAdminContext#admin?`
  additionally requires the token to carry the `admin:write` scope, so Pundit
  returns 403 before the action runs.
* An admin holding an `admin:write` token could — `CardGrantPolicy#activate?`
  admits any admin for any grant — and it is exactly the admin exemption in
  `DisabledModules` (`return if current_user&.admin?`) that lets the request
  through the module filter to begin with.

**Still open, needs a decision:** that admin exemption grants *only* write
access. Its comment says it exists "so support staff can still inspect
inherited records", but inspection is already covered one line below by
`safe_request_method?`, which lets everyone GET these pages. Its whole
practical effect is letting admins POST to modules Fuime states it must not
have — issue cards, originate ACH and wires, send checks, run disbursements.
Deleting that line would make the concern match its documented intent.

## Admins made by rake could never approve a transfer (2026-08-02)

Approving a transfer requires a `Governance::Admin::Transfer::Limit` row for the
approving admin; without one `GovernanceService::Admin::Transfer::Approval`
refuses with "…does not have an admin transfer limit configured". `db/seeds.rb`
grants one to the seeded user, **nothing else in the app creates one, and there
is no UI or route for it** (`rg "Transfer::Limit" app/controllers app/views
config/routes.rb` returns nothing). So every admin created by
`fuime:make_admin` — which is how all Fuime admins are made — hit a wall with
no way out of it from the browser.

| Change | Why | Files |
|--------|-----|-------|
| `fuime:make_admin` now ensures a transfer limit | The task's whole job is producing a working admin, and it was producing one that could not approve a disbursement. Existing limits are left alone. | `lib/tasks/fuime.rake` |
| Added `fuime:set_transfer_limit[email,dollars]` | The only way to set or raise a limit was a console session. Takes **dollars**, prints the before/after and the amount already used in the current window. | `lib/tasks/fuime.rake` |

The default is $10,000 per rolling 24h (`Limit::WINDOW_DURATION`), not something
enormous: the limit is a governance control, and defaulting it high would retire
the control rather than configure it. Raise it deliberately.

Verified against the dev database: the update path ($10,000,000 → $25,000 →
back), the create path on a fresh admin, and the "already configured, left
alone" path on an existing one. Both probe accounts were deleted and the seeded
admin's limit restored to its original 1,000,000,000 cents. Rubocop clean.

## Test-mode card issuing turned back on (2026-08-02)

Requested explicitly: "yes I wanna be able to generate cards (cause its all
test mode)". This reverses part of the brand-sweep disablement. Card issuing
stays out of scope for a real Phase 0 launch — custody, KYC and the
merchant-of-record structure all gate it — but Stripe Issuing in **test mode**
spends nothing, and the demo needs to show a card.

| Change | Why | Files |
|--------|-----|-------|
| `EventPolicy#card_overview?` restored to upstream (`show? && record.approved? && record.plan.cards_enabled?`) | It was a hardcoded `false`, written to be undone by reverting one method. Without this there is no nav item, no overview page and no Create-card button — for anyone, admins included. | `app/policies/event_policy.rb` |
| `stripe_cards` and `stripe_cardholders` removed from `DisabledModules` | That list blocks writes only. Re-enabling the page while leaving the POST blocked would have rebuilt the exact trap page the list was written to close: a Create button that 302s with "That feature isn't available on Fuime." | `app/controllers/concerns/fuime/disabled_modules.rb` |
| Added `fuime:verify_phone[email,phone]` | `StripeCardholderService::Create` refuses without a verified number, and Fuime cannot send one: the Twilio SMS_VERIFY credentials are placeholders. Gated on `StripeService.live?` rather than `Rails.env`, because this fork runs test-mode Stripe *in production* — a RAILS_ENV guard would refuse on the deployed demo, the one place it is needed. | `lib/tasks/fuime.rake` |
| "Order a card" trigger and its modal now gated on `policy(@event).new_stripe_card?` | The CTA was gated on bare membership (`organizer_signed_in?(as: :member)`), but `create_stripe_card?` also requires `is_not_demo_mode?` — so on a Playground Mode org a member saw a button whose action refuses, and the modal left a live POST target behind it. The trap page this codebase keeps having to close. | `app/views/events/card_overview.html.erb` |

Verified in-process as a manager of both orgs: on `mayas-cookies` the Cards
page, the Order-a-card trigger and the modal form all render; on
`fuime-playground` the page renders with **neither** trigger nor form.

`api/v4/stripe_cards` stays disabled. The UI is what was asked for, and the API
is a separate surface with its own reachability story.

Specs: the Cards case moved out of the `FUIME-DISABLED overview pages` group in
`spec/policies/event_policy_spec.rb` into its own group, which now pins the
three upstream conditions the stub had swallowed — allowed for a manager on an
approved cards-enabled org, denied when the plan disables cards (`Terminated`
is the only such plan), denied to an outsider on a *private* org. Not "denied
to a stranger": `show?` is satisfied by transparency, so on a public org an
outsider legitimately sees the card list upstream, and asserting otherwise
failed for the right reason.

**Two walls remain, neither of them code.** Issuing must be enabled on the
Stripe test account (the local `STRIPE__TEST__SECRET_KEY` is the literal
placeholder `sk...`; `Stripe::Account.retrieve` returns AuthenticationError),
and `create_stripe_card?` requires `is_not_demo_mode?` — so cards cannot be
issued on `fuime-playground` or any other Playground Mode org.

## Playground Mode does something again (2026-08-02)

Reported as "when i toggle playground mode on orgs nothing happens" — and that
was accurate. Upstream deleted the feature's entire visible half in
`73d010de6` ("Remove playground mode & mock data", #12240, Nov 2025), which is
in our history. It left `EventsHelper#show_mock_data?` as a stub returning
`false`, so every call site in the views was dead code, and put a small "Demo
Account" badge in the org nav in its place — which later upstream nav rewrites
then dropped. The result: `demo_mode` still gated features and still refused
things, but an organizer looking at the org saw nothing at all.

| Change | Why | Files |
|--------|-----|-------|
| `show_mock_data?`, `set_mock_data!`, `mock_data_session_key` restored | The stub is what made every mock-data branch in the views unreachable. Session-scoped per event, so two orgs can be viewed differently in one session and the org record never changes. | `app/helpers/events_helper.rb` |
| `before_action :set_mock_data` + the mock ledger in `transactions_list` | `?show_mock_data=true|false` drives the banner's toggle. Nothing is persisted — the real query is discarded for that request. | `app/controllers/events_controller.rb` |
| Playground Mode banner restored | The visible half. Without it, toggling the mode changes nothing an organizer can see. | `app/views/layouts/application.html.erb` |
| "Welcome to Playground Mode" callout restored, reworded | It is the `#playground-callout` anchor the banner links to. Upstream's copy invited teams to explore a fiscal-sponsorship dashboard. | `app/views/events/transactions.html.erb` |
| Mock descriptions rewritten for a teen business | Upstream's were a nonprofit's: "💰 Fiscal sponsorship fee", donations from strangers, club discos. The fee is now "Fuime platform fee (4%)", matching what `Fuime::PaymentWebhookHandler` actually posts. | `app/services/mock_transaction_engine_service/generate_mock_transaction.rb` |

The service itself survived the upstream deletion — only its callers were
removed — so the expensive half was already on disk.

**Three bugs the restore hit, each now a spec** in
`spec/controllers/fuime/playground_mock_data_spec.rb` (7 examples):

* **Arity.** The rows are `OpenStruct`s, and the transaction partial calls
  methods that take arguments — `memo(event:)`, `receipt_optional?`,
  `association(:receipts)`. An OpenStruct field is arity 0, so each was an
  `ArgumentError`/`NoMethodError` 500 in turn. They are singleton methods now.
* **A shared cache key.** `hcb_codes/memo/_memo` caches the rendered memo under
  `"#{event}/#{hcb_code.hcb_code}/cached_memo"` when `custom_memo` is nil. A mock
  row has no `hcb_code`, so every row collided on one key and the whole ledger
  rendered the *same* memo — cached for ten minutes, across requests. The mock
  sets `custom_memo`, which takes the uncached branch.
* **The lazy frame.** The rows live in `transactions_list`, not `transactions`,
  so the mock block has to be in that action or the page renders real rows.

Verified in-process: banner and callout appear on a Playground org and on no
other; the toggle flips "Show"/"Hide" and survives navigation; with it on the
ledger frame is 9 rows and 7 distinct mock memos with no real rows; with it off
the real seeded rows return; and a second organization is unaffected while the
first has mock data on.

**Noticed, not fixed:** the transaction *type* filter still offers "Fiscal
sponsorship fee" as an option — an HCB-model string in a Fuime UI, and a
`BRAND_STRINGS.md` item rather than part of this change.

## The Playground Mode toggle led nowhere (2026-08-02)

Reported one merge after #25: "when i click show mock data nothin happens".
Correct again, and this one was mine. The banner renders on **every** page of a
Playground org, but the mock ledger only renders on transactions — and the
button linked to `{ show_mock_data: ... }`, i.e. the page you are already on
(upstream's own markup). Clicking it from the org home, which is where everyone
starts, set the session flag and changed nothing visible.

| Change | Why | Files |
|--------|-----|-------|
| The toggle links to `event_transactions_path(..., show_mock_data:)` | So clicking it lands on the one page that renders a mock ledger, from wherever it was clicked. | `app/views/layouts/application.html.erb` |
| Balance falls back when `@mock_total` is nil | Only the action that builds the mock ledger sets it; every other page left it nil, and `render_money_amount(nil)` reads as $0.00. Mock data on the ledger should not make the org look broke everywhere else. | `app/views/events/home/_balance.html.erb` |

Reproduced before fixing, in-process: clicking from `/fuime-playground` gave
200 and zero mock rows. After: the href is
`/fuime-playground/transactions?show_mock_data=true` from the home page *and*
from `/cards`; following it lands 200 with 6 mock rows in the ledger frame; the
home balance still reads the real $417.88; the off switch returns 0 mock rows.

Four new examples in `spec/controllers/fuime/playground_mock_data_spec.rb`
(11 total). One measurement note for whoever probes this next: a fresh git
worktree has no `app/assets/builds`, which is gitignored — every page 500s on
`javascript_include_tag "bundle"` and it looks like the feature is broken.
Copy the builds directory in before believing a probe.

## The admin transfer limit was gating nothing (2026-08-02)

Found while unblocking disbursement approval on the deployed app. Approval is
guarded by `Governance::Admin::Transfer::Limit`, but the money was already
spendable before anyone approved anything, so the guard decided only a state
transition.

`DisbursementService::Create` fronts **at creation** — `i_cpt.update(fronted:
@fronted)`, with callers passing `@source_event.plan.front_disbursements_enabled?`
([disbursements_controller.rb:139](../../app/controllers/disbursements_controller.rb#L139),
`api/v4/disbursements_controller.rb:23`, `wires_controller.rb:84`). Every reader
of `fronted` is incoming-scoped (`Event#fronted_incoming_balance_v2_cents`,
`#fronted_fee_balance_v2_cents`), so that one line is what makes a destination
org's money spendable. Fronting it at creation meant a destination could spend
the full amount while the transfer still sat in `reviewing`.

Observed in production: `HCB-500-2`, $1,230,004.00 from "Hack Club NoEvent"
(id 999, `Internal` plan) to "Alpha School Santa Barbara" — `aasm_state:
reviewing`, never approved, and the destination showed **$1,229,914 available**
(the $1,230,004 fronted in, less a $90 pending out).

| Change | Why | Files |
|--------|-----|-------|
| Incoming disbursement is no longer fronted at creation (`fronted: false`, unconditionally) | Made the transfer-limit approval gate real: the destination cannot spend until an admin approves. `Disbursement#mark_approved` already fronts both pending transactions, so an approved transfer behaves exactly as before. | `app/services/disbursement_service/create.rb` |
| Two specs pinning the new behaviour | Non-admin request with `fronted: true` leaves the incoming CPT unfronted and the destination's `fronted_incoming_balance_v2_cents` at 0; `approve_by_admin` then fronts it and the balance appears. | `spec/services/disbursement_service/create_spec.rb` |

The outgoing side keeps upstream's behaviour. Nothing reads its `fronted` flag,
and the outgoing amount counts against the source event's balance either way.

The `fronted:` kwarg is now only consulted for the outgoing transaction, so the
plan feature `front_disbursements` is effectively inert. Left in place rather
than ripped out of three call sites: it is upstream's shape, and this keeps the
diff to one line in one file.

**Blast radius is narrower than it first looks.** Teen ventures are on the
`Standard` plan, which already excludes `front_disbursements`, so their outgoing
transfers were never pre-fronted. This only changed transfers *sourced from* the
`Internal` / `HackClubHQ` pseudo-orgs — i.e. admin funding of demo orgs.

Specs: `spec/services/disbursement_service/` 35 examples, 0 failures.

### Not fixed, deliberately: money-in never settles

Related and left alone. `Fuime::PaymentWebhookHandler` correctly books incoming
payments `fronted: false` — but nothing ever settles them. The only settlement
sources are Plaid, Stripe Issuing, CSV and Column
([transaction_engine/nightly.rb:14-17](../../app/services/transaction_engine/nightly.rb#L14-L17));
no importer turns a Fuime Stripe payment or payout into a `CanonicalTransaction`.
So `fronted: false` means *never spendable*, not "spendable at T+2". The single
real payment taken so far ($45.00 to Sunset Cookies) only shows as balance
because it predates that fix and was written `fronted: true`.

Building the settlement feed now was rejected: §1.5's Stripe Connect route would
delete it, since funds would land in the parent's connected account rather than a
Fuime-controlled pool. Decide the structure first.

Also unresolved, and now visible: approved disbursements can never reach
`deposited` on this deployment. `Disbursement::NightlyJob` is scheduled
([schedule.yml:61](../../config/schedule.yml#L61)) and posts a Column book
transfer for every `pending` disbursement, but production has
`COLUMN__PRODUCTION__API_KEY` missing and `ColumnService::Accounts::FS_MAIN` nil,
so every attempt fails. Harmless while balances are fronted; it is error noise
and it means the state machine dead-ends at `pending`.

## Phase 1: honest pre-launch posture (2026-08-02)

Goal for the day: make the deployed app safe to put in front of real teenagers
and real parents **without** resolving the money-transmission question, which is
weeks of legal work (LAUNCH_SPEC.md §1.1). That means no real money moves — and
the app has to say so, everywhere, without being asked.

Two classes of problem were closed. Both were live on the deployed service.

### 1. Fuime was pointing its own users at Hack Club

| Change | Why | Files |
|--------|-----|-------|
| `/privacy` no longer redirects to `hackclub.com/privacy-and-terms/` | Fuime was serving another organisation's privacy policy as its own. You cannot take a single real signup in that state — it is a misrepresentation, and the policy does not describe what Fuime collects. | `config/routes.rb`, `app/views/static_pages/privacy.html.erb` |
| `/faq` no longer redirects to `help.hcb.hackclub.com` | Same class of problem: Fuime's users being sent to HCB's help site for answers about Fuime. The new page also answers the question this phase creates — "does real money move?" — and answers it from `StripeService.live?`, so it cannot go stale. | `config/routes.rb`, `app/views/static_pages/faq.html.erb` |
| New `/terms` | None existed. | `app/views/static_pages/terms.html.erb` |
| New `/guardian-agreement` | The agreement text already existed and was already versioned, but was only reachable *inside* the signing flow — so a parent could only read it by first having an account and an invite. It is now public, and renders **the same versioned partial** the signing flow renders, so the published text cannot drift from the binding one. | `app/views/static_pages/guardian_agreement.html.erb`, `app/controllers/static_pages_controller.rb` |
| `security_reporting_email`: `hcb-security@hackclub.com` → `support@fuime.com` | `/security` told Fuime's users to report Fuime vulnerabilities to Hack Club's inbox: Fuime never hears them, and Hack Club fields reports for software it does not run. | `config/constants.yml` |
| `github_url`: `hackclub/hcb` → `agathonapp/fuime` | Rendered as the footer's "Open source" link and as the target for build-commit links, so it pointed at a repo containing none of Fuime's commits. AGPL-3.0 asks for the source of the *running* program. Attribution to HCB is separate and stays (footer text, README). | `config/constants.yml` |
| Legal links in the footer, and at the point of signup | Terms nobody is shown are not notice. The footer block they would naturally have joined (`.footer-extras`) is `invisible` until hover, so they got their own always-visible line; onboarding now states what continuing agrees to. | `app/views/application/_footer.html.erb`, `app/views/users/edit.html.erb` |

The legal pages are deliberately written to describe **what the app does
today**, hedged as beta terms, rather than adapted from a template describing a
product that does not exist. They are not a substitute for counsel-drafted
documents before real money — LAUNCH_SPEC.md §1.3 is unchanged — but "accurate
and plain" is a defensible pre-launch posture and "someone else's policy" was
not.

### 2. The app looked like it moved real money, and it does not

Stripe runs in test mode in production, deliberately (PRODUCTION_READINESS.md
§1.5). That is defensible only if it is stated. It was not: a storefront asked a
stranger for a card number, and the Cards page issued a real-looking card, with
nothing on either page saying the result is simulated.

| Change | Why | Files |
|--------|-----|-------|
| App-wide test-mode banner | The cheapest honest fix, and the only one a signed-out storefront visitor is guaranteed to see. Renders in both layout branches. Vanishes by itself on `STRIPE_MODE=live`. | `app/views/application/_banner_container.html.erb` |
| `FuimeHelper#show_test_mode_banner?` | The banner rule lives in a helper rather than inline in the partial **because it is suppressed in development and test** — a view spec could otherwise never exercise it. Now unit-tested in all four environments. | `app/helpers/fuime_helper.rb`, `app/helpers/application_helper.rb` |
| Storefront states that a real card will not be charged | This is a public URL a teenager hands to actual customers. A plain "Pay" button was a promise the page could not keep, and the person let down is the teen's customer, in front of the teen. The form still works — the beta and every demo need it — the button now reads "Try a test payment", and the post-payment confirmation says no real money changed hands. | `app/views/fuime/storefronts/show.html.erb` |
| Cards page states the cards are test cards | The app-wide banner says it too, but the page that issues the card is where it needs saying — otherwise a teen tries to buy something and is declined at a checkout. | `app/views/events/card_overview.html.erb` |

Every one of these reads `StripeService.live?`, so going live removes all of
them at once with no copy to hunt down. That was the design constraint.

### Operator actions (nothing below is code)

| # | Action | Consequence if skipped |
|---|--------|------------------------|
| 1 | Set `S3__BUCKET`, `S3__REGION`, `S3__ACCESS_KEY_ID`, `S3__SECRET_ACCESS_KEY` (and `S3__ENDPOINT` if not AWS) on **both** `fuime-web` and `fuime-worker` | `render.yaml` already sets `ACTIVE_STORAGE_SERVICE=amazon`, but with no credentials behind it. Until this is done, every uploaded receipt still dies on the next deploy — silently. |
| 2 | Set `APPSIGNAL_PUSH_API_KEY` on both services, then add alerts on 500-rate and Sidekiq failures | Newly added to `render.yaml` as `sync: false`. Without it you learn about outages from a user's email; a key with no alert attached is still nobody watching. |
| 3 | Stand up a real `support@fuime.com` inbox | Every legal page now routes deletion, export, and consent-withdrawal requests there. These are COPPA obligations with a clock on them. |

### Verification

`spec/controllers spec/requests spec/policies spec/helpers`, assets built on both
sides, baseline measured in a clean worktree at `HEAD`:

| Tree | Result |
|---|---|
| `HEAD` (clean worktree, baseline) | 450 examples, **22 failures**, 14 pending |
| `HEAD` + this work | 474 examples, **22 failures**, 14 pending |

The +24 examples are exactly the 24 added here. Failure **lists** were diffed,
not just counts — an earlier session was burned by comparing counts alone (see
`known-failures.md`) — and the two lists are **identical**: no new failures, and
none of the 22 touches a surface this work changed. The 24 new specs, all green:

- `spec/requests/fuime/legal_pages_spec.rb` (12) — reachable without an account
  (a parent reading the agreement before accepting an invite has no account), no
  lingering Hack Club redirect, the published agreement is the versioned one and
  not the fallback, and all four pages stay indexable.
- `spec/helpers/fuime_helper_spec.rb` (5) — the banner rule across four
  environments, including that it disappears when Stripe goes live.
- `spec/controllers/fuime/storefronts_controller_spec.rb` (4 added) —
  test-mode and live-mode copy.
- `spec/controllers/fuime/onboarding_terms_spec.rb` (3) — **no spec anywhere
  rendered `users/edit`**, so a typo'd path helper in the new notice would have
  500'd the signup page behind a green suite. Note the fixture needs
  `full_name: nil`: `User#onboarding?` is `full_name_in_database.blank?`, and a
  populated user renders the settings branch instead.

Rubocop clean on all changed Ruby. `erb_lint` reports one `Layout/HashAlignment`
in `fuime/storefronts/show.html.erb`; it is **pre-existing** — verified by
linting the file at `HEAD`, where the same offence sits at line 84 before this
work shifted it to 106.

## Organization plans: Fuime's lineup, HCB's retired (2026-08-02)

### What was wrong

The "Available plans" panel in an organization's admin settings — and every plan
`<select>` behind it — listed all 18 `Event::Plan` subclasses. Fifteen of them
describe Hack Club programs Fuime does not run:

- **Hack Club's grant programs**: `Argosy2024`, `Argosy2025`, `Argosy2026`,
  `ArgosyFtcSim2025`, `ScGoogleGrant`, `HighSchoolHackathon` (a 2024 hackathon
  fee waiver, already marked DEPRECATED upstream).
- **Hack Club's own organizations**: `HackClubAffiliate`, `HackClubHQ`,
  `SalaryAccount` (HCB living-expense reimbursement).
- **HCB's fiscal-sponsorship fee ladder**: `Standard` at 7% plus `FivePercent`,
  `ThreePointFive`, `TwoPointNinePercent`, `TenPercent`, `FeeWaived` — labelled
  "full fiscal sponsorship (7.0%)" and so on. Fuime is not a fiscal sponsor and
  its fee is **4%** (`docs/fuime/LAUNCH_SPEC.md`).

Two strings had also been mangled by an earlier brand sweep into claims Fuime
would be making about itself: `HighSchoolHackathon` offering to waive "Fuime
fees" for high school hackathons, and `Internal` describing "the internal
workings of Fuime" in a 👻 joke inherited from HCB — visible to any admin.

An admin picking one of these got real behavior: `Argosy2025` forces the org
public and blocks incoming money; `HackClubAffiliate` grants every restricted
feature and sets a 35¢ mileage rate; `SalaryAccount` disables receipt
requirements. Wrong fee, wrong features, wrong story.

### What changed

`Event::Plan.selectable?` (class method, default `true`, inherited by
subclasses) splits the plans Fuime offers from the ones kept only so existing
rows resolve. Per **Rule 2 — disable, don't delete** — no class was removed and
no `event_plans` row was migrated; the 12 retired plans just declare
`selectable? => false`.

Fuime's lineup, all six reachable from the pickers:

| Plan | Fee | Purpose |
|---|---|---|
| `Standard` | 4.0% | Default for a venture: money in, cards, receipts, reimbursements |
| `Founders` **(new)** | 0.0% | Fee waived for early / hand-onboarded ventures |
| `SpendOnly` | 0.0% | Incoming money blocked |
| `CardsOnly` | — | Cards only, can't raise |
| `Terminated` | — | Frozen and hidden (operational state) |
| `Internal` | 0.0% | Ledger's own clearing and fee accounts (operational state) |

`Founders` is new because upstream's bare `FeeWaived` had no `label` of its own
and so rendered as an unexplained "full fiscal sponsorship (0.0%)". `FeeWaived`
stays as the base tier — `HackClubAffiliate` and friends still inherit from it —
but is no longer offered directly.

`Event::Plan.select_options(current)` builds the `<select>` pairs. It takes the
org's current plan and **re-adds it if retired**: without that, an admin opening
settings for an org on a legacy plan would see a select whose `selected:` value
matched no option, and saving any unrelated field on that form would silently
move the org onto whichever plan the browser defaulted to. The admin *filter* in
`admin/_events_filter` deliberately still lists every plan — it is how you find
the orgs sitting on a retired one.

`FALLBACK_REVENUE_FEE` went 0.07 → 0.04, and `Standard#revenue_fee` now reads it
rather than hardcoding a second copy. This is the fee `Event#revenue_fee` falls
back to when an org has no plan at all, so leaving it at 7% would have
overcharged exactly the orgs already in a broken state.

### Files touched

- `app/models/event/plan.rb` — `FALLBACK_REVENUE_FEE`, `selectable?`,
  `selectable_plans`, `legacy_plans`, `selectable_plans_by_popularity`,
  `select_options`
- `app/models/event/plan/founders.rb` — new
- `app/models/event/plan/standard.rb` — 4% fee, Fuime label and description
- `app/models/event/plan/internal.rb` — selectable, description rewritten
- `app/models/event/plan/{spend_only,cards_only}.rb` — descriptions
- 12 legacy plans — `selectable? => false` plus a one-line reason each
- `app/views/events/settings/_admin.html.erb` — panel lists the lineup and
  names the retired plans separately; both pickers use `select_options`
- `app/views/admin/event_new.html.erb`,
  `app/views/events/activation_flow.html.erb` — `select_options`
- `app/views/admin/_events_filter.html.erb` — comment only, behavior unchanged
- `spec/models/event/plan_spec.rb` — 13 added

### Retired plans keep their own label

`Standard#label` became "Fuime standard (4.0%)", and the retired fee tiers
inherit it — so `TenPercent` began rendering as "Fuime standard (10.0%)" in the
admin filter, advertising a rate Fuime does not offer. `FeeWaived`,
`FivePercent`, `TenPercent`, `ThreePointFive` and `TwoPointNinePercent` now
declare `"legacy HCB fiscal sponsorship (#{revenue_fee_label})"`. Safe to add on
`FeeWaived` specifically because all six of its subclasses already override
`label`.

### Verification

Full suite, both sides, parallel, separate databases — see
`docs/fuime/known-failures.md` for the procedure and the caveat.

| Tree | Examples | Failures |
|---|---|---|
| Plan changes reverted (baseline) | 2152 | **64** |
| Plan changes applied | 2162 | **64** |

Failure lists **byte-identical** via `comm` in both directions; the +10 examples
are the 10 added to `plan_spec`. None of the 64 is a plan, fee, disbursement,
storefront, legal-page or helper spec. Rubocop clean on all 22 plan files;
erb_lint clean on the 4 views.

`plan_spec` calls `Rails.application.eager_load!` because `available_plans` is
`descendants` and `config.eager_load` is `ENV["CI"].present?` in test — without
it, every assertion about the *set* of plans silently depends on what an earlier
spec happened to reference.

### Not done

Fee percentages are the only money-model change here. Fiscal-sponsorship copy
survives elsewhere — `app/helpers/marketing_helper.rb` FAQ answers,
`static_pages/branding.html.erb`, `events/termination.pdf.erb`,
`disbursements/_form` ("Charge fiscal sponsorship fee?"), and
`static_pages/faq.html.erb` — none of it plan-driven, all of it still claiming
501(c)(3) sponsorship. Separate pass.

`HackClubAffiliate#contract_skip_prefills` maps DocuSeal field names and reads
`"Fuime" => ["Fuime ID"]` after the brand sweep renamed what were HCB template
field names. Left alone: those names must match a template, the plan is retired,
and `contract_docuseal_template_id` is unset by default anyway.

### Storage made provider-agnostic (2026-08-02)

Asked: "doesn't Render have its own storage? I don't want to use S3."

Render does have persistent disks, and they **cannot** serve Fuime. Per Render's
docs a disk is "accessible by only a single service instance" and "You can't
access a service's disk from any other service"; attaching one also forbids
scaling past one instance and rules out zero-downtime deploys. Fuime runs two
services and `fuime-worker` demonstrably reads uploaded bytes —
`Receipt::SuggestPairingsJob` OCRs receipts through RTesseract/MiniMagick,
`ProcessColumnCheckDepositJob` calls `check_deposit.front.open`, and Active
Storage's own `AnalyzeJob` downloads every new blob. A disk on `fuime-web` is
invisible to all of it, so receipt OCR and pairing would fail silently while the
upload appeared to succeed.

The real ask — *not AWS* — costs nothing, because Rails' S3 service speaks the
S3 **protocol**, not AWS specifically.

| Change | Why | Files |
|--------|-----|-------|
| `amazon:` block takes an optional `S3__ENDPOINT` + `force_path_style` | Points Active Storage at Cloudflare R2, Backblaze B2, or MinIO with no code change. Emitted by ERB **only when set**, because `endpoint: nil` is not the same as omitting the key. | `config/storage.yml` |
| `S3__ENDPOINT` added to both services | Optional; unset means AWS. | `render.yaml` |
| §3.2 retitled "Object storage", records the disk constraint | It read "AWS S3 — REQUIRED", which is what prompted the question. | `docs/fuime/LAUNCH_SPEC.md` |

**Recommendation: Cloudflare R2** — S3-compatible, no egress fees, and cheaper
than S3 for records held seven years. `S3__REGION=auto`,
`S3__ENDPOINT=https://<account-id>.r2.cloudflarestorage.com`.

Verified in-container both ways: with `S3__ENDPOINT` unset the resolved config
has no `endpoint` key at all; with it set to an R2 host,
`ActiveStorage::Service.configure` builds an `S3Service` whose client reports
that endpoint and `force_path_style: true`. The service name stays `amazon` —
renaming it would be a migration of every deployment's env for no gain.

---

## 2026-08-03 — P0: say only what is true (legal review remediation)

Branch `fuime/p0-honest-posture`. Prompted by `docs/fuime/LEGAL_RESEARCH.md`, a
seven-workstream primary-source review of whether Fuime can operate at all in
the U.S. Its two structural findings are recorded in `CLAUDE.md` as constraints
L1–L8; this entry covers only the copy and disclosure work, which needed no
counsel and no architecture change.

The review's finding that mattered most for this pass is narrow and cheap to
fix: **Fuime was describing a product it does not have.** Three separate
surfaces asserted capabilities and relationships that do not exist in the
codebase. None of that requires a lawyer to correct — it requires saying less.

| Change | Why | Files |
|--------|-----|-------|
| Guardian invite no longer promises the parent will "verify their identity" | Fuime performs no identity verification. `Guardianship#accept!` records a checkbox, timestamp, IP and user agent — the Guardian Agreement §6 says so in writing, and the storefront badge was already downgraded to "Guardian on account" for this reason. The promise was the defect, not the missing feature. Now names what accepting actually is, and links the agreement. | `app/views/guardianships/new.html.erb` |
| Standing status disclosure added to the app footer | Fuime shows balances, a ledger and cards — the presentation that invites an assumption of a bank and deposit insurance. 12 CFR 328.102(b)(3)(ii) (binds non-banks since 2025-01-01, untouched by the 2025–26 amendments, which reached Subpart A signage only) makes the *omission* of information needed to prevent that assumption the violation. Stated unconditionally, and in the always-visible block rather than `.footer-extras`, for the same reason the legal links are. | `app/views/application/_footer.html.erb` |
| Disclosure duplicated into the public storefront | The storefront renders through the no-nav layout branch, which never renders `application/_footer`. It is also the one page where a stranger is asked for a card number, so it is where an unrebutted assumption costs most. A refactor that unifies the layouts should delete the duplicate. | `app/views/fuime/storefronts/show.html.erb` |
| "business account" → "venture" across guardian, onboarding and mailer copy | "Your business account" asserts the minor holds a deposit-style account; no bank account exists, and under the intended architecture the account is the guardian's. The phrasing also inverted ownership — "their account, with you on it" misdescribes who carries the obligations. The guardian is the signer and responsible adult; the minor operates. | `app/views/guardianship_mailer/{invite,accepted}.html.erb`, `app/views/user_mailer/onboarded.html.erb`, `app/views/event/applications/_begin.html.erb`, `app/views/guardianships/show.html.erb`, `app/controllers/concerns/fuime/guardianship_enforcement.rb` |
| FAQ no longer says an under-18 "cannot sign a contract on your own" | Not what the law says. A minor *can* sign; the contract is voidable at the **minor's** option (infancy doctrine — Cal. Fam. Code §§ 6700/6710, and *Doe v. Epic Games*, 435 F. Supp. 3d 1024 (N.D. Cal. 2020), where a minor's disaffirmance defeated an arbitration clause). That asymmetry is the entire reason the guardian structure exists, so the answer now teaches it instead of flattening it into a false absolute. | `app/views/static_pages/faq.html.erb` |
| Marketing spec pins bank-partner and insurance claims separately | `spec/requests/marketing_spec.rb` already pinned the disabled funders pages against the 501(c)(3)/EIN claims. It did not pin the *banking* claims in the same copy ("held at Fuime's banking partners, Column N.A. and The Business Bank, and are FDIC-insured through the IntraFi network"), which are the class the FDIC polices directly. Re-enabling those pages now trips on both. | `spec/requests/marketing_spec.rb` |
| New spec pins the status disclosure itself | The failure mode is silent: nobody notices a missing footer paragraph until it is quoted back at them. Asserts the load-bearing clauses (not the full paragraph, which will be edited) on `/faq`, `/terms` and a public storefront, plus the inverse — that the storefront makes no affirmative insurance claim. | `spec/requests/fuime/status_disclosure_spec.rb` (new) |

**Not changed, deliberately.** The disabled `/for/funders` marketing surface and
the fiscal-sponsorship / verification letters keep their FDIC and 501(c)(3) copy
in the tree. Both are unreachable *and* pinned by specs that go red on
re-enabling (`marketing_spec.rb`, `documents_letters_spec.rb`), which is two
locks rather than one; deleting ~1,600 lines of upstream marketing would also
cost the ability to diff against `hackclub/hcb`. CLAUDE.md Rule 2.

**Verification.** rspec could not be run: `bundle exec rspec` reports the
executable missing and the Docker daemon is down, so the container path in
`known-failures.md` was unavailable too. This is the same toolchain gap that
file already documents. Substituted for it:
`ruby -c` on every changed `.rb` (all pass); a grep sweep of `app/views`,
`app/mailers` and the Fuime helpers for `banking|neobank|checking|savings|FDIC`,
whose only remaining hits are the intended disclaimers, factual statements about
*Stripe's* partners, and the two disabled-and-pinned surfaces above. ERB was
**not** verified by `ruby -rerb` — stdlib ERB rejects the multi-line `<%# %>`
comments this codebase uses throughout, and an unedited file from `HEAD` fails
the same check, so that signal is noise. Rails uses Erubi. **The new and
amended specs have not been executed; run them in Docker before merging.**

### Same pass — the marketing site and the brief it was built from

`site/` is a separate Node service on `fuime.com` (the Rails app is on
`app.fuime.com`), and it described a **materially different product** from the
one the code implements: Stripe Connect and "we never hold your money" (no
Connect code exists), a parent ID check with "Stripe holds your ID, not fuime"
(no verification of any kind exists), and 7% + $15/mo (the app charges 4%, no
monthly fee). This was the largest single divergence in the repo.

| Change | Why | Files |
|--------|-----|-------|
| Connect / no-custody architecture restated as roadmap, not fact | It is the committed plan (CLAUDE.md L1) but is not built. Pages now say what happens today — private beta, Stripe test mode, no real money — and label the target architecture as future. | `site/index.html`, `site/parents.html`, `site/pricing.html` |
| ID-check claims removed | "One ID check at signup. That is the whole ask." and a whole card headed "Stripe holds your ID, not fuime" described a KYC flow that does not exist. Replaced with what acceptance actually is. | `site/parents.html` |
| Pricing aligned to the plan lineup, with Stripe's cut disclosed | Starter $0 / Standard 7% / Pro ~$15/mo + 4% / Founders 0%, and Stripe's ~2.9% + 30¢ named wherever a fee appears. A headline rate that hides the processing fee is the hidden-fee pattern the FTC pleaded against Dave Inc. (2024). Subscriptions bill the guardian — a minor's payment authorisation is voidable, the guardian's is not. | `site/pricing.html`, `site/index.html`, `site/style.css` |
| **`site/docs/BRIEF.md` rewritten — the root cause** | The brief is the file "every worker on this site reads first… It is the contract", and it asserted the target architecture in the present tense. The site was built faithfully *from* it, which is how the false claims got there. Fixing only the HTML would have let the next contributor regenerate them. It now separates **Shipped today** from **Roadmap, and must be labelled as such**, and carries the pricing and ownership rules. | `site/docs/BRIEF.md` |

**Verification.** Grep sweep over `site/` and `app/` for `one ID check`,
`Stripe holds your ID`, `government ID you upload`, `7% of collections`,
`verify their identity`, and present-tense `never hold your money` returns no
false claims; the only survivors are the new pricing copy and explicitly
labelled roadmap statements. The status disclosure now appears on
`site/{index,parents,pricing}.html`, the app footer, and the storefront. The
site is static HTML with no build step or test suite.

#### Known gap this pass created, deliberately left open

Aligning the site to the agreed pricing lineup (Starter / Standard 7% / Pro
$15/mo + 4% / Founders 0%) moved the site **ahead of the app**, which is the same
class of divergence this pass existed to close — just pointing the other way.
The app today ships `Event::Plan::Standard` at **4%**
(`Event::Plan::FALLBACK_REVENUE_FEE = 0.04`), a `Founders` plan at 0%, and has
**no Starter or Pro class at all**; `Fuime::PaymentLinkService::FUIME_PLATFORM_FEE_PERCENT`
is likewise `4`.

Why it was not fixed here: that constant is stamped into Stripe metadata, posted
as its own negative ledger line, and read back by the proportional
refund/chargeback reversal logic (`PaymentWebhookHandler#refund_platform_fee`).
Three interacting money paths, and **the test suite could not be run this
session** (see the verification note above). Changing fee arithmetic with no way
to execute a spec is not a trade worth making for copy parity.

Why it is survivable in the meantime: the site states "nothing is billed during
the private beta" in its metadata, its hero chip and its pricing FAQ, and the app
bills nobody — Stripe runs in test mode. The published lineup is therefore a
forward price list for a product that is not charging, not a
misdescription of what anyone is paying.

**Top P1 item, before anyone is billed:** move the plan lineup to the published
tiers — `app/models/event/plan.rb` (`FALLBACK_REVENUE_FEE`),
`app/models/event/plan/standard.rb`, new `Starter` and `Pro` classes,
`app/services/fuime/payment_link_service.rb` (`FUIME_PLATFORM_FEE_PERCENT`) —
with specs, in a container where rspec runs. Preserve the existing rule that a
retired plan stays selectable for an org already on it, so nothing silently
migrates. Subscription billing must charge the guardian, never the minor.

---

## 2026-08-03 — Guardian oversight: implementing a promise the agreement already made

Same branch. This is platform work, not copy: §3 of the guardian agreement
("You can see everything") tells the signing adult they will have visibility
into the minor's "transactions, balances, and the people on their team" and that
it **"cannot be turned off by the minor"** — and nothing implemented it.
`guardianships_as_guardian` was rendered in exactly one template, the *admin*
user page. A guardian's only authenticated surfaces were the invite, the
agreement record, revoke and resend. `EventPolicy#reader?` carried a comment
saying "a guardian needs to see the ledger they are responsible for", but it
resolved solely through `OrganizerPosition`, and accepting a guardianship creates
none — so the predicate was false for every guardian who ever signed.

### The design decision CLAUDE.md Milestone 4 asked to have recorded

Milestone 4 left this open: "Implement as a new OrganizerPosition role if the map
shows that's clean; otherwise a parallel association."

**Chosen: derive guardian read access from the `Guardianship` record, not from an
OrganizerPosition granted at acceptance.** The deciding clause is "cannot be
turned off by the minor". An organizer position is org membership, and the minor
is a *manager* of their own venture (the column defaults to `role: 100`,
manager) — so they could delete the row and switch off the single guarantee their
parent was asked to rely on when they signed. Revoking a *guardianship* is
already correctly restricted to the guardian and admins
(`GuardianshipPolicy#revoke?` excludes the minor deliberately). Deriving the
access from the guardianship makes the promise structurally true rather than
true-by-convention. It also avoids listing a parent as a team member on the
venture's own team surfaces, which they are not.

| Change | Why | Files |
|--------|-----|-------|
| `Guardianship.overseeing_event(user, event)` scope | "Is this user entitled to oversee this venture?" — active guardianships held by the user over a minor with a live position on the event. Join is scoped to `deleted_at: nil` because positions are `acts_as_paranoid`, so a removed team member's guardian loses oversight along with them. | `app/models/guardianship.rb` |
| `User#guardian_of_event?`, `#active_wards`, `#overseen_events` | `wards` spans pending and revoked guardianships, which is not what any authorization decision wants; `active_wards` is the scoped version. | `app/models/user.rb` |
| `EventPolicy#reader?` also grants `guardian_reader?` | The mechanism the existing comment described but did not have. | `app/policies/event_policy.rb` |
| `GET /guardian` → `guardianships#index` + view | The guardian's overview: wards, their ventures, settled balances, links into the ledger — and, in the other direction, a teen's view of their own invite so chasing an unresponsive parent no longer requires keeping the email. `:index` on the existing resource rather than a new route, because `:show` is token-addressed and the two never collide. | `config/routes.rb`, `app/controllers/guardianships_controller.rb`, `app/views/guardianships/index.html.erb` |
| Nav entry, shown only to users with a guardianship either way | An adult running their own venture sees no stray parental furniture. | `app/views/application/_user_menu.html.erb` |

**Read-only by construction.** `member?` and `manager?` do not consult
`guardian_reader?`, so a guardian can see a venture and act on nothing in it —
oversight is not participation, and a guardian who wants to intervene revokes.
Verified by auditing all 27 `reader?` call sites in `EventPolicy`: every
reader-gated predicate is a view (`show?`, `team?`, `balance_by_date?`,
`reimbursements?`, …). The one that reads write-adjacent, `new_transfer?`, is the
*form*; the write is `create_transfer?`, which requires `admin_or_manager?` — and
`disbursements` writes are independently blocked by `Fuime::DisabledModules`.
The guardianship-enforcement filter already exempts anyone who
`permitted_to_operate_business?`, so an adult guardian is not bounced, while a
not-yet-onboarded stub guardian can still reach `/guardian` because
`guardianships` is on its allowlist.

Balances shown are `settled_balance_cents` only. Fuime posts incoming payments as
**unfronted** pending transactions (`fronted: false`), so a figure that counted
them would tell a parent money is available that their teen cannot spend.

**Verification.** Still no runnable suite (see the note above — no rspec
executable, Docker daemon down). `ruby -c` passes on all eight changed Ruby
files. Two new spec files were written and **have not been executed**:
`spec/policies/event_policy_guardian_spec.rb` (the §3 contract: active grants
read, pending does not, revocation takes effect immediately, an unrelated adult
gets nothing, and the two examples pinning that the minor cannot turn it off) and
`spec/controllers/guardianships_controller_index_spec.rb` (controller-spec style
with `SessionSupport` + `render_views`, matching this repo's convention for
authenticated coverage). **Run both before merging.**

---

## 2026-08-03 — Stripe Connect: ending the pooled-account model

Same branch. This is the change CLAUDE.md L1 exists to require. Money-in no longer
lands in Fuime's own Stripe balance; each venture gets a **connected account the
guardian owns**, Stripe holds and settles the funds, and Fuime takes its cut as a
platform fee. Fuime is out of the flow of funds, which is what removes the
money-transmission exposure (18 U.S.C. § 1960) and the Stripe ToS violation the
pooled model carried.

### The account configuration, and why every field is forced

```ruby
controller: {
  losses:                 { payments: "stripe" },
  fees:                   { payer: "account" },
  requirement_collection: "stripe",
  stripe_dashboard:       { type: "none" }
}
```

`losses.payments = stripe` is the choice; the rest follows from it. Stripe
documents `requirement_collection = application` as **incompatible** with
`losses.payments = stripe`, so choosing "Stripe eats negative balances" forces
"Stripe collects the KYC" — which is also a privacy win: the guardian's SSN and
identity documents go to Stripe and never enter Fuime's database.
`stripe_dashboard.type = none` keeps the guardian inside Fuime. This combination
is permitted and is Stripe's own recommended default for platforms new to
embedding payments.

**The unavoidable consequence, documented in the flow's copy rather than hidden:**
because requirement collection is Stripe's, onboarding must use embedded
components, and the guardian hits one Stripe-owned authentication popup inside the
otherwise-embedded form. The flag that would remove it
(`disable_stripe_user_authentication`) requires `requirement_collection =
application`, i.e. owning every chargeback. The trade is obviously right for a
pre-launch company serving minors, so the popup is accepted and the guardian is
warned about it in advance — a surprise Stripe window in a flow about a child's
money reads as a phishing attempt.

| Change | Why | Files |
|--------|-----|-------|
| `stripe_connected_accounts` table + `StripeConnectedAccount` | One per venture (`event_id` UNIQUE — that index *is* the anti-commingling guarantee; sharing an account across ventures would recombine the revenue this migration exists to separate). Mirrors Stripe's fields so "can this venture be paid?" is answerable without a network call on every storefront render. | `db/migrate/20260803120000_*`, `app/models/stripe_connected_account.rb` |
| **No AASM**, despite it being this repo's state-machine gem | Stripe owns this object's state: capabilities change because a verification cleared or a document expired *at Stripe*, not because Fuime transitioned anything. A local machine would give a second authoritative-looking answer that can silently disagree, and the failure modes are the worst available — telling a family they can take payments when they cannot, or refusing payments Stripe would have accepted. Fields are mirrored verbatim; `#status` is derived. | `app/models/stripe_connected_account.rb` |
| `ready_for_payments?` ignores `requirements.currently_due` | Stripe routinely leaves requirements on an account it is still happy to charge for — a grace period, not an outage. Gating on it would take a working venture's storefront down. Surfaced separately as `#requirements_outstanding?`. | same |
| Charging and paying out are separate predicates | A venture can legitimately collect before its bank details clear. Collapsing them produces the one failure a fifteen-year-old cannot debug: money arrives, then appears stuck. | same |
| `Fuime::ConnectOnboardingService` | Creates the account, mints Account Sessions, re-syncs. Local row written **before** the Stripe call so a crash leaves a visibly-incomplete row rather than a Stripe account Fuime has no record of (mirrors `StripeCardholderService::Create`). | `app/services/fuime/connect_onboarding_service.rb` |
| **Every Stripe call passes `api_key:` explicitly** | `config/initializers/stripe.rb` sets the global `Stripe.api_key` from `Rails.env.production? ? :live : :test`, which does **not** consult `StripeService.mode`. In production with `STRIPE_MODE=test` — the current, intended posture — the global key is the LIVE one. Creating a connected account under it would produce a real live Stripe account for a child's business while every screen says "test mode". | onboarding service, payment link service |
| Checkout is now a **direct charge** on the connected account | `stripe_account:` request option + `payment_intent_data[application_fee_amount]`. Direct charges put refunds and disputes on the venture's balance, which is the only charge type coherent with Stripe carrying negative-balance liability — destination charges route every chargeback through Fuime's balance first. | `app/services/fuime/payment_link_service.rb` |
| Platform fee now reads `event.plan.revenue_fee` | The hardcoded `FUIME_PLATFORM_FEE_PERCENT = 4` never consulted the plan, so a **Founders-plan venture whose entire promise is 0% was still being charged 4%**. The constant survives, derived from `Event::Plan::FALLBACK_REVENUE_FEE`, for prose that is not venture-scoped (FAQ, Terms) and as a webhook fallback. Zero fees omit the parameter entirely — Stripe rejects a zero application fee. | payment link service, `app/views/fuime/storefronts/show.html.erb` |
| `create_payment_link` deleted | Dead code (no callers in app, lib or specs) that built Product + Price + PaymentLink on Fuime's own account. Removed rather than migrated: the first person to reach for "we already have a payment-link helper" would silently reintroduce custody. A note marks where it was. | payment link service |
| Guardian onboarding flow: status / setup / return / refresh | `return` re-asks Stripe rather than trusting the exit — leaving the flow means only that it was entered and exited, and treating it as success is the classic Connect bug. `refresh` serves JSON to the component and HTML to a human. | `app/controllers/fuime/payment_setups_controller.rb`, `app/views/fuime/payment_setups/*`, `config/routes.rb` |
| `EventPolicy#setup_payments?` — the deliberate exception | This is the one place a guardian may *write*. Justified because the thing written is not the venture but the guardian's own Stripe account: Stripe requires the under-18 account's owner to be the adult, and onboarding collects that adult's DOB/address/SSN-last-4, which a teen cannot supply and must not be asked for. So the teen who runs the business is excluded from setup — the example most likely to look like a bug without the reasoning. | `app/policies/event_policy.rb` |
| Second, Connect-scoped webhook endpoint | Stripe scopes endpoints separately for the platform and for connected accounts, each with its own signing secret, so these cannot share the payment endpoint however similar the code looks. `account.updated` is the only signal that arrives when verification completes asynchronously — without it a guardian finishes onboarding, Stripe verifies ten minutes later, and the venture's storefront stays dark with nothing to point at. | `app/controllers/fuime/webhooks_controller.rb`, `app/services/fuime/connect_webhook_handler.rb`, `render.yaml` |
| Storefront and checkout now gate on `Event#accepts_payments?` | `is_public` defaults to **true**, so it never gated anything: every activated venture rendered a working payment form with nowhere for the money to go. | `app/controllers/fuime/checkouts_controller.rb`, storefront view |
| `@stripe/connect-js` added | `loadConnectAndInitialize` ships in this package; only `@stripe/stripe-js` was present. Installed (3.4.6), lockfile updated. | `package.json`, `yarn.lock`, `app/javascript/controllers/stripe_connect_onboarding_controller.js` |

### Bug fixed on the way past

`Fuime::StorefrontsController` computed its public "Guardian on account" badge
from `point_of_contact.has_active_guardian?` — but `point_of_contact` is the
**admin who activated the venture** (`Event::Application#activate_event!` passes
the acting admin), so the badge was publishing whether a *Fuime staff member* has
a parent. There was no query anywhere for "who is the responsible adult for this
venture"; there is now (`Event#overseeing_guardians` / `#has_overseeing_guardian?`),
returning a relation because a venture can legitimately have two — two co-founders
with different parents — and picking `.first` is how you assert something about the
wrong family.

### ⚠️ Product decision this forces, for a human not an engineer

**Choosing Stripe-liability means Fuime cannot use Stripe Issuing or Treasury.**
Stripe lists this among the consequences of `losses.payments = stripe`, alongside
"you can't pause payments or payouts for your connected accounts" and "you can't
directly debit connected account balances".

This collides with a decision made in this repo *yesterday*: `stripe_cards` and
`stripe_cardholders` were **removed from the disabled-modules list on 2026-08-02**
and the cards UI re-enabled. Issuing debit cards for ventures and pushing
negative-balance losses to Stripe are **mutually exclusive**. Fuime must pick:

* **Keep Stripe-liability** (this commit): no venture debit cards, ever, under this
  configuration. Suspension must be enforced in Fuime's own layer — refuse to
  create Checkout Sessions — because Stripe will not let the platform pause a
  connected account.
* **Keep the cards roadmap**: switch to `losses.payments = application`, and Fuime
  owns every chargeback and negative balance on every teenager's business.

Nobody should discover this after building card UI. Flagged here, in
`docs/fuime/LEGAL_RESEARCH.md`, and in the handoff note.

### Verification — read this before trusting any of it

Still no runnable suite (no rspec executable, Docker daemon down — same gap
`known-failures.md` documents). `ruby -c` passes on all changed Ruby; `yarn add`
succeeded. Beyond that:

* **Nothing here has been executed against Stripe, even in test mode.** No account
  has been created, no Account Session minted, no webhook received. The parameter
  shapes come from Stripe's current documentation, not from a successful call.
* **The Stripe gem is pinned to 11.7.0** (late 2024). `Stripe::AccountSession`
  is expected to exist in it but **was not verified** — the gems are not installed,
  so the class could not be introspected. If `AccountSession` is missing, upgrade
  the gem or fall back to Account Links (which would mean giving up the embedded
  flow and accepting a redirect). **Check this first.**
* Five new/changed spec files are **unexecuted**:
  `spec/models/stripe_connected_account_spec.rb`,
  `spec/policies/event_policy_payment_setup_spec.rb`,
  `spec/policies/event_policy_guardian_spec.rb`,
  `spec/controllers/guardianships_controller_index_spec.rb`,
  `spec/requests/fuime/status_disclosure_spec.rb`.
* The **ledger semantics are not reworked**. Under direct charges the gross payment
  lands in the family's Stripe balance and Fuime sees only its application fee, so
  `Fuime::PaymentWebhookHandler`'s `CanonicalPendingTransaction` is now a *mirror of
  someone else's balance* rather than a record of funds Fuime holds — which is what
  `docs/fuime/LEGAL_RESEARCH.md` concluded it should become, but the handler's
  `record_platform_fee` still posts its own fee line and is now redundant with
  `application_fee_amount`. Next session's work.

---

## 2026-08-04 — Ledger for Connect direct charges, and payouts to the family's bank

Completes the item the previous entry left open ("the ledger semantics are not
reworked … next session's work") and adds the money-out half of the no-custody
architecture.

### Resolved from the previous session's open questions

* **`Stripe::AccountSession` DOES exist in the pinned stripe 11.7.0.** So does
  `Stripe::Payout`, `Stripe::Balance` and `Stripe::ApplicationFee`. The embedded
  onboarding flow does not need to fall back to Account Links. Verified by
  introspecting the installed gem, not by reading docs.
* **The previously unexecuted spec files now run.** `bundle exec rspec` works via
  Docker (daemon was simply down; `docker compose up -d db redis` plus
  `rails db:migrate` on RAILS_ENV=test was all that was needed).

### Bug found and fixed: the whole Connect onboarding flow was 500ing

`EventPolicy#setup_payments?` and `#payment_setup_status?` were defined BELOW the
`private` keyword. Pundit resolves a query with `public_send`, and
`Fuime::PaymentSetupsController` both calls `authorize @event, :setup_payments?`
and reads `policy(@event).setup_payments?` directly — so every request to the
payment-setup flow raised `NoMethodError`. Moved above `private`, with a comment
saying why they must stay there. `spec/policies/event_policy_payouts_spec.rb` pins
the visibility of all five Fuime predicates so it cannot regress silently.

The previous session's own specs were reporting this; they had never been run.

### New: the ledger sees direct charges (files added)

* `app/services/fuime/venture_ledger.rb` — single owner of the ledger-posting
  primitive AND of the idempotency key scheme. The key scheme is deliberately
  SHARED with the pooled path: keys identify a Stripe object, not a delivery of
  one, so if a webhook endpoint is ever misconfigured to receive both platform and
  connected-account events, a payment delivered twice posts one ledger line rather
  than two. `Fuime::PaymentWebhookHandler` was refactored to delegate its key
  construction here (keys byte-identical, behaviour unchanged).
* `app/services/fuime/connect_payment_recorder.rb` — money in for direct charges.
  Three deliberate differences from the pooled handler:
  1. the venture is resolved from `event.account`, not from `fuime_event_id`
     metadata (Stripe's statement beats Fuime's own annotation);
  2. the fee is READ from `application_fee_amount` rather than computed from the
     plan, so a posted line can never disagree with what Stripe deducted, and a
     0%-plan venture gets no phantom fee line;
  3. **the fee rebate waits for `application_fee.refunded`.** Stripe does not
     return a platform's application fee when a charge is refunded unless the
     refund asked it to, so the pooled handler's proportional rebate-on-refund
     would print a credit into a family's ledger for money still in Fuime's
     account.
* `app/services/fuime/connect_payout_recorder.rb` — money out. Debits at
  `payout.created` (that is when Stripe moves the balance, not `payout.paid`),
  credits back on `payout.failed`/`canceled`, and only ever reverses a debit it
  actually posted.

### New: payouts (teen requests, guardian approves)

* `db/migrate/20260804120000_create_payout_requests.rb`, `app/models/payout_request.rb`,
  `app/services/fuime/payout_service.rb`, `app/controllers/fuime/payouts_controller.rb`,
  `app/views/fuime/payouts/index.html.erb`, four routes, one nav item.
* The approval gate is the ownership structure from L2 made operational, not a
  parental-controls feature: the guardian owns the account and the funds, so a
  minor cannot move money out of it alone. Enforced in THREE places —
  `EventPolicy#decide_payout?`, `Fuime::PayoutService#approve!`, and a
  `PayoutRequest` validation that the approver is an overseeing guardian.
* `Fuime::ConnectOnboardingService` now creates accounts with
  `settings.payouts.schedule.interval = manual`. Without it Stripe drains the
  balance on a timer and refuses platform-created payouts, which would make the
  approval gate theatre over money that was leaving anyway.
* `Fuime::TaxTrackerService::EXCLUDED_MEMO_PATTERNS` gains `"payout"`. A payout is
  the family moving already-earned money to their own bank — neither income nor a
  deductible expense. Counting it as an expense would UNDERSTATE a teen's taxable
  income, which is the harmful direction.

### Verification

`spec/services/fuime/ spec/models/{payout_request,stripe_connected_account,guardianship,user_guardianship}_spec.rb
spec/policies/ spec/controllers/fuime/ spec/requests/fuime/` — green except the
one pre-existing `comment_policy_spec` factory failure already recorded in
`known-failures.md` ("Company name is too long"). New coverage: 22 examples for
the Connect payment recorder, 19 for the payout recorder, 24 for PayoutRequest, 21
for PayoutService, 15 for the payout policy, 16 for the payouts controller.

### Still not done

* **Nothing here has touched a real Stripe account, even in test mode.** No
  connected account created, no payout sent, no webhook received from Stripe
  itself. Every payload shape in the specs is constructed by hand from Stripe's
  documentation. `settings.payouts.schedule.interval = manual` in particular is
  the claim most worth verifying against a live test-mode account, because
  platform control of the payout schedule interacts with
  `controller.losses.payments = stripe` and that combination was not confirmed.
* **Stripe's own processing fee is not posted to the ledger.** The venture's
  balance is gross minus Stripe's fee minus Fuime's fee, but only Fuime's fee gets
  a line, so the ledger currently overstates the balance by Stripe's cut. Needs
  the charge's `balance_transaction`.
* **No refund-creation path exists**, so whether a family gets Fuime's fee back on
  a refund is currently decided by nobody. When that path is built,
  `refund_application_fee` is the switch, and choosing not to pass it means Fuime
  keeps its cut on a sale the family had to unwind.
* Under-13 support (L6) is untouched: `User#minimum_age_requirement` still refuses
  under 13, and the COPPA program it would require does not exist.

### Addendum, same session — three more pre-existing bugs the specs were already reporting

Running the *tracked* Fuime specs (which the previous session's work had broken but
never executed) surfaced these. None were caused by the payout/ledger work above.

1. **The standing "not a bank" disclosure never rendered for signed-out visitors.**
   `app/views/layouts/application.html.erb` rendered `application/_footer` in the
   app-shell branch only, not in the signed-out branch — so `/faq`, `/terms`,
   `/privacy` and the guardian agreement showed no FDIC disclosure to anyone
   without an account. A parent reading the terms before accepting an emailed
   guardian invite is exactly that reader, and 12 CFR 328.102(b)(3)(ii) makes the
   OMISSION the violation. Footer now renders on both branches;
   `Fuime::StorefrontsController` opts out with `hide_footer` because it carries its
   own payer-facing copy and stating it twice reads as boilerplate.

2. **`Fuime::CheckoutsController` and the storefront specs were written for the
   pooled model.** Both now require a venture to have a Stripe account Stripe will
   charge on (`accepts_payments?`), which is correct, but nine tracked examples
   still assumed the old always-payable behaviour. Specs updated to create a ready
   connected account, and the refusal branch — previously covered by nothing — is
   now pinned in both files. Also fixed an assertion that expected `"4%"` when the
   view renders `number_to_percentage(precision: 1)` = `"4.0%"`; it now derives the
   expected string from `event.plan.revenue_fee` so a plan change cannot leave it
   passing against the wrong number.

3. **A seed-dependent flake in the storefront spec.** `include("Pay #{event.name}")`
   asserted against rendered HTML with a Faker-generated name, so any name
   containing `'` or `&` was escaped in the output and failed on some seeds only.
   The name is now pinned to one with no escapable characters.

**Suite state after all of the above:** `spec/services/fuime/ spec/models/{payout_request,
stripe_connected_account,guardianship,user_guardianship}_spec.rb spec/policies/
spec/controllers/fuime/ spec/requests/fuime/ spec/requests/marketing_spec.rb`
= **370 examples, 1 failure**, that one being the pre-existing `comment_policy_spec`
factory issue in `known-failures.md`. Was 16 failures when this session started
measuring, before any of the above was written.

---

## 2026-08-04 (later) — Card groundwork: create-time account profiles

Founder decision: pursue a **business-expense card** on Stripe Issuing with a
**mixed `losses.payments` fleet**, so only card-cohort families pay the cost.

### Why this shape, and what was explicitly NOT built

The original ask was to issue cards without disclosing to Stripe that a minor is
the spender. That was not built, and it is also unnecessary: per
`docs/fuime/LEGAL_RESEARCH.md`, Stripe's Issuing cardholder floor is **13**, and
Celtic Bank's Authorized User Terms carry **no minimum age at all**. The guardian
accepts the Accountholder Terms, the minor accepts the Authorized User Terms, and
the arrangement is disclosed and permitted.

What Celtic actually restricts is **what the card buys**, not who holds it:
"You may not use your card for personal, family or household purposes." So a
business-expense card (inventory, supplies, software) is compliant; a card the kid
spends earnings on is a consumer product on a different rail regardless of what
Stripe is told. Concealment would not have changed which of those two Fuime is
operating.

### What shipped

`controller` is **create-only** — Stripe's Account update endpoint accepts no
controller parameters — so the profile decision is permanent per account and a
venture can never be upgraded into card support. That makes the create-time
mechanism the prerequisite for any card work, and it is what this change is.

* `Fuime::ConnectOnboardingService::PROFILES` — two named configurations.
  `:payments_only` is today's Stripe-liable posture and remains the default.
  `:cards_enabled` moves `losses.payments`, `requirement_collection` and
  `fees.payer` to `application` and requests `card_issuing`. Each of those three is
  documented at the point of definition with what it costs: Fuime absorbing every
  negative balance, guardian SSNs landing in Fuime's systems, and Fuime paying
  ~2.9% + 30¢ (which a 4% platform fee does not cover).
* `db/migrate/20260804140000_*` — `controller_profile` (Fuime's intent, written
  BEFORE the Stripe call so a retry cannot silently fall back to the default) and
  `controller` (Stripe's actual config, mirrored).
* `StripeConnectedAccount#controller_matches_requested_profile?` and
  `#ready_for_cards?` — card-capability is derived from what STRIPE reports, never
  from Fuime's intent, because the mixed fleet is an inference and Stripe returning
  a different configuration than requested is a real possibility.
* `#find_or_create_account!` raises rather than reusing an account under a
  different profile. There is no third answer when `controller` is immutable.
* `#account_session_client_secret` **raises for `:cards_enabled`**. The embedded
  onboarding component is built for `requirement_collection = stripe`; the cards
  profile makes Fuime responsible for collecting the guardian's identity details,
  which is a different surface with different obligations (L4: never store ID
  images). Serving the existing flow would collect nothing while appearing to work.

### Deliberately not built

* **No `Stripe::Issuing::Cardholder` or `Card` creation.** Open question 3 in
  LEGAL_RESEARCH ("does a teen sole-prop with a guardian representative qualify as
  a supported Issuing business use case, or will underwriting class it as
  consumer?") is unanswered, and it is the question most likely to sink the
  application. Building issuance against an unapproved use case is speculative.
* **No `requirement_collection = application` onboarding flow.** See above.
* **HCB's Issuing UI stays hidden.** Un-hiding it would expose a non-functional flow.

### Still blocking, and it is not code

The three questions in LEGAL_RESEARCH "Three questions for Stripe" must be
answered first. Question 2 (may one platform run a mixed `losses.payments` fleet?)
is the one this entire change assumes; if the answer is "the Issuing restriction is
platform-wide", `PROFILES` collapses to an all-or-nothing choice and the mixed
fleet is dead.

Separately, **funding is gated**: revenue → card spend instantly needs the Balance
Transfer API private beta. The GA fallback is payout to the family's bank then a
pull top-up into the Issuing balance, a multi-day round trip. "Sell a sticker, buy
supplies an hour later" does not work yet.

**Suite:** 390 examples, 1 failure (the pre-existing `comment_policy_spec` factory
issue). 20 new examples for the profile mechanism.

---

## 2026-08-04 (later still) — Cards: spend policy, issuance, and card spend on the ledger

Built on the profile mechanism from the previous entry. Cards are issued on the
venture's OWN connected account with `stripe_account:` on every call, so Fuime is not
the issuer and does not hold the funds behind them.

### The centrepiece: `Fuime::CardSpendPolicy`

Celtic's terms forbid using an Issuing card "for personal, family or household
purposes". That cannot be left as a sentence in an agreement a fifteen-year-old
scrolled past, so it is enforced as `spending_controls.allowed_categories`.

**Allowlist, not blocklist**, and the reasoning is the failure mode. A category missing
from an allowlist declines a legitimate purchase — annoying, recoverable, the list
grows. A category missing from a blocklist lets a minor buy something personal on a
commercial card — invisible until an audit, not recoverable. A blocklist also silently
permits every category Stripe adds after the file was written.

Every category string was copied from `app/services/breakdown_engine/categorizer.rb`,
upstream HCB code already running against Stripe's real enum, rather than typed from
memory. That mattered: `package_stores_beer_wine_and_liquor` carries an "and" that
recall would have dropped, and an invalid category fails the entire Card create call. A
spec asserts every allowed string still appears in that upstream file.

Explicitly excluded with the reason recorded: **cash equivalents** (gift cards,
stored-value loads, money orders — these convert a restricted card into unrestricted
spending money and defeat every other control), food/drink/pharmacy, and
games/entertainment. Clothing and travel are excluded as opt-in-later rather than
never, because a teen printing shirts genuinely buys blanks from a clothing store.

Also pins Stripe's **required** commercial-purpose disclosure and its **forbidden**
consumer phrasings ("Personal cards", "for anything you want"), so a copy edit cannot
quietly drop one or reintroduce the other.

### Issuance

* `venture_cardholders` / `venture_cards` — separate from HCB's `stripe_cardholders`
  and `stripe_cards`, which are PLATFORM-level Issuing funded by `topup_stripe_job.rb`
  and legal only because a 501(c)(3) owns the funds (Rule 3 forbids touching that
  pipeline anyway).
* The role split is the whole legal structure: guardian is the **Accountholder**
  (liable), minor is an **Authorized User** (holds an access device). Validated in the
  model and again in the service. A minor can never hold `accountholder`; a guardian
  can never hold `authorized_user`, because oversight is not participation.
* Terms acceptance is versioned, and an acceptance of a superseded version does not
  carry forward. It is reported to Stripe via
  `individual.card_issuing.user_terms_acceptance`, so it is a fact Stripe holds rather
  than a claim in Fuime's database.
* `Fuime::CardIssuingService#issue_card!` **cancels the card and raises** if Stripe
  does not echo the category allowlist back. An unrestricted commercial card in a
  minor's hands is worse than no card.
* Virtual cards only. A physical card mailed to a minor raises delivery and signature
  questions that are not answered.
* Default spending limit of $250/month rather than unlimited — the guardian raises it
  deliberately instead of discovering it was open.

### Card spend on the ledger

`Fuime::ConnectCardRecorder` handles `issuing_transaction.created` only.
Authorizations are deliberately NOT posted: an authorization is a hold that can expire,
reverse, or capture a different amount, and posting them would put phantom expenses on
a teenager's books. The honest cost is that the ledger lags a purchase by up to a
couple of days.

Sign comes from the transaction `type`, never from the reported `amount`. Stripe
reports captures as negative today; trusting that would mean a convention change
silently turns a teenager's expenses into income and inflates the tax figure shown to
their family.

Unlike a payout, card spend **is** a deductible expense, so it is deliberately NOT
added to `TaxTrackerService::EXCLUDED_MEMO_PATTERNS` — and a spec asserts the memo
matches none of them.

### Bug fixed along the way: `Fuime::StripeHash`

`Stripe::StripeObject#to_h` is SHALLOW in the pinned stripe 11.7.0 — nested values stay
StripeObjects, which do not implement `dig`. It therefore fails on the SECOND key, so
any code digging one level passes and gives no warning that the same pattern breaks a
level down. This had already made `StripeConnectedAccount#stripe_hash` produce a
diggable `controller` mirror only by accident of jsonb serialising it en route to the
database. Both now route through a JSON round-trip.

### Still not verified

Nothing here has run against Stripe. The three questions in LEGAL_RESEARCH remain
open, and question 3 (does a teen sole-prop with a guardian representative qualify as a
supported Issuing use case, or will underwriting class it as consumer?) can still
invalidate all of it. `Fuime::ConnectOnboardingService#account_session_client_secret`
still refuses the cards profile, because the `requirement_collection = application`
onboarding flow does not exist — so no card can actually be issued end to end yet.

**Suite:** 459 examples, 1 failure (the pre-existing `comment_policy_spec` factory
issue). 85 new examples across the spend policy, issuance, the card recorder and the
cardholder model.

---

## 2026-08-04 (evening) — Guardian requirement collection, without becoming a PII store

Completes the gap the card work left open: `:cards_enabled` sets
`requirement_collection = application`, which makes gathering the guardian's identity
details Fuime's job. `account_session_client_secret` refused that profile, so no card
could be issued end to end. This is the flow that closes it.

### The governing constraint

Taking on collection is unavoidable for cards. Becoming a store of Social Security
numbers and ID photographs is not, and L4 is explicit: "ID images: verify then delete…
Store the consent *record* (method, vendor ref, timestamp, doc-version hash, IP/UA) —
never the image." The reasons stack: COPPA's VPC methods mandate prompt deletion, BIPA
(IL) gives a **private right of action** at $1K–5K per violation over stored face-match
data, and holding ID documents pulls Fuime into state breach-notification statutes it is
otherwise entirely outside.

So the architecture is **collect and forward**: identity values arrive as method
arguments, go into a Stripe API call, and are never assigned to an ActiveRecord
attribute, written to disk, cached, or logged. The ID image goes STRAIGHT TO STRIPE via
the Files API and Fuime keeps only the returned token — which makes "verify then delete"
structurally true rather than dependent on a deletion job that might not run.

### Making the claim enforceable rather than aspirational

"We don't store PII" is a claim that decays: someone adds a column to make a screen
easier, or pastes a value into a field while debugging. Four mechanisms:

1. `guardian_verifications` is a metadata-only table. A spec enumerates its columns and
   FAILS if any name suggests identity data (ssn, dob, address, id_number, image, …), so
   adding one breaks the suite rather than shipping.
2. `fields_forwarded` is validated against an ALLOWLIST of field NAMES. A value cannot
   land there even by accident, because no value is a member of the allowed set.
3. `GuardianVerification#no_personal_data_in_attributes` scans the row's own string
   attributes for SSN-shaped and base64-blob-shaped content and refuses to save.
4. **`config/initializers/filter_parameter_logging.rb` gained `:id_number`** and the
   other identity params. `:ssn` already covered `ssn_last_4` by substring, but NOT
   `id_number` — which is Stripe's field for the FULL Social Security number, the most
   sensitive value the app handles. That gap would have put whole SSNs in production
   logs.

### Also built

* `Fuime::RequirementCollectionService` — refuses to run on the payments-only profile,
  where Stripe collects directly and gathering an SSN would be taking on breach
  liability for nothing. Snapshots what Stripe was asking for BEFORE the update, since
  afterwards Stripe has cleared whatever was satisfied. Never interpolates Stripe's
  error message, which can echo the submitted value back into logs.
* `#outstanding_descriptions` translates Stripe's dotted machine identifiers into
  sentences a parent can act on, passing unknown ones through humanised rather than
  dropping them — a requirement nobody can see is a venture that never activates.
* Controller + views at `/:event_slug/payments/verify`, guardian-only. **Redirects rather
  than re-renders on error**, because a re-rendered form puts an SSN into the HTML of an
  error page.
* The disclosure partial is **content-hashed** into `doc_version_hash`, so the consent
  record proves what was agreed to without storing a copy per guardian. Editing the copy
  changes the hash by design.
* `Fuime::PaymentSetupsController#new` now redirects cards-profile ventures here, turning
  the earlier hard refusal into a working path.
* `account.updated` now marks a `GuardianVerification` accepted once requirements clear.
  Stripe exposes no "we accepted it" flag, so an empty `currently_due` with nothing
  pending verification IS the acceptance — and until then a family is told Stripe is
  still checking rather than that they are verified.

### An API asymmetry worth knowing

Uploading a file FOR a connected account requires the `Stripe-Account` header. Updating
that same account does NOT — the id is the first argument and the platform key is used.
Getting either backwards produces errors that read like permission problems. Both are
asserted in specs.

### Also fixed

`Fuime::CardSpendPolicy.copy_violations` now normalises HTML entities. The required
disclosure contains "can't", which ERB renders as `can&#39;t`, so a page carrying it
correctly was reported as missing it — a false alarm that would train someone to ignore
the check.

### Still not verified, and still the same three questions

Nothing has run against Stripe. The three questions in LEGAL_RESEARCH remain open, and
question 3 (does a teen sole-prop with a guardian representative qualify as a supported
Issuing use case?) can still invalidate the card path entirely. What HAS changed is that
there is no longer a structural gap: a cards-profile venture now has a complete
onboarding path in code.

**Suite:** 514 examples, 1 failure (the pre-existing `comment_policy_spec` factory
issue). 55 new examples across the verification model, the collection service and the
controller.

---

## 2026-08-04 (late) — Stripe's processing fee, card screens, and a UI-conventions pass

### The ledger now reconciles

Every venture's balance was overstated by roughly 2.9% + 30¢ per sale: the gross and
Fuime's cut were posted, Stripe's own cut was not, even though it comes out of the same
balance. `Fuime::ConnectPaymentRecorder#record_processing_fee` fixes it.

**Why `fee_details` and not `balance_transaction.fee`:** on a direct charge that `fee` is
the TOTAL deducted from the connected account and INCLUDES the application fee. Posting
it alongside the existing platform-fee line would have charged families Fuime's cut
twice. Only the `stripe_fee`-typed entries are summed, and a spec asserts the two fees
never double-count.

**Why a failure here raises:** the fee needs an API call the webhook payload cannot
supply. Raising lets Stripe retry the whole webhook, and because every ledger key is
shared and idempotent, the retry re-posts nothing for the payment and simply tries the
fee again. Swallowing it would leave the balance permanently wrong with only a log line.
`nil` (could not determine) and `0` (Stripe took no fee) are treated differently — the
latter posts nothing rather than a phantom zero line.

### Card screens

`Fuime::CardsController` + `/:event_slug/cards`, with the authorization split as the
actual design rather than an afterthought:

| Action | Who | Why |
|---|---|---|
| view | teen + guardian | both need to see the card and its limit |
| issue | **guardian** | issuing creates a liability they carry |
| set limit | **guardian** | raising a limit increases what can be spent |
| **freeze** | **teen + guardian** | a lost card must be stoppable in the moment |
| unfreeze | **guardian** | restoring spend is the Accountholder's decision |
| cancel | **guardian** | permanent, unlike freezing |

Freeze-but-not-unfreeze is the whole idea: freezing can only ever REDUCE what is
spendable, so the person most likely to notice a lost card first should be able to act.
Keeping unfreeze with the guardian is what stops it becoming a route around the limit
controls. `EventPolicy#freeze_cards?` vs `#manage_cards?` encode exactly that, and a spec
states the asymmetry as a single assertion so it cannot be "simplified" away.

Freeze uses Stripe's `status: "inactive"`, deliberately NOT collapsed with `"canceled"` —
cancellation is permanent and needs a new card, so a lost card should be frozen.

The nav item only appears for ventures whose account was created with card support:
`controller` is create-only, so a payments-only venture can never have cards and a nav
link to a permanent dead end is worse than no link.

### UI conventions pass (dev-docs/code_style.md)

Audited the Fuime views against actual repo usage rather than assumption, and found four
real deviations:

* **`class: "input"` on form fields — used in ZERO other views.** HCB styles inputs
  through the `.field` wrapper. Removed from all three Fuime forms.
* **`btn--sm` is not a convention** (1 outlier file); the real class is `btn-small`.
* **Destructive buttons are `bg-error`**, not `bg-primary`. Cancel-card and decline-payout
  corrected, as were the failure badges.
* **An empty `<th>` needs an explanatory comment**, which the style guide states
  explicitly. Added to the cards table.

Also: labels now carry `class: "bold"` (the dominant convention), the new disclosure
partial declares strict locals per the guide, and headings were checked for sentence case.

`Fuime::CardSpendPolicy.copy_violations` now normalises HTML entities — the required
disclosure contains "can't", which ERB renders as `can&#39;t`, so a page carrying it
correctly was reported as missing it.

**Suite:** 559 examples, 1 failure (the pre-existing `comment_policy_spec` factory issue).

---

## 2026-08-04 (night) — Cards become reachable, and two production bugs

### The gap this closes

`Fuime::ConnectOnboardingService` accepted a `profile:` argument, but nothing ever passed
`:cards_enabled` — so the entire card stack was unreachable code. Because `controller` is
create-only at Stripe, the choice has to be made BEFORE the account exists, which means
the payment-setup entry point was the only place it could live.

`Fuime::PaymentSetupsController` now offers it, gated by
`Flipper.enabled?(:fuime_cards_2026_08_04, event)`, **off by default and deliberately not
self-serve.** A `:cards_enabled` account means Fuime absorbs every negative balance on
that venture, collects the guardian's SSN, and pays Stripe's processing fees. That is a
capitalisation and compliance decision, not a preference a family should make from a form
— and with LEGAL_RESEARCH open question 3 unanswered, broad availability could create
accounts Stripe later rejects, which (create-only) those families could not be migrated
out of. The flag makes the path reachable and testable per venture without making it
available.

Three safety properties, each with a spec:

* **`?profile=cards_enabled` is validated server-side, not merely hidden in the view.** It
  is a URL anyone can type, and it selects the one configuration where Fuime carries a
  minor's chargebacks. With the flag off it is ignored.
* **An existing account's profile always wins**, read back from the row rather than from
  params, so a stale or tampered link cannot make the service raise on a mismatch.
* **The choice disappears once an account exists**, because re-offering it would promise
  something only a full re-onboarding could deliver.

### Bug 1: the global Stripe key was LIVE in production

`config/initializers/stripe.rb` computed `Rails.env.production? ? :live : :test`, ignoring
STRIPE_MODE. Fuime runs test mode by default *including in production* (render.yaml), so
the process had a LIVE global `Stripe.api_key` while every screen said "test mode". Any
call not passing `api_key:` explicitly would have moved real money — created a real Stripe
account for a minor's business, or issued a real card. Every Fuime service does pass it
explicitly (all 14 call sites audited), which is why nothing has gone wrong, but a
convention every future caller must remember is not a control.

Now derived from `StripeService.mode`. Assigned inside `config.after_initialize` because
`StripeService` is Zeitwerk-managed and unavailable while initializers run — verified by
the `uninitialized constant StripeService` this first produced. Duplicating the
STRIPE_MODE logic inline would have recreated the two-sources-of-truth problem, and
`require_relative`-ing a reloadable app/services file puts a Zeitwerk constant outside
Zeitwerk's control.

### Bug 2: the payment-setup flow raised on every request in dev and test

`before_action :authorize_setup, only: [:new, :create, :return, :refresh]` named a
`create` action that does not exist on the controller (there are four actions and four
routes, none of them create). Rails raises `AbstractController::ActionNotFound` for that
whenever `raise_on_missing_callback_actions` is on, which is the default in development
and test. Production defaults it off, so the bug was invisible precisely where it would
have been hit least and broken locally for anyone trying to use the flow. Found because
this was the first controller spec ever written for it.

**Suite:** 573 examples, 1 failure (the pre-existing `comment_policy_spec` factory issue).

---

## Card grant policy inherits through the event tree, and a school seed (2026-08-05)

**Why:** the first real customer conversation (a school network whose high schoolers each
run a venture) maps onto `Event` hierarchy — School as the main org, one sub org per
student, grants on the sub org. Everything that use case needs was already upstream:
`Event#parent_id` with recursive ancestor traversal, `OrganizerPosition.role_at_least?`
resolving roles *through* ancestors, `CardGrant` with category/merchant locks, `Freezable`.
Verified empirically against a seeded tree: a guide holding manager on the school gets
`freeze?`/`defrost?`/`cancel?` on every student sub org, a student gets member on their own
and nothing at all on another student's. No new authorization path was needed.

One thing did not transfer, and it failed open.

**`app/models/concerns/card_grant/inheritable_policy.rb` (new), `card_grant.rb`:**
`CardGrantSetting` is reached by `has_one :card_grant_setting, through: :event` with a
UNIQUE index on `event_id` — the grant's own event and nowhere else. With grants on student
sub orgs, a policy set on the school never reached one. Worse,
`before_validation :create_card_grant_setting` calls `find_or_create_by!(event_id:)`, which
manufactures an *empty* setting on the sub org, and an empty allowlist plus an empty grant
lock is an unrestricted card, not a restricted one. Policy now resolves over
`Event#ancestor_ids`: bans **union** upward (a school ban cannot be undone beneath it),
allowlists **intersect** downward skipping empty levels (each level may only narrow).

That direction change is the load-bearing part. Upstream used `+` on allowlists, which
*widens* — a grant-level lock ADDED categories the school never allowed. Harmless for HCB,
where a grant is a one-off gift from the org that holds the money; inverted for an
institution delegating to teachers. Empty still means "inherit", not "deny", or every
existing HCB grant relying on a setting-level lock would break.

**`spending_policy_conflict?` + `Errors::CardGrantPolicyConflictError`:** intersection
introduced a second way to reach `[]`, and the two meanings are opposite. "Nobody
configured a lock" is unrestricted by design. "The school allows {hardware} and this grant
locks to {gambling}" must deny everything — but as a bare `[]` it reaches Stripe as *no
allowlist*, i.e. unrestricted. Since `category_lock` is free text validated nowhere
(`edit_usage_restrictions.html.erb` is a `text_field` with a placeholder), a single typo
lands in exactly that state. `create_stripe_card` now raises rather than activating.

**`app/views/events/_sub_organization_card_control.html.erb` (new), `_event_card.html.erb`,
`sub_organizations.html.erb`:** freeze from the parent org's roster instead of three clicks
deep. Same two routes and the same `StripeCardPolicy` guards as
`stripe_cards/actions/_freeze`, which is styled `btn--list-item` for a dropdown and would
dominate a card tile. Gated on `show_scoped_tags`, the branch where the tile is *not*
wrapped in `link_to`, so a button can never nest inside an anchor. `_event_card` uses strict
locals, so `show_card_controls: false` had to be added to its magic comment — omitting it
raised `unknown keyword` and broke 7 specs before it was declared.

**`lib/tasks/fuime_school.rake` (new):** seeds School -> sub-org-per-student with guides as
managers on the main org. Two things learned by running it: `OrganizerPosition` cannot be
created directly (`has_one :organizer_position_invite, required: true`), so positions come
from `OrganizerPositionInvite#accept` as in `db/seeds.rb`; and users need `verified: true`
or `user_must_be_verified` refuses. Categories come from `Fuime::CardSpendPolicy`
(51 slugs, sourced from upstream's `breakdown_engine/categorizer.rb`) rather than a
hand-written list — its own header explains why typing Stripe slugs from memory is a trap.

**Not done:** the guardianship gate was expected to block a 14-year-old holding a position
and did not fire at all. Nothing here has touched Stripe; `create_stripe_card` remains
unexercised in any mode.

**Suite:** 86 examples green across the card grant, spend policy, and inheritance specs;
49 in `events_controller_spec` + `event_policy_spec` with 1 failure
(`events_controller_spec.rb:72`, "#index includes all events if the user is an admin"),
confirmed pre-existing by stashing these changes and re-running. Note this is a *different*
failure from the `comment_policy_spec` one recorded above — the full suite was not re-run,
so the total is unverified.

---

## Spec hygiene: three real bugs behind the failing specs (2026-08-05)

**Why:** the post-merge baseline showed 54 failures, and the recorded baseline of "573
examples, 1 failure" turned out to have been a subset rather than the suite. Working through
them found more than test debt.

**`app/models/ach_transfer.rb`:** `company_name` is capped at 16 characters; the rebrand set
it to `"Fuime (Hack Club)"`, which is 17. **Every outgoing ACH would have failed validation**,
not merely the specs — invisible because ACH origination is disabled and the recorded
baseline never ran these files. Now `"Fuime"`. The suffix existed because Column required
"Hack Club" in the company_name for HCB's outgoing ACHs; Fuime has no Column relationship and
will not get one (LEGAL_RESEARCH: Column banks Hack Club because the funds are Hack Club's
own), and keeping it would have printed a Hack Club trademark on a recipient's bank statement,
which Rule 7 forbids. One line, 13 failures.

**`app/models/invoice.rb`:** the shim handling Stripe's move of `finalized_at` under
`status_transitions` branched on `inv.respond_to?(:status_transitions)`. `inv` is a
`Stripe::StripeObject`, which answers `respond_to?` affirmatively for essentially any name via
`method_missing`, so the guard was always true and the `else` was unreachable — an object
carrying the old flat shape hit `nil.finalized_at` rather than falling through. Now branches
on presence. Surfaced by the Stripe 11.7.0 -> 19.4.0 upgrade.

**`spec/controllers/organizer_position_invites_controller_spec.rb`:** fixed by *not* making it
pass. It asserted that inviting a signee sends a fiscal sponsorship contract;
`OrganizerPositionInvite#send_contract` returns early unless `event.plan.contract_available?`,
because no Fuime agreement exists and the upstream templates are Hack Club's own legal
documents. Correcting the stub would have asserted behaviour we deliberately removed. Split:
the param handling still runs and now asserts that no DocuSeal request is made and no contract
is created — so it fails if a Hack Club legal template is ever mailed to a Fuime user. The
original expectations survive in a `skip: "FUIME-DISABLED"` sibling (Rule 2).

**Also:** five DocuSeal role stubs still answered `"HCB"` where `Contract::Party#docuseal_role`
now returns `"Fuime"` (19 failures, the largest cluster, and it looked like missing
credentials); eight further stale rebrand assertions; `wires_controller_spec` tagged
FUIME-DISABLED to match `fuime/disabled_modules_spec`; and an unreachable premise in
`public_activity/user_session/create_spec` rewritten.

**Not ours:** `receipt_bin_mailbox_spec` (4) fails only on Apple Silicon — the
`wkhtmltopdf-binary` gem ships no arm64 Debian 13 build. Deliberately NOT tagged disabled,
since that would hide a feature that works everywhere else. See known-failures.md.

---

## Schools: students can earn, and money out has a second shape (2026-08-06)

**Why:** the school programme was half-built. `Event::Plan::School` and the
`institutionally_sponsored?` inheritance landed on 2026-08-05, but only three surfaces
got the guardian->school substitution (the operate gate, `setup_payments?`,
`acting_guardian`). The two money-out surfaces never did, and money-IN was never wired
at all. Found while answering "what are we doing about payouts for schools, and can
they make money?" — the honest answer was no to both.

**`app/policies/event_policy.rb`, `app/models/payout_request.rb` — the wedge.**
`decide_payout?` resolved through `guardian_reader?`, and a school venture has no
Guardianship row by design. That was not a locked door but a trap: `request_payout?`
resolves through `member?`, which `permitted_to_operate_business?` lets a school's
students through, so a student could file a request nobody but a Fuime admin could
decide — and `one_pending_request_per_venture` then stopped them filing another.
**Every school venture was one click from being permanently wedged.** Both layers now
substitute a manager, matching `setup_payments?`. `approver_must_not_be_the_requester`
is new and universal: a manager is >= member, so without it one guide could file and
self-approve in two clicks.

**`app/models/event.rb` — `#payment_account`, and the fee.** `stripe_connected_account`
is per-event with a UNIQUE index and no fallback, so a student sub org under a fully
onboarded school resolved no account and took **exactly $0** while the storefront
rendered a working payment form. `#payment_account` walks to the nearest ancestor
holding one, gated on `institutionally_sponsored?` so an ordinary HCB parent/child pair
never silently routes a child's money into the parent's account. Separately,
`#revenue_fee` now reads `#billing_plan` (nearest institutional ancestor's plan):
School inherits FeeWaived for a stated reason — a school already pays per student per
year — but `EventService::Create` defaults sub orgs to Standard, so **students under a
0% school were charged 4%**, the exact double-charge the plan exists to prevent.

**`app/services/fuime/connect_payment_recorder.rb` — attribution.** With one account
per tree, the account identifies the tree and metadata identifies which venture earned
the money. `fuime_event_id` is a NARROWING step, never a lookup: the claimed venture
must independently resolve `payment_account` to this same account record, so a forged
id cannot reach an unrelated venture, a sibling school, or outside the tree. Absent
metadata still falls back to the account holder, which is why every pre-existing
payment and the whole family path are unaffected.

**`app/services/fuime/payout_service.rb` — the safety property.** On a shared account
Stripe's available balance is the WHOLE PROGRAMME's, and every balance check compared a
student's request against it. **One student could have withdrawn another student's
revenue**, visible only afterwards in the ledger. Available is now
`min(stripe_available, max(venture.balance_v2_cents, 0))` when the account is shared.

**`PayoutRequest#destination` (new column) — cash out.** Stripe pays out only to
external accounts belonging to the account holder, so it **cannot** send a student's
share from the school's account to the student's own bank; attaching it would breach
Stripe's terms and would be Fuime directing a third party's funds (L1). So
`personal_transfer` records the authorisation and the settlement while the school pays
the student through its own AP, and the ledger debit waits for `#settle!` — somebody
asserting the money went — rather than firing at approval, which would have let a
venture spend against a balance already queued to be paid out. Same principle as
`ConnectPayoutRecorder` writing from `payout.created`. **No bank details are stored
anywhere:** `destination_note` is free text, deliberately, because the school already
holds what it needs and a minor's account number is precisely the data L4 says not to
keep.

**`app/models/venture_cardholder.rb` — reinvesting.** The Accountholder had to be an
overseeing guardian, so a school venture could not issue a card, so "leave it in and
spend it on the business" was not actually one of the options. A school manager may now
be Accountholder; `known_adult?` still applies on both branches, so it is only ever one
adult substituted for another.

**`app/models/event.rb#reload` — a real bug this work exposed.** The three tree-resolved
answers are memoized and `reload` does not clear plain instance variables. Once
`revenue_fee` started resolving through `billing_plan`,
`institutionally_sponsored?` began running during event setup rather than only from a
policy — so installing a plan on an object whose memo was warm left it billing on the
old plan until the process restarted, which is exactly what the admin plan-change flow
does. Caught by `event_institutional_sponsorship_spec`.

**Specs:** `spec/support/school_tree.rb` (three-level fixture — two levels cannot tell
"walks up" from "reads its parent") plus five new files, 72 examples. Every school
assertion is paired with a family-path assertion, so none of this can become a route
for a parent-backed venture to bypass its guardian.

**Verification:** full suite **2656 examples, 8 failures, 17 pending** — all 8
pre-existing and individually attributed, none in the changed surfaces. See
known-failures.md.

**Still not exercised against Stripe.** Nothing here changes that; the shared-account
money-in path and `Stripe::Payout` on an owned account remain documentation-derived.

## Admin trim: retiring HCB's ops desk from nav and dashboard (2026-08-05)

The admin console still surfaced every disabled HCB banking rail — each one a
live count query per page load and a click-path onto pages for money movement
Fuime legally cannot do (L1). None of this touches capability: the modules were
already off (M5); this removes their control panels from view. All disabled with
`FUIME-DISABLED` markers, not deleted (Rule 2).

| Change | Why | Files touched |
|---|---|---|
| Nav: dropped "Spending" section (ACH, Checks, Wires, Wise, Disbursements, Reimbursements, Payments) | HCB outbound money via Column/Increase/Wise; Fuime money-out is Stripe payouts on guardian-owned connected accounts | `app/models/admin/nav.rb` |
| Nav: dropped "Payroll" section (Contractors, Legal Entities, Tax Forms) | HCB payroll via Column; school ventures pay students via `PayoutRequest#personal_transfer` | `app/models/admin/nav.rb` |
| Nav: dropped Donations, Recurring Donations, Sponsors, Check Deposits (kept Invoices) | Nonprofit money-in; Fuime's is direct charges + invoices | `app/models/admin/nav.rb` |
| Nav: dropped Google Workspaces, Account Numbers, Intrafi, Bank Accounts, Column Statements, Card Designs | Hack Club perk + Column/Plaid feeds + physical-card personalization | `app/models/admin/nav.rb` |
| admin_tools dashboard: same trim mirrored (Tasks grid, Info, Perks section, Accounting, Other, Old cards incl. Emburse trio, hack.af knowledgebase link, bank-account setup cards) | Same rails, same reasons; the Knowledgebase card linked Hack Club's internal docs | `app/views/static_pages/admin_tools.html.erb` |
| Events filter: dropped "Hack Clubbers" organized-by option | Filtered on an HCB event tag no Fuime org carries (scope kept in `event.rb`) | `app/views/admin/_events_filter.html.erb` |
| Referral program form placeholder `hcb.hackclub.com` → `fuime.com` | Leftover brand string | `app/views/admin/referral_programs.html.erb` |
| Ledger audits: removed HighSchoolHackathon fee-waiver block | Linked auditors to an HCB blog post about a Hack Club waiver that expired 2023 | `app/views/admin/ledger_audits/tasks/show.html.erb` |
| Removed `pending_identity_vault_verifications_task_size` | Live authenticated call to `identity.hackclub.com`; only caller already FUIME-DISABLED. M2: code that can reach Hack Club production shouldn't exist even unreachable (same treatment as `hackathons_task_size`) | `app/controllers/admin_controller.rb` |
| Nav spec examples Donations → Invoices | Donations left the nav | `spec/models/admin/nav_spec.rb` |

Deliberately kept: Invoices, Reimbursements *pages/routes* (only nav/dashboard
entries removed — the underlying routes still resolve if bookmarked), Fuime
Fees/Fee Revenues (pooled-simulator fee machinery), Stripe Cards (the flagged
Fuime card feature needs its admin index), Referral Programs, leaderboards.

**What admin still lacks (follow-up, spec'd separately):** queues for
`PayoutRequest` (esp. `failed`), `StripeConnectedAccount` status,
pending `Guardianship`/`GuardianVerification`, and `Fuime::Subscription`
(`past_due`). Today a failed family payout is visible to nobody in ops.

**Verification:** `spec/models/admin/nav_spec.rb` 5 examples 0 failures
(Docker); rubocop clean on the three touched Ruby files; ERB templates
syntax-checked. Full suite not re-run — no model/controller logic changed
beyond removing an uncalled private method.

---

## The arch becomes the icon system; the last Hack Club trademarks leave the UI (2026-08-06)

**Why:** an audit of "is HCB gone from every user-facing surface" found it was not. The
*strings* had largely been swept in M3/M9; the **assets and machine-readable metadata**
had not.

**The mark now has a vector source.** There was none — only four 512x425 PNGs of the arch
monogram. Traced `public/brand/fuime-logo-light.png` to a single path (potrace at 4096px
with `-blur 0x3` before threshold; RMSE 0.0095 against the source, best of a 20-point
parameter sweep — the blur both smooths the threshold wobble and *improves* fidelity).
Every icon below is generated from that one path, so the set cannot drift again. The
canonical vectors ship as `public/brand/fuime-mark.svg`, `fuime-mark-white.svg` and
`fuime-icon.svg`; re-derive the rasters from those if the mark ever changes.

**Icon system.** White arch knocked out of a `#2242FF` rounded tile — which is what
`--primary`, `mask-icon` and `msapplication-TileColor` in `_head.html.erb` already
declared, while the actual icons were Hack Club red. The arch is **optically scaled per
size** (90% coverage at 16px down to 66% at app-icon sizes): it is a detail-heavy mark
and at a uniform 62% its three inner counters collapse into a blob at 16px.

Regenerated: `favicon.ico` (16/32/48/64 layers), `favicon-{16,32}`,
`favicon-{development,staging}-{16,32}`, `apple-touch-icon`, `android-chrome-{192,512}`,
all five `mstile-*`, `logo{,-sm,-512,-ios}.png`, `public/logo.svg`, `safari-pinned-tab.svg`,
and the six `app/assets/images/logo*.svg` env tiles — which were a placeholder blue "F",
not the mark, and appear in the header, marketing nav and donation share sheet.
`favicon-production-*` are symlinks to `favicon-*` and were deliberately left as symlinks.
Env tints preserved: prod blue, dev `#10B981`, staging `#A855F7`, matching the convention
already in `app/assets/images`.

**Two traps worth recording.** `favicon-production-32x32.png` is a *symlink*, so
`git log` on it reports the 2021 commit that created the link rather than the M9 commit
that replaced its target — production/dev favicons and `apple-touch-icon` were in fact
already correct, and an earlier pass of this audit called them wrong. Everything else was
not correct. Second: `magick`'s histogram/pixel probes silently returned empty for these
files; the colour audit had to be done in Pillow.

**Machine-readable identity — the serious one.** `marketing/funders{,_faq}.html.erb`
published JSON-LD declaring Fuime's `legalName` as "The Hack Foundation", `taxID`/EIN
81-2908499, `url` and `logo` on hcb.hackclub.com, and `sameAs` pointing at Hack Club's
Wikipedia entry and ProPublica charity record. That told every crawler and AI engine that
Fuime *is* Hack Club's 501(c)(3). Replaced with Fuime's own Organization node.

**Also fixed:** `site.webmanifest` (was `"name": "HCB"`, Hack Club red theme, category
"nonprofit", and six HCB product screenshots captioned "The foundation for your nonprofit"
— screenshots deleted); `robots.txt` + `sitemap.xml` (pointed at hcb.hackclub.com);
`llms.txt` (was HCB's full marketing document — FDIC, Column, EIN, 7% — rewritten to
describe Fuime and carry the L5 "not a bank" disclosure); `/branding` (served Hack Club's
logo files as "Our Logos" and told founders to write "fiscally sponsored by The Hack
Foundation, EIN 81-2908499" — rewritten as Fuime's own guidelines, and it also had an
unclosed `<section>`/`</div>`); marketing nav + footer (every link went to hackclub.com or
help/blog.hcb.hackclub.com, and the tagline was HCB's "The foundation for your nonprofit");
`fuime/billing/show.html.erb` ("the same rate Hack Club charges" on the paywall); and the
letterhead on four downloadable PDFs, which rendered `hack_club_logo.png` — the arch is
1.2257:1 where the HCB wordmark was 5.8:1, so the `width` had to change with the asset or
it renders squashed.

**Deleted:** the twelve `public/brand/hcb-*` logo files (AGPL covers the code, not the
brand — Rule 7) and `public/pwa-screenshots/`. `app/assets/images/hack_club_logo.png` is
now unreferenced but retained rather than deleted.

**Deliberately kept:** the AGPL fork attribution in `application/_footer`,
`layouts/mailer/_footer`, the `_head` console art, `/faq`, `/terms`, the storefront footer,
and a new one at the foot of `/branding`. Rule 7 requires it. Internal `HcbCode`/`Event`
names untouched (Rule 6).

**NOT verified against the suite.** This machine has Ruby 4.0.6; the Gemfile pins 3.4.9 and
no version manager is installed, so `bundle exec rspec` could not run. Each edited template
was instead ERB-compile-checked against its own `origin/main` version, which separates real
breakage from checker false positives — `branding.html.erb` and `billing/show.html.erb`
fail the naive checker both before and after, so those are false positives. One genuine
regression was caught this way and fixed: an ERB comment placed inside the Ruby hash
literal in `funders_faq`, which is `<%= raw({...}.to_json) %>` and takes `#` comments only.
**Run the suite before merging.**

**Left deliberately — these need a product/legal decision, not a brand fix:**

- `/for/funders` and `/for/funders/faq` still *sell* tax-deductible grants "backed by a
  501(c)(3)", and their stat block still claims "501(c)(3) since <year>". This is a product
  Fuime does not have (L8); the pages should probably be unrouted rather than reworded.
- The same page hot-links three images from `cdn.hackclub.com` (lines ~333, ~578, ~852),
  violating Prime Directive 4 in the very file whose own comment says Fuime must not open
  connections to Hack Club infrastructure. Fixing needs replacement imagery.
- `static_pages_controller#mobile` redirects to Hack Club's Play Store listing
  (`com.hackclub.hcb`) and to `hackclub.com/hcb`. Fuime has no mobile app; the route needs
  a destination or removal.
- `documents/fiscal_sponsorship_letter.pdf.erb`, `documents/verification_letter.pdf.erb`
  and both `transfer_confirmation_letter.pdf.erb` now carry Fuime letterhead, but their
  *body copy* still certifies Hack Club's charity status and EIN. A fiscal-sponsorship
  letter is an artifact Fuime cannot issue at all.

---

## School awards: "$100 per A" as a ledger reattribution (2026-08-06)

**Why:** Alpha School pays each student $100 per A. The obvious implementations are all
wrong — Fuime sending the money would be custody (L1), and posting a credit without
backing it would be inventing money.

**The insight.** A school and every venture beneath it share one Stripe account
(`Event#payment_account`), so moving $100 from school to student **does not move money
at Stripe at all** — it changes which subledger owns it. Two settled ledger lines that
cancel; no Stripe call; Fuime is not in the flow of funds because no funds flow. This is
structurally HCB's `Disbursement`, which stays disabled: its state machine models bank
transit that does not exist here, and `mark_approved` sets `fronted: true`, which
`VentureLedger` forbids outright (Fuime has no reserves).

**The rule that makes it safe.** The school must actually hold the money, and
`Fuime::SchoolAwardService` refuses the award otherwise. This is not fastidiousness:
`Fuime::PayoutService` caps a withdrawal at the venture's own ledger balance, so an
unfunded award would be **immediately withdrawable out of other students' sales
revenue**, discoverable only afterwards. Conservation across the tree is what keeps the
pool backing the sum of its parts, and it is asserted directly in the specs.

**`Fuime::VentureLedger#post_settled!` (new).** `#post!` writes PENDING, which is right
for a Stripe charge awaiting release. An award has no such phase — the money is already
available — and `Event#balance_v2_cents` deliberately excludes pending *incoming* money,
so a pending credit would leave an awarded student unable to see or spend $100 and
invisible in the exact figure the payout cap reads. Settled lines go in through the same
entry point the settlement sweep's final step uses; Rule 3 holds, the pipeline is only
fed.

**No grades, anywhere — the load-bearing decision.** "$100 per A" is grade data, and
grades are education records under FERPA (20 U.S.C. § 1232g). Alpha is the covered
entity; a vendor holding them is a "school official" under 34 CFR 99.31(a)(1)(i)(B) only
with a written agreement, direct institutional control, and the exception named in the
school's annual notification — for data Fuime has no use for. Fuime needs "$100, this
student, this date, school ref ABC-123"; it does not need to know it was an A in Algebra
II. `reference` is an opaque school-side string, there is no subject/grade/GPA/term
column, and `spec/models/school_award_spec.rb` **fails the suite if a grade-shaped
column is ever added**. Same principle as never storing ID images (L4) and never storing
bank details on a payout request.

**Awards do not touch the tax tracker, on either side.** Only sales are revenue. To the
venture an award is a capital contribution, which never reaches Schedule C; counting it
would inflate the profit a family is told to pay self-employment tax on, and the
school's own debit did not buy the school anything. The student's personal exposure is
real and deliberately kept out of this calculation: cash for grades is a taxable prize
under IRC § 74, **not** a qualified scholarship under § 117, and at six A's the school
crosses the $600 1099-MISC threshold. That is the school's filing obligation against
the student's own return — the awards page surfaces the per-student total, Fuime files
and withholds nothing, and the venture's Schedule C estimate ignores it entirely.

**Void, not destroy.** An award granted in error posts a reversing pair. If the student
already spent it the venture goes negative, which is the truth and the same shape as a
late chargeback; erasing the original lines would misstate what a balance was and when.

**Verification:** 33 new examples, all green; 621 across the touched surfaces, no
regressions. **Not exercised against Stripe — and uniquely, it never needs to be:** this
is the first Fuime money path with no Stripe call in it at all.

**Open, and it gates a real launch:** how the school gets money into its Stripe account
in the first place. Awards can only redistribute what is already there, and nothing in
the app funds a connected account. A school with $0 of its own balance can award
nothing.

---

## Staff are not parentless minors: `User#staff?` (2026-08-06)

**The report:** "as an admin I can't see what parents would see, and I can't upgrade my
own account." Both halves have the same cause, and it is a Fuime bug, not an upstream one.

Fuime's age check is fail-closed on purpose — `User#minor_or_unknown_age?` reads a missing
birthday as "minor", because the alternative is an opt-out legal control (see the comment
at `app/models/user.rb`). No staff account has a birthday on file. So every Fuime admin
resolves to *a minor with no guardian*, and every gate written on that predicate refuses
them on their own account. Two places had already noticed and each grew its own escape
hatch — `EventPolicy#permitted_to_operate_business?` (`return true if user.admin?`) and
`Fuime::GuardianshipEnforcement` (`admin? || auditor?`, added after the filter locked
admins out of the admin console). Everything written since missed it.

**What changed**

- `User#staff?` (`app/models/user.rb`) — the exemption named once: `admin? || auditor?`.
  Pretend-aware deliberately, so an admin with `pretend_is_not_admin` still hits every
  gate; that toggle is the only honest way to preview what a teen actually experiences.
- `Fuime::BillingController#adult?` — now `known_adult? || staff?`. This was the reported
  symptom: the family-plan page showed its own operators "the family plan is billed to a
  parent or guardian — ask them to upgrade", with no parent to ask, and `subscribe`/
  `portal` refused outright. Fuime staff could not buy, or demo, the plan Fuime sells.
- `fuime/billing/show.html.erb` — staff without a confirmed birthday get a line naming
  whose card this is. `BillingController` always acts on `current_user`, and a staff
  account arriving here has usually just been looking at somebody else's.
- `event/applications/_family_plan_banner` — same fix, same reason: an admin was told to
  ask their parent instead of being shown the upgrade button.
- `Event::Application#activate_event!` — the guardian gate now exempts a **staff
  applicant**. Note the subject: this tests `user` (whose venture it is), not whoever is
  clicking activate, so an admin activating a teen's application is still held to the
  requirement. That is the case the gate was written for and it is unchanged.
- `application/_user_menu` — the "Guardian" link, previously shown only to users with a
  guardianship in either direction, is now always shown to staff. This is the "see what
  parents see" half. It is safe rather than a leak: `GuardianshipPolicy#index?` already
  admits any signed-in user, and the page lists only the viewer's own guardianships, so an
  admin with none gets the empty state — not somebody else's family.

**What did NOT change, and why.** Impersonation already answers "see what everyone sees"
properly — `/admin/users` → Impersonate, or the spy icon beside an organizer position, with
an exit banner in `application/_banner_container`. It swaps `current_user`, so the admin
gets the real parent/teen experience rather than an approximation. Nothing was built to
duplicate it. Worth knowing: while impersonating, the billing buttons act on the
impersonated user's Stripe customer, not the admin's.

**Verification:** `spec/models/user_guardianship_spec.rb`, `spec/requests/fuime_billing_spec.rb`
(new: staff buys the plan with no birthday on file, and the pretend-not-admin case),
`spec/models/d2c_golden_path_spec.rb`, `spec/requests/family_signup_flow_spec.rb`,
`spec/controllers/event/applications_controller_spec.rb`, `spec/services/fuime/`,
`spec/models/guardianship_spec.rb`, `spec/models/user_guardian_exemption_spec.rb` — 297
examples, 0 failures. Full suite not re-run.

---

## The legal surface names a legal entity (2026-08-06)

**Why:** every legal document in the app wrote "Fuime" where a contracting party
belongs — "This agreement is between Fuime and you", "when this policy says *we* it
means Fuime", "Fuime is a financial technology company". Fuime is a product name. It is
not a legal person, cannot hold an obligation, and cannot be sued or sue. So the guardian
agreement recorded consent to an agreement with nobody.

That is not a copy problem. **L2 makes the guardian the principal obligor** — the whole
architecture rests on an adult being bound where a minor's clickwrap would be voidable
(*Doe v. Epic Games*) — and an obligor has to be obligated *to* someone. The same entity
is the Stripe Connect platform account holder, the recipient of the application fee, and
the party a chargeback, an indemnity claim, or a regulator actually reaches.

The entity is **Ninth Street Labs, LLC**; Fuime is its product.

| Change | Why | Files |
|---|---|---|
| `legal_entity_name` / `legal_entity_dba` in `constants.yml` | Four surfaces state the counterparty; four surfaces disagreeing is the failure worth engineering against. Same home as `github_url`, which exists for the same reason | `config/constants.yml` |
| Guardian agreement **v2** — new versioned partial, names the entity, and states plainly that the guardian and not the minor is bound | The substance of L2, not just a naming fix | `app/views/guardianships/agreements/_2026_08_06_v2.html.erb`, `app/models/guardianship.rb` |
| Terms: new §1 "Who you are agreeing with"; §§2–15 renumbered | A reader should learn who they are contracting with before what the product does | `app/views/static_pages/terms.html.erb` |
| Privacy: "we" defined as the entity; contact names it | It is the party responsible for the data and the one a deletion request must reach | `app/views/static_pages/privacy.html.erb` |
| Footer disclosure: "Fuime is a product of …, a financial technology company, not a bank" | The disclosure a reader sees without clicking. The old wording invited exactly the reading that Fuime *is* the company | `app/views/application/_footer.html.erb` |

**Bumping the agreement version is additive, and now provably so.** `agreement_partial_for`
resolves each stored version to its own file, so v1 signatures keep rendering v1's text.
A new example asserts every superseded version still resolves — it fails the moment
someone deletes or renames a retired partial.

**One bug found while doing it.** v1's footer rendered
`Guardianship::CURRENT_AGREEMENT_VERSION` rather than a literal. Harmless while only one
version existed; the moment this commit bumped the constant, every historical v1 record
would have displayed **v1's terms under v2's number** — the signature record and the text
it points at silently disagreeing, which is precisely what that partial's own header
comment warns against, arriving through the version line instead of the terms. Fixed to a
literal, and guarded by a spec that reads the partials off disk and fails if any of them
interpolates the constant or omits the version in its own filename. That guard holds for
versions not yet written.

**Verification:** 63 examples across `legal_pages`, `status_disclosure`,
`guardianship_agreement`, `guardianship`, `guardianships_render`, `onboarding_terms` and
`family_signup_flow` — 0 failures. The `status_disclosure` examples matter most here:
they match on the load-bearing clauses ("not a bank", "does not offer FDIC-insured
products"), so the footer rewording is pinned against L5 rather than trusted.

**Not done, and deliberately outside the code:** the d/b/a is only true once the
fictitious-name registration is filed, and the Stripe platform account has to be
registered to the entity with an 18+ representative. `LAUNCH_SPEC.md` §1.2 and §2.1 carry
both.

---

## Money into a school's account: `SchoolFunding` (2026-08-06)

**Why:** the open question the awards work shipped with, closed. `SchoolAward`
reattributes money between subledgers and deliberately makes no Stripe call — so a
school starting at $0 could award nothing, and the feature demoed but could not run.
Nothing in the app put money into a school's account.

**The mechanism, and the two that were rejected.** `Stripe::Topup` on the school's own
connected account: an ACH pull from the school's bank into the school's Stripe balance,
made with `stripe_account:` set, so Fuime is not a party to it. The alternatives were
`Stripe::Transfer` from the platform balance — which requires Fuime to hold the money
first, i.e. the custody problem this whole architecture exists to avoid (L1) — and a
direct charge, where the school pays ~2.9% to move its own money.

| Piece | Role |
|---|---|
| `SchoolFunding` | The join between the Stripe Topup and the ledger, and where a failure reason lives for a business office asking where its money went |
| `Fuime::ConnectFundingRecorder` | Posts the ledger credit **on `topup.succeeded` only**, from the webhook |
| `Fuime::SchoolFundingService` | Asks Stripe to start a top-up. Never marks its own work succeeded |
| `EventPolicy#fund_school?` | Manager-only, and only on an event owning its OWN account |

**Why the credit waits for `topup.succeeded`.** A top-up is ACH and takes days.
`Fuime::SchoolAwardService` spends against `Event#balance_v2_cents`, and
`Fuime::PayoutService` caps a student's withdrawal against the same figure — so
crediting at `topup.created` would let a school award money still in transit, and a
bounced top-up would mean one student had already withdrawn another student's sales
revenue. There is no pending line either: `balance_v2_cents` excludes pending incoming
money by design, so a pending credit would be invisible to the only question anyone
asks of it. In-flight top-ups are shown from the `SchoolFunding` row instead.

**The recorder is the feature; the button is convenience.** A business office can add
funds from the Stripe Dashboard, and Stripe fires the same webhooks when they do — so
the ledger write requires no local row and creates one. This matters more than the
equivalent note on `Fuime::ConnectPayoutRecorder`, because **whether a Stripe-liability
(`:payments_only`) connected account may create top-ups through the API at all is
UNVERIFIED** and documentation-derived. If Stripe refuses, the Dashboard path still
works and the ledger still agrees; the service raises with that fallback named in the
message, and the page says so too.

**Tax:** the memo is pinned to `"Funds added"` and added to
`Fuime::TaxTrackerService::EXCLUDED_MEMO_PATTERNS`. A school moving its own money
between two of its own accounts earned nothing, and a school whose `/taxes` page
announced a $50,000 profit the first time it funded itself would be alarming and wrong.

**A DB constraint caught a real bug during development.**
`school_fundings_succeeded_is_evidenced` (succeeded ⇒ topup id AND `succeeded_at`)
rejected the first version of the recorder, which set the status in one write and the
timestamp in a follow-up. Eight specs went red on a `PG::CheckViolation` rather than on
an assertion. That is the constraint doing exactly the job it was added for.

**Verification:** 39 examples across the recorder, the service and the controller — 0
failures, including an end-to-end example that funds a school and then grants an award
against it, which is the whole point. 219 across the surrounding surfaces (awards, tax
tracker, policies, institutional sponsorship), 0 failures. **Not exercised against
Stripe** — `rake fuime:stripe_pass` has no `fund` task yet, and the API-top-up
assumption above is exactly the class of thing that broke twice before.

---

## Guardian prefill on Connect onboarding (2026-08-06)

**Why:** Stripe's identity flow is the largest drop-off in Fuime's funnel, and it is
per family. At a school onboarding thousands of students, the gap between a parent
confirming prefilled details and typing their name, date of birth and phone number on
a phone is measured in hundreds of students who never get to trade — and for a school
with a gross-profit guarantee, students who cannot transact are refund exposure.

`Fuime::ConnectOnboardingService#account_params` was sending Stripe only the guardian's
**email** and the venture name, while Fuime already held `full_name`, `birthday` and
`phone_number`. `STRIPE_PASS.md` records that API prefill was exercised against real
Stripe and accepted — "everything accepted except `tos_acceptance`" — so this was a
**proven capability that was never wired up**, not a new risk.

**What changed:** a new `individual_prefill` sends `first_name`, `last_name`, `email`,
`dob` and (conditionally) `phone`.

**The privacy position is unchanged.** `requirement_collection` stays `"stripe"` on the
default profile, so Stripe still collects and holds identity documents and Fuime still
stores none. These are fields Fuime already has and Stripe requires regardless; sending
them earlier creates no new copy.

**Every field is individually guarded, and that is the design.** A malformed prefill is
*worse* than none: Stripe validates on create, so one bad value fails the whole account
and the family cannot onboard at all. No prefill costs a parent some typing; a rejected
create costs them the venture. So:

- `phone` is sent only when `phone_number_verified?` **and** the stored value is already
  unambiguous E.164 (`/\A\+[1-9]\d{7,14}\z/`). A normaliser that guessed at country
  codes would eventually guess wrong and fail a create. An unverified number is a claim,
  not a fact.
- `dob` is omitted entirely when the guardian has no birthday — the normal state for a
  guardian invited by email who has not finished signup.
- Institutional accounts get **no `individual` block at all**: they are
  `business_type: "company"`, where the account holder is the school and the
  representative fields are a different shape. An individual block there is not a
  smaller version of this, it is wrong.

**Two model behaviours worth knowing, both found by specs:**
`User#on_phone_number_update` clears `phone_number_verified` on any change to the
number, so verifying a phone takes two writes — setting both in one `update!` silently
leaves it unverified. And the `phone` validation is libphonenumber-backed, so 555
numbers are invalid and cannot be used in fixtures.

**Verification:** 9 new examples, 0 failures. 316 across `spec/services/fuime`,
`stripe_connected_account` and the family signup flow — 1 failure, `mirrors livemode`,
already recorded in known-failures.md as pre-existing. Rubocop clean (the one offense it
reports in this file predates the change and is unrelated). **Not re-exercised against
Stripe** — the prefill shapes are the ones STRIPE_PASS already proved accepted, but this
particular combination has not been sent.

---

## 2026-08-06 — The waitlist gets a door, and it is the admin console's

**The problem.** The waitlist has been live and readable by nobody. The write side —
`site/api/waitlist.js` on the `fuime-site` Render service — has always stored signups
durably in Upstash (`SADD fuime:waitlist` plus a `fuime:waitlist:meta:<email>` hash) and
notified by email through Resend. But there was no read surface anywhere: the count that
Alpha School has attached an introduction to existed only as a pile of notification mail.

**Where it lives, and why that was a decision.** A token-guarded page on the marketing
site was the shorter path — the site already holds the Upstash credentials. It was
rejected: a shared secret is something you distribute by hand, revoke by hand, and cannot
attribute. Fuime already answers "who may see admin things" in one place, so the page is
a normal `Admin::BaseController` action behind `signed_in_admin` (admins **and** auditors,
matching the rest of the console). Nothing new to hand out.

**What changed**

- `app/services/fuime/waitlist_roster.rb` (new) — read side of the Upstash keys. Issues
  only `SCARD`, `SMEMBERS`, `HGETALL`, chunked 250 at a time, and raises `ReadFailed`
  rather than leaking a Faraday error upward. Absent credentials are a supported state
  (M2 rule: every external service must be safely unset) — `configured?` is false and
  `fetch` returns empty instead of raising.
- `app/controllers/admin/waitlist_controller.rb` (new) — HTML and CSV. A read failure
  renders the page with the message rather than 500ing, because a waitlist you cannot
  read is worth saying out loud. CSV cells opening `=`/`+`/`-`/`@` are quote-prefixed:
  every field came from an anonymous public form and Excel executes those.
- `app/views/admin/waitlist/index.html.erb` (new) — count against the goal, progress bar,
  30-day daily bars, source breakdown, roster, CSV link. Carries the L7 line: these
  addresses may belong to minors and must never feed targeted advertising or profiling.
- `app/models/admin/nav.rb` — a **Waitlist** item under Misc. Unlike every other count in
  this file it is not a DB query but another service over HTTP, so it goes through
  `WaitlistRoster.cached_total` (5-minute cache, swallows its own failures). The nav
  renders on every admin page and must not be able to add a round trip to each request or
  take the console down.
- `render.yaml` — `UPSTASH_REDIS_REST_URL` / `_TOKEN` added to `fuime-web`. Same instance
  `fuime-site` writes to; **give Rails a read-only token**, it has no reason to hold a key
  that can drop the list.
- `static_pages/admin_tools` — a **Waitlist** card in the Info grid, beside Users. There
  are two admin surfaces and the first version of this shipped in the nav only, which is
  the *less* discoverable of the two: the card desk is where people actually go looking.
  A nil badge renders as no badge, which is the honest display when Upstash is unset.
- `.env.development.example` — the same two vars plus `WAITLIST_GOAL`.
- `lib/tasks/fuime_waitlist.rake` — `rake fuime:waitlist:import[file]`, the backfill (see
  below). The only thing in Fuime that WRITES this list, which is why it reads
  `UPSTASH_REDIS_REST_WRITE_TOKEN` first and only falls back to the read token: the
  read-only posture stays the default and the write capability is opt-in for one run.
  Idempotent — an address already in the set is never re-added and never has its metadata
  overwritten, so a reconstructed row cannot clobber a real capture.
- `site/server.js` — a boot-time warning when no durable store is configured. `api/waitlist.js`
  is **not** touched (docs/BRIEF.md freezes it); the warning lives in the server that
  imports it.

**Not upstream code.** HCB has no waitlist; nothing here modifies an upstream file except
the one nav item and the admin_tools card, so this does not complicate merging upstream
fixes.

**The caveat turned out to be the actual history.** `api/waitlist.js` accepts a
Resend-only configuration — it runs with no Upstash at all, notifying by email and storing
nothing. That *is* how `fuime-site` was deployed: the earliest ~10–15 signups exist only
as mail in the `WAITLIST_NOTIFY_TO` inbox, and wiring Upstash does not reach backwards.
Hence two additions above. The rake task reconstructs those rows from a pasted list, and
the boot warning makes the silent mode audible so the next deploy cannot repeat it. A
backfilled row carries `source: "imported"` rather than a guessed capture point — putting
an invented `home-hero` into the source breakdown would make that breakdown wrong.

**Verification:** `spec/services/fuime/waitlist_roster_spec.rb` (new, 13),
`spec/requests/fuime_waitlist_admin_spec.rb` (new, 9 — signed-out and ordinary users are
refused HTML *and* CSV, an admin sees the roster, both admin surfaces link to it,
Upstash-down renders, formula injection neutralised), `spec/models/admin/nav_spec.rb` (5).
27 examples, 0 failures; rubocop and erb_lint clean. The import task was exercised
end-to-end against a mock Upstash: header/comment/malformed lines skipped, addresses
lowercased, missing source defaulted, an already-stored address left alone, and a second
run adding nothing. The site's own suite (31) still passes untouched. Full Rails suite
not re-run.

---

## 2026-08-07 — The waitlist store moves to Render, and the vendor count goes to one

**Why.** Upstash was a second vendor holding the only durable record of who wants
this product, and Fuime already pays for a Render Key Value instance. The decision was
"Render only". The obstacle was protocol, not preference: **Render Key Value has no HTTP
API**, so the marketing site could not keep speaking Upstash's REST dialect and had to
move to the Redis wire protocol.

**The key layout is deliberately unchanged** — `SADD fuime:waitlist` plus a
`fuime:waitlist:meta:<email>` hash. Rails' reader, the backfill task and any already-stored
rows all still line up, so this is a transport change, not a data migration.

**What changed**

- `app/services/fuime/waitlist_roster.rb` — reads through the `redis` gem instead of
  Faraday/REST. Still read-only: SCARD, SMEMBERS, pipelined HGETALL.
- `site/api/waitlist.js` — writes through `ioredis`. **The BRIEF froze this file**; the
  freeze was rewritten rather than quietly broken (see `site/docs/BRIEF.md`), because the
  rule worth keeping is "the tests pass and the two-sink design survives", not "these
  bytes never change".
- `site/test/waitlist.test.mjs` — rewritten against a fake redis client injected via a new
  `setRedis()` seam. 13 examples became 17: the rewrite exposed two cases the old suite
  never had, a per-command Redis error (which resolves rather than throws, so a naive
  implementation reports a dropped signup as stored) and mail-only in-process dedupe.
- `lib/tasks/fuime_waitlist.rake` — imports via Redis MULTI. Still idempotent, and it now
  prints only the host rather than a URL with an inline password.
- `render.yaml` — `fuime-redis` **free → starter with `journal-snapshot`**;
  `WAITLIST_REDIS_URL` wired to fuime-web and fuime-site; the site gains
  `buildCommand: npm ci --omit=dev`.

**Two decisions worth carrying, both of which are the same mistake in different clothes.**

1. **`WAITLIST_REDIS_URL` has no fallback to `REDIS_URL`,** and that is not an oversight.
   The fallback was written first and a spec caught it: `REDIS_URL` is always set on
   fuime-web, so a service that merely *forgot* the variable would read the Sidekiq
   instance, find no roster there, and render a confident zero. Silently reporting an
   empty waitlist is the precise failure this whole feature exists to end. Unset must
   mean "I have nothing to read", loudly.

2. **`ioredis` is imported dynamically and fails soft.** A top-level import of a missing
   dependency is a module-load crash, and on this service that 500s the *entire marketing
   site* — pages, pricing, /parents — because one optional sink is unavailable. The
   dependency is new, so any deploy whose build step predates it (a dashboard
   `buildCommand` that was never blueprint-synced, a rollback, a cached build) would take
   fuime.com down. Verified by hiding `node_modules/ioredis` and confirming the pages
   still answer 200.

**Why `free` was never viable.** Free Render Key Value instances have **no persistence** —
data is lost on every restart. That instance already backed Sidekiq, so queued jobs were
being dropped too; the upgrade fixes that independently of the waitlist.

**The tripwire.** `maxmemoryPolicy` stays `noeviction`, so when memory fills, writes
**fail** rather than silently discarding keys — correct for a queue and for signups. But a
Rails cache large enough to fill the instance would start rejecting waitlist writes. The
seam is in place: `WAITLIST_REDIS_URL` is its own variable, so splitting the roster onto a
dedicated instance is one new service and one changed value, not a code change.

**Verification:** Rails 27 examples, 0 failures (13 roster, 9 request, 5 nav) — the two
waitlist specs now run against a **real Redis on DB 15** rather than stubs, because the
thing under test is the shape of what Redis returns and a fake would only assert my own
assumptions. Site 35 (17 waitlist + 18 server). Rubocop and erb_lint clean. The import
task was exercised end-to-end against a real Redis: malformed lines rejected, addresses
lowercased, an existing address left alone, a second run adding nothing, and the roster
reading back exactly what the import wrote.

---

## 2026-08-07 — The front door says what the product is, and costs half the scroll

**What.** `/` serves `site/start.html`, so the first thing anyone sees of fuime was a dark
bedroom, a laptop too far away to read, and the word SCROLL. Handsome, and it names no
product. Two separate costs, fixed together.

**Files.**

- `site/fx/dive.js` — new `phone` block in `DEFAULTS` (`pxPerFrame` 22 → 10, `handoffVh`
  1.15 → 0.75, `holdVh` 0.5 → 0.25), applied in `measure()` for viewports at or under the
  existing `phoneUpTo`. Overrides only; anything absent falls through. Measured on a
  390×844 viewport the dive went from **5.8 screens of scroll to 3.45**, and it applies to
  `/home`'s dive too, which had the same problem for the same reason.
- `site/start.html` — a `.dive__lede` block in the first screen of the track (kicker,
  what-this-is line, the wall it exists to get around, and a phone-only skip link); a
  zero-sized `#signup` anchor one viewport up from the foot of the track, which is exactly
  where the panel comes to rest; three new sections below the dive — what the product is
  (six ruled rows), the four questions people ask before handing over an address (status,
  who holds the money, cost, what a parent sees), and a second sign-up; footer promoted to
  the four-page standard with nav and status row. Title, description and both social cards
  rewritten from "Get in line" to what fuime actually is.
- `site/style.css` — `.dive__lede` and children, `.dive__anchor`, `.st-join`.
- `site/test/server.test.mjs` — one new assertion, "the front door says what the product
  is": the lede is present, it names the age range, and the skip link points at an anchor
  that exists.

**Two decisions.**

1. **The lede is gated on `[data-fx-dive-on]`, like the scroll cue.** With scripts off or
   motion reduced, `dive.js` leaves the sign-up panel in normal flow directly under the
   still — headline, lead and form — and the lede would be the same page introducing
   itself twice before the reader reached either copy. The panel therefore keeps the full
   explanation and the lede sets up the problem rather than restating the answer; the
   fallback path is the one that has to survive alone.
2. **`pxPerFrame` and not a frame-skip.** The complaint is scroll distance, not frame
   count, and dropping frames on the ladder that already has the tighter crop would make
   the dolly judder on the device least able to hide it.
3. **The site still does not name HCB, and that is deliberate.** A first draft of the
   section below the rows was the fork attribution, on the theory that a ledger with years
   of real money behind it is the strongest credibility claim available. It was cut on
   review. Rule 7's attribution obligation is discharged by `LICENSE`, the README block and
   the source itself — AGPL-3.0 requires notices in the *work*, not in marketing copy — and
   no page on fuime.com has ever named HCB. The replacement section answers the questions a
   reader actually arrives with instead.

**Known, pre-existing, not touched.** The baked plate `img/dive-end.webp` and the frames
under `dive/` carry an older version of the panel copy than the DOM panel does ("Send a
real invoice, get paid into an account you run day to day…" against the live "Invoicing
and books for founders aged 13 to 17…"). The cross-fade substitutes one for the other at
the seam, so the wording changes under the reader. Fixing it means regenerating 122 frames
through `gen/dive/`, which is a separate job.

**Verification:** site 20/20 server + 17/17 waitlist. No console errors on `/` or `/home`.
Checked at 390×844 and 1440×900, armed and disarmed: skip link lands on the composed
sign-up at scroll 2063 with the track bottom at 845 on an 844px viewport, and with
`data-fx-dive-on` removed the lede and cue both compute to `display: none` and the still
plus in-flow panel take over.

---

## 2026-08-07 — The marketing site closes; `/` is the only public page

**What.** The front-door work above put three exits on `/` — two section links and a
footer nav — and `/home`, `/pricing` and `/parents` were live URLs listed in
`sitemap.xml` besides. The marketing site is not meant to be seen yet. All of it is now
behind one switch.

**Files.**

- `site/start.html` — the two `.tlink` section links removed, footer Product column
  removed. What is left that a reader can click: the sign-up (twice), the skip link, the
  wordmark (which points at this page), and a mailto. Nothing navigates off `/`.
- `site/server.js` — new `CLOSED` set, checked before both the moved-page map and the
  `.html` canonicaliser so every spelling reaches `/` in one hop.
  `/index.html` and `/index` moved out of `INTERNAL_REDIRECTS` (they pointed at `/home`)
  and into it. `resolveFile()`'s `/home` branch is left in place, shadowed and commented.
- `site/sitemap.xml` — down to `/`.
- `site/robots.txt` — comment rewritten. **No `Disallow` added, deliberately.**
- `site/test/server.test.mjs` — three replaced or added: the closed pages bounce in one
  hop with the right status; nothing on the front door leads off it; the sitemap lists
  only what is served. The paper-plane test now reads the three closed pages off disk
  instead of dropping them.

**Three decisions.**

1. **307, not 308.** These pages are coming back. A permanent redirect is a permanent
   entry in every browser cache that saw it, and re-opening would not reach the people who
   had already visited. Same reasoning the `REDIRECTS` map was already written against.
2. **A redirect, not a 404.** All three are in Google's index and have been linked from
   mail. A 404 on a URL that used to work reads as a broken site; a bounce to the front
   door reads as one that has not opened yet, which is the true thing.
3. **Crawlable on purpose.** Out of the sitemap but not disallowed in robots: a crawler
   blocked from fetching them never sees the 307, and the URL can sit in the index as a
   bare link indefinitely. Following the redirect is what consolidates them onto `/`.

**Re-opening is emptying `CLOSED`,** restoring the three `<loc>` entries, and putting the
links back on `/`. The pages themselves were not touched and `resolveFile()` still knows
how to serve all three.

**Verification:** site 21/21 server + 17/17 waitlist. Confirmed live against a running
server: `/` 200; `/home`, `/pricing`, `/parents`, `/index.html`, `/pricing.html` all 307
to `/`. No console errors, checked at 390×844 and 1440×900.

---

## 2026-08-11 — Fully embedded Connect: the guardian never opens stripe.com

**Why.** Accounts are created with `stripe_dashboard.type = none`, so a guardian has no
Stripe login *by design*. That was only half-built: onboarding was embedded, but nothing
else was. A parent who needed to change a bank account, clear a document Stripe had
flagged, or find a 1099 had nowhere to go — the "no dashboard" decision was a dead end
rather than a feature. This closes it.

**Files.**

- `app/services/fuime/connect_onboarding_service.rb` — split the component list into
  `ONBOARDING_COMPONENTS` and `MANAGEMENT_COMPONENTS`; added
  `#management_session_client_secret` (deliberately does NOT create an account — see
  below); added `external_account_collection` to onboarding; added an idempotency key to
  `Stripe::Account.create`.
- `app/controllers/fuime/payment_setups_controller.rb` — `#manage` and `#manage_session`,
  both gated on `setup_payments?`; `#show` now mounts Stripe's notification banner for the
  guardian.
- `config/routes.rb` — `GET /:slug/payments/manage`, `GET /:slug/payments/session`.
- `app/views/fuime/payment_setups/manage.html.erb` — new. `show.html.erb` — banner, and
  "Manage payment account" replaces "Update payment details" once onboarding is submitted.
- `app/javascript/controllers/stripe_connect_component_controller.js` — new, general-case
  mounter. `common/stripeConnectAppearance.js` — new, the single shared theme; the
  onboarding controller now uses it instead of its own copy.
- `app/jobs/fuime/provision_connect_account_job.rb` — new. `app/models/guardianship.rb` —
  `#accept!` enqueues it.
- `app/services/fuime/payment_webhook_handler.rb` — refuses `livemode: true` events.
- `README.md` — the "how the money works" section; removed Stripe Issuing from the list of
  infrastructure Fuime inherits from HCB.
- `docs/fuime/EMBEDDED_CONNECT.md` — new, and the place to start.
- Three new specs: management components, the provisioning job, the simulator guard.

**Five decisions worth arguing with later.**

1. **The `payouts` component is read-only.** `standard_payouts`, `instant_payouts` and
   `edit_payout_schedule` are all `false`. The guardian owns the account, so Stripe would
   happily give them a "Pay out now" button — but it would route money around
   `PayoutRequest`, and an editable schedule would let them switch to automatic daily,
   draining the balance on a timer while every screen in Fuime kept describing an approval
   gate that no longer existed. The gate is only real if Fuime's flow is the only door.
2. **`#management_session_client_secret` refuses to create an account,** unlike its
   onboarding sibling. Otherwise a stray GET on a management URL brings a real Stripe
   account into being for a venture nobody onboarded.
3. **Management is `setup_payments?`, not `member?`.** These components show the account
   holder's identity details and bank account. A teen holding a manager position on the
   venture must not see them.
4. **Provisioning declines more often than it acts.** School ventures, ventures inheriting
   a school's account, and any venture without exactly one overseeing guardian are all
   skipped. `controller` is create-only, so a wrongly-owned account cannot be repaired.
   The idempotency key exists because this job can now race a guardian clicking "Set up
   payments" — the unique index stops the second row, but nothing stopped the second
   *Stripe account*.
5. **The pooled guard keys on the event's `livemode`, not `StripeService.mode`.** The
   event is the authoritative statement about money that actually moved; consulting our
   own config would agree with the misconfiguration. Absent `livemode` still records, since
   absence means "not a real Stripe event".

**Legal architecture unchanged.** Direct charges on the guardian-owned account,
`application_fee_amount` to Fuime, payouts to the family's bank, Fuime never in the flow
of funds. Nothing here touches the ledger pipeline, `requirement_collection` stays
`stripe` on the default profile (so no identity documents reach Fuime), and Issuing stays
behind its default-off flag.

**Verification: NOT RUN.** Ruby 3.4.9 is not installed on this machine and the Docker
daemon was down, so `bundle exec rspec` could not be run — a Prime Directive 1 gap that the
next session must close before trusting any of this. Ruby and ERB syntax check clean on
every touched file. The `stripe listen` walkthrough is §7 of EMBEDDED_CONNECT.md and
remains the real gate: every parameter shape in `MANAGEMENT_COMPONENTS` is
documentation-derived and has never been sent to Stripe.

## 2026-08-13 — Custody becomes a flag, so a sponsor bank is a config change

Phase 1 of the umbrella merchant-of-record pivot (`docs/fuime/MOR_MIGRATION_PLAN.md`).
Nothing about the money architecture changes here — no Stripe call is added, moved or
removed. This is the gate the rest of the pivot sits on.

**The problem this fixes.** CLAUDE.md Rule 2 says "disable, don't delete", and Fuime had
been honouring the letter of it: ACH, checks, wires, disbursements and Emburse were all
blocked at the request level with their models untouched. But the block was a frozen array
inside a controller concern, with the reason "Fuime holds no funds and cannot originate"
written beside it. That reason is a *condition*, and it will stop being true on the day a
sponsor bank partner exists. Re-enabling would have meant editing the concern, re-reviewing
a diff and hoping nothing else assumed the old list — which is a rewrite wearing a config
change's clothes.

**What changed.**

- `app/lib/fuime/features.rb` — new. `FEATURE_SPONSOR_BANKING`, default off, read from
  ENV. Deliberately NOT Flipper: Flipper flags are togglable from a web UI, and this one
  decides whether Fuime holds customer funds. `.card_issuing_permitted?` derives the card
  answer so the request layer and the authorisation layer cannot drift apart.
- `app/controllers/concerns/fuime/disabled_modules.rb` — one list becomes three.
  `DISABLED_CONTROLLER_PREFIXES` (never — nonprofit fundraising, G Suite),
  `SPONSOR_BANKING_CONTROLLER_PREFIXES` (until a sponsor bank exists — the outbound rails,
  Emburse), `CARD_ISSUING_CONTROLLER_PREFIXES` (until cards have a funding rail). New
  `.blocked_prefixes` / `.all_gated_prefixes` module methods, because "what is turned off?"
  stopped being a constant.
- `app/models/event.rb` — `#can_front_balance?` returns false unless sponsor banking is on.
  Fronting is HCB advancing spendable credit against unsettled money out of its own
  reserves; Fuime has no reserves, and under merchant-of-record the figure being fronted
  against is a payable Fuime owes rather than a balance it holds.
- `app/models/stripe_card.rb` — `#balance_available` returns 0 unless
  `card_issuing_permitted?`. Zero rather than raising: this feeds authorisation, and Stripe
  reads an exception as its own decision, so raising fails open at the terminal.
- `db/migrate/20260813000000_default_can_front_balance_to_false.rb` — default only, no data
  migration, column preserved. Upstream defaults it TRUE, so without this every existing
  venture would silently switch fronting on the moment the flag flipped.
- `config/initializers/fuime_safety_check.rb` — new check 5. `FEATURE_SPONSOR_BANKING=true`
  without `FUIME_SPONSOR_BANK_PARTNER` naming an institution refuses to boot. Structural
  flags are now logged every boot, set or not.
- `.env.development.example` — both variables documented.
- `spec/support/sponsor_banking.rb` — new `:sponsor_banking` tag, running an example in the
  world where Fuime holds funds. For upstream specs whose *subject* is a sponsor-banking
  module, so they stay recognisable against upstream (Rule 6/8) instead of being rewritten.
- `spec/lib/fuime/features_spec.rb`, `spec/models/fuime/custody_gate_spec.rb` — new.

**Three decisions worth arguing with later.**

1. **Card issuing is blocked in LIVE mode, not in test.** The 2026-08-02 decision that
   un-blocked `stripe_cards` ended "Blocked again the moment this fork points at anything
   but test keys," and nothing in the codebase did that. This does. Test-mode Issuing spends
   nothing real and the demo is untouched; a careless `STRIPE_MODE=live` is now refused at
   the controller *and* at `#balance_available`, because blocking the controllers alone
   would leave an already-issued card authorising swipes.
2. **The flag is not enough to turn custody on.** `FUIME_SPONSOR_BANK_PARTNER` must name
   the institution. An env var can be set from a deploy dashboard by anyone; the second one
   cannot be answered truthfully unless the arrangement is real, which surfaces a missing
   partnership instead of hiding it behind a boolean.
3. **Existing `can_front_balance` rows were left alone.** They are inert while the flag is
   off, and a mass UPDATE would appear in the paper-trail audit log as a mutation with no
   user behind it — indistinguishable later from a bug.

**Deliberately NOT done here.** No model, table, migration or Stripe call was deleted. The
Connect stack is untouched — it is flagged for review in the migration plan, not changed,
because the merchant-of-record structure it would be replaced by is still blocked on
counsel (`MOR_MIGRATION_PLAN.md` §7 Q1–Q2). `Event` is not renamed to `Operator` (Rule 6).
The ledger pipeline is untouched (Rule 3).

**Verification: rspec run in Docker, full suite.** See the handoff note at the top of
SETUP_NOTES.md for counts. Four specs asserted `DISABLED_CONTROLLER_PREFIXES` membership
directly and were updated to assert `blocked_prefixes` — i.e. what a user actually gets —
which is a better test and the reason the change was visible to them at all. One upstream
ACH spec funded its event with fronted money and now says so explicitly.

## 2026-08-13 — A payables ledger, because "your balance" is the wrong product

Phase 2 of the merchant-of-record pivot. New file only; nothing existing changed.

**Why this is not a rename.** Under the umbrella merchant-of-record model Fuime LLC is the
seller: a customer pays Fuime for a sale Fuime made, that money is Fuime's own revenue, and
the operator is a vendor Fuime pays on a fixed cadence. What the operator holds is a
*receivable* — an amount owed, payable on a stated date. What they do not hold is a balance
on deposit, because a stored balance its holder can withdraw at will is a deposit, and taking
deposits without a charter is the one thing Fuime cannot do (L1/L5). The difference between
those two products lives almost entirely in how the number is framed and what the user can do
with it, which makes the framing part of the compliance posture rather than decoration on it.

- `app/services/fuime/payables_ledger.rb` — new. Reframes `Event#balance_*` as gross sales →
  Fuime's fee → Stripe's fee → refunds → card spend → paid out → committed → **net payable**,
  with `#owed_sentence` ("Fuime owes you $84.20, paid on Friday 14 August") and a standing
  `#disclosure`. `PAYOUT_WEEKDAY = :friday`.
- `spec/services/fuime/payables_ledger_spec.rb` — new, 21 examples.

**Three decisions worth arguing with later.**

1. **`Event#balance_v2_cents` is untouched and reused verbatim.** The arithmetic is right —
   the sum of an operator's ledger lines *is* what they are owed. 111 view files reference
   "balance" and `balance` / `available_balance` / `balance_available` are all aliases of it,
   so renaming is a mechanical change across hundreds of call sites that breaks every future
   merge from hackclub/hcb (Rule 6), and the ledger engine is fed rather than modified
   (Rule 3). This is a thin reframing layer instead. The rule that gives it value —
   operator-facing views call this and nothing else — is **not yet enforced**; see below.
2. **`#net_payable_cents` reads `balance_v2_cents`, not `settled_balance_cents`.** Because
   `Fuime::PayoutService` caps a payout against exactly that figure. Had this used the
   settled-only sum it would have overstated what could be sent, and Fuime would tell an
   operator it owes $80 and then refuse to send $80 with no sentence available to explain
   why. One number, read once, in both places — asserted by two examples.
3. **`#other_adjustments_cents` is a residual, not a category.** Lines are classified by
   their `Fuime::VentureLedger` key (embedded in the memo as `[key]` once settled), which is
   a heuristic over a real ledger and so can be incomplete — school awards, corrections,
   anything predating the key scheme. Defining the last bucket as "whatever is left" makes
   the breakdown sum to the total *by construction*, so this class cannot show a teenager
   figures that do not add up. A growing residual is a signal that a money path needs naming,
   not a rounding bin.

**A subtlety worth keeping.** Every ledger key contains underscores, and `_` is a
single-character wildcard in SQL `LIKE`. Unescaped, `fuime_fee_` would also match
`fuimeXfeeY`. `sanitize_sql_like` is therefore load-bearing, not hygiene — the prefixes are
mutually unambiguous only once escaped.

**Not done yet, and named so it is not mistaken for done:** no view calls this class. The
operator-facing pages (`app/views/fuime/payouts/index.html.erb` and the venture dashboard)
still say "balance", and the spec asserting that operator views call only the presenter is
not written. That is the remainder of Phase 2 and the next task.

**Verification: full suite in Docker — 2865 examples, 8 failures, all pre-existing and
attributed in `known-failures.md` (first full-suite baseline recorded there).** That run
includes this class's 21 examples; they were also run alone (21/21) while it was being
written.

## 2026-08-13 (later) — The payables framing reaches the screen, and Fuime stops charging 4% twice

Phase 2 finished: operator-facing pages now read `Fuime::PayablesLedger` instead of
`Event#balance_*`, and a spec keeps them there. Reconciling the two figures uncovered a live
money bug, which is the more important half of this entry.

### The fee was being charged twice

`FeeEngine::Create` is upstream's mechanism for taking HCB's cut: a positive canonical
transaction accrues `event.revenue_fee` into `fee_balance`, and
`Event#balance_available_v2_cents` subtracts it. That is correct **when the accrual is the
only place the fee is taken.**

It is not, for Fuime. Under Stripe Connect the platform fee is deducted by **Stripe** at the
moment of the charge (`application_fee_amount`) and posted as its own explicit ledger line by
`Fuime::ConnectPaymentRecorder`. A $100 sale therefore arrives already broken out as +$100
gross, −$4 Fuime, −$3.20 Stripe. `FeeEngine::HourlyJob` — scheduled `0 */1 * * *`, scanning
`CanonicalEventMapping.missing_fee` across every event — then saw the +$100 and accrued
**another $4**.

Two consequences, both live until now:

- a teenager was charged **8% for a 4% product**;
- the venture dashboard (which subtracts `fee_balance`) and the payouts page (which does not)
  disagreed by exactly that amount, with no sentence on either page that could explain it.

**Fix:** `FeeEngine::Create#determine_reason` now ends with
`reason = :revenue_waived if ::Fuime::VentureLedger.memo_carries_key?(...)`. Three things
about that shape are deliberate:

1. **`revenue_waived`, not an early return.** The row is still written, with a zero amount, so
   `CanonicalEventMapping.missing_fee` stops returning the mapping. An early return would
   leave it unprocessed and the hourly job would re-examine every Fuime transaction ever,
   forever.
2. **Last in the method,** so none of the assignments above can override it.
3. **Keyed on the ledger key, not on the event.** Every settled line Fuime posts ends
   `… [fuime_something]` (`VentureLedger.settled_memo`), so the guard is narrow by
   construction: a transaction Fuime did not post has had no fee taken from it yet and still
   accrues normally. New `VentureLedger.memo_carries_key?` / `MEMO_KEY_PATTERN`, anchored on
   `[fuime_` plus a letter so ordinary prose cannot match.

`spec/services/fee_engine/fuime_double_charge_spec.rb` — 5 examples, including the narrowness
control and a memo that merely mentions the word.

**Not addressed here:** any `Fee` rows already accrued in a real database. Nothing has run
against production money, so there is likely nothing to correct, but a `fee_balance` audit
belongs on the pre-launch list rather than in this diff.

### The views

- `app/helpers/fuime_helper.rb` — `payables_for(event)`, memoised per event per request. The
  single door to the presenter from a template, so every page shows the same figure.
- `app/views/fuime/payouts/index.html.erb` — "Available to pay out" becomes **"Your
  earnings"**: the amount owed, `#owed_sentence` naming the payout date, pending sales stated
  *separately and never added in*, a collapsible fee breakdown, and the standing disclosure.
  The Stripe-available figure survives but only renders when it disagrees with what is owed or
  cannot be read — the two answer different questions ("what am I owed?" vs "can it move
  today?") and a second unexplained number just invites the reader to wonder which is theirs.
- `events/home/_balance.html.erb`, `events/stats.html.erb`, `events/transactions.html.erb`,
  `events/ledger.html.erb`, `events/async_balance.html.erb` — **"Account balance" → "Owed to
  you"**, reading the presenter. That phrase is named explicitly by L5's forbidden vocabulary.
- `spec/views/fuime/payables_copy_spec.rb` — new, 26 examples.

**Why the copy spec reads source text rather than rendering.** Rendering these needs a
signed-in user with the right position, a connected account, a funded ledger and a Stripe
stub, and several are turbo-frame endpoints that only exist mid-request. A test that expensive
gets deleted the first time it is inconvenient. What needs guarding is narrow and static —
which method a template calls and which nouns it prints — and both are visible in the file.
It strips ERB and Ruby comments first, so the prose explaining *why* "balance" is wrong does
not trip the rule forbidding it.

**Deliberately still saying "balance": admin pages, `bank_accounts/*`, internal tooling.**
There the money genuinely is Fuime's own and the word is accurate. Narrowing the rule to where
it is true is what keeps it enforceable.

**Verification: full suite in Docker — 2896 examples, 8 failures, all pre-existing.** Four
Fuime specs asserted the copy this entry replaced (`payouts_controller_spec`,
`payouts_school_copy_spec`) and were updated. Two of those were doing real work: they caught
that the first draft of `#owed_sentence` said "Fuime owes you" on a school venture, naming the
wrong debtor, and that the page now needs a funded LEDGER rather than a stubbed Stripe balance
— which is the separation working.

---

## 2026-08-14 — Merchant-of-record phase 3: the launch scope becomes a gate

Plan of record: `docs/fuime/MOR_MIGRATION_PLAN.md` **§8**, added in this change. §8 records
what the revised 2026-08-14 brief settles (services only, operators 16–17, 5% flat, weekly
payouts), the three things it did not price (§8.3 D1–D3), and a resequenced §8.5 that
supersedes §5.

### `FEATURE_MERCHANT_OF_RECORD` — so the build can run ahead of the lawyers

- `app/lib/fuime/features.rb` — second structural flag, `.merchant_of_record?` /
  `.merchant_of_record!`, default off. Near-opposite of `SPONSOR_BANKING` and easy to conflate:
  custody is "Fuime holds YOUR money"; MoR is "the money is Fuime's own and we owe you a
  payable". Neither implies the other, and a spec asserts the readers are independent in both
  directions.
- `config/initializers/fuime_safety_check.rb` — check 6. The flag alone will not enable it:
  `FUIME_MOR_COUNSEL_MEMO` must cite the memo or production refuses to boot. Same device as
  `FUIME_SPONSOR_BANK_PARTNER`, for the same reason — **nothing observable at runtime
  distinguishes "Fuime is the merchant of record" from "Fuime is a conduit that hasn't papered
  it"**. That difference lives in contracts, so the code refuses to guess.

  This is what makes phases 3+ safe to write while §7 Q1/Q2/Q4 are open: the gate moves from
  "do not write it" to "cannot switch it on", which is mechanical rather than remembered.
- `spec/support/merchant_of_record.rb` — `:merchant_of_record` tag, sibling of
  `:sponsor_banking`. `spec/lib/fuime/features_spec.rb` +23 examples.

### `Fuime::OperatorEligibility` — may this venture sell today?

New `app/services/fuime/operator_eligibility.rb`. Returns *reasons*, not a boolean, modelled on
`Guardianship#activation_blockers`. **Two scopes, and the split is the design:**

- **Vetting binds in every model.** A human approving each operator is the compensating control
  for letting minors sell at all — worth the same under Connect, where the guardian is the
  merchant, as under MoR, where Fuime is.
- **The launch scope binds only under MoR** — services-only (`ELIGIBLE_CATEGORIES`), the
  `MINIMUM_OPERATOR_AGE` floor of 16, and a guardian per operator. Those bound liability Fuime
  inherits *as seller of record*; under Connect that risk sits with the family, and enforcing
  them anyway would block ventures — notably school ones, where
  `Event#institutionally_sponsored?` already stands in for a guardian.

Fails closed throughout: a blank category, an unknown birthday and an unreviewed venture all
block. 16 comes from FLSA (non-hazardous occupations are unrestricted at 16), and is a floor on
*operators* — stricter than the platform's own 13 floor per L6, which is unchanged.

### Vetting state, and the queue that works it

- `db/migrate/20260814000000_add_operator_vetting_to_events.rb` +
  `…000100_validate_operator_vetted_by_foreign_key.rb` — `operator_vetting_status` (enum,
  defaults **unvetted**), `operator_vetted_at/_by_id/_notes`. FK added unvalidated then
  validated separately, matching `20260806120100`. Column default is deliberately *not*
  backfilled to approved: that would exempt exactly the population the control exists for.
- `app/models/event.rb` — enum (prefix `operator_vetting`), `#selling_blockers`,
  `#record_vetting_decision!` (keeps prior notes; the reason for approving in September is the
  context for suspending in November), and **`#accepts_payments?` now folds in
  `#selling_blockers`** — one definition, so both existing call sites inherit it.
- `app/controllers/admin_controller.rb` — `#operator_vetting` queue + `#operator_vetting_decide`.
  Distinct from `#applications`, which asks whether a venture should *exist*; this asks whether
  it may *sell*, which is revocable and re-asked.
- `app/views/admin/operator_vetting.html.erb`, `app/models/admin/nav.rb` (count as `:tasks`, not
  `:records` — an unvetted venture cannot take a payment, so it is work owed), `config/routes.rb`.
- `spec/factories/event_factory.rb` — ventures default to **approved**, with `:unvetted` /
  `:rejected` / `:suspended` traits. Same convention and same reasoning as users defaulting to
  adults: otherwise every storefront, checkout and payout spec silently becomes a test of this
  gate.

### The privacy boundary

`Event#selling_blockers` returns strings naming children and their ages ("Maya Operator is 15").
They are for the operator, their guardian and staff.

- `app/views/fuime/_selling_blockers.html.erb` — new, authenticated pages only; rendered on the
  payouts page. Renders nothing when clear.
- `app/views/fuime/storefronts/show.html.erb` — the public refusal copy previously asserted one
  specific reason ("a parent or guardian still needs to finish setting up"). Once vetting could
  also be the cause that became a confident statement of the wrong thing, and "this venture is
  suspended" is both damaging and nobody's business on a public URL. The reason is now named
  only when it is the harmless one.
- `spec/controllers/fuime/storefront_blocker_privacy_spec.rb` — new, 9 examples, including one
  that asserts **no blocker string appears verbatim** so the guarantee survives rewording.

### Also

- `app/services/fuime/payment_link_service.rb` — the same gate at the money path, not just the
  page path, so a future caller reaching for the service directly inherits it.

**Two bugs the specs caught, both invisible to a status-code test:** the admin queue's
`group(:operator_vetting_status).count` raised `PG::GroupingError` because `Event`'s
`default_scope` orders by id (fixed with `unscope(:order)`); and the three decision buttons were
written as `form.submit`, whose label *is* its value — they posted `status=Approve` rather than
`approved`. Now `form.button`, with a spec that posts `"Approve"` and asserts nothing changes.

**Verification:** `spec/services/fuime/`, `spec/lib/fuime/`, `spec/controllers/fuime/`,
`spec/views/fuime/`, `spec/requests`, `spec/models/guardianship_spec.rb` — all green. New:
`operator_eligibility_spec` (24), `event_operator_vetting_spec` (16),
`fuime_operator_vetting_spec` (15), `storefront_blocker_privacy_spec` (9).

---

## 2026-08-14 (later) — Connect stays; the Stripe pass runs; the directory ships

### The decision, and its reversal the same day

A "Connect only, park MoR" decision was recorded here and **reversed within the hour**. The
final position is in `MOR_MIGRATION_PLAN.md` §8.5: **merchant of record is the destination;
Connect is the shipping path until it can go live.** The reversal is kept in the log rather
than edited away, because the reasoning is the useful part.

What settled it: **Connect cannot deliver the product's headline promise.** The pitch is "no
parent's SSN, bank account, or tax identity is required", but under Connect the guardian owns
the Stripe account, so Stripe demands their SSN last-4 and bank account and the income lands
under their tax identity (L3). Only MoR moves the tax identity to the teen's own SSN.

The corollary that shapes the fee work: **"5% flat, all-in" is achievable only under MoR.**
Under Connect, Stripe deducts its fee from the *family's* account, so Fuime cannot absorb a
cost it never touches. Under MoR the charge is on Fuime's own account and the operator's
payable is a clean `gross − 5%`.

### The Stripe pass — money-in is no longer documentation-derived

Run in test mode against the Fuime platform account, driving the real
`Fuime::PaymentLinkService` rather than a hand-written request. Full results, and the
still-untested half, are in `EMBEDDED_CONNECT.md` §7. Summary:

- Connect is enabled; one connected account is fully ready.
- `create_checkout_session`'s direct-charge shape is accepted by Stripe — `stripe_account:`,
  `application_fee_amount` nested in `payment_intent_data`, statement descriptor, metadata on
  both objects.
- `application_fee_amount` is **stored**, not merely accepted: a Checkout Session mints no
  PaymentIntent until payment, so a direct `PaymentIntent.create` on the same account was used
  to confirm it echoes 400 on a $100 charge.
- The vetting gate works on real data.

**Two findings that would have cost a launch day.** The Stripe CLI is authenticated to
`acct_1Tmdhs…` ("Hack Club Shop testing") while the app key is `acct_1Tzna…` — `stripe listen`
would forward events from an account this app has never seen and every handler would no-op
while appearing to run. And `StripeService.construct_webhook_event` **skips signature
verification entirely** when the signing secret is blank, which it currently is.

Docs corrected in four places that still asserted "nothing has been exercised against Stripe":
`CLAUDE.md`, `docs/fuime/README.md`, `SETUP_NOTES.md`, `EMBEDDED_CONNECT.md` §7. Also migrated
the development database, which was behind.

### Phase 9 — the public directory

`GET /directory`. New `app/controllers/fuime/directory_controller.rb` +
`app/views/fuime/directory/index.html.erb` + route.

Lists ventures that are public, indexable, not demo, not hidden, approved, and can actually be
paid. Eligibility reuses `Event#accepts_payments?`, so an unreviewed or suspended venture drops
out **without a second rule that could drift from the first**.

**Built as a listing, never a dispatch**, and the rules are tested rather than commented:
neutral ordering only (newest / A–Z), no ratings or reviews, no performance metrics, nothing
featured or recommended, no Fuime-quoted prices, and a standing line telling buyers that Fuime
does not assign work or set rates. The reasoning is §8.3 D2 — the brief's own mitigation for
worker classification is "we never route work to them or set rates", and a directory that
ranks or scores does exactly that.

Nothing on the page names an operator or states an age; the cards carry the business only.
`spec/controllers/fuime/directory_controller_spec.rb` — 15 examples, including the whole
listing-not-dispatch boundary and the privacy check.

**A deliberate consequence, stated so it is not read as a bug:** a directory page can show
fewer than `PER_PAGE` entries. `#accepts_payments?` cannot be expressed in SQL, because a
school venture inherits its payment account from an ancestor (`Event#payment_account`) and a
join would miss exactly the students a school programme exists to serve. Filtering one bounded
page in Ruby is the trade.

---

## 2026-08-15 — MoR phase 6: the weekly payout run

`fuime/mor-phase6-payout-batches`. Delivers §8.5's phase 6 — weekly cadence, approval step,
volume caps, reserve — and answers §8.4 item 1 (hold period) and item 3 (caps and reserve) with
defensible, env-tunable defaults rather than leaving them open.

**Nothing here moves money, and that is structural rather than unfinished.** The originator is
still an open decision blocked on diligence (§4.3: Mercury's ToS on programmatic ACH to
hundreds of third parties, Slash as the API-native alternative, Plaid behind either). So a run
ends at `mark_paid!` — a human asserting the transfers went out — which is exactly the shape
the school path already uses in `PayoutService#settle!`. When the rail lands it becomes a
`LegalEntity::PayoutMethod::BankAccount` behind that same transition and none of this changes.

### New

| File | What |
|---|---|
| `db/migrate/20260815000000_create_fuime_payout_batches.rb` | `fuime_payout_batches`; `payout_requests` gains `payout_batch_id`, `reserve_held_cents`, `eligible_cents`; `requested_by_id` becomes nullable; a third destination |
| `db/migrate/20260815000100_validate_fuime_payout_batch_constraints.rb` | the FK/check validation half, per the house split |
| `app/lib/fuime/payout_policy.rb` | the four dials, env-tunable, with the exposure arithmetic written down |
| `app/services/fuime/payable_assessment.rb` | what one operator is owed in one run, and why not when not |
| `app/models/fuime/payout_batch.rb` | the run and its lifecycle |
| `app/services/fuime/payout_batch_service.rb` | generation, approval, mark-paid, cancel |
| `app/jobs/fuime/generate_payout_batch_job.rb` + `config/schedule.yml` | Wednesday 14:00 UTC for a Friday payout |
| `app/controllers/admin_controller.rb` + `app/views/admin/payout_batch{,es}.html.erb` + routes | the review surface |

### Changed

- `app/models/payout_request.rb` — a batch line is a third shape of this record. `requested_by`
  optional (nullable **only** for scheduled lines; `requester_present_unless_scheduled` keeps
  the two person-initiated paths honest), new `FUIME_VENDOR_PAYMENT` destination gated on the
  MoR flag, `person_initiated`/`scheduled` scopes, and a `cancel_from_run` AASM event.
- `app/services/fuime/payables_ledger.rb` — `settled_sum_for` promoted to a class method with
  date bounds so `PayableAssessment` reuses one definition of the `sanitize_sql_like`
  classification rather than copying it; `next_payout_on` gains a class-level twin;
  `BATCH_PAYOUT_PREFIX` added to `paid_out_cents`.
- `app/services/fuime/venture_ledger.rb` — `batch_payout_key`.
- `app/views/static_pages/admin_tools.html.erb` — nav cards for payout runs **and for operator
  vetting**, which had no entry despite the 2026-08-14 handoff saying it did.

### The four dials, and why these numbers

`FUIME_PAYOUT_HOLD_DAYS` 7 · `FUIME_PAYOUT_RESERVE_BASIS_POINTS` 1000 ·
`FUIME_PAYOUT_RESERVE_WINDOW_DAYS` 90 · `FUIME_PAYOUT_MAXIMUM_CENTS` 250000 ·
`FUIME_PAYOUT_MINIMUM_CENTS` 1000.

The dispute window is 120 days and a weekly payout leaves Fuime unsecured for the difference.
A 120-day hold closes that and destroys the product, so the exposure is split: a short hold
catches fast failures, a **rolling reserve** carries the tail. Rolling rather than per-payout
withholding-with-release, because a release schedule means money owed to somebody, held by
Fuime, waiting on a job to notice — a stored balance with extra steps, which is the thing
`PayablesLedger` exists not to build. A target recomputed from trailing volume unwinds on its
own as sales age out of the window.

Worked: a steady $100/week operator reaches a **$130** standing reserve (10% × 13 weeks), i.e.
~1.3 weeks of earnings held while they trade, then is paid the full $100/week. Pinned by
`spec/lib/fuime/payout_policy_spec.rb` so the doc and the code cannot drift.

**These are the founder's call, not engineering constants.** Implemented as a defensible answer
to §8.4 item 1, not a settled one.

### Two bugs the specs caught, both invisible to a status-code test

- **`post!` would have left every payout debit pending forever.** `ConnectSettlementSweep`
  matches only payment and refund key shapes, so a `fuime_batchpayout_` line would never be
  promoted — the debit would live in `committed_cents` permanently, telling an operator their
  *paid* money was still "committed". Fixed by `post_settled!`, which is correct anyway: Fuime
  paid its own vendor and no third party will ever say more about it. Caught by asserting
  `paid_out_cents` moves.
- **Cancelling an approved run raised `AASM::InvalidTransition`.** `PayoutRequest#reject` only
  leaves `pending`, deliberately — on the Connect paths approval IS the money moving. A batch
  line is genuinely reversible between approval and payment, so `cancel_from_run` is a separate
  event `guard:`ed on `scheduled?` rather than widening `reject` for everybody.

### Ordering property

`PayableAssessment` applies payable → aged → committed → reserve → cap → floor, and every term
can only reduce the figure. `spec/services/fuime/payable_assessment_spec.rb` asserts the
invariant directly across a spread of ledgers rather than trusting the six rules to compose.
The `aged` term is a **ceiling**, not a substitution: summing aged lines alone would ignore a
refund newer than the cutoff and pay out money the operator no longer has.

---

## 2026-08-15 — Phase 7a: the business-type step

`fuime/phase7-onboarding`. Whop's new-business onboarding fork, adapted. New step
`business_type` between the intro screen and `project_info`, plus `Fuime::ServiceCatalog`.

**It also fixes a bug older than the UI.** Nothing ever set `Event#business_category` from an
application — `activate_event!` did not carry it — so every venture the funnel produced started
blank. Under merchant-of-record `Fuime::OperatorEligibility::ELIGIBLE_CATEGORIES` is
`%w[services]`, and a blank does not satisfy it. **Ventures were being created already unable
to sell, and the vetting queue was where anyone found out.** Asking the question properly is
what fixes it; `spec/models/event/application_business_category_spec.rb` asserts the value
survives the trip to the Event.

### New

| File | What |
|---|---|
| `db/migrate/20260815120000_*` / `...120100_*` | `starting_point`, `service_type`, `business_category` on `event_applications` |
| `app/lib/fuime/service_catalog.rb` | ten services, each with a checklist; the three starting points |
| `app/views/event/applications/business_type.html.erb` | the fork and the picker |
| `spec/lib/fuime/service_catalog_spec.rb` | 12 examples, mostly guarding the two constraints below |
| `spec/controllers/event/applications_business_type_spec.rb` | 8 examples |
| `spec/models/event/application_business_category_spec.rb` | 4 examples |

### Three deliberate departures from Whop

**1. The third card is a template, not a clone.** Whop offers "clone a proven business."
Cloning requires holding real operators up as proven, and ranking operators is what §8.3 D2
forbids — the same reasoning that made `/directory` a listing rather than a dispatch. Fuime's
third card is a Fuime-authored template, which names nobody and ranks nothing. A spec asserts
the starting-point copy contains no `clone|proven|top|best|successful|popular`.

**2. No template carries a price.** The most useful line a starter template could hold is "most
people charge about $25", and it is the one line Fuime may not write: D2's misclassification
mitigation is that operators control their own pricing and Fuime never sets rates, and a
*suggested* rate is a set rate with a softer verb. Every checklist is asserted against five
price-shaped patterns — and asserted *positively* to contain "your own rate", because "no
price" could otherwise be satisfied by saying nothing, leaving a 16-year-old unaware it is
their call.

**3. A template's opening line is a placeholder, never a value.** A description Fuime wrote is
a description Fuime authored, and under MoR Fuime is already the seller of record for whatever
it describes. The operator's own words are the only ones that reach a buyer.

### Two exclusions from the catalog, asserted rather than commented

**Babysitting/childcare and coaching children are absent** — the two most common teen service
businesses in the country, so the absence is a decision. Under MoR Fuime is the legal seller:
for lawn mowing the failure is a badly cut lawn, for childcare it is injury to a child. That is
a different order of liability and an insurance conversation nobody has had. Music and academic
tutoring stay; the failure mode there is a wasted hour. **A launch-scope judgement, not a
permanent one** — it belongs in the §7 Q1 counsel conversation, and "allowed, with insurance"
may well be the right answer.

### Two bugs found on the way

- **`Event::ApplicationsController#update` raised `DoubleRenderError`** on any non-autosave
  update that arrived without a `return_to` — `redirect_back_or_to` does not end the action and
  execution fell through to `head :no_content`. Latent only because every step view passes
  `return_to`. Pre-existing; fixed with the missing `return`.
- **A catalog edit would have bricked existing applications.** `validates :service_type,
  inclusion:` ran on every save, so the day a key left the catalog every application that ever
  chose it became unsaveable — a founder could not fix a typo in their business name because of
  a menu decision made months later. Now `if: :service_type_changed?`: only a NEW choice must
  be one Fuime currently offers.

### On "all the business help"

The per-service checklists ARE the help, delivered at the moment it is useful rather than in a
guides section nobody opens. Own-business analytics is not built and is the remaining half of
phase 7.

---

## 2026-08-16 — Offers, and hiding the fintech Fuime does not have

`fuime/offers`. The object that makes a storefront a store, plus the nav cleanup
that had to come with it.

### Offers

Until now a buyer landed on a storefront and typed **any amount they liked**. That is a tip
jar: it works for a donation and not for a business, because the buyer has to already know what
they are buying and what it costs — which means the operator told them somewhere else and the
storefront is only collecting.

`Fuime::Offer` is the missing object. Everything downstream already worked —
`PaymentLinkService` takes an amount and a description, the webhook posts to the ledger,
`PayablesLedger` explains it, phase 6's batches pay it out. This is the piece missing at the
front.

| File | What |
|---|---|
| `db/migrate/20260816100000_*` / `...100100_*` | `fuime_offers` |
| `app/models/fuime/offer.rb` | draft → published → archived |
| `app/controllers/fuime/offers_controller.rb` + view + routes | the operator's shop page |
| `app/policies/event_policy.rb` | `offers?` / `manage_offers?` |
| `app/controllers/fuime/checkouts_controller.rb` | buying an offer |
| `app/views/fuime/storefronts/show.html.erb` | offers with Buy buttons |
| `app/views/events/show.html.erb` + `events_controller.rb` | "What you sell" on the dashboard |

**The price is the operator's, enforced at the schema level.** `price_cents` is NOT NULL with
**no default**, there is no `suggested_price_cents`, and the form's price field has no
placeholder number. §8.3 D2's mitigation for worker misclassification is that operators control
their own pricing and Fuime never sets rates — a default is a Fuime-set rate for everyone who
never changes it, and a suggestion is a set rate with a softer verb.
`spec/controllers/fuime/offers_controller_spec.rb` greps the rendered page for a numeric
placeholder and for "most people charge"-shaped copy, because this constraint will be under
permanent pressure from anybody trying to be helpful.

**The authorization split is the opposite of payouts, deliberately.** A guardian decides money
leaving (L2 — they own the account and the funds). A guardian does **not** price their kid's
work: a third party setting the rate is a third party whether that party is Fuime or a parent.
So `manage_offers?` is the operator and `offers?` is everyone — visibility without control.

**Un-riggable checkout.** With an `offer_id` the amount comes off the record and any posted
`amount` is ignored entirely — otherwise a stranger buys a $35 lawn mow for $1 by editing a form
field. Offers are scoped to the venture's *published* set, so another venture's id, a draft, an
archived offer and a stale link all refuse rather than falling back to a free amount. Five
examples in `spec/controllers/fuime/offer_checkout_spec.rb` cover exactly those.

**A bug the specs caught: AASM is not whiny by default.** A transition whose save fails
validation **reverts the in-memory state and returns false** rather than raising. The publish
action's unconditional success message would have told a teenager their offer was live while it
sat in draft — and the validation that fires there is the one refusing to publish for a venture
that cannot take payments, i.e. exactly the case they most need told about.

### Hiding what the app already refuses

The venture nav and the home page offered **Transfer money, Deposit a check, Add funds,
Transfers, Check deposits, Donations, Grants, Google Workspace and Account numbers** — most of
which `Fuime::DisabledModules` refuses at the request level. Clicking one answered "That feature
isn't available on Fuime", which reads as broken rather than as absent, and Milestone 5's own
verification step says a click-through must find no dead nav links.

Nav items now carry a `module_prefix:` and `EventsHelper#fuime_module_hidden?` filters them
against **`DisabledModules.blocked_prefixes`** — the same source the request-level block reads,
rather than a second hardcoded list. Two lists that must agree eventually do not; and because
the answer depends on `sponsor_banking?` and `card_issuing_permitted?`, **flipping a flag brings
the nav item back on its own**, which is what Rule 2's "disable, don't delete" is supposed to
feel like. `spec/helpers/events_nav_fuime_spec.rb` asserts both directions and that no
`module_prefix` names a prefix nothing gates.

**Account numbers are the one exception** and could not use a prefix: they are served by
`EventsController`, so a prefix rule would take every venture page down with them. Gated on
`Fuime::Features.sponsor_banking?` directly, which is the honest condition — upstream this is
real because HCB holds funds at a partner bank, and Fuime holds none.

### The dashboard

`events/show` now leads with **What you sell** — the offers, their prices, and whether anything
is live. Drafts appear here and nowhere else: this is the operator's own dashboard, where an
unfinished offer is work outstanding rather than something to hide. The empty state is the most
useful thing the page can say on day one.

---

## 2026-08-16 — The public side: hosted payment links and storefront settings

`fuime/public-side`. Two gaps on the buyer-facing half.

### Payment links — `/pay/:token`

A hosted page for **one offer**: what you're buying, from whom, how much, who takes the card.
The link an operator *sends*, as against the storefront a customer *browses* — a 16-year-old
shipping a site on Replit, posting an Instagram bio or sending a DM wants a URL for the one
thing they sell, not a shop the buyer has to navigate. Same shape as a Stripe Payment Link.

| File | What |
|---|---|
| `db/migrate/20260816140000_*` | `public_token` on `fuime_offers` |
| `app/controllers/fuime/payment_pages_controller.rb` | public, unauthenticated |
| `app/views/layouts/fuime_payment_page.html.erb` | no app chrome — the visitor arrived cold |
| `app/views/fuime/payment_pages/{show,not_found}.html.erb` | |
| `spec/requests/fuime_payment_page_spec.rb` | 12 examples |

**A token, not the id, and the reason is specific to this product.** `/pay/42` is enumerable —
anyone could walk the integers and read the name, description and price of every offer on the
platform. That is free to an attacker and free to prevent anywhere; here it matters more,
because an enumerable list of **minors' businesses with prices attached is a targeting list**,
which is the same instinct behind `Event#selling_blockers` never reaching a public page.

The token is now the *only* public identity: the storefront's Buy buttons and the payment page
both post `offer_token`, and `Fuime::CheckoutsController#find_offer` looks up by it. The primary
key no longer appears in public HTML at all, and a spec asserts it.

**The page shows strictly less than the storefront**, not more. The storefront already reasons
about a minor's name beside a price being a targeting profile; this page shows the business,
the thing and the price, and nothing about the child running it.

**404, never a redirect with a flash.** A redirect saying "that isn't for sale" tells whoever is
probing that the token space is worth probing — and tells a customer that an offer their friend
took down used to exist. Every wrong guess renders the same bytes, asserted directly.

Refuses: drafts, archived offers, offers on a venture that has withdrawn its storefront, and
tokens that never existed. A venture that can no longer sell gets an honest message instead of a
dead button, and deliberately does not say why (the reason names operators and states ages).

### Storefront settings

`storefront_tagline` has been a column since the storefront shipped **with no UI to edit it** —
which is how a field ends up permanently blank in production and nobody notices for months. Now
editable, alongside the logo and the public toggle, from the same screen as the offers: a
founder thinks "my shop", not "my offers" and separately "my storefront settings".

`storefront_params` permits exactly three fields. `Event` is HCB's core model with a very wide
attribute surface including things that decide whether a venture can spend money — a permissive
filter here would be a mass-assignment hole on a page a 16-year-old can reach. **Widen it by
naming a field, never by loosening the filter.**

The toggle's copy says what it actually does: turning the storefront off stops every payment
link working too, because a payment page is a public page. Said up front rather than discovered
by a founder wondering why their Replit button 404s.

---

## 2026-08-16 (later) — Custom payment links, and a correction

`fuime/custom-payment-links`. Supersedes the URL shape shipped hours earlier in `fuime/public-side`.

### The correction

`AddPublicTokenToFuimeOffers` gave every offer a random 12-character token and argued the random
string was the *right* public identity: `/pay/42` is enumerable, and an enumerable catalogue of
minors' businesses with prices attached is a targeting list.

The enumeration half is still true. **The conclusion was too strong** — `/fuime_directory`
already lists ventures publicly, by name. Business names were never secret. What a sequential
integer leaks is the *complete catalogue and its growth rate*; a name-shaped URL leaks neither,
because you cannot walk `sunset-lawn-care` to find the next business.

So the token was solving a real problem with the wrong tool, and the operator paid for it:
`fuime.com/pay/x7Kp2mQb9rTs` is not a link a 16-year-old puts in an Instagram bio, and "send it
and get paid" is the entire product.

### The shape now

```
/pay/sunset-lawn-care/mow        the link they choose, share and print
/pay/sunset-lawn-care/x7Kp2…     the same page, by permalink
```

**Direct, never a browse step.** There is deliberately no `/pay/:event_slug` index — a payment
link lands the buyer on the thing they are paying for, and a link that makes a customer choose
loses the sale the operator already earned. Browsing is what the storefront is for.

**Two segments**, so the offer identifier is namespaced by the venture: two businesses may both
sell `mow` without one finding out the other got there first, and a slug or token from another
business resolves to nothing rather than quietly charging for somebody else's work.

**Both identifiers survive, and that is the point.** A slug is renameable; a link already sent is
not. When an operator tidies "mow" to "lawn-mowing", every flyer, bio and Replit button carrying
the old slug would break — the token is what stays valid forever, so the offer keeps one
identifier its own owner's edit cannot take away. `Fuime::Offer.find_public` resolves either.
Said in the UI too, because *"will this break the link I already sent?"* is the question that
stops a teenager from ever changing it.

### Details

- Slugs derive from the name on create (`front-and-back-lawn-mow`), dedupe **within the venture**
  (`mow-2`), and fall back to the token when a name parameterizes to nothing — so an offer named
  in a non-Latin script still has a working link.
- Typed input is tidied rather than refused: `"  Lawn Mow  "` → `lawn-mow`, `lawn__mow--now` →
  `lawn-mow-now`. Reserved words (`pay`, `checkout`, `admin`, `fuime`, …) are refused.
- Stripe now returns the buyer to **the payment page**, not the storefront. Bouncing somebody who
  followed a direct link into a shop they never asked to see is the browse step the link exists
  to avoid — and hands them a storefront when what they wanted was a receipt.

`spec/models/fuime/offer_slug_spec.rb` (12 examples) and the payment-page request spec cover the
rename-survives-the-link guarantee, the per-venture namespacing, and the fallbacks.

---

## 2026-08-16 (later still) — Plaid Link: the payout destination gets a way to be set

`fuime/vetting-from-application`. Completes `Fuime::PayoutMethod`, which shipped hours earlier
as a model with no way to create a row.

### What is new

| Change | Why | Files |
|--------|-----|-------|
| `Fuime::PlaidLinkService` | link token → exchange → verified destination | `app/services/fuime/plaid_link_service.rb` |
| `Fuime::PayoutMethodsController` + view | the operator page | `app/controllers/fuime/payout_methods_controller.rb`, `app/views/fuime/payout_methods/show.html.erb` |
| `plaid_link_controller.js` | opens Plaid Link, posts what it returns | `app/javascript/controllers/plaid_link_controller.js` |
| `provider_account_id`, `provider_access_token_ciphertext` | Plaid addresses an account with a PAIR | `db/migrate/20260816230000_add_plaid_item_to_fuime_payout_methods.rb` |
| `EventPolicy#payout_method?` / `#connect_payout_method?` | team reads, responsible adult acts | `app/policies/event_policy.rb` |
| "Payout account" nav item, MoR-gated | the complement of "Payments" | `app/helpers/events_helper.rb` |
| `PLAID_CLIENT_ID` / `PLAID_SECRET` / `PLAID_ENV` | flat names, sandbox default | `.env.development.example` |

Upstream's `PlaidService` and `BankAccountsController` are untouched. They serve HCB's bank
feeds, which Fuime does not have (`Admin::Nav` already marks them FUIME-DISABLED), and their
`env` is hardcoded `"production"` — reusing that would have made Fuime's sandbox default a lie.

### 🔑 This is the first Fuime integration exercised end to end against its provider

Every previous session's handoff has carried some version of "nothing has run against Stripe".
This one has run against Plaid: link token, public token exchange, `/accounts/get`,
`/identity/get`, persistence, encryption-at-rest and the replace-the-old-destination path, all
against Plaid's real sandbox, through `Fuime::PlaidLinkService` itself rather than raw HTTP.

Two guards fired on real data rather than on a stub, which is worth recording because both were
written speculatively:

- an account id from a **different Item** was refused — the sandbox mints fresh account ids per
  Item, so the cross-Item case happened by accident and the check caught it;
- an Item with both checking and savings, and no account named, was **refused rather than
  guessed at**.

What was NOT exercised live is `ensure_payable!` rejecting a credit card: the card's id came from
another Item, so the not-on-this-item guard fired first. It is covered by a unit example.

### The design decisions worth carrying

**Plaid verifies; it never moves money.** Unchanged from §4.3 and the reason `provider` is a
column. This work buys a *verified destination*, not a payment — the originator (Stripe, Slash or
Mercury) is still undecided, and `Fuime::PayoutBatchService#mark_paid!` is still a human assertion.

**`/auth/get` is not called and must not be.** That endpoint returns the account and routing
numbers. The `auth` product is requested at Link time so the Item is CAPABLE of being handed to
an originator later; capability at Plaid is not possession at Fuime. A spec stubs `auth_get` to
raise, so a future refactor that reaches for it fails the suite rather than quietly starting to
hold credentials.

**`provider_reference` now holds the Plaid `item_id`**, not the access token. The token is a
secret — with `auth` on the Item it can be exchanged for the digits — so it lives in a Lockbox
`_ciphertext` column, the same treatment upstream gives `BankAccount#plaid_access_token`. A spec
reads the raw column and fails if the plaintext appears there.

**Sandbox is the default and a typo cannot promote it.** `PLAID_ENV` is compared to the exact
string `"production"`; anything else, including `"prod"`, is sandbox. Plaid production connects
REAL bank accounts, and Fuime cannot pay one yet — collecting live banking connections for money
that cannot move is the L8 failure with a family's bank at the end of it. The page carries a
standing "this is a test connection" callout while sandbox is on, in the same posture as the
Stripe test-mode banners from Phase 1.

**The adult connects, the teen reads.** `connect_payout_method?` mirrors `setup_payments?`
(guardian on a family venture, manager on a school one). Not a courtesy: a minor generally cannot
open a bank account, and a teen who could repoint the destination could route their own earnings
past the approval that makes the ownership structure real (L2). The teen still gets the page,
because under MoR a venture with no verified destination is skipped from every payout run and
that is something they need to be able to see.

**Verification is the bank login.** Link's instant-auth flow means the operator proved control by
logging in, so the row is `verified` when `connect!` returns. Micro-deposit flows are deliberately
NOT enabled — they resolve days later through a webhook and Fuime has no Plaid webhook receiver,
so offering that path would strand people in `pending` forever.

**The page is reachable regardless of the flag; the nav item is not.** `FEATURE_MERCHANT_OF_RECORD`
cannot be turned on in production until counsel answers §7 Q1/Q2/Q4, and a flow nobody can run
even once is how this repository has twice shipped an integration that had never touched the
service it integrates with. Under Connect the page says plainly that nothing will be sent to the
destination yet, rather than implying it is live.

### Traps found

- **The plaid gem keeps nested request attributes as bare Hashes.** `LinkTokenCreateRequest.new(user: {…})`
  works and serializes, but `request.user.client_user_id` raises — so a misspelled key would sail
  through to Plaid as an ignored filter, and the first sign of it would be an operator connecting
  a credit card the UI was supposed to hide. Use the typed classes
  (`Plaid::LinkTokenCreateRequestUser`, `Plaid::LinkTokenAccountFilters`, `Plaid::DepositoryFilter`).
- **`/item/create_public_token` is discontinued** as of API version 2020-09-14, so a sandbox Item
  cannot be re-tokenised. To drive the whole flow headlessly, use a sandbox **custom user**
  (`override_username: "user_custom"`, the config JSON as `override_password`) with exactly one
  checking account.

### One correction to the commit before this one

`20fee1cd5` broke two request specs and reported green, because it verified only the suites it
edited. `Fuime::PayableAssessment`'s new "no payout destination" skip is correct and stays; what
was wrong is that `fuime_full_business_flow_spec` and `fuime_payout_batches_admin_spec` generate
a run for a venture that has none, so the batch came out empty and their ledger assertions
measured nothing. Both now create a `:verified` destination in setup — which is what a real
merchant-of-record venture has, and in the walkthrough spec it is a step of the journey rather
than a fixture. Confirmed by bisect, not assumed: disabling the gate alone made both files pass.

### One spec-infrastructure change, and it is not optional

`spec/support/structural_flags.rb` clears every `Fuime::Features` flag per example unless the
owning tag is present. Without it, `FEATURE_MERCHANT_OF_RECORD` in `.env.development` reaches the
test container through docker-compose's `env_file` and runs the entire suite in the umbrella
model as a **green** run — with `:merchant_of_record` reduced to a no-op that still passes.

It must be `before(:each)`. dotenv 3.1.7 loads `dotenv/autorestore`, which snapshots ENV once and
restores it after every example, so a `before(:suite)` deletion survives exactly one example.

---

## 2026-08-16 (later still) — Selling stops asking for a parent; the parent is asked at payout. Plus a venture API.

Driven by a real deadline: ~50 teenagers onboarding at a Founders Weekend, going from signup to
a first sale in one sitting. Two things had to change and one had to be built.

### 1. The bug that made merchant-of-record unable to sell at all

`Event#accepts_payments?` opened with `return false unless payment_account&.ready_for_payments?`.
Under MoR there is no per-venture merchant account by design — the charge is created on Fuime's
own Stripe account with no `stripe_account:` — and `20fee1cd5` correctly hid the Connect
onboarding screen. So `payment_account` was nil for every MoR venture, permanently, and this
returned false forever.

The effect was total and silent: `Fuime::Offer#only_a_selling_venture_may_publish` refused every
publish, `Fuime::CheckoutsController` refused every checkout, the storefront and payment page
rendered "not accepting payments", and the directory filtered the venture out — while
`Fuime::PaymentLinkService#create_mor_checkout_session` underneath would have succeeded.
**Verified against Stripe test mode:** a venture with zero selling blockers got a real Checkout
Session from the service and `false` from the method. Now gated on the flag; `selling_blockers`
is unchanged and still decides everything else.

### 2. The guardian moved from the sell gate to the pay gate

Previously a minor needed an active guardianship before they could operate a venture, publish an
offer, or have their application activated. Under MoR that is the wrong seam. A teenager selling
holds no account, signs nothing and incurs no obligation — the buyer's counterparty is Fuime LLC
and the operator holds a claim on Fuime. Demanding a parent first is paperwork for a business
that has earned nothing, and it is the biggest drop-off in the funnel. Same reasoning that
already governs the payout destination (`CreateFuimePayoutMethods`): ask for the adult when the
adult is needed.

Removed from: `Fuime::OperatorEligibility#operator_blockers`, `Event::Application#activate_event!`,
`User#permitted_to_operate_business?` (which `EventPolicy#member?`/`#manager?` and the app-wide
`enforce_guardianship_requirement` filter both resolve through).

Added to: `Fuime::PayableAssessment#compute_structural_skip_reason` (the batch path, where no
policy is consulted) and `EventPolicy#request_payout?` (the request path). All MoR-only —
**under Connect every gate is untouched**, because there the guardian owns the Stripe account and
a venture without one has an owner who genuinely cannot act.

`#request_payout?` is the non-obvious half and is not redundant. Without it a parentless operator
could file a request, `#decide_payout?` requires a guardian so nobody but a Fuime admin could
ever action it, and `one_pending_request_per_venture` would then refuse them a second request
forever — one click, permanently wedged, money on the far side. Exactly the trap the school
carve-out in `#decide_payout?` was written for.

**What this costs, on the record:** during the selling window there is no adult obligor behind
the operator, so a chargeback lands on Fuime with nobody to countersign the debt
(MOR_MIGRATION_PLAN §7 Q3, unresolved). Bounded by the hold and reserve, and by money being
unable to leave before a guardian arrives — but real.

`spec/models/fuime/selling_without_a_guardian_spec.rb` asserts both directions end to end. It
exists because the change spans five objects and each object's own spec proves only its own half:
the property that matters — no path reaches money without an adult — is exactly the kind that
stays green while the fifth object quietly loses its check.

### 3. The operator age floor became a dial

`MINIMUM_OPERATOR_AGE = 16` → `FUIME_MINIMUM_OPERATOR_AGE`, default 16. The 16–17 bracket is the
product brief's launch shape (§8.1) on an accepted-risk question, and the brief itself widens to
14 in its own Phase 2 — a business decision, so it should not need a code change. Deploy-time env
rather than Flipper, per `Fuime::Features`' reasoning: lowering it widens Fuime's exposure and
should cost a deploy and a diff.

**13 is a hard floor that no configured value can cross** — under-13 is COPPA (L6), not a
business decision. Lower values clamp up; unparseable values fall back to the default, never to
"no floor"; raising is honoured as-is.

### 4. New: a per-venture API, so a teenager's own software can sell

`Fuime::ApiKey` (`fuime_sk_…`, Lockbox ciphertext + blind index, plaintext returned exactly once
and never stored) and `/api/fuime/v1` — `me`, and `payment_links` index/create/destroy. The
operator mints keys at `/:event_slug/developer`.

Not `ApiToken`: that is Doorkeeper OAuth over a *user's whole account* and needs a registered
OAuth application. This belongs to an **Event**, so a key pasted into a chatbot or an agent
framework has a blast radius of one business's ability to *ask* for money — it cannot move money
out, read the ledger, or reach another venture. **No route in this API carries an event id or
slug**, so there is no request a caller can even express against another business.

A pay link is an **unlisted published `Fuime::Offer`** (`listed` and `created_via` added by
`AddListingToFuimeOffers`) rather than a second model. `published` now means "payable",
`listed` means "in the shop window", and a private quote agreed with one customer is the former
without the latter. A parallel model would have had to restate the price constraint, the
`[fuime_…]` ledger-key refusal, `only_a_selling_venture_may_publish`, token/slug resolution and
the sanitized `payment_description` — every one a control, and a second place for them to drift.

Amounts are refused rather than coerced: the caller is frequently a language model choosing a
number, and `to_i` would read "forty five" as 0 and a misplaced decimal would ask a teenager's
customer for $450,000. Over-maximum is refused rather than clamped — silently charging $10,000
when the caller said $450,000 is its own bug. Eligibility is re-asked per request, so a venture
suspended an hour ago stops issuing payable links through a key nobody revoked.

**Exercised end to end against Stripe test mode:** `POST /api/fuime/v1/payment_links` → the
returned `url` renders the hosted payment page at the right price → Pay produces a real
`cs_test_…` Checkout Session. 25 request specs.

### Verification

955 examples green across `spec/models/fuime`, `spec/services/fuime`, `spec/controllers/fuime`,
`spec/requests` and the vetting/school specs before items 3 and 4 landed; the new and changed
files green after. **Not yet run: the full repository suite.**

### 5. A Stripe webhook has now run — the claim every doc has carried since Phase 0 is retired

**For the merchant-of-record money-in path only, and it took no `stripe login`.** A real test-mode
PaymentIntent was confirmed on Fuime's platform account with `pm_card_visa`, the resulting
`payment_intent.succeeded` event was pulled from **Stripe's own Events API**, and that payload was
delivered to `/fuime/webhooks/stripe` with a correctly computed `Stripe-Signature`. It reached the
ledger: **+$45.00 payment line, −$2.25 fee line, one row after a replay.**

The payload is now `spec/fixtures/fuime/payment_intent_succeeded.json` (only `client_secret`
redacted), and `spec/requests/fuime_stripe_webhook_endpoint_spec.rb` drives it through the real
HTTP boundary. **That boundary was the actual gap.** The handler had a spec; signature
verification did not, and in production `FUIME_STRIPE_WEBHOOK_SECRET` is set so every delivery
takes `Stripe::Webhook.construct_event`. If that branch were wrong, every webhook would 400, no
sale would reach a ledger, and nothing on the app side would show it — the storefront works, the
checkout works, Stripe shows the payment, the teenager's ledger stays empty.

Now proven refused: a forged signature, a missing header, a signature made with a different
secret, **a body altered after signing** (the amount lives in the body), a timestamp outside
Stripe's tolerance, and — the one that must never degrade — **no secret configured returns 503
rather than accepting unsigned events**.

**Two corrections found while doing this, both worth carrying.** (1) `FUIME_STRIPE_WEBHOOK_SECRET`
is **empty in `.env.development`**, so locally the endpoint takes the deliberate unsigned path for
`stripe listen` — which means any local "webhook works" result proves nothing about production
until that value is set. It briefly looked like a signature-verification bypass; it is not.
(2) `Fuime::WebhooksController`'s `rescue JSON::ParserError` is **unreachable** for
`Content-Type: application/json`, because Rack parses the body first. Not wrong, just dead — worth
knowing before somebody debugs a malformed-payload report by adding logging to a branch that
never runs.

### Still not done

**The Connect webhook endpoint remains unexercised**, as does the ledger path behind it
(`Fuime::ConnectPaymentRecorder`). Under merchant-of-record that is not the money-in path, so it
is not on the Founders Weekend critical path — but "no webhook has ever run" is now false only for
the platform endpoint, and the distinction matters.

**Registering the endpoint in Stripe is still config, not code.** The dashboard must point
`payment_intent.succeeded`, `charge.refunded` and `charge.dispute.created` at
`https://app.fuime.com/fuime/webhooks/stripe`. Nothing above checks that it does.

**MoR going live still needs `FUIME_MOR_COUNSEL_MEMO`.** The boot guard is deliberate and was not
touched. Nothing above makes MoR lawful; it makes MoR *work* once somebody has answered that.

---

## 2026-08-16 (evening, second entry) — Cohorts: one person vouches for a group, in advance.

Founders Weekend needs ~50 teenagers to go from signup to a first sale in one sitting. Three human
gates stood between them and that — an admin approves the application, an admin activates it into
a venture, an admin records a vetting decision. **150 clicks while an event is running.**

### The design decision, because it is the whole thing

That is not a control. It is a queue somebody clears without reading, which is **strictly worse
than no control**: it produces a signed record of a judgement nobody made, and
`Event#record_vetting_decision!` exists precisely to make that record trustworthy.

So the decision was moved rather than removed. `Fuime::Cohort` is one person deciding, once, ahead
of time, with more information than the queue would ever have given them: *"I am running this
event, I know who is coming, and I vouch for anyone holding my code."* `rationale` is **NOT NULL**
because that person has to write down why they are entitled to make it, and that sentence is
copied verbatim into every vetting note the cohort produces, next to their name.

`Fuime::Cohort#vetting_note` states **what happened and nothing else** — a bulk admission, by a
named person, on a stated basis. It deliberately does not say the venture looks legitimate, is low
risk, or was reviewed, because none of that happened. A spec asserts those words never appear.

### What a code deliberately cannot do

- **It cannot exempt anybody from the rules.** Vetting is one input to
  `Fuime::OperatorEligibility`, not the whole of it. An admitted 14-year-old is vetting-approved
  and still cannot sell; an admitted crafts venture is vetting-approved and still cannot sell.
  Both are asserted.
- **It cannot stand in for a parent.** The guardian gate is at payout
  (`Fuime::PayableAssessment`), and an admitted venture with no guardian is still refused there.
  Asserted, because "one person vouched for a group" quietly becoming "money moves to minors
  nobody is responsible for" is the failure worth writing a spec against.
- **It cannot outlive its event or its headcount.** `expires_at` and `max_members` are NOT NULL
  with no default that could read as unlimited — a code with neither is a permanent standing
  bypass for whoever pastes it into a Discord. The cap is enforced **under a row lock**, because
  fifty founders submitting in the same few minutes is the ordinary case here, not a
  pathological one.
- **It cannot sign somebody else's name.** `created_by` is not in `cohort_params`; it comes from
  `current_user`. Likewise `fuime_cohort_id` is **not** permitted on the application —
  a founder types a code and `Fuime::Cohort.for_code` resolves it, so nobody can admit themselves
  to an event by putting an id in a form field.

### Where the code is entered, and why not the URL

On the review page, immediately before submitting — not carried from the URL that brought them in.
A code arrives on a slide or a wristband, and the URL route through sign-in loses the parameter,
which would drop somebody into the ordinary queue with nothing on screen explaining why their
friend got in and they did not. An unrecognised code does **not** block saving: the applicant can
always submit without one, and refusing to save a whole application over a typo is a wall in front
of the thing they came to do.

### Admission is best-effort by design

`Fuime::CohortAdmission` runs from `mark_submitted`'s `after` block and rescues everything. A
founder who has just pressed Submit must never see an exception because an automatic convenience
failed — their application IS submitted, and the gates it did not pass are exactly the ones a
human was doing by hand a week ago. Failures are reported, not swallowed.

### The roster board — `/admin/cohorts/:id`

The screen to watch during an event, and it answers a question neither existing admin queue does.
`admin/applications` asks whether a venture should exist and `admin/operator_vetting` whether it
may sell, both one row at a time. **Nobody works a queue during an event** — they walk the room
looking for the four people who cannot get past something.

`Fuime::FounderProgress` is an object rather than view conditionals because two of its properties
are decisions worth testing: it names **one next action** rather than a state ("Publish something
to sell" beats "not eligible", which just sends somebody to ask a question), and it checks things
in the order a person would fix them. It reports and never decides — every answer is read from
`Event#accepts_payments?`, `Event#selling_blockers`, `User#has_active_guardian?`, so the board can
never confidently tell a teenager they can sell when the real gate disagrees.

Parents are counted **apart from the funnel**, deliberately: under MoR a missing guardian does not
block selling, it blocks being paid. Folding it in would have organisers chasing parents on the
day instead of chasing first sales.

### Verification

**Exercised end to end in the dev app, not only in specs:** a real application carrying code
`FW2026` was submitted and came out the far side as an activated, vetting-approved venture with
`accepts_payments? == true`, no selling blockers, an honest attributed note, and the roster reading
"Publish something to sell — nothing is listed yet."

1327 examples green. New: `cohort_admission_spec` (17), `founder_progress_spec` (11),
`fuime_cohorts_admin_spec` (13).

**One thing the specs caught that is worth carrying:** an application that never picked a business
type produces a venture with a blank `business_category`, which fails
`Fuime::OperatorEligibility` closed and blocks selling **before any other check runs**. A cohort
admits such a founder perfectly happily and they still cannot sell. The business-type step is not
optional in practice, and the roster's next-action column is what surfaces it.

---

## 2026-08-18 — `business_category` was required by nothing and writable nowhere

**What:** `business_category` joins `Event::Application#required_submission_fields` (with the
label "What kind of business this is"), and a new admin action
`POST /admin/operator_vetting/:id/category` sets it on an already-activated venture from the
vetting queue.

**Why:** the previous entry closed with the observation that a blank `business_category` blocks
selling before any other check. Checking how a founder recovers from that turned up the real
defect: they cannot, and neither can an admin.

`Fuime::OperatorEligibility#category_blocker` fails closed on blank — correct, and unchanged
here, because treating "not answered" as "allowed" would exempt every venture created before the
control existed. The hole was on both sides of it:

- **Nothing required the field.** `allow_blank: true` on both `Event::Application` and `Event`,
  absent from `required_submission_fields`, and only ever derived from `service_type`. A blank
  category submitted, approved and activated in silence.
- **Nothing could write it.** Outside `activate_event!`, `business_category` appears in no form,
  no strong-params list and no admin screen. A grep of every controller and view finds only
  reads — the directory, the storefront header, the vetting queue.

So the failure mode was a founder who did everything right reaching "Choose what this venture
sells before accepting payments" with nowhere to choose it. Found three days before Founders
Weekend rather than during it.

**The admin control is deliberately not operator-facing.** The category is what Fuime vets
against and, under merchant-of-record, what Fuime legally sells as. Letting an operator re-answer
it after approval would let a venture vetted as a service business become something else without
a human re-reading it. An unrecognised value is refused rather than stored: a junk category that
looks set is worse than one honestly missing, because the blocker stops naming it.

**Files:** `app/models/event/application.rb`, `app/controllers/admin_controller.rb`,
`app/views/admin/operator_vetting.html.erb`, `config/routes.rb`,
`spec/requests/fuime_business_category_spec.rb` (new).

### Verification

7 examples green, covering both halves — including that an invalid category, a blank one and a
non-admin are each refused. The admin half is tagged `:merchant_of_record`; `category_blocker` is
an `umbrella_scope_blocker`, so untagged the blocker never fires and the spec would assert
nothing.

Full repo suite before this change: **3357 examples, 8 failures, 17 pending** — all 8 the
documented baseline. Re-run after it, because a change to a *gate* has a blast radius wider than
the files it edits (the lesson `20fee1cd5` taught by silently reddening two request specs).
## 2026-08-19 — Defensive hardening: production logs, Twilio webhook, CI secrets

Three confirmed issues, no other review findings.

| Change | Why | Files |
|--------|-----|-------|
| Production `log_level` default `debug` → `info` | Debug request logs include PII; still overridable via `RAILS_LOG_LEVEL`. Lograge unchanged. | `config/environments/production.rb` |
| Twilio webhook signature check + fail-closed missing token | Middleware only mounted when `TWILIO__AUTH_TOKEN` is present (nil token makes `RequestValidator` raise). Controller re-checks `X-Twilio-Signature` and 403s before enqueue if the token is missing outside development. CSRF skip stays because signature verification is in place. | `config/initializers/twilio.rb`, `app/controllers/twilio_controller.rb` |
| Twilio media fetch host allowlist | `MediaUrlN` was opened with OpenURI after an HTTP(S) scheme check; OpenURI follows redirects to any host. Fetch only HTTPS Twilio media hosts; follow one redirect, and only to Twilio or a signed S3 URL (Twilio's documented 307). Credentials stay on the Twilio request. | `app/jobs/twilio/process_webhook_job.rb` |
| CI no longer dumps `${{ secrets }}` or `eval`s a constructed rspec command | The suite already runs with test defaults (see `spec/rails_helper.rb`, lockbox test key, other CI jobs). Spec paths are passed as data via `"${specs[@]}"`. `permissions.contents: read` unchanged. | `.github/workflows/ci.yml` |

Specs: `spec/requests/twilio_webhook_spec.rb` (unsigned / bad signature / missing token fail closed), `spec/jobs/twilio/process_webhook_job_spec.rb` (untrusted host and untrusted redirect are not fetched).

---

## 2026-08-19 (later) — Make the suite pass without a secrets dump

The 16 RSpec examples that were already red on `main` are product/spec drift, not CI flake.

| Change | Why | Files |
|--------|-----|-------|
| WebAuthn `TEST_URL_HOST` fallback `localhost:3000` | Same default as `config/environments/test.rb`. Unset host → empty origins → `FakeClient` URI error. | `config/initializers/webauthn.rb` |
| Teen guardian overview asserts name | View renders `name.presence \|\| email`. | `spec/controllers/guardianships_controller_index_spec.rb` |
| livemode from `StripeService.mode` | v1 Account has no livemode field. | `spec/models/stripe_connected_account_spec.rb` |
| Platform key stubbed in test | Suite must not need `STRIPE__TEST__SECRET_KEY`. | `spec/services/fuime/requirement_collection_service_spec.rb` |
| Fallback plan is Free; lineup includes Free + School | Matches `Event#fallback_plan_class` and `selectable?`. | `spec/models/event_spec.rb`, `spec/models/event/plan_spec.rb` |

---

## 2026-08-20 — the operator affirms the sale terms, and `/documents` stops 500ing

**What (1):** `Event#sale_terms_acknowledged?`, `Event::SALE_TERMS_VERSION`, three columns on
`events` recording who acknowledged / when / which version, a checkbox in
`fuime/_operator_sale_terms`, a gate in `Fuime::OffersController#publish`, and the same gate in
`Fuime::Api::V1::PaymentLinksController#create`.

**Why:** under merchant-of-record Fuime is the legal seller and the teen is a vendor — and the
operator had agreed to nothing. No DocuSeal template is configured, so
`Event::Plan#contract_available?` is false and `Event::Application#send_contract` returns nil;
the application flow has no terms checkbox. A cohort-admitted 13-year-old could publish, sell as
Fuime's vendor, and never have affirmed a word of it. That is `MOR_RISK_ACCEPTANCE.md` §2 Q2 in
concrete form, and it collides with L2, where a teen-only clickwrap is voidable anyway.

**It is not a contract and the copy does not claim to be.** It records that a named person saw a
named version and said so. Where no vendor agreement exists, that record is the difference
between "we published a page" and "they acknowledged, and here is when".

**Two decisions worth carrying:**

- **The API needed its own check.** `Fuime::Offer.for_amount!` calls `publish!` itself, so
  `/api/fuime/v1/payment_links` never reached the controller gate — an API key could have minted
  a live payable link for a venture that affirmed nothing. Found by the suite, not by reading:
  nine failures in `fuime_payment_links_api_spec` pointed at it.
- **NOT enforced on the model's `publish` transition, deliberately.** That is the narrowest place
  and the better long-term home, and it would refuse for every fixture in the suite that
  publishes without acknowledging — too wide a change the week of a launch. Both HTTP paths are
  covered; the model-level version is the follow-up, recorded in the controller comment.

`SALE_TERMS_VERSION` is dated rather than numbered, and a bump re-asks every venture — so it is
for substance (who the seller is, who bears refunds and chargebacks, the window, the
"you set your own price" fact), never for rewording.

**What (2), unrelated and live:** `app/views/documents/_preview.html.erb` called
`document.file.filename.extension` unconditionally. `filename` is nil when no blob is attached,
so one unattached `Document` row raised `undefined method 'extension' for nil` and took the whole
`/documents` index down with a 500 for every document on it. Observed in production at
2026-08-19 22:07:57 UTC. Guarded on `file.attached?`; the placeholder image is still correct
without the extension label, so the label is what gives way.

**Files:** `app/models/event.rb`, `app/controllers/fuime/offers_controller.rb`,
`app/controllers/fuime/api/v1/payment_links_controller.rb`,
`app/views/fuime/_operator_sale_terms.html.erb`, `app/views/documents/_preview.html.erb`,
`config/routes.rb`, `db/migrate/20260819230000_add_sale_terms_acknowledgement_to_events.rb`,
`spec/requests/fuime_seller_of_record_spec.rb`, `spec/requests/fuime_payment_links_api_spec.rb`.

### Verification

Full suite 3389 examples / 13 failures, decomposed in `known-failures.md` — 4 environmental, 9
from the API spec before the fix in the same commit. Both affected files 40/40 green afterwards.
No other spec is touched by the gate.

**Migration needed two corrections strong_migrations forced:** the reference and the foreign key
must be separate statements, and `disable_ddl_transaction!` is required for the concurrent index.
Same shape as `CreateFuimeCohorts`. Deployed to production as `c97827653`; the migration ran in
0.05s.

---

## Home-screen refresh (2026-08-19)

Both dashboards a founder actually lands on, cut down to what Fuime has. No behaviour
changed at the server; every destination that existed still exists.

**Global dashboard (`static_pages/index.html.erb`, 234 → ~205 lines).** Eight
independently-headed sections rendered in upstream's accretion order, so a teenager with one
business scrolled past five empty regions. They collapse into one "Needs you" strip above the
businesses grid. The two card-grant sections are now gated on
`fuime_module_hidden?("card_grants")` — the same prefix `Fuime::DisabledModules` refuses at the
request layer — rather than rendering UI for a module that is permanently off (Rule 2, disable
don't delete). Flavor text kept but demoted from a loud pill to a muted line.

**Admin console (`static_pages/admin_tools.html.erb`, 140 → 61 lines).** Was five headings and
~30 equally-weighted cards plus an Alpine `$persist` "pin a card" feature that existed only
because the wall was too big to scan. Now: queues with work outstanding surface as "Needs you";
everything else sits behind one disclosure, grouped. The two lists moved out of the template into
`StaticPagesHelper#admin_queues` / `#admin_directories`. The pin feature went with the wall it
was working around, and `card_to` lost the Alpine attributes that served it.

**Business tiles (`events/_event_card.html.erb`).** The second stat was
`stripe_cards.active.on_main_ledger.count`, and card issuing is behind a default-off flag — so
every tile on every dashboard read "0 cards". While `Fuime::Features.card_issuing_permitted?` is
false it counts published `Fuime::Offer`s instead; the card count returns with the feature.

**Business home (`events/show.html.erb`).** Four charts and a heatmap rendered
unconditionally, each with its own "It's quiet here..." empty state — five identical panels on a
new business's first day, which reads as five broken widgets. Gated on `@has_ledger_history`
(two EXISTS queries in `EventsController#show`); the charts themselves stay lazy.

**Two real bugs found while in here:**

- `$` + `render_money_amount` rendered a negative receivable as `$-93.00` on the business home.
  `render_money` puts the sign in front of the unit. Same fix in
  `balance_graph_controller.js#renderBalance`, which had the same string-concatenation shape.
- `balance_graph_controller.js` overwrote the server-rendered "Owed to you" label with
  **"Account balance"** on every sparkline hover and hover-out. `Fuime::PayablesLedger` exists
  precisely so operator-facing surfaces never say that (L5 forbidden vocabulary; the class
  comment states the rule and a spec enforces it for views). The controller was outside the
  spec's reach. Both strings now say "Owed to you".

### Verification

`erb_lint` and `rubocop` clean on all touched files. `spec/views/fuime/payables_copy_spec.rb`
and `spec/requests/fuime_waitlist_admin_spec.rb` (the only specs referencing the changed
helpers/copy) 34/34 green. Rendered all four states in a browser against the dev database:
admin dashboard, plain-user empty state, a business with ledger history (Insights shown), and a
business without (Insights correctly absent).

---

## `fuime:reset` — clearing the inherited HCB data (2026-08-19)

`lib/tasks/fuime_reset.rake`. `fuime:reset_preview` reports; `fuime:reset[email]` acts and
refuses to run without `FUIME_RESET_CONFIRM=yes-wipe-this-database`.

**Kept:** users, sessions, logins, guardianships, legal entities and their KYC, Flipper flags,
PaperTrail versions, Ahoy analytics. People keep their accounts and their verification.

**The twelve organisations that cannot be deleted.** `EventMappingEngine::EventIds` names them by
hardcoded integer id — INCOMING_FEES routes every fee, NOEVENT catches unmapped money. Deleting
the rows means rewriting the ledger engine's constants, which Rule 3 forbids. They keep their
ids, take Fuime names, and are hidden.

**Three things the implementation had to learn the hard way, all now encoded:**

- *The ledger tables cannot be deleted in any order.* `fees` → `canonical_event_mappings` →
  `canonical_transactions` and back again. One `TRUNCATE` naming all of them together does it,
  deliberately **without** `CASCADE` so a table outside the list gets named in an error rather
  than quietly emptied. Its referential closure pulls in five more tables than the obvious list
  — including `ledgers`, so primary ledgers are rebuilt afterwards (`Event` has
  `after_create :create_ledger`; an org without one is broken).
- *The list of tables referencing `events` must not be written by hand.* There are 57 across 59
  columns, and three attempts each shipped missing one — `announcements`,
  `guardian_verifications`, `payout_requests` — surfacing only as a mid-run foreign-key
  violation. It is derived from `information_schema` now.
- *Deletion order within those is also unsolvable by sorting.* `fuime_offers` → `fuime_api_keys`,
  `checks` → `lob_addresses`. `delete_until_settled` retries each statement in its own savepoint
  until a pass makes no progress, which is a real cycle and says so.

Everything runs in one transaction, so a violation rolls back rather than half-erasing a ledger.

### Applied

- **Local `bank_development`:** 18 organisations and 13 ledger tables cleared.
- **Production `fuime_production`:** 5 organisations (Sunset Cookies, Fuime, Maya's Cookies,
  Alpha School Santa Barbara, Angus's Money — all internal test data, no third party's org), 22
  ledger tables, 3 unattached applications, 1 abandoned incomplete subscription. Nothing real had
  ever reached the canonical ledger: the four rows were HCB seed fixtures ("George Clooney
  Speaking Fee", "Cruise Ship Rental") and the twelve pending rows were internal transfers.
  17 users, 3 guardianships and 23 legal entities untouched.

Both databases were dumped first, to `~/fuime-db-backups/`. The production dump needed a
Postgres 18 client (`docker run --rm postgres:18 pg_dump`); the host client is 14. Reaching the
database at all needed a temporary entry in Render's IP allow list for `fuime-postgres`, **added
and removed again** — if `render psql` reports "IP address not in allow list", that is the
expected resting state, not a fault.

---

## User nav: Cards and Receipts were dead in production (2026-08-19)

`UsersHelper#users_nav`. Both are card features, and `card_issuing_permitted?` is
`!StripeService.live?` unless a sponsor bank exists — production runs `STRIPE_MODE=live`, so
card issuing is off there and both entries pointed at nothing a teen could use.

Cards was added unconditionally. Receipts reads like a general document inbox and is not:
`MyController#inbox` builds itself from `transactions_missing_receipt` and
`card_locking_overdue_charges`, then groups the results by `hcb.card` — with no cards it is
permanently empty. Both are now inside a `Fuime::Features.card_issuing_permitted?` guard, the
same predicate `StripeCard#balance_available` and `DisabledModules` use, so they return with the
feature (Rule 2).

Reimbursements stays unconditional. It is deliberately absent from every disabled list — a teen
reimbursing themselves for a business expense is a live flow and the money moves inside Fuime.

Verified both branches: permitted -> `Home, Cards, Receipts, Reimbursements`;
blocked -> `Home, Reimbursements`.

**Not addressed, same class of bug:** the two org-level "Cards" entries in
`EventsHelper::NAV_ITEMS` carry no `module_prefix`, so `fuime_module_hidden?` never filters them.
They rely on `available_proc` instead — `event.payment_account&.cards_profile?` for the Fuime one
and `EventPolicy#card_overview?` (`plan.cards_enabled?`) for the upstream one. Neither consults
`card_issuing_permitted?`. Whether they actually surface in production depends on plan features
and the connected account's profile, which was not checked.

---

## 2026-08-20 — Retiring the Connect screens properly: hiding a nav item is not retiring a page.

Reported from the live app: a merchant-of-record venture (Fuime HQ) was showing the Connect
onboarding screen, reading *"Before Fuime HQ can accept money, a parent or guardian needs to set
up a payment account; money settles to their bank, not to Fuime."* Under MoR **every clause of
that is false** — there is no account to open, the money settles to Fuime as the seller, and no
parent can do anything about it.

`20fee1cd5` hid the "Payments" nav item under MoR. That was right and it was half the job. Three
places still read `Event#payment_account` — the Connect account, which under MoR is **nil forever
by design** — to decide what to say:

1. **`Fuime::PaymentSetupsController`** stayed reachable at its URL for every action. A page that
   cannot be reached from the nav but can be reached from a link is still a page people reach.
   Now a `before_action` redirects the whole controller to `/:event_slug/payout-method` under MoR
   — redirected rather than 404'd, because somebody landing there is asking a real question
   ("how does money reach me?") and that screen is the answer.
2. **The payouts page** gated on `@connected_account`, so `account.blank?` was permanently true
   and it told every operator to go and set up a Stripe account, linking to the screen above.
3. **The public storefront** fell to its else branch permanently and told *strangers* that a
   parent had not finished setting something up. Worst of the three: false, and said on behalf of
   a venture whose actual reason is a vetting or eligibility decision about a child's business.
   Under MoR it now shows only the harmless generic line, and still says nothing about why.

### The fix that matters beyond this bug

**`Event#payout_setup_blockers`** is new and is now the single source for "why can't money leave?".
`Fuime::PayableAssessment` was duplicating that reasoning for the batch path; it now reads the same
list and takes the first entry. Two copies of that question is exactly the pair that drifts, and
the failure mode is a teenager being told to fix something different from what is actually
stopping them. Order is deliberate — destination first, because it is the half the operator can
fix themselves; a screen leading with "you need a parent" reads as a wall.

`spec/requests/fuime_connect_screens_retired_spec.rb` (10 examples) covers all three surfaces in
both models, including that the Connect path is untouched.

### One thing this turn got wrong and corrected

An earlier note in this log said a webhook signature bypass had been found. It had not — the local
`FUIME_STRIPE_WEBHOOK_SECRET` is empty, so the endpoint was taking its documented unsigned
development path, and the harness was signing with an empty secret. Recorded in the entry above.

---

## 2026-08-20 — HCB-era content still reaching Fuime users: emails, a PDF statement, and an invoice.

Reported from a real email: the transparency-mode notice told a Fuime operator that the fields at
risk of leaking contact info were **sponsor company names, ACH transfer recipients and check
recipients** — three things `Fuime::DisabledModules` makes impossible — while omitting the one
that actually can leak, the free text a buyer types at checkout and that lands in a ledger memo.

The brand sweep (Milestone 3) covered strings. It did not cover **what the strings describe**, and
it missed outbound links entirely. Fixed, in order of how badly it read:

### The PDF statement was issued in another organisation's name

`exports/transactions.pdf.erb` is live (`ExportsController#index`, `format.pdf`). It carried the
**HCB logo from assets.hackclub.com**, the heading **"The Hack Foundation"**, and that entity's
real street address — and closed with *"is fiscally sponsored by The Hack Foundation, a 501(c)(3)
nonprofit with the EIN 81-2908499… restricted-fund provided by The Hack Foundation."*

That is the artefact a family forwards to a parent, a school or an accountant, so it is the worst
place for it. It is also the exact inverse of Fuime's structure: under MoR Fuime LLC is the
**seller**, the money is Fuime's own revenue, and the operator holds a payable
(MOR_MIGRATION_PLAN §1) — restating HCB's sentence tells a tax preparer something false about
where a teenager's money came from.

Now Fuime LLC, the Fuime logo, and the L5 standing disclosure. **⚠️ Deliberately no street
address**: Fuime's registered address is not in this codebase (LAUNCH_SPEC §1.2) and inventing one
on a financial statement would be a worse defect than omitting it. Also switched to
`wicked_pdf_asset_base64`, the convention every other PDF here uses — a plain `image_tag` renders
broken under wkhtmltopdf. Verified by rendering the template: no Hack Club references, logo
embedded.

### The invoice memo claimed charitable status to the payer

`Invoice#set_defaults` defaulted to *"To support <venture>. <venture> is fiscally sponsored by The
Hack Foundation (d.b.a. Hack Club), a 501(c)(3) nonprofit with the EIN 81-2908499."* Invoices are
**deliberately kept alive** for Fuime (money IN), so this is a live customer-facing document.
Three faults, increasing: "to support" frames a purchase as a donation; the sponsorship is not
Fuime's structure; and naming another organisation's EIN invites the payer to claim a deduction
that does not exist.

### Emails and pages pointing at Hack Club

Every one of these fires on a **live** Fuime path:

| Surface | Was |
|---|---|
| `event_mailer/transparency_mode_enabled` | disabled-module field list; "our blog post" → blog.hcb.hackclub.com |
| `event_mailer/monthly_announcements_enabled` | same blog link; described "donations" summaries |
| `announcement_mailer/notice` + `_explanation` | same blog link, on a live feature in the nav |
| `contract/party_mailer/remind_cosigner` | "our website" → hackclub.com/**fiscal-sponsorship** — in the email a **parent** gets before signing |
| `hcb_codes/transaction_types/_invoice` ×2 | HCB fee-change and instant-deposit blog posts |
| `transactions/_fancy_transaction` | "we announced" → HCB's post about a change Fuime never made |
| `events/settings/_account_info` | "fee waiver" → HCB hackathon-grant post |

Links were **dropped rather than repointed** — Fuime has no blog, and a dead link is worse than
none.

### Found, not live, and left alone (Rule 2) — but worth knowing

`app/helpers/marketing_helper.rb` still contains funder FAQ copy asserting *"You give to Fuime by
Hack Club, legally The Hack Foundation, a registered 501(c)(3) public charity, so your deduction
is immediate"* and *"Fuime is operated by The Hack Foundation… EIN 81-2908499."* Both are false of
a for-profit LLC. **They are unreachable** — `MarketingController`'s `block_disabled_marketing_pages`
is an unscoped `before_action`, so every marketing action redirects. That is one missing `only:`
away from being served, which is why it is recorded here rather than left as a comment.

Also noted, not fixed: `melanie_signature.png` (a Hack Club signatory) is embedded in
`documents/verification_letter`, `fiscal_sponsorship_letter` and both transfer-confirmation
letters. Those sit behind disabled modules; if any is ever revived it must not go out signed by
somebody at another company.

### Verification

283 mailer/view/request/invoice examples green after the change; 1100 across the wider set with
one pre-existing ordering failure (`public_activity/user_session/create_spec`, listed in
known-failures.md's standing remainder — passes in isolation, on a clean tree and with this diff).

## Security review remediation — 2026-08-20

A full-platform security review (whole app, not the branch diff) produced thirteen
findings. This section is the change log; the reasoning for each lives in a comment at
the site of the fix, because that is where the next person reads it.

Baseline before: `3412 examples, 5 failures` — four `receipt_bin_mailbox` examples
(`wkhtmltopdf` missing in the container) and one stale invoice-copy expectation. Both
pre-existing and unrelated.

### Authorization

| Change | Why | Files |
|--------|-----|-------|
| New `events.publishes_ledger` column, default false | `is_public` meant BOTH "my storefront is public" (its Fuime label, and what the storefront/checkout gate on) and "my books are public" (what `EventPolicy` granted on). Every venture is created `is_public: true`, so ticking a storefront box published every sale, the running balance, and the names and photos of the minors running it. CLAUDE.md L7. | `db/migrate/20260820120000_add_publishes_ledger_to_events.rb` |
| `EventPolicy` grants on `publishes_ledger?` (= `is_public? && publishes_ledger?`) instead of `is_public` | Covers `show?` and everything aliased to it — `transactions?`, `transactions_list?`, `team?`, `balance_transactions?`, `money_movement?`, `users_chart?`, `stats?`, `statements?`, `async_balance?` — plus `balance_by_date?`, `emburse_card_overview?`, `card_grant_overview?`, `sub_organizations?`. `announcement_overview?` deliberately unchanged: a published announcement is a deliberate publication. | `app/policies/event_policy.rb` |
| Transparency toggle in org settings rebound to `:publishes_ledger` | It was labelled "Make …'s finances transparent" and set the same column as the offers page's "Show my storefront publicly". Each switch now sets the thing its own label names. | `app/views/events/settings/_details.html.erb`, `app/controllers/events_controller.rb` |
| `/stats/:slug` requires `publishes_ledger` and `not_hidden` | An unauthenticated endpoint returning a venture's lifetime revenue, keyed on the storefront flag, linked from nothing. | `app/controllers/stats_controller.rb` |
| `Event#overseeing_guardianships` extracted; `#overseeing_guardians` reads through it | One definition of "overseeing", now that the guardianship records themselves are needed. | `app/models/event.rb` |

### Authentication & the guardianship structure

| Change | Why | Files |
|--------|-----|-------|
| `birthday` is write-once (`User#birthday_is_write_once`) | `:birthday` was permitted on the ordinary settings form. One PATCH setting it to 1990 turned off `GuardianshipEnforcement`, the FLSA 16+ operator floor, the payout guardian gate, and `Guardianship#activation_blockers` at once. Admins and no-session callers (console, jobs, seeds) may still change it. | `app/models/user.rb` |
| `Errors::PrivilegedBirthdayChange`, reported on any change to an already-set DOB | A change to age is a change to eligibility to trade, so the privileged path is reviewable rather than merely permitted. | `app/lib/errors.rb`, `app/models/user.rb` |
| `Guardianship#self_signed_signals` / `#self_signed_suspected?`, surfaced on the admin payout-batch review | `decide_payout?` resolves to `guardian_reader?` and `approver_must_not_be_the_requester` compares user IDs, so a teen with a second email address approves their own payouts. Signals, not a block: shared IP and fast acceptance are true of real families. Derived from already-persisted data, so no migration and so it applies to guardianships signed earlier. | `app/models/guardianship.rb`, `app/views/admin/payout_batch.html.erb` |

### Money paths

| Change | Why | Files |
|--------|-----|-------|
| `financially_frozen?`, `hidden?` and `demo_mode?` added to `OperatorEligibility#blockers` | `accepts_payments?` asked about none of them. Frozen was the worst: `PayableAssessment` already skips a frozen venture from every payout run, so money went in and had no path out. | `app/services/fuime/operator_eligibility.rb` |
| Storefront and checkout scoped `.not_hidden` | The payment page and directory already filtered it; these two used a bare `find_by!`, so hiding a venture left its Buy button working. | `app/controllers/fuime/storefronts_controller.rb`, `app/controllers/fuime/checkouts_controller.rb` |
| Memo sanitization moved to the SINK — `VentureLedger.settled_memo` and `#post!` | `sanitize_memo_text` was called at two input boundaries only. `memo_for` falls back to `"Payment to #{venture.name}"` and `Event#name` validates presence alone, so an operator naming their venture `Acme [fuime_payout_` made their own sales classify as already paid out. Money was never reachable (`net_payable_cents` reads `balance_v2_cents`; the unsettled-fee sum keys off the raw row) but the breakdown a guardian reads was wrong. | `app/services/fuime/venture_ledger.rb` |
| `ConnectSettlementSweep#settle_one!` calls `.settled_memo` instead of re-interpolating it | The duplicated format string is what would have left the fix above incomplete on the path every real sale settles through. | `app/services/fuime/connect_settlement_sweep.rb` |

### Secrets

| Change | Why | Files |
|--------|-----|-------|
| Boot check: `SECRET_KEY_BASE` must be set and must differ from the committed credentials value | `config/master.key` is committed (upstream `8b96a8b45`, tracked despite `.gitignore`) and `credentials.yml.enc` holds `secret_key_base`. Without the env var, session and flash cookies are signed with a key anyone with a clone has. **Still to do by hand: confirm the deploy sets it, then rotate.** | `config/initializers/fuime_safety_check.rb` |
| Freshly minted API keys render in the response that created them | The plaintext travelled in `flash`, and with no `session_store` initializer the session is Rails' default cookie store — a live credential written to the browser's cookie jar. A server-side cache was tried first and rejected: `Rails.cache` is `:null_store` in test and in development without `tmp/caching-dev.txt`. | `app/controllers/fuime/api_keys_controller.rb` |

### Hardening

| Change | Why | Files |
|--------|-----|-------|
| Content Security Policy, **report-only** | The initializer was Rails' commented-out template. Report-only because `script_src` omits `:unsafe_inline` and there are 19 inline `<script>` blocks in `app/views` — enforcing today would break the checkout. Blocks nothing yet; the two steps to enforcement are written in the file. | `config/initializers/content_security_policy.rb` |
| `json` 2.21.1 → 2.21.2 | CVE-2026-71847: freed-buffer dereference on truncated duplicate-key JSON. Relevant because the Fuime webhook endpoints parse untrusted JSON before anything else happens. No dependency churn. | `Gemfile.lock` |
| **`blazer` 3.3.0 → 3.5.1 deliberately NOT taken** | GHSA-m5f6-4589-m89f (stored XSS) is real but Blazer is behind `AuditorConstraint`, so it is an auditor→admin path rather than a public one. The upgrade forces `safely_block` 0.5 → **1.0**, and `safely` is used inside `canonical_transaction.rb` and `canonical_pending_transaction.rb` — the ledger (CLAUDE.md Rule 3). Taking it turned five `user_session_spec` public-activity examples red, which is a change in exception-swallowing behaviour I did not chase down. A major bump in the ledger's error handling does not ride along with a security patch the day before real money. **Follow-up: upgrade Blazer on its own branch, and understand what `safely_block` 1.0 changed before merging.** | — |
| IP allowlist for `/fuime/webhooks/stripe` and `…/connect` | Upstream protects `/stripe/webhook` this way; Fuime's own two Stripe endpoints were added without it. Depth only — signature verification is the real control and fails closed. | `config/initializers/rack_attack.rb` |
| Throttles on checkout, guardian invites and the venture API | The public checkout creates a Stripe PaymentIntent per request (card testing); `POST /guardianships` creates a `User` row and sends mail per request (bombing, account squatting); the API had no per-key ceiling to make a leaked key's abuse visible. The API throttle key is SHA-256'd — a rate-limit key is not a place for a live secret. | `config/initializers/rack_attack.rb` |
| Rack::Attack enabled in staging | Was production-only, so the environment where limits get exercised before they matter had none. | `config/initializers/rack_attack.rb` |
| `FUIME_STRIPE_WEBHOOK_SECRET` missing is now fatal under merchant-of-record | Under MoR it is not a degraded ledger: money lands in Fuime's balance with no record of who it is owed to. Also added a warning for the previously unchecked `FUIME_STRIPE_CONNECT_WEBHOOK_SECRET`. | `config/initializers/fuime_safety_check.rb` |
| Local Active Storage is fatal under merchant-of-record | The existing triggers (`STRIPE_MODE=live`, or blobs already stored) both fire only after there is something to lose. As seller of record Fuime owes receipts from the first sale. | `config/initializers/fuime_safety_check.rb` |
| `X-Robots-Tag` allowlist | It was `none` on every response, so the public directory and storefronts could never be indexed and `Event#is_indexable` could have no effect. Allowlisted the three public commerce controllers, with `noai, noimageai` (L7); everything else stays `none`. | `app/controllers/application_controller.rb` |

### Specs

`spec/requests/fuime_security_review_fixes_spec.rb` covers F-01, F-02, F-03, F-05, F-08,
F-09 and F-13. Each example asserts the hole is closed on the real object rather than
that a guard exists — the F-09 examples run against `PayablesLedger`'s own classifier,
because a spec asserting `sanitize_memo_text` strips brackets passes whether or not
anything calls it, which is how the 2026-08-16 fix came to be incomplete.

Two existing specs asserted the old behaviour and were rewritten, not deleted:
`event_policy_spec.rb`'s `#sub_organizations?` block (parent now needs
`publishes_ledger`; the child-visibility logic it actually tests is unchanged, and a new
example covers the un-opted-in parent) and `api_keys_controller_spec.rb`'s minting
example (now asserts the secret is in the page and in no cookie).

### Not fixed here

- **Rotating `secret_key_base`** and confirming the production env. Needs someone with
  the deploy dashboard; the boot check will refuse to start if it is wrong.
- **Enforcing the CSP.** Needs nonces on the 19 inline scripts and a pass over the money
  paths.
- **Verifying a guardian out of band.** `Fuime::RequirementCollectionService` already
  forwards identity to Stripe and keeps only the consent record, so the machinery exists;
  gating the first payout on it is a product decision, not a patch. The signals above are
  the interim control.
- **A full review of the 41 upstream controllers that `skip_before_action :signed_in_user`.**
  This pass covered the Fuime surface exhaustively and sampled upstream.

## Date of birth replaced by an age checkbox — 2026-08-20

**Founder's call.** Signup asked every user for a full month, day and year,
`required: true`, in three places. It now asks for a confirmation instead, the way
most consumer sites gate age. No user is asked for a date of birth any more.

### Why the column records a STATE and not a boolean

A single "I'm 13+" boolean cannot run this platform, and the reason is arithmetic
rather than caution — the code asks three different age questions:

| Threshold | Read by | Purpose |
|---|---|---|
| ≥ 13 | `User#age_attestation_required_for_onboarding`, `minimum_age_requirement` | COPPA floor (L6) |
| ≥ 16 | `Fuime::OperatorEligibility#age_blocker` | FLSA operator floor — configurable, **13 in production** |
| ≥ 18 | `User#known_adult?` | who may be a GUARDIAN, i.e. the whole parent-signs structure (L2) |

With one boolean, `minor_or_unknown_age?` (deliberately fail-closed) reads true for
everybody, so `known_adult?` is never true for anybody and **no guardianship could
ever activate** — every user, parents included, becomes a minor waiting for a
parent. So `users.age_attestation` records *which* claim was made:
`minor_13_plus` ("I am 13 or older" — the teen's box) or `adult_18_plus` ("I am 18
or older, and their guardian" — the guardian's box). One tick per person, no date,
three thresholds still resolve.

Because the production operator floor is already 13, the checkbox satisfies it
exactly and **nothing switched on today is lost.**

### The load-bearing security property

**The box a user can tick from a page they control can never make them an adult.**
`attest_minor_13_plus!` is the only door from the user-facing forms and can express
one value; `adult_18_plus` is reachable only from `GuardianshipsController#accept`.
`age_attestation` is not a permitted parameter anywhere, and neither is `:birthday`
any more. A spec asserts the allowlist directly.

This preserves what `User#birthday_is_write_once` was added for hours earlier
(security review F-02): before it, a teen could PATCH their birthday to 1990 and
switch off guardianship enforcement, the operator floor and the payout guardian
gate in one request. The attestation is write-once on the same terms, including the
unverified-session case.

### Files

| Change | Why | Files |
|---|---|---|
| `users.age_attestation` + `age_attested_at` / `_ip` / `_user_agent` | The claim, and the consent record for it — mirroring `guardianships.agreement_*`. An unverified claim is still worth recording precisely. | `db/migrate/20260820170000_add_age_attestation_to_users.rb` |
| `known_adult?` / `minor_or_unknown_age?` read both sources | A stored date of birth **wins outright** — it is the more specific fact, and otherwise a teen who supplied one for a card could tick their way out of being a minor. `is_minor?` stays birthday-only, because upstream call sites read it. | `app/models/user.rb` |
| `attested_at_least?(years)` | Expresses the claim as a floor it clears. `minor_13_plus` clears 13 and nothing above — the checkbox genuinely cannot tell 14 from 17. | `app/models/user.rb` |
| `OperatorEligibility#age_blocker` reads the attestation | Passes a 13+ tick against a floor of 13. Raise the floor to 16 and it refuses **with a sentence saying it would need a date of birth to tell** — a loud failure rather than a guess, on the control that exists to keep FLSA exposure out of the picture. | `app/services/fuime/operator_eligibility.rb` |
| The guardian's existing tick now records `adult_18_plus` | The acceptance box already read "I confirm I am the parent or legal guardian of X, **that I am 18 or older**, and I agree to the guardian agreement". The assertion was always being made there; it is now recorded. `activation_blockers` no longer sends a parent to a settings page to enter a date that no longer has a field. | `app/controllers/guardianships_controller.rb`, `app/models/guardianship.rb` |
| `is_teenager?` falls back to the attestation | Without it, dropping the date would silently zero every teen-count metric by reclassifying everybody as not-a-teenager. | `app/models/user.rb` |
| **Four `is_minor?` holes in the application flow** | `is_minor?` is a tri-state returning **nil** with no date, which is falsy. So: the cosigner-email field would have vanished for every checkbox teen; `cosigner_email` would have been **deleted** on contract creation because `!nil` is true; the submit gate required a birthday nobody could supply. All four now use `known_adult?` / `minor_or_unknown_age?`. | `app/models/event/application.rb`, `app/views/event/applications/edit.html.erb` |
| Onboarding, settings and application forms | Checkbox in place of `date_select`. The settings date field is now admin-only and read-only; `:birthday` is no longer permitted, so leaving an input would post a silently-dropped value. | `app/views/users/edit.html.erb`, `app/views/event/applications/edit.html.erb`, `app/controllers/users_controller.rb`, `app/controllers/event/applications_controller.rb` |
| Guardianship-enforcement message | Said "please add your date of birth" and pointed at a field that no longer exists. | `app/controllers/concerns/fuime/guardianship_enforcement.rb` |
| Admin displays | "age unknown" is now the *normal* state, so the vetting queue and the user panel distinguish "confirmed 13+" from "answered nothing". The reviewer approving an operator is the one person who can act on the difference. | `app/views/admin/operator_vetting.html.erb`, `app/views/users/_admin_guardianship.html.erb` |
| **Privacy policy, terms and FAQ** | They said we collect a date of birth and that we ask for one at signup. Both false as of this change, and L8 is explicitly about not letting copy describe a product that does not exist. The privacy policy now also names the one case where a date IS taken. | `app/views/static_pages/privacy.html.erb`, `terms.html.erb`, `faq.html.erb` |

### What still collects a real date of birth

**Stripe, and only Stripe.** An Issuing cardholder and a Connect individual both
legally require one, so `stripe_cards/_form` keeps its own prompt — it already only
asks when the field is empty, and cards are behind a default-off flag. Connect
onboarding degrades gracefully: `Fuime::ConnectOnboardingService` returns nil for
the prefill and Stripe collects it directly. `users.birthday` is untouched and stays
encrypted (Rule 2).

### Not changed, and worth saying plainly

**This is not a security improvement.** A typed date and a ticked box are both
unverified claims — that is security-review F-02/F-03, and the write-once guard is
what makes either durable. It is a data-minimisation change: Fuime now holds one
boolean-ish fact where it used to hold a full date of birth for every minor on the
platform.

One trade accepted deliberately: **the checkbox does not age.** A date of birth
made a 15-year-old eligible at 16 by itself. A `minor_13_plus` tick never becomes a
16+ tick, so if `FUIME_MINIMUM_OPERATOR_AGE` is ever raised, every existing
checkbox operator is blocked until they supply a date. `#age_blocker` says exactly
that when it happens.

Specs: `spec/models/fuime/age_attestation_spec.rb` (22 examples).

---

## /learn — starter templates and the money lessons (2026-08-20)

A public, indexable education surface at `/learn`: fourteen browsable starter templates
and seven lessons on how a small business actually works. Fuime-only; upstream HCB
has no equivalent.

### What the lessons are about, and what they are deliberately not about

Founder's steer, given while this was being built: *"a lot of kids will be reading
this... general business strategy... so kids actually learn things! Less of Fuime
and us saying the same stuff over and over."*

So the reading list is six lessons about **business** and one about **us**:

1. `what-people-pay-for` — demand, problems vs ideas, testing cheaply, narrowing
2. `pricing` — floor, ceiling, testing upward, quoting the job not the hour
3. `the-numbers` — variable vs fixed costs, margin, break-even, a worked example
4. `getting-customers` — the first five are people, then find the repeatable channel
5. `keeping-customers` — expectations, recovery when it goes wrong, records
6. `cash-and-records` — cash flow vs profit, separation, sales tax vs income tax
7. `what-fuime-takes` — the fee, the payout, the approval. One page, and it says so.

Two house rules, both asserted rather than trusted to a comment:

- **No em dashes anywhere a reader can see one.** Explicitly asked for, on the
  grounds that it reads as machine-written. `spec/requests/learn_spec.rb` renders
  every page and checks `<main>`; en dashes used as punctuation are checked too.
  Existing `ServiceCatalog` checklist copy was swept for the same reason, since it
  renders on these pages.
- **The "Fuime never sets your price" line appears once**, on the template page
  where the pre-fill actually happens, rather than on every page. The constraint
  is still enforced in code and spec; it is just no longer recited.

### What was already there, and why this is not a second copy of it

`Fuime::ServiceCatalog` already held ten starter templates — name, blurb,
description prompt and a five-item checklist each — but they were reachable **only
from inside the application flow**, at the moment somebody is asked "what is your
business". That is the worst possible moment to read them for the first time, and
it is behind a signup.

So the templates were **extended in place** rather than re-authored in a content
file. Three optional fields were added to `ServiceCatalog::Service`:

| Field | What it is |
|---|---|
| `offer_ideas` | Things to list on a storefront, as `{name:, unit_label:}` — **names and units only** |
| `first_customers` | Where the first few actually come from, for that trade |
| `watch_out` | What goes wrong in that trade specifically, including the costs a first quote forgets |

A parallel content file keyed by the same strings would have drifted: add a service,
forget the other file, and the browsable catalog quietly disagrees with the one a
teenager signs up through.

### Four software templates, and the one thing they may not say

Added on request ("teens vibecode software on Replit"): `web_apps` and
`digital_downloads` under `digital`, `discord_bots` and `ai_automation` under
`services`. Fourteen templates in total.

These are only honest because `digital` became sellable earlier the same day
(`Fuime::OperatorEligibility::ELIGIBLE_CATEGORIES`). Before that they would have
been an advert for a dead end, since `LearnController` renders `.sellable`.

**Every one is shaped around a one-time payment, and that is a fact about Fuime
rather than a view about software.** `Fuime::Offer` has no recurring concept and
merchant-of-record checkout is `mode: "payment"`, so an operator can sell access
to a tool and cannot bill for it monthly. The subscription machinery that does
exist (`Fuime::Subscription`) bills the *family* for Fuime, not an operator's
customers for the operator. `web_apps` says the limit out loud, because "a few
dollars a month" is the first thing anybody thinks of when they think SaaS, and
L8 is precisely about not letting copy describe a product that does not exist.

Two specs hold it. One forbids any offer idea that renews itself; one requires
`web_apps` to name the limit. **Both fail when recurring billing ships**, which is
the intended behaviour: somebody has to come back and rewrite the copy rather than
it silently having been wrong and then silently becoming right.

The first version of that guard banned "per month" outright and immediately caught
`lawn_and_garden` offering *"Weekly mow through the season, per month"*. That was a
real defect in the copy, not a false positive, and it is now *"A month of weekly
mows, paid up front"*. The guard was then narrowed to automatic renewal, since
selling a month of something for one up-front payment is fine and is how the
existing prepaid blocks already work.

`the-numbers` gained a section on businesses whose marginal cost is near zero:
almost all margin, costs that are fixed rather than variable, pricing by value
rather than by effort, and all the risk moving to the front. Without it the
lesson's arithmetic quietly assumed a business with per-job materials.

### The price rule, and the new place it can be broken

`offer_ideas` is the sharpest new pressure point on §8.3 D2. An offer is a name
**and** a price everywhere else in the product, so an idea carrying only the name
looks unfinished — it is not; it is the half Fuime is allowed to write.

Each idea renders as a link into the operator's own new-offer form with the words
pre-filled and the price box empty. That link is a **query string**, which is the
easiest possible way to introduce a Fuime-suggested rate: no code change needed,
just a URL. Hence `Fuime::OffersController::PREFILLABLE` — an allowlist of
`name`/`unit_label`/`description`, with `price` deliberately absent, asserted by
spec against `?price=` and `?price_cents=`.

### Route ordering, which is load-bearing

`/learn` is declared **above** the venture-scoped Fuime routes, not with the other
public pages. Two collisions:

- `/:event_slug/taxes` (and `/payments`, `/offers`, …) swallow `/learn/taxes` as
  `fuime/taxes#show` with an `event_slug` of `"learn"`. That is a **redirect, not
  an error**, so it fails silently. This actually happened during development.
- `resources :events, path: "/"` claims every single-segment path further down.

`learn` is therefore a reserved venture slug, in the same way `pay` and `checkout`
are reserved in `Fuime::Offer`.

### Files

| Change | Why | Files |
|---|---|---|
| `offer_ideas` / `first_customers` / `watch_out` on every service | Makes a dropdown option into a browsable template. Optional at the struct level, read through `Array()`, so a service added without them renders a shorter page. | `app/lib/fuime/service_catalog.rb` |
| `Fuime::Playbook` — seven lessons | Metadata only; each key is both the URL slug and the partial name, so a lesson on the index cannot 500 when opened. | `app/lib/fuime/playbook.rb` |
| Lesson prose as ERB partials | The two lessons that cite figures read `Event::Plan::FALLBACK_REVENUE_FEE`, `MINIMUM_FEE_CENTS` and `TaxTrackerService::SELF_EMPLOYMENT_THRESHOLD_CENTS` rather than restating them. A Ruby array of heredocs would have hardcoded every one. | `app/views/learn/lessons/_*.html.erb` |
| `LearnController`, three routes, three views | Public and indexable — nothing here names a venture, an operator or an amount. | `app/controllers/learn_controller.rb`, `config/routes.rb`, `app/views/learn/` |
| `"learn"` added to `INDEXABLE_CONTROLLER_PATHS` | Written content only. Uses the existing allowlist rather than the ad-hoc `response.delete_header` the static pages use. | `app/controllers/application_controller.rb` |
| `?venture=` pre-fill plumbing | Resolved through `manage_offers?` — the same split as the offers page, where a guardian reads and does not price. Dropped silently when it does not check out, because the page is reachable signed out. | `app/controllers/learn_controller.rb`, `app/controllers/fuime/offers_controller.rb`, `app/views/fuime/offers/index.html.erb` |
| "Learn" in the org nav and the footer | The questions arrive while somebody is looking at their own storefront. The nav link carries the venture slug. | `app/helpers/events_helper.rb`, `app/views/application/_footer.html.erb` |

### One lesson branches on the structural flag

`what-fuime-takes` describes merchant-of-record and Connect
differently, because the two models pay differently and a page describing the wrong
one is worse than no page. The suite clears the flag per example, so the
merchant-of-record halves — **the ones production runs** — are covered by
`:merchant_of_record`-tagged examples rather than being rendered by nothing.

### The worked example, and why it is allowed to contain figures

`the-numbers` carries a fictional operator's costs and a price she picked. The
§8.3 D2 rule forbids Fuime **suggesting** a rate; it does not forbid arithmetic,
and a break-even lesson with no numbers in it teaches nothing. The example is
labelled as an illustration, the figures are costs rather than rates, and the
suggested-rate patterns in `spec/requests/learn_spec.rb` are written to catch
advice ("most people charge about X") rather than digits.

Specs: `spec/requests/learn_spec.rb` (22 examples), `spec/lib/fuime/playbook_spec.rb`
(6), plus 8 added to `spec/lib/fuime/service_catalog_spec.rb`.

## 2026-08-20 — The application funnel, end to end

Six deferrals landed in the application flow (phone, birthday, street address,
the videos step, the agreement step, the guardian gate) without the surfaces
that *report* on those fields following them. The gap showed up in one place:
the review page, which is the last thing a founder sees before Submit.

| Change | Why | Files |
|---|---|---|
| `_summary` no longer renders phone, birthday, street, city, state or zip as **Missing** | These six moved to the payout seam or were dropped outright, so the summary printed five to six red "Missing" labels next to a Submit button that was enabled and correct — telling every founder their finished application was broken. Address rows still render when a value exists (pre-change submissions, and anyone who has since supplied one), as a single formatted "Payout address" block. | `app/views/event/applications/_summary.html.erb` |
| Birthday row → an **Age** row reading the attestation | `user.birthday` is blank for everybody who came through the current flow. Now reads the same either-source test as `#submission_blockers`. | same |
| Parent email block keyed on `minor_or_unknown_age?`, not `is_minor?` | `is_minor?` is nil without a date of birth, so the block hid the parent's email from exactly the founders it exists for — while `required_submission_fields` (which uses the fail-closed twin) listed it as a blocker. The review page named a missing field and refused to show it. Fourth site of this same fix. | same |
| Business type added to the summary, with its own Edit link | `starting_point`/`service_type` are the first questions asked and the source of `business_category` — what `Fuime::OperatorEligibility` reads to decide whether the venture may sell at all. They appeared nowhere on the page whose job is checking answers. | same |
| `@application` → the `application` local (3 sites) | The partial declares `locals: (application:, allow_edits: false)` and then read the ivar anyway. Correct only by coincidence of every caller naming it the same. | same |
| The "Sign the Fuime agreement" step is guarded on `Event::Plan::Standard#contract_available?` | With `FUIME_DOCUSEAL_TEMPLATE_ID` unset — the current state, and why `#agreement` redirects away and `#send_contract` returns nil — every teen-led applicant was shown a signing step for an agreement that never arrived. It also poisoned the step below it: `contract_signed` is nil without a contract, so an approved teenager's "Await review" never completed and the progress bar sat unfinished on a finished application. | `app/controllers/event/applications_controller.rb` |
| `completion_percentage` keyed on the same conditions as `next_step`, not on its return strings | It matched four founder-facing sentences literally, so renaming one silently dropped that stage to 0% and sent the progress bar backwards with nothing failing. Copy is edited far more often than logic and should never have been load-bearing. Behaviour is unchanged at every stage. | `app/models/event/application.rb` |
| "What you can sell today" replaces "Services first" | The card told founders digital downloads were "coming later" after `ELIGIBLE_CATEGORIES` gained `digital` and the catalog gained three templates resolving to it. Copy that closes a door the app has opened is the same L8 failure as copy that opens one the app has closed. Physical goods and food really are still shut, so they stay named. | `app/views/event/applications/business_type.html.erb` |
| `/learn` linked from inside the funnel | The templates existed behind the sign-up, surfaced at the moment somebody must answer "what is your business" — the worst possible moment to read them first. Now: the apply intro (before the under-18 question), the business-type info pane, and a per-service "Read the full template" link under each checklist. All `target="_blank"`, so a part-filled application is never lost. | `_begin.html.erb`, `business_type.html.erb` |
| Copy: "organization" → "business", "Start spending" → "Start selling" | HCB-era vocabulary on the index, the status page and `next_step`, in a flow that otherwise consistently says *business*. | `index.html.erb`, `show.html.erb`, `application.rb`, `applications_controller.rb` |

The final "Start selling!" step stays `completed: false` deliberately:
`show.html.erb` renders that step's CTA inside `unless step[:completed]`, so
marking it done on activation would hide the link to the venture it just created.

**Not changed:** the optional "Payout address" block on `edit.html.erb`. That is
the admin-facing form, and an operator supplying an address later writes into
those same columns rather than a second copy of them.

## 2026-08-21 — Fail-closed waitlist limiter; checkout throttle matches the real route

Two public money/mail edges. Neither touches CORS, CSP, hosts, sudo-mode, or
payment custody.

| Change | Why | Files |
|---|---|---|
| `underRateLimit` fails CLOSED | Catch used to return `true`. A Redis blip plus Resend still configured mailed anyway (`isNew` is truthy on `storeErr`), which is an open mail relay. Redis configured + limiter throw now 429s and does not send. In-process memory limiter unchanged when Redis is not configured. | `site/api/waitlist.js` |
| Waitlist coverage for limiter-error-does-not-mail | Existing store-down-still-mails tests stay; the fake's `fail` is store-only so they keep testing that path. New case: Redis limiter throw + Resend wired → 429, zero mail. | `site/test/waitlist.test.mjs` |
| Checkout throttle matcher accepts Rails `(.:format)` | The rule already keyed `POST /b/:slug/pay` at 20/5min via `client_ip`. The exact-path regex missed `/b/slug/pay.json`, which Rails routes to the same action. Webhook paths and CF-Connecting-IP handling unchanged. | `config/initializers/rack_attack.rb` |
| Rack::Attack spec for the checkout throttle | Asserts the real storefront-pay path, the format suffix, that webhooks are ignored, and that the key is `CF-Connecting-IP` when present. | `spec/initializers/rack_attack_spec.rb` |

## Request-boundary hardening — 2026-08-21

Three leftover HCB request-boundary holes. One PR, no expansion into waitlist
or checkout throttling.

| Change | Why | Files |
|--------|-----|-------|
| CORS `origins` uses `any?` via `Fuime::RequestBoundary.allowed_cors_origin?` | `domains.each` returned the array (always truthy), so every Origin was allowed | `config/initializers/cors.rb`, `app/lib/fuime/request_boundary.rb` |
| CORS allowlist is Fuime only (`https://app.fuime.com`, `https://fuime.com`, localhost in local env) | Leftover HCB hosts (`hackclub.com`, `bank.engineering`, `hcb-engr.hackclub.dev`) | same |
| Dropped `resource "*"`; `credentials: true` only on `/api/current_user` | Session cookie is only needed there; v3/v4 use bearer tokens | `config/initializers/cors.rb` |
| CSP `default-src` tightened to `'self'`; added `connect-js.stripe.com` / `*.js.stripe.com` | Still report-only. Hosts are what `@stripe/stripe-js` and `@stripe/connect-js` already load, plus the CDNs already grepped from views | `config/initializers/content_security_policy.rb` |
| Marketing site CSP, report-only | Same first step as Rails; Fontshare is the only third party the HTML preconnects to | `site/server.js` |
| Production `config.hosts` from canonical Fuime hosts + `LIVE_URL_HOST` + `RENDER_EXTERNAL_HOSTNAME`; `/up` excluded | Host authorization was commented out | `config/environments/production.rb` |

## 2026-08-21 — What an admin can actually do about the family plan, and what the plan picker says

Two gaps found by looking at one screenshot of the admin plan dropdown and asking
where subscriptions get set. Both were the same shape: the *model* was finished
and the *console* had no surface for it.

### The plan picker

The dropdown read `Fuime internal organization / Fuime standard (5.0%) /
Fuime free (7.0%) / terminated / card-only / spend-only / school /
Fuime founders (0.0%)`. Four of the eight wore HCB's lowercase labels, in the one
control that decides what a venture is charged.

| Change | Why | Files |
|---|---|---|
| `Terminated`, `CardsOnly`, `SpendOnly`, `School` relabelled to `Fuime …` | An admin comping a school on launch day should not have to guess whether "school" is a Fuime plan or something inherited from a fiscal-sponsorship product. `Fuime for schools (0.0%)`, `Fuime spend down (0.0%, no money in)`, `Fuime cards only (no money in)`, `Fuime terminated (frozen and hidden)`. A spec now asserts every selectable plan's label starts with "Fuime". | `app/models/event/plan/{terminated,cards_only,spend_only,school}.rb` |
| No rate in the `Terminated` / `CardsOnly` labels | Both inherit Standard's `revenue_fee` and would print "5.0%" against revenue they can never collect. `SpendOnly` genuinely is 0% and says so. | same |
| `Plan#monthly_fee_label` + `#price_label`; `Standard` label is now `Fuime standard (5.0% + $15.00/mo)` | A plan's price has two dials and the picker showed one, so moving a venture onto Standard silently started a $15/month bill. `#price_label` collapses to just the rate on every plan that charges nothing monthly, so no other label changed shape. `Pro` now reads `Fuime family (7.0% + $19.99/mo)` instead of "+ monthly". | `app/models/event/plan.rb`, `standard.rb`, `pro.rb` |
| `Internal` → `Fuime internal (engineering only)` | It backs the ledger's own clearing accounts. A misclick on launch day should be obvious in the dropdown, not in the description nobody opens. | `internal.rb` |
| **Bug:** the dedicated "Change plan" form used `selectable_plans_by_popularity` | A venture on a retired plan is not in that list, so the browser rendered the FIRST option as selected and pressing "Change plan" silently migrated it. `Plan.select_options(current)` exists precisely to prevent this and the big settings form was already using it. Introduced yesterday (`aad0999e7`); one line. | `app/views/events/settings/_admin.html.erb` |
| The duplicate `:plan` `<select>` in the big settings form is now read-only text | Two controls for one attribute on one page: submitting the *settings* form to change a postal code also posted a plan. The dedicated form is the single writer. | same |
| The panel names the family plan and says it is not assignable here | Pro is resolved from the FAMILY at read time (`Event#billing_plan`), so it is in no picker and an admin reading the panel was left thinking Fuime has no paid tier. | same |

### Subscriptions: an admin surface, and the line it must not cross

`Fuime::Subscription` had exactly one writer — Stripe — which is the right
default and is why `ADMIN_OPS_QUEUES.md` §4 called it read-only. But it left **no
way to give anybody the plan**: comping a founder, a school partner or a demo
account meant a Rails console, which records neither who decided nor why.

The design point is that comping and cancelling are different verbs:

* a **comped** plan is Fuime's own gift with no Stripe side, so an admin may
  grant and revoke it locally;
* a **paid** plan is a mirror. It is never edited here — "Cancel at Stripe" calls
  Stripe and the existing webhook mirrors the result back, because a console
  showing `active` while the card is failing is worse than no console.

| Change | Why | Files |
|---|---|---|
| `granted_by_id`, `granted_at`, `grant_notes` on `fuime_subscriptions`; `has_paper_trail` | A comp gives away $19.99/month of Fuime's own revenue, so who/when/why has to be reconstructable — same argument and same shape as `Event#record_vetting_decision!`. Notes accumulate rather than overwrite. | `db/migrate/20260821120000_add_grant_to_fuime_subscriptions.rb`, `app/models/fuime/subscription.rb` |
| `.grant_family_plan!`, `#revoke_grant!`, `#cancel_in_stripe!`, `#comped?`, `#stripe_backed?`, `#needs_attention?`, scopes `comped` / `needs_attention` | `#comped?` is `granted_by` present AND no Stripe subscription — so a comped family who later pays stops being comped at the webhook, which is the right answer for every caller. `#cancel_in_stripe!` deliberately does not write `status`. | `app/models/fuime/subscription.rb` |
| `/admin/subscriptions` — the queue from ADMIN_OPS_QUEUES §4 | A `past_due` family (a failed card on the only thing Fuime charges for) was invisible everywhere in the app. `incomplete` is counted as needing attention too: that is a checkout opened and never paid, and the family thinks they bought it. Attention-first ordering, comp-by-email box, per-row revoke or cancel. | `app/controllers/admin_controller.rb`, `app/views/admin/subscriptions.html.erb`, `config/routes.rb` |
| Family-plan panel on the admin user page | Next to the guardianship panel, because they answer adjacent questions. Status, source, grant history, and the one-click comp. | `app/views/users/_admin_family_plan.html.erb`, `edit_admin.html.erb` |
| A comp may only be granted to a confirmed adult | A subscription is a contract (L2), and `BillingController` refuses a minor for that reason. Comping to a minor would route around that refusal from the inside. Enforced on the write (`grant_family_plan!` + `Admin#subscription_grant`), not the button: the queue form takes any email. | `app/models/fuime/subscription.rb`, `app/controllers/admin_controller.rb`, `_admin_family_plan.html.erb` |
| Nav: "Subscriptions (Fuime)" and "Payout batches (Fuime)" | The payout-batch queue existed with **no link anywhere** — an admin had to know the URL, which is how a week of payouts gets missed. | `app/models/admin/nav.rb` |

### The double-subscribe hole

| Change | Why | Files |
|---|---|---|
| `BillingController#subscribe` refuses when the family is already active **or stripe-backed** | Nothing stopped a repeat POST. The Upgrade button is hidden once active, but the route was reachable — a double submit or a back-button re-post minted a SECOND Stripe subscription against the same customer. The webhook then overwrote `stripe_subscription_id` with the new one, so the first became invisible to Fuime **while continuing to charge the guardian's card every month, forever.** `#active?` keeps the already-have-it copy (paid + comped). `#stripe_backed?` closes the same hole for `past_due` / `unpaid` / `incomplete` by sending them to the billing portal. | `app/controllers/fuime/billing_controller.rb`, `app/views/fuime/billing/show.html.erb` |
| The billing page states a comped plan and hides "Manage billing" | A comp has no Stripe customer, so the portal had nothing to open and answered "nothing to manage yet". | `app/views/fuime/billing/show.html.erb` |

Specs: `spec/models/fuime/subscription_grant_spec.rb` (13),
`spec/requests/fuime_subscriptions_admin_spec.rb` (15),
`spec/models/event/plan_labels_spec.rb` (8), 4 added to
`spec/requests/fuime_billing_spec.rb`. One expectation in
`spec/models/event/plan_spec.rb` moved from `eq` to `include` because the Standard
label now carries both halves of the price.

**Still true after this, and worth saying:** no family-plan purchase has ever
completed. Stripe test mode holds five subscription Checkout sessions, all
expired unpaid, and zero subscriptions. The platform webhook endpoint *is*
registered for `customer.subscription.created/updated/deleted`, so the wiring is
in place — but the completion → webhook → `active` path is proven only by stubs.
The comp path added here is exercised end to end and does not depend on it.

## 2026-08-21 — Refuse a signed-in minor buyer at public checkout

`POST /b/:slug/pay` (`fuime_storefront_pay`) is the only action that opens a
Stripe Checkout session for a public offer or pay link. Both the storefront Buy
button and the hosted `/pay/:event_slug/:offer` form post here. It was public
and unauthenticated with no buyer-age check, so a signed-in teen — including one
with an active guardian, who already passes `GuardianshipEnforcement` — could
start a session.

Guests (no session) still check out. The pay link a teen texts to a customer
they know must keep working without a Fuime account. Price is unchanged: it
still comes off the offer record, never the POST body.

The predicate is the same as `BillingController#adult?`: `known_adult?` or
`staff?` may proceed; unknown age is fail-closed (`User#known_adult?`).
`GuardianshipEnforcement` is skipped on this controller so a parked teen's POST
is refused as a buyer rather than redirected to "invite your guardian."

| Change | Why | Files |
|---|---|---|
| `refuse_minor_buyer` before_action on `Fuime::CheckoutsController` | A signed-in minor or unknown-age user must not open a Stripe session. Guests skip the check. | `app/controllers/fuime/checkouts_controller.rb` |
| Request spec: guest / adult / teen / unknown-age / staff | The three buyer cases the product asked for, plus the fail-closed and staff exemptions already used on billing. | `spec/requests/fuime_checkout_buyer_age_spec.rb` |
| Controller spec: signed-in minor refused, adult proceeds | Same gate, next to the other checkout guards, so a later edit cannot drop the request file and lose coverage. | `spec/controllers/fuime/checkouts_controller_spec.rb` |

## 2026-08-21 — /discover (listed-offer shop window)

Public offer listing at `/discover`. `/directory` stays the venture listing.
This is a window onto offers a founder has already listed, not a marketplace
that needs browse traffic. Empty state tells a founder to share the `/pay/`
link they already have.

| Change | Why | Files |
|---|---|---|
| `Fuime::DiscoverController` + `/discover` + `/discover/:event_slug/:offer` | Listed+published offers on a payable public venture. Neutral order only. Cards link to `/b/:slug` with no query string so checkout cannot be passed a price. Deep link 404s anything not in the shop window; `/pay/` is untouched so unlisted private links still work. | `app/controllers/fuime/discover_controller.rb`, `app/views/fuime/discover/`, `config/routes.rb` |
| `Fuime::Offer#in_discover_window?` and `.in_discover_window` | One place for listed+published+venture gates. `#accepts_payments?` stays in Ruby, same reason as the directory. | `app/models/fuime/offer.rb` |
| Discover added to `INDEXABLE_CONTROLLER_PATHS` | Same allowlist as `/directory`. | `app/controllers/application_controller.rb` |
| Footer link | How a founder finds the page. Not a homepage promo. | `app/views/application/_footer.html.erb` |

Specs: `spec/requests/fuime_discover_spec.rb`.

## 2026-09-10 — API key create reveals the plaintext without a reload

Turbo intercepts `form_with` (including with `local: true`). Create minted the
key and rendered HTML 200 with `@fresh_key`, but those POSTs send
`Accept: text/vnd.turbo-stream.html` first. Turbo does not apply a 200 HTML
document as a page visit the way a full-page POST would, so the operator saw
no new row and no secret. Reloading GET `/developer` listed last4 only —
correct for stored keys, and the one-time plaintext was already gone.

`#create` now `respond_to` HTML (same reveal-in-this-response, still no flash
cookie) and `turbo_stream` (banner + redacted list + empty form). Copy uses
the existing clipboard Stimulus controller; it does not log the secret.

| Change | Why | Files |
|---|---|---|
| `respond_to` html + turbo_stream on `#create` | A Turbo form submit must get a stream, or the one-time plaintext never reaches the page. HTML stays first so `*/*` (controller specs) does not pick the stream by accident. Secret still never travels in flash/cookie. | `app/controllers/fuime/api_keys_controller.rb` |
| `create.turbo_stream.erb` plus keys/form/reveal partials | Stream updates the list (redacted) and paints the copyable reveal without a navigation. Subsequent GET of index has no `@fresh_key`. | `app/views/fuime/api_keys/` |
| Events nav on the developer page | Every other venture page renders `events/nav`; this one did not, so it rendered outside the org shell. | `app/views/fuime/api_keys/index.html.erb` |
| `data-turbo-temporary` on the reveal card | Turbo snapshots the page after the stream. Back-navigation would restore the plaintext even though GET index cannot. Same attribute the flash already uses. On the card, not the wrapper — the wrapper is the stream target. | `app/views/fuime/api_keys/_fresh_key.html.erb` |
| Turbo create examples on the controller spec and F-08 | The HTML example still holds. The stream example is the path a browser actually takes. | `spec/controllers/fuime/api_keys_controller_spec.rb`, `spec/requests/fuime_security_review_fixes_spec.rb` |

## 2026-09-10 — Parent invite accept checkbox + invite email deliverability

The emailed parent could not accept: `guardianships/show` only rendered the
agreement checkbox when `#activation_blockers` was empty. After the 18+ claim
moved onto that checkbox (settings can no longer produce `adult_18_plus`),
every ordinary invite — stub user, or parent who ticked 13+ while setting a
name — still had the "tick the box below" blocker, so the form that would
clear it was omitted. The page pointed at "Update my details", a dead end.

`#activation_blockers` / `#accept!` stay fail-closed. The view now uses
`#structural_activation_blockers` and `#can_present_accept_form?` so the
18+ line does not hide its own control. Stray `data-controller="accordion"`
(no targets; Stimulus error on connect) removed. Accept form is a full-page
POST (`data-turbo="false"`).

Invite mail: Reply-To `support@fuime.com`, explicit text part, subject no
longer reads like "sign their account", visible pasteable URL. From stays
`no-reply@<domain>` because Resend is documented against that mailbox.

Out of app (already in LAUNCH_SPEC §3.4; not inventable from this repo):
verify `fuime.com` in Resend; SPF, DKIM, and DMARC must pass, or inbox
placement will stay poor no matter what the template says.

| Change | Why | Files |
|--------|-----|-------|
| `#structural_activation_blockers` + `#can_present_accept_form?` | Show the accept checkbox when the only remaining claim is the 18+ tick the box itself records | `app/models/guardianship.rb`, `app/views/guardianships/show.html.erb` |
| Reply-To, text parts, calmer subject, pasteable URL | In-app deliverability: multipart, replyable, not phishing-shaped | `app/mailers/guardianship_mailer.rb`, `app/views/guardianship_mailer/` |
| Render / mailer / family-flow specs | Cover the stub-parent UI and the success path the founder hit | `spec/controllers/guardianships_render_spec.rb`, `spec/mailers/guardianship_mailer_spec.rb`, `spec/models/guardianship_spec.rb`, `spec/requests/family_signup_flow_spec.rb` |

## 2026-09-10 — Admin waiver of the parent/guardian gate

An admin must be able to let one person through without a real parent accept
(support, demos) without weakening the default. The gate is
`User#needs_guardian?` — session filter, `Event::Application#activation_blockers`,
EventPolicy, payout setup. A named waiver on the user (who / when / notes)
clears that predicate. It does not fabricate a guardianship.

UI: `/users/:id/admin` Guardianship panel — "Waive guardian requirement" /
"Restore guardian requirement". Admin only (not auditor, not the user). Columns
are not in `user_params`.

| Change | Why | Files |
|--------|-----|-------|
| `guardian_requirement_waived_*` on users | Audited, reversible bypass for one person. Column + concurrent index first; FK added unvalidated then validated (same lock-avoidance as `revoked_by` on guardianships) | `db/migrate/20260910150000_add_guardian_requirement_waiver_to_users.rb`, `db/migrate/20260910150001_add_guardian_requirement_waived_by_foreign_key_to_users.rb`, `db/migrate/20260910150002_validate_guardian_requirement_waived_by_foreign_key_on_users.rb` |
| `#needs_guardian?` honors the waiver | One predicate; every consumer follows | `app/models/user.rb` |
| Activation / payout / apply fields use `#needs_guardian?` | Stop duplicating the check so a waiver cannot be half-applied | `app/models/event/application.rb`, `app/models/event.rb` |
| Admin actions + panel | The surface Rushmore actually uses | `app/controllers/users_controller.rb`, `app/views/users/_admin_guardianship.html.erb`, `app/policies/user_policy.rb`, `config/routes.rb` |

## 2026-09-10 — G3: pricing truth (marketing + /billing match Plan)

fuime.com sold Pro at $15/mo + 4%. The app charges **$19.99/mo + 7%** (same
take-rate as Free). Pro unlocks unlimited ventures and API keys — not a cheaper
fee. Stripe Billing creates `fuime_monthly_<cents>` from
`Event::Plan::Pro#monthly_fee_cents`; there is no unused $15 Pro price to
adopt. Marketing and `/billing` now state the Plan. `LAUNCH_SPEC` §4.1 no
longer claims a disabled Pay button or an uncollected 4% fee.

| Change | Why | Files |
|--------|-----|-------|
| Marketing Free / Pro / Founders at live numbers | Parents who read fuime.com were being sold a plan Checkout does not charge | `site/index.html`, `site/pricing.html`, `site/parents.html`, `site/site.js`, `site/docs/BRIEF.md` |
| `/billing` + family-plan banner stop saying "drops to 7%" | Same take-rate as Free; the product is a second venture + API keys | `app/views/fuime/billing/show.html.erb`, `app/views/event/applications/_family_plan_banner.html.erb` |
| `Event::Plan::{Free,Pro}` comments + descriptions | Header comments still narrated a 4% family discount | `app/models/event/plan/free.rb`, `app/models/event/plan/pro.rb` |
| Specs pin $19.99, 7%, unlocks, and reject $15+4% on the site | So the next copy pass cannot re-lie | `spec/fuime_marketing_pricing_spec.rb`, `spec/requests/fuime_billing_spec.rb`, `spec/models/event/plan_pricing_spec.rb` |
| `LAUNCH_SPEC` §4.1 / §3.1; walkthrough billing steps | Those docs still said Pay was disabled and Pro cut the fee to 4% | `docs/fuime/LAUNCH_SPEC.md`, `docs/fuime/TESTING_WALKTHROUGH.md` |

## 2026-09-10 — G2: Cohorts in admin nav + admit runbook

`/admin/cohorts` already collapsed approve → activate → operator vetting when
a founder typed a code. The page was reachable only if you knew the URL.
Applications and Vetting were on the Organizations nav, so a complete apply
landed in those queues and stayed there. TEEN_GROWTH G2: put Cohorts on that
same nav with a live count, and write the left-to-right admit runbook where
operators already look. Did not implement G1/G3/G5/G10. Did not remove
vetting (PLATFORM_REVIEW.md: offer-level moderation is not built).

| Change | Why | Files |
|---|---|---|
| `Cohorts (Fuime)` on Organizations nav | Operators open the nav, not a remembered URL. Live count is `Fuime::Cohort.live`. `:tasks` so a Friday code lights the section badge. | `app/models/admin/nav.rb` |
| `admin/_admit_runbook` on the three queues | One page: approve → activate → vet; solo vs event. Full on Cohorts, compact on Applications and Vetting. | `app/views/admin/_admit_runbook.html.erb`, `cohorts.html.erb`, `applications.html.erb`, `operator_vetting.html.erb` |
| Nav + queue specs | Existing `Admin::Nav` spec now asserts the item, path, active state, and live badge. Request specs assert the runbook copy and the rendered nav HTML. | `spec/models/admin/nav_spec.rb`, `spec/requests/fuime_cohorts_admin_spec.rb`, `spec/requests/fuime_operator_vetting_spec.rb` |
| Pin venture name on subscriptions admin spec | Unrelated Faker apostrophe flake (`O'Conner`) escaped in HTML; same pin already used on operator vetting. | `spec/requests/fuime_subscriptions_admin_spec.rb` |

## 2026-09-10 — Isolate connect_settlement_sweep_spec from HcbCode collision

CI shard 1 failed on `settles a refund reversal…` after a docs-only push:
`CanonicalTransaction#assign_ledger_item` raised unexpected because the
settled memo had no unique `HCB-xxxxx`. Same seed-dependent collision
already isolated in `payables_ledger_spec`. Spec-only; ledger engine
untouched.

| Change | Why | Files |
|---|---|---|
| Unique `HCB-xxxxx` on every sweep-spec `post!` memo | Settled CT gets its own short_code instead of colliding with a leftover Ledger::Item | `spec/services/fuime/connect_settlement_sweep_spec.rb` |

## 2026-09-10 — G1 waitlist → login-ready invite

The marketing waitlist wrote Redis and an admin CSV. Site copy promised
"one email when it's your turn" and nothing sent it. Admins can now invite
a person or the next N oldest uninvited addresses. That creates a User
(`creation_method: :waitlist` if new), mails a 14-day `signed_id` login
link, and stamps `invited_at` / `invited_by` / optional `cohort_code` on
the existing Redis hash. Clicking the link marks the email factor on a
real `Login` via `ProcessLoginService#process_signed_email_link` and
finishes through the same session rules as `LoginsController` (2FA still
applies). Optional live cohort is resolved with `Fuime::Cohort.for_code`
and prefilled on the application from the session or the Redis stamp.

Site capture copy now says the email is a login link, sent when it's
their turn — not on the public POST.

Not G5 (guardian reminders) or G10 (webhooks). Not G2/G3.

| Change | Why | Files |
|--------|-----|-------|
| Invite stamp on waitlist Redis hashes | Admit without inventing signups the site did not capture | `app/services/fuime/waitlist_roster.rb` |
| `WaitlistInviteService` + `WaitlistMailer` | The promised "you're in" email, with a working login URL | `app/services/fuime/waitlist_invite_service.rb`, `app/mailers/waitlist_mailer.rb`, `app/views/waitlist_mailer/` |
| Admin invite / invite_next | Ops action on `/admin/waitlist` | `app/controllers/admin/waitlist_controller.rb`, `app/views/admin/waitlist/index.html.erb`, `config/routes.rb` |
| `WaitlistInvitesController` | Public token link → existing Login/session path | `app/controllers/waitlist_invites_controller.rb` |
| `creation_method: :waitlist` | Audit how the user got here; no schema change | `app/models/user.rb` |
| Application cohort prefill | Natural use of the existing cohort model | `app/controllers/event/applications_controller.rb` |
| Site waitlist copy | Stop promising a mail we did not send; describe the login link | `site/index.html`, `site/pricing.html`, `site/parents.html`, `site/start.html`, `site/start-scroll.html`, `site/docs/BRIEF.md` |

## 2026-09-10 — G5: guardian invite day-3 / day-6 reminders + stale queue

The invite was one email and a 7-day token. Under MoR a teen can sell without
a parent and cannot get paid until guardianship is active, so a forgotten
inbox is a stranded payout. TEEN_GROWTH G5 / ADMIN_OPS_QUEUES §3: scheduled
reminders at ~day 3 and ~day 6 for still-pending, still-live tokens, and an
admin queue for pending rows older than 7 days. Did not implement G10. Did
not redo G1/G2/G3.

Reminders reuse `invite_token`. They do not call `#resend_invite!`, which
mints a new token and resets the clock — that stays the ops / family verb
for an expired link.

| Change | Why | Files |
|---|---|---|
| `invite_day3_reminded_at` / `invite_day6_reminded_at` + status/sent index | Idempotent daily job; cheap stale badge count | `db/migrate/20260910180000_add_invite_reminder_timestamps_to_guardianships.rb`, `app/models/guardianship.rb` |
| `#send_invite_reminder!` + `.stale_pending` / `.due_for_invite_reminder` | Same token; skip accepted / revoked / expired | `app/models/guardianship.rb` |
| `GuardianshipMailer#invite_reminder` | Day-3 nudge / day-6 last reminder; multipart + Reply-To like `#invite` | `app/mailers/guardianship_mailer.rb`, `app/views/guardianship_mailer/` |
| `Fuime::GuardianInviteReminderJob` daily 13:00 UTC | Parent-hour mail; L7 does not apply (adult recipient) | `app/jobs/fuime/guardian_invite_reminder_job.rb`, `config/schedule.yml` |
| `/admin/guardianships` + nav + admin_tools | Stale queue; resend reuses existing action; verifications tab is consent record only (L4) | `app/controllers/admin_controller.rb`, `app/views/admin/guardianships.html.erb`, `app/models/admin/nav.rb`, `app/helpers/static_pages_helper.rb`, `config/routes.rb` |
| Specs + how-to-test | Model / job / mailer / request / nav | `spec/models/guardianship_spec.rb`, `spec/jobs/fuime/guardian_invite_reminder_job_spec.rb`, `spec/mailers/guardianship_mailer_spec.rb`, `spec/requests/fuime_guardianships_admin_spec.rb`, `spec/models/admin/nav_spec.rb` |

## 2026-09-11 — Under MoR, stop Connect onboarding and Connect money-out

Production is merchant-of-record. Connect screens were already redirected
from the nav and `/payments/setup`, but accepting a guardianship still
provisioned a connected account, `/payments/verify` still rendered KYC,
and Payouts still offered "Ask my guardian" → `Stripe::Payout` on an
account MoR never creates. The only bank path under MoR is Plaid at
`/:slug/payout-method`. Code left in place (Rule 2); gated on
`FEATURE_MERCHANT_OF_RECORD`. No originator, no Stripe/Plaid env change.

| Change | Why | Files |
|---|---|---|
| Job + onboarding service refuse account create | A guardianship accept must not open a live connected account | `app/jobs/fuime/provision_connect_account_job.rb`, `app/services/fuime/connect_onboarding_service.rb` |
| Requirement-collection + payout writes redirect | Leftover Connect KYC and "Ask my guardian" / Approve-and-send | `app/controllers/fuime/requirement_collections_controller.rb`, `app/controllers/fuime/payouts_controller.rb` |
| `PayoutService` refuses under MoR | Belt: leftover connected account must not send a Stripe payout | `app/services/fuime/payout_service.rb` |
| Policy hides Connect setup predicates | Leftover links that read `setup_payments?` / `payment_setup_status?` | `app/policies/event_policy.rb` |
| Specs for the gated paths | Job, service, request, controller, policy | `spec/jobs/fuime/provision_connect_account_job_spec.rb`, `spec/services/fuime/connect_onboarding_profile_spec.rb`, `spec/services/fuime/payout_service_spec.rb`, `spec/requests/fuime_connect_screens_retired_spec.rb`, `spec/controllers/fuime/payouts_controller_spec.rb`, `spec/controllers/fuime/requirement_collections_controller_spec.rb`, `spec/policies/event_policy_payment_setup_spec.rb` |

## 2026-09-11 — Marketing + legal copy: MoR, live payments, Ninth Street Labs seller

User-facing copy on fuime.com (`site/`) and app.fuime.com legal/chrome pages now
matches production: Ninth Street Labs, LLC is the seller of record (Fuime is the
brand). Status line is `Private beta · live payments. Ninth Street Labs, LLC
(Fuime) is the seller of record.` Connect-era "parent owns the Stripe account /
never in the flow of funds" and "test mode / no real money" claims are gone.
Guardian agreement §5 is a new versioned partial (`2026-09-11-v3`).

| Change | Why | Files |
|---|---|---|
| Marketing + app legal/footer copy | Site described Connect + test mode; production is MoR + live Checkout | `site/*.html`, `app/views/static_pages/*`, `app/views/application/_footer.html.erb`, `app/views/fuime/*` |
| Guardian agreement v3 | Do not rewrite signed v2; §5 now states seller / legal payee / payable | `app/views/guardianships/agreements/_2026_09_11_v3.html.erb`, `app/models/guardianship.rb` |
| Shared status/ownership helpers | One seam for the seller sentence | `app/helpers/fuime_helper.rb` |
| Checkout + sold-by merchant name | Receipts/Checkout said "sold by Fuime"; storefront said Fuime LLC | `app/services/fuime/payment_link_service.rb`, `app/views/fuime/_seller_of_record.html.erb`, `app/views/layouts/fuime_payment_page.html.erb` |
| School payment-setup leftover | `institutionally_sponsored?` still said the school "will own that account" | `app/views/fuime/payment_setups/*`, `app/views/fuime/payouts/index.html.erb`, `app/views/fuime/payout_methods/show.html.erb`, `app/models/event/plan/school.rb` |

## 2026-09-10 — G10: MoR Checkout webhook posts the first sale

Production is merchant-of-record. A successful storefront Checkout must appear
on the venture ledger or the founder churns. `PaymentWebhookHandler` already
posted `payment_intent.succeeded` and **ignored** `checkout.session.completed`
so the two events (different object ids) would not double-post. A Stripe
endpoint that only ticks Checkout events — a normal Dashboard default — then
wrote nothing.

Either success event now posts; the ledger key is always the PaymentIntent id
(`amount_total` on the session, because a session has no `amount_received`).
Unpaid and `mode: subscription` sessions are skipped (family-plan Billing is
`SubscriptionWebhookHandler`). `Fuime::MissedMorPaymentSweep` replays succeeded
platform PIs that never arrived. Runbook: `docs/fuime/MOR_WEBHOOK_PASS.md`.

Did not redo G1–G5. Did not change Connect recorders or the ledger engine.

| Change | Why | Files |
|---|---|---|
| Post `checkout.session.completed` / `async_payment_succeeded` keyed on the PI | First sale must land even when only Checkout events are registered | `app/services/fuime/payment_webhook_handler.rb` |
| `MissedMorPaymentSweep` | Recover a dropped webhook without double-posting | `app/services/fuime/missed_mor_payment_sweep.rb` |
| `fuime:mor_webhook_pass` rake + runbook | `stripe listen` at `/fuime/webhooks/stripe`, charge, backfill, settle | `lib/tasks/fuime_mor_webhook_pass.rake`, `docs/fuime/MOR_WEBHOOK_PASS.md` |
| Handler + HTTP + sweep specs | Session alone, twin events, unpaid/subscription skip, signed endpoint, backfill | `spec/services/fuime/payment_webhook_handler_spec.rb`, `spec/requests/fuime_mor_checkout_ledger_spec.rb`, `spec/services/fuime/missed_mor_payment_sweep_spec.rb` |
| Stub `Rails.error.unexpected` in `connect_settlement_sweep_spec` | Pipeline CT memo short_code ≠ grouping HcbCode; the report raises in test and flakes shard 2 | `spec/services/fuime/connect_settlement_sweep_spec.rb` |
| Pin founder name on cohorts admin roster spec | Faker apostrophe (`O'Keefe`) escapes in HTML; same pin as subscriptions / operator vetting | `spec/requests/fuime_cohorts_admin_spec.rb` |

## 2026-09-11 — Demo sandbox: one cast to click every flow

Rushmore had almost no real users and no single way to exercise waitlist,
guardianship, waive, admit, vetting, MoR checkout, billing, and the admin
queues without inventing people each time. Existing Maya / playground /
`stripe_pass` / `mor_webhook_pass` seeds each cover a slice.

`Fuime::DemoSandbox` seeds a marked cast (`demo+…@fuime.test`,
`creation_method: :demo`). Rake + `/admin/demo` (hidden when Stripe is
live). Reset deletes only that cast. No Stripe objects, no fake live
money. Walkthrough rewritten as the 15-minute path.

Did not change the ledger engine, Maya/playground scripts, or production
credentials.

| Change | Why | Files |
|---|---|---|
| `creation_method: :demo` | Mark sandbox users without a migration | `app/models/user.rb` |
| `Fuime::DemoSandbox` + `fuime:demo:*` | Idempotent seed / scoped reset / login codes / reminder / smoke | `app/services/fuime/demo_sandbox.rb`, `lib/tasks/fuime_demo.rake` |
| `/admin/demo` + nav | Roster + mint codes; off when Stripe is live | `app/controllers/admin/demo_controller.rb`, `app/views/admin/demo/show.html.erb`, `app/models/admin/nav.rb`, `app/helpers/static_pages_helper.rb`, `config/routes.rb` |
| Specs + walkthrough | Seed/reset contract; request smoke of every queue | `spec/services/fuime/demo_sandbox_spec.rb`, `spec/requests/fuime_demo_sandbox_smoke_spec.rb`, `spec/models/admin/nav_spec.rb`, `docs/fuime/TESTING_WALKTHROUGH.md` |

## 2026-09-11 — Demo sandbox: living checklist + Become

Rushmore needed one command and a page he could click in 15 minutes, not a
second markdown copy of the same path. Become uses the existing
`UsersController#impersonate` (admin only) — no magic-code fight, no new
production login door.

`rake fuime:demo` is reset + seed + banner. `/admin/demo` is the checklist.
Specs lock `CHECKLIST_IDS` and walk every href as the right persona.

Did not touch Lightspark, the ledger engine, or live Stripe.

| Change | Why | Files |
|---|---|---|
| `setup!`, `checklist`, `banner`, `CAST_PEOPLE` | One source for the cast and the 15-minute path | `app/services/fuime/demo_sandbox.rb` |
| `rake fuime:demo` | The one command | `lib/tasks/fuime_demo.rake` |
| `/admin/demo` Reset + seed + Become | Click-through without minting codes | `app/controllers/admin/demo_controller.rb`, `app/views/admin/demo/show.html.erb`, `config/routes.rb` |
| Checklist lock + persona walk | So the demo cannot rot | `spec/services/fuime/demo_sandbox_spec.rb`, `spec/requests/fuime_demo_sandbox_smoke_spec.rb` |
| Walkthrough slimmed to a pointer | Prefer the living page over scattered docs | `docs/fuime/TESTING_WALKTHROUGH.md` |

## 2026-09-11 — Demo reset after the advertised path

`rake fuime:demo` after checkout / billing / waive / Solo admit could FK-fail
(the same class of bug as CI shards 5 and 8 on `c81ce1ed`). Reset now deletes
the demo ledger graph in FK order, drops sandbox subscriptions, clears
`guardian_requirement_waived_by_id`, and includes Solo-admit ventures.
Mint/remind use `guard_write!`; remind only touches demo guardianships.
Ledger engine internals untouched.

| Change | Why | Files |
|---|---|---|
| Demo money/subscription/waive teardown | So reset survives the 15-minute path | `app/services/fuime/demo_sandbox.rb` |
| Reset leftover + write-guard specs | Lock the advertised path | `spec/services/fuime/demo_sandbox_spec.rb` |

## 2026-09-11 — Teen onboarding + multi-screen offer wizard

HCB approve+activate parked founders on "Waiting on Fuime" until an admin
clicked. Fuime's publish gate is vetting. `Fuime::FounderAdmission` stands
the venture up on submit without vetting. Signup/application field cuts
and a FounderProgress checklist on the teen home. Marketing primary CTA
is live signup; waitlist remains. Product creation is a five-screen
wizard; nothing in it suggests a price.

Did not touch Plaid, payout methods, Connect onboarding, `STRIPE_MODE`,
or `FUIME_DEMO_SANDBOX`.

| Change | Why | Files |
|---|---|---|
| `Fuime::FounderAdmission` | Admit on submit; do not vet | `app/services/fuime/founder_admission.rb`, `app/models/event/application.rb` |
| Signup + application field cuts | Fields the system does not need | `app/views/users/edit.html.erb`, `app/views/event/applications/*` |
| FounderProgress on home/venture | Founders could not see the checklist | `app/services/fuime/founder_progress.rb`, `app/views/fuime/_founder_progress.html.erb` |
| Marketing primary CTA → `/signup` | Waitlist was the only door | `site/index.html`, `site/pricing.html`, `site/parents.html`, `site/server.js` |
| Offer wizard | One jammed page → what/price/storefront/review/share | `app/controllers/fuime/offers_controller.rb`, `app/views/fuime/offers/wizard/` |

## 2026-09-11 — Draft while unvetted; publish still reviewed

Teens land in the venture on submit. They can draft offers through the
wizard without a human. Going live still requires operator vetting
(suspended still freezes). Founder-facing copy asks them to add something
to sell, then says we'll do a quick review before they go live.

| Change | Why | Files |
|---|---|---|
| `activate_event!` keeps `self.event` | AASM after-callback save was orphaning the new venture | `app/models/event/application.rb` |
| Submit-only admit flag + `event_id` blocker | Auto-admit must not fire on factory/admin aasm writes; ghost Events must not look like a business | `app/models/event/application.rb` |
| Applicant may be Event POC | HCB required an admin POC (fiscal sponsor). FounderAdmission has no staff vouched | `app/models/event.rb` |
| No-code submit still admits (unvetted) | CohortAdmission must not vet without a voucher; FounderAdmission still creates the venture | `spec/services/fuime/cohort_admission_spec.rb` |
| Pre-create HcbCode+Ledger::Item for spec memos | Bare `HCB-xxxxx` tokens fall through to HCB-000 and flake assign_ledger_item | `spec/support/hcb_short_code_isolation.rb`, `spec/services/fuime/connect_settlement_sweep_spec.rb`, `spec/services/fuime/payables_ledger_spec.rb` |
| FounderProgress founder copy | Draft first, then review — not "waiting on Fuime" | `app/services/fuime/founder_progress.rb` |
| Selling-blockers / review copy | Same posture in the operator UI | `app/views/fuime/_selling_blockers.html.erb`, `app/views/fuime/offers/wizard/review.html.erb` |

## 2026-09-11 — Nav honesty + Playground Mode product demo

Family MoR sidebar showed an empty RECEIVE header (section proc ORed
`invoices?` / check-deposit index while `module_prefix` items were
stripped) and SPEND with only Reimbursements. Reimbursements are not
in DisabledModules on purpose, but they pay out through Column book
transfers + ACH from the HCB clearinghouse — not a live family MoR
flow. Playground was ledger-only; pitch demos need offers / wizard /
storefront / share on the same production app without flipping Stripe
to test or standing up a second Render.

| Change | Why | Files |
|---|---|---|
| Drop empty nav sections after DisabledModules filter | Empty RECEIVE/SPEND headers | `app/helpers/events_helper.rb` |
| Hide reimbursements / contractor payments unless sponsor banking | Cannot move money on MoR | `app/helpers/events_helper.rb`, `app/views/events/show.html.erb` |
| Hide Add funds unless school + connected account | Admin short-circuit showed it on Fuime HQ | `app/helpers/events_helper.rb` |
| `EventPolicy#invoices?` false | Close the overview the way donations were closed | `app/policies/event_policy.rb` |
| Playground may publish listings; checkout mocks | Product click-through, never live Stripe | `app/models/fuime/offer.rb`, `app/models/event.rb`, `app/controllers/fuime/checkouts_controller.rb` |
| `Fuime::Playground` + `/admin/playground` | Seed + Become while Stripe is live | `app/services/fuime/playground.rb`, `app/controllers/admin/playground_controller.rb` |

## 2026-09-11 — Onboarding Phase A: copy and routing (docs/fuime/ONBOARDING_PLAN.md §5)

Both onboarding flows were traced on `main` (plan §1–§2) and the copy the teen
and the parent read did not describe the product that runs. Production is
merchant-of-record: a teen can set up and, once Fuime's human vetting approves
the venture, sell before a parent has accepted; the guardian gates payouts,
which run as a weekly admin-approved `Fuime::PayoutBatch`. The site, the signup
page, the guardian invite, the accept page, the agreement and the FAQ all still
said some mix of "test mode / no real money", "parked until a guardian",
"activate their account", "you approve every payout" and "can no longer operate
a business". Phase A makes every one of those sentences true, removes the
fields signup did not need, sends the two emails the copy already promised, and
gives a parent a way out of an expired link. No ledger, model schema or money
path changed. Every sentence that differs between MoR and Connect branches on
`::Fuime::Features.merchant_of_record?`; the versioned agreement and the static
site cannot branch and are written to be true under both.

| Change | Why | Files |
|---|---|---|
| Site (merged onto #99's legal copy — Ninth Street Labs, LLC as seller of record, guardian as legal payee): `/get-started` (307 → app `?signup=true`) is the canonical CTA; `/start`, `/signup` 307 to the same target; front door `start.html` + `start-scroll.html` + index/parents/pricing carry "Start your business" → `/get-started` and "Log in"; waitlist forms kept (Rule 2) but relabelled for schools/teachers/cohorts with `*-cohort` data-sources; every "early access / your turn / test mode / no real money / Connect plan" sentence rewritten to MoR facts; no price changed | The app is open; the primary CTA was a queue. `/start` had served a cacheable 308 → `/`. L8 | `site/server.js`, `site/start.html`, `site/start-scroll.html`, `site/index.html`, `site/parents.html`, `site/pricing.html`, `site/site.js`, `site/sitemap.xml`, `site/docs/BRIEF.md`, `site/test/server.test.mjs`, new `spec/fuime_marketing_copy_spec.rb` |
| Signup page (`?signup=true`) reads "Start your business on Fuime" with a MoR/Connect sub-line ("sell as soon as Fuime approves your business — a parent or guardian signs off before you get paid") | Sign-up was the sign-in page with a different `<title>` | `app/views/logins/new.html.erb`, `spec/controllers/logins_controller_spec.rb` |
| Onboarding profile form asks name, optional preferred name, 13+ only; phone, profile picture, intl-tel-input, verify-phone modal and the dead `onsubmit` leave the onboarding branch (settings branch keeps them, minus client-side `required` on phone); h1 "What should we call you?", button "Let's go"; terms clause branches ("before you can get paid" / "before you can run a business") | Phone was HTML-required and read nowhere before a first sale; a phoneless user was then browser-blocked from saving any setting | `app/views/users/edit.html.erb`, `app/assets/javascripts/phone_input.js` (guard missing `#phone_raw`), `spec/controllers/fuime/onboarding_terms_spec.rb` |
| `LoginsController#complete` and `WaitlistInvitesController#after_waitlist_login_path` send a user to the profile form only when `full_name` is blank (upstream: name OR phone) | Otherwise every phoneless user bounces to the form on every login; matches `User#onboarding?` | `app/controllers/logins_controller.rb`, `app/controllers/waitlist_invites_controller.rb`, `spec/requests/family_signup_flow_spec.rb`, `spec/requests/fuime_waitlist_invite_spec.rb` |
| Guardian invite email rewritten (subject "{Teen} started a business — they need a parent to sign off"; venture name from latest Event/Application; MoR: "can keep going without waiting on you. They can't be paid until you sign"; no-SSN/ID/payment line MoR-only); reminders share the body; `#accepted` to the teen no longer says "fully activated" under MoR | The reason to act was only in the day-3/6 reminders; the first email promised notifications and a tax summary that do not exist | `app/mailers/guardianship_mailer.rb`, `app/views/guardianship_mailer/{invite,invite_reminder,accepted}.{html,text}.erb`, `spec/mailers/guardianship_mailer_spec.rb` |
| `/guardian/new`: no "Almost there!" / "fully activated"; MoR: "You can keep setting up. Your parent or guardian signs before you get paid."; create flash split the same way | False under MoR | `app/views/guardianships/new.html.erb`, `app/controllers/guardianships_controller.rb` |
| Accept page: H1 "{Teen} needs a parent to sign off[ on {Venture}]", three true bullets (MoR: "Nothing is paid out until you've accepted and set up where the money goes"), button "I agree", note adds "This is not an identity check"; checkbox label and agreement partial byte-for-byte unchanged | "Agree & activate their account" and "you approve every payout" are false under MoR (weekly batch, admin-approved) | `app/views/guardianships/show.html.erb`, `spec/controllers/guardianships_render_spec.rb`, `spec/requests/family_signup_flow_spec.rb` |
| Footer disclosure no longer hidden on `/guardian/:token`, `/guardian/new`, expired page | 12 CFR 328.102(b)(3)(ii): omission is the violation; the accept page is the reader it exists for | `app/controllers/guardianships_controller.rb`, `spec/requests/fuime/status_disclosure_spec.rb` |
| Expired link → `guardianships/expired` (410) with POST `/guardian/:token/renew` (token is the credential; `Guardianship#resend_invite!`, 10-minute `RENEW_COOLDOWN`); accepted/revoked keep the generic message | Parent had no recovery path | `app/controllers/guardianships_controller.rb`, `config/routes.rb`, new `app/views/guardianships/expired.html.erb` |
| Wrong-account: renders a page (403) with the redacted invited address and "Sign out and open the link again" (`users#logout`) | Flash + bounce to a teen dashboard | `app/controllers/guardianships_controller.rb`, `app/views/guardianships/show.html.erb` |
| `/billing`: an invited-but-unsigned guardian is told to accept first (that is what sets `known_adult?`) and linked to `/guardian` | Was told "ask your parent" | `app/controllers/fuime/billing_controller.rb`, `app/views/fuime/billing/show.html.erb`, `spec/requests/fuime_billing_spec.rb` |
| Revoke copy (controller flash, guardian index/record confirms, admin confirm) split: MoR "No money will be paid out … until a parent or guardian is on the account again"; Connect keeps "can no longer operate" | `User#permitted_to_operate_business?` is `true` under MoR; revocation re-arms `Event#payout_setup_blockers` | `app/controllers/guardianships_controller.rb`, `app/views/guardianships/{index,record}.html.erb`, `app/views/users/_admin_guardianship.html.erb`, `app/models/guardianship.rb` (comment) |
| New `Fuime::VettingMailer#approved` / `#reinstated` to manager-or-above organizers; `Event#record_vetting_decision!` enqueues one only on a transition INTO approved (reinstated when coming from suspended), after commit because `Fuime::CohortAdmission` calls it inside the cohort lock | `_selling_blockers` has promised "We'll email you when yours is approved" since vetting shipped; nothing sent it | `app/mailers/fuime/vetting_mailer.rb`, `app/views/fuime/vetting_mailer/*`, `app/models/event.rb`, `spec/mailers/fuime/vetting_mailer_spec.rb`, `spec/models/event_operator_vetting_spec.rb`, `spec/services/fuime/cohort_admission_spec.rb`, `spec/mailers/previews/fuime/vetting_mailer_preview.rb` |
| `Event::ApplicationMailer#activated` body: Add what you sell → Share your storefront (`/b/:slug`) → guardian line gated on `needs_guardian?` (pending → resend; none/revoked → invite; "You can sell now" only when `accepts_payments?`) → "Fuime is reviewing … by hand … We'll email you" while unvetted; team invite last, roles named via `RolesHelper` | Upstream led with team invites; vetting was never mentioned | `app/views/event/application_mailer/activated.html.erb`, new `spec/mailers/event/application_mailer_spec.rb` |
| Guardian agreement **v4** (`2026-09-11-v4`, new partial; v1/v2/v3 untouched — main's `2026-09-11-v3` shipped the same day and may have been signed): L5 standing disclosure in §5 (sentence 4 adapted — "opened" dropped, addressed to the signer — reason in the header); Connect-only §5 sentences removed; §2/§4 gate payouts not "create or run"; school and admin-waiver exceptions stated once in §5; §4 says a payout already scheduled or released may still be sent; "balances" dropped; Terms pointer softened | L5 on the one document a parent signs; L8 — v2 described Connect | `app/views/guardianships/agreements/_2026_09_11_v4.html.erb`, `app/models/guardianship.rb` (`CURRENT_AGREEMENT_VERSION`), `spec/models/guardianship_agreement_spec.rb` |
| `/guardian-agreement` wrapper and `/faq` no longer say withdrawal means "can no longer operate a business"; FAQ: guardian gates payouts under MoR, fee read from `Event::Plan::Free::REVENUE_FEE` (was a 5% fallback constant), family plan fee from `Event::Plan::Pro`, "balances" dropped, standing disclosure verbatim, "During the beta" removed | L8 on public pages | `app/views/static_pages/guardian_agreement.html.erb`, `app/views/static_pages/faq.html.erb`, `spec/requests/fuime/legal_pages_spec.rb` |

Not touched, still false under MoR, needs the founder/counsel (G19): `app/views/static_pages/terms.html.erb` beta banner ("no real money moves through Fuime"), §3 bullet, §10 ("can no longer operate"), and §8's seller name vs `legal_entity_name`. v3 links to the Terms only for refunds and disputes so as not to vouch for the rest.

## 2026-09-11 — Playground ledger honesty + Fuime service fee copy

Prod pitch showed invented card spend (Maya cannot spend — Issuing off,
reimbursements hidden) and a pending −$31.73 labeled **Fiscal
sponsorship**. That line is HCB FeeEngine accruing Standard's 5% on
seeded income, not a second product. Refresh now wipes the mock ledger
and posts lawn-job money-in only on Free (7%). Operator-facing BankFee /
pending-fee / memo copy says **Fuime service fee**. Mock-data banner
path is income + that fee only. Legal contract models untouched.

| Change | Why | Files |
|---|---|---|
| Playground LEDGER_LINES income-only; wipe+rewrite on seed | Invented spend is a lie in a pitch; prod was stuck with the old rows | `app/services/fuime/playground.rb` |
| Playground plan Standard → Free | Pending fee was 5% of collections; Free/Pro take-rate is 7% | `app/services/fuime/playground.rb` |
| Fiscal sponsorship → Fuime service fee on ledger surfaces | HCB leftover on operator-facing memos | `app/models/hcb_code/memo.rb`, `app/models/ledger/item.rb`, `app/models/raw_pending_bank_fee_transaction.rb`, `app/views/events/_pending_fee_transaction.html.erb`, `app/views/ledgers/_pending_fee_transaction.html.erb`, `app/views/hcb_codes/_icon.html.erb`, `app/services/transaction_engine/friendly_memo_service/generate.rb` |
| Mock ledger: income + 7% Fuime service fee only | Banner path implied a debit card | `app/services/mock_transaction_engine_service/generate_mock_transaction.rb` |

## 2026-09-11 — Playground demo polish (one-click start, three personas, sale on the ledger)

The pitch venture worked but was not a demo: `/admin/playground` was a seed
button and a list of links, the welcome tour had one bubble that only attached
on the Transactions page, "Become Maya → storefront Buy" was refused because
the adult-buyer rule saw a 16-year-old, and nothing showed the signup or the
parent's side. This makes the playground something one person can drive in
front of a room with no preparation. No ledger internals, no money path, no
Stripe call; the only ledger write is the same CSV import the seed uses.

| Change | Why | Files |
|---|---|---|
| Third persona **Sam** (`playground+new@fuime.test`): no name, no age answer, no venture; `Playground#reset_new_founder!` soft-deletes ventures, positions, applications and guardian invites a signup demo created and clears name/attestation by `update_columns` (both are validated as write-once for real users) | The signup itself is the first thing a room asks to see; it has to be repeatable | `app/services/fuime/playground.rb` |
| `POST /admin/playground/start` (seed + impersonate Maya → venture home) and `POST /admin/playground/fresh_founder` (reset + impersonate Sam → root → onboarding) through `SessionsHelper#impersonate_user`, the helper `users#impersonate` calls; `authorize current_user, :impersonate?` | One click to start; not a second login door — same admin-only, one-hour impersonated session | `app/controllers/admin/playground_controller.rb`, `config/routes.rb` |
| Admin page rewritten: start card, three persona cards in pitch order, server-rendered QR (`RQRCode` via `FuimeHelper#fuime_qr_svg`, since the admin bundle does not register `<qr-code>`) of the published pay link, the three-minute script, seeded-ago and ledger-line counts | Presenter's control room | `app/views/admin/playground/show.html.erb`, `app/helpers/fuime_helper.rb` |
| Playground banner → **strip** partial: Home · What you sell · Storefront · Transactions with the current stop lit, mock-data toggle kept (spec-pinned), *Exit demo* while impersonating (→ `/admin/playground`); `data-tour-step="playground_mode"` moves here from the Transactions callout | The script on every page; the tour can start from any page | `app/views/application/_playground_strip.html.erb`, `app/views/layouts/application.html.erb`, `app/views/events/transactions.html.erb`, `app/assets/stylesheets/components/_banners.scss` |
| Demo tour: five narrated bubbles (strip, What you sell, Payouts, Taxes, Team); `onlyVisible` still drops any target not on the page | One bubble that attached nowhere on Home | `app/javascript/components/tour/TourOverlay.js` |
| Checkout: `refuse_minor_buyer` skipped on a `demo_mode` venture; `complete_playground_checkout!` records the sale via `Playground#record_mock_sale!` only for the demo driver (`current_session.impersonated?` or staff), with a distinct notice | The demo's own Buy bounced the impersonated 16-year-old; "it's on the ledger now" has to be true for the driver and impossible for a stranger | `app/controllers/fuime/checkouts_controller.rb` |
| Seed: `created_at` backdated `VENTURE_AGE` (10 weeks) on first create; eight income lines over nine weeks; `public_message`; Maya's position `first_time: true` and started tours retired on every seed (Denise's stays false); extra live offers archived, the draft sample unpublished | Storefront "On Fuime since", Insights timeframes, a balance chart with a shape, first-run experience on every reset | `app/services/fuime/playground.rb` |
| `CanonicalTransaction.included_in_stats` and `CanonicalPendingTransaction.included_in_stats` also require `events.demo_mode = false` | The admin panel's "$851.12 moved through Fuime" and the funders page figure were counting the playground's sample lawn money. Reporting scope only; ingestion and mapping untouched (Rule 3) | `app/models/canonical_transaction.rb`, `app/models/canonical_pending_transaction.rb`, `spec/models/fuime/playground_stats_exclusion_spec.rb` |
| Transactions "type" filter labels the `fiscal_sponsorship_fee` filter **Fuime service fee** (both filter menus) | The row was relabelled in PR #105 but the filter that selects it still said "Fiscal sponsorship fee", which its own spec asserts against | `app/views/events/filters/_filter_menu.html.erb`, `app/views/ledgers/filters/_filter_menu.html.erb` |
| Specs | | `spec/services/fuime/playground_spec.rb`, `spec/controllers/admin/playground_controller_spec.rb`, `spec/controllers/fuime/checkouts_controller_spec.rb`, `spec/controllers/fuime/playground_mock_data_spec.rb` |

## 2026-09-11 — Freeze playground SERVICE_FEE_LABEL (Style/MutableConstant)

Rubocop CI on PR #106: interpolated string assigned to a constant. `.freeze` only; no behavior change.

| Change | Why | Files |
|---|---|---|
| `SERVICE_FEE_LABEL = "...".freeze` | Style/MutableConstant; CI / Rubocop | `app/services/mock_transaction_engine_service/generate_mock_transaction.rb` |

## 2026-09-11 — Include SessionSupport in playground checkout specs

RSpec shard 8/8 on PR #106: four Playground Mode examples called `create_session` without the helper the adjacent "signed-in buyer age" context already includes. Spec-only.

| Change | Why | Files |
|---|---|---|
| `include SessionSupport` in Playground Mode context | undefined `create_session` | `spec/controllers/fuime/checkouts_controller_spec.rb` |

## 2026-09-12 — Platform review: five P0s in money, authorization and the payouts page

Found by a multi-agent read of the whole platform (money pipeline, authorization, legal
copy, UI/flow) against `main` at `67f4d90a6`. Each was confirmed against the code and is
pinned by a spec that fails without the fix.

1. **`app/controllers/fuime/payouts_controller.rb`** — `@pending_request` used the bare
   `awaiting_approval` scope, so a weekly batch line (state `pending`, `requested_by: nil`
   by design) became "the pending request" and the view dereferenced `requested_by.name`.
   Every Wednesday from batch generation until admin approval, `/:slug/payouts` 500'd for
   the operator **and** their guardian — the one page the payables framing points at. Now
   `.person_initiated`, the scope `PayoutRequest` already documented for exactly this.
   Spec: `spec/requests/fuime_payouts_page_during_batch_spec.rb`.

2. **`db/migrate/20260912090000_add_unique_index_on_fuime_ledger_keys.rb`** — the ledger key
   `raw_pending_donation_transactions.donation_transaction_id` had **no index at all**, and
   idempotency was a `find_row` check standing outside the transaction that inserts. Stripe
   sends `checkout.session.completed` and `payment_intent.succeeded` for one sale
   milliseconds apart, both keyed to the PaymentIntent, and production Puma serves them on
   different threads — so one sale (and its 7% fee) could post twice, overstating what Fuime
   owes and paying the operator for a sale that happened once. Adds a partial unique index
   over Fuime's own `fuime_%` key space only (upstream HCB donation rows keep their existing
   behaviour, Rule 3), plus a `varchar_pattern_ops` index for the `LIKE 'fuime_…%'` prefix
   scans behind `PayablesLedger` and `ConnectSettlementSweep`.
   `Fuime::PaymentWebhookHandler#already_recorded` turns the loser's violation back into the
   winner's row, and both posting transactions are now `requires_new: true` so the rescue
   works when something wraps them.

3. **`app/services/fuime/payment_webhook_handler.rb`** — `charge.amount_refunded` is Stripe's
   **cumulative** total, and it was booked as if it were this refund. A second $30 refund on a
   $100 sale arrived as 70 and posted -$60 on top of the first -$40: **$100 taken off a
   teenager's earnings for $70 actually refunded.** The existing specs could not see it
   because both ended on a *full* refund, which the outstanding cap rescues either way. Now
   subtracts what this kind has already booked (`VentureLedger.reversed_cents_for(id, kind:)`),
   with the outstanding balance still capping the result, and without netting a chargeback
   against an earlier refund.

4. **`app/models/guardianship.rb`** — every guardian age check asked `guardian.is_minor?`,
   which reads a birthday; signup stopped collecting birthdays on 2026-08-20, so the check
   was true only of a population that no longer exists. Teen A could name classmate B as
   guardian, B ticks the 18+ box, `attest_adult_18_plus!` overwrites B's own minor
   attestation — B's venture then needs no guardian either, and A has cleared the L2 payout
   gate. Two founders at one cohort event, about a minute. Now refused by
   `Guardianship.signed_up_as_a_young_founder?` (13+ attested **and** has a venture or is
   somebody's ward) in both the validation and `structural_activation_blockers`, so the
   invite, the create and the accept form are all closed. The ordinary parent path — an
   account that only ever ticked 13+ at signup — still works, and is specced.

5. **`app/policies/event_policy.rb`** — five school branches read "the responsible party is a
   manager (the guide or business office)" and called `manager?`, which resolves through
   `Event#ancestor_ids` — a list that begins `[id]`. Every founder is a manager of their own
   venture (`activate_event!` invites with `role: :manager`; the column defaults to manager),
   so on a School-plan venture **the student passed every check written for the school**:
   connect the payout destination, decide the payout, settle it, grant themselves award
   money, and issue a card whose liability the school carries. The guardian requirement
   cannot catch it — `payout_setup_blockers` deliberately skips the guardian on an
   institutionally sponsored venture, because the school branch *replaces* the L2 gate.
   New `EventPolicy#school_manager?` reads authority from the institution node and above,
   never from what hangs below it (the school's own pages still work, which a first attempt
   broke). `spec/support/school_tree.rb#create_student` was `:member` — a shape no real path
   produces — which is why the suite could not see any of this; it is now `:manager`, and
   that change alone surfaced the cards instance.

Files: `app/controllers/fuime/payouts_controller.rb`, `app/services/fuime/payment_webhook_handler.rb`,
`app/services/fuime/venture_ledger.rb`, `app/models/guardianship.rb`, `app/policies/event_policy.rb`,
`db/migrate/20260912090000_*`, `db/schema.rb`, `spec/support/school_tree.rb`, and four specs.
Nothing in the ledger engine was touched (Rule 3); no migration was edited (Rule 5).

## 2026-09-12 — Platform review: login-code brute force, a dead rate limit, and a contract that understated the fee

Same review as the entry above; this is the security and legal-copy half.

6. **`app/services/login_code_service/request.rb` + `config/initializers/rack_attack.rb`** —
   login is a six-digit emailed code, and two things made it weak at once.
   `LoginCode.active` is every unused code from the last fifteen minutes, so each request
   **added** a working key rather than replacing one (initiation is throttled at 5/20s per
   IP, so ~225 codes could be live against one account); and nothing throttled
   `POST /logins/:id/complete`, which re-renders the form on a wrong code — the only limiter
   was the generic 1000-per-5-minutes anti-scraper ceiling. Inherited from upstream, but
   these accounts now hold a venture's ledger and, for a guardian, the payout destination.
   Now: minting a code supersedes the account's live ones (one key, not 225), and two new
   throttles cover the verify path — 10 per 15 minutes per Login, 30 per 15 minutes per IP.
   No migration. Specs in `spec/services/login_code_service/request_spec.rb` and
   `spec/initializers/rack_attack_spec.rb`.

7. **`config/initializers/rack_attack.rb`** — the guardian-invite throttle matched
   `"/guardianships"`. The route is `/guardian` (`resources :guardianships, path: "guardian"`),
   so the matcher never returned a key and the rule **never counted a single request** since
   it was written. Each unthrottled POST creates a `User` for any typed address and sends
   invite mail that names a real minor and their venture, plus day-3 and day-6 reminders.
   Same class of bug PR #85 fixed for the checkout throttle; now matched the same way,
   suffix and trailing slash included, and pinned by a spec so a future `path:` change
   cannot silently disarm it again.

8. **`app/views/static_pages/terms.html.erb`, `app/views/learn/lessons/_what_fuime_takes.html.erb`** —
   both rendered `Fuime::PaymentLinkService::FUIME_PLATFORM_FEE_PERCENT`, which derives from
   `Event::Plan::FALLBACK_REVENUE_FEE` = **5%** — a fallback for a venture with no plan
   resolved, and a rate no real venture is charged. Every venture is created on
   `Event::Plan::Free` at **7%**. So Fuime's binding Terms of Service, and the one lesson
   page that is about Fuime, understated Fuime's own fee by two points while live money
   moved. The FAQ was corrected for exactly this in PR #94 and these two were missed.
   Both now read the Free rate (the lesson prefers the venture's own rate when it has one),
   and `spec/fuime_marketing_pricing_spec.rb` pins all three surfaces together, including a
   check that no customer-facing page renders the fallback constant.

Still open from this half, not fixed here: the Privacy Policy has not had the
merchant-of-record pass (it describes a date-of-birth age screen that no longer exists and
omits Plaid and Help Scout from the processor list); `site/pricing.html` says nothing is
billed during the private beta while the 7% is being deducted, and claims there is no floor
under the fee when there is a 50c per-sale minimum; and the Terms carry no auto-renewal or
cancellation clause for the $19.99/mo family plan. Those are copy decisions for counsel and
the founder rather than code.

## 2026-09-12 — Platform review: what a brand-new founder actually sees

From walking the real signup as a new teen (screenshots and a step log, 14 screens from
"start signup" to "a draft offer saved"). Four things the flow said that were not true.

9.  **`app/views/fuime/_selling_blockers.html.erb`** — the partial's usage comment was
    written as `Usage: <%%= render … %> %>`. An ERB comment ends at the FIRST `%>`, so the
    block closed early and the trailing `%>` was **printed to the page as literal text** —
    on the offer wizard's review step, the last screen a teenager reads before publishing.
    The same partial also ignored the `title:` local every call site passed, so a wizard
    asking "Ready to publish?" was answered "This business can't take payments yet" — a
    much bigger statement than the caller meant, on a venture whose only problem was that
    the review had not run yet. Both fixed; the usage line is no longer ERB.

10. **`app/views/event/applications/review.html.erb`** — HCB's out-of-office callout told a
    founder who opened the last page before Submit on a Saturday: "Fuime is closed…
    Applications will be reviewed within 2 business days." Submit then runs
    `Fuime::FounderAdmission`, which approves and activates on the spot, and the next screen
    says "You're in." Nobody reviews an application any more — the human review Fuime has is
    operator vetting before an offer can be **published**. It also discouraged exactly the
    founder we want: a teenager at a weekend event, which is when Founders Weekend runs.
    Removed from this page (kept wherever a human really is the next step).

11. **`app/controllers/event/applications_controller.rb`** — when admission is refused
    (`activation_blockers`, most often a second venture on Free) the redirect carried **no
    flash at all**. The founder landed on an inherited "under review" status page, waiting
    on a review that will never run, for a reason nobody had told them. Now says which
    blocker stopped it, or names support when the service failed.

12. **`app/javascript/components/command_bar/actions.js`** — the first row of the ⌘K palette
    read "Search HCB" for every signed-in user. Now "Search Fuime". The remaining `HCB`
    names in that file are admin-only and refer to `HcbCode`, a model name Rule 6 keeps.

Specs: `spec/requests/fuime_application_submit_truth_spec.rb` (the review page carries no
closed-for-the-weekend promise on any day, and a blocked submit explains itself).

Seen in the same walk and NOT fixed here, for whoever picks this up next: the code-entry
screen is headed "Sign in to Fuime" during a brand-new signup; `POST /applications` takes
~9.5s with the button disabled; the offer price step never mentions the 7%; its "Per what?"
placeholder is hard-coded "per lawn"; the venture page still offers HCB's "Schedule an
onboarding call"; the HelpScout Beacon loads (and 404s) on every signed-in page, which is a
third-party call from a minors' product worth an L7 decision; and the venture home runs
78–84 SQL queries in 2–4.7s.

13. **`app/views/fuime/storefronts/show.html.erb`** — the "Public Ledger" card was rendered
    unconditionally while `publishes_ledger` defaults to **false**. So every teen storefront
    told the public "This business's finances are transparent. You can view their complete
    transaction history", about a child who had published nothing, and the "View full
    ledger" link went to a page whose policy then bounced the customer to a login screen —
    a dead link on the one public page Fuime ever shows a buyer. Now gated on
    `publishes_ledger?`. Spec: `spec/requests/fuime_storefront_public_ledger_spec.rb`.

14. **`app/views/fuime/offers/wizard/review.html.erb`, `app/views/fuime/offers/index.html.erb`** —
    Publish was the big blue primary button sitting directly under a callout explaining that
    publishing was impossible, and pressing it re-rendered the page with a red error. For a
    new founder that is always the case, because the review has not run. On the wizard,
    "Save draft" (the action that works) is now the primary and Publish is not offered while
    blocked; on the offers list the Publish button is disabled and carries the blocker as its
    tooltip, rather than hidden — a founder coming back after the review needs to see where
    it will appear.

Checked and NOT a bug, recorded so nobody "fixes" it: the arch mark on the storefront and
the first-run screens is Fuime's own logo (`fuime-logo.png`), not Hack Club's. Hack Club's
mark is a red wordmark and appears nowhere in the product.

15. **`app/views/fuime/offers/wizard/price.html.erb`, `app/helpers/fuime_helper.rb`** — the
    screen where a founder chooses their price never mentioned what Fuime keeps; the
    take-rate was first stated two steps later, in the sale terms on the review page, after
    the number was set. It now says it here, read from the venture's own plan. The "Per
    what?" placeholder was also hard-coded "per lawn", so a dog walker, a tutor and an
    illustrator were each shown a lawn-care example; `unit_label_placeholder_for` matches
    the business category instead. The price box itself still has no example number — that
    rule is unchanged, because a number there would read as a rate Fuime suggested.

16. **`app/views/events/show.html.erb`** — the empty-state gate that already covered the
    Insights charts missed the `balance_transactions` frame above them: two cards reserving
    422px of placeholder each, so a brand-new venture's home on a phone was two enormous
    spinner boxes for a ledger with nothing in it, sitting above the one sentence that
    matters. `empty:hidden` only helps after a lazy frame has loaded, which does not happen
    until the founder scrolls to it. Now behind the same `@has_ledger_history` EXISTS pair,
    so it costs no extra query.

Flagged for a product decision rather than changed: the venture home shows HCB's "Schedule
an onboarding call" card to every venture by default, and the button emails ops and tells
the founder "a member of our team will reach out to schedule a call soon". At a fifty-teen
event that is a promise nobody can staff, and it occupies the slot above the founder's
actual next step. `Event#onboarding_scheduling_link` returns nil, so there is no self-serve
link behind it either. Removing it is Rushil's call, not a review's.

17. **`app/controllers/fuime/offers_controller.rb`** — `offer_params` merged
    `price_cents: price_cents_param` unconditionally, and `price_cents_param` returns nil
    when the form carried no price. The "Change this link" form on the offers page submits
    the slug and nothing else, so every save wrote nil over a real price and was refused
    with "Price cents has to be an amount you've decided on" — a complaint about a field the
    operator was not editing and could not see on that form. Renaming a payment link, the
    one affordance for tidying the URL a founder pastes into an Instagram bio, could never
    succeed. Now the price is only set when the form carried one; absent and blank stay
    different, so a cleared price box still gets the model's message.
    Spec: `spec/requests/fuime_offer_link_rename_spec.rb`.

18. **`app/views/fuime/billing/show.html.erb`, `app/controllers/fuime/billing_controller.rb`** —
    Stripe returns a payer to `?subscribed=1` immediately, while
    `customer.subscription.created` writes the record a beat later. In that window the page
    fell through to the Free-plan branch and rendered the green "Welcome to the family plan"
    callout **directly above a live "Upgrade — $19.99/mo" button** — and the callout is
    exactly what invites a second press. A second press opens a second Checkout: the parent
    pays twice. Every other double-subscription route was already guarded (`#subscribe`
    sends an existing `stripe_backed` record to the portal); this was the one window with no
    record to find. Now a "Confirming your payment" state with no Upgrade button, and the
    ordinary page returns on any later visit so a webhook that never arrives does not lock a
    family out of buying.

19. **`db/migrate/20260912120000_*`, `app/models/guardianship.rb`,
    `app/services/fuime/guardian_invite_service.rb`** — the unique index on
    `(guardian_id, minor_id)` had no status scope, and the pair is the natural key for "this
    parent, this teen". So once a guardianship was revoked — which the accept page
    explicitly invites ("You can withdraw your consent at any time"), and which an ops
    mis-click also produces — **that parent could never be invited again.** The teen was
    told the invite "didn't go through", the one thing it had not done, and the only way
    back was a different email address for the same human being.
    `GuardianInviteService` compounded it by returning the revoked row as "already exists",
    so a re-invite silently sent nothing. Now a partial unique index over live rows only:
    two live guardianships for one pair are still refused, and the revoked row is **kept**
    rather than reused, because L4 requires the consent record and a withdrawal is part of
    it. Overwriting it to make room would destroy the evidence a dispute would turn on.

20. **`app/services/fuime/founder_progress.rb`** — `vetted?` is
    `operator_vetting_approved?`, so of the four vetting states, **rejected and suspended
    both fell through to "We'll do a quick review before you go live."** A founder whose
    venture had been reviewed and refused, or frozen after approval, was told to wait for
    something that had already happened and gone against them — so they waited, and nobody
    was coming. Both states now say what happened and point at a person.
    `operator_vetting_notes` is deliberately not quoted: it is written for admins and can
    say things no teenager should read without a human in between.

21. **`app/helpers/events_helper.rb`, `app/views/guardianships/index.html.erb`** — **the
    guardian's one required job had no route to it.** `EventPolicy#connect_payout_method?`
    resolves to `guardian_reader?` on a family venture: the guardian is the only person who
    may connect a bank account, which is correct under L2. But both money nav entries were
    gated on `policy(...) && organizer_signed_in?`, and `organizer_signed_in?` needs an
    OrganizerPosition — which accepting a guardianship deliberately never creates. So the
    venture nav hid both items from them, `/guardian` listed Ledger and Transactions and
    nothing else, the teen's payouts page says "your parent can connect the bank account"
    with no URL to forward, and the acceptance email links only to the dashboard.
    The consequence is not a missing link: every venture sits on the payout batch skip list,
    "No payout destination set up yet", indefinitely, and nobody is ever paid. Found
    independently by the payouts reviewer and the guardian reviewer.
    Masked today only because `PlaidLinkService.collectable?` is false while Plaid is in
    sandbox alongside live Stripe, so the item is hidden from everyone — the day Plaid flips
    to production (a no-code-change step per `render.yaml`) this becomes the thing that stops
    the money. The nav now trusts the policy alone, which already grants the guardian and
    still refuses a stranger, and the guardian's own overview carries both links.
    Spec: `spec/requests/fuime_guardian_can_reach_payouts_spec.rb`.

22. **`app/services/flavor_text_service.rb`** — the rotating tagline beside the signed-in
    home page heading. **About twenty live entries used L5's forbidden vocabulary**: "The
    bank that smiles back!", "*technically not a bank*", "🐨 Koalaty banking", "no hack, only
    bank", "all your bank are belong to us", "The only bank brave enough to say…", "U want
    sum bank?", "bank is such a weird word… bank bank bank", "I was gonna tell a Bank joke",
    "If money talks, why do we need bank tellers?", plus a `%w[… finance banking].sample`.
    Rendered to every signed-in user — teenagers, and the parents who are the legal account
    holders — on the most-visited page in the product. The existing L5 sweep covers mailers
    and helpers; this service is neither, so nothing caught it. Found independently by three
    UI reviewers.
    **Three further entries leaked a minor's PII to Hack Club**: links to
    `hack.af/hcb-stickers` with the signed-in user's name, email and venture name prefilled
    in the query string (Prime Directive 4 and L7). The file's own header says Hack Club
    links were stripped for exactly that reason — these survived because they sit inside
    conditional splats rather than being plain strings. Also removed: "aka Hack Bank",
    "The Hack Foundation dba The Dolla Store", a promo-code comment pointing at
    hack.af, and "hack on hcb" as the label on Fuime's own repository link.
    25 entries removed in total. `spec/services/flavor_text_service_spec.rb` sweeps every
    list across 40 seeds for forbidden vocabulary, Hack Club references, user data in
    outbound links, and any host not on a reviewed allowlist — so the lists stay editable
    without this recurring.

23. **`db/migrate/20260912090000_*`** — the unique ledger index now refuses to run if Fuime
    keys are already duplicated, instead of letting `add_index … concurrently` fail and
    leave an INVALID index behind. A duplicate is exactly the bug the index prevents, and
    the double-post window has been open since the merchant-of-record cutover, so
    production may well contain one — that would otherwise have turned a known data problem
    into a broken deploy plus a second thing to clean up. The error names the affected keys
    and says what reconciliation is needed (which row is the real sale, whether a payout
    batch already paid the inflated amount) rather than deleting anything: that is a
    judgement call about real money. Verified both ways — clean data passes, a planted
    duplicate refuses and names the key.

## 2026-09-12 — The family setup wizard (both entry orders)

Onboarding had one entry order — a teen starts, and a parent is invited by an
email triggered from deep inside an application form — and it ran on HCB's
nonprofit intake wizard with Fuime copy on top. A parent who wanted to set the
family up had nowhere to go: `GuardianshipPolicy#new?` refuses known adults,
`GuardianshipsController#create` hardcodes `minor: current_user`, and
`site/parents.html`'s only CTA was the waitlist (ONBOARDING_PLAN §2, §5 E1).

`/setup` is both orders over one controller. Five screens for a teen, three for
a parent, converging on the same venture. The rule that shapes every screen:
**under merchant-of-record the guardian gates PAYOUTS** — not signing up, not
setting up, not selling — so the teen's parent step sends the invite and moves
on, and the only thing that waits on a parent is money leaving. The gate that
IS before selling is Fuime's own human vetting, and every screen says so
rather than implying it away.

No ledger, money path, agreement text or Stripe call changed. One additive
migration.

| Change | Why | Files |
|---|---|---|
| `Fuime::OnboardingController` — `start` dispatcher + teen (`you` `business` `name` `family` `done`) + parent (`teen` `sign` `done`); session holds a draft id and an unvalidated name/email, never a consent | One controller, both orders. Nothing legally significant lives only in the session: every attestation and consent is written to its record in the request it is given | new `app/controllers/fuime/onboarding_controller.rb`, `app/views/fuime/onboarding/**`, `config/routes.rb` |
| Persists through the SAME interfaces: `User#attest_minor_13_plus`, `Event::Application` + `mark_submitted!`, `Fuime::FounderAdmission`, `Fuime::GuardianInviteService` (via the application's own after-hook), `Guardianship#accept!` | The wizard is a new front end over the shipped flow, not a second implementation of it. `Event::ApplicationsController` is untouched and still serves adults and second ventures | — |
| **`Fuime::GuardianConsentService`** — the 18+ attestation, `activation_blockers` and `accept!` in the one order that works; `GuardianshipsController#accept` and the wizard's `sign` both call it | ONBOARDING_PLAN §3 pins `adult_18_plus` to ONE path. A second screen with the same checkbox would have made two. The order is load-bearing: attest before reading blockers (it is the blocker being cleared) and through the association (`attest_adult_18_plus!` uses `update_columns`, so a sibling instance holds a stale value) | new `app/services/fuime/guardian_consent_service.rb`, `app/controllers/guardianships_controller.rb` |
| **The parent door refuses any account that ticked 13+ during a founder signup** (`GuardianshipPolicy#create_as_guardian?` and the GET guard) | Without it a teenager could finish their own signup, walk to `/setup/parent`, invent an email, tick the agreement, and come out `known_adult?` — self-serve adulthood in two clicks, and the escalation `Guardianship.signed_up_as_a_young_founder?` closes at the accept page. Stricter than that predicate on purpose: it also requires a venture or guardianship, because an INVITED parent who ticked 13+ must still be able to accept. Nobody invited this one. A genuine parent-first parent never sees that checkbox | `app/policies/guardianship_policy.rb`, `app/controllers/fuime/onboarding_controller.rb` |
| `guardianships.initiated_by` (`minor: 0`, `guardian: 1`); `accept!(notify_minor:)`; `self_signed_signals` skips fast-acceptance for a guardian-initiated row | A parent-first row is created and accepted in one request, so (a) "your parent accepted your invitation" is nonsense to a teen who never sent one, and (b) `accepted_suspiciously_fast?` would fire on every ordinary family and bury the real signals. The other four signals still apply to them | new `db/migrate/20260912140000_add_initiated_by_to_guardianships.rb`, `app/models/guardianship.rb` |
| `Fuime::FamilyMailer#teen_join` + `Fuime::FamilyInviteService` (signed id, purpose `:family_join`, 7 days) + `Fuime::FamilyInvitesController` (`GET /join/:token`) + `SignedLinkSignIn` | The parent-first teen's one email. The token signs its holder in AS THE MINOR, so it is minted inside the mailer and appears in no view, flash, session or log. Sign-in goes through `Login` + `ProcessLoginService` (2FA preserved) — the waitlist admit's mechanism, now shared rather than duplicated | new mailer/service/controller/concern, `app/controllers/waitlist_invites_controller.rb` |
| `Fuime::MinorMailWindow` — `teen_join` is scheduled for 06:00 local when it would otherwise send in the quiet hours | L7: transactional only, nothing to a minor 12–6 a.m. The app runs in UTC, so a naive hour check is somebody else's midnight. Pre-existing minor mail (`Event::ApplicationReminderJob`, `GuardianshipMailer#accepted`) is unchanged — a known gap, not solved here | new `app/lib/fuime/minor_mail_window.rb` |
| One front door: `redirect_to_onboarding`, `LoginsController#complete` and `WaitlistInvitesController` all send a name-less user to `/setup`; `GuardianshipsController` skips the redirect on `show`/`accept` and the accept page collects a missing name | The settings form asked a person who had never seen Fuime to fill in a profile. The skip is NOT optional and must ship in the same commit: without it a name-less parent on `/guardian/:token` bounces between the wizard and the agreement forever | `app/controllers/application_controller.rb`, `logins_controller.rb`, `waitlist_invites_controller.rb`, `guardianships_controller.rb`, `app/views/guardianships/show.html.erb` |
| **L8 correction: the guardian approves each payout request.** Said on all three parent screens, the teen's family screen and the join mail | `PayoutRequest#approver_must_be_the_responsible_adult` and `EventPolicy#decide_payout?` both require an overseeing guardian. Phase A removed "you approve every payout" because the weekly `Fuime::PayoutBatch` is admin-approved — true, but it left the copy understating the parent's actual control, which is both false and the most persuasive thing the parent path has to say | `app/views/fuime/onboarding/**`, `app/views/fuime/family_mailer/*` |
| A revoked pair is NOT refused at `sign` | Migration `20260912120000` scoped the uniqueness index to live rows precisely so a parent who withdrew consent can be asked again without support. The parent signing again IS the recovery | `app/controllers/fuime/onboarding_controller.rb` |
| Every rejection of the teen-email field returns one sentence; `POST /setup/parent/*` throttled to 10/hour per session | A distinct "that account is 18 or older" would confirm both that an account exists at a guessed address and that it is an adult's. `save_sign` calls `User.create!`, so an unthrottled session could seed unlimited stubs | `app/controllers/fuime/onboarding_controller.rb`, `config/initializers/rack_attack.rb` |
| The wizard is a FIRST venture only — a founder with a venture and a draft goes to the old status page | Its `family` screen says nothing about the free plan's one-venture limit, so a founder would meet `activation_blockers` only at submit | `app/controllers/fuime/onboarding_controller.rb` |
| New layout `fuime_setup` + `_wizard.scss` + `wizard_controller.js` (Stimulus) | `no_app_shell` never renders `application/_footer`, so the standing "not a bank" disclosure is rendered by the layout from a **new `application/_status_disclosure`** partial extracted byte-for-byte — eight pages where somebody signs a legal agreement about money, and 12 CFR 328.102(b)(3)(ii) makes the omission the violation. Motion is entirely optional: every screen is a server-rendered form, nothing calls `preventDefault`, `prefers-reduced-motion` is honoured, and no element rests at `opacity: 0`. `.btn--fuime` and every fill read `map-get($palette, primary)` ($fuime-blue) — Tailwind's `primary` is HCB red | new `app/views/layouts/fuime_setup.html.erb`, `app/views/fuime/onboarding/_rail.html.erb`, `app/assets/stylesheets/components/_wizard.scss`, `app/javascript/controllers/wizard_controller.js`, `app/views/application/_status_disclosure.html.erb`, `_footer.html.erb` |
| `guardianships/_agreement_box` shared by the accept page and the wizard's `sign` | Two screens can now produce a signature; the checkbox id, the label wording and the scroll box must not drift, because the consent record does not say which screen produced it. Agreement partials and `CURRENT_AGREEMENT_VERSION` (`2026-09-11-v4`) untouched | `app/views/guardianships/{show,_agreement_box}.html.erb` |
| Playground: **Priya** (`playground+priya@fuime.test`) + her stub kid, `Fuime::Playground.persona?`, `reset_new_parent!`, `Admin::PlaygroundController#fresh_parent`, and a mail interceptor that drops any message addressed only to personas | The playground runs on the production deploy and this wizard sends real mail. Two layers: the wizard refuses a persona typing a non-`@fuime.test` address on screen, the interceptor is the backstop for every path that does not ask | `app/services/fuime/playground.rb`, `app/lib/fuime/playground_mail_interceptor.rb`, `config/initializers/fuime_playground_mail.rb`, `app/controllers/admin/playground_controller.rb`, `app/views/admin/playground/show.html.erb` |

**Not done here:** the `?k=` signed sign-in token on the guardian invite (C1's
other half — `SignedLinkSignIn` is now shared and ready for it); the guardian
mailers (D1); `/parents` reopening and its `/family` CTA (§6 #6, a marketing
call); the standard application for adults and second ventures, untouched.

## 2026-09-12 — The mail a founder reads in the minutes after /setup

The wizard shipped in #109 ends on "You're in." Three emails then contradicted
it within about twenty seconds, because `mark_submitted!` → `mark_under_review!`
→ `Fuime::FounderAdmission` → `mark_approved!` → `activate_event!` all run in one
request and each transition mailed. A thirteen-year-old received "you'll hear
from us within 2 business days", then "**[Action Needed]** <name> has been
approved — you'll need to sign the Fuime agreement", then "Welcome to Fuime".
Only the third was true. The second names an action nobody can take:
`FUIME_DOCUSEAL_TEMPLATE_ID` is unset, `send_contract` returns nil, and the
status page renders no signing step. The rational response to the first two is
to stop and wait for a signature request that is never coming — at the
highest-intent moment in the funnel.

| Change | Why | Files |
|---|---|---|
| `mark_approved`'s mail is gated on an agreement actually existing (`contract.presence \|\| send_contract`) | The mail's entire body is "go and sign". With no DocuSeal template there is nothing to sign; approval is then an internal step and `#activated` is the mail that says something true | `app/models/event/application.rb` |
| `mark_under_review`'s mail is deferred by `QUEUE_MAIL_DELAY` (2 min) and the mailer returns `NullMail` unless the record is *still* `under_review` | The mail's content is a promise of a wait. Deferred-and-rechecked rather than suppressed per call site, because `FounderAdmission`, `CohortAdmission`, `#on_contract_party_signed` and the admin console all reach that transition and only the state knows whether anybody is actually waiting | `app/models/event/application.rb`, `app/mailers/event/application_mailer.rb` |
| Draft reminders cut 4 → 2 (day 1, day 7) and scheduled inside `Fuime::MinorMailWindow` | L7: transactional only, nothing 12–6 a.m. Four unsolicited mails over a fortnight to a minor is re-engagement by day 14. The window is applied at schedule time, since `wait_until` is what the queue honours | `app/models/event/application.rb`, `app/lib/fuime/minor_mail_window.rb` |
| Reminder tips rewritten | All four were upstream HCB's: a free donation page, reimbursements, debit cards with Apple/Google Pay, and a mobile app. Fuime has none of them (`DisabledModules`, `Event::Plan::Free`, no app) — four nonexistent products advertised to a minor | `app/mailers/event/application_mailer.rb` |
| Subject "[Action Needed] Complete your Fuime application!" → "Your Fuime business is still a draft"; body speaks of a *business*, not an *application*; CTA points at `setup_url` | A teen who used `/setup` never saw the word "application". `/setup` resumes a draft from the DATABASE, so the link works on a device that never held the wizard's session cookie | `app/mailers/event/application_mailer.rb`, `app/views/event/application_mailer/incomplete.html.erb` |
| `ApplicationReminderJob` also returns early for a user who has a venture | A founder who abandoned one draft and built a business anyway is not a stalled signup | `app/jobs/event/application_reminder_job.rb` |

Pinned by `spec/models/fuime_application_lifecycle_mail_spec.rb` (admission
sends exactly one founder-addressed mail, and it is the welcome; a genuine queue
still gets told) and `spec/jobs/fuime_draft_reminder_spec.rb` (two reminders,
never inside quiet hours, nothing advertising a product Fuime does not have).

The delay had to be respected in the spec rather than collapsed: a bare
`perform_enqueued_jobs { }` ignores `wait:` and runs the queue mail *before*
admission advances the state, which is the exact race `QUEUE_MAIL_DELAY`
removes. Drained with `perform_enqueued_jobs(at:)` instead.

**Not done here:** `Event::ApplicationMailer#confirmation` still describes an
agreement, but it only fires when a contract exists, so it is correct whenever
it sends. Whether an abandoned-draft nudge to a minor is transactional at all is
a counsel question; two is the most that can be defended, and zero may be right.

## 2026-09-12 — An apostrophe in a business name, and a Buy button that said nothing

Two defects on the buyer's side of the product, found together because they
compound: the first makes checkout fail, and the second makes the failure
invisible.

**`Fuime::PaymentLinkService#statement_descriptor`** was
`"FUIME #{short_name || name}"[0..21].strip`, passed as
`statement_descriptor_suffix`. Two bugs in one line. It filtered no characters,
and Stripe rejects `' " < > \ *` in a suffix — so a venture called
*Maya's Bakes* raised `Stripe::InvalidRequestError` on **every** checkout, which
`Fuime::CheckoutsController` rescues into "We couldn't start that payment.
Please try again." That venture could never take a payment and was told to retry
forever. And it hardcoded "FUIME " into a *suffix*, which Stripe prefixes with
the account's own `Fuime* ` — the buyer read "Fuime\* FUIME Maya Bake", the brand
twice, six of the venture's fifteen characters spent before its name began.

`StripeService::StatementDescriptor` already solved all of this — transliterate,
strip what Stripe forbids, budget against `PREFIX`, fall back to "Fuime" when a
name reduces to nothing. It was written for the donation path and never reached
here. The fix is to call it.

**`layouts/fuime_payment_page.html.erb` rendered no flash**, so three paths that
redirect back to the pay page carrying an explanation all arrived silent:
`#refuse_minor_buyer` ("Checkout is billed to an adult" — and since signup
collects no date of birth, `known_adult?` is false for the whole teen user base,
so the first person to meet it is the operator testing their own link), the
Stripe rescue above, and a closed offer. What a buyer saw was the page reloading
unchanged; what the operator heard was a sale that did not happen.

| Change | Why | Files |
|---|---|---|
| `#statement_descriptor` delegates to `StripeService::StatementDescriptor.format(…, as: :suffix)` | One sanitizer, already correct, already knows the prefix budget | `app/services/fuime/payment_link_service.rb` |
| The pay-page layout renders `application/_flash` above `yield` | Every refusal on the page had an explanation attached and no way to show it | `app/views/layouts/fuime_payment_page.html.erb` |

`spec/services/fuime/payment_link_service_spec.rb` is new and closes
`PLATFORM_REVIEW_2026_09.md` row 69: **nothing** previously exercised
`create_mor_checkout_session`. It pins the descriptor and, more importantly, the
three ABSENCES that make the session merchant-of-record rather than a platform
charge — no `stripe_account:`, no `application_fee_amount`, the fee stamped in
metadata at exactly `Event#fuime_fee_cents_on`. Absences are what a refactor
removes without anything failing, which is why they needed a test and the fee
computation did not.

Both fixes were checked against their own bug: the five descriptor examples fail
on the old one-liner, and both buyer examples fail with the flash render removed.

**Worth knowing for the next session:** `Fuime::Offer#publish!` refuses while the
venture cannot take payments, so under Connect (the suite default) a
`:published` offer silently stays a draft and any pay-page request 404s for an
unrelated reason. Tag the group `:merchant_of_record`. And the pay form posts
`offer_token`, while the GET route segment is `offer` — posting the wrong one
redirects to the storefront and quietly tests a different layout.

**Not fixed:** the Stripe rescue still advises "Please try again" for
`Stripe::InvalidRequestError`, which is never transient. It reports to
`Rails.error`, so this is a copy problem rather than a silent one.

## 2026-09-12 — A price that could never be changed, and a comma worth a hundredfold

Half of who Fuime is for is a teenager who already runs something. That founder
could not change a price. There was no edit route and no price form for a
persisted `Fuime::Offer` — the only PATCH on `/offers` submitted the slug — so
the only route to a new price was archive-and-recreate, and that burns the URL:
`assign_slug` dedupes against archived rows so the new offer cannot reuse the
old slug, and the pay page scopes to published so the old one 404s. Every
flyer, QR code, bio link and repeat customer's bookmark breaks. The founder is
choosing between the right price and the customers they have.

Nothing in the controller needed to change. `offer_params` already permits
`name`, `description` and `unit_label` and merges `price_cents` whenever the
form carries a price (that merge is the fix from `b4352af15`, where a rename
form carrying no price could never save). The form was simply never built.

Built inline as a `<details>` on the offers row, matching the "Change this link"
form immediately below it, rather than as a new screen — the page already has
this idiom and a new route would be a second place to keep authorised.

**The comma.** `price_cents_param` stripped everything outside `[0-9.]`, so
`"35,50"` became `"3550"` and then **$3,550**. That is how a price is written
across most of Europe and Latin America, and a plain typo on a US keyboard —
and the error is silent, hundredfold, and lands on the one field the entire
product insists Fuime must never influence. `normalise_decimal` now applies one
rule: the rightmost separator is the decimal point if exactly one or two digits
follow it, otherwise every separator is grouping. That reads `1,250.50`,
`1.250,50`, `1,250` and `35,50` the way each was meant without asking which
convention the founder uses. The wizard's price step shares this method, so it
is fixed in both places.

The residual ambiguity is `"1.250"`, read as one thousand two hundred and fifty.
Nothing resolves that from the string alone, and it is the reading that matches
the comma case — the alternative would make the same input mean different things
depending on which key was pressed.

| Change | Files |
|---|---|
| Inline edit form (name, price, unit, description) on each offer row, with a line saying the pay link survives and nobody is re-billed | `app/views/fuime/offers/index.html.erb` |
| `normalise_decimal` replaces the `[^0-9.]` strip | `app/controllers/fuime/offers_controller.rb` |

`spec/requests/fuime_offer_editing_spec.rb` pins both, including a table of ten
things a person might type. Checked against the old parser: three examples fail
on it, among them the explicit "never multiplies a comma-decimal price by a
hundred".

**Note for specs in this area:** the operator floor is 16 and
`Fuime::OperatorEligibility` cannot clear an unknown age, so a `:attested_teen`
founder (13+ tick, no date of birth) blocks the venture from selling, which
makes `Fuime::Offer#publish!` refuse and every downstream example fail for an
unrelated reason. Use `create(:user, :minor, birthday: 16.years.ago.to_date)`.

**Not done:** price-change history. Nothing records what an offer used to cost,
so a dispute about a price a customer says they were quoted has no answer in the
product. `has_paper_trail` is not on `Fuime::Offer`.

## 2026-09-12 — Every refund left the operator "in arrears" by Fuime's own fee

`#refund_platform_fee` gives back Fuime's cut in proportion to what was
refunded, keyed `fuime_feerev_{pi}_{object}_{amount}`. That key matched
**neither** of `Fuime::ConnectSettlementSweep`'s regexes — `PAYMENT_GROUP_KEY`
wants `pi_` immediately after an optional `fee_`/`stripefee_`, and
`REFUND_REVERSAL_KEY` matches `fuime_rev_…_refund_` literally — so from the day
refunds started working, no rebate ever settled.

Pending incoming is excluded from the balance. So the venture kept the settled
fee **debit** and never received the credit that cancels it: a fully refunded
$35 sale left the operator at **−$2.45, labelled "in arrears"** — owing Fuime
its cut of money the business never kept — with the orphaned rebate displayed on
the same page as "a further $2.45 still coming", permanently.

The rebate settles on the refund's own condition, because it *is* part of the
refund: `#refund_platform_fee` is called from the reversal recorder, in the same
transaction as the reversal line, against the same PaymentIntent. So it joins
the `:refunds` group and gates on `refunds_available?`.

The kind is matched through the **rebated object's** id (`re_`/`pyr_` for a
Stripe Refund) rather than through the key, because a rebate key — unlike a
reversal key — does not carry one. A dispute rebate is keyed on a `dp_`/`du_`
id and still falls through to "not swept", which keeps this exactly as
conservative about disputes as the reversal line above it.

Changing `fee_rebate_key` to carry the kind was the obvious alternative and was
rejected on money-safety grounds: rows already written in production would stop
matching `VentureLedger.find_row`, and that lookup is the idempotency that stops
a re-delivered `charge.refunded` rebating a second time.

| Change | Files |
|---|---|
| `FEE_REBATE_KEY`, routed into the refunds group | `app/services/fuime/connect_settlement_sweep.rb` |

Pinned in `spec/services/fuime/connect_settlement_sweep_spec.rb`: the rebate
settles with its refund, a fully refunded sale ends at **exactly zero** rather
than in arrears, and a dispute-keyed rebate is still refused. The first two fail
without the change.

**Still open, and the largest remaining money hole:** `charge.dispute.closed`
has no handler at all, so a dispute Fuime **wins** stays a permanent debit
against the operator. That is not in this commit on purpose — no dispute has
ever been exercised against Stripe, and writing money back into a teenager's
ledger from a code path nobody has watched run is how you create the next
finding. It wants a real test-mode dispute first
(`PLATFORM_REVIEW_2026_09.md` §7 item 3).

---

## 2026-09-13 — Brand sweep: reachable pages still wearing HCB

Triggered by a founder screenshot: a Documents page headed "Nonprofit status"
and "Tax-exemption documents", and a **Card grants** tab in org settings for a
module `Fuime::DisabledModules` already blocks.

The useful finding is not the count. It is that `BRAND_STRINGS.md`'s reachability
model had gone stale, and the naive `grep "Hack Club" app/` it recommends
**cannot find most of this** — the worst items say neither "Hack Club" nor "HCB".
They are a Stripe business name, an `hr@` address, an app-store URL and a
`business.name` JS literal.

### Category A — a third party received Fuime users' data (Prime Directive 4)

| What | Where | Why it matters |
|---|---|---|
| **W-9 / W-8 BEN → `hr@hackclub.com`** | `my/payroll.html.erb`, `employees/show.html.erb` | Those forms carry a full SSN/ITIN. Payroll is live; this instructed a Fuime contractor (often a minor) to mail their tax identity to another company's HR inbox |
| **Dispute intake → `forms.hackclub.com`** | `hcb_codes_controller#dispute` | Reachable from the transaction meatball menu; redirected with the founder's name, login email and transaction code prefilled. Now points at `support@fuime.com` until Fuime has its own intake |
| **Receipt mailboxes on `hcb.gg`** | `MailboxAddress` | Every generated forwarding address ended in Hack Club's domain, so forwarded receipts reached their ingress, not ours |
| OG card renderer | `events/transactions.html.erb` | Every share of a public venture sent the slug to `hcb-og.hackclub.com` and rendered *their* card for our page |
| 2FA page icon, pay-stub logo | `users/generate_totp.html.erb`, `employee/payments/stub.pdf.erb` | Live fetches from `icons.`/`assets.hackclub.com` |

### Category B — false statements about Fuime

- **19 mailers and one pay stub PDF** asserted "*&lt;org&gt; is fiscally sponsored by
  The Hack Foundation (d.b.a. Hack Club), a 501(c)(3) nonprofit (EIN:
  81-2908499)*". Reimbursements and payroll are **not** disabled modules, so these
  were live. On a pay stub it is a document a recipient may hand to a lender.
  Removed, not reworded (BRAND_STRINGS category 3).
- `events/landing/_footer` made the same claim on a **public** page
  (`/donate/start/:event_name` is a plain GET), with the EIN written as ours.
  Now renders `application/_status_disclosure`.
- **`users/first`** — upstream's **FIRST Robotics** program, not "a user's first
  venture". `/first/welcome` was public and headed "FIRST on Fuime — the ultimate
  booster club for FRC, FTC and FLL teams", offering "501(c)(3) nonprofit status:
  become part of Hack Club's legal entity". Its controller composed an advisor
  email reading "*a nonprofit, Hack Club. They run a service called Fuime*" and
  CC'd `hcb-raffles@hackclub.com`. Routes removed; `verify_email` and `sign_out`
  stay because `_user_menu` renders them on every page.
- `/mobile` sniffed the User-Agent and redirected to **"HCB by Hack Club" on the
  App Store** / `com.hackclub.hcb` on Google Play. Route removed.

### Category C — customer-visible, and none of it says "Hack Club"

- `stripe_controller.js` declared `business: { name: 'HCB' }` on the Payment
  Element. Stripe shows that to the **payer** — mandate text, Apple Pay and Link
  sheets — so a customer buying from a teen's storefront was told they were
  paying Hack Club. **This is on the live money-in path.**
- The public API reference at `/docs/api/v3` was titled "The HCB API" and told
  developers to reach us "in the #hcb channel on the Hack Club Slack".

### The trap-page fix

`Card grants` is in `DISABLED_CONTROLLER_PREFIXES`, but the settings nav entry
carried no `module_prefix`, so the filter never saw it. The plan gate is not a
substitute: `Standard#features` drops `card_grants`, but the legacy plans an
inherited org can sit on do not. Fixed in both halves — `module_prefix` hides the
link, and `EventsController#edit` now redirects any tab whose module is blocked,
which closes the URL as well (and closes the Donations tab for the same reason).

### Deliberately NOT changed

- `User::SYSTEM_USER_EMAIL = "bank@hackclub.com"` — a **stored value** on an
  existing row; `system_user?` compares against it. A code change here orphans
  that row. Needs a data migration, not a string edit. It has no `full_name`, so
  an automated comment renders as that address — worth fixing next, as data.
- `Document` enum keys, `HACK CLUB FEE`, the memo-parsing regexes, `hcb-code`
  CSS classes, `party(:hcb)`, `nickname`/`hcb_fee_id` in the API contract.
- `grants/_activate_form` (501(c)(3) copy) and `users/_card_grant_conversion_callout`
  — disabled module and an orphan partial respectively.

| Change | Files |
|---|---|
| Nav/tab trap | `app/helpers/events_helper.rb`, `app/controllers/events_controller.rb` |
| Document categories relabelled | `app/helpers/documents_helper.rb` (new), `documents/index`, `documents/_form` |
| FIRST Robotics removed | `config/routes.rb`, `static_pages_controller`, `logins_controller`, `users_helper` |
| Fiscal-sponsorship footnote | 19 mailers + `employee/payments/stub.pdf.erb` |
| Mailbox domain | `MailboxAddress`, `mailbox_addresses_controller`, `receipt_bin_mailbox`, `my/inbox`, `my/reimbursements` |
| Third-party calls | `events/transactions`, `users/generate_totp`, `my/feed`, `employee/payments/stub.pdf` |
| Customer-visible names | `stripe_controller.js`, `1pass_controller.js`, `api/v3.rb`, `entities/hcb_fee.rb`, `api/directory.rb` |
| Tax-document addresses | `my/payroll`, `employees/show` |
| Misc copy | `sudo_mode/reauthenticate`, `contracts/_contract`, `events/settings/_details`, `exports/collect_email`, `organizer_position_invites/_form`, `layouts/docs`, `hcb_codes/transaction_types/_check_deposit`, `_donation` |

### How to re-measure

The count in BRAND_STRINGS is not the metric — comments legitimately say "Hack
Club", and the severe items do not say it at all. Ask instead what leaves the
machine or reaches a stranger:

```bash
# anything that resolves to Hack Club, on a surface that is not disabled
grep -rnoE "https?://[a-zA-Z0-9.-]*(hackclub|hcb\.gg)[a-zA-Z0-9./-]*" app/ \
  --include="*.erb" --include="*.rb" --include="*.js" | grep -v assets/builds

# addresses handed to users
grep -rnoE "[a-zA-Z0-9._+-]+@(hackclub\.com|hcb\.gg)" app/
```

---

## 2026-09-13 (later) — FIRST Robotics, raffles, and HCB's tag taxonomy

Follow-up to the brand sweep above, on a direct ask: no "made by teenagers",
no FRC, no FIRST anywhere in the app or admin.

### Raffles were Hack Club's FIRST Worlds 2026 giveaways

`resources :raffles` was routed and `RafflesController` skipped
`signed_in_user`, so `/raffles/new` was reachable by an **unverified** visitor.
The three programmes are `first-worlds-2026-macbook`, `-printer` and `-airpods`,
drawn at the FIRST Robotics World Championship, and `RaffleMailer` told the
entrant to keep sharing their link "with your teammates and friends in FIRST
robotics" over the signature **"The Fuime Team"**.

The part that mattered most was not the route. `OrganizerPositionInvite::Request`
enrols the requester in `first-worlds-2026-printer` on `approve` whenever
`Event::Affiliation.first_affiliation_matches?` — a **live path inside a feature
Fuime keeps**, still writing Raffle rows for a draw that is not ours. That call
is removed; the route, controller, model, mailer and views remain (Rule 2).

### Every event tag in the taxonomy is HCB's

`EventTag::Tags::ALL` is Hack Club's programme and funder vocabulary end to end:
their hackathon and FIRST programmes (`Hackathon`, `Robotics Team`), their
partnerships (`Climate`, `128 Collective Funded`/`Recommended`, `Vermont-based`),
their own orgs (`Hack Club`, `Organized by Hack Clubbers`), and `YSWS` (You Ship
We Ship). It was offered in three admin pickers: `admin/event_new`,
`contract/parties/show`, and the settings tags panel.

`Organized by Teenagers` is wrong for a second reason worth writing down: on
Fuime **every** venture is teen-run, so the tag distinguishes nothing.

Fixed with the same lever as `Event::Plan.selectable?` — a new
`EventTag::Tags::SELECTABLE`. The constants stay defined so existing
`event_tags` rows keep resolving and `Event#hackathon?` / `Event.ysws` keep
working (Rule 6: these are stored strings); they are simply no longer offered.
`SELECTABLE` is **empty** rather than a guessed Fuime taxonomy, because
inventing business categories is a product decision, not a rebrand. Free-form
tag creation in `events/settings/_tags` is untouched.

> **Not a code fix — check production data.** `events/settings/admin/_tags`
> builds its picker from `EventTag.find_each`, i.e. **DB rows**, not the
> constant. Dev has 0 rows so nothing leaks there, but if production was seeded
> with HCB's tags those rows still appear in that picker and need a data
> cleanup.

### The public API called every Fuime venture a nonprofit

`Api::Entities::Organization#category` defaulted to `"nonprofit"` and could
report `robotics_team`, `hackathon`, `hack_club` or `hack_club_hq`. That is not
off-brand, it is false about every row: a Fuime venture is a for-profit teen
business. Default is now `"business"`; the legacy values still resolve for
inherited rows, so a consumer reading historical data sees no change.

### Deliberately NOT changed

- **`teenager` as a Fuime domain concept** — `User#teenager`, the teen-led
  branch of `Event::Application`, the Alpine `teenager` binding in
  `applications/project_info`. Fuime is for teenagers; this is our vocabulary,
  not HCB's. Only the *tag* was retired.
- **Admin's "Active/New Teenagers Leaderboard"** (`Admin::Nav`) — HCB framing,
  but teens genuinely are Fuime's users. Open question, not a defect.
- `Event::Affiliation`'s FIRST/VEX leagues and `users/first`'s views: the model
  is still read by `first_affiliation_matches?`, and the views are unreachable
  now that the routes are gone.

| Change | Files |
|---|---|
| Raffles disabled | `config/routes.rb`, `app/models/organizer_position_invite/request.rb` |
| Tag taxonomy no longer offered | `app/models/event_tag.rb`, `admin/event_new`, `contract/parties/show` |
| API category | `app/api/api/entities/organization.rb` |
| Badge palette + default | `app/views/events/_event_card.html.erb` |

### Specs touched, and one testing trap worth knowing

Specs that pinned the removed behaviour were **inverted to pin the disabled
state** (the `spec/requests/documents_letters_spec.rb` convention), not skipped:

| Spec | Was |
|---|---|
| `requests/users/first_controller_spec.rb` | rewritten: the removed FIRST routes 404 / no longer reach `Users::FirstController`; the two kept actions still work |
| `requests/users/first_request_org_invite_spec.rb` | deleted — its entire subject is gone, superseded by the above |
| `requests/users/first_verify_email_spec.rb` | asserted a redirect to the removed welcome page; now the home page |
| `models/organizer_position_invite/request_approve_raffle_spec.rb` | asserted the raffle IS created; now asserts it is not, and that approval still happens |
| `models/unverified_users_no_organizer_position_spec.rb` | same, for an unverified requester |
| `controllers/organizer_position_invite/requests_controller_approve_decoupling_spec.rb` | same, both cases |
| `mailers/event_mailer_subevent_created_spec.rb` | subject copy: "sub-organization" → "sub-business" |

**A regression the suite caught that review would not have.** `verify_email` is
deliberately KEPT routed — `application/_user_menu` renders it on every page for
an unverified visitor — but it still called `welcome_first_index_path` and
`first_index_path`, both removed with the FIRST routes. It would have raised
`NameError` on a live path. Fixed to `root_path`.

**`/first` does not 404.** It now falls through to the event slug route
(`events#show`, id `"first"`), because "first" is an ordinary venture slug. The
specs therefore assert "no longer reaches `Users::FirstController`" rather than
"unrouted", which is the claim that actually matters.

#### SKIP_COVERAGE

`spec/spec_helper.rb` now reads `require "simplecov" unless ENV["SKIP_COVERAGE"] == "1"`.
Default is unchanged. Branch coverage over ~62k LOC is the largest memory
consumer in a run and repeatedly OOM-killed the 7.7 GB `web` container mid-suite.
**That failure mode is worth recognising: it looks exactly like a test failure.**
Three times this session a "result" was really the container dying — a 29-failure
run, a cascade of `EXIT=1` shards (`container is not running`), and a 29-byte log.
A `spec/requests` failure attributed to this work did not reproduce once the
memory pressure was gone: 431 examples, 0 failures.

Baseline for this branch: **4 failures, all environmental** —
`spec/mailboxes/receipt_bin_mailbox_spec.rb`, where `wkhtmltopdf` has no
`debian_13_arm64` binary. Confirmed 4/4 identical with the work stashed.


## 2026-09-14 — Where the buyer was, and the sweep nobody scheduled

Two Fuime-only additions, both additive. **Neither has been executed** — see the
SETUP_NOTES handoff for the same date; Docker was down and the pinned Ruby was
not installed, so `db:migrate` and `rspec` did not run.

**1. Buyer jurisdiction is now persisted.**
`Fuime::PaymentLinkService` has set `billing_address_collection: "required"` on
every merchant-of-record checkout since digital goods were allowed
(`MOR_RISK_ACCEPTANCE.md` §7), on the stated grounds that nexus is measured on
history and history cannot be backfilled. But `Fuime::PaymentWebhookHandler`
persisted none of it — the address lived only in Stripe's records, so the comment
at `operator_eligibility.rb:59-66` claiming the data "is already being captured"
was true of Stripe and false of this database. Nothing in the app could compute a
state economic-nexus threshold.

- `db/migrate/20260914120000_create_fuime_sale_jurisdictions.rb` — new table,
  keyed on the PaymentIntent id (the same key the ledger is idempotent on).
  Country, state, postal code, amount, `occurred_at`. **Deliberately not** city
  or street lines: nexus counting does not need them.
- `app/models/fuime/sale_jurisdiction.rb` — create-or-**enrich**, because the two
  success events carry different payloads for one sale and only
  `checkout.session.completed` has `customer_details.address`. Enrichment fills
  blanks and never overwrites. Every failure is swallowed and reported: a
  compliance record must never take a founder's ledger line down with it.
- `app/services/fuime/payment_webhook_handler.rb` — `#record_jurisdiction`, called
  *before* the ledger idempotency early-return so the session event can still
  enrich a row the PaymentIntent event created. `PaymentView` gains
  `buyer_address`. Gated on `merchant_of_record?` — on the Connect path the nexus
  is the seller's, not Fuime's.
- `spec/models/fuime/sale_jurisdiction_spec.rb` — new.

This closes the capture end only. `Fuime::NexusReportService`
(`MOR_MIGRATION_PLAN.md:354`) still does not exist, and Fuime is still registered
to collect and remit nowhere.

**2. `Fuime::MissedMorPaymentSweep` is now scheduled.**
The service existed, was documented as the recovery path for a dropped webhook
(TEEN_GROWTH G10), and was reachable only by rake — so the failure it covers
stayed silent by construction. `app/jobs/fuime/missed_mor_payment_sweep_job.rb`
wraps it, gated on `merchant_of_record?` because it reads PaymentIntents on the
platform account; `config/schedule.yml` runs it hourly at :20. Hourly rather than
half-hourly: the sweep reads a 24-hour window, so a faster cadence re-reads the
same page of Stripe results for no new information.

**Correction to an existing doc:** `STRIPE_FEATURE_AUDIT.md:151` lists
`ProvisionConnectAccountJob` as ungated under MoR. It is gated — the job returns
early at `provision_connect_account_job.rb:46` and
`ConnectOnboardingService#find_or_create_account!` raises as a second belt. No
code change; the audit line is stale.

**3. `mark_paid!` will no longer claim a payment happened without evidence.**
`Fuime::PayoutBatchService#mark_paid!` posts the only ledger debit in the
product — it is what zeroes a teenager's payable — and it sends no money: a human
wires it from a bank outside this app (STRIPE_FEATURE_AUDIT.md §4.3). That
division is a deliberate choice at this volume. Taking the human's word for it on
a confirm dialog was not: a misclick produced a ledger reading "paid" against a
transfer nobody made, with no record of what was meant to have been sent.

- `db/migrate/20260914130000_add_transfer_reference_to_fuime_payout_batches.rb` —
  nullable, because existing rows predate the requirement.
- `payout_batch_service.rb` — `mark_paid!(batch:, paid_by:, transfer_reference:)`,
  raising the new `MissingTransferReference` on blank. Stripped, not
  format-validated: Fuime does not know any given institution's reference format,
  and a shape rule teaches people to type around it. The trip to the bank is the
  control.
- `admin_controller.rb#payout_batch_mark_paid` passes it through; the existing
  `rescue Error` already covers the new subclass.
- `app/views/admin/payout_batch.html.erb` — the button becomes a form with a
  required field. A paid run displays its reference, and a run paid before this
  change says "No transfer reference was recorded" rather than rendering blank,
  so an unevidenced run is visibly unevidenced.
- Specs: eight existing call sites updated for the new signature (`spec/services/
  fuime/payout_batch_service_spec.rb`, `spec/requests/fuime_full_business_flow_spec.rb`),
  plus three new examples covering the refusal, that a refused run stays approved
  with no ledger touched, and that the reference is stored stripped.

**Still true after all three:** Fuime cannot actually pay a seller. `PLAID_ENV`
is `sandbox` under live Stripe, so no seller can attach a bank account and the
payout nav item is hidden. That is the next blocker, not this one.


## 2026-09-14 — Recurring billing, and one flat price

Two separate changes on the same day. Both green; see the SETUP_NOTES handoff.

### 1. Operators can sell subscriptions

`MOR_RISK_ACCEPTANCE.md` §8 recorded the absence deliberately — recurring was not
attempted the night before a real-money launch. The driver then is the driver now:
the archetypal founder vibecodes a tool and wants $9.99/month for it.

- `20260914140000` + `20260914140001` — `fuime_offers.billing_interval`, NULL =
  one-time, constrained to `month`/`year`. Added unvalidated then validated in a
  second migration, per the Strong Migrations house rule.
- `Fuime::Offer` — `#recurring?`, `#one_time?`, `#price_cadence`, and
  `#price_sentence` now leads with the cadence and DISPLACES the unit label. "$9.99
  per lawn per month" reads as a rate for a thing; the one fact a buyer must not
  miss is that it repeats.
- `Fuime::PaymentLinkService` — takes `offer:`, switches to `mode: "subscription"`
  with a `recurring` price, and puts metadata in `subscription_data` rather than
  `payment_intent_data` (Stripe gives a subscription no PaymentIntent to hang it on,
  and that metadata is the only way a renewal months later can be attributed).
- **`Fuime::PaymentWebhookHandler#record_subscription_invoice`, from `invoice.paid`.**
  Neither existing path works for a renewal: `checkout.session.completed` is refused
  for subscription mode and fires once anyway, and Stripe does not copy subscription
  metadata onto the renewal's PaymentIntent — so renewals would have vanished
  silently. The fee is RECOMPUTED per renewal rather than reusing the
  `fuime_fee_cents` stamped at signup, which would bill a venture forever at the plan
  it had the day a customer subscribed.

**The collision this was built around.** Fuime bills its own family plan through
Stripe Billing on the SAME platform account, and `Fuime::SubscriptionWebhookHandler`
finds those rows by `fuime_event_id` — which an operator's subscription must also
carry. Without a discriminator, a customer cancelling a teenager's $9.99 tool would
have written that `canceled` status onto the venture's own plan row. Operator sales
are now stamped `fuime_subscription_kind: "operator_sale"`
(`PaymentLinkService::OPERATOR_SALE_KIND`) and the plan handler refuses anything
stamped. Specced in both directions.

⚠️ **Known gaps, both documented in code rather than left as surprises:**
self-serve cancellation does not exist (the pay page directs buyers to
support@fuime.com — an unclear cancellation path is what the FTC negative-option
rules target, and under MoR the chargeback is Fuime's); and a dropped `invoice.paid`
is not recoverable, because `MissedMorPaymentSweep` lists PaymentIntents and skips
invoice-backed ones. A subscription-aware backfill has to list invoices.

### 2. One flat price: 5% + 50¢, no monthly fee

Founder's decision, matching the merchant-of-record market (Paddle, Lemon Squeezy and
Polar's entry tier are all 5% + 50¢ and none charges a monthly fee). Anything outside
the standard rate is a sales conversation.

- `Event::Plan::Free::REVENUE_FEE` 0.07 → **0.05**. `MINIMUM_FEE_CENTS` was already 50¢.
- **Nothing is gated.** `Free#features` no longer subtracts `api_keys`, and
  `User#venture_slot_available?` always answers true. The one-venture blocker is gone
  from `Event::Application#activation_blockers`, and
  `_family_plan_banner.html.erb` renders nothing.
- `Event::Plan.fuime_price_label` — the ONE public price, stated as rate + floor,
  because a sale is charged `max(5%, 50¢)` and "5%" alone describes a price Fuime does
  not charge (L8).
- **`Event::Plan::Pro` is retired, not deleted** (Rule 2). Its rate already delegated
  to Free so nobody on it is worse off. `#monthly_fee_cents` deliberately still reports
  $19.99 — that is what STRIPE is billing until somebody cancels, and a plan reporting
  $0 while a parent's card is charged would make the app lie about a real debit.
- `Fuime::BillingController#subscribe` refuses, server-side. The button was never the
  control: that route is reachable by a bookmark or a back-button re-post, which is the
  hole the old duplicate-subscription guard was written for. `#portal` is untouched and
  is now the only Stripe writer there — retiring a plan must not trap the families
  still paying for it.

⚠️ **OPERATIONAL, NOT CODE: every live `Fuime::Subscription` with no event is still
billing $19.99.** Cancelling them is a Stripe action. The billing page now leads with
"This subscription no longer gives you anything… please cancel it."

**A factual error corrected while rewriting the site.** Every page said Stripe's
2.9% + 30¢ "applies on top". Under merchant-of-record that is false — Fuime is the
legal seller, so Stripe bills Ninth Street Labs and the fee comes out of Fuime's cut
(`Event::Plan::Pro` header; `PayablesLedger#processing_fee_cents` is $0 on every MoR
sale). The site had been overstating what sellers pay by roughly three points. Fixed
across `site/{index,pricing,parents}.html`, `site/site.js`, `site/docs/BRIEF.md`.

`spec/fuime_marketing_pricing_spec.rb` was rewritten to enforce the new contract:
no page may quote 5% without the 50¢, none may advertise a second tier or a 7% rate,
and every public price page must offer the sales route.


## 2026-09-14 — What the business sold (Tier 2)

`PADDLE_GAP_ANALYSIS.md` §3.7 recorded the absence: Fuime's seller-side reporting
was balances plus *spend* breakdowns plus an income-tax estimate, and the only
time-bucketed chart in the app was the admin waitlist sparkline. Nothing could
answer what a founder actually sells.

That was structural rather than an oversight. HCB's ledger aggregates by **memo
prefix**, and `Fuime::Offer` had no association to the money it made — so "which
product earns most" had nowhere to come from.

- **`fuime_sale_jurisdictions` → `fuime_sales`** (`20260914150000`), plus
  `fuime_offer_id`. Renamed the day after it was created: it was named for the
  nexus problem it was built for, but what it holds is one row per MoR sale and
  jurisdiction is a property OF a sale. A table called `sale_jurisdictions` is
  one nobody thinks to join to. `safety_assured` on the rename is justified in
  the migration — same-day table, never deployed, one writer, no rows; if any of
  those stops being true that migration is wrong.
- **`Fuime::SalesReport`** — revenue, count, average sale, revenue over time
  (day/week/month), top offers, off-storefront revenue, revenue by jurisdiction.
- **`/:event_slug/sales`** and a nav item. Authorised on `show?`, the same as
  Taxes and the ledger — a guardian reads this class of information and there is
  nothing here to write.

**Deliberate refusals, all specced:**

- **No refund rate.** Refunds are ledger reversals and are not written to
  `fuime_sales`, so a refunded sale still counts as revenue. Half-answering it —
  refunds from one source, sales from another — would produce a number that
  disagrees with the payouts page for reasons nobody could explain. The service
  carries `#caveats` and the view renders them, so no surface can show these
  figures without saying what they are not.
- **Nothing about buyers.** No repeat-purchase rate, no LTV, no cohorts. There
  is no buyer entity — buyer identity lives in Stripe. Those need a customer
  record first, not a cleverer query.
- **Sparse vs filled series are separate methods.** Filling empty buckets is a
  presentation decision (a chart wants zeroes, a table wants them omitted) and a
  service that guesses gets it wrong half the time.

⚠️ **Still uncomputable: checkout conversion.** `ahoy` is installed and genuinely
used (~10 call sites in inherited HCB controllers), but nothing tracks the
storefront or the payment page. Closing that means tracking visitors on pages
minors visit, which is an L7 decision rather than a code change — not taken
unilaterally.

**Correction to an earlier note in this log:** an earlier research pass recorded
"zero `ahoy.track` calls in `app/`". That was wrong — the matches were in
compiled JS bundles and there are real call sites in HCB controllers. The
conclusion it supported still holds: none of them are on the commerce path.


## 2026-09-14 — Outbound webhooks (Tier 3)

`PADDLE_GAP_ANALYSIS.md` §3.8 called this the first-order developer gap, and it
was the starkest absence in the comparison: no table, no deliverer, no signer, no
retry queue. A seller's server was never told a sale happened — the only "did I
get paid" signal was polling the payment-links API. It is also what lets somebody
build ON Fuime rather than merely use it.

- `20260914160000`/`160001` — `fuime_webhook_endpoints` and
  `fuime_webhook_deliveries`. Two tables, following the event/notification split
  Paddle draws: one sale sent to three endpoints has three independent outcomes,
  and a failing endpoint must not rewrite history for a sale that happened.
- `20260914160002` — the secret column renamed to `secret_ciphertext`. Lockbox's
  convention, which `Fuime::ApiKey` already followed; named `encrypted_secret`
  first, which left the model with no writer.
- `Fuime::WebhookEmitter` — one entry point, a deliberately small event
  vocabulary (`sale.completed`, `sale.refunded`, `payout.paid`). Never raises:
  every caller is on a money path and a founder's broken endpoint must not stop a
  sale landing.
- `Fuime::WebhookDeliverer`, `DeliverWebhookJob` (self-rescheduling),
  `SweepWebhookDeliveriesJob` (10-minutely, for deliveries orphaned by a worker
  restart).

**The signature is deliberately Stripe-shaped** — `Fuime-Signature: t=…,v1=…`
over `"#{t}.#{body}"`, SHA-256. Fuime's own receiver already verifies exactly
this shape, every payment platform uses it, and the libraries exist. A novel
envelope buys nothing and costs every integrator an afternoon.

**Divergence from Paddle, deliberate:** they retry 60 times over 3 days. Fuime
retries 5 times over ~24 hours. Paddle's receivers are companies running real
infrastructure; Fuime's are a teenager's Vercel project or a Zapier hook, and an
endpoint still down after a day is not coming back on its own. Revisit with real
delivery data rather than by argument.

### ⚠️ The security, which is most of the work here

An outbound webhook is a server-side fetch to a user-supplied address — textbook
SSRF. `169.254.169.254` is cloud instance metadata; `localhost:6379` is Redis.
Fuime would make those requests from inside its own perimeter, on a user's
instruction.

- `WebhookEndpoint` validates HTTPS and rejects loopback/private/link-local. This
  catches **literal IPs only** and exists to give a founder a readable error.
- **The load-bearing control is in the deliverer**: DNS is re-resolved at request
  time and the socket is **pinned** to the address just checked (`http.ipaddr`).
  Without the pin, Net::HTTP resolves the name a second time and a DNS-rebinding
  answer can differ from the validated one — the check would be decorative.
- A blocked address is **not retried** and disables the endpoint. Retrying is how
  an SSRF probe gets five attempts instead of one.
- `MAX_ENDPOINTS_PER_EVENT = 5`. Unbounded fan-out of a minor's sale data to
  arbitrary hosts is a data-egress surface, not a feature.

**Not built:** no seller-facing UI to create endpoints yet (API/console only), no
`sale.refunded` or `payout.paid` emission (the types exist; only
`sale.completed` fires), and no delivery-log screen.

---

## 2026-09-14 — The marketing site opens, and its pricing stops disagreeing with the code

**Files:** `site/server.js` · `site/site.js` · `site/fx/ledger-bus.js` · `site/fx/split.js` ·
`site/style.css` · `site/sitemap.xml` · `site/robots.txt` · `site/package.json` ·
`site/index.html` `site/pricing.html` `site/parents.html` `site/start.html`
`site/start-scroll.html` · 17 new pages · `site/chrome/*` · `site/tools/sync-chrome.mjs` ·
`site/test/{server.test.mjs,copy-guard.mjs}` · `site/docs/{BRIEF.md,AUTHORING.md}` ·
`spec/fuime_marketing_{copy,pricing}_spec.rb`

Not an upstream divergence — `site/` has no counterpart in hackclub/hcb — but recorded here
because it changes what fuime.com asserts about the app, and L8 exists because that went
wrong before.

### The site was one page

`server.js` carried a `CLOSED` set that 307'd `/home`, `/pricing` and `/parents` to `/`, and
`/` served the dive (`start.html`). `index.html` — the landing page, 1,186 lines, written and
styled — was unreachable, and `sitemap.xml` listed a single URL. `CLOSED` is now empty (kept,
not deleted: closing again is a real operation and the three properties it needed are
documented in place). `/` serves `index.html`; the dive keeps its frame ladder at `/dive`;
`/home` and `/index` 308 to `/`.

### The pricing on the page was not the pricing in the code

PR "One price, and the site stops overcharging people on paper" (467798963) rewrote the
comments and the summary string and left the arithmetic. Still live after it:

- `site.js` and `fx/ledger-bus.js` both ran the retired take-rate with **no 50¢ floor**, and
  both computed `lands = amount - stripe - fuime` — subtracting Stripe's fee from the seller,
  which is the exact claim that commit says it corrected. Under MoR Stripe bills Ninth Street
  Labs; `PayablesLedger#processing_fee_cents` is $0 on every MoR sale.
- The worked example printed a fee labelled `5% + 50¢` whose value was the old rate, deducted
  Stripe, and totalled `$360.10` on a $400 sale. Correct figure: **$380.00**.
- All four `.split-mount` bars shipped `90/7/3`.

Now `min(max(amount × 5%, 50¢), amount)` in all three places, with `lands = amount - fee`.
The split bar is `95/2/3` and its three segments sum to the sale — `YOU $380.00 ·
FUIME $8.10 · STRIPE $11.90` — so Stripe's cost is visible as a slice of fuime's cut rather
than a deduction from the seller's.

**The fee is a FLOOR, and the site described it as additive.** `5% + 50¢` is Paddle's shape;
`min(max(...))` is fuime's, and it is never more than Paddle's at any sale size. Requoted as
"5%, minimum 50¢" in 14 places.

⚠️ **Open, app-side, not fixed here:** `Event::Plan.fuime_price_label` (`app/models/event/plan.rb:215`)
returns `"5% + $0.50"` — additive, overstating fuime's own fee at every amount, and pinned by
`spec/models/event/plan_pricing_spec.rb:32`. Left alone to avoid colliding with concurrent work
in `app/`.

### The guards asserted strings, not numbers

Every suite passed throughout the above, because they check that "5%" and "50¢" appear.
Acceptance criterion 14 in `BRIEF.md` is new and says to check the rendered figure.

### Chrome is stamped, not copied

`BRIEF.md` required byte-identical nav and footer "on all three pages". At 22 that is not
keepable by hand, and the three shipped pages had already drifted (`index.html` carried a
`.foot__status` row the others did not). Chrome now lives in `site/chrome/` and
`tools/sync-chrome.mjs` writes it into every page; `npm test` fails if any page is stale. Still
no build step — the pages in git contain the full markup and ship as they are.

### Also closed

- **`site/docs/` was publicly served.** `PUBLIC_DIRS` included `docs`, so
  `https://fuime.com/docs/BRIEF.md` returned the internal contract — including the list of
  claims the site may not make. Removed from the regex.
- **The `.beta` chip said "Private beta"** on every page, and several pages said nothing is
  billed "during the private beta" / "at launch the fee only applies". The product has been
  live and charging since 2026-08-20. `BRIEF.md` already banned the claim.
- **`fx/threshold.js`** teaches a monthly-fee threshold that no longer exists. Left loaded;
  `ledger-bus` now publishes `over: false` so it renders nothing.

### Positioning

Founder's call, 2026-09-14: *"our target is not only teens, we just simply allow teens."*
fuime is a general-purpose merchant of record; the guardian layer is a differentiator, not the
frame. `PADDLE_GAP_ANALYSIS.md` §6 posed this and said it belonged to the founder. `BRIEF.md`
carries the answer, with a bold caveat that positioning as a Paddle peer is not permission to
claim Paddle's capabilities — fuime is USD only, US only, services and digital goods only,
with tax registrations in zero jurisdictions.

### Adding a page now touches five hardcoded lists

`PUBLIC_FILES` (server.js — an allowlist; without it a page answers 308 → 404),
`public_pages` (copy spec), `public_price_pages`/`marketing_files` (pricing spec),
`PUBLIC_PAGES`/`PRICE_PAGES` (copy-guard.mjs), `PAGES` (server.test.mjs). Documented in
`BRIEF.md` § "Adding a page — the five lists".

`site/test/copy-guard.mjs` is new: an offline replica of the two rspec guards, because both
need a Rails boot and a database and cannot run on a machine without the gem bundle — which is
how a page ships unchecked.

### Canonicals followed the pages

Moving the front door left three `<link rel="canonical">` tags pointing at redirects —
`index.html` at `/home` (now a 308), `start.html` at `/` (it is `/dive` now), and
`start-scroll.html` at `/start`, which is a 307 to the app's sign-up on another origin.
All three repointed, along with the in-body `/home#how` links on `pricing.html` and
`parents.html`.

**Verification:** chrome 22/22 in sync · copy-guard 22/22 clean · `server.test.mjs` 25/25 ·
`waitlist.test.mjs` 18/18 · all 22 URLs answer 200 · every footer href resolves · no page
references a missing image · FAQ JSON-LD matches its page verbatim (17 and 6 Q&A, 0 drift).
`bundle exec rspec` could not be run here — `bundler: command not found: rspec`.


## 2026-09-14 — Who bought

The gap behind every analytics question Fuime could not answer — MRR, churn, LTV,
cohorts, repeat purchase all need a customer before they need a query
(`PADDLE_GAP_ANALYSIS.md` §3.5, §3.7) — and the founder-facing half is simpler
than that: a teenager mowing a lawn needs to know whose lawn it is.

**The data was already arriving and being dropped.** Stripe puts the buyer's
email and name in `session.customer_details`, which the webhook handler already
read for `.address` only. Same shape as the jurisdiction fix earlier today.

- `20260914170000` — `fuime_customers`. `20260914170001` — `fuime_customer_id` on
  `fuime_sales`, its own migration because indexing an existing table wants
  `algorithm: :concurrently` and therefore its own `disable_ddl_transaction!`.
  (Deliberately NOT a third `safety_assured`.)
- `Fuime::Customer` — upsert on `(event_id, email)`, email normalised, first
  purchase never moves, last purchase never moves backwards. Never raises.
- `Fuime::SalesReport#customers`, `#repeat_customer_count`, `#top_customers`; the
  dashboard shows a customer count with "N came back" and a named list with
  emails and purchase counts.

**Scoped per venture, on purpose.** One person buying from two ventures is two
rows. That costs a little denormalisation and buys the property that venture A
cannot learn its customer also buys from venture B — which a global customer
table would make one JOIN away, on a platform whose operators are minors and
whose buyers never agreed to be tracked across unrelated businesses (L7). A
founder sees everything about their OWN customers.

**A sale without a customer is still a sale.** A wallet payment can complete with
no email, and a raw `payment_intent.succeeded` carries no `customer_details`. The
customer write never blocks the ledger line; specced.

`stripe_customer_id` is captured where Stripe supplies one. That is what a
billing-portal session is opened against, so it is **the precondition for
self-serve cancellation** — the FTC click-to-cancel gap recorded against the
recurring-billing work. Now unblocked.

⚠️ **DISCLOSURE, NOT CODE.** Fuime is the merchant of record, so Fuime collects
this data and shares it with the operator who fulfils. The terms and the privacy
policy have to say so. `Fuime::Customer`'s header notes it; a comment does not
discharge the obligation. This is a copy change on `/terms` and the privacy page,
and it is outstanding.

**Still absent: churn and cohorts.** They need subscription STATE — who is
currently active — and only completed sales are stored. Inferring churn from gaps
between purchases produces a figure that disagrees with Stripe.

---

## 2026-09-14 — Sandbox Mode: a founder can rehearse a sale on their own storefront

**Files:** `db/migrate/20260914190000_add_sandbox_mode_to_events.rb`,
`db/migrate/20260914190001_create_fuime_test_sales.rb`,
`db/migrate/20260914190002_add_stripe_session_to_fuime_test_sales.rb`,
`app/services/fuime/sandbox_checkout.rb`, `app/services/fuime/payment_link_service.rb`,
`app/services/stripe_service.rb`,
`app/models/fuime/test_sale.rb`, `app/models/event.rb` (one association),
`app/policies/event_policy.rb` (`sandbox?`, `manage_sandbox?`),
`app/controllers/fuime/sandbox_controller.rb`,
`app/controllers/fuime/checkouts_controller.rb`,
`app/controllers/fuime/storefronts_controller.rb`,
`app/controllers/fuime/payment_pages_controller.rb`,
`app/helpers/fuime_helper.rb` (`sandbox_rehearsal?`),
`app/helpers/events_helper.rb` (nav item), `app/views/fuime/sandbox/show.html.erb`,
`app/views/fuime/_sandbox_banner.html.erb`, `app/views/fuime/storefronts/show.html.erb`,
`app/views/fuime/payment_pages/show.html.erb`, `config/routes.rb`,
`spec/requests/fuime_sandbox_spec.rb`, `spec/factories/fuime/test_sale_factory.rb`.

**What it is.** A founder switches Test mode on, opens their **real** storefront,
presses Buy, and gets **Stripe's own hosted Checkout page in test mode** — the
real page, Stripe's Test Mode banner, `4242 4242 4242 4242`. They come back and
the rehearsal is listed. Nothing moves anywhere.

**Why.** The first time a teenager saw their own checkout work was when a real
customer paid — or, more often, did not, because something about the link was
wrong and nobody found out. There was no way to answer "does my pay link
actually work?" short of charging your own card. Stripe and Paddle both ship a
test mode; Fuime shipped none, and its users are the population least able to
debug a payment flow by reasoning about it.

**Why not `demo_mode`.** Upstream's Playground Mode already means "this whole
venture is pretend" and is wired accordingly — excluded from stats, Discover,
indexing, ACH, disbursements, and Column account numbers. That is right for
`Fuime::Playground`'s pitch venture and wrong for a real one: flipping a live
business into `demo_mode` would hide money it has actually earned and block
payouts it is owed. `sandbox_mode` is the opposite shape — the venture stays
completely real, and only its own operator's Buy click changes.

**The load-bearing decision: test money never becomes canonical.** A venture's
balance is `canonical_transactions.sum(:amount_cents)`
(`Event#settled_incoming_balance_cents`), unfiltered, and every figure a family
sees or is paid from descends from it — `#balance_available_v2_cents`,
`Fuime::PayablesLedger`, the payout batch, the fee accrual, the exports. Marking
a canonical transaction as "test" and filtering it out would mean correcting each
of those call sites inside the pipeline Rule 3 forbids touching, with a wrong
balance or a wrong payout as the cost of missing one. So a rehearsal writes a
`Fuime::TestSale` and nothing else: no Stripe call, no ledger line, no
`Fuime::Sale`, no customer row, no fee, no webhook. The property holds without
anyone remembering to maintain it. Specced from the outside
(`not_change(CanonicalTransaction, :count)` and five siblings).

**Real Stripe test mode, not a mock — and the mock was deleted.** The first cut
of this faked the checkout entirely. That was replaced because *a mock cannot
fail the way production fails*: the hosted page rendering, the redirect, the
success URL landing on the right screen are the parts most likely to be broken
for a given venture, and a mock skips exactly those. `render.yaml` already
provisions `STRIPE__TEST__SECRET_KEY` on the live services alongside
`STRIPE__LIVE__*`, so this needed no new credential —
`StripeService.sandbox_secret_key` fetches the `:test` key explicitly and is the
one place in the app that deliberately ignores `STRIPE_MODE`.
`create_mor_checkout_session` already passed `api_key:` per call, so the change
there is one argument.

**`livemode: false` is the ledger gate, and it is stronger than a flag of ours.**
`Fuime::SandboxCheckout` records a rehearsal only after Stripe itself reports
`livemode == false` — the payment processor's own assertion that no money moved.
A bug that sent a live session id down this path could not turn a real payment
into a discarded test row. It also checks `payment_status == "paid"` and that the
session's `fuime_event_id` matches the venture, so a session id cannot be
replayed against another venture's page.

**No webhook, on purpose.** Stripe scopes webhook endpoints per mode, with their
own signing secret; Fuime has one mode-agnostic `FUIME_STRIPE_WEBHOOK_SECRET`, so
a test-mode delivery would fail verification against it. Instead the success URL
carries Stripe's `{CHECKOUT_SESSION_ID}` template and the return leg retrieves the
session — Stripe is still the source of truth, and the founder is standing right
there, so there is nobody to be asynchronous for. Idempotent on a unique index
over `stripe_checkout_session_id`, so a refresh does not double-count. A webhook
can be added later for the founder who closes the tab; it would post through the
same class.

**The safety property: a customer is never diverted.**
`Fuime::CheckoutsController#sandbox_checkout?` requires BOTH the venture flag and
`EventPolicy#manage_sandbox?` for the person clicking. A customer, a stranger
with the link, a signed-out visitor and an operator of a *different* venture all
fail it and reach real Stripe. That is what makes the flag safe to leave switched
on — the worst case for a founder who forgets is a banner they stopped reading,
not a lost sale. Asserted from both sides: the customer writes no rehearsal AND
`Fuime::PaymentLinkService` receives `.new`.

**Two deliberate bypasses**, both narrowed by that same predicate:
- `refuse_minor_buyer` is skipped for a rehearsal. The rule exists to stop a
  minor being CHARGED; a rehearsal charges nobody, and the founder rehearsing is
  a teenager, so applying it would make the feature unusable by the only people
  it was built for.
- `@accepts_payments` is ORed with `sandbox_rehearsal?` on the storefront and pay
  page, so the Buy button renders before the venture can take real money, and
  `create_mor_checkout_session` skips `selling_blockers` for a rehearsal. That is
  the moment a founder most wants to know their link works, and a test-mode
  session can take money from nobody. (A venture in that state cannot publish an
  offer — `only_a_selling_venture_may_publish` — so the rehearsal runs through the
  free-amount box; the Sandbox page says so.)

⚠️ **`FuimeHelper#sandbox_rehearsal?` and `CheckoutsController#sandbox_checkout?`
must agree condition for condition**, including `StripeService.sandbox_available?`.
The helper opens the Buy button on a venture that cannot take real money, so if it
said yes where the checkout said no, the founder's click would fall through to the
LIVE path — a real charge on a page that had just told them it was a test. Both
carry the comment.

**Copy corrected on three success screens.** The storefront's "It'll appear on
the ledger once Stripe confirms it", the pay page's "Stripe has emailed you a
receipt", and the pay-page thank-you are all false for a rehearsal. Each now
branches on `sandbox_rehearsal?`.

**Guardian reads, operator writes.** `sandbox?` = `offers?` so a guardian sees
the page and the rehearsals; `manage_sandbox?` = `manage_offers?` so only the
operator flips the switch. Same split, and the same reasoning, as pricing.

**Not done:** test purchases are not shown on the ledger page itself, only on
`/:event_slug/sandbox`. Interleaving them into the transactions list was
considered and rejected for this pass — a row that looks like a ledger line and
is not is the exact confusion the separate table exists to prevent.

---

## 2026-09-15 — Admin fee pages are legacy HCB; category labels move to Fuime vocabulary

**`BankFee` / `FeeRevenue` are dead under merchant-of-record.** Evidence, not inference:

- `BankFeeService::ProcessSingle` settles a BankFee with `ColumnService.post
  "/transfers/book"`. Fuime has no Column relationship, so a BankFee can never leave
  `pending`.
- `FeeRevenue#event` returns `Event.find(EventMappingEngine::EventIds::HACK_CLUB_BANK)`
  — id 636, Hack Club's own org, not Ninth Street Labs.
- `FeeEngine::Create` marks every Fuime-keyed transaction `revenue_waived` with a zero
  amount (the 2026-08-13 divergence), so a Fuime venture never accrues a fee balance,
  never appears in `Event.pending_fees_v2`, and so `BankFeeService::Weekly` never builds
  a BankFee or a FeeRevenue for it.
- Fuime's real platform fee is written at checkout by
  `Fuime::PaymentWebhookHandler#record_platform_fee` as its own ledger line
  (`Fuime::VentureLedger.fee_key`), at `Event#fuime_fee_cents_on` = `max(5%, 50c)`.

| Change | Why | Files |
|--------|-----|-------|
| `/admin/bank_fees`: dropped the always-empty "Memo" and "Actions" columns; Fuime Code links to its detail page; Event links by name; amount uses `render_money`; status uses `#state_text`; FUIME-DISABLED header comment | BankFee has no memo of its own (it lives on the HcbCode, reachable only via a `find_or_create_by` write mid-render) and routes expose only `get "bank_fees"` — there is no action to offer | `app/views/admin/bank_fees.html.erb` |
| `#bank_fees` preloads `:event` | The table now links each row's event | `app/controllers/admin_controller.rb` |
| `/admin/fee_revenues`: FUIME-DISABLED header comment + explicit L8 warning on "Uncharged Fee Balance" | That figure is `Event#fee_balance_v2_cents`, a percentage-only accrual with **no 50c floor**, so it cannot match what Checkout charged; and under MoR the fee was already taken. Non-zero means a stray accrual (seed/playground/invoice), not money owed. Number deliberately left as computed — the accrual is the thing to fix, not the view | `app/views/admin/fee_revenues.html.erb` |
| Removed "Bank fees" from `admin_queues` | `admin_queues` is work outstanding; a pending BankFee is not work (nothing creates one, nothing can settle one). Also L5: "bank" | `app/helpers/static_pages_helper.rb` |
| `hq_only` is now actually read | The flag shipped with upstream and `Definition#hq_only?` existed, but no caller ever used it, so operators were offered Fuime's internal bookkeeping categories on their own ledger. Filtered unless `admin_context`, keeping any already-assigned category so an admin's choice is not blanked | `app/views/hcb_codes/_transaction_category_form.html.erb` |
| Category **labels** only (slugs unchanged, Rule 6): `hcb-revenue` "HCB Revenue" → "Fuime revenue"; `bank-fees` "Bank fees" → "Payment processing fees" (L5); `fiscal-sponsorship-fees` → "Fuime service fees" (matching the `fiscal_sponsorship_fee` type filter relabelled in PR #105 — deliberately NOT "platform fee", which is the *live MoR* fee line and a different thing); `project-supplies` → "Supplies / inventory" | Slugs are load-bearing — `hcb-revenue` in `FeeRevenueService::CreateCanonicalPendingTransaction` and `EventMappingEngine::Map::HcbCodes::Short`, `bank-fees` in `Reimbursement::ExpensePayout`, plus existing `transaction_categories` rows. Labels are read from JSON at render time, so relabelling is safe with no migration | `db/data/transaction_categories.json` |

**Left alone deliberately:** `PendingTransactionEngine::…::ImportSingle::Invoice` categorises
an invoice payment as `"donations"` — wrong vocabulary for a teen business, but changing
the slug the importer writes is a data question, not a copy one. `config/schedule.yml`
still schedules `BankFee::WeeklyJob` and `BankFee::NightlyJob`; harmless today only
because `pending_fees_v2` is empty, and a stray accrual would put the nightly job into
`ColumnService`.

**Routes removed** (`config/routes.rb`, admin namespace): `get "bank_fees"` and
`get "fee_revenues"`. Both pages are for a model that cannot hold Fuime data. /admin is a
founder-only console, so no rendered "this page is legacy" banner was added — the
reasoning lives in the ERB comments above.

**Also legacy, not changed here:** the public v3 API exposes `GET /organizations/:id/hcb_fees`
and `GET /hcb_fees/:hcb_fee_id` over `org.bank_fees` (`app/api/api/v3.rb`). Under MoR that
list is permanently empty; a founder looking for their Fuime fees over the API needs the
ledger, not this resource.

## 2026-09-15 — Four more modules that were hidden but not refused

`Fuime::DisabledModules` blocks at the request level precisely because hiding a nav
link is not enforcement. A sweep of every controller with a state-changing route,
checked against `Fuime::DisabledModules.all_gated_prefixes`, found four more modules
whose nav entry was already hidden and whose POST was not.

Added to `SPONSOR_BANKING_CONTROLLER_PREFIXES` (they come back with the rail, not
before it):

| Prefix | Why it was reachable | Why this list |
|---|---|---|
| `paypal_transfers` | `PaypalTransferPolicy#create?` → `EventPolicy#create_transfer?`, which says yes to any manager. The last of `Reimbursement::PayoutHolding#payout_transfer`'s five rails still off the list — the identical gap `wise_transfers` was added to close | Outbound money; returns with a sponsor bank |
| `payments`, `payees`, `payroll`, `employees`, `employee` | HCB's contractor/payroll module. The "Payments"/"Contractors" nav entries were already gated on `Fuime::Features.sponsor_banking?` over the comment "a contractor payment that cannot originate is a trap page"; only an upstream Flipper rollout flag stood between a manager and a POST | `Payment::Attempt::PAYOUT_METHOD_TRANSFER_MAPPING` resolves every payout method to IncreaseCheck / AchTransfer / Wire / WiseTransfer — all four already blocked. An approved payment was an obligation with no door out, exactly like an approved reimbursement report |
| `column/account_number` | `Column::AccountNumberController#create` provisions a real deposit account at Column, rescuing `Faraday::Error` — the `wise_transfers` signature, a live third-party call where a refusal belonged. `AccountNumberPolicy#create?` admits any manager on a plan carrying `account_number`, i.e. every Standard venture | Returns with the bank relationship it describes |

`events/show.html.erb` says account numbers "cannot be gated by controller prefix"
because EventsController serves them. True of the **page**; the **write** has a
controller of its own, and that is what is now blocked.

**Checked and deliberately NOT added:**

- `bank_accounts` — reported as a gap; it is not. Every write on `BankAccountPolicy`
  answers `user.admin?` (reads answer `user.auditor?`), and admins are exempt from this
  filter anyway, so listing it would change no request's outcome while implying it had.
  It is HCB's Plaid bank **feed**, not Fuime's payout destination
  (`Fuime::PayoutMethodsController` over `Fuime::PlaidLinkService`) — the spec now
  asserts that distinction so the next audit does not re-report it.
- `g_suites`, `g_suite_accounts`, `g_suite_aliases` — writes are all `user.admin?`.
  But see the open item below.
- `sponsors` / `api/v4/sponsors`, `payment_recipients`, `mailbox_addresses` (already
  refuses in-controller), `contracts`, `contract/parties`, `raffles`,
  `suborganizations` — no money movement and no provisioning a non-admin can trigger.

**Open, and NOT fixable as a prefix:** `POST /:event_id/g_suite_create` is
`EventsController#g_suite_create`, authorized by `EventPolicy#g_suite_create?` =
`admin_or_manager? && plan.google_workspace_enabled?` — and Standard carries
`google_workspace`. So a venture manager can still run `GSuiteService::Create` by URL
while `g_suite_overview?` is hardcoded `false` and the nav is hidden. The fix belongs
next to `g_suite_overview?` (return `false` from `g_suite_create?` and
`g_suite_verify?`), not in this concern — a `events` prefix would take the whole
venture down with it.

---

## 2026-09-15 — The admin Ledger section: empty columns, dead actions, bank-feed vocabulary

The complaint that started this: on `/admin/pending_ledger` the `Actions` column
header rendered an empty cell on every row. Its two links had been ERB-commented
upstream because `admin#transaction` loads a `CanonicalTransaction` and a pending
row has none — so the column was a header over nothing. The same shape recurred
across the section.

What was verified before changing anything (grep for the *writers*, not the readers):

- **`RawCsvTransaction` is alive and central under MoR.** `Fuime::ConnectSettlementSweep`
  (`FUIMECONNECT`), `Fuime::VentureLedger` (`FUIMEINTERNAL`) and `Fuime::Playground`
  (`FUIMEPLAYGROUND`) all post through `RawCsvTransactionService::Create` — the narrowest
  legitimate entry into the pipeline (Rule 3). `/admin/raw_transactions` is therefore the
  raw feed behind every settled Fuime line, not a dead CSV importer.
- **`Ledger::Item` is written for every CT and CPT** by `assign_ledger_item` callbacks,
  independent of the `FUIME_NEW_LEDGER` kill switch. `/admin/ledger_items` has real data.
- **`RawStripeTransaction` is Issuing-only**, imported by
  `TransactionEngine::RawStripeTransactionService::Stripe::Import`. MoR Checkout writes
  `RawPendingDonationTransaction` + `RawCsvTransaction` and never this. That settles
  `/admin/unknown_merchants`.
- **`Admin::LedgerAudit::GenerateJob` samples only `raw_pending_stripe_transaction`**
  card authorisations, so the weekly audit is empty by construction here. The manual
  "Flagged Transactions" queue is the live half, and it works under MoR.

| Change | Why | Files |
|--------|-----|-------|
| New `fuime_stripe_dashboard_url(ledger_key)` helper | Every Fuime line is keyed on its Stripe object (`fuime_<pi_…>`, `fuime_fee_<pi_…>`, `fuime_payout_<po_…>`); pending rows carry it on `RawPendingDonationTransaction#donation_transaction_id`, settled rows on the bracketed memo suffix. Honours `StripeService.mode` so a test-mode fork links at `/test/…` | `app/helpers/fuime_helper.rb` |
| `/admin/pending_ledger`: empty "Actions" → "Stripe" (the dashboard link); Fuime Code and Event ids are now links | The reported bug. Mapping a pending row to a CT is not an action that exists | `app/views/admin/pending_ledger.html.erb` |
| `/admin/ledger`: removed the "Exclude Top Ups" control; "Bank account" → "Source"; removed the `BUSBILLPAY` ACH hint and its row-highlight term; Fuime Code links; Stripe link added; fixed a `clas=` typo | `not_stripe_top_up` matches HCB `topup_stripe_job` memos and `BUSBILLPAY` is HCB ACH origination — neither can occur. "Bank account" is actively misleading: there is no bank feed, the value is the pseudo-account (`FUIMECONNECT` / `FUIMEINTERNAL` / `FUIMEPLAYGROUND`) | `app/views/admin/ledger.html.erb`, `app/controllers/admin_controller.rb` |
| `/admin/raw_transactions`: source filter now plucks from `RawCsvTransaction` instead of `HashedTransaction`; "Bank Identifier" → "Source"; empty "Actions" now links the `CanonicalTransaction` (or says Hashed/Unhashed) plus Stripe; controller preloads both | The filter offered `STRIPEISSUING1` and Plaid/Column identifiers no `RawCsvTransaction` has ever had, so choosing one returned zero rows | `app/views/admin/raw_transactions.html.erb`, `app/controllers/admin_controller.rb` |
| `/admin/raw_transaction_new`: same filter fix; default `FSMAIN` → `FUIMEINTERNAL`; label → "Source" | `FSMAIN` is HCB's SVB operating account | `app/views/admin/raw_transaction_new.html.erb` |
| `/admin/hcb_codes`: dropped the empty "Actions" column; "User" → "Card user"; guarded a nil event | The memo is already the link to the record. The user cell only ever fills for Issuing card spend; a MoR sale has an anonymous buyer | `app/views/admin/hcb_codes.html.erb` |
| `/admin/ledger_items`: dropped the "Actions" column; memo links the Fuime code directly | "View", "Fuime Code" and the memo were three links to one destination — `Ledger::ItemsController#show` redirects to `hcb_codes#show` for anyone outside `FlipperGroups.hcb_engineer?`, a `HackClub::OrgChart` list that resolves to nobody in this fork | `app/views/admin/ledger_items.html.erb` |
| `/admin/transaction/:id`: "Bank account" → "Source"; added a Stripe row; removed the "Map to a Wire" / "Map to a Wise transfer" columns and the suggested-Wise block's query; disabled the DonationPayout query; **fixed a latent 500** | `wires` and `wise_transfers` are both refused by `Fuime::DisabledModules`, so those selects were empty and their Set buttons could only no-op. The 500: the "Potential Pending Transactions" table called `cpt.event.name` on rows from `CanonicalPendingTransaction.unmapped`, where `event` is nil by definition | `app/views/admin/transaction.html.erb`, `app/controllers/admin_controller.rb` |
| Ledger audits: dropped two `Event::Plan::HackClubAffiliate` branches (a red row highlight and an `--hcb-primary` border); documented why the weekly audit is empty | That plan declares `selectable? false` and "Not a Fuime plan", so neither branch can match | `app/views/admin/ledger_audits/tasks/{index,show}.html.erb`, `app/controllers/admin/ledger_audits_controller.rb` |

**Route removal requested** (not applied here — `config/routes.rb` was being edited
concurrently): `get "unknown_merchants"` and `get "merchant_memo_check"`. Both read
`RawStripeTransaction` and report gaps against `hackclub/yellow_pages`, Hack Club's own
merchant dataset. View, controller action and gem stay on disk (Rule 2).

**Left alone deliberately:** the `user_id` filter on `/admin/ledger` (it joins through
`StripeCardholder`, and Issuing stays demonstrable in test mode);
`config/schedule.yml`'s `ledger_audit_weekly_job` (harmless no-op, and it becomes correct
the day cards are on); `Admin::LedgerAudit::GenerateJob` itself; `/admin/raw_intrafi_transactions`
(already out of the nav, and outside this pass's scope).


## 2026-09-15 — Reimbursements turned off (money-out has no rail)

**Finding.** `Reimbursement::PayoutHolding#payout_transfer`
(`app/models/reimbursement/payout_holding.rb:107`) pays a report through
`ach_transfer || increase_check || paypal_transfer || wire || wise_transfer`, and
`Reimbursement::PayoutHoldingService::ProcessSingle` posts a bare
`ColumnService.post "/transfers/book"` out of
`EventMappingEngine::EventIds::REIMBURSEMENT_CLEARING` — Hack Club's clearinghouse
org. Every one of those five rails is already refused by `Fuime::DisabledModules`.
So a teen could file a report and an organizer approve it, and nothing in this
codebase could pay it. Money out in Fuime is `Fuime::PayoutBatch` / `PayoutRequest`
to a guardian-owned bank account (docs/fuime/MOR_WEBHOOK_PASS.md).

| Change | Why | Files |
|--------|-----|-------|
| `Event::Plan#reimbursements_enabled?` overridden to require `Fuime::Features.sponsor_banking?` | The single lever. Four surfaces read it: `Event#public_reimbursement_page_available?`, `EventPolicy#reimbursements?` (venture page + CSV export), the settings tab, and the two nav entries that already asked the same question. Overridden rather than dropping `reimbursements` from `available_features`, because that list GENERATES the predicate — removing the string would delete the method and NoMethodError four call sites | `app/models/event/plan.rb` |
| `"reimbursement"` added to `SPONSOR_BANKING_CONTROLLER_PREFIXES` | Its payout rails are the ones already on that list. Inverts the old "deliberately absent" note, whose premise ("the money moves within Fuime") was wrong | `app/controllers/concerns/fuime/disabled_modules.rb` |
| Routes removed: `/my/reimbursements` + icon, `/:event/reimbursements` + pending-review icon, the reimbursements CSV export, `reports#create`, `quick_expense`, the public `start`/`finished` pages | The intake is the harm — a reachable form that manufactures an unpayable debt. `resources :reports, only: [:show, :edit, :update, :destroy]` and `resources :expenses` stay routed because `reimbursement_report_path` is rendered by the activity feed, `/settings/payouts`, `AdminMailer` and `/admin/reimbursements`; removing `:show` would turn a dead feature into a 500 on live pages | `config/routes.rb` |
| `reimbursement_nightly_job` and `reimbursement_expense_approved_notification_job` unscheduled | **Rule 4.** The first ran every 5 minutes and would have called Hack Club's Column API unprompted for any inherited `PayoutHolding` row. Harmless today only because no rows exist — an accident of data, not a control | `config/schedule.yml` |
| Nav entries removed (personal + venture), "Get reimbursed" quick action removed, "Get reimbursed for this" receipt paperclip and its modal removed | A commented-out route DELETES the helper, so every `_path` caller becomes a NameError — hiding and unrouting had to land together. The receipt paperclip was the last live door: `/my/inbox` passed `show_reimbursements_button: true`, and the modal's `form_with(model: Reimbursement::Report)` resolves the removed `reimbursement_reports_path` | `app/helpers/users_helper.rb`, `app/helpers/events_helper.rb`, `app/views/events/show.html.erb`, `app/views/receipts/_receipt.html.erb` |
| Discord `/reimburse` command unregistered; `reimburse_component` refuses | It called `reimbursement_reports.create!` on the MODEL, so removing controller routes did not close it — a chat button that created an unpayable obligation | `app/jobs/discord/{register_commands_job,handle_interaction_job}.rb` |
| `/settings/payouts` copy rewritten; `EventMailer#transparency_mode_disabled` no longer lists the public reimbursement page; venture settings "Your logo is displayed on…" drops its reimbursement half; `ReportsController#destroy` redirects to the venture / inbox | All four called helpers the route removal deleted. The mailer's guard was on the raw `public_reimbursement_page_enabled?` COLUMN, so any inherited event with it set would have raised | `app/views/users/edit_payout.html.erb`, `app/mailers/event_mailer.rb`, `app/views/events/settings/_details.html.erb`, `app/controllers/reimbursement/reports_controller.rb` |
| Hack Club's Twilio number `+1-864-548-4225` replaced with `Credentials.fetch(:TWILIO, :PHONE_NUMBER)`, hidden when unset | **Rule 4.** Hardcoded upstream in hackclub/hcb#7671 (Sam Poder, Aug 2024) and never changed in this fork — a founder texting receipts reached another organisation's ingress. Same failure `reimburse@hcb.gg` next door already had fixed | `app/views/my/inbox.html.erb`, `app/views/my/reimbursements.html.erb` |

**Specs.** `spec/controllers/reimbursement/{reports,expenses}_controller_spec.rb` are
now tagged `:sponsor_banking` rather than skipped — they pin real authorization rules
(an attacker cannot move a report onto another venture; a payout method must belong to
the user) that are worth keeping green for the rebuild.
`spec/controllers/fuime/disabled_modules_spec.rb`'s "does NOT disable reimbursements"
is inverted; `spec/helpers/events_nav_fuime_spec.rb` swaps `reimbursement` for
`comments` as its permitted-module example; `spec/policies/event_policy_spec.rb` and
`spec/controllers/my_controller_spec.rb` updated. All FUIME-DISABLED tagged.

**Left routed deliberately:** `/admin/reimbursements` (founder-only read of inherited
rows; `app/models/admin/nav.rb:163-168` still names `reimbursements_admin_index_path`
inside `def spending`, which `sections` never calls — remove both together or neither),
`users#admin_details_reimbursement_reports`, and card grants'
`convert_to_reimbursement_report` (card-grant pages are still GET-readable, so
unrouting it would 500 them).

**Recommendation, not built:** rebuild this on `PayoutRequest`. See the Phase note in
docs/fuime/README.md if one is added.

## 2026-09-15 — The admin console's shared surfaces (nav, tools page, routes)

**Context.** Six parallel passes trimmed the admin console this session; each is logged
above under its own heading. This entry covers only the files every one of them wanted
to touch and none of them was allowed to — `app/models/admin/nav.rb`,
`app/helpers/static_pages_helper.rb` and `config/routes.rb` — plus two findings that
turned up while reconciling them.

**Why those three were centralised.** The nav renders on *every* admin page and builds
its items by calling `_path` helpers at construction time. So a route removal that lands
without its nav item raises on every admin page at once, not on the page being removed.
The safe order is always: nav item first, route second. Four agents editing one routes
file concurrently is also how `db/schema.rb` got corrupted in the 2026-09-14 session
(see known-failures.md).

| Change | Why | Files |
|--------|-----|-------|
| Nav items `Organizations` → `Businesses`, `Organization Balances` → `Business Balances`; section `Organizations` → `Businesses`; `section_names` updated | **A bug, not a rename.** `Item#active?` compares the item's name to the page title and `Section#active?` is `items.any?(&:active?)`. The views were retitled to "Businesses" / "Business Balances" during the rebrand but these items were not, so neither item nor its enclosing section had highlighted on `/admin/events` or `/admin/balances` since. The method name `organizations` stays (internal, Rule 6); only the rendered string moves | `app/models/admin/nav.rb` |
| `Invoices` removed from the nav and from `admin_directories["Money"]`; **route deliberately kept** | `invoices` is in `DISABLED_CONTROLLER_PREFIXES` for a money-correctness reason, so the item advertised a door that refuses. The route stays because inherited `Invoice` rows may predate the block and an invoice is money someone was asked to pay — it stays inspectable by URL until the table is confirmed empty | `app/models/admin/nav.rb`, `app/helpers/static_pages_helper.rb` |
| `Fuime Fees` and `Fee Revenues` nav items removed, then their routes | "Fuime Fees" was the most misleading string in the console: it named Fuime's 5% + 50¢ and can never hold it. `BankFee` settles via a Column book transfer Fuime has no relationship for, `FeeRevenue#event` is hardcoded to Hack Club's HQ event 636, and `FeeEngine::Create` waives the accrual for every Fuime-keyed transaction. Fuime's fee is the ledger line `Fuime::PaymentWebhookHandler#record_platform_fee` writes at checkout | `app/models/admin/nav.rb`, `app/helpers/static_pages_helper.rb`, `config/routes.rb` |
| `Unknown Merchants` nav item and route removed | Reads Issuing-only `RawStripeTransaction` (a MoR sale writes `RawPendingDonationTransaction` + `RawCsvTransaction`), needs ≥30 transactions per merchant, and reports gaps against `hackclub/yellow_pages` — Hack Club's own dataset | `app/models/admin/nav.rb`, `config/routes.rb` |
| `Audits` badge re-pointed from `Admin::LedgerAudit.pending.count` to `Admin::LedgerAudit::Task.flagged.count`, on both surfaces | The old count needs an audit carrying pending tasks, and the only writer is `Admin::LedgerAudit::GenerateJob`, which samples `raw_pending_stripe_transaction` card authorizations — permanently 0 under MoR, so the badge never surfaced work. `Task.flagged` is the manual queue that does fill. Name and path unchanged, because they are the highlight key | `app/models/admin/nav.rb`, `app/helpers/static_pages_helper.rb` |
| Routes removed: `admin#payroll`, `admin#hq_receipts`, `admin#account_numbers`, `admin#employee_payments`, `admin#merchant_memo_check` | Zero references anywhere in `app/`, `lib/` or `spec/`. `admin#payroll` was worse than dead: the route existed with **no controller action and no view**, so it raised `AbstractController::ActionNotFound` for anyone who reached it — broken since the fork | `config/routes.rb` |

**Second finding: `hq_only` had never been read.** The flag has been in
`db/data/transaction_categories.json` since upstream and `Definition#hq_only?` has always
existed, but nothing called it — so every category list offered the whole set. On a
venture's own ledger that meant a teen founder and their guardian were shown Fuime's
internal bookkeeping categories ("Fuime revenue" — the platform's own take — plus "Stripe
service fees" and "Stripe fee reimbursements"). Fixed in the categorise dropdown
(`app/views/hcb_codes/_transaction_category_form.html.erb`) and, via a new
`TransactionCategory.operator_visible` scope, in both ledger filter menus. A scope rather
than a view-level `reject` because the two filter menus render the same list and had
already drifted apart once. Each keeps the currently-applied category visible so an active
filter cannot vanish.

**Left open, deliberately, for a decision:**

- `POST /:event_id/g_suite_create` runs live Google Workspace provisioning and
  `EventPolicy#g_suite_create?` admits any venture manager on a plan carrying
  `google_workspace`, which Standard does. It lives on `EventsController`, so a
  `DisabledModules` prefix would take the whole venture surface down with it. The fix
  belongs at `app/policies/event_policy.rb:186`, next to the already-hardcoded
  `g_suite_overview? == false`.
- `/admin/reimbursements` and `nav.rb`'s `def spending` reference each other; remove both
  together or neither.
- `admin_queues` still badges `Raw transactions`. Unlike the other HCB importers this one
  is **live** — `RawCsvTransaction` is how `Fuime::ConnectSettlementSweep`,
  `Fuime::VentureLedger` and `Fuime::Playground` post every settled line — so it stays.

## 2026-09-15 — Google Workspace closed at the policy; what a payout line is for

**Google Workspace provisioning.** `EventPolicy#g_suite_create?` and `#g_suite_verify?`
now return `false`, joining `#g_suite_overview?`, which had been pinned false earlier.

Why the earlier fix was not enough, and why this one is not in `Fuime::DisabledModules`:
`POST /:event_id/g_suite_create` runs `GSuiteService::Create` — a live call against a real
Google account — and it lives on **`EventsController`**. A `DisabledModules` prefix matches
on controller path, so adding one would refuse the entire venture surface. The `g_suite`,
`g_suite_accounts` and `g_suite_aliases` prefixes on that list never covered this action.
So every other control was in place — the nav item hidden, the overview page pinned false,
the three `g_suite*` controllers blocked — and a venture **manager** could still provision
Workspace by typing the URL, because `record.plan.google_workspace_enabled?` is true on
`Standard`, the default plan for new organizations. Rule 4: this fork must not be able to
reach a third party at all.

No flag. Unlike the sponsor-banking modules this is a product decision, not a licensing
one — Google Workspace is a Hack Club perk for fiscally sponsored nonprofits and a teen
business has no use for it. Nothing here is waiting to be switched back on.
Two examples in `spec/policies/event_policy_spec.rb` pin it for a manager and for an admin.

**"What it's for" on a payout batch line.** `app/views/admin/payout_batch.html.erb` gains a
column linking each line to `event_transactions_path(line.event, start: period_start,
end: period_end)`.

This began as "put a reason and a receipt on a payout request" and moved after reading
`Fuime::PayoutsController#index`: under merchant-of-record
(`connect_money_out = !Fuime::Features.merchant_of_record?`, PR #101) `@can_request`,
`@can_decide` and `@can_settle` are all false, so the teen-facing request form, the
guardian's Approve button and the school's settle button are dark. A field on that form
would have been dead UI. The money-out path that actually executes today is the weekly
`Fuime::PayoutBatch` run, so that is where the question belongs.

A batch line is machine-generated (`PayoutBatchService#create_line!` sets
`requested_by: nil`), so it carries no note saying what it is for, and this page is the
last human decision before Fuime's own money leaves. Approving a figure with no route to
the sales behind it is how an approval gate becomes a rubber stamp. The composition is not
stored on the line — only the figures are — so this links at the transactions rather than
claiming a breakdown the record does not hold; the batch knows its own period and
`SetLedgerFilters` already accepts `?start=`/`?end=`. No migration.

**Open, and now better characterised than "reimbursements are missing":** under MoR a teen
has no way to *ask* for their money. The payables page still renders what they are owed;
every control on it is off. That is defensible while payouts are deferred, but it is a
product decision to revisit deliberately — not something a form field papers over. See the
reimbursements entry above for why rebuilding `Reimbursement::Report` is the wrong answer:
`PayoutRequest`'s three destinations already cover every reimbursement shape, and
`payout_request.rb:316` explains why a family venture has exactly one of them.

## 2026-09-15 — Anyone may buy: the signed-in buyer age rule removed

**What changed.** `before_action :refuse_minor_buyer` is off in
`Fuime::CheckoutsController`, and the founder's own-page preview card in
`Fuime::PaymentPagesController` / `fuime/payment_pages/show.html.erb` is gone. A
signed-in user of any age now gets the same working Pay button a guest always had.

**Why, given the rule cited L2.** L2 is about the *operator's* account: guardian as
account owner, Stripe Representative and principal obligor on ToS, fees, chargebacks and
indemnity. It says nothing about who may BUY from a venture, and `LEGAL_RESEARCH.md`
carries no purchaser-age constraint at all. The doctrine the rule invoked is characterised
in that document's own words (§205) as "close to right but imprecise (minors *can* sign;
contracts are voidable)".

Three concrete problems, the first fatal on its own:

1. **It was bypassable by its own instructions.** The refusal read "Sign out to pay as a
   guest," and guests have always been able to check out — the pay link a teen texts a
   customer must work without a Fuime account. A minor who wanted to buy opened a private
   window. The rule stopped no minor from paying; it stopped the ones signed in.
2. **It blocked teen-to-teen sales.** One teenager buying from another's storefront is a
   core Fuime case.
3. **Unknown age failed closed, and unknown is the default.** `User#is_minor?` is
   `age&.<(18)` — nil with no birthday on record — so `known_adult?` fell through to an
   attestation most accounts have never made. Every signed-in user without a date of
   birth, adult or not, was refused. This is why the first person to hit the refusal was
   always the operator testing their own link.

Voidability is a chargeback risk Fuime already carries on every guest sale, and a
signed-in buyer is the better-evidenced version of the same transaction.

**Preserved.** The invariant that price comes off the offer record and never the POST body
is untouched and still asserted (a teen buyer posting `amount: "1.00"` against a $35 offer
is charged $35). Playground and Sandbox bypasses are unchanged. `#refuse_minor_buyer`,
`#adult?` and `#refuse_minor` are kept as methods per Rule 2 — restoring the rule is
putting one `before_action` line back.

**Specs.** `fuime_checkout_buyer_age_spec.rb` is inverted rather than deleted, so a future
re-tightening has to argue with it; the teen example now doubles as the price-integrity
assertion. `fuime_parent_and_preview_spec.rb`'s "still does not give them a way to actually
pay" becomes "gives them a real, working pay form".

**One example genuinely retired**, in `fuime_buyer_sees_why_spec.rb`: it pressed Buy as a
minor and asserted the refusal was visible on the pay page it returned to. `#refuse_minor`
was the *only* refusal that routed back to that layout — every other refusal in
`CheckoutsController#create` redirects to the storefront, whose layout has always rendered
a flash. With the rule gone there is nothing left to press that would exercise it. The
file's load-bearing example (the pay page renders `flash-container` at all) stays, and the
comment says to re-add a press-and-follow example the day a refusal points back there.

---

## 2026-09-16 — A chargeback nobody was told about, and a won dispute that never gave the money back

**Files:** `app/models/fuime/dispute.rb`, `app/services/fuime/dispute_recorder.rb`,
`app/services/fuime/payment_webhook_handler.rb`, `app/mailers/fuime/dispute_mailer.rb`,
`app/views/fuime/dispute_mailer/*`, `app/views/admin/fuime_disputes.html.erb`,
`app/controllers/admin_controller.rb`, `app/models/admin/nav.rb`, `config/routes.rb`,
`db/migrate/20260916100000_create_fuime_disputes.rb`, `render.yaml`,
`docs/fuime/MOR_WEBHOOK_PASS.md`, `spec/services/fuime/dispute_recorder_spec.rb`.

**Why.** Under merchant of record a dispute is against **Fuime LLC** — Fuime's name is on
the buyer's statement and Fuime's terms of sale governed the purchase — so Fuime is the
party the card network expects to answer, and a dispute nobody answers by its evidence
deadline is lost by default. The money half of this was already correct and is untouched:
`charge.dispute.created` posts a reversal and rebates Fuime's cut, so the operator's
payable drops the moment a chargeback lands. What was missing is that **no human being was
told**. The only trace was a ledger row reading "Disputed payment (chargeback)" on a page
an admin has no reason to open. Before a public launch that is a deadline nobody is
watching.

**The money bug found while building it, which is the more serious half.**
`charge.dispute.closed` was not a handled event. When Fuime **won** a chargeback — Stripe
returns the funds, the buyer's claim failed — nothing gave the operator their money back.
The reversal is a pending line that `Fuime::ConnectSettlementSweep` deliberately excludes
("settling them by construction would be guessing"), so it never settles; and
`Event#pending_outgoing_balance_v2_cents` counts unsettled outgoing against the payable.
Permanently. A teenager whose customer lost a chargeback stayed debited for it forever.

**How the money comes back, and why not with a credit.** A credit would be pending
*incoming*, which is excluded from the balance on purpose (Fuime does not front unsettled
money) and — being dispute-keyed — would never settle either, leaving a phantom "still
coming" line forever. That is the arrears bug the fee rebate already caused once
(2026-09-12 entry). Instead the reversal is **declined**:
`CanonicalPendingDeclinedMapping` is upstream HCB's own mechanism for a pending line that
turned out not to happen, and `CanonicalPendingTransaction.unsettled` — which every
balance method goes through — excludes declined rows. A won dispute is exactly "this debit
turned out not to happen". The fee rebate posted alongside it is declined for the same
reason. `reinstated_at` makes it happen once however many times Stripe re-delivers.

**What is new.** `fuime_disputes` is the case file: reason code, evidence deadline,
outcome. It is not money and nothing computes a balance from it — `amount_cents` is what
Stripe said, while what the operator was actually debited is the ledger's business and can
differ (the recorder caps a reversal at the outstanding balance). An admin queue at
`/admin/fuime_disputes` sorts by deadline and links each row to the Stripe Dashboard;
there is no evidence form in Fuime, because the response is a legal statement by Fuime LLC
rather than an app workflow.

**Two mails, deliberately different.** Ops is alerted immediately at any hour, because the
clock is the card network's. The operator hears once, when a real dispute opens, inside
`Fuime::MinorMailWindow` (L7) — not on an early warning, which may never become a
chargeback, and not on the close. The copy tells a 13-to-17-year-old that Fuime is the
legal seller, that Fuime answers it, and that there is nothing for them to do, because
before this their payable simply fell with no explanation anywhere in the product.

**A second money bug, found while writing the first fix.** A dispute in a `warning_*`
status is an **inquiry**: the issuer is asking a question and Stripe has withdrawn nothing.
The handler posted a full reversal on `charge.dispute.created` regardless of status, so an
inquiry debited a teenager for money nobody had taken. The obvious fix — debit only on a
non-warning `created` — is worse, because an inquiry that escalates keeps the *same*
dispute object and arrives as `charge.dispute.updated`, so a real chargeback that began as
an inquiry would never debit at all and Fuime would pay out money it had lost. So
`#debit_for_dispute` keys off the STATE rather than the event: post from whichever of the
three events carries a status that is neither an inquiry nor a closed outcome. The reversal
key carries the dispute id and amount, so posting from three events is idempotent by
construction.

It is phrased as "unless it is one of these" rather than "only if it is open", and the two
existing dispute examples in `payment_webhook_handler_spec.rb` are what proved that
matters: their fixtures carry no `status` at all, so an allowlist silently stopped debiting
them. An unrecognised status — including one Stripe adds later — is a dispute against money
that has already left Fuime's balance. Failing open debits the operator, which a won
dispute then declines; failing closed has Fuime paying out money it has lost, which nothing
recovers.

**Deployment note.** The three `charge.dispute.*` events must be ticked on the platform
webhook endpoint. `created` alone reproduces the old behaviour; missing `closed` is how
the won-dispute bug comes back silently, and missing `updated` is how an escalated inquiry
never debits.

**Specs.** `spec/services/fuime/dispute_recorder_spec.rb` pins the case file, idempotency
across re-delivery, the reinstatement, that a refund of the same payment survives winning a
chargeback, that losing leaves the debit standing, that an inquiry records a case without
touching the payable and still debits when it escalates, that an early warning reaches ops
but not the teenager, and that both alert templates actually render — `have_enqueued_mail`
proves only that a mail was queued, not that it can be built.
`spec/requests/fuime_launch_ops_pages_spec.rb` covers the admin queue, the policy and the
parent's two buttons as HTTP.

**One test scenario that cannot exist**, worth knowing: a *full* chargeback reverses the
whole sale, so the recorder's outstanding cap correctly refuses to post anything for a
later refund of the same payment. The "winning must not back out a refund" example only
means anything with a partial dispute.

---

## 2026-09-16 — A parent could not see or delete what Fuime holds about their child

**Files:** `app/models/fuime/data_request.rb`, `app/services/fuime/data_export_service.rb`,
`app/services/fuime/data_erasure_service.rb`, `app/mailers/fuime/data_request_mailer.rb`,
`app/views/fuime/data_request_mailer/*`, `app/controllers/guardianships_controller.rb`,
`app/policies/guardianship_policy.rb`, `app/views/guardianships/index.html.erb`,
`app/views/admin/fuime_data_requests.html.erb`, `lib/tasks/fuime_data_request.rake`,
`db/migrate/20260916110000_create_fuime_data_requests.rb`,
`spec/services/fuime/data_rights_spec.rb`.

**Why.** COPPA gives a parent the right to review what is held about their child and to
have it deleted (16 CFR 312.6; CLAUDE.md L4/L6). Fuime had neither mechanism — this is
G18 in `TEEN_GROWTH_GAPS.md`, listed there as blocking an honest public launch. A parent
asking would have been answered by hand, or not at all.

**Export is served in the request that asks for it.** It is a read of rows the guardian is
already entitled to see, and a parent who has to wait for an email to learn what is held
about their 14-year-old has been given a process, not an answer. The `Fuime::DataRequest`
row is written after the file is built, as the receipt.

**The rule the export is shaped around:** a parent has a right to their child's data and
to nobody else's. A teen's account is entangled with other people — the customers who
bought from them, a co-founder, that co-founder's guardian — so the file is built by
asking "is this a fact about the subject?" rather than "can I reach it from the subject?".
Sales therefore carry amount, date, product and a coarse region, and never a buyer's name,
email, address or postal code. Receipt *files* are listed but not included (they routinely
contain a third party's card details), and there are no identity documents to export
because L4 means none were ever stored. The export says all of this out loud in
`what_is_not_here`, because a parent who cannot tell an omission from a gap cannot trust
the document.

**Deletion is a request, not a switch, and the copy says what it actually does.** Fuime is
the merchant of record: when a teenager's customer paid, they paid Fuime, and the record
of that sale is Fuime's own accounting record — needed for tax, for a chargeback that can
arrive up to 120 days later, and for the payable Fuime still owes. So
`Fuime::DataErasureService` **severs the person from the records** rather than destroying
them: every identifier on the user is overwritten, the account is locked, sessions and
login codes go, and what remains is an anonymous counterparty on a transaction. The
guardian page, the confirmation flash and the admin queue all say so in those words. A
parent told "everything is deleted" who later learns a sales ledger still exists has been
misled.

**Two temporary blockers, and they are "not yet" rather than "no":** an open dispute is a
live claim against a sale this account made, and Fuime cannot answer it after erasing who
made it; an unsettled payout is money Fuime owes a family it is about to lose the ability
to identify. Both resolve in weeks, and `#blockers` returns sentences so the parent can be
told which it is and when.

**Not reachable from a browser.** Erasure runs from `rake fuime:data_request:fulfil[id]`
with `BY=<admin id>`, after `:preview` has shown what it would do. Irreversible work
behind an admin button is one misclick from an incident, and this one cannot be undone by
restoring a backup without restoring everybody else's data with it.

**Authorization.** The active guardian only, plus admins — never the minor, in both
directions and for opposite reasons. Review is a right COPPA gives the parent, and a teen
exporting their own file gains nothing they cannot already see. Deletion is sharper: a
14-year-old must not be able to erase the account their parent is legally responsible for.
A *pending* guardianship is an unverified claim to be somebody's parent, so it is refused
too.

**The Privacy Policy was corrected in the same pass** (`PLATFORM_REVIEW_2026_09.md` row
#25, still open until now). It claimed "We ask for a date of birth during signup and refuse
to create an account for anyone under 13" fourteen lines above "**We do not ask for your
date of birth.**" Signup is a 13+ attestation, not a date of birth, so the first sentence
was false — in a legal document that a public launch puts in front of strangers. Its
"Your rights" section also still said these requests were handled by hand and that
withdrawing consent stops a teen operating a business, which is Connect-era and false under
merchant of record. All three now describe what the code does, including what deletion
actually leaves behind.

---

## 2026-09-16 — Every operational alert in this app was going to nobody, and one list was eating users' mail

**Files:** `app/mailers/application_mailer.rb`, `app/mailers/admin_mailer.rb`,
`app/mailers/fuime/dispute_mailer.rb`, `app/mailers/fuime/ops_digest_mailer.rb`,
`app/views/fuime/ops_digest_mailer/*`, `app/jobs/fuime/ops_digest_job.rb`,
`config/schedule.yml`, `render.yaml`, `spec/mailers/fuime_ops_alerting_spec.rb`.

**Why this was invisible.** `ApplicationMailer.deliver_mail` returns early when a message
has no recipients — upstream added it because HCB events without members produced SMTP
errors. The consequence on a fork is that a misaddressed alert fails **silently**: "nobody
is being told" and "everything is fine" are indistinguishable from inside the app. Three
separate alerting paths were in that state.

**1. `AdminMailer` was addressed to Hack Club.** Its `default to:` was
`Credentials.fetch(:SLACK_NOTIFICATIONS_EMAIL)` plus `User.find_by_public_id("usr_MVtap3")`
— a Hack Club staff member by *production* public_id. The credential is unset here and that
public_id decodes against Fuime's own `HASHID_SALT`, so the list has always been empty.
`Admin::DetectBalanceAnomaliesJob`, `DetectFeeAnomaliesJob`,
`DetectLogicalTransactionAnomaliesJob` and `DetectLinkedObjectAnomaliesJob` are all
scheduled, have been running since the fork, and have warned nobody. Had the credential
been set, the failure would have been the opposite and worse: Fuime users' names and
balances delivered to a third party (Rule 4).

**2. `#engineers` required an on-call engineer to be a user of the platform.** An earlier
pass had already replaced the hardcoded Hack Club staff with `FUIME_ENGINEER_EMAILS`, but
the lookup was `User.where(email: emails)` — so an address that is not an account returned
nothing — and the variable has never been set. Either miss returned `[]`, which is silence.
Now: the configured engineers if any, the operations inbox otherwise.

**3. `EARMUFFED_USER_IDS` was silently deleting Fuime users' mail.** This is the serious
one, and it is a correctness bug rather than a rebrand. The list held four Hack Club staff
addressed by production public_id. Those are **hashids**, and `find_by_public_id` decodes
them against whatever salt this app has — so on Fuime they resolve to whichever user sits
at the decoded integer. The file's own comment already recorded that `usr_b9YtZb` decodes
to `User#id == 1`. The effect of being on the list is that every email to that person is
stripped from every recipient list, in production only, with no error and no way to notice
from outside: a founder who never receives a login code, a guardian who never receives an
invite. At public-launch volume those low ids are early real accounts. Now `[]`, with the
mechanism kept (Rule 2).

**One definition, and this is the point of the change.** `ApplicationMailer.ops_recipients`
reads `FUIME_OPS_EMAIL` (comma-separated, so the person on call changes without a deploy)
and falls back to `support@fuime.com` rather than to an empty list, because unset must not
mean "no alerts at all". `AdminMailer`, `Fuime::DisputeMailer` and the new digest all go
through it. Several definitions is how one of them ends up pointing at an inbox nobody
reads and nobody finds out until the thing it was warning about has already happened.

**New: `Fuime::OpsDigestMailer#daily`**, 13:00 UTC — 6am Pacific, the same launch-cohort
zone `Fuime::MinorMailWindow` defaults to. Upstream's `SendAdminRemindersJob` is left alone
per Rule 8, but it enumerates OPDRs, ACH transfers, Increase checks and reimbursement
reports — every one of those modules disabled on Fuime — so it has been sending an empty
task list every morning at 7am UTC, which is 11pm Pacific. An alert that is always empty,
arriving when nobody reads it, teaches its reader to ignore the channel.

The digest carries the queues where a human standing still leaves a real person stuck:
chargebacks to answer and any past deadline, parents waiting on a deletion, founders who
cannot sell until somebody vets them, applications, payout runs waiting on approval, stale
guardian invites — plus a 24-hour sales count. **It sends on quiet days deliberately.** An
absent email means "nothing to do", "the worker is down" and "the SMTP credential expired"
equally well, and on a launch week the last two are the ones that matter; a one-line
all-clear makes its own absence informative.

**Specs.** `spec/mailers/fuime_ops_alerting_spec.rb` pins each of the three silent failures
— that `ops_recipients` never returns empty, that anomaly mail reaches Fuime, that an
engineer need not have an account, that the earmuff list is empty — and that the digest
renders, still sends when everything is zero, and leads with anything overdue.

---

## 2026-09-21 — An on-call pager, and the daily digest finally reaching a person

Full operating guide: `docs/fuime/ONCALL.md`.

**The complaint that started it: an admin was not getting the daily emails.** Not a
delivery bug. `Fuime::OpsDigestMailer#daily` sent to `ApplicationMailer.ops_recipients`,
which read `FUIME_OPS_EMAIL` or fell back to `support@fuime.com` — and `User#admin?`
granted access to the console and nothing else. There was no path at all from "I am an
admin" to "I am told when something happens". The digest had been going to a shared inbox
every day at 13:00 UTC.

The env var was the wrong shape for the job in three ways, all of which had already bitten:
it had to be set identically on the web service **and** the worker (these are
`deliver_later`, so the worker is what reads it) and setting one looks exactly like setting
both; it was set on neither; and nothing in the app could show its value, so "am I being
alerted?" could only be answered by breaking something.

**New: `fuime_oncall_responders`.** Alert routing is a table now — a row per person,
editable at 3am from a phone without a deploy, visible to anyone who wonders who is being
told. `ops_recipients` unions it with `FUIME_OPS_EMAIL` rather than replacing the variable
(it is the escape hatch for a mailing list that should not be a responder), and the lookup
is rescued so a broken roster degrades to the old behaviour instead of taking alerting down
with it. `user_id` is nullable: the previous `AdminMailer#engineers` required each address
to resolve to a `User`, so an on-call engineer with no account on the platform they operate
received nothing.

**New: a pager, because email is not a page.** `Fuime::Incident` +
`Fuime::IncidentNotification` + `app/services/fuime/oncall/`. Ten checks on a 5-minute
sweep, raising deduplicated incidents that escalate, page, and auto-resolve. Channels are
push (ntfy / Pushover / Slack / generic), SMS, a voice call, and email. Severity gates the
channel rather than the recipient — adding more people to a sev-3 is how a team learns to
mute the tool.

Decisions worth carrying, each recorded at length in the file it belongs to:

* **A check that raises is not a check that found nothing.** An exception raises an incident
  about the check itself and leaves that check's existing incidents open. Auto-resolving
  them would mean a broken detector silently closes the outage it was detecting.
* **Escalation adds people, it does not hand over.** The commonest reason for a missed page
  is that the page never arrived, and handing over stops retrying the channel that might work.
* **Acknowledgement stops paging.** If pages keep arriving after "I am on it", the only way
  left to stop them is to mute the channel — and a muted channel is what the next incident
  arrives on. Acking is one unauthenticated tap from the notification (`/oncall/ack/:token`),
  a capability narrow enough that a leaked token can only silence one already-open,
  still-visible incident.
* **The page body is content-free on an unauthenticated relay.** A bare ntfy topic is
  readable by anyone who guesses the name, and these incidents carry the names of businesses
  run by minors. Without a credential the page is reduced to a severity and a link.
* **Every delivery attempt is written down.** This codebase has three separate examples of
  alerting that reported health while reaching nobody; the only defence is a record you can
  read *before* the outage that depends on it.
* **`money_in` disarms itself below 14 sales/week.** Zero sales in six hours is the signature
  of a broken checkout and of a quiet afternoon, and at current volume it is the second.
  An unarmed silence detector is the correct behaviour here, not a gap to be closed by
  lowering the threshold.

**Strongest new money check: `money_in.webhook_gap`**, raised from
`Fuime::MissedMorPaymentSweepJob` when the sweep actually recovers something. It needs no
baseline — it compares Stripe's record of succeeded PaymentIntents against Fuime's ledger,
so one sale Stripe took and Fuime never recorded is conclusive on day one. `posted > 0` is
not "the safety net worked", it is "the primary path is broken and the next sale will be
dropped too". Kept out of `Check.all` on purpose so the sweep cannot auto-resolve an
incident it never looked at.

**Three observers, because a pager inside the app cannot report the app's own death.**
The 5-minute sweep (app up but broken), `/healthz` polled externally (runs
`Check.infrastructure`, answers 503 where `rails/health#show` answers 200 with an
unreachable database), and an outbound heartbeat to `FUIME_HEARTBEAT_URL` from the worker
(pings stop → an external monitor pages). **The last two need a free account somewhere
outside Render and do not exist until somebody sets them up** — until then a total outage
still pages nobody, which is why the console leads with a banner saying so.

**Bug found and fixed while testing:** `Stripe::Balance.retrieve({api_key: key})` sends the
key as a query parameter — Stripe answers `Received unknown parameter: api_key`, and the
check reported Stripe as down. A monitoring check that manufactures its own outage is worse
than no check. Now `retrieve({}, {api_key: key})`.

**Admin surfaces touched (all four must agree, per 2026-09-15):** `AdminController#oncall`
and siblings, `app/views/admin/oncall.html.erb`, `Admin::Nav`,
`StaticPagesHelper#admin_queues` (first in the list — the only queue entry that can mean
money is not reaching ledgers right now), `command_bar/actions.js`, and `config/routes.rb`.

**Files:** migrations `20260921100000..2`; `app/models/fuime/{incident,incident_notification}.rb`,
`app/models/fuime/oncall/responder.rb`; `app/services/fuime/oncall/` (check, sweep, pager,
10 checks, 3 channels, the error counter); `app/jobs/fuime/oncall/sweep_job.rb`;
`app/mailers/fuime/oncall_mailer.rb`; `app/controllers/fuime/oncall_controller.rb`;
`lib/tasks/fuime_oncall.rake`; `spec/services/fuime/oncall_spec.rb`; `docs/fuime/ONCALL.md`.

## 2026-09-21 — A motion set for fuime, authored as text (`rive/`)

New top-level `rive/`: six Rive animations built with the Rive CLI, which is upstream-neutral
— HCB has no motion assets and nothing in `app/` or `site/` loads these, so there is no merge
surface here. Recorded because the directory is ours and a future upstream pull should leave
it alone.

**Why the CLI rather than the Rive editor.** Rive's editor produces a binary `.rev`, which is
unreviewable in a pull request and unmergeable. The CLI's RML is XML: every piece is a source
file that diffs, and the only binaries are build outputs under `rive/out/`.

**The mark is converted, not traced.** `rive/tools/svg2rml.py` turns an SVG path into RML
`PointsPath` vertices. SVG stores cubic handles as absolute control points and Rive stores
them as polar offsets from the vertex, so the conversion is exact; the render is pixel-identical
to `site/img/favicon.svg`. That is what lets the mark be stroke-drawn and trimmed rather than
shipped as a PNG. `arch-draw` and `paid` carry generated vertex blocks inline — regenerate,
do not hand-edit.

**Copy and figures are borrowed, never recomputed.** Every amount is the worked example from
`site/pricing.html` ($400.00 → −$20.00 → $380.00); the 5% never appears without the 50¢ floor
and no second processing charge is shown to the seller (CLAUDE.md L8). `cosign`'s caption is
the approved L5 disclosure wording verbatim. If pricing moves, `site/pricing.html` moves first
and these follow it.

**No Ruby, no ERB, no migration, no route.** The test suite is untouched by this change.

**Files:** `rive/README.md`, `rive/gallery.html`, `rive/.gitignore`; `rive/tools/{svg2rml.py,
render.sh,build-all.sh}`; `rive/fonts/{GeneralSans,Gambetta}.ttf` (Fontshare); six project
directories `rive/{arch-draw,arch-pending,flow-of-funds,paid,invoice-builds,cosign}/` each
holding `rive.yaml` + `scene.rml`; build outputs in `rive/out/`.

## 2026-09-21 — Two interactive Rive pieces, and the unsigned-script limit (`rive/`)

Adds `pay-button` and `fee-dial` to `rive/`. Still upstream-neutral and still wired into
nothing; recorded for the constraint below, which will bite anyone who adds a scripted piece.

**A locally built `.riv` carries unsigned Luau and web runtimes refuse to run it, silently.**
The file loads, the view model resolves, every bind is fine, and the script never executes.
Verified rather than taken from the docs: loading `fee-dial.riv` in a browser and reading
`fillW` back gives the authored `300` where the script writes `439`. The fix is `rive login`
then `--publish`; the CLI itself runs unsigned scripts, so this is invisible locally.

**That is why `pay-button` uses no script.** Hover and press are two view model booleans
written by listeners, and the transitions read them — nothing to sign, so it works from
`--once`. A checkout button that silently does nothing on the web is worse than no button.

**`fee-dial` keeps its Luau deliberately.** The fee is `max(5% of the sale, 50¢)`, matching
`Event::Plan::MINIMUM_FEE_CENTS`, computed in integer cents. The script-free route
(`DataConverterOperation` + `Rounder` + `ToString`) cannot express the floor, so it would
quote a clean 5% on a $6 sale where the real charge is 8.3% — the exact shape of an L8
violation. Better to need a login than to ship a pricing widget that understates the price.
The dial shows its own effective rate for the same reason.

**Three format traps worth keeping**, all of which build clean and report no problems:
listeners nested in a `StateMachineLayer` never fire (they belong on the `StateMachine`);
a transition cannot be left mid-blend without `enableEarlyExit`, so a quick click is lost
while `Rest -> Hover` is still fading; and `exitTimeIsPercetange` is misspelled in the format
itself. `--data-dump --data-dump-every=1` is what found the first one.

**Files:** `rive/{pay-button,fee-dial}/` (`rive.yaml`, `scene.rml`, `fee-dial/dial.luau`);
`rive/tools/render-interactive.sh`; updates to `rive/README.md`, `rive/gallery.html`,
`rive/tools/build-all.sh`; outputs in `rive/out/`.

## 2026-10-01 — Sign-ups closed; people without an account go to the waitlist on fuime.com

Founder's call: fuime.com becomes a waitlist and the app stops taking sign-ups "until we
onboard ppl". `Fuime::Signups` reads `FUIME_SIGNUPS_OPEN` (closed unless exactly `"true"`,
declared `"false"` on fuime-web in `render.yaml`).

**What closes is the public door, nothing else.** `LoginsController#create` no longer
`find_or_create_by!`s an unknown address while closed. Existing users sign in unchanged.
Every invite path (`Fuime::WaitlistInviteService`, the family wizard, the guardian invite,
`OrganizerPositionInviteService`) creates the User *before* mailing the link, so invited
people arrive as existing users and walk through. `/admin/waitlist` "Invite" is the way in.

**Anyone without an account is sent to the waitlist on the landing page** (`site/index.html#join`,
founder's ask): `GET /users/auth?signup=true` 302s to `Fuime::Signups.waitlist_url`, and a
sign-in for an unknown address goes to `?account=none#join`, where `site.js` says there is no
account for that email. The sign-in case is a rendered 422 page whose `navigate` Stimulus
controller leaves at once, NOT a redirect: the login form is submitted by Turbo, Turbo follows
redirects with fetch, and a cross-origin redirect fails CORS there with only a
`console.error` — verified in Turbo 8.0.21's source and in a real browser. The site owns
sign-ups to the list; the app never writes to it. `FUIME_SITE_ORIGIN` points the redirect at a
local or preview site.

**Side doors.** `ExportsController#transactions` minted a User from any `email` param on a
public venture's async export, and that User could then sign in; while closed it only looks
one up. (FIRST and reimbursement sign-up actions are already unrouted.)
`Fuime::FamilyInvitesController` sent a teen with a dead link to the sign-up page; it now
sends them to sign-in, since the parent's setup already created their account.

**Specs:** the suite runs OPEN by default (`spec/support/signups.rb`) because every other
example that signs a fresh address up is about something else; the closed world is
`:signups_closed` in `spec/requests/fuime_signups_closed_spec.rb`.

**Files:** `app/lib/fuime/signups.rb`, `app/javascript/controllers/navigate_controller.js`,
`app/views/logins/signups_closed.html.erb` (new); `app/controllers/logins_controller.rb`,
`app/controllers/exports_controller.rb`, `app/controllers/fuime/family_invites_controller.rb`,
`app/views/logins/new.html.erb`, `render.yaml`, `.env.development.example`;
`spec/support/signups.rb`, `spec/requests/fuime_signups_closed_spec.rb` (new),
`spec/requests/fuime_family_invite_spec.rb`. Site: `site/index.html`, `site/site.js`,
`site/style.css`, `site/test/{server.test,copy-guard}.mjs`.

## 2026-11-13 — fuime.com: search and answer-engine metadata on the stealth front door

Site only; nothing upstream. The front door's `<title>` was just "Fuime" and its description
"A business account that takes instructions. 2027.", which tells a search or answer engine
nothing it can quote. Now: title "Fuime: the business account that takes instructions",
description "Fuime is a business account that takes plain-language instructions: set aside
taxes, pay by ACH or wire, issue cards. Coming 2027. Request an invite.", matching og/twitter
tags, `og:locale`, `twitter:image:alt`, `max-image-preview:large`, and the visually hidden
`.sr` line rewritten as one quotable sentence ("Fuime is a business account that takes
instructions in plain language, coming in 2027."). The og:video setup is untouched, and the
page still never says bank, banking or neobank (L5), so the not-a-bank disclosure rule does not
trigger. No visual change.

**Framing is neutral by owner decision (2026-11-13):** no audience is named (neither "small
businesses" nor "teens"). Both were tried on this branch the same day and withdrawn.

**JSON-LD:** a `@graph` of Organization + WebSite. Values come from the page (no price,
rating, partner or `sameAs`), plus two the owner confirmed: `founder` (Rushil Chopra,
rushilchopra.com) and `parentOrganization` (Ninth Street Labs, ninthstreetlabs.com).
`legalName` was added and then removed, since `parentOrganization` already says Ninth Street
Labs owns Fuime.

**`site/llms.txt`** (new, llmstxt.org) is served from `PUBLIC_FILES` like robots.txt. It
carries the same definition, the L5 not-a-bank disclosure, the page's example instructions
marked illustrative, and a note that the retired pages redirect to the front page.

**Files:** `site/index.html`, `site/llms.txt` (new), `site/server.js`, `site/sitemap.xml`
(lastmod), `site/test/server.test.mjs` (llms.txt content type; JSON-LD parses).

## 2026-11-18: StatsD is opt-in; no more telemetry.hackclub.com

**What:** `config/initializers/statsd.rb` no longer hard-codes `STATSD_ADDR=telemetry.hackclub.com:8125`.
Metrics go over UDP only when `STATSD_ADDR` is set; production/staging otherwise use a
`NullSink`, and development keeps the gem's log sink.

**Why:** Rule 4 (the fork was reporting startup metrics to Hack Club's telemetry), and an
outage: Hack Club removed that DNS record in late October 2026, so `StatsD.increment("startup")`
raised `Socket::ResolutionError` on every boot. fuime-web crash-looped from 2026-10-30 until
Render suspended it on 2026-11-02, fuime-worker failed from 2026-10-19, and every later build
died in `assets:precompile` for the same reason.

**Files:** `config/initializers/statsd.rb`

## 2026-11-21: On-call stops emailing by default

**What:** `Fuime::Oncall::Pager.dispatch!` (the sweep's automatic paging) is a no-op unless
`FUIME_ONCALL_PAGING=true`; `Fuime::OpsDigestJob` sends nothing unless `FUIME_OPS_DIGEST=true`.
The sweep still runs every 5 minutes, still records incidents on `/admin/oncall`, and still pings
`FUIME_HEARTBEAT_URL`, so an external monitor stays quiet. Explicit pages (the admin "Send a test
page" button, `rake fuime:oncall:test_page`) still send. `/healthz` is untouched. Admin → On-call
shows a banner saying paging is off.

**Why:** the owner asked for the on-call emails to stop. Since the 2026-11 pivot away from Stripe,
`Checks::Stripe` / `Checks::MoneyIn` report permanent sev-1s, and once fuime-worker came back after
the 2026-11-18 StatsD fix the pager re-sent them every 10 minutes. Re-point the checks at the new
providers before turning paging back on.

**Files:** `app/services/fuime/oncall/pager.rb`, `app/jobs/fuime/ops_digest_job.rb`,
`app/views/admin/oncall.html.erb`, `config/schedule.yml`, `docs/fuime/ONCALL.md`,
`spec/services/fuime/oncall_spec.rb`, `spec/mailers/fuime_ops_alerting_spec.rb`

## 2026-12-09: Legacy banner and docs archive

**What:** Added a LEGACY notice to the top of `CLAUDE.md` saying new work goes to fuime-platform.
Moved 29 superseded docs and `FUIME_HACKATHON_SPEC.md` to `docs/fuime/archive/` and rewrote
`docs/fuime/README.md` as a short index. Every `docs/fuime/<doc>` path that pointed at a moved
doc now reads `docs/fuime/archive/<doc>` (one-line path changes in comments and admin-only strings;
no behaviour change). This log and `known-failures.md` were left untouched.
Branches: the repo now keeps only `main`; unmerged work is saved as `archive/*` tags.

**Why:** Agents and people kept reading plans for money models Fuime has left (Connect, MoR) as current.

**Files:** `CLAUDE.md`, `README.md`, `docs/fuime/README.md`, `docs/fuime/archive/*`, and path
comments in files under `app/`, `config/`, `lib/tasks/`, `spec/`, `site/`, plus `Gemfile`, `render.yaml`,
`.env.development.example`. Migrations were left alone (Rule 5), so four migration comments still
name the old `docs/fuime/` paths; the docs are one folder down in `archive/`.
