# 05 — Debugging playbook

**Purpose:** Diagnose the current workspace and leave space for real runtime symptoms.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

## Logs and symptoms

There are no application/server logs, configured log destinations, error codes,
or reproducible runtime symptoms at the inspected commits. No frequency-ranked
cause list is justified. Record real symptoms and evidence as code appears (06).

## Available diagnostics

Run these from the parent workspace, replacing the repository only with one of
the four actual child names:

```sh
git -C habilin-specs status --short
git -C habilin-specs log -5 --oneline
git -C habilin-specs diff --check
rg --files --hidden -g '!.git' habilin-specs
```

If a Git command reports `fatal: not a git repository (or any of the parent
directories): .git` from the parent folder, use `git -C <child-repository>`.
The parent is not a Git repository; running Git there cannot inspect all four.
*Miss →* an empty or failed parent check may be mistaken for clean child repos.

For future application defects, record the exact safe error text, affected
version, reproduction, evidence, and diagnostic command in INBOX. Avoid tokens,
emails, and private post content. See 09 for the privacy boundary.
