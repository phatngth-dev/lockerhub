---
id: SM-RENTAL
title: LockSys Rental Lifecycle State Machine (SM-RENTAL)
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

# LockSys Rental Lifecycle State Machine (SM-RENTAL)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-RENTAL tracks one locker rental from request through term access to release and settlement handoff. Rental custody starts at confirmed access under an assignment and ends at return release or expiry release after inspection (BR-08). Payment bind, credential issuance, and a door command acknowledgement each fail to start rental custody. First-access hardware confirmation starts the term in the physical track. PROC-06 in the [business process catalog](../../02-business-analysis/business-process-catalog.md) drives this machine. UJ-05 in the [user journeys catalog](../../02-business-analysis/user-journeys.md) walks the renter path. Writers keep rental records apart from tenant subscription records in names and states (PROC-12 separation).

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | Rental record, one per rental term under one assignment binding at a time |
| Owning module | MOD-09 [Rentals](../../05-projects/locksys/modules/rentals.md), support from MOD-15 [Pricing Plans](../../05-projects/locksys/modules/pricing-plans.md), MOD-10 [Billing](../../05-projects/locksys/modules/billing.md), and MOD-03 |
| SM-RENTAL owns | Rental type (day-use, short rental, subscriber reservation), term start and end references, renewal and extension outcomes, release reason, metering handoff reference |
| SM-RENTAL does not own | Compartment choice (SM-ASSIGN), credential validity (SM-CRED), door confirmation (SM-DOOR), subscription plan or invoice settlement (PROC-12), parcel hold rules (SM-PARCEL) |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| Requested | Renter stated size, duration, and charging need, checks pending | Request correlation ID held | No door step has started |
| Reserved | Subscriber reservation holds a compartment for a future term | Term window recorded under SM-ASSIGN Reserved | Door closed, no access rights exercised |
| AssignedPendingPayment | Compartment bound, payment or account bind pending inside a tenant-configured window | Binding held, metering not started | Door closed |
| ActiveAwaitingFirstAccess | Payment bound and credential activated, first door leg unconfirmed | Intent recorded under SM-DOOR CommandPending | Door actuation and occupancy unconfirmed |
| Active | First access hardware-confirmed, term running, further access legs allowed | Metering reference open, renewal notices scheduled | Compartment under renter use per confirmed access legs |
| ExpiryNoticePeriod | Term end approaches, expiry and renewal notices in sequence | Notice flags recorded, term clock running | Contents state per last confirmed access leg |
| ExtensionPending | Renter requested renewal or extension, charge decision pending | Extension request recorded | Rental access continues under the current term until the decision lands |
| ReturnAwaitingConfirmation | Return or expiry release leg started, contents removal and inspection unconfirmed | Intent recorded, compartment not yet released | Door closure and occupancy unconfirmed |
| ReassignmentPending | ACT-03 manual override started a binding change under BR-03 | Original and replacement bindings linked | Access under the original binding held pending release handling |
| ExceptionFrozen | Jam, mismatch, damage, dispute, or offline fault froze rental state | Access and release steps blocked pending resolution | Door state per SM-DOOR fault handling |
| CancelledBeforeStart | Rental cancelled or payment window lapsed before first confirmed access | Cancellation recorded, no metering period opened | No access leg confirmed |
| EndedReleased | Compartment released, metering closed, charges passed to PROC-12 | Release reason recorded: voluntary return, day-use expiry, term expiry, or override | Compartment closed and empty per reports, or inspection record carries the outcome |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| Requested -> Reserved | Subscriber reservation booked for a future term | Plan allows the rental type, compartment passes BR-01 and BR-02 checks for the window | ACT-04 End User books, or ACT-02 Tenant Admin books for a subscriber group | Audit event records the reservation. Reservation opens no door (BR-04) |
| Reserved -> AssignedPendingPayment | Term start arrives and payment bind opens | Compartment stays eligible, payment path exists under PROC-12 | Platform converts the reservation under SM-ASSIGN | Audit event records conversion and payment bind start |
| Requested -> AssignedPendingPayment | Walk-up rental assigned | Same guards as the reservation conversion row | ACT-04 requests at the kiosk or recipient surface; platform assigns | Audit event records the assignment (FR-012 to FR-016 class) |
| AssignedPendingPayment -> ActiveAwaitingFirstAccess | Provider payment confirmation or account bind lands, credential issued and activated | Settlement confirmation recorded. Request intent confirms nothing | Payment provider confirms; platform activates SM-CRED credential for the assignment | Audit event records payment bind and credential activation. Metering start handling follows Section 7 |
| AssignedPendingPayment -> CancelledBeforeStart | Tenant-configured payment window ends unpaid | Window value Unknown, tenant configuration owns the value | Platform cancels the pending rental | Audit event records unpaid cancellation. SM-ASSIGN releases the binding |
| ActiveAwaitingFirstAccess -> Active | First access leg hardware-confirmed | Door reports name the assigned compartment and actuation matches the credential event | Renter presents the credential and opens the door; sensors report | Audit event records confirmed rental start with holder and compartment (BR-08). Usage metering handling opens per Section 7 |
| Active -> Active | Further access legs during the term | Each leg validates SM-CRED and confirms door and occupancy reports under SM-DOOR | Renter accesses the compartment | Audit event records each access leg. No state change. A jam or mismatch routes the leg under Section 5 |
| Active -> ExpiryNoticePeriod | Term end approaches inside the notice schedule | Notice schedule from tenant policy, values Unknown | Platform sends expiry and renewal notices to ACT-04 | Audit event records notices sent |
| ExpiryNoticePeriod -> ExtensionPending | Renter requests renewal or extension | Extension charges follow PROC-12 rules and tenant policy | ACT-04 requests; platform records the request | Audit event records the extension request |
| ExtensionPending -> Active | Extension confirmed | Charge confirmation recorded under PROC-12 handling | Platform confirms the extension | Audit event records the new term end reference. Metering continues |
| ExtensionPending -> ReturnAwaitingConfirmation | Extension declined or payment fails, term end proceeds | Failed renewal handling follows tenant policy, timing values Unknown | Platform starts release handling | Audit event records the failed extension outcome |
| Active or ExpiryNoticePeriod -> ReturnAwaitingConfirmation | Renter returns contents at term end, or day-use expiry fires | Return leg or expiry release authorized under SM-ASSIGN | Renter starts return, or platform starts expiry release at term end (FR-016 class) | Audit event records release start. Compartment release waits for reports or inspection |
| ReturnAwaitingConfirmation -> EndedReleased | Hardware reports door closed, empty occupancy, and release inspection clean, or an ACT-03 inspection record carries the outcome where device reports fail | Reports or inspection match the assigned compartment, damage check recorded | Sensors report; ACT-03 records damage and photos where found | Audit event records release with reason (BR-08). SM-CRED discharges the rental credential. Metering closes and charges pass to PROC-12. Damage charges follow tenant policy |
| Active -> ReassignmentPending | ACT-03 applies a manual override under BR-03 | Replacement passes eligibility checks, reason recorded, renter notified | ACT-03 Site Manager | Audit event records the override pair. The original binding follows SM-ASSIGN ReleasePending handling |
| ReassignmentPending -> Active | Replacement binding confirmed for continued rental, or original binding restored by inspection | Replacement first access or inspection record confirms contents state | Platform or ACT-03 records the outcome | Audit event records the reassignment outcome. Contents movement confirms under SM-DOOR legs, never under the override record alone |
| Active -> ExceptionFrozen | EX-02, EX-03, EX-04, EX-10, or damage at return inspection strikes the rental | Fault or damage record names site, bank, and compartment | Platform freezes; ACT-03 receives alerts | Audit event records the freeze. Settlement lines for the item hold under PROC-12 pending disposition |
| ExceptionFrozen -> Active or ReturnAwaitingConfirmation | Repair, inspection, or dispute disposition resolves the freeze | ACT-08 repair confirmation, ACT-03 inspection record, or custodian disposition recorded per fault class | ACT-08, ACT-03 | Audit event records resolution evidence and restored state |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| No compartment matches (capacity) | Requested | Requested unchanged with no-assignment outcome recorded, then CancelledBeforeStart on renter withdrawal | Platform returns a no-assignment outcome, offers the next closest zone where one exists, records the unmet count for ACT-03 capacity review | Platform records; ACT-03 reviews |
| Wrong compartment under rental credential (EX-02) | ActiveAwaitingFirstAccess, Active | ExceptionFrozen | Platform blocks the access record, alerts ACT-03 with both compartment IDs. Rental custody state stays at the pre-command value | ACT-03 Site Manager |
| Door jam during term (EX-03) | Active | ExceptionFrozen | ACT-08 repair under SM-MAINT holds rental state. ACT-03 reassigns under BR-03 where repair blocks access | ACT-08; ACT-03 |
| Occupancy mismatch (EX-04) | Active, ReturnAwaitingConfirmation | ExceptionFrozen | Platform freezes rental state, alerts ACT-03, requires inspection before release | ACT-03 records inspection |
| Duplicate rental start (EX-05) | Requested, AssignedPendingPayment | Unchanged state | Platform holds one active assignment per request correlation ID and rejects the duplicate start from a second surface | Platform rejects |
| Duplicate payment callback (EX-05 class) | AssignedPendingPayment | Unchanged state | Platform deduplicates on the provider payment reference and records one settlement reference | Platform deduplicates |
| Expiry with contents remaining (EX-08) | ExpiryNoticePeriod, ReturnAwaitingConfirmation | ExceptionFrozen where contents state stays disputed, or ReturnAwaitingConfirmation held open | Platform notices ACT-04 at configured thresholds, applies tenant grace policy where one exists (value Unknown), routes contents to PROC-08 return handling at term end. Writers state no grace duration | ACT-03 handles contents disposition |
| Payment failure at bind | AssignedPendingPayment | CancelledBeforeStart after the tenant window, or ActiveAwaitingFirstAccess on later confirmation | Failed payment holds the binding pending inside the tenant window. Window value Unknown | ACT-09 Finance Manager reviews settlement under PROC-12 |
| Device offline (EX-01) | Requested, Active | ExceptionFrozen for affected access legs; live rental record persists server-side | Platform holds new assignments behind the offline controller and keeps live rental records. Access follows the fail-closed Proposed default: no cached credential opens a door without a platform-validated unexpired command | Platform holds; ACT-03 and ACT-10 handle site device faults |
| Credential failure or loss (EX-06) | ActiveAwaitingFirstAccess, Active | Unchanged rental state with denied access recorded | FR-022 lockout handling under SM-CRED applies. Lost credential revokes first under SM-CRED before a replacement issues | ACT-12 supports recovery |
| Timeout with no hardware report | ActiveAwaitingFirstAccess, ReturnAwaitingConfirmation | ExceptionFrozen via SM-DOOR DoorFault | Release or first access waits for fresh confirmation after fault clearance or an inspection record | ACT-08 and ACT-03 |
| Power loss mid-cycle (EX-07) | ActiveAwaitingFirstAccess, ReturnAwaitingConfirmation | ExceptionFrozen pending reconciliation | Restore reports plus inspection records drive completion or reopening. No step completes from pre-loss intent | ACT-10 and ACT-03 reconcile |

