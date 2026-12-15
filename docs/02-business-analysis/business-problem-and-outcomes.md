---
id: BA-PROB
title: LockSys Business Problem and Outcomes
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

# LockSys Business Problem and Outcomes

Status: Proposed. The A3 analyst records the business problem tree, the figure register, and stakeholder outcomes for Phase 02. The A4 requirements engineer reviews the outcome rows for trace input to requirements. The companion [product vision](../01-product/product-vision.md) states the vision statement, segment candidates, and goals GOAL-01 to GOAL-08. The [stakeholder register](../01-product/stakeholder-register.md) names engagement groups STK-01 to STK-56. The [persona and role catalog](../01-product/persona-role-catalog.md) anchors runtime actors ACT-01 to ACT-12. Writers mark each pain claim Unknown where source texts assert the pain and carry no interview record.

Authorities: the [project charter](../05-projects/locksys/00-governance/project-charter.md) states the problem facets, success measures, and constraints. The [PRD](../05-projects/locksys/01-requirements/prd.md) states goals, actor pain points, and scope. The [stakeholder governance model](../00-governance/stakeholder-governance.md) assigns decisions to accountable approvers and forums. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

## 1. Problem statement and evidence bound

Organisation teams run locker operations across fragmented tools and hardware estates and reconcile records through manual work. Integration effort grows per estate. Compliance evidence gathers per tool and per site. A proprietary vendor stack binds exit steps to vendor terms. Source labels SPEC and the BMAD product brief state each facet. The charter and the PRD restate each facet as a source claim and record the verification gap in the same passage.

Writers bound each claim in this document to the tracked evidence. The charter records a SPEC attribution of market percentages and dollar figures to interviews with 50 or more organisations through the PRFAQ. No interview record exists in the repository. The PRD actor table states pain points per actor from source texts. Writers carry each pain point as a source assertion and mark verification Unknown. Section 3 registers each market and revenue figure with Unknown status. Section 4 restates each target as source-stated under contradiction C-12.

## 2. Problem tree

| Level | ID | Statement | Affected stakeholders | Evidence status |
|---|---|---|---|---|
| Problem | PRB-01 | An organisation operates locker services across several verticals with no single management record for assignment, custody, device state, and audit evidence | ACT-01 Platform Admin; ACT-02 Tenant Admin; ACT-03 Site Manager; ACT-06 IT Admin | Proposed. Source assertion per SPEC and product brief; verification Unknown |
| Driver | DRV-01 Fragmentation | Separate tools per vertical and per site split assignment, credential, and billing records across systems | ACT-02 Tenant Admin; ACT-03 Site Manager; ACT-09 Finance Manager; ACT-12 Support Agent | Unknown. PRD pain rows state complex user management, unclear billing, and issue visibility gaps as source assertions |
| Driver | DRV-02 Integration effort | Each estate integration connects vendor-specific controllers, readers, and protocols through custom project work | ACT-10 Hardware Integrator; ACT-01 Platform Admin; ACT-03 Site Manager | Unknown. Source texts claim 3 to 6 month integration projects; project record absent |
| Driver | DRV-03 Compliance burden | Each tool and site gathers access trails, retention proof, and audit exports through separate evidence work; framework applicability stays unassessed | ACT-01 Platform Admin; ACT-07 Law Enforcement Officer; ACT-11 Security Auditor | Unknown. Source texts claim USD 100K or more per year in compliance projects; spend record absent. Applicability Unknown per framework in the charter |
| Driver | DRV-04 Vendor lock-in | Proprietary hardware ecosystems bind devices, firmware, and data flows to one vendor stack and raise exit steps | ACT-10 Hardware Integrator; ACT-02 Tenant Admin; ACT-06 IT Admin | Unknown. Source assertion exists; contract and switching record absent |
| Effect | EFF-01 Continued spend | The organisation keeps funding custom integration and compliance work per estate | STK-41 Finance lead; STK-47 Tenant administrator; ACT-09 Finance Manager | Unknown. Dollar figures in Section 3 carry no supporting record |
| Effect | EFF-02 Audit exposure | Gaps in custody and access trails weaken audit outcomes for regulated custody work | ACT-07 Law Enforcement Officer; ACT-11 Security Auditor; STK-54 Auditor | Proposed. Framework applicability assessment pending with counsel and the privacy officer |
| Effect | EFF-03 Manual workarounds | Site teams reconcile state through manual override, phone calls, and paper records at unattended banks | ACT-03 Site Manager; ACT-05 Courier; ACT-08 Maintenance Technician; ACT-12 Support Agent | Unknown. Process observation record pending in Phase 02 stakeholder work |

