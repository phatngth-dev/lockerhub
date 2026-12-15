---
id: SR-CAT
title: LockSys Stakeholder Requirements Catalog
status: draft
owner: A4-requirements-engineer
reviewers:
  - A3-product-business-analyst
  - A5-enterprise-system-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "eb3634b0407fa0130c44d4e6c085a266e0733d8b"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15288
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Stakeholder Requirements Catalog (SR-CAT)

Status: Proposed. The Requirements Engineer (A4) owns this catalog. The Product and Business Analyst (A3), the Enterprise and System Architect (A5), and the Documentation Architect (A0) review this catalog. Writers claim approval for zero rows in this catalog. Person names stay Unknown. This catalog proves no product implementation.

## 1. Purpose and scope

Writers derive stakeholder requirements SR-001 to SR-032 from stakeholder needs NEED-01 to NEED-32 in the [stakeholder needs register](../02-business-analysis/stakeholder-needs.md). Readers use each SR row as the testable Phase 04 successor record for one NEED row. The functional requirements document in this requirements set splits each SR row into surface and workflow requirements. Writers keep the NEED ID stable and change zero NEED statement in this catalog.

Writers take goals GOAL-01 to GOAL-08 from Section 5 of the [product vision](../01-product/product-vision.md), outcomes OUT-01 to OUT-11 from the [business problem and outcomes](../02-business-analysis/business-problem-and-outcomes.md), processes PROC-01 to PROC-13 from the [business process catalog](../02-business-analysis/business-process-catalog.md), and decision duties from the [decision rights and RACI](../00-governance/decision-rights-and-raci.md). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

## 2. Derivation rule

Writers apply one derivation rule to NEED-01 to NEED-32:

1. Writers map one SR row to one NEED row with matching numbers. SR-001 derives from NEED-01, SR-002 derives from NEED-02, and so on through SR-032 from NEED-32.
2. Writers split zero NEED rows in this catalog. A compound NEED statement keeps one SR row and carries enumerated clauses (a), (b), and (c) inside the statement cell. Writers record the split rationale in Section 5: one process owner and one verification method cover the clauses, and the functional requirements document performs the surface split.
3. Writers state each SR statement with shall clauses and a named system or record actor. Writers insert zero numeric threshold, timing value, or target that a source row leaves Unknown.
4. Writers keep a decision gate inside the SR statement where a NEED row names a pending decision. The statement names the decision ID and the accountable role. The gated value reads Unknown until the accountable role records the value.
5. Writers carry priority as Unknown in every row until the sponsor prioritizes. Writers carry status as Proposed in every row. Writers change zero priority or status value in this catalog.

## 3. How to read a row

| Column | Meaning |
|---|---|
| Stakeholder requirement | Testable shall statement derived from the NEED row. Clauses (a), (b) name separable obligations inside one NEED row. |
| Source | NEED ID, stakeholder STK or runtime ACT anchor, and GOAL or OUT trace. Writers take STK and ACT anchors from the needs register row. |
| Rationale | Business driver, goal, or outcome that grounds the requirement. Writers name the driver in words. |
| Owner role | Single stakeholder-side role accountable for acceptance of the requirement. Delivery approval duties stay with the accountable roles in the decision rights and RACI matrix. |
| Priority | Unknown until sponsor prioritizes. Writers repeat the basis in every row. |
| Status | Proposed for every row. |
| Verification method | Test names a pass or fail scenario. Inspection names a record set a reviewer checks against the statement. Analysis names a definition review with a recorded outcome. |

## 4. Stakeholder requirements

