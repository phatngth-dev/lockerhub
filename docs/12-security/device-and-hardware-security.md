---
id: SEC-DEVICE
title: LockSys Device and Hardware Security (SEC-DEVICE)
status: draft
owner: A10-iot-hardware-architect
reviewers:
  - A12-security-architect
  - A11-messaging-integration-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "e0de270b65d9bbbd47dae54cee8efbc34e3eb92c"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 42010
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Device and Hardware Security (SEC-DEVICE)

Owner: A10-iot-hardware-architect (A10 IoT and Hardware Architect), with A12-security-architect (A12 Security Architect) input. Reviewers: A12-security-architect, A11-messaging-integration-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation and claims zero executed test.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

## 1. Purpose and scope

A10 uses this document for the Phase 11 activity 4 device rows: device spoofing, command injection at the device leg, compromised controller, physical tampering, emergency override misuse, and supply-chain threats. A12 supplies security input on each control and owns each security ruling named in Section 6. Readers use this document to name one threat per device layer, one control per threat, and the evidence each control needs before a model enters assignment enablement.

Writers state the device identity leg in the identity, access, and credential security sibling document (Phase 11, title in words) and state platform-wide threat actors and trust boundaries in the threat model sibling document (Phase 11, title in words). Incident handling steps sit in the incident response sibling document (Phase 11, title in words). This document owns device-layer controls and hardware evidence duties.

Writers take device identity substance from [device identity and key management](../09-hardware/device-identity-and-key-management.md) (HW-IDENTITY), emergency and maintenance substance from [physical safety and emergency access](../09-hardware/physical-safety-and-emergency-access.md) (HW-SAFETY), command substance from [device command protocol](../09-hardware/device-command-protocol.md) (HW-CMDPROTO) and [MQTT topic and payload contracts](../09-hardware/mqtt-topic-and-payload-contracts.md) (HW-MQTT), version reporting substance from [telemetry and health](../09-hardware/telemetry-and-health.md) (HW-TELEMETRY), capability cells from [hardware compatibility matrix](../09-hardware/hardware-compatibility-matrix.md) (HW-MATRIX), completion rules from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) (DOM-PHYSTATE), device requirements DEV-001 to DEV-017 from the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT), and the vendor evidence bar from the [consultant and vendor engagement plan](../00-governance/consultant-and-vendor-engagement-plan.md) (GOV-CONSULT). Writers claim zero implementation from a citation.

Writers hold hardware capability as Unknown per manufacturer, model, controller revision, and firmware version. Writers mark each control Proposed. Status Gap means zero implementation evidence and zero executed test at HEAD on 2026-12-15. An Unknown value approves no behaviour.

ACT labels name roles from the business process catalog. ACT-03 is the Site Manager. ACT-08 is the Maintenance Technician. ACT-10 is the Hardware Integrator. ACT-11 is the Security Auditor.

## 2. Layers and reading rules

Table 1 assigns each layer one trust statement. A control in Section 4 names a primary layer and supporting layers.

| Layer | Content | Trust statement |
|---|---|---|
| Controller hardware and firmware | Actuator, sensors, enrolment identity, key storage, update path | The platform treats each device report as a claim from the reporting device (HW-TELEMETRY Section 4). Device time stays untrusted. |
| Enclosure and site | Door, latch, occupancy and tamper signals, break-glass path, maintenance access | Signal presence reads Unknown per model. Absence of a signal states zero detection for the compartment. |
| Device transport | Per-controller mTLS session, topic ACL, command and report topics | The broker and the gateway enforce certificate binding per message (DEV-001, DEV-003). Transport passage substitutes for zero payload validation. |
| Gateway and platform | Enrolment record, assignment join, anomaly duties, audit records | The platform clock governs expiry and freshness decisions (Proposed, DEV-015). Platform receipt time sits beside device time on each report. |

Writers apply four reading rules:

1. Writers mark each control Proposed pending the ruling or evidence its row names. Approver: Unknown.
2. Writers record each capability cell in HW-MATRIX at Unknown at issue. A Gap control fills zero cell.
3. Writers treat a command acknowledgement as controller acceptance of one command ID. Rule PHY-RULE-1 in DOM-PHYSTATE governs completion: sensor or actuator evidence joined through the correlation ID completes a step, and an acknowledgement completes zero steps.
4. Writers treat a retained topic value as a stale claim after a disconnect. A stale value proves zero current facts.

