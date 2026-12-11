# Fuime — Setup Notes

## Handoff (most recent first)

**2026-12-09: repo cleanup. This app is legacy now (banner at the top of `CLAUDE.md`).** New
product work goes in `~/fuime-foundersweekend/fuime-platform`. This repo keeps only `main`, here and
on GitHub. 21 unmerged branches and stashes are saved as `archive/*` tags
(`git switch -c <name> archive/<name>` brings one back). Superseded docs moved to `docs/fuime/archive/`.
The `upstream` remote now fetches only hackclub/hcb's `main`.

**2026-11-21: on-call no longer emails anyone by default.** `FUIME_ONCALL_PAGING=true` turns
the sweep's automatic paging back on, and `FUIME_OPS_DIGEST=true` turns the morning digest back
on (both go on fuime-worker). The sweep still records incidents on `/admin/oncall` and pings the
heartbeat. The Stripe-era checks raise permanent sev-1s since the pivot. Re-point them at the
new providers before turning paging back on. The rebuild plan for app.fuime.com (new identity
check, onboarding, account home; admin kept) is being agreed with the owner.

**2026-10-01 — Sign-ups are closed; fuime.com is becoming a waitlist.** Read
`site/docs/WAITLIST_PLAN.md` first. It's the plan for the new front door (one
no-scroll cinematic page, new brand, target 2026-10-08).
1. **`FUIME_SIGNUPS_OPEN` is `"false"` on fuime-web** (`render.yaml`). No public door
   makes an account; existing users sign in as before; people get in through
   `/admin/waitlist` "Invite", which creates their account before mailing the link.
2. **Anyone without an account is sent to the waitlist on fuime.com's landing
   page** (`/#join`, or `/?account=none#join` after a failed sign-in). The
   sign-in case is a page that navigates away, not a redirect, because Turbo
   can't follow a cross-origin redirect. Set `FUIME_SITE_ORIGIN` to a local site
   (`PORT=4000 APP_ORIGIN=http://127.0.0.1:3000 node site/server.js`) to try it.
3. **The founder says fuime is no longer merchant-of-record** and is pursuing a
   partner bank, which isn't signed. Until one is: no bank / banking / neobank in
   copy. "Financial platform" is fine. The app footer and the current site still
   describe MoR, and that copy is now out of date.
4. Specs run with sign-ups OPEN unless tagged `:signups_closed` (`spec/support/signups.rb`).

**2026-09-21 — A pager, and the daily digest finally reaching a person rather
than an inbox.** Read `docs/fuime/ONCALL.md` first.
1. **The digest was not broken — being an admin simply granted nothing.**
   `Fuime::OpsDigestMailer` sent to `ApplicationMailer.ops_recipients`, which
   read `FUIME_OPS_EMAIL` (never set) and fell back to `support@fuime.com`.
   There was no path from `User#admin?` to being told anything. Alert routing is
   now the `fuime_oncall_responders` table, unioned with the env var; add
   yourself with `rake 'fuime:oncall:add[Name,email]'` or at `/admin/oncall`.
2. **Setup is a three-step checklist at the top of `/admin/oncall`.** Steps 1
   and 2 (be on the roster, be wakeable) are one click each — no shell, because
   a setup step that needs a terminal is a setup step that does not happen.
   **Step 3 is the one that still needs doing and cannot be automated:** a free
   healthchecks.io ping in `FUIME_HEARTBEAT_URL` on **fuime-worker** (the key is
   declared in `render.yaml`, so the field is waiting), plus an uptime check on
   `https://app.fuime.com/healthz`. Everything else in this subsystem runs
   *inside* the app and cannot report its own death — until step 3 exists, a
   total outage pages nobody.
3. **Press "Send a test page" after any roster change, and monthly otherwise.**
   A pager is used once a quarter at the worst moment after months of nothing
   exercising it, and every part of it rots silently — a deleted push topic, a
   lapsed Twilio number, a rotated SMTP key. `rake fuime:oncall:test_page` does
   the same from a shell. A `delivered` means the relay accepted it, NOT that a
   phone made a noise.
4. **Email is not a page.** A roster row with only an email shows "email only"
   on the console for that reason. To actually be woken: ntfy (free, but put a
   bearer token in `push_credential` or the topic is world-readable and Fuime
   strips the page down to a severity and a link), Pushover ($5, emergency
   priority), or a phone number (SMS on sev-2, a real call on sev-1 — needs
   Fuime's own `TWILIO__*`, not Hack Club's). Set your Fuime number to Emergency
   Bypass on your phone; it is the one channel DND cannot eat.
5. **`money_in` is deliberately disarmed below 14 sales/week, and that is
   correct.** Zero sales in six hours is a broken checkout and a quiet afternoon
   equally. Do not lower the threshold to make it feel useful. The check that
   works at any volume from day one is `money_in.webhook_gap`, raised by
   `Fuime::MissedMorPaymentSweepJob` when the sweep actually recovers a sale —
   that means the webhook path is broken and the next sale drops too.
6. **Gotcha:** `Stripe::Balance.retrieve({api_key: key})` sends the key as a
   query param and 400s. It is `retrieve({}, {api_key: key})` — params first,
   options second. My Stripe health check reported Stripe as down for this
   reason until it was fixed.


**2026-09-16 — Two things a public launch cannot go without: somebody being told
about a chargeback, and a parent being able to see or delete their child's data.**
1. **A won dispute used to leave a teenager permanently short.**
   `charge.dispute.closed` was not a handled event, and the dispute reversal is
   deliberately excluded from the settlement sweep — so it never cleared. Fixed by
   DECLINING the pending reversal (`CanonicalPendingDeclinedMapping`), not by
   posting a credit: a credit would be pending incoming, excluded from the balance,
   and would never settle either. That is the arrears bug the fee rebate already
   caused once. See `Fuime::DisputeRecorder`.
2. **Tick the three `charge.dispute.*` events on the production webhook endpoint.**
   The code is deployed dead without them. `created` alone reproduces the old
   behaviour; missing `closed` silently restores the money bug in (1), and missing
   `updated` means an inquiry that escalates into a real chargeback never debits
   at all. `docs/fuime/archive/MOR_WEBHOOK_PASS.md` has the full list.
   Related second fix: a `warning_*` dispute is an INQUIRY and Stripe has taken
   nothing, but the handler used to debit the operator on `created` regardless.
   The debit now keys off the dispute's STATE, from whichever event carries it.
3. **`FUIME_OPS_EMAIL` must be set on BOTH web and worker**, or every dispute and
   deletion alert goes to `support@fuime.com` — which is only right if somebody
   reads it. The alerts are `deliver_later`, so it is the WORKER that reads the
   variable.
4. **COPPA export/delete is built (G18), and deletion is deliberately not a button.**
   `rake fuime:data_request:preview[id]` then `fulfil[id] BY=<admin id>`. Erasure
   severs the person from the sales records rather than destroying them — Fuime is
   merchant of record and those are Fuime's own books — and the guardian page says
   so in those words. Do not "improve" that copy into "everything is deleted".
5. **Every operational alert in the app was going to nobody, and is now fixed.**
   `AdminMailer` was addressed to Hack Club's Slack credential plus a Hack Club
   public_id; `#engineers` required an on-call engineer to have a user account;
   and `EARMUFFED_USER_IDS` held four Hack Club public_ids which, decoded against
   FUIME's salt, silently deleted mail to whichever Fuime users sit at those ids.
   All three failed silently because `ApplicationMailer.deliver_mail` drops a
   message with no recipients. One definition now:
   `ApplicationMailer.ops_recipients`.
6. **New `Fuime::OpsDigestMailer`, 13:00 UTC daily.** Upstream's 7am-UTC reminder
   mail enumerates modules Fuime disabled, so it sends an empty list every
   morning; it is left alone per Rule 8 and this carries the Fuime queues. It
   sends on quiet days ON PURPOSE — an absent digest means "the worker is down"
   as readily as "nothing to do".
7. **Still open, and not code:** `APPSIGNAL_PUSH_API_KEY` is the thing standing
   between a 500 and anybody knowing. There is also still no platform-wide way to
   stop payments without a deploy — `financially_frozen` is per venture, and
   LAUNCH_SPEC §0's "freeze payments within minutes" is unticked for that reason.


**2026-09-15 — The admin console, swept. 4219 examples, 4 failures (the standing
Apple-Silicon baseline); zero regressions across six parallel passes.**
1. **Start at `docs/fuime/archive/ADMIN_CONSOLE_MAP.md`.** New this session: every admin
   surface classified LIVE / ORPHANED / PERMANENTLY EMPTY / UNREACHABLE with the
   grep that proves each verdict. Read it before adding or removing an admin page.
2. **There are FOUR admin surfaces, not one, and they must agree.**
   `app/models/admin/nav.rb`, `StaticPagesHelper#admin_queues`/`#admin_directories`,
   `app/javascript/components/command_bar/actions.js` (⌘K — navigates by hardcoded
   URL string, so dead routes 404 silently; it had never been trimmed), and
   `config/routes.rb`. A change to one is a change to all four.
3. **Order matters when removing an admin page: nav item FIRST, route SECOND.**
   `Admin::Nav` calls `_path` helpers at build time and renders on every admin page,
   so a route removed without its nav item raises on the whole console, not on the
   page you removed. Also: `Item#active?` matches the item's NAME against the page
   title — a rename that misses the view's `title` silently kills the highlight
   (that is how "Organizations" vs "Businesses" broke it).
