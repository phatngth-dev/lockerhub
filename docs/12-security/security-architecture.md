---
id: SEC-ARCH
title: LockSys Security Architecture
status: draft
owner: A12-security-architect
reviewers:
  - A13-privacy-compliance-specialist
  - A10-iot-hardware-architect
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

# LockSys Security Architecture (SEC-ARCH)

Owner: A12-security-architect. Reviewers: A13-privacy-compliance-specialist, A10-iot-hardware-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves zero product implementation.

Writers state the evidence position in direct terms: the tracked repository at the baseline commit in the front matter holds zero implemented security control for LockSys. Writers claim zero Implemented, zero Verified, and zero Tested control in this document. Each control in Sections 3 to 7 carries Proposed status and Gap evidence status.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

## 1. Purpose and scope

A12 uses this document for Phase 11 activity 3: identity, authorization, device identity, encryption, logging, audit, and related security architecture duties at design level. Readers use this document to place a control on a trust zone, a boundary crossing, or a defence layer, and to find the requirement trace for the control.

The [integration and trust boundaries document](../05-architecture/integration-and-trust-boundaries.md) (ARCH-TRUST) states trust zones TZ-01 to TZ-08 and boundary crossings BC-01 to BC-13. The [security requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) states SEC-001 to SEC-027 and SAF-001 to SAF-008. The [business invariants catalogue](../03-domain/business-invariants.md) (DOM-INV) states tenant isolation at INV-01 to INV-04, door confirmation at INV-24, command correlation and expiry at INV-25 and INV-26, emergency access at INV-30, and append-only custody events at INV-34. The [multi-tenancy and row-level security document](../07-data/multi-tenancy-and-rls.md) (DATA-TENANCY) states the tenant context carriers, the transaction-scoped pattern, and the TEN-01 to TEN-16 negative test catalogue. The [authentication, tenant propagation, and idempotency standard](../08-interfaces/authentication-and-idempotency.md) (API-AUTHIDEM) states per-surface authentication rules and token values that read Unknown. The [device identity and key management document](../09-hardware/device-identity-and-key-management.md) (HW-IDENTITY) states controller certificates, enrolment, and revocation duties. The [physical safety and emergency access document](../09-hardware/physical-safety-and-emergency-access.md) (HW-SAFETY) states emergency, maintenance, tamper, and power-loss duties. The [threat model](threat-model.md) (SEC-THREAT) states THR-01 onward per surface.

Writers mark each rule Proposed. Writers hold each lifetime, rotation window, retention window, threshold, and product value as Unknown where SEC-CAT, ARCH-TRUST, or DATA-TENANCY records Unknown. An Unknown value approves zero behaviour.

Sibling Phase 11 documents own detail in these areas: identity, access, and credential security; device and hardware security; incident response and security operations; the security risk register; and the control and evidence matrix. This document names the architecture duties and pointers. Sibling documents own control identifiers, evidence records, and assessment methods.

## 2. Security architecture principles

Writers state seven principles. Each principle binds build work and test work for LockSys. A design or a test record that breaks a principle fails review.

