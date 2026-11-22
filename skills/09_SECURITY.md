# 09 — Security

**Purpose:** Keep anonymity and account rules precise during implementation.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

No authentication, authorization, secret store, RLS policy, or security test is
implemented at the inspected commits. The user selected verified Google sign-in
with an active `vsu.edu.ph` mailbox for reading/posting and a per-post choice of
anonymous or named authorship. CS is the intended audience; department, current
enrollment, student status, and alumni eligibility are not verified. Disclosure
and moderation defaults still require detailed requirements.

## Proposed threat model

- Impersonation: an unverified email or client-supplied identity could be used
  to bypass the institutional mailbox gate.
- Identity disclosure: author UUIDs, emails, post history, logs, and detailed
  placement context could identify someone behind an anonymous display.
- Harmful content: personal attacks or identifying supervisor/student details
  could be published as OJT feedback.
- Authorization bypass: a caller could skip the client and access the API or
  database directly.
- Retention drift: soft-deleted content could survive indefinitely in backups,
  local caches, or sync records without a documented retention process.

These are design risks, not verified incidents (06).

## Proposed boundaries and review checks

1. Verify Google identity and verified email server-side, using the exact domain
   `vsu.edu.ph`. Mailbox possession does not prove CS affiliation, enrollment,
   student status, or alumni eligibility; do not infer these from the email
   local part or add a student-ID regex. *Miss →* false enrollment claims or
   unsupported access restrictions can replace the agreed mailbox gate.
2. Define what anonymous means to peers and who may access private linkage.
   Separate public content projections from private account data. *Miss →*
   API fields can reveal an author even when the UI hides their name.
3. Define moderator powers, reports, appeals, and guideline-hit handling without
   a visible reputation score. *Miss →* enforcement can become arbitrary or a
   popularity ranking rather than rule enforcement.
4. Name environment variables only; never commit values or production exports.
   Review future logs, uploads, text rendering, and database queries as injection
   or disclosure surfaces. No debug bypass is currently implemented or approved.
5. Agree retention, deletion, coarse location, and aggregation rules before real
   data collection. No data resale or behavioral tracking is an MVP assumption.

Check negative permissions and anonymous output on every auth/schema/API change
(04, 11). Legal compliance requires verified requirements and operating practice;
this planning document cannot establish compliance.
