---
id: HW-TESTPLAN
title: LockSys Hardware Test and Acceptance Plan
status: draft
owner: A14-qa-verification-engineer
reviewers:
  - A10-iot-hardware-architect
  - A15-performance-sre-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "01649d2a3984326064fc218e0728693e567e5863"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29119 series
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Hardware Test and Acceptance Plan (HW-TESTPLAN)

Status: Proposed. The QA and Verification Engineer (A14) owns this plan with performance and resilience input from the Performance and SRE Engineer (A15). The IoT and Hardware Architect (A10) reviews hardware capability claims. The Documentation Architect (A0) reviews this plan. No row in this plan carries Approved status. Writers claim zero test execution in this plan. Execution evidence today: none. The tracked repository holds zero bench units, zero simulator builds, zero run records, and zero hardware validation records at the baseline commit in the front matter. A future run record replaces Unknown or Not run with a dated outcome per row.

## 1. Purpose and scope

A14 writes this plan for Phase 10 activity 9: a hardware lab, simulator, contract test, and hardware-in-the-loop strategy for locker controllers, locker banks, kiosks, readers, sensors, and actuators. Readers use this plan to route each device claim to a test level, to block a bench run at a missing entry gate, and to hand Phase 12 a test-design list with named owners for each open value.

Writers take acceptance criteria and hardware-in-loop flags from the [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT), device verification flags and open values from the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT) rows DEV-001 to DEV-017, state names and open values from the [state machine index](../03-domain/state-machines/index.md) (SM-INDEX), and the vendor evidence bar from the [consultant and vendor engagement plan](../00-governance/consultant-and-vendor-engagement-plan.md). Writers take defect handling pointers from the [test strategy](../05-projects/locksys/06-verification/test-strategy.md) and the [verification design](../05-projects/locksys/11-end-to-end-system-design/11-verification-design.md). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite DEV, AC, SM, and EX labels as trace anchors in this plan and claim zero implementation from a citation.

Scope in: device profile evidence review, simulator contract tests, gateway integration tests, hardware-in-the-loop bench tests, and field pilot acceptance for device behaviour. Scope out: web and mobile screen testing, payment provider sandbox testing, and tenant isolation testing at the API layer, apart from the device legs of those criteria. Phase 12 owns test case expansion, tool selection, and workload definition for the handoff list in Section 10.

Checker note for parallel writers: Phase 10 writers produce sibling hardware documents in the same run. Writers reference sibling Phase 10 documents by title in words and link no sibling Phase 10 file from this plan. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Reading rules

**Five-part run record.** A14 counts a run as evidence with five parts in one record: a procedure identifier from Section 5 or a Phase 12 test case identifier, an environment record with service versions and, for bench and pilot runs, device manufacturer, model, controller revision, firmware version, and protocol version, an outcome from the set Not run, Passed, Failed, Blocked with a cause, or Waived with a recorded owner decision, a run date in UTC, and an artifact path. A run record with a missing part counts as incomplete evidence. A15 records workload, dataset size, duration, and percentile method in each performance or resilience run record and records zero pass claim from a target value.

**Promotion rule.** A14 records evidence at the level that produced the evidence. A simulator PASS records software evidence at Level 1 or Level 2 in Section 3. A14 records zero hardware evidence from a simulator PASS. A gateway integration PASS records platform and broker evidence for a criterion with a Partial hardware-in-loop flag in AC-CAT, and a bench or pilot run supplies the physical slice for that criterion. A field pilot PASS records behaviour for the pilot configuration and carries zero fleet-wide claim for a model or firmware version outside the pilot record.

**Physical completion rule.** Writers restate the boundary rule from IFDEV-CAT Section 5 for each row in Section 5: software authorization records an attempt, and sensor or inspection evidence records an outcome. A sent command and a controller acknowledgement each leave a door step in CommandPending under SM-DOOR. A hardware report matched to the assigned compartment advances the step.

**Unknown rule.** Writers hold a capability, a threshold, a unit inventory, and a lab record as Unknown until a named record states the value. A run against an Unknown threshold records the measured value and records Blocked for the threshold claim. A tester records a missing signal as a profile fact for the unit under test and runs zero substitute claim for that signal.

**Status.** Writers mark each level, gate, and catalogue row Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 3. Test levels strategy

