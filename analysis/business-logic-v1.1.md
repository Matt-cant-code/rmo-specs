# Habilin business logic v1.1

**Date:** 2026-11-23. **Status:** Working requirements baseline integrating the founder's confirmed MVP direction. The founder also confirmed the 1-5 scale, one editable review per contributor/company, moderator review before publication/revision, and averages after five contributors. Other operational defaults explicitly marked below remain proposals. No application, live database, institutional endorsement, or deployment is implied.

> Development of a Web-based OJT Experience, Preparation, and Company Rating Platform using React, FastAPI, and Supabase for VSU Computer Science Students.

## Project details

| Item | Value |
| --- | --- |
| Company/startup/team name | Gleam (confirmed by the founder). |
| Project code name | Habilin; repository base `habilin`. |
| Working short code | HBL. |
| Platform | Web MVP; Android implementation deferred. |
| Frontend | React + TypeScript. |
| Backend | FastAPI; authenticated API mediates access to Supabase PostgreSQL. |
| Identity provider | Supabase Auth with Google Sign-In; server validates a verified email on the exact `vsu.edu.ph` domain. |
| Primary audience | VSU Computer Science students preparing for or sharing their OJT experience. Access verifies a VSU account, not department, current enrollment, or alumni status. |

**Short description:** A VSU member platform for sharing OJT company experiences, preparation tips, and ratings, with anonymous or named presentation per post.

**Long description:** Habilin makes practical OJT knowledge discoverable without requiring students to already know someone who has completed a placement. Students can read structured peer accounts, compare company experiences, and prepare their own applications and skills. Contributors describe their own experience and rate the company, while retaining control over how their name appears. Experiences are subjective and do not establish official company quality, VSU approval, or guaranteed placement outcomes.

## Scope, assumptions, and outcomes

**Confirmed by the founder:** include experiences, preparation tips, and company ratings; require VSU sign-in to read and post; allow anonymous or named posts; use the web stack above and defer Android; use Gleam as the team name and `vsu.edu.ph` as the exact email domain.

**Also confirmed:** one editable experience/rating per contributor/company, an overall 1-5 scale, moderator review before posts/revisions appear, and company averages shown only from five contributors.

**Proposed operational defaults:** retention periods, administrator responsibilities, detailed report handling, and company administration. These support the draft schema and remain reviewable. The founder acknowledged that the platform cannot verify CS affiliation. The access gate therefore admits eligible verified `vsu.edu.ph` accounts without asserting department or current enrollment. CS remains the intended audience, not a verified authorization attribute. Do not infer identity, year level, semester, or eligibility from the email local part. Empty or disabled domain configuration must fail closed.

**Success hypothesis:** eligible students can find useful company-specific OJT preparation information without first requesting a personal introduction. Interview and usability evidence is still needed; the founder's observation is not a prevalence statistic.

## User levels

| Level | Responsibilities and boundaries |
| --- | --- |
| A. System administrator | Operates infrastructure, secrets, backups, recovery, and database migrations. Operational access is privileged and audited only as needed. |
| B. Administrator | Maintains approved company records, domain configuration, account restrictions, and moderator assignments through server-controlled operations; includes moderation responsibilities. No client may grant itself a role. |
| C. Moderator | Reviews submissions and reports; publishes, rejects, or hides content using community guidelines and a reason. May request ownership resolution through an authorized database operator for justified moderation; routine queues omit ownership links; anonymity is toward ordinary readers. |
| D. Member/contributor | An authenticated eligible VSU account. Reads published content, submits and manages its own experience, and reports content. Reading never requires submitting a review. |
| E. Guest/ineligible account | Sees the introduction, privacy notice, guidelines, and sign-in/access-denied information. Cannot read experiences, tips, or company ratings. |

The same person may hold administrative responsibilities, but privileges are explicit. Administrative access does not make private information suitable for public display. Moderators must not review their own submissions under the proposed workflow.

