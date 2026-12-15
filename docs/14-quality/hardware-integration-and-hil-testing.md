---
id: QA-HIL
title: LockSys Hardware Integration and HIL Testing (QA-HIL)
status: draft
owner: A10-iot-hardware-architect
reviewers:
  - A14-qa-verification-engineer
  - A15-performance-sre-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "f6bc967e381799a89dca0b179b26346e07c1f682"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29119 series
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Hardware Integration and HIL Testing (QA-HIL)

Status: draft. Evidence status: Proposed. The IoT and Hardware Architect (A10) owns this document with QA input from the QA and Verification Engineer (A14) and performance input from the Performance and SRE Engineer (A15). The Documentation Architect (A0) reviews this document. Approval record: none. Approver: Unknown. Writers claim zero bench execution in this document. No lab, bench unit, simulator build, or run record exists in the tracked repository at the baseline commit in the front matter. Writers hold each such item at Unknown or zero count in Section 7.

## 1. Purpose and scope

A10 writes this document for Phase 12 activities 2 and 3 (hardware-in-loop execution prerequisites over HW-TESTPLAN), with A14 as QA owner for execution records. Release gates and severity live in QA-GATES. Readers use this document to check bench entry for a hardware-in-the-loop cycle, to route each HIL row to the execution prerequisites for the row, and to capture defect evidence in one bundle per defect.

Writers take the HIL catalogue HIL-01 to HIL-17, the entry gates E-01 to E-08, the manufacturer gates M-01 to M-04, the simulator limits, and the open value list from the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md) (HW-TESTPLAN). Writers expand the handoff list in HW-TESTPLAN Section 10 items 1, 4, and 10 in this document. Writers take candidate hardware status from the [hardware catalog](../09-hardware/hardware-catalog.md) (HW-CATALOG), event and dedup duties from the [event catalog](../08-interfaces/event-contracts/event-catalog.md) (EVT-CAT), and synthetic tenant and isolation duties from [data migration and export](../07-data/data-migration-and-export.md) (DATA-MIGRATION). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite DEV, AC, EVT, and HIL labels as trace anchors and claim zero implementation from a citation.

Scope in: entry gate pointer in Section 2, bench topology duties in Section 3, execution prerequisites per HIL row in Section 4, manufacturer gate pointer in Section 5, soak and durability variants in Section 6, defect evidence capture in Section 7, and lab Unknown inventory in Section 8. Scope out: the HIL scenario text and pass conditions, which live in HW-TESTPLAN Section 5; performance workload values, which live in the performance load and soak test plan sibling document; and release gate rulings, which live in the quality gates and release criteria sibling document.

This document extends HW-TESTPLAN and duplicates zero HW-TESTPLAN row. Section 4 gives a pointer and prerequisites per HIL row. The pass condition for each row lives in HW-TESTPLAN Section 5.

## 2. Entry gates pointer

A14 marks a bench cycle Blocked until each gate in Table 1 passes for the cycle. HW-TESTPLAN Section 4 states each pass condition in full. Table 1 restates each gate as a pointer for bench intake use.

**Table 1. Entry gates E-01 to E-08 (pointer to HW-TESTPLAN Section 4).**

| Gate | Intake check in short form | Owner role |
|---|---|---|
| E-01 Exact unit identified | Run record names manufacturer, model, controller revision, firmware version, protocol version, SDK or API version where the vendor ships an SDK, and unit identifier. A10 ties the unit to one device profile row and one compatibility matrix row. | A10 |
| E-02 Manufacturer evidence filed | Section 5 lists a dated manufacturer document or test record per claimed function for the exact unit in E-01. A function with zero source document records Unknown. | A10 |
| E-03 Simulator baseline passed | A14 holds ENV-2 and ENV-3 run records for the same payload and correlation cases, with simulator version and configuration recorded. | A14 |
| E-04 Lab safety duties assigned | Duty table assigns each duty to a named role for the cycle. The lab lead records the assignment before power applies to a unit. | Lab lead role, name Unknown |
| E-05 Attended operation staffed | ACT-10 operates the bench. ACT-03 witnesses acceptance and maintenance return legs. A second person attends jam, tamper, and power-loss fault injection. | A14 with ACT-10 |
| E-06 Test tenant and data bound | Cycle runs in a test tenant with a bound facility, locker bank, and compartment set. The cycle uses zero production personal data. | A14 |
| E-07 Procedure version fixed | Operator works from a dated HIL procedure version with expected values, fault steps, and stop rules. A procedure change during a cycle starts a new cycle record. | A14 |
| E-08 Threshold values recorded or Unknown marked | Each timed or counted assertion names a recorded threshold with an owner source, or records Unknown and a Blocked outcome for the threshold claim. | A10 with A15 for workload values |

