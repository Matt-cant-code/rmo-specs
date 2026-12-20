# 11 — Testing

**Purpose:** Distinguish executed local SQL checks from untested application and hosted behavior.

**Confidence note:** Reviewed `design/db-schema/tests/validate.mjs`, SQL v1.0.0, and the schema validation record on 2026-11-23 (Asia/Manila). The recorded run passed 51 local checks using PGlite 0.5.17 (PostgreSQL 18.7 in WebAssembly) with synthetic Auth stubs. The code wins (see 16).

## Executed database validation

[`../../design/db-schema/tests/validate.mjs`](../../design/db-schema/tests/validate.mjs) applies the
complete bootstrap twice and exercises the database paths below with fictional
users and companies. The schema README records **51 checks passed**.

| Area | Evidence exercised by the local harness |
|---|---|
| Bootstrap | Fresh execution, identical replay, one domain seed, disabled seed remains disabled |
| Identity | Missing identity, wrong domain, unconfirmed email, non-Google provider, and unrelated linked Google identity denied |
| Roles and RLS | Member role escalation/administration/moderation denied; base tables remain unreadable, including after accidental read grants |
| Ownership and privacy | Another author cannot edit/archive; anonymous projections omit private owner/account/server IDs; named projection uses the per-post name |
| Ratings | Out-of-range and duplicate live company rating rejected; company summaries suppressed below five distinct active contributors; correct average at five; suspended author excluded |
| Review and revision | Pending content excluded; moderator publication; edits withdraw approval; stale author/moderator revisions denied |
| Reports and self-review | Duplicate open report rejected; private staff report projection; reasoned resolution; private guideline-hit deduplication; self-publication and resolving reports against one's own post denied |
| Tombstones | Owner archival; archived UUID cannot be revived by save; archived company removes reader discovery; closed membership loses access and cannot reactivate itself |

These checks establish the represented PostgreSQL execution and authorization
behavior. They are not a coverage percentage or proof of a complete secure product.

## Reproduce when relevant changes justify a rerun

From the ecosystem directory, use Node.js/npm with a temporary dependency install:

```sh
npm install --prefix /private/tmp/habilin-lt2-db-validation --no-audit --no-fund --ignore-scripts @electric-sql/pglite@0.5.17
HABILIN_VALIDATION_PACKAGE_JSON=/private/tmp/habilin-lt2-db-validation/package.json node habilin-specs/design/db-schema/tests/validate.mjs
```

No remote connection or real student record is required. Auth `users`,
`identities`, and `uid()` are minimal test stubs. Run relevant checks after schema,
auth, moderation, or projection changes (04); do not repeat an unchanged passing
suite merely to generate more output.

## Limits and required integration work

No hosted Supabase database, actual Google OAuth/JWT verification, PostgREST
argument mapping, FastAPI token forwarding, frontend, CI, retention worker,
backup deletion, production load, or true concurrent transaction behavior was
tested. The API and React app remain unimplemented. Google identity is simulated
by canonical local rows, not a real token exchange.

Before deployment, verify real Auth refresh/revocation, exact institutional-domain
validation, Google token validation where used, role grants/exposed schemas,
RPC mapping, abuse controls, safe error translation, and concurrent editing.
Check accessibility and safe text rendering in the actual client. Exercise
withdrawal, Auth deletion, retention, backups, and cache behavior as coordinated
operations; soft deletion alone is not erasure.

The five-contributor threshold suppresses company summary fields only. Individual
ratings remain enumerable, so readers can calculate their own averages. Tests
must not describe this rule as statistical anonymity.

Keep future fixtures synthetic and record exact test limits. Mock external
boundaries only where their assumed behavior is explicit, and add hosted
integration evidence before making operational claims (07, 09).
