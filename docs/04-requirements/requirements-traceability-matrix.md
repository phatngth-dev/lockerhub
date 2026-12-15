---
id: REQ-TRACE
title: LockSys Requirements Traceability Matrix (REQ-TRACE)
status: draft
owner: A4-requirements-engineer
reviewers:
  - A3-product-business-analyst
  - A14-qa-verification-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "eb3634b0407fa0130c44d4e6c085a266e0733d8b"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Requirements Traceability Matrix (REQ-TRACE)

Owner: A4-requirements-engineer. Reviewers: A3-product-business-analyst, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim test evidence for zero rows in this matrix.

## 1. Purpose and reading rules

The Requirements Engineer (A4) traces each LockSys goal to outcomes, stakeholder needs, processes, business rules, invariants, state machines, adopted and gap requirements, acceptance criteria, and verification evidence. Readers run the chain in both directions: forward from a goal to the requirement and acceptance rows that serve the goal, and backward from a requirement or acceptance row to the goal that justifies the row. A gap in either direction counts as a coverage gap in Section 6.

Writers take goals GOAL-01 to GOAL-08 from [product-vision.md](../01-product/product-vision.md) Section 5, outcomes OUT-01 to OUT-11 from [business-problem-and-outcomes.md](../02-business-analysis/business-problem-and-outcomes.md) Section 5, needs NEED-01 to NEED-32 from [stakeholder-needs.md](../02-business-analysis/stakeholder-needs.md), processes PROC-01 to PROC-13 and exceptions EX-01 to EX-10 from [business-process-catalog.md](../02-business-analysis/business-process-catalog.md), rules BR-01 to BR-26 from [business-rules-catalog.md](../02-business-analysis/business-rules-catalog.md), invariants INV-01 to INV-35 from [business-invariants.md](../03-domain/business-invariants.md), and named state machines from the [state machine index](../03-domain/state-machines/index.md). Writers take adopted requirements FR-001 to FR-090 and the NFR set from [srs.md](../05-projects/locksys/01-requirements/srs.md) Sections 6 and 7. Writers apply [requirements-management-plan.md](requirements-management-plan.md) (REQ-MGMT) for taxonomy and identifier rules and [requirements-change-log.md](requirements-change-log.md) (REQ-CHGLOG) for rulings that move a trace link.

Checker note for parallel writers: Phase 04 writers produce the sibling stakeholder, system, functional, nonfunctional, interface and device, security and privacy documents and the acceptance criteria document in the same run. Writers cite sibling Phase 04 rows by identifier label and family range in this matrix, and link zero sibling Phase 04 file until the phase gate confirms sibling paths. The coordinator reruns `python3 docs/tools/check_docs.py` at integration and replaces family-range citations with row-level links. Link checks on sibling files stay transient during the parallel run.

Verification evidence rule: writers record verification evidence as Unknown for every row. The tracked repository holds zero test, zero test report, and zero product implementation artifact, so no requirement carries Tested or Verified status in this matrix. An AC citation names the planned acceptance row and verification method; an AC citation proves no test result.

## 2. Goal to outcome to need rollup

Each goal row lists the outcomes that serve the goal, the needs that carry the goal label in the stakeholder needs register, and the process segment rows in Section 3 that carry the goal downstream. Writers summarize need ranges where the needs register defines each row.