A cycle with a missing E-04 assignment or a missing E-05 attendance record records Blocked with the gate identifier as the cause.

## 3. Bench topology duties

Table 2 states each bench element, the duty of the element, and the record for the element. ACT-10 operates the bench elements in Table 2. ACT-03 witnesses acceptance legs. A14 records the run. Writers hold each element inventory item at Unknown in Section 8.

**Table 2. Bench topology duties.**

| Element | Duty | Record |
|---|---|---|
| Unit under test | One commissioned physical unit carries the device under test. The unit identity line in E-01 names manufacturer, model, controller revision, firmware version, protocol version, and unit identifier for the unit. | E-01 identity line and unit power state line per cycle |
| Device controller | The controller in the unit under test runs the vendor firmware in the E-01 line. A bench run claims zero controller behaviour from a simulator controller model. A firmware change reopens the row per gate M-03 in Section 5. | Firmware and protocol version lines in each run record |
| Gateway stub | A broker endpoint and a platform stub carry the device leg for the bench cycle. The stub binds the unit certificate to one test tenant, one facility, and an enumerated locker set. The stub records topic binding denial cases per HIL-01. | Broker version line, binding record, and denial log |
| Sensor set | Door, latch, occupancy, and tamper sensors on the unit under test supply the physical legs for HIL-02, HIL-03, HIL-05, and HIL-09. A sensor absent from the unit records a profile fact for the unit and zero substitute claim for the signal. | Per-model detection line per sensor and expected versus reported values per compartment |
| Actuator fault rig | Fault equipment induces a jam or an ajar door state under the clearance rule in HW-TESTPLAN Section 4. | Fault step record with clearance readings |
| Power and network fault equipment | Switches cut power and network during CommandPending and during an open state for HIL-11. ACT-10 records a restoration step after each power-loss case. | Loss step record and restoration step record |
| Reader set | Readers for each credential method equipped on the unit under test supply the presentation legs for HIL-12. A method with zero reader on the unit records not equipped for the unit. | Presentation log per method and per unit |
| Log and trace collector | The collector captures command, acknowledgement, door, latch, occupancy, tamper, and telemetry reports with `occurredAt` and `recordedAt` per EVT-CAT Section 2, joined through `correlationId`. Clock discipline for the collector carries value Unknown. | Sensor log bundle per defect record in Section 7 |
| Operator and witness positions | ACT-10 performs bench operation. ACT-03 witnesses acceptance and maintenance return legs. The lab lead holds stop authority per HW-TESTPLAN Table 2. | Attendance record with roles and UTC date |

Writers hold bench topology values Unknown per model: controller board product, broker session limits, sensor set, actuator type, fault equipment model, and collector clock discipline. A bench run records each value for the exact unit and rig in the run record.

## 4. Execution prerequisites per HIL row

A14 executes each row at HIL bench level after the Section 2 gates pass, and at field pilot level for pilot sites in scope. Table 3 gives execution prerequisites per row. Execution evidence today reads Not run for each row. Section 8 lists lab items at Unknown, and each row needs a commissioned unit before execution. A row with a timed threshold at Unknown records Blocked for the threshold claim and records the measured value, per HW-TESTPLAN Section 2.

**Table 3. HIL-01 to HIL-17 pointer and prerequisites.**

