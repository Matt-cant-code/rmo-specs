# 01 — Architecture

**Purpose:** Understand the intended components and the verified implementation boundary.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

## Model

Habilin, by team Gleam, is a planned peer knowledge platform intended for VSU
Computer Science students who
share OJT experiences, preparation information, and numerical company ratings. The existing workspace reserves
four repositories: specifications, web, API, and Android. Only README files exist
at the inspected commits; there is no running system or established data flow.

| Component | Intended owner / boundary |
|---|---|
| `habilin-specs` | Requirements, evidence, database design, shared knowledge |
| `habilin-web` | Web interface and user-facing compliance controls |
| `habilin-api` | Application authorization and mediation with Supabase PostgreSQL |
| `habilin-android` | Deferred Android client; outside the selected web MVP |

Proposed flow: a verified account uses a client, the API authorizes an action,
and the database stores or returns permitted data. Private authorship must stay
outside community-facing responses for anonymous posts (see 09).
This is a design direction, not a verified API contract.

### Decision: Preserve the four-repository workspace (2026-11-23, project owner)
**Status:** accepted (existing workspace and LT2 structure).
**Context:** LT2 assigns a separate repository to each component.
**Choice:** Keep specifications, web, API, and Android in their current folders.
**Alternatives:** A single repository; not selected in this workspace.
**Consequences:** Changes may span repositories and require independent verification (04).

### Decision: Product scope and implementation stack (2026-11-23, project owner)
**Status:** accepted (directional choices; detailed defaults remain proposed).
**Context:** The user selected options during LT2 deliberation.
**Choice:** React/TypeScript web MVP, FastAPI, Supabase PostgreSQL; verified
Google sign-in with an active `vsu.edu.ph` mailbox for reading/posting; per-post anonymous/named choice; experiences, preparation
tips, and numerical company ratings. Android is deferred. CS is the intended audience, not a verified department or
enrollment status. No email-local-part student-ID rule is permitted.
**Alternatives:** Experiences without ratings, public reading, anonymous-only
posting, and an Android MVP were considered through the offered choices.
**Consequences:** Draft detailed schema and contracts for this direction; record
remaining defaults explicitly before implementation. The owner also confirmed
one editable live review per contributor/company, 1–5 overall rating, moderator
review before new/edited publication, and company average after five contributors.
The threshold suppresses summary fields only; individual ratings remain readable.

## Inherited tradeoff and ranked debt

1. Detailed defaults remain under review: premature code could encode an
   unaccepted enforcement, staffing, or retention rule. Rating scale, one live
   editable review, moderation before publication/edit, and average after five
   are confirmed. CS/enrollment verification is outside the mailbox gate.
2. No implementation or automated checks: design claims cannot be runtime claims.
3. Four repositories require coordinated changes: a push across them is not one
   atomic Git transaction; record per-repository outcomes (10, 14).
