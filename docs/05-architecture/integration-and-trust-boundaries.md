---
id: ARCH-TRUST
title: LockSys Integration and Trust Boundaries
status: draft
owner: A16-cloud-devsecops-architect
reviewers:
  - A10-iot-hardware-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 42010
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Integration and Trust Boundaries (ARCH-TRUST)

Owner: A16-cloud-devsecops-architect. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim approval for zero contracts in this document. Person names stay Unknown.

## 1. Purpose and scope

The Cloud and DevSecOps Architect (A16) defines trust zones, boundary crossings, and the integration catalogue for LockSys. The IoT and Hardware Architect (A10) supplies device gateway and controller duties. The Messaging and Integration Architect (A11) reviews message, webhook, and replay behaviour. The Security Architect (A12) reviews authentication, tenant isolation, and secret handling.

Readers use this document to find the trust assumption for each zone, the authentication mechanism for each crossing, the outage behaviour for each integration, and the tenant isolation checkpoint for each store and surface. Readers place each zone on the deployment nodes in [deployment architecture](deployment-architecture.md).

Writers take interface duties from the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) rows IFR-001 to IFR-022 and DEV-001 to DEV-017, command and event duties from [domain events and commands](../03-domain/domain-events-and-commands.md), signal trust statements from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md), and heading structure from the platform API and device layer design document held with the project design set. Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite IFR, DEV, CMD, and EVT labels as trace anchors and claim zero implementation from a citation.

Writers mark each contract in this document Proposed. Writers state each token lifetime, certificate period, retry schedule, and provider capability value as Unknown where the sources fix zero value. Writers claim zero vendor capability for any hardware model. A device profile record states supported signals, command forms, and key custody per manufacturer, model, controller revision, and firmware version before build or test work relies on a claim.

Writers restate the controlling boundary from the state model: software authorization proves zero physical completion. A valid credential, a sent command, and a controller acknowledgement each record an attempt. Sensor evidence and inspection records record outcomes (Rule PHY-RULE-1, CMD-01, DEV-007).

## 2. Trust zones

Writers assign each component to one zone. Writers state a default deny posture at each zone boundary: a crossing without a contract row in Section 3 carries zero authorization.

| Zone | Contents | Trust assumption (Proposed) | Duty holder role |
|---|---|---|---|
| TZ-01 Internet | Public networks between clients, partners, providers, and the platform ingress and device gateway endpoints | Writers treat TZ-01 as untrusted. Each arrival on TZ-01 carries zero trust until a crossing contract authenticates the sender and the channel | Platform operations role for ingress hardening |
| TZ-02 Tenant user | Office web browser sessions, mobile customer and courier sessions, and walk-up holders at a kiosk | Writers trust a tenant user inside the token tenant scope and the issued role scope. A walk-up holder holds zero OAuth session and proves locker access through a presented locker credential. Scope narrows a role and expands zero rights (IFR-004) | App tier identity duty |
| TZ-03 Operator device | Office workstations, operator field devices, and CLI hosts for named operators and service accounts | Writers trust an operator device under the named human account or service account session bound to the device operator. The CLI publishes zero direct MQTT messages and zero direct data tier access (IFR-015) | App tier identity duty |
| TZ-04 Kiosk and vendor hardware | Kiosk service hosts at tenant sites and locker controllers with vendor firmware | Writers treat TZ-04 as semi-trusted edge hardware. The device identity binds to the enrolment record. Sensor reports prove physical facts at the reporting device subject to per-model sensor presence. Vendor firmware claims require device profile evidence before reliance | A10 with ACT-10 Hardware Integrator |
| TZ-05 Device gateway | MQTT broker, enrolment service, ingestion validation, and retained state handling | Writers trust TZ-05 as the device leg terminus. The broker binds each client certificate to one tenant, one facility, and an enumerated locker set, and rejects topic and certificate mismatches (DEV-003) | Device gateway operations role |
| TZ-06 Platform core | API ingress, app tier modules, background workers, and internal message queues | Writers trust TZ-06 as the authorization authority. The app tier validates actor, tenant, credential or authorizer state, assignment match, and expiry before each door command issue (CMD-01, CMD-09) | App tier duty owners per module |
| TZ-07 Data tier | PostgreSQL, TimescaleDB, Redis, and backup artifacts | Writers trust TZ-07 for storage inside tenant scope checks. Each record, cache entry, and backup artifact carries tenant scope. Data tier access arrives through TZ-06 service identities and arrives from zero client zones direct | Data tier operations role per mode |
| TZ-08 External providers | Identity providers, payment and notification providers, tenant connector endpoints, and hardware vendor services | Writers treat TZ-08 as external and outage-prone. Each provider contract carries a failure behaviour row in Section 5. Provider capability values stay Unknown per contract | Integration duty owner per INT row |

