---
id: SM-EVIDENCE
title: LockSys Evidence Custody State Machine (SM-EVIDENCE)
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

# LockSys Evidence Custody State Machine (SM-EVIDENCE)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-EVIDENCE tracks one evidence item and the append-only custody chain for the item. Registration starts the custody chain (BR-11, FR-037 class). The deposit custody event starts at hardware-confirmed placement. Each access, transfer, storage condition note, tamper event, emergency opening, and release appends a custody record (FR-038 class). No role modifies a logged custody record (FR-042 class). A door command, an acknowledgement, a clearance validation, and an export request each append no custody transfer. Hardware confirmation and named receiver confirmation drive custody movement. PROC-07 (evidence leg), PROC-08 (evidence release), and PROC-11 (export and incident legs) in the [business process catalog](../../02-business-analysis/business-process-catalog.md) drive this machine. UJ-04 in the [user journeys catalog](../../02-business-analysis/user-journeys.md) walks the custodian path.

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | Evidence item record with the custody chain for the item |
| Owning module | MOD-07 [Evidence](../../05-projects/locksys/modules/evidence.md), support from MOD-03, MOD-04, and MOD-12 |
| SM-EVIDENCE owns | Case number and description references, every custody event with giver, receiver, item, compartment, and time, signature and tamper-evident protection references, clearance denial records, export log references, dispute freeze state |
| SM-EVIDENCE does not own | Compartment choice beyond the security-level guard (SM-ASSIGN with FR-014 guard), door confirmation (SM-DOOR), credential validity (SM-CRED), retention schedule values (A13), emergency authorisation (PROC-11, BR-23) |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| RegisteredCustodyStarted | Registration recorded case number and description, chain opened | Custody start event appended at registration | Item with the registering custodian, in transit to a secured compartment or held under custodian control |
| DepositAwaitingConfirmation | Security-level compartment assigned, deposit door leg pending | Intent recorded under SM-DOOR CommandPending | Placement and closure unconfirmed |
| InCustodyStored | Confirmed deposit recorded, item stored in the assigned security-level compartment | Deposit custody event appended with signature protection | Item in the closed assigned compartment |
| AccessAwaitingConfirmation | Clearance validated, door command issued for retrieval, transfer, or release leg | Intent recorded, custody not yet moved | Retrieval, placement, and closure unconfirmed |
| WithReceiver | Confirmed retrieval completed the transfer leg, receiver named in the custody event | Transfer custody event appended | Item with the named receiver outside the compartment |
| RedepositAwaitingConfirmation | Return to secured storage leg pending after a receiver hold | Intent recorded under SM-DOOR CommandPending | Placement and closure unconfirmed |
| ExceptionFrozen | Tamper, condition mismatch, occupancy mismatch, jam, disputed custody, or emergency inspection froze transfers | Transfer freeze recorded, chain preserved for export | Item state per last confirmed event plus inspection findings |
| Released | Release custody event appended to an authorized recipient | Chain complete for the locker custody leg, chain preserved for export until retention authorizes disposal | Item leaves locker custody with the authorized recipient |
| Disposed | Retention schedule authorizes disposal, no legal hold covers the record | Disposal record appended after schedule and hold checks | Item disposed under custodian process outside SM-EVIDENCE door legs |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| RegisteredCustodyStarted -> DepositAwaitingConfirmation | SM-ASSIGN binds a security-level compartment and the deposit door command issues | Compartment meets the required security level (FR-014 guard), custodian clearance validates on the access request (FR-039 class) | ACT-07 Law Enforcement Officer registers and deposits; platform assigns | Audit appends the custody start event at registration. Intent records under SM-DOOR |
| DepositAwaitingConfirmation -> InCustodyStored | Hardware reports door open for the assigned compartment, then door closed with occupied reading after placement | Reports name the assigned compartment, clearance held for access and storage | ACT-07 places the item and closes the door; sensors report | Custody event appends the deposit with actor, compartment, time, and signature protection (FR-038, FR-042 class). Command issue and acknowledgement append no custody event |
| InCustodyStored -> AccessAwaitingConfirmation | Access, retrieval, transfer, or release leg starts | Role and clearance validate for each event (FR-039 class). Denial records a denial custody entry and stops the leg | ACT-07 or authorized receiver presents the custody credential | Audit event records the access attempt and validation outcome. ACT-11 receives denial alerts |
| AccessAwaitingConfirmation -> WithReceiver | Hardware confirms retrieval, and the named receiver confirms the transfer | Door closure and empty occupancy reports match the assigned compartment | Receiver retrieves the item and closes the door; sensors report; receiver confirms on the surface | Custody event appends the transfer with giver, receiver, item, compartment, and time. The custodian transfer confirmation completes the leg |
| WithReceiver -> RedepositAwaitingConfirmation | Receiver returns the item to secured storage | Receiver authorization and compartment assignment validate | Receiver presents the return credential | Audit event records return intent under SM-DOOR |
| RedepositAwaitingConfirmation -> InCustodyStored | Hardware confirms placement and closure in the assigned compartment | Reports name the assigned compartment, occupancy changes in the deposit direction | Receiver places the item and closes the door; sensors report | Custody event appends the redeposit event |
| InCustodyStored -> InCustodyStored | Storage condition note, tamper alert, or governed export recorded | Condition or tamper source recorded, export recipient and format logged | ACT-07 records condition events; ACT-07 exports record copies | Custody event appends the condition or tamper record. Export appends an export log entry with recipient, format, and actor (FR-040 class). Export moves no item and changes no custody state |
| AccessAwaitingConfirmation -> Released | Release leg confirms retrieval by an authorized recipient | Release authority validated, hardware reports match the assigned compartment | ACT-07 releases; recipient retrieves and closes the door; sensors report | Custody event appends the release. The chain stays available for export with signatures until the retention schedule authorizes disposal (BR-22) |
| InCustodyStored, WithReceiver -> ExceptionFrozen | Tamper report, seal or condition mismatch, occupancy mismatch, disputed custody, or emergency opening inspection opens | Freeze reason and source recorded | Sensors report; ACT-07 or ACT-11 records the freeze | Custody event appends the freeze record. Transfers freeze. The platform preserves every condition record from both parties in a dispute |
| ExceptionFrozen -> InCustodyStored or WithReceiver | ACT-07 disposition after inspection resolves the freeze | Inspection record plus fresh hardware reports where a compartment is involved | ACT-07 records disposition; ACT-11 holds visibility | Custody event appends the disposition. A mistaken transfer reverses by a compensating custody event referencing the original event. No actor edits the original event |
| Released -> Disposed | Retention schedule authorizes disposal and legal hold checks pass | Retention period elapsed per the A13 schedule, no legal hold covers the record (BR-21, BR-22) | ACT-07 with A13 schedule authority records disposal | Custody event appends the disposal record. Schedule values stay Unknown per Section 7 |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| Clearance failure (FR-039 class) | InCustodyStored, RegisteredCustodyStarted | Unchanged state, denial recorded | Platform denies the event, returns HTTP 403 to the surface, sends a security alert to ACT-07 and ACT-11, appends the denial record. No credential or role grants a bypass | Platform denies; ACT-11 receives alerts |
| Wrong compartment opened (EX-02) | DepositAwaitingConfirmation, AccessAwaitingConfirmation | ExceptionFrozen | Platform blocks the custody event, keeps item state unchanged, alerts ACT-07 and ACT-03 with both compartment IDs | ACT-03 and ACT-07 |
| Door jam on an evidence bank (EX-03) | DepositAwaitingConfirmation, AccessAwaitingConfirmation | ExceptionFrozen | SM-MAINT repair runs under ACT-07 visibility. The compartment stays out of assignment and the custody record carries the fault reference | ACT-08 repairs; ACT-07 holds visibility |
| Occupancy mismatch (EX-04) | InCustodyStored, AccessAwaitingConfirmation | ExceptionFrozen | Platform freezes the custody record, alerts ACT-07, requires an ACT-07 inspection record before any release step | ACT-07 records inspection |
| Tamper report | InCustodyStored | ExceptionFrozen with tamper custody event appended | Platform alerts ACT-07 and ACT-11. Transfers freeze pending custodian disposition where tenant policy requires | ACT-07 disposition; ACT-11 visibility |
| Disputed custody (EX-10) | InCustodyStored, WithReceiver | ExceptionFrozen | Platform freezes transfers, preserves condition records from both parties, routes disposition to ACT-07 with ACT-11 visibility. The chain exports with dispute records intact | ACT-07; ACT-11 |
| Credential lockout (EX-06) | InCustodyStored | Unchanged state, access denied | FR-022 lockout handling under SM-CRED applies. ACT-07 recovers access through SM-CRED reissue under recorded approval. Revocation precedes replacement | ACT-12 and ACT-03 support |
| Duplicate custody submission (EX-05) | Any state with a pending event | Unchanged state | Platform deduplicates on the custody event correlation identity. Append-only rule: correction takes a compensating event, never an edit (FR-042 class) | Platform deduplicates |
| Device offline (EX-01) | DepositAwaitingConfirmation, AccessAwaitingConfirmation | Unchanged state, leg held pending | Platform issues no offline door command under the fail-closed Proposed default and writes no custody event from software intent. A connected security-level compartment offer follows SM-ASSIGN handling where one exists | Platform holds; ACT-03 receives alerts |
| Power loss mid-cycle (EX-07) | DepositAwaitingConfirmation, AccessAwaitingConfirmation | ExceptionFrozen pending reconciliation | Restore reports plus an ACT-07 inspection drive reconciliation. No custody event completes from software intent recorded before the loss | ACT-07 and ACT-10 reconcile |
| Emergency opening (EX-09) | InCustodyStored | ExceptionFrozen pending post-opening inspection, then disposition | A named authorizer records reason, actors, and time before the command under BR-23 and PROC-11. Hardware reports door state. ACT-03 records post-opening inspection. ACT-07 appends the emergency event to the chain and ACT-11 receives alerts | Named authorizers; ACT-03 inspects; ACT-07 records |
| Timeout with no hardware report | DepositAwaitingConfirmation, AccessAwaitingConfirmation | ExceptionFrozen via SM-DOOR DoorFault | Custody state stays at the pre-command value. Fresh confirmation or an inspection record drives the next transition | ACT-08 and ACT-07 |

