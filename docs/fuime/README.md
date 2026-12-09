# Fuime docs (legacy Rails app)

This repo is the legacy app. It keeps app.fuime.com and fuime.com running until
users move to fuime-platform, where new work happens. See the banner at the top of `../../CLAUDE.md`.

## Current: what you need to run, page or change this app

| Document | Use it for |
|---|---|
| **SETUP_NOTES.md** | Running the app locally, and the handoff note from each session (newest first). |
| **ONCALL.md** | How the pager works: the checks, their severity, who gets rung. ⚠️ Its §Setup step 3 (heartbeat URL + uptime check on `/healthz`) was never done, so a total outage pages nobody. |
| **LEGAL_RESEARCH.md** | The constraints behind `L1`–`L8`, which code comments cite by number. Still the source for minors, COPPA, guardian consent and the banking-word rules. Its Stripe and money-transmission sections describe models Fuime has since left. |
| **UPSTREAM_DIVERGENCE.md** | Append-only log of every change from upstream HCB (Rule 8). Read the last entry first, then search by filename. |
| **known-failures.md** | Spec baselines, so you can tell whether a red suite is your fault. |
| **fuime-context-for-claude.md** | The 2026-11-06 brief that `site/` (fuime.com) was built to. |

## Archive: `archive/`

Everything else: Phase 0 plans, the Stripe Connect and merchant-of-record designs, the
launch spec, onboarding plans, platform reviews, Paddle/Whop/Stripe research, and the
48-hour hackathon spec. **Read it as history, not status.** It describes money models Fuime no
longer uses. Code comments still cite these by section number (e.g.
`archive/PRODUCTION_READINESS.md §1.5`, `archive/MOR_MIGRATION_PLAN.md §8`), so the files stay,
unedited.
