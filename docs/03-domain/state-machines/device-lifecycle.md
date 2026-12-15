---
id: SM-DEVICE
title: LockSys Device Lifecycle State Machine (SM-DEVICE)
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

# LockSys Device Lifecycle State Machine (SM-DEVICE)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-DEVICE tracks one controller, reader, or locker bank device binding from registration through provisioning test, acceptance, service, offline degradation, reprovisioning, and decommissioning. The platform enables custody and rental assignment behind compartment doors of an accepted device. The platform marks a device provisioned on hardware confirmation match, never on test command issue (PROC-03 rule). PROC-03 in the [business process catalog](../../02-business-analysis/business-process-catalog.md) drives this machine. The A10 reviewer owns device profile facts per model. Writers hold manufacturer, model, firmware, protocol, sensor set, and store-and-forward behaviour as Unknown per model until a device profile record states each capability.

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | Device registration and binding record, one per controller, reader, or bank device instance |
| Owning module | MOD-02 [Facilities](../../05-projects/locksys/modules/facilities.md), support from MOD-11 [Maintenance](../../05-projects/locksys/modules/maintenance.md) |
| SM-DEVICE owns | Device identity binding to one tenant, one facility, and one bank at a time, firmware and protocol version references, provisioning test outcome, acceptance flag, health and offline state |
| SM-DEVICE does not own | Facility hierarchy records (MOD-02 facility records under PROC-02), compartment assignment (SM-ASSIGN), door state reconciliation (SM-DOOR), work order execution (SM-MAINT), credential mechanism design per model (Unknown, A10 profile record) |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| RegisteredUnprovisioned | Device identity bound, device credentials pending or issued, no test passed | Binding audit event recorded | Device installed or staged, unproven |
| ProvisioningPendingConfirmation | Provisioning test commands issued, hardware reports awaited | Test intent recorded with correlation IDs | Test door cycle, door state report, occupancy report, and telemetry publish pending |
| ProvisioningFailed | Test cycle failed on mismatch, timeout, or offline state | Both expected and reported values recorded | Hardware state per failed report or absent report |
| ProvisionedAwaitingAcceptance | Test cycle passed on confirmation match | Provisioning event complete with firmware version | Device proven on one test compartment cycle |
| AcceptedInService | ACT-03 accepted the device, assignment enabled behind the controller | Acceptance event recorded | Telemetry ingestion and threshold monitoring running (FR-009, FR-010 class) |
| DegradedOffline | Heartbeat, telemetry, or command path lost past the recorded threshold | New door commands refused, assignments behind the device held under SM-ASSIGN | Door and occupancy state per last report, then SM-DOOR Unknown handling |
| MaintenanceHold | Device under a work order holds commands and assignment enablement | Hold reference to SM-MAINT record | Technician repair and test activity on site |
| RestoredAwaitingReconciliation | Connectivity or power restored, restore reports pending reconciliation | In-flight steps listed, each held pending | Controller reports door state, occupancy, and last command outcome per EX-07 |
| ReprovisioningPending | Firmware change or replacement controller binding repeats the test cycle | New version references recorded | Test cycle pending on the changed device |
| Decommissioned | Device removed from tenant and facility binding | Removal recorded, telemetry history preserved under retention | Device removed by ACT-10, or on-site removal verification recorded where the device stays unreachable |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| RegisteredUnprovisioned -> ProvisioningPendingConfirmation | ACT-10 starts the provisioning test | Bank and compartments recorded under PROC-02, device profile references known for the model or recorded Unknown, device credentials issued | ACT-10 Hardware Integrator registers identity (controller ID, bank ID, firmware version, protocol version) through the platform API or CLI | Audit event records binding and test intent. One controller binds to one bank at a time |
| ProvisioningPendingConfirmation -> ProvisionedAwaitingAcceptance | Test cycle reports match: door state, occupancy, telemetry publish | Reported compartment, door state, and occupancy values match the test command intent | Controller and sensors report; platform reconciles | Audit event records hardware confirmation and firmware version. Command issue and acknowledgement alone pass no test |
| ProvisioningPendingConfirmation -> ProvisioningFailed | Firmware or protocol mismatch, timeout, or offline device at test time | Expected and reported versions or missing reports recorded | Platform records the failure; ACT-03 receives offline alerts under EX-01 | Audit event records both versions on mismatch. The platform holds the device pending and blocks assignment behind the controller |
| ProvisioningFailed -> RegisteredUnprovisioned | ACT-10 corrects binding, firmware, or profile fault | Correction recorded with actor and reason | ACT-10 | Audit event records the correction. A fresh test cycle follows |
| ProvisionedAwaitingAcceptance -> AcceptedInService | ACT-03 accepts the device into service | Confirmation match recorded, telemetry ingestion running | ACT-03 Site Manager accepts on the office web surface | Audit event records acceptance. The platform enables assignment to compartments behind the accepted controller |
| AcceptedInService -> DegradedOffline | Heartbeat, telemetry, or command path loss passes the threshold | Threshold value Unknown per Section 7, tenant policy owns withdrawal timing | Telemetry monitor detects; platform alerts ACT-03 and ACT-08 | Audit event records offline start and last contact time. The platform refuses new door commands to the controller and holds assignments under SM-ASSIGN |
| DegradedOffline -> RestoredAwaitingReconciliation | Connectivity or power restored, controller reconnects | Restore report pending per compartment behind the controller | ACT-10 restores service; controller reports | Audit event records reconnect. In-flight steps move through SM-DOOR Unknown reconciliation |
| RestoredAwaitingReconciliation -> AcceptedInService | Restore reports reconcile every in-flight step, or ACT-03 records inspection outcomes for steps with contradictory reports | Door state, occupancy, and last command outcome accounted per step (EX-07) | ACT-10 and ACT-03 reconcile; platform records per-step outcomes | Audit event records reconciliation outcome per step: completed, reopened, or compensated. No step completes from pre-loss intent |
| AcceptedInService -> MaintenanceHold | Work order places the device in maintenance | SM-MAINT work order names the device | ACT-08 records maintenance entry under ACT-03 assignment | Audit event records the hold. Assignment enablement behind the device suspends per SM-MAINT handling |
| MaintenanceHold -> RestoredAwaitingReconciliation | Repair completes, test readings recorded | SM-MAINT verification passed or ACT-03 accepted on-site verification | ACT-08 and ACT-03 | Audit event records return path. Reconciliation follows the restore row above |
| AcceptedInService -> ReprovisioningPending | Firmware change applied, or replacement controller takes over the bank binding | New controller ID registered, or new firmware version recorded | ACT-10 | Audit event records the change. The platform repeats the provisioning test cycle before acceptance resumes |
| ReprovisioningPending -> ProvisionedAwaitingAcceptance | Repeated test cycle reports match | Same confirmation guards as the first provisioning cycle | Controller and sensors report | Audit event records the reprovision confirmation |
| ProvisionedAwaitingAcceptance, ProvisioningFailed, AcceptedInService, DegradedOffline -> Decommissioned | Device retired, mis-bound and removed, or site or tenant closure under PROC-13 | Live records behind the device hold recorded dispositions or transfer plans | ACT-10 deregisters; ACT-01 or ACT-03 records the decision per scope | Audit event records deregistration and removal. The platform preserves telemetry history under retention. Telemetry cessation confirms, or an on-site removal record flags history truncated at last contact |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| Device offline at provisioning (EX-01) | ProvisioningPendingConfirmation | ProvisioningFailed | Platform holds the device provisioning-pending, alerts ACT-03, blocks assignment behind the controller. ACT-10 repeats the test after restore | ACT-10; ACT-03 receives alerts |
| Firmware or protocol mismatch | ProvisioningPendingConfirmation, ReprovisioningPending | ProvisioningFailed | Platform records both versions in the audit event and holds acceptance. ACT-10 corrects the firmware or profile record and repeats the cycle | ACT-10 Hardware Integrator |
| Duplicate registration (EX-05) | RegisteredUnprovisioned | RegisteredUnprovisioned unchanged, second binding rejected | Platform rejects a second binding for one controller ID and records the rejection | Platform rejects |
| Power loss during test or service (EX-07) | ProvisioningPendingConfirmation, AcceptedInService | ProvisioningFailed, or RestoredAwaitingReconciliation on restore | On restore the controller reports door state, occupancy, and last command outcome. The platform reconciles each in-flight step and routes unconfirmed steps to PROC-11 handling. The platform replays no door command on its own motion | ACT-10 and ACT-03 |
| Prolonged offline in service (EX-01) | DegradedOffline | DegradedOffline held, compartments withdrawn from new assignment after the tenant threshold | ACT-10 attends site under SM-MAINT. Withdrawal threshold value Unknown, tenant policy owns the value (PROC-11 rule) | ACT-10 attends; ACT-03 withdraws |
| Duplicate or stale command storm (EX-05) | AcceptedInService | AcceptedInService unchanged | Platform rate-limits commands per compartment, rejects expired commands under SM-DOOR correlation rules, alerts ACT-10 | Platform limits; ACT-10 receives alerts |
| Command timeout with no controller report | ProvisioningPendingConfirmation, AcceptedInService | ProvisioningFailed, or DegradedOffline where telemetry also fails | Timeout values stay Unknown per Section 7. Door steps route through SM-DOOR DoorFault handling | Platform detects; ACT-03 receives alerts |
| Clock skew on device reports | Any active state | Unchanged state, reports flagged | Platform flags reports with skew beyond tolerance as stale for expiry checks. Tolerance value Unknown per Section 7 | Platform flags; A10 owns the tolerance record |
| Mis-bound controller discovered | AcceptedInService | Decommissioned, reason MisboundRemoved | ACT-10 deregisters the mis-bound controller, records removal, rebinds the correct controller, and repeats the provisioning cycle. Telemetry history stays under the removed record | ACT-10 |

