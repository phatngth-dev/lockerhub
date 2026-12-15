---
id: UG-TECHNICIAN
title: LockSys Maintenance Technician Guide (UG-TECHNICIAN)
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A10-iot-hardware-architect
  - A8-frontend-accessibility-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "63fc369c2c6f3a45f349abeb5e719f0576be693e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 26514:2022
  - ISO/IEC/IEEE 15289
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Maintenance Technician Guide (UG-TECHNICIAN)

Status: Proposed. No live LockSys system backs the steps in this guide. Writers claim zero implementation evidence, zero test results, and zero approvals from this guide. The A18 Technical Documentation Engineer owns this guide with A10 hardware input. The A10 IoT and Hardware Architect, the A8 Frontend and Accessibility Architect, and the A0 Documentation Architect review this guide.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial and support documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this guide.

## 1. Who this guide serves and records in use

The Maintenance Technician (ACT-08) uses this guide for work-order execution, maintenance mode duties, diagnostics readouts, door and latch fault clearing, device replacement support, and return-to-service submission. The Site Manager role (ACT-03) creates and assigns each work order and verifies each return to service. The Hardware Integrator role (ACT-10) owns device faults beyond technician repair, device registration, deregistration, and reprovisioning tests.

Writers take work-order states from SM-MAINT in the [maintenance work order state machine](../03-domain/state-machines/maintenance-workorder.md). Writers take process duties from PROC-10 and PROC-11 in the [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-CAT). Writers take maintenance interlocks, jam handling, and power-loss duties from the [physical safety and emergency access document](../09-hardware/physical-safety-and-emergency-access.md) (HW-SAFETY). Writers take per-signal limits from the [telemetry and health document](../09-hardware/telemetry-and-health.md) (HW-TELEMETRY). Writers take device replacement and decommission duties from the [device lifecycle and provisioning document](../09-hardware/device-lifecycle-and-provisioning.md) (HW-LIFECYCLE). Writers take lab safety duties from the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md) (HW-TESTPLAN). Writers take field screen duties from SCR-OPS-001, SCR-OPS-006, SCR-OPS-007, and SCR-OPS-008 in the [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS) and the [operator application specification](../11-application-engineering/operator-application-specification.md) (APP-OPERATOR). Writers take surge and fleet-offline pointers from the [operations runbook index](../15-platform-operations/runbooks/index.md) (OPS-RB-INDEX).

**Evidence rule.** Rule PHY-RULE-1 governs repair evidence: a command record shows an attempt. Sensor reports and inspection records show an outcome. Command issue and acknowledgement pass zero test element. Sensor reports pass the test element (HW-SAFETY Section 3.3).

## 2. Execute a work order (SM-MAINT)

Entry: a work-order task from SCR-OPS-001. Read work-order reference, priority, compartment or device identity, schedule window, linked fault, and parts reservation where the task needs parts (SCR-OPS-007).

**Table 1: SM-MAINT states and technician duties**

| State | Actor with the next duty | Your action |
|---|---|---|
| Raised | ACT-03 | Read creator, priority, and linked fault or schedule. Carry zero site action into Raised |
| Triaged | ACT-03 | Read triage actor and decision: continue, hold, release, or escalate |
| AssignedScheduled | ACT-03 assigns; platform notifies ACT-08 | Accept the task in text. Confirm schedule window and parts reservation |
| InProgress | ACT-08 | Enter maintenance mode under Section 3. Record each repair step, parts use, and test result |
| Blocked | ACT-08 records; ACT-03 receives escalation | Record blocker: parts shortage, persistent jam, or scope escalation. Keep the compartment out of assignment |
| OnHoldOffline | ACT-08 records; ACT-03 accepts or holds | Record on-site findings beside the work order. Mark zero telemetry as present. Hold the work order open |
| RepairRecordedAwaitingVerification | ACT-08 submits; ACT-03 verifies | Submit work performed, parts consumed, and test readings under Section 6 |
| VerificationFailed | ACT-08 resumes repair | Read failed readings in text. Record a revised scope or parts plan. Resume work |
| ReturnedToService | ACT-03 | Confirm the verification record and return event in the work order |
| Closed | ACT-03 | Confirm closure with actor and date in the record |
| Cancelled | ACT-03 | Read cancellation reason. Raise zero repair under a cancelled work order |