## 3. Control summary

Writers mint SECDEV-01 to SECDEV-08 in this document. Table 2 states one row per control. Section 4 states the threat, the control, the verification, and the status per control.

| ID | Layer | Threat | Control (Proposed) | Verification | Status |
|---|---|---|---|---|---|
| SECDEV-01 | Transport, controller | Device spoofing and certificate cloning | One mTLS certificate per controller and topic ACL bound to the enrolment record (DEV-001 to DEV-003) | Hardware-in-the-loop per model and firmware; broker ACL tests; manufacturer key custody evidence | Gap |
| SECDEV-02 | Gateway, controller | Compromised controller acts inside a valid enrolment | Gateway-side anomaly duties, command plausibility checks, identity suspension and isolation | Hostile-device simulation at the gateway; hardware-in-the-loop containment run | Gap |
| SECDEV-03 | Enclosure, controller | Physical tamper and forced entry | Tamper reporting where fitted, freeze and evidence preservation under DIV-07 | Hardware-in-the-loop tamper injection per model; blocked on signal presence | Gap |
| SECDEV-04 | Controller firmware | Unsigned, downgraded, or misreported firmware | Signed update duty, version reporting under HW-TELEMETRY Section 6, rollback Unknown | Manufacturer update record; hardware-in-the-loop update and downgrade test | Gap |
| SECDEV-05 | Supply chain | Counterfeit or misdescribed hardware enters the fleet | GOV-CONSULT Section 1 eight-field evidence bar per exact model and firmware | Datasheet and test record per exact SKU in the device profile record | Gap |
| SECDEV-06 | Platform, site | Maintenance mode used as an unauthorised opening path | Work-order-bound test correlation, holder command block, return gate | Work order demonstration; denial log inspection | Gap |
| SECDEV-07 | Controller, site | Emergency override used by one actor or past expiry | Short-lived emergency command with dedup and expiry; dual control open | Hardware-in-the-loop opening per model class; blocked on the dual-control ruling | Gap |
| SECDEV-08 | Controller, transport | Decommissioned unit returns to service with residual keys | Certificate revocation, ACL removal, reset evidence per model | Revoked-certificate reconnect test; manufacturer reset procedure | Gap |

## 4. Controls in detail

### 4.1 SECDEV-01 Device spoofing

**Threat.** An attacker impersonates a controller, publishes false door or occupancy reports, receives door commands, or replays a cloned certificate from a second session. A shared fleet certificate widens one theft to the fleet.

**Control (Proposed).**

- The platform authenticates each controller with one mTLS client certificate per controller and forbids a shared fleet certificate (DEV-001, HW-IDENTITY Section 2.1).
- The broker binds each certificate to one tenant, one facility, one enrolled device, and an enumerated compartment set. The broker rejects each publish and subscribe with a mismatched binding (DEV-003, HW-MQTT Section 7).
- The gateway revalidates tenant, device, and compartment values from each payload against the enrolment record. Topic ACL passage substitutes for zero payload validation (HW-MQTT Section 7).
- Controllers hold exact-topic subscriptions inside the own device scope and hold zero wildcard subscription (HW-MQTT Section 7).
- Enrolment burns the one-time provisioning token at issue, so a second enrolment under one token fails (DEV-002, HW-IDENTITY Section 5.1).
- The gateway flags a certificate fingerprint or device identity in two concurrent sessions and writes a clone-suspect audit event (HW-IDENTITY Sections 5.1 and 6). Threshold values read Unknown pending the gateway profile record.

**Verification.** Hardware-in-the-loop per model and firmware for certificate and mTLS support (HW-MATRIX CAP-13, Unknown at issue); broker-backed ACL denial tests (simulation acceptable per DEV-003); manufacturer evidence for private key generation, storage, and protection per model (DEV-001).

**Status: Gap.** Key custody support reads Unknown per model (DEV-001). Writers claim zero clone resistance for a model at issue.

### 4.2 SECDEV-02 Compromised controller containment

