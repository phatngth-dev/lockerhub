---
id: BA-NEEDS
title: LockSys Stakeholder Needs Register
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

# LockSys Stakeholder Needs Register

## Purpose and scope

The A3 analyst records stakeholder needs for Phase 02. The A4 requirements engineer reviews the register for requirement trace input. Readers use rows NEED-01 through NEED-32 to seed Phase 04 stakeholder requirements with trace links to STK and ACT rows, source sections, and goals.

Writers state each need at stakeholder level. Writers leave testable shall-statements, numeric thresholds, and timing values to Phase 04. Writers mark every row Proposed. Writers name roles and organisation types and name no person.

Every row carries the same priority basis. Writers record priority as Unknown until the sponsor prioritizes. No sponsor ranking record exists in tracked sources, so writers rank no need here.

## Sources

Writers take stakeholder goals, concerns, influence, and impact from the [stakeholder register](../01-product/stakeholder-register.md). Writers take runtime actors, surfaces, journeys, and domain rules from Sections 2, 3, 5, and 6 of [end-to-end system design discovery](../05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md). Writers take authorization scope from Section 3 of the [persona and role catalog](../01-product/persona-role-catalog.md). Writers take decision duties from the [LockSys project charter](../05-projects/locksys/00-governance/project-charter.md) through the register charter mapping. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

## Goal labels used here

Writers reference related goals by GOAL label from the sibling product vision document, [product-vision.md](../01-product/product-vision.md) Section 5. Writers use this label set:

| Label | Goal name in the product vision document |
|---|---|
| GOAL-01 | Market penetration |
| GOAL-02 | Revenue |
| GOAL-03 | Connected estate |
| GOAL-04 | Reliability |
| GOAL-05 | Compliance |
| GOAL-06 | Deployment speed |
| GOAL-07 | Compliance cost |
| GOAL-08 | Customer satisfaction |

## How to read a row

| Column | Meaning |
|---|---|
| Stakeholder | STK row from the stakeholder register, ACT anchor from discovery Section 2, or both. |
| Need statement | One stakeholder-level need. The statement names the actor, the outcome, and the guardrail where a source records one. |
| Source | Existing document section that states the goal or concern behind the need. |
| Priority basis | Unknown until sponsor prioritizes. Writers repeat the basis in every row. |
| Related goals | GOAL labels from the table above. |
| Evidence status | Proposed for every row. The tracked repository holds zero product implementation evidence. |

## 1. Executive needs

| ID | Stakeholder | Need statement | Source | Priority basis | Related goals | Evidence status |
|---|---|---|---|---|---|---|
| NEED-01 | STK-01 Executive sponsor | Approve the scope envelope and resolve channel scope (DEC-P00-01) and deployment mode (DEC-P00-03) before spend commits against either decision. | [stakeholder register](../01-product/stakeholder-register.md) STK-01; open decisions table | Unknown until sponsor prioritizes | GOAL-03; GOAL-06 | Proposed |
| NEED-02 | STK-02 Steering committee | Arbitrate priority conflicts and approve phase gates from evidence records with a name and a date. | [stakeholder register](../01-product/stakeholder-register.md) STK-02 | Unknown until sponsor prioritizes | GOAL-05 | Proposed |
| NEED-03 | STK-03 Product owner | Set scope and priority with drift controls across module counts and channel claims. | [stakeholder register](../01-product/stakeholder-register.md) STK-03; charter decision mapping | Unknown until sponsor prioritizes | GOAL-01; GOAL-06 | Proposed |

## 2. Business needs

| ID | Stakeholder | Need statement | Source | Priority basis | Related goals | Evidence status |
|---|---|---|---|---|---|---|
| NEED-04 | STK-09 Domain expert | Supply locker lifecycle rules and exception cases with one decided hold, reminder, grace, and auto-return timing set. | [stakeholder register](../01-product/stakeholder-register.md) STK-09; discovery Section 6.3, contradiction C-58 | Unknown until sponsor prioritizes | GOAL-04; GOAL-08 | Proposed |
| NEED-05 | STK-55 Partner organisation lead | Align carrier cut-off times, facility partner workflows, hold rules, and return handling into one partner workflow set. | [stakeholder register](../01-product/stakeholder-register.md) STK-55 and STK-13 | Unknown until sponsor prioritizes | GOAL-01; GOAL-03 | Proposed |
| NEED-06 | STK-06 Business analyst | Define problems from stakeholder evidence before solutions, with needs traced to STK and ACT rows. | [stakeholder register](../01-product/stakeholder-register.md) STK-06 | Unknown until sponsor prioritizes | GOAL-01 | Proposed |
| NEED-07 | STK-08 Requirements engineer | Receive needs in testable form with trace links to ACT anchors and a verification method per need. | [stakeholder register](../01-product/stakeholder-register.md) STK-08 | Unknown until sponsor prioritizes | GOAL-04; GOAL-05 | Proposed |
| NEED-08 | STK-10 Service designer | Design one service blueprint across office, mobile, kiosk, CLI, and API handoffs with no surface silos. | [stakeholder register](../01-product/stakeholder-register.md) STK-10; discovery Section 4 | Unknown until sponsor prioritizes | GOAL-04; GOAL-08 | Proposed |

