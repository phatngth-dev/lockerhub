---
id: HW-LIFECYCLE
title: LockSys Device Lifecycle and Provisioning
status: draft
owner: A10-iot-hardware-architect
reviewers:
  - A7-dotnet-backend-architect
  - A11-messaging-integration-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "01649d2a3984326064fc218e0728693e567e5863"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 42010
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Device Lifecycle and Provisioning (HW-LIFECYCLE)

Owner: A10-iot-hardware-architect. Reviewers: A7-dotnet-backend-architect, A11-messaging-integration-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim approval for zero lifecycle rows in this document. Writers claim validation for zero transitions and zero hardware capability for any model from this document.

Checker note for parallel writers: Phase 10 writers produce sibling documents in `docs/09-hardware/` in the same run. Writers link sibling documents by file name in this phase. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.

## 1. Purpose and scope

A10 defines the device lifecycle from registration through provisioning test, binding, site acceptance, service, maintenance hold, replacement, ownership transfer, and decommissioning. Readers use this document to run one provisioning cycle, to name the actor and the evidence at each transition, and to close one binding with a secure reset and a tenant data purge.

Writers align each state and transition to [SM-DEVICE](../03-domain/state-machines/device-lifecycle.md) and claim zero new state names. Writers take the door evidence rule from [SM-DOOR](../03-domain/state-machines/compartment-door.md), the track separation rule from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md), the enrolment and revocation duties from DEV-001, DEV-002, DEV-010, and DEV-017 in the [interface and device requirements catalog](../04-requirements/interface-and-device-requirements.md), and the crossing duties from BC-06 and BC-07 in the [integration and trust boundaries](../05-architecture/integration-and-trust-boundaries.md). Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Scope in: lifecycle states, provisioning steps, profile record fields, replacement and ownership-transfer flows, decommissioning duties, secure reset and data wipe duties, verification per transition, and failure paths. Scope out: token, certificate, key custody, rotation, and revocation mechanics in [device identity and key management](device-identity-and-key-management.md); topology and layer duties in [device and controller architecture](device-and-controller-architecture.md); command envelopes, telemetry thresholds, offline behaviour, emergency access, and hardware test planning in sibling Phase 10 documents. Tenant data purge periods and legal hold mechanics sit with the [retention, deletion, and legal hold schedule](../07-data/retention-deletion-and-legal-hold.md).

## 2. Lifecycle states aligned to SM-DEVICE

Writers use the shorthand chain registered, provisioned, bound, AcceptedInService, maintenance hold, decommissioned in planning prose. Writers map the shorthand to the exact SM-DEVICE states in Table 1 and use the exact names in records, audits, and tests. Binding to one tenant, one facility, and one bank records at registration. Provisioning proves the bound device. Site acceptance by ACT-03 enables assignment.

### Table 1: State mapping and entry evidence

| SM-DEVICE state | Shorthand | Meaning | Evidence at entry |
|---|---|---|---|
| RegisteredUnprovisioned | Registered, bound | Identity binds to one tenant, one facility, and one bank. Credentials pending or issued, zero test passed | Binding audit event with controller ID, bank ID, and issuing actor: ACT-10 |
| ProvisioningPendingConfirmation | Provisioning | Test commands issued, hardware reports awaited | Test intent record with correlation IDs per test compartment |
| ProvisioningFailed | Test failed | Test cycle fails on mismatch, timeout, or offline state | Audit event with expected values and reported values |
| ProvisionedAwaitingAcceptance | Provisioned, bound | Test cycle passes on confirmation match | Hardware confirmation record with firmware version and matched door, occupancy, and telemetry reports |
| AcceptedInService | AcceptedInService | ACT-03 accepts the device. Assignment enables behind the controller | Acceptance audit event by ACT-03 on the office web surface |
| DegradedOffline | Offline branch | Heartbeat, telemetry, or command path stays lost past the recorded threshold | Offline audit event with last contact time. New door commands refuse, assignments hold |
| MaintenanceHold | Maintenance hold | A work order holds commands and assignment enablement | Hold record with the SM-MAINT work order reference |
| RestoredAwaitingReconciliation | Restore branch | Connectivity, repair, or power restores, and restore reports await reconciliation | Reconnect audit event with the in-flight step list |
| ReprovisioningPending | Reprovisioning | Firmware change or replacement controller repeats the test cycle | Change audit event with new controller ID or new firmware version |
| Decommissioned | Decommissioned | Device leaves the tenant and facility binding. Terminal for one binding record | Deregistration audit event, revocation record, and removal record or on-site removal verification |

