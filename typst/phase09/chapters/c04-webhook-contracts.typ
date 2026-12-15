
= LockSys Webhook Contracts (API-WEBHOOK)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: API-WEBHOOK - owner: A7-dotnet-backend-architect - status: draft - evidence status: proposed_]]

Owner: A7-dotnet-backend-architect. Security input: A12-security-architect. Reviewers: A12-security-architect, A9-data-multitenancy-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation.

Readers find full source paths in the source freeze manifest. This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 09 writers produce sibling interface documents in the same run. Writers reference sibling Phase 09 documents by title in words and link no sibling Phase 09 file from this document until the Phase 09 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

== 1. Purpose and scope

A7 uses this document for Phase 09 activity 6: event and webhook envelope, schema evolution, delivery guarantees, replay, deduplication, ordering, and dead-letter handling (activity 6 of the Phase 09 prompt). A12 carries security input on signing and secret handling. A9 carries tenancy input on subscription scope.

Readers use this document to register one outbound webhook subscription, to verify one delivery, and to replay one dead letter. The security requirements catalogue (SEC-CAT) states SEC-005 (signing duty and secret handling) and SEC-026 (secret redaction in logs). The integration and trust boundaries document (ARCH-TRUST) states BC-12 (outbound signing), BC-13 (inbound verification), INT-06 (outbound tenant webhooks), and INT-07 (inbound provider webhooks). The multi-tenancy and row-level security document (DATA-TENANCY) states carriers for webhook subscriptions and deliveries in Table 1 and Table 2. The domain events and commands catalogue (DOM-EVENTS) states the transport boundary rule in Section 2 and envelope fields in Section 2.1.

Writers mark each rule Proposed. Writers state each retry count, backoff value, and rotation period as Unknown where the sources fix zero value.

== 2. Ownership split (C-40 reminder)

Writers record the webhook ownership split from contradiction C-40 in the contradiction log and Ruling D in the module boundaries document:

- MOD-14 Integrations owns registration: subscription records, endpoint facts, signing material issuance, and rotation through the integrations API.
- MOD-12 Notifications owns dispatch: delivery rendering, signing at send time, retry execution, and dead-letter surfacing for events the publishing module emitted.

Writers restate the split as Proposed pending the C-40 decision record in both module files. A reader MUST NOT assign registration to MOD-12 or dispatch state to MOD-14 from this document. The publishing module (MOD-05 to MOD-09, MOD-10) owns the domain fact. MOD-12 owns zero domain lifecycle state (module boundaries, MOD-12 forbidden list).

== 3. Envelope

Writers state one envelope for each outbound delivery. Table 1 states each field, its source, and its rule.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule (Proposed)*], [*Source*]), [`eventId`], [One unique ID per event append. The producer generates the ID once. Each retry of one delivery reuses the same ID. A new fact receives a new ID.], [DOM-EVENTS Section 2.1], [`eventType`], [Dotted lowercase name per event class. Catalogue version 1 covers `rental.created`, `rental.expired`, `parcel.ready`, `parcel.overdue`, `locker.alarm`, and `invoice.paid`.], [ARCH-TRUST INT-06], [`tenantId`], [The tenant identity from the subscription record and the event record. The delivery worker compares subscription tenant identity against event tenant identity before send. A mismatch holds delivery (Section 6).], [DATA-TENANCY Table 2 (webhooks out row)], [`occurredAt`], [Platform clock time of the fact append. The platform clock governs freshness decisions. Device time serves forensic comparison and serves zero ordering duty.], [DOM-EVENTS Section 5.5], [`correlationId`], [The correlation ID of the originating business attempt (see the authentication and idempotency standard, sibling Phase 09 document, title in words). Each retry reuses the same correlation ID.], [DOM-EVENTS Section 2.1], [`schemaVersion`], [Payload version per event class. Version 1 stands at issue. Evolution rules sit in Section 7.], [DOM-EVENTS Section 2.1], [`data`], [Event payload per event class. Consumers ignore unknown fields inside one major version (Section 7).], [DOM-EVENTS Section 2.1])]]

The envelope travels at the top level of the delivery body. `data` holds zero credential value: zero PIN value, zero full QR payload, zero access token, zero refresh token, zero client secret, and zero signing secret (SEC-026).

== 4. Signing scheme (Proposed)

