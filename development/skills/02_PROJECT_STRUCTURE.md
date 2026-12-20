# 02 — Project structure

**Purpose:** Locate real repositories and planned artifact homes.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

## Verified initial layout

```text
habilin-ecosystem/             # local parent; not a Git repository
  habilin-specs/README.md      # independent Git repository
  habilin-web/README.md        # independent Git repository
  habilin-api/README.md        # independent Git repository
  habilin-android/README.md    # independent Git repository
```

This task adds parent/repository `AGENTS.md` files and this `development/skills/` folder.
The LT2 task also prepares source guides, business logic, planning evidence, and
schema files in `habilin-specs`; consult their own status before using them.

## Placement and names

- Put shared specifications in `habilin-specs`, because code repositories should
  not accumulate conflicting copies of shared requirements.
- Put future client code in the matching client repository and API code in
  `habilin-api`; no source-directory convention exists yet.
- Keep repository names lowercase kebab-case with the `habilin-` base. The
  Android repository is `habilin-android`, regardless of `-app` wording in the
  uncustomized course template.
- Use the numbered skill filenames already listed in 00 so cross-references
  remain stable. Do not renumber documents to insert a topic.