| Goal | Outcomes | Needs carrying the goal label | Downstream segment in Section 3 | Verification evidence |
|---|---|---|---|---|
| GOAL-01 Market penetration | OUT-01, OUT-10, OUT-11 | NEED-03, NEED-05, NEED-06, NEED-24, NEED-26, NEED-28 | PROC-01, PROC-12, PROC-13 | Unknown. No test exists. Target counts stay Proposed under contradiction C-12. |
| GOAL-02 Revenue | OUT-07, OUT-11 | NEED-22, NEED-23, NEED-24 | PROC-06, PROC-12 | Unknown. No test exists. Revenue figures stay Proposed source-stated targets. |
| GOAL-03 Connected estate | OUT-04, OUT-09, OUT-11 | NEED-01, NEED-05, NEED-09, NEED-11, NEED-25, NEED-29, NEED-30, NEED-31 | PROC-02, PROC-03, PROC-07 | Unknown. No test exists. Per-model device capability stays Unknown. |
| GOAL-04 Reliability | OUT-02, OUT-06 | NEED-04, NEED-07, NEED-08, NEED-09, NEED-10, NEED-11, NEED-12, NEED-13, NEED-14, NEED-15, NEED-17, NEED-27, NEED-32 | PROC-02 to PROC-11 | Unknown. No test exists. Hold timing values stay Contradictory under CHG-08. |
| GOAL-05 Compliance | OUT-05, OUT-08, OUT-10 | NEED-02, NEED-07, NEED-16, NEED-17, NEED-18, NEED-19, NEED-20, NEED-21, NEED-32 | PROC-07, PROC-09, PROC-11, PROC-13 | Unknown. No test exists. Jurisdiction applicability stays Unknown per framework. |
| GOAL-06 Deployment speed | OUT-01, OUT-04, OUT-09 | NEED-01, NEED-03, NEED-25, NEED-28, NEED-29, NEED-30, NEED-31 | PROC-01, PROC-02, PROC-03 | Unknown. No test exists. Deployment-mode decision DEC-P00-03 stays open. |
| GOAL-07 Compliance cost | OUT-05, OUT-08 | NEED-16, NEED-18, NEED-21 | PROC-07, PROC-11, PROC-13 | Unknown. No test exists. Baseline spend figure stays Unknown. |
| GOAL-08 Customer satisfaction | OUT-03 | NEED-04, NEED-08, NEED-10, NEED-12, NEED-19, NEED-26, NEED-27 | PROC-04, PROC-05, PROC-06 | Unknown. No test exists. Satisfaction measures stay Proposed. |

Outcome ownership follows CHG-04 in REQ-CHGLOG: OUT-01 to OUT-11 stand in the outcomes document, and the support-resolution measure KPI-11 traces to OUT-02 at label strength with no dedicated OUT row.

## 3. Process segment matrix

Each row traces one lifecycle process to the rules, invariants, state machines, and adopted requirements that carry the process, plus the sibling Phase 04 families that hold gap rows and acceptance rows for the process. AC citations name the acceptance family for the row; the sibling acceptance criteria document owns final AC numbering.