Process analysts test DRV-01 to DRV-04 through site walkthroughs with STK-47 to STK-53 groups. The business analyst records findings under the engagement methods in the stakeholder register. A finding raises a pain status from Unknown to a recorded observation and cites the session date, site type, and recorder role.

## 3. Market and revenue figure register

Writers mark each figure in this register Unknown. The charter records the SPEC attribution through the PRFAQ to interviews with 50 or more organisations. The repository holds no interview list, transcript, consent record, dataset, or analysis file for the attributed interviews. Market criteria for this register cover market size values, percentage figures, and revenue-relative figures. Writers state no market size value in this document.

| ID | Figure in source words | Source label | Value in tracked restatements | Status | Evidence a reviewer needs |
|---|---|---|---|---|---|
| FIG-01 | Organisations with multi-vendor integration trouble | SPEC through PRFAQ, restated in the charter and the PRD | Percentage topic recorded; tracked restatements carry no numeral row | Unknown | Interview record with organisation list, method, and finding per organisation |
| FIG-02 | Organisations overspending on compliance | SPEC through PRFAQ, restated in the charter and the PRD | Percentage topic recorded; tracked restatements carry no numeral row | Unknown | Interview record with spend definition and finding per organisation |
| FIG-03 | Organisations with a unified management gap | SPEC through PRFAQ, restated in the charter and the PRD | Percentage topic recorded; tracked restatements carry no numeral row | Unknown | Interview record with gap definition and finding per organisation |
| FIG-04 | Integration project duration | Product brief and SPEC, restated in the charter and the PRD | 3 to 6 months per project | Unknown | Dated project records or interview findings with duration per project |
| FIG-05 | Compliance project cost | Product brief and SPEC, restated in the charter and the PRD | USD 100K or more per year | Unknown | Dated spend records with cost breakdown per organisation |
| FIG-06 | GDPR fine exposure in inaction costs | Product brief, restated in the PRD | Up to 4 percent of revenue | Unknown in repository evidence. Counsel verification pending per framework assessment | Written counsel assessment with jurisdiction, data scope, and penalty basis |
| FIG-07 | Interview base for market figures | SPEC through PRFAQ, restated in the charter | 50 or more organisations | Unknown. Record absent in the repository | Interview list with dates, method, and consent record per organisation |
| FIG-08 | Market size figures | Source texts restated in the charter and the PRD | No market size value with a supporting record | Unknown | Cited market study with publisher, scope, edition, and retrieval date in the standards and sources register |

FIG-05 doubles as the GOAL-07 baseline in the vision document. Writers measure a reduction against a verified baseline after a spend record lands. FIG-06 doubles as a revenue-relative figure and carries Unknown status in this register. Counsel STK-20, the privacy officer STK-21, and the risk and compliance lead STK-23 own applicability assessments per framework.

## 4. Targets restated as source-stated values

Writers restate GOAL-01 to GOAL-08 targets from the charter success measures and the PRD goal table. Section 5 of the [product vision](../01-product/product-vision.md) carries the goal rows. Writers invent zero target in this document. Each target carries Proposed status and claims no measured result.

Contradiction C-12 records the target tension. Project context states 500 or more tenants and 10,000 or more concurrent devices. The SPEC growth table reaches 200 customers at 12 months against the same 10,000-device endpoint. The charter preserves both sets and requires a counting unit, period, and source system per metric before a writer reports a value. Readers find C-12 in the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md). The [business KPI and measurement model](business-kpi-and-measurement-model.md) defines each measure. The sponsor product owner approves reconciled targets through FORUM-01.

## 5. Outcomes OUT-01 to OUT-11

Each outcome names the stakeholder actor, the tied goal, the pain evidence status, and the success signal definition pointer. Pain evidence status Unknown marks a source assertion from the PRD actor table with no interview record behind the assertion. The success signal column points to the measure definition in the KPI model. Writers record a measured value through the source system the KPI model names.

