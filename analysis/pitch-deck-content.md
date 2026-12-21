# Habilin Pitch Deck Content & Artifact Traceability

**Project:** Development of a Web-based OJT Experience, Preparation, and Company Rating Platform using React, FastAPI, and Supabase for VSU Computer Science Students  
**Code Name:** Habilin (`HBL`)  
**Team:** Gleam  
**Deliverable:** `analysis/Pitch Deck.pptx` (16:9 widescreen, 7 slides, editable OpenXML source)  
**Baseline Status:** Planning, modeling, and local SQL schema validation stage (not a deployed runtime).

---

## Visual & Typography Baseline (LE3 Compliant)

- **Primary Font (Sans-Serif):** `Arial` *(pre-installed across macOS, Windows, PowerPoint, Keynote, and Google Slides for consistent metrics and zero fallback reflow)* — used for titles, headings, key callouts, and body key points.
- **Secondary Font (Serif):** `Georgia` — used for the deck tagline and editorial hypothesis emphasis.
- **Strict LE3 Font Sizes Enforced Programmatically Across All 7 Slides:**
  - **Slide Titles:** `34–40 pt`, bold (`40 pt` on Slide 1, `34 pt` on Slides 2–6, `36 pt` on Slide 7 — all single-line)
  - **Tagline:** `20–22 pt` Georgia italic *(within `18–24 pt`)*
  - **Section / Card Headings & Stat Callouts:** `24–32 pt`, bold
  - **Body & Key Points:** `18–20 pt` *(no body text below `18 pt`; `<a:noAutofit/>` set to prevent silent shrinking)*
  - **Footnotes / Source Citations / Slide Numbers:** `10.5 pt` *(within `10–12 pt`)*
- **Layout Safeguards:** One combined text frame per card (preventing intra-card collisions), concise key points instead of paragraphs, and TrueType metric verification with safety margins to eliminate card overflow.
- **Color Palette:** Deep Navy (`#0F172A` / `#172554`), Royal Blue (`#1D4ED8`), Emerald Teal (`#0F766E` / `#047857`), Slate Body (`#334155`), Clean Surface (`#F8FAFC` / `#FFFFFF`), Alert Accent (`#B91C1C` / `#D97706`).

---

## Slide-by-Slide Content (Required 7-Slide Order)

### Slide 1 — Project Name, Tagline, and Team Contact
- **Eyebrow (18 pt, bold):** `TEAM GLEAM · CSCI 135 SOFTWARE ENG. I`
- **Title (40 pt, bold):** `Habilin`
- **Tagline (22 pt, Georgia italic):** *Practical peer OJT knowledge for VSU Computer Science students—structured, moderated, and privacy-aware.*
- **Key Points (18–20 pt):**
  - Web-Based OJT Experience, Preparation & Company Rating Platform
  - **Contact:** `bucol.matthewgeralda@gmail.com`
- **MVP Snapshot Card (24 pt heading, 18 pt points):**
  - **Intended Audience:** `VSU CS (vsu.edu.ph)`
  - **Planned Stack:** `React · FastAPI · PG`
  - **Verified Data Core:** `51/51 PGlite Checks`
- **Footnote (10.5 pt):** `Planning & schema validation baseline (2627S1) — Habilin by Team Gleam.`
- **Speaker Notes:** Introduce Habilin as a student-led initiative by Team Gleam designed to make real OJT placement advice discoverable without needing personal connections—while keeping student access free and privacy-first.

---

### Slide 2 — Problem
- **Title (34 pt, bold):** `The Problem: Informal OJT Knowledge Gaps`
- **Three Large Verified Stat Cards (32 pt stat, 24 pt head, 18 pt key point):**
  - **+12.6% · More Callbacks** — Higher callbacks via OJT *(Baert et al., 2021)*.
  - **39% · PH Attrition** — Weak industry ties hurt *(EDCOM 2, 2025)*.
  - **Skills Gap · Youth Mismatch** — Youth job transition gap *(World Bank, 2023)*.
- **Two Spacious Key-Point Cards (24 pt heads, 18 pt points):**
  - **Campus Access Bottleneck:** CHED-mandated OJT tips mostly stay trapped in private chats and referrals. *Hypothesis: local VSU prevalence awaits Year 1 pilot survey.*
  - **Why Current Channels Fail:** Public review sites lack campus gating and student OJT prep tips. Group chats bury tips and lack moderation, RA 10173 & RA 10175.
- **Footnote (10.5 pt):** `Sources: Sense Making (Baert et al., 2021; EDCOM 2, 2025; World Bank, 2023; CHED CMO 104; RA 10173; RA 10175) & Business Logic v1.1.`
- **Speaker Notes:** Emphasize that internships directly improve graduate job callbacks, yet practical host-company preparation knowledge remains locked behind informal networks. Acknowledge transparently that local VSU prevalence will be measured during the Year 1 pilot.

---

