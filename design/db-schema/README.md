# Habilin MVP database proposal

**Date:** 2026-11-23. **State:** review artifact for LT2 Procedure 6; not applied to a hosted database. Business direction follows [v1.1](../../analysis/business-logic-v1.1.md). The founder confirmed the 1-5 scale, review before publication/revisions, one editable review per student/company, and five-contributor company-average threshold. Retention periods, administrative operations, and detailed moderation procedures remain proposed defaults.

`v1.0.0.sql` is a transactional, rerunnable bootstrap for Supabase PostgreSQL. It creates five private tables, enums, indexes, deny-by-default RLS, and explicit public RPC functions. It seeds the founder-confirmed `vsu.edu.ph` domain. Rerunning does not duplicate the seed or reactivate an archived domain. It creates no administrator and changes no remote service.

## Model and identity

```mermaid
erDiagram
    AUTH_USER ||--o| MEMBER : "user_uuid (private)"
    AUTH_USER ||--o{ EXPERIENCE : "created_by (private)"
    COMPANY ||--o{ EXPERIENCE : company_uuid
    EXPERIENCE ||--o{ REPORT : experience_uuid
    AUTH_USER ||--o{ REPORT : "created_by (private)"
    ALLOWED_EMAIL_DOMAIN }o--o{ AUTH_USER : "verified email domain gate"
```

The arrows are logical relationships. The SQL intentionally omits declared foreign keys for application records, following the course's UUID convention. Current RPCs require existing parents and authenticated owners before writing. Direct maintenance SQL must preserve that integrity; no orphan-repair worker is supplied. There is no complete offline synchronization implementation.

| Private table | Purpose and key rules |
| --- | --- |
| `allowed_email_domain` | Exact lowercase approved domains. Initially `vsu.edu.ph`; archival disables access without replay reactivation. No student-number parsing or inferred department. Seed `created_by` is null because it is configuration, not a user contribution. |
| `member` | Private link to `auth.users.id`, role, policy acknowledgement, suspension, and internal guideline-hit count. Email stays in Supabase Auth. An active domain account does not prove current enrollment or CS membership. |
| `company` | Administrator-curated company name, city, and description. No GPS or student attendance location. Live normalized name/city pair is unique. Archival hides its experiences from reader discovery. |
| `experience` | Company UUID, broad role, year, work mode, narrative, preparation tips, 1-5 overall company rating, per-post anonymous/named choice, last review decision, private ownership. One live experience per author/company. |
| `report` | Private report category/details and last resolution with moderator/reason/time. One open report per reporter/experience. No public reporter identifiers or reputation scores. |

Every table has server-only `id bigint GENERATED ALWAYS AS IDENTITY` as primary key and an independent unique `uuid`. All application relationships use UUIDs; attribution uses the course's `created_by` convention. No reader or author RPC returns a bigint ID or account UUID. Server RPCs stamp ownership and timestamps. Clients can mint experience UUIDs and keep drafts locally, but cannot choose actors, approval, roles, hit counts, or publication timestamps.

## Access and anonymity

Private schema usage, table access, sequences, and helper execution are revoked from `PUBLIC`, `anon`, and `authenticated`. Every table has RLS enabled with no client policies. Security-definer RPCs provide narrowly scoped operations, use an empty `search_path`, qualify object names, and explicitly validate the caller. Only `authenticated` receives their execute grants. Ordinary clients cannot bypass an RPC to read private rows.

Each content RPC checks `auth.uid()`, canonical `auth.users.email_confirmed_at`, exact domain, nondeleted Auth user, active membership, and a canonical `auth.identities` Google identity whose verified email matches the Auth account. Staff/admin operations add role checks. Google Sign-In must be the configured login provider; OAuth configuration and actual JWT verification remain integration work. There is no CS authorization attribute, required attestation, roster check, or student-number inference: CS is the intended audience, while access follows verified VSU domain ownership.

Anonymous reader responses omit account IDs, emails, stable aliases, owner fields, review actors, and author-history links. A named response contains a contributor-chosen display-name snapshot for that post only. Private ownership remains available to the database operator for authorization and escalated moderation. Routine moderator queue/report RPCs also omit owner/reporter identifiers. This is anonymity toward readers, not anonymity from authorized system operators or from inference in the text itself.

