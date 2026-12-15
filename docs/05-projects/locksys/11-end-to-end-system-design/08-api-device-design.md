# Platform API and Device Layer Design: LockSys Smart Locker Platform

Governing: ISO/IEC/IEEE 42010 interface viewpoint, OpenAPI 3.1 specification as contract format, RFC 9457 error format, RFC 8252 native app OAuth practice. Owners: API Designer, Device/IoT Architect. Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory. Overall status: Proposed.

We extend [api-contracts.md](../05-development/api-contracts.md) into the platform API design. The contracts document inventories legacy code controller routes in Table 1 and the BMAD sample endpoints in Table 2. We design the target platform surface here and we cite Table 1 and Table 2 as evidence pointers only. We mark every design rule in this document Proposed. We read the architectural frame from Sections 4 to 6 and Section 8 of [sad.md](../03-architecture/sad.md), the surface and capability frame from Sections 3 and 4 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md), the module catalogue from [README.md](../README.md), and the control catalogue from [security-plan.md](../03-architecture/security-plan.md).

We generate the OpenAPI 3.1 contract from ASP.NET Core annotations and we publish the contract with each release. Context7 verification (retrieved 2026-12-15) confirms the OpenAPI.NET pattern: an `OpenApiDocument` carries Info, Servers, Paths, Components, Security requirements, and Webhooks, and `SerializeAsV31` writes an OpenAPI 3.1 document.

## 1. Purpose and scope

We design one platform API and one device layer for the whole system. The API gateway and tenant resolver form the trust boundary. Every request passes authentication and tenant resolution before a module handler runs (SAD Section 4). The modular monolith hosts all 15 modules behind that boundary (SAD Section 5). Hardware controllers, readers, and sensors sit behind the MQTT broker and exchange no REST traffic with the platform (SAD Sections 4 and 6.2).

| Consumer | Access path | Design responsibility |
|---|---|---|
| Web office (tenant administrators, site managers, IT admins, finance, auditors, support) | REST with a human OAuth session | Administration, dashboards, billing oversight, evidence handling, support work |
| Mobile customer app (ACT-04) | REST with a native app OAuth session | Account, rental, parcel pickup credential, and history access |
| Mobile courier app (ACT-05) | REST with a native app OAuth session | Assignment scan, deposit confirmation, and return confirmation |
| Kiosk | REST for platform calls plus MQTT for door actuation through its controller | Walk-up rental, parcel deposit and pickup, credential presentation |
| CLI (ACT-01, ACT-06, ACT-10, Support/Operations) | REST with an operator or service account session | Repeatable provisioning, diagnostics, and administrative tasks (see [07-cli-design.md](07-cli-design.md)) |
| Integrator ASTAKE-INT-01 | REST with a client credentials grant plus signed webhook delivery | Application registration, resource access inside rate limits, webhook receipt |
| Locker controllers, RFID readers, and sensors (ACT-10 hardware) | MQTT only, plus one REST provisioning call at enrolment | Telemetry publication, state publication, door command receipt and acknowledgement |

We scope devices out of the REST data plane. A controller publishes telemetry and state over MQTT, subscribes to command topics, and publishes acknowledgements over MQTT. The operator enrols the controller through one REST provisioning flow in Section 7 and then the device layer carries all steady state traffic. We trace each consumer to the surface inventory in Section 3 of the discovery document and to the capability handoffs in Section 4 of that document.

## 2. API conventions

We fix the following conventions for platform API version 1. Each rule states a Proposed design decision.

