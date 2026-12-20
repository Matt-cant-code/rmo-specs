# 13 — Dependencies

**Purpose:** Document what is installed and keep stack proposals separate.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

## Verified inventory

There are no dependency manifests, lockfiles, SDK declarations, or package
versions in any repository at the inspected commits. Git remotes point to
`https://github.com/Matt-cant-code/habilin-{specs,web,api,android}.git`.
These are repository addresses, not runtime dependencies.

React/TypeScript, FastAPI, and Supabase PostgreSQL are user-selected planning
choices; none is installed or configured in the inspected repositories. LT2 targets a Supabase-compatible PostgreSQL schema;
that requirement does not mean a service has been provisioned. Android
is deferred beyond the web MVP. Offline-client technology has not been selected.

## Future dependency policy

For each adopted dependency, record the real manifest/lockfile, version, purpose,
license/operating cost if relevant, and upgrade compatibility tests. *Miss →*
rebuilding later can select different behavior without a visible source change.
Document deliberate rejections only when the team actually considers and rejects
an alternative; none is verified yet.

Consult official documentation for the selected versions before implementation.
Do not install packages merely to make a planning document appear complete.
