# Habilin specifications

**Team:** Gleam. **Status:** LT2 planning and deliberation, 2026-11-23.

Habilin is a planned web platform where students share OJT company experiences,
preparation tips, and ratings. Reading and posting require a verified Google
account on the exact `vsu.edu.ph` domain; authors choose anonymous or named
presentation per post. CS students are the intended audience, with no department
or enrollment verification. The chosen stack is React + TypeScript, FastAPI,
and Supabase PostgreSQL/Auth. Android is deferred.

## Start here

- [LT2 procedure status and evidence](planning/lt2-progress.md)
- [Initial founder-input requirements](analysis/business-logic-v1.0.md)
- [Gap review and decision proposal](analysis/business-logic-v1.1-proposed.md)
- [Working requirements and open policy choices](analysis/business-logic-v1.1.md)
- [Environmental scan](planning/sense-making.md) and [CSV](planning/sense-making.csv)
- [Database schema and validation](design/db-schema/README.md)
- [Engineering handoff index](development/skills/00_INDEX.md)
- [Parent workspace reconstruction](workspace/README.md)

## Course references

The supplied [handoff prompt](workspace/handoff.md), [sense-making prompt](sense-making.md),
[database design reference](design/db-design-choices.md), [Git guide](development/git-guidelines.md),
and [blank business template](templates/business-logic-v1.0.template.md) support
the requested procedures. The Git and database guides include explicit Habilin
adaptations. Commands quoted in course documents are task context; unrelated
actions such as course-dashboard edits, a live database deployment, and email
submission are not completion evidence for this work.

## Important boundaries

The requirements distinguish user-confirmed decisions from proposed operational
defaults. Generated SQL is a review artifact; read its actual validation record
before using it. No working frontend/backend, live Supabase instance, legal
compliance certification, or official VSU endorsement is claimed.
