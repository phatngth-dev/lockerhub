---
id: API-ARCH
title: LockSys API Architecture
status: draft
owner: A7-dotnet-backend-architect
reviewers:
  - A11-messaging-integration-architect
  - A12-security-architect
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

# LockSys API Architecture (API-ARCH)

Owner: A7-dotnet-backend-architect. Input: A11-messaging-integration-architect. Reviewers: A11-messaging-integration-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation.

Checker note for parallel writers: Phase 09 writers produce sibling documents in `docs/08-interfaces/` in the same run. Writers reference sibling Phase 09 documents by label in words and link a sibling file after the Phase 09 gate confirms the sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths and freeze details in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers name sources in words in the body of this document and cite zero archive paths in the body.

## 1. Purpose and scope

A7 writes this document for Phase 09 activities 1, 2, 3, and 8. Activity 1 inventories current routes, auth, DTO shapes, errors, events, webhooks, and versioning. Activity 2 defines the surface taxonomy in Section 3. Activity 3 spans the companion [API guidelines](api-guidelines.md) (API-GUIDE) for auth, tenant scoping, idempotency, correlation, versioning, pagination, filtering, rate limits, errors, retries, and backward compatibility. Activity 8 separates the device protocol from the public business APIs in Section 4.

Readers trace each family row to IFR-001 to IFR-022 in the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT), to Sections 1 to 9 of the [platform API and device layer design](../05-projects/locksys/11-end-to-end-system-design/08-api-device-design.md), and to container rows CONT-06, CONT-07, and CONT-13 in the [container architecture](../05-architecture/container-architecture.md). The [multi-tenancy and row-level security document](../07-data/multi-tenancy-and-rls.md) (DATA-TENANCY) owns tenant context propagation and the transaction-scoped row-level security pattern. This document points to DATA-TENANCY for each tenant enforcement rule and restates zero policy text from DATA-TENANCY.

Scope in: the nine surface families in Section 3, the gateway translation boundary in Section 4, the legacy shape inventory in Section 5, and the versioning strategy in Section 6. Scope out: CLI command detail (CLI architecture and CLI command catalogue labels in the sibling Phase 09 documents), webhook envelope field detail (webhook contracts label), event schema detail (event contracts label), provider adapter detail (external integrations label), and authentication flow detail (authentication and idempotency label). Writers carry sibling labels in words until the Phase 09 gate confirms each sibling path.

## 2. Reading rules

Writers apply four rules in this document:

- **Status.** Writers mark each taxonomy row, boundary rule, and versioning rule Proposed. A Proposed row states a target for build and test planning. A Proposed row claims zero implementation evidence.
- **Unknown values.** Writers mark numeric rate limits, the idempotency retention window, token lifetimes, the acknowledgement deadline, webhook retry counts, and the deprecation window as Unknown where the design fixes zero value. Section 8 lists each open value with an owner role.
- **Legacy evidence.** Writers treat the legacy action inventory in Section 5 as shape evidence. Writers claim zero live target routes from a legacy count.
- **Tenant pointer.** Writers state the API boundary tenant rule per family in Section 3 and point to DATA-TENANCY for carrier resolution, the transaction pattern, pool duties, and the TEN-01 to TEN-16 negative test catalogue.

## 3. Surface taxonomy

A7 fixes nine surface families for version 1. Table 1 states the owner, the consumer, the version, and the auth and tenant rule per family. Writers mark each row Proposed. The common REST rules in IFR-001 to IFR-009 and API-GUIDE GL-01 to GL-16 apply to each REST family in rows 1 to 7. Rows 8 and 9 carry the additive compatibility rule in IFR-002 for webhook envelopes, platform events, and MQTT payloads.

**Table 1. Surface families**