| ID | Stakeholder requirement (shall) | Source | Rationale | Owner role | Priority | Status | Verification method |
|---|---|---|---|---|---|---|---|
| SR-001 | The program record shall block spend commitment against (a) channel scope until DEC-P00-01 records the channel set with maker name and date, and (b) deployment mode until DEC-P00-03 records the mode in an architecture decision record. | NEED-01; STK-01 Executive Sponsor; GOAL-03, GOAL-06; OUT-11 | Sponsor controls scope envelope before money commits (DEC-RACI-01, DEC-RACI-02). | Executive Sponsor (STK-01); Product Owner for clause (a) | Unknown until sponsor prioritizes | Proposed | Inspection of decision log entries for DEC-P00-01 and DEC-P00-03 |
| SR-002 | The steering record shall arbitrate priority conflicts and approve each phase gate from an evidence record carrying maker name and date. A gate approval with no named evidence record shall fail review. | NEED-02; STK-02 Steering Committee; GOAL-05 | Steering decisions need auditable evidence (Section 4 escalation ladder in the RACI matrix). | Steering Committee (STK-02) | Unknown until sponsor prioritizes | Proposed | Inspection of gate evidence records |
| SR-003 | The scope record shall set scope and priority against a module count baseline and channel claims tied to DEC-P00-01. Each scope change shall record drift against the baseline before approval. | NEED-03; STK-03 Product Owner; GOAL-01, GOAL-06; OUT-11 | Drift controls keep module counts and channel claims consistent. | Product Owner (STK-03) | Unknown until sponsor prioritizes | Proposed | Inspection of scope baseline and drift records |
| SR-004 | The rules record shall state locker lifecycle rules and exception cases per vertical (PROC-04 to PROC-08). Hold, reminder, grace, and auto-return timing shall come from one decision record by the Domain Expert with the Product Manager. Timing values read Unknown at issue. | NEED-04; STK-09 Domain Expert; GOAL-04, GOAL-08 | One timing set prevents conflicting hold behaviour across PROC-05 and PROC-08. | Domain Expert (STK-09) | Unknown until sponsor prioritizes | Proposed | Inspection of lifecycle rules record and timing decision record |
| SR-005 | The partner workflow set shall define carrier cut-off times, facility partner steps, hold rules, and return handling in one record set referenced by deposit, pickup, and return processes. | NEED-05; STK-55 Partner Organisation Lead, STK-13; GOAL-01, GOAL-03 | One partner workflow set ends per-partner rule drift (DRV-02 integration effort). | Partner Organisation Lead (STK-55) | Unknown until sponsor prioritizes | Proposed | Inspection of partner workflow set against PROC-04, PROC-05, PROC-08 |
| SR-006 | The problem record shall define each problem from stakeholder evidence before a solution record opens, with each need traced to STK and ACT rows. | NEED-06; STK-06 Business Analyst; GOAL-01; PRB-01, DRV-01 to DRV-04 | Evidence-first problem definition grounds traceability (OUT-01 to OUT-11 sources). | Business Analyst (STK-06) | Unknown until sponsor prioritizes | Proposed | Inspection of problem records and STK/ACT trace links |
| SR-007 | Each stakeholder requirement shall carry a source NEED and STK or ACT trace, a rationale, an owner role, and a verification method. A row with an empty verification method shall fail review. | NEED-07; STK-08 Requirements Engineer; GOAL-04, GOAL-05 | Testable form enables verification planning in later phases. | Requirements Engineer (STK-08) | Unknown until sponsor prioritizes | Proposed | Inspection of SR-CAT row completeness |
| SR-008 | The service blueprint shall cover office web, recipient, kiosk, CLI, and API handoffs in one blueprint. Each surface handoff shall name a shared record. Surface form for mobile duties reads Proposed pending DEC-P00-01. | NEED-08; STK-10 Service Designer; GOAL-04, GOAL-08 | One blueprint prevents surface silos across PROC-01 to PROC-13. | Service Designer (STK-10) | Unknown until sponsor prioritizes | Proposed | Inspection of blueprint handoff records |
| SR-009 | The system shall present (a) occupancy, device dashboards, and exceptions, and (b) prioritized work order dispatch in one Site Manager view. Each dispatch shall link the exception record that triggered dispatch. | NEED-09; STK-48 Site Manager, ACT-03; GOAL-03, GOAL-04; OUT-02 | One live view supports exception clearing with a record (PROC-10, PROC-11). | Site Manager (STK-48, ACT-03) | Unknown until sponsor prioritizes | Proposed | Test with dashboard monitoring and dispatch scenario |
| SR-010 | The system shall let a courier deposit a parcel by assignment scan and shall confirm deposit or return to the courier surface on hardware confirmation. The delivery time limit value reads Unknown until the Domain Expert with the Product Manager records the timing set (SR-004). | NEED-10; STK-50 Courier, ACT-05; GOAL-04, GOAL-08; OUT-03 | Assignment scan plus confirmed outcome supports deposit under time pressure (PROC-04). | Courier (STK-50, ACT-05) | Unknown until sponsor prioritizes | Proposed | Test with deposit and confirmation task scenario |
| SR-011 | The system shall present work order tasks to a technician with platform state matching on-site device state. The on-site surface decision reads Unknown and gates task execution design. | NEED-11; STK-51 Technician, ACT-08; GOAL-03, GOAL-04; OUT-06 | State match prevents repair on stale platform records (PROC-10). | Technician (STK-51, ACT-08) | Unknown until sponsor prioritizes | Proposed | Test with work order task and state comparison scenario |
| SR-012 | The system shall let support staff (a) handle incidents with linked case context, (b) escalate to Site Manager or Technician roles, and (c) use governed elevated access with grant record, reason, and expiry. | NEED-12; STK-45 Support and Service Desk Lead, ACT-12; GOAL-04, GOAL-08 | Case context plus governed elevation supports incident handling (PROC-11). | Support and Service Desk Lead (STK-45, ACT-12) | Unknown until sponsor prioritizes | Proposed | Test with incident escalation and elevated access grant and denial scenarios |
| SR-013 | The system shall record (a) IT asset checkout and check-in, (b) charging locker assignment, (c) maintenance schedules, and (d) MDM exchange in one custody record family (PROC-07, PROC-08). | NEED-13; ACT-06 IT Admin; GOAL-04; OUT-04 | One custody record family ends charging and schedule fragmentation (DRV-01). | IT Administrator (ACT-06) | Unknown until sponsor prioritizes | Proposed | Test with checkout, check-in, and charging assignment scenarios |
| SR-014 | The system shall let an operator run daily locker operations at an assigned site and shall accept a manual override with recorded reason and audit pair (release plus replacement assignment). | NEED-14; STK-49 Operator; GOAL-04 | Reasoned override supports daily operations with audit evidence (INV-09, PROC-04). | Operator (STK-49) | Unknown until sponsor prioritizes | Proposed | Test with override pair completeness scenarios |
| SR-015 | The system shall provide monitoring, alerting, and recovery paths for device network and platform faults, with a recorded recovery outcome per fault. | NEED-15; STK-38 SRE and Operations Engineer; GOAL-04 | Recovery paths bound fault impact across PROC-10 and PROC-11. | SRE and Operations Engineer (STK-38) | Unknown until sponsor prioritizes | Proposed | Test with fault injection and recovery outcome scenario |
| SR-016 | The system shall (a) minimise personal data including biometric templates and location history, (b) enforce retention limits per data class, and (c) support subject rights requests with a recorded outcome. Retention period values read Unknown pending the A13 schedule. | NEED-16; STK-21 Privacy Officer; GOAL-05, GOAL-07 | Minimisation plus retention limits bound privacy exposure (DEC-RACI-06). | Privacy Officer (STK-21) | Unknown until sponsor prioritizes | Proposed | Inspection of data inventory, retention schedule record, and subject rights records |
| SR-017 | The system shall (a) govern authentication scopes per surface and role, and (b) deny offline credential door authority under the fail-closed default in SYS-003 until the compliance ruling records a limit. | NEED-17; STK-22 Information Security Lead; GOAL-04, GOAL-05 | Scope governance plus fail-closed offline bound credential misuse (DEC-RACI-05). | Information Security Lead (STK-22) | Unknown until sponsor prioritizes | Proposed | Test with authentication scope cases and offline denial cases |
| SR-018 | The system record shall hold each regulatory requirement against a jurisdiction applicability assessment and audit evidence record. A compliance claim with no assessment record shall fail review. | NEED-18; STK-23 Risk and Compliance Lead, STK-20; GOAL-05, GOAL-07 | Applicability assessments prevent misstated obligations (DEC-RACI-12). | Risk and Compliance Lead (STK-23) | Unknown until sponsor prioritizes | Proposed | Inspection of applicability assessments and audit evidence records |
| SR-019 | The system shall (a) meet the WCAG 2.2 AA candidate target across kiosk reach, focus order, and screen reader labels, and (b) record locker counts against the FR-011 provision per facility. Applicability per facility class reads Unknown pending the compliance owner. | NEED-19; STK-28 Accessibility Specialist; GOAL-05, GOAL-08 | Candidate target plus locker counts ground accessibility acceptance (PROC-02). | Accessibility Specialist (STK-28) | Unknown until sponsor prioritizes | Proposed | Test with accessibility audit scenario and locker count inspection |
| SR-020 | The system shall maintain an intact evidence custody chain from registration through signed export, with each access, transfer, tamper event, and release appended to the chain. | NEED-20; STK-19 Evidence Consultant, ACT-07 Law Enforcement Officer; GOAL-05; OUT-05 | Chain integrity supports court and audit use (INV-16, PROC-07). | Evidence Consultant (STK-19) | Unknown until sponsor prioritizes | Proposed | Inspection of custody chain sample and signed export record |
| SR-021 | The system shall let an auditor review compliance logs, access trails, and audit reports, and export audit evidence with record count and integrity check recorded. An export with altered or truncated records shall fail integrity check. | NEED-21; STK-54 Auditor, ACT-11; GOAL-05, GOAL-07; OUT-08 | Complete exportable trails support audit pass outcomes (PROC-11, PROC-13). | Auditor (STK-54, ACT-11) | Unknown until sponsor prioritizes | Proposed | Inspection of export record against source log counts and integrity result |
| SR-022 | The system shall operate invoices, payments, refunds, and renewals from platform records. Grace, reminder, and failed-payment timing values read Unknown until the Finance Lead records the timing set. | NEED-22; STK-42 Billing Lead, ACT-09; GOAL-02; OUT-07 | Record-based money operations support reconciliation (PROC-12, DEC-RACI-09). | Billing Lead (STK-42, ACT-09) | Unknown until sponsor prioritizes | Proposed | Test with invoice, payment, refund, and renewal scenarios |
| SR-023 | The revenue report shall state each money target with counting unit, period, and source system before first reporting. A reported value with a missing definition element shall fail review. | NEED-23; STK-41 Finance Lead; GOAL-02; OUT-11 | Defined units prevent uncountable revenue claims under C-12. | Finance Lead (STK-41) | Unknown until sponsor prioritizes | Proposed | Analysis of metric definitions against counting unit, period, and source system fields |
| SR-024 | The sales record shall commit tenant pipeline and partner terms inside channel and deployment scope recorded under SR-001. A commitment outside recorded scope shall fail review. | NEED-24; STK-43 Sales Lead; GOAL-01, GOAL-02 | Scope-bound commitments prevent delivery against undecided scope. | Sales Lead (STK-43) | Unknown until sponsor prioritizes | Proposed | Inspection of pipeline and partner terms records against SR-001 decision records |
| SR-025 | The procurement record shall select vendors and operate contracts against model, revision, and firmware evidence packs per device. A vendor claim with no model and version citation shall fail review. | NEED-25; STK-25 Procurement Lead, STK-16; GOAL-03, GOAL-06; OUT-09 | Evidence packs ground hardware compatibility decisions (DEC-RACI-07). | Procurement Lead (STK-25) | Unknown until sponsor prioritizes | Proposed | Inspection of vendor evidence packs per model and firmware version |
| SR-026 | The system shall support tenant onboarding continuity past tenant administrator turnover and shall track adoption with named metric definitions from the KPI model. | NEED-26; STK-44 Customer Success Lead; GOAL-01, GOAL-08; OUT-01 | Continuity plus defined metrics support adoption measurement. | Customer Success Lead (STK-44) | Unknown until sponsor prioritizes | Proposed | Analysis of onboarding records and adoption metric definitions |
| SR-027 | The system shall let a recipient (a) rent a locker, (b) present QR or PIN credentials, (c) recover from credential loss through support reissue, and (d) view rental and parcel history in one account record. | NEED-27; STK-53 Recipient and End User, ACT-04; GOAL-04, GOAL-08; OUT-03 | One recipient record supports rental, pickup, recovery, and history tasks (PROC-05, PROC-06, PROC-09). | Recipient and End User (STK-53, ACT-04) | Unknown until sponsor prioritizes | Proposed | Test with recipient task scenarios for rent, present, recover, and history view |
| SR-028 | The system shall scope tenant administrator organisation settings, users, billing, and branding to one tenant. A tenant administrator action with cross-tenant effect shall fail and write a security log entry. | NEED-28; STK-47 Tenant Administrator, ACT-02; GOAL-01, GOAL-06; OUT-01, OUT-10 | One-tenant scope enforces isolation at administration surfaces (INV-01 to INV-04, PROC-01). | Tenant Administrator (STK-47, ACT-02) | Unknown until sponsor prioritizes | Proposed | Test with cross-tenant denial scenarios |
| SR-029 | The system shall let a platform administrator (a) create tenants, (b) set feature flags and SLA parameters, and (c) suspend, export, or delete tenants under audit with reason recorded per action. Deletion shall follow export and retention checks (SYS-012). | NEED-29; ACT-01 Platform Admin; GOAL-03, GOAL-06; OUT-10 | Platform administration under audit bounds tenant lifecycle risk (PROC-01, PROC-13). | Platform Administrator (ACT-01) | Unknown until sponsor prioritizes | Proposed | Test with tenant create, suspend, export, and delete scenarios |
| SR-030 | The system shall integrate through registered applications, partner credentials in the unresolved contract form (UNKNOWN: client credentials per SEC-005 or API key per BC-04, pending A12 ruling), signed webhooks, and rate limits inside signed contract versions. An unregistered application call shall fail authorization. | NEED-30; STK-33 API and Integration Engineer, ASTAKE-INT-01 API Integrator; GOAL-03, GOAL-06 | Registered integration bounds partner access per contract version (PROC-12 webhook path). | API and Integration Engineer (STK-33) | Unknown until sponsor prioritizes | Proposed | Test with registered and unregistered integration call scenarios |
| SR-031 | The site record shall accept a locker bank placement with a readiness record covering power, space, staffing, and network capacity for daily operation. A placement with a missing readiness element shall stay out of assignment. | NEED-31; STK-14 Facility Consultant; GOAL-03, GOAL-06 | Readiness evidence prevents operation at unsupported sites (PROC-02). | Facility Consultant (STK-14) | Unknown until sponsor prioritizes | Proposed | Inspection of site readiness records |
| SR-032 | The system shall support security staff witness of tamper events and site guard duties, and shall require a second witness plus a record for support of emergency access. | NEED-32; STK-52 Security Staff; GOAL-04, GOAL-05 | Witnessed tamper handling plus dual-person emergency support bounds site risk (SYS-011, PROC-11). | Security Staff (STK-52) | Unknown until sponsor prioritizes | Proposed | Test with tamper witness and dual-control emergency scenarios |