Company averages and exact rating counts are null until five distinct active eligible contributors have published, unarchived experiences. Suspended/archived members, deleted/unconfirmed Auth users, and disabled domains do not qualify. The individual experience and its individual rating can still be read below that threshold. Because individual posts and their ratings remain visible, a reader can count posts and calculate an average independently. Suppression applies to the company summary only; it is not a statistical disclosure guarantee. The threshold does not anonymize free text or prevent repeated-query inference; no demographic breakdowns are provided.

## Operations exposed by the schema

| RPC | Permitted caller and behavior |
| --- | --- |
| `habilin_join` | Verified Google domain account. Records notice/guideline versions. Never accepts role, owner, or suspension fields. An inactive membership cannot reactivate itself. |
| `habilin_list_companies` | Member. Company-name search, optional city filter, bounded pagination, thresholded company rating. |
| `habilin_list_experiences` | Member. Published, live records under a live company; explicit safe columns. |
| `habilin_my_experiences` | Member. Own submissions including state, last moderation reason, and tombstones; latest 100 records. This is an author-management view, not a full sync protocol. |
| `habilin_save_experience` | Owner. Creates a draft or pending submission; validates live company, rating, lengths, and presentation. Existing changes require the exact `updated_at` revision. Published/rejected edits return to pending; other unsubmitted edits may remain drafts. Approval is cleared. |
| `habilin_archive_experience` | Owner. Tombstone immediately removes the entry from discovery and aggregates. Save cannot revive an archived UUID; a replacement uses a new UUID. |
| `habilin_report` | Member. Creates a private report about visible content; duplicate open reports are rejected. |
| `habilin_staff_queue`, `habilin_staff_reports` | Moderator/administrator. Bounded pending/reported-content queue and private report details. No author or reporter lookup is exposed. |
| `habilin_moderate` | Moderator/administrator other than the author. Revision check prevents approving a stale edit. Only pending records can publish; publish/reject/hide all require a reason. The same author restriction prevents resolving reports against one's own post. An internal hit may be recorded for rejection/hiding, at most once per experience. |
| `habilin_resolve_report` | Moderator/administrator. Resolves or dismisses an open report with a reason. |
| `habilin_save_company` | Administrator. Creates/edits/archives curated companies. |
| `habilin_set_member_access` | Administrator. Assigns roles or suspension to another private membership UUID; self-access changes are forbidden. Member UUID lookup and domain configuration use a privileged operational workflow, not a public member directory. |
| `habilin_close_membership` | Member. Immediately archives membership, owned experiences, and owned reports. Auth deletion and permanent data removal require the coordinated retention process below. |

Expected errors include `VSU_EMAIL_REQUIRED`/`MEMBERSHIP_OR_ROLE_REQUIRED` (`42501`), ownership/role denials (`42501`), invalid workflow input (`22023`), `STALE_REVISION` (`40001`), duplicate live records (`23505`), and invalid rating/text/presentation constraints (`23514`). The backend should translate these into understandable UI messages and never return internal SQL details to users.

## Proposed setup and integration

1. Review unresolved business defaults before adopting the schema. Provision a disposable Supabase development project; retain its default `auth` schema and `anon`/`authenticated` roles. Apply SQL as a trusted owner with access to `auth.users` and permission to create functions/tables. These steps have not been performed against a hosted service.
2. Configure Google Sign-In, verified email behavior, redirect URLs, application notices, and eligibility messaging. The email/provider gate is enforced again by these RPCs. If the backend receives a Google ID token directly, validate its signature, issuer, audience, and `hd=vsu.edu.ph` hosted-domain claim; an `hd` sign-in hint is not validation. These SQL functions see canonical Supabase identity data, not the original Google token. Confirm `habilin_private` is not an exposed Data API schema.
3. An initial administrator signs in and joins as a member. A trusted database operator uses its known Auth UUID to promote that membership. Do not embed an administrator UUID, service key, or credentials in repository files. This manual bootstrap avoids a public first-user-becomes-admin race.
4. The administrator curates initial company records and assigns moderator roles. A moderator must be available to review contributions from each administrator/moderator because self-review is forbidden.
5. FastAPI verifies incoming user tokens and invokes RPCs with the caller's user JWT. A service-role credential must not replace user identity in ordinary member requests. The database authorizes from `auth.uid()`, not a client-provided `created_by`. Backend endpoints and React screens are not created by this planning task.
6. Integration-test real Supabase Auth refresh/revocation, PostgREST function argument mapping, OAuth access, rate limiting, field validation, error translation, multiuser concurrency, and backups before deployment. Avoid exposing anonymous post IDs through analytics joins or public profiles.