Writers state two state rules:

- **Terminal rule.** Decommissioned ends one binding record with zero exit. A replacement controller or a transferred device takes a new binding record and repeats the full cycle from registration through acceptance.
- **Enablement rule.** The platform enables assignment behind a controller in AcceptedInService only. Each earlier state blocks assignment behind the controller.

## 3. Provisioning steps

ACT-10 Hardware Integrator runs each step. The controller and sensors report device facts. ACT-03 Site Manager accepts the proven device. Writers state each step as Proposed.

1. **Record the site structure.** ACT-10 confirms the bank and compartment records under the facility record process, one record per compartment behind the controller. The platform holds provisioning until the bank record exists.
2. **Enrol the identity.** ACT-10 registers the controller identity through the platform API or CLI under a device provisioning scope (IFR-018, DEV-002). The identity sibling document owns token issuance, single-use validation, key pair generation, certificate signing request handling, certificate issue, and certificate-to-record binding: [device identity and key management](device-identity-and-key-management.md). Writers state the enrolment control here in one sentence: the platform issues zero certificate to a reused token, and the enrolment service rejects each reuse attempt.
3. **Bind the device.** The platform binds the certificate identity to one tenant, one facility, and one bank. One controller binds to one bank at a time. The platform rejects a second binding for one controller ID and records the rejection (EX-05). Table 2 lists the profile record fields on the binding.
4. **Confirm the profile.** ACT-10 records each profile field from manufacturer evidence or records the field Unknown per unit. The platform stores each reported firmware version, controller revision, and supported schema version (DEV-010) and ties the profile to the reported revision. A field at Unknown blocks zero registration and blocks each test that needs the signal.
5. **Run the provisioning test cycle.** The platform issues test commands for one test compartment, door cycle, door state report, occupancy report, and telemetry publish with correlation IDs. Command issue and acknowledgement pass zero test. The cycle passes on a match of reported compartment, door state, and occupancy against the test intent (SM-DEVICE guard). ACT-10 observes the physical cycle on site.
6. **Accept into service.** ACT-03 reviews the confirmation record and accepts the device on the office web surface. The platform records acceptance and enables assignment to compartments behind the controller. Device registration, test administration, and site acceptance name three separate actors in the audit trail: ACT-10, the controller and sensors, and ACT-03.

### Table 2: Device profile record fields

| Field | Source of the value | Status rule |
|---|---|---|
| Manufacturer | Manufacturer evidence recorded by ACT-10 | Unknown per unit until the evidence record names the source |
| Model | Manufacturer evidence recorded by ACT-10 | Unknown per unit until the evidence record names the source |
| Controller revision | Controller report at enrolment and first connect (DEV-010), manufacturer evidence | Unknown per unit from the model mix. Writers invent zero revision value |
| Firmware version | Controller report at enrolment, first connect, and each change (DEV-010) | Unknown per unit until the controller reports the value. The payload support stays Unknown per model |
| Protocol and schema versions | Controller report and profile record (DEV-005, DEV-010) | Unknown per unit. Supported message forms stay Unknown per model |
| Sensor set: door resolution, latch sensor, occupancy presence and technology, tamper signal | Manufacturer evidence per model | Unknown per model. Absence of a signal states zero detection for the signal |
| Credential methods and key custody form | Manufacturer evidence with A12 review | Unknown per model. Detail sits in the identity sibling document |
| Store-and-forward behaviour | Manufacturer evidence per model | Unknown per model. Writers claim zero offline door authority |
| Evidence source and date per field | ACT-10 records the source label and date with the field | A field with zero source record stays Unknown |

## 4. Replacement flow

Writers model replacement as a new binding cycle, never as an edit to the live binding. ACT-10 runs the flow on a controller swap or records a firmware change into the same flow (SM-DEVICE ReprovisioningPending guards).