| # | Family | Owner | Consumer | Version | Auth and tenant rule | Trace |
|---|---|---|---|---|---|---|
| 1 | Tenant management | MOD-01 tenant records and MOD-13 identity records, accountable role A7 with A9 tenancy input | Platform administrator (ACT-01) and tenant administrator through the office web surface and the CLI | Path major `/api/v1` | The platform tenancy routes `POST /api/v1/tenants` and `GET /api/v1/tenants/{tenantId}` name the tenant as the managed resource and require a platform scope. Tenant-scoped subresources sit under `/api/v1/tenants/{tenantId}/...` and require the gateway compare of path tenantId against the token tenant claim per IFR-003 and API-GUIDE GL-14. A mismatch returns `tenant_mismatch` at HTTP 403. | IFR-003; FR-001 to FR-007, FR-073 to FR-078 |
| 2 | Facility and locker management | MOD-02 facility records, accountable role A7 with A6 module input | Office web (SURF-01), operator field surface (SURF-02), and the CLI | Path major `/api/v1` | Authorization code flow with PKCE for office sessions plus an MFA step-up for elevated scopes per IFR-010. Facility, zone, locker bank, locker, and locker-size routes sit under the tenant path prefix. The gateway enforces scope and role together per IFR-004. | IFR-003, IFR-004, IFR-010; FR-008 to FR-011 |
| 3 | Assignment and domain operations | MOD-03 assignment, MOD-05 parcels, MOD-06 IT assets, MOD-07 evidence, MOD-08 keys, and MOD-09 rentals records, accountable role A7 with A6 module input | Office web, mobile customer (ACT-04), mobile courier (ACT-05), kiosk service, and the CLI | Path major `/api/v1` | Each session carries one tenant scope and one actor record. Courier and customer sessions use authorization code flow with PKCE under RFC 8252 per IFR-011. POST action endpoints that create a rental, a parcel, or a door command carry an `Idempotency-Key` header per API-GUIDE GL-09. The platform revalidates assignment state on queued confirmation replay per IFR-012. | IFR-007, IFR-011, IFR-012; FR-012 to FR-017, FR-025 to FR-054 |
| 4 | Credentials and access | MOD-04 credential records, accountable role A7 with A12 security review | Kiosk service with a device-bound credential, recipient presentation through the kiosk, and office web for issue and revocation | Path major `/api/v1` | Walk-up recipients hold zero OAuth session. The kiosk service authenticates with a device-bound credential bound to the site enrolment record. The platform validates actor, tenant, credential state, assignment match, and expiry before command issue per IFR-018. Response bodies carry zero credential material per IFR-004. | IFR-004, IFR-011, IFR-018; FR-018 to FR-024 |
| 5 | Device management | MOD-02 facility records for the device record and AGG-11 device records, accountable role A7 with A10 device input | Operator with a device provisioning scope through the office web surface and the CLI | Path major `/api/v1` for the provisioning REST call; MQTT payload `schemaVersion` for steady state traffic | The operator enrols a controller through one REST call, `POST /api/v1/tenants/{tenantId}/facilities/{facilityId}/devices`. The call creates the device record and returns a one-time provisioning token, the broker endpoint, and the topic prefix. Steady state traffic runs over MQTT per Section 4. Certificate terms stay Unknown per IFDEV-CAT Section 6. | IFR-018; DEV-001 to DEV-003, DEV-010, DEV-017; FR-008 to FR-011, FR-031 to FR-036 |
| 6 | Reporting and audit | MOD-10 billing records for revenue reads and the evidence and audit record owners in MOD-09, accountable role A7 with A9 input on report scope | Office web roles with dashboard, finance, and auditor scopes, plus the CLI for operator reads | Path major `/api/v1` | Each read runs under the caller tenant scope and role. Platform-scope billing and maintenance reports run under the DATA-TENANCY Section 2.3 reconciliation with an audit record per execution. Export generation and download recheck scope and role per DATA-TENANCY Table 2. | IFR-004, IFR-010; FR-037 to FR-042, FR-055 to FR-060 |
| 7 | Partner APIs | MOD-14 integrations edge, accountable role A7 with A11 messaging input | API integrator (ASTAKE-INT-01, SURF-06) and the CLI service account | Path major `/api/v1` | The tenant administrator grants `integrator.read`, `integrator.write`, and resource scopes at application registration. The platform resolves tenant identity from the API key record on the server and enforces scope and role together per IFR-013. A request tenant field carries zero authority per DATA-TENANCY Table 1. | IFR-013, IFR-014; FR-079 to FR-084 |
| 8 | Webhooks | MOD-14 subscription and delivery records, accountable role A7 with A11 messaging input | Tenant registered integrator endpoints over HTTPS, plus provider endpoints for inbound payment events | Envelope payload version field; the REST registration surface sits under path major `/api/v1` | The tenant administrator registers each subscription through the integrations endpoints. The platform signs each outbound delivery with HMAC-SHA256 and countersigns zero delivery with a tenant supplied secret. The delivery worker reads tenant identity from the subscription record per DATA-TENANCY Table 2. Inbound provider events pass signature verification before payload parsing and map to one tenant account before dedup. | IFR-019, IFR-020; FR-079 to FR-084 |
| 9 | Device gateway | CONT-07 device gateway with CONT-13 MQTT broker, accountable roles A7 and A11 with A10 device input | Locker controllers, RFID readers, and sensors (ACT-10 hardware) through the broker; the platform API host (CONT-06) as the internal caller | MQTT 5.0 topic tree under `/locksys/{tenantId}/{facilityId}/{lockerId}/...` plus payload `schemaVersion` | Each controller authenticates to the broker with mutual TLS and one client certificate per controller. The broker binds the certificate to one tenant, one facility, and an enumerated locker set per IFR-018 and DEV-003. A topic and binding mismatch rejects the message. | IFR-018, IFR-021, IFR-022; DEV-001 to DEV-017 |

