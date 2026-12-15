---
id: API-EXT
title: LockSys External Integrations (API-EXT)
status: draft
owner: A11-messaging-integration-architect
reviewers:
  - A10-iot-hardware-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b8da8ef7f9c89dfdef9ecfb0543e3dd3dcda6244"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
  - ISO/IEC/IEEE 15288
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys External Integrations (API-EXT)

Owner: A11-messaging-integration-architect. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim approval for zero provider contracts in this document. Person names stay Unknown.

Checker note for parallel writers: Phase 09 writers produce sibling documents in `docs/08-interfaces/` in the same run. Writers link sibling Phase 09 files from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A11 catalogues external provider adapters and states failure, timeout, and fallback behaviour for each integration in this document. A10 supplies hardware vendor and gateway duties. A12 reviews identity federation, webhook verification, secret custody, and payment scope duties. Readers use this catalog to find the adapter owner per INT row, the fallback pattern per outage, and the contract evidence each adapter build waits on.

Writers take integration substance from [integration and trust boundaries](../05-architecture/integration-and-trust-boundaries.md) INT-01 to INT-08 and boundary crossings BC-11 to BC-13, event substance from [domain events and commands](../03-domain/domain-events-and-commands.md) and [event catalog](event-contracts/event-catalog.md) (EVT-CAT), persistence duties from [telemetry and event storage](../07-data/telemetry-and-event-storage.md), the split-topology decision from [ADR-020 messaging topology](../05-architecture/architecture-decisions/ADR-020-messaging-topology.md), and topic, webhook, and vendor boundary duties from [platform API and device layer design](../05-projects/locksys/11-end-to-end-system-design/08-api-device-design.md) Sections 6 and 7. Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite INT, BC, EVT, CMD, and MOD labels as trace anchors and claim zero implementation from a citation.

Writers name Stripe, SendGrid, and Twilio in this catalog at name level. A name in this catalog carries zero capability, pricing, coverage, or contract claim. Writers state each contract value as Unknown pending a recorded provider contract and A12 review. Writers state each timeout value, retry schedule, attempt count, and breaker threshold as Unknown where sources fix zero value.

Writers place each provider in TZ-08 (external providers) in words from the trust boundaries document. Writers treat TZ-08 as external and outage-prone. Each adapter registers under one INT row, one tenant scope (platform scope counts for INT-04 and INT-05 duties with zero tenant data), and one logical secret name. Zero integrations share a secret name across INT rows. Zero door actuation, zero custody record, and zero assignment decision wait on a TZ-08 provider call in the synchronous path. Confirmation records wait on physical evidence under Rule PHY-RULE-1 and wait on zero provider acknowledgements.

## 2. Provider adapter catalog

