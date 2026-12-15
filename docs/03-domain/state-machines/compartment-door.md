---
id: SM-DOOR
title: LockSys Compartment Door State Machine (SM-DOOR)
status: draft
owner: A6-domain-module-architect
reviewers:
  - A10-iot-hardware-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: 67ea03cad0470cc5960532d146cb6bdb1dfede23
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Compartment Door State Machine (SM-DOOR)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-DOOR records the reconciled view of one compartment door, its lock actuator, and its sensors. Readers use SM-DOOR to separate software intent from hardware proof. The platform software sends an unlock command. The controller and sensors report door state and occupancy. SM-DOOR advances on the hardware report. A sent command and a device acknowledgement advance nothing. Acknowledgement proves transport receipt. Sensor reports prove physical state. Rule BR-19 in the [business rules catalog](../../02-business-analysis/business-rules-catalog.md) states this split as a Proposed rule. Processes PROC-03 to PROC-11 in the [business process catalog](../../02-business-analysis/business-process-catalog.md) cite the split at each door step.

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | Compartment door record, one per compartment behind a bound controller |
| Owning module | MOD-02 [Facilities](../../05-projects/locksys/modules/facilities.md), support from MOD-11 [Maintenance](../../05-projects/locksys/modules/maintenance.md) and MOD-04 [Access Credentials](../../05-projects/locksys/modules/access-credentials.md) |
| SM-DOOR owns | Door state, lock command correlation state, occupancy reading, tamper flag, fault reason code |
| SM-DOOR does not own | Compartment assignment (SM-ASSIGN), credential validity (SM-CRED), custody start or end (SM-PARCEL, SM-EVIDENCE, SM-KEY, SM-ITASSET), rental term (SM-RENTAL), device binding (SM-DEVICE) |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| Unknown | The platform holds no current hardware report for the door | Last known state flagged stale | State Unknown per device profile |
| ClosedEmpty | Door closed, occupancy sensor reports empty | Reconciled closed, empty | Door shut, compartment empty per sensor |
| ClosedOccupied | Door closed, occupancy sensor reports occupied | Reconciled closed, occupied | Door shut, item present per sensor |
| CommandPending | Software authorization issued one unlock or relock command with correlation ID and expiry | Intent recorded, business step pending | Previous physical state persists until a sensor report arrives |
| OpenEmpty | Door open, occupancy sensor reports empty | Reconciled open, empty | Door open, compartment empty per sensor |
| OpenOccupied | Door open, occupancy sensor reports occupied | Reconciled open, occupied | Door open, item still present per sensor, common during a removal or placement leg |
| DoorFault | Jam, ajar, timeout, wrong-compartment report, or occupancy contradiction blocks the step | Step held, second command to the door blocked | Fault state per sensor and actuator reports, reason code recorded |
| Disabled | Maintenance state or a non-accepted device blocks commands | Excluded from assignment and commands | Door state per last report, actuator inhibited by platform policy |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| Unknown -> ClosedEmpty or ClosedOccupied | Hardware state report after restore, provisioning, or inspection | Report names this compartment ID and a fresh reading time | Controller reports; platform reconciles | Audit event records report values and source |
| ClosedEmpty -> CommandPending | Unlock command issued for an active assignment | SM-ASSIGN shows an active binding, SM-CRED shows a valid credential, SM-DEVICE shows AcceptedInService, no open command for the correlation ID (BR-01, BR-13, BR-20) | Platform issues the command | Audit event records intent, correlation ID, expiry time, assigned compartment ID |
| ClosedOccupied -> CommandPending | Unlock command issued for an active assignment | Same guards as the row above | Platform issues the command | Audit event records intent, correlation ID, expiry time, assigned compartment ID |
| CommandPending -> CommandPending | Device acknowledgement arrives | Acknowledgement matches the correlation ID | Controller acknowledges; platform records receipt | Audit event records acknowledgement. State stays CommandPending. Acknowledgement completes no business step |
| CommandPending -> OpenEmpty or OpenOccupied | Hardware door-open report arrives | Reported compartment ID equals the assigned compartment ID | Controller and door sensor report | Audit event records hardware confirmation. The calling process moves its step to confirmation handling |
| OpenEmpty -> ClosedOccupied | Door close report plus occupied reading after placement | Compartment ID matches the assignment and occupancy changed in the deposit direction | Depositor closes the door; sensors report | Audit event records closure and occupancy. The calling custody process may start custody at this point |
| OpenOccupied -> ClosedEmpty | Door close report plus empty reading after removal | Compartment ID matches the assignment and occupancy changed in the pickup direction | Holder removes the item and closes the door; sensors report | Audit event records closure and occupancy. The calling custody process may close custody at this point |
| OpenEmpty -> ClosedEmpty | Door close report with no placement, for an aborted access | Compartment ID matches the assignment | Holder closes the door; sensors report | Audit event records closure. The calling process records a denied or aborted access per its rules |
| OpenOccupied -> ClosedOccupied | Door close report with no removal, for an aborted access | Compartment ID matches the assignment | Holder closes the door; sensors report | Audit event records closure. Custody stays with the recorded holder |
| ClosedEmpty, ClosedOccupied, OpenEmpty, OpenOccupied -> Disabled | Compartment enters maintenance state under SM-MAINT or the device leaves AcceptedInService under SM-DEVICE | A live assignment, where one exists, holds a recorded disposition or override path | ACT-03 Site Manager or ACT-08 Maintenance Technician records the change | Audit event records the exclusion. Assignment draws no compartment in Disabled state (BR-01) |
| Disabled -> ClosedEmpty or ClosedOccupied | Return to service after repair verification | ACT-03 verification recorded under SM-MAINT and a hardware test report matches the compartment | ACT-08 reports test readings; ACT-03 verifies | Audit event records verification and fresh door and occupancy readings |
| DoorFault -> ClosedEmpty or ClosedOccupied | Fault clears after repair or inspection | Repair test passes under SM-MAINT, or an inspection record plus a fresh hardware report resolves the fault | ACT-08 clears the fault; ACT-03 verifies where custody is affected | Audit event records fault clearance with both reading sets |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| Timeout with no hardware report (EX-07 pattern) | CommandPending | DoorFault, reason TimeoutNoConfirmation | Platform blocks a second command to the door, alerts ACT-03, opens a maintenance task under SM-MAINT. The business step stays pending | Platform detects; ACT-03 receives the alert |
| Jam: actuator reports no open state (EX-03) | CommandPending | DoorFault, reason Jam | Same block and task as the timeout row. ACT-08 clears the jam and confirms state before a fresh command issues with a new correlation ID | ACT-08 Maintenance Technician |
| Door not closed after placement or removal (EX-03) | OpenEmpty or OpenOccupied | DoorFault, reason Ajar | Platform holds the business step pending and blocks a second command. Custody completes on confirmed closure after ACT-08 clearance, never on the close attempt | ACT-08; ACT-03 verifies where custody is affected |
| Wrong compartment opened (EX-02) | CommandPending | DoorFault, reason WrongCompartment | Platform compares reported and assigned compartment IDs, blocks the completion record, keeps item state unchanged, alerts ACT-03 with both IDs | Platform compares; ACT-03 acts |
| Occupancy mismatch (EX-04) | OpenEmpty, OpenOccupied, ClosedEmpty, ClosedOccupied | DoorFault, reason OccupancyMismatch, then Unknown where readings stay contradictory | Platform freezes affected custody and rental records, alerts ACT-03 (and ACT-07 for evidence), requires a physical inspection record plus a fresh hardware report before release | ACT-03 records inspection; ACT-07 for evidence compartments |
| Command expiry before actuation (EX-05) | CommandPending | Prior ClosedEmpty or ClosedOccupied state | Controller and platform reject the expired command. The platform returns the door record to the prior reconciled state and records the rejection. A human authorizer issues a fresh command where the step stays valid | Platform and controller reject |
| Duplicate command (EX-05) | CommandPending | CommandPending, unchanged | Platform and controller reject the second use of one correlation ID. One actuation stands for one correlation ID (BR-20). The sender reconciles on the single acknowledgement and hardware report | Platform and controller reject |
| Device offline (EX-01) | Any reconciled state | Unknown after the offline threshold passes | Platform refuses new door commands to the offline controller, holds assignments in pending state under SM-ASSIGN, alerts ACT-03. Writers claim no offline door authority under the fail-closed Proposed default | Platform holds; ACT-03 receives the alert |
| Power or network loss mid-cycle (EX-07) | CommandPending or OpenEmpty or OpenOccupied | Unknown | On restore the controller reports door state, occupancy, and last command outcome. The platform reconciles each in-flight step from the restore report plus an inspection record. The platform replays no door command on its own motion | ACT-10 Hardware Integrator and ACT-03 reconcile |
| Tamper report | Any state | DoorFault, reason Tamper, plus a custody-grade alert where the compartment holds evidence | Platform alerts ACT-03 and ACT-11, and ACT-07 for evidence. Custody processes record the event in their own chains | Sensors report; ACT-11 receives the alert |

