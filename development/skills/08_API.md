# 08 — API

**Purpose:** State the API boundary and identify contracts still to be designed.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

## Verified inventory

There are no routes, validators, response envelopes, middleware, API versions,
or authentication integrations at the inspected commit. FastAPI is the
user-selected backend direction, with no implementation installed yet. No example route in this
handoff is an implemented endpoint.

## Intended boundary

The API mediates client requests and Supabase PostgreSQL access. Future routes
must enforce account eligibility and action permissions on the server; hiding a
button cannot enforce authorization. Anonymous community content must not return
its private author/account linkage (09).

## Adding the first endpoint

1. Confirm its user flow, role, inputs, and privacy fields in the approved
   requirements. *Miss →* the endpoint can implement a discarded product option.
2. Define request validation, response fields, status/error behavior, and auth
   requirements in a versioned contract before connecting both clients (04).
3. Implement it in `habilin-api` using the selected framework and record the real
   route and validator paths here.
4. Test permitted and denied requests and verify the serialized response omits
   internal `id`, secrets, and private authorship fields (11).
5. Update the inventory with the exact route, method, auth rule, and code path.

Common future risks: trusting client-supplied owner UUIDs, returning raw database
rows, accepting `vsu.edu.ph` without verified Google identity, inferring student
status from an email local part, and treating a public
anonymous label as sufficient privacy. These are review concerns, not observed bugs.
