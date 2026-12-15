---
id: UG-INTEGRATOR
title: LockSys Hardware Integrator Guide (UG-INTEGRATOR)
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A8-frontend-accessibility-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "63fc369c2c6f3a45f349abeb5e719f0576be693e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 26514:2022
  - ISO/IEC/IEEE 15289
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Hardware Integrator Guide (UG-INTEGRATOR)

Status: Proposed. No live LockSys system backs the steps in this guide. Writers claim zero implementation evidence, zero test results, zero hardware validation, and zero approvals from this guide. The A18 Technical Documentation Engineer owns this guide with A8 frontend and accessibility input. The A8 Frontend and Accessibility Architect, the A12 Security Architect, and the A0 Documentation Architect review this guide.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial and support documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this guide.

## 1. Who this guide serves and duties in brief

The Hardware Integrator (ACT-10) uses this guide to register a controller, bind the controller to one tenant, one facility, and one bank, prove the binding through a provisioning test cycle, support site acceptance, report firmware and protocol versions, integrate the gateway and partner legs within granted scopes, and hand over a decommissioned unit with a closed record set. The Site Manager (ACT-03) accepts each proven device into service. The platform enrols identities, binds certificates, issues test intent, reconciles reports, and writes audit events.

Writers take lifecycle states and provisioning steps from the [device lifecycle and provisioning document](../09-hardware/device-lifecycle-and-provisioning.md) (HW-LIFECYCLE) and SM-DEVICE. Writers take enrolment and revocation mechanics from [device identity and key management](../09-hardware/device-identity-and-key-management.md) (HW-IDENTITY). Writers take interface duties from IFR-001 to IFR-022 and DEV-001 to DEV-017 in the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT). Writers take per-surface authentication, tenant propagation, and idempotency rules from the [authentication and idempotency standard](../08-interfaces/authentication-and-idempotency.md) (API-AUTHIDEM). Writers take trust zone and boundary duties from the [security architecture](../12-security/security-architecture.md) (SEC-ARCH) and the [integration and trust boundaries document](../05-architecture/integration-and-trust-boundaries.md) (ARCH-TRUST). Writers take the vendor evidence bar from the [consultant and vendor engagement plan](../00-governance/consultant-and-vendor-engagement-plan.md) (GOV-CONSULT).

**Duty split.** ACT-10 runs registration, profile confirmation, the test cycle observation, replacement, and on-device reset duties. ACT-03 accepts the device and verifies return to service. The platform owns credential issuance and revocation, broker denial, reconciliation, and audit writes. Zero duty holder substitutes for another holder record (HW-LIFECYCLE Section 6).

## 2. Onboard a device

Writers state each step as Proposed. Run the steps in order. Record the actor and the evidence at each step.

1. **Record the site structure.** Confirm the bank record and one compartment record per compartment behind the controller under the facility record process. The platform holds provisioning until the bank record exists.
2. **Enrol the identity.** Register the controller identity through the platform API or CLI under a device provisioning scope (IFR-018, DEV-002). The platform issues a one-time provisioning token for one enrolment attempt. The enrolment service burns the token at certificate issue and binds the certificate to the controller record. The platform issues zero certificate to a reused token. HW-IDENTITY owns key pair generation, certificate signing request handling, certificate issue, and certificate-to-record binding detail.
3. **Bind the device.** The platform binds the certificate identity to one tenant, one facility, and one bank. One controller binds to one bank at a time. The platform rejects a second binding for one controller ID and records the rejection (EX-05). The binding audit event names controller ID, bank ID, and issuing actor ACT-10.
4. **Confirm the profile record.** Record each field in Table 1 from manufacturer evidence or record the field Unknown per unit. The platform ties the profile to each reported firmware version, controller revision, and supported schema version (DEV-010). A field at Unknown blocks zero registration. A field at Unknown blocks each test that needs the signal for that test element.
5. **Run the provisioning test cycle.** Complete Section 3 on one test compartment with ACT-10 present on site.
6. **Accept into service.** ACT-03 reviews the confirmation record and accepts the device on the office web surface. The platform records the acceptance audit event and enables assignment behind the controller. Registration, test administration, and site acceptance name three separate actors in the audit trail: ACT-10, the controller and sensors, and ACT-03.

