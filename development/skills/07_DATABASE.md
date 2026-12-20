# 07 — Database

**Purpose:** Review the actual LT2 schema, its invariants, and its validation limits.

**Confidence note:** Verified `design/db-schema/v1.0.0.sql`, its README, and the local validation harness on 2026-11-23 (Asia/Manila). The validation record reports 51 passing PGlite PostgreSQL checks. No hosted database was changed. The code wins (see 16).

## Schema and table map

The proposed Supabase PostgreSQL bootstrap is
[`../../design/db-schema/v1.0.0.sql`](../../design/db-schema/v1.0.0.sql). Its five tables live in
`habilin_private`; no client-facing base table is exposed.

| Table | Ownership and integrity rules |
|---|---|
| `allowed_email_domain` | Exact lowercase approved domain; `vsu.edu.ph` seed is not duplicated or reactivated on replay. |
| `member` | Private unique `user_uuid` link to Supabase Auth; role, policy acknowledgement, suspension/archive, and internal guideline-hit count. No CS attestation or enrollment claim. |
| `company` | Administrator-curated name/city/description; one live normalized name/city pair. Archival excludes its experiences from reader discovery. |
| `experience` | Private author, company UUID, narrative/tips, broad role/year/work mode, 1–5 rating, per-post named/anonymous presentation, and latest review state. One live row per author/company. |
| `report` | Private experience UUID, reporter, category/details, and latest resolution. One open live report per reporter/experience. |

Every table has a server-only identity `id bigint` primary key, independent
unique `uuid`, attribution, timestamps, and `archived_at`. Application parent
links use UUIDs, never numeric `id`. Following the supplied course guide,
relationships are logical rather than declared foreign keys. RPCs check parents
and actors; privileged maintenance must preserve the same invariants. *Miss →*
direct SQL can create orphan records even though ordinary RPC writes reject them.

## Authorization, privacy, and changes

Private schema/table/sequence access is revoked from ordinary roles. RLS has no
client policies. Explicit security-definer RPCs use qualified objects and an
empty search path, validate canonical verified Google identity on `vsu.edu.ph`,
and check unrestricted Habilin membership and required roles. Reading does not
require a contribution. Domain access does not prove enrollment or CS affiliation.

Reader and author RPCs omit server numeric IDs and account UUIDs. Anonymous
reader projections omit private ownership, emails, stable author aliases, and
review actors. Named posts expose only their per-post display name. Authorized
operators can still access private ownership; text can identify its author.

The user confirmed one editable review per contributor/company, an overall
integer rating from 1 to 5, review before new or edited publication, and a company
average after five distinct qualifying contributors. Company summary count/average
are null below five; individual ratings remain readable and permit arithmetic
inference. This is a display rule, not statistical anonymity.

Owner saves and moderation require the expected `updated_at`; stale revisions
raise `STALE_REVISION` (`40001`). Published/rejected edits clear approval and
return to pending. Administrators include moderation powers, while self-review
and resolving reports against one's own post are denied. Ownership and actor
fields are server-controlled. *Miss →* a stale save or client-supplied actor can
undo a moderation or access decision.

Soft deletes are tombstones. Archived experiences cannot be revived through save,
and account closure archives owned records. Permanent erasure, Auth deletion,
backup expiry, and retention automation remain operational work. Retention
periods and staffing are still proposed; timestamps alone do not enforce them.

## Indexes and migration safety

Unique indexes cover live author/company, live company name/city, and open
reporter/experience pairs. Query indexes cover company/status/update, author/update,
pending review, report target/queue, and active membership lookup. No performance
benchmark or hosted query plan is claimed.

LT2 uses `v1.0.0.sql` for the bootstrap, patch increments for forward migrations
(`v1.0.1`, `v1.0.2`), and minor increments for full snapshots (`v1.1.0`, `v1.2.0`).
These are separate from product release tags. The script is transactional and
supports an empty or identical schema; it does not reconcile arbitrary existing
table shapes, enum changes, old overloads, or grant drift. Once adopted, add a
reviewed forward migration instead of editing an applied migration.

Use a disposable database for fresh-install, replay, and permission checks. The
local harness and exact reproduction commands are in
[`../../design/db-schema/README.md`](../../design/db-schema/README.md) and 11. Do not use a live
database or production exports as documentation fixtures.