## 6. Terminal states

| State | Terminal for | Retention rule |
|---|---|---|
| Decommissioned | One device binding record | Device, firmware, test, acceptance, and telemetry history persist under the device retention schedule. Period values Unknown per BR-21. A replacement controller takes a new binding record |

## 7. Open values

- Device profile per model: manufacturer, model, controller revision, firmware version, protocol version, supported credential methods, sensors, and actuator behaviour: Unknown per model. Owner: A10-iot-hardware-architect through the hardware compatibility record.
- Heartbeat and offline thresholds per device class: Unknown. Owner: A10-iot-hardware-architect with tenant policy for assignment withdrawal timing.
- Provisioning test timeout window: Unknown. Owner: A10-iot-hardware-architect.
- Store-and-forward behaviour per model: Unknown. Writers claim no offline door authority and no queued confirmation under the fail-closed Proposed default.
- Device credential mechanism per profile: Unknown. Owner: A10-iot-hardware-architect with A12-security-architect.
- Device clock skew tolerance: Unknown. Owner: A10-iot-hardware-architect with A12-security-architect.
- Retention period for device and telemetry history: Unknown (BR-21). Owner: Privacy and Compliance Specialist (A13).

## 8. Traceability

PROCESSES: PROC-02, PROC-03, PROC-11, PROC-13 (device removal legs). RULES: BR-01, BR-18, BR-19, BR-20, BR-21, BR-25. JOURNEYS: UJ-01 in the [user journeys catalog](../../02-business-analysis/user-journeys.md). REQUIREMENT ANCHORS: FR-009, FR-010 class. CROSS-LINKS: [SM-DOOR](compartment-door.md), [SM-MAINT](maintenance-workorder.md), [SM-ASSIGN](assignment-reservation.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
