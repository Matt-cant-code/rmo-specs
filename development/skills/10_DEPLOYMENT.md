# 10 — Deployment

**Purpose:** Prevent planning artifacts from being confused with a released system.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

## Current state

No deployable code, hosting, build command, environment configuration, CI,
production database, or release bundle exists at the inspected commits. All four
repositories use `main`; none has a tag. No deployment or runtime release order
has been tested.

## Guide conventions

The shared Git guide describes `main` → `beta` → `release`, with developer checks,
QA/system testing, independent tests of a published bundle, and separate final
production approval. Do not describe `release` as automatically production-ready.
Product tag format is `<prefix>.0X.Y.00Z`, with `a`, `b`, and `rc` candidate
iterations. The customized guide records working short code `HBL` and product
prefixes `WHBL`, `BHBL`, `AHBL`, and `SHBL`. These are naming conventions, not
existing releases; the source template's fictional historical claims were removed.

No tag is due merely because LT2 files were generated. Respect the guide's Friday
17:00 local weekly cutoff, unique immutable tags, and stage gates. Do not create
GitHub Releases by confusing tags with published release entries.

## Future release checklist

1. Identify the exact approved requirements, commits, and database migration.
2. Test the migration and client/API compatibility before choosing deployment
   order. *Miss →* one component may require columns or fields not deployed yet.
3. Pass the applicable staged checks and build the exact candidate for testing.
4. Record production approval, deploy that exact candidate, verify behavior,
   and retain a tested recovery procedure. No recovery procedure exists yet.

## Multi-repository publication

A normal push cannot be atomic across four independent GitHub repositories.
Inspect and prepare all affected repos first, push without force, and record
which pushes succeeded. If a push fails, report partial publication and resolve
it without rewriting published history. See 14. Consult the LT2 task report for
actual publication outcomes.