Writers state one zone rule for secrets: secrets sit in TZ-06 or TZ-07 custody under logical names per the deployment architecture secret table. Documents, logs, and responses carry zero secret values (IFR-004, IFR-019). Endpoint signing secrets return to zero callers after registration.

## 3. Boundary crossings and authentication

Writers state each authentication mechanism as a Proposed contract. Writers state each lifetime, rotation schedule, and numeric limit as Unknown.

| ID | Crossing | Flow | Authentication mechanism (Proposed contract) | On failure |
|---|---|---|---|---|
| BC-01 | TZ-01 to TZ-06 (office web) | Browser calls to the REST API under IFR-010 | OAuth/OIDC authorization code flow with PKCE, plus an MFA step-up for elevated scopes. Scope and role enforced together per endpoint (IFR-004) over TLS 1.3 | The platform denies a valid token lacking scope or role with a `forbidden` problem at HTTP 403 and writes an audit record |
| BC-02 | TZ-01 to TZ-06 (mobile customer and courier) | Native app calls to the REST API under IFR-011 | OAuth/OIDC authorization code flow with PKCE under native app OAuth practice, scoped to the owning tenant and the actor record | The platform rejects cross-tenant scope at the gateway with `tenant_mismatch` (BC-10) |
| BC-03 | TZ-03 to TZ-06 (CLI) | CLI calls to the REST API under IFR-015 | OAuth/OIDC device authorization grant bound to a named human operator account, service-account session form UNKNOWN pending the A12 ruling. The CLI maps each problem through the problem type suffix and holds zero direct MQTT or data tier access | Authentication failures exit with code 3 and zero payload on stdout in JSON mode |
| BC-04 | TZ-01 to TZ-06 (partner API) | Integrator calls to the REST API under IFR-013 and IFR-014 | API keys on the partner leg (Proposed contract): tenant admin grants `integrator.read`, `integrator.write`, and resource scopes at application registration, and each call presents the issued key over TLS 1.3 inside the granted scope | The platform enforces granted scope and role together, returns zero credential material in response bodies, and honours `Retry-After` on HTTP 429. Key format, rotation, and session issuance values stay Unknown for A12 review |
| BC-05 | TZ-02 holder to TZ-04 kiosk, then TZ-04 to TZ-06 | Holder presents a PIN, QR, RFID, or biometric credential at the kiosk; the kiosk service calls the access validation flow (IFR-011, CMD-01) | The kiosk service authenticates with a device-bound credential (Proposed). The holder credential validates in the platform access flow with assignment match and expiry checks. Revoked, expired, locked, and discharged credentials reject before command issue | The platform denies the door command, counts failures under FR-022 thresholds, and writes a denial record. Offline presentation follows the fail-closed Proposed default in the deployment architecture |
| BC-06 | TZ-04 controller to TZ-05 gateway | Controller enrolment at first connect (DEV-002) | One-time provisioning token presented with a locally generated key pair and a certificate signing request over TLS. The enrolment service validates the token once, issues one client certificate per controller, and binds the certificate identity to the device record. A used token fails on reuse | The gateway refuses enrolment and writes a provisioning audit event per attempt |
| BC-07 | TZ-04 controller to TZ-05 gateway (steady state) | Telemetry, state, ack, and alarm traffic plus command subscription (DEV-003, DEV-004) | Mutual TLS with one client certificate per controller (DEV-001). Shared fleet certificates carry zero authorization. The broker permits publish under the controller own telemetry, state, and ack topics and subscribe on the controller own command topic | The broker rejects each message with mismatched topic and certificate binding. Decommissioning revokes the credential and broker access fails on reconnect (DEV-017) |
| BC-08 | TZ-06 to TZ-05 to TZ-04 | Door commands and emergency commands (CMD-01, CMD-02 platform form, CMD-09) | The app tier publishes under the platform gateway identity. Each command carries command ID, idempotency key, correlation ID, expiry, and schema version (DEV-005). Expiry validates before issue and at receipt where the device profile supports the check (DEV-006) | Expired and duplicate commands reject with EVT-11 and actuate zero doors. A missing session returns `device_offline` and a missing acknowledgement returns `device_timeout` (IFR-018) |
| BC-09 | TZ-06 to TZ-07 | App tier and worker calls to PostgreSQL, TimescaleDB, Redis, and RabbitMQ | Service identities per tier (Proposed). Secret values sit behind logical names in the deployment architecture and arrive from zero client zones direct. Tenant scope travels on each query, queue message, and cache entry (IFR-003, IFR-021) | Cross-tenant references reject and write a security audit event. Cache and queue tenant checkpoints sit in Section 6 |
| BC-10 | TZ-01 to TZ-06 (tenant scope check) | Each tenant-scoped REST route carries the tenant in the path (IFR-003) | The gateway compares the path tenant identifier with the token tenant claim before a module handler runs. Platform tenant administration needs a platform scope | A mismatch returns `tenant_mismatch` at HTTP 403. A foreign resource identifier returns `not_found` under the caller tenant scope |
| BC-11 | TZ-06 to TZ-08 (identity federation) | User sign-in through SAML 2.0 or OpenID Connect federation (FR-078 trace) | Provider assertion validation per protocol (Proposed contract). Token lifetimes, refresh rotation, signing key rotation, and password hashing parameters stay Unknown | Failed assertions reject sign-in with zero session issue. Provider outage behaviour sits in Section 5 |
| BC-12 | TZ-06 to TZ-08 to TZ-01 (outbound webhooks) | Platform events delivered to tenant registered integrator endpoints (IFR-019, IFR-020) | The platform signs each delivery with HMAC-SHA256 over the timestamp and the raw request body, and sends `X-LockSys-Timestamp` and `X-LockSys-Signature` headers over HTTPS. Consumers verify the signature before payload parsing | Failed deliveries retry per Section 5. Unsigned or mis-signed inbound payloads at a consumer reject before parsing |
| BC-13 | TZ-08 to TZ-06 (inbound provider webhooks) | Provider settlement and status events into billing and notification state | Per-provider signature or shared-secret verification (Proposed contract). Verification scheme values stay Unknown per provider and per INT row | Unverified events reject with zero state change. Duplicate events deduplicate on the provider event identifier before each side effect |