- **Base path.** Every route starts with `/api/v1`. We carry the major version in the path so gateways, logs, and clients identify the contract version from the request alone.
- **Tenant scoping in the path.** Every tenant-scoped route takes the form `/api/v1/tenants/{tenantId}/...`. The access token carries a tenant claim, and the gateway rejects any request where the path tenantId and the token tenant claim differ, with a `tenant_mismatch` problem (Section 4). We choose path scoping over a tenant header for three reasons. First, operators and auditors read tenant scope directly in request logs and traces. Second, the tenant resolver binds the path value and the token claim together before the handler sets row-level security context, so a mismatch fails closed at the boundary in SAD Section 4. Third, clients cache, bookmark, and share tenant URLs without repeating a header contract. We reserve header scoping for no route in version 1. Platform-level tenant administration forms the single exception: `POST /api/v1/tenants` and `GET /api/v1/tenants/{tenantId}` name the tenant as the managed resource and require a platform scope (Section 3).
- **JSON naming.** Servers emit camelCase field names, PascalCase never appears on the wire, and resource nouns in paths use lowercase plural forms. Servers accept case-sensitive camelCase input only.
- **Timestamps.** Servers emit all timestamps in UTC ISO 8601 form with a `Z` suffix. Clients send timestamps in the same form. Servers reject offset-free timestamps on write endpoints.
- **Identifiers.** Servers use opaque string identifiers for every resource. Clients treat identifiers as opaque and never parse internal structure from an identifier.
- **Cursor pagination.** List endpoints accept `cursor` and `limit` query parameters and return a pagination envelope:

```json
{
  "data": [ ],
  "paging": {
    "nextCursor": "opaque-cursor-value-or-null",
    "hasMore": true,
    "limit": 50
  }
}
```

Clients follow `nextCursor` until `hasMore` equals false. We set the maximum `limit` value at 500 and servers reject a larger value with a `validation_failed` problem. The CLI sends its `--page-size` value as `limit` and its `--page-token` value as `cursor`. We confirm the cursor form for the CLI and the CLI rejects numeric page selection as a usage error before any API call.

- **Filtering and sorting.** Clients filter through named query parameters that mirror resource fields, for example `status=open` or `facilityId={facilityId}`. Clients sort through a `sort` parameter with comma-separated field names and a `-` prefix for descending order, for example `sort=-createdAt`. Servers reject unknown filter fields, unknown sort fields, and unknown enum values with a `validation_failed` problem.
- **Conditional updates.** Servers return an `ETag` header on every GET, PUT, and PATCH response for a mutable resource. Clients send `If-Match` with the current ETag on every PUT and PATCH. Servers reject a stale ETag with HTTP 412 and a `precondition_failed` problem, so two operators never overwrite each other silently.
- **Idempotent creates.** Clients send an `Idempotency-Key` header on every POST create endpoint and on every POST action that creates a payment, a rental, a parcel, or a door command. Servers scope each key to tenant, authenticated subject, and endpoint, store the first response with the key, and replay that stored response for a repeated key with an identical body. Servers mark each replay with an `X-Idempotency-Replayed: true` response header and change no state on replay. Servers reject a repeated key with a different body with HTTP 409 and an `idempotency_conflict` problem. We carry the key retention window as an open decision for the operations phase.
- **Rate limit headers.** Servers return `X-RateLimit-Limit`, `X-RateLimit-Remaining`, and `X-RateLimit-Reset` on every response, and `Retry-After` on every HTTP 429 response. We trace the gateway rate limiting rule to ADR-001 in the contracts document and to FR-084 in the integrations module. We state numeric limits as Unknown until the operations phase sets them.
- **Content types.** Clients send and accept `application/json` for success responses. Servers return `application/problem+json` for every error response (Section 4).

## 3. Security model

We expose the controls from [security-plan.md](../03-architecture/security-plan.md) at the API boundary: TLS 1.3 in transit on all APIs (NFR-010), JWT sessions with MFA (NFR-011, ADR-010), RBAC on all endpoints (NFR-012, ADR-011), tenant isolation through row-level security plus resolver checks, immutable audit logging on all mutations (NFR-013, FR-042), brute-force lockout on credentials (FR-022), and guest credential expiry (FR-023). AES-256 encryption at rest (NFR-009) protects stored secrets, tokens references, and sensitive fields behind the API. The API never returns credential material, payment card data, or webhook signing secrets in a response body.

We run four OAuth 2.0 flows, one grant per client class:

