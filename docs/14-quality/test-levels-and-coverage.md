---
id: QA-LEVELS
title: LockSys Test Levels and Coverage Model (QA-LEVELS)
status: draft
owner: A14-qa-verification-engineer
reviewers:
  - A7-dotnet-backend-architect
  - A11-messaging-integration-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "f6bc967e381799a89dca0b179b26346e07c1f682"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29119 series
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Test Levels and Coverage Model (QA-LEVELS)

Owner: A14-qa-verification-engineer. Reviewers: A7-dotnet-backend-architect, A11-messaging-integration-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim zero executed tests in this document. Execution evidence today: none. The tracked repository holds zero test run records at the baseline commit in the front matter.

## 1. Purpose and scope

A14 writes this document for Phase 12 activity 2: test levels and responsibility across unit, component, API contract, integration, tenant isolation, end-to-end, hardware-in-loop, device simulator, security, privacy, accessibility, load, soak, failover, disaster recovery, and field acceptance. Readers route each claim to the level that proves the claim, block a run at a missing entry gate, and count coverage from run records with named denominators.

Writers take device level routing, simulator fidelity limits, hardware-in-the-loop entry gates, and catalogue rows HIL-01 to HIL-17 from the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md) (HW-TESTPLAN). Writers take processes PROC-01 to PROC-13 and exceptions EX-01 to EX-10 from the [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-CAT). Writers take the ten state machines and terminal states from the [state machine index](../03-domain/state-machines/index.md) (SM-INDEX). Writers take criteria AC-001 to AC-041 from the [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT). Writers take requirements FR-001 to FR-112 from the [functional requirements catalog](../04-requirements/functional-requirements.md) (FR-CAT). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Scope in: the five test levels, entry and exit duties per level, the coverage counting model for requirements, state transitions, negative cases, and evidence completeness, and coverage target ownership. Scope out: test case content (the [functional and domain test catalog](functional-and-domain-test-catalog.md) carries cases TC-01 to TC-40), environment and seed data design, performance workload values, and resilience scenario detail. Sibling Phase 12 documents carry each out-of-scope topic by title in words in this document.

## 2. Reading rules

**Five-part run record.** A14 counts a run as evidence with five parts in one record: a procedure identifier from the functional catalog or a HW-TESTPLAN catalogue row, an environment record with service versions and, for bench and pilot runs, device manufacturer, model, controller revision, firmware version, and protocol version, an outcome from the set Not run, Passed, Failed, Blocked with a cause, or Waived with a recorded owner decision, a run date in UTC, and an artifact path. A record with a missing part counts as incomplete evidence (Section 4.4).

**Promotion rule.** A14 records evidence at the level that produced the evidence. A simulator PASS records software evidence at L1 or L2. A14 records zero hardware evidence from a simulator pass. A criterion with a Partial hardware-in-loop flag in AC-CAT Section 8 closes the software leg at L2 and the physical leg at L3. A criterion with a Yes flag blocks at L3 until a bench run record exists. A pilot PASS at L4 records behaviour for the pilot configuration and carries zero fleet-wide claim.

**Physical completion rule.** Software authorization records an attempt. Sensor reports or an inspection record record an outcome. A sent command and a controller acknowledgement each leave a door step in CommandPending under SM-DOOR. A hardware report matched to the assigned compartment advances the step.

**Unknown rule.** Writers hold a capability, a threshold, a unit inventory, and a lab record as Unknown until a named record states the value. A run against an Unknown threshold records the measured value and records Blocked for the threshold claim.

**Level labels.** Writers use the canonical L0 to L4 ladder from the test strategy (QA-STRATEGY): L0 evidence review, L1 simulator and unit, L2 contract and integration, L3 hardware-in-the-loop, L4 field pilot and UAT.

**Status.** Writers mark each level row, coverage definition, and target row Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 3. Test levels

