# 16 — Engineering principles

**Purpose:** Record the evidence standard for this planning-stage project.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

No production-proven Habilin engineering principles can be inferred from the
README-only history. The following are working rules for keeping this handoff
accurate; promote later practices only with evidence and the user's decision.

1. **Label a proposal before it becomes a requirement.** The user explicitly
   described ideation, then selected the directional MVP choices. Without
   decision labels, unreviewed detailed defaults can be mistaken for approval. Evidence: user request; see 01.
2. **A generated artifact is not an executed system.** The initial commits
   contain no code or tests. Without this distinction, an SQL file or planned
   API can be reported as a working deployment. Evidence: 06, 07, 11.
3. **Inspect every repository that a claim covers.** This parent has no Git
   repository and its four children have independent histories. Without separate
   checks, a clean parent check or one successful push can hide another repo's
   state. Evidence: actual layout and remotes in 02 and 13; see 10 and 14.
4. **Preserve the reason and the evidence together.** A rule without a verified
   source can teach future contributors an invented incident. The inspected
   history contains no incident to reconstruct. Evidence: 06 and the supplied
   handoff standard; contribute through INBOX.

No source story is invented to justify these rules. Later proven principles
should cite the numbered incident, affected code, or user decision and append
after this closing rule: trust the code over any document, including this one.