| Client class | Flow | Actor scopes issued |
|---|---|---|
| Web office browser | Authorization code with PKCE, plus MFA step-up for elevated scopes | `tenant.admin`, `site.manager`, `it.admin`, `finance.manager`, `security.auditor`, `support.agent`, `law.enforcement`, `maintenance.technician` as role requires |
| Mobile customer and courier apps | Authorization code with PKCE under RFC 8252 native app OAuth practice | `customer` or `courier`, scoped to the owning tenant and the actor record |
| CLI operator | Device authorization grant (device code) | The operator role scopes bound to the named human account |
| Integrator and CLI service account | Client credentials | `integrator.read`, `integrator.write`, and resource scopes the tenant admin grants at application registration |

We bind each scope set to the RBAC roles in FR-073 to FR-078 (Identity and Users: register users, authenticate, manage profiles and roles, enforce MFA, federate SSO). A scope narrows a role and never expands it. Servers enforce scope and role together on every endpoint and deny with a `forbidden` problem. Walk-up kiosk customers hold no OAuth session. The kiosk service authenticates with its device-bound credential from Section 7, and the customer presents a PIN, QR, RFID, or biometric credential through the access validation endpoint in Section 5. Hardware controllers hold no OAuth session and authenticate on the MQTT channel with client certificates (Section 7).

We state token lifetimes, refresh token rotation rules, and signing key rotation as Unknown. The security phase decides each value with the Security Engineer before any client ships. We state password hashing parameters and key management design as Unknown for the same reason, following the security plan control table. We write an immutable audit record for every mutation, including CLI mutations and integrator mutations, keyed by actor, tenant, endpoint, and trace identifier.

## 4. Error model

We return RFC 9457 Problem Details for every error. We verified the standard through Firecrawl search on 2026-12-15. The search returned the RFC Editor page titled "RFC 9457: Problem Details for HTTP APIs" and labelled the document a Proposed Standard. We cite the title and status from that result only.

We replace the JSON:API style error sample in Section 2 of [api-contracts.md](../05-development/api-contracts.md) with the RFC 9457 object for the platform API. Writers of the contracts document recorded that sample as Proposed and recorded the legacy code error body as Unknown. We now fix one error format for version 1 so every surface handles errors identically.

```json
{
  "type": "urn:lockerhub:problem:bad-request",
  "title": "Validation failed",
  "status": 400,
  "detail": "The request body fails validation.",
  "instance": "/api/v1/tenants/{tenantId}/parcels",
  "traceId": "4f2c8d1a0b3e4f5a6b7c8d9e0f1a2b3c",
  "tenantId": "tenant-identifier",
  "errorCode": "validation_failed"
}
```

Servers always emit `type`, `title`, `status`, `detail`, and `instance`. Servers also emit three extension members on every problem: `traceId` for correlation with logs and traces, `tenantId` for the tenant scope the gateway resolved, and `errorCode` from the closed version 1 enum in the table below. Clients handle an unknown `errorCode` value by falling back to the HTTP status. Clients ignore extension members they do not recognise.

| errorCode | `type` URI | HTTP status | Meaning | CLI exit code |
|---|---|---|---|---|
| `validation_failed` | `urn:lockerhub:problem:bad-request` | 400 | Servers reject malformed input, unknown fields, or bad enum values | 4 |
| `unauthenticated` | `urn:lockerhub:problem:unauthorized` | 401 | Servers reject a missing or invalid token | 3 |
| `token_expired` | `urn:lockerhub:problem:token-expired` | 401 | Servers reject an expired token | 3 |
| `forbidden` | `urn:lockerhub:problem:forbidden` | 403 | Servers deny a valid token without the required scope or role | 3 |
| `tenant_mismatch` | `urn:lockerhub:problem:forbidden` | 403 | The path tenantId differs from the token tenant claim | 3 |
| `feature_disabled` | `urn:lockerhub:problem:feature-disabled` | 403 | A tenant feature flag disables the called capability | 3 |
| `credential_locked` | `urn:lockerhub:problem:credential-locked` | 423 | FR-022 lockout blocks the credential after repeated failures | 3 |
| `not_found` | `urn:lockerhub:problem:not-found` | 404 | Servers find no resource under the resolved tenant scope | 4 |
| `precondition_failed` | `urn:lockerhub:problem:precondition-failed` | 412 | The `If-Match` ETag does not match the current resource version | 6 |
| `idempotency_conflict` | `urn:lockerhub:problem:idempotency-conflict` | 409 | A reused `Idempotency-Key` carries a different body | 6 |
| `locker_unavailable` | `urn:lockerhub:problem:conflict` | 409 | Assignment rules exclude every candidate locker (FR-012 to FR-017) | 6 |
| `rate_limited` | `urn:lockerhub:problem:rate-limited` | 429 | The gateway rate limit blocks the request; clients honour `Retry-After` | 5 |
| `device_offline` | `urn:lockerhub:problem:unavailable` | 503 | The target controller holds no live MQTT session | 5 |
| `device_timeout` | `urn:lockerhub:problem:unavailable` | 503 | The controller sends no acknowledgement before the command deadline | 5 |
| `internal_error` | `urn:lockerhub:problem:unavailable` | 500 | Servers record the failure under `traceId` and return no internal detail | 5 |

