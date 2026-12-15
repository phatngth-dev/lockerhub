---
id: SM-ITASSET
title: LockSys IT Asset Custody State Machine (SM-ITASSET)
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

# LockSys IT Asset Custody State Machine (SM-ITASSET)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-ITASSET tracks one IT asset record through registration, battery-checked checkout, borrower loan, condition-checked check-in, and retirement. Asset custody starts at recorded checkout on hardware-confirmed retrieval and ends at recorded check-in on hardware-confirmed placement with condition validation (BR-10). A checkout authorization, a battery pass, a door command, and an acknowledgement each fail to start asset custody. PROC-07 (asset leg) and PROC-08 (asset check-in leg) in the [business process catalog](../../02-business-analysis/business-process-catalog.md) drive this machine. UJ-03 in the [user journeys catalog](../../02-business-analysis/user-journeys.md) walks the employee path. Writers claim auditable custody records for assets and claim no tamper-evident chain for assets. The tamper-evident chain belongs to SM-EVIDENCE.

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | IT asset record, with one loan custody record per checkout cycle |
| Owning module | MOD-06 [IT Assets](../../05-projects/locksys/modules/it-assets.md), support from MOD-03, MOD-04, MOD-11, and MOD-14 [Integrations](../../05-projects/locksys/modules/integrations.md) |
| SM-ITASSET owns | Asset metadata and serial identity reference, battery check result per checkout attempt, holder per loan, condition outcome at check-in, asset status update at check-in, charging state reference |
| SM-ITASSET does not own | Compartment choice beyond charging capability (SM-ASSIGN), credential validity (SM-CRED), door confirmation (SM-DOOR), preventive schedule execution (SM-MAINT with FR-035 class schedules), evidence chain rules (SM-EVIDENCE) |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| RegisteredAvailable | Asset registered with metadata and serial identity, in a charging compartment or custodian stock | Registration record complete, no open loan (FR-031 class) | Asset present per last confirmed placement or stock record |
| ChargingReported | Asset sits in a charging compartment with a charging state report | Charging state reference current per telemetry | Asset charging or charged per device and locker reports, capability per model |
| BatteryCheckPending | Checkout request passed authorization, battery result awaited or evaluated | Battery result recorded per attempt (BR-18) | Asset in the assigned compartment pending the check outcome |
| CheckoutAwaitingConfirmation | Battery guard passed, charging compartment assigned, door leg pending | Intent recorded under SM-DOOR CommandPending | Retrieval unconfirmed |
| CheckedOutWithBorrower | Confirmed retrieval recorded, loan confirmation sent, return reminder scheduled | Loan record open with holder, asset identity, condition baseline, and battery result (BR-10) | Asset with the named borrower |
| ReturnAwaitingConfirmation | Return check-in door leg pending | Intent recorded, loan still open | Placement and closure unconfirmed |
| CheckedInAvailable | Confirmed check-in with condition validation passed, asset status updated, compartment released | Loan closed for the cycle, return credential discharged | Asset in the return compartment per sensor reports |
| ConditionFaultHold | Check-in found damage or a condition fault, asset routed to maintenance assessment | Borrower record held open, fault evidence recorded with photo where the surface supports capture | Asset held in the return compartment or custodian stock per disposition |
| ExceptionFrozen | Occupancy mismatch, wrong compartment, disputed custody or condition, or offline fault froze the loan record | Loan completion and settlement blocked pending inspection or disposition | Asset location per last confirmed event plus inspection findings |
| OverdueWithBorrower | Return reminder schedule passed, asset still with the borrower | Escalation notices recorded, ACT-06 owns borrower follow-up | Asset with the named borrower |
| RetiredDisposed | ACT-06 retired the asset after disposition | Retirement reason recorded, asset status closed | Asset out of service stock under custodian control |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| RegisteredAvailable -> ChargingReported | Asset placed in a charging compartment with a charging report | Compartment carries charging capability, device profile reports charging state | Sensors and telemetry report; platform records | Audit event records charging state reference. Where hardware reports no battery or charging state, writers record the result as Unknown for the model (BR-18 note) |
| RegisteredAvailable or ChargingReported -> BatteryCheckPending | Borrower presents badge and PIN or equivalent credential for checkout | Checkout authorization passes (FR-032 class). Denial records the attempt and ends the leg at the surface | ACT-04 in the employee role presents; platform checks authorization | Audit event records authorization outcome. Denial writes no loan record |
| BatteryCheckPending -> CheckoutAwaitingConfirmation | Battery result at or above 80 percent where the device class reports battery state, and a charging compartment stands assigned | Threshold rule per BR-18. Battery check subject (requesting asset battery or in-locker device battery) stays Unknown per Section 7 | Platform records the battery result and assigns under SM-ASSIGN | Audit event records holder, asset identity, condition baseline, and battery result (BR-10) |
| BatteryCheckPending -> RegisteredAvailable | Battery result below threshold, or no charging-capable compartment available | Offer of an alternative charged device recorded where one exists | Platform offers the alternative; ACT-06 receives the no-charging-locker notice where no compartment stands free | Audit event records the held checkout, the offer outcome, and the unmet checkout count. The requested asset takes no state change |
| CheckoutAwaitingConfirmation -> CheckedOutWithBorrower | Hardware confirms door open, removal occupancy change, and door closure | Reports name the assigned compartment | Borrower retrieves the asset and closes the door; sensors report | Custody event appends checkout. Loan confirmation sends. Return reminder schedules (FR-032 class). Command issue and acknowledgement append no checkout record |
| CheckedOutWithBorrower -> ReturnAwaitingConfirmation | Borrower starts return check-in | Return credential or assignment validates, open loan record exists | Borrower presents the return credential; platform assigns a return compartment under SM-ASSIGN or reopens the original compartment where policy allows | Audit event records return intent. The loan stays open pending confirmation |
| ReturnAwaitingConfirmation -> CheckedInAvailable | Hardware confirms placement, door closure, and occupancy, condition validation passes | Condition recorded clean or accepted, asset identity matches the loan record where the surface supports capture | Borrower places the asset and closes the door; sensors report | Custody event appends check-in (FR-033 class). Asset status updates. Compartment releases. Return credential discharges |
| ReturnAwaitingConfirmation -> ConditionFaultHold | Condition fault found at placement: damage, seal mismatch class findings for the asset record, or failed validation | Fault evidence recorded with photo where the surface supports capture | Platform holds the borrower record; ACT-06 receives disposition | Audit event records condition evidence. A maintenance task opens under SM-MAINT. Billing settlement for the item holds under PROC-11 dispute handling pending disposition |
| CheckedOutWithBorrower -> OverdueWithBorrower | Return reminder schedule passes with no confirmed return | Schedule values Unknown per Section 7, tenant policy owns the schedule | Platform sends reminders and escalation notices | Audit event records reminders. ACT-06 owns borrower follow-up |
| OverdueWithBorrower -> ReturnAwaitingConfirmation | Borrower starts a late return | Same guards as the standard return row | Borrower presents the return credential | Audit event records late return intent under asset check-in rules |
| ConditionFaultHold, ExceptionFrozen -> CheckedInAvailable or CheckedOutWithBorrower | ACT-06 disposition after inspection resolves the hold | Inspection record, condition outcome, and settlement disposition recorded | ACT-06 IT Admin records disposition; ACT-03 supports site inspection | Audit event records disposition. A check-in reversal takes a compensating custody event referencing the original check-in record |
| RegisteredAvailable, ConditionFaultHold -> RetiredDisposed | ACT-06 retires the asset after repair assessment, loss investigation, or end-of-life decision | Retirement reason recorded, no open loan stands without a recorded disposition | ACT-06 IT Admin | Audit event records retirement. Preventive schedules for the asset close under SM-MAINT handling |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| Authorization denial at checkout | RegisteredAvailable | RegisteredAvailable unchanged, attempt recorded | Platform records the denial and directs the borrower to ACT-06 for credential recovery under SM-CRED | Platform denies; ACT-06 supports |
| Battery below 80 percent (BR-18) | BatteryCheckPending | RegisteredAvailable | Platform holds checkout, offers an alternative charged device at or above threshold where one exists, records the offer outcome. Where hardware reports no battery state, the threshold result records as Unknown for the model | Platform records; ACT-06 oversees offers |
| No charging-capable compartment | BatteryCheckPending | RegisteredAvailable with unmet checkout recorded | Platform notifies ACT-06, states the wait in text at the kiosk, records the unmet checkout for capacity review | Platform records; ACT-06 receives notice |
| Wrong compartment opened (EX-02) | CheckoutAwaitingConfirmation, ReturnAwaitingConfirmation | ExceptionFrozen | Platform blocks the custody record, keeps loan state unchanged, alerts ACT-03 with both compartment IDs (ACT-06 copy for asset records) | ACT-03 and ACT-06 |
| Door jam or not closed (EX-03) | CheckoutAwaitingConfirmation, ReturnAwaitingConfirmation | ExceptionFrozen | Checkout or check-in stays incomplete. ACT-08 clears the door under SM-MAINT. The record completes on confirmed closure | ACT-08; ACT-03 verifies |
| Occupancy mismatch (EX-04) | RegisteredAvailable, ReturnAwaitingConfirmation | ExceptionFrozen | Platform freezes the loan record, alerts ACT-03 and ACT-06, requires an inspection record before release | ACT-06 or ACT-03 records inspection |
| Credential failure (EX-06) | RegisteredAvailable, CheckedOutWithBorrower | Unchanged state, denied attempt recorded | FR-022 lockout handling under SM-CRED applies, with recovery through ACT-06 and SM-CRED reissue rules | Platform denies; ACT-06 supports |
| Duplicate checkout attempt (EX-05) | CheckedOutWithBorrower | CheckedOutWithBorrower unchanged | Platform rejects a second checkout for an asset with an open loan and records the attempt | Platform rejects |
| Duplicate return presentation (EX-05) | CheckedInAvailable | CheckedInAvailable unchanged | Platform deduplicates on the return correlation identity and records one check-in | Platform deduplicates |
| Device offline at return (EX-01) | CheckedOutWithBorrower | Unchanged loan state, leg held pending | The open loan record persists server-side. ACT-06 records on-site check-in verification where the device report fails, and the platform marks the evidence source in the record. No offline check-in confirmation issues from intent alone under the fail-closed Proposed default | ACT-06 records on-site verification |
| Power loss mid-cycle (EX-07) | CheckoutAwaitingConfirmation, ReturnAwaitingConfirmation | ExceptionFrozen pending reconciliation | Restore reports plus inspection records complete or reopen the leg | ACT-10 and ACT-06 reconcile |
| Timeout with no hardware report | CheckoutAwaitingConfirmation, ReturnAwaitingConfirmation | ExceptionFrozen via SM-DOOR DoorFault | Loan state stays at the pre-command value pending fresh confirmation or inspection | ACT-08 and ACT-06 |
| Disputed condition at check-in (EX-10) | ReturnAwaitingConfirmation | ConditionFaultHold, then ExceptionFrozen where custody itself disputes | Platform preserves both condition records, freezes billing settlement for the item under PROC-12, routes disposition to ACT-06 with ACT-03 support | ACT-06 disposition |