**Enablement rule.** The platform enables assignment behind a controller in AcceptedInService (SM-DEVICE) only. Each earlier state blocks assignment behind the controller. Command issue and acknowledgement pass zero provisioning test element at each step.

## 3. Run the provisioning test cycle (SM-DEVICE)

**Table 1: Test cycle states and records**

| SM-DEVICE state | Entry evidence | Integrator duty |
|---|---|---|
| RegisteredUnprovisioned | Binding audit event with controller ID, bank ID, and issuing actor ACT-10. Zero test passed | Confirm bank and compartment records and profile references. Record each Unknown field with a source label or an Unknown marker |
| ProvisioningPendingConfirmation | Test intent record with correlation IDs per test compartment | Observe the physical door cycle on site. Record expected compartment, door state, and occupancy from the test intent |
| ProvisioningFailed | Audit event with expected values and reported values | Correct the binding, firmware, or profile fault. Record actor, fault corrected, and reason. Return the binding to RegisteredUnprovisioned for a fresh cycle |
| ProvisionedAwaitingAcceptance | Hardware confirmation record with firmware version and matched door, occupancy, and telemetry reports | Hand the confirmation record to ACT-03 for acceptance under Section 2 step 6 |
| AcceptedInService | Acceptance audit event by ACT-03 on the office web surface | Confirm assignment enablement behind the controller. Report each later fault through the site record |

Test cycle contents per attempt: one test compartment, one door cycle, one door state report, one occupancy report, and one telemetry publish, each joined through correlation IDs to the test intent. The cycle passes on a match of reported compartment, door state, and occupancy against the test intent (SM-DEVICE guard). The confirmation record carries the firmware version the controller reported for the cycle.

Failure handling during the cycle:

| Failure | Platform response | Integrator action |
|---|---|---|
| Reported values mismatch the test intent | State moves to ProvisioningFailed. The platform records expected and reported values and blocks assignment | Correct the binding, firmware, or profile fault. Record the correction. Run a fresh cycle |
| Wrong-compartment door report during a test cycle (SM-DOOR guard) | The platform blocks the completion record and alerts ACT-03 with both compartment IDs | Fix the compartment binding. Record both compartment IDs in the correction record |
| Device offline at test time (EX-01 pattern) | The platform holds the device provisioning-pending, alerts ACT-03, and blocks assignment | Restore connectivity or power. Repeat the cycle after restore. Record last contact time from the offline audit event |
| Firmware or protocol mismatch | The platform records both versions and holds acceptance | Correct the firmware or the profile record. Record the corrected version with the controller report as source |
| Timeout with zero controller report | The platform moves the binding to ProvisioningFailed and blocks a second command to the affected door (SM-DOOR) | Diagnose the command path. Record the timeout condition. Repeat the cycle on a fresh test intent |

Timeout values and the command acknowledgement deadline read Unknown (IFR-018). Writers set zero value in this guide. Power loss during a test cycle follows the reconcile rule in HW-LIFECYCLE Section 8: on restore the controller reports door state, occupancy, and last command outcome, and the platform replays zero door command on platform motion.

## 4. Device profile record fields

**Table 2: Profile record fields (HW-LIFECYCLE Table 2)**