We adopt the problem `type` suffix set and exit code allocation from Section 7 of the sibling CLI design in [07-cli-design.md](07-cli-design.md). The CLI maps each problem through the `type` suffix, never through `detail` text, and prints `traceId` and `errorCode` in machine-readable output. We extend the sibling set with one suffix only: `credential-locked` follows the CLI authentication class at exit 3. We reuse the `unavailable` suffix for `internal_error` so HTTP 500 follows the CLI transient class at exit 5. Distinct `errorCode` extensions still separate `tenant_mismatch`, `device_offline`, and `device_timeout` for operator diagnosis. The CLI reserves exit 1 for an unhandled internal CLI fault and exit 2 for usage errors the CLI detects before any API call, including a tenant mismatch between flag and token claim. Servers therefore never trigger CLI exit 2. An idempotent replay returns the stored success response with the replay header from Section 2, and the CLI maps that replay marker to exit 6 so scripts distinguish a fresh mutation from a replay.

## 5. Resource endpoint catalogue

We use the shorthand `T` for `/api/v1/tenants/{tenantId}` in every path below. We mark every path spelling Proposed. Our paths extend the BMAD samples in Table 2 of the contracts document with the tenant prefix from Section 2 and with resource nouns from each module. We claim no legacy code implementation for any proposed spelling. The legacy code evidence pointer column cites only what [api-contracts.md](../05-development/api-contracts.md) Table 1 and Table 2 and SAD Section 11 state. Table 1 records 412 active legacy code controller actions across two dated snapshots. Table 2 records 12 BMAD sample endpoints. We invent no legacy code claim beyond those pointers.

