# Feasibility Analysis

TITLE: Development of a Web-based OJT Experience, Preparation, and Company Rating Platform using React, FastAPI, and Supabase for VSU Computer Science Students
TEAM: Gleam

## Items

```csv
# Exploration (10% discount, Years 0-10, PHP): Conservative solo Technical Lead is the only positive-NPV tolerance.
# Best tolerance and benchmark: Conservative + Conventional Tech (NPV PHP 732,217; sustained payback Year 3).
# Conservative + Accelerated Tech yields NPV PHP 318,559 (payback Year 3); Conservative + Default yields PHP 232,052 (Year 6).
# Balanced (+Back-end Dev Y5-10) yields NPV -PHP 735,691 to -PHP 1,268,356; Growth-Oriented -PHP 2.28M to -PHP 2.84M.
# Aggressive staffing yields NPV -PHP 4.70M to -PHP 5.41M across benchmarks; early hiring overwhelms niche HEI inflows.
# Most sensitive assumption: partner HEI adoption rate; 25% slower adoption cuts base NPV to -PHP 677,754 (no payback).
# Other what-ifs on base: 20% lower prices cut NPV to -PHP 495,793; 1-year delay to -PHP 452,850; +Web Dev Y6 to -PHP 663,467.
# Rows below keep Conservative (5% growth) and Default salaries, starting paid HEI licenses in Year 2 after a free VSU pilot.
Type,Category,Item,Description,Value per Year,From Year,Thru Year,Stable,Staff
Inflow,Core Inflows,Subscription revenue,HEI campus licenses: 4 depts x PHP 48000/yr after Y1 VSU pilot,192000,2,2,Yes,
Inflow,Core Inflows,Subscription revenue,HEI campus licenses: 8 depts x PHP 48000/yr,384000,3,3,Yes,
Inflow,Core Inflows,Subscription revenue,HEI campus licenses: 12 depts x PHP 48000/yr,576000,4,4,Yes,
Inflow,Core Inflows,Subscription revenue,HEI campus licenses: 16 depts x PHP 48000/yr growing with adoption,768000,5,10,No,
Inflow,Core Inflows,Setup fees,Campus onboarding and domain setup: 4 new depts x PHP 15000,60000,2,5,Yes,
Inflow,Core Inflows,Setup fees,Campus onboarding and domain setup: 2 new depts x PHP 15000,30000,6,10,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses","DTI name, barangay, mayor's permit, and BIR startup registration",8500,0,0,Yes,
Outflow,Intangible Assets,Computer software,Domain registration and DNS setup on free cloud tiers,2500,0,0,Yes,
Outflow,Professional Services,Legal,"Data Privacy Act notice, guidelines, and HEI MOU legal review",15000,0,0,Yes,
Outflow,Personnel Services,Honoraria,Solo founder honorarium during VSU pilot and early HEI rollout,96000,1,3,Yes,
Outflow,Labor and Wages,Labor and wages,Solo founder full-time Technical Lead salary from Year 4,,4,10,Yes,Technical Lead
Outflow,Intangible Assets,Computer software,Domain renewal only during free-tier VSU pilot,2500,1,1,Yes,
Outflow,Intangible Assets,Computer software,"Supabase Pro, FastAPI hosting, domain, and automated backups",36000,2,10,No,
Outflow,Communication Expenses,Internet subscription,Fiber internet subscription for operations and support (12 mos),20400,1,10,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",Annual barangay and mayor's permit renewals and local fees,6500,1,10,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",BIR 3% percentage tax on early HEI gross receipts,12000,2,3,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",BIR percentage and income tax reserve scaled to HEI revenue,28000,4,10,No,
Outflow,Professional Services,Auditing,Annual Philippine BIR bookkeeping and tax filing support,12000,1,10,Yes,
Outflow,Operating Expenses,Advertising,Low-cost Facebook and CS academic community outreach,12000,1,10,No,
Outflow,Financial Expenses,Bank charges,Philippine bank transfer and e-wallet HEI settlement fees,3000,2,10,No,
Outflow,Equipment and Machinery,ICT equipment,Development laptop replacement after 4-year lifecycle,55000,4,4,Yes,
Outflow,Equipment and Machinery,ICT equipment,Development laptop replacement (second 4-year cycle),55000,8,8,Yes,
```
