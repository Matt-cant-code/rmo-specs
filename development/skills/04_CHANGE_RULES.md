# 04 — Change rules

**Purpose:** Identify changes that must remain consistent across specifications and SQL.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e`, plus the LT2 business logic, SQL v1.0.0, schema README, and validation harness on 2026-11-23 (Asia/Manila). LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

## Current lockstep sets

1. **Workspace identity:** `../../../AGENTS.md`, `../../../habilin-web/AGENTS.md`,
   `../../../habilin-api/AGENTS.md`, `../../../habilin-android/AGENTS.md`, and
   `../../AGENTS.md`. Keep the component responsibilities and confirmed product
   choices consistent. *Miss →* a future agent can use an obsolete access rule.
2. **Handoff references:** `00_INDEX.md` and every numbered file named there.
   Update the index when adding a document. *Miss →* knowledge becomes
   undiscoverable or a link silently points to the wrong topic.
3. **Requirements and schema:** `../../analysis/business-logic-v1.1.md`,
   `../../analysis/business-logic-v1.1-proposed.md`, `../../design/db-schema/v1.0.0.sql`,
   `../../design/db-schema/README.md`, and `../../design/db-schema/tests/validate.mjs`. Keep the exact
   `vsu.edu.ph` Google identity gate, per-post author presentation, one live
   experience per author/company, 1–5 rating, review-before-publication/edit,
   and five-contributor company-summary threshold aligned. *Miss →* the schema
   can deny the intended audience, publish unreviewed edits, or overstate privacy.
4. **Schema lifecycle:** `../../design/db-design-choices.md`, `../../design/db-schema/README.md`, and
   SQL version files in `../../design/db-schema/`. Preserve patch forward migrations versus
   minor full snapshots and state the supported rerun scope. *Miss →* a changed
   bootstrap can be mistaken for a safe upgrade to an adopted database.

No application routes, client validators, mirrored code enums, or deployed API
contracts exist yet. Add their actual paths when implementation introduces them;
a documentation change does not migrate a database.

## High-risk changes and rechecks

- Auth, roles, or anonymity: run the local database harness and inspect safe
  projections and denied paths (07, 11). Administrators include moderation;
  neither administrators nor moderators may review their own posts or resolve
  reports against their own posts.
- UUIDs, deletions, or migration order: verify fresh install and identical rerun
  on a disposable database; a bootstrap rerun does not reconcile arbitrary drift.
- Rating summary changes: verify active eligible contributor counting. Individual
  post ratings remain readable, so suppressing summary fields is not statistical
  privacy and does not prevent readers calculating their own averages.
- Publication: inspect each repo's diff and push outcome separately (10, 14);
  a failed later push cannot roll back an earlier remote push.

There are no reconstructed production incidents to link yet (06).