Table 1 assigns each Phase 12 activity 2 test type to a home level. Security, privacy, and accessibility suites run at L2 for software legs and at L3 or L4 where a physical reader, kiosk, or locker unit carries the leg. Load, soak, failover, and disaster recovery run software legs at L2 in a performance environment and pilot observations at L4. Sibling documents own scenario detail for each suite; this document owns level routing and evidence duties.

**Table 1. Test levels L0 to L4.**

| Level | Purpose | Test types in this level | Entry criteria | Exit criteria | Automation stance (Proposed) | Owner role | Evidence artifact |
|---|---|---|---|---|---|---|---|
| L0 evidence review | Prove a documented claim carries an exact source, an exact model or record identity, and a recorded gap list before a run relies on the claim. | Device profile evidence review per HW-TESTPLAN Section 7 fields; contract and schema document inspection; traceability inspection across FR, AC, and TC links; run record completeness inspection. | Dated source document filed for the claim; exact model, controller revision, firmware version, and protocol version named per device claim; gap list opened. | Review record per claim with source per function, gap list, and outcome; Unknown marked beside each missing field. | Proposed: scripted completeness and trace checks Proposed; reviewer judgment stays manual; tool choice Unknown. | A14 with A10 for device claims and A0 for trace claims. A7 and A11 review platform and gateway claims. | Profile review record; trace inspection record |
| L1 simulator/unit | Prove platform, broker, and component logic for message forms and state guards with zero hardware in the loop. | Unit tests; component tests; device simulator contract cases for payload schema, topic, QoS flag, correlation, timeout conversion, duplicate handling, and platform expiry rejection per HW-TESTPLAN Section 6; state guard cases per SM machine. | Simulator version and configuration recorded; seed tenant with bound facility and locker bank; case list fixed by TC identifier. | Run record per case with outcome per case; a PASS claims software evidence at L1 and zero hardware evidence. | Proposed: simulator and unit suites run in CI Proposed; simulator build and tool choice Unknown. | A14 with A11 for simulator and gateway logic and A7 for platform logic. | Simulator run record; unit test report |
| L2 contract/integration | Prove end-to-end software behaviour across the API, platform, broker, simulator endpoint, and provider sandboxes, including tenant isolation, security, privacy, and web accessibility software legs. | API contract tests; broker-backed integration tests; tenant isolation suite; security tests for authentication, authorization, audit records, and log redaction; privacy tests for export and notification payloads; accessibility tests for web frames; end-to-end software journeys against the simulator endpoint; payment provider sandbox tests; load, soak, failover, and disaster recovery software legs with workload and environment values Unknown. | L1 run record exists for the same cases; broker and service versions recorded; per-tenant seed data bound; sandbox credentials recorded with zero production personal data. | Run record per case with versions and outcome per case; a Partial flag criterion records the software leg only and names the L3 leg. | Proposed: contract, isolation, security, and journey suites run scripted Proposed; accessibility scan tool selection Unknown; performance tool choice Unknown. | A14 with A7 for backend suites, A11 for gateway and broker suites, A12 for security suites, A13 for privacy suites, and A8 for accessibility suites. A15 owns load, soak, failover, and recovery case design. | Contract test run record; integration run record; isolation run record; sandbox run record |
| L3 HIL | Prove physical device behaviour on a commissioned unit: actuation, door and occupancy sensors, readers, jam, tamper, power loss, and maintenance return. | Bench tests HIL-01 to HIL-17 in HW-TESTPLAN Section 5, referenced by identifier in this document with zero duplicate row; credential presentation at equipped readers; fault injection for jam, tamper, disconnect, duplicate delivery, and power loss; commissioning measurement legs per AC-036. | HW-TESTPLAN Section 4 gates E-01 to E-08 pass for the cycle; L1 and L2 run records exist for the same payload and correlation cases. | Bench run record per HIL row with unit identity, firmware and protocol versions, procedure version, expected and reported values, and witness role; defect handling follows HW-TESTPLAN Section 8. | Proposed: bench operation stays attended; fault injection steps scripted Proposed; rig tooling Unknown. | A14 records runs. A10 owns profile and capability gates. ACT-10 operates bench units. ACT-03 witnesses acceptance legs. | Bench run record per HIL row |
| L4 field/UAT | Prove behaviour on pilot units under pilot site conditions with operator handling, and prove operator and holder task completion with each actor role. | Field pilot acceptance per unit; UAT journeys for deposit, pickup, custody variants, rental, credential, and maintenance tasks with ACT-03, ACT-04, ACT-05, ACT-07, and ACT-08 roles; pilot-scale load, soak, failover, and recovery observations with values Unknown. | L3 run record exists for the pilot model and firmware version; pilot site, power, and network conditions recorded; ACT-03 acceptance staffed. | Pilot acceptance record per unit with site conditions, open defect list, and ACT-03 sign-off role; UAT record per journey with task outcome per role. | Proposed: operator handling stays manual; pilot load and soak observation tooling Unknown. | A14 with ACT-03 for pilot acceptance. A15 owns pilot load, soak, failover, and recovery observations. | Pilot acceptance record; UAT run record |