## 6. Terminal states

| State | Terminal for | Retention rule |
|---|---|---|
| EndedReleased | One rental term | Rental record, access legs, metering references, and release inspection persist under the rental retention schedule. Period values Unknown per BR-21. Settlement lines persist under billing record handling in PROC-12 |
| CancelledBeforeStart | One rental request | Record persists as a pre-term audit item under the same schedule |

EndedReleased ends rental custody. Writers map no rental terminal onto parcel pickup, key return, asset check-in, or evidence release (BR-06). Expiry release and voluntary return share the terminal state and differ in the recorded release reason.

## 7. Open values

- Grace period at rental expiry and failed renewal handling: Unknown, tenant policy owns the value (BR-24 note). Owner: Finance Lead with Product Owner.
- Renewal reminder schedule and extension windows: Unknown. Owner: Finance Lead with Product Owner.
- Pending-payment hold window: Unknown, tenant configuration owns the value. Owner: Product Owner.
- Metering start trigger: tension between the process catalog (payment bind starts metering in PROC-06 step 2) and BR-24 (metering starts at the confirmed rental start). Writers record the trigger as Unknown pending a ruling. Owner: Finance Lead with Domain Expert.
- Damage tariff at return inspection: Unknown, tenant policy owns the tariff. Writers state no damage charge value. Owner: Finance Lead.
- Parcel hold timing values at contents disposition after expiry: Contradictory 72 hours against 7 days, carried in SM-PARCEL Section 7. Rental expiry routes contents to PROC-08 and takes the governing value from that decision.
- Retention period for rental records: Unknown (BR-21). Owner: Privacy and Compliance Specialist (A13).

## 8. Traceability

PROCESSES: PROC-06, PROC-08 (rental return leg), PROC-12 (settlement handoff). RULES: BR-04, BR-05, BR-06, BR-08, BR-24. JOURNEYS: UJ-05 in the [user journeys catalog](../../02-business-analysis/user-journeys.md). REQUIREMENT ANCHORS: FR-015, FR-016, FR-049 to FR-054 class. CROSS-LINKS: [SM-ASSIGN](assignment-reservation.md), [SM-CRED](credential-lifecycle.md), [SM-DOOR](compartment-door.md), [SM-PARCEL](parcel-custody.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
