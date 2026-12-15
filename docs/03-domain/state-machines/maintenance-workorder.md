---
id: SM-MAINT
title: LockSys Maintenance Work Order State Machine (SM-MAINT)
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

# LockSys Maintenance Work Order State Machine (SM-MAINT)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-MAINT tracks one maintenance task from fault raise through repair, hardware test, verification, and return to service. Return to service requires verification. Repair completion alone returns no compartment to assignment (PROC-10 rule). The platform excludes compartments in maintenance state from assignment (BR-01, FR-013 class). PROC-10 and the incident path in PROC-11 in the [business process catalog](../../02-business-analysis/business-process-catalog.md) drive this machine. Emergency opening during maintenance follows PROC-11 authority and BR-23. SM-MAINT records a reference to the emergency event and holds no emergency authorisation.

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | Maintenance work order record |
| Owning module | MOD-11 [Maintenance](../../05-projects/locksys/modules/maintenance.md), support from MOD-02 and MOD-06 [IT Assets](../../05-projects/locksys/modules/it-assets.md) |
| SM-MAINT owns | Priority, assignee, schedule window, parts reservation reference, linked fault or schedule reference, repair record, test readings reference, verification and closure records |
| SM-MAINT does not own | Compartment or device return decision alone (ACT-03 verification), door test confirmation (SM-DOOR reports), device binding (SM-DEVICE), emergency opening authorisation (PROC-11, BR-23), assignment override (SM-ASSIGN) |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| Raised | Work order created from a threshold alert, door or occupancy fault, damage report, preventive schedule, or manual request | Creator, priority, and linked fault or schedule recorded (FR-061 class) | Fault state per source report |
| Triaged | ACT-03 triage decision recorded: continue, hold, release, or escalate | Triage actor and decision recorded | No site action yet |
| AssignedScheduled | Technician assigned with a schedule window, parts reserved where the task needs parts | Assignment notice sent to ACT-08 (FR-062, FR-064 class) | Compartment or device state per prior record |
| InProgress | Technician accepted the task, maintenance state entered, repair under way | Compartment excluded from assignment at task start | Technician on site, test commands authorized per task |
| Blocked | Parts shortage, persistent jam, or escalation holds the repair | Blocker and shortage recorded against inventory | Repair paused, compartment stays out of assignment |
| OnHoldOffline | Device offline during repair, on-site findings recorded, telemetry confirmation pending | Work order held open with on-site record attached | Physical findings recorded on site, telemetry absent |
| RepairRecordedAwaitingVerification | Work performed, parts consumed, and test results recorded, verification pending | Maintenance history entry drafted (FR-065 class) | Post-repair door state, sensor readings, and device health reports attached or pending |
| VerificationFailed | Hardware test readings or ACT-03 verification failed | Failed readings recorded, task returned to ACT-08 | Compartment stays in maintenance state |
| ReturnedToService | ACT-03 verification passed, compartment or device released to service | Return event recorded with verifier and date | Door and sensor reports match service expectations |
| Closed | Work order closed with history complete | Closure record links work order, maintenance history, and affected assignment notices | Site state per return record |
| Cancelled | Work order cancelled in triage or raised in error | Cancellation reason recorded | No repair started, or started work recorded before cancellation |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| Raised -> Triaged | ACT-03 triages the fault | Fault record names site, bank, and compartment or device | ACT-03 Site Manager | Audit event records triage decision |
| Triaged -> AssignedScheduled | Technician and schedule window assigned | Parts need assessed, reservation placed where the task needs parts | ACT-03 assigns; platform notifies ACT-08 | Audit event records assignment, window, and parts reservation |
| AssignedScheduled -> InProgress | Technician accepts and starts work | Technician identity and task scope match the assignment | ACT-08 Maintenance Technician | Audit event records maintenance state entry. Platform marks the compartment out of assignment at task start. Live assignments on the compartment follow SM-ASSIGN override or hold handling with holder notices |
| InProgress -> Blocked | Parts unavailable, jam persists after repair attempt, or defect exceeds site scope | Shortage or escalation reason recorded | ACT-08 records the block; ACT-03 receives escalation | Audit event records the block. Jam persistence escalates to ACT-10 Hardware Integrator. The compartment stays out of assignment |
| Blocked -> InProgress | Parts arrive, escalation resolves, or ACT-03 reassigns scope | Blocker clearance recorded | ACT-03 or ACT-08 records clearance | Audit event records reserve release of parts and resumed window |
| InProgress -> RepairRecordedAwaitingVerification | Repair recorded with parts consumed and test commands run | Test commands issue under SM-DOOR with correlation IDs. Hardware reports return door state, sensor readings, and device health | ACT-08 performs repair and records test results | Audit event records work performed and hardware test readings. Command issue and acknowledgement alone pass no test |
| RepairRecordedAwaitingVerification -> VerificationFailed | Test readings mismatch service expectations, or ACT-03 verification fails | Failed readings retained in the record | ACT-08 or ACT-03 records the failure | Audit event records failed readings. The compartment stays in maintenance state and the task returns to ACT-08 |
| VerificationFailed -> InProgress | Technician resumes repair under a revised plan | Revised scope or parts plan recorded | ACT-08 | Audit event records the resumed task |
| RepairRecordedAwaitingVerification -> ReturnedToService | ACT-03 verification passes against hardware readings | Door state, sensor readings, and telemetry match, or ACT-03 accepts an on-site verification record where telemetry fails | ACT-03 verifies; ACT-08 supplies readings | Audit event records verification. Platform returns the compartment to assignment-ready state under SM-DOOR Disabled exit handling |
| ReturnedToService -> Closed | Closure recorded | Maintenance history entry complete, affected holder notices sent where service interruption applied | ACT-03 closes the work order | Audit event records closure with actor and date |
| Raised or Triaged -> Cancelled | Duplicate, error, or superseded fault record | Cancellation reason recorded, linked fault disposition noted | ACT-03 | Audit event records cancellation. A live fault needing work raises a new work order |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| Door jam persists after repair (EX-03) | InProgress | Blocked | ACT-08 escalates to ACT-10, keeps the compartment out of assignment, records blocked state in the work order | ACT-08 escalates; ACT-10 supports |
| Device offline during repair (EX-01) | InProgress, RepairRecordedAwaitingVerification | OnHoldOffline | ACT-08 records on-site findings. The work order holds open until telemetry confirms restored state or ACT-03 accepts the on-site verification record. The record marks the evidence source | ACT-08 records; ACT-03 accepts or holds |
| Parts unavailable | AssignedScheduled, InProgress | Blocked | Platform holds the work order, alerts ACT-03, records the shortage against inventory (FR-064 class). Parts return restores inventory counts with a recorded return | ACT-03 receives alerts; ACT-08 records returns |
| Repair test failure | RepairRecordedAwaitingVerification | VerificationFailed | Platform keeps the compartment in maintenance state and returns the task to ACT-08 with the failed test readings | ACT-08 |
| Timeout with no hardware report on a test command | InProgress | Blocked or VerificationFailed per test outcome | SM-DOOR DoorFault handling applies. A fresh test command issues with a new correlation ID after clearance, or ACT-03 records an inspection outcome | ACT-08 and ACT-03 |
| Occupancy mismatch found during repair (EX-04) | InProgress | Blocked | Platform keeps custody and rental records frozen, alerts ACT-03 (ACT-07 for evidence), requires the owning machine inspection record before any release step | ACT-03; ACT-07 for evidence |
| Schedule window missed (timeout) | AssignedScheduled | Triaged with escalation flag, value Unknown per Section 7 | ACT-03 reassigns or reschedules. Priority and holder impact notices record where a live assignment waits on the repair | ACT-03 |
| Duplicate work order for one fault (EX-05) | Raised | Raised unchanged for the surviving record, Cancelled for the duplicate | Platform links duplicates by fault identity and correlation ID. ACT-03 cancels the duplicate with reason | ACT-03 |
| Emergency opening during maintenance (EX-09) | InProgress | InProgress unchanged, emergency reference attached | PROC-11 governs the opening under BR-23 two-person authorisation. The work order records the emergency event reference and post-opening inspection outcome | Named authorizers under PROC-11; ACT-08 records the reference |
| Damage found beyond repair scope (EX-10) | InProgress | Blocked | ACT-03 records damage disposition, withdraws the compartment from assignment pending a major repair or replacement decision. Writers state no damage tariff in this machine | ACT-03 Site Manager |