Writers hold three taxonomy limits:

1. A family row names the accountable module boundary and the consumer surface. A row assigns zero endpoint spelling beyond the path patterns in the API and device layer design Section 5. Writers mark each path spelling Proposed in that design.
2. A consumer surface gains zero direct data tier, cache, or topic access from a family row. Each surface calls CONT-06 over HTTPS or the broker through CONT-07 per the container architecture Section 5.
3. The CLI holds zero authority past the web authority for the same actor. The CLI maps each problem through the problem `type` suffix per IFR-015 and carries the tenant scope on each call. Section 4 states the device leg limit for the CLI and each other consumer.

## 4. Gateway translation boundary

### 4.1 Two planes with one translation point

Writers keep the device protocol apart from the public business APIs. Figure-ready text in this section states the plane boundary per Phase 09 activity 8.

| Plane | Path | Owner container | Traffic |
|---|---|---|---|
| Public business plane | Office web, mobile apps, kiosk service, CLI, and integrator systems call CONT-06 over HTTPS with REST and JSON | CONT-06 platform API host with the partner API surface | Tenant-scoped REST routes under `/api/v1`, outbound webhook delivery contracts, and inbound provider webhook intake |
| Device plane | Controllers, readers, and sensors exchange MQTT 5.0 messages with CONT-13 through CONT-07 | CONT-07 device gateway and CONT-13 MQTT broker | Telemetry, state, command, ack, alarm, and tamper payloads under the topic tree in DEV-003 |

Writers state the translation rule in four steps:

1. CONT-06 validates a credential presentation and an assignment match inside MOD-04 and the assignment module before command issue. CONT-06 writes the validated intent as a command record with a unique `commandId`, a `correlationId`, an `idempotencyKey`, an issue timestamp, and an `expiresAt` value per DEV-005.
2. CONT-07 translates the validated command record into one MQTT command payload on the addressed controller command topic. CONT-07 carries zero business rule for assignment, custody, or billing. CONT-07 validates message schema, topic binding, and certificate binding at the broker edge.
3. The controller acknowledges on the ack topic with the same `commandId`. CONT-07 correlates the acknowledgement to the command record. CONT-06 converts a missing session into a `device_offline` problem at HTTP 503 and a missing acknowledgement before the command deadline into a `device_timeout` problem at HTTP 503 per IFR-018. The acknowledgement deadline stays Unknown.
4. Sensor evidence returns through CONT-07 telemetry and state topics into CONT-10 and the observation records. CONT-06 completes a custody step on a join of the digital record and matching physical evidence for the same compartment and the same `correlationId`. Writers restate Rule PHY-RULE-1 from IFDEV-CAT Section 5: software authorization records an attempt, sensor and inspection evidence records an outcome, and an acknowledgement carries controller acceptance for one `commandId`.

### 4.2 Partner translation boundary

MOD-14 forms the partner edge inside CONT-06. Writers state two partner rules:

- Domain modules receive translated platform requests at the MOD-14 edge and hold zero partner payload shapes, per the partner path in the container architecture Section 5. MOD-14 owns API key records, webhook subscriptions, connection records, partner health reads, and rate limit status reads within FR-079 to FR-084.
- Inbound provider webhooks enter through MOD-14 intake. The platform verifies the provider signature before payload parsing, maps the event to one tenant account from the provider reference on record, and deduplicates on the provider event identifier scoped to that tenant per DATA-TENANCY Table 2. A payment provider integration leaves PCI scope duties with the billing module owner and A12. Writers assign zero PCI scope outcome in this document.

### 4.3 Device plane guarantees and limits

Writers state the device plane guarantees at the strength the design supports:

- MQTT QoS 2 on command and ack topics gives per-hop exactly-once transport. QoS 2 gives zero end-to-end business guarantee across retries, queues, reconnects, and consumer restarts per IFR-022. Platform dedup on `commandId`, `idempotencyKey`, and `eventId` carries the business duty per DEV-008.
- Retained state on the state topic proves last published state with publish time. A retained value proves zero current fact after a disconnect per DEV-016. The Last Will offline payload marks each affected locker offline until a fresh retained online payload arrives.
- Offline store-and-forward behaviour stays Unknown pending a recorded ruling per DEV-009. Writers claim zero offline door behaviour in this document. Queued field confirmations from SURF-02 reconcile on reconnect under IFR-012 with revalidation before completion and a fresh door command for each still-valid intent.
- Per-model payload support for command forms, ack forms, sensor resolution, latch presence, occupancy technology, and tamper signals stays Unknown per IFDEV-CAT Section 6. A device profile record states support per model before build or test work relies on a signal.

### 4.4 Vendor kiosk boundary

CONT-04 runs under vendor ownership per model. The kiosk application calls CONT-06 over HTTPS for credential validation and command issue and reaches the controller through CONT-07 and CONT-13. The kiosk holds zero direct data tier access per DATA-TENANCY Table 2 (SURF-04 row). Writers assign zero vendor capability claim per model until a device profile record states door, occupancy, tamper, and battery reporting support.

## 5. Legacy inventory summary

Writers restate the legacy inventory from the API contracts evidence in words. The inventory counts four hundred twelve active controller actions across two dated snapshots: two hundred four hub lineage actions dated 2025-06-15 from thirty-two active controller files, and two hundred eight rental lineage actions dated 2024-06-29 from thirty-three active controller files. A separate planned sample set lists twelve platform endpoints under `/api/v1`. Writers cite each count as shape evidence and claim zero live target routes from the counts.

Table 2 states the shape the inventory proves and the target disposition per shape.

**Table 2. Legacy shape evidence and target disposition**

