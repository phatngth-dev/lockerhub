---
id: PROD-VISION
title: LockSys Product Vision
status: draft
owner: A3-product-business-analyst
reviewers:
  - A4-requirements-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: 9a8e1828fbfc5ea36f1cbb7d43932b490d731dea
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 12207
  - ISO/IEC/IEEE 29148:2018
created: 2026-12-15
last_reviewed: 2026-12-15
---

# LockSys Product Vision

Status: Proposed. The A3 analyst records the LockSys vision, problem, segments, goals, and non-goals for Phase 02. The A4 requirements engineer reviews the goal rows for trace input. The companion [business problem and outcomes](../02-business-analysis/business-problem-and-outcomes.md) document expands each problem driver and ties each outcome to the GOAL rows in Section 5. The [stakeholder register](stakeholder-register.md) names the engagement groups. The [persona and role catalog](persona-role-catalog.md) anchors runtime actors ACT-01 through ACT-12. Writers mark each claim in this document Proposed and mark each market figure Unknown under Section 2.

Authorities: the [project charter](../05-projects/locksys/00-governance/project-charter.md) states the purpose, success measures, constraints, and exclusion list. The [product requirements document (PRD)](../05-projects/locksys/01-requirements/prd.md) states the source goals, affected users, and scope exclusions. The [stakeholder governance model](../00-governance/stakeholder-governance.md) assigns the channel decision DEC-P00-01 to the sponsor and product owner. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

## 1. Vision statement

LockSys gives a tenant organisation one operated service for a smart locker network across parcels, IT assets, evidence, keys, and rentals. The service combines tenant isolation, hardware-agnostic integration, live monitoring, and compliance support in one management record.

The sponsor and product owner role STK-03 approve the vision and enter goal changes through FORUM-01 under the governance model. The steering group STK-02 reviews phase gates. The tracked repository holds zero product implementation evidence, and this document proves intent and constraints and proves no product result.

## 2. Business problem in evidence-bounded terms

Source labels SPEC and the BMAD product brief assert four problem facets. Fragmented locker solutions force an organisation to run several tools and hardware estates. Integration projects take months and consume large budgets. Compliance work consumes heavy annual spend. Proprietary hardware ecosystems lock a tenant to one vendor stack. The charter and the PRD restate each facet as a source claim and record the verification gap in the same passage.

Writers mark verification Unknown for each facet. The charter records a SPEC attribution of market percentages and dollar figures to interviews with 50 or more organisations through the PRFAQ. No interview record exists in the repository. The PRD restates the gap and marks the problem statement Proposed. Readers find the full figure register in the companion business problem document.

| Facet | Source claim in words | Verification status | Evidence a reviewer needs to raise the status |
|---|---|---|---|
| Fragmented solutions | Organisations run fragmented locker solutions across verticals | Unknown. Source assertion exists; interview record absent | Interview record with organisation list, dates, method, and findings per facet |
| Integration cost | Integration projects take 3 to 6 months, per source texts | Unknown. Duration figure carries no record in the repository | Dated project records or interview findings with duration and cost per project |
| Compliance cost | Compliance projects cost USD 100K or more per year, per source texts | Unknown. Spend figure carries no record in the repository | Dated spend records or interview findings with cost breakdown per organisation |
| Vendor lock-in | Proprietary hardware ecosystems bind tenants to one vendor | Unknown. Source assertion exists; switching-cost record absent | Contract terms and switching cases with costed exit steps per vendor |

Writers mark each market size figure Unknown. The tracked restatements carry no market size value with a supporting record. Section 5 restates target values as source-stated targets and claims no result from a target table.

## 3. Target customer segments as candidates

Writers treat each segment in this section as a candidate. The PRD names affected users in property management, logistics, healthcare, education, government, and enterprise IT. The [vertical catalog](vertical-catalog.md) classifies each candidate as v1, later, research, excluded, or Unknown and assigns scope per vertical. Writers claim no delivered scope from a candidate row. Priority stays Unknown for each row until the sponsor records a prioritisation decision in FORUM-01.

