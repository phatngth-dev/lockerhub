---
id: SEC-IDENTITY
title: LockSys Identity, Access, and Credential Security
status: draft
owner: A12-security-architect
reviewers:
  - A13-privacy-compliance-specialist
  - A9-data-multitenancy-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "e0de270b65d9bbbd47dae54cee8efbc34e3eb92c"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
  - ISO/IEC 27001:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Identity, Access, and Credential Security (SEC-IDENTITY)

Owner: A12-security-architect. Reviewers: A13-privacy-compliance-specialist, A9-data-multitenancy-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation and claims zero executed test.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

## 1. Purpose and scope

A12 uses this document for Phase 11 activity 3: identity, MFA, authorization with RBAC and ABAC attributes, device identity, credential lifecycle, secret and key and certificate management, encryption, secure logging, audit, and rate limits. Incident response duties sit in the companion incident response document in this folder (SEC-IR).

Writers take authentication and credential statements SEC-001 to SEC-010, authorization and tenant isolation statements SEC-011 to SEC-020, and command integrity and audit statements SEC-021 to SEC-027 from the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Writers take per-surface authentication rules, token value tables, and tenant propagation from the [authentication and idempotency standard](../08-interfaces/authentication-and-idempotency.md) (API-AUTHIDEM). Writers take session lifecycle, credential storage, tenant switch, and revocation measure duties from the [frontend security and session model](../11-application-engineering/frontend-security-and-session-model.md) (APP-SECUI). Writers take credential states and transitions from the [credential lifecycle state machine](../03-domain/state-machines/credential-lifecycle.md) (SM-CRED). Writers take device identity, enrolment, rotation, and revocation duties from the [device identity and key management document](../09-hardware/device-identity-and-key-management.md) (HW-IDENTITY). Writers take actor anchors ACT-01 to ACT-12 from the [persona and role catalog](../01-product/persona-role-catalog.md).

Writers mark each rule Proposed. Writers hold each token lifetime, rotation period, and retention window Unknown where Section 10 records Unknown. An Unknown value approves zero behavior.

## 2. Identity model per actor class

Table 1 binds one identity rule to each actor class. The gateway authenticates each request and resolves tenant identity before a module handler runs (SEC-001). A client-supplied tenant header, query value, or body field carries zero authority on each surface in Table 1.

| Actor class | Identity rule (Proposed) | Trace |
|---|---|---|
| Office staff, ACT-01, ACT-02, ACT-03, ACT-06, ACT-07, ACT-08, ACT-09, ACT-11, ACT-12 (SURF-01) | OAuth and OIDC Authorization Code flow with PKCE. MFA for each office session and each elevated scope. A tenant switch completes a fresh sign-in or an MFA step-up before the switch takes effect. On session expiry the surface presents a sign-in again dialog and submits zero queued mutation after sign-in. | SEC-002; API-AUTHIDEM Table 1; APP-SECUI Sections 2 and 5 |
| Field operator ACT-05 and ACT-08, recipient ACT-04 (SURF-02, SURF-03) | The same Authorization Code flow with PKCE, scoped to the actor record and the owning tenant. Each surface validates credentials against the platform record online. | SEC-003; API-AUTHIDEM Table 1 |
| CLI operator (SURF-05) | OAuth 2.0 device authorization grant with MFA in the browser. Tokens rest in the operating system keychain keyed by profile, base URL, and subject. | SEC-004 |
| Partner integrator ASTAKE-INT-01 (SURF-06) | Partner credential presentation in a form pending the A12 ruling (client credentials grant against API key presentation), with a narrow granted scope however the credential presents (`integrator.read`, `integrator.write`, plus resource scopes a tenant administrator grants at application registration). The platform resolves tenant and scope from the registration record at call time. | SEC-005; API-AUTHIDEM Table 1 |
| CI service account | Client credentials grant. The pipeline holds client identity and secret in the CI secret store. The CLI reads each value from the environment and holds the token in memory for the process lifetime. | SEC-005 |
| Kiosk service (SURF-04) | A device-bound credential tied to the site enrolment record. The presenting holder proves access with a locker credential (PIN, QR, RFID, or biometric where a device profile supports the type). The platform validates assignment match and expiry before command issue. The kiosk holds zero persistent holder session and zero direct data tier access. | SEC-003, SEC-016 |
| Locker controller | Mutual TLS with one client certificate per controller. HW-IDENTITY owns enrolment, trust anchor, rotation, suspension, revocation, and decommission duties. | SEC-020; HW-IDENTITY Sections 2 to 5 |
| Walk-up recipient and guest holder | Presentation of a locker credential with zero account session. Each task binds to one short kiosk session with a full wipe at completion, timeout, and return to the attract screen. | SEC-003, SEC-008 |