## 5. Coverage and split rationale

Writers record coverage for NEED-01 to NEED-32. Each NEED row maps to one SR row with matching number. Writers split zero NEED rows in this catalog.

| Coverage item | Count | Record |
|---|---|---|
| NEED rows in source register | 32 | NEED-01 to NEED-32 in the stakeholder needs register |
| SR rows in this catalog | 32 | SR-001 to SR-032 in Section 4 |
| NEED rows with one SR successor | 32 | Matching numbers per the derivation rule in Section 2 |
| Rows carrying a decision gate with Unknown value | 6 | SR-001, SR-004, SR-008, SR-011, SR-017, SR-022; each row names the gate and the accountable role |

Split rationale: Writers keep compound NEED rows (SR-009, SR-012, SR-013, SR-016, SR-017, SR-019, SR-027, SR-029) as one SR row with enumerated clauses. One process family and one verification method cover the clauses in each row. The functional requirements document splits clauses per workflow and surface, and the traceability matrix records clause-level links to FR families. Writers revisit a split through a change record where a clause gains a separate owner or a separate verification method.

## 6. Open values carried by this catalog

| Item | Status | Owner role | SR rows affected |
|---|---|---|---|
| Sponsor priority order | Unknown | Executive Sponsor (STK-01) | SR-001 to SR-032 |
| Channel set, DEC-P00-01 | Unknown, Proposed interim default in SR-008 | Product Owner | SR-001, SR-003, SR-008 |
| Deployment mode, DEC-P00-03 | Unknown | Executive Sponsor | SR-001, SR-024 |
| Hold, reminder, grace, auto-return timing | Unknown | Domain Expert with Product Manager | SR-004, SR-010, SR-022 |
| On-site surface for technicians | Unknown | Business Analyst with Domain Expert | SR-011 |
| Offline credential limit | Unknown, fail-closed default in SYS-003 | Compliance Officer (A13 function) with A12 review | SR-017 |
| Retention periods per data class | Unknown | Privacy and Compliance Specialist (A13) | SR-016, SR-029 |
| WCAG applicability per facility class | Unknown | Compliance owner with A13 input | SR-019 |

## 7. Checker note and status note

Checker note for parallel writers: Phase 04 writers produce sibling requirements documents in the same run, and sibling paths stay unconfirmed until the phase gate. Writers link no sibling Phase 04 file from this catalog, so this catalog adds no transient broken-link risk of the batch. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Writers trace SR-001 to SR-032 to NEED-01 to NEED-32, to GOAL-01 to GOAL-08, and to OUT-01 to OUT-11 where Section 4 records an OUT link. Writers trace process references to PROC-01 to PROC-13 in the business process catalog. Writers trace gate duties to DEC-RACI-01 to DEC-RACI-13 in the decision rights and RACI matrix.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark every requirement Proposed and claim sponsor prioritization for zero rows.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A4-requirements-engineer | Initial Phase 04 stakeholder requirements catalog, SR-001 to SR-032 | Pending A3, A5, and A0 review |