Steps for a standard repair:

1. Accept the assigned task under your personal credential. The platform marks the compartment out of assignment at task start.
2. Record each inspection finding, repair step, part consumed, and test result against the work-order reference.
3. Move a blocked repair to Blocked with the blocker, shortage, or escalation reason in text. Route a persistent door jam to ACT-10. Alert ACT-03.
4. Record on-site findings during a device-offline repair. Mark the evidence source per finding. Hold the work order open until telemetry confirms restored state or ACT-03 accepts the on-site verification record (EX-01).
5. Submit the repair for verification under Section 6. Claim zero return to service from repair completion.

Emergency opening during maintenance (EX-09): PROC-11 governs the opening under named authorizers. Record the emergency event reference and post-opening inspection outcome against the work order. Hold zero emergency authorization in the work order.

## 3. Enter, hold, and exit maintenance mode

Writers model maintenance mode as DIG-MAINTENANCE with continued physical reporting (HW-SAFETY Section 3).

### 3.1 Entry duties

1. Confirm a work order names site, bank, and compartment or device before entry.
2. Confirm ACT-03 disposition for each live assignment on the compartment: release and reassignment under the override pair rule, or hold with holder notice where policy states.
3. Enter maintenance state under your personal credential bound to the work order. Record actor, work-order identity, and linked fault or schedule.
4. Confirm assignment exclusion. The platform excludes the compartment from automatic assignment and from selection. A compartment in maintenance receives zero new assignments (INV-06, INV-29, SAF-003).
5. Confirm holder command block. The platform blocks holder door commands to the compartment during maintenance. Record each blocked holder command as a denial record where the screen shows one.

### 3.2 During maintenance

1. Run technician test commands under a distinct maintenance correlation identity. Record technician identity, work-order identity, and test outcome per command.
2. Read door, latch, occupancy, and tamper reports where the model provides each signal. Record signal absence by name under Section 4.
3. Write zero custody, deposit, pickup, or rental completion record from a test cycle. Record test outcomes as maintenance evidence under the work order.

### 3.3 Exit duties

1. Record work performed, parts consumed, and test results in the repair record.
2. Collect fresh telemetry for the repaired compartment: door and latch reports, occupancy value, and tamper value where the model provides each signal.
3. Pass one test credential acceptance or technician test cycle at the compartment where the device profile supports the test. Pass the test element on sensor reports.
4. Submit the readings for ACT-03 verification under Section 6. Exit maintenance mode on the verification record in Section 6. Hold the compartment in DIG-MAINTENANCE on a failed reading.

## 4. Read diagnostics (SCR-OPS-008)

Read diagnostics for one compartment or controller from hardware reports. A device profile record states each signal per manufacturer, model, controller revision, and firmware version. Availability reads Unknown per model until a profile record states the signal. Read a missing field as Unknown for the model. Infer zero value from a missing field.

1. Open the diagnostics view for the compartment or controller in the work order (SCR-OPS-008).
2. Read device time beside platform receipt time per report. Treat device time as a device claim. Treat platform receipt time as the ordering time for the record.
3. Record stale flags per signal. Treat a stale value as zero current fact.
4. Record each reading against the work-order reference with report time.
5. Record an inspection record where a required signal stays absent: compartment identity, occupancy reading from inspection, note field, photo attachment where tenant policy allows photo capture.

**Table 2: Diagnostics readouts and limits**