| Outcome ID | Outcome | Stakeholder | Goal | Pain evidence status | Success signal definition pointer | Status |
|---|---|---|---|---|---|---|
| OUT-01 | A tenant administrator runs organisation settings, users, billing, and branding from one tenant record | ACT-02 Tenant Admin; STK-47 Tenant administrator | GOAL-01; GOAL-06 | Unknown. PRD states complex user management and unclear billing as source assertions | Deployment signal in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-02 | A site manager monitors occupancy, device health, and alerts from one live view and clears exceptions with a record | ACT-03 Site Manager; STK-48 Site manager | GOAL-04 | Unknown. PRD states real-time visibility and quick exception handling needs as source assertions | Uptime and deployment signals in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-03 | A courier deposits a parcel and a recipient picks up the parcel through a credential flow with a shared record | ACT-05 Courier; ACT-04 End User; STK-50 Courier; STK-53 Recipient and end user | GOAL-08 | Unknown. PRD states locker availability, size matching, complex authentication, and lost credential pain as source assertions | Satisfaction signal in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-04 | An IT admin tracks device checkout, check-in, charging state, and maintenance schedule in one custody record | ACT-06 IT Admin | GOAL-03; GOAL-06 | Unknown. PRD states charging status and maintenance scheduling pain as a source assertion | Connected estate signal in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-05 | An evidence officer registers items, moves custody, and exports a complete custody chain per item | ACT-07 Law Enforcement Officer; ACT-11 Security Auditor | GOAL-05; GOAL-07 | Unknown. PRD states chain of custody integrity and compliance pain as a source assertion | Audit pass signal in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-06 | A technician acts on a work order with fault history and parts state in the same record | ACT-08 Maintenance Technician; STK-51 Technician | GOAL-04 | Unknown. PRD states work order visibility and parts availability pain as source assertions | Uptime signal in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-07 | A finance manager reconciles plans, invoices, and usage revenue from platform records | ACT-09 Finance Manager; STK-42 Billing and revenue operations lead | GOAL-02 | Unknown. PRD states complex pricing models and usage tracking pain as source assertions | Revenue signal in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-08 | A security auditor reviews access trails and exports audit evidence with record integrity intact | ACT-11 Security Auditor; STK-54 Auditor | GOAL-05; GOAL-07 | Unknown. PRD states audit trail completeness and data integrity pain as source assertions | Audit pass and compliance cost signals in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-09 | A hardware integrator connects controllers and readers across vendors through documented device interfaces | ACT-10 Hardware Integrator; STK-16 Locker manufacturer and firmware specialist | GOAL-03; GOAL-06 | Unknown. PRD states vendor-specific protocol and firmware update pain as a source assertion | Connected estate and deployment signals in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-10 | A platform admin provisions tenants with isolation controls and compliance automation across the estate | ACT-01 Platform Admin | GOAL-01; GOAL-05 | Unknown. PRD states multi-tenant isolation and compliance automation pain as source assertions | Customer and audit pass signals in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |
| OUT-11 | The sponsor counts customers, connected devices, and recurring revenue with defined units and reconciled targets under C-12 | STK-01 Executive sponsor; STK-03 Product owner | GOAL-01; GOAL-02; GOAL-03 | Unknown. Charter and PRD state target tension with no counting definition; measurement record absent | Customer, device, and revenue signals in the [business KPI and measurement model](business-kpi-and-measurement-model.md) | Proposed |

## 6. Evidence actions and decision ownership

The sponsor and product owner STK-03 own goal approval and target reconciliation through FORUM-01. The business analyst STK-06 gathers interview records through the register engagement methods for STK-47 to STK-56. A record needs an organisation type, a session date, a recorder role, a method note, and findings per driver DRV-01 to DRV-04. Counsel STK-20 records framework applicability per jurisdiction before a writer claims compliance for a regime. The KPI model owner defines each counting unit, period, and source system before the first measured value enters a report.

## 7. Traceability and status note

PRB-01 traces to the purpose and problem passages in the [project charter](../05-projects/locksys/00-governance/project-charter.md) and Section 1 of the [PRD](../05-projects/locksys/01-requirements/prd.md). FIG-01 to FIG-08 trace to the charter evidence bound and PRD goal and problem passages. OUT-01 to OUT-11 trace to GOAL-01 to GOAL-08 in the [product vision](../01-product/product-vision.md) and to actors ACT-01 to ACT-11 in the [persona and role catalog](../01-product/persona-role-catalog.md). Success signals trace to measure definitions in the [business KPI and measurement model](business-kpi-and-measurement-model.md). Contradiction C-12 traces to the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md).

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the problem tree and outcomes Proposed and mark each figure Unknown.
