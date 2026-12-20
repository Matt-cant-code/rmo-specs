# Project Estimation (COSMIC)

TITLE: Development of a Web-based OJT Experience, Preparation, and Company Rating Platform using React, FastAPI, and Supabase for VSU Computer Science Students
TEAM: Gleam

## Estimate

```
# Project Estimation (Target)
Habilin

## Data List
Data Group
Google Identity
Allowed Email Domains
Campus Licenses
Members
Companies
Experiences
Reports

## Process List
Process,Functional Process,Layer,Trigger,User
Authenticate user,Sign in with Google,Back-end,User selects institutional Google account,Member
Authenticate user,Sign out session,Front-end (Web),User requests sign-out,Member
Authenticate user: Accept policy notice,Accept policy and join,Back-end,User submits privacy notice and guidelines acceptance,Member
Authenticate user: Close membership,Close own membership,Back-end,Member confirms account closure,Member
Authenticate user: Show access error,Display access denial,Front-end (Web),Authentication rejects ineligible or restricted account,Member
Manage member accounts,View member access,Back-end,Administrator selects a member account,Administrator
Manage member accounts,Update member access,Back-end,Administrator submits role or suspension change,Administrator
Browse company experiences,List approved companies,Back-end,Member opens company discovery page,Member
Browse company experiences,View company experiences,Back-end,Member selects an approved company,Member
Browse company experiences: Filter companies and experiences,Filter company directory,Back-end,Member submits company name search or city filter,Member
Manage own experiences,List own experiences,Back-end,Member opens own submissions view,Member
Manage own experiences: Submit experience,Create experience,Back-end,Member submits a new company experience,Member
Manage own experiences: Submit experience,Edit experience,Back-end,Member submits edits to an existing experience,Member
Manage own experiences: Set author presentation,Select author presentation,Front-end (Web),Member toggles anonymous or named presentation on form,Member
Manage own experiences: Archive experience,Archive own experience,Back-end,Member confirms archiving own experience,Member
Report experience,Submit violation report,Back-end,Member submits report on a published experience,Member
Moderate submissions and reports,Load moderation queue,Back-end,Moderator opens staff moderation queue,Moderator
Moderate submissions and reports,Load experience reports,Back-end,Moderator selects an experience to inspect reports,Moderator
Moderate submissions and reports: Review pending submission,Record moderation decision,Back-end,Moderator submits a moderation decision with a reason,Moderator
Moderate submissions and reports: Resolve private report,Resolve open report,Back-end,Moderator submits a report resolution decision with a note,Moderator
Manage approved companies,Create company,Back-end,Administrator submits a new approved company,Administrator
Manage approved companies,Edit company,Back-end,Administrator submits updated company details,Administrator
Manage approved companies,Archive company,Back-end,Administrator archives an approved company,Administrator
Manage institutional domains and licenses,View domains and licenses,Back-end,Administrator opens institutional licensing page,Administrator
Manage institutional domains and licenses: Configure approved domains,Add approved domain,Back-end,Administrator submits a new institutional email domain,Administrator
Manage institutional domains and licenses: Configure approved domains,Toggle domain status,Back-end,Administrator enables or disables an institutional domain,Administrator
Manage institutional domains and licenses: Record campus onboarding and license,Record campus onboarding,Back-end,Administrator records a newly onboarded partner institution,Administrator
Manage institutional domains and licenses: Record campus onboarding and license,Update campus license,Back-end,Administrator updates a partner institution annual license status,Administrator

## Movement List
Process,Functional Process,Movement,Data Group
Authenticate user,Sign in with Google,Entry,Google Identity
Authenticate user,Sign in with Google,Read,Google Identity
Authenticate user,Sign in with Google,Read,Allowed Email Domains
Authenticate user,Sign in with Google,Read,Members
Authenticate user,Sign in with Google,Exit,Members
Authenticate user,Sign out session,Entry,Members
Authenticate user,Sign out session,Exit,Members
Authenticate user: Accept policy notice,Accept policy and join,Entry,Members
Authenticate user: Accept policy notice,Accept policy and join,Read,Google Identity
Authenticate user: Accept policy notice,Accept policy and join,Read,Allowed Email Domains
Authenticate user: Accept policy notice,Accept policy and join,Write,Members
Authenticate user: Accept policy notice,Accept policy and join,Exit,Members
Authenticate user: Close membership,Close own membership,Entry,Members
Authenticate user: Close membership,Close own membership,Read,Members
Authenticate user: Close membership,Close own membership,Write,Experiences
Authenticate user: Close membership,Close own membership,Write,Reports
Authenticate user: Close membership,Close own membership,Write,Members
Authenticate user: Close membership,Close own membership,Exit,Members
Authenticate user: Show access error,Display access denial,Entry,Members
Authenticate user: Show access error,Display access denial,Exit,Members
Manage member accounts,View member access,Entry,Members
Manage member accounts,View member access,Read,Members
Manage member accounts,View member access,Exit,Members
Manage member accounts,Update member access,Entry,Members
Manage member accounts,Update member access,Read,Members
Manage member accounts,Update member access,Write,Members
Manage member accounts,Update member access,Exit,Members
Browse company experiences,List approved companies,Entry,Companies
Browse company experiences,List approved companies,Read,Companies
Browse company experiences,List approved companies,Read,Experiences
Browse company experiences,List approved companies,Read,Members
Browse company experiences,List approved companies,Read,Allowed Email Domains
Browse company experiences,List approved companies,Exit,Companies
Browse company experiences,View company experiences,Entry,Experiences
Browse company experiences,View company experiences,Read,Companies
Browse company experiences,View company experiences,Read,Experiences
Browse company experiences,View company experiences,Exit,Experiences
Browse company experiences: Filter companies and experiences,Filter company directory,Entry,Companies
Browse company experiences: Filter companies and experiences,Filter company directory,Read,Companies
Browse company experiences: Filter companies and experiences,Filter company directory,Read,Experiences
Browse company experiences: Filter companies and experiences,Filter company directory,Exit,Companies
Manage own experiences,List own experiences,Entry,Experiences
Manage own experiences,List own experiences,Read,Experiences
Manage own experiences,List own experiences,Read,Companies
Manage own experiences,List own experiences,Exit,Experiences
Manage own experiences: Submit experience,Create experience,Entry,Experiences
Manage own experiences: Submit experience,Create experience,Read,Companies
Manage own experiences: Submit experience,Create experience,Write,Experiences
Manage own experiences: Submit experience,Create experience,Exit,Experiences
Manage own experiences: Submit experience,Edit experience,Entry,Experiences
Manage own experiences: Submit experience,Edit experience,Read,Experiences
Manage own experiences: Submit experience,Edit experience,Read,Companies
Manage own experiences: Submit experience,Edit experience,Write,Experiences
Manage own experiences: Submit experience,Edit experience,Exit,Experiences
Manage own experiences: Set author presentation,Select author presentation,Entry,Experiences
Manage own experiences: Set author presentation,Select author presentation,Exit,Experiences
Manage own experiences: Archive experience,Archive own experience,Entry,Experiences
Manage own experiences: Archive experience,Archive own experience,Read,Experiences
Manage own experiences: Archive experience,Archive own experience,Write,Experiences
Manage own experiences: Archive experience,Archive own experience,Exit,Experiences
Report experience,Submit violation report,Entry,Reports
Report experience,Submit violation report,Read,Experiences
Report experience,Submit violation report,Read,Companies
Report experience,Submit violation report,Write,Reports
Report experience,Submit violation report,Exit,Reports
Moderate submissions and reports,Load moderation queue,Entry,Experiences
Moderate submissions and reports,Load moderation queue,Read,Experiences
Moderate submissions and reports,Load moderation queue,Read,Reports
Moderate submissions and reports,Load moderation queue,Exit,Experiences
Moderate submissions and reports,Load experience reports,Entry,Reports
Moderate submissions and reports,Load experience reports,Read,Reports
Moderate submissions and reports,Load experience reports,Exit,Reports
Moderate submissions and reports: Review pending submission,Record moderation decision,Entry,Experiences
Moderate submissions and reports: Review pending submission,Record moderation decision,Read,Experiences
Moderate submissions and reports: Review pending submission,Record moderation decision,Write,Experiences
Moderate submissions and reports: Review pending submission,Record moderation decision,Write,Members
Moderate submissions and reports: Review pending submission,Record moderation decision,Exit,Experiences
Moderate submissions and reports: Resolve private report,Resolve open report,Entry,Reports
Moderate submissions and reports: Resolve private report,Resolve open report,Read,Reports
Moderate submissions and reports: Resolve private report,Resolve open report,Read,Experiences
Moderate submissions and reports: Resolve private report,Resolve open report,Write,Reports
Moderate submissions and reports: Resolve private report,Resolve open report,Exit,Reports
Manage approved companies,Create company,Entry,Companies
Manage approved companies,Create company,Write,Companies
Manage approved companies,Create company,Exit,Companies
Manage approved companies,Edit company,Entry,Companies
Manage approved companies,Edit company,Read,Companies
Manage approved companies,Edit company,Write,Companies
Manage approved companies,Edit company,Exit,Companies
Manage approved companies,Archive company,Entry,Companies
Manage approved companies,Archive company,Read,Companies
Manage approved companies,Archive company,Write,Companies
Manage approved companies,Archive company,Exit,Companies
Manage institutional domains and licenses,View domains and licenses,Entry,Allowed Email Domains
Manage institutional domains and licenses,View domains and licenses,Read,Allowed Email Domains
Manage institutional domains and licenses,View domains and licenses,Read,Campus Licenses
Manage institutional domains and licenses,View domains and licenses,Exit,Campus Licenses
Manage institutional domains and licenses: Configure approved domains,Add approved domain,Entry,Allowed Email Domains
Manage institutional domains and licenses: Configure approved domains,Add approved domain,Write,Allowed Email Domains
Manage institutional domains and licenses: Configure approved domains,Add approved domain,Exit,Allowed Email Domains
Manage institutional domains and licenses: Configure approved domains,Toggle domain status,Entry,Allowed Email Domains
Manage institutional domains and licenses: Configure approved domains,Toggle domain status,Read,Allowed Email Domains
Manage institutional domains and licenses: Configure approved domains,Toggle domain status,Write,Allowed Email Domains
Manage institutional domains and licenses: Configure approved domains,Toggle domain status,Exit,Allowed Email Domains
Manage institutional domains and licenses: Record campus onboarding and license,Record campus onboarding,Entry,Campus Licenses
Manage institutional domains and licenses: Record campus onboarding and license,Record campus onboarding,Read,Allowed Email Domains
Manage institutional domains and licenses: Record campus onboarding and license,Record campus onboarding,Write,Campus Licenses
Manage institutional domains and licenses: Record campus onboarding and license,Record campus onboarding,Exit,Campus Licenses
Manage institutional domains and licenses: Record campus onboarding and license,Update campus license,Entry,Campus Licenses
Manage institutional domains and licenses: Record campus onboarding and license,Update campus license,Read,Campus Licenses
Manage institutional domains and licenses: Record campus onboarding and license,Update campus license,Write,Campus Licenses
Manage institutional domains and licenses: Record campus onboarding and license,Update campus license,Exit,Campus Licenses
```