| Process | BR rows | INV rows | State machines and exceptions | Adopted FR rows | Sibling families and AC label | Verification evidence |
|---|---|---|---|---|---|---|
| PROC-01 Tenant onboarding | BR-25 | INV-01, INV-04 | SM-DEVICE (tenant scope context); SM-CRED (tenant admin account leg) | FR-001 to FR-007; FR-073 to FR-078 (identity leg); FR-085 to FR-090 (plan leg) | SR rows for NEED-01, NEED-28, NEED-29; SYS row for PROC-01; SEC rows for admin authentication. AC rows for FR-001 to FR-007. | Unknown. No test exists. |
| PROC-02 Facility and locker deployment | BR-01, BR-02 | INV-01, INV-06, INV-29 | SM-DEVICE; SM-DOOR | FR-008 to FR-011 | SYS row for PROC-02; DEV rows for bank registration; A11Y rows for the FR-011 count leg. AC rows for FR-008 to FR-011. | Unknown. No test exists. Facility-class applicability of the ADA count stays Unknown. |
| PROC-03 Device registration and provisioning | BR-19, BR-20 | INV-24, INV-25, INV-26, INV-28 | SM-DEVICE; SM-DOOR. EX-01, EX-05, EX-07 | FR-009, FR-010 | DEV rows per model class; IFR rows for the device gateway contract; SEC row for device credentials (mechanism Unknown per profile). AC rows for FR-009 and FR-010. | Unknown. No test exists. Hardware-in-loop evidence stands absent per model. |
| PROC-04 Item deposit | BR-01 to BR-03, BR-07, BR-12, BR-13, BR-16, BR-19, BR-20 | INV-02, INV-03, INV-05, INV-06, INV-09, INV-10, INV-12, INV-17, INV-18, INV-21, INV-24, INV-25, INV-27 | SM-PARCEL; SM-ASSIGN; SM-DOOR; SM-CRED. EX-01 to EX-07, EX-10 | FR-012 to FR-014, FR-017, FR-018 to FR-020, FR-025, FR-026 | SYS row for PROC-04; DEV rows for door and occupancy reports; SEC rows for credential validation; SAF rows for the mismatch gate. AC rows for FR-012 to FR-014 and FR-025 to FR-026. | Unknown. No test exists. Offline leg holds the fail-closed Proposed default under CHG-09. |
| PROC-05 Recipient pickup | BR-07, BR-12 to BR-15, BR-17, BR-19, BR-20 | INV-10, INV-12, INV-17 to INV-22, INV-24, INV-25, INV-27 | SM-PARCEL; SM-CRED; SM-DOOR. EX-02 to EX-09 | FR-018, FR-019, FR-022, FR-023, FR-024, FR-027, FR-028, FR-029 | SR rows for NEED-10, NEED-27; SEC rows for lockout and revocation; A11Y rows for the kiosk leg; SAF rows for door-fault holds. AC rows for FR-027 to FR-029. | Unknown. No test exists. Hold timing values stay Contradictory under CHG-08. |
| PROC-06 Rental and reservation lifecycle | BR-01, BR-02, BR-04, BR-05, BR-08, BR-24 | INV-05, INV-07, INV-08, INV-10, INV-11, INV-13, INV-35 | SM-RENTAL; SM-ASSIGN; SM-DOOR; SM-CRED. EX-02, EX-03, EX-05, EX-08 | FR-015, FR-016, FR-049 to FR-054 | SYS row for PROC-06; IFR rows for payment binding where the rental model charges the end user. AC rows for FR-049 to FR-054. | Unknown. No test exists. Metering start follows INV-35 confirmed rental start. |
| PROC-07 Custody transfer (evidence, keys, IT assets) | BR-06, BR-09 to BR-11, BR-18, BR-22, BR-23 | INV-10, INV-11, INV-14 to INV-16, INV-23, INV-30, INV-31, INV-33, INV-34 | SM-EVIDENCE; SM-KEY; SM-ITASSET (separate machines per vertical); SM-DOOR; SM-CRED. EX-02, EX-03, EX-04, EX-06, EX-09, EX-10 | FR-031 to FR-036; FR-037 to FR-042; FR-043 to FR-048 | SEC rows for clearance denial (FR-039 leg); PRI rows for chain export; SAF row for emergency custody access. AC rows for FR-037 to FR-042. | Unknown. No test exists. Battery reporting per model stays Unknown under INV-23. |
| PROC-08 Return and check-in | BR-07 to BR-10, BR-12 | INV-12 to INV-15, INV-17, INV-27 | SM-PARCEL; SM-RENTAL; SM-KEY; SM-ITASSET; SM-EVIDENCE (release leg); SM-ASSIGN. EX-01 to EX-04, EX-08, EX-10 | FR-016, FR-028, FR-029, FR-033, FR-038, FR-045 | SYS row for PROC-08; SAF rows for condition-fault holds. AC rows for FR-033 and FR-045. | Unknown. No test exists. |
| PROC-09 Credential lifecycle | BR-13, BR-14, BR-15, BR-16, BR-17 | INV-02, INV-18, INV-19, INV-20, INV-21, INV-22 | SM-CRED. EX-01, EX-05, EX-06 | FR-018 to FR-024 | SEC rows as the primary gap family; PRI row for biometric template handling under FR-021 (storage location Unknown). AC rows for FR-018 to FR-024, with negative cases per REQ-MGMT Section 5. | Unknown. No test exists. Offline acceptance stays fail-closed Proposed under CHG-09. |
| PROC-10 Maintenance work order | BR-02 | INV-06, INV-24, INV-29 | SM-MAINT; SM-DOOR; SM-DEVICE. EX-01, EX-03, EX-09 | FR-061 to FR-066; FR-035 (preventive leg) | SAF rows for maintenance-state lockout; DEV rows for post-repair test readings. AC rows for FR-061 to FR-066. | Unknown. No test exists. On-site surface for the technician role stays Unknown. |
| PROC-11 Incident and exception handling | BR-03, BR-12, BR-22, BR-23 | INV-17, INV-24 to INV-26, INV-30, INV-33, INV-34 | SM-DOOR; SM-MAINT; custody machines take inspection legs per EX-04 and EX-10. EX-01 to EX-10 | FR-030, FR-039, FR-040; FR-067 to FR-072 (alert legs) | SEC rows for emergency access (CHG-07 open); PRI rows for evidence export logging; SAF rows for restore reconciliation. AC rows for FR-040 and the alert rows. | Unknown. No test exists. |
| PROC-12 Billing settlement | BR-24, BR-25 | INV-04, INV-35 | No billing state machine stands in Phase 03; SM-RENTAL hands confirmed intervals to billing | FR-049 to FR-060; FR-085 to FR-090 | IFR rows for the payment provider contract; PRI rows for invoice and payment-method data. AC rows for FR-055 to FR-060. | Unknown. No test exists. Grace and renewal timing values stay Unknown. |
| PROC-13 Tenant offboarding and decommissioning | BR-21, BR-22, BR-26 | INV-01, INV-04, INV-31 to INV-33 | SM-DEVICE (decommission leg); SM-EVIDENCE (export leg) | FR-005, FR-006, FR-007, FR-053 | PRI rows as the primary gap family (export, hold check, disposal per class); SEC rows for export verification. AC rows for FR-006 and FR-007. | Unknown. No test exists. Retention periods per class stay Unknown under INV-32. |

