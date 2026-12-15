---
id: API-AUTHIDEM
title: LockSys Authentication, Tenant Propagation, and Idempotency Standard
status: draft
owner: A12-security-architect
reviewers:
  - A7-dotnet-backend-architect
  - A9-data-multitenancy-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b8da8ef7f9c89dfdef9ecfb0543e3dd3dcda6244"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289:2019
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Authentication, Tenant Propagation, and Idempotency Standard (API-AUTHIDEM)

Owner: A12-security-architect. Backend input: A7-dotnet-backend-architect. Reviewers: A7-dotnet-backend-architect, A9-data-multitenancy-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 09 writers produce sibling interface documents in the same run. Writers reference sibling Phase 09 documents by title in words and link no sibling Phase 09 file from this document until the Phase 09 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A12 uses this document for Phase 09 activity 3: authentication, authorization, tenant scoping, idempotency, and correlation IDs (activity 3 of the Phase 09 prompt). A7 carries backend input on enforcement points and stored-response handling. A9 carries tenancy input through the transaction pattern in Section 4.

Readers use this document to bind one authentication rule to each surface, to propagate tenant identity from the token claim into the database transaction, and to apply one idempotency rule to each mutating call. The [security requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) states SEC-001 to SEC-010 for authentication, SEC-011 to SEC-020 for authorization and tenant isolation, and SEC-021 to SEC-027 for command integrity and audit attribution. The [multi-tenancy and row-level security document](../07-data/multi-tenancy-and-rls.md) (DATA-TENANCY) states the tenant context carriers, the transaction-scoped pattern, and the TEN-01 to TEN-16 negative test catalogue. The [domain events and commands catalogue](../03-domain/domain-events-and-commands.md) (DOM-EVENTS) states the command idempotency key and expiry rules in CMD-01 to CMD-09 and Section 5. The [integration and trust boundaries document](../05-architecture/integration-and-trust-boundaries.md) (ARCH-TRUST) states crossings BC-01 to BC-13. [ADR-023](../05-architecture/architecture-decisions/ADR-023-identity-authentication.md) proposes OIDC sign-in with JWT access tokens and MFA as the target for human authentication and holds legacy header equivalence Contradictory.

Writers mark each rule Proposed. Writers state each token lifetime, rotation schedule, and retention window as Unknown where the sources fix zero value. An Unknown value approves no behavior.

## 2. Authentication per surface

Table 1 binds one authentication rule to each surface. The gateway authenticates each request and resolves tenant identity before a module handler runs (SEC-001). A client-supplied tenant header, query value, or body field carries zero authority on new surfaces (DATA-TENANCY Section 2.1).

| Surface | Rule (Proposed) | Source |
|---|---|---|
| Office web (SURF-01) | OAuth/OIDC Authorization Code flow with PKCE. MFA for each office session and each elevated scope. On session expiry the surface presents a sign-in again dialog and submits zero queued mutations on sign-in. | SEC-002; ARCH-TRUST BC-01 |
| PWA recipient and operator field web (SURF-02, SURF-03) | The same Authorization Code flow with PKCE as the office web surface, scoped to the actor record and the owning tenant. The surface validates credentials against the platform record online. | SEC-003; ARCH-TRUST BC-02 |
| Partner API (SURF-06) | Client credentials grant with a narrow granted scope (`integrator.read`, `integrator.write`, plus resource scopes a tenant administrator grants at application registration). The platform resolves tenant and scope from the registration record at call time. A service session holds zero escalation path into an interactive operator session. | SEC-005; ARCH-TRUST BC-04 |
| CI service account | Client credentials grant. The pipeline injects client identity and secret from the CI secret store. The CLI reads both values from the environment and holds the token in memory for the process lifetime. | SEC-005; security design Section 2 |
| CLI operator (SURF-05) | OAuth 2.0 device authorization grant with MFA in the browser. Tokens live in the operating system keychain keyed by profile, base URL, and subject. Detail sits in the CLI architecture document (sibling Phase 09 document, title in words). The CLI fails closed with exit 3 and holds zero plaintext fallback when the keychain stays unavailable. | SEC-004; ARCH-TRUST BC-03 |
| Kiosk service (SURF-04) | The kiosk service authenticates with a device-bound credential tied to the site enrolment record. The holder presents a locker credential (PIN, QR, RFID, or biometric) which the platform validates with assignment match and expiry checks before command issue. The kiosk holds zero persistent user session for a walk-up holder and holds zero direct data tier access. | SEC-003, SEC-016; ARCH-TRUST BC-05 |
| Device gateway (controllers) | Mutual TLS with one client certificate per controller. Shared fleet certificates carry zero authorization. Enrolment presents a one-time provisioning token with a locally generated key pair, burns the token at issue, and binds the certificate to one tenant, one facility, and an enumerated locker set. Decommission revokes the credential. | SEC-020; ARCH-TRUST BC-06, BC-07; DEV-001 to DEV-003 |

