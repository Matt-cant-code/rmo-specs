# Habilin business logic v1.1: proposed revisions

**Reviewed:** 2026-11-23. **Input:** v1.0 and the founder's clarification replies. **Purpose:** close the minimum gaps needed for an implementable MVP. This is a decision proposal, not proof that the application already exists.

## Positioning and draft title

**Development of a Web-based OJT Experience, Preparation, and Company Rating Platform using React, FastAPI, and Supabase for VSU Computer Science Students.**

Habilin helps students choose and prepare for OJT using peers' first-hand company experiences. Its value is practical information available without a personal introduction. It is a student-run information source; it does not certify a company, arrange placements, or speak for VSU.

## Review and decisions

| ID | Gap in v1.0 | Proposed revision | Decision status |
| --- | --- | --- | --- |
| D01 | Rating scope unclear | Include experiences, preparation tips, and numerical **company** ratings in the MVP. | User confirmed. |
| D02 | Reader access unclear | Require VSU sign-in to read and contribute. Guests see only the introduction, guidelines, and sign-in. | User confirmed. |
| D03 | Anonymous idea tentative | Let the author choose anonymous or named presentation on each post. | User confirmed. |
| D04 | No platform or stack | Web MVP: React + TypeScript, FastAPI, Supabase PostgreSQL/Auth. Keep the Android repository for later work. | User accepted the suggested stack and web-first scope. |
| D05 | Department and account rules unclear | Validate Google identity and an exact approved VSU domain on the server. Use the exact `vsu.edu.ph` domain; no department or enrollment claim follows from the mailbox format. | User confirmed `vsu.edu.ph` and acknowledged that CS affiliation cannot be verified; access is domain-based. |
| D06 | Numerical scale unspecified | One overall integer rating from 1 to 5 per live author/company experience; allow editing instead of repeated votes. Show an average and count only when at least five distinct contributors qualify. | User confirmed the scale, one editable review per contributor/company, and average after five contributors; five is not a legal requirement. |
| D07 | Anonymous ownership could leak | Store ownership privately. Anonymous entries have no public account identifier, author history, or stable pseudonym. Named entries use a per-post display-name snapshot. | Proposed privacy design. Authorized moderation can still resolve ownership. |
| D08 | Unsafe publication/edit flow | New entries and edited published entries enter review; an authorized moderator publishes or rejects with a reason. Reports enter a private queue. | User confirmed moderator review before publication/revision; staffing and detailed enforcement defaults remain open. |
| D09 | Company duplication | Contributors choose an approved company; administrators maintain a small company directory from support requests. Store a broad city/region, not precise student locations. | Proposed MVP boundary. |
| D10 | Undefined retention | Review pending/rejected submissions after 90 days, report records after 180 days, and archived rows after 30 days; minimize/delete unless a documented need requires retention. | Proposed periods, subject to privacy review; not statutory deadlines. |
| D11 | Weak access definitions | Separate infrastructure operations, application administration, moderation, and student contribution. Role assignment is server-controlled. | Proposed responsibilities. |
| D12 | Adoption untested | Validate with a few CS students preparing for or completing OJT; measure whether they can find useful advice without direct outreach. Do not assert proven demand. | Proposed validation activity. |

## Keep the MVP small

Use one structured experience per author/company with an overall rating, experience narrative, preparation tips, broad internship role, and optional broad completion period. Search/filter by company and broad location. Reuse one post for advice and ratings.

Defer direct messages, comments, social followers, public contributor scores, leaderboards, recommendation AI, live location, document uploads, placement applications, company sales accounts, paid rewards, employer replies, and Android implementation. There is no data resale or advertising in the proposed MVP.

## Decision record

The owner selected D01-D04 in chat. The owner subsequently confirmed D05: `vsu.edu.ph` is the access domain, with no verified CS affiliation, and selected Gleam as the team name. The owner also confirmed D06 and the review-before-publication portion of D08. The remaining detailed defaults make the database concrete and reviewable; silence is not recorded as approval. The v1.1 working document clearly distinguishes these defaults from confirmed choices. Revise the schema with the requirements if any default changes.