1. **Hold live records.** ACT-03 records a disposition or a transfer plan for each live assignment behind the bank before the swap. The platform suspends assignment enablement behind the device from the hold record.
2. **Register the replacement.** ACT-10 registers the new controller identity and binds the new certificate identity to the tenant, facility, and bank (Section 3, Steps 2 and 3). The identity sibling document owns credential revocation for the outgoing unit: [device identity and key management](device-identity-and-key-management.md). The platform writes the change audit event with the new controller ID or the new firmware version.
3. **Repeat the test cycle.** The platform repeats the provisioning test cycle on the changed device under the Step 5 guards. A match moves the binding to ProvisionedAwaitingAcceptance. A mismatch moves the binding to ProvisioningFailed under Section 7.
4. **Re-accept into service.** ACT-03 accepts the device into service on the office web surface. The platform resumes assignment enablement behind the controller.
5. **Close the outgoing binding.** ACT-10 deregisters the outgoing unit and completes the decommission steps in Section 6. Telemetry history stays under the outgoing binding record under the retention schedule. The outgoing door records end under SM-DOOR with zero migration into the new binding.

A firmware change on the seated controller follows Steps 2 to 4 with the controller ID unchanged and the firmware version changed. Writers claim zero in-service firmware authority from this flow. The update package form and the update path stay Unknown per model.

## 5. Ownership-transfer flow

Writers model a transfer between tenants, and a move between facilities under one tenant, as a close-and-reopen pair of binding records. A credential carries zero ownership. A successor tenant enrols a fresh identity in each case.

1. **Record the decision.** ACT-01 Platform Admin or ACT-03 Site Manager records the transfer decision per scope, with the source tenant or facility, the receiving tenant or facility, and the effective date. ACT-03 records the disposition of each live assignment, rental, and custody record before the transfer. Custody disposition ownership sits with the business process, zero with the device flow.
2. **Secure reset the outgoing unit.** ACT-10 or the tenant operator executes the secure reset and wipes tenant configuration data on the device under Section 6. The reset record names the actor, the unit, and the date. Reset capability per model stays Unknown until the profile record states the support.
3. **Decommission the outgoing binding.** The platform revokes the outgoing credential and writes the deregistration audit event (DEV-017). The broker denies publish and subscribe access under the revoked binding. A reconnect attempt with the revoked certificate fails authentication.
4. **Enrol the successor binding.** ACT-10 enrols a new identity under the receiving tenant and facility through Section 3, Steps 2 and 3. The platform issues a new one-time token and a new client certificate. The successor binding reuses zero token, zero certificate, and zero topic binding from the outgoing record.
5. **Prove and accept.** The successor binding completes the provisioning test cycle and the ACT-03 acceptance under the receiving tenant, Steps 5 and 6. The platform enables assignment behind the device under the receiving tenant only.
6. **Preserve history per owner.** Telemetry and audit history stay under the outgoing binding record under the retention schedule in Section 6. The receiving tenant gains zero access to outgoing tenant records through the transfer. Export and purge duties follow the retention schedule.

Writers state one transfer invariant: at no point does one binding record name two tenants, and at no point does a transferred unit hold a live credential under the outgoing tenant after the reset record lands.

## 6. Decommissioning, secure reset, and data wipe duties

ACT-10 deregisters the device. ACT-01 or ACT-03 records the decommission decision per scope: retirement, a mis-bound removal, a site closure, or a tenant closure. The platform writes the deregistration audit event and preserves telemetry history under retention (SM-DEVICE terminal row).

| Step | Duty holder | Act and record |
|---|---|---|
| 1. Record live-record dispositions | ACT-03 (ACT-01 for tenant closure scope) | Records a disposition or a transfer plan for each live record behind the device. The platform holds decommissioning until each disposition records |
| 2. Revoke the credential | Platform, identity duty owner | Revokes the controller credential. The broker denies access under the revoked binding (DEV-017). Revocation mechanics sit in the identity sibling document |
| 3. Secure reset on the device | ACT-10 or the tenant operator on site | Executes the manufacturer reset form where the profile states one: removes tenant configuration, device credentials and keys, and cached holder and credential data held on the unit. Reset and wipe capability per model stays Unknown. The actor records a reset record with unit, actor, actions taken, and date |
| 4. Confirm cessation or record removal | Platform with ACT-10 | Confirms telemetry cessation for a reachable unit. For an unreachable unit, ACT-10 records an on-site removal verification and the platform flags history truncated at last contact |
| 5. Purge tenant data per schedule | Platform under the retention owner (A13) | Purges or archives tenant-scoped device data per the [retention, deletion, and legal hold schedule](../07-data/retention-deletion-and-legal-hold.md). Writers state zero period value in this document. Each period stays Unknown pending the schedule owner |
| 6. Preserve the binding history | Platform | Preserves device, firmware, test, acceptance, and telemetry history under the device retention schedule. A replacement unit takes a new binding record |