## 3. Operations needs

| ID | Stakeholder | Need statement | Source | Priority basis | Related goals | Evidence status |
|---|---|---|---|---|---|---|
| NEED-09 | STK-48 Site manager (ACT-03) | Monitor occupancy, device dashboards, and exceptions, and dispatch prioritized work orders from one view. | [stakeholder register](../01-product/stakeholder-register.md) STK-48; discovery Journey C | Unknown until sponsor prioritizes | GOAL-03; GOAL-04 | Proposed |
| NEED-10 | STK-50 Courier (ACT-05) | Deposit parcels by assignment scan and confirm deposit or return under delivery time pressure. | [stakeholder register](../01-product/stakeholder-register.md) STK-50; discovery Journey B | Unknown until sponsor prioritizes | GOAL-04; GOAL-08 | Proposed |
| NEED-11 | STK-51 Technician (ACT-08) | Act on work orders with on-site device state that matches platform state, on a settled on-site surface. | [stakeholder register](../01-product/stakeholder-register.md) STK-51; discovery Section 8, question 2 | Unknown until sponsor prioritizes | GOAL-03; GOAL-04 | Proposed |
| NEED-12 | STK-45 Support and service desk lead (ACT-12) | Handle incidents and escalate to site manager or technician roles with case context and governed elevated access. | [stakeholder register](../01-product/stakeholder-register.md) STK-45; [persona and role catalog](../01-product/persona-role-catalog.md) Section 3 | Unknown until sponsor prioritizes | GOAL-04; GOAL-08 | Proposed |
| NEED-13 | ACT-06 IT Admin | Control device checkout and check-in, charging locker assignment, maintenance schedules, and MDM exchange. | Discovery Section 2, ACT-06 row; Journey E in [discovery](../05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md) | Unknown until sponsor prioritizes | GOAL-04 | Proposed |
| NEED-14 | STK-49 Operator | Run daily locker operations at an assigned site with reasoned, audited manual overrides. | [stakeholder register](../01-product/stakeholder-register.md) STK-49; discovery Section 6.1, FR-017 | Unknown until sponsor prioritizes | GOAL-04 | Proposed |
| NEED-15 | STK-38 SRE and operations engineer | Operate monitoring, alerting, and recovery paths for device network and platform faults. | [stakeholder register](../01-product/stakeholder-register.md) STK-38 | Unknown until sponsor prioritizes | GOAL-04 | Proposed |

## 4. Compliance needs

| ID | Stakeholder | Need statement | Source | Priority basis | Related goals | Evidence status |
|---|---|---|---|---|---|---|
| NEED-16 | STK-21 Privacy officer | Minimise personal data including biometric templates and location history, with retention limits and subject rights. | [stakeholder register](../01-product/stakeholder-register.md) STK-21; discovery Section 8, questions 6 and 10 | Unknown until sponsor prioritizes | GOAL-05; GOAL-07 | Proposed |
| NEED-17 | STK-22 Information security lead | Govern authentication scopes and offline credential behaviour against credential misuse and device command abuse. | [stakeholder register](../01-product/stakeholder-register.md) STK-22; discovery Section 8, questions 1 and 5 | Unknown until sponsor prioritizes | GOAL-04; GOAL-05 | Proposed |
| NEED-18 | STK-23 Risk and compliance lead | Hold regulatory requirements to jurisdiction applicability assessments and audit evidence. | [stakeholder register](../01-product/stakeholder-register.md) STK-23 and STK-20 | Unknown until sponsor prioritizes | GOAL-05; GOAL-07 | Proposed |
| NEED-19 | STK-28 Accessibility specialist | Meet the WCAG 2.2 AA candidate target and FR-011 locker counts across kiosk reach, focus order, and screen reader labels. | [stakeholder register](../01-product/stakeholder-register.md) STK-28; discovery Section 6.4, FR-011 | Unknown until sponsor prioritizes | GOAL-05; GOAL-08 | Proposed |
| NEED-20 | STK-19 Evidence consultant; ACT-07 Law Enforcement Officer | Maintain an intact custody chain from registration through signed export for court or audit use. | [stakeholder register](../01-product/stakeholder-register.md) STK-19; discovery Section 6.2, FR-037 to FR-042 | Unknown until sponsor prioritizes | GOAL-05 | Proposed |
| NEED-21 | STK-54 Auditor (ACT-11) | Review compliance logs, access trails, and audit reports, and export audit evidence without alteration or truncation. | [stakeholder register](../01-product/stakeholder-register.md) STK-54; [persona and role catalog](../01-product/persona-role-catalog.md) ACT-11 row | Unknown until sponsor prioritizes | GOAL-05; GOAL-07 | Proposed |

## 5. Commercial needs