| Level | Name and method | Proves | Carries zero weight for | Exit evidence artifact |
|---|---|---|---|---|
| L0 | Device profile evidence review. Verification method: Inspection. A10 reviews one device profile row and one hardware compatibility matrix row per function claim against Section 7. | A documented claim with an exact model, controller revision, firmware version, and protocol version, a dated source document, and a recorded gap list. | Device behaviour on any unit. | Profile review record with per-function source, gap list, and review outcome |
| L1 | Simulator contract tests. Verification method: Test. A11 and A14 run payload schema, topic, QoS flag, correlation, timeout conversion, and dedup cases against a simulator endpoint with a recorded simulator version and configuration. | Platform and broker logic for message forms, correlation joins, `device_timeout` and `device_offline` conversion, duplicate handling, and expiry rejection at the platform validator. | Actuation, sensor resolution, reader behaviour, key custody, clock hardware, jam mechanics, and store-and-forward firmware behaviour. | Simulator run record with simulator version, configuration identifier, case list, and outcome per case |
| L2 | Gateway integration tests. Verification method: Test. A14 runs the platform, broker, and simulator endpoint together in the integration environment, with broker-backed MQTT cases per DEV-003 and DEV-004 and fault injection for disconnect, duplicate delivery, and delayed acknowledgement. A15 designs reconnect storm, duplicate burst, and bulk replay cases with workload values recorded in the run record. | End-to-end software behaviour across the gateway for enrolment logic, topic binding denial, command correlation, queued intent revalidation logic, retained state handling, and Last Will broker behaviour. | Physical door, latch, occupancy, tamper, and reader facts for a named model. | Gateway integration run record with broker and service versions, workload record, and outcome per case |
| L3 | Hardware-in-the-loop bench tests. Verification method: Test and Demonstration in an attended lab. ACT-10 operates a commissioned physical unit. ACT-03 witnesses acceptance legs. A14 records the run. | Device behaviour for the exact unit, model, controller revision, and firmware version in the run record, for each HIL row in Section 5. | Behaviour of a different model, revision, or firmware version, and behaviour at a live site. | Bench run record per HIL row with unit identity, firmware and protocol versions, procedure version, expected and reported values, and witness role |
| L4 | Field pilot acceptance. Verification method: Demonstration and Inspection at a commissioned pilot site. ACT-03 accepts each pilot unit. A14 records site, power, and network conditions with the run. | Behaviour on the pilot units under pilot site conditions, with operator handling for jam, offline, and maintenance legs at that site. | Fleet behaviour, other site conditions, and a model or firmware version outside the pilot record. | Pilot acceptance record per unit with site conditions, ACT-03 acceptance, open defect list, and sign-off role |

Writers route each DEV row to the level that proves the row. A DEV row with a simulation acceptable flag in IFDEV-CAT Section 4 proves broker or platform logic at L1 or L2 and proves controller flag behaviour at L3. A DEV row with a hardware-in-loop required flag proves the physical leg at L3 or L4. A DEV row with a manufacturer evidence required flag passes the L0 gate in Section 7 before a bench run relies on the claimed signal.

## 4. Hardware-in-the-loop entry criteria

A14 marks a bench cycle Blocked until each gate in Table 1 passes for the cycle. A10 owns profile and capability gates. A14 owns procedure and record gates. The lab lead role owns lab safety gates, and the name of the person in that role reads Unknown at issue in this plan.

**Table 1. Entry gates for an L3 bench cycle.**