| Principle | Rule | Trace | Failure result |
|---|---|---|---|
| 1. Zero trust per boundary | The platform authenticates the sender, the channel, and the tenant scope as three separate duties at each crossing BC-01 to BC-13. A crossing with zero contract row carries zero authorization. Channel encryption substitutes for zero sender authentication. Sender authentication substitutes for zero tenant scope check. | ARCH-TRUST Sections 2 and 3 | The platform denies the request or the message, writes a security record, and actuates zero door. |
| 2. Tenant isolation first | Tenant identity originates at the crossing from an authoritative carrier. Each record, cache entry, queue message, log line, export file, and backup artifact carries one tenant scope. A foreign identifier returns `not_found`. A path and token tenant mismatch returns `tenant_mismatch`. | INV-01 to INV-04; SEC-001, SEC-017, SEC-018; DATA-TENANCY Sections 2 and 3 | The platform returns zero foreign content and writes a security log entry naming both tenant identities and the actor. |
| 3. Fail-closed physical operations | The platform permits zero door actuation from software intent, a sent command, or a controller acknowledgement alone. The platform rejects a revoked, expired, duplicate, discharged, or mismatched credential before command issue. The offline default (Proposed; approves zero offline acceptance until the Compliance Officer ruling and sponsor acceptance land) rejects a credential at a device with zero platform reach. | INV-24, INV-25, INV-26; SEC-009, SEC-021, SEC-022; HW-SAFETY Section 6 | The platform denies the command, counts the failure, and writes a denial record. Door state stays unchanged. |
| 4. Least privilege | Scope narrows a role and expands zero role. The gateway checks scope and role together per endpoint. A service session holds zero path into an interactive operator session. Support elevation grants zero bypass role use. | SEC-011 to SEC-016; DATA-TENANCY Section 6 | The gateway returns HTTP 403 `forbidden` and writes an audit record. |
| 5. Separation of duties | One person completes zero emergency opening alone under the Proposed dual-control default until the Information Security Lead ruling lands. Tenant-policy variance records per opening and routes to ACT-11 review (SEC-027, INV-30 against EX-09). Support elevation for data lookup grants zero door actuation. Emergency opening grants zero support elevation. The Information Security Lead function reviews each emergency action after the event. | INV-30; SEC-027; SAF-008; HW-SAFETY Section 2 | The platform holds the action, or routes an opened action to post-action review with a custody-grade audit event. |
| 6. Evidence over intent for physical facts | Sensor evidence and inspection records prove door outcomes. A holder credential proves holder authorization for a step. A controller certificate proves controller identity for a message. Each proof covers zero part of another proof. | Rule PHY-RULE-1 in ARCH-TRUST Section 1; INV-24, INV-27; SEC-020; SAF-001, SAF-002 | The platform records the step incomplete and routes the case to inspection or incident handling. |
| 7. Append-only accountability | Custody events stay append-only. A correction writes a compensating event with a reference to the original event identity. Each mutation and each security denial writes an audit record with actor, tenant, endpoint, and trace identifier. Logs and audit records carry zero secret value. | INV-34; SEC-025, SEC-026 | A tamper-evident integrity failure raises a security alert. A secret value in a log record fails inspection. |

## 3. Trust zone enforcement

Writers assign each component to one zone from ARCH-TRUST Section 2. Table 1 states the assets in each zone, the Proposed control for the zone edge, and the evidence status at issue. Writers mark each control Proposed. Writers mark each evidence status Gap.

| Zone | Assets | Controls (Proposed) | Evidence status |
|---|---|---|---|
| TZ-01 Internet | Public networks, platform ingress endpoints, device gateway endpoints, partner endpoints | The platform treats each arrival as untrusted. Ingress hardening, TLS termination, request authentication at BC-01 to BC-04 and BC-10, webhook signature checks at BC-12 and BC-13, and rate limits per SEC-024 trace hold at this edge. | Gap. Zero ingress control exists in the tracked repository at baseline. |
| TZ-02 Tenant user | Office web sessions, mobile customer and courier sessions, walk-up holders at a kiosk | Scoped sessions per BC-01 and BC-02, MFA for office and elevated scopes per SEC-002, zero persistent kiosk user session per SEC-003, and locker credential validation with assignment match and expiry per BC-05. | Gap. Zero session control exists in the tracked repository at baseline. |
| TZ-03 Operator device | Office workstations, operator field devices, CLI hosts, service accounts | Named human or service account sessions per BC-03, CLI device authorization grant with keychain token storage per SEC-004, zero direct MQTT access from the CLI, and zero direct data tier access from the CLI per IFR-015 trace in ARCH-TRUST. | Gap. Zero operator device control exists in the tracked repository at baseline. |
| TZ-04 Kiosk and vendor hardware | Kiosk service hosts, locker controllers, vendor firmware | Device-bound kiosk credential per BC-05 and SEC-016, one mTLS client certificate per controller per BC-07 and SEC-020, enrolment token burn per BC-06, and per-model device profile evidence before a capability claim. | Gap. Zero kiosk or controller control exists in the tracked repository at baseline. Hardware evidence reads Unknown per model. |
| TZ-05 Device gateway | MQTT broker, enrolment service, ingestion validation, retained state handling | Certificate-to-topic binding per BC-07 and SEC-020, publish and subscribe limits per bound locker set, command expiry and dedup checks per BC-08, INV-25, and INV-26, and provisioning audit events per attempt per BC-06. | Gap. Zero gateway or broker control exists in the tracked repository at baseline. |
| TZ-06 Platform core | API ingress, app tier modules, background workers, internal queues | The authorization authority for each tenant request per SEC-001 and SEC-011, tenant scope check at BC-10, transaction context per DATA-TENANCY Section 4, idempotency per SEC-024, and audit attribution per SEC-025. | Gap. Zero platform core control exists in the tracked repository at baseline. |
| TZ-07 Data tier | PostgreSQL, TimescaleDB, Redis, backup artifacts, object storage for exports and attachments | Tenant-scoped records per INV-01 to INV-04, row-level security policy template per DATA-TENANCY Section 5, service identities per BC-09, tenant-scoped cache keys, exports, and backup artifacts per ARCH-TRUST Section 6, and append-only custody grants per INV-34. | Gap. Zero data tier policy exists in the tracked repository at baseline. Zero executed TEN test exists at issue. |
| TZ-08 External providers | Identity providers, payment and notification providers, tenant connector endpoints, hardware vendor services | Per-provider signature or secret verification per BC-13, HMAC-signed outbound webhooks per BC-12, one logical secret name per integration per ARCH-TRUST Section 4, and failure behaviour per integration per ARCH-TRUST Section 5. Provider contract values read Unknown. | Gap. Zero provider contract control exists in the tracked repository at baseline. |