**Threat.** An enrolled controller runs hostile logic inside a valid certificate. The controller accepts commands and reports false evidence, floods the gateway, or replays stale reports. Platform completion rules limit the damage: a lying controller still needs matching sensor evidence per compartment to complete a step, and an inspection record substitutes where evidence conflicts (DOM-PHYSTATE Section 5).

**Control (Proposed).** Writers place containment duties at the gateway and the platform, with the controller untrusted for each duty.

- **Gateway anomaly duties.** The gateway validates each payload schema, tenant and device binding, and compartment enrolment before translation. The gateway dead-letters malformed and mismatched messages, writes a security audit event, and alerts ACT-10, with ACT-11 copied on binding mismatches (HW-CMDPROTO Section 8, HW-MQTT Section 7).
- **Rate and freshness duties.** The platform rate-limits commands per compartment and rejects expired commands in bulk under storm handling (HW-CMDPROTO Section 5.2). Writers hold per-device and per-compartment limit values Unknown pending device profiles and broker capacity evidence.
- **Command plausibility checks (Proposed).** Before publish, the platform checks assignment match, compartment state, correlation freshness, and expiry for each door command. Each check records a pass or a rejection reason on the command record. Controller-side plausibility support reads Unknown per model; a device profile record states a controller-side check before a test relies on a check at the device.
- **Isolation procedure.** On anomaly evidence or a clone flag, a named actor suspends the device identity. The gateway rejects new controller sessions for a suspended identity. The platform stops assignment enablement behind the controller, marks each affected compartment PHY-UNKNOWN, alerts ACT-03 and ACT-11, and routes handling to incident records. ACT-10 owns device fault facts. A12 owns the security disposition. Confirmed compromise revokes the certificate (HW-IDENTITY Sections 3.2 and 5.1). A cleared controller enrols under a new identity and a new one-time token; a suspended identity returns to service under zero condition in place.

**Verification.** Hostile-device simulation at the gateway for schema, rate, and plausibility rejection (simulation acceptable for gateway logic); hardware-in-the-loop containment run with suspension mid-assignment per model class; manufacturer evidence owns zero containment claim until a profile record states controller-side support.

**Status: Gap.** Anomaly thresholds, rate limits, and plausibility rule values read Unknown (Section 6, items 2 and 3).

### 4.3 SECDEV-03 Physical tamper

**Threat.** An attacker forces a door, opens an enclosure, removes a sensor, or spoofs a sensor value. The platform misses the entry, completes a custody step on false evidence, or loses the alert record for incident handling.

**Control (Proposed).**

- Controllers raise tamper and forced-open alerts per compartment as EVT-04 where a model provides a tamper signal (DEV-013). Alert delivery rides QoS 2 (HW-CMDPROTO Section 4).
- The platform alerts ACT-03 and ACT-11 on a tamper alert or a forced-open report with zero matching authorised command. The platform freezes transfers and credential discharge for the compartment and routes handling to PROC-11 (DOM-PHYSTATE DIV-07, HW-SAFETY Section 4).
- The platform preserves each report, command record, and sensor value for incident handling. Sensor timestamps reconcile zero cases alone; an ACT-03 inspection record carries the reconciliation (DOM-PHYSTATE Section 5).
- Tamper signal presence reads Unknown per model (HW-MATRIX CAP-04). A model with zero tamper signal records TAMPER-UNKNOWN and states zero tamper detection for the compartment (DOM-PHYSTATE Section 6).

**Verification.** Hardware-in-the-loop tamper injection per model and firmware with alert, freeze, and incident records (HW-SAFETY Section 8); manufacturer sensor statement per model in the device profile record. The injection row stays blocked on tamper signal availability per model.

**Status: Gap.** Writers claim zero tamper detection for a model with an Unknown tamper record.

### 4.4 SECDEV-04 Firmware trust

**Threat.** A controller installs unsigned or downgraded firmware, reports a false version, or runs firmware past a support end date with zero security updates. The fleet loses patch path and version evidence.

**Control (Proposed).**