## 6. Terminal states

| State | Terminal for | Retention rule |
|---|---|---|
| Released | Locker custody leg for the item | Terminal for locker custody. The custody chain, signatures, export logs, and dispute records stay available for export with the full chain until the retention schedule authorizes disposal (BR-22). Legal hold blocks disposal |
| Disposed | Evidence item record | Terminal for the item record after schedule and hold checks pass. Retention period values Unknown per Section 7 |

Released differs from parcel pickup and return, rental release, key return, and asset check-in in retention semantics (BR-06). Parcel and rental terminals close operational records under parcel and rental schedules. Released evidence keeps an exportable chain under the evidence schedule, and legal hold extends retention past the schedule date.

## 7. Open values

- Retention period for evidence records and custody chains: Unknown (BR-21, BR-22). Owner: Privacy and Compliance Specialist (A13).
- Legal hold ownership and placement process: Unknown. Owner: Privacy and Compliance Specialist (A13) with ACT-07 custodian role.
- Signature and tamper-evident mechanism detail: Unknown per record design. Writers state tamper-evident protection and state no algorithm in this machine. Owner: A12-security-architect with A13.
- Dual-control requirement for emergency opening: tension between BR-23 (two distinct authorized persons, Proposed policy) and PROC-11 open decision 6 (dual-control requirement and authorizer list stay Unknown per tenant). Writers record the value as Contradictory pending a ruling. Owner: Information Security Lead with ACT-11 reviewer.
- Export recipient authorization list per tenant: Unknown. Owner: ACT-07 custodian role with A13.
- Offline clearance validation: Unknown. Writers state fail-closed as the Proposed default. Owner: Compliance Officer (A13) with Security Engineer.

## 8. Traceability

PROCESSES: PROC-07 (evidence leg), PROC-08 (evidence release leg), PROC-11 (emergency and export legs). RULES: BR-06, BR-11, BR-12, BR-21, BR-22, BR-23. JOURNEYS: UJ-04 in the [user journeys catalog](../../02-business-analysis/user-journeys.md). REQUIREMENT ANCHORS: FR-037 to FR-042 class. CROSS-LINKS: [SM-ASSIGN](assignment-reservation.md), [SM-DOOR](compartment-door.md), [SM-CRED](credential-lifecycle.md), [SM-KEY](key-custody.md), [SM-ITASSET](itasset-custody.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