| Gate | Pass condition | Owner role | Record |
|---|---|---|---|
| E-01 Exact unit identified | The run record names manufacturer legal name, model, controller revision, firmware version, protocol version, SDK or API version where the vendor ships an SDK, and the unit or controller identifier. A10 ties the unit to one device profile row and one compatibility matrix row. | A10 | Unit identity line in the run record |
| E-02 Manufacturer evidence filed | Section 7 lists a dated manufacturer document or a test record per claimed function for the exact unit identity in E-01. A function with zero source document records Unknown in the profile and runs zero bench claim. | A10 | Evidence path per function |
| E-03 Simulator baseline passed | A14 holds an L1 and L2 run record for the same payload and correlation cases, with simulator version and configuration recorded. | A14 | L1 and L2 run identifiers |
| E-04 Lab safety duties assigned | Table 2 assigns each duty to a named role for the cycle, and the lab lead records the assignment before power applies to a unit. | Lab lead role, name Unknown | Duty assignment record with date |
| E-05 Attended operation staffed | ACT-10 performs bench operation. ACT-03 witnesses acceptance and maintenance return legs. A second person attends fault injection for jam, tamper, and power-loss cases. | A14 with ACT-10 | Attendance record with roles and date |
| E-06 Test tenant and data bound | The cycle runs in a test tenant with a bound facility, locker bank, and compartment set. The cycle uses zero production personal data and seed credentials with known-good values recorded in the run artifact. | A14 | Tenant, facility, and bank identifiers in the run record |
| E-07 Procedure version fixed | The operator works from a dated HIL procedure version with expected values, fault steps, and stop rules. A procedure change during a cycle starts a new cycle record. | A14 | Procedure identifier and version |
| E-08 Threshold values recorded or Unknown marked | Each timed or counted assertion names a recorded threshold value with an owner source, or records Unknown and the Blocked outcome for the threshold claim per Section 2. | A10 with A15 for workload values | Threshold line per assertion |

**Table 2. Lab safety duties.**

| Duty | Responsible role | Record before the cycle |
|---|---|---|
| Power isolation and restoration for a unit under test, with a recorded restoration step after each power-loss case | ACT-10 under lab lead direction | Isolation step and restoration step in the procedure |
| Actuator and door pinch control during jam, ajar, and forced test cycles, with hands clear of the door path during command issue | ACT-10 | Clearance rule in the procedure and attendance record |
| Battery handling for battery backed units, with damaged battery removal routed to the lab lead | ACT-10 with lab lead | Battery state line per unit in E-01 |
| Emergency opening cases with two authorized persons present and a recorded authorizer and second person before actuation | ACT-03 with second authorized person, name recorded per run | Authorization line in HIL-17 run record |
| Stop rule for a safety incident, smoke, heat, uncontrolled actuator motion, or a damaged unit | Lab lead role, name Unknown | Stop rule in the procedure and incident record after a stop |
| Incident and defect escalation from the bench to A14 and A10 on the same UTC date as the incident | ACT-10 | Defect record per Section 8 |

Writers record the attended lab inventory, unit list, and firmware versions as Unknown. Writers assume zero lab availability in this plan. A cycle with a missing E-04 assignment or a missing E-05 attendance record records Blocked with the gate identifier as the cause.

## 5. Test catalogue

A14 executes each row at L3 on a physical unit after the Section 4 gates pass, and at L4 for pilot sites in scope. A14 runs the software leg of a Partial flag row at L2 and the physical leg at L3. Execution evidence today reads Not run for every row. A run record per row carries the five parts in Section 2.