- **Signed update duty.** A10 admits a model and firmware combination to a device profile record with a signed-update claim and admits zero such claim on a vendor assertion alone. The device verifies the update signature before install (Proposed). Update mechanism support reads Unknown per model (HW-MATRIX CAP-12, HW-TELEMETRY Section 6).
- **Version reporting.** Each controller reports firmware version, controller revision, protocol version, and supported schema versions at enrolment and first connect, and reports each firmware change (DEV-010). HW-TELEMETRY Section 6 owns the evidence bar: each capability claim needs manufacturer, exact model, controller revision, and firmware version, plus a passing provisioning test on a combination. A firmware or protocol mismatch moves the device to ProvisioningFailed and suspends capability claims until ACT-10 records the version and a test cycle passes.
- **Rollback.** Rollback support reads Unknown per model. GOV-CONSULT workstream CONS-07 carries the field update and rollback question to service vendors. A10 rejects a model with zero dated support statement under GOV-CONSULT risk VR-02.
- Each firmware change moves the device to ReprovisioningPending and repeats the provisioning test cycle before acceptance resumes (HW-TELEMETRY Section 6).

**Verification.** Manufacturer update record with signature verification path, rollback path, and support end date per model and firmware (CONS-01 and CONS-07 evidence); hardware-in-the-loop update, downgrade rejection, and version reporting tests per model on enrolment, connect, and upgrade (DEV-010).

**Status: Gap.** Writers claim zero firmware update mechanism, zero rollback mechanism, and zero remote update duty for a named model.

### 4.5 SECDEV-05 Supply-chain integrity

**Threat.** A vendor ships counterfeit, substituted, or misdescribed hardware. A fleet buys model-level claims on marketing material, or a component enters service with zero dated support statement and zero patch path.

**Control (Proposed).** A10 applies the GOV-CONSULT Section 1 evidence bar to each vendor claim. Each claim carries eight fields: manufacturer legal name and model name; controller revision; firmware, protocol, and SDK or API versions; document title, version number, and publication date with issuer named; tested function one row per function; test record per function with environment, unit or controller identifier, date, tester name or role, and result; manufacturer support lifecycle statement with support end date, update policy, and end-of-life notice terms; and an evidence path a reader can open. A claim with one missing field stays Unknown and A10 records the missing field beside the claim. Marketing material and verbal vendor assurance carry zero weight in a compatibility ruling. A10 accepts a function claim from a dated manufacturer document with a version number, or from a LockSys or accredited-lab test record tied to an exact model and firmware version. HW-MATRIX keeps the proof source column empty until evidence attaches, and a partial pack fills zero cell.

**Secure element candidate, class facts.** HW-07 names the ATECC608B secure element family as a candidate. Writers record class facts from the Microchip official ATECC608B product page and the Microchip CryptoAuthentication summary datasheet DS40002239, accessed 2026-12-15: a secure element and cryptographic co-processor with secure hardware-based key storage; protected storage for up to 16 keys, certificates, or data; ECC-P256 ECDH and ECDSA sign-verify, with ECDH per FIPS SP 800-56A and ECDSA code signature validation; SHA-256; AES-128-GCM; internal random private key generation with the private key held inside the device per datasheet Section 1.3; and a unique 72-bit serial number per unit. The official product page lists the base part status as Not Recommended for new designs. Writers record variant status per exact ordering part number as Unknown.

**SKU fit.** Exact SKU fit reads Unknown. Writers claim zero capability for an exact ordering part from the family name. Ordering part number, Trust variant, slot configuration, interface, and fitted-unit status each wait for a manufacturer datasheet for the fitted SKU in the device profile record, with A12 review (HW-MATRIX CAP-13, HW-IDENTITY Section 7). A component name proves zero key storage design, zero certificate custody design, and zero controller integration (HW-CATALOG HW-07).

**Verification.** Manufacturer datasheet per fitted SKU; CONS-01 evidence pack per HW row and firmware version; hardware-in-the-loop key operation test on the fitted revision (HW-IDENTITY Section 7).

**Status: Gap.** Certification statements for a fitted unit read Unknown until datasheet evidence attaches.

### 4.6 SECDEV-06 Maintenance-mode abuse

**Threat.** An actor uses the maintenance path as an unauthorised opening path: a technician test command opens a holder compartment, a maintenance correlation ID survives work order close-out, or a compartment returns to service on a repair claim with zero verified readings.

**Control (Proposed).** Writers take entry interlocks from HW-SAFETY Section 3 and add three platform duties in this document.