Writers state one zone rule for secrets: secret values sit in TZ-06 or TZ-07 custody under logical names. Documents, logs, responses, and dry-run previews carry zero secret value per SEC-026. Endpoint signing secrets return to zero callers after registration per SEC-005.

## 4. Boundary crossing enforcement

Table 2 condenses BC-01 to BC-13 from ARCH-TRUST Section 3. Writers hold each mechanism Proposed and each lifetime or rotation value Unknown.

| Crossing | Enforcement duty (Proposed) | Trace |
|---|---|---|
| BC-01 Office web | Authorization Code flow with PKCE, MFA step-up for elevated scopes, scope and role together per endpoint, TLS 1.3 | SEC-002, SEC-011 |
| BC-02 Mobile customer and courier | Authorization Code flow with PKCE scoped to the owning tenant and the actor record | SEC-003 |
| BC-03 CLI | Device authorization grant for a named operator per SEC-004, with zero direct MQTT or data tier access. Service-account form stays UNKNOWN pending the A12 partner-leg ruling. | SEC-004 |
| BC-04 Partner API | Tenant admin grants `integrator.read`, `integrator.write`, and resource scopes. The platform resolves tenant and scope from the registration record at call time. Contract form reads Contradictory: SEC-005 states client credentials grant and ARCH-TRUST BC-04 states API key presentation. A12 owns the ruling. | SEC-005; ARCH-TRUST BC-04 |
| BC-05 Holder to kiosk, kiosk to platform | Device-bound kiosk credential, assignment match, expiry, revocation state, asset and lockout checks per SEC-007 before command issue. Offline presentation follows the fail-closed default per SEC-009. | SEC-003, SEC-007, SEC-009, SEC-016 |
| BC-06 Controller enrolment | One-time provisioning token with a locally generated key pair and a certificate signing request over TLS. The enrolment service burns the token at issue and binds the certificate to one tenant, one facility, and an enumerated locker set. | SEC-020; HW-IDENTITY Section 2.3 |
| BC-07 Controller steady state | Mutual TLS with one client certificate per controller. The broker permits publish and subscribe inside the bound topic set. Shared fleet certificates carry zero authorization. | SEC-020; HW-IDENTITY Sections 2 and 5 |
| BC-08 Platform to controller commands | Platform gateway identity publishes each command with command identity, idempotency key, correlation identity, expiry, and schema version. Expiry and duplicate checks reject before actuation at the platform and at the controller where the device profile supports the check. | INV-25, INV-26; SEC-021, SEC-022, SEC-023; DEV-005, DEV-006 trace in ARCH-TRUST |
| BC-09 Platform core to data tier | Service identity per tier. Tenant scope travels on each query, queue message, and cache entry. Cross-tenant references reject and write a security audit event. | SEC-001, SEC-017; DATA-TENANCY Section 4 |
| BC-10 Tenant scope check | The gateway compares the path tenant identity with the token tenant claim before a module handler runs. Platform tenant administration needs a platform scope. | SEC-018; DATA-TENANCY Table 2 |
| BC-11 Identity federation | Provider assertion validation per SAML 2.0 or OpenID Connect contract. Token lifetimes, signing key rotation, and password hashing values read Unknown. | SEC-010; ARCH-TRUST BC-11 |
| BC-12 Outbound webhooks | HMAC-SHA256 signature over timestamp and raw body, `X-LockSys-Timestamp` and `X-LockSys-Signature` headers over HTTPS. Consumers verify the signature before payload parsing. | SEC-005 |
| BC-13 Inbound provider webhooks | Per-provider signature or shared-secret verification before payload parsing. Unverified events produce zero state change. Duplicate events dedup on the provider event identifier per tenant. | SEC-017 trace; DATA-TENANCY Table 2 |