| ID | Provider adapter | Direction | Platform capability | Trace | Contract status |
|---|---|---|---|---|---|
| INT-01 | Stripe payment adapter (named only) | TZ-06 calls TZ-08 for payment processing. TZ-08 sends settlement events to TZ-06 per BC-13 and INT-07. | MOD-10 billing: payment attempts, settlement records under CMD-11 and EVT-014, refund and credit application. The platform returns zero payment card data in response bodies. Card data handling follows the PCI scope note in Section 2.1. | FR-057 payment processing and provider webhooks in words | Proposed. Gateway account form, API version pin, webhook scheme, retry values, and timeout values Unknown |
| INT-02 | SendGrid email adapter (named only) | TZ-06 dispatches email through TZ-08 under CMD-12 | MOD-12 dispatch records under EVT-015 for email templates. Template rendering and sender identity live in provider contract values (Unknown). | FR-067 email notifications in words | Proposed. Template contract, sender identity, opt-out handling, and delivery timing values Unknown |
| INT-03 | Twilio SMS adapter (named only) | TZ-06 dispatches SMS through TZ-08 under CMD-12 | MOD-12 dispatch records under EVT-015 for SMS templates. Sender identity and opt-out handling live in provider contract values (Unknown). | FR-068 SMS notifications in words | Proposed. Sender identity, opt-out handling, and delivery timing values Unknown |
| INT-04 | Identity provider federation adapter (OIDC and SAML 2.0) | TZ-08 asserts user identity to TZ-06 per BC-11. TZ-06 validates each assertion and issues zero sessions for failed assertions. | MOD-13 sign-in, session issue under CMD-13 boundaries, and account change records under EVT-016. Provider selection per tenant and claim mapping values stay Unknown. | FR-078 SSO federation in words | Proposed. Provider selection per tenant, claim mapping, token lifetimes, refresh rotation, and signing key rotation values Unknown |
| INT-05 | Hardware vendor adapters (per model) | TZ-04 and TZ-05 exchange enrolment, firmware, and profile data with vendor services in TZ-08 where a model requires the path. Steady-state door traffic runs controller to TZ-05 through the gateway translation boundary in Section 5. | Enrolment support, firmware duties, and profile data per manufacturer, model, controller revision, and firmware version. Zero vendor API presence claim holds for any model. | DEV-001, DEV-002, DEV-010 duties in words | Proposed. Vendor API presence, payload support, firmware duties, and sequence support Unknown per model |
| INT-06 | Outbound tenant webhook adapter | TZ-06 delivers signed events to tenant integrator endpoints in TZ-01 or TZ-08 per BC-12. MOD-14 holds endpoint registration under EVT-017. MOD-12 signs at send time. | At-least-once delivery for the version 1 event set (consumers deduplicate on the event identifier; zero second business effect) (consumers deduplicate on the event identifier; zero second business effect): `rental.created`, `rental.expired`, `parcel.ready`, `parcel.overdue`, `locker.alarm`, and `invoice.paid` in words from the trust boundaries catalog. Each delivery carries the EVT-CAT envelope identity in payload translation (Section 2.2). | FR-079 webhook management in words. IFR-019 and IFR-020 delivery rules in words | Proposed. Maximum attempts, backoff schedule, probe cadence, and dead-letter retention values Unknown |
| INT-07 | Inbound provider webhook adapter | TZ-08 posts settlement and status events to TZ-06 per BC-13. Per-provider verification precedes parsing. | MOD-10 settlement intake under CMD-11, MOD-12 delivery confirmation intake, and MOD-14 health intake. Duplicate events dedup on the provider event identifier before each side effect. | FR-057 provider webhook processing trace for INT-01 in words | Proposed. Per-provider event catalog, signature scheme, and replay window values Unknown |
| INT-08 | Tenant connector endpoints (automation and ERP systems) | TZ-06 syncs with tenant systems in TZ-08 through registered connectors under MOD-14 duties. | Automation triggers and actions, ERP record sync per record class, and integration health monitoring. Sync direction per record class and field mappings stay Unknown per connector contract. | FR-081, FR-082, and FR-083 in words | Proposed. Endpoint vendor set beyond named traces, field mappings, sync direction per record class, and connector credential values Unknown |

### 2.1 INT-01 payment scope note

Stripe use leaves PCI scope duties in place. A recorded scope assessment under A12 decides the remaining duty set per deployment type, card data flow path, and hosted page versus embedded element choice. Writers hold the assessment result as Unknown pending the recorded assessment. The adapter contract records the assessment identifier, the card data flow diagram version, and the assessor role before MOD-10 build work relies on a scope claim. The platform returns zero credential material and zero payment card data in response bodies under the device design security rule in words.

### 2.2 INT-06 delivery duties

MOD-14 registers each endpoint under CMD-14 and holds signing secrets under encryption with zero return to callers after registration. MOD-12 signs each delivery with HMAC-SHA256 over the timestamp and the raw request body and sends `X-LockSys-Timestamp` and `X-LockSys-Signature` headers over HTTPS. Consumers verify the signature before payload parsing. The platform delivers at least once. Consumers dedup on the event identifier and process each event idempotently. Writers map each outbound dot-name event to one EVT-CAT row in the webhook contract sibling (Phase 09 parallel work). This catalog claims zero dot-name payload detail.

### 2.3 INT-04 federation duties

The platform validates each SAML 2.0 or OpenID Connect assertion per protocol (Proposed contract). Token lifetimes, refresh rotation, signing key rotation, and password hashing parameters stay Unknown pending an A12 ruling. Failed assertions reject sign-in with zero session issue. Assertion replay rejects on nonce and timestamp checks where the protocol provides each check. Each federated account change writes EVT-016. Each local account change under CMD-13 writes EVT-016 under the same dedup and ordering rules.