| Field | Source of the value | Status rule |
|---|---|---|
| Manufacturer | Manufacturer evidence recorded by ACT-10 | Unknown per unit until the evidence record names the source |
| Model | Manufacturer evidence recorded by ACT-10 | Unknown per unit until the evidence record names the source |
| Controller revision | Controller report at enrolment and first connect (DEV-010), manufacturer evidence | Unknown per unit from the model mix. Writers invent zero revision value |
| Firmware version | Controller report at enrolment, first connect, and each change (DEV-010) | Unknown per unit until the controller reports the value. Payload support stays Unknown per model |
| Protocol and schema versions | Controller report and profile record (DEV-005, DEV-010) | Unknown per unit. Supported message forms stay Unknown per model |
| Sensor set: door resolution, latch sensor, occupancy presence and technology, tamper signal | Manufacturer evidence per model | Unknown per model. Absence of a signal states zero detection for the signal |
| Credential methods and key custody form | Manufacturer evidence with A12 review | Unknown per model. HW-IDENTITY owns detail |
| Store-and-forward behaviour | Manufacturer evidence per model | Unknown per model. Writers claim zero offline door authority |
| Evidence source and date per field | ACT-10 records the source label and date with the field | A field with zero source record stays Unknown |

Record the source label beside each field value. A datasheet value and a controller-reported value carry distinct sources in the record. Section 6 states the reporting duty per source.

## 5. Gateway and API integration duties

The device protocol carries zero equality with the public API. Surfaces call the platform API. The platform device leg calls controllers through the gateway. Zero surface calls a controller direct (API-ARCH device leg boundary).

**Table 3: Integration duties and traces**

| Duty | Rule (Proposed) | Trace |
|---|---|---|
| Enrolment call and steady state traffic | An operator enrols a controller through one REST provisioning call, `POST /api/v1/tenants/{tenantId}/facilities/{facilityId}/devices`. Steady state traffic runs over MQTT. The call creates the device record and returns a one-time provisioning token, the broker endpoint, and the topic prefix | IFR-018; DEV-002, DEV-003; API-AUTHIDEM Section 2 device gateway row |
| Controller identity at the broker | One mTLS client certificate per controller binds to one tenant, one facility, and an enumerated locker set. The broker permits publish and subscribe inside the bound topic set. A shared fleet certificate carries zero authorization | SEC-020; BC-06, BC-07; DEV-001 to DEV-003 |
| Door command path | The platform validates actor, tenant, credential or authorizer state, assignment match, and expiry before command issue. Each command carries `commandId`, `idempotencyKey`, `correlationId`, expiry, and `schemaVersion`. The controller actuates at most once per command ID. Expired and duplicate commands reject and actuate zero doors | IFR-018, IFR-021; BC-08; CMD-01, CMD-09 |
| Device problem conversion | A missing controller session converts to `device_offline` at HTTP 503. A missing acknowledgement before the command deadline converts to `device_timeout` at HTTP 503. The platform writes an audit record per command attempt and result | IFR-018. Acknowledgement deadline stays Unknown |
| Tenant and scope enforcement | Each tenant-scoped route carries the tenant in the path under `/api/v1`. The gateway compares path tenantId with the token tenant claim and rejects a mismatch with `tenant_mismatch` at HTTP 403. A foreign resource identifier returns `not_found`. Scope and role check together per endpoint with `forbidden` at HTTP 403 on mismatch. A scope narrows a role and expands zero role | IFR-003, IFR-004; API-AUTHIDEM Sections 4 and 5 |
| Idempotency and correlation | The client sends one `Idempotency-Key` per business intent on each mutating call. The platform scopes each key to tenant, subject, and endpoint, stores the first response, and replays the stored response with zero state change for an identical repeat. A repeat with a different body returns HTTP 409 `idempotency_conflict`. Each business attempt carries one correlation ID across authorization, command, ack, sensor evidence, and the completion record. A human reissue carries a new correlation ID and a new command ID | IFR-007, IFR-021; API-AUTHIDEM Sections 6 and 7 |
| Rate limits | The platform returns `X-RateLimit-Limit`, `X-RateLimit-Remaining`, and `X-RateLimit-Reset` on each response and `Retry-After` on each HTTP 429 `rate_limited` problem. Clients honour `Retry-After`. Numeric limits per client class stay Unknown | IFR-009, IFR-014 |
| Partner API leg | A tenant administrator grants `integrator.read`, `integrator.write`, and resource scopes at application registration. The platform resolves tenant and scope from the registration record at call time. A service session holds zero escalation path into an interactive operator session | IFR-013; API-AUTHIDEM Section 2 partner row |
| Webhook delivery | Each outbound delivery travels over HTTPS with an HMAC-SHA256 signature over timestamp and raw body in `X-LockSys-Timestamp` and `X-LockSys-Signature` headers. Consumers verify the signature before payload parsing, deduplicate on the event identifier, and return a 2xx response after durable acceptance. Exhausted deliveries surface as dead letters for manual replay. Attempt counts and backoff values stay Unknown | IFR-019, IFR-020 |
| Replay and transport limits | Consumers deduplicate replayed events and acknowledgements on original identifiers and append zero second business record. MQTT QoS 2 gives per-hop transport discipline and zero end-to-end business guarantee across retries, queues, and reconnects. Platform dedup on `commandId`, `idempotencyKey`, and `eventId` carries the business duty | IFR-022; DEV-008 |
| CLI boundary | The CLI reaches device administration through the REST API. The CLI publishes zero direct MQTT messages and holds zero direct data tier access | IFR-015; BC-03 |

