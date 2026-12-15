---
id: SM-ASSIGN
title: LockSys Assignment and Reservation State Machine (SM-ASSIGN)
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

# LockSys Assignment and Reservation State Machine (SM-ASSIGN)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-ASSIGN binds one compartment to one item, rental, or custody record, and holds that binding under stated rules. The machine grants no door movement and transfers no custody. Rule BR-04 states the separation: a reservation opens no door and transfers no custody. A reservation converts to an assignment at the start of the reserved window or lapses at the window end. PROC-04, PROC-06, and PROC-07 in the [business process catalog](../../02-business-analysis/business-process-catalog.md) invoke SM-ASSIGN before a door step. BR-01 to BR-05 in the [business rules catalog](../../02-business-analysis/business-rules-catalog.md) supply the assignment rules.

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | Assignment record, with reservation window fields where the request books ahead |
| Owning module | MOD-03 [Assignment Engine](../../05-projects/locksys/modules/assignment-engine.md), support from MOD-02 [Facilities](../../05-projects/locksys/modules/facilities.md) |
| SM-ASSIGN owns | Compartment binding, reservation window, assignment expiry, manual override link pair, request correlation identity |
| SM-ASSIGN does not own | Door actuation and confirmation (SM-DOOR), credential issuance (SM-CRED), payment settlement (PROC-12 records under MOD-10 [Billing](../../05-projects/locksys/modules/billing.md)), custody start or end (SM-PARCEL, SM-RENTAL, SM-EVIDENCE, SM-KEY, SM-ITASSET) |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| Requested | Intake recorded, eligibility checks pending | Request correlation ID held | No door step has started |
| Reserved | A compartment is held for a future window | Reservation window recorded | Compartment door stays closed; no custody moves |
| Assigned | Compartment bound to the item, rental, or custody record for the current window | Binding recorded with compartment ID | Door stays closed until the calling process confirms a door step |
| PendingPayment | Rental-backed assignment awaits payment bind inside a tenant-configured window | Binding held, metering not started | Door stays closed |
| AwaitingPhysicalConfirmation | Software authorization sent a door command for the bound compartment | Intent recorded under SM-DOOR CommandPending | Physical outcome pending; custody processes hold their steps pending |
| ActiveConfirmed | Hardware confirmation matched the bound compartment for the deposit or first access step | Binding confirmed against sensor reports | Door and occupancy reports match the assignment |
| HeldOffline | The bound controller cannot receive or confirm commands | Assignment held pending, no command in flight | Door state per SM-DOOR Unknown handling |
| ExceptionHold | Wrong compartment, jam, or occupancy mismatch froze the binding | Completion blocked, inspection required | Door state per SM-DOOR DoorFault or Unknown |
| ReleasePending | Release started by expiry, override, return, or inspection | Compartment not yet free for a new binding | Release waits for door and occupancy reports or an inspection record |
| Released | Binding ended, compartment free for a new binding | Release reason recorded | Compartment state per SM-DOOR at release |
| Lapsed | Reservation window ended before conversion or use | Window end recorded | No door step occurred |
| Cancelled | Requester or operator cancelled before activation | Cancellation reason recorded | No door step occurred, or a recorded aborted step closed |
| Superseded | Manual override replaced this binding with a new binding | Original and replacement records linked with reason | Original compartment release follows ReleasePending handling |
| NoCompartmentAvailable | Eligibility checks found no suitable compartment | Unmet request counted for capacity review | No door step occurred |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| Requested -> Reserved | Reservation intake for a future window | A compartment meets size class, maintenance exclusion, charging capability, and security level for the window (BR-01, BR-02) | Platform records the hold; requester supplies size, duration, and charging need | Audit event records the reservation and window |
| Requested -> Assigned | Assignment request for immediate use | Same eligibility checks as the reservation row, plus the assigned controller in AcceptedInService state under SM-DEVICE | Platform assigns, or ACT-03 Site Manager assigns manually | Audit event records the assignment (FR-012 class) |
| Reserved -> Assigned | Reserved window start arrives | Compartment stays eligible at window start and the holder presents a valid request identity | Platform converts the reservation | Audit event records conversion. Conversion opens no door |
| Reserved -> Lapsed | Reserved window end arrives unused | No conversion and no confirmed use recorded | Platform lapses the reservation | Audit event records lapse. The compartment returns to the pool for new requests |
| Assigned -> PendingPayment | Rental-backed assignment awaits payment bind | Plan allows the rental type and a payment method path exists under PROC-12 | ACT-04 End User pays or binds an account; platform holds the binding | Audit event records payment bind outcome |
| PendingPayment -> Assigned | Payment confirmation arrives | Provider confirmation recorded; request intent alone confirms nothing | Payment provider confirms; platform advances the binding | Audit event records settlement confirmation reference |
| PendingPayment -> ReleasePending | Tenant-configured payment window ends unpaid | Hold window value comes from tenant configuration, value Unknown | Platform releases the binding | Audit event records unpaid release. The compartment goes to new requests |
| Assigned -> AwaitingPhysicalConfirmation | Calling process starts a deposit, access, checkout, or return leg | SM-CRED validates the presenter and SM-DOOR accepts the command | Platform issues the door command under SM-DOOR | Audit event records intent. The binding advances on hardware confirmation, never on command issue or acknowledgement |
| AwaitingPhysicalConfirmation -> ActiveConfirmed | Hardware reports match the bound compartment | Door state and occupancy reports name the assigned compartment and the expected direction of change | Sensors report; platform reconciles | Audit event records the match. The calling custody machine starts or closes custody per its own rules |
| ActiveConfirmed -> ReleasePending | Return, expiry, override, or inspection starts release | Release reason recorded: return confirmed, expiry, manual override, or inspection outcome | ACT-03, the holder, or platform expiry handling | Audit event records release start. The compartment frees on door and occupancy reports or an inspection record |
| ReleasePending -> Released | Door and occupancy reports show the release state, or an inspection record carries the outcome | Reports match the bound compartment, or ACT-03 recorded an inspection outcome where device reports fail | Sensors report; ACT-03 records inspection where needed | Audit event records release with reason. Holder notices go out under the calling process |
| Assigned -> Cancelled | Requester cancels before any door leg, or ACT-03 cancels a booking in error | No confirmed custody or rental access stands under the binding | ACT-04, ACT-05, or ACT-03 records the cancellation | Audit event records cancellation actor and reason |
| Assigned, Reserved, ActiveConfirmed -> Superseded | Manual override under BR-03 | Replacement compartment passes eligibility checks, reason recorded, affected holders notified | ACT-03 Site Manager | Audit event records the release record for the original, the new assignment with reason, and notices to affected users (FR-017 class). The original then follows ReleasePending to Released |
| Requested -> NoCompartmentAvailable | Eligibility checks find no suitable compartment | Size, maintenance, charging, security level, and device-accepted checks all recorded | Platform returns the outcome; ACT-03 reviews capacity | Audit event records the unmet request and offers the next closest zone where one exists |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| Device offline at assignment or door leg (EX-01) | Assigned or AwaitingPhysicalConfirmation | HeldOffline | Platform holds the assignment pending, offers a compartment behind a connected controller where one exists, alerts ACT-03. No offline door command issues under the fail-closed Proposed default. On reconnect, SM-DOOR reconciliation plus inspection records drive the next transition | Platform holds; ACT-03 receives alerts; ACT-10 restores device service |
| Wrong compartment opened (EX-02) | AwaitingPhysicalConfirmation | ExceptionHold | Platform blocks the completion record, keeps item state unchanged, alerts ACT-03 with assigned and opened compartment IDs. ACT-03 releases and reassigns under BR-03 or records an inspection outcome | ACT-03 Site Manager |
| Door jam or not closed (EX-03) | AwaitingPhysicalConfirmation | ExceptionHold | Platform blocks a second command to the door and opens a maintenance task under SM-MAINT. Fresh hardware confirmation after ACT-08 clearance moves the binding forward | ACT-08 Maintenance Technician |
| Occupancy mismatch (EX-04) | AwaitingPhysicalConfirmation or ActiveConfirmed | ExceptionHold | Platform freezes the binding and the affected custody or rental record, alerts ACT-03 (ACT-07 for evidence), requires an inspection record before release | ACT-03 records inspection |
| Duplicate request or command (EX-05) | Requested, Assigned, AwaitingPhysicalConfirmation | Unchanged state | Platform holds one active assignment per request correlation ID and rejects the duplicate. The controller rejects a duplicate door correlation ID under SM-DOOR | Platform and controller reject |
| Reservation or assignment expiry | Reserved | Lapsed | Window end lapses the hold with no door step. Day-use and hold-expiry bindings move through ReleasePending with timing values per Section 7 | Platform records lapse |
| Payment failure | PendingPayment | ReleasePending after the tenant window, or Assigned on provider confirmation | Platform never confirms a paid binding from request intent. Payment failure handling follows PROC-12 records | ACT-09 Finance Manager reviews settlement |
| Timeout with no hardware report | AwaitingPhysicalConfirmation | ExceptionHold via SM-DOOR DoorFault | The binding waits for a fresh command under a new correlation ID after fault clearance, or an inspection record | ACT-08 and ACT-03 |
| Power loss mid-cycle (EX-07) | AwaitingPhysicalConfirmation | HeldOffline, then ExceptionHold where reports contradict | Restore reports under SM-DOOR drive reconciliation. No step completes from pre-loss intent | ACT-10 and ACT-03 |