## 4. Adopted requirement reverse index

Writers run this index backward from each adopted SRS group to the process segment in Section 3. A reader who starts at an FR or NFR row reaches the goal rollup in Section 2 through the segment row.

### 4.1 Functional groups

| SRS group | Adopted rows | Segment rows | Sibling gap families |
|---|---|---|---|
| 6.1 Multi-tenant provisioning | FR-001 to FR-007 | PROC-01, PROC-13 | SYS, PRI (export and deletion legs) |
| 6.2 Facility management | FR-008 to FR-011 | PROC-02, PROC-03 | DEV, A11Y (FR-011 leg) |
| 6.3 Assignment engine | FR-012 to FR-017 | PROC-04, PROC-06, PROC-07, PROC-08 | SYS (priority-order Assumption stays open) |
| 6.4 Access and credentials | FR-018 to FR-024 | PROC-04, PROC-05, PROC-09 | SEC, PRI (FR-021 leg) |
| 6.5 Parcel delivery and pickup | FR-025 to FR-030 | PROC-04, PROC-05, PROC-08, PROC-11 | SAF (EX-08 timing holds under CHG-08) |
| 6.6 IT asset management | FR-031 to FR-036 | PROC-07, PROC-08, PROC-10 | DEV (battery reporting per model), IFR (FR-036 leg) |
| 6.7 Evidence management | FR-037 to FR-042 | PROC-07, PROC-08, PROC-11, PROC-13 | PRI (FR-041 retention leg; see Section 6 gap), SEC (FR-039 leg) |
| 6.8 Key management | FR-043 to FR-048 | PROC-07, PROC-08 | DEV (tag and cabinet leg) |
| 6.9 Rentals and subscriptions | FR-049 to FR-054 | PROC-06, PROC-12 | SYS, IFR (payment binding leg) |
| 6.10 Billing and payments | FR-055 to FR-060 | PROC-12 | IFR (provider contract), PRI |
| 6.11 Maintenance management | FR-061 to FR-066 | PROC-10 | SAF, DEV |
| 6.12 Notification engine | FR-067 to FR-072 | PROC-04, PROC-05, PROC-11, PROC-12 (alert legs) | IFR (channel provider legs) |
| 6.13 Identity and users | FR-073 to FR-078 | PROC-01, PROC-09 | SEC (FR-077, FR-078 legs) |
| 6.14 Integrations hub | FR-079 to FR-084 | PROC-03, PROC-11, PROC-12 | IFR as the primary gap family |
| 6.15 Pricing and plans | FR-085 to FR-090 | PROC-01, PROC-12 | SYS (plan term legs) |

### 4.2 Nonfunctional categories

Writers trace the adopted NFR set by SRS category. Each adopted target carries Proposed (Untested; source status: Not measured) status in the SRS. Writers repeat zero target as Approved.