**Partner leg contract form: open contradiction.** SEC-005 states a client credentials grant for the partner leg. ARCH-TRUST BC-04 states API key presentation. API-AUTHIDEM Section 2 carries both statements as Proposed until A12 records the partner leg contract form. Build zero partner leg submission from either statement alone. Record the ruling reference in the integration record after A12 records the decision.

Response bodies, logs, and audit records carry zero credential material, zero payment card data, zero webhook signing secret, and zero token value (IFR-004, SEC-026). Token lifetimes, refresh rotation, signing key rotation, password hashing parameters, and controller certificate periods read Unknown pending the owners in API-AUTHIDEM Table 2. Client builds wait for approved values.

## 6. Firmware and version reporting duties

1. Report the firmware version from the controller at enrolment, at first connect, and at each change (DEV-010). Record the reported value beside the profile record with report date and source label Controller report.
2. Report the controller revision and each supported protocol and schema version at enrolment and first connect (DEV-005, DEV-010). Record each value with the same source rule.
3. Record manufacturer evidence values in the manufacturer evidence fields of Table 2. Keep controller-reported values and manufacturer evidence values in stated fields. A manufacturer document value supports a capability claim under Section 7. A manufacturer document value substitutes for zero controller report.
4. Report a firmware change on the seated controller as a change event. The platform moves the binding to ReprovisioningPending with the new firmware version in the change audit event. Repeat the Section 3 test cycle. ACT-03 re-accepts the device into service before assignment resumes behind the controller.
5. Report a controller replacement with the new controller ID in the change audit event. Run the replacement flow in Section 7. The outgoing binding closes under Section 8.
6. Hold each version claim at Unknown per unit where the controller reports zero value. A version field at Unknown blocks each test element that needs the signal. A version field at Unknown blocks zero registration.

Writers claim zero in-service firmware update authority from this guide. The update package form, the update path, and rollback support read Unknown per model pending a profile record and a test record per Section 7. A firmware or protocol mismatch at test time records both the expected and the reported version and holds acceptance (Section 3 failure table).

## 7. Compatibility evidence bar (GOV-CONSULT eight fields)

A10 applies the GOV-CONSULT Section 1 bar to each vendor capability claim. A claim that lacks one required field stays Unknown. Record the missing field beside the claim in the profile record and the compatibility record.

**Table 4: Eight fields per vendor claim**