## Retention, withdrawal, and course sync conventions

Soft deletion supplies tombstones, not erasure. The current schema stores only the latest review/resolution, consent acknowledgement, necessary owner links, and internal hit count. It has no browsing/search/click/location history table, contributor leaderboard, or general per-edit activity log.

Proposed policy targets in business logic are 90 days for pending/rejected submissions, 180 days for resolved reports, and 30 days for archived/tombstone data. No scheduler, cron job, automatic purge, backup expiry, legal-hold process, or Supabase Auth deletion is installed here. Implementation must coordinate record withdrawal, private ownership removal, report handling, backups, and Auth deletion; an archived member is denied immediately even before that process completes. Confirm periods and exceptional retention with the team before deployment.

UUIDs and `archived_at` follow the course convention. For moderation-sensitive writes, server timestamps and explicit revision checks replace client-clock last-write-wins; otherwise a stale client could restore an unreviewed post or erase a moderator decision. Full offline caching and SQLite sync are deferred. Future sync must separate reader projections from owner records and never synchronize private identity, role, or report tables to ordinary clients.

## Versioning and rerun scope

- First proposed bootstrap/snapshot: `v1.0.0.sql`.
- Forward changes: new idempotent migrations `v1.0.1.sql`, `v1.0.2.sql`, and so on. Do not edit a migration already applied to a shared database.
- Full exported snapshots: `v1.1.0.sql`, `v1.2.0.sql`, and so on. Exports must not contain personal rows, passwords, service keys, or environment secrets.
- `IF NOT EXISTS` and `CREATE OR REPLACE FUNCTION` make identical bootstrap reruns safe. They do not reconcile a different table shape, incompatible enum, old overload, or existing grant drift. Use a new reviewed migration for changes to an adopted baseline. Schema versions are separate from repository release tags.

## Verification performed

On 2026-11-23, [the local harness](tests/validate.mjs) passed **51 checks** using PGlite `0.5.17` (PostgreSQL 18.7 in WebAssembly). It applies the complete schema twice, then exercises verified-domain enrollment, deny-by-default access, RLS, ownership, privilege escalation attempts, named/anonymous projection, rating thresholds, suspended-member exclusion, publication/edit transitions, stale revisions, report resolution, self-review/report-resolution denial, wrong-provider denial, archived companies, duplicate-vote rejection, private guideline-hit deduplication, account closure, and disabled-domain replay. Auth `users`, `identities`, and `uid()` are minimal local test stubs; no real user data or remote database is touched.

Reproduce from the ecosystem directory with Node.js and npm, using a temporary dependency installation:

```sh
npm install --prefix /private/tmp/habilin-lt2-db-validation --no-audit --no-fund --ignore-scripts @electric-sql/pglite@0.5.17
HABILIN_VALIDATION_PACKAGE_JSON=/private/tmp/habilin-lt2-db-validation/package.json node habilin-specs/design/db-schema/tests/validate.mjs
```

This validates PostgreSQL execution and the tested authorization paths. It does not verify hosted Supabase configuration, Google OAuth, FastAPI token forwarding, PostgREST, production load, external abuse controls, or true concurrent transactions.

## Technical references

- [Supabase database functions](https://supabase.com/docs/guides/database/functions): security-definer functions, fixed search paths, and explicit execution grants.
- [Supabase row-level security](https://supabase.com/docs/guides/database/postgres/row-level-security): database authorization boundaries and helper-function exposure.
- [Supabase API security](https://supabase.com/docs/guides/api/securing-your-api): exposed schemas and deliberate database permissions.
- [PostgreSQL privileges](https://www.postgresql.org/docs/current/ddl-priv.html): function execution is granted to `PUBLIC` by default and must be revoked explicitly.

- [Google ID token validation](https://developers.google.com/identity/gsi/web/guides/verify-google-id-token): verify the hosted-domain claim when restricting Google Workspace accounts; a request hint is insufficient.

References were checked on 2026-11-23. Source guidance informs the design; local test results above are separate evidence.
