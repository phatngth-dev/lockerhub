---
id: SM-INDEX
title: LockSys State Machine Index (SM-INDEX)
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

# LockSys State Machine Index (SM-INDEX)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero machines in this index.

## 1. Purpose and scope

SM-INDEX lists the ten Phase 03 state machines in `docs/03-domain/state-machines/`, names the owning module for each machine, and links the machines to each other. Readers start here and open the machine file for the aggregate under study. Each machine file states purpose, aggregate owned, states with digital and physical tracks, transitions with guards and actors, failure transitions, terminal states, and open values. PROC-01 to PROC-13 and EX-01 to EX-10 in the [business process catalog](../../02-business-analysis/business-process-catalog.md), UJ-01 to UJ-05 in the [user journeys catalog](../../02-business-analysis/user-journeys.md), and BR-01 to BR-26 in the [business rules catalog](../../02-business-analysis/business-rules-catalog.md) supply the process, journey, and rule anchors for the machines.

## 2. Machine catalog

| ID | Machine file | Aggregate owned | Owning module | Supporting modules | Processes | Terminal states |
|---|---|---|---|---|---|---|
| SM-DOOR | [compartment-door.md](compartment-door.md) | Compartment door record: door state, lock command state, occupancy reading, tamper flag | MOD-02 [Facilities](../../05-projects/locksys/modules/facilities.md) | MOD-11, MOD-04 | PROC-03 to PROC-11 | Decommissioned (door record under a retired device binding) |
| SM-ASSIGN | [assignment-reservation.md](assignment-reservation.md) | Assignment record and reservation hold | MOD-03 [Assignment Engine](../../05-projects/locksys/modules/assignment-engine.md) | MOD-02 | PROC-04, PROC-06, PROC-07, PROC-08, PROC-11 | Released, Lapsed, Cancelled, Superseded, NoCompartmentAvailable |
| SM-PARCEL | [parcel-custody.md](parcel-custody.md) | Parcel record | MOD-05 [Parcels](../../05-projects/locksys/modules/parcels.md) | MOD-03, MOD-04, MOD-12 | PROC-04, PROC-05, PROC-08, PROC-11 | PickedUp, ReturnedToSender, CancelledBeforeDeposit |
| SM-RENTAL | [rental-lifecycle.md](rental-lifecycle.md) | Rental record, one per term | MOD-09 [Rentals](../../05-projects/locksys/modules/rentals.md) | MOD-15, MOD-10, MOD-03 | PROC-06, PROC-08, PROC-12 | EndedReleased, CancelledBeforeStart |
| SM-CRED | [credential-lifecycle.md](credential-lifecycle.md) | Access credential record | MOD-04 [Access Credentials](../../05-projects/locksys/modules/access-credentials.md) | MOD-13, MOD-02 | PROC-09 and access legs of PROC-04 to PROC-08 | Revoked, Expired, Discharged |
| SM-MAINT | [maintenance-workorder.md](maintenance-workorder.md) | Maintenance work order record | MOD-11 [Maintenance](../../05-projects/locksys/modules/maintenance.md) | MOD-02, MOD-06 | PROC-10, PROC-11 | Closed, Cancelled |
| SM-DEVICE | [device-lifecycle.md](device-lifecycle.md) | Device registration and binding record | MOD-02 [Facilities](../../05-projects/locksys/modules/facilities.md) | MOD-11 | PROC-02, PROC-03, PROC-11, PROC-13 | Decommissioned |
| SM-EVIDENCE | [evidence-custody.md](evidence-custody.md) | Evidence item record with append-only custody chain | MOD-07 [Evidence](../../05-projects/locksys/modules/evidence.md) | MOD-03, MOD-04, MOD-12 | PROC-07, PROC-08, PROC-11 | Released (locker custody leg), Disposed (item record) |
| SM-KEY | [key-custody.md](key-custody.md) | Key record with one loan record per checkout cycle | MOD-08 [Keys](../../05-projects/locksys/modules/keys.md) | MOD-03, MOD-04 | PROC-07, PROC-08, PROC-11 | RetiredFromService; ReturnedAvailable ends one loan cycle |
| SM-ITASSET | [itasset-custody.md](itasset-custody.md) | IT asset record with one loan custody record per checkout cycle | MOD-06 [IT Assets](../../05-projects/locksys/modules/it-assets.md) | MOD-03, MOD-04, MOD-11, MOD-14 | PROC-07, PROC-08, PROC-11 | RetiredDisposed; CheckedInAvailable ends one loan cycle |

## 3. Reading rules