## 3. Failure, timeout, and fallback per integration

Writers state three fallback patterns with fixed meanings:

- **queue-and-retry.** The platform queues work in TZ-06 during an outage and retries with backoff under tenant scope. Queued work holds zero door, custody, or assignment side effects.
- **degrade-to-readonly.** The platform serves reads from recorded state during an outage and defers writes that need the provider. Recorded pending states stay visible to operators with provider confirmation pending markers.
- **fail-closed for credential ops.** The platform rejects the credential operation with zero session, zero settlement, or zero state change. Each rejection writes an audit record.

Writers state each timeout value as Unknown. Each adapter call carries a deadline set in operations values (Phase 13). Writers fix zero deadline value, zero retry count, and zero breaker threshold in this document. Device-leg acknowledgement deadlines stay Unknown under the same rule, with missing acknowledgement mapping to `device_timeout` and missing session mapping to `device_offline` in words from the device design error model.

| ID | Timeout practice (Proposed) | Fallback pattern and outage behaviour | Queue, breaker, and dedup practice (Proposed) |
|---|---|---|---|
| INT-01 Stripe | Per-call deadline per adapter contract. Value Unknown. Provider settlement events arrive asynchronously per INT-07 with zero deadline coupling to door steps. | degrade-to-readonly with pending-hold. Outage holds payment attempts in a pending state with zero invoice settlement recorded. Invoice reads, rental reads, and door operations continue from recorded state. | Failed payments retry under billing rules. Retry count and schedule Unknown. Breaker opens per INT-01 after a threshold of consecutive failures and fails payment attempts fast with a recorded outcome. Threshold Unknown. Webhook intake dedups on provider event identifier per BR rule in Section 2. |
| INT-02 SendGrid | Per-call deadline per adapter contract. Value Unknown. | queue-and-retry. Outage delays email delivery. The platform queues notification work in TZ-06 under CMD-12 with zero door or assignment impact. | Exponential backoff on dispatch failure. Backoff values Unknown. Breaker opens per INT-02 during sustained failure and queues email work during the open window. Threshold Unknown. Dispatch outcomes record under EVT-015. |
| INT-03 Twilio | Per-call deadline per adapter contract. Value Unknown. | queue-and-retry. Outage delays SMS delivery under the INT-02 queue rule with zero door or assignment impact. | Exponential backoff on dispatch failure. Backoff values Unknown. Breaker opens per INT-03 during sustained failure. Threshold Unknown. Dispatch outcomes record under EVT-015. |
| INT-04 Identity federation | Browser sign-in deadlines per client practice. Assertion validation deadlines Unknown pending A12 ruling. | fail-closed for credential ops. Outage blocks new sign-ins through the affected provider. Existing sessions run to token expiry with lifetimes Unknown. Local emergency access paths stay Unknown pending an A12 ruling. | Sign-in failure presents a recorded outcome per provider outage. Breaker behaviour for sign-in stays Unknown pending A12 review. Assertion replay rejects per Section 2.3. |
| INT-05 Hardware vendor adapters | Enrolment and firmware job deadlines per vendor contract. Values Unknown per model. | queue-and-retry for enrolment and firmware duties. Vendor outage pauses enrolment, firmware, and profile duties for affected models. Steady-state door traffic runs controller to TZ-05 direct and holds zero dependency on the vendor service where the device profile supports the direct path. | Enrolment and firmware jobs retry with backoff. Values Unknown per vendor contract. Breaker opens per vendor and per model class and queues enrolment work. Threshold Unknown. |
| INT-06 Outbound webhooks | Per-delivery deadline per endpoint contract. Value Unknown. Platform honours `Retry-After` on HTTP 429 responses. | queue-and-retry. Receiver outage accumulates delivery work in TZ-06 under tenant scope. The platform delivers at least once and surfaces exhausted deliveries as dead letters through the integrations API for manual replay. | Retries cover network failures, timeouts, and 5xx responses with exponential backoff. The platform stops delivery on permanent 4xx responses apart from 429. Maximum attempts and schedule Unknown. Breaker pauses delivery per endpoint after sustained failure and resumes on a successful probe delivery. Probe cadence Unknown. Dead-letter replay dedups on `eventId` per EVT-CAT Section 6.4. |
| INT-07 Inbound provider webhooks | Ingress deadlines per provider contract. Values Unknown per provider. | fail-closed for credential and settlement ops. Unverified events reject with zero state change. Provider outage delays settlement events and the platform reconciles billing state on provider recovery through replay dedup under EVT-CAT Section 6.3. | Providers retry delivery per provider practice with values Unknown. The platform dedups on provider event identifier and returns a recorded outcome to each duplicate sender. Rate limits shed unverified inbound volume per BC-13. Shed thresholds Unknown. |
| INT-08 Tenant connectors | Per-sync deadline per connector contract. Value Unknown. | queue-and-retry with degrade-to-readonly reads. Endpoint outage accumulates sync work under tenant scope with connector errors surfaced through health monitoring. Platform reads continue from recorded state during the outage. | Sync jobs retry with backoff and idempotency keys per record class. Values Unknown. Breaker opens per connector endpoint and holds sync jobs with zero cross-tenant impact. Threshold Unknown. |