Writers record one contract difference for the partner leg. SEC-005 states the client credentials grant. The trust boundary record BC-04 states API key presentation as the Proposed contract and holds key format, rotation, and session issuance values Unknown for A12 review. A12 holds the partner leg contract form as an open decision in Section 10. A builder holds a partner leg from zero statement in Table 1 until A12 records the form.

Writers state one step-up rule for human actors. An elevated scope completes an MFA step-up (SEC-002). A failed assertion issues zero session. A scope narrows a role at each gateway check and expands zero role rights (SEC-011).

## 3. Authorization model: RBAC roles and ABAC attributes

The gateway checks OAuth scope and RBAC role together on each endpoint. A scope and role mismatch returns HTTP 403 `forbidden` with an audit record where the audit rule applies (SEC-011). Interface hiding counts as presentation. A client passes zero permission test on hiding alone. The CLI carries zero authority past the web office authority for the same actor (SEC-004).

RBAC grants sit in SEC-012 to SEC-016. ACT-01 holds platform scope and ACT-02 holds one tenant scope (SEC-012). ACT-03 and ACT-06 hold site and device scopes with stated exclusions (SEC-013). ACT-07 and ACT-08 hold evidence and work order scopes with stated exclusions (SEC-014). ACT-09, ACT-11, and ACT-12 hold billing, audit, and support scopes with stated exclusions (SEC-015). ACT-04 and ACT-05 hold own-record and assigned-task scopes (SEC-016). The [page, API, and permission matrix](../11-application-engineering/page-api-permission-matrix.md) (APP-MATRIX) owns the screen-to-role-to-endpoint mapping. The [role navigation permission matrix](../../design/docs/role-navigation-permission-matrix.md) (UX-RBAC) owns role-by-surface grants, tenant switching rules, and elevation rules. This document owns the enforcement rule and the attribute duties in Table 2.

| ABAC attribute | Duty (Proposed) | Failure outcome | Trace |
|---|---|---|---|
| Tenant identity | Each record carries one tenant identity. The gateway compares the token tenant claim with the path tenant identifier before a module handler runs. | HTTP 403 `tenant_mismatch`. A foreign resource identifier returns `not_found` with zero protected content. Each cross-tenant failure writes a security log entry naming both tenant identities and the actor. | SEC-017, SEC-018; API-AUTHIDEM Section 4 |
| Site and facility scope | ACT-03 acts inside the assigned site scope. A controller certificate binds one tenant, one facility, and an enumerated locker set. | A message with topic identifiers outside the certificate binding rejects at the gateway. | SEC-013, SEC-020; HW-IDENTITY Section 4 |
| Evidence clearance | ACT-07, ACT-11, and an ACT-01 or ACT-02 administrator with an evidence grant hold the Evidence facet. | HTTP 403 with a security alert. The surface renders zero custody content and zero edit or delete action. | SEC-019 |
| Credential scope | Each Access Credential scopes to one tenant and to one compartment or one named compartment set, with a stated expiry time or a stated use count. | Presentation outside scope denies before command issue and increments the failure counter under Section 4.2. | SEC-006 |
| Shift and assignment scope | ACT-05 acts inside the signed-in shift and the assigned task. ACT-08 acts inside the assigned work order. | An out-of-shift or out-of-assignment call denies at the gateway. | SEC-014, SEC-016 |
| Grant scope and dates | An elevation grant names person, ACT anchor, tenant or site scope, approver, permitted areas, and start and end dates. ACT-12 elevation expands zero tenant scope. | Expiry returns the surface to the base grant at the next gateway check. | UX-RBAC Section 6; APP-SECUI Section 9 |

Writers trace tenant propagation to the transaction-scoped pattern in API-AUTHIDEM Section 4 and to the [multi-tenancy and row-level security document](../07-data/multi-tenancy-and-rls.md) (DATA-TENANCY). An absent tenant context fails closed with zero tenant rows returned, a handler abort before the first tenant query where the context assert fails, and a security log entry (DATA-TENANCY Section 4.2). A9 reviews each propagation duty against the TEN negative cases in DATA-TENANCY Section 7. Execution evidence for each case reads Unknown at issue.