- Software intent completes no physical step. A door command, a device acknowledgement, a credential presentation, a payment bind request, an export request, and a repair completion record each leave the calling machine in a pending state. Hardware confirmation, provider confirmation, or a named inspector record completes the step per the owning machine file. BR-19 and BR-20 in the [business rules catalog](../../02-business-analysis/business-rules-catalog.md) state the door half of the rule.
- Reservation, assignment, occupancy, access authorization, door actuation, item custody, and pickup completion stay distinct states in distinct machines. No machine file equates two of the concepts.
- Custody machines stay separate files with distinct terminal and retention semantics (BR-06): SM-PARCEL closes on PickedUp or ReturnedToSender under a parcel schedule. SM-RENTAL closes on EndedReleased with settlement handoff to PROC-12. SM-KEY ends a loan at ReturnedAvailable and retires at RetiredFromService under a key schedule. SM-ITASSET ends a loan at CheckedInAvailable and retires at RetiredDisposed under an asset schedule with no tamper-evident chain claim. SM-EVIDENCE closes locker custody at Released, keeps the chain exportable until the retention schedule authorizes disposal, and takes Disposed as the item terminal.
- Offline paths follow the fail-closed Proposed default in each machine: no cached credential opens a door without platform validation, no offline deposit, checkout, check-in, or custody confirmation issues from intent alone, and offline devices hold assignments pending under SM-ASSIGN. The Security Engineer with the System Architect owns the offline ruling. BR-16 carries the credential half of the default.
- Failure handling routes through EX-01 to EX-10 in the [business process catalog](../../02-business-analysis/business-process-catalog.md). Each machine file states timeout, jam, mismatch, expiry, offline, and duplicate handling for the aggregates in scope.

## 4. Cross-machine call map

| Caller machine | Calls | Confirmation that returns control |
|---|---|---|
| SM-PARCEL, SM-RENTAL, SM-EVIDENCE, SM-KEY, SM-ITASSET | SM-ASSIGN for a compartment binding, SM-CRED for presenter validation, SM-DOOR for the door leg | SM-DOOR hardware reports matched to the assigned compartment, then the caller appends the custody, rental, or loan event |
| SM-ASSIGN | SM-DOOR for door state at release, SM-DEVICE for AcceptedInService enablement | Fresh door and occupancy reports, or an ACT-03 inspection record where device reports fail |
| SM-CRED | SM-DOOR outcome for discharge of single-use credentials | Confirmed retrieval reports from the calling custody machine leg |
| SM-MAINT | SM-DOOR for technician test commands, SM-DEVICE for maintenance hold and restore | Post-repair hardware readings plus ACT-03 verification before return to service |
| SM-DEVICE | SM-DOOR for the provisioning test cycle | Door state, occupancy, and telemetry reports matching test intent, then ACT-03 acceptance |
| Any custody machine | SM-MAINT for door faults, damage, and mismatch repair | Repair test readings and owning-machine inspection records |
| SM-EVIDENCE | SM-MAINT under ACT-07 visibility for evidence bank faults | Fault reference in the custody chain plus inspection disposition |

## 5. Consolidated open values

| Value | Status | Owner |
|---|---|---|
| Parcel hold, reminder, grace, and auto-return timing: 72 hours with grace against 7 days (FR-028) | Contradictory. Writers hard-code neither value | Domain Expert with Product Manager |
| Rental grace, renewal windows, and failed renewal timing | Unknown, tenant policy | Finance Lead with Product Owner |
| Metering start trigger at payment bind against confirmed rental start | Unknown, tension between PROC-06 step 2 and BR-24 | Finance Lead with Domain Expert |
| Pending-payment hold window and reservation window lengths | Unknown, tenant configuration | Product Owner |
| Total assignment priority order | Assumption. Discovery states checks and states no total order | Domain Expert with Product Manager |
| Manual override limits on security-level assignments | Unknown | Domain Expert with Product Manager |
| Offline credential acceptance and offline confirmation rules | Unknown. Fail-closed Proposed default in each machine | Security Engineer with System Architect; Compliance Officer (A13) for BR-16 |
| Guest pass duration | Unknown, tenant configuration (BR-17) | Compliance Officer (A13) |
| Lockout counter after window expiry and failure counting window | Unknown beyond the BR-15 counts of 5 and 10 | Compliance Officer (A13) |
| Battery check subject for the 80 percent rule and battery reporting per model | Unknown | Domain Expert with A10-iot-hardware-architect |
| Door state, occupancy, jam detection, and store-and-forward capability per model and firmware | Unknown | A10-iot-hardware-architect |
| Device offline thresholds, command timeouts, and clock skew tolerance | Unknown | A10-iot-hardware-architect with A12-security-architect |
| Dual-control requirement for emergency opening: BR-23 two-person policy against the PROC-11 open decision | Contradictory pending a ruling | Information Security Lead with ACT-11 reviewer |
| Retention periods per record class, legal hold process, and evidence disposal timing | Unknown (BR-21, BR-22) | Privacy and Compliance Specialist (A13) |
| Preventive maintenance triggers, auto work order enable rule, and missed window thresholds | Unknown | A10-iot-hardware-architect with Product Owner |
| ACT-08 on-site surface | Unknown | Business Analyst with Domain Expert |

## 6. Traceability

PROCESSES: PROC-01 to PROC-13 across the machine files, with PROC-01 onboarding context in SM-DEVICE and SM-CRED tenant scope handling. RULES: BR-01 to BR-26 across the machine files. JOURNEYS: UJ-01 to UJ-05 across the machine files in the [user journeys catalog](../../02-business-analysis/user-journeys.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the index Proposed and claim validation for zero machines.

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