### Slide 3 — Solution
- **Title (34 pt, bold):** `The Solution: Habilin Web MVP`
- **Left Column — 4 Feature Cards (24 pt heads, 18 pt key points):**
  - **Verified Campus Gate:** Server-checked Google Sign-In on `vsu.edu.ph`.
  - **Structured OJT Insights:** 1 editable review, prep tips & 1–5 rating per host.
  - **Moderation & Privacy:** Non-author pre-review & 5-contributor threshold.
  - **Verified Database Core:** PostgreSQL v1.0.0 RLS passed 51/51 PGlite checks.
- **Right Column — Embedded Visual & Scope Strip:**
  - Conceptual Web MVP UI Mockup (`slide3_ui_mockup.png`, explicitly labeled illustrative planned interface).
  - **Web MVP Scope (`18 pt`):** `125 UFP · 8 URs · 14 FRs` — `React · FastAPI · Supabase (Android deferred)`.
- **Footnote (10.5 pt):** `Sources: Business Requirements (8 URs / 14 FRs), Use Case Model (8 UCs / 11 sub-UCs), DB Schema v1.0.0 (51 checks). UI mockup is illustrative.`
- **Speaker Notes:** Walk through the conceptual UI mockup: students search curated companies, read structured prep tips, see averages only once 5 distinct active contributors qualify, and post anonymously or named with every new or edited post moderated before publication.

---

### Slide 4 — Market Opportunity
- **Title (34 pt, bold):** `Market Opportunity: VSU to Philippine HEIs`
- **Top Key Metric Strip (18 pt label, 28 pt value, 18 pt key point):**
  - **Year 1 Beachhead:** `Free VSU Pilot` — Free campus validation
  - **Years 2–4 SOM:** `4 → 12 Depts` — +4 partner HEI depts/yr
  - **Years 5–10 SOM:** `16 → ~20 Depts` — 5% annual growth rate
- **Bottom Left Visual:** Conservative Institutional Adoption Ramp Chart (`slide4_som_ramp.png`).
- **Bottom Right — 2 Takeaway Cards (24 pt heads, 18 pt points):**
  - **Policy Tailwind:** CHED CMO 104, RA 11927 & RA 12063 drive OJT readiness.
  - **Multi-Campus Ready:** Admin `allowed_email_domain` onboards partner HEIs cleanly.
- **Footnote (10.5 pt):** `Sources: Feasibility Analysis (Conservative 5% growth); Sense Making. Flagged: VSU count & national CHED TAM/SAM open.`
- **Speaker Notes:** Be transparent about SOM: instead of inventing a massive TAM, our Feasibility Analysis models an ultra-conservative SOM starting with a free VSU pilot in Year 1 and scaling to 4–20 partner Philippine HEI computing departments through Year 10.

---

### Slide 5 — Business Model
- **Title (34 pt, bold):** `Business Model: Institutional Licensing`
- **Left Column — 4 Economic Cards (24 pt heads, 18 pt key points):**
  - **PHP 0 for Students:** No paywalls, ads, or data resale—fair access.
  - **PHP 48,000 / Year:** Campus license per HEI department (Year 2+).
  - **PHP 15,000 Setup:** One-time domain & moderator onboarding fee.
  - **+PHP 232k Base NPV:** PHP 26k Y0 outlay · Surplus Y2 · Payback Y6.
- **Right Column — Embedded Visual & Guardrail Card:**
  - 10-Year Cash Flow Projection Chart (`slide5_financial_chart.png`, Conservative 5% / Default full-salary simulation).
  - **Sensitivity Guardrail & Best Case (24 pt head, 18 pt points):**
    - **Risk:** 25% slower adoption → -PHP 678k NPV.
    - **Best Tech:** Conventional → +PHP 732k NPV (Y3).
- **Footnote (10.5 pt):** `Source: Feasibility Analysis (10% discount, PHP, Conservative 5% growth, solo Technical Lead salary from Y4). Adoption is top sensitivity.`
- **Speaker Notes:** Highlight the ethical strength of B2B institutional licensing: students never pay and data is never sold, while modest institutional fees (~PHP 4k/mo per department) cover operations and full Technical Lead salary from Year 4 with an honest, positive base NPV.

---

### Slide 6 — Team
- **Title (34 pt, bold):** `Team Gleam: Lean Solo Execution`
- **Left Column — `Documented Team Model` (24 pt heads, 18 pt key points):**
  - **Solo Technical Lead:** Product, architecture, web & DB (honorarium Y1–Y3; salary Y4+).
  - **Capital Discipline:** Early full-time hires drop NPV to -PHP 736k to -PHP 5.41M.
  - **Open Gaps (Flagged):** Resumes, pilot moderators & SE II teammates await assignment.