## 4. Authentication duties

### 4.1 Per-request duties and failure outcomes

The platform authenticates each API request and resolves tenant identity before a module handler runs (SEC-001). Table 3 states one failure outcome per denial class.

| Denial class | Platform outcome (Proposed) | Record written |
|---|---|---|
| Unauthenticated request | Denial before handler execution | Security log entry (SEC-001) |
| Scope and role mismatch | HTTP 403 `forbidden` | Audit record where the audit rule applies (SEC-011) |
| Token tenant claim and path tenant mismatch | HTTP 403 `tenant_mismatch` | Security log entry naming both tenant identities and the actor (SEC-017) |
| Foreign resource identifier | `not_found` with zero protected content and zero existence confirmation | Security log entry per cross-tenant attempt (SEC-017) |
| Evidence clearance failure | HTTP 403 with zero custody content | Security alert and audit record per export path (SEC-019) |
| Assertion replay or failed MFA | Zero session issued | Authentication failure record (APP-SECUI Section 10) |

### 4.2 Lockout duties (BR-15)

Table 4 states the presentation failure duties. A successful presentation resets the failure counter to zero before the next presentation counts (SEC-007, SM-CRED Section 4).

| Trigger | Platform action (Proposed) | Record and alert |
|---|---|---|
| Fifth failed presentation | Lock the credential for 30 minutes. Access denies inside the lock window. | Lockout audit event. Alert to the issuer and ACT-12. ACT-11 receives the alert for evidence scope. |
| Lock window ends | Return the credential to Active. | Lockout expiry audit event. |
| Tenth failed presentation | Revoke the credential. Active sessions terminate. Zero reactivation path exists for the same credential record. | Revocation audit event with actor and time (SEC-007). |

Writers hold two counter values Unknown. The failure counting window for the fifth and tenth thresholds reads Unknown. The counter value after lock window expiry reads Unknown. The Compliance Officer function (A13) owns each value with A12 review (SM-CRED Section 7). A lockout test passes on the threshold and window duties in Table 4 and waits for the two Unknown values on window-scoped cases.

### 4.3 Session and token lifetimes

Table 5 states each lifetime value as Unknown. Writers invent zero values in this document. The Security Consultant function proposes each value. The Security Engineer function approves each value with A12 review (SEC-010). Client builds wait for approved values.

| Item | Value | Proposing owner | Approving owner |
|---|---|---|---|
| Office web access token lifetime | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| Office web refresh token lifetime and rotation rule | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| Refresh token reuse detection rule | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| Field web and recipient access and refresh token lifetimes | Unknown | Security Consultant function with frontend input | Security Engineer function with A12 review |
| Partner and CI service access token lifetime | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| CLI operator access and refresh token lifetimes | Unknown | Security Consultant function with CLI owner input | Security Engineer function with A12 review |
| Signing key rotation period for access tokens and QR credentials | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| Password hashing parameters | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| Key management design | Unknown | Security Consultant function with A16 input | Security Engineer function with A12 review |
| Controller certificate expiry period and rotation window | Unknown | A10-iot-hardware-architect | Security Engineer function with A12 review |
| QR credential expiry, denylist refresh interval, and maximum offline window | Unknown | Security Consultant function with A10 input | Security Engineer function with A12 review |
| Idle timeout per human surface | Unknown | Security Engineer function with A12 review | Security Engineer function with A12 review |

Writers trace Table 5 to SEC-010 and to API-AUTHIDEM Table 2. A rotation value in Table 5 supports zero test pass claim until the approving owner records the value in a decision record.

## 5. Credential lifecycle

SM-CRED tracks one Access Credential record from issue to a terminal state. A valid presentation authorizes a door command request. A valid presentation completes zero custody, rental, or return step. Hardware confirmation completes the physical step, and SM-CRED discharges a single-use credential at confirmed retrieval.