A14 routes a claim to the first level that proves the claim, and routes the physical leg of a journey claim to L3 or L4. A14 records a simulator result for a physical claim as Blocked evidence at best. Writers hold lab inventory, unit list, firmware versions, simulator build, performance environment definition, and tool choices as Unknown (Section 6).

## 4. Coverage model

A14 counts coverage from trace links and five-part run records. A count with a missing denominator reads Unknown. A report states counts with named denominators. A percentage in a report derives from the recorded counts and carries zero commitment weight. Writers claim zero executed coverage at issue in this document: run records produced under this model: zero.

### 4.1 Requirement coverage

- **FR baseline trace coverage.** Count of FR-001 to FR-090 with at least one AC link in AC-CAT, over a denominator of 90. AC-010 in AC-CAT owns the inspection at L0. A baseline identifier with zero links records a defect against the traceability matrix.
- **FR gap trace coverage.** Count of FR-091 to FR-112 (22 gap rows) with at least one AC link or at least one TC trace in the functional catalog, over a denominator of 22.
- **AC execution coverage.** Count of AC-001 to AC-041 with at least one five-part run record with outcome Passed, over a denominator of 41. A14 reports Passed, Failed, Blocked, Waived, and Not run counts as separate subtotals and sums no outcome into Passed.
- **TC trace completeness.** Count of TC identifiers in the functional catalog with at least one FR trace and at least one level assignment, over the total TC count in that catalog.
- **Reverse trace duty.** Count of FR identifiers with zero TC link. Each zero-link identifier records a deferral with an owner and a reason, or a defect against the traceability matrix at the phase gate.

### 4.2 State-transition coverage

A14 counts, per SM machine, covered transitions over total transitions in the machine file. Normal transitions and failure rows count in separate subtotals. Each failure row needs at least one TC with a negative variant at the owning level. Each terminal state in Table 2 needs an L0 inspection check and a run record where a process path reaches the terminal. A machine with a failure row at zero TCs records a coverage defect at the phase gate. A14 records transition counts from each machine file at the first real run. This document states the counting rule and claims zero counted transitions at issue.

**Table 2. State machines in coverage scope.**