Writers state two decommission rules:

- **Duty split.** The platform owns revocation, broker denial, audit, and purge scheduling. ACT-10 and the tenant operator own the on-device reset, the wipe, and the physical removal. Zero duty holder substitutes for another holder record.
- **Unreachable rule.** Writers claim zero remote wipe for an unreachable unit. The on-site removal verification record closes the binding, and the device record carries the truncated history flag until ACT-10 records physical custody with a completed reset.

## 7. Verification per transition

Writers assign each transition one verifying actor and one evidence set. The platform records acceptance on evidence matches, never on command issue.

| Transition | Verifying actor | Evidence required | Record written |
|---|---|---|---|
| RegisteredUnprovisioned to ProvisioningPendingConfirmation | ACT-10 starts, platform checks guards | Bank and compartment records exist. Profile references known or recorded Unknown. Credentials issued | Binding and test intent audit event with correlation IDs |
| ProvisioningPendingConfirmation to ProvisionedAwaitingAcceptance | Controller and sensors report, platform reconciles | Door cycle on the test compartment, door state report match, occupancy report match, telemetry publish. Reported compartment equals the test compartment | Confirmation audit event with firmware version and report identifiers |
| ProvisioningFailed to RegisteredUnprovisioned | ACT-10 | Correction record with actor, fault corrected, and reason: binding, firmware, or profile fault | Correction audit event. A fresh test cycle follows |
| ProvisionedAwaitingAcceptance to AcceptedInService | ACT-03 | Confirmation match on record and telemetry ingestion running | Acceptance audit event. Assignment enablement starts |
| AcceptedInService to DegradedOffline | Telemetry monitor detects, ACT-03 receives the alert | Heartbeat, telemetry, or command path loss past the threshold. Threshold value Unknown | Offline audit event with last contact time |
| DegradedOffline to RestoredAwaitingReconciliation | ACT-10 restores service, controller reports | Connectivity or power restore with the restore report pending per compartment | Reconnect audit event with the in-flight step list |
| RestoredAwaitingReconciliation to AcceptedInService | ACT-10 and ACT-03 | Door state, occupancy, and last command outcome accounted per step, or ACT-03 inspection outcomes for contradictory steps | Reconciliation outcome per step: completed, reopened, or compensated |
| AcceptedInService to MaintenanceHold | ACT-08 records entry under ACT-03 assignment | SM-MAINT work order naming the device | Hold audit event |
| MaintenanceHold to RestoredAwaitingReconciliation | ACT-08 and ACT-03 | Repair complete with test readings. SM-MAINT verification passed or ACT-03 accepted on-site verification | Return-path audit event, then reconciliation |
| AcceptedInService to ReprovisioningPending | ACT-10 | Firmware change applied or replacement controller registered with a new controller ID | Change audit event with new version references |
| ReprovisioningPending to ProvisionedAwaitingAcceptance | Controller and sensors report, platform reconciles | Repeated test cycle reports match under the first-cycle guards | Reprovision confirmation audit event |
| Active states to Decommissioned | ACT-10 deregisters, ACT-01 or ACT-03 records the decision | Live-record dispositions on record. Telemetry cessation confirmed or on-site removal verification recorded | Deregistration, revocation, and removal audit events |

## 8. Failure paths

