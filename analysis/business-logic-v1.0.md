# Habilin business logic v1.0

**Status:** Founder-input draft, organized from the user's project description on 2026-11-23. This is not presented as an independently team-written submission. The blank course template is preserved in `templates/business-logic-v1.0.template.md`.

## Project details

- **Company/startup/team:** Undecided; ask the project owner.
- **Project code name:** Habilin (`habilin`, matching the existing repositories).
- **Short code:** HBL, a working documentation abbreviation.
- **Initial platform/framework:** Not specified in the initial idea; see the confirmed direction in v1.1.
- **Short description:** A peer knowledge platform where VSU Computer Science students share OJT experiences and preparation information.
- **Long description:** Students considering or preparing for OJT can learn from others' placement experiences without relying entirely on personal contacts or starting a conversation. The founder compared the discovery experience to RateMyProfessor. The subject is an OJT company or placement experience; individual professors and supervisors are not the proposed review targets.

## Problem and intended users

The founder reports that practical OJT information is not discussed enough and can be difficult to obtain, especially for students reluctant to approach others. This is a product hypothesis and personal observation, not a measured finding about all VSU students or introverts.

Primary users are VSU Computer Science students preparing for OJT and students with experience to share. Alumni eligibility, department verification, moderator assignment, and the exact VSU email domains are initially undecided.

## User levels

| User | Initial responsibility |
| --- | --- |
| Student reader | Discover OJT experience and preparation information. |
| Student contributor | Share their own OJT experience and advice. |
| Moderator | Proposed role to handle reports and harmful content; rules undecided. |
| Administrator | Proposed role to maintain company records and access configuration. |
| System administrator | Maintain infrastructure, access, and backups. |
| Guest | Access undecided; founder suggests entry using a VSU email. |

## Initial system requirements

1. The system shall let eligible students discover peer OJT experience information.
2. The system shall let eligible students contribute their own experience and preparation tips.
3. The system shall associate information with an OJT company so readers can compare relevant experiences.
4. The system shall use a VSU email as an access requirement; the exact authentication and eligibility checks require definition.
5. The system should offer anonymous posting, subject to the founder's decision.

## Required solution layers

The LT2 guide calls for privacy and security by design, location protection, retention limits, no per-user activity trails, aggregation thresholds, and consent for any data resale. How these apply to OJT experiences must be specified. Enforcement should use community guideline violations rather than visible user reputation.

## Initial MVP features and access

| Feature | Initial access proposal |
| --- | --- |
| Find OJT experiences | Eligible students; reader gate undecided. |
| Share OJT experience | Eligible contributors. |
| Share preparation information | Eligible contributors. |
| Anonymous presentation | Optional, pending decision. |
| Company ratings | Implied by the comparison, not yet explicit in the initial description. |

## Open decisions

Numerical ratings, anonymous versus named posting, the reading gate, platform/framework, precise eligibility, moderation, privacy boundaries, and the company/team name need explicit decisions. `analysis/business-logic-v1.1-proposed.md` records the review and `analysis/business-logic-v1.1.md` records subsequent user choices without silently treating all proposals as approved.
