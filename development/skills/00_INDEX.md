# 00 — Index

**Purpose:** Find the right handoff document and distinguish facts from proposals.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

## Reading order

- Planning or onboarding: 01, 02, 15, then the business logic.
- Requirements/schema changes: 04, 07, 09, 11.
- Implementation setup: 03, 08, 13, 14.
- Debugging or release work: 05, 06, 10, 12.
- Evidence and contribution standards: 16 and INBOX.

## Inventory

All entries were checked on 2026-11-23 against the initial commits above. Content
about the proposed product is design guidance, not evidence of implemented behavior.

| Document | What it covers |
|---|---|
| [01_ARCHITECTURE.md](01_ARCHITECTURE.md) | Components, boundaries, proposed decisions |
| [02_PROJECT_STRUCTURE.md](02_PROJECT_STRUCTURE.md) | Actual repository layout |
| [03_CODE_STYLE.md](03_CODE_STYLE.md) | Current tooling gaps and commit conventions |
| [04_CHANGE_RULES.md](04_CHANGE_RULES.md) | Shared planning changes and future lockstep checks |
| [05_DEBUGGING_PLAYBOOK.md](05_DEBUGGING_PLAYBOOK.md) | Available diagnostics and absent runtime logs |
| [06_FAILURE_STORIES.md](06_FAILURE_STORIES.md) | Verified absence of recorded incidents |
| [07_DATABASE.md](07_DATABASE.md) | Schema conventions and validation limits |
| [08_API.md](08_API.md) | API responsibility and unimplemented contracts |
| [09_SECURITY.md](09_SECURITY.md) | Proposed threats and security boundaries |
| [10_DEPLOYMENT.md](10_DEPLOYMENT.md) | Release conventions and missing deployment setup |
| [11_TESTING.md](11_TESTING.md) | Honest validation status and required future checks |
| [12_PERFORMANCE.md](12_PERFORMANCE.md) | No measured limits; future profiling targets |
| [13_DEPENDENCIES.md](13_DEPENDENCIES.md) | Dependency inventory and selected direction |
| [14_DEVELOPER_WORKFLOWS.md](14_DEVELOPER_WORKFLOWS.md) | Current planning workflow |
| [15_KNOWN_LIMITATIONS.md](15_KNOWN_LIMITATIONS.md) | Gaps ranked by likely surprise |
| [16_ENGINEERING_PRINCIPLES.md](16_ENGINEERING_PRINCIPLES.md) | Evidence-based working rules |
| [INBOX.md](INBOX.md) | Contributions and unresolved observations |

## Contributing and refreshing

A rough INBOX entry beats none. Include the author, date, evidence, and why it
matters. Verify contributions, preserve the contributor's substance and credit,
and merge them into their numbered home. Record conflicts for a user decision.
See INBOX for the type-to-document map.

After code, a release, an incident, a decision, or a few quiet weeks, compare the
new history with these confidence notes. Retire superseded guidance with a dated
reason rather than silently deleting it. Append new numbered material; do not
renumber existing references. Never publish secrets.

## Changelog

- 2026-11-23: Published the owner-approved LT2 planning baseline to all four
  public repository `main` branches and verified their remote commit IDs. See
  `../../planning/lt2-progress.md` for publication evidence and remaining limits.
- 2026-11-23: Refreshed 04, 07, and 11 against SQL v1.0.0, its five-table map,
  actual requirement/schema/test lockstep, and 51 passing local PostgreSQL
  checks with Auth stubs. Hosted Auth, API/client, concurrency, and retention
  remain unverified. Recorded newly confirmed contribution/review/rating rules.
- 2026-11-23: Created the 00–16 handoff set and INBOX for the verified README-only
  baseline. At the initial README baseline, no incidents, runtime functionality, deployments,
  or test passes were claimed; the newer entry above records local SQL testing. Recorded the user-selected web stack, ratings, VSU-gated access,
  optional anonymous/named posts, and deferred Android direction. Recorded team
  Gleam and the exact `vsu.edu.ph` verified-Google mailbox gate; CS/enrollment
  status is not verified. LT2 artifacts
  are maintained by the main task outside this set.