## 6. Terminal states

| State | Terminal for | Exit rule |
|---|---|---|
| Decommissioned | One door record under a retired or mis-bound device binding | No exit. A replacement controller creates a new door record under SM-DEVICE. Historical readings stay in the retained record |

SM-DOOR holds no business terminal state in normal operation. Custody and rental completion live in the custody machines. A door in ClosedEmpty state returns to assignment use under a new assignment record.

## 7. Open values

- Command confirmation timeout window: Unknown. Owner: A10-iot-hardware-architect with the device profile record per model.
- Door state reporting capability per model and firmware version: Unknown (BR-19 note). Owner: A10-iot-hardware-architect.
- Occupancy sensor presence and accuracy per model: Unknown. Owner: A10-iot-hardware-architect.
- Jam and ajar detection capability per model: Unknown. Owner: A10-iot-hardware-architect.
- Offline store-and-forward behaviour per model: Unknown. Writers state the fail-closed Proposed default and claim no queued confirmation.
- Device clock skew tolerance for command expiry checks: Unknown. Owner: A10-iot-hardware-architect with A12-security-architect.

## 8. Traceability

PROCESSES: PROC-03, PROC-04, PROC-05, PROC-06, PROC-07, PROC-08, PROC-10, PROC-11. RULES: BR-01, BR-19, BR-20. JOURNEYS: UJ-02, UJ-03, UJ-04, UJ-05 in the [user journeys catalog](../../02-business-analysis/user-journeys.md). CROSS-LINKS: [SM-ASSIGN](assignment-reservation.md), [SM-DEVICE](device-lifecycle.md), [SM-MAINT](maintenance-workorder.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.


## 9. Name alignment with the physical-digital state model

The [physical-digital state model](../locker-physical-digital-state-model.md) owns two tracks. SM-DOOR owns one combined record per compartment. Writers map names across the two views as follows. PHY-LOCKED with an EMPTY-SENSED occupancy signal reads as ClosedEmpty in SM-DOOR. PHY-LOCKED with OCCUPIED-SENSED reads as ClosedOccupied. DIG-COMMAND-SENT and DIG-ACKNOWLEDGED read as CommandPending in SM-DOOR, with PHY-UNLOCKED-PENDING-OPEN as the physical half. PHY-OPEN with EMPTY-SENSED reads as OpenEmpty and with OCCUPIED-SENSED reads as OpenOccupied. PHY-CLOSED-UNLATCHED and PHY-FAULT read as DoorFault, with the reason code carrying the distinction. PHY-UNKNOWN reads as Unknown. DIG-MAINTENANCE reads as Disabled under an SM-MAINT work order. DIG-RESERVED, DIG-ASSIGNED, DIG-AUTHORIZED, DIG-EXCHANGE-PENDING, DIG-STEP-COMPLETE, and DIG-BLOCKED live in the assignment and calling custody machines, not in SM-DOOR. Writers cite the track state and the SM-DOOR state together in audit records where both apply.