| ID | Scenario and pass condition | Traces | Evidence artifact expected |
|---|---|---|---|
| HIL-01 | Provisioning test cycle. The operator enrols a controller with a one-time token. The platform burns the token at issue, binds one certificate to one tenant, one facility, and an enumerated locker set, rejects a topic publication outside the bound set, and rejects a replayed token. The controller reports firmware version, controller revision, and supported `schemaVersion` values at enrolment and first connect. A test cycle on one compartment matches door state, occupancy, and telemetry reports to test intent, and ACT-03 accepts the device. Command issue and acknowledgement alone pass zero part of the cycle. | DEV-001, DEV-002, DEV-010; AC-016, AC-032; SM-DEVICE RegisteredUnprovisioned to ProvisioningPendingConfirmation to ProvisionedAwaitingAcceptance to AcceptedInService; SM-DOOR Disabled to ClosedEmpty or ClosedOccupied | Enrolment and test cycle run record with certificate binding, version reports, expected and reported values per compartment, token replay rejection, and ACT-03 acceptance; execution Not run |
| HIL-02 | Door open and close evidence. A valid assignment and credential issue one command. The acknowledgement holds the door step in CommandPending. A door-open report for the assigned compartment advances the step. A close report with an occupancy change in the deposit or pickup direction completes the calling custody leg. An aborted access close with zero occupancy change completes zero custody step. | DEV-005, DEV-007, DEV-011, DEV-012; AC-002, AC-011, AC-015; SM-DOOR ClosedEmpty or ClosedOccupied to CommandPending to OpenEmpty or OpenOccupied to ClosedOccupied or ClosedEmpty | Door cycle run record with command, acknowledgement, door, latch where present, and occupancy reports joined on one correlation identity; execution Not run |
| HIL-03 | Jam and ajar. The operator induces a jam or an ajar door under the Table 2 clearance rule. The step holds, a second command to the same door receives a block, and zero custody completions record for the jammed cycle. ACT-10 clears the fault and confirms state. A fresh command carries a new correlation identity. | DEV-011, DEV-012; AC-033; SM-DOOR CommandPending or OpenEmpty or OpenOccupied to DoorFault with reason Jam or Ajar, then to ClosedEmpty or ClosedOccupied after repair test | Fault run record with induced fault step, block record, clearance readings, and fresh command identity; execution Not run |
| HIL-04 | Timeout with zero hardware confirmation. The operator suppresses an acknowledgement or a hardware report. The platform records `device_timeout` for a missing acknowledgement and `device_offline` for a missing controller session, holds the step, blocks a second command to the door, and alerts ACT-03. The run record states the configured deadline value and source, or records Unknown and Blocked for the threshold claim. | DEV-007; AC-012, AC-015; SM-DOOR CommandPending to DoorFault with reason TimeoutNoConfirmation; SM-DEVICE ProvisioningPendingConfirmation to ProvisioningFailed for a provisioning timeout | Timeout run record with elapsed time, deadline source or Unknown label, conversion record, and alert record; execution Not run |
| HIL-05 | Occupancy mismatch and wrong compartment. A hardware report names a compartment other than the assigned compartment, or an occupancy reading contradicts item state. The platform blocks the completion record, freezes the compartment, keeps item state unchanged, and alerts ACT-03 with both compartment identities or both readings. Release needs a physical inspection record plus a fresh hardware report. | DEV-011, DEV-012; AC-031; SM-DOOR CommandPending or OpenEmpty or OpenOccupied to DoorFault with reason WrongCompartment or OccupancyMismatch, then to Unknown where readings stay contradictory | Mismatch run record with dual identities or dual readings, freeze record, alert record, and inspection record; execution Not run |
| HIL-06 | Duplicate command and duplicate acknowledgement. The operator delivers one command identity twice and returns a duplicate acknowledgement. The unit actuates one time, returns the original acknowledgement, and the platform records one business effect with zero duplicate records. A15 adds a duplicate burst variant with delivery count and rate recorded in the run record and zero performance claim from the burst. | DEV-005, DEV-008; AC-025; SM-DOOR CommandPending unchanged on duplicate delivery | Duplicate run record with delivery log, single actuation record, single effect reconciliation, and burst workload line where run; execution Not run |
| HIL-07 | Expired command. The platform rejects an expired command before issue. A late-delivered command at the controller actuates zero doors and produces zero latch energisation where the device profile records receipt-side expiry support. The platform records an EVT-11 rejection with reason expired and the correlation identity, and the door record returns to the prior closed state. A profile with receipt-side support recorded as Unknown records Blocked for the controller leg and a manufacturer gate action in Section 7. | DEV-006, DEV-015; AC-024; SM-DOOR CommandPending to prior ClosedEmpty or ClosedOccupied | Expired command run record with platform rejection, attended zero-actuation record, and profile support line per model; execution Not run |
| HIL-08 | Offline queue and reconnect replay. The operator disconnects a kiosk or controller. A credential presentation receives a denial and a queued denial event under the fail-closed Proposed default, and zero doors open. Queued items retain original event and command identifiers. On reconnect, the platform replays zero expired commands, revalidates assignment and credential state including revocation, and issues a fresh command with a new identity for each still-valid intent. | DEV-009, DEV-016; AC-012, AC-026; SM-DOOR reconciled state to Unknown after the offline threshold; SM-DEVICE AcceptedInService to DegradedOffline to RestoredAwaitingReconciliation to AcceptedInService | Offline run record with denial events, queue contents, reconnect reconciliation per item, and fresh command identities; execution Not run |
| HIL-09 | Tamper and forced open. The operator triggers a tamper or forced-open episode with zero matching authorized command. The controller raises one EVT-04 alert episode, the platform alerts ACT-03 and ACT-11, freezes transfers and credential discharge for the compartment, and preserves the report for incident handling. The record claims zero cause, zero actor identity, and zero contents state from the tamper report. A model with zero tamper signal records zero tamper detection for that model. | DEV-013; AC-033; SM-DOOR any state to DoorFault with reason Tamper | Tamper run record with alert episode, freeze record, alert records, and per-model detection line; execution Not run |
| HIL-10 | Firmware mismatch refusal. The operator enrols or reconnects a unit with a firmware or `schemaVersion` value outside the device profile row, at first provisioning and at reprovisioning after a firmware change. The platform records both expected and reported versions, holds acceptance, and blocks assignment behind the controller. Correction of firmware or profile record and a repeat of HIL-01 clear the failure. | DEV-010; AC-032; SM-DEVICE ProvisioningPendingConfirmation or ReprovisioningPending to ProvisioningFailed | Mismatch run record with expected and reported versions, hold record, correction record, and repeat cycle identifier; execution Not run |
| HIL-11 | Power-loss and network-loss recovery. The operator cuts power or network during CommandPending and during an open state. Zero steps complete from pre-loss intent. On restore, the controller reports door state, occupancy, and last command outcome per compartment. ACT-10 and ACT-03 reconcile each in-flight step from the restore report plus an inspection record, with zero automatic command replay. | DEV-011, DEV-012, DEV-016; AC-012, AC-033; SM-DOOR CommandPending or OpenEmpty or OpenOccupied to Unknown, then to a reconciled closed state; SM-DEVICE AcceptedInService to DegradedOffline to RestoredAwaitingReconciliation to AcceptedInService | Recovery run record with loss step, restore reports, per-step reconciliation outcome, and inspection records; execution Not run |
| HIL-12 | Credential presentation at equipped readers. For each method equipped on the unit under test, a valid presentation opens the assigned locker. An invalid, revoked, or expired presentation opens zero lockers and writes a denial access event with zero credential value. A method with zero reader on the unit records not equipped for that unit. A biometric case runs after an A13 necessity, privacy, storage, consent, and legal assessment record exists for the pilot scope. | DEV-005, DEV-011; AC-018; SM-CRED validation leg, SM-DOOR ClosedEmpty or ClosedOccupied to CommandPending to OpenEmpty or OpenOccupied | Presentation run record per method and per unit with grant and denial logs and zero credential value inspection; execution Not run |
| HIL-13 | Clock skew and stale reports. The operator skews device time past the tolerance recorded for the device class, or holds reports stale across a disconnect. The platform flags skewed reports, a skew flag extends zero command lifetime, zero credential lifetime, and zero queued intent freshness, and zero steps complete from a stale report. A fresh publish or an inspection record resolves each affected step. A tolerance value recorded as Unknown records Blocked for the threshold claim. | DEV-015, DEV-011, DEV-012, DEV-016; AC-012; SM-DEVICE active state unchanged with reports flagged; SM-DOOR reconciled state to Unknown for stale evidence | Skew run record with device time and platform receipt time per report, flag record, and resolution record; execution Not run |
| HIL-14 | Decommission and revoked certificate. The operator decommissions a controller through platform administration. The platform revokes the credential, the broker denies publish and subscribe access under the revoked binding, and a reconnect attempt with the revoked certificate fails authentication. The platform writes a decommissioning audit record and preserves device history under the retention schedule. | DEV-001, DEV-017; AC-016; SM-DEVICE AcceptedInService or DegradedOffline to Decommissioned; SM-DOOR door record to Decommissioned | Decommission run record with revocation record, denial logs, failed reconnect record, and audit record; execution Not run |
| HIL-15 | Telemetry, retained state, and Last Will. The controller publishes periodic telemetry per the device profile. An ungraceful disconnect sets the Last Will offline state with the retain flag, the platform marks each affected locker offline, and a retained online publish on connect clears the mark. The run record treats a retained value as last published state and claims zero current fact from a retained value after a disconnect. A threshold breach on a profile telemetry field raises the alarm path. | DEV-004, DEV-014, DEV-016; AC-008; SM-DEVICE AcceptedInService to DegradedOffline, then RestoredAwaitingReconciliation on reconnect | Telemetry run record with publish log, Last Will record, offline mark and clear records, and alarm record where a threshold applies; execution Not run |
| HIL-16 | Maintenance return to service. A compartment in Disabled state under a work order receives zero new assignments. A repair completion record alone leaves the compartment in Disabled state. Post-repair test readings plus an ACT-03 verification record return the compartment to a closed reconciled state. | DEV-011, DEV-012, DEV-014; AC-032; SM-DOOR Disabled to ClosedEmpty or ClosedOccupied; SM-DEVICE AcceptedInService to MaintenanceHold to RestoredAwaitingReconciliation | Maintenance run record with zero-assignment check, repair record, test readings, and verification record; execution Not run |
| HIL-17 | Emergency opening under the Proposed dual control default. One person attempts an emergency opening alone and actuates zero doors. Two distinct authorized persons complete the opening with authorizer, second person, reason, and time recorded before actuation, door state logged before and after, a custody-grade audit event, and a post-action review record. The run record carries the open contradiction between the two-person policy and the single-person emergency decision in SM-INDEX Section 5, and passes against the Proposed default until a ruling record replaces the default. | DEV-005, DEV-013; AC-028; SM-DOOR ClosedEmpty or ClosedOccupied to CommandPending to OpenEmpty or OpenOccupied | Emergency run record with single-person denial, dual-control artifacts, door state pair, and contradiction note; execution Not run |