- ACT-03 creates and assigns each work order. Software authorisation marks the compartment out of assignment at work order start and excludes a compartment in maintenance from automatic assignment (INV-06, INV-29, SAF-003).
- ACT-08 acts under a personal credential bound to the work order. Each test command records technician identity, work order identity, and test outcome under a distinct maintenance correlation ID. Test door cycles write zero custody, deposit, pickup, or rental completion records.
- The platform blocks holder door commands to a compartment in maintenance and writes a denial record with reason maintenance, actor, tenant, and trace identifier per denial (HW-SAFETY Section 3.2).
- The platform rejects a maintenance-correlation command with zero open work order for the compartment (Proposed). Work order close-out ends the correlation ID. Writers hold the rule Proposed pending the A12 ruling in Section 6, item 7.
- ACT-03 verifies fresh telemetry and a passing test cycle and returns a compartment to service. Repair completion alone returns zero compartments to service (SAF-003, INV-29).

**Verification.** Work order demonstration with assignment exclusion check, test cycle reports, denial records, and the ACT-03 verification record (HW-SAFETY Section 8); hardware-in-the-loop per model where a test cycle needs device support.

**Status: Gap.** Device profile support for test cycles reads Unknown per model.

### 4.7 SECDEV-07 Emergency override hardware leg

**Threat.** One actor opens a compartment through the emergency path, replays an emergency command, or uses a mechanical bypass with zero record. The platform loses dual witness, expiry, and inspection evidence.

**Control (Proposed).** HW-SAFETY Section 2 owns the emergency flow. This section owns the hardware leg.

- The platform issues a short-lived emergency command (CMD-09) with command ID, idempotency key, correlation ID, and expiry. Duplicate and expiry handling applies in full, and emergency commands receive zero bypass of expiry handling (DEV-006, HW-CMDPROTO Sections 4 and 9).
- Each validator rejects an expired emergency command with EVT-11 reason expired and actuates zero doors.
- Dual control stays open. INV-30 requires two distinct authorised persons for emergency access. EX-09 makes the witnessing second person per-tenant policy, and the per-tenant policy reads Unknown. A12 owns the ruling record (HW-SAFETY Section 2.2). Until the ruling lands, the emergency record carries the control path in force per opening and routes a record on the tenant-policy path to ACT-11 review.
- Break-glass capability reads Unknown per model. Writers claim zero break-glass sensor for a model. Where a model supports a mechanical bypass, the platform learns of the opening through sensor reports or the inspection record (HW-SAFETY Section 2.3).
- Door, latch, occupancy, and tamper reports follow the collection duty for a holder cycle. ACT-03 records the post-opening inspection and the Information Security Lead function holds post-action review (HW-SAFETY Sections 2.1 and 7).

**Verification.** Hardware-in-the-loop emergency opening per model class, blocked on the dual-control ruling; manufacturer evidence for break-glass capability per model in the device profile record.

**Status: Gap.** Writers hold the tenant dual-control policy and the authorised-person list as Unknown.

### 4.8 SECDEV-08 Decommission and wipe verification

**Threat.** A decommissioned or transferred controller returns to service under a revoked identity, a revoked certificate still authenticates at a broker node, or residual keys and data survive a unit transfer.

**Control (Proposed).**

- The platform revokes the controller certificate at decommission (DEV-017, SEC-020). The broker denies publish and subscribe access under a revoked certificate binding and removes the ACL entries. A reconnect attempt with a revoked certificate fails authentication (DEV-017, HW-MQTT Section 7).
- The platform records a decommission complete on revocation plus a secure reset result for the model. A model with a documented secure reset records the reset outcome and evidence reference. A model with zero documented reset records reset capability Unknown, and writers claim zero verified wipe for a model with an Unknown reset record (HW-IDENTITY Section 3.3).
- The platform records three timestamps per revocation: revocation record time, gateway effective time, and controller acknowledgement time where a model reports acknowledgement. A controller offline at revocation records acknowledgement Unknown (HW-IDENTITY Section 5.2).
- A decommissioned identity returns to service under zero condition. A returning controller enrols as a new identity under a new one-time token. Ownership transfer between tenants revokes the prior binding, re-enrols the controller, and records authorisation from each tenant; wipe duties on transfer read Unknown per model (HW-IDENTITY Sections 2.1 and 3.2).