## 6. Terminal states

| State | Terminal for | Retention rule |
|---|---|---|
| RetiredDisposed | Asset record | Terminal for the asset record. Loan, battery, condition, and disposition records persist under the asset retention schedule |

CheckedInAvailable ends one loan cycle and returns the asset to available stock for the next loan. Writers distinguish the cycle end from the record terminal. Retention here covers checkout and check-in custody records, battery results, and condition outcomes under an asset schedule with period values Unknown per BR-21. Writers claim no evidence chain export duty and no tamper-evident protection for asset records.

## 7. Open values

- Battery check subject for the 80 percent rule (requesting asset battery against in-locker device battery): Unknown. Owner: Domain Expert with Embedded/IoT Engineer (A10).
- Battery and charging state reporting per model and firmware: Unknown (BR-18 note). Owner: A10-iot-hardware-architect through the hardware compatibility record.
- Return reminder and overdue escalation schedule: Unknown, tenant policy owns the schedule. Writers state no overdue duration. Owner: Product Owner with ACT-06.
- Condition fault disposition authority and damage charge handling: Unknown beyond PROC-12 holds. Owner: ACT-06 IT Admin role with Finance Lead.
- Retention period for asset loan records: Unknown (BR-21). Owner: Privacy and Compliance Specialist (A13).

## 8. Traceability

PROCESSES: PROC-07 (asset leg), PROC-08 (asset check-in leg), PROC-11 (dispute leg). RULES: BR-06, BR-10, BR-12, BR-18, BR-21. JOURNEYS: UJ-03 in the [user journeys catalog](../../02-business-analysis/user-journeys.md). REQUIREMENT ANCHORS: FR-031 to FR-036 class. CROSS-LINKS: [SM-ASSIGN](assignment-reservation.md), [SM-DOOR](compartment-door.md), [SM-CRED](credential-lifecycle.md), [SM-KEY](key-custody.md), [SM-EVIDENCE](evidence-custody.md), [SM-MAINT](maintenance-workorder.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
