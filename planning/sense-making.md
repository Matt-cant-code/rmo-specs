# Habilin environmental scan (LT2 Procedure 5)

**Reviewed:** 2026-11-23 (Asia/Manila). **Status:** Evidence-informed planning scan, not a survey of VSU students or an institutional approval.

This scan uses the working [business logic v1.1](../analysis/business-logic-v1.1.md): Gleam's web MVP for OJT experiences, preparation tips, and company ratings; Google/Supabase authentication with the exact `vsu.edu.ph` domain for reading and contributing; and anonymous or named presentation per post. React + TypeScript, FastAPI, and Supabase PostgreSQL are the chosen stack; Android and complete offline synchronization are deferred. Institutional email access does not establish CS affiliation or current enrollment.

The founder's observation that OJT knowledge is difficult to access through informal conversations is the starting hypothesis. No local prevalence, adoption, internship-outcome, or introversion statistics have been established. The sources below provide theory, external evidence, standards, national context, and policy constraints; their relevance to this particular student community still needs validation.

## Deliverables and method

- [sense-making.csv](sense-making.csv) contains 21 findings, three for each prescribed factor, with three distinct sources per factor and 21 distinct sources overall.
- The CSV uses the exact requested seven columns. Findings and complete plain-text APA references are double-quoted; inner quotes are escaped. Each of these two fields is at most 256 characters. The CSV file itself has no Markdown fence so spreadsheet software can open it.
- This report supplies the Markdown evidence requested by LT2 Procedure 5, the rubric, source verification notes, implications, and limits. The supplied `sense-making.md` requested CSV while the LT2 guide named a Markdown output; both artifacts are supplied.
- Source checks used publisher pages, official government/intergovernmental publications, technical standards and official provider documentation, and scholarly bibliographic databases. Search results were used to discover sources; claims were retained only when the underlying publisher, agency, or database record supported them. No secondary news or marketing source is used as the evidence for a finding.
- A single factor is assigned to each finding for the required format; some topics naturally overlap. Political rows concern policy direction and institutional responsibility; Legal rows concern specific personal-data obligations. Environmental rows concern physical operating/travel context, not an unmeasured environmental benefit of the app.
- Older works are identified by their actual publication dates and used as theory or historical context. Undated government pages use `n.d.`. The scan is not exhaustive and does not establish that a historical policy has no later amendment.

## Scoring rubric

Scores are the analyst's independent planning judgments, not values reported by the sources and not a quantitative risk model. Do not sum them.

| Criterion | Meaning | 1 | 3 | 5 |
| --- | --- | --- | --- | --- |
| Impact | Potential to reshape the proposed solution | Small design effect | Material design/scope effect | Fundamental access, trust, or privacy effect |
| Relevance | Direct connection to this platform | Indirect context | Useful contextual connection | Directly governs a core user flow |
| Uncertainty | Negative confidence in the direction or local effect | Clear direction, low ambiguity | Material transfer/local uncertainty | Direction or local effect highly uncertain |
| Urgency | Risk from delaying a response | Can wait | Address during MVP/pilot planning | Address before collecting or publishing real student data |

Scores 2 and 4 represent intermediate judgments. A low Uncertainty score does not mean low impact or urgency. For example, clear privacy obligations can have Uncertainty 1 and Urgency 5. National conditions and external studies receive limited local certainty because no VSU pilot evidence exists.

## Findings

The source identifier is this report's CSV row number and points to the bibliography below. I/R/U/Urg are Impact, Relevance, Uncertainty, and Urgency.