Writers state one crossing invariant: each crossing authenticates the sender, the channel, and the tenant scope as three separate duties. Channel encryption substitutes for zero sender authentication. Sender authentication substitutes for zero tenant scope checks.

## 4. Integration catalogue

Writers catalogue INT-01 to INT-08. Writers name Stripe, SendGrid, and Twilio in this catalogue at name level. A name in this catalogue carries zero capability, pricing, coverage, or contract claim. Writers state each contract value as Unknown pending a recorded provider contract and A12 review.

| ID | Integration | Direction | Trace | Contract status |
|---|---|---|---|---|
| INT-01 | Stripe (payment provider, named only) | TZ-06 calls TZ-08 for payment processing; TZ-08 sends settlement events to TZ-06 per BC-13 | FR-057 payment processing and provider webhooks. Outbound event `invoice.paid` traces to FR-057 | Proposed. Gateway count, API version, webhook scheme, and retry values Unknown |
| INT-02 | SendGrid (email provider, named only) | TZ-06 dispatches email through TZ-08 | FR-067 email notifications | Proposed. Template, sender, opt-out, and delivery timing values Unknown |
| INT-03 | Twilio (SMS provider, named only) | TZ-06 dispatches SMS through TZ-08 | FR-068 SMS notifications | Proposed. Sender identity, opt-out, and delivery timing values Unknown |
| INT-04 | Identity provider federation (SAML 2.0 and OpenID Connect) | TZ-08 asserts user identity to TZ-06 per BC-11 | FR-078 SSO federation | Proposed. Provider selection per tenant, claim mapping, and token values Unknown |
| INT-05 | Hardware vendor APIs (per model) | TZ-04 and TZ-05 exchange enrolment, firmware, and profile data with vendor services in TZ-08 where a model requires the path | DEV-001, DEV-002, DEV-010 per-model duties | Proposed. Vendor API presence, payload support, and firmware duties Unknown per manufacturer, model, controller revision, and firmware version |
| INT-06 | Outbound tenant webhooks | TZ-06 delivers events to tenant integrator endpoints in TZ-01 or TZ-08 per BC-12 | FR-079 webhook management. IFR-019 and IFR-020 delivery rules. Event catalogue version 1 covers `rental.created`, `rental.expired`, `parcel.ready`, `parcel.overdue`, `locker.alarm`, and `invoice.paid` | Proposed. Maximum attempts and backoff schedule Unknown |
| INT-07 | Inbound provider webhooks | TZ-08 posts events to TZ-06 per BC-13 | FR-057 provider webhook processing trace for INT-01 | Proposed. Per-provider event catalogue and signature scheme Unknown |
| INT-08 | Tenant connector endpoints (automation and ERP systems) | TZ-06 syncs with tenant systems in TZ-08 through registered connectors | FR-081 automation connector triggers and actions. FR-082 ERP sync. FR-083 health monitoring over integrations | Proposed. Endpoint vendors beyond the named traces, field mappings, sync direction per record class, and connector credentials stay Unknown |