| Module group | Method and path pattern | FR trace | Legacy code evidence pointer |
|---|---|---|---|
| Tenants | `POST /api/v1/tenants`; `GET`, `PUT`, `DELETE /api/v1/tenants/{tenantId}`; `PATCH /api/v1/tenants/{tenantId}/suspend`; subresources for branding, feature flags, SLA settings, and export under `T` | FR-001 to FR-007 | Table 2 lists tenant create, get, update, and delete samples. Table 1 states no tenant controller mapping. |
| Facilities | `POST`, `GET T/facilities`; `POST`, `GET T/facilities/{facilityId}/zones`; `POST`, `GET T/facilities/{facilityId}/locker-banks`; `POST`, `GET T/facilities/{facilityId}/lockers`; `POST`, `GET T/locker-sizes`; `POST T/facilities/{facilityId}/devices` (provisioning, Section 7) | FR-008 to FR-011 | Table 2 lists site list and create samples. SAD Section 11 maps Table 1 Locker, LockerSize, Block, and Terminal controllers to facilities. |
| Assignment Engine | `POST T/assignments` (auto-assign); `GET T/assignments`; `GET T/assignments/{assignmentId}`; `POST T/assignments/manual-override`; `POST T/assignments/{assignmentId}/release` | FR-012 to FR-017 | Table 2 lists assignment list and create samples. Table 1 Transaction and Locker availability actions support the adjacent flow. No source states a direct assignment engine controller. |
| Access and Credentials | `POST T/access/validate`; `POST T/credentials`; `POST T/guest-passes`; `POST T/credentials/{credentialId}/revoke`; `GET T/credentials/{credentialId}/lockout-status` | FR-018 to FR-024 | Table 2 lists `POST /api/v1/access/validate` as a sample. Table 1 kiosk Auth and Terminal actions give adjacent evidence only. |
| Parcels | `POST T/parcels` (register); `POST T/parcels/{parcelId}/deposit`; `POST T/parcels/{parcelId}/pickup`; `GET T/parcels?status=overdue`; `POST T/parcels/{parcelId}/return`; `POST T/parcels/{parcelId}/damage-claims` | FR-025 to FR-030 | Table 1 Transaction actions and Portal transaction history support the flow. Section 5 of the contracts document lists commented Deposit, Collect, and Retrieve controllers with no live route claim. |
| IT Assets | `POST`, `GET T/it-assets`; `POST T/it-assets/{assetId}/checkout`; `POST T/it-assets/{assetId}/check-in`; `GET T/it-assets/{assetId}/charging-status`; `POST T/it-assets/{assetId}/mdm-sync` | FR-031 to FR-036 | Table 1 Terminal device-information and check-sensor actions give adjacent evidence only. No source states a direct IT assets controller mapping. |
| Evidence | `POST`, `GET T/evidence`; `GET T/evidence/{evidenceId}/custody`; `POST T/evidence/{evidenceId}/transfers`; `POST T/evidence/{evidenceId}/release`; `POST T/evidence/{evidenceId}/exports`; `GET T/audit-trail` | FR-037 to FR-042 | SAD Section 11 maps Table 1 Log controllers to the evidence component. Table 2 states no evidence sample. |
| Keys | `POST`, `GET T/keys`; `POST T/keys/{keyId}/checkout`; `POST T/keys/{keyId}/return`; `POST T/keys/bulk-checkout`; `POST T/keys/{keyId}/schedules`; `GET T/keys/{keyId}/tracking` | FR-043 to FR-048 | Section 5 of the contracts document lists commented InventoryTransaction and Item controllers with no live route claim. No source states a direct keys controller mapping. |
| Rentals | `POST T/rentals`; `POST T/rentals/{rentalId}/activate`; `GET T/rentals/{rentalId}/usage`; `POST T/rentals/{rentalId}/change-plan`; `POST T/rentals/{rentalId}/cancel`; `POST T/rentals/{rentalId}/renew` | FR-049 to FR-054 | SAD Section 11 maps the Table 1 Portal rental and transaction actions to rentals. Table 2 states no rental sample. |
| Billing | `POST`, `GET T/payment-methods`; `POST`, `GET T/invoices`; `GET T/invoices/{invoiceId}`; `POST T/invoices/{invoiceId}/payments`; `GET T/billing/revenue-report` | FR-055 to FR-060 | SAD Section 11 maps Table 1 PaymentMethod, CustomerInvoice, and InvoiceInformation controllers to billing. Table 1 also lists a Stripe payment webhook action in the 2024 snapshot. |
| Maintenance | `POST`, `GET T/work-orders`; `POST T/work-orders/{workOrderId}/assign`; `POST T/work-orders/{workOrderId}/schedule`; `GET T/work-orders/{workOrderId}/parts`; `POST T/work-orders/{workOrderId}/close`; `GET T/work-orders/{workOrderId}/history` | FR-061 to FR-066 | Table 1 lists a TerminalMaintenance action in the 2024 kiosk tree. No source states a general work order controller. |
| Notifications | `POST`, `GET T/notification-templates`; `PUT`, `DELETE T/notification-templates/{templateId}`; `POST T/notifications/send`; `GET T/notifications/{notificationId}/delivery-status` | FR-067 to FR-072 | Table 2 lists `POST /api/v1/notifications/send` as a sample. SAD Section 11 maps Table 1 NotificationTemplate and SendMethod controllers to notifications. |
| Identity and Users | `POST`, `GET T/users`; `GET`, `PUT`, `DELETE T/users/{userId}`; `POST T/roles`; `PUT T/users/{userId}/profile`; `POST T/users/{userId}/mfa/enrol`; `POST`, `GET T/sso-configurations` | FR-073 to FR-078 | SAD Section 11 maps Table 1 User, GroupUser, ExternalUser, and Self controllers to identity and users. |
| Integrations | `POST`, `GET T/webhooks`; `PUT`, `DELETE T/webhooks/{webhookId}`; `POST`, `GET T/api-keys`; `POST`, `GET T/connections`; `GET T/partner-health`; `GET T/rate-limit-status` | FR-079 to FR-084 | Table 2 lists `POST /api/v1/webhooks` as a register webhook sample. Table 1 lists one inbound Stripe payment webhook action in the 2024 snapshot, which differs from outbound webhook subscriptions. |
| Pricing and Plans | `POST`, `GET T/pricing/plans`; `GET`, `PUT`, `DELETE T/pricing/plans/{planId}`; `POST T/pricing/models`; `POST T/pricing/discounts`; `POST T/pricing/compare`; `POST T/pricing/templates`; `GET T/pricing/analysis` | FR-085 to FR-090 | SAD Section 11 maps Table 1 Package and PackageBase controllers to pricing and plans. Table 2 states no pricing sample. |

