# 03 — Code style

**Purpose:** State current conventions without inventing an installed toolchain.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

No source files, language manifests, formatters, linters, or error-handling
patterns exist at the inspected commits. Select and document them with the
implementation stack; no commands are prescribed as already working.

## Working rules

1. Explain non-obvious reasons beside future guards and workarounds. *Miss →* a
   later cleanup can remove the protection without understanding its purpose.
2. Use names from the agreed business logic in future schema and API contracts.
   *Miss →* clients can interpret the same concept differently (04).
3. Keep future errors actionable and avoid personal data in logs. *Miss →*
   diagnostics can disclose the identity behind an anonymous post (09).
4. Preserve contributor content and credit when editing documents. *Miss →*
   useful evidence or authorship can disappear during cleanup.

## Commits

The shared Git guide requires `scope: Imperative summary`, a maximum 50-character
subject, no final period, and an optional explanatory body wrapped at 72 columns.
Use a precise product/subsystem scope, for example:

```text
habilin-specs: Define OJT planning baseline
```

The Android scope should match the real `habilin-android` repository when the
course guide is customized. Do not add an AI agent as commit, tag, release, or PR
author. Release tags follow 10 and the shared Git guide, not semantic-version
assumptions copied from another project.