Writers state the signing scheme as Proposed from SEC-005 and ARCH-TRUST BC-12:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Element*], [*Rule (Proposed)*]), [Algorithm], [HMAC-SHA256 over the timestamp and the raw request body.], [Timestamp header], [`X-LockSys-Timestamp` carries the signing time.], [Signature header], [`X-LockSys-Signature` carries the signature value in the header name pattern `X-LockSys-*`. Final value encoding reads Unknown pending the external integrations sibling document.], [Transport], [HTTPS on each delivery.], [Verification duty], [The consumer verifies the signature over the raw body before payload parsing. An unsigned or mis-signed payload rejects before parsing (ARCH-TRUST BC-12).], [Secret handling], [The platform stores the per-subscription signing secret under encryption, returns the secret to zero callers after registration, and rotates the secret through the integrations API (ARCH-TRUST Section 6; SEC-005). Logs carry zero secret value (SEC-026).], [Rotation period], [Unknown. A12 records the rotation cadence and the overlap window for old and new secrets before partner endpoints rely on rotation.], [Timestamp tolerance], [Unknown. A stale timestamp rejection window reads Unknown pending A12 review.])]]

Writers state one limit: signing proves sender identity for one delivery. Signing claims zero delivery completion and zero receiver processing outcome. A receiver records its own outcome under the `eventId` from Section 5.

== 5. Delivery guarantees (honest wording)

Writers state the guarantee in the terms DOM-EVENTS Section 2 sets for transport practice:

- The platform delivers \_at least once per attempt sequence\_: the platform retries a failed delivery per Section 6 until the receiver accepts the delivery or the platform exhausts attempts and surfaces a dead letter.
- The platform claims \_zero exactly-once business guarantee\_. A receiver MUST expect duplicate deliveries of one `eventId` across retries, restarts, and manual replays.
- \_Deduplication duty sits on the receiver.\_ The receiver stores each processed `eventId` scoped to tenant and subscription, and returns the recorded outcome with zero second side effect on a repeat delivery. DOM-EVENTS Section 5.2 states the same duty for internal consumers: dedup on event ID before each side effect.
- \_Ordering carries zero guarantee in this document.\_ A receiver orders facts per subject through platform commit order in `occurredAt` and subject identity, and tolerates out-of-order arrival across retries. Writers record the ordering value as Unknown pending A11 input (Section 10, item 3).

Writers state the boundary consequence: a sent delivery and a receiver acknowledgement each record an attempt. A receiver business record plus a platform confirmation record each record an outcome. A duplicate acknowledgement reconciles to the single recorded effect (SEC-021 trace).

== 6. Retry, backoff, and dead letters (Proposed shape, Unknown values)

Writers state the retry shape as Proposed from ARCH-TRUST INT-06 and Section 5. Writers fix zero numeric values.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Behavior*], [*Rule (Proposed)*]), [Retry triggers], [Network failures, timeouts, and 5xx responses retry with exponential backoff. The platform honors `Retry-After` on HTTP 429 and on retryable responses where the receiver sends the header.], [Stop triggers], [Permanent 4xx responses apart from 429 stop delivery for that attempt sequence.], [Backoff shape], [Exponential increase per attempt with jitter. Base delay, cap, jitter range, and maximum attempts read Unknown pending A11 input with operations evidence.], [Endpoint pause], [The platform pauses delivery per endpoint after sustained failure and resumes on a successful probe delivery. Probe cadence reads Unknown.], [Exhaustion], [Exhausted deliveries surface as dead letters through the integrations API for manual replay (IFR-020 trace in ARCH-TRUST Section 5). Dead letter retention reads Unknown.])]]

Writers state DLQ and replay duties:

+ A dead letter retains the full envelope (Table 1), the delivery attempts record, and the subscription identity under the owning tenant scope (DATA-TENANCY Table 2, webhooks out row).
+ Manual replay runs under the owning tenant scope through MOD-14 registration facts and MOD-12 dispatch (Section 2). A replay operator holds zero cross-tenant replay right. A tenant A event against a tenant B subscription sends zero delivery and writes a security log entry (DATA-TENANCY TEN-09).
+ Each replay reuses the original `eventId` and `correlationId`. The receiver dedups on `eventId` per Section 5. Zero replay mints a new event identity for one fact.
+ Replay authority (role and approval step) reads Unknown pending A12 review (Section 10, item 2). Writers propose the tenant administrator or platform administrator role from the support elevation pattern in DATA-TENANCY Section 6 and hold the proposal Proposed.

== 7. Schema evolution rules (Proposed)

Writers state four rules for envelope and `data` payload evolution:

