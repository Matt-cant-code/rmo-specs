# 14 — Developer workflows

**Purpose:** Provide usable planning recipes for the current workspace.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

## Setup and orientation

1. Open the existing `habilin-ecosystem` parent in the editor; it contains four
   independent clones (02). No application setup command exists yet.
2. Read the parent and repository `AGENTS.md` files and the shared Git guide.
3. Inspect each affected repo with `git -C <repo> status --short` and
   `git -C <repo> diff`; preserve unrelated changes. *Miss →* someone else's
   uncommitted work can be overwritten or published accidentally.
4. Read the business logic's decision status before implementation (01, 15).
5. Add what surprised you to `INBOX.md`.

## Change a requirement or schema proposal

1. Identify the accepted requirement and proposed revision explicitly.
2. Update the related planning artifacts together (04); do not claim deployment.
3. For SQL changes, follow the schema version convention and use a disposable
   database for meaningful execution checks (07, 11).
4. Run document/SQL checks appropriate to the actual change and report exact
   validation limits. *Miss →* generated output can be mistaken for tested behavior.
5. Add what surprised you to `INBOX.md`.

## Prepare coordinated Git publication

1. Inspect all four repos and separate task changes from unrelated work.
2. Review final diffs and run relevant checks before any publication (11).
3. Make concise commits using the shared guide and the human's configured
   identity; do not add an AI author (03).
4. Push each intended repository without force and verify each result. Independent
   repos do not support one atomic cross-repository push (10). *Miss →* partial
   remote publication can be reported incorrectly as all-or-nothing success.
5. Record affected commit IDs and any failed repo; do not create release tags
   merely to complete planning work.
6. Add what surprised you to `INBOX.md`.
