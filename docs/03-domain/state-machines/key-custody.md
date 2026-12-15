---
id: SM-KEY
title: LockSys Key Custody State Machine (SM-KEY)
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

# LockSys Key Custody State Machine (SM-KEY)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-KEY tracks one key record through registration, checkout to a holder, return check-in, and retirement from service. The record binds holder, key identity, issue time, and return time per loan (BR-09). Parcel pickup rules govern no key return. Key checkout starts at hardware-confirmed retrieval. Key return completes at hardware-confirmed placement and closure. A badge presentation, a door command, and an acknowledgement each start no key custody leg. PROC-07 (key leg) and PROC-08 (key return leg) in the [business process catalog](../../02-business-analysis/business-process-catalog.md) drive this machine.

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | Key record, with one custody loan record per checkout cycle |
| Owning module | MOD-08 [Keys](../../05-projects/locksys/modules/keys.md), support from MOD-03 and MOD-04 |
| SM-KEY owns | Key identity bound to the RFID tag, holder per loan, issue and return times, condition outcome at check-in, bulk checkout parent reference, real-time location reference where module records report location |
| SM-KEY does not own | Compartment choice (SM-ASSIGN), credential validity (SM-CRED), door confirmation (SM-DOOR), parcel notice or hold rules (SM-PARCEL), evidence chain rules (SM-EVIDENCE) |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| RegisteredAvailable | Key record binds the key identity to the RFID tag, key in secured storage | Registration record complete, no open loan | Key in the assigned secured compartment or custodian stock location |
| CheckoutAwaitingConfirmation | Borrower authorized, checkout door leg pending | Intent recorded under SM-DOOR CommandPending | Retrieval unconfirmed |
| CheckedOutWithHolder | Confirmed retrieval recorded, return reminder scheduled | Loan record open with holder, key identity, and issue time (BR-09) | Key with the named holder |
| BulkCheckoutMember | One key inside a bulk checkout, following the per-key checkout leg | Parent bulk reference recorded on the loan record | Per-key retrieval unconfirmed at bulk issue time |
| ReturnAwaitingConfirmation | Return check-in door leg pending | Intent recorded, loan still open | Placement and closure unconfirmed |
| ReturnedAvailable | Confirmed check-in recorded, loan closed for the cycle | Return time and condition outcome recorded, compartment released | Key in the assigned secured compartment |
| ExceptionFrozen | Occupancy mismatch, door fault, condition fault, disputed custody, or offline fault froze the loan record | Loan completion blocked pending inspection or custodian disposition | Key location per last confirmed event plus inspection findings |
| OverdueWithHolder | Return reminder schedule passed, key still with the holder | Escalation notices recorded, loan open | Key with the named holder |
| RetiredFromService | Custodian withdrew the key from service after damage, loss investigation, or replacement | Retirement reason recorded by the custodian role | Key out of the secured stock under custodian control |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| RegisteredAvailable -> CheckoutAwaitingConfirmation | Borrower checkout authorized and door command issued | Borrower authorization valid under SM-CRED, SM-ASSIGN binding active for the storage compartment | ACT-04 End User (borrower) presents; platform issues the command | Audit event records checkout intent. Presentation and acknowledgement start no custody |
| CheckoutAwaitingConfirmation -> CheckedOutWithHolder | Hardware confirms door open, removal occupancy change, and door closure | Reports name the assigned compartment | Borrower retrieves the key and closes the door; sensors report | Custody event appends issue with holder, key identity, compartment, and issue time. Return reminder schedules (FR-044, FR-045 class). Location reference updates where the module reports location (FR-048 class) |
| RegisteredAvailable -> BulkCheckoutMember | Bulk checkout issues for a set of keys | Each key in the set passes the per-key authorization guard | Custodian records the bulk request; platform creates one loan record per key with a shared parent reference (FR-047 class) | Audit event records one custody event per key under the parent reference. The bulk acknowledgement completes no key leg |
| BulkCheckoutMember -> CheckedOutWithHolder | Per-key retrieval leg hardware-confirms | Reports name the per-key assigned compartment | Borrower retrieves each key; sensors report per key | Custody event appends per key. A bulk set with one failed leg records per-key outcomes, never a bulk success claim |
| CheckedOutWithHolder -> ReturnAwaitingConfirmation | Holder starts return check-in | Return credential or assignment validates, open loan record exists | Holder presents the return credential; platform assigns or reopens the return compartment under SM-ASSIGN | Audit event records return intent. The loan stays open pending confirmation |
| ReturnAwaitingConfirmation -> ReturnedAvailable | Hardware confirms placement, door closure, and occupancy, condition recorded clean or accepted | Reports name the return compartment, key identity capture matches the loan record where the surface supports capture | Holder places the key and closes the door; sensors report | Custody event appends return with return time (BR-09, FR-045 class). Return credential discharges under SM-CRED. Compartment releases under SM-ASSIGN. The loan cycle ends and the key record returns to RegisteredAvailable for the next loan |
| ReturnAwaitingConfirmation -> ExceptionFrozen | Condition fault, identity mismatch, or occupancy mismatch at placement | Fault evidence recorded, photo where the surface supports capture | Platform freezes; custodian role receives the case | Audit event records condition evidence. A maintenance task opens under SM-MAINT where damage applies. The loan record holds open pending custodian disposition |
| CheckedOutWithHolder -> OverdueWithHolder | Return reminder schedule passes with no confirmed return | Schedule values Unknown per Section 7, tenant policy owns the schedule | Platform sends reminders and escalation notices | Audit event records each reminder. Holder and custodian follow up per tenant policy |
| OverdueWithHolder -> ReturnAwaitingConfirmation | Holder starts return after the overdue notice | Same guards as the standard return row | Holder presents the return credential | Audit event records late return intent. Late return follows key check-in rules and follows no parcel return rule |
| ExceptionFrozen -> ReturnedAvailable or CheckedOutWithHolder | Inspection or custodian disposition resolves the freeze | Inspection record plus fresh hardware reports, or custodian disposition with condition outcome | ACT-06 or ACT-03 records inspection per site scope; key custodian records disposition | Audit event records the resolution. A check-in reversal takes a compensating custody event referencing the original event |
| RegisteredAvailable, ExceptionFrozen -> RetiredFromService | Custodian withdraws the key after damage, loss investigation outcome, or replacement | Retirement reason and disposition recorded | Key custodian (ACT-02 Tenant Admin or ACT-03 Site Manager per PROC-07 roster) | Audit event records retirement. Open loans on the key, where one exists, hold a recorded disposition before retirement completes |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| Wrong compartment opened (EX-02) | CheckoutAwaitingConfirmation, ReturnAwaitingConfirmation | ExceptionFrozen | Platform blocks the custody record, keeps loan state unchanged, alerts ACT-03 with both compartment IDs | ACT-03 Site Manager |
| Door jam or not closed (EX-03) | CheckoutAwaitingConfirmation, ReturnAwaitingConfirmation | ExceptionFrozen | Loan leg stays incomplete. ACT-08 clears the door under SM-MAINT and confirms closure before the custody event appends | ACT-08; ACT-03 verifies |
| Occupancy mismatch (EX-04) | RegisteredAvailable, CheckoutAwaitingConfirmation, ReturnAwaitingConfirmation | ExceptionFrozen | Platform freezes the loan record, alerts ACT-03, requires an inspection record before release | ACT-03 records inspection |
| Credential failure (EX-06) | RegisteredAvailable, CheckedOutWithHolder | Unchanged state, denied attempt recorded | FR-022 lockout handling under SM-CRED applies. The platform denies repeated attempts and alerts the custodian | Platform denies; custodian receives alerts |
| Duplicate return scan or presentation (EX-05) | ReturnedAvailable | ReturnedAvailable unchanged | Platform deduplicates on the return correlation identity and records one check-in. A second scan against the closed loan rejects as a discharged return | Platform deduplicates |
| Duplicate checkout attempt (EX-05) | CheckedOutWithHolder | CheckedOutWithHolder unchanged | Platform rejects a second checkout for a key with an open loan and records the attempt | Platform rejects |
| Device offline at checkout or return (EX-01) | RegisteredAvailable, CheckedOutWithHolder | Unchanged state, leg held pending | Platform offers a compartment behind a connected controller where one exists and holds the open loan record server-side. No offline check-in confirmation issues under the fail-closed Proposed default. ACT-03 on-site verification may carry the outcome where the device report fails, with the evidence source marked in the record | Platform holds; ACT-03 verifies on site |
| Power loss mid-cycle (EX-07) | CheckoutAwaitingConfirmation, ReturnAwaitingConfirmation | ExceptionFrozen pending reconciliation | Restore reports plus inspection records complete or reopen the leg. No leg completes from pre-loss intent | ACT-10 and ACT-03 reconcile |
| Timeout with no hardware report | CheckoutAwaitingConfirmation, ReturnAwaitingConfirmation | ExceptionFrozen via SM-DOOR DoorFault | Custody state stays at the pre-command value pending fresh confirmation or inspection | ACT-08 and ACT-03 |
| Disputed custody on condition (EX-10) | ReturnAwaitingConfirmation | ExceptionFrozen | Platform freezes further transfers for the key, preserves both condition records, routes disposition to the key custodian with ACT-11 visibility where tenant policy requires | Key custodian; ACT-11 |