## System requirements

1. **Authentication:** The system shall authenticate using Google Sign-In through Supabase Auth. The server shall validate identity, verified email, exact approved domain, and active Habilin membership (an unrestricted platform account, not proof of enrollment) before allowing content access; a client-side suffix check is insufficient. An unconfigured domain list grants nobody access. Only `vsu.edu.ph` is initially approved. Do not accept subdomains or addresses merely containing that text. CS affiliation and current enrollment are not verified; never label accounts “verified CS students.”
2. **Discovery:** Eligible members shall browse and search published experiences by approved company and filter by broad company location. Unpublished, hidden, rejected, and archived content shall be excluded from ordinary discovery.
3. **Company information:** Administrators shall maintain approved company names, broad city/region, and a short description. Entries are student knowledge records, not an official VSU partner list. Precise student coordinates and attendance locations shall not be collected.
4. **Experience contribution:** A member shall create and edit its own experience with a company, an overall company rating, first-hand experience, preparation tips, a short title, broad role, internship year, work mode (onsite/hybrid/remote), and the chosen author presentation. These structured fields are implementation defaults for review, not department or identity verification. Required fields, maximum lengths, and forbidden personal/confidential information shall be validated by the server.
5. **Rating integrity:** A rating shall be a whole number from 1 (very poor overall experience) to 5 (excellent overall experience). One live experience per author/company prevents repeated votes. Only published, unarchived entries from eligible active contributors count toward an aggregate; company summary fields shall return neither exact count nor average before five distinct contributors qualify. Individual published ratings remain readable, so readers may count posts or calculate their own average; this display rule does not provide statistical anonymity. Read individual experiences as subjective accounts even when no aggregate is available.
6. **Author presentation:** Each submission shall support anonymous or named presentation. Anonymous reads shall omit private owner identifiers, emails, stable aliases, and author-history links. Named reads shall show only the approved per-post display name, never the email. Named presentation is voluntary, and anonymous presentation does not guarantee protection from inference in a small cohort.
7. **Publication workflow:** A new experience shall enter `pending` review. A moderator other than its author shall publish or reject it with a reason. Editing a published or rejected experience shall return it to pending and withdraw the previous public version until review; this avoids bypassing moderation. Hiding and archiving shall remove the experience from discovery and aggregates.
8. **Reporting:** A member shall report an experience using a category and concise details. A private queue shall support moderator resolution and a reason. Reporters and reports shall not be publicly exposed. A moderator shall not resolve a report about their own experience. Reports and policy violations shall not create visible reputation scores.
9. **Ownership and authority:** Members shall access their own submission state, edit/archive their own experience, and never change another author's content, eligibility, moderation decision, or role. Account identifiers and server numeric IDs shall not be exposed in reader responses. The database shall enforce boundaries even if a client bypasses the UI.
10. **Privacy and deletion:** The system shall explain public presentation, privileged access, purpose, retention, and request channels before contribution. Members shall be able to withdraw content and request account-data deletion. Auth account deletion, private ownership cleanup, backups, and database tombstones require a documented coordinated process; soft deletion alone is not erasure.
11. **Reliability:** Writes that publish content, resolve reports, change membership, or change roles shall require an authenticated online server operation. Client UUIDs and tombstones preserve compatibility with the course database conventions. Full offline browsing/synchronization and an Android client are deferred; private moderation and identity data must never be synced to ordinary clients.
12. **Accessibility and guidance:** The web interface shall provide keyboard operation, clear field labels, useful empty/error states, and a short writing guide: discuss the company and personal learning; omit classmates' and supervisors' personal information, private contacts, confidential documents, and precise personal whereabouts.

## Main user flows