## 6. Webhooks

We deliver outbound events to integrator endpoints over HTTPS. Tenants register each subscription through the integrations endpoints in Section 5 (FR-079 to FR-084). We publish the event catalogue as Webhooks in the OpenAPI document, consistent with the verified OpenAPI.NET pattern in the header.

| Event type | Trigger | FR trace |
|---|---|---|
| `rental.created` | The rentals module activates a rental | FR-050 |
| `rental.expired` | A day-use assignment reaches expiry or a renewal fails into expiry handling | FR-016, FR-054 |
| `parcel.ready` | A courier deposit completes and the recipient notification fires | FR-026 |
| `parcel.overdue` | The parcel passes a configured overdue threshold | FR-028 |
| `locker.alarm` | Telemetry breaches a threshold or a locker reports an alarm state | FR-009, FR-010 |
| `invoice.paid` | The payment provider confirms settlement for an invoice | FR-057 |

We send each delivery with a JSON envelope that carries a unique event identifier, the event type, the tenant identifier, an occurrence timestamp in UTC ISO 8601 form, and the event payload:

```json
{
  "id": "event-identifier",
  "type": "parcel.ready",
  "tenantId": "tenant-identifier",
  "occurredAt": "2026-12-15T08:30:00Z",
  "data": { }
}
```

We sign each delivery with HMAC-SHA256. We compute the signature over the timestamp and the raw request body with the endpoint secret and send `X-LockSys-Timestamp` and `X-LockSys-Signature` headers. Consumers verify the signature before they parse the payload and rotate secrets through the integrations API. We store endpoint secrets under the AES-256 control from the security plan and we never return a secret after registration.

We deliver at least once. Consumers must deduplicate on the event identifier and must process each event idempotently, because retries produce duplicate deliveries and reordering occurs. Consumers return a 2xx response after they durably accept the event. We retry failed deliveries with exponential backoff, following the webhook failure handling in SAD Section 6.6, and we honour `Retry-After` responses. We retry network failures, timeouts, and 5xx responses. We stop delivery on permanent 4xx responses other than 429. We state the maximum attempt count and the backoff schedule values as an operations decision and we surface exhausted deliveries as dead letters through the integrations API for manual replay.

## 7. Device layer design

We carry device traffic over MQTT 5.0 through the broker (ADR-004, SAD Sections 4 to 6.2). A controller publishes telemetry, the ingestion path validates the message schema and stores the record, the alert engine checks thresholds, and the platform publishes door commands back to the controller (SAD Section 6.2). We fix the topic tree as follows:

```text
locksys/{tenantId}/{facilityId}/{lockerId}/telemetry
locksys/{tenantId}/{facilityId}/{lockerId}/state
locksys/{tenantId}/{facilityId}/{lockerId}/command
locksys/{tenantId}/{facilityId}/{lockerId}/ack
```

Topic segments carry the same identifiers as the REST resources in Section 5. The broker authorisation binds each client certificate to one tenant, one facility, and an enumerated set of locker identifiers. The broker permits the controller to publish only under its own telemetry, state, and ack topics and to subscribe only to its own command topic. We reject any message where the topic identifiers and the certificate binding disagree.