| Legacy shape in the inventory | Evidence value | Target disposition in version 1 |
|---|---|---|
| Kiosk App Service actions for terminal login, settings, locker sizes, payment methods, device information, sensor checks, and transaction create and log write paths | Terminal and transaction vocabulary exists in both lineages | Target routes sit under the tenant path prefix in the API and device layer design Section 5. Writers mark each target spelling Proposed and claim zero legacy route carryover. |
| Relacsys Service actions for users, groups, currencies, packages, terminals, lockers, locker sizes, notification templates, send methods, settings, and log reads | Operator administration vocabulary spans identity, facility, pricing, notification, and audit reads | Target families in Table 1 rows 1, 2, 6, and 7 cover the same domains under OAuth sessions, scope and role enforcement per endpoint, and tenant scoping per IFR-003. |
| Portal customer actions for login and transaction history in the rental lineage | Customer self-service exists as a surface shape | Target mobile customer and recipient surfaces call the REST API under IFR-011 with a tenant-scoped actor session. |
| Header credential filters with named header values per action and permission attributes on operator actions | Per-action credential naming and a permission check pattern exist in legacy code | The target replaces per-action header names with OAuth grants per client class in IFR-010, IFR-011, and IFR-013 and enforces scope and role together per IFR-004. Token lifetimes stay Unknown. |
| JSON result envelopes with message, data, code, and error fields on kiosk actions and bare service results on operator actions | Legacy response shapes vary per surface | The target returns `application/json` success bodies and RFC 9457 `application/problem+json` errors per API-GUIDE GL-08. |
| List actions with pagination filter query values and filter objects | List and filter demand exists per surface | The target uses cursor pagination with a 500 `limit` ceiling, named filters, and `sort` per API-GUIDE GL-04 to GL-06. |
| One inbound payment provider webhook action in the 2024 snapshot and commented deposit, collect, and retrieve controllers with zero live route claim | Provider intake exists as a shape; the commented controllers prove zero route | The target defines outbound tenant webhooks in row 8 and inbound provider intake at the MOD-14 edge in Section 4.2. Writers claim zero live route for a commented controller. |
| MQTT traffic with zero HTTP route in the action inventory | The device leg sits outside the REST action count | The target carries the device leg over MQTT 5.0 through CONT-07 and CONT-13 per Section 4. Writers state MQTT surface detail as Proposed in the API and device layer design Section 7. |

Writers record three legacy limits:

1. Legacy routes carry zero version segment in the inventory. The target carries the major version in the path per Section 6.
2. Legacy error bodies vary per surface and carry zero RFC 9457 problem object. The target fixes one problem format per API-GUIDE GL-08.
3. Legacy idempotency rules and numeric rate limits read Unknown in the contracts evidence. The target states the `Idempotency-Key` rule in API-GUIDE GL-09 with a retention window Unknown and rate limit headers in API-GUIDE GL-12 with numeric values Unknown.

## 6. Versioning strategy

Writers propose the versioning strategy in Table 3. Writers mark each row Proposed.

**Table 3. Versioning rules**

| # | Rule | Statement | Status |
|---|---|---|---|
| V-1 | Path major version | The platform serves each REST route under a path major version (`/api/v1`). Gateways, logs, and clients read the contract version from the request path. A breaking change ships under a new major version path (`/api/v2`). | Proposed |
| V-2 | Contract publication | The platform publishes one OpenAPI 3.1 document per major version, generates the document from service annotations, and republishes the document with each release. Contract tests fail the build on drift between annotations and runtime behaviour per IFR-001. | Proposed |
| V-3 | Media types | Success responses use `application/json`. Error responses use `application/problem+json`. Version 1 carries zero version segment in the media type. A future media type versioning scheme counts as a breaking change and ships under a new path major version with a migration note in the contract publication. | Proposed |
| V-4 | Additive rule inside a major | Inside one major version the platform adds endpoints, optional request fields, response fields, and new `errorCode` values. The platform removes zero fields, renames zero fields, tightens zero optional fields into required fields, and changes zero field meanings inside a major version per IFR-002. Clients ignore unknown response fields and unknown problem extensions and fall back to the HTTP status for an unknown `errorCode`. | Proposed |
| V-5 | Device and webhook payloads | MQTT payloads carry `schemaVersion` and webhook envelopes carry an explicit payload version field. Controllers and consumers ignore unknown payload fields. A breaking payload change ships through a new topic prefix decision owned by A10 with A11 input, per the API and device layer design Section 8. | Proposed |
| V-6 | Deprecation notice | The platform announces a deprecated major version with a `Sunset` header on each response from that version. Integrators migrate to the new major version before the sunset date. The sunset notice period and the support window stay Unknown pending a ruling from A11 with the Product Owner. | Proposed; window Unknown |