## 6. Simulator fidelity limits

A10 reviews simulator limits per simulator release. A14 records the simulator version and configuration in each L1 and L2 run record. A configuration change without a version change invalidates comparison with a prior run record, and A14 records the affected prior runs as superseded in the run index.

| Simulator models with recorded fidelity | Simulator absent or synthetic behaviour |
|---|---|
| MQTT topic tree, QoS flags, retain flags, and Last Will broker handling for DEV-003, DEV-004, and DEV-016 | Command flag honouring per controller firmware, topic support per model, and broker session limits per deployment |
| Payload schema, `schemaVersion` handling, and malformed message rejection for DEV-004 and DEV-005 | Payload support per model, ack payload forms, and sequence values per model |
| Correlation joins, timeout conversion, and duplicate handling at the platform for DEV-007 and DEV-008 | Actuation result generation, dedup retention on a controller, and key storage per model for DEV-008 |
| Queued intent records, revalidation logic, and fresh command issue for DEV-009 | Store-and-forward queue support, replay ordering on a controller, and fail-open or fail-closed behaviour per model |
| Retained state staleness flags and offline marking logic for DEV-016 | Last Will configuration per model firmware and retained publish behaviour after power loss |
| Expiry evaluation at the platform validator for DEV-006 | Receipt-side expiry checks, secure clock hardware, and skew behaviour per model for DEV-006 and DEV-015 |
| Telemetry ingestion, dedup, and threshold alert logic for DEV-014 | Telemetry payload fields, sensor readings, and threshold values per model |