Writers state one dependency invariant: each row names the platform capability that degrades during an outage. Writers design zero door actuation, zero custody record, and zero assignment decision to wait on a TZ-08 provider call in the synchronous path.

## 4. Contract evidence needed per provider

Writers hold contract evidence status as Unknown for each row in this table pending a recorded provider contract and A12 review. Adapter build work waits on the evidence row closure for the INT row. A name-level row in Section 2 authorizes zero build.

| ID | Evidence needed | Status | Owner role |
|---|---|---|---|
| INT-01 Stripe | Signed terms and data handling terms (DPA where applicable); PCI scope assessment record with card data flow diagram version; pinned API version and changelog watch duty; webhook signature scheme with test events; sandbox environment with test payment instruments; retry, rate limit, and timeout values from provider documentation; status page and support terms | Unknown | A11 with A12. Scope assessment under A12 |
| INT-02 SendGrid | Signed terms and data handling terms; sender identity and domain authentication duties; template contract with opt-out handling; sandbox or test sending path; delivery timing and bounce handling values; rate limit values from provider documentation | Unknown | A11 with A12 |
| INT-03 Twilio | Signed terms and data handling terms; sender identity and number duties; opt-out handling; sandbox or test sending path; delivery timing values; rate limit values from provider documentation | Unknown | A11 with A12 |
| INT-04 Identity providers | Provider selection record per tenant; OIDC and SAML 2.0 protocol version pins; claim mapping table per provider; token lifetime, refresh rotation, and signing key rotation values; test tenant or sandbox with test accounts; outage and support terms | Unknown | A12 with Product Owner role. A11 records adapter duties |
| INT-05 Hardware vendors | Per-model device profile record (manufacturer, model, controller revision, firmware version); vendor API presence record per model; enrolment and firmware duty terms; payload support and sequence support per model; key custody record per model; test device or emulator record per model family | Unknown per model | A10 with ACT-10 Hardware Integrator |
| INT-06 Outbound endpoints | Endpoint registration record under CMD-14 with scope grants; signing secret custody record (secret value excluded); receiver retry and `Retry-After` handling record; dead-letter manual replay authority record | Unknown per endpoint | A11 with A12. Tenant administrator owns endpoint data |
| INT-07 Inbound providers | Per-provider webhook signature scheme record; per-provider event catalog with version pins; replay window and retry values from provider documentation; duplicate handling test events | Unknown per provider | A11 with A12 |
| INT-08 Tenant connectors | Connector contract per tenant system; field mapping record per record class; sync direction record per record class; connector credential custody record (credential value excluded); health monitoring terms | Unknown per connector | A11 with tenant administrator. A12 reviews credential custody |

## 5. Gateway translation boundary