| Machine | Aggregate owned | Terminal states | Failure-row home for TC design |
|---|---|---|---|
| SM-DOOR | Compartment door record: door state, lock command state, occupancy reading, tamper flag | Decommissioned | Ten failure rows in the compartment door machine file: timeout with no hardware report, jam, door not closed, wrong compartment, occupancy mismatch, command expiry, duplicate command, device offline, power or network loss, tamper. Physical legs: HIL-02 to HIL-05 and HIL-11. |
| SM-ASSIGN | Assignment record and reservation hold | Released, Lapsed, Cancelled, Superseded, NoCompartmentAvailable | EX-02 and EX-05 legs in PROC-04, PROC-06, and PROC-11. |
| SM-PARCEL | Parcel record | PickedUp, ReturnedToSender, CancelledBeforeDeposit | EX-02 to EX-05 and EX-08 legs in PROC-04, PROC-05, and PROC-08. |
| SM-RENTAL | Rental record, one per term | EndedReleased, CancelledBeforeStart | EX-05 and EX-08 legs in PROC-06; payment pending legs in PROC-12. |
| SM-CRED | Access credential record | Revoked, Expired, Discharged | EX-01, EX-05, and EX-06 legs in PROC-09; presentation leg HIL-12. |
| SM-MAINT | Maintenance work order record | Closed, Cancelled | EX-03 and EX-10 legs in PROC-10 and PROC-11; return leg HIL-16. |
| SM-DEVICE | Device registration and binding record | Decommissioned | EX-01, EX-05, and EX-07 legs in PROC-03 and PROC-11; enrolment and revocation legs HIL-01, HIL-10, and HIL-14. |
| SM-EVIDENCE | Evidence item record with append-only custody chain | Released for the locker custody leg; Disposed for the item record | Clearance denial, EX-09, and EX-10 legs in PROC-07 and PROC-11; emergency leg HIL-17. |
| SM-KEY | Key record with one loan record per checkout cycle | RetiredFromService; ReturnedAvailable ends one loan cycle | Access scheduling and EX-06 legs in PROC-07 and PROC-08. |
| SM-ITASSET | IT asset record with one loan custody record per checkout cycle | RetiredDisposed; CheckedInAvailable ends one loan cycle | Battery hold and condition fault legs in PROC-07 and PROC-08. |

### 4.3 Negative-case ratio duty

- **Negative share.** Count of TCs in the functional catalog with a primary assertion of denial, hold, rejection, or freeze, over the total TC count in that catalog.
- **Duty 1, variant per journey.** Each positive journey TC names at least one negative variant in the catalog entry.
- **Duty 2, activity 4 fault list.** Each fault in the Phase 12 activity 4 list (duplicate command, replay, stale credential, offline mid-operation, reconnect, door jam, occupancy mismatch, power loss, wrong tenant, revoked device, event reorder, reconciliation) carries at least one TC at the owning level. Section 3 of the functional catalog indexes the map from fault to TC identifier.
- **Duty 3, exception register.** Each exception EX-01 to EX-10 in PROC-CAT Section 2 traces from at least one TC.

A14 reports the negative share as counts with the TC denominator. The share target value reads Unknown pending a sponsor decision (Section 5).

### 4.4 Evidence completeness

**Completeness ratio.** Count of run records with all five parts present, over total run records produced under a level. An incomplete record counts as zero evidence for coverage in Sections 4.1 to 4.3. A14 runs the completeness check at L0 before a coverage count uses a record.

## 5. Coverage targets

Writers hold each target value in Table 3 Unknown pending a sponsor decision record with a named approver and a date. Zero percentage, ratio, or count in Table 3 states a commitment from this document. A future run report derives figures from recorded counts under Section 4 and labels each figure with the denominator and outcome set.

**Table 3. Coverage targets.**

| Measure | Denominator | Target value | Status | Owner role |
|---|---|---|---|---|
| FR baseline trace coverage | 90 baseline rows FR-001 to FR-090 | Unknown pending sponsor decision | Proposed | A14 with A0 review |
| FR gap trace coverage | 22 gap rows FR-091 to FR-112 | Unknown pending sponsor decision | Proposed | A14 |
| AC execution coverage | 41 criteria AC-001 to AC-041 | Unknown pending sponsor decision | Proposed | A14 |
| TC trace completeness | TC count in the functional catalog | Unknown pending sponsor decision | Proposed | A14 with A7 and A11 review |
| SM transition coverage per machine | Transition count per machine file | Unknown pending sponsor decision | Proposed | A14 with SM machine owner roles |
| SM failure-row coverage per machine | Failure row count per machine file | Unknown pending sponsor decision | Proposed | A14 with SM machine owner roles |
| Negative-case share | TC count in the functional catalog | Unknown pending sponsor decision | Proposed | A14 |
| EX trace coverage | 10 exceptions EX-01 to EX-10 | Unknown pending sponsor decision | Proposed | A14 |
| HIL row execution | 17 rows HIL-01 to HIL-17 | Unknown pending lab commissioning and sponsor decision | Proposed | A14 with A10 |
| Run record completeness | Run records produced per level | Unknown pending sponsor decision | Proposed | A14 with A0 review |