## 5. Defence-in-depth layers

Writers organise controls into five layers. A failure in one layer leaves the remaining layers in force. No single layer carries the full control duty for a door action.

### 5.1 Identity layer

The identity layer authenticates a named actor, a service account, a kiosk service, or a controller, and resolves tenant scope at the crossing. Proposed duties: Authorization Code flow with PKCE for office, PWA, recipient, and operator field surfaces per SEC-002 and SEC-003; device authorization grant for the CLI per SEC-004; client credentials grant or API key presentation for the partner leg per SEC-005 subject to the BC-04 ruling; device-bound kiosk credential per SEC-016; one mTLS client certificate per controller per SEC-020. Access credential issue, revocation, and lockout follow SEC-006 to SEC-008. Token lifetimes, refresh rotation, reuse detection, signing key rotation, and password hashing values read Unknown per SEC-010 and API-AUTHIDEM Table 2. The sibling identity document owns MFA policy per persona, credential lifecycle detail, and token value proposals.

### 5.2 API layer

The API layer enforces authorization and tenant scope before a module handler runs or a door command issues. Proposed duties: scope and role together per endpoint with HTTP 403 `forbidden` on mismatch per SEC-011; actor scope ceilings per SEC-012 to SEC-016; evidence clearance gate per SEC-019; tenant claim and path compare at BC-10 with `tenant_mismatch` and `not_found` results per SEC-018; idempotency keys scoped to tenant, subject, and endpoint per SEC-024; audit attribution per SEC-025; zero secret echo in problem responses per SEC-026. Presentation hiding in a client carries zero authorization weight. The platform API enforces each decision.

### 5.3 Device leg layer

The device leg carries controller identity, command integrity, and telemetry validation across TZ-04 and TZ-05. Proposed duties: enrolment with one-time token burn and certificate binding per SEC-020; mutual TLS per controller with topic binding per SEC-020; command correlation identity and single-actuation rule per INV-25 and SEC-021; expiry rejection at the platform and at the controller per INV-26 and SEC-022; QoS 2 publish with zero retain for door-moving commands per SEC-023 and the [device command protocol](../09-hardware/device-command-protocol.md) (HW-CMDPROTO); dedup on command identity at the controller and at the platform per HW-CMDPROTO Section 6. Command payload signing reads Unknown per SEC-023. Writers claim zero signing control. The sibling device and hardware security document owns device leg control detail with A10 input.

### 5.4 Data layer

The data layer enforces tenant scope at storage, cache, queue, export, and backup surfaces. Proposed duties: one tenant identity per record per INV-01 to INV-04 and SEC-017; transaction-scoped context with `SET LOCAL` or `set_config(..., true)` as the first statement per DATA-TENANCY Section 4.1; fail-closed empty context per DATA-TENANCY Section 4.2; non-owner application role with zero bypass attribute per DATA-TENANCY Section 4.3; pool duties per DATA-TENANCY Section 4.4; policy template per tenant table per DATA-TENANCY Section 5; append-only custody events with compensating corrections per INV-34 and SEC-025. Writers state zero enforced policy at baseline. The TEN-01 to TEN-16 catalogue in DATA-TENANCY Section 7 states the negative test cases. Execution evidence reads Unknown for each case.

### 5.5 Physical layer

The physical layer governs door outcomes, maintenance, emergency access, and tamper handling at the locker. Proposed duties: door completion on observed door state per INV-24 and SAF-001; opened compartment and occupancy match per INV-27 and SAF-002; maintenance exclusion and return gate per INV-29 and SAF-003; tamper and forced-open alert, freeze, and inspection per SAF-004; jam hold with zero second command per SAF-005 and INV-24; power-loss reconciliation with zero automatic command replay per SAF-006; emergency record, dual-control default, and post-action review per INV-30, SEC-027, and SAF-008; provisioning test before assignment enablement per INV-28 and SAF-007. Per-model sensor presence, tamper signal, break-glass capability, door timers, and power-loss safe state read Unknown pending device profile records per HW-SAFETY Sections 8 and 9.