1. **Read:** Open the landing page, sign in, pass the eligibility gate, search for a company, and read published experiences and preparation tips. A signed-in ineligible user receives an access explanation, not private content.
2. **Contribute:** Select an approved company, enter the structured experience/tips and company rating, choose anonymous or named presentation, review the disclosure notice, and submit for review. If a company is missing, request its addition through the stated support channel; a separate company-suggestion workflow is deferred.
3. **Review:** A moderator reviews an entry against the community guidelines, publishes or rejects with a reason, and avoids reviewing their own entry. The author can see the state and revise a rejection.
4. **Edit/withdraw:** The author edits the entry, which returns to pending, or archives it, which immediately removes it from member discovery and aggregate calculations.
5. **Report:** A member reports harmful or identifying content. A moderator resolves the private report, hides violating content if appropriate, and records the minimal decision reason. Escalated or repeated violations can result in an administrator restricting membership.

## MVP features and access

| Feature | A | B | C | D | E |
| --- | --- | --- | --- | --- | --- |
| Introduction, privacy notice, guidelines, sign-in | Yes | Yes | Yes | Yes | Yes |
| Published company experiences, tips, ratings | Eligible | Eligible | Eligible | Yes | No |
| Submit/manage one's own experience | Eligible | Eligible | Eligible | Yes | No |
| Choose anonymous/named presentation per post | Eligible | Eligible | Eligible | Yes | No |
| Report an experience | Eligible | Eligible | Eligible | Yes | No |
| Review submissions and reports | Operational recovery only | Yes | Yes | No | No |
| Maintain companies, membership, moderator assignment | Privileged operations | Yes | No | No | No |
| Infrastructure, secrets, backup and migration | Yes | No | No | No | No |

“Eligible” requires the same member gate as any student contributor; privileged operational access is a separate responsibility and must not be used as a substitute for membership.

## Required solution layers

- **Location protection:** Company city/region is enough for comparison. Do not collect student GPS, exact residential addresses, live travel, or attendance history. Broad role and period may still identify a student in a small cohort; explain this before submission.
- **Data minimization:** Keep raw identity email in Supabase Auth. Store minimal private ownership and eligibility for authorization; do not create per-user browsing, search, route, click, or movement trails. Minimum private ownership is not a public contribution history.
- **Aggregation:** Confirmed threshold of five distinct active contributors per company before displaying exact aggregate count or rating average in company summaries. Do not create demographic or location subgroups in the MVP. Individual ratings and posts can still be enumerated, allowing a reader to calculate a smaller group average. This threshold controls displayed summaries; it does not anonymize free text or prevent inference.
- **Retention:** Proposed review targets: pending/rejected content after 90 days, resolved reports after 180 days, and archived/tombstone content after 30 days. Confirm actual periods, backup expiry, exceptional holds, and deletion handling before deployment. A scheduler/retention worker is required at implementation time; SQL columns alone do not enforce retention.
- **Community enforcement:** Use moderation decisions, private reports, and account restriction for guideline violations. Do not expose member scores, leaderboards, or punitive public badges. Company experience ratings describe companies, not contributor reputation.
- **No MVP data resale:** No sale of raw or derived user data, advertising profiles, or paid contribution rewards. Any future monetization decision requires a fresh purpose/privacy review and the consent requirements identified in the course guide.
- **Security:** Server validates Google identity, domain allowlist, membership, input limits, ownership, and roles. Private database tables are inaccessible to ordinary API roles. Backend credentials must never be embedded in React or a future Android app.

## Deliberately deferred

Comments, direct messages, user following, public author profiles/history, uploads, AI matching, placement applications, employer accounts/replies, rewards, advertising, real-time tracking, complete offline sync, and Android implementation.

## Decisions still needed

The founder still needs to identify the moderators and confirm the remaining operational defaults in the proposal (especially retention and staffing); D06 and review-before-publication in D08 are already confirmed. The VSU domain gate does not distinguish alumni from current students; any future narrower rule needs an actual verification method and a revised requirement. Until then this remains a working baseline and the schema is a review artifact, not an approved production migration.