A14 records a simulator PASS as evidence for the software column at L1 or L2. A14 records zero evidence for a hardware row from a simulator PASS. Writers hold simulator fidelity for each absent behaviour in the right column as Unknown per model until an L3 run record or a Section 7 manufacturer record states the behaviour.

## 7. Manufacturer validation gates

A10 applies the vendor evidence bar from the consultant and vendor engagement plan to each claimed function in the hardware compatibility matrix. A claim with a missing field in Table 3 records Unknown beside the claim, and a bench run relies on zero capability for that function.

**Table 3. Evidence fields per claimed function.**

| # | Field |
|---|---|
| 1 | Manufacturer legal name, model name, and controller revision |
| 2 | Firmware version, protocol version, and SDK or API version where the vendor ships an SDK |
| 3 | Document title, document version, publication date, and issuing organisation, or test record identifier for a LockSys or accredited lab record |
| 4 | Function claimed, one row per function: enrolment, command receipt, expiry check, acknowledgement, dedup storage, door state resolution, latch sensing, occupancy sensing, tamper signal, telemetry fields, store-and-forward, secure clock, Last Will configuration, key generation and storage, version reporting |
| 5 | Test environment, unit or controller identifier, test date, tester name or role, and result per function |
| 6 | Certification record where an applicable certification exists: certificate identifier, issuer, certified model and firmware scope, issue date, and expiry date. A certification with zero applicable standard for the function records Unknown for that standard. |
| 7 | Support lifecycle statement: support end date, firmware update policy, and end-of-life notice terms |
| 8 | Evidence path a reader can open in the repository or contract file set |

**Table 4. Gates per compatibility matrix row.**

