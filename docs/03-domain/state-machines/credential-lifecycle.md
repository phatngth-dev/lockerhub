---
id: SM-CRED
title: LockSys Credential Lifecycle State Machine (SM-CRED)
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

# LockSys Credential Lifecycle State Machine (SM-CRED)

Owner: A6-domain-module-architect. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim validation for zero transitions in this machine.

## 1. Purpose and scope

SM-CRED tracks one physical access credential from issue through activation, use, lockout, expiry, discharge, and revocation. A valid presentation authorizes a door command request. A valid presentation completes no custody, rental, or return step. Hardware confirmation under SM-DOOR completes the physical step, and SM-CRED discharges a single-use credential at confirmed retrieval. PROC-09 in the [business process catalog](../../02-business-analysis/business-process-catalog.md) drives this machine. BR-13 to BR-17 in the [business rules catalog](../../02-business-analysis/business-rules-catalog.md) supply the credential rules. Credential types in scope: PIN, QR or JWT token, RFID badge, biometric presentation where a device profile supports the type, and guest pass. Writers hold supported types per device model as Unknown (BR-18, BR-19 notes).

## 2. Aggregate owned

| Item | Record |
|---|---|
| Aggregate root | Access credential record, one per issued credential instance |
| Owning module | MOD-04 [Access Credentials](../../05-projects/locksys/modules/access-credentials.md), support from MOD-13 [Identity and Users](../../05-projects/locksys/modules/identity-users.md) and MOD-02 |
| SM-CRED owns | Holder binding, tenant scope, compartment scope, expiry or use-count rule, failure counter, lockout state, revocation record |
| SM-CRED does not own | Holder identity registration and sign-in roles (MOD-13), assignment binding (SM-ASSIGN), door actuation confirmation (SM-DOOR), custody outcomes in SM-PARCEL, SM-RENTAL, SM-EVIDENCE, SM-KEY, SM-ITASSET |

## 3. States

| State | Meaning | Digital track | Physical track |
|---|---|---|---|
| IssuedInactive | Issuer created the credential bound to one holder, one tenant, and one assignment or scope | Issuance logged with issuer, type, scope, and expiry rule (BR-13) | No reader event yet |
| Active | Holder activated the credential, presentations accepted for validation | Activation time and holder confirmation recorded | Reader presents the credential at the surface |
| PresentedAwaitingOutcome | Presentation validated in software, door leg pending under SM-DOOR | Authorization intent recorded, use not discharged | Door outcome unconfirmed |
| LockedOut | Failure counter reached the lockout threshold | Access denied, lockout window running (BR-15) | No door command issues |
| LostReported | Holder or ACT-12 reported the credential lost, revocation action pending | Loss report recorded with reporter and time | Credential media out of holder control |
| Revoked | Credential invalidated in the platform record, sessions terminated | Revocation logged, no reactivation path (BR-14) | Presentations rejected at every surface |
| Expired | Expiry time passed under the stated expiry rule | Credential closed at the recorded time | Presentations rejected |
| Discharged | Single-use credential consumed by a hardware-confirmed retrieval | Use count satisfied at confirmation, never at presentation | Retrieval confirmed under SM-DOOR |

## 4. Transitions

| From -> To | Trigger/event | Guard | Actor | Side effects and audit |
|---|---|---|---|---|
| IssuedInactive -> Active | Holder confirms identity and activates the credential | Holder identity matches the binding, tenant policy allows the credential type, credential unexpired | Holder activates at the recipient surface or kiosk; issuer recorded at issue time | Audit event records activation time and confirmation. Guest pass issuance additionally notifies the host and logs scope to one locker (FR-023 class, BR-17) |
| IssuedInactive -> Expired | Expiry rule time passes before activation | Expiry rule recorded at issue | Platform expires the credential | Audit event records expiry. No activation path remains |
| Active -> PresentedAwaitingOutcome | Holder presents the credential and software validation passes | Type-specific proof passes, assignment match holds, credential unexpired and unlocked, device path reaches the platform record (BR-16) | Holder presents; platform validates and issues the door command under SM-DOOR | Audit event records presentation and validation. Success resets the failure counter (BR-15). The credential stays undischarged pending hardware outcome |
| PresentedAwaitingOutcome -> Active | Hardware outcome confirms an access leg, for a multi-use credential | SM-DOOR records matched door and occupancy reports for the leg | Sensors report; platform reconciles | Audit event records the confirmed access leg. Multi-use credentials return to Active for the next presentation |
| PresentedAwaitingOutcome -> Discharged | Hardware outcome confirms retrieval under a single-use credential | Retrieval reports match the assignment under the calling custody machine | Sensors report; platform reconciles | Audit event records discharge. The platform discharges use on confirmed retrieval, not on presentation (PROC-05 rule) |
| PresentedAwaitingOutcome -> Active | Hardware outcome fails, aborts, or times out | SM-DOOR records DoorFault, abort, or timeout for the leg | Sensors and controller report | Audit event records the failed leg. Single-use credentials stay undischarged and Active where the calling process keeps the step open, per that process outage handling |
| Active -> LockedOut | Fifth failed presentation arrives inside the counter window | Counter rule per BR-15: 5 failures lock the credential for 30 minutes | Platform applies lockout | Audit event records lockout. Alerts go to the issuer and ACT-12 Support Agent |
| LockedOut -> Active | Lockout window ends | Window expiry recorded. Counter value after window expiry stays Unknown per Section 7 | Platform returns the credential to Active | Audit event records lockout expiry. A successful presentation resets the counter |
| Active or LockedOut -> Revoked | Tenth failed presentation arrives, or an authorized revoker acts | Counter rule per BR-15: 10 failures revoke. Manual revocation by the issuer or ACT-01 Platform Admin | Platform revokes on counter; ACT-01 or the issuer revokes manually | Audit event records revocation. Active sessions terminate at once. No reactivation path exists (BR-14) |
| Active -> LostReported | Holder or ACT-12 reports the loss | Report recorded with channel, reporter, and time | Holder or ACT-12 Support Agent reports | Audit event records the loss report. A replacement path revokes this credential first (Section 5) |
| LostReported -> Revoked | Revocation executed after the loss report | Revoker authority recorded | ACT-01 or the issuer executes revocation | Audit event records revocation. A replacement credential issues as a new record under ACT-03 approval where the assignment stays live |
| Active -> Expired | Expiry time passes, or a multi-use credential reaches a stated use-count limit by confirmed legs | Expiry rule recorded at issue | Platform expires the credential | Audit event records expiry and final use count |
| Active -> Revoked | Issuer, ACT-01, or tenant policy revokes for security cause | Reason recorded | ACT-01, ACT-02 Tenant Admin, or the issuing custodian per scope | Audit event records revocation with reason. ACT-11 receives revocation records for evidence scope |