| Readout | Values hardware reports | Hardware report proves | Hardware report proves zero | Absent on the model |
|---|---|---|---|---|
| Door position | Closed, ajar, or open where the model resolves each value | Door position at the device timestamp | Latch engagement, occupancy, holder identity, business completion | Unknown for this model. Route to an inspection record. A model may report a binary closed value with zero ajar resolution |
| Latch state | Engaged or released | Latch state at the device timestamp | Door position apart from the door signal, occupancy, completion | No latch report. Hold completion pending inspection where latch evidence is required |
| Occupancy | Occupied-sensed, empty-sensed, or occupancy-unknown | Item-presence signal value at the device timestamp | Item identity, item count, owner, custody state | No occupancy report. Zero display value implies zero empty compartment. Sensor technology reads Unknown per model |
| Tamper and forced-open | Tamper-clear, tamper-alert, or tamper-unknown | Alert state at the device timestamp | Cause of the alert, actor identity, contents state | No tamper signal on this model. Absence states zero tamper detection for the model |
| Actuator outcome | Moved, failed, or jam reported per command ID | Actuator result for one command ID | Door position after actuation, latch engagement, occupancy change | No outcome report. Join zero actuator outcome to a sensor report |
| Fault codes | Fault codes and conflicting signal values where the model provides fault codes | Device-reported fault code beside the door-fault state | Repair completion | Fault code list reads Unknown per model pending a profile record |
| Power state | Mains present, battery state, or power-loss report where fitted | Power condition the device can sense at the device timestamp | Door state, latch state, cause of an outage | Power sensor reads Unknown per model. Claim zero power sensor and zero battery telemetry for a named model |
| Controller session | Online or offline, last report time, disconnect time | Session state at publish time | Door, latch, occupancy, and tamper facts | Offline state with disconnect time. A heartbeat proves zero door facts |
| Firmware and protocol version | Manufacturer, model, controller revision, firmware version, protocol version | Version facts the device reports for the binding record | Capability support ahead of a profile record and a passing test | Version Unknown in text |
| Command acknowledgement | Acceptance or rejection per command ID with reason codes | Controller acceptance of one command ID | Latch release, door movement, occupancy, completion | No acknowledgement report. Hold the step in the door-fault state |
| Temperature | Temperature value with sensor location where a model fits a sensor | Temperature at the fitted sensor at the device timestamp | Door state, occupancy, item condition apart from a stated threshold rule | No report. Temperature enters zero device profile until a profile record states a fitted sensor, location, and range |

Record a missing-signal flag on the step record where a required signal stays absent. Route profile corrections to ACT-10. Record an inspection outcome per step where ACT-10 holds no profile correction.

## 5. Clear door and latch faults (EX-03, EX-04)

1. Keep hands clear of the door path before test command issue. Apply the pinch control duty in Section 7.
2. Confirm maintenance mode from Section 3. Confirm holder commands stay blocked.
3. Run the technician test cycle under a distinct maintenance correlation identity. Read door, latch, occupancy, and tamper reports where the model provides each signal.
4. Clear a jam, ajar report, or closed-unlatched state on site. Confirm closure in person. Record door state observed, latch state observed, and occupancy observed.
5. Block a second holder command to the faulted door outside technician test and emergency handling. Record the block against the work order.
6. Route a persistent jam after a repair attempt to Blocked. Escalate to ACT-10. Keep the compartment out of assignment. Record blocked state in the work order.
7. Route conflicting sensor reports or an occupancy mismatch to ACT-03 for an inspection record. Freeze custody and rental state for the compartment on the platform record. Record repair facts beside the inspection where a fault caused the divergence. Alert ACT-07 for evidence compartments (EX-04).
8. Record fault clearance with the reading set from the test cycle and the inspection reading set where an inspection applies. Submit fresh readings for verification under Section 6. The platform completes a custody-affected step from fresh reports after clearance. Claim zero step completion from your repair record alone.

Timer values for door-left-open prompts, closed-unlatched prompts, and evidence timeouts read Unknown per firmware version pending a device profile record. Frame sample values carry sample labels. Correlate a fresh test command under a new correlation identity after clearance where a retest needs a command.

Power or network loss during repair (EX-07): hold each in-flight step pending. On restore, read the controller restore report: door state, latch, occupancy, tamper, fault flags, and last command outcome per compartment where the model provides each signal. Reconcile each step from the restore report plus an inspection record under ACT-03. Replay zero door command on platform motion.

## 6. Verify return to service with ACT-03

1. Submit work performed, parts consumed, and test results. Attach each fresh reading with report time and stale-flag state.
2. Hold the compartment in DIG-MAINTENANCE pending verification. Claim zero assignment-ready state from the submission.
3. ACT-03 verifies readings against the repair record. ACT-03 returns the compartment to DIG-AVAILABLE on a verification pass (INV-29, SAF-003). The work order moves to ReturnedToService with verifier and date.
4. Confirm the return event in the work order. ACT-03 closes the work order after maintenance history records complete and holder notices record where service interruption applied.
5. On a failed test reading or a failed verification, read the failed readings in text. Record a revised plan. Resume repair under VerificationFailed. Hold the compartment in maintenance state.