| # | Required field |
|---|---|
| 1 | Manufacturer legal name and model name |
| 2 | Controller revision |
| 3 | Firmware version and protocol version, plus SDK or API version where the vendor ships an SDK |
| 4 | Document title, version number, and publication date, with the issuing organisation named |
| 5 | Each tested function listed one row per function, for example occupancy detection, door state reporting, tamper alert, power health reporting, and credential method |
| 6 | Test record per function: test environment, unit or controller identifier, date, tester name or role, and result |
| 7 | Manufacturer support lifecycle statement: support end date, firmware update policy, and end-of-life notice terms |
| 8 | Evidence path: a repository path or contract file reference a reader can open |

Marketing material carries zero weight in a compatibility ruling. Brochures, web copy, sales decks, trade-show statements, and verbal vendor assurance stay in the file as context. A10 accepts a function claim from a dated manufacturer document with a version number, or from a LockSys or accredited-lab test record tied to an exact model and firmware version. An evidence pack for one model and firmware version proves zero capability for a sister model or a sister firmware version. A partial pack fills zero compatibility matrix cell. Workstream CONS-01 in GOV-CONSULT owns the locker manufacturer and controller integrator evidence pack with A10 as owner role.

## 8. Replacement, transfer, and decommission handover

### 8.1 Replacement flow

Writers model replacement as a new binding cycle. ACT-10 runs each step:

1. ACT-03 records a disposition or a transfer plan for each live assignment behind the bank before the swap. The platform suspends assignment enablement behind the device from the hold record.
2. ACT-10 registers the replacement controller identity and binds the new certificate identity to the tenant, facility, and bank under Section 2 steps 2 and 3.
3. The platform repeats the Section 3 test cycle on the replacement controller. A match moves the binding to ProvisionedAwaitingAcceptance. A mismatch moves the binding to ProvisioningFailed under Section 3.
4. ACT-03 accepts the replacement into service. The platform resumes assignment enablement behind the controller.
5. ACT-10 closes the outgoing binding under Section 8.3. Telemetry history stays under the outgoing binding record. Outgoing door records end under SM-DOOR with zero migration into the new binding.

A firmware change on the seated controller follows steps 2 to 4 with the controller ID unchanged and the firmware version changed.

### 8.2 Ownership transfer

A transfer between tenants, and a move between facilities under one tenant, forms a close-and-reopen pair of binding records. ACT-01 or ACT-03 records the transfer decision with source tenant or facility, receiving tenant or facility, and effective date. ACT-03 records a disposition for each live assignment, rental, and custody record before the transfer. ACT-10 performs the secure reset under Section 8.3 step 3 and enrols a fresh successor identity with a new one-time token and a new client certificate. The successor binding reuses zero token, zero certificate, and zero topic binding from the outgoing record. The receiving tenant gains zero access to outgoing tenant records through the transfer. At zero point does one binding record name two tenants, and at zero point does a transferred unit hold a live credential under the outgoing tenant after the reset record lands (HW-LIFECYCLE Section 5).

### 8.3 Decommission handover

ACT-01 or ACT-03 records the decommission decision per scope: retirement, a mis-bound removal, a site closure, or a tenant closure. ACT-10 deregisters the device. Hand over each record in Table 5 at closure.

**Table 5: Decommission steps and handover records**

| Step | Duty holder | Act and record handed over |
|---|---|---|
| 1. Live-record dispositions | ACT-03 (ACT-01 for tenant closure scope) | Disposition or transfer plan per live record behind the device. The platform holds decommissioning until each disposition records |
| 2. Credential revocation | Platform, identity duty owner | Revocation record. The broker denies publish and subscribe access under the revoked binding (DEV-017). A reconnect attempt with the revoked certificate fails authentication |
| 3. Secure reset on the device | ACT-10 or the tenant operator on site | Manufacturer reset form where the profile states one: tenant configuration removed, device credentials and keys removed, cached holder and credential data removed. Reset record names unit, actor, actions taken, and date. Reset and wipe capability per model stays Unknown |
| 4. Cessation or removal | Platform with ACT-10 | Telemetry cessation confirmed for a reachable unit, or an on-site removal verification record for an unreachable unit with history flagged truncated at last contact |
| 5. Tenant data purge | Platform under the retention owner (A13) | Purge or archive record per the retention schedule. Writers state zero period value in this guide |
| 6. Binding history preservation | Platform | Device, firmware, test, acceptance, and telemetry history preserved under the outgoing binding record. A replacement unit takes a new binding record |

