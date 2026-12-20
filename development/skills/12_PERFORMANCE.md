# 12 — Performance

**Purpose:** Separate future performance concerns from measured limits.

**Confidence note:** Verified initial repository commits `specs:f316900`, `api:81242ed`, `web:6278911`, and `android:3a9cc8e` on 2026-11-23 (Asia/Manila). These commits contain README files only. LT2 planning artifacts are additional to that baseline; consult their validation records. The code wins (see 16).

No workload, timings, quotas, query plans, caches, hot paths, or known hard
limits have been measured for Habilin. No deliberate inefficiency is verified.
Do not publish latency, throughput, or scaling promises based on the proposed stack.

## Future profiling priorities

1. Measure company/experience browsing and search using synthetic representative
   data after the real query paths exist. *Miss →* indexes may optimize imagined
   workloads while actual queries remain slow.
2. Verify bounded result sets and stable pagination on real query plans. Choose
   limits from measurements and usability needs, not arbitrary claims here.
3. Measure cold start, constrained connections, and any offline synchronization
   separately from server query time. *Miss →* a fast database measurement can
   hide a slow end-to-end flow.
4. Record service quotas from the selected plan and date when deployment exists;
   no plan or budget is currently selected.

Avoid collecting per-user browsing trails to measure general usage. Prefer
coarse, aggregated operational metrics consistent with the agreed privacy rules
(09). Record benchmark commands, data size, environment, and version before
calling a change a performance improvement.