| State | Meaning | Exit duty |
|---|---|---|
| IssuedInactive | Issuer created the credential bound to one holder, one tenant, and one assignment or scope | Holder confirms identity and activates, or an expiry rule closes the record |
| Active | Holder activated the credential. Presentations accept validation. | Presentation validates to PresentedAwaitingOutcome, or lockout, loss report, expiry, or revocation closes the active leg |
| PresentedAwaitingOutcome | Software validation passed. The door leg stays pending under hardware confirmation. | Confirmed leg returns a multi-use credential to Active or discharges a single-use credential. A failed leg returns the credential to Active with zero discharge. |
| LockedOut | Failure counter reached five inside the counting window | Window expiry returns the credential to Active, or a tenth failure revokes the credential |
| LostReported | Holder or ACT-12 reported the loss. Revocation action stays pending. | Revocation executes before a replacement issue. A replacement takes a new credential record. |
| Revoked | Credential invalidated in the platform record. Sessions terminated. Terminal state. | Zero exit. A replacement credential carries a new identity (BR-14). |
| Expired | Expiry time passed under the stated rule. Terminal state. | Zero exit. A fresh issue creates a new record. |
| Discharged | Single-use credential consumed by hardware-confirmed retrieval. Terminal state. | Zero exit. A second pickup under the same assignment needs a fresh issue. |

Writers state six lifecycle duties.

1. **Issue.** The issuer binds one holder, one tenant scope, one compartment scope or one named compartment set, and a stated expiry time or a stated use count. Each issuance writes an audit event naming issuer, holder, scope, and expiry rule (SEC-006). A guest credential scopes to one compartment, carries a time limit, notifies the host at issuance, and logs each use with holder and compartment identity. Guest duration reads Unknown. Tenant configuration owns the value (SEC-008).
2. **Activate.** The holder confirms identity at the recipient surface or kiosk. An identity mismatch blocks activation, records the mismatch, and routes the holder to ACT-12 support (SM-CRED Section 5).
3. **Use.** The platform validates type proof, assignment match, expiry, and lock state online before command issue. Success resets the failure counter. The credential stays undischarged pending the hardware outcome. A duplicate presentation during a pending leg rejects with zero second door command for the same leg (SM-CRED Section 5).
4. **Lock.** The fifth failed presentation locks the credential for 30 minutes under Table 4. A locked credential issues zero door command.
5. **Revoke.** Revocation invalidates the credential in the platform record, terminates active sessions for the credential, and logs the revocation with actor and time (SEC-007). Manual revocation follows loss report, issuer instruction, or security cause. ACT-01, ACT-02, or the issuing custodian revokes inside scope. ACT-11 receives revocation records for evidence scope (SM-CRED Section 4).
6. **Expire and discharge.** Expiry closes the credential at the recorded time under the rule stated at issue. Discharge fires at hardware-confirmed retrieval under a single-use credential, zero discharge at presentation (SM-CRED Sections 4 and 6).

Writers state the revocation measure in full. KPI-06 in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) defines elapsed time from revocation record timestamp to invalidation effective timestamp per credential, reported as median and 95th percentile values with the revocation count over the calendar month cohort opened in the month. The KPI-06 target value reads Unknown. The Compliance Officer function (A13) owns the target. Propagation to a disconnected device reports as a distinct measure with target Unknown. CMD-06 bounds offline propagation through the cached allowance window expiry. The lag value reads Unknown. Each surface shows the platform revocation time and the propagation state where the platform reports a state. Each surface claims zero instant device effect past platform reach (APP-SECUI Section 8).

Writers state the offline default. The platform accepts zero credential at a device with zero reach to the platform record under the fail-closed Proposed default. A door command issues zero times on a cached credential with zero platform validation (SEC-009). The offline acceptance limit, cache validity window, and queued confirmation rule read Unknown pending the ruling in Section 10.

## 6. Secrets management

This section names secret classes and custody duties. This section carries zero secret values. A secret value enters zero document, zero log record, zero audit record, zero error response, and zero dry-run preview (SEC-026).