Writers record one contract difference for the partner leg. SEC-005 and the security design state the client credentials grant. ARCH-TRUST BC-04 states API key presentation as the Proposed contract on the partner leg and holds key format, rotation, and session issuance values Unknown for A12 review. Writers carry both statements in force as Proposed until A12 records the partner leg contract form (Section 9, item 2). A builder MUST NOT ship a partner leg from either statement alone.

Writers record one failure rule per surface. An unauthenticated request receives a denial and a security log entry (SEC-001). A scope and role mismatch receives HTTP 403 `forbidden` and an audit record where the audit rule applies (SEC-011). A token tenant claim and path tenant mismatch receives HTTP 403 `tenant_mismatch` (DATA-TENANCY Table 2). Channel encryption substitutes for zero sender authentication. Sender authentication substitutes for zero tenant scope checks (ARCH-TRUST Section 3).

## 3. Token lifetimes and rotation

Table 2 states each value as Unknown. Writers invent zero values in this document. The Security Consultant function proposes each value. The Security Engineer function approves each value with A12 review (SEC-010). Client builds wait for approved values.

| Item | Value | Proposing owner | Approving owner |
|---|---|---|---|
| Office web access token lifetime | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| Office web refresh token lifetime and rotation rule | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| Refresh token reuse detection rule | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| PWA access token and refresh token lifetimes | Unknown | Security Consultant function with frontend input | Security Engineer function with A12 review |
| Partner and CI service access token lifetime | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| CLI operator access token and refresh token lifetimes | Unknown | Security Consultant function with CLI architecture owner input | Security Engineer function with A12 review |
| Signing key rotation period for access tokens and QR credentials | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| Password hashing parameters | Unknown | Security Consultant function with A7 input | Security Engineer function with A12 review |
| Key management design | Unknown | Security Consultant function with A16 input | Security Engineer function with A12 review |
| Controller certificate expiry period and rotation window | Unknown | A10-iot-hardware-architect | Security Engineer function with A12 review |
| QR credential expiry, denylist refresh interval, and maximum offline window | Unknown | Security Consultant function with A10 input | Security Engineer function with A12 review |

Writers trace Table 2 to SEC-010 and to the token lifetime decision table in the security design (Section 2). A rotation value in this table supports zero test pass claim until the approving owner records the value in a decision record.

## 4. Tenant propagation (transaction-scoped context)

Writers adopt the DATA-TENANCY pattern as the propagation rule for each API request, job, webhook handler, and export generation run:

1. The crossing resolves tenant identity from an authoritative carrier (token tenant claim, partner registration record, controller certificate binding, kiosk enrolment record, job envelope, or webhook subscription record) and compares the identity against the path, key, certificate, device, subscription, or envelope value at the gateway (DATA-TENANCY Table 1 and Table 2; ARCH-TRUST BC-10).
2. The application opens a database transaction and sets context as the first statement: `SET LOCAL app.tenant_id = '<tenant-uuid>';` or the equivalent `set_config('app.tenant_id', '<tenant-uuid>', true)`. Domain code runs each tenant query under the transaction context with the application tenant predicate as a second layer (DATA-TENANCY Section 4.1).
3. An absent or empty context fails closed: zero tenant rows return, the handler aborts before the first tenant query where the context assert fails, and a security log entry records the failure (DATA-TENANCY Section 4.2).
4. A foreign resource identifier returns `not_found` with zero protected content and zero confirmation of existence. A path tenant mismatch returns `tenant_mismatch` at HTTP 403 before a module handler runs (SEC-018; DATA-TENANCY Section 2.2).
5. Each cross-tenant failure writes a security log entry naming both tenant identities and the actor (SEC-017).

