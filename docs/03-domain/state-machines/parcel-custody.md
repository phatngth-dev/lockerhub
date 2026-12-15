---
id: SM-PARCEL
title: LockSys Parcel Custody State Machine (SM-PARCEL)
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

# LockSys Parcel Custody State Machine (SM-PARCEL)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-PARCEL tracks one parcel from sender pre-registration to recipient pickup or return to sender. Parcel custody starts at confirmed deposit and ends at confirmed pickup or confirmed return to sender (BR-07). A door command, a device acknowledgement, a recipient notice request, and a credential presentation each start no parcel custody and end none. Hardware confirmation starts and ends custody. PROC-04, PROC-05, and the parcel return leg of PROC-08 in the [business process catalog](../../02-business-analysis/business-process-catalog.md) drive this machine. UJ-02 in the [user journeys catalog](../../02-business-analysis/user-journeys.md) walks the courier and recipient legs.

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | Parcel record |
| Owning module | MOD-05 [Parcels](../../05-projects/locksys/modules/parcels.md), support from MOD-03, MOD-04, and MOD-12 [Notifications](../../05-projects/locksys/modules/notifications.md) |
| SM-PARCEL owns | Parcel identity from pre-registration, recipient identity reference, hold clock reference, pickup outcome, return-to-sender outcome |
| SM-PARCEL does not own | Compartment choice (SM-ASSIGN), door confirmation (SM-DOOR), credential issue and discharge (SM-CRED), rental term or metering (SM-RENTAL), evidence chain rules (SM-EVIDENCE) |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| Preregistered | Sender pre-registration recorded, assignment code generated (FR-025 class) | Parcel record and code exist, no compartment booked | Parcel sits with the sender or courier, outside locker custody |
| DepositPending | SM-ASSIGN bound a compartment, deposit leg not yet confirmed | Assignment reference held | Door closed, compartment empty or holding prior state per SM-DOOR |
| DepositAwaitingConfirmation | Door command issued for the deposit leg | Intent recorded under SM-DOOR CommandPending | Placement and closure unconfirmed |
| StoredAwaitingPickup | Confirmed deposit recorded, hold clock running, recipient notified | Custody started at confirmed deposit (BR-07) | Parcel in the closed assigned compartment |
| PickupAwaitingConfirmation | Recipient credential validated, door command issued for retrieval | Intent recorded, credential use not yet discharged | Removal and closure unconfirmed |
| OverdueHold | Hold threshold passed, parcel still stored, escalation notices in sequence | Hold clock past a configured threshold, timing value Contradictory per Section 7 | Parcel in the closed assigned compartment |
| ReturnPending | Staff initiated return to sender, courier collection leg pending | Return notice sent to ACT-05 Courier | Parcel in the closed assigned compartment until collection confirms |
| CollectionAwaitingConfirmation | Return collection door command issued | Intent recorded under SM-DOOR CommandPending | Collection removal and closure unconfirmed |
| ExceptionFrozen | Wrong compartment, jam, occupancy mismatch, damage, or dispute froze the parcel record | Completion blocked pending inspection or disposition | Door and occupancy state per SM-DOOR fault handling |
| CancelledBeforeDeposit | Sender or courier cancelled before a confirmed deposit | Cancellation recorded, no custody ever started | Parcel outside locker custody |
| PickedUp | Confirmed pickup recorded | Custody ended, survey prompt triggered (FR-027 class) | Compartment closed and empty per sensor reports |
| ReturnedToSender | Confirmed courier collection recorded for return to sender | Custody ended by return, audit trail closed for the parcel leg | Compartment closed and empty per sensor reports, or inspection record carries the outcome |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| Preregistered -> DepositPending | Courier presents the assignment code and SM-ASSIGN binds a compartment | Code valid, compartment passes BR-01 and BR-02 checks, controller AcceptedInService | ACT-05 Courier presents; platform assigns | Audit event records the assignment. No custody starts at presentation |
| DepositPending -> DepositAwaitingConfirmation | Deposit door command issued | SM-CRED validates the presenter, SM-ASSIGN binding active | Platform issues the command under SM-DOOR | Audit event records intent with correlation ID. Acknowledgement changes nothing |
| DepositAwaitingConfirmation -> StoredAwaitingPickup | Hardware reports door open for the assigned compartment, then door closed with occupied reading after placement | Both reports name the assigned compartment and occupancy changes in the deposit direction | ACT-05 places the parcel and closes the door; sensors report | Audit event records confirmed deposit with compartment and door state (BR-07). Hold clock starts. Recipient notice sends after confirmation. The platform sends no notice for an unconfirmed deposit |
| StoredAwaitingPickup -> PickupAwaitingConfirmation | Recipient presents a valid credential for the assigned compartment | SM-CRED validates credential, assignment, tenant, and expiry (FR-018, FR-019, FR-027 class) | ACT-04 End User presents at the kiosk or recipient surface | Audit event records credential presentation and validation. Credential discharge waits for confirmed retrieval |
| PickupAwaitingConfirmation -> PickedUp | Hardware reports door open, then door closed with empty reading after removal | Reports name the assigned compartment and occupancy changes in the pickup direction | ACT-04 removes the parcel and closes the door; sensors report | Audit event records retrieval. SM-CRED discharges the credential use at this point. Survey prompt triggers. Compartment release follows under SM-ASSIGN |
| StoredAwaitingPickup -> OverdueHold | Hold threshold passes with no confirmed pickup | Threshold notices follow the tenant schedule. Timing value stays Contradictory per Section 7 | Platform advances the record; ACT-03 receives escalation notices | Audit event records each threshold and escalation notice. Custody stays open |
| OverdueHold -> ReturnPending | ACT-03 initiates return to sender at the governing return point | Return point follows the Section 7 timing decision, value Contradictory at this draft stage | ACT-03 Site Manager initiates; platform notifies ACT-05 | Audit event records return initiation (FR-028, FR-029 class) |
| ReturnPending -> CollectionAwaitingConfirmation | Collection door command issued for ACT-05 | Return credential and assignment valid under SM-CRED | Platform issues the command under SM-DOOR | Audit event records intent. Courier presentation alone ends no custody |
| CollectionAwaitingConfirmation -> ReturnedToSender | Hardware reports door open, removal, and door closed with empty reading | Reports name the assigned compartment | ACT-05 collects the parcel and closes the door; sensors report | Audit event records return completion. Custody ends at collection confirmation |
| StoredAwaitingPickup -> ExceptionFrozen | EX-02, EX-03, EX-04, EX-10, or a damage claim strikes the parcel or compartment | Fault record names site, bank, and compartment | Platform freezes; ACT-03 receives alerts | Audit event records the freeze and preserves deposit and pickup evidence for disposition |
| ExceptionFrozen -> StoredAwaitingPickup or OverdueHold | Inspection outcome recorded and fresh hardware reports match | ACT-03 inspection record resolves the fault; SM-DOOR clears DoorFault | ACT-03 records inspection; ACT-08 clears door faults | Audit event records the inspection outcome and restored state. The prior state flag returns per hold clock position |
| DepositPending -> CancelledBeforeDeposit | Sender or courier cancels before a confirmed deposit | No confirmed deposit stands under the binding | ACT-05 or ACT-03 records cancellation | Audit event records cancellation. SM-ASSIGN releases the binding |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| Timeout with no hardware report | DepositAwaitingConfirmation, PickupAwaitingConfirmation, CollectionAwaitingConfirmation | ExceptionFrozen via SM-DOOR DoorFault | Platform blocks a second command to the door, alerts ACT-03, opens a maintenance task under SM-MAINT. Custody state stays at the pre-command value | Platform detects; ACT-08 clears faults |
| Door jam or not closed (EX-03) | DepositAwaitingConfirmation, PickupAwaitingConfirmation | ExceptionFrozen | Deposit or pickup stays incomplete. ACT-08 confirms door state and occupancy before the parcel record advances | ACT-08; ACT-03 verifies |
| Wrong compartment opened (EX-02) | DepositAwaitingConfirmation, PickupAwaitingConfirmation | ExceptionFrozen | Platform blocks the completion record, keeps parcel state unchanged, alerts ACT-03 with both compartment IDs, directs the presenter to the assigned compartment | ACT-03 Site Manager |
| Occupancy mismatch (EX-04) | DepositAwaitingConfirmation, PickupAwaitingConfirmation, StoredAwaitingPickup | ExceptionFrozen | Platform freezes parcel state, alerts ACT-03, requires an inspection record plus fresh hardware confirmation before any advance | ACT-03 records inspection |
| Credential failure, loss, or lockout (EX-06) | StoredAwaitingPickup | StoredAwaitingPickup, unchanged, with denied attempt recorded | Platform denies the door command, counts failures under SM-CRED, offers the support path. A lost credential revokes first under SM-CRED before a replacement issues | ACT-12 Support Agent supports; ACT-03 approves replacement where policy requires |
| Duplicate pickup attempt (EX-05) | PickedUp, or PickupAwaitingConfirmation | PickedUp unchanged, or unchanged pending state | SM-CRED discharges use on the first confirmed retrieval. The platform rejects a second attempt as a discharged credential and records the attempt. Duplicate correlation IDs reject at SM-DOOR | Platform rejects |
| Device offline (EX-01) | DepositPending, StoredAwaitingPickup | DepositPending held, or StoredAwaitingPickup held with no door leg | Platform holds the assignment pending, offers a compartment behind a connected controller where one exists for deposit, alerts ACT-03. Writers claim no offline deposit confirmation under the fail-closed Proposed default | Platform holds; ACT-03 receives alerts |
| Power loss mid-cycle (EX-07) | DepositAwaitingConfirmation, PickupAwaitingConfirmation | ExceptionFrozen pending reconciliation | Restore reports plus an ACT-03 inspection record complete or reopen the leg. No leg completes from pre-loss intent | ACT-10 and ACT-03 reconcile |
| Hold expiry (EX-08) | StoredAwaitingPickup | OverdueHold | Threshold and escalation notices follow the tenant schedule. Timing values stay Contradictory per Section 7. No auto-return fires from a hard-coded value in this draft | Platform notices; ACT-03 escalates |