## 6. Terminal states

| State | Terminal for | Exit rule |
|---|---|---|
| Released | One binding record | No exit for the record. The compartment accepts a new binding under a new record |
| Lapsed | One reservation record | No exit |
| Cancelled | One request record | No exit |
| Superseded | The original binding in a manual override pair | No exit for the original record. The replacement binding lives under the new record |
| NoCompartmentAvailable | One request record | No exit. A later request starts a new record |

## 7. Open values

- Hold, reminder, grace, and auto-return timing for overdue items: Contradictory. One source line states 72 hours with grace. Another states 7 days under FR-028. Writers hard-code neither value. Owner: Domain Expert with Product Manager.
- Total assignment priority order across size, reservation, zone, charging, security level, and manual override: Assumption. Discovery states checks and states no total order (BR-02 note). Owner: Domain Expert with Product Manager.
- Pending-payment hold window: Unknown, tenant configuration owns the value. Owner: Product Owner with ACT-02 Tenant Admin policy.
- Reservation window length and subscriber reservation precedence detail: Unknown. Owner: Product Owner.
- Manual override limits on security-level assignments: Unknown. Owner: Domain Expert with Product Manager.
- Offline assignment offer rule where a connected compartment exists: Proposed default in Section 5. Owner: Security Engineer with System Architect.

## 8. Traceability

PROCESSES: PROC-04, PROC-06, PROC-07, PROC-08, PROC-11. RULES: BR-01 to BR-05, BR-12. JOURNEYS: UJ-02, UJ-03, UJ-05 in the [user journeys catalog](../../02-business-analysis/user-journeys.md). CROSS-LINKS: [SM-DOOR](compartment-door.md), [SM-PARCEL](parcel-custody.md), [SM-RENTAL](rental-lifecycle.md), [SM-EVIDENCE](evidence-custody.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
