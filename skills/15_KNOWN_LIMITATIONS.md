# 15 — Known limitations

**Purpose:** Rank gaps most likely to surprise the next contributor.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

| Rank | Verified gap / consequence |
|---|---|
| 1 | The initial repos contain only README files. There is no functioning product. |
| 2 | Detailed defaults remain proposed. The selected direction is a React/TypeScript/FastAPI/Supabase web MVP, VSU-gated reading/posting, optional named/anonymous posts, ratings, and deferred Android. |
| 3 | The confirmed gate is verified Google identity with an active `vsu.edu.ph` mailbox. CS, enrollment, student status, and alumni eligibility are unverified; no local-part student-ID regex is allowed. |
| 4 | SQL access/moderation gates are locally tested; real Google/Supabase integration, application enforcement, retention automation, and operational privacy review remain unfinished. |
| 5 | Local PGlite execution passed 51 checks; no hosted database was provisioned or migrated. |
| 6 | Local SQL checks exist (11); no application tests, CI, deployment, runtime logs, performance measurements, or release recovery procedure exists. |
| 7 | Parent-level originals are outside Git. The specs workspace-evidence copies preserve them for publication; keep copies synchronized if originals change. |
| 8 | Four pushes are separate operations; an all-or-nothing cross-repository transaction is unavailable. |

New LT2 artifacts are proposals or evidence according to their own headers; do
not treat this initial-history note as a claim that such files will never exist.
Refresh the confidence note when implementation changes these gaps.

## Deferred features and redesign candidates

Android is deferred beyond the selected web MVP. Ratings and per-post
named/anonymous choice are included; reading and posting require verified Google
identity with an active `vsu.edu.ph` mailbox. Team Gleam is confirmed.
The owner confirmed one editable live review per contributor/company, an
overall 1–5 rating, review before publication/revision, and displayed company
average after five contributors. Individual ratings remain enumerable; this is
not statistical privacy. Detailed enforcement, staffing, retention, and offline
behavior remain explicit design defaults for review. No application components or production incidents exist to rank for redesign.
Prioritize hosted integration and the agreed privacy/authorization boundary
before application redesign work (01, 09).