## 6. Terminal states

| State | Terminal for | Retention rule |
|---|---|---|
| PickedUp | Parcel custody | Parcel, notice, credential use, and hardware report records persist under the retention schedule for parcel records. Period values Unknown per BR-21. Retention here governs parcel operational records and governs no evidence chain |
| ReturnedToSender | Parcel custody | Same parcel retention as the PickedUp row. Return labels and collection reports persist with the parcel record |
| CancelledBeforeDeposit | Pre-custody parcel record | Record persists as a pre-custody audit item under the same schedule |

PickedUp and ReturnedToSender end custody. Writers map no parcel terminal onto rental release, key return, asset check-in, or evidence release (BR-06).

## 7. Open values

- Hold period, reminder thresholds, grace period, and auto-return point: Contradictory. One source line states a 72 hour hold with grace. Another states 7 days under FR-028. Writers hard-code neither value. Owner: Domain Expert with Product Manager.
- Overdue escalation notice schedule: Unknown, tenant configuration owns schedule values. Owner: Product Owner.
- Retention period for parcel records: Unknown (BR-21). Owner: Privacy and Compliance Specialist (A13).
- Offline deposit and pickup confirmation: Unknown. Writers state fail-closed as the Proposed default. Owner: Security Engineer with System Architect.
- Damage claim disposition windows under PROC-11 handling: Unknown. Owner: ACT-03 Site Manager role with ACT-12 Support Agent.

## 8. Traceability

PROCESSES: PROC-04, PROC-05, PROC-08 (parcel legs), PROC-11. RULES: BR-06, BR-07, BR-12, BR-21. JOURNEYS: UJ-02 in the [user journeys catalog](../../02-business-analysis/user-journeys.md). REQUIREMENT ANCHORS: FR-025 to FR-030 class. CROSS-LINKS: [SM-ASSIGN](assignment-reservation.md), [SM-DOOR](compartment-door.md), [SM-CRED](credential-lifecycle.md), [SM-RENTAL](rental-lifecycle.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