Connection pool duties sit in DATA-TENANCY Section 4.4: transaction-only setting, transaction before tenant query, check-in reset, clean-start assert, scoped context object, and a separate bypass pool for platform jobs. A7 owns each duty at build time. A12 reviews each duty against the TEN cases in Section 8.

## 5. Authorization

The gateway checks OAuth scope and RBAC role together on each endpoint. A scope narrows a role and expands zero roles. The web office hides a facet or an action as presentation. The platform API enforces the same decision (SEC-011). The CLI carries zero authority beyond the web office for the same actor (SEC-004 trace; security design Section 3).

Readers find the actor-to-scope-to-API-group mapping in the [page and API permission matrix](../11-application-engineering/page-api-permission-matrix.md) (APP-MATRIX) and the per-actor allow and deny statements in SEC-012 to SEC-016 of SEC-CAT. This document owns the enforcement rule. APP-MATRIX owns the per-surface mapping. SEC-019 states the evidence clearance gate: ACT-07, ACT-11, and an ACT-01 or ACT-02 administrator with an evidence grant hold evidence access. A clearance failure returns HTTP 403 and sends a security alert.

## 6. Idempotency standard

Writers state one standard for each mutating API action (SEC-024; DOM-EVENTS Section 2.1 and Section 5.2):

| Rule | Standard (Proposed) |
|---|---|
| Client duty | The client sends one idempotency key per business intent on each mutating call. A header named `Idempotency-Key` carries the key (name Proposed, value format Unknown pending the API guidelines sibling document). |
| Key scope | The stored record scopes the key to tenant, operation (endpoint), authenticated subject, and key value. A repeat from a second tenant, subject, or operation holds zero relation to the first record. |
| First processing | The platform executes the intent once, stores the response under the scoped key, and returns the response. |
| Repeat with identical body | The platform returns the stored first response with zero state change. |
| Repeat with different body | The platform returns HTTP 409 `idempotency_conflict` with zero state change. |
| Retention window | Unknown. Stored records persist for a window A7 records with A12 review before client builds rely on replay behavior. |
| Server-issued commands | A door command carries one `commandId` and one idempotency key per authorized attempt. The controller actuates at most once per command ID. A repeat delivery returns the recorded ack or rejection outcome (DOM-EVENTS CMD-01, Section 5.2). |

Writers state three limits:

- Idempotency governs the platform record and the stored response. Transport delivery practice (for example MQTT QoS 2 per hop) contributes zero end-to-end business guarantee across issuer retries, queued intents, and reconnect replay (DOM-EVENTS Section 2).
- A human reissue after timeout or reconciliation carries a new correlation ID and a new command ID. A reissue reuses zero expired command (DOM-EVENTS CMD-01 compensation column).
- Cache and idempotency storage carry tenant scope on each key. A foreign-tenant read of an idempotency record returns zero cross-tenant hit (DATA-TENANCY TEN-06; SEC-017).

## 7. Correlation ID propagation

Writers state one propagation rule across web, API, events, and device commands. One correlation ID names one business attempt and joins the authorization record, the command, the ack, the sensor evidence set, and the completion or divergence record (DOM-EVENTS Section 2.1).