## 6. Terminal states

| State | Terminal for | Retention rule |
|---|---|---|
| Closed | One work order | Work order, parts, test readings, and maintenance history persist under the maintenance retention schedule. Period values Unknown per BR-21 |
| Cancelled | One work order raised in error or superseded | Record persists as an audit item under the same schedule |

Closed ends the task record. Return to service is a separate verified state before closure. Writers count no compartment as service-ready at repair completion.

## 7. Open values

- Preventive schedule triggers by calendar or usage counters per asset class: Unknown (FR-063, FR-066 class). Owner: A10-iot-hardware-architect with ACT-06 IT Admin for IT asset schedules (FR-035 class).
- Threshold-origin automatic work order creation enable rule: Unknown, tenant policy owns the rule. Owner: Product Owner.
- Missed schedule window escalation threshold: Unknown. Owner: ACT-03 Site Manager role with Product Owner.
- ACT-08 on-site surface (office web on tablet, field application, or kiosk mode): Unknown. Owner: Business Analyst with Domain Expert.
- Parts stocking thresholds per site: Unknown. Owner: ACT-03 Site Manager role.
- Recurring fault withdrawal threshold for a compartment: Unknown. Owner: ACT-03 Site Manager role with A10-iot-hardware-architect.
- Retention period for maintenance history: Unknown (BR-21). Owner: Privacy and Compliance Specialist (A13).

## 8. Traceability

PROCESSES: PROC-10, PROC-11, and the fault legs of PROC-04 to PROC-08. RULES: BR-01, BR-12, BR-19, BR-21, BR-23. JOURNEYS: UJ-02, UJ-03, UJ-04 failure exits in the [user journeys catalog](../../02-business-analysis/user-journeys.md). REQUIREMENT ANCHORS: FR-061 to FR-066 class. CROSS-LINKS: [SM-DOOR](compartment-door.md), [SM-DEVICE](device-lifecycle.md), [SM-ASSIGN](assignment-reservation.md), [SM-EVIDENCE](evidence-custody.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