Sourced target note: AC-CAT criterion AC-041 records a unit coverage target of more than 80 percent from the NFR-028 source row. A14 carries the figure as a Proposed source target with the source row named. A14 forecasts zero executed coverage value from the target and claims zero commitment for the figure in this document.

## 6. Open values

**Table 4. Open values that block level entry and threshold claims.**

| Value | Status | Owner role | Levels and cases affected |
|---|---|---|---|
| Acknowledgement deadline and command timeout values | Unknown | A10 with A11 | L1 to L3; TC-39 in the functional catalog; HIL-02 and HIL-04 |
| Command lifetimes, credential allowance lifetimes, and dedup retention per command class, tenant policy, and device profile | Unknown | A10 with A11 and A12 | L1 to L3; TC-03 and TC-38; HIL-06 and HIL-07 |
| Offline thresholds, heartbeat values, assignment withdrawal timing, and store-and-forward behaviour per model | Unknown; fail-closed Proposed default carries L3 offline legs | A10 with tenant policy; A12 owns the offline ruling with the System Architect | L2 to L4; TC-35 and TC-36; HIL-08 and HIL-11 |
| Clock skew tolerance per device class and secure clock support per model | Unknown | A10 with A12 | L1 to L3; TC-37; HIL-13 |
| Parcel hold, reminder, grace, and auto-return timing | Contradictory: 72 hours with grace against 7 days in FR-028 | Domain Expert with Product Manager | L2; TC-20 asserts routing and zero duration |
| Rental grace, renewal windows, failed renewal timing, and pending-payment hold window | Unknown, tenant policy | Finance Lead with Product Owner | L2; TC-19, TC-20, and TC-21 |
| Guest credential duration | Unknown, tenant configuration | A13 function | L2; TC-25 |
| Retention periods per data class, legal hold process, and evidence disposal timing | Unknown | A13 | L0 to L2; TC-33 history leg |
| Simulator build, version scheme, and configuration control | Unknown | A11 with A14 | L1 and L2; HW-TESTPLAN Section 6 and Section 10 item 3 |
| Performance environment definition, workload values, and tool choice | Unknown | A15 with A14 | L2 and L4 load, soak, failover, and recovery legs |
| Attended lab inventory, commissioned unit list, firmware versions, and lab lead name | Unknown | Lab lead role, name Unknown, with A10 | L3 gates in HW-TESTPLAN Section 4 |
| Accessibility scan tool selection | Unknown pending owner confirmation | A8 with A14 | L2 web accessibility suites |

## 7. Evidence status and traceability

Writers mark this document Proposed at issue on 2026-12-15. Execution evidence for this document: none. Test run records produced under this model: zero. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace the level table in Section 3 to HW-TESTPLAN Section 3 for device routing and to AC-CAT Section 8 for hardware-in-loop flags per criterion. Writers trace the coverage model in Section 4 to FR-CAT rows FR-001 to FR-112, AC-CAT criteria AC-001 to AC-041, SM-INDEX machines SM-DOOR, SM-ASSIGN, SM-PARCEL, SM-RENTAL, SM-CRED, SM-MAINT, SM-DEVICE, SM-EVIDENCE, SM-KEY, and SM-ITASSET, and PROC-CAT exceptions EX-01 to EX-10. Writers trace case duties in Sections 4.1 to 4.3 to TC-01 to TC-40 in the [functional and domain test catalog](functional-and-domain-test-catalog.md).

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A14-qa-verification-engineer | Initial Phase 12 document QA-LEVELS: levels L0 to L4 with entry and exit duties, requirement and state-transition coverage model, negative-case duty, evidence completeness rule, and Unknown target table | Pending A7, A11, and A0 review |