Writers keep the MQTT device protocol apart from public business APIs. Hardware controllers, readers, and sensors sit behind the device gateway in TZ-05 and exchange zero REST traffic in steady state. Each controller enrols through one REST provisioning flow (device-bound credential issue in words from [integration and trust boundaries](../05-architecture/integration-and-trust-boundaries.md) BC-06), then carries telemetry, state, ack, and command traffic over MQTT 5.0 under [ADR-020 messaging topology](../05-architecture/architecture-decisions/ADR-020-messaging-topology.md) (Proposed).

The gateway terminates the device leg, validates tenant scope and certificate-to-topic binding, validates command correlation identity and expiry before forwarding, records each rejected command under EVT-11, and translates per-model payloads into the EVT-CAT envelope for platform handlers. Platform modules in TZ-06 own each transaction. The gateway holds transient copies and lands telemetry rows through ingestion paths in words from [telemetry and event storage](../07-data/telemetry-and-event-storage.md). Writers claim zero direct device-to-public-API path.

The device leg topic tree carries tenant, facility, and locker identifiers per enrollment:

```text
locksys/{tenantId}/{facilityId}/{lockerId}/telemetry
locksys/{tenantId}/{facilityId}/{lockerId}/state
locksys/{tenantId}/{facilityId}/{lockerId}/command
locksys/{tenantId}/{facilityId}/{lockerId}/ack
```

Writers state three boundary duties. First, the gateway rejects each message with mismatched topic and certificate binding and writes a provisioning or security audit event per rejection class. Second, hardware vendor adapters in INT-05 connect at enrolment and profile duties. Vendor services hold zero steady-state door traffic path where the device profile supports the controller-to-gateway path. Third, writers state per-model support as Unknown per manufacturer, model, controller revision, and firmware version. A device profile record states supported signals, command forms, and key custody before build or test work relies on a vendor claim.

## 6. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Provider contracts for INT-01, INT-02, and INT-03: credentials, webhook schemes, retry values, and data handling terms | A11 with A12 | Section 2 contract values and Section 4 evidence rows stay Unknown |
| 2 | PCI scope assessment per deployment type and card data flow path | A12 | INT-01 duty set stays Unknown pending the recorded assessment |
| 3 | Identity provider selection per tenant and SAML versus OpenID Connect claim mapping | A12 with Product Owner role | INT-04 contract values stay Unknown |
| 4 | Hardware vendor API presence and payload support per model | A10 with ACT-10 Hardware Integrator | INT-05 duties and Section 5 profile gates |
| 5 | Webhook maximum attempts, backoff schedule, dead-letter retention, probe cadence, and manual replay authority | A11 with operations evidence | INT-06 and INT-07 behaviour values stay Unknown |
| 6 | Per-adapter deadline values, breaker thresholds, shed limits, and probe cadence | A16 with A12 and operations evidence | Section 3 practice values stay Unknown |
| 7 | Token lifetimes, refresh rotation, signing key rotation, and password hashing parameters | A12 with A11 | BC-11 and INT-04 values stay Unknown |
| 8 | Connector vendor set, field mappings, and sync direction per record class for INT-08 | A11 with tenant administrators | Section 2 INT-08 values stay Unknown |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero provider contracts.

## 7. Traceability

Writers trace INT-01 to INT-08, BC-11 to BC-13, and TZ-08 duties to [integration and trust boundaries](../05-architecture/integration-and-trust-boundaries.md). Writers trace CMD-11 to CMD-14, EVT-014 to EVT-017, dedup keys, and dead-letter handling to [event catalog](event-contracts/event-catalog.md) (EVT-CAT) and [event envelope schema](event-contracts/event-envelope.schema.json). Writers trace gateway duties and topic names to [ADR-020 messaging topology](../05-architecture/architecture-decisions/ADR-020-messaging-topology.md) and [platform API and device layer design](../05-projects/locksys/11-end-to-end-system-design/08-api-device-design.md). Writers trace telemetry landing and internal-leg duties to [telemetry and event storage](../07-data/telemetry-and-event-storage.md). Writers claim zero provider capability, zero pricing, and zero coverage from a name-level row.

## 8. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A11-messaging-integration-architect | Initial Phase 09 draft: INT-01 to INT-08 adapter catalog, payment scope note, per-integration fallback patterns, contract evidence needs, gateway translation boundary | |