## 6. Encryption posture

Writers state the encryption posture as Proposed design. Writers claim zero deployed encryption setting, zero product selection, and zero key value in this document.

### 6.1 In transit

The platform uses TLS for client-to-platform crossings BC-01 to BC-05 and BC-10 to BC-13. ARCH-TRUST states TLS 1.3 for BC-01 and BC-04. The platform uses mutual TLS for controller-to-gateway crossings BC-06 and BC-07 per SEC-020, and TLS for the enrolment certificate signing request exchange per BC-06. Outbound webhooks travel over HTTPS with HMAC-SHA256 signatures per BC-12. Certificate expiry period, rotation window, and revocation latency read Unknown per SEC-020. Token and signing key values read Unknown per SEC-010.

### 6.2 At rest

The platform encrypts TZ-07 artifacts at rest under the Proposed design: PostgreSQL and TimescaleDB data files, Redis persistence, backup artifacts, export files and object storage objects, and secret values in custody. Each artifact carries tenant scope labels per ARCH-TRUST Section 6. Writers state zero algorithm, zero key length, zero product, and zero key custody mechanism in this document. A16 and A12 record values at build time in the deployment architecture and the key management design under SEC-010. Retention and disposal of encrypted artifacts follow INV-31 and INV-32 gates with period values Unknown pending A13.

### 6.3 Key management pointers

Writers place key management detail in two homes. HW-IDENTITY states controller certificate lifecycle, enrolment trust anchor, generation location Unknown per model, rotation, suspension, revocation, replacement, transfer, and decommission duties. API-AUTHIDEM Table 2 states token lifetimes, refresh rotation, signing key rotation, password hashing parameters, controller certificate values, and QR credential values as Unknown with proposing and approving owners per SEC-010. This document adds zero key value and zero rotation period.

### 6.4 Secret handling

The platform stores secret values under logical names in TZ-06 or TZ-07 custody per ARCH-TRUST Section 2. CLI tokens live in the operating system keychain per SEC-004 with zero plaintext fallback. Webhook signing secrets store under encryption, return to zero callers after registration, and rotate through the integrations API per ARCH-TRUST Section 6. Logs, audit records, error responses, dry-run previews, and crash reports carry zero PIN value, zero full QR payload, zero access token, zero refresh token, zero client secret, zero webhook signing secret, and zero `Authorization` value per SEC-026.

## 7. Logging, monitoring, and audit duties

Writers state logging duties at architecture level. The sibling Phase 11 incident response and security operations document owns incident workflow, alert routing, breach duties, and operations cadence. Writers name that document in words in this document. Readers find incident workflow, alert routing, breach duties, and operations cadence in [incident-response-and-security-operations.md](incident-response-and-security-operations.md) (SEC-IR).

Proposed duties:

- The platform writes an audit record for each mutation and each security denial with actor, tenant identity, endpoint, trace identifier, and outcome per SEC-025.
- The platform writes a security log entry for each cross-tenant failure with both tenant identities and the actor per SEC-017. Each denial records the actor at the holder, kiosk, partner, CLI, and gateway surfaces.
- The platform alerts ACT-03 and ACT-11 on tamper and forced-open reports per SAF-004, on emergency openings per HW-SAFETY Section 2, and on evidence clearance failures per SEC-019.
- The platform raises a security alert on a custody chain integrity failure per INV-34 and SEC-025.
- Log queries run under caller scope and role. Problem responses carry the resolved tenant identity and zero foreign tenant data per ARCH-TRUST Section 6.
- Monitoring holds thresholds as Unknown. Alert thresholds, correlation windows, and review cadence values wait for the incident document and A12 review.

Writers claim zero deployed log pipeline, zero alert rule, and zero monitoring dashboard at baseline. Evidence status for this layer: Gap.

## 8. Roles and accountability

A12-security-architect owns this document. A13-privacy-compliance-specialist reviews privacy gates at the data layer, retention gates at INV-31 and INV-32, and offline ruling input at SEC-009. A10-iot-hardware-architect reviews device leg and physical layer duties. A0-documentation-architect reviews document structure and cross-document links.

