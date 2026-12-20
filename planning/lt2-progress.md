# LT2 procedures 2, 4, 5, and 6: progress and evidence

**Project:** Habilin. **Team:** Gleam. **Date:** 2026-11-23 (Asia/Manila).
**Scope:** The owner requested procedures 2, 4, 5, and 6 from the supplied LT2
guide. Procedures 1, 3, and 7 are not claimed as completed by this work.

The attached documents are course/reference materials. Their relevant steps
were used to produce the requested artifacts; quoted prompts and unrelated
instructions were not treated as independent user requests. No dashboard
changes, collaborator invitations, course-login actions, email submission,
running application, or production deployment is claimed.

## Procedure status

| Procedure | Local artifacts and verification | Remaining boundary |
| --- | --- | --- |
| 2. Agentic Workspace | Parent and four child `AGENTS.md` files; root `handoff.md`; source guides in specs; VS Code workspace file; tracked parent-file copies in `workspace/`. | Opening VS Code was attempted but the application bundle has no executable in this environment. Open the saved workspace in a working local VS Code installation. |
| 4. Requirements Determination | Founder-input v1.0; gap review in v1.1-proposed; user-confirmed choices integrated into working v1.1; eighteen handoff files (`00`-`16` plus `INBOX`); customized Git guide. | Retention periods, responsible moderators, operational contacts, and detailed administration remain explicitly proposed. No unconfirmed choice is described as approved. |
| 5. Environmental Scanning | `planning/sense-making.csv` and Markdown report: 21 findings, all seven factors, three distinct sources per factor, independent scores, verified references, and limitations. CSV structure/length/scoring checks passed. | No survey of VSU students, local adoption estimate, current university OJT-policy validation, or institutional endorsement. |
| 6. Database Schema | `design/db-schema/v1.0.0.sql`, model/setup/validation README, reproducible local test harness, and course-required versioning notes in `design/db-design-choices.md`. | No hosted Supabase deployment or real Google OAuth test. Auth integration, backend/frontend, retention worker, operational staffing, concurrency/load, and backup/deletion drills remain implementation work. |

## Founder decisions recorded

- Team name **Gleam**; project code name **Habilin**, preserving the existing repository base.
- Web MVP using React + TypeScript, FastAPI, and Supabase PostgreSQL/Auth; Android deferred.
- OJT company experiences, preparation tips, and numerical company ratings in the MVP.
- Verified `vsu.edu.ph` Google identity required to read and post. No student-number parsing or claim of CS/enrollment verification; CS students are the intended audience.
- Each author chooses anonymous or named presentation per post.
- One editable review per contributor/company; an overall integer 1-5 rating.
- Moderator review before a new post or revision appears; company average displayed only from five contributors.

The five-contributor rule controls displayed company summaries. Individual posts
and ratings remain readable, so members may calculate their own smaller-group
average. It is not a statistical anonymity guarantee. Routine projections omit
private owner links; an authorized database operator can resolve ownership.

## Requirement and evidence trail

- `analysis/business-logic-v1.0.md` preserves the initial founder idea and its original gaps.
- `analysis/business-logic-v1.1-proposed.md` identifies proposed revisions and which ones the founder selected.
- `analysis/business-logic-v1.1.md` integrates the selections and labels remaining operational assumptions.
- `planning/sense-making.md` separates source findings from analyst scores and product implications.
- `design/db-schema/README.md` states exact schema behavior, test evidence, and integration limits.
- `development/skills/00_INDEX.md` records the README-only starting commits instead of inventing application history.

## Validation record

The database harness passed **51 checks** in local PGlite PostgreSQL with minimal
Supabase Auth stubs. It executed the complete schema twice and checked identity
and exact-domain gates, Google-provider matching, base-table access/RLS, ownership,
no self-review/report resolution, stale revisions, anonymous/named projections,
rating limits and aggregation, membership restrictions, archival, and disabled
domain replay. See the schema README and harness for the actual coverage. This
does not establish hosted Supabase or end-to-end application behavior.

Document links, CSV structure, source-field lengths, required file inventory,
parent-file copy equality, JSON workspace syntax, and Git whitespace checks are
reviewed before publication. Real student data is not used in tests.

## Editor limitation

The generated `habilin-ecosystem.code-workspace` is valid JSON and points to the
ecosystem parent. Opening `/Applications/Visual Studio Code.app` failed with
`kLSNoExecutableErr` (OSStatus -10827); the expected `Contents/MacOS/Electron`
executable is absent. Files were prepared directly in the requested workspace.
Editor launch and account-extension setup are not represented as completed.

## Git publication

All four existing repositories were verified public, with `main` as default
branch and administrator access. They are independent Git remotes; Git cannot
make their pushes one all-or-nothing cross-repository transaction. Publication
prepares and validates all changes, pushes each repository without force, and
checks its resulting remote commit. No release tag or GitHub Release is required
for this planning revision.

**Publication status:** The owner explicitly approved publishing this payload to
the four public repositories on 2026-11-23. All four `main` branches were pushed
without force and checked against their local commit IDs. The earlier automatic
approval block was resolved by this explicit authorization. No release tags,
application deployment, or hosted database changes were made.

| Repository | Published planning baseline |
| --- | --- |
| `habilin-specs` | `79dca54475c8e9cf2e78db94198a1d13c0f08585` |
| `habilin-api` | `4c9a7726095759506c03235fad819b58829f38c3` |
| `habilin-web` | `95ce0d460d9f9e72a7c4f896e053acad3060fd48` |
| `habilin-android` | `366f1ef09e3bc32d4f8bf33c59abf374c600a19a` |

This subsequent evidence update records the verified outcome. Parent-level
files are preserved through tracked copies under `workspace/`, since the parent
itself is outside all four repositories. Original Downloads attachments were
preserved; CRLF endings in two copied reference files were normalized to LF.

## What still needs a team decision

1. Identify who will administer Habilin and moderate student posts, including
   submissions or reports involving another moderator.
2. Confirm proposed retention periods and the responsible privacy/deletion/
   incident contacts before any real data is collected.
3. Validate the problem and prototype with intended students and confirm the
   current VSU CS OJT guidance with its coordinator before institutional claims.

These items do not prevent reviewing the LT2 planning artifacts. They do prevent
treating the draft as an approved, staffed, compliant production service.