Writers state one catalogue rule: each integration registers under one INT row, one tenant scope, and one logical secret name in the deployment architecture secret table. Zero integrations share a secret name across INT rows.

## 5. Failure and dependency risks per integration

Writers state outage behaviour, retry, and circuit-breaker practice as Proposed for each row. Writers state each threshold, schedule, and attempt count as Unknown. A circuit-breaker practice in this table states a design intent for Phase 13 operations values and claims zero tuned thresholds.

| ID | Outage behaviour (Proposed) | Retry practice (Proposed) | Circuit-breaker practice (Proposed) |
|---|---|---|---|
| INT-01 Stripe | A provider outage holds payment attempts in a pending state with zero invoice settlement recorded. Door, rental, and pickup operations hold zero dependency on INT-01 for in-flight physical steps | Failed payments retry under billing rules. Retry count and schedule stay Unknown | The platform opens a breaker per INT-01 after a threshold of consecutive failures and fails payment attempts fast with a recorded outcome. Threshold value Unknown |
| INT-02 SendGrid | A provider outage delays email delivery. The platform queues notification work in TZ-06 with zero door or assignment impact | Exponential backoff on dispatch failure. Backoff values Unknown | The platform opens a breaker per INT-02 and queues email work during the open window. Threshold Unknown |
| INT-03 Twilio | A provider outage delays SMS delivery under the same queue rule as INT-02 with zero door or assignment impact | Exponential backoff on dispatch failure. Backoff values Unknown | The platform opens a breaker per INT-03 during sustained failure. Threshold Unknown |
| INT-04 Identity federation | A provider outage blocks new sign-ins through the affected provider. Existing sessions run to token expiry with lifetimes Unknown. Local emergency access paths stay Unknown pending an A12 ruling | Browser sign-in retries follow client practice. Assertion replay rejects on nonce and timestamp checks where the protocol provides each check | The platform presents a recorded sign-in failure per provider outage. Breaker behaviour for sign-in stays Unknown pending A12 review |
| INT-05 Hardware vendor APIs | A vendor service outage pauses enrolment, firmware, and profile duties for affected models. Steady-state door traffic runs controller to TZ-05 direct and holds zero dependency on the vendor service where the device profile supports the direct path | Enrolment and firmware jobs retry with backoff. Values Unknown per vendor contract | The platform opens a breaker per vendor and per model class and queues enrolment work. Threshold Unknown |
| INT-06 Outbound webhooks | A receiver outage accumulates delivery work in TZ-06. The platform delivers at least once and surfaces exhausted deliveries as dead letters through the integrations API for manual replay (IFR-020) | The platform retries network failures, timeouts, and 5xx responses with exponential backoff and honours `Retry-After`. The platform stops delivery on permanent 4xx responses apart from 429. Maximum attempts and schedule Unknown | The platform pauses delivery per endpoint after sustained failure and resumes on a successful probe delivery. Probe cadence Unknown |
| INT-07 Inbound provider webhooks | A provider outage delays settlement events and the platform reconciles billing state on provider recovery through event replay deduplication | Providers retry delivery per provider practice with values Unknown. The platform deduplicates on event identifier and returns a recorded outcome to each duplicate sender | The platform rate-limits and sheds unverified inbound volume per BC-13. Shed thresholds Unknown |
| INT-08 Tenant connectors | A tenant endpoint outage accumulates sync work under the tenant scope with connector errors surfaced through health monitoring (FR-083) | Sync jobs retry with backoff and idempotency keys per record class. Values Unknown | The platform opens a breaker per connector endpoint and holds sync jobs with zero cross-tenant impact. Threshold Unknown |

Writers state one dependency rule: each row names the platform capability that degrades during an outage. Writers design zero door actuation, zero custody record, and zero assignment decision to wait on a TZ-08 provider call in the synchronous path. Confirmation records wait on physical evidence under Rule PHY-RULE-1 and wait on zero provider acknowledgements.

## 6. Tenant isolation checkpoints