| Message class | QoS | Retained | Rationale |
|---|---|---|---|
| `telemetry` (temperature, battery, sensor readings) | QoS 1, at least once | No | Controllers report periodically at fleet scale, so gateways must absorb duplicates through message identifiers. QoS 2 overhead buys nothing for loss-tolerant readings. |
| `state` (door open or closed, locker status) | QoS 1, at least once | Yes | Subscribers and dashboards read the last known state immediately after they connect or reconnect. |
| `command` (door open and locker control actions) | QoS 2, at-most-once effect per hop (transport only, zero end-to-end business guarantee) | No | A duplicated or stale command must never actuate a door twice. Retained commands risk executing an expired instruction after reconnect, so commands never carry the retain flag. |
| `ack` (command acknowledgement) | QoS 2, at-most-once effect per hop | No | The platform correlates each acknowledgement to one command and acts on the result once per correlation ID. |
| Alarm and tamper events on `state` and `telemetry` payloads | QoS 2, at-most-once effect per hop | No | Duplicate alarms corrupt alerting and evidence records, so senders use the QoS 2 option and receivers deduplicate on message identifiers. |

We authenticate each controller with a mutual TLS client certificate, one certificate per controller. Context7 verification (retrieved 2026-12-15) confirms the MQTTnet pattern: the client builds `MqttClientOptionsBuilderTlsParameters` with an `X509Certificate2` client certificate from a .pfx bundle plus CA validation, and `MqttApplicationMessageBuilder` sets the QoS level and retain flag per publication. The platform requires a valid client certificate at the broker, maps the certificate identity to the device record, and revokes the credential when an operator decommissions the controller. We forbid shared fleet certificates.

We publish retained last state on the `state` topic. A controller sets a Last Will message that publishes an offline state payload with the retain flag on ungraceful disconnect. The platform marks the locker offline from the Last Will and raises the dashboard and alarm path (FR-009, FR-010). On connect, the controller publishes a retained online state payload, and the platform clears the offline mark.

We correlate every door command. The platform generates a unique command identifier, publishes the command payload with the identifier, the action, the issuing actor reference, and an issue timestamp, and waits for an acknowledgement on the ack topic carrying the same identifier. The controller deduplicates repeated command identifiers, actuates at most once per identifier, and acknowledges with the result. The platform converts a missing acknowledgement into a `device_timeout` problem (Section 4), converts a missing controller session into a `device_offline` problem, and writes an audit record for each attempt and result. We trigger door commands from validated credential and assignment flows inside the platform (SAD Sections 6.3 and 6.4), never from a direct device REST call.

We provision each controller through the following flow:

1. An operator with a device provisioning scope calls `POST T/facilities/{facilityId}/devices` (FR-008 to FR-011, FR-031 to FR-036). The platform creates the device record and returns a one-time provisioning token, the broker endpoint, and the topic prefix for the enrolled tenant, facility, and locker set.
2. The controller generates its key pair locally and submits a certificate signing request with the one-time token over TLS. The platform enrolment service validates the token once, issues the client certificate, and burns the token.
3. The controller connects to the broker with mutual TLS, publishes its retained state, and publishes its first telemetry message.
4. The platform validator binds the certificate identity to the device record, confirms topic identifiers against the enrolment, stores the telemetry record, and writes the provisioning audit event.

We state offline store-and-forward behaviour as Unknown and carry it as an open decision. The discovery document Section 3 records store-and-forward on device disconnect as Unknown, and SAD Section 6.4 states no offline credential rule. Owners (Security Engineer with the System Architect and the Device/IoT Architect) must decide queue retention, replay ordering, and fail-open versus fail-closed door behaviour before any controller ships offline logic. We state certificate expiry periods, rotation windows, and command acknowledgement deadlines as Unknown under the same decision. We fix none of those values in this document.

## 8. Versioning and deprecation

We version the REST API by path major version under `/api/v1`. We publish one OpenAPI 3.1 document per major version and we republish the document with each release, generated from the running annotations so the contract and the implementation cannot drift silently.

