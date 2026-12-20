# Use Case Model

TITLE: Development of a Web-based OJT Experience, Preparation, and Company Rating Platform using React, FastAPI, and Supabase for VSU Computer Science Students
TEAM: Gleam

## Diagram

```
# Use case diagram

## Use cases
A. Authenticate user: Sign in with a verified institutional Google account
    a. Accept policy notice
    b. Close membership
    c. Show access error
B. Manage member accounts: Assign roles and restrict or restore accounts
C. Browse company experiences: Read published experiences and threshold-gated company ratings
    d. Filter companies and experiences
D. Manage own experiences: Create or edit one structured experience and rating per company
    e. Submit experience
    f. Set author presentation
    g. Archive experience
E. Report experience: Submit a private violation report on a published experience
F. Moderate submissions and reports: Review pending entries and private reports with reasons
    h. Review pending submission
    i. Resolve private report
G. Manage approved companies: Create, edit, or archive company directory entries
H. Manage institutional domains and licenses: Configure allowed domains and partner campus licenses
    j. Configure approved domains
    k. Record campus onboarding and license

## Actors
1. Member
2. Moderator
3. Administrator
4. Google Authentication Service

## Generalizations

## Communications
1 -> {A, C, D, E}
A <- {2, 3, 4}
B <- 3
F <- {2, 3}
G <- 3
H <- 3

## Relationships
a <- A
b <- A
c <- A
d <- C
D -> {e, f}
g <- D
F -> {h, i}
H -> {j, k}

## Specifications
A:
- pre-condition: The user has a Google account on an approved institutional domain.
- post-condition: The user has an active authenticated session on the platform.
- exception: If the Google account is unverified or not on an approved domain, then show an access-denied message on the sign-in page.
- exception: If the member account is suspended or closed, then show an account-restricted notice on the sign-in page.
B:
- pre-condition: The administrator is signed in with an active administrator account.
- post-condition: The target member role or restriction status is updated in the database.
- exception: If the administrator attempts to modify their own role or suspension status, then show a self-modification error on the member management page.
C:
- pre-condition: The member is signed in with an active eligible membership.
- post-condition: The member views published company experiences, preparation tips, and qualifying company averages.
- exception: If no approved company matches the search or filter, then show an empty-results notice on the discovery page.
D:
- pre-condition: The member is signed in and an approved company exists in the directory.
- post-condition: The member's experience is saved as pending review or archived from discovery and aggregates.
- exception: If the member already has another live experience for that company, then show a duplicate-experience error on the submission form.
- exception: If the submitted revision timestamp is stale or a required field is invalid, then show a validation error on the submission form.
E:
- pre-condition: The member is signed in and viewing a published experience.
- post-condition: The private violation report is stored in the moderation queue.
- exception: If the member already has an open report on that experience, then show a duplicate-report notice on the report dialog.
F:
- pre-condition: The moderator or administrator is signed in with staff privileges.
- post-condition: The pending experience status or open report resolution is recorded with a decision reason.
- exception: If the staff member attempts to review or resolve a report on their own experience, then show a self-review denial error on the moderation page.
- exception: If the experience revision changed before approval, then show a stale-revision error on the moderation page.
G:
- pre-condition: The administrator is signed in with an active administrator account.
- post-condition: The approved company record is created, updated, or archived in the directory.
- exception: If another live company already shares the normalized name and city, then show a duplicate-company error on the company management page.
H:
- pre-condition: The administrator is signed in with an active administrator account.
- post-condition: The institutional email domain allowlist and partner campus license record are updated.
- exception: If the domain format is invalid or already registered, then show a domain-configuration error on the institutional licensing page.

## Basic flow
A:
1. The member opens the landing page and taps "Sign in with Google". -> Google Authentication Service prompts for account selection.
2. The member selects an institutional Google account. -> {"The server verifies the Google identity token and approved domain.", "The server checks membership status."}
3. The member reviews and accepts the privacy notice and community guidelines on first sign-in. -> {"The server activates the membership.", "The company discovery page loads."}
B:
1. The administrator opens the member management page and selects another member account. -> The system loads the target member's current role and restriction status.
2. The administrator updates the member role or suspension flag and submits the change. -> {"The server verifies administrator authority and prevents self-modification.", "The updated access record is saved."}
C:
1. The member opens the company discovery page. -> The system loads approved companies with averages shown only when at least five qualifying contributors exist.
2. The member optionally enters a company name or selects a broad city filter. -> The system updates the matching company list.
3. The member selects a company. -> The system displays published experiences, preparation tips, and individual ratings while omitting private owner identifiers on anonymous posts.
D:
1. The member selects an approved company and opens the experience form. -> The system loads the structured form and writing guide.
2. The member enters the role, internship year, work mode, experience narrative, preparation tips, overall 1-to-5 rating, and anonymous or named presentation. -> The system validates required fields and presentation rules.
3. The member submits the experience. -> {"The server stores the entry with pending status and withdraws any prior published version until review.", "The member sees the pending status in their submissions list."}
E:
1. The member opens a published experience and taps "Report". -> The system displays the report category and details dialog.
2. The member chooses a violation category, enters concise details, and submits the report. -> {"The server checks for an existing open report by the same member.", "The server queues the private report without exposing reporter identity."}
F:
1. The moderator opens the staff moderation queue. -> The system lists pending submissions and open private reports without exposing owner or reporter identifiers.
2. The moderator inspects an entry submitted by another member, selects publish, reject, hide, or report resolution, and enters a reason. -> {"The server verifies non-author staff authority and current revision timestamp.", "The server records the decision and updates discovery visibility."}
G:
1. The administrator opens the company directory management page. -> The system displays current approved companies.
2. The administrator enters or edits the company name, broad city or region, and short description, or archives the company, and saves. -> {"The server validates uniqueness and administrator role.", "The updated company directory is saved."}
H:
1. The administrator opens the institutional domain and campus licensing page. -> The system displays configured email domains and partner campus license records.
2. The administrator adds, enables, or disables an institutional domain and records partner onboarding or annual license status. -> {"The server validates domain format and administrator role.", "The allowlist and partner campus license status are saved."}
```