| Hop | Duty (Proposed) |
|---|---|
| Client to gateway | The client sends a correlation identifier on each mutating call where the client owns the business attempt. The gateway accepts the identifier or generates one where the client sends zero identifier. The header name carries Proposed status pending the API guidelines sibling document. |
| Gateway to module handlers | The resolved correlation ID rides the per-request context object with tenant identity (DATA-TENANCY Section 4.4). Audit records carry actor, tenant, endpoint, and trace identifier on each mutation and each security denial (SEC-025). |
| Module to jobs and events | The enqueue transaction stamps `tenantId`, the correlation ID, and the idempotency key on the job record and each queue message. Each event (EVT-01 to EVT-12) carries the correlation ID of the originating attempt (DOM-EVENTS Section 4). |
| Module to device commands | Each door command carries `commandId`, `idempotencyKey`, `correlationId`, expiry, and schema version (ARCH-TRUST BC-08; DOM-EVENTS Section 2.1). Each ack carries the same command ID. |
| Device evidence to confirmation | Sensor evidence joins a step through correlation ID and compartment ID. Platform receipt order governs custody order. Zero custody record orders through device time (DOM-EVENTS Section 4). |

Writers state one reissue rule: a fresh business attempt after timeout, reconciliation, or human reissue receives a new correlation ID. A repeat delivery of one attempt reuses the recorded correlation ID and returns the recorded outcome (DOM-EVENTS Section 5.2).

## 8. Negative tests

Readers find the negative test catalogue in the [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT) at AC-021 (negative cross-tenant criterion) and AC-019, AC-020 (tenant mismatch and authorization denial criteria), with the TEN-01 to TEN-16 case catalogue in DATA-TENANCY Section 7. SEC-018 states the release gate duty across tokens, caches, jobs, exports, message topics, and backups.

Writers claim zero executed test at issue on 2026-12-15. Execution evidence reads Unknown for each case. A release claim needs TEN-01 to TEN-16 executed with per-tenant seed data. A skipped case records outcome Blocked with a cause.

## 9. Legacy header equivalence (Contradictory)

Writers record the legacy position from ADR-023 Section 1 in words. Prior-code operator surfaces name caller identity through header values read by header name plus permission attributes on classes and actions. Kiosk controllers in the hub lineage survey (snapshot 2025-06-15) carry the header-key filter with zero permission attributes. Token format behind the attributes reads Unknown pending service inspection.

Writers mark equivalence between the legacy header-key plus permission-attribute shape and the OIDC target in Table 1 as **Contradictory**. ADR-023 holds the equivalence Contradictory until a service inspection produces a mapping record per surface with a verdict per surface (matches target, diverges, or Unknown). Writers claim zero compliance for a retained header surface from this document. A7 owns the per-surface inspection list. A12 owns the verdict review.

## 10. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Token lifetimes, refresh rotation and reuse detection, signing key rotation, password hashing parameters, and key management design (Table 2) | Security Consultant function proposes; Security Engineer function approves with A12 review | Section 3 values stay Unknown; client builds wait |
| 2 | Partner leg contract form: client credentials grant versus API key presentation, key format, rotation cadence, and session issuance | A12-security-architect with A11 input | Section 2 partner API row |
| 3 | Idempotency retention window and header name and value format | A7-dotnet-backend-architect with A12 review | Section 6 stored response replay window |
| 4 | Correlation identifier header name on client-to-gateway calls | A7-dotnet-backend-architect with A12 review | Section 7 first hop |
| 5 | MFA policy per persona (ADR-023 follow-up) | A12-security-architect | Section 2 office web and PWA rows |
| 6 | Controller certificate expiry period, rotation window, and revocation latency | A10-iot-hardware-architect with A12 review | Section 2 device gateway row; SEC-020 |
| 7 | Legacy header surface inspection list and per-surface mapping verdicts | A7-dotnet-backend-architect with A12 review | Section 9 Contradictory status |
| 8 | Offline kiosk tenant validation scope under the SEC-009 ruling | Compliance Officer function (A13) with A12 review | Section 2 kiosk row offline branch |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 11. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A12-security-architect with A7-dotnet-backend-architect input | Initial Phase 09 draft: seven-surface authentication rules, token lifetime Unknown table with owners, transaction-scoped tenant propagation, authorization enforcement rule with APP-MATRIX and SEC pointers, idempotency standard with stored response replay and 409 conflict, correlation ID propagation web to API to events to device commands, AC-CAT negative test pointer, and legacy header equivalence Contradictory note | Pending A7, A9, and A0 review |