Writers state each checkpoint as Proposed. Writers trace each checkpoint to IFR-003 tenant path and token claim checks, IFR-004 audit records, and DEV-003 certificate topic binding.

| Surface | Checkpoint (Proposed) | Failure proof |
|---|---|---|
| Database (PostgreSQL and TimescaleDB) | Each record carries tenant scope. Each query runs under the token tenant or the platform scope for tenant administration. A foreign resource identifier under the caller tenant scope returns `not_found` (IFR-003) | Negative isolation tests assert foreign identifier handling per module route |
| Cache (Redis) | Each cache key carries a tenant prefix derived from the resolved tenant scope. Idempotency storage scopes each key to tenant, authenticated subject, and endpoint (IFR-007). Rate limit counters scope per tenant and per client class (IFR-009) | Negative tests assert tenant-scoped cache keys with zero cross-tenant hits |
| Message topics (MQTT and internal queues) | Each MQTT topic carries tenant, facility, and locker identifiers bound to the controller certificate (DEV-003). Each internal queue message carries tenant scope in the envelope (IFR-021) and consumers reject cross-tenant references with a security audit event | Broker tests assert publish and subscribe denial for mismatched bindings |
| Logs and audit records | Each log and audit record carries tenant scope and trace identifier (IFR-004, IFR-005). Log queries run under caller scope and role. Problem responses carry the resolved tenant identifier and zero foreign tenant data | Contract tests assert audit records per mutation and secret absence in response bodies |
| Exports | Each export job runs under one tenant scope from generation through download. Evidence and billing exports carry the tenant identifier in the job record, and download authorization rechecks scope and role at delivery | Negative tests assert cross-tenant export denial. Export retention values Unknown |
| Backups | Each backup artifact carries tenant scope labels for each record inside the artifact. Each restore lands records under the owning tenant scope and writes a restore audit record. Pooled backups that hold records for several tenants restore under a per-tenant filter checkpoint | Phase 13 restore rehearsal records per-tenant restore outcomes. Values Unknown in the deployment architecture |
| CLI | The CLI resolves the tenant from the operator flag and the token claim and rejects a mismatch before a mutating call (IFR-015, IFR-016). Destructive leaves default to preview and `--yes` bypasses zero authentication or tenant controls. The CLI holds zero direct database, cache, or topic access | Exit code sweeps assert mismatch handling at exit 2 or exit 3 per the problem mapping |
| Background jobs, webhook deliveries, and secrets | Each job, webhook subscription, and endpoint secret carries one tenant scope. Webhook signing secrets store under encryption, return to zero callers after registration, and rotate through the integrations API (IFR-019). Dead letter replay runs under the owning tenant scope | Tests assert secret absence after registration and tenant-scoped dead letter handling |

Writers state one isolation invariant: tenant scope originates at the crossing (BC-10) and travels with each record, key, message, log line, export, and backup artifact through TZ-06 and TZ-07. A checkpoint that drops tenant scope breaks the chain and fails review.

## 7. Open decisions carried by this document

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Token lifetimes, refresh rotation, signing key rotation, and password hashing parameters | A12 with A11 | BC-01, BC-02, BC-03, BC-11 values |
| 2 | Partner leg contract form: API key presentation, key format, rotation cadence, and session issuance | A12 with A11 | BC-04 values and INT-06 sender duties |
| 3 | Certificate expiry periods, rotation windows, and private key custody per model | A10 with A12 | BC-06, BC-07, DEV-001, DEV-017 |
| 4 | Identity provider selection per tenant and SAML versus OpenID Connect claim mapping | A12 with Product Owner role | INT-04 contract |
| 5 | Provider contracts for INT-01, INT-02, and INT-03: credentials, webhook schemes, retry values, and data handling | A11 with A12 | Section 4 and Section 5 values stay Unknown |
| 6 | Hardware vendor API presence and payload support per model | A10 with ACT-10 Hardware Integrator | INT-05 and BC-06 duties |
| 7 | Webhook maximum attempts, backoff schedule, dead letter retention, and manual replay authority | A11 with operations evidence | INT-06 and INT-07 behaviour |
| 8 | Circuit-breaker thresholds, probe cadence, and shed limits per integration | A16 with A12 | Section 5 practice values |
| 9 | Offline credential presentation and the fail-closed ruling that governs BC-05 at offline surfaces | Security Engineer role with A10 and A12 | BC-05 offline branch |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero contracts.

## 8. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 06 draft: eight trust zones, thirteen boundary crossings, INT-01 to INT-08 catalogue, per-integration failure behaviour, and tenant isolation checkpoints | |