| ID | Factor | Key finding | I | R | U | Urg |
| --- | --- | --- | --- | --- | --- | --- |
| [F01](#f01) | Social | Learning in communities involves newcomers participating in shared practice and gradually moving toward fuller participation. | 4 | 5 | 3 | 3 |
| [F02](#f02) | Social | Across 14 studies, anonymity had a small positive average association with online self-disclosure, with substantial variation between studies. | 4 | 5 | 4 | 4 |
| [F03](#f03) | Social | Online disinhibition can involve greater self-disclosure or acting out, and anonymity is one of several interacting influences. | 4 | 5 | 3 | 4 |
| [F04](#f04) | Technological | Google requires applications restricting access by hosted domain to validate the ID token domain claim rather than rely on the sign-in request hint. | 5 | 5 | 2 | 5 |
| [F05](#f05) | Technological | WCAG 2.2 provides testable, technology-independent criteria for making web content more accessible across devices. | 4 | 5 | 2 | 4 |
| [F06](#f06) | Technological | The NIST Privacy Framework supports identifying and managing privacy risks and can be adapted across technologies, sectors, and organization sizes. | 4 | 5 | 2 | 4 |
| [F07](#f07) | Economic | Filipino families' annual expenditure averaged PHP 321,850 in 2025, while transport accounted for 6.9% of total family expenditure. | 3 | 4 | 2 | 3 |
| [F08](#f08) | Economic | The 2020 Philippines Digital Economy Report identified expensive internet access and uneven connectivity as barriers to digital participation. | 4 | 4 | 3 | 3 |
| [F09](#f09) | Economic | International internship research describes financial barriers to unpaid internships and unequal access associated with family resources. | 4 | 5 | 3 | 4 |
| [F10](#f10) | Environmental | PAGASA reports an average of about 20 tropical cyclones in the Philippine Area of Responsibility each year, with about eight or nine crossing the Philippines. | 3 | 3 | 2 | 3 |
| [F11](#f11) | Environmental | PHIVOLCS makes earthquake- and volcano-related hazard maps available through its online services and HazardHunterPH. | 3 | 3 | 2 | 3 |
| [F12](#f12) | Environmental | Climate shocks in the Philippines can disrupt economic activity, damage infrastructure, and impose disproportionate costs on poorer households. | 3 | 3 | 3 | 3 |
| [F13](#f13) | Political | CHED internship guidelines require recognized host training arrangements and treat internships as supervised practical learning with student well-being and safety safeguards. | 5 | 5 | 2 | 5 |
| [F14](#f14) | Political | The Philippine Development Plan 2023-2028 promotes lifelong learning, stronger workforce skills, and investment in digitalization. | 3 | 4 | 2 | 3 |
| [F15](#f15) | Political | The Philippine Digital Workforce Competitiveness Act calls for improved digital skills, inclusion, and collaboration among government, industry, and labor stakeholders. | 3 | 4 | 2 | 3 |
| [F16](#f16) | Legal | The Data Privacy Act requires personal information to be processed for specified legitimate purposes and retained in identifiable form only as long as necessary. | 5 | 5 | 1 | 5 |
| [F17](#f17) | Legal | The Data Privacy Act implementing rules require appropriate organizational, physical, and technical safeguards for personal data processing. | 5 | 5 | 1 | 5 |
| [F18](#f18) | Legal | NPC breach-management rules require notification within 72 hours when the conditions for mandatory personal data breach notification are met. | 5 | 5 | 1 | 5 |
| [F19](#f19) | Ethical | A randomized study of an online news community found that prior aggregate ratings biased later ratings, with positive herding effects. | 4 | 5 | 3 | 4 |
| [F20](#f20) | Ethical | The k-anonymity model protects released records by making each record indistinguishable from at least k-1 others on the relevant identifying attributes. | 5 | 5 | 3 | 5 |
| [F21](#f21) | Ethical | Contextual integrity evaluates privacy through whether information collection and distribution respect the norms of the relevant social context. | 5 | 5 | 3 | 5 |

## Product implications and boundaries

The following are planning interpretations, not additional source findings or automatically accepted requirements. The detailed operational defaults in business logic v1.1 remain proposals where marked there.

| Factor | Practical response for the current MVP | Boundary |
| --- | --- | --- |
| Social | Preserve the confirmed choice of anonymous/named posting and structured preparation content; test whether students can find useful information without personal introductions. | External anonymity evidence does not establish adoption among introverts or this cohort. |
| Technological | Validate identity and domain claims server-side, provide accessible forms and rating controls, and minimize identity exposure in responses. | Domain access is not verification of department, enrollment, or a claimed OJT experience. |
| Economic | Keep pages compact and examine preparation/budget questions in student interviews. | National household figures are not an OJT cost estimate; cost fields and paywalls are not added to the approved feature list by this scan. |
| Environmental | Use broad company location and clear interrupted-request behavior; point safety decisions toward official information. | No GPS tracking, hazard-rating feature, weather feed, or environmental-saving claim is justified. |
| Political | Explain that peer records complement official OJT guidance; confirm applicable coordinator/host rules before an institutional pilot. | No VSU endorsement, approved-host status, or government funding is implied. |
| Legal | Define purposes, retention/deletion handling, privileged access, and a responsible breach-response contact before using real data. | A generated schema and privacy statement do not themselves establish compliance. |
| Ethical | Treat company ratings as subjective, limit small-sample aggregation, and explain the limits of anonymous presentation in a small community. | The proposed five-contributor threshold does not prove k-anonymity, representativeness, or protection against narrative inference. |

## Questions for the pilot and remaining evidence gaps

1. Interview CS students preparing for OJT and students who have completed it: what decisions do they struggle with, what information is missing, and what would they share? Do not label reluctance as introversion without asking.
2. Confirm the `vsu.edu.ph` account policy with the appropriate university contact, including alumni access, provider configuration, and account lifecycle. Do not request a student roster merely to strengthen an email gate.
3. Ask the CS OJT coordinator which current requirements, host approval rules, confidentiality obligations, and complaint channels should be linked from the product. Peer ratings must not be represented as an official placement decision.
4. Confirm who moderates, how students can appeal a decision, and what identity access is actually necessary. Test whether ordinary readers can infer an anonymous author from role, timing, story, or a small cohort.
5. Test search and submission with a small prototype. Record whether students can find preparation information and understand anonymous/named presentation without forcing a contribution as the price of reading.
6. Evaluate whether enough distinct, eligible contributors exist for any proposed company aggregate. Sparse coverage may mean the useful MVP is readable experience text with no aggregate score for many companies.
7. Validate device/network conditions, retention periods, deployment costs, and the responsible data controller before implementation. No uptime, cost, speed, user-volume, or adoption target is asserted without measurement.

## Verified bibliography and evidence notes

Entries are in CSV row order. APA references use the full author lists and titles rather than invented abbreviations to meet the character limit. Technical standards and official provider documentation are included as primary implementation sources; government/intergovernmental reports, scholarly articles, and a scholarly book provide the wider evidence base. Verification notes identify the exact source category and scope used.

<a id="f01"></a>

### F01 - Social

Lave, J., & Wenger, E. (1991). Situated learning: Legitimate peripheral participation. Cambridge University Press. [https://doi.org/10.1017/CBO9780511815355](https://doi.org/10.1017/CBO9780511815355)

**Verification:** Cambridge publisher description and bibliographic record, 1991 edition. [Checked source](https://www.cambridge.org/highereducation/books/situated-learning/6915ABD21C8E4619F750A4D4ACA616CD).

**Planning interpretation:** Organize experiences around practical preparation, tasks, and lessons that incoming interns can use.

**Limit:** Theoretical account, not a measured adoption result for this university.

<a id="f02"></a>

### F02 - Social

Clark-Gordon, C. V., Bowman, N. D., Goodboy, A. K., & Wright, A. (2019). Anonymity and online self-disclosure: A meta-analysis. Communication Reports, 32(2), 98-111. [https://doi.org/10.1080/08934215.2019.1607516](https://doi.org/10.1080/08934215.2019.1607516)

**Verification:** Publisher abstract and metadata; k=14, r=.184; authors, year, volume, issue, pages, DOI. [Checked source](https://www.tandfonline.com/doi/abs/10.1080/08934215.2019.1607516).

**Planning interpretation:** Keep the confirmed per-post anonymous option and explain exactly what other students and administrators can see.

**Limit:** Correlation and study heterogeneity do not establish that anonymity will improve VSU participation.

<a id="f03"></a>

### F03 - Social

Suler, J. (2004). The online disinhibition effect. CyberPsychology & Behavior, 7(3), 321-326. [https://doi.org/10.1089/1094931041291295](https://doi.org/10.1089/1094931041291295)

**Verification:** Publisher abstract and metadata; sole author John Suler, June 2004, 7(3), 321-326. [Checked source](https://journals.sagepub.com/doi/10.1089/1094931041291295).

**Planning interpretation:** Combine optional anonymity with reporting, moderator review, and community rules from the first usable release.

**Limit:** Conceptual account does not quantify abuse rates for Habilin.

<a id="f04"></a>

### F04 - Technological

Google. (2026, November 19). OpenID Connect. Google for Developers. [https://developers.google.com/identity/openid-connect/openid-connect](https://developers.google.com/identity/openid-connect/openid-connect)

**Verification:** Official documentation; token validation and hosted-domain sections; page last updated 2026-11-19. [Checked source](https://developers.google.com/identity/openid-connect/openid-connect).

**Planning interpretation:** Enforce the approved VSU domain on the server after token verification; confirm the actual institutional domain before deployment.

**Limit:** Institutional email control alone does not prove current enrollment, CS affiliation, or completed OJT.

<a id="f05"></a>

### F05 - Technological

World Wide Web Consortium. (2024, December 12). Web Content Accessibility Guidelines (WCAG) 2.2. [https://www.w3.org/TR/2024/REC-WCAG22-20241212/](https://www.w3.org/TR/2024/REC-WCAG22-20241212/)

**Verification:** Dated W3C Recommendation, abstract and accessibility criteria; corporate issuing body. [Checked source](https://www.w3.org/TR/2024/REC-WCAG22-20241212/).

**Planning interpretation:** Include keyboard navigation, labeled forms, visible focus, readable contrast, and accessible rating controls in the web acceptance checks.

**Limit:** This source is a technical standard; it does not mean Habilin already conforms or that all accessibility needs are covered.

<a id="f06"></a>

### F06 - Technological

National Institute of Standards and Technology. (2020). NIST Privacy Framework: A tool for improving privacy through enterprise risk management, version 1.0. [https://doi.org/10.6028/NIST.CSWP.10](https://doi.org/10.6028/NIST.CSWP.10)

**Verification:** Official NIST CSWP 10 record, corporate author, 2020 release and current DOI. [Checked source](https://csrc.nist.gov/pubs/cswp/10/nist-privacy-framework-version-10/final).

**Planning interpretation:** Trace each identity, authorship, moderation, and retention field to its purpose before building the API and database.

**Limit:** Voluntary US framework used as engineering guidance; it does not replace Philippine law or prove legal compliance.

<a id="f07"></a>

### F07 - Economic

Philippine Statistics Authority. (2026, August 26). Average annual family income of Filipino families increased by 16.5 percent in 2025. [https://psa.gov.ph/statistics/income-expenditure/fies/node/1684084083](https://psa.gov.ph/statistics/income-expenditure/fies/node/1684084083)

**Verification:** PSA release 2026-274, expenditure section; 2025 FIES figures are preliminary. [Checked source](https://psa.gov.ph/statistics/income-expenditure/fies/node/1684084083).

**Planning interpretation:** Ask pilot students whether cost and allowance information belongs in a later revision; keep existing MVP text fields usable for general preparation advice.

**Limit:** National family expenditure is context, not an estimate of a VSU intern budget or regional internship cost.

<a id="f08"></a>

### F08 - Economic

World Bank. (2020). Philippines digital economy report 2020: A better normal under COVID-19: Digitalizing the Philippine economy now. [https://doi.org/10.1596/34606](https://doi.org/10.1596/34606)

**Verification:** World Bank report and its official 2021 results summary; Crossref record confirms DOI 10.1596/34606. [Checked source](https://documents1.worldbank.org/curated/en/796871601650398190/pdf/Philippines-Digital-Economy-Report-2020-A-Better-Normal-Under-COVID-19-Digitalizing-the-Philippine-Economy-Now.pdf).

**Planning interpretation:** Favor compact text, pagination, and small response payloads before adding media-heavy features.

**Limit:** Historical 2020 conditions are not a current price quotation; validate actual student devices and connections during interviews.

<a id="f09"></a>

### F09 - Economic

Stewart, A., Owens, R., O'Higgins, N., & Hewitt, A. (Eds.). (2021). Internships, employability and the search for decent work experience. Edward Elgar Publishing. [https://doi.org/10.4337/9781800885042](https://doi.org/10.4337/9781800885042)

**Verification:** ILO book/repository and Edward Elgar publisher metadata; full text chapters on financial access, especially printed pp. 182-185. [Checked source](https://researchrepository.ilo.org/esploro/outputs/book/Internships-employability-and-the-search-for/995354287802676).

**Planning interpretation:** Keep the knowledge platform free to students and allow experience contributors to describe costs and allowance availability without posting contracts.

**Limit:** Cross-country evidence cannot establish local prevalence; no claim that Philippine curricular OJT automatically creates an employment entitlement.

<a id="f10"></a>

### F10 - Environmental

Philippine Atmospheric, Geophysical and Astronomical Services Administration. (n.d.). Tropical cyclone information. [https://pagasa.dost.gov.ph/climate/tropical-cyclone-information](https://pagasa.dost.gov.ph/climate/tropical-cyclone-information)

**Verification:** Official PAGASA overview; undated page, long-term averages, not a forecast. [Checked source](https://pagasa.dost.gov.ph/climate/tropical-cyclone-information).

**Planning interpretation:** Keep placement descriptions at broad company location and handle failed or interrupted requests clearly; no live location is needed.

**Limit:** National historical exposure is not a forecast, a Baybay risk assessment, or evidence of a specific employer disruption.

<a id="f11"></a>

### F11 - Environmental

Philippine Institute of Volcanology and Seismology. (n.d.). Hazard maps. [https://www.phivolcs.dost.gov.ph/hazard-maps-2/](https://www.phivolcs.dost.gov.ph/hazard-maps-2/)

**Verification:** Official PHIVOLCS hazard map page, undated. [Checked source](https://www.phivolcs.dost.gov.ph/hazard-maps-2/).

**Planning interpretation:** Use broad city/region information rather than student live location; direct safety questions to official sources rather than peer ratings.

**Limit:** Map availability does not certify the safety of an OJT company; no hazard integration is added to the MVP.

<a id="f12"></a>

### F12 - Environmental

World Bank Group. (2022). Philippines country climate and development report. [https://openknowledge.worldbank.org/handle/10986/38280](https://openknowledge.worldbank.org/handle/10986/38280)

**Verification:** World Bank report landing-page findings; 2022 metadata cross-checked against World Bank release and report record. [Checked source](https://www.worldbank.org/en/country/philippines/publication/philippines-country-climate-and-development-report).

**Planning interpretation:** Keep preparation information lightweight and dated; interview pilot students about access during local disruptions before adding offline features.

**Limit:** Contextual risk only; no claim that using the platform measurably lowers emissions or prevents disasters.

<a id="f13"></a>

### F13 - Political

Commission on Higher Education. (2017). Revised guidelines for student internship program in the Philippines (SIPP) for all programs (CMO No. 104, s. 2017). [https://ched.gov.ph/wp-content/uploads/2018/03/CMO-NO.-104-S.-2017.pdf](https://ched.gov.ph/wp-content/uploads/2018/03/CMO-NO.-104-S.-2017.pdf)

**Verification:** Official CHED memorandum and 2017 index; Article I and HEI/host responsibilities. [Checked source](https://ched.gov.ph/wp-content/uploads/2018/03/CMO-NO.-104-S.-2017.pdf).

**Planning interpretation:** Label posts as student experience and direct eligibility or approval questions to the VSU OJT coordinator; ratings do not approve a host.

**Limit:** Confirm current VSU CS internship rules and any newer applicable CHED issuances before institutional use.

<a id="f14"></a>

### F14 - Political

National Economic and Development Authority. (2023). Philippine development plan 2023-2028. [https://pdp.neda.gov.ph/philippine-development-plan-2023-2028/](https://pdp.neda.gov.ph/philippine-development-plan-2023-2028/)

**Verification:** Official plan landing page and Chapter 4, especially printed p. 105; original plan attributed to NEDA. [Checked source](https://pdp.neda.gov.ph/philippine-development-plan-2023-2028/).

**Planning interpretation:** Position Habilin as peer preparation and knowledge sharing for students entering work, while testing whether the content is useful locally.

**Limit:** Policy alignment does not establish university endorsement, public funding, or evidence of product demand.

<a id="f15"></a>

### F15 - Political

Philippine Digital Workforce Competitiveness Act, Republic Act No. 11927 (2022). [https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/2/95588](https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/2/95588)

**Verification:** Official Supreme Court E-Library, statutory short title and Section 2. [Checked source](https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/2/95588).

**Planning interpretation:** Include practical skills and preparation fields that CS students can compare across placements; consult the coordinator during pilot planning.

**Limit:** The statute does not authorize access to VSU records or require adoption of this particular platform.

<a id="f16"></a>

### F16 - Legal

Data Privacy Act of 2012, Republic Act No. 10173 (2012). [https://privacy.gov.ph/data-privacy-act/](https://privacy.gov.ph/data-privacy-act/)

**Verification:** Official NPC statutory text, especially Sections 11, 12, 16, and 20. [Checked source](https://privacy.gov.ph/DATA-PRIVACY-ACT/).

**Planning interpretation:** Document purposes, lawful basis, access restrictions, retention periods, and account/content deletion behavior before collecting student information.

**Limit:** Concrete processing arrangements and lawful bases need a responsible operator decision; this scan is not a compliance certification.

<a id="f17"></a>

### F17 - Legal

National Privacy Commission. (2016). Implementing rules and regulations of the Data Privacy Act of 2012. [https://privacy.gov.ph/implementing-rules-regulations-data-privacy-act-2012/](https://privacy.gov.ph/implementing-rules-regulations-data-privacy-act-2012/)

**Verification:** Official NPC IRR text, general principles and security measures, Rules IV-VI. [Checked source](https://privacy.gov.ph/implementing-rules-regulations-data-privacy-act-2012/).

**Planning interpretation:** Separate private identity and author links from community post responses; limit moderator access to information needed for the assigned task.

**Limit:** An anonymous label alone does not prevent reidentification from narrative details or insiders' knowledge.

<a id="f18"></a>

### F18 - Legal

National Privacy Commission. (2016). Personal data breach management (NPC Circular No. 16-03). [https://privacy.gov.ph/wp-content/uploads/2022/01/sgd-npc-circular-16-03-personal-data-breach-management.pdf](https://privacy.gov.ph/wp-content/uploads/2022/01/sgd-npc-circular-16-03-personal-data-breach-management.pdf)

**Verification:** Official signed NPC circular, Sections 11 and 17; corroborated by current NPC breach-reporting guidance. [Checked source](https://privacy.gov.ph/wp-content/uploads/2022/01/sgd-npc-circular-16-03-personal-data-breach-management.pdf).

**Planning interpretation:** Assign a responsible incident contact and an incident-response procedure before any real student data enters a deployed environment.

**Limit:** The deadline is conditional on statutory/circular notification criteria; it does not mean every technical incident must be reported as a breach.

<a id="f19"></a>

### F19 - Ethical

Muchnik, L., Aral, S., & Taylor, S. J. (2013). Social influence bias: A randomized experiment. Science, 341(6146), 647-651. [https://doi.org/10.1126/science.1240466](https://doi.org/10.1126/science.1240466)

**Verification:** PubMed database metadata/abstract and coauthor's publication note; 2013 article, not the later correction record. [Checked source](https://pubmed.ncbi.nlm.nih.gov/23929980/).

**Planning interpretation:** Present ratings as subjective experience, include sample size and period, and avoid a best-company leaderboard; consider hiding averages while composing a review.

**Limit:** News-community ratings are not OJT company reviews; magnitude and direction need local validation.

<a id="f20"></a>

### F20 - Ethical

Sweeney, L. (2002). k-anonymity: A model for protecting privacy. International Journal on Uncertainty, Fuzziness and Knowledge-Based Systems, 10(5), 557-570. [https://doi.org/10.1142/S0218488502001648](https://doi.org/10.1142/S0218488502001648)

**Verification:** Harvard author publication record and dblp database confirm full venue, volume, issue, pages, DOI. [Checked source](https://www.hks.harvard.edu/publications/k-anonymity-model-protecting-privacy).

**Planning interpretation:** Suppress small-sample aggregates and avoid narrow cohort or location breakdowns; review free text for identifying details.

**Limit:** A minimum count such as five reviews is a product safeguard, not a proof of k-anonymity or full anonymization of narrative text.

<a id="f21"></a>

### F21 - Ethical

Nissenbaum, H. (2004). Privacy as contextual integrity. Washington Law Review, 79(1), 119-158. [https://digitalcommons.law.uw.edu/wlr/vol79/iss1/10/](https://digitalcommons.law.uw.edu/wlr/vol79/iss1/10/)

**Verification:** Journal-hosted published record and author-hosted final PDF; final page range 119-158, rather than preprint pagination 101-139. [Checked source](https://digitalcommons.law.uw.edu/wlr/vol79/iss1/10/).

**Planning interpretation:** Keep anonymous posts unlinked across the community, and make named-versus-anonymous publication explicit on every post.

**Limit:** A closed VSU audience still allows screenshots, indirect identification, and disclosure beyond the original audience.

## Validation record

- Parsed the CSV as seven columns: 21 records, all seven allowed factors present, three distinct sources per factor.
- Checked that both text fields are within 256 characters, all four scores are integers from 1 to 5, and every row has the required quotes and escaping.
- Checked bibliography metadata against the source records described above. Corrected the final published Nissenbaum article pagination to 119-158 rather than using the preprint's 101-139; used the dated December 2024 WCAG recommendation; used Google's visible November 2026 update date.
- Compared scope statements with business logic v1.1. Source implications remain distinguishable from confirmed user decisions and proposed operational defaults.