| ID | HW-TESTPLAN row pointer | Execution prerequisites for the row | Threshold block today |
|---|---|---|---|
| HIL-01 | Provisioning test cycle, HW-TESTPLAN Section 5 | E-01, E-02, and E-06 pass. One-time token fixture and certificate binding fixture exist for the test tenant. Version reporting payload per model recorded or Unknown marked. | Certificate expiry and rotation values Unknown |
| HIL-02 | Door open and close evidence, HW-TESTPLAN Section 5 | E-01 to E-08 pass. Door, latch where present, and occupancy sensor lines recorded per model. Assignment and credential fixtures bound to the compartment set. | Acknowledgement deadline Unknown |
| HIL-03 | Jam and ajar, HW-TESTPLAN Section 5 | E-04 and E-05 pass with a second person present. Actuator fault rig from Table 2 commissioned. Jam and ajar detection per model recorded or Unknown marked. | Zero timed threshold; sensor presence Unknown per model |
| HIL-04 | Timeout with zero hardware confirmation, HW-TESTPLAN Section 5 | E-03 baseline passed. Ack suppression step in the procedure version. Deadline source recorded per gate E-08. | Acknowledgement deadline and command timeout values Unknown; threshold claim Blocked |
| HIL-05 | Occupancy mismatch and wrong compartment, HW-TESTPLAN Section 5 | Occupancy sensor technology per model recorded or Unknown marked. ACT-03 inspection record form bound to the compartment set. | Zero timed threshold; occupancy behaviour Unknown per model |
| HIL-06 | Duplicate command and duplicate acknowledgement, HW-TESTPLAN Section 5 | Duplicate delivery step in the procedure version. Controller dedup retention line recorded or Unknown marked. A15 burst workload line recorded for the burst variant. | Dedup retention duration Unknown; threshold claim Blocked |
| HIL-07 | Expired command, HW-TESTPLAN Section 5 | Platform expiry validator case passed at integration level. Receipt-side expiry support per model recorded, or Unknown marked with a manufacturer gate action. | Command lifetime and secure clock support Unknown; controller leg Blocked where support reads Unknown |
| HIL-08 | Offline queue and reconnect replay, HW-TESTPLAN Section 5 | Kiosk or controller disconnect step commissioned. Queued intent fixture with original command identifiers. Fail-closed Proposed default from HW-TESTPLAN Section 9 carried in the procedure version. | Offline threshold, queue retention, and replay ordering values Unknown; threshold claim Blocked |
| HIL-09 | Tamper and forced open, HW-TESTPLAN Section 5 | E-05 pass with a second person present. Tamper signal line per model recorded or Unknown marked. | Zero timed threshold; tamper signal Unknown per model |
| HIL-10 | Firmware mismatch refusal, HW-TESTPLAN Section 5 | Two version lines recorded: profile expected version and unit reported version. Correction path with a repeat of HIL-01 commissioned. | Zero timed threshold; version reporting payload Unknown per model |
| HIL-11 | Power-loss and network-loss recovery, HW-TESTPLAN Section 5 | Power and network fault equipment from Table 2 commissioned. ACT-10 and ACT-03 present for reconciliation legs. Restoration step in the procedure version. | Offline threshold value Unknown; threshold claim Blocked |
| HIL-12 | Credential presentation at equipped readers, HW-TESTPLAN Section 5 | Reader set per method equipped on the unit. Synthetic credential fixtures per method. Biometric leg needs an A13 assessment record for the pilot scope. | Zero timed threshold; reader behaviour per method Unknown per model |
| HIL-13 | Clock skew and stale reports, HW-TESTPLAN Section 5 | Device time capture step commissioned. Skew tolerance line recorded per gate E-08, or Unknown marked. | Clock skew tolerance Unknown; threshold claim Blocked |
| HIL-14 | Decommission and revoked certificate, HW-TESTPLAN Section 5 | Platform administration step and broker binding revocation commissioned. Revoked certificate fixture for the synthetic device. | Certificate expiry and revocation propagation values Unknown |
| HIL-15 | Telemetry, retained state, and Last Will, HW-TESTPLAN Section 5 | Telemetry publish configuration per profile recorded or Unknown marked. Last Will configuration per firmware version recorded or Unknown marked. | Heartbeat and telemetry threshold values Unknown; threshold claim Blocked |
| HIL-16 | Maintenance return to service, HW-TESTPLAN Section 5 | Work order fixture with Disabled state. ACT-03 verification record form bound to the compartment set. | Zero timed threshold |
| HIL-17 | Emergency opening under the Proposed dual control default, HW-TESTPLAN Section 5 | Two authorized persons named in the run record before actuation. Contradiction note from HW-TESTPLAN Section 5 carried in the run record. | Dual control ruling Contradictory; Proposed default carries the row |

Writers trace each row in Table 3 to the DEV, AC, and SM labels in HW-TESTPLAN Section 5 for the row. Writers claim zero execution from a prerequisite record.

## 5. Manufacturer validation gates pointer

A10 applies the manufacturer evidence bar in HW-TESTPLAN Section 7 to each claimed function. Table 4 restates gates M-01 to M-04 as pointers. A claim with a missing evidence field records Unknown beside the claim, and a bench run relies on zero capability for the function.

**Table 4. Manufacturer gates M-01 to M-04 (pointer to HW-TESTPLAN Section 7).**