A device-offline verification path: ACT-03 accepts an on-site verification record where telemetry fails. Mark the evidence source in the record. Hold the work order open until ACT-03 records acceptance.

## 7. Support device replacement and decommission (HW-LIFECYCLE)

HW-LIFECYCLE owns device registration, deregistration, credential revocation, secure reset, and data wipe duties. Follow HW-LIFECYCLE for each replacement and decommission act. ACT-10 runs the replacement flow. ACT-03 accepts each replacement device into service. Record site tasks under the work order as ACT-10 and ACT-03 assign. Route binding edits, deregistration, and revocation acts to ACT-10 and the platform.

Replacement duties in outline:

1. Confirm ACT-03 recorded a disposition or transfer plan for each live assignment behind the bank before a controller swap.
2. Support ACT-10 registration and binding for the replacement controller. Record controller identity, bank identity, and firmware version from the change record.
3. Support the repeated provisioning test cycle under ACT-10. Record door, occupancy, and telemetry reports per test compartment.
4. Confirm ACT-03 acceptance into service before assignment resumes behind the controller. A firmware change on the seated controller repeats the test cycle with the controller identity unchanged and the firmware version changed.

Decommission duties in outline (HW-LIFECYCLE Section 6 owns the full act):

1. Confirm live-record dispositions record before deregistration. Route the decommission decision to ACT-01 or ACT-03 per scope and the deregistration act to ACT-10.
2. Confirm platform credential revocation and broker denial under the revoked binding (DEV-017).
3. Execute the on-device secure reset where ACT-10 or the tenant operator assigns the reset act and the profile states a manufacturer reset form. Record unit, actor, actions taken, and date. Reset and wipe capability per model reads Unknown pending a profile record.
4. Record telemetry cessation for a reachable unit or an on-site removal verification for an unreachable unit. Claim zero remote wipe for an unreachable unit. Flag history truncated at last contact.
5. Route a model with zero reset or wipe support to ACT-10. Record the unsupported capability in the reset record. Route residual data risk to ACT-11 review. The platform completes revocation regardless of the on-device outcome.
6. Confirm tenant data purge or archive under the retention schedule owner (A13). Period values read Unknown in HW-LIFECYCLE. Preserve the binding history under the outgoing binding record.

## 8. Safety duties

**Table 3: Safety duties and Unknown limits**

| Duty | Rule for field work | Status |
|---|---|---|
| Power-loss safe state | Claim zero fail-secure behavior, zero fail-safe behavior, and zero locked-on-loss behavior for a model. Hold each affected compartment as PHY-UNKNOWN at power loss. Reconcile from restore reports plus an inspection record. Replay zero door command after restore | Safe state Unknown per model, controller revision, and firmware version (HW-SAFETY Section 6) |
| Power isolation | Record isolation and restoration steps in the procedure for a unit under test or repair where the site procedure assigns the duty. Route battery handling for battery-backed units under the assigned site procedure. Route a damaged battery to the lab lead role in lab settings | Isolation form and battery duties per site procedure. Value Unknown per electrical safety record where no site procedure states the form |
| Pinch control | Keep hands clear of the door path during command issue. Clear the door path before each test command in a jam, ajar, or forced cycle. Stop the cycle on uncontrolled actuator motion | HW-TESTPLAN Table 2 assigns pinch control to ACT-10 in lab cycles. Field clearance rule follows the work-order procedure |
| Solo work | Attend fault-injection cases for jam, tamper, and power loss with a second person in lab cycles (HW-TESTPLAN E-05). Record authorizer and second person before emergency actuation in each emergency case | Solo-work limits for field repair read Unknown per electrical safety record. Claim zero solo-work authorization from the lab attendance row |
| Stop rule | Stop work on smoke, heat, uncontrolled actuator motion, a damaged unit, or a safety incident. Record the stop in the work order and escalate to ACT-03 on the same date | Lab stop rule in HW-TESTPLAN Table 2. Field stop reporting follows the work-order record |
| Emergency access | Record zero emergency opening under a work order alone. Route each emergency opening to named authorizers under PROC-11 with reason, actor, and time before issue, plus post-opening inspection by ACT-03 | Dual-control policy per tenant reads Unknown pending the A12 ruling (HW-SAFETY Section 2.2) |