| Candidate ID | Candidate segment | Operations in source words | Primary actors | Classification status |
|---|---|---|---|---|
| SEG-C01 | Logistics and parcel operators | Parcel deposit, pickup, overdue handling, and returns | ACT-05 Courier; ACT-03 Site Manager | Candidate. Catalog sibling assigns release class |
| SEG-C02 | Enterprise IT departments | Device checkout, check-in, charging lockers, and maintenance schedules | ACT-06 IT Admin; ACT-01 Platform Admin | Candidate. Catalog sibling assigns release class |
| SEG-C03 | Healthcare facilities | Secure item storage for staff and patients at a facility | ACT-03 Site Manager; ACT-04 End User | Candidate. Catalog sibling assigns release class |
| SEG-C04 | Educational institutions | Locker assignment for students and staff across a campus | ACT-02 Tenant Admin; ACT-04 End User | Candidate. Catalog sibling assigns release class |
| SEG-C05 | Property and facility managers | Facility operations, occupancy oversight, and exception handling | ACT-03 Site Manager; ACT-08 Maintenance Technician | Candidate. Catalog sibling assigns release class |
| SEG-C06 | Government agencies | Evidence custody, key control, and audited access at agency sites | ACT-07 Law Enforcement Officer; ACT-11 Security Auditor | Candidate. Catalog sibling assigns release class |

Source texts claim 14 or more business verticals. Writers record the count as a source claim and assign scope through the catalog sibling. A vertical enters requirements work through catalog classification, a named user group, and a sponsor priority record.

## 4. Value propositions per segment

The charter states four offers: multi-tenant isolation, hardware-agnostic integration, real-time monitoring, and compliance support. Writers map each offer to a candidate segment and mark the value proposition Proposed. Stakeholder interviews with STK-47 through STK-56 groups supply validation evidence. The business analyst records interview findings under the engagement methods in the register.

| Segment | Proposed value to the tenant organisation | Validation step |
|---|---|---|
| SEG-C01 Logistics and parcel operators | One assignment and pickup record across sites and carriers, with live locker state for deposit and return decisions | Courier and site manager interviews; deposit and pickup task review |
| SEG-C02 Enterprise IT departments | One custody record for device checkout and check-in, with charging state and maintenance history in the same record | IT admin interviews; custody exception case review |
| SEG-C03 Healthcare facilities | Tenant-isolated locker operations with audited access events for facility oversight | Site manager interviews; access event review with the privacy officer |
| SEG-C04 Educational institutions | One tenant settings and user record for campus-wide locker assignment and credential issue | Tenant admin interviews; credential issue task review |
| SEG-C05 Property and facility managers | One occupancy, device health, and alert view across managed facilities | Site operations interviews; dashboard task review |
| SEG-C06 Government agencies | Custody chain records and audit exports for evidence and key control under agency access rules | Custody chain review; export sample inspection with counsel input |

## 5. Goals GOAL-01 to GOAL-08

Writers restate charter success measures and PRD goals as source-stated targets. No result evidence exists in the sources. Each row gives the outcome, the source-stated target, and a pointer to the measure definition in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md). The KPI model defines the counting unit, period, and source system per measure before a writer reports a value.

Contradiction C-12 records tension across the target sets. Project context sets a headline target of 500 or more tenants. The SPEC growth table reaches 200 customers at 12 months against the same 10,000-device endpoint. Writers preserve both sets and resolve zero values in the KPI model. Readers find C-12 in the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md).

| Goal ID | Goal | Outcome | Source-stated target | Measure definition pointer | Status |
|---|---|---|---|---|---|
| GOAL-01 | Market penetration | Tenant organisations adopt LockSys as the operated locker service | 50 customers at 3 months; 100 at 6 months; 200 at 12 months. Project context states 500 or more tenants under C-12 | Measure definition in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) | Proposed. Source-stated target |
| GOAL-02 | Revenue | Subscription revenue funds the operated service | USD 50K monthly recurring revenue at 3 months; USD 100K at 6 months; USD 200K at 12 months | Measure definition in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) | Proposed. Source-stated target |
| GOAL-03 | Connected estate | Sites connect locker devices to the operated service | 500 devices at 3 months; 2,000 at 6 months; 10,000 at 12 months | Measure definition in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) | Proposed. Source-stated target |
| GOAL-04 | Reliability | Operators trust live locker state and alert handling | 99.9 percent platform uptime | Measure definition in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) | Proposed. Source-stated target |
| GOAL-05 | Compliance | Auditors pass LockSys control evidence at assessment | 100 percent compliance audit pass rate | Measure definition in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) | Proposed. Source-stated target |
| GOAL-06 | Deployment speed | A tenant reaches operated lockers with short deployment effort | 2 weeks per customer at 3 months; 1 week at 6 months; 3 days at 12 months | Measure definition in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) | Proposed. Source-stated target |
| GOAL-07 | Compliance cost | Tenant organisations spend less on compliance work with shared controls | 40 percent reduction at 3 months; 60 percent at 6 months; 80 percent at 12 months against a USD 100K per year baseline | Measure definition in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) | Proposed. Baseline figure Unknown under Section 2 |
| GOAL-08 | Customer satisfaction | Recipients and operators rate the service with a strong score | Net Promoter Score greater than 50 at 12 months | Measure definition in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) | Proposed. Source-stated target |