| Gate | Pass rule in short form | Owner role |
|---|---|---|
| M-01 Profile review | A10 records each evidence field in HW-TESTPLAN Table 3 or records Unknown beside the missing field. Marketing material, web copy, sales decks, and verbal vendor assurance carry zero weight. | A10 |
| M-02 Bench sample | A10 selects a sample unit per model and firmware version for bench runs. A fleet purchase row needs a second source sample unit test before purchase approval. | A10 with A14 |
| M-03 Firmware change | A firmware or protocol version change reopens the matrix row. The unit repeats HIL-01 and HIL-10. A10 records the new version in the profile before a bench claim for the new version. | A10 |
| M-04 Pilot sign-off | ACT-03 accepts pilot units with open defects listed. A pilot PASS for one model and firmware version carries zero claim for a different model or firmware version. | ACT-03 with A14 record |

Writers hold manufacturer, model, controller revision, firmware version, protocol version, sensor set, and actuator behaviour as Unknown per model, per HW-CATALOG Table 1 for HW-01 to HW-07.

## 6. Soak and durability HIL variants

A15 owns workload values for soak variants with A14 and A10. Writers propose five variants in Table 5. Each variant reuses a base HIL row from HW-TESTPLAN Section 5 and adds a duration or a repetition count. Writers hold duration values, repetition counts, and pass thresholds at Unknown. A soak variant run records measured counts and durations and records Blocked for a threshold claim with an Unknown value. The performance load and soak test plan sibling document owns workload definition for software legs.

**Table 5. Soak and durability variants (Proposed).**

| Variant | Base row | Variant duty | Threshold status |
|---|---|---|---|
| HIL-S1 Repeated door cycle soak | HIL-02 | ACT-10 repeats valid assignment, command, door open, and close cycles on one compartment for a recorded duration. The collector captures each cycle report set. | Cycle count and duration Unknown; threshold claim Blocked |
| HIL-S2 Jam recovery repetition | HIL-03 | ACT-10 induces and clears a jam or ajar fault for a recorded repetition count under the clearance rule. | Repetition count Unknown; threshold claim Blocked |
| HIL-S3 Duplicate delivery soak | HIL-06 | The operator delivers duplicate commands and duplicate acknowledgements for a recorded delivery count and rate. A15 records zero performance claim from the count. | Delivery count, rate, and dedup retention Unknown; threshold claim Blocked |
| HIL-S4 Power and network cycle soak | HIL-11 | ACT-10 cuts and restores power or network for a recorded cycle count. ACT-10 and ACT-03 reconcile each in-flight step per cycle. | Cycle count and offline threshold Unknown; threshold claim Blocked |
| HIL-S5 Telemetry endurance run | HIL-15 | The unit publishes periodic telemetry for a recorded duration. The platform records ingestion outcome and alarm records per threshold line. | Duration and telemetry threshold values Unknown; threshold claim Blocked |

A variant defect enters the bundle duty in Section 7 with the variant identifier beside the base row identifier.

## 7. Defect evidence capture

Writers route hardware defects through the defect handling pointer in HW-TESTPLAN Section 8. A14 records a hardware defect as one bundle with three parts per defect: a problem report, a trace extract, and a sensor log bundle. Table 6 states each part.

**Table 6. Defect evidence bundle.**

| Part | Contents | Source duty |
|---|---|---|
| Problem report | HIL row identifier or variant identifier; E-01 unit identity line; firmware and protocol versions; procedure version; expected value; reported value; safety impact in plain words; severity label | Test strategy defect handling per the pointer in HW-TESTPLAN Section 8. Writers label severity with SEV-1 to SEV-4 from QA-GATES Section 5, with QG-10 and QG-11 gate effects. |
| Trace extract | `correlationId` chain for the step: authorization record, command, acknowledgement, sensor evidence set, and completion or divergence record. Each record carries `eventId`, `occurredAt`, and `recordedAt` per EVT-CAT Section 2. | EVT-01 to EVT-04 and EVT-11 records for the step, with dedup keys per EVT-CAT Section 4 |
| Sensor log bundle | Raw door, latch, occupancy, and tamper reports per compartment with device time and platform receipt time; telemetry publish log where HIL-15 applies; inspection record where ACT-03 reconciles a step; gateway stub denial log where HIL-01 or HIL-14 applies | Collector record from Table 2 with unit identity and firmware version lines |

A14 names each bundle artifact with the HIL row identifier, the unit identifier, and the UTC run date in words in the run index. Artifact path scheme, bundle retention period, and storage location read Unknown. A14 records each value with A0 review before the first defect bundle counts as evidence.

An open Critical or High severity defect blocks exit under the test strategy exit rule, per HW-TESTPLAN Section 8. A defect against an entry gate in Section 2 blocks the affected HIL rows. A safety incident stops the cycle, and the lab lead records the restart condition before a new cycle starts.