+ \_Additive change stays in one major version.\_ A new optional field inside `data` increments zero major version. Consumers ignore unknown fields inside one major version (DOM-EVENTS Section 2.1).
+ \_Breaking change increments the major version.\_ A removed field, a renamed field, or a type change to a known field ships under a new `schemaVersion` major value with a migration window A7 records per event class. The migration window value reads Unknown at issue.
+ \_Version travels on each delivery.\_ The `schemaVersion` field in Table 1 names the payload version for that delivery. A receiver rejects an unknown major version before payload processing and records the rejection. A receiver accepts each known major version during the migration window.
+ \_Envelope fields stay stable across majors.\_ `eventId`, `eventType`, `tenantId`, `occurredAt`, `correlationId`, and `schemaVersion` keep names and meanings across major versions. A breaking envelope change requires a new delivery contract document revision with A12 review.

Writers trace rule 1 to the device design versioning rule restated in DOM-EVENTS Section 2.1. Writers claim zero implemented version negotiation.

== 8. Subscription endpoint contract

Writers state the required fields per subscription. MOD-14 owns the registration record (Section 2). The platform binds each subscription to one tenant identity and one endpoint signing secret (DATA-TENANCY Table 1).

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule (Proposed)*]), [`subscriptionId`], [One unique ID per subscription record, generated at registration.], [`tenantId`], [Exactly one tenant identity. The server resolves tenant identity from the registration record. A client-supplied tenant field on a delivery carries zero authority.], [`endpointUrl`], [One HTTPS endpoint URL registered by the tenant administrator.], [`eventTypes`], [One or more event type names from the catalogue in Table 1. Zero subscription holds a wildcard across tenants.], [`signingSecret`], [Issued once at registration. The platform returns the secret to zero callers after registration (SEC-005). Rotation runs through the integrations API (Section 4).], [`status`], [Active or suspended. A suspended subscription receives zero deliveries and holds zero retry accumulation.], [`createdBy` / `createdAt`], [Named registrar identity and registration time on the audit record (SEC-025).])]]

Writers state three endpoint rules:

- The delivery worker compares subscription tenant identity against event tenant identity before send. A mismatch holds delivery and writes a security log entry (DATA-TENANCY Table 2).
- A subscription secret appears in zero API response after registration and in zero log line (SEC-026; DATA-TENANCY TEN-09).
- Endpoint URL changes, event type changes, and secret rotation each write an audit record with actor, tenant, endpoint, and trace identifier (SEC-025).

== 9. Inbound provider webhooks (scope note)

This document owns outbound tenant webhooks. Inbound provider webhooks (ARCH-TRUST BC-13, INT-07) follow the mirror rule per provider: the platform verifies the per-provider signature before payload parsing, maps the event to exactly one tenant account, deduplicates on the provider event identifier scoped to that tenant, and returns the recorded outcome to a duplicate sender with zero second side effect (DATA-TENANCY Table 2, webhooks in row; TEN-10). Per-provider signature schemes and event catalogues read Unknown pending the external integrations sibling document. Writers claim zero inbound contract from this document.

== 10. Open decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*\#*], [*Decision*], [*Owner role*], [*Impact*]), [1], [Signing secret rotation cadence, overlap window, timestamp tolerance, and signature value encoding], [A12-security-architect with A7 input], [Section 4 values stay Unknown], [2], [Manual replay authority role and approval step; dead letter retention period], [A12-security-architect with A7 input], [Section 6 replay duties], [3], [Ordering guarantee value per subscription and per subject], [A11-messaging-integration-architect with A7 input], [Section 5 ordering statement], [4], [Retry maximum attempts, backoff base and cap, jitter range, and probe cadence], [A11-messaging-integration-architect with operations evidence], [Section 6 values stay Unknown], [5], [Schema migration window per event class and breaking change notice period], [A7-dotnet-backend-architect with A12 review], [Section 7 rule 2 value], [6], [C-40 decision record in both module files (MOD-12 dispatch, MOD-14 registration)], [MOD-12 and MOD-14 module owners with A0 review], [Section 2 split stays Proposed], [7], [Event catalogue additions beyond version 1 six types], [A7-dotnet-backend-architect with A11 input], [Table 1 `eventType` row])]]

Approval record: none. Approver: Unknown. Date: 2026-12-15.

== 11. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A7-dotnet-backend-architect with A12-security-architect input], [Initial Phase 09 draft: seven-field envelope, HMAC-SHA256 signing proposal with Unknown rotation values, at-least-once honest wording with receiver dedup duty, retry and backoff Proposed shape with Unknown values, DLQ and replay duties, schema evolution rules, C-40 MOD-12 dispatch and MOD-14 registration split, and per-subscription endpoint contract fields], [Pending A12, A9, and A0 review])]]