Writers claim zero electrical safety procedure for a named site. A site electrical safety record states isolation points, battery handling, and solo-work limits per site and model before a field procedure relies on a stated limit. Record Unknown with the owner role where the site record holds no stated limit.

## 9. Escalate and record

| Condition | Escalation | Record to carry |
|---|---|---|
| Persistent jam after repair (EX-03) | ACT-10 under the work order; ACT-03 alert | Blocked state, clearance readings, fresh command identity |
| Device offline during repair (EX-01) | ACT-03; runbook RB-01 for a fleet event in the [runbook index](../15-platform-operations/runbooks/index.md) | On-site findings, evidence source per finding, last contact time |
| Door fault surge at a site | ACT-03; runbook RB-06 | Per-compartment fault reports and command references |
| Occupancy mismatch or conflicting sensors (EX-04) | ACT-03 inspection; ACT-07 for evidence | Frozen state, both readings, inspection identity |
| Parts shortage | ACT-03 alert; inventory record (FR-064) | Shortage against inventory, parts reservation reference |
| Tamper alert with zero matching command | ACT-03 and ACT-11; freeze transfers for the compartment | Alert report, command records preserved, incident reference |
| Damage beyond repair scope (EX-10) | ACT-03 disposition | Damage record, photos where policy allows, withdrawal from assignment |

Record actor identity, work-order reference, compartment or device identity, correlation identity per test command, platform receipt time beside device time, reading values in text, and result per check in each work-order record. A record with a missing field supports zero completion claim.

## 10. Open values

| Item | Status | Owner |
|---|---|---|
| Per-model signal inventory: door resolution, latch sensor, occupancy technology, tamper signal, power reporting, actuator granularity | Unknown per model, controller revision, and firmware version | A10-iot-hardware-architect with ACT-10 |
| Diagnostics readout set and fault code list per model | Unknown per model | A10-iot-hardware-architect with ACT-10 |
| Door timer values and evidence timeouts per firmware version | Unknown per firmware version | A10-iot-hardware-architect |
| Power-loss safe state per model | Unknown per model | A10-iot-hardware-architect |
| Secure reset and data wipe capability and form per model | Unknown per model | A10-iot-hardware-architect with ACT-10 |
| ACT-08 on-site surface form | Unknown | Business Analyst with Domain Expert |
| Electrical safety record: isolation points, battery handling, solo-work limits per site | Unknown where no site record states a limit | Site owner role with A10 review |
| Preventive schedule triggers and parts stocking thresholds | Unknown | A10 with ACT-03 and ACT-06 input per SM-MAINT Section 7 |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

Writers trace Section 2 to SM-MAINT Sections 3 to 5, PROC-10, and SCR-OPS-007. Writers trace Section 3 to HW-SAFETY Section 3, INV-06, INV-29, and SAF-003. Writers trace Section 4 to HW-TELEMETRY Sections 2 to 5, SCR-OPS-008, and DEV-010 to DEV-016. Writers trace Section 5 to EX-03, EX-04, EX-07, HW-SAFETY Sections 5 and 6, and SM-DOOR. Writers trace Section 6 to SAF-003, SM-MAINT verification transitions, and HW-TESTPLAN HIL-16. Writers trace Section 7 to HW-LIFECYCLE Sections 4 and 6, SM-DEVICE, and DEV-017. Writers trace Section 8 to HW-SAFETY Section 6, HW-TESTPLAN Table 2 and gate E-05, and EX-09. Writers trace Section 9 to PROC-10, PROC-11, RB-01, and RB-06.

## 11. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer with A10-iot-hardware-architect input | Initial Phase 14 draft: SM-MAINT work-order execution, maintenance mode entry and exit duties, per-signal diagnostics limits, door and latch fault clearing, HW-LIFECYCLE replacement and decommission pointer, ACT-03 return-to-service verification, and safety duties with Unknown electrical-safety limits | Pending A10, A8, and A0 review |