Two handover rules close the record set:

- **Unreachable rule.** Writers claim zero remote wipe for an unreachable unit. The on-site removal verification record closes the binding. The device record carries the truncated history flag until ACT-10 records physical custody with a completed reset.
- **Unsupported reset rule.** Where a model holds zero reset or wipe support, ACT-10 records the unsupported capability in the reset record, removes the unit from tenant custody on site, and routes the residual data risk to ACT-11 review. The platform completes revocation regardless of the on-device outcome (HW-LIFECYCLE Section 8).

State Decommissioned as terminal for one binding record with zero exit (SM-DEVICE). A suspected clone or a compromised controller follows the suspension and revocation duties in HW-IDENTITY. ACT-10 owns device fault facts for controller, firmware, and sensor signals. Zero integrator act overwrites a custody or door outcome record.

## 9. Open values

| Item | Status | Owner |
|---|---|---|
| Manufacturer, model, revision, firmware, protocol, sensor set, and credential methods per unit | Unknown per unit until a profile record states each field with a source | A10 with ACT-10. A12 for credential rows |
| Provisioning test timeout window and command acknowledgement deadline | Unknown | A10 with A11 |
| Heartbeat and offline thresholds per device class, and assignment withdrawal timing | Unknown. Tenant policy owns the withdrawal value | A10 with tenant policy |
| Secure reset and data wipe capability and form per model | Unknown per model | A10 with ACT-10 |
| Retention periods for device, test, acceptance, and telemetry history | Unknown (BR-21) | A13-privacy-compliance-specialist |
| Certificate expiry periods, rotation windows, and revocation propagation timing | Unknown | A10 with A12 |
| Token lifetimes, refresh rotation, signing key rotation, and password hashing parameters | Unknown | Security Consultant function proposes; Security Engineer function approves with A12 review |
| Partner leg contract form (SEC-005 against BC-04) | Contradictory | A12-security-architect with A11 input |
| Firmware update package form, update path, and rollback support per model | Unknown per model | A10 with ACT-10 |
| Webhook attempt counts, backoff schedule, and dead-letter retention | Unknown | A11 with operations ruling |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

Writers trace Section 2 to HW-LIFECYCLE Section 3, IFR-018, DEV-002, and EX-05. Writers trace Section 3 to SM-DEVICE Sections 3 to 6, SM-DOOR, EX-01, and PROC-03. Writers trace Section 4 to HW-LIFECYCLE Table 2 and DEV-005, DEV-010. Writers trace Section 5 to IFR-001 to IFR-022 rows in Table 3, BC-06 to BC-08, BC-10, SEC-020, and API-AUTHIDEM Sections 2, 4, 5, 6, and 7. Writers trace Section 6 to DEV-010, HW-LIFECYCLE Sections 3 and 4, and the firmware version reporting duties in the device and hardware security document. Writers trace Section 7 to GOV-CONSULT Section 1 and CONS-01. Writers trace Section 8 to HW-LIFECYCLE Sections 4 to 6 and 8, SM-DEVICE terminal row, and DEV-017. Writers claim zero implementation, zero test execution, and zero hardware validation from a citation.

## 10. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer with A8-frontend-accessibility-architect input | Initial Phase 14 draft: device onboarding procedure with profile record fields, SM-DEVICE provisioning test cycle with failure paths, gateway and API duties table with IFR traces and partner leg contradiction, firmware and version reporting duties, GOV-CONSULT eight-field compatibility bar, replacement and transfer flows, and decommission handover records | Pending A8, A12, and A0 review |