| Secret class (name) | Custody rule (Proposed) | Return rule | Rotation duty |
|---|---|---|---|
| Partner client secret | Integrator custody at the partner side. Value format reads Unknown pending the Section 10 ruling. | The platform returns zero credential material in response bodies. | Rotation period Unknown under SEC-010. |
| CI service secret | CI secret store. The CLI reads the value from the environment at run time. | Zero value in code, logs, or terminal output. | Rotation period Unknown under SEC-010. |
| Webhook signing secret, one per subscription | Platform store under encryption. Each delivery signs with HMAC-SHA256 over timestamp and raw body (SEC-005). | Shown once at registration. Zero return to callers after registration. | Rotation through the integrations API. Period Unknown under SEC-010. |
| Token signing keys (access tokens, QR credentials) | Platform key custody under the key management design. | Zero value in any response, log, or record. | Rotation period Unknown under SEC-010. |
| Password hashing parameters | Parameter set held under the key management design. | Zero password value in any record. | Parameter values Unknown under SEC-010. |
| Controller provisioning token | One-time token presented at enrolment. The platform burns the token at issue. Token issue records actor, tenant, facility, device identity, and time with zero token value in the record. | Zero value after burn. | One-time use. A second enrolment under one token fails (SEC-020). |
| Controller private key | Per HW-IDENTITY Section 3. Generation location and storage location read Unknown per model. | Zero value in platform logs, audit records, error responses, or previews. | Rotation and renewal under HW-IDENTITY Section 3.2. Periods Unknown. |
| CLI access and refresh tokens | Operating system keychain keyed by profile, base URL, and subject. Keychain absence fails closed with exit 3 and zero plaintext fallback. | Zero token value in config files, environment files, log lines, arguments, or standard output (SEC-004). | Refresh rotation and reuse detection Unknown under SEC-010. |
| Browser access token | Short-lived token in the Proposed in-session store (APP-SECUI Section 4). | Zero refresh token value in script-readable storage. | Lifetime Unknown under Table 5. |

Writers state three rotation duties. Each rotation issues a successor under the same scope and records predecessor and successor references with zero secret values. A rotation expands zero tenant scope and zero role rights. A rotation failure leaves the predecessor in force until the successor activates, or access denies under the expiry rule for the class. Each period value reads Unknown in Table 5. A test passes on scope, reference, and zero-value duties and waits for period values.

## 7. Encryption duties

Table 6 states one encryption duty per leg. Each duty carries Proposed status. Key management design values read Unknown under SEC-010.

| Leg | Duty (Proposed) | Trace |
|---|---|---|
| API traffic in transit | TLS 1.3 as a Proposed target per API exchange (pending the SEC-010 key management decision). | NFR-010 target; IFR-004 in the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) |
| Sensitive data and endpoint secrets at rest | AES-256 as a Proposed target (pending SEC-010). Endpoint secrets store under the Proposed target and return zero values after registration. | NFR-009 target; IFR-019 |
| Webhook delivery integrity | HMAC-SHA256 signature over timestamp and raw body. Timestamp and signature headers ride each delivery. Consumers verify before payload parsing. | SEC-005 |
| Controller leg | Mutual TLS with one client certificate per controller. A shared fleet certificate carries zero authorization. | SEC-020; HW-IDENTITY Section 2 |
| Password storage | Hashing under approved parameters. | Parameters Unknown under SEC-010 |
| Key custody | Key generation, storage, rotation, and revocation under a recorded key management design. | Design Unknown under SEC-010 |

Writers state one crossing invariant from the trust boundary record. Channel encryption substitutes for zero sender authentication. Sender authentication substitutes for zero tenant scope checks. A builder configures the Proposed TLS 1.3 target per crossing (BC-01 and BC-04 scope per ARCH-TRUST) and holds sender authentication and tenant scope checks as distinct gateway duties.

## 8. Secure logging and audit

Writers state four logging duties.

1. **Append-only custody audit.** Custody events for parcel, rental, key, IT asset, and evidence records stay append-only. Zero application role holds update or delete privilege on a logged custody event. A correction writes a compensating event with a reference to the original event identity. Evidence custody events carry tamper-evident integrity protection. An integrity check failure raises a security alert (SEC-025).
2. **Attribution.** Each mutation and each security denial writes an audit record with actor, tenant, endpoint, and trace identifier (SEC-025). Each cross-tenant failure names both tenant identities and the actor (SEC-017). Each evidence export writes a log record with actor, time, scope, and format (SEC-019).
3. **Zero secret values.** Zero PIN value, zero full QR payload, zero access token, zero refresh token, zero client secret, zero webhook signing secret, and zero `Authorization` value enter a log, an audit record, an error response, a dry-run preview, or a crash report. Records carry a credential event reference, locker identity, actor reference, tenant identity, and trace identifier with zero credential value. A problem response echoes zero submitted credential value in the detail field (SEC-026).
4. **Completeness measure.** Audit completeness follows KPI-10 in the business KPI and measurement model. The expected-event denominator reads Unknown. ACT-11 holds audit read and export scope with zero modification rights (SEC-015). A completeness claim waits for the denominator value.

Writers state one correlation duty for log records. One correlation identity joins the authorization record, the command, the ack, the sensor evidence set, and the completion or divergence record (SEC-021). Support staff trace a step through the correlation reference with zero credential value in the reference.

## 9. Rate limits