We follow an additive-change rule inside a major version. Within `/api/v1`, servers may add endpoints, add optional request fields, add response fields, and add new `errorCode` values. Clients must ignore unknown response fields and must fall back to HTTP status for unknown error codes (Section 4). Servers never remove a field, rename a field, tighten a previously optional field into a required field, or change an existing field meaning inside a major version.

We treat any breaking change as a new major version, for example `/api/v2`. Servers announce deprecation of a major version with a `Sunset` response header on every response from the deprecated version and we state the notice period and support window as an open decision for the API Designer with the Product Owner. The contracts document Section 7 records no deprecation notice period in any inspected source, so we invent no period here. Integrators migrate endpoints to the new major version before the sunset date and keep webhook payloads compatible through the additive rule and an explicit payload version field.

We apply the same additive rule to MQTT payloads and webhook envelopes. Controllers and consumers ignore unknown payload fields, and we version any breaking payload change through a new topic prefix decision owned by the Device/IoT Architect.

## 9. Verification design

We verify the API and the device layer at three levels and we mark all verification Proposed and Untested until test records exist (security plan Section 5 status rule).

- **Contract tests from OpenAPI.** We validate live responses against the published OpenAPI 3.1 document for paths, schemas, security requirements, pagination envelopes, ETags, rate limit headers, and Problem Details bodies. We fail the build on any drift between annotations and runtime behaviour.
- **Consumer-driven checks per surface.** Each consumer surface holds executable checks against the contract: the web office, the mobile customer app, the mobile courier app, the kiosk service, the CLI, and the ASTAKE-INT-01 integrator. Each surface team runs its checks in its own pipeline and the platform team runs the full set before each release. CLI checks assert the exit code table in Section 4 against real problem responses.
- **MQTT integration tests with an in-process broker.** We run broker-backed tests that cover certificate authentication success and failure, topic authorisation denial, retained state publication, Last Will offline marking, QoS 2 command and acknowledgement correlation, duplicate command identifier suppression, schema rejection for malformed telemetry, and one-time provisioning token single use.
- **Negative tenant isolation tests.** We assert that a token tenant claim mismatched against the path tenantId returns `tenant_mismatch`, that a foreign resource identifier under the callers tenant scope returns `not_found`, and that cache keys, jobs, and exports respect tenant scope. The SAD and the security plan both record that negative isolation tests do not currently exist. This design requires them before release.
- **Concurrency and safety tests.** We assert `If-Match` rejection on stale updates, `Idempotency-Key` replay behaviour on creates and payments, rate limit header presence and 429 handling, HMAC verification on webhook delivery, and at-least-once duplicate handling on the consumer side.

## Traceability and status note

We trace the consumer set and capability handoffs to Sections 3 and 4 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md), the gateway trust boundary and runtime flows to Sections 4 to 6 of [sad.md](../03-architecture/sad.md), the security controls to Section 8 of the SAD and to [security-plan.md](../03-architecture/security-plan.md), and every module group to its FR range in [README.md](../README.md) and the SAD component view. We trace legacy code evidence pointers to Table 1 and Table 2 of [api-contracts.md](../05-development/api-contracts.md) and invent no legacy code claim beyond those tables. We trace the verified library patterns to Context7 retrievals dated 2026-12-15: OpenAPI.NET (`OpenApiDocument`, `SerializeAsV31`) for the OpenAPI 3.1 contract and MQTTnet (mTLS client certificates through TLS parameters, QoS and retain flags on message builders) for the device layer. We trace the RFC 9457 title and Proposed Standard status to the Firecrawl search result dated 2026-12-15 and cite no further RFC content from memory.

We mark this design Proposed. Open decisions we carry forward: token lifetimes and key rotation (Section 3), numeric rate limits (Section 2), idempotency key retention (Section 2), webhook retry counts and backoff values (Section 6), the sunset notice period (Section 8), certificate expiry and acknowledgement deadlines (Section 7), offline store-and-forward behaviour (Section 7), and a server side dry-run mode for the CLI preview flow in [07-cli-design.md](07-cli-design.md), which renders previews locally until an owner confirms a server mode. We confirm the cursor pagination parameters, the 500 page size ceiling, the idempotency store scope, and the problem type suffix set that the CLI design proposes. Approval record: none. Approver: Unknown. Date: 2026-12-15.