The PRD records each review date as Unknown. Source texts state month offsets and state no calendar date. The sponsor product owner sets review dates at the first FORUM-01 session and records the dates in the canonical decision log.

## 6. Non-goals

The charter and the PRD exclude the topics in this section from the LockSys build scope. Writers preserve each exclusion in requirements work. A reviewer raises an exclusion through a decision request to the accountable approver in the governance model.

| ID | Non-goal | Source position | Status |
|---|---|---|---|
| NG-01 | Custom firmware | The charter excludes custom firmware. Hardware partners supply device firmware | Proposed exclusion |
| NG-02 | Custom payment processing | The charter excludes a custom payment gateway. The PRD assigns payment processing to a provider (Stripe in the PRD capability summary) and subscription billing to the platform | Proposed exclusion |
| NG-03 | Native mobile applications in v1 | The charter records native apps as a v1 non-goal under C-07. DEC-P00-01 assigns the channel decision to the sponsor and product owner. The interim planning default holds responsive web and PWA scope open | Proposed. Decision DEC-P00-01 pending |
| NG-04 | Custom ML/AI in v1 | The charter excludes custom ML/AI | Proposed exclusion |
| NG-05 | Blockchain and Web3 | The charter and the PRD exclude blockchain | Proposed exclusion |
| NG-06 | Video surveillance | The charter and the PRD exclude video surveillance | Proposed exclusion |

The charter also excludes custom email and SMS providers and white-label mobile apps. The PRD also excludes on-premise deployment and internationalisation. Contradiction C-06 preserves the deployment conflict between the cloud deployment source text and a self-hosted architecture design. Writers keep each exclusion and each conflict visible until an accountable approver records an outcome.

## 7. Positioning against alternatives

Writers position LockSys against three adoption paths an organisation weighs. Each cost driver in this section restates a source claim from Section 2 and carries Unknown verification. The sponsor and product owner STK-03 weigh positioning input in FORUM-01. Stakeholder interviews supply tenant evidence for each path.

| Alternative | Path the organisation runs | Cost and risk driver | Evidence status |
|---|---|---|---|
| Build an in-house locker platform | The organisation funds a platform team, device integration work, and compliance controls per tenant estate | Engineering and integration effort repeats per estate; source texts claim 3 to 6 month integration projects | Proposed. Source claim; duration figure Unknown |
| Adopt one vendor suite under lock-in | The organisation operates one vendor hardware and software ecosystem across sites | Exit steps and data export terms bind future moves; source texts claim lock-in to proprietary ecosystems | Proposed. Source assertion; switching cost Unknown |
| Keep fragmented incumbent tools | Site teams run separate tools per vertical and reconcile records through manual work | Record joins stay manual across tools; compliance evidence gathers per tool | Proposed. Source assertion; effort record absent |
| Adopt LockSys | The tenant organisation runs the operated service with tenant isolation, hardware-agnostic integration, live monitoring, and compliance support | Subscription terms set the platform cost; device and site readiness set deployment effort. GOAL-06 restates the source-stated deployment targets | Proposed. Validation through stakeholder interviews |

## 8. Traceability and status note

Section 5 goals trace to outcomes OUT-01 through OUT-11 in the [business problem and outcomes](../02-business-analysis/business-problem-and-outcomes.md) document. Measure definitions trace to the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md). Segment candidates trace to the [vertical catalog](vertical-catalog.md). Purpose, success measures, and exclusions trace to the [project charter](../05-projects/locksys/00-governance/project-charter.md). Goals, affected users, and scope exclusions trace to the [PRD](../05-projects/locksys/01-requirements/prd.md). Decision DEC-P00-01 and contradiction C-12 stay open items with named owners in the governance model and the contradiction log.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the vision Proposed and claim sponsor approval for zero goals.