| Gate | Pass rule | Owner |
|---|---|---|
| M-01 Profile review | A10 records each Table 3 field or records Unknown beside the missing field. Marketing material, web copy, sales decks, and verbal vendor assurance carry zero weight in the review. | A10 |
| M-02 Bench sample | A10 selects a sample unit per model and firmware version for L3 runs in Section 5. A matrix row for fleet purchase needs a second source sample unit test before purchase approval. | A10 with A14 |
| M-03 Firmware change | A firmware or protocol version change reopens the matrix row. The unit repeats HIL-01 and HIL-10, and A10 records the new version in the profile before a bench claim for the new version. | A10 |
| M-04 Pilot sign-off | ACT-03 accepts pilot units at L4 with open defects listed. A pilot PASS for one model and firmware version carries zero claim for a different model or firmware version. | ACT-03 with A14 record |

## 8. Defect and severity handling pointer

Writers route hardware defects through the defect handling in the [test strategy](../05-projects/locksys/06-verification/test-strategy.md) Section 3 and Section 6, the [verification design](../05-projects/locksys/11-end-to-end-system-design/11-verification-design.md) Section 9, and the [problem report template](../02-templates/problem-report.md). Writers adopt the severity labels Critical and High from the test strategy. Writers hold Medium and Low as Unknown, hold severity definitions as Unknown, and invent zero severity definition in this plan. Superseded labels note: QA-GATES §5 SEV-1 to SEV-4 governs new hardware defect records; Critical/High in this plan map by observed outcome only. A14 records severity definitions with the delivery team before the first real run through a change request to the test strategy.

A hardware defect record names the HIL row, the unit identity from E-01, the firmware and protocol versions, the procedure version, the expected value, the reported value, and the safety impact in plain words. A defect against an entry gate in Section 4 blocks the affected HIL rows. A safety incident under Table 2 stops the cycle, and the lab lead records the restart condition before a new cycle starts. An open Critical or High severity defect blocks exit under the test strategy exit rule in Section 6 of that document.

## 9. Open values that block pass thresholds

| Value | Status | Owner role | Rows affected |
|---|---|---|---|
| Manufacturer, model, controller revision, firmware, protocol, sensor set, and actuator behaviour per model | Unknown per model | A10 | HIL-01 to HIL-17, gates E-01 and M-01 |
| Acknowledgement deadline and command timeout values | Unknown | A10 with A11 | HIL-02, HIL-04 |
| Command lifetimes, credential allowance lifetimes, queued intent freshness, and dedup retention per command class, tenant policy, and device profile | Unknown | A10 with A11 and A12 | HIL-06, HIL-07, HIL-08 |
| Offline store-and-forward behaviour, queue retention, replay ordering, and fail-open or fail-closed door behaviour | Unknown pending a recorded ruling; fail-closed Proposed default carries HIL-08 | A12 with A10 and A15 input | HIL-08, HIL-11 |
| Offline thresholds, heartbeat values, and assignment withdrawal timing | Unknown | A10 with tenant policy | HIL-08, HIL-11, HIL-15 |
| Clock skew tolerance per device class and secure clock support per model | Unknown | A10 with A12 | HIL-07, HIL-13 |
| Door state resolution, latch sensor presence, occupancy sensor presence and technology, jam and ajar detection, and tamper signal per model | Unknown per model | A10 | HIL-02, HIL-03, HIL-05, HIL-09 |
| Firmware and version reporting payload, per-model command and ack payload support, and key storage support | Unknown per model; the contract decision fixes the payload | A10 with ACT-10 input | HIL-01, HIL-10, gates E-01 and M-03 |
| Telemetry payload fields and threshold values per model and tenant | Unknown | A10 with A15 | HIL-15 |
| Certificate expiry periods, rotation windows, and revocation propagation values | Unknown | A10 with A12 | HIL-01, HIL-14 |
| Performance and resilience workload values, tool choice, and performance environment definition | Unknown | A15 with A14 | HIL-06 burst variant, HIL-08 reconnect cases, L2 storm cases |
| Attended lab inventory, unit list, firmware versions, and lab lead name | Unknown | Lab lead role, name Unknown, with A10 | Section 4 gates, L3 and L4 |
| Dual control requirement for emergency opening | Contradictory pending a ruling; Proposed dual control default carries HIL-17 | Information Security Lead role with ACT-11 reviewer input | HIL-17 |
| Battery reporting per model and battery check subject for the 80 percent rule | Unknown | A10 with domain owner input | HIL-15 telemetry fields |