The platform returns `X-RateLimit-Limit`, `X-RateLimit-Remaining`, and `X-RateLimit-Reset` on each response. The platform returns `Retry-After` on each HTTP 429 response with a `rate_limited` problem. Clients honour `Retry-After` values (IFR-009, IFR-014). Each denial writes an audit or security log record where the denial rule in Table 3 applies.

| Limit class | Value | Owner role | Effect |
|---|---|---|---|
| Numeric limits per client class (office, field, recipient, partner, CI, CLI) | Unknown | A11-messaging-integration-architect with operations evidence | Header and 429 duties hold. Numeric contract tests wait for values. |
| Per-compartment door command limits | Unknown | A11 with ACT-10 evidence and broker capacity evidence | Storm handling holds in words: rate-limit per compartment, reject expired commands in bulk, alert ACT-10. |
| Webhook retry counts and backoff schedule | Unknown | A11 with operations ruling | Retry triggers and `Retry-After` honour hold (IFR-020). |
| Reconnect backoff base, cap, and jitter range | Unknown | A11 with ACT-10 evidence | Increasing delay with jitter holds in shape. Values stay unset. |

Writers set zero numeric rate limit values in this document. A contract test passes on header presence, 429 handling, and `Retry-After` honour and waits for numeric values on limit-scoped cases.

## 10. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Partner leg contract form: client credentials grant versus API key presentation, key format, rotation cadence, and session issuance | A12-security-architect with A11-messaging-integration-architect input | Section 2 partner row holds both records in force. A builder waits for the recorded form. |
| 2 | Token lifetimes, refresh rotation and reuse detection, signing key rotation, password hashing parameters, and key management design (Table 5) | Security Consultant function proposes. Security Engineer function approves with A12 review. | Section 4.3 values stay Unknown. Client builds wait. |
| 3 | Offline credential scope, cache validity window, and queued confirmation (SEC-009) | Compliance Officer function (A13) with A12 review. Sponsor acceptance covers the bounded revocation lag. | Section 5 offline default tests fail-closed. Offline door authority stays denied in the Proposed default. |
| 4 | Controller certificate expiry period, rotation window, revocation latency, and clone detection thresholds | A10-iot-hardware-architect proposes with A12 review per HW-IDENTITY Section 9 | Device leg values stay Unknown. HW-IDENTITY owns each record. |
| 5 | Legacy header surface inspection list and per-surface mapping verdicts | A7-dotnet-backend-architect owns the list. A12-security-architect owns verdict review per API-AUTHIDEM Section 9. | Legacy header equivalence holds Contradictory until a mapping record lands per surface. |
| 6 | Guest credential duration | Compliance Officer function (A13). Tenant configuration owns the value. | Section 5 scope and logging duties hold. Duration tests wait for tenant values. |
| 7 | MFA policy per persona and elevated scope catalogue | A12-security-architect | Section 2 step-up duties hold in shape. Per-persona factors wait for the policy record. |
| 8 | Numeric rate limits per client class and per-compartment command limits | A11-messaging-integration-architect with operations and ACT-10 evidence | Section 9 header duties hold. Numeric tests wait for values. |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 11. Evidence and status note

Writers mark each rule in this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Product implementation evidence in the tracked repository: none.

Writers trace Section 2 to SEC-001 to SEC-006 and SEC-016 to SEC-020. Writers trace Section 3 to SEC-011 to SEC-020 with APP-MATRIX and UX-RBAC pointers. Writers trace Section 4 to SEC-001, SEC-007, SEC-010, and BR-15. Writers trace Section 5 to SEC-006 to SEC-009, SM-CRED Sections 3 to 7, and KPI-06. Writers trace Section 6 to SEC-004, SEC-005, SEC-010, SEC-020, and SEC-026. Writers trace Section 7 to NFR-009, NFR-010, IFR-004, IFR-019, and SEC-005. Writers trace Section 8 to SEC-017, SEC-019, SEC-021, SEC-025, and SEC-026. Writers trace Section 9 to IFR-009, IFR-014, and IFR-020.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A12-security-architect | Initial Phase 11 draft (SEC-IDENTITY): identity model per actor class with partner leg open decision, RBAC and ABAC authorization with APP-MATRIX and UX-RBAC pointers, BR-15 lockout duties, session lifetime Unknown table, SM-CRED credential lifecycle with KPI-06 revocation measure, names-only secrets management, encryption duties, secure logging and audit, and rate limit Unknown table | Pending A13, A9, and A0 review |