## 5. Failure transitions

| Failure | From | To | Response | Actor |
|---|---|---|---|---|
| Failed presentation (EX-06) | Active | Active with counter incremented, or LockedOut at the fifth failure, or Revoked at the tenth | Platform denies the attempt, increments the failure counter, applies BR-15 thresholds, alerts the issuer, ACT-12, and ACT-11 for evidence scope. Success resets the counter | Platform counts; ACT-12 supports recovery |
| Identity mismatch at activation | IssuedInactive | IssuedInactive unchanged, activation blocked | Platform blocks activation, records the mismatch, routes the holder to ACT-12 support | Platform blocks; ACT-12 supports |
| Duplicate presentation after discharge (EX-05) | Discharged | Discharged unchanged | Platform rejects the presentation as a discharged credential and records the attempt. No door command issues | Platform rejects |
| Duplicate presentation during a pending leg (EX-05) | PresentedAwaitingOutcome | PresentedAwaitingOutcome unchanged | Platform rejects a second door command for the same leg under the SM-DOOR correlation rule. One confirmed leg stands | Platform and controller reject |
| Stale or expired presentation (EX-05) | Active | Active unchanged with denial recorded, or Expired where the expiry rule fired | Platform rejects expired credentials and expired door commands. Expiry closes the credential at the recorded time | Platform rejects |
| Offline presentation (EX-01) | Active | Active unchanged, attempt recorded as denied offline | No offline credential limit holds approval in this catalog (BR-16). The platform issues no door command on a cached credential without platform validation under the fail-closed Proposed default. The device records the attempt where the profile supports local logging | Platform denies; Security Engineer owns the ruling |
| Lost credential (EX-06 class) | Active | LostReported, then Revoked | Revocation precedes any replacement issue. The replacement takes a new credential record. Support handling follows PROC-09 support steps with ACT-03 approval where the assignment stays live | ACT-12 and ACT-03 |
| Reader or biometric capture failure | Active | Active with counter handling per failure type | Platform denies the attempt and counts the failure where the failure is a presentation failure. Biometric template storage location stays Unknown pending the security decision, and writers assume no raw biometric storage in the platform | Platform denies |
| Door leg failure after validation (EX-02, EX-03, EX-04) | PresentedAwaitingOutcome | Active, or unchanged pending state per calling process | The credential does not discharge. The calling process records the fault under SM-DOOR and its own machine. A valid credential with no hardware confirmation completes no custody or rental step | Platform records; ACT-03 handles site faults |

## 6. Terminal states

| State | Terminal for | Exit rule |
|---|---|---|
| Revoked | One credential record | No exit. BR-14: the platform reactivates no credential. A replacement is a new record with a new identity |
| Expired | One credential record | No exit. A fresh issue creates a new record |
| Discharged | One single-use credential record | No exit. A second pickup under the same assignment needs a fresh credential issue |

## 7. Open values

- Offline presentation acceptance limit and cached validation rule: Unknown (BR-16). Owner: Compliance Officer (A13) with Security Engineer.
- Guest pass duration: Unknown, tenant configuration owns the value (BR-17). Owner: Compliance Officer (A13).
- Failure counter value after lockout window expiry: Unknown. Owner: Compliance Officer (A13).
- Failure counting window for the 5 and 10 thresholds: Unknown beyond the staged counts in BR-15. Owner: Compliance Officer (A13).
- Biometric template storage location and processing model: Unknown. Owner: Compliance Officer (A13) with Security Engineer. Writers assume no raw biometric storage in the platform pending that decision.
- Supported credential types per device model and firmware: Unknown. Owner: A10-iot-hardware-architect through the device profile record.
- Clock skew tolerance for expiry checks at readers: Unknown. Owner: A10-iot-hardware-architect with A12-security-architect.

## 8. Traceability

PROCESSES: PROC-09, and the access legs of PROC-04 to PROC-08. RULES: BR-13 to BR-17, BR-19, BR-20, BR-25. JOURNEYS: UJ-02, UJ-03, UJ-05 in the [user journeys catalog](../../02-business-analysis/user-journeys.md). REQUIREMENT ANCHORS: FR-018 to FR-024 class. CROSS-LINKS: [SM-DOOR](compartment-door.md), [SM-ASSIGN](assignment-reservation.md), [SM-PARCEL](parcel-custody.md), [SM-EVIDENCE](evidence-custody.md). Writers record sources in words. Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.