## 10. Phase 12 test-design handoff list

A14 hands Phase 12 the items in Table 5 with this plan as the source record. Phase 12 expands each HIL row into test cases with steps, fixtures, seed data, and expected values, and Phase 12 records tool selection with versions before a run counts as evidence.

**Table 5. Handoff items.**

| # | Handoff item | Source rows | Receiving owner role |
|---|---|---|---|
| 1 | Test case expansion per HIL row: steps, fault injection steps, expected and reported value pairs, and stop rules from Table 2 | HIL-01 to HIL-17 | A14 with A10 |
| 2 | Threshold decisions for acknowledgement deadline, command lifetimes, dedup retention, offline thresholds, and clock skew tolerance, each with a named approver and a dated record | HIL-04, HIL-06, HIL-07, HIL-08, HIL-13; Section 9 | A10, A12, and A15 per row |
| 3 | Simulator build and configuration control: version scheme, configuration identifier, fidelity review cadence, and superseded run handling per Section 6 | L1, L2; Section 6 | A11 with A14 |
| 4 | Bench rig definition: lab inventory, commissioned unit list, power and network fault equipment, reader set per method, and safety procedure documents per Table 2 | Section 4, HIL-03, HIL-09, HIL-11 | A10 with lab lead role |
| 5 | Performance and resilience test design: duplicate burst counts, bulk reconnect workload, telemetry ingestion rate, dataset size, duration, and percentile method, with zero target claim before an approver records a target | HIL-06, HIL-08, HIL-15; L2 | A15 with A14 |
| 6 | Pilot design: pilot site selection, commissioned unit acceptance flow for ACT-03, operator handling scripts for jam and offline legs, and pilot sign-off record form | L4, HIL-01 to HIL-17 | A14 with ACT-03 role input |
| 7 | Severity definitions for Critical, High, Medium, and Low, recorded through a change request to the test strategy before the first real run | Section 8 | A14 |
| 8 | Trace expansion: identifier-level links from each HIL row to DEV-001 to DEV-017, AC rows in Section 11, SM-DOOR and SM-DEVICE transitions, and Phase 12 test case identifiers | Section 5, Section 11 | A14 with A0 review |
| 9 | Physical commissioning measurement design for AC-036: reach, force, knee space, door swing, and seated operation recording per unit, as a companion to HIL-01 acceptance | AC-036 | A14 with accessibility specialist input |
| 10 | Regression trigger list: firmware change, protocol version change, simulator configuration change, and broker version change, each with the HIL rows and L1 or L2 cases for a repeat run per gate M-03 | HIL-01, HIL-10; Section 6; gate M-03 | A10 with A14 and A15 |
| 11 | Run record repository convention: artifact path scheme, retention per record class, and five-part completeness check at each gate review | Section 2 | A14 with A0 review |

## 11. Evidence status and traceability

Writers mark this plan Proposed at issue on 2026-12-15. Execution evidence for this plan: none. Bench units in the tracked repository: zero. Simulator builds in the tracked repository: zero. Run records produced under this plan: zero. Hardware validation records produced under this plan: zero. Lab inventory, unit list, firmware versions, performance environment, tool choice, and lab lead name: Unknown. Approval record: none. Approver: Unknown.

Writers trace HIL-01 to HIL-17 to DEV-001 to DEV-017 in IFDEV-CAT, to AC-002, AC-003, AC-004, AC-008, AC-011, AC-012, AC-015, AC-016, AC-018, AC-024, AC-025, AC-026, AC-028, AC-031, AC-032, and AC-033 in AC-CAT with Partial rows split between L2 and L3 per Section 3, to the SM-DOOR and SM-DEVICE transitions in the [compartment door machine](../03-domain/state-machines/compartment-door.md) and [device lifecycle machine](../03-domain/state-machines/device-lifecycle.md) files, to the SM-CRED validation leg for HIL-12, and to AC-036 through handoff item 9. Writers trace the evidence bar in Section 7 to the consultant and vendor engagement plan Section 1, and defect handling in Section 8 to the test strategy Sections 3 and 6.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A14-qa-verification-engineer | Initial Phase 10 plan HW-TESTPLAN: five test levels, HIL entry gates, catalogue HIL-01 to HIL-17, simulator limits, manufacturer gates, defect pointer, open values, and Phase 12 handoff list | Pending A10, A15, and A0 review |