| SRS category | Adopted rows | Segment rows | Gap rows |
|---|---|---|---|
| Performance | NFR-001 to NFR-008 | PROC-01 to PROC-13 (surface and engine legs) | NFR-101 onward for workload definitions the SRS leaves implicit |
| Security | NFR-009 to NFR-015 | PROC-01, PROC-09, PROC-11, PROC-13 | SEC gap series carries the testable controls; NFR rows carry the target status |
| Scalability | NFR-016a (tenant capacity), NFR-016b (device capacity), NFR-017, NFR-018 | PROC-01, PROC-03 | Device-capacity target and the GOAL-03 estate target share unit and period definitions in the KPI model; contradiction C-12 stays open |
| Reliability | NFR-019 to NFR-023 | PROC-03, PROC-10, PROC-11 | DEV and SYS gap rows carry offline and recovery behaviour per exception class |
| Usability | NFR-024 to NFR-027 | PROC-02, PROC-04, PROC-05 | A11Y gap series; NFR-024 states WCAG 2.1 AA and the governance candidate target reads WCAG 2.2 AA, an open gap in Section 6 |
| Maintainability | NFR-028 to NFR-031 | All segments | Gap rows at Phase 07 test gate |
| Compliance | NFR-032 to NFR-038 | PROC-07, PROC-11, PROC-13 | PRI gap series carries per-framework applicability as Unknown until counsel records assessments |

## 5. Sibling Phase 04 families

Writers in the parallel sibling documents define the rows for eight families: SR, SYS, IFR, DEV, SEC, PRI, SAF, and A11Y, plus AC rows in the acceptance criteria document. This matrix links each family by label and by the segment rows that feed the family. Writers claim zero sibling row count in this seed matrix; the phase gate replaces each family-range citation with row identifiers and row counts.

| Family | Feeding segment rows | Link form in this matrix | Verification evidence |
|---|---|---|---|
| SR | Section 2 need lists per goal | SR label ranges bounded by NEED-01 to NEED-32 | Unknown. No test exists. |
| SYS | PROC-01 to PROC-13 | One SYS label range per process row | Unknown. No test exists. |
| IFR | PROC-01, PROC-03, PROC-06, PROC-07, PROC-12; FR-036, FR-055 to FR-060, FR-079 to FR-084 legs | IFR label per named interface | Unknown. No test exists. |
| DEV | PROC-03, PROC-04, PROC-07, PROC-10; FR-010, FR-021, FR-043 legs | DEV label per device behaviour and model class | Unknown. Per-model evidence stands absent. |
| SEC | PROC-01, PROC-04, PROC-05, PROC-09, PROC-11, PROC-13 | SEC label per control, with one negative case per row under REQ-MGMT Section 5 | Unknown. No test exists. |
| PRI | PROC-01, PROC-07, PROC-09, PROC-12, PROC-13 | PRI label per data class and duty | Unknown. Retention schedule stands absent. |
| SAF | PROC-04, PROC-05, PROC-07, PROC-10, PROC-11 | SAF label per physical guard | Unknown. No hardware-in-loop evidence exists. |
| A11Y | PROC-02, PROC-05; FR-011 and NFR-024 legs | A11Y label per surface and criterion | Unknown. No audit record exists. |
| AC | Every segment row | AC label family per adopted FR group and per sibling family row | Unknown. AC rows state planned checks and prove no result. |

## 6. Coverage table

Counts trace at the granularity each source document defines. Writers count a row as traced where a segment row or rollup row in this matrix names the source identifier. Writers count sibling-defined families as traced by label and record the row count as Unknown at seed time.