- **Right Column — `Verified Work Delivered` (24 pt heads, 18 pt key points):**
  - **51 / 51 SQL Checks Passed:** PostgreSQL v1.0.0 RLS verified in PGlite.
  - **35 Sources + 10-Yr Model:** PESTLE + Ethical scan & PHP cash flows.
  - **8 URs · 14 FRs · 19 UCs:** Hardened MVP scope & Use Case Model.
  - **125 UFP · 177.8 SFP · 112 CFP:** Cross-validated across 3 ISO methods.
- **Footnote (10.5 pt):** `Sources: Feasibility Analysis, LT2 Progress, DB Schema README, LT4 Estimations. Flagged: resumes & moderators open.`
- **Speaker Notes:** Present Team Gleam honestly as a solo-led BSCS project with disciplined engineering execution already demonstrated in verified specs and 51 passing database security checks, plus a clear path to add moderators and SE II teammates during build and pilot phases.

---

### Slide 7 — Call to Action
- **Title (36 pt, bold):** `Next Steps: Launch the VSU Pilot`
- **Tagline (20 pt, Georgia italic):** *Turning scattered OJT stories into trusted, student-first preparation.*
- **Three Numbered Action Pillars (32 pt number, 24 pt head, 18 pt key point):**
  - **01 · Approve Baseline:** Confirm moderators, 90/180/30-day retention & privacy contacts.
  - **02 · Validate VSU CS:** Run student pilot interviews & align with CS OJT coordinator.
  - **03 · Build & Pilot Y1:** Build React + FastAPI MVP (125 UFP) & launch free VSU pilot.
- **Closing Banner (24 pt head, 18 pt contact lines):**
  - **Partner with Team Gleam to launch Habilin at VSU.**
  - `Specs Repo: https://github.com/Matt-cant-code/rmo-specs`
  - `Team Contact: bucol.matthewgeralda@gmail.com`
- **Footnote (10.5 pt):** `Habilin by Team Gleam · All claims grounded in approved habilin-specs artifacts (2627S1).`
- **Speaker Notes:** End with a clear, concrete ask: greenlight the MVP baseline and open operational decisions so Team Gleam can run student validation interviews, build the React/FastAPI MVP, and launch the free VSU CS pilot.

---

## Artifact-to-Slide Traceability Matrix

| Slide | Supporting Repository Artifacts |
| :--- | :--- |
| **1. Title & Contact** | `analysis/business-logic-v1.1.md`, `AGENTS.md`, `design/db-schema/README.md` |
| **2. Problem** | `planning/sense-making.md` (Baert et al. 2021; EDCOM 2 2025; World Bank 2023; CHED CMO 104 s. 2017; RA 10173; RA 10175), `analysis/business-logic-v1.1.md` |
| **3. Solution** | `analysis/business-logic-v1.1.md`, `analysis/business-requirements.md`, `analysis/use-case-model.md`, `design/db-schema/README.md`, `design/db-schema/v1.0.0.sql`, `analysis/project-estimation.md` |
| **4. Market Opportunity** | `planning/feasibility-analysis.md`, `planning/sense-making.md` (CHED CMO 104 s. 2017; RA 11927; RA 12063), `analysis/business-requirements.md` (UR 8) |
| **5. Business Model** | `planning/feasibility-analysis.md`, `analysis/business-logic-v1.1.md` (no student paywall / no data resale / no ads) |
| **6. Team** | `planning/feasibility-analysis.md` (Conservative solo `Technical Lead`), `planning/lt2-progress.md`, `design/db-schema/README.md` (51 checks), `analysis/project-estimation.md`, `analysis/project-estimation-sfp.md`, `analysis/project-estimation-cosmic.md` |
| **7. Call to Action** | `planning/lt2-progress.md` (open team decisions), `analysis/business-logic-v1.1.md` (decisions still needed), `planning/feasibility-analysis.md`, `analysis/project-estimation.md` |

---

## Explicitly Flagged Missing Evidence (Not Invented)

1. **Local VSU Prevalence & Enrollment Size (Slides 2 & 4):** No survey of VSU CS students or exact verified enrollment count has been conducted yet; the campus OJT knowledge gap is explicitly labeled a starting hypothesis.
2. **National TAM / SAM Figures (Slide 4):** No verified CHED dataset counting total Philippine BSCS/BSIT departments is stored in `habilin-specs/`; Slide 4 reports only the Feasibility Analysis SOM ramp (`4 → 16 → ~20` partner HEI departments) and flags TAM/SAM validation as open.
3. **Formal Competitor Audit (Slides 2 & 3):** Only general platform categories referenced in `sense-making.md` and `business-logic-v1.1.md` are cited; no invented competitor feature matrix or pricing is included.
4. **Team Resumes, Prior Portfolio & Moderator Roster (Slide 6):** No individual developer resumes, completed historical baseline project metrics, or confirmed moderator assignments exist in the repository yet.
5. **Live Application Screenshots (Slide 3):** Because the React/FastAPI web app is not yet implemented, Slide 3 uses a clearly labeled **Conceptual MVP Mockup** grounded directly in the approved requirements and database schema.