4. **Two Rule 4 violations were live and are now closed:** `Reimbursement::NightlyJob`
   ran every 5 minutes and posts a Column book transfer out of Hack Club's
   clearinghouse org, and `+1-864-548-4225` (upstream Hack Club's Twilio number) was
   rendered on `/my/inbox`. Neither had a flag in front of it. When you inherit an
   upstream job or a hardcoded contact detail, assume it points at Hack Club.
5. **Do not rebuild reimbursements.** `PayoutRequest`'s three destinations already
   cover every shape; `app/models/payout_request.rb:316` says why a family venture
   has exactly one of them. The open question is different and larger: under MoR
   (`connect_money_out`, PR #101) a teen cannot request a payout at all — the page is
   read-only and money moves only through the weekly batch you approve.

**Concurrency, if you run agents in parallel again:** give each its own Postgres
database (`pg_dump -s bank_test | psql -q bank_test_agN` — NOT `db:schema:load`,
which deadlocks and once corrupted `db/schema.rb`). Redis is still shared: waitlist
specs fail under concurrency and pass alone. See `known-failures.md`.


**2026-09-14 (c) — Sandbox Mode: a founder can rehearse a sale on their own
storefront, against real Stripe test mode. 4204 examples, 4 failures (the
standing Apple-Silicon baseline); the feature's own file is 24/24.**
1. **What it is.** Test mode on a venture's REAL storefront. The founder presses
   Buy and gets **Stripe's own hosted Checkout in test mode** — real page, Test
   Mode banner, `4242 4242 4242 4242`. Needed no new credential: `render.yaml`
   already provisions `STRIPE__TEST__SECRET_KEY` on the live services, and
   `StripeService.sandbox_secret_key` fetches `:test` explicitly (the one place
   in the app that deliberately ignores `STRIPE_MODE`).
2. **Test money never becomes canonical.** Balance is
   `canonical_transactions.sum(:amount_cents)`, unfiltered, and every payable and
   payout descends from it — so a rehearsal writes a `Fuime::TestSale` and
   nothing else. `Fuime::SandboxCheckout` records one only after Stripe reports
   `livemode == false`, which is the processor's own assertion that no money
   moved and is stronger than any flag of ours.
3. **The invariant to not break:** `FuimeHelper#sandbox_rehearsal?` and
   `Fuime::CheckoutsController#sandbox_checkout?` must agree condition for
   condition. The helper opens the Buy button on a venture that cannot take real
   money, so a disagreement sends the founder's click to the LIVE path — a real
   charge on a page that just said "test".
4. **No webhook, on purpose** (test-mode events need their own endpoint and
   signing secret; `FUIME_STRIPE_WEBHOOK_SECRET` is mode-agnostic). The success
   URL carries `{CHECKOUT_SESSION_ID}` and the return leg retrieves the session.
   Idempotent on a unique index.
5. **Not committed at handoff time**, and the tree also carries unrelated
   in-progress work (webhook-endpoints UI, static pages) from a parallel session
   — separate before committing. Two new testing gotchas (concurrent runners
   corrupting `db/schema.rb`; the silently-failing `:published` offer trait) are
   written up in `known-failures.md`.

**2026-09-14 (b) — Subscriptions for operators, and one flat price. All green.**
Everything below from the earlier 2026-09-14 note has now RUN: both migrations
applied, full suite exercised. Two features on top.
1. **Operators can sell monthly/yearly.** Renewals post from `invoice.paid` —
   NOT from the session or the PaymentIntent, neither of which works for a
   renewal (see UPSTREAM_DIVERGENCE). The trap worth knowing: Fuime's own family
   plan bills through Stripe Billing on the SAME platform account and
   `SubscriptionWebhookHandler` matches on `fuime_event_id`, so an operator's
   subscription is stamped `fuime_subscription_kind` and the plan handler refuses
   anything stamped. Without it, a customer cancelling a teen's $9.99 tool would
   cancel that venture's own Fuime plan.
2. **Pricing is now 5% + 50¢ flat, no monthly fee, nothing gated.** Pro is
   retired (`#retired?`), the one-venture wall and the paywall banner are gone,
   and `BillingController#subscribe` refuses server-side. Site copy rewritten in
   the same pass — L8 requires it, and the guard spec now enforces "never quote
   5% without the 50¢".
**⚠️ ONE THING NEEDS A HUMAN: every live `Fuime::Subscription` with no event is
still billing $19.99 in Stripe.** Retiring the plan does not cancel them.
**Also corrected:** the site claimed Stripe's 2.9% + 30¢ applies "on top" for
sellers. Under MoR it does not — Fuime absorbs it. We were overstating seller
cost by ~3 points.
**Next:** self-serve subscription cancellation for buyers (FTC click-to-cancel;
the pay page currently points at support@fuime.com), then `PLAID_ENV` so a seller
can attach a bank at all.

**2026-09-14 (a) — Paddle gap analysis, and two Tier-0 fixes written but NOT RUN.**
Research pass on Paddle (product, pricing, design) landed as
`PADDLE_GAP_ANALYSIS.md` and `PADDLE_DESIGN_TEARDOWN.md`. The gap list is real
but it is **not** the top of the queue: money comes in on live keys and
`PayoutBatchService#mark_paid!` sends none out (no `Stripe::Payout`, no ACH
originator), while `PLAID_ENV=sandbox` means a seller cannot even attach a bank.
That decision is the founder's — see GAP_ANALYSIS §2.
Decided and built: **manual transfers with an honest ledger.** `mark_paid!` now
requires a `transfer_reference` and refuses without one — it posts the only
ledger debit in the product and sends no money, so a misclick used to zero a
teenager's payable against a transfer nobody made. Eight existing spec call
sites updated for the new signature.
Also written this session: `Fuime::MissedMorPaymentSweepJob` + hourly schedule entry
(the sweep existed and was never scheduled), and buyer-jurisdiction capture —
migration `20260914120000`, `Fuime::SaleJurisdiction`, and
`PaymentWebhookHandler#record_jurisdiction`. `billing_address_collection` has
been set on every MoR checkout for months and the answer was thrown away, so
nothing in this app can compute a nexus threshold; that is now fixed at the
capture end.
**⚠️ NONE OF IT HAS RUN.** Docker's daemon was down and the only local Ruby
besides 4.0.6 is 3.4.10 against a Gemfile pinned to 3.4.9 — so no `db:migrate`,
no `rspec`, no schema regeneration. `ruby -c` passes on all five files and that
is the whole of the verification. **Run both migrations, then
`spec/models/fuime/sale_jurisdiction_spec.rb`, `spec/services/fuime/payout_batch_service_spec.rb`
and `spec/requests/fuime_full_business_flow_spec.rb` before trusting any of it.**
Start Docker, or install Ruby 3.4.9 — the local 3.4.10 is refused by the Gemfile pin.
Also corrected: `STRIPE_FEATURE_AUDIT.md:151` is stale — `ProvisionConnectAccountJob`
is already gated under MoR at `provision_connect_account_job.rb:46`.

**2026-09-13 — Hack Club's face on every reachable page (PR #111).**
Two screenshots (Documents "Nonprofit status", a Card grants tab for a blocked
module) opened into 196 files. The worst items say neither "Hack Club" nor
"HCB", so BRAND_STRINGS' grep recipe cannot find them: W-9s routed to
`hr@hackclub.com`, the Stripe Payment Element telling payers they paid "HCB",
receipt mailboxes on `hcb.gg`, an App Store redirect to their app, and raffle
enrolment into Hack Club's FIRST Worlds giveaway from a live approve path.
Vocabulary moved to "business"/"founder" (124 views) — Fuime's own surfaces
already used those and zero "organization".
**Next session: two loose ends.** (1) `EventTag` rows in PRODUCTION — the admin
tags picker reads the DB, not the constant this PR changed; dev has 0 rows.
(2) `User::SYSTEM_USER_EMAIL` is still `bank@hackclub.com`, a stored value
needing a data migration, and it has no `full_name` so automated comments
render as that address.
**Testing trap, read before trusting a red suite:** the 7.7 GB `web` container
OOM-dies mid-run under SimpleCov branch coverage, and it looks exactly like test
failures — three "results" this session were really the container dying. Use
`SKIP_COVERAGE=1` and run per-directory. Real baseline: 4 environmental failures
(`wkhtmltopdf`, no `debian_13_arm64` binary).


**2026-09-12 (latest) — Five things between a real teen and a working business.**

Branch `fuime/platform-review-p0`, now merged with `origin/main` (#108 + #109) —
it had drifted 2 behind while carrying 3 commits main never got, including the
hardened `20260912090000` ledger-index migration. Merge first if you branch from
anything older.

1. **The wizard's last screen was contradicted by three emails within twenty
   seconds**, one of them "[Action Needed] … sign the Fuime agreement" for an
   agreement that does not exist (`FUIME_DOCUSEAL_TEMPLATE_ID` unset). Approval
   mail is now gated on a contract existing; the "2 business days" mail is
   deferred two minutes and re-checks whether anyone is still waiting. The
   abandoned-draft series went 4 → 2, inside `Fuime::MinorMailWindow`, with tips
   that describe Fuime instead of HCB's donation pages and debit cards.
2. **A venture named "Maya's Bakes" could never take a payment.** The descriptor
   was hand-rolled with no character filter; `StripeService::StatementDescriptor`
   already did it right and is now called. `spec/services/fuime/payment_link_service_spec.rb`
   is new — nothing exercised `create_mor_checkout_session` before.
3. **The buyer's pay-page layout rendered no flash at all**, so the minor-buyer
   refusal, the Stripe rescue and a closed offer were all silently dead buttons.
4. **An offer's price could never be changed** — no form existed, though
   `offer_params` already accepted one. Inline edit on the offers row. Also
   `"35,50"` used to mean **$3,550**.
5. **Every refund left the operator "in arrears"** by Fuime's own fee: the
   `fuime_feerev_` rebate matched neither sweep regex, so it never settled.

**Next, in order:** `charge.dispute.closed` has no handler (a dispute Fuime
*wins* is a permanent debit) — but exercise a real test-mode dispute first. Then
the parent's dead end after signing, and the payout-run review page.

**Gotchas that cost time here:**
- `Fuime::Offer#publish!` refuses while the venture cannot sell, so under Connect
  (the suite default) a `:published` offer silently stays a draft and every
  downstream request 404s for an unrelated reason. Tag groups `:merchant_of_record`.
- The operator floor is **16** and `Fuime::OperatorEligibility` cannot clear an
  unknown age, so a `:attested_teen` founder blocks selling. Use
  `create(:user, :minor, birthday: 16.years.ago.to_date)`.
- The pay form posts `offer_token`; the GET route segment is `offer`. Posting the
  wrong one redirects to the storefront and quietly tests a different layout.
- A bare `perform_enqueued_jobs { }` **ignores `wait:`**, which runs a deferred
  mail before the state it checks has moved. Drain with `perform_enqueued_jobs(at:)`.
- **Your dev database is probably missing #109's migration.** `bin/dev` and
  `annotaterb` both fail with `Undeclared attribute type for enum 'initiated_by'
  in Guardianship` until you run `docker compose exec web bundle exec rails
  db:migrate`. The test DB has it (schema load), so the suite is green while dev
  is broken — which is the confusing order to discover it in.
- **`annotaterb models` rewrites six unrelated models on some machines, and it is
  not a fix.** Check-constraint annotations render as
  `ARRAY['x'::character varying::text]` or `ARRAY['x'::character varying]::text[]`
  depending on the Postgres version behind `pg_get_constraintdef`. `5324d62cd`
  normalised those six files specifically to satisfy CI, so if annotaterb flips
  them back, `git checkout --` them rather than committing the churn.
- **Do not use `rails runner` against `RAILS_ENV=test`.** It commits rows that no
  transaction rolls back, and every `expect(X.count).to eq(0)` in the suite then
  fails in files you never touched. Cost ~20 minutes here chasing "pre-existing"
  failures that were entirely self-inflicted. Probe with a throwaway spec file.


**2026-09-12 (latest) — The family setup wizard, both entry orders.**

Branch `fuime/onboarding-wizard` off main (#108). `/setup` is a teen's five
screens and `/setup/parent` a parent's three, one controller, converging on the
same venture. The design is `docs/fuime/archive/ONBOARDING_WIZARD_SPEC.md`; its
constraint audit ran this session and found three real bugs, all fixed and all
worth knowing about:

1. **An escalation the wizard introduced.** A teen who finished their own
   signup could go to `/setup/parent`, invent an email, tick the agreement and
   come out `known_adult?`. The parent door now refuses any account that
   attested 13+ during a founder signup.
2. **Two paths to `adult_18_plus`.** Extracted `Fuime::GuardianConsentService`;
   the accept page and the wizard both call it. ONBOARDING_PLAN §3 names it now.
3. **A regression of #108.** I had refused a previously revoked pair at `sign`,
   which is exactly the wall migration `20260912120000` removed. Gone.

It also caught that the parent copy UNDERSTATED the parent: they really do
approve each `PayoutRequest`. Said on every parent surface now.

Verify: `/admin/playground` → *Start fresh as Priya* (parent path, teen mail
suppressed) and *Start fresh as Sam* (teen path, now lands on `/setup/you`).

**Gotchas that cost time here:**
- `ActionMailer::Base.delivery_interceptors` does not exist in Rails 8.1 —
  register with `ActiveSupport.on_load(:action_mailer) { register_interceptor(...) }`,
  not a `to_prepare` block with an idempotency check.
- ERB escapes an apostrophe to `&#39;`, so `expect(body).to include("You're in")`
  is a false negative. `spec/support/setup_wizard_helpers.rb` has `page_text`.
- The suite CLEARS `FEATURE_MERCHANT_OF_RECORD` per example. The teen path only
  reaches a venture under MoR (under Connect the guardian gates activation), so
  those examples carry `:merchant_of_record`. There is an example for each.
- Do not pipe `rails db:migrate` into `head -N` — SIGPIPE kills the migration
  halfway.

**2026-09-11 (latest) — CI on PR #106.**
Rubocop: freeze `SERVICE_FEE_LABEL`. RSpec shard 8: Playground Mode
checkout examples needed `include SessionSupport` (undefined
`create_session`). Spec-only; no playground behavior change. Same
branch `fuime/playground-demo-polish`.

**2026-09-11 — Playground: one-click demo, three personas, sale on the ledger.**

Branch `fuime/playground-demo-polish` (off main + PR #105). `/admin/playground`
is now a control room: *Reset & start as Maya* (seed + impersonate in one
POST), *Start fresh as Sam* (a founder with no name/age/venture — lands on
onboarding step 1; reset wipes whatever the signup demo created), *Become
Denise* (→ `/guardian`), a server-rendered QR of the published pay link, and
the three-minute script. The layout's Playground banner is a strip
(`application/_playground_strip`) with the four stops of the pitch, the
current one lit, and *Exit demo*. The demo tour has five narrated bubbles.
A storefront **Buy** by the demo driver (staff, or an impersonated persona)
posts one income line through the CSV import path (`Playground#record_mock_sale!`);
a guest gets the thank-you page and nothing is written. A signed-in minor is
no longer refused at Buy on a demo venture (it was — the demo's own Buy
bounced). Seed backdates the venture 10 weeks on first create, re-arms
Maya's welcome tour, archives extra offers. Playground money no longer counts
toward "$X moved through Fuime" (`included_in_stats` excludes `demo_mode`
ventures). Divergence entry "2026-09-11 — Playground demo polish". Verify: `/admin/playground` → Reset &
start as Maya → Home (welcome → Show me around) → What you sell → Storefront
Buy → Transactions (new line) → Exit demo → Become Denise.

**Running specs from a worktree:** the compose `web` service bind-mounts the
main checkout, so a worktree needs its own project:
`docker compose -f <scratch>/compose.wt.yml -p fuime43 run --rm -T web43 bundle exec rspec …`
with the worktree mounted at `/usr/src/app`, `env_file` pointing at its
`.env.development` (compose strips the quotes; `docker run --env-file` does
not and breaks the webauthn initializer), `DATABASE_URL=…/bank_test_43`, and
`networks: fuime_default: external: true`. Copy `app/assets/builds/*` from the
main checkout first — it is gitignored.

**2026-09-11 — Playground ledger is income + Fuime service fee.**

Invented card spend (business cards, booth fee, leaf bags, trimmer
string) is gone. `rake fuime:playground` / `/admin/playground` Seed
wipes this venture's mock ledger and rewrites lawn-job money-in only.
Plan is Free (7%), so FeeEngine's pending row is the take-rate — now
labeled **Fuime service fee**, not Fiscal sponsorship. Click: Become
Maya → `/fuime-playground` → Transactions. Show mock data is the same
shape. Did not flip Stripe or stand up a second Render.

**2026-09-11 — Onboarding Phase A: copy and routing.**
**2026-09-12 — Onboarding wizard: designed** (superseded by the entry above, which built it).

Branch `fuime/onboarding-wizard` (off main #104). The design panel's synthesis is
`docs/fuime/archive/ONBOARDING_WIZARD_SPEC.md`; its adversarial audit did not run (usage
limit) — run it first, then build. Standing instruction from the founder: the
parent invite is an onboarding step but the teen keeps going and can sell while
it is pending; the guardian is only for payouts. Sibling branch
`fuime/playground-demo-polish` (PR pending) is the demo control room whose *Start
fresh as Sam* lands on `/` → `redirect_to_onboarding`, which the spec re-points at
`/setup`. Worktree specs: see the "Running specs from a worktree" note below;
databases `bank_test_43/44/45` exist on the local Postgres.

**2026-09-11 (latest) — Onboarding Phase A: copy and routing.**

Branch `fuime/onboarding-a-copy-routing`. Plan: `docs/fuime/archive/ONBOARDING_PLAN.md`
(§1–§2 the traced flows, §5 the phases). Phase A shipped: site CTA →
`/get-started` and the L8 sweep of the five public pages (the real front door is
`site/start.html`, not index — the plan's §1 #1 was stale); lean signup form
(name + 13+; phone/photo stay in settings); guardian invite/accept/new copy true
under MoR; footer disclosure on the accept page; expired-link renew and
wrong-account sign-out; `Fuime::VettingMailer`; activation email points at
selling; guardian agreement v3; FAQ and /guardian-agreement fixed. Divergence
log entry "2026-09-11 — Onboarding Phase A". Verify: `/users/auth?signup=true`,
`/guardian/new`, an invite email in letter_opener, `/faq`. After merging main (#98–#103): B1, B2, C2, C3, D2 landed there; open B3, C1, D1. Agreement is **v4** (main shipped a v3 the same day that kept "software platform, not a bank"). Site pages are main's legal copy with Phase A's CTA / queue-copy / `/get-started` deltas re-applied.
Not touched: `terms.html.erb` (still says no real money moves — counsel item).

**Testing tip that saved this session:** per-agent test databases. `docker
compose run --rm -T -e RAILS_ENV=test -e DATABASE_URL=postgres://postgres:postgres@db:5432/bank_test_N web bundle exec rails db:create db:schema:load`
once per N, then point each concurrent rspec at its own N. Five ran in parallel
with no deadlocks. When passing a file list to `docker compose run … rubocop`,
wrap it in `sh -c "…"` or the list arrives as one path.

**2026-09-11 — Nav honesty + Playground product demo.**

Empty RECEIVE was invoices?/check_deposits staying true after
DisabledModules stripped the items. `events_nav` now drops empty
sections. Reimbursements hidden (Column/ACH clearinghouse — not a
family MoR money flow). Add funds hidden unless the venture is a
school that owns a connected account. Playground is per-venture
`demo_mode` on this deploy: `rake fuime:playground` or
`/admin/playground` (safe on live Stripe). Pitch path: Become Maya →
Home → What you sell → wizard/share → storefront Buy (mock, no
Checkout). Did not flip STRIPE_MODE or FEATURE_MERCHANT_OF_RECORD.

**2026-09-11 — Isolate sweep/payables HCB short_codes for real.**

Shards 7/8 flaked on `assign_ledger_item` (UniqueViolation / unexpected
mismatch). A memo `HCB-xxxxx` that no HcbCode owns falls through to
`HCB-000` and a random short_code. Specs now pre-create the HcbCode and
Ledger::Item (`spec/support/hcb_short_code_isolation.rb`). Spec-only;
ledger engine untouched. Did not touch Plaid / Connect / Stripe mode.

**2026-09-11 — No-code submit is FounderAdmission, not a queue.**

`cohort_admission_spec` still expected `event` nil when no invite code.
That was the old "Waiting on Fuime" queue, and it only stayed green
while applicant-as-POC failed. No code means no auto-vet; FounderAdmission
still stands an unvetted venture up.

**2026-09-11 — Applicant can be Event point of contact.**

HCB required an admin POC. FounderAdmission passes the teen; Event
now allows that when they are the application's user. Admin activate
paths unchanged.

**2026-09-11 — Submit-only auto-admit; rebase onto #101.**

FounderAdmission runs only after `mark_submitted` (a flag, not every
`aasm_state` write). Factory/admin `update!(aasm_state: :approved)` no
longer steals the Event. `activation_blockers` keys on `event_id` so an
unsaved ghost Event is not "already has a business". Publish still
needs human review. Rebased onto main (#101 Connect hide).

**2026-09-11 — Draft without vetting; publish still reviewed.**

FounderAdmission still stands the venture up on submit (no "Waiting on
Fuime"). Unvetted founders can draft the full offer wizard. Publish and
`accepts_payments?` stay gated on `operator_vetting_approved?`.
Suspended still freezes. FounderProgress says "Add something to sell"
then "We'll do a quick review before you go live" — never "waiting on
Fuime to finish setting up." Did not touch Plaid / Connect / Stripe mode.

**2026-09-11 — Teen onboarding + offer wizard.**

Marketing primary CTA is `/signup` (waitlist stays at `#join`). Signup is
name + 13+ + terms. Application no longer asks how-did-you-hear / political
/ previously-applied / under-18 after 13+. Submit runs
`Fuime::FounderAdmission` (approve+activate, no vet). Home and venture
show `Fuime::FounderProgress`. New offer: `/:slug/offers/new` (what →
price → storefront → review → share). Parent dashboard is a follow-up.

**2026-09-11 — Hide Connect leftovers under MoR.**

With `FEATURE_MERCHANT_OF_RECORD=true`, Connect onboarding and Connect
money-out are retired. `/payments` + `/payments/setup` + `/payments/verify`
already redirected (or now do); `ProvisionConnectAccountJob` and
`ConnectOnboardingService#find_or_create_account!` no-op / raise so a
guardianship accept cannot create a live connected account. Payouts no
longer shows "Ask my guardian" or sends `Stripe::Payout` on a connected
account. Plaid at `/:slug/payout-method` is unchanged. Flag off = Connect
as before. Specs: `fuime_connect_screens_retired_spec`, provision job,
onboarding profile, payouts controller/service, payment-setup policy.

**2026-09-11 — Payment-setup school copy leftover (PR 99).**

`institutionally_sponsored?` still said the school "will own that account".
Rewrote payment_setups + matching payouts/payout_methods footers to MoR:
Ninth Street Labs, LLC (Fuime) is seller of record; school approves the
payout destination / payable; nobody owns a Stripe account. Plan::School
description now says institutional sponsor, not custody.

**2026-09-11 — Demo reset survives the advertised 15-minute path.**

CI on `c81ce1ed` failed two required jobs — `RSpec (shard 5/8)` and
`RSpec (shard 8/8)` — because `reset!` deleted users while `events`
still referenced them (`fk_rails_79be34ec79`). HEAD already hard-deletes
demo events. This pass also tears down checkout ledger rows, billing
subscriptions, waive FKs, and Solo-admit ventures so `rake fuime:demo`
can run again after the checklist. Mint/remind now use `guard_write!`.

**2026-09-11 — Demo sandbox raised: one command + living checklist.**

`rake fuime:demo` = reset + seed + banner. Then `/admin/demo`: numbered
15-minute checklist, **Become** via existing impersonate (no new login
door), Reset + seed, reminder job. Cast is `demo+…@fuime.test`. Hidden
if Stripe is live. Staging: `FUIME_DEMO_SANDBOX=1` +
`FUIME_DEMO_CONFIRM=yes-seed-demo-cast`. Specs lock `CHECKLIST_IDS` and
walk every href. Pointer: `docs/fuime/archive/TESTING_WALKTHROUGH.md`. Maya /
playground / `stripe_pass` / `mor_webhook_pass` still exist for slices.

**2026-09-11 — Demo sandbox: test every flow without real users.**

`rake fuime:demo:seed` (then `status`, `login_code[demo+admin@fuime.test]`).
Roster at `/admin/demo` — hidden if Stripe is live. Cast is
`demo+…@fuime.test`. Reset is `rake fuime:demo:reset` (that cast only).
15-minute click path: `docs/fuime/archive/TESTING_WALKTHROUGH.md`. Specs:
`demo_sandbox_spec`, `fuime_demo_sandbox_smoke_spec`. Does not invent
Stripe money. Maya / playground / `stripe_pass` / `mor_webhook_pass` still
exist for their slices.

**2026-09-10 — G10: MoR Checkout webhook → ledger.**

A Dashboard that only forwarded `checkout.session.completed` dropped the first
sale: the handler ignored that event (old double-post fix) and waited for
`payment_intent.succeeded`. Either event now posts, keyed on the PaymentIntent
id. Missed deliveries: `Fuime::MissedMorPaymentSweep`. Runbook:
`docs/fuime/archive/MOR_WEBHOOK_PASS.md`. Specs: `payment_webhook_handler_spec`,
`missed_mor_payment_sweep_spec`, `fuime_mor_checkout_ledger_spec`.
`rake fuime:mor_webhook_pass:{listen,setup,charge,backfill,settle}`.
Did not redo G1–G5. Did not touch Connect.

CI shard 2 failed after rebase: `ConnectSettlementSweep` settle still hits
`assign_ledger_item`'s unexpected report (memo short_code ≠ grouping HcbCode).
The spec now stubs `Rails.error.unexpected` so leftover Ledger::Items cannot
fail a settle. Spec-only; ledger engine untouched.

CI shard 2 also flaked `fuime_cohorts_admin_spec` on `Bronwyn O'Keefe`
(apostrophe escaped in HTML). Founder name is now pinned. Unrelated to G10.

**2026-09-10 — G5: day-3 / day-6 guardian invite reminders + stale queue.**

Pending invites now get a reminder at ~day 3 and ~day 6 (`Fuime::GuardianInviteReminderJob`,
daily 13:00 UTC). Same `invite_token` — not a second token, and not `#resend_invite!`
(that would reset the 7-day clock). Accepted / revoked / expired are skipped.
Stale pending (7 days+) is `/admin/guardianships` (Organizations nav + admin_tools
card). Resend on that page is the existing action. How to test: see the comment
at the top of `spec/requests/fuime_guardianships_admin_spec.rb`.

**2026-09-10 — G1 waitlist invite (login-ready email + optional cohort).**

`/admin/waitlist` can Invite / Resend one address or Invite next N (oldest
uninvited, max 25). Optional live cohort. Clicking the mailed link signs them
in through `Login` + `ProcessLoginService` (not a second auth system). Specs:
`spec/services/fuime/waitlist_invite_service_spec.rb`,
`spec/requests/fuime_waitlist_invite_spec.rb`,
`spec/mailers/waitlist_mailer_spec.rb`, plus updates to the waitlist admin
and roster specs. How to test: set `WAITLIST_REDIS_URL`, add an address on
the marketing form or `SADD fuime:waitlist`, invite from the admin page,
open the letter_opener / test delivery link. Did not do G5/G10/G2/G3.

CI shards 5 and 7 failed on assertion setup, not the invite path: the
service spec called `waitlist_invite_url` without URL helpers, and the
ordinary-user refuse example saw the login-code mail `login_as!` sent.
Fixed those two specs; product code unchanged.

**2026-09-10 — Isolate connect_settlement_sweep_spec HcbCode collision.**

Same flake as payables_ledger_spec: a settled memo with no `HCB-xxxxx`
lets `assign_ledger_item` collide with a seed/leftover Ledger::Item
(`CanonicalTransaction … different ledger item from its local_hcb_code`).
Spec-only unique tokens on every `post!` memo. Ledger engine untouched.

**2026-09-10 — G3: tell the truth on fuime.com and /billing.**

Pro is `$19.99/mo + 7%` (same take-rate as Free). It unlocks unlimited ventures
and API keys, not a cheaper fee. Stripe Billing creates `fuime_monthly_<cents>`
from `Event::Plan::Pro#monthly_fee_cents` — there is no unused $15 Pro price.
Marketing (`site/index.html`, `pricing.html`, `parents.html`, `site.js`,
`BRIEF.md`) and `/billing` now say that. `LAUNCH_SPEC` §4.1 no longer claims a
disabled Pay button or an uncollected 4% fee.

Verify: `/my/billing` as a parent shows **Upgrade — $19.99/mo** and "not a
cheaper fee"; fuime.com `/pricing` shows Pro $19.99 + 7% and API keys. Specs:
`spec/fuime_marketing_pricing_spec.rb`, `spec/requests/fuime_billing_spec.rb`,
`spec/models/event/plan_pricing_spec.rb`.

**2026-09-10 — G2: Cohorts in the admin nav + in-app admit runbook.**

`/admin/cohorts` already auto-admits (approve + activate + vet). It was missing
from `Admin::Nav`, so operators worked Applications / Vetting and never found
the Friday path. Organizations now lists **Cohorts (Fuime)** between those two,
badged with `Fuime::Cohort.live.count`. The one-page runbook is
`admin/_admit_runbook` on Cohorts (full), Applications, and Operator vetting
(compact): solo = Applications then Vetting; event = cohort code, then roster
`Next step` left to right. Do not turn vetting off. Specs: `admin/nav_spec`,
`fuime_cohorts_admin_spec`, `fuime_operator_vetting_spec`.

**2026-09-10 — Isolate payables_ledger_spec from a seed-dependent HcbCode collision.**

`assign_ledger_item` can attach a factory line to another example's HcbCode when
the memo has no unique `HCB-xxxxx`. Spec-only; ledger engine untouched.

**2026-09-10 — CI fix on the waiver PR (annotate / strong_migrations / ERB).**

Head after this: User annotation re-padded for the new columns + index + FK;
waiver FK split into add-column / add-FK-unvalidated / validate-FK (same
pattern as `revoked_by`); waive form uses `form_with |f|` and a static
`turbo_confirm` so ERB lint is clean. Product behavior unchanged.

**2026-09-10 — Admin can waive the parent/guardian gate for one person.**

On `/users/:id/admin` (Guardianship panel): **Waive guardian requirement**
(optional reason) and **Restore guardian requirement**. Writes
`users.guardian_requirement_waived_*`. `User#needs_guardian?` is the single
predicate (session filter, activation, EventPolicy, payout setup). Not a fake
parent accept. Not a permitted user attribute. Model refuses a non-admin `by:`.
Auditors can see the panel; only admins can click.

Specs: `spec/models/user_guardian_exemption_spec.rb`,
`spec/controllers/users_controller_spec.rb`,
`spec/controllers/fuime/guardianship_enforcement_spec.rb`,
`spec/controllers/event/applications_controller_spec.rb`.

**2026-09-10 — Parent invite: missing accept checkbox + spammy email.**

The accept form on `GET /guardian/:token` was gated on
`activation_blockers.empty?`. For an invited parent (stub or 13+ settings tick)
that array still contains the 18+ sentence — the checkbox *is* how they clear
it — so the page told them to tick a box that was not rendered, and sent them
to settings (which cannot make them an adult). Form now keys off
`#can_present_accept_form?` / `#structural_activation_blockers`. Invite mail
adds Reply-To, a real text part, a calmer subject, and a pasteable URL.
DNS/ESP (Resend SPF/DKIM/DMARC) is still required and is not a code change.

Specs: `spec/controllers/guardianships_render_spec.rb`,
`spec/mailers/guardianship_mailer_spec.rb`,
`spec/models/guardianship_spec.rb`, `spec/requests/family_signup_flow_spec.rb`.

**2026-09-10 — Teen growth gap audit (docs only, no product code).**

`docs/fuime/archive/TEEN_GROWTH_GAPS.md` is the ranked punch list for "what
still blocks more teenagers from getting on." Production is MoR
(`render.yaml` `FEATURE_MERCHANT_OF_RECORD=true`); the waitlist has no
admit path; Pro is $19.99/7% not the site's $15/4%; guardian reminders
and ADMIN_OPS_QUEUES §1–§3 are unbuilt. Do not start from LAUNCH_SPEC
§4.1 — it is stale on payments.

**2026-09-10 — API key create: reveal the plaintext without a reload.**

`POST /:slug/developer` already minted the key and rendered it in that
response (F-08: never in flash). Turbo form POSTs still dropped it: they
ask for a turbo stream, got HTML 200, left the page stale. Reload listed
last4 only. `#create` now responds with a turbo stream (copyable banner +
redacted list) and HTML for no-JS. Specs:
`spec/controllers/fuime/api_keys_controller_spec.rb` and F-08 in
`spec/requests/fuime_security_review_fixes_spec.rb`.

**2026-08-21 — /discover: listed offers, not a marketplace.**

`GET /discover` is the public shop window of **listed + published** offers on a
venture the directory would already show (public, indexable, not hidden, not
demo, vetting-approved, `accepts_payments?`). `/directory` is unchanged: it
still lists ventures and quotes no prices. Cards go to `/b/:slug` with no query
string. Checkout still reads `offer.price_cents` off the record.

Empty state talks to a **founder**: share `/pay/your-business/your-offer`. That
is the path that works at n=1. Do not turn this page into search, popular,
recommendations, or "check back soon."

`GET /discover/:event_slug/:offer` 404s unlisted / unpublished / missing /
non-payable. It does **not** change `/pay/`, where an unlisted private link
must keep working.

Specs: `spec/requests/fuime_discover_spec.rb`.


**2026-08-21 — signed-in minor buyers refused at public checkout.**

`Fuime::CheckoutsController` now refuses a signed-in minor or unknown-age buyer
before it talks to Stripe. Same predicate as `BillingController#adult?`
(`known_adult?` or `staff?`). Guests still check out; offer price still comes
off the offer record. Both storefront `POST /b/:slug/pay` and the pay-link form
hit this one action. Specs: `spec/requests/fuime_checkout_buyer_age_spec.rb`.

Did not touch Discover, `/directory`, waitlist, CORS, CSP, or billing.


**2026-08-21 — two family-plan write holes on PR #87.**

A subscription is a contract billed to a confirmed adult. `grant_family_plan!`
now refuses anyone who is not `known_adult?` or `staff?`, and
`Admin#subscription_grant` checks the same thing so the queue form cannot route
around the user-page button. `BillingController#subscribe` refuses when the
existing row is `stripe_backed?` (not just `#active?`) and sends that family to
the billing portal — `past_due` / `unpaid` / `incomplete` were the leftover
invisible-charge case. Comp vs Stripe-mirror split is unchanged: grant still
refuses a billed row, cancel still does not write `status`.

**2026-08-21 — the admin console can now do something about the family plan.**

Two gaps, both the same shape: the model was finished and there was no surface.
`Fuime::Subscription` had exactly one writer (Stripe), so **comping the plan meant
a Rails console** — and the admin plan dropdown still wore four of HCB's lowercase
labels in the one control that decides what a venture is charged. Full write-up in
UPSTREAM_DIVERGENCE.md under "What an admin can actually do about the family plan".

**The one design rule to keep.** Comping and cancelling are different verbs.
A **comped** plan is Fuime's own gift with no Stripe side, so `/admin/subscriptions`
and the user page may grant and revoke it directly. A **paid** plan is a mirror:
"Cancel at Stripe" calls Stripe and lets the existing webhook write the status back.
Do not add a button that edits a Stripe-backed row locally — a console reading
`active` while the card is failing is worse than no console. `#comped?` is the test,
and it flips to false the moment Stripe starts billing a previously comped family.

**New surfaces:** `/admin/subscriptions` (the ADMIN_OPS_QUEUES §4 queue, finally
built — `past_due` and stalled-`incomplete` families were invisible everywhere), a
Family plan panel next to the guardianship panel on any user's admin page, and nav
entries for both it and **payout batches, which had no link anywhere** — you had to
know the URL, which is how a week of payouts gets missed.

**Two live bugs fixed on the way.** (1) `BillingController#subscribe` had no
already-active guard, so a double submit minted a second Stripe subscription and
the webhook then hid the first *while it kept charging the card monthly*. (2)
Yesterday's "Change plan" form built its `<select>` from `selectable_plans`, so a
venture on a retired plan had the FIRST option pre-selected and pressing the button
silently migrated it — `Plan.select_options(current)` exists for exactly that and
the older form was already using it.

**Unchanged and still the honest caveat: no family-plan purchase has ever
completed.** Stripe test mode holds five subscription Checkout sessions, all
expired unpaid, and zero subscriptions. The platform endpoint *is* registered for
`customer.subscription.created/updated/deleted` (verified against Stripe), so
completion → webhook → `active` should work — but it is proven by stubs only. The
comp path added here does not depend on it, which is why it is the safe way to give
somebody the plan today.


**2026-08-21 — request-boundary hardening (CORS, CSP, config.hosts).**

CORS no longer treats `Array#each` as a match; leftover HCB origins are gone;
`resource "*"` is gone; cookies stay only on `/api/current_user`. Rails CSP is
still report-only (`default-src 'self'` plus the Stripe/CDN hosts the app
already loads). Production `config.hosts` is on for `app.fuime.com` /
`fuime.com` plus `LIVE_URL_HOST` and `RENDER_EXTERNAL_HOSTNAME`; `/up` is
excluded. Marketing site sends a report-only CSP. Waitlist and checkout
throttling were left for Eph.

**2026-08-21 — waitlist limiter fails closed; checkout throttle path.**

`site/api/waitlist.js` `underRateLimit` no longer fails open. If Redis is
configured and the limiter throws, the handler 429s and does not mail. Memory
limiter is still used when Redis is not configured. Run
`node test/waitlist.test.mjs` from `site/`. Checkout throttle
`fuime/checkout/ip` still 20/5min on `POST /b/:slug/pay`; matcher now includes
Rails' optional format suffix. Did not touch CORS/CSP/hosts/sudo-mode.

**2026-08-20 — /learn: how to run a business, plus the starter templates.**

The ten starter templates in `Fuime::ServiceCatalog` were only reachable from inside
the signup flow; they are now browsable at `/learn`, extended with `offer_ideas`,
`first_customers` and `watch_out`, alongside seven lessons in `Fuime::Playbook`.
Each "thing you could list" links into the operator's own new-offer form with the
words pre-filled and **the price box empty** — `Fuime::OffersController::PREFILLABLE`
is the allowlist that keeps a price out of that query string.

**Two house rules on this surface, both spec-enforced, both from a direct founder
steer:** the lessons teach general business strategy rather than Fuime mechanics
(six pages about business, one about us, and it says so in its own title), and
**no em dash may appear anywhere a reader can see one** because it reads as
machine-written. `spec/requests/learn_spec.rb` renders every page and checks
`<main>`. Confirmed the guard actually fails before relying on it.

**Fourteen templates now, including four software ones** (`web_apps`,
`discord_bots`, `ai_automation`, `digital_downloads`). They are only honest
because `digital` became sellable the same day. **All four are shaped around a
one-time payment because operators cannot bill monthly**: `Fuime::Offer` has no
recurring concept and MoR checkout is `mode: "payment"`. Two specs fail the day
recurring billing ships, on purpose, so the copy gets rewritten rather than
silently becoming true.

**The gotcha that cost time, and will again:** `/learn/taxes` was being swallowed by
`get "/:event_slug/taxes"` declared earlier in routes.rb, which is a *redirect*, not
an error — so it failed silently and the spec said "did not render". The `/learn`
routes now sit above every venture-scoped route. Any new top-level path in this app
has the same trap waiting for it, twice over (`resources :events, path: "/"` claims
every single-segment path further down).

Full write-up in UPSTREAM_DIVERGENCE.md under "/learn".


**2026-08-20 — signup stopped asking for a date of birth.**

Founder's call: a checkbox instead, like most consumer sites. No user is asked for a
date any more; the only thing that still collects one is Stripe card issuing, which
legally requires it and has its own prompt. Full write-up in UPSTREAM_DIVERGENCE.md
under "Date of birth replaced by an age checkbox".

**The one thing to understand before touching this.** A single "I'm 13+" boolean
cannot run Fuime, so `users.age_attestation` records *which* claim was made —
`minor_13_plus` or `adult_18_plus`. The code asks three age questions (≥13 COPPA,
≥16 operator floor, ≥18 guardian) and a boolean has two states; with one flag,
`minor_or_unknown_age?` is true for everybody, `known_adult?` is true for nobody,
and **no guardianship can ever activate.** Two values fixes that. Since the
production operator floor is already 13, the checkbox satisfies everything that is
currently switched on.

**The security property, which must not be broken by a later "convenience" change:**
the box a user can tick from a page they control can only ever say `minor_13_plus`.
`adult_18_plus` is set in exactly one place — `GuardianshipsController#accept`,
where the box already read "I am 18 or older, and their guardian". `age_attestation`
and `:birthday` are permitted parameters nowhere. A spec asserts the allowlist.

**Where the bodies were.** `User#is_minor?` is a tri-state returning **nil** with no
date, which is falsy — so four places in the application flow silently inverted:
the parent's-email field disappeared for checkbox teens, and contract creation
**deleted** a `cosigner_email` that had just been entered, because `!nil` is true.
If you add an age check anywhere, use `known_adult?` (positively an adult) or
`minor_or_unknown_age?` (fail-closed), never `is_minor?`.

**Accepted trade:** the checkbox does not age. A date made a 15-year-old eligible at
16 by itself; a `minor_13_plus` tick never becomes a 16+ tick. If
`FUIME_MINIMUM_OPERATOR_AGE` is ever raised above 13, every existing checkbox
operator is blocked until they supply a date — `OperatorEligibility#age_blocker`
says so in words rather than guessing.

Privacy policy, terms and FAQ were all updated — they claimed we collect a date of
birth, and L8 is specifically about not letting copy describe a product that does
not exist.


**2026-08-20 — a full-platform security review, and its thirteen fixes.**

Whole app, not the branch diff. The money paths held up: idempotency, price tampering,
IDOR, payout segregation of duties and webhook signature verification are all correct,
and no path pays out more than is owed. What did not hold up was **who may read a
teenager's business** and **how much rests on a self-asserted date of birth**. Change log
in UPSTREAM_DIVERGENCE.md under "Security review remediation"; reasoning is in a comment
at each fix.

The four that mattered: `is_public` meant both "my storefront is public" and "my books are
public", so ticking a storefront box published every sale, the balance and the minors'
names — now split by `events.publishes_ledger` (default false); `birthday` was editable
from the settings form, which turned off guardianship enforcement, the 16+ floor and the
payout guardian gate in one PATCH — now write-once; a teen with a second email address
could accept their own guardianship and approve their own payouts — now surfaced as
signals on the admin batch review, not blocked, because shared IPs are what real families
look like; and `config/master.key` is committed, so `secret_key_base` is public — the boot
guard now refuses to start if `SECRET_KEY_BASE` is unset or equal to it.

**Two things need a human, not a commit:**

- **Rotate `secret_key_base`** and confirm `SECRET_KEY_BASE` is set in the deploy env.
  The boot guard will now refuse to start if it is wrong, so *deploy this branch to
  staging before production* — a missing variable becomes a failed boot, not a warning.
- **`FEATURE_MERCHANT_OF_RECORD` now makes two more things fatal at boot**: a missing
  `FUIME_STRIPE_WEBHOOK_SECRET` (under MoR that is money in Fuime's balance with no
  record of who it is owed to) and local Active Storage. Both are correct and both will
  stop a deploy that would previously have started.

**`blazer` was left on 3.3.0 on purpose.** Its stored-XSS advisory is real, but the
upgrade forces `safely_block` 1.0, and `safely` wraps code inside
`canonical_transaction.rb` — the ledger. Taking it turned five `user_session_spec`
examples red, i.e. it changes exception-swallowing behaviour somewhere. Blazer is
auditor-only; that upgrade belongs on its own branch with its own verification.
`json` 2.21.2 (the one on the untrusted-webhook path) is taken and pulls in nothing.

Suite: `3412 → 3439 examples`, same 5 pre-existing failures (four `receipt_bin_mailbox`
needing `wkhtmltopdf`, one stale invoice-copy expectation). Brakeman 0. Run specs with
`docker compose exec -T web bundle exec rspec` — the host Ruby is 4.0.6 against a Gemfile
pinned to 3.4.9, so `bundle` does not work outside the container.


**2026-08-20 — Fuime is LIVE. Real Stripe, real money, merchant-of-record on.**

`app.fuime.com` runs `c97827653` with `STRIPE_MODE=live`, live keys on Fuime's own account
(`acct_1TznaN2Uz4P3wrXO`, `charges_enabled`), `FEATURE_MERCHANT_OF_RECORD=true`, storage on
Cloudflare R2, and a live webhook endpoint whose secret went straight from Stripe's API into
Render. Founders Weekend is Friday 2026-08-21, ~50 teens, ages 13+.

**⚠️ The Render Blueprint is NOT syncing.** `STRIPE_MODE` and `ACTIVE_STORAGE_SERVICE` were
declared in `render.yaml` with literal values and were **unset on both services**. Every
`render.yaml` env change is therefore documentation only — the live values were set through the
Render API (the CLI has no env-var command; the session token in `~/.render/cli.yaml` works
against `api.render.com`). **Fix the Blueprint link before trusting that file again.**

**Storage was silently ephemeral until 2026-08-19.** `ACTIVE_STORAGE_SERVICE` unset meant uploads
went to the container filesystem and were destroyed every deploy. Now R2 (`S3__ENDPOINT` +
`region: auto`; the bucket must NOT appear in the endpoint, `force_path_style` appends it).

**The legal position, honestly.** There is no counsel memo. `FUIME_MOR_COUNSEL_MEMO` cites
`docs/fuime/archive/MOR_RISK_ACCEPTANCE.md`, which records the structure, ranks §7 Q1/Q2/Q4, and states
that no attorney has reviewed any of it. **Q2 — the independent-contractor characterisation — is
the sharp one and gets sharper at a 13-year floor**, because FLSA child-labor rules are far
stricter under 14 than at 16. One paid hour with a payments attorney on Q2 is worth more than any
further code. Do not add anything that sets rates, assigns customers, or ranks operators.

**Shipped so the model is at least true and disclosed:** buyer-facing seller-of-record copy on
the storefront and payment page, terms §8 (Fuime LLC sells, Fuime refunds, Fuime answers the
chargeback, 14-day window confirmed by the founder), a plain-language operator panel, and a
recorded acknowledgement gated on publishing — **enforced on both HTTP paths**, because
`Fuime::Offer.for_amount!` publishes directly and the API bypassed the controller gate.

**Also fixed: terms §7 still told customers "no real payments are processed"** while live money
moved. That is L8 pointed at buyers. A spec greps for the sentence now.

**⚠️ The boot-time safety rails print NOTHING in production.** Ruled out all three documented
causes: `FUIME_SKIP_SAFETY_CHECK` unset, env is production, `SECRET_KEY_BASE_DUMMY` is inline on
the Docker `RUN` and does not leak. Warning-level logs *do* reach Render (deprecations and Puma
warnings appear), so `Rails.logger.warn` works and the block genuinely is not reporting.
**Treat its silence as "not protecting you", never as a pass.** Unexplained — next session's best
first task.

**Still not done: nobody has driven signup → paid sale in a browser.** Everything is asserted at
the request and model layer.

**Rotate the secrets pasted into the 2026-08-19 session:** the `sk_live_…` Stripe key, the R2
secret access key, and the `cfat_…` Cloudflare token (that one is R2-scoped and cannot read DNS).

**One DNS trap, already fixed but it will recur:** `*.fuime.com` is a wildcard pointing at
Vercel. When the explicit `app` record went missing on 2026-08-19, `app.fuime.com` fell through to
the wildcard and returned Vercel's `DEPLOYMENT_NOT_FOUND` — a total outage that looked like an app
failure. Either scope that wildcard or enumerate the subdomains.

**Recommended before payouts open (week of Aug 24):** make the guardian the **payee**, not merely
the approver. It is the one idea worth taking from the Founders School precedent and the cheapest
reduction of both Q2 and L2 voidability.


**2026-08-19 (later) — CI green: the 16 pre-existing RSpec failures.**
The hardening PR re-sharded the suite so every shard carried a failure
that already existed on `main`. Specs were stale against current Fuime
rules (Free + School plans, livemode from StripeService, guardian name
not email). WebAuthn needed the same `TEST_URL_HOST` fallback as
`config/environments/test.rb` so FakeClient works without secrets.
Do not re-inject GitHub secrets. Affected examples: 135, 0 failures locally.

**2026-08-19 — Defensive hardening (production logs, Twilio webhook, CI).**
Three fixes on `cursor/defensive-hardening-796c`. Production log default is `info`
(`RAILS_LOG_LEVEL` still overrides). Twilio webhooks 403 without a valid
`X-Twilio-Signature` / `TWILIO__AUTH_TOKEN`; media download allowlists Twilio
hosts and will not follow a redirect off that list. CI RSpec no longer injects
`${{ secrets }}` and no longer `eval`s a constructed command. Focused specs:
`spec/requests/twilio_webhook_spec.rb`, `spec/jobs/twilio/process_webhook_job_spec.rb`.
**2026-08-18 — The branch is on GitHub as PR #70. Nothing of Friday's work was deployed.**

The state that mattered most and was not visible from any doc: **five unpushed commits and 28
uncommitted files** sat on this laptop while `fuime-web` auto-deploys from `main`. Among them was
the one-line `Event#accepts_payments?` fix — so **app.fuime.com could not let a single
merchant-of-record venture sell**, and no amount of live-mode configuration would have changed
that. Now committed (`b435ba4e2`, `c25351286`), pushed, and open as **PR #70**. Not merged: a
merge auto-deploys, and that is a decision to take deliberately.

**First full-repository suite run in this repo's history: 3357 examples, 8 failures, 17 pending.**
All 8 are the documented baseline in `known-failures.md` (Apple-Silicon `wkhtmltopdf` ×4, the
`School` plan-lineup contradiction ×2, `stripe_connected_account` livemode, guardianships index).
The branch adds ~460 examples and introduces **zero** new failures. Previous sessions reported
1267/1327 green across *subsets*; this is the whole thing.

**`business_category` was a dead end, not the trap the last handoff called it.** The last entry
noted a blank category blocks selling. Checking how anyone recovers found the real defect: nobody
can. The column was required by nothing (`allow_blank: true` both sides, absent from
`required_submission_fields`, derived only from `service_type`) **and writable nowhere** — outside
`activate_event!` it appears in no form, no strong-params list, no admin screen. A founder who did
everything right reached "Choose what this venture sells" with nowhere to choose it. Both halves
fixed; see UPSTREAM_DIVERGENCE 2026-08-18.

**Scope decided by the founder today:** payouts ship the week of Aug 24, not Friday — the 7-day
hold plus 10% reserve means nobody is payable before ~Aug 28 anyway, and `mark_paid!` is already a
human assertion, so the open originator decision (§4.3) is **not** on the launch critical path.
Identity/KYC moves to payout-request time, which is also when the W-9/1099-NEC obligation attaches.

**Operator age floor for Friday is 13** (`FUIME_MINIMUM_OPERATOR_AGE=13`, set in
`.env.development`; **still to set on Render**). A 7–12 tier was asked for and is not a config
change: under MoR Stripe's 13-floor no longer binds (the operator holds no Stripe account — that
obstacle is genuinely gone), but COPPA and child-labor both remain, and both point at the same
structure — **parent as the operator and vendor, child as a named participant holding no account
and signing nothing**. That is LEGAL_RESEARCH's "parent is the merchant", P3 item 7. An
auto-linked parent email is **not** verifiable parental consent (16 CFR 312.5(b)), and a public
storefront naming a child is exactly the disclosure case email-plus cannot cover.

**Three things stand between this branch and real money, and none of them are code:**
(1) Stripe live account approved, in Fuime LLC's name, with the MoR structure described
accurately — under-describing it to get approved is worse than a rejection, because it gets
revoked mid-event. (2) `FUIME_MOR_COUNSEL_MEMO`, unchanged and still the top item.
(3) **Register the live webhook endpoint** and put *its* signing secret in
`FUIME_STRIPE_WEBHOOK_SECRET` — live endpoints have their own, nothing in code checks it, and
without it every sale succeeds on the card and is invisible in the ledger.

**Still true and still worth saying: nobody has driven this in a browser end to end.** Everything
is asserted at the request and model layer. A click-through on app.fuime.com from signup to a
completed payment has not happened.


**2026-08-16 (late) — Cohorts: one person vouches for a group, and the roster board.**

Founders Weekend needed ~50 teens through signup → first sale in one sitting, past three human
gates (approve, activate, vet). **150 clicks during a live event is not a control** — it is a
queue somebody clears without reading, which produces a signed record of a judgement nobody made.

`Fuime::Cohort` moves that decision rather than removing it: one person decides once, in advance,
and `rationale` is NOT NULL because they must write down why they can. That sentence is copied
verbatim into every vetting note, next to their name. The note states what happened and nothing
else — a spec asserts it never says "looks legitimate" or "low risk".

**A code cannot exempt anybody from anything.** An admitted 14-year-old is vetting-approved and
still cannot sell; an admitted crafts venture likewise; an admitted founder with no parent is
still refused at payout. All three asserted, because that is where this feature would go wrong.
`expires_at` and `max_members` are required (a code with neither is a permanent bypass for whoever
pastes it into a Discord), and the cap is enforced **under a row lock** — fifty people submitting
at once is the ordinary case here.

**Founders type the code on the review page**, not via URL: the sign-in round trip loses a query
param, which would drop somebody into the ordinary queue with nothing explaining why their friend
got in. A bad code never blocks submitting.

**`/admin/cohorts/:id` is the roster board — the screen to watch on the day.** It answers "who is
stuck and on what?" for everybody at once, which neither existing queue does.
`Fuime::FounderProgress` names ONE next action rather than a state, and reports rather than
decides — every answer reads from `accepts_payments?` / `selling_blockers` / `has_active_guardian?`
so it can never tell a teenager they can sell when the real gate disagrees. Parents are counted
apart from the funnel on purpose: under MoR a missing guardian blocks being paid, not selling.

**Set up Friday's cohort at `/admin/cohorts`.** Exercised end to end in the dev app: an application
carrying `FW2026` came out as an activated, vetted venture, `accepts_payments? == true`, roster
reading "Publish something to sell".

⚠️ **An application that skipped the business-type step produces a venture with a blank
`business_category`, which fails eligibility closed and blocks selling before any other check.** A
cohort admits them happily and they still cannot sell. The roster's next-action column is what
surfaces it.

**Verification:** 1327 examples green. Full repo suite still not run.


**2026-08-16 (evening) — Merchant-of-record could not sell at all. It can now, and a
teenager's own software can sell for them.**

Driven by Founders Weekend: ~50 teens onboarding Friday 2026-08-21, signup → application →
first sale in one sitting, with real revenue (~$1k each over three days).

**The bug worth knowing about even if you read nothing else.** `Event#accepts_payments?` opened
with `return false unless payment_account&.ready_for_payments?`. Under MoR there IS no per-venture
merchant account — that is the whole model — and PR #68 correctly hid the screen to open one. So
every MoR venture was permanently unable to publish an offer, take a checkout, or appear in the
directory, while `PaymentLinkService#create_mor_checkout_session` underneath would have worked
fine. **Verified against Stripe test mode**: zero selling blockers, a real Checkout Session from
the service, `false` from the method. One line, total effect, invisible from either side alone.

**The guardian moved rather than went away.** A minor can now sell with no parent attached —
under MoR they hold no account and sign nothing, so there is no obligation for an adult to stand
behind yet. Removed from `OperatorEligibility`, `activate_event!` and
`User#permitted_to_operate_business?`; added to `PayableAssessment#compute_structural_skip_reason`
(batch path) and `EventPolicy#request_payout?` (request path). **All MoR-only — Connect is
untouched.**

`#request_payout?` is the one that is not obvious and is not redundant. Without it a parentless
teen files a request, `#decide_payout?` needs a guardian so nobody but an admin can action it, and
`one_pending_request_per_venture` then blocks them forever. One click, permanently wedged.
`spec/models/fuime/selling_without_a_guardian_spec.rb` asserts the whole property end to end —
it exists because the change spans five objects and no single object's spec can see it.

**The cost, on the record:** no adult obligor behind a chargeback during the selling window
(MOR_MIGRATION_PLAN §7 Q3, still open). Bounded by hold + reserve and by money being unable to
leave before a guardian arrives.

**`FUIME_MINIMUM_OPERATOR_AGE`** — the 16 floor is now a dial, default 16, **hard-clamped at 13**
(COPPA/L6; a lower value clamps up rather than being honoured, an unparseable one falls back to
16). Set it to `13` or `14` for a cohort with younger founders. It only binds under MoR.

**New: `/api/fuime/v1`** — `Fuime::ApiKey` (`fuime_sk_…`, Lockbox + blind index, plaintext shown
exactly once), `GET /me`, and `payment_links` index/create/destroy. Operators mint keys at
`/:event_slug/developer`. A pay link is an **unlisted published `Fuime::Offer`** — `published`
now means payable, `listed` means in the shop window. **No route carries an event id**, so a
leaked key cannot express a request against another business. **Exercised end to end**: POST →
hosted payment page at the right price → real `cs_test_…` Checkout Session.

**A Stripe webhook has now run, and it needed no `stripe login`.** A real test-mode PaymentIntent
was confirmed with `pm_card_visa`, the `payment_intent.succeeded` event was pulled from **Stripe's
own Events API**, and that payload — correctly signed — reached the ledger through the real HTTP
endpoint: **+$45.00, −$2.25 fee, one row after replay.** It is now a fixture
(`spec/fixtures/fuime/payment_intent_succeeded.json`) driven by
`spec/requests/fuime_stripe_webhook_endpoint_spec.rb`, which also proves a forged signature, a
tampered body, a wrong secret and a stale timestamp are all refused — and that a missing secret
returns 503 rather than accepting anything.

⚠️ **`FUIME_STRIPE_WEBHOOK_SECRET` is empty in `.env.development`**, so locally this endpoint takes
the deliberate unsigned path for `stripe listen`. Any local "the webhook works" result proves
nothing about production until you set it. This briefly looked like a signature bypass; it is not.

**Before Friday, three things that are not code.** (1) `FUIME_MOR_COUNSEL_MEMO` must be set or the
app refuses to boot with MoR on — deliberate, untouched, and yours to answer. (2) `STRIPE_MODE`
is `test` on both Render services and there are no live credentials anywhere; live is a
credentials + env change, not a deploy of this branch. (3) **Register the webhook endpoint in
Stripe** — `payment_intent.succeeded`, `charge.refunded`, `charge.dispute.created` pointed at
`https://app.fuime.com/fuime/webhooks/stripe`. Nothing in code checks that this is done, and
without it every sale is invisible in the ledger.

**Still unexercised: the Connect webhook endpoint** and `Fuime::ConnectPaymentRecorder` behind it.
Not the MoR money-in path, so not on Friday's critical path — but "no webhook has ever run" is now
false only for the platform endpoint.

**Verification:** 1267 examples green across `spec/models/fuime`, `spec/services/fuime`,
`spec/controllers/fuime`, `spec/requests`, `spec/policies`, `spec/views/fuime`, `spec/helpers` and
the guardianship/vetting/school specs. **The full repository suite has not been run.**


**2026-08-16 (later) — Plaid Link works, and it is the first integration this repo has
actually run against its provider.**

`Fuime::PayoutMethod` shipped this morning as a model with no way to create a row. It now has
one: `Fuime::PlaidLinkService`, an operator page at **`/:event_slug/payout-method`**, and a
"Payout account" nav item that appears under merchant-of-record exactly where "Payments"
disappears. Sandbox Plaid keys are in `.env.development`.

**🔑 It was exercised end to end against Plaid's real sandbox** — link token, public token
exchange, `/accounts/get`, `/identity/get`, persistence, encryption-at-rest, and the
replace-the-old-destination path, through the service itself rather than raw HTTP. Every prior
handoff has had to say "nothing has run against the provider". This one does not. Two guards
fired on real data rather than a stub: an account id from a **different Plaid Item** was refused
(sandbox mints fresh ids per Item, so that case happened by accident), and an Item with both
checking and savings and no account named was **refused rather than guessed at**.

**⚠️ The trap that cost the most time, and it invalidates spec runs silently.**
`docker-compose.yml` gives the `web` service `env_file: .env.development`, and specs run through
that service — so **everything in `.env.development` is in the test container whatever
`RAILS_ENV` says.** Adding `FEATURE_MERCHANT_OF_RECORD=true` there (the obvious way to see the
new page in a browser) ran the entire suite in the umbrella model, as a *green* run that tested a
different application, with the `:merchant_of_record` tag silently reduced to a no-op.

`spec/support/structural_flags.rb` now clears every structural flag per example unless the
owning tag is present. **It has to be `before(:each)`, not `before(:suite)`** — dotenv 3.1.7
loads `dotenv/autorestore`, which snapshots ENV once and restores it after *every example*, so a
suite-level deletion holds for exactly one example and is then undone. That presents as one
inexplicable failure in a file that passes under `-e`. Anything wanting ENV to hold across this
suite must re-assert it per example.

**Two design points worth carrying.** (1) **Plaid verifies; it never moves money** — unchanged
from §4.3. This buys a verified destination, not a payment, and `mark_paid!` is still a human
assertion until an originator is chosen. (2) **`/auth/get` is never called and must not be.**
The `auth` product is requested at Link time only so the Item is *capable* of being handed to an
originator later; a spec stubs `auth_get` to raise so a future refactor that reaches for the
digits fails the suite. `provider_reference` holds the Plaid `item_id`; the access token lives in
a Lockbox `_ciphertext` column and a spec reads the raw column to prove the plaintext is not there.

**Also worth knowing: the plaid gem keeps nested request attributes as bare Hashes.**
`LinkTokenCreateRequest.new(user: {…})` serializes fine but `request.user.client_user_id` raises,
so a misspelled filter key would sail through to Plaid ignored — and the first sign would be an
operator connecting a credit card the UI meant to hide. Use the typed classes. And
`/item/create_public_token` is discontinued (API 2020-09-14), so to drive the flow headlessly use
a sandbox **custom user** (`override_username: "user_custom"`, config JSON as `override_password`).

**Two specs were already red on this branch and nobody knew.** `fuime_full_business_flow_spec`
and `fuime_payout_batches_admin_spec` both generate a payout run for a venture with no payout
destination, which `20fee1cd5` had just taught `PayableAssessment` to skip. That commit verified
"505 examples across the touched suites" — and these two exercise the same gate from further
away. **A change to a gate has a blast radius wider than the files it edits; run the full suite
for those even when the targeted specs are green.** Both now set up a verified destination, which
is what a real MoR venture has; the gate was not weakened.

**A schema.rb false alarm, so nobody re-debugs it.** Regenerating `db/schema.rb` on this
machine's Postgres rewrites seven existing check constraints from
`ARRAY['a'::character varying]::text[]` to `ARRAY['a'::character varying::text]` — semantically
identical, purely how `pg_get_constraintdef` renders across server versions. It is not a missing
migration. It was reverted out of this diff so the schema change stays exactly the two new
columns; expect it to reappear and revert it again rather than committing it.

**⚠️ A second session was editing this checkout at the same time** — API keys
(`Fuime::ApiKey`, `/:event_slug/developer`), offer listings, and the guardian gate moving from
`Fuime::OperatorEligibility` into `Fuime::PayableAssessment`, with migrations `20260817000000`
and `20260817000100` landing after this one. That is the house failure mode CLAUDE.md warns
about, and it has two consequences here: the full-suite number below measured the **combined**
working tree rather than the Plaid work alone, and `db/schema.rb` was regenerated at
`20260816230000`, so it does not yet describe those two later migrations. Re-run `db:migrate`
and check the schema version before committing either half.

**Still not done and still the biggest gap: no Stripe webhook has ever run.** Plaid does not
change that. `stripe login` against the Fuime account first — the CLI is on `acct_1Tmdhs…` while
the app key is `acct_1Tzna…`.

**Next:** an originator for §4.3 (Slash / Mercury / Stripe) is what turns a verified destination
into a payment, and it is still an open decision. Engineering is still not the critical path —
`FUIME_MOR_COUNSEL_MEMO` is.


**2026-08-16 — PR #68 merged and deployed; payout methods started; MoR has one gate left.**

**Read `docs/fuime/archive/PLATFORM_REVIEW.md` first** — it is the honest audit of what Fuime is and
is not, written today, and it names the one gap that can lose money (disputes and clawback,
§8.5 phase 7 — still unbuilt).

**What landed on main (`5d763097c`, PR #68):** MoR phase 6 payout runs · the business-type
onboarding step · `Fuime::Offer` and the storefront that stops being a tip jar ·
`/pay/business/thing` payment links · the substrate decision (stay on Stripe, `WHOP_EVALUATION.md`
§11) · a ledger memo-injection fix. **`fuime-web` autoDeploys from main**, so this is live at
app.fuime.com. Both Stripe webhook secrets are set.

**Uncommitted-to-main work sits on `fuime/vetting-from-application`** — four commits: vetting
reads the application, LLC recorded, `Fuime::PayoutMethod`, and the batch/nav wiring. Not yet a
PR.

**🔑 The single most important state change: Fuime LLC exists.** That clears one of the two
merchant-of-record gates. The other is unchanged and is now the ONLY thing between here and
flipping `FEATURE_MERCHANT_OF_RECORD`: `FUIME_MOR_COUNSEL_MEMO` must cite a memo answering
§7 Q1, Q2 and Q4. Adding code does not move it. That counsel conversation is the highest-leverage
item on the list.

**Next task, already shaped:** the Plaid Link flow and the operator page for
`Fuime::PayoutMethod`. The model, its no-credentials-stored guarantees, the batch gate and the
nav swap are done and tested; what is missing is `Fuime::PlaidLinkService` (create link token →
exchange public token → write `provider_reference` → `mark_verified!`) plus the page. **It needs
`PLAID_CLIENT_ID` and `PLAID_SECRET` in the environment** — sandbox is fine, and without them the
integration cannot be run even once, which this session twice showed is not good enough.

**Two traps this session paid for, both worth carrying:**

1. **`bin/lint` is not safe without a full suite after it.** `rubocop -a` took the suite from 8
   failures to 26: `Rails/HttpPositionalArguments` saw a spec's local `post(...)` ledger helper,
   assumed it was an HTTP request, and rewrote every call into a request spec that tested
   nothing — while satisfying the linter. Rename such helpers (`post_line`) rather than trusting
   the autocorrect.
2. **AASM is not whiny by default.** A transition whose save fails validation reverts the state
   and returns `false` rather than raising. Check the return value or you will tell a user
   something happened that did not.

**Verification at handoff: 3189 examples, 8 failures** on main — the standing eight in
`known-failures.md`. CI's RSpec shards are red on main for the same reason and were before this
work; all twelve non-RSpec checks pass.

**Still never done, and now the biggest gap: no webhook has ever run against Stripe.** The
secrets are set, so a test-mode payment landing on a ledger is finally testable and is the one
thing that proves the money path. `stripe login` against the Fuime account first — the CLI is on
`acct_1Tmdhs…` ("Hack Club Shop testing") while the app key is `acct_1Tzna…`.


**2026-08-15 — Phase 7a: the business-type step, and the venture-born-blocked bug it fixes.**

New `business_type` step between the intro screen and `project_info`, plus
`Fuime::ServiceCatalog` — ten services, each with a checklist, and Whop's three-card fork with
its third card changed from "clone a proven business" to "start from a template".

**The bug is older than the UI and worth knowing about: nothing ever set
`Event#business_category` from an application.** `activate_event!` did not carry it, so every
venture the funnel produced started blank — and `OperatorEligibility::ELIGIBLE_CATEGORIES` is
`%w[services]`, which a blank does not satisfy. Ventures were created already unable to sell
and the vetting queue was where anybody found out.

**Two constraints in the catalog are asserted, not commented, because both are under constant
pressure to "just be helpful".** No template may suggest a price (§8.3 D2 — a suggested rate is
a set rate with a softer verb) and the checklists must positively say the rate is the
operator's. And babysitting, childcare and coaching children are deliberately absent: under MoR
Fuime is the legal seller, and for childcare the foreseeable failure is injury to a child. That
is a launch-scope judgement for the §7 Q1 counsel conversation, not a permanent rule.

**Two bugs found on the way.** `Event::ApplicationsController#update` raised
`DoubleRenderError` on any non-autosave update with no `return_to` — `redirect_back_or_to` does
not end the action and it fell through to `head :no_content`. And validating `service_type`
inclusion on every save would have bricked every existing application the day a catalog key was
retired; it is now `if: :service_type_changed?`.

**Whop as the whole substrate is open, not chosen** — see MOR_MIGRATION_PLAN §9. Better rails,
same L5 vocabulary. Blocking unknown is Q9 (guardian as verified principal), which should be
asked in the same conversation already owed to Stripe.


**2026-08-15 — Phase 6: the weekly payout run exists, and it deliberately cannot send money.**

`Fuime::PayoutBatchService` generates a run every Wednesday for a Friday payout, an admin reads
every line at **/admin/payout_batches**, and `mark_paid!` is the only thing that debits an
operator's ledger. Approving posts nothing — the page's copy says so and a spec asserts it.

**The thing to hold onto: a run's terminal step is a human assertion, not a transfer.** The
originator is still an open decision (MOR_MIGRATION_PLAN §4.3 — Mercury's ToS on programmatic
ACH to hundreds of third parties, Slash as the API-native alternative, Plaid behind either).
When it lands it becomes a `LegalEntity::PayoutMethod::BankAccount` behind the same transition
and nothing in phase 6 changes.

**Four new env dials, all defaulted and all frozen onto each batch row at generation:**
`FUIME_PAYOUT_HOLD_DAYS` 7 · `FUIME_PAYOUT_RESERVE_BASIS_POINTS` 1000 ·
`FUIME_PAYOUT_RESERVE_WINDOW_DAYS` 90 · `FUIME_PAYOUT_MAXIMUM_CENTS` 250000 ·
`FUIME_PAYOUT_MINIMUM_CENTS` 1000. Frozen rather than read live because a run that floats with
the configuration is a run nobody can explain to an operator afterwards. **The numbers are the
founder's call** — they answer §8.4 item 1 defensibly, not finally. A steady $100/week operator
ends up with a standing $130 reserve (~1.3 weeks of earnings) and is then paid in full weekly.

**Two traps worth carrying forward.** `Fuime::VentureLedger#post!` writes a PENDING line that
something must later promote, and `ConnectSettlementSweep` only promotes payment- and
refund-shaped keys — so any new Fuime money path that has no Stripe settlement event must use
`post_settled!` or its debit sits in `committed_cents` forever. And `PayoutRequest#reject`
cannot leave `approved` by design (on the Connect paths approval IS the money moving), so
cancelling a batch line needed a separate `cancel_from_run` event guarded on `scheduled?`.

**Verification: 3091 examples, 8 failures — the eight pre-existing ones and nothing else.** One
seed; see `known-failures.md` for why that is recorded as weaker evidence than the phase-3 run.


**2026-08-14 — Phase 3: vetting is live in every model, and the launch scope is a gate.**
Read `docs/fuime/archive/MOR_MIGRATION_PLAN.md` **§8** first — it is new, it supersedes §5's
sequencing, and it records what the revised brief settles versus what it only assumes.

**The single most important thing in this handoff: `Event#accepts_payments?` now returns
false for any venture nobody has approved.** The column defaults to `unvetted`, so *every
existing venture is blocked from selling until an admin approves it* at **/admin/operator_vetting**.
That is intended — manual approval is the control the whole model rests on — but it means a
production deploy needs someone to work that queue before anyone can sell. The nav item shows
the outstanding count. There is no bulk-approve and deliberately so; if you want one for
existing ventures, write it as a one-off task with a recorded reason, not as a migration.

The spec factory defaults ventures to **approved** (`:unvetted` / `:rejected` / `:suspended`
traits exist), for the same reason users default to adults — otherwise every storefront,
checkout and payout spec silently becomes a test of this gate.

**Two flags now, and they are near-opposites.** `FEATURE_SPONSOR_BANKING` = "Fuime holds YOUR
money" (needs a named partner bank to boot). `FEATURE_MERCHANT_OF_RECORD` = "the money is
Fuime's own and we owe you a payable" (needs `FUIME_MOR_COUNSEL_MEMO` to boot). Neither implies
the other. Both default off, and with MoR off the app still runs the **guardian-owned Stripe
Connect model exactly as before** — the pivot is additive, not a replacement.

**What binds when.** Vetting binds always. Services-only, the 16+ operator floor and
per-operator guardianship bind *only* under MoR, because they bound liability Fuime carries as
seller of record — under Connect that risk sits with the family, and enforcing them anyway
would block school ventures that `Event#institutionally_sponsored?` already covers. Tag a spec
`:merchant_of_record` to exercise that half (sibling of `:sponsor_banking`).

**Never render `Event#selling_blockers` on a public page.** Those strings name operators and
state their ages. `app/views/fuime/_selling_blockers.html.erb` is the authenticated-only
partial; `spec/controllers/fuime/storefront_blocker_privacy_spec.rb` asserts none of them
appear verbatim on the storefront, so the guarantee survives rewording.

**Two bugs the new specs caught, both invisible to a status-code test:** the admin queue's
`group(...).count` raised `PG::GroupingError` because `Event`'s `default_scope` orders by id
(`unscope(:order)`), and the three decision buttons were `form.submit`, whose label *is* its
value — they posted `status=Approve`. Use `form.button` when several buttons share a param.

**The Stripe pass is half done, and the second half has a specific blocker.** Test keys *are*
present — they resolve through `Credentials.fetch(:STRIPE, mode, :SECRET_KEY)`, i.e.
`STRIPE__TEST__SECRET_KEY`, **not** the flat `STRIPE_SECRET_KEY` you might grep for. Money-in
is verified against real Stripe: the direct-charge shape is accepted and
`application_fee_amount` stores correctly. Webhooks, onboarding, embedded components and
ledger posting are all still untested — see `EMBEDDED_CONNECT.md` §7 for exactly what was and
was not run.

**Before continuing: `stripe login` against the Fuime account.** The CLI is authenticated to
`acct_1TmdhsGRzfgn1FN5` ("Hack Club Shop testing") while the app key is
`acct_1TznaN2Uz4P3wrXO`. `stripe listen` would forward events from an account this app knows
nothing about, and every handler would no-op while looking like it ran. Also
`FUIME_STRIPE_WEBHOOK_SECRET` is empty, and `StripeService.construct_webhook_event` skips
signature verification entirely when it is blank.

**Verification: 2969 examples, 8 failures — the 8 pre-existing ones and nothing else.** Three
full-suite runs at different seeds, because adding ~75 examples reshuffles RSpec's random order
and a single run cannot tell a regression from an order-dependent spec. Run A surfaced
`spec/initializers/flipper_groups_spec.rb:25`, which passes in isolation and passed at another
seed — order-dependent Flipper state, not the diff. Run B surfaced two real failures in a spec
written after A, both fixed. All three runs and the attribution are in `known-failures.md`.

---

**2026-08-13 — The merchant-of-record pivot starts; custody is now a flag.** Read
`docs/fuime/archive/MOR_MIGRATION_PLAN.md` first — it is the plan of record for this work and its §0
explains why the brief that started it was aimed at a codebase that no longer exists. Phases 1
and 2 are done on `fuime/mor-pivot-phase1`; phases 3–7 are blocked on the four questions in
its §7, two of which are for counsel and one for Stripe.

**⏪ There is a restore point.** The complete working tree from immediately before the pivot,
including the 20 uncommitted Connect files, is in the tag **`pre-mor-pivot`** (`859fc5018`).
`git checkout -b rescue pre-mor-pivot` recovers all of it. Do not delete that tag until the
pivot merges — MOR_MIGRATION_PLAN §0.2 explains why the Connect work may need to come back.

What landed: `Fuime::Features` (`app/lib/fuime/features.rb`) with `FEATURE_SPONSOR_BANKING`,
default off, ENV-only and deliberately **not** Flipper — a Flipper flag is a checkbox any
admin can tick, and the failure mode here is unlicensed money transmission rather than a bad
rollout. `Fuime::DisabledModules` went from one hardcoded list to three, so the custody
modules (ACH, checks, wires, disbursements, Emburse) come back by configuration rather than
by editing a concern. Plus `Fuime::PayablesLedger`, which reframes `Event#balance_*` as "what
Fuime owes you, paid Friday" without touching the ledger engine.

**Two gotchas that will bite the next session.**

- **Fronting is off, and it breaks any spec that funds an event with `fronted: true`.**
  `Event#can_front_balance?` returns false while custody is off, *and* the column now defaults
  to false — so a spec needs BOTH the `:sponsor_banking` tag and an explicit
  `can_front_balance: true` to spend fronted money. Three upstream spec files already needed
  this (see `known-failures.md`). If you see `inadequate_balance` where you expected something
  specific, this is why.
- **Cards are now blocked in LIVE mode, not test.** `Fuime::Features.card_issuing_permitted?`
  keeps test-mode Issuing demonstrable and refuses it against live keys — finally implementing
  a promise the 2026-08-02 card note made in a comment and nothing enforced. Blocked at the
  controller *and* at `StripeCard#balance_available`, because blocking controllers alone would
  leave an already-issued card authorising swipes.

**Verification: the first full-suite baseline exists.** 2896 examples, 8 failures, all
pre-existing and attributed in `known-failures.md`. ~14 minutes; local `bundle exec rspec`
still does not work (Ruby 4.0.6 vs the Gemfile's 3.4.9) so it must run in Docker — the exact
command is further down this file.

**Phase 2 is now finished.** Operator-facing pages read `Fuime::PayablesLedger`
("Owed to you", never "Account balance"), and `spec/views/fuime/payables_copy_spec.rb` keeps
them there by reading template source for forbidden nouns and forbidden method calls.

**A live money bug fell out of it, and it is the most important thing in this handoff.**
`FeeEngine::Create` was charging Fuime's `revenue_fee` a SECOND time. Upstream that engine is
how HCB takes its cut, but under Connect the fee is already deducted by Stripe
(`application_fee_amount`) and posted as its own ledger line — so a $100 sale arrived as +$100
/ −$4 / −$3.20 and the hourly job accrued another $4. That is **8% charged for a 4% product**,
and it is exactly why the dashboard and the payouts page disagreed. Fixed by waiving the
accrual on any line carrying a Fuime ledger key. **If a real database ever accrues `Fee` rows,
audit `fee_balance` before launch** — nothing has run against production money, so there is
probably nothing to correct, but nobody has checked.

**Next task:** Phase 3+ are blocked on MOR_MIGRATION_PLAN §7. The one engineering decision now
open is the payout rail — see its **§4.3**, added after the Slash/Mercury/Plaid question. Short
version: MoR decouples money-in from money-out, so Connect is no longer needed for collection,
and a business-banking rail is legitimate *because* the balance is Fuime's own revenue rather
than customer funds. The cost of leaving Connect is 1099-NEC filing, which Connect does and
Slash/Mercury do not.

**2026-08-07 — The waitlist runs on Render only; Upstash is gone.** Storage moved
from Upstash REST to a Render Key Value instance, so the site now speaks the
Redis protocol (`ioredis`, `npm ci --omit=dev` at build) and Rails reads through
the `redis` gem. Key layout unchanged, so nothing had to be migrated. Set
`WAITLIST_REDIS_URL` explicitly on both services — **there is no fallback to
`REDIS_URL` on purpose**: falling back would let a forgotten variable look like
an empty waitlist rather than a missing one. Locally, put it on its own database
(`redis://localhost:6379/2`); the specs use DB 15 and flush it.

**Requires a Render dashboard action:** `fuime-redis` must go **free → starter
with journal-snapshot** (`render.yaml` says so, but a blueprint sync has to
apply it). Free Key Value has no persistence — it was also silently dropping
Sidekiq jobs on every restart. Watch the tripwire: `noeviction` means a Rails
cache big enough to fill the instance starts *rejecting* waitlist writes; split
the roster onto its own instance when cache memory becomes non-trivial.

`fuime-web` was already failing before any of this (deploy ~20:06 UTC Aug 6,
before both merges) — **still undiagnosed, needs the Render deploy log.** The
production Docker build reproduces locally through bundle and yarn install, so
it is more likely boot or the `/up` health check than the build. 27 Rails
examples + 35 site tests green; rubocop and erb_lint clean.

**2026-08-06 — The waitlist is readable, and the lost signups are recoverable.**
`/admin/waitlist`, reachable from both the Misc nav dropdown and the admin_tools
card desk: count against the 1,000 goal, 30-day daily bars, source breakdown,
roster, CSV. `Fuime::WaitlistRoster` reads the Upstash keys the marketing site
writes, read-only, and renders a notice rather than raising when unset. It lives
in Rails, not on the site, so access is the console's existing `signed_in_admin`
instead of a shared token to hand out.

`fuime-site` was in fact deployed Resend-only, so the first ~10–15 signups exist
only as mail in `rushil@fuime.com` and Upstash cannot backfill them. Recovery:
put one address per line (optionally `email,source,iso8601`) in a file, then
`rake fuime:waitlist:import[file]` — dry-run with `[file,dry]` first. It needs
`UPSTASH_REDIS_REST_WRITE_TOKEN` (everything else Fuime does with this list is
read-only); set it for the run and remove it after. Idempotent, so re-running is
safe and it never overwrites a real capture. **Still to do by hand:** set
`UPSTASH_REDIS_REST_URL`/`_TOKEN` on `fuime-site` or new signups keep vanishing,
and the same two (read-only) on `fuime-web`. 27 examples green, rubocop and
erb_lint clean; full suite not re-run.

**2026-08-06 (later) — CI had never run, and a school can now be funded.** Two things.

**(1) No test had ever executed in CI on this fork.** `ci.yml` — sharded RSpec,
Rubocop, ERB lint, ESLint, Prettier — was committed and dormant, because GitHub
disables *inherited* workflows on a fork until someone clicks through the Actions
banner. `gh workflow list` showed only CodeQL. That is the root cause of PR #55
shipping `current_user.staff?` to `main` with no such method: nothing ran. Now enabled;
expect the first runs to surface the 8 pre-existing failures in known-failures.md plus
whatever CI-specific asset problems §4.10 predicted. **If CI ever goes quiet again,
check that banner first.**

**(2) `SchoolFunding` closes the awards feature's open question** — money can now get
INTO a school's Stripe balance (`Stripe::Topup` on its own account), which awards then
reattribute. The one thing to know before touching it: **whether a `:payments_only`
(Stripe-liability) connected account may create top-ups through the API is unverified.**
The webhook recorder is built so it does not matter — a top-up made in the Stripe
Dashboard produces the same `topup.succeeded` and the same ledger credit. Verify with a
`stripe_pass` run before telling a school the in-app button works.

**2026-08-06 — A merged PR is not the same as merged work. It happened twice.** PR #52
was opened at `67f9c1597`; two further commits were made on `fuime/paywall-signage`
afterwards and never pushed, so ~1,400 lines of school awards — migration, model,
service, controller, view, three spec files — merged nowhere while `main` looked healthy.
The only symptom was a dirty `db/schema.rb` describing a table with no migration behind
it.

**The second one shipped a red `main`.** PR #55 merged the *callers* of `User#staff?`
(`Fuime::BillingController`, `fuime/billing/show`) while the method's definition, its
three other call sites and both spec files stayed uncommitted in the working tree. So
`/my/billing` raised `NoMethodError` for every user on `main` — found only because a
regression run on an unrelated branch went red. Both halves are recovered in PR #56.

**One PR merging half a feature is not rare here, it is the house failure mode.** Both
came from committing on a branch after its PR was already open, in a checkout shared with
another session.

**Two habits this argues for.** (1) After a PR merges, check
`git log --oneline origin/<branch>..<branch>` before deleting the local branch — GitHub
deletes the remote on merge and a later prune sends unpushed commits to reflog-only.
(2) A dirty `db/schema.rb` is a *symptom*, never a thing to just commit; ask which
migration produces it and confirm that migration is tracked at `HEAD`.

**Also worth knowing:** running two sessions against one checkout and one dev Postgres is
how this happened. An isolated `git worktree` plus `docker compose -p fuime run --rm web`
from inside it reuses the running `fuime-db-1`/`fuime-redis-1` while mounting the
worktree — but `.env.development` is gitignored and `app/assets/builds` is empty in a
fresh worktree, so copy both in first or every view-rendering spec fails misleadingly.

**2026-08-06 — Every Fuime admin was a parentless minor.** The age check is
fail-closed (`minor_or_unknown_age?`: no birthday ⇒ minor) and no staff account
has a birthday, so admins hit the teen branch of every gate written on it — the
family-plan page told its own operators to "ask your parent" and refused to sell
them the plan. `User#staff?` names the exemption that EventPolicy and
GuardianshipEnforcement had each already invented privately; billing, the paywall
banner, the activation gate (applicant only — activating someone else's
application is unchanged) and the Guardian menu link now use it. For seeing what
a user sees, use impersonation, not a preview mode — it already exists at
/admin/users and swaps `current_user` for real. 297 examples green; full suite
not re-run.

**2026-08-05 — The admin console is Fuime's now.** HCB's ops desk (ACH, checks,
wires, Wise, disbursements, payroll, donations, Column/Plaid/Intrafi, G Suite,
Emburse, the hack.af knowledgebase link) is out of the nav and admin_tools —
FUIME-DISABLED comments, routes untouched, capability unchanged since M5. Also
gone: the last live-capable call to identity.hackclub.com in admin_controller.
What the trim exposed: Fuime's own money model has NO ops surface — a failed
family payout, a charges-disabled connected account, a stuck guardianship, a
past_due Pro subscription are all invisible. Spec'd in ADMIN_OPS_QUEUES.md,
deliberately unbuilt: the stripe listen pass still outranks it. Nav spec 5/5,
rubocop clean; full suite not re-run (no logic changed).

**2026-08-06 — Schools can earn, and cash out has a second shape.** The school
programme was half-built: only three of five surfaces got the guardian->school
substitution, and money-in was never wired. A student sub org under a fully onboarded
school took **$0** (`stripe_connected_account` is per-event with no fallback) and was
billed **4%** while its school was 0%. Worse, `decide_payout?` needed a guardian that a
school venture never has, while `request_payout?` let the student ask — so one click
wedged the venture permanently. `Event#payment_account` / `#billing_plan` now resolve up
the tree, gated on `institutionally_sponsored?` so upstream HCB sub-orgs are untouched.

**Three things worth knowing before touching this.** (1) On a shared account Stripe's
balance is the WHOLE programme's — anything reading a balance to decide what one student
may take must cap against `balance_v2_cents`, or student A withdraws student B's
revenue. (2) Stripe pays out only to the account holder's own bank, so it *cannot* send
a student's share to a student's account; `personal_transfer` records the authorisation
and the school pays through its own AP, and the ledger debit waits for `#settle!`, not
approval. (3) `Event#reload` does NOT clear plain ivars — three tree-resolved answers
are memoized, and a plan change on a warm object silently billed on the old plan until
`reload` was taught to clear them.

**Toolchain:** the Docker image was stale against `Gemfile.lock` (faraday bumped in
`df797ba3e`) and rspec would not boot — `command not found: rspec`, then
`Could not find faraday-1.10.6`. `docker compose build web` fixes it; the `gems` volume
in docker-compose.yml is commented out, so gems live in the image and a lock bump means
a rebuild. Baseline caveat now in known-failures.md: a fresh worktree has no
`app/assets/builds`, so copy it in before baselining anything that renders a view.

**Full suite: 2656 examples, 8 failures, 17 pending** — all eight pre-existing and
individually attributed in known-failures.md. **Still nothing has run against Stripe.**

**2026-08-04 (evening) — Cards and guardian verification.** Same branch. Three layers
went in after the payouts work: (1) **account profiles** — `controller` is create-only at
Stripe, so `:payments_only` (default, Stripe-liable) vs `:cards_enabled` (Fuime absorbs
losses, collects SSNs, pays processing) is decided at creation and can never be changed;
a venture cannot be upgraded into cards, it re-onboards. (2) **Cards** —
`Fuime::CardSpendPolicy` enforces "business purchases only" as a Stripe
`allowed_categories` allowlist (allowlist not blocklist: a missed category declines a
purchase, a missed blocklist entry is a compliance violation). Guardian is the
Accountholder, teen the Authorized User, and issuance **cancels any card Stripe returns
without the controls applied**. (3) **Guardian verification** — collect-and-forward: PII
goes straight to Stripe, `guardian_verifications` holds metadata only, and a spec fails
the suite if a PII-capable column is ever added.

**Two things worth knowing before touching this.** `Stripe::StripeObject#to_h` is
SHALLOW — nested values stay StripeObjects with no `dig`, so it fails on the *second*
key. Use `Fuime::StripeHash.deep`. And uploading a file for a connected account needs the
`Stripe-Account` header while updating that account does not; getting either backwards
looks like a permissions bug.

**Nothing has run against Stripe, still.** The blocker is not code: the three questions
in LEGAL_RESEARCH need answers, and question 3 (will underwriting class a teen sole-prop
with a guardian representative as consumer rather than business?) can invalidate the
whole card path. Also unverified: `payouts.schedule.interval=manual`, and Stripe's own
processing fee is still not posted to the ledger.

**2026-08-04 — The ledger sees Connect charges, and money can leave.** Same branch
`fuime/p0-honest-posture`. Two things shipped. (1) **Direct charges now reach the
ledger.** `Fuime::ConnectPaymentRecorder` maps `event.account` → connected account →
venture (Stripe's word, not our metadata), reads the fee from
`application_fee_amount` instead of recomputing it, and — the one real behaviour
difference from the pooled handler — only credits Fuime's fee back on
`application_fee.refunded`, because Stripe does NOT return an application fee on a
plain refund and posting a rebate would print money into a family's ledger that is
still in ours. (2) **Payouts**: teen requests, guardian approves, Stripe sends to the
family's bank. `Fuime::ConnectOnboardingService` now sets
`payouts.schedule.interval=manual`, without which Stripe drains the balance on a
timer and the approval gate is theatre.

**Found and fixed a bug that made the whole payment-setup flow 500:**
`EventPolicy#setup_payments?` and `#payment_setup_status?` sat BELOW `private`, and
Pundit resolves queries with `public_send`. The previous session's specs were saying
so; they had never been run. `spec/policies/event_policy_payouts_spec.rb` now pins
the visibility of all five Fuime predicates.

**Cleared from the last handoff:** `Stripe::AccountSession` **does** exist in stripe
11.7.0 (so do `Payout`, `Balance`, `ApplicationFee`) — no need for the Account Links
fallback. And rspec runs fine; the toolchain gap was only that the Docker daemon was
off. `docker compose up -d db redis`, then `rails db:migrate` with `RAILS_ENV=test`,
then the spec command below.

**Read `docs/fuime/UPSTREAM_DIVERGENCE.md` (2026-08-04 entry) for what is still
missing.** Short version: nothing has touched Stripe even in test mode, so verify
`payouts.schedule.interval=manual` against a real test-mode account first — platform
control of the payout schedule interacts with `losses.payments=stripe` and that
combination is unconfirmed. Also, Stripe's own processing fee is still not posted, so
the ledger overstates each balance by Stripe's cut.

**2026-08-03 (later) — Stripe Connect: the pooled account is gone.** Same branch
`fuime/p0-honest-posture`. Money-in is now a **direct charge on a connected account
the guardian owns**; Fuime takes a platform fee and is out of the flow of funds,
which is what CLAUDE.md L1 requires. Account config is
`losses.payments=stripe` + `requirement_collection=stripe` +
`stripe_dashboard.type=none` — the first choice forces the other two (Stripe
documents `requirement_collection=application` as incompatible with Stripe-liability),
and the side effect is that the guardian's SSN never touches Fuime's database. New
`stripe_connected_accounts` table (one per venture, `event_id` UNIQUE — that index
is the anti-commingling guarantee), `Fuime::ConnectOnboardingService`, a four-surface
guardian flow at `/:event_slug/payments`, a second Connect-scoped webhook endpoint,
and `@stripe/connect-js`. Fixed a live bug on the way: the storefront's public
"Guardian on account" badge was reading `point_of_contact.has_active_guardian?`, and
`point_of_contact` is the *activating admin* — so it published whether a Fuime staff
member has a parent. Also fixed: the platform fee never consulted `event.plan`, so
Founders-plan ventures (0%) were charged 4%.

**Three things to do before trusting any of it.** (1) **Verify
`Stripe::AccountSession` exists in stripe 11.7.0** — the gem is pinned to a late-2024
version and could not be introspected (gems aren't installed), so the embedded flow
rests on an unverified assumption. If it's missing, upgrade the gem or fall back to
Account Links and accept a redirect. (2) Nothing here has been executed against
Stripe at all — no account created, no session minted, no webhook received; the
parameter shapes come from documentation, not from a successful call. (3) Five spec
files are unexecuted; run them in Docker.

**⚠️ Cards — resolved, and the answer is "not in this repo".** Researched properly
(addendum in LEGAL_RESEARCH.md). Age is *not* the blocker: Stripe documents the
Issuing cardholder floor as **13**. Three real blockers instead. (1) A Stripe
Issuing card is a **business-purpose commercial charge card** — "you may not use
your card for personal, family or household purposes", cannot be topped up from a
parent's personal funds, no consumer protections. It buys inventory; it cannot be
a teen's spending money. (2) Issuing needs `losses.payments=application`, which
drags `requirement_collection` (guardian SSNs into Fuime's systems) and
`fees.payer` (Fuime pays all Stripe processing — a pricing change) with it, and
**`controller` is create-only** so every existing family would have to re-onboard.
(3) The BaaS alternative is closed at this stage: Evolve is barred by its Fed order
from onboarding new fintech partners without regulator approval, CFSB and Choice
are both under orders, and Synctera screens at Series C+. Copper — same size, same
stage — lost its cards on 24 hours' notice in 2024. **Keep the Issuing UI hidden;
the funding incompatibility is documented in `Fuime::DisabledModules`.** Near-term
path is refer-out: payouts settle to the family, they spend on a card they already
have, Fuime keeps the ledger and the parent visibility.

**Next:** ledger semantics under direct charges (the gross payment is now a mirror
of the family's Stripe balance, not funds Fuime holds, and `record_platform_fee` is
redundant with `application_fee_amount`), then the plan lineup.

**2026-08-03 — the legal review landed, and the architecture has to change.**
Written on `fuime/p0-honest-posture` off `4fec272d8`. New file
`docs/fuime/LEGAL_RESEARCH.md` is the output of a seven-workstream
primary-source review; its 16 load-bearing citations were independently
re-verified. Two findings are structural and are now `CLAUDE.md` constraints
L1–L8. (1) **The pooled-account model can never go live.** Taking customers'
payments into Fuime's own Stripe balance and paying out on request is money
transmission (31 CFR 1010.100(ff)(5)); unlicensed operation is criminal under
18 U.S.C. § 1960, and it independently violates Stripe's restricted-business
rules. HCB escapes this only because donations become a 501(c)(3)'s own assets —
"Column + Stripe like Hack Club" does not transfer to a for-profit. Production
money-in becomes **Stripe Connect, guardian-owned connected account per
venture**, which is a new spike, not a change to the existing pipeline; keep the
pooled pipeline as the test-mode simulator it already is. (2) **SSN-free
onboarding is impossible once money moves** — Stripe requires the guardian's SSN
last-4 before an under-18 account can charge or pay out. This session shipped
only the P0 copy work: the guardian invite no longer claims an identity check
Fuime does not perform, "business account" is gone in favour of "venture", the
FAQ no longer says a minor cannot sign a contract (they can — it is voidable at
*their* option, which is the whole reason guardians exist), and a standing
"financial technology company, not a bank" disclosure now renders in the footer
**and** separately in the storefront, which takes the no-nav layout branch and
never renders `application/_footer`. **Verification gap worth naming:** rspec
did not run — `bundle exec rspec` reports the executable missing *and* the
Docker daemon was down, so the container path below was unavailable too. Changes
are copy-only and `ruby -c` passes on every `.rb`, but two specs
(`spec/requests/fuime/status_disclosure_spec.rb`, new; `spec/requests/marketing_spec.rb`,
amended) have never been executed. **Run those two first.** One gap was opened
knowingly: the site now publishes the Starter/Standard-7%/Pro-$15+4%/Founders
lineup while the app still ships Standard at 4% and has no Starter or Pro class,
because that fee constant feeds Stripe metadata, the ledger fee line **and** the
proportional refund reversal — three money paths I could not test. It is
survivable only because nothing is billed in test mode and the site says so;
closing it is the top P1 item and is written up in UPSTREAM_DIVERGENCE.md with
the exact files. Also shipped in this session, and the first real feature work
rather than copy: **guardian oversight**. Agreement §3 promises the signing adult
visibility that "cannot be turned off by the minor", and nothing implemented it —
`EventPolicy#reader?` resolved only through `OrganizerPosition` and accepting a
guardianship creates none, so the predicate was false for every guardian who ever
signed. Milestone 4's open design question is now decided and recorded: access
derives from the **Guardianship record, not an OrganizerPosition**, because the
minor is a manager of their own venture and could delete a membership row —
which would make the one guarantee their parent relies on revocable by exactly
the person it exists to be independent of. New `GET /guardian` overview, a
`Guardianship.overseeing_event` scope, `EventPolicy#guardian_reader?`, and a nav
entry. Read-only by construction: `member?`/`manager?` do not consult it, and all
27 `reader?` call sites were audited. Two new spec files are **unexecuted** —
`spec/policies/event_policy_guardian_spec.rb` and
`spec/controllers/guardianships_controller_index_spec.rb`. Next session: run all
four unexecuted spec files, then the plan lineup, then the Connect spike
(LEGAL_RESEARCH.md "Recommended path" P1).

**2026-08-02 — Phase 1: the app now tells the truth about itself.** Written
against `97ddfe3e0`, in a working tree a second session was editing at the same
time — name the commit, not the branch, because the branch moved underneath this
work mid-session (`fuime/enable-card-issuing` → `fuime/front-on-approval`).
Two live misrepresentations closed. (1) `/privacy`
was redirecting to `hackclub.com/privacy-and-terms/` and `/faq` to
`help.hcb.hackclub.com` — Fuime serving another organisation's documents as its
own, which blocks the first real signup. There are now real `/privacy`,
`/terms`, `/guardian-agreement` and `/faq` pages, linked from the footer and
from onboarding. The guardian agreement page renders **the same versioned
partial the signing flow renders**, so the published text cannot drift from the
binding one; it passes a `Struct` stand-in for the minor rather than editing the
versioned file, whose own header forbids that. (2) Stripe runs in test mode in
production, and nothing said so — a storefront asked strangers for card numbers
and the Cards page issued real-looking cards. There is now an app-wide banner
plus specific copy on both surfaces, all reading `StripeService.live?`, so going
live removes every one of them at once. Also repointed
`security_reporting_email` and `github_url` off Hack Club.
**Measurement:** baseline taken in a clean worktree at `HEAD` with assets copied
in — 450 examples / 22 failures, versus 474 / 22 with this work. Failure lists
diffed with `comm` and **identical**; the +24 are the 24 new specs. See the new
table at the end of `known-failures.md` and use it as the next reference point.
**Gotcha:** `docker run --rm ... | tail -N` buffers everything until the
container exits, so a long run looks like a hung one with a 0-byte log. Also
note `docker run` names containers randomly — to wait on a run, poll
`docker ps --format '{{.Image}}' | grep '^fuime-web$'`, not the container name.
**Still operator-only, and each still open:** object-storage credentials
(receipts are *still* dying on every deploy — `render.yaml` says `amazon` with
nothing behind it), `APPSIGNAL_PUSH_API_KEY` (newly added to `render.yaml` for
both services), and a real `support@fuime.com` inbox, which every legal page now
routes COPPA deletion and export requests to.
**Storage does not have to be AWS.** `config/storage.yml` now takes an optional
`S3__ENDPOINT`, so Cloudflare R2 (recommended — no egress fees) or Backblaze B2
work unchanged. A **Render persistent disk cannot** be used: a disk is reachable
by one service instance only and not from another service, and `fuime-worker`
really does read uploaded bytes (receipt OCR, `check_deposit.front.open`,
Active Storage's `AnalyzeJob`). Don't relitigate this — it is written up at the
end of `UPSTREAM_DIVERGENCE.md`.

**2026-08-02 — Transfer approval was gating nothing.** Branch
`fuime/front-on-approval`. No production admin had a
`Governance::Admin::Transfer::Limit` (bd10e06c1 only fixed new rake-made
admins), so nobody could approve a disbursement; set rushilchopra@gmail.com to
$10,000/24h via a Render one-off job. Then found the gate was decorative:
`DisbursementService::Create` fronted the incoming side **at creation**, so
`HCB-500-2` ($1,230,004, still `reviewing`) had already made $1,229,914
spendable. Now fronts only on approval. Two new specs; 35 examples green in
`spec/services/disbursement_service/`. **Run rake on the deployed app with
`render jobs create srv-d9n2tm6417fc73ci8hl0 --start-command "..."`** — SSH keys
aren't registered, and the Postgres `ipAllowList` is empty so psql can't reach
it either.

**2026-08-02 — Playground org with money.** Playground Mode was already here:
it is upstream's `Event#demo_mode`, per-org, and it blocks money movement while
leaving the ledger fully readable. Added
`bundle exec rails runner script/seed_playground_org.rb` — creates
`/fuime-playground` (demo_mode on, same demo teen + guardian as
`seed_demo_business.rb`) and funds it with 8 fabricated ledger lines through the
seeds' own import path. $417.88 on the ledger, $373.46 available. Idempotent.
No app code changed, so rspec was not re-run. Note `RawCsvTransactionService`'s
`amount:` is **dollars, not cents** — `db/seeds.rb` gets this wrong.

**2026-08-02 — Security keys, third attempt.** Two bugs, both hidden from the
suite. (1) `webauthn-ruby` only infers the RP ID when *exactly one* origin is
allowed; we listed two, so the RP ID was `nil` and every registration and
sign-in raised `WebAuthn::RpIdVerificationError` in production. `config.rp_id` is
now explicit. (2) The `use_two_factor_authentication` toggle lived inside the SMS
card, which is hidden without Twilio — so the "admins must enable 2FA" banner
pointed at a page with no way to enable it. It's now its own card, gated on
`User#second_factor_available?`. 157 auth-related examples green (this includes
fixing three stale `logins_controller_spec` assertions that still said "HCB").
**Any key registered on the deployed app before this must be re-registered** —
the RP ID is baked into a credential. Untested against physical hardware.

**2026-08-02 — Milestone 3 close-out.** Branch `fuime/m3-finish-brand-sweep`.
Finished the brand sweep and wrote the missing `docs/fuime/archive/BRAND_STRINGS.md`
(read that before touching any `HCB`/`Hack Club` string — it classifies which
are branding, which are ledger data, and which are legally required to stay).
Disabled four surfaces that made claims Fuime cannot make — the fiscal
sponsorship and verification letters (PDFs on Hack Club letterhead with a real
employee's signature and EIN, one attesting an FDIC banking relationship), the
termination agreement, and the Perks page — and closed three "trap pages"
(Cards, Donations, Google Workspace) that showed a nav item, rendered fully,
then bounced the only action on them. Also killed a credentialed cross-origin
`fetch` to `blog.hcb.hackclub.com` that ran on every authenticated page load,
and fixed the admin header logo rendering full-size over the page.
**Verified against a `cafd73bba` baseline with assets built on both sides:
zero new failures in all three scopes.** Two measurement traps are documented
at the end of that UPSTREAM_DIVERGENCE entry — read them before trusting a
spec run; one of them makes an early-terminated run look green.

**2026-08-02 — Approval crash fixed; money-in wired up.** Branch
`fuime/m3-finish-brand-sweep`. Approving a teen-led application 500'd on a nil
contract (no DocuSeal template configured) — guarded, with a regression spec
proven to catch it. The storefront Pay button was hardcoded `disabled` and
nothing called `PaymentLinkService`; added `Fuime::CheckoutsController` +
`POST /b/:slug/pay`. The 4% fee now posts as a visible ledger line and rebates
proportionally on refunds/chargebacks (it previously lived only in Stripe
metadata, so a refund would have left a teen net negative by the fee).
**Gotcha that cost time:** several rspec containers can pile up against the one
`bank_test` database and deadlock each other — `docker ps`, stop the strays, then
`SELECT pg_terminate_backend(...)` before `rails db:schema:load`. Also note
`db:test:prepare` can exit 0 having left the schema unloaded; `db:schema:load`
is the reliable call.
Also fixed the other half of that outage: approved applications never became
businesses. `activate_event!` raised on a nil contract *inside* `with_lock`, so
`Event.create!` rolled back with it; `tags:` blew up on `params[:tags]` being nil
(a Ruby default does not apply to an explicit nil — this failed on ANY activation
with no tags selected, contract or not); and the only Activate button in the app
lived on the contract-party page, which does not exist without a contract.
**Next:** click the payment through against live test-mode Stripe
(`STRIPE__TEST__*` + `stripe listen`) — that is the one part not yet executed.
**Also note:** the dashboard card bug reported this session was reproduced on the
deployed Render app, which lags this branch. Check what is deployed before
debugging a symptom you cannot reproduce locally.

**2026-08-01 — Production hardening pass.** Branch `fuime/production-hardening`.
Closed every *engineering* blocker from `PRODUCTION_READINESS.md`: guardianship is
now an enforced control rather than a redirect, the webhook no longer double-posts
or fronts unsettled money, tax math uses net earnings, receipts go to S3, and
money-out modules are blocked at the request level. Added 68 specs (there were
zero). Remaining blockers are legal — identity verification, money transmission
structure, CPA review — and gate launch regardless of code.
**Before this branch helps anyone:** set the `S3__*` vars in Render and re-sync
the Blueprint, or the app will refuse to boot (by design). Then `rails db:migrate`.

---

## Running the app locally

The host toolchain on this machine does **not** work directly: Homebrew ships
Ruby 4.0.6 while the app pins 3.4.9, and no version manager (rbenv/mise/asdf) is
installed. `bundle install` exits 0 but installs nothing, so `bundle exec rspec`
fails with "command not found: rspec". Use Docker.

```bash
# One-time
cp .env.development.example .env.development   # then fill in the blanks
docker build -f Dockerfile -t fuime-dev .      # ~10 min first time

# Services
docker compose up -d db redis

# Database (first run, or after pulling new migrations)
docker compose run --rm -e RAILS_ENV=test -e DATABASE_URL=postgres://postgres:postgres@db:5432 \
  web bundle exec rails db:test:prepare
docker compose run --rm -e RAILS_ENV=test -e DATABASE_URL=postgres://postgres:postgres@db:5432 \
  web bundle exec rails db:migrate
```

### Running specs

```bash
docker compose run --rm -e RAILS_ENV=test -e DATABASE_URL=postgres://postgres:postgres@db:5432 \
  web bundle exec rspec spec/models/guardianship_spec.rb
```

The full suite takes a long time. Run the Fuime-specific specs first:

```bash
... web bundle exec rspec \
  spec/models/guardianship_spec.rb \
  spec/models/user_guardianship_spec.rb \
  spec/services/fuime/ \
  spec/controllers/fuime/
```

## Gotchas hit

- **Build BOTH the JS bundle and the CSS before running controller or request
  specs.** They render real views, and `app/views/layouts/_head.html.erb` calls
  both `javascript_include_tag "bundle"` and `stylesheet_link_tag
  "application"`. In a fresh container these produce two different errors and
  ~115 failures that look exactly like a mass regression:

  - no JS → `ActionView::Template::Error: The asset "bundle.js" is not present
    in the asset pipeline`
  - no CSS → `LoadError: cannot load such file -- sassc`

  The `sassc` error is misleading. `sassc` is not in the Gemfile and is not
  meant to be: CSS is built by postcss (`yarn build:css`). Sprockets only
  reaches for its sassc processor because the prebuilt `application.css` is
  missing, so the fix is to build the CSS, not to add the gem.

  ```bash
  docker compose run --rm -e RAILS_ENV=test \
    -e DATABASE_URL=postgres://postgres:postgres@db:5432 \
    web bash -c 'yarn install && yarn build && yarn build:css'   # ~5 min
  ```

  Both write to `app/assets/builds/` (`bundle.js`, `application.css`,
  `admin.css`, `mailer.css`), not `public/`. CI runs these as part of setup,
  so neither failure shows up there.

- **`DATABASE_URL` must be passed explicitly** to `docker compose run`. The
  compose file only sets `REDIS_URL`; without the override, Rails looks for a
  local socket and fails.
- **`db:test:prepare` does not run pending migrations.** It loads the schema,
  so newly added migrations still report `PendingMigrationError`. Run
  `db:migrate` after it.
- **`strong_migrations` blocks `add_reference ... foreign_key:`** in one step.
  Split into three migrations: add the column with
  `index: {algorithm: :concurrently}` and `disable_ddl_transaction!`, then
  `add_foreign_key ... validate: false`, then `validate_foreign_key`.
  See `20260801170000`–`170002`.
- **The user factory now sets a birthday** (adults by default). Fuime treats
  unknown age as a minor requiring a guardian, so a birthday-less factory user
  is barred from operating a business — correct in production, but it silently
  turns unrelated specs into tests of the guardianship gate. Use the `:minor`,
  `:minor_with_guardian`, and `:unknown_age` traits to test that gate on purpose.
- **Request specs don't have `create_session`.** `SessionSupport` uses
  `cookies.encrypted`, which needs `type: :controller` plus an explicit
  `include SessionSupport`. `spec/controllers/fuime/` follows this pattern.
- **The boot-time safety check raises in production/staging** on ephemeral
  Active Storage, a half-configured live Stripe key, or a hackclub.com host.
  That is intentional. `FUIME_SKIP_SAFETY_CHECK=true` bypasses it for one-off
  recovery work only — never for serving traffic.

## Seeded / real accounts

Production currently has three real user accounts plus `bank@hackclub.com`
(`User::SYSTEM_USER_ID` — required by the app, not a seed account) and 12 HCB
system orgs referenced by hardcoded id in `EventMappingEngine::EventIds`.
Do not delete either; see the "Production Data Reset" section of
`UPSTREAM_DIVERGENCE.md` for why and for the FK ordering that reset required.
