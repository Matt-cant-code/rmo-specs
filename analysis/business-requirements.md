# Business Requirements

TITLE: Development of a Web-based OJT Experience, Preparation, and Company Rating Platform using React, FastAPI, and Supabase for VSU Computer Science Students
TEAM: Gleam

## Requirements

```
# Requirements Determination

## User Requirements
1. The users can sign up, sign in, sign out, and close their membership securely using a verified institutional Google account.
1.1. The users can review and accept the privacy notice and community guidelines before activating membership.
2. Administrators will be able to manage member accounts, membership restrictions, and moderator roles.
3. The users can browse and search published OJT company experiences, preparation tips, and threshold-gated company ratings.
3.1. The users can filter approved companies and published experiences by company name and broad city or region.
4. The users can create, edit, and archive one structured OJT experience and 1-to-5 rating per approved company.
4.1. The users can choose anonymous or named presentation independently for each submitted experience.
5. The users can report published experiences that violate community guidelines or expose personal information.
6. Moderators will be able to review pending submissions, edited revisions, and private reports with recorded decision reasons.
7. Administrators will be able to create, update, and archive approved OJT company directory records.
8. Administrators will be able to configure approved institutional email domains and manage partner campus onboarding and licensing.
---
-1. The web application will conform to WCAG 2.2 accessibility standards with keyboard navigation, clear labels, and actionable error states.
-2. The system will provide a short writing guide reminding contributors to omit personal, confidential, and precise location details.
-3. The system will enforce server-side access control, row-level security, and data minimization without storing browsing or activity trails.
-4. The app will render lightweight paginated pages suitable for constrained mobile and campus internet connections.
-5. The system will run an automated retention and erasure scheduler for pending, rejected, archived, and resolved report records.
-6. The system will display disclaimers clarifying that peer reviews are subjective and do not constitute official VSU or CHED host approval.
-7. The app will support an Android mobile client with offline browsing and local SQLite synchronization in a future release.
-8. The users can request new OJT companies through an in-app company suggestion workflow instead of the support channel.
-9. The users can comment on published experiences, send direct messages, follow contributors, or view public author profiles.
-10. The users can upload supporting documents or media attachments alongside OJT experience posts.
-11. Employers will be able to register verified accounts, publish official replies, or manage placement applications.
-12. The app will provide AI-assisted company recommendations, contribution rewards, advertising, or real-time location features.

## Functional Requirements
1. Institutional Google Sign-In: The system shall allow the users to sign up, sign in, and sign out with a verified Google account on an approved institutional domain.
1. Membership Closure: The system shall allow the users to close their membership, immediately archive their owned experiences and reports, and request account-data deletion.
1.1. Policy Consent Acknowledgement: The system shall allow the users to review and accept the privacy notice and community guidelines before activating membership.
2. Member Account Management: The system shall allow the administrators to assign moderator roles and suspend or restore other member accounts without modifying their own access.
3. Company Experience Discovery: The system shall allow the users to browse published OJT experiences, preparation tips, and company averages shown only from at least five qualifying contributors.
3.1. Company Search and Filtering: The system shall allow the users to search approved companies by name and filter published experiences by broad city or region.
4. Experience Submission and Editing: The system shall allow the users to create, view, edit, and archive one live structured OJT experience with a 1-to-5 overall company rating per approved company.
4.1. Per-Post Author Presentation: The system shall allow the users to select anonymous or named display per experience without exposing emails or author history on anonymous posts.
5. Content Violation Reporting: The system shall allow the users to submit a private categorized report with details on a published experience.
6. Submission Moderation: The system shall allow the moderators to review pending new or edited experiences submitted by other members and publish, reject, or hide them with a recorded reason.
6. Private Report Resolution: The system shall allow the moderators to inspect private reports on other members' experiences and resolve or dismiss them with a recorded reason.
7. Approved Company Directory: The system shall allow the administrators to create, edit, and archive approved OJT company records with broad city or region and short descriptions.
8. Institutional Domain Configuration: The system shall allow the administrators to add, enable, or disable approved institutional email domains so access fails closed when unconfigured.
8. Partner Campus Onboarding and Licensing: The system shall allow the administrators to record partner institution onboarding setup and active annual campus license status.
```