## 7. Verification design

Writers verify the taxonomy and the boundary at four levels. Writers mark each level Proposed and Untested until test records exist.

- **Contract tests.** Writers validate live responses against the published OpenAPI 3.1 document per major version for paths, schemas, security requirements, pagination envelopes, ETags, rate limit headers, and problem bodies. The build fails on drift per IFR-001.
- **Consumer checks per surface.** Each consumer surface holds executable checks against the contract: office web, mobile customer, mobile courier, kiosk service, CLI, and integrator. Each surface team runs checks in the surface pipeline and the platform team runs the full set before each release.
- **Broker-backed tests.** Writers run MQTT integration tests with an in-process broker for certificate authentication, topic authorisation denial, retained state, Last Will offline marking, QoS 2 command and ack correlation, duplicate `commandId` suppression, malformed telemetry rejection, and one-time provisioning token single use per IFR-018.
- **Negative tenant tests.** Writers run TEN-01 to TEN-16 from DATA-TENANCY Section 7 against each family row in Table 1. A release claim needs each case executed with per-tenant seed data per DATA-TENANCY Section 7.

## 8. Open decisions

| # | Value or decision | Status | Owner role | Rows affected |
|---|---|---|---|---|
| 1 | Numeric rate limits per client class | Unknown | A11 with operations evidence | Table 1 rows 1 to 7; API-GUIDE GL-12 |
| 2 | Idempotency key retention window | Unknown | A11 | Table 1 row 3; API-GUIDE GL-09 |
| 3 | Token lifetimes, refresh rotation rules, signing key rotation, password hashing parameters | Unknown | A12 with A11 | Table 1 rows 1 to 7 |
| 4 | Command acknowledgement deadline and door command lifetimes | Unknown | A10 with A11 | Table 1 rows 4, 5, and 9; Section 4.1 |
| 5 | Sunset notice period and support window for a deprecated major version | Unknown | A11 with the Product Owner | Table 3 row V-6 |
| 6 | Webhook maximum attempt count and backoff schedule | Unknown | A11 with operations decision | Table 1 row 8; API-GUIDE GL-11 |
| 7 | Offline store-and-forward door behaviour | Unknown pending a recorded ruling | A12 with A10 and A5 input | Table 1 row 9; Section 4.3 |
| 8 | Broker product selection and connection pool values | Unknown | A9 with A7 and A15 input at build time | Table 1 row 9; DATA-TENANCY Section 9 |

## 9. Traceability and status note

Writers trace the taxonomy to Phase 09 activity 2, the common REST rules to IFR-001 to IFR-009, the family rules to IFR-010 to IFR-018, the webhook rules to IFR-019 and IFR-020, the event and device rules to IFR-021, IFR-022, and DEV-001 to DEV-017 in IFDEV-CAT, the container assignments to CONT-06, CONT-07, and CONT-13 in the container architecture, and the tenant enforcement rules to DATA-TENANCY. Writers trace the legacy counts and shapes to the API contracts evidence restated in Section 5 and claim zero live routes from the restatement. Writers trace each path spelling to the API and device layer design Section 5 and mark each spelling Proposed.

Writers mark this document Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 10. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A7-dotnet-backend-architect with A11-messaging-integration-architect input | Initial Phase 09 draft: API-ARCH surface taxonomy for nine families, gateway translation boundary, legacy shape inventory, versioning strategy, verification design, and open decisions | Pending A11, A12, and A0 review |