| ID | Stakeholder | Need statement | Source | Priority basis | Related goals | Evidence status |
|---|---|---|---|---|---|---|
| NEED-22 | STK-42 Billing lead (ACT-09) | Operate invoices, payments, refunds, and renewals with decided grace, reminder, and failed-payment timing. | [stakeholder register](../01-product/stakeholder-register.md) STK-42; discovery Section 6.5, FR-054 | Unknown until sponsor prioritizes | GOAL-02 | Proposed |
| NEED-23 | STK-41 Finance lead | Define money targets with counting unit, period, and source system before revenue reporting starts. | [stakeholder register](../01-product/stakeholder-register.md) STK-41 | Unknown until sponsor prioritizes | GOAL-02 | Proposed |
| NEED-24 | STK-43 Sales lead | Commit tenant pipeline and partner terms inside decided channel and deployment scope. | [stakeholder register](../01-product/stakeholder-register.md) STK-43 | Unknown until sponsor prioritizes | GOAL-01; GOAL-02 | Proposed |
| NEED-25 | STK-25 Procurement lead | Select vendors and operate contracts against model, revision, and firmware evidence packs. | [stakeholder register](../01-product/stakeholder-register.md) STK-25 and STK-16 | Unknown until sponsor prioritizes | GOAL-03; GOAL-06 | Proposed |
| NEED-26 | STK-44 Customer success lead | Onboard tenants past administrator turnover and track adoption with named metrics. | [stakeholder register](../01-product/stakeholder-register.md) STK-44 | Unknown until sponsor prioritizes | GOAL-01; GOAL-08 | Proposed |

## 6. User needs

| ID | Stakeholder | Need statement | Source | Priority basis | Related goals | Evidence status |
|---|---|---|---|---|---|---|
| NEED-27 | STK-53 Recipient and end user (ACT-04) | Rent lockers, present QR or PIN credentials, recover from credential loss, and view rental and parcel history. | [stakeholder register](../01-product/stakeholder-register.md) STK-53; discovery Journeys A and B in [discovery](../05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md) | Unknown until sponsor prioritizes | GOAL-04; GOAL-08 | Proposed |
| NEED-28 | STK-47 Tenant administrator (ACT-02) | Manage organisation settings, users, billing, and branding inside one tenant scope without cross-tenant effect. | [stakeholder register](../01-product/stakeholder-register.md) STK-47; discovery Journey D | Unknown until sponsor prioritizes | GOAL-01; GOAL-06 | Proposed |
| NEED-29 | ACT-01 Platform Admin | Create tenants, set feature flags and SLA parameters, and suspend, export, or delete tenants under audit. | Discovery Section 2, ACT-01 row; Journey D in [discovery](../05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md) | Unknown until sponsor prioritizes | GOAL-03; GOAL-06 | Proposed |
| NEED-30 | STK-33 API and integration engineer; ASTAKE-INT-01 API integrator | Integrate through registered applications, held API keys, signed webhooks, and rate limits inside signed contract versions. | [stakeholder register](../01-product/stakeholder-register.md) STK-33; discovery Section 2, ASTAKE-INT-01 row | Unknown until sponsor prioritizes | GOAL-03; GOAL-06 | Proposed |
| NEED-31 | STK-14 Facility consultant | Place locker banks only where power, space, staffing, and network capacity support daily operation. | [stakeholder register](../01-product/stakeholder-register.md) STK-14 | Unknown until sponsor prioritizes | GOAL-03; GOAL-06 | Proposed |
| NEED-32 | STK-52 Security staff | Witness tamper events, guard the site, and support emergency access with a second witness and a record. | [stakeholder register](../01-product/stakeholder-register.md) STK-52 | Unknown until sponsor prioritizes | GOAL-04; GOAL-05 | Proposed |

## 7. Unknowns and next steps

| Item | Status | Next step |
|---|---|---|
| Sponsor priority order for NEED-01 to NEED-32 | Unknown | Sponsor ranks needs at the steering gate; writers update the priority basis column from the decision record |
| Person names for STK and ACT rows | Unknown | Sponsor office supplies names or confirms role-only operation |
| GOAL label assignment per need | Proposed | A0 architect confirms each NEED to GOAL mapping against the product vision document at integration |
| Timing values behind NEED-04, NEED-10, and NEED-22 | Unknown | Domain Expert with Product Manager decides hold and renewal values; writers cite the decision record |
| Jurisdiction applicability behind NEED-16 and NEED-18 | Unknown | Legal counsel issues written applicability notes per jurisdiction (stakeholder register row STK-20) |
| Field validation for user needs NEED-27 to NEED-32 | Unknown | Phase 05 contextual interviews and task tests per stakeholder-register engagement methods |

Phase 04 traces each NEED row to stakeholder requirements with verification methods. Phase 04 keeps the NEED ID stable and adds FR links in the traceability matrix. Writers change no NEED statement in Phase 04 without a change record.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark every need Proposed and claim sponsor agreement for zero rows.