| Source family | Traced | Total | Gaps |
|---|---|---|---|
| GOAL | 8 | 8 | Target tension under contradiction C-12; zero target carries Approved status. |
| OUT | 11 | 11 | KPI-11 support resolution holds no dedicated OUT row (CHG-04). |
| NEED | 32 | 32 | NEED to SR row links sit in the sibling stakeholder document; counts stay Unknown at seed. Priority stays Unknown for NEED-01 to NEED-32. |
| PROC | 13 | 13 | Zero gap at process level. Exception classes EX-01 to EX-10 trace inside segment rows. |
| BR | 26 | 26 | BR-02 ranking order stays an Assumption; BR-16, BR-17, BR-21, BR-22, and BR-24 timing and period values stay Unknown. |
| INV | 35 | 35 | INV-21 offline limit, INV-23 and INV-24 per-model reporting, INV-26 expiry duration, INV-30 tenant authorizer list, and INV-32 retention periods stay Unknown. |
| SM | 10 | 10 | Zero gap at machine level. Event command targets await consolidation against aggregate names under CHG-06. |
| FR adopted | 90 | 90 | Zero gap at group level. Row-level NEED and INV links sit in sibling documents. |
| NFR adopted | 38 unique identifiers (39 rows; NFR-016a and NFR-016b share one printed identifier) | 38 unique identifiers | Zero target carries Approved or measured status. Numbers NFR-039 to NFR-100 stay reserved under REQ-MGMT Section 4. |
| SR | Traced by label; count Unknown | Sibling-defined | Row count and AC binding pending the sibling document. |
| SYS | Traced by label; count Unknown | Sibling-defined | Row count pending the sibling document. |
| IFR | Traced by label; count Unknown | Sibling-defined | Provider and gateway contract details pending interface evidence. |
| DEV | Traced by label; count Unknown | Sibling-defined | Capability per model Unknown until a device profile record states sensors, credential methods, and actuator behaviour. |
| SEC | Traced by label; count Unknown | Sibling-defined | Dual-control ruling open under CHG-07; device credential mechanism Unknown per profile. |
| PRI | Traced by label; count Unknown | Sibling-defined | Retention schedule and legal-hold ownership Unknown; FR-041 states a 7 year evidence retention period and INV-32 holds periods per class Unknown, a tension the sponsor resolves through a decision record. |
| SAF | Traced by label; count Unknown | Sibling-defined | Emergency-access ruling open under CHG-07; door-state reporting per model Unknown under INV-24. |
| A11Y | Traced by label; count Unknown | Sibling-defined | NFR-024 states WCAG 2.1 AA; governance holds WCAG 2.2 AA as a candidate target pending confirmation. |
| AC | Traced by family label; count Unknown | Sibling-defined | Verification evidence: Unknown for every row. Test count: 0. Tested rows: 0. |

## 7. Open trace gaps and owners

| Gap | Effect on the chain | Owner | Closure evidence |
|---|---|---|---|
| Dual control: INV-30 unconditional against EX-09 per-tenant Unknown (CHG-07) | SEC and SAF emergency rows carry a Proposed default with no variance rule | A12-security-architect | Decision-log record with approver, date, and scope |
| Parcel timing: FR-028 7 day auto-return against a 72 hour module default (CHG-08) | FR-026, FR-028, and FR-029 rows state state gates and no duration | Domain Expert with Product Manager | Decision-log record naming one timing set |
| Offline acceptance: limit, cache window, and revocation lag Unknown (CHG-09) | DEV and SEC offline rows hold fail-closed defaults | Security Engineer with A12 and A13 | Decision-log record with bounds, or a recorded fail-closed confirmation |
| Evidence retention: FR-041 7 years against INV-32 Unknown periods | PRI disposal rows block deletion for classes with no schedule entry | Privacy and Compliance Specialist (A13) | Retention schedule per data class and vertical |
| WCAG version: NFR-024 at 2.1 AA against a 2.2 AA candidate target | A11Y rows carry the candidate target as Proposed | Sponsor with A14 review | Decision-log record naming the target version |
| Assignment priority order across competing modes | SYS rows state exclusion rules (INV-06) and no total order | Domain Expert with Product Manager | Decision-log record with the order |
| Runtime baseline: .NET 8 past end of support (CHG-02) | SYS and lifecycle NFR rows carry no Approved runtime target | System Architect (A5) with the sponsor | Runtime ADR under DEC-P00-03 |
| Slice denominator: 544-or-more claim against zero catalog (CHG-01) | Writers count requirements on adopted sets and state zero slice coverage rate | A6-domain-module-architect | Slice catalog with a counting unit, or a decision retiring the claim |

## 8. Evidence and status note

Writers mark this matrix Proposed. Writers trace each adopted FR row to a segment row at group granularity and each INV, BR, PROC, and SM row at identifier granularity. Writers mark verification evidence Unknown for every row because zero test exists in the tracked repository. Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A4-requirements-engineer | Initial Phase 04 traceability matrix REQ-TRACE | Pending A3, A14, and A0 review |