| Failure | From and to | Platform response | Accountable actor |
|---|---|---|---|
| Provisioning test cycle fail on value mismatch | ProvisioningPendingConfirmation to ProvisioningFailed | The platform records expected values and reported values, holds acceptance, and blocks assignment behind the controller. ACT-10 corrects the binding, firmware, or profile fault and moves the binding to RegisteredUnprovisioned for a fresh cycle | ACT-10 |
| Provisioning test cycle fail with the device offline at test time (EX-01 pattern) | ProvisioningPendingConfirmation to ProvisioningFailed | The platform holds the device provisioning-pending, alerts ACT-03, and blocks assignment. ACT-10 repeats the test after restore | ACT-10, ACT-03 receives alerts |
| Binding mismatch: reported compartment, profile values, or version values differ from enrolment | ProvisioningPendingConfirmation or ReprovisioningPending to ProvisioningFailed | The platform records both expected and reported values in the audit event and holds acceptance. ACT-10 corrects the enrolment or the profile record and repeats the cycle. A wrong-compartment door report during a test cycle blocks the completion record and alerts ACT-03 with both compartment IDs (SM-DOOR guard) | ACT-10, ACT-03 receives the alert |
| Firmware or protocol mismatch | ProvisioningPendingConfirmation or ReprovisioningPending to ProvisioningFailed | The platform records both versions and holds acceptance until ACT-10 corrects the firmware or the profile record | ACT-10 |
| Duplicate registration (EX-05 pattern) | RegisteredUnprovisioned unchanged, second binding rejected | The platform rejects a second binding for one controller ID and records the rejection | Platform rejects |
| Timeout with no controller report | ProvisioningPendingConfirmation to ProvisioningFailed, or service states to DegradedOffline | Timeout values stay Unknown. The platform detects, alerts ACT-03, and blocks a second command to the affected door under SM-DOOR | Platform detects, ACT-03 receives alerts |
| Power loss during test or service (EX-07 pattern) | ProvisioningPendingConfirmation to ProvisioningFailed, or AcceptedInService through restore to RestoredAwaitingReconciliation | On restore, the controller reports door state, occupancy, and last command outcome. The platform reconciles each in-flight step and replays zero door command on platform motion | ACT-10 and ACT-03 |
| Mis-bound controller discovered in service | AcceptedInService to Decommissioned, reason MisboundRemoved | ACT-10 deregisters the mis-bound controller, records removal, rebinds the correct controller, and repeats the full provisioning cycle. Telemetry history stays under the removed record | ACT-10 |
| Reset or wipe unsupported on the model at decommission | Active states to Decommissioned with a duty exception | ACT-10 records the unsupported capability in the reset record, removes the unit from tenant custody on site, and routes the residual data risk to ACT-11 review. The platform completes revocation regardless of the on-device outcome | ACT-10, ACT-11 reviews |

## 9. Open values carried by this document

| # | Value or decision | Status | Owner role |
|---|---|---|---|
| 1 | Manufacturer, model, revision, firmware, protocol, sensor set, and credential methods per unit | Unknown per unit until a profile record states each field with a source | A10 with ACT-10, A12 for credential rows |
| 2 | Provisioning test timeout window and command acknowledgement deadline | Unknown | A10 with A11 |
| 3 | Heartbeat and offline thresholds per device class, and assignment withdrawal timing | Unknown. Tenant policy owns the withdrawal value | A10 with tenant policy |
| 4 | Secure reset and data wipe capability and form per model | Unknown per model | A10 with ACT-10 |
| 5 | Retention periods for device, test, acceptance, and telemetry history | Unknown (BR-21) | A13 Privacy and Compliance Specialist |
| 6 | Transfer approval policy and authorizer list per tenant | Unknown per tenant | A12 with the tenant administrator role |
| 7 | Certificate expiry periods, rotation windows, and revocation propagation timing | Unknown | A10 with A12. Detail sits in the identity sibling document |

## 10. Traceability

Writers trace each state and transition to SM-DEVICE Sections 3 to 6 in [device lifecycle](../03-domain/state-machines/device-lifecycle.md), each door evidence guard to [SM-DOOR](../03-domain/state-machines/compartment-door.md), each enrolment and revocation duty to DEV-002 and DEV-017, each version-reporting duty to DEV-010, and each acceptance guard to IFR-018 in the [interface and device requirements catalog](../04-requirements/interface-and-device-requirements.md). Writers trace the provisioning test rule to PROC-03 and the decommission data duties to the [retention, deletion, and legal hold schedule](../07-data/retention-deletion-and-legal-hold.md). Writers claim zero implementation, zero test execution, and zero hardware validation from a citation.

## 11. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A10-iot-hardware-architect | Initial Phase 10 draft: SM-DEVICE-aligned states, provisioning steps, profile record fields, replacement and ownership-transfer flows, decommission and secure reset duties, verification per transition, and failure paths | |