## 6. Terminal states

| State | Terminal for | Retention rule |
|---|---|---|
| RetiredFromService | Key record | Terminal for the key record. Loan records for the key persist under the key retention schedule |

ReturnedAvailable ends one loan cycle and returns the key record to service for the next loan. Writers distinguish the cycle end from the record terminal. Retention here covers holder, key identity, issue time, and return time records (BR-09) under a key schedule with period values Unknown per BR-21. Retention governs no parcel notice record and no evidence chain.

## 7. Open values

- Return reminder and overdue escalation schedule: Unknown, tenant policy owns the schedule. Owner: Product Owner with key custodian role.
- Key location reporting capability per site layout (secured compartment versus custodian stock): Unknown. Owner: A10-iot-hardware-architect with MOD-08 module record.
- RFID tag binding and identity capture method per surface: Unknown beyond the module record binding. Owner: Domain Expert with A10-iot-hardware-architect.
- Condition fault disposition authority per tenant: Unknown beyond the custodian roster in PROC-07. Owner: Product Owner.
- Retention period for key loan records: Unknown (BR-21). Owner: Privacy and Compliance Specialist (A13).

## 8. Traceability

PROCESSES: PROC-07 (key leg), PROC-08 (key return leg), PROC-11 (dispute leg). RULES: BR-06, BR-09, BR-12, BR-21. JOURNEYS: UJ-03 shares the checkout and check-in pattern in the [user journeys catalog](../../02-business-analysis/user-journeys.md); key rules stay separate per BR-09. REQUIREMENT ANCHORS: FR-043 to FR-048 class. CROSS-LINKS: [SM-ASSIGN](assignment-reservation.md), [SM-DOOR](compartment-door.md), [SM-CRED](credential-lifecycle.md), [SM-ITASSET](itasset-custody.md), [SM-EVIDENCE](evidence-custody.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