Actor scope ceilings sit in SEC-012 to SEC-016: ACT-01 Platform Admin, ACT-02 Tenant Admin, ACT-03 Site Manager, ACT-04 Customer, ACT-05 Courier, ACT-06 IT Admin, ACT-07 Law Enforcement Officer, ACT-08 Maintenance Technician, ACT-09 Finance Manager, ACT-11 Security Auditor, and ACT-12 Support Agent. ACT-11 holds audit read scope and holds zero audit edit right. ACT-12 holds rental lookup, parcel oversight, and dashboard read scopes per SEC-015. Support elevation follows DATA-TENANCY Section 6 with case-bound, time-boxed grants under the application role and row-level security. Person names for approver roles read Unknown. Approval record for this document: none. Approver: Unknown.

## 9. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Partner leg contract form: client credentials grant against API key presentation, plus key format and rotation values | A12-security-architect with A11 input | BC-04 enforcement and SEC-005 trace hold Contradictory until the ruling record lands |
| 2 | Token lifetimes, refresh rotation and reuse detection, signing key rotation, password hashing parameters, and key management design | Security Consultant function proposes; Security Engineer function approves with A12 review | SEC-010 values read Unknown; client builds wait |
| 3 | Controller certificate expiry period, rotation window, revocation latency, and overlap rule | A10-iot-hardware-architect proposes; Security Engineer function approves with A12 review | SEC-020 values read Unknown; HW-IDENTITY Section 9 carries the device detail |
| 4 | Offline credential acceptance limit, cache validity window, and queued confirmation rule | Compliance Officer function (A13) with A12 review | SEC-009 fail-closed default holds; THR-30 in SEC-THREAT stays open |
| 5 | Emergency dual-control rule and authorised-person list per tenant | Information Security Lead function (A12-security-architect) | SEC-027 and INV-30 hold Contradictory status; HW-SAFETY Section 2.2 carries the record |
| 6 | Door command payload signing rule | A10-iot-hardware-architect with A12 review through the device profile record | SEC-023 claims zero signing control at issue |
| 7 | Encryption product, algorithm, key length, and key custody mechanism for data at rest | A16-cloud-devsecops-architect with A12 review | Section 6.2 values read Unknown |
| 8 | Force row-level security decision and final role privilege grants | A9-data-multitenancy-architect with A12 review | DATA-TENANCY Section 5 template variant and owner path risk |
| 9 | Monitoring thresholds, alert rules, and review cadence | A12-security-architect with operations input in the sibling incident document | Section 7 values read Unknown |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

Writers trace Section 2 to INV-01 to INV-04, INV-24, INV-25, INV-26, INV-30, and INV-34. Writers trace Section 3 to TZ-01 to TZ-08 in ARCH-TRUST Section 2. Writers trace Section 4 to BC-01 to BC-13 in ARCH-TRUST Section 3. Writers trace Section 5.1 to SEC-001 to SEC-010 and SEC-020. Writers trace Section 5.2 to SEC-011 to SEC-019 and SEC-024 to SEC-026. Writers trace Section 5.3 to SEC-020 to SEC-023 and HW-CMDPROTO. Writers trace Section 5.4 to SEC-017, SEC-018, SEC-025, and DATA-TENANCY Sections 4, 5, and 7. Writers trace Section 5.5 to SAF-001 to SAF-008 and HW-SAFETY. Writers trace Section 6 to SEC-005, SEC-010, SEC-020, and SEC-026. Writers trace Section 7 to SEC-017, SEC-019, SEC-025, SEC-026, SAF-004, and INV-34.

## 10. Verification duties

Writers claim zero executed test for this document. Test evidence: none. Product implementation evidence in the tracked repository: none.

Verification claims wait for artefact records in these homes: TEN-01 to TEN-16 execution records per DATA-TENANCY Section 7 and SEC-018; AC-021 negative cross-tenant records per the acceptance criteria catalogue trace in DATA-TENANCY Section 7; hardware-in-the-loop records per the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md) (HW-TESTPLAN); tabletop and inspection records per HW-SAFETY Section 8. A skipped case records outcome Blocked with a cause. Writers claim a Verified control from a design statement in zero case.

## 11. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A12-security-architect | Initial Phase 11 draft: seven security principles, TZ-01 to TZ-08 enforcement table with Gap evidence status, BC-01 to BC-13 enforcement summary, five defence-in-depth layers, encryption posture with HW-IDENTITY and API-AUTHIDEM pointers, logging and monitoring pointer to the sibling incident document, roles, and nine open decisions | Pending A13, A10, and A0 review |