## 8. Lab Unknown inventory

Writers state the lab position at the baseline commit in one paragraph: zero lab room record, zero bench units, zero simulator builds, zero fault equipment records, and zero run records exist in the tracked repository today. Table 7 lists each inventory item, the status today, and the unblock record.

**Table 7. Lab inventory status.**

| Item | Status today | Owner role | Unblock record |
|---|---|---|---|
| Lab room and bench allocation | Unknown; zero lab records | Lab lead role, name Unknown, with A10 | Lab record with room identifier and safety duties assignment |
| Commissioned unit list per model and firmware version | Unknown; zero bench units | A10 | E-01 identity line per commissioned unit |
| Simulator build and configuration record | Unknown; zero simulator builds | A11 with A14 | Simulator version and configuration identifier release record |
| Actuator fault rig and power/network fault equipment | Unknown; zero equipment records | A10 with lab lead role | Equipment record per rig in Table 2 |
| Reader set per credential method | Unknown; zero reader records | A10 with A14 | Reader record per method and per unit |
| Gateway stub and broker configuration for bench cycles | Unknown; zero bench configuration records | A11 with A14 | Broker version and binding record per cycle |
| Log and trace collector with clock discipline | Unknown; zero collector records | A14 with A10 | Collector record with time fields per EVT-CAT Section 2 |
| Lab lead name and duty roster | Unknown | Lab lead role, name Unknown | Duty assignment record per gate E-04 |
| Vendor sandbox environment | Unknown, per HW-CATALOG HW-01 to HW-07 | A10 | Vendor record per HW-CATALOG Section 4 |

## 9. Blocked thresholds summary

Table 8 summarises timed and counted values that block threshold claims at issue in this document. HW-TESTPLAN Section 9 states each open value with an owner role. Writers take each value in Table 8 from HW-TESTPLAN Section 9 and from EVT-CAT Sections 4 and 6.

**Table 8. Blocked timed and counted thresholds.**

| Value | Status | Rows affected |
|---|---|---|
| Acknowledgement deadline and command timeout | Unknown | HIL-02, HIL-04 |
| Command lifetimes, credential allowance lifetimes, queued intent freshness, and dedup retention | Unknown | HIL-06, HIL-07, HIL-08 |
| Offline thresholds, heartbeat values, and queue retention | Unknown | HIL-08, HIL-11, HIL-15 |
| Clock skew tolerance per device class and secure clock support per model | Unknown | HIL-07, HIL-13 |
| Telemetry threshold values per model and tenant | Unknown | HIL-15 |
| Certificate expiry periods, rotation windows, and revocation propagation values | Unknown | HIL-01, HIL-14 |
| Soak duration, repetition counts, and delivery rates for HIL-S1 to HIL-S5 | Unknown | HIL-S1 to HIL-S5 |
| Performance and resilience workload values and tool choice | Unknown | HIL-06 burst variant, HIL-08 reconnect cases, HIL-S3 |

A run against an Unknown value in Table 8 records the measured value and records Blocked for the threshold claim. Writers claim zero pass for a threshold claim in Table 8 at issue in this document.

## 10. Traceability and status note

Writers trace entry gates E-01 to E-08, manufacturer gates M-01 to M-04, simulator limits, and open values to HW-TESTPLAN Sections 4, 6, 7, and 9. Writers trace HIL-01 to HIL-17 pointers to HW-TESTPLAN Section 5 and to DEV-001 to DEV-017 and AC rows in HW-TESTPLAN Section 11. Writers trace trace extract fields to EVT-01 to EVT-04, EVT-11, and EVT-12 in EVT-CAT. Writers trace synthetic tenant scope for bench cycles to DATA-MIGRATION Section 4.2 and gate E-06 in HW-TESTPLAN Section 4. Writers trace candidate families HW-01 to HW-07 and the evidence bar to HW-CATALOG Sections 3 and 4. Writers claim zero bench execution, zero soak execution, and zero hardware validation from a citation.

Writers mark this document Proposed at issue on 2026-12-15. Execution evidence for this document: none. Bench units: zero. Simulator builds: zero. Run records: zero. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A10-iot-hardware-architect | Initial Phase 12 draft QA-HIL: entry gate and manufacturer gate pointers, bench topology duties, HIL-01 to HIL-17 prerequisite pointer table, soak variants HIL-S1 to HIL-S5, defect evidence bundle, lab Unknown inventory, and blocked thresholds summary | Pending A14, A15, and A0 review |