**Verification.** Hardware-in-the-loop reconnect attempt with a revoked certificate per model (DEV-017); broker revocation simulation for broker denial logic (simulation acceptable per DEV-017); manufacturer reset procedure plus a decommission run record per model (HW-IDENTITY Section 7).

**Status: Gap.** Revocation propagation to each broker node stays an operations decision, and certificate expiry periods and rotation windows read Unknown (DEV-017).

## 5. Responsible parties

| Duty | Responsible party | Consulted |
|---|---|---|
| Device profile record and per-model evidence | A10-iot-hardware-architect | ACT-10 Hardware Integrator |
| Enrolment trust anchor ruling and clone disposition | A12-security-architect | A10-iot-hardware-architect, ACT-11 Security Auditor |
| Gateway anomaly, plausibility, and dead-letter duties | A11-messaging-integration-architect with A10 input | A12-security-architect |
| Dual-control ruling and authorised-person list | A12-security-architect (Information Security Lead function) | Security Engineer function |
| Firmware update, rollback, and support lifecycle evidence | A10-iot-hardware-architect | CONS-07 service evidence |
| Secure element SKU selection with datasheet evidence | A10-iot-hardware-architect with A12 review | HW-07 candidate record |
| Site acts: enrolment, containment visit, decommission | ACT-03 Site Manager records; ACT-08 Maintenance Technician executes on site | ACT-10 for device faults |
| Audit completeness review | ACT-11 Security Auditor | A12-security-architect |

## 6. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Dual-control rule and authorised-person list per tenant | A12-security-architect | SECDEV-07 verification stays blocked until the ruling record lands |
| 2 | Anomaly thresholds and per-device or per-compartment rate limits | A10-iot-hardware-architect with A11 and A12 | SECDEV-02 gateway duties carry zero numeric values |
| 3 | Command plausibility check set and controller-side support per model | A12-security-architect with A10 and A11 | SECDEV-02 checks stay Proposed at the gateway |
| 4 | Signed update mechanism, signature verification path, and rollback per model and firmware | A10-iot-hardware-architect with vendor evidence | SECDEV-04 mechanism claims stay Unknown |
| 5 | Secure element exact SKU, variant status, and slot configuration | A10-iot-hardware-architect with A12 review | SECDEV-01 and SECDEV-05 storage claims stay at class level |
| 6 | Tamper signal presence and sequence values per model | A10-iot-hardware-architect through the device profile record | SECDEV-03 detection claims wait for profile records |
| 7 | Maintenance correlation lifetime and close-out rejection rule | A12-security-architect with A10 input | SECDEV-06 close-out duty stays Proposed |
| 8 | Secure reset and wipe method per model, verification evidence per transfer | A10-iot-hardware-architect with A12 review | SECDEV-08 wipe claims stay Unknown per model |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

Writers trace SECDEV-01 to DEV-001, DEV-002, DEV-003, and HW-MATRIX CAP-13. Writers trace SECDEV-02 to HW-CMDPROTO Sections 5 and 8, DOM-PHYSTATE Section 5, and INV-28. Writers trace SECDEV-03 to DEV-013, HW-MATRIX CAP-04, SAF-004, and DIV-07. Writers trace SECDEV-04 to DEV-010, HW-MATRIX CAP-12, HW-TELEMETRY Section 6, and GOV-CONSULT risks VR-02. Writers trace SECDEV-05 to GOV-CONSULT Section 1, HW-CATALOG HW-07, and HW-MATRIX CAP-13. Writers trace SECDEV-06 to INV-06, INV-29, SAF-003, and HW-SAFETY Section 3. Writers trace SECDEV-07 to DEV-006, DEV-013, INV-30, SEC-027, SAF-008, and HW-SAFETY Section 2. Writers trace SECDEV-08 to DEV-017, SEC-020, and HW-IDENTITY Sections 3.3 and 5.2. Writers claim zero implementation, zero broker configuration, and zero fleet measurement from a citation.

## 7. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A10-iot-hardware-architect with A12-security-architect input | Initial Phase 11 draft: eight device threat controls per layer (spoofing, compromised controller containment, physical tamper, firmware trust, supply chain with ATECC608B class facts, maintenance-mode abuse, emergency override hardware leg, decommission wipe), verification per control at Gap status, responsible parties, and eight open decisions | Pending A12, A11, and A0 review |
