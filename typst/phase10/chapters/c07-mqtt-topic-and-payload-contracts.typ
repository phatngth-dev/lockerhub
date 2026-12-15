
= LockSys MQTT Topic and Payload Contracts (HW-MQTT)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: HW-MQTT - owner: A11-messaging-integration-architect - status: draft - evidence status: proposed_]]

Owner: A11-messaging-integration-architect, with IoT hardware input from A10-iot-hardware-architect. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim approval for zero contract rows in this document. Person names stay Unknown.

Checker note for parallel writers: Phase 10 writers produce sibling documents in `docs/09-hardware/` in the same run. Writers link the companion document device command protocol from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim. The gate checker scans Markdown files only.

== 1. Purpose and scope

A11 defines the MQTT 5 topic namespace, payload fields per topic family, retained message rules, Last Will behaviour, session expiry duties, topic ACL duties, and schema evolution rules for the device leg in this document. A10 supplies device facts and per-model limits. A12 reviews topic binding, replay resistance, and payload authority. Readers use this document to publish and subscribe inside one tenant and one device scope, to validate each payload family, and to reject each retained, wildcard, or cross-tenant misuse at the broker and the gateway.

Writers take event substance from domain events and commands (DOM-EVENTS) CMD-01 to CMD-15 and EVT-01 to EVT-12, envelope and evolution rules from event catalog (EVT-CAT) and the event envelope schema, device identity duties from authentication, tenant propagation, and idempotency (API-AUTHIDEM), the split-topology decision from ADR-020 messaging topology, and storage duties from telemetry and event storage (DATA-TELEMETRY). Writers name sources in words. Readers find full source paths in the source freeze manifest. Writers cite CMD, EVT, and PHY labels as trace anchors and claim zero implementation from a citation.

\_Transport boundary (A11, Proposed).\_ The Phase 00 audit confirms MQTT Version 5.0 as an OASIS Standard. Writers use MQTT 5 features in this document: Message Expiry Interval, Correlation Data, Response Topic, Content Type, Payload Format Indicator, User Properties, Last Will, and Session Expiry Interval. MQTT QoS 2 gives exactly-once delivery per transport hop between broker parties. QoS never equals exactly-once business effect. QoS gives zero end-to-end business guarantee across issuer retries, queued intents, reconnect replay, and consumer restarts. Writers restate this boundary in the companion device command protocol Section 1.

Writers hold hardware capability as Unknown per manufacturer, model, controller revision, and firmware version. Writers claim zero sensor report, zero heartbeat form, zero firmware report form, and zero sequence number support for a named model. A device profile record states supported payload families per model before a build or test relies on a family in this document.

== 2. Topic namespace (Proposed)

Writers propose one versioned namespace for the device leg:

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("locksys/v1/{tenantId}/{deviceId}/cmd/{commandType}\nlocksys/v1/{tenantId}/{deviceId}/evt/ack\nlocksys/v1/{tenantId}/{deviceId}/evt/alert\nlocksys/v1/{tenantId}/{deviceId}/tel/door\nlocksys/v1/{tenantId}/{deviceId}/tel/occupancy\nlocksys/v1/{tenantId}/{deviceId}/tel/firmware\nlocksys/v1/{tenantId}/{deviceId}/status\nlocksys/v1/{tenantId}/{deviceId}/status/heartbeat", block: true)]]

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Topic family*], [*Direction*], [*Publisher*], [*Subscriber*], [*Content*]), [`cmd/{commandType}`], [Down], [Device gateway], [Owning controller], [One command per publish (CMD-01, CMD-02, CMD-09, device forms of CMD-06, CMD-07, CMD-08). `{commandType}` carries the CMD identifier], [`evt/ack`], [Up], [Controller], [Device gateway], [EVT-01 ack per `commandId`, plus EVT-11 rejection records the controller returns at receipt], [`evt/alert`], [Up], [Controller], [Device gateway], [EVT-04 tamper and forced-open alerts per compartment], [`tel/door`], [Up], [Controller], [Device gateway], [EVT-02 door and latch reports per compartment], [`tel/occupancy`], [Up], [Controller], [Device gateway], [EVT-03 occupancy reports per compartment], [`tel/firmware`], [Up], [Controller], [Device gateway], [Firmware version reports, mirrored in the retained `status` value], [`status`], [Up], [Controller, plus broker Last Will publish], [Device gateway], [Last known connectivity and firmware summary. Retained per Section 4], [`status/heartbeat`], [Up], [Controller], [Device gateway], [Periodic liveness reports. Retain False per Section 4])]]

Writers state five namespace rules (Proposed):

+ \_Version segment.\_ The `v1` segment versions the namespace. A breaking namespace change mints a new version segment (`locksys/v2/...`) under a recorded decision. Writers change zero segment meaning inside `v1`.
+ \_Tenant segment duties.\_ `{tenantId}` scopes routing, broker ACL checks, and gateway audience selection. The segment value, the payload `tenantId` value, and the certificate binding tenant must agree on each publish and subscribe. The gateway rejects each mismatch, writes a security audit event, and dead-letters the message per the companion protocol Section 8. Readers derive zero tenant authority from a client-supplied topic value alone.
+ \_Device segment duties.\_ `{deviceId}` names one enrolled controller. A controller that serves many compartments publishes each compartment report on the device topic and names `compartmentId` in the payload. The gateway validates each compartment against the enrolment record.
+ \_Identifier form.\_ Tenant, device, and compartment identifiers carry URL-safe values with zero slash and zero wildcard characters (`+`, `#`). The gateway and the broker reject a segment value outside the enrolled identifier set.
+ \_Wildcard duties.\_ Controllers subscribe with exact topics inside the own device scope and hold zero wildcard subscription. The gateway subscribes per tenant with a single-level wildcard at the device segment (`locksys/v1/{tenantId}/+/...` in words: tenant filter, device wildcard, family filter). Platform consumers subscribe to zero device topic. The gateway translates each device payload into the shared envelope on the internal leg per ADR-020.

\_Coordinator ruling (Phase 10 integration, 2026-12-15).\_ The predecessor tenant/facility/locker tree in DOM-EVENTS Section 2 and EVT-CAT Section 7 is canonical. The `locksys/v1/{tenantId}/{deviceId}/...` tree in this section stands as a recorded rejected alternative. Writers deploy zero dual trees for one controller. Device-keyed addressing needs inside one facility map through the gateway translation rule in EVT-CAT (device payloads translate into the shared envelope at the TZ-05 boundary). Topic renames after this ruling need a new entry in the Phase 10 open-decisions table with A10 and A11 owners. Retained-state dispute handling follows EVT-CAT retained rules.

\_Predecessor tree conflict (recorded, ruled at integration).\_ DOM-EVENTS Section 2 and EVT-CAT Section 7 carry a predecessor tree keyed on tenant, facility, and locker segments with `telemetry`, `state`, `command`, and `ack` leaves. This document proposes the device-keyed `v1` tree in this section. A10 and A0 rule on the relationship between the two trees (Section 9, item 1): replacement of the predecessor tree by the `v1` tree, or a gateway translation rule with a stated segment mapping. Writers implement zero dual-tree deployment for one controller. Writers claim zero topic name from the predecessor tree in this document beyond this conflict note.

== 3. Payload schemas per topic family

Writers carry each payload as one UTF-8 JSON object. Content Type carries `application/json` and Payload Format Indicator carries 1 (Proposed). Each payload carries `schemaVersion` as an integer from 1. The gateway validates each payload, stamps platform receipt time as `recordedAt`, and translates the payload into the shared envelope in the event envelope schema. Platform events EVT-05 to EVT-11 and EVT-013 to EVT-018 travel zero device topic. Writers mark each field rule Proposed. Per-model field support stays Unknown per device profile.

\_Envelope reference.\_ The envelope schema requires `eventId`, `eventType`, `tenantId`, `aggregate`, `occurredAt`, `recordedAt`, `correlationId`, `schemaVersion`, and `payload`. Device payloads in this section carry the producer subset. The gateway supplies `recordedAt` and validates the translated envelope before the internal leg accepts the event. `causationId` carries the originating `commandId` on ack and rejection payloads (Proposed).

=== 3.1 Command payload (cmd/{commandType})

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule*]), [`commandId`], [Required. One unique ID per issuance. Retries reuse the ID. The controller dedups on the ID], [`commandType`], [Required. CMD identifier matching the topic leaf], [`idempotencyKey`], [Required. One key per business intent], [`correlationId`], [Required. One ID per business attempt. The Correlation Data property carries the same value as UTF-8 bytes (Proposed)], [`tenantId`, `deviceId`], [Required. Values match the topic segments and the certificate binding], [`compartmentId`], [Required for compartment commands (CMD-01, CMD-02, CMD-09). Absent value on a device-scoped notice records a device-scope notice (Proposed per command class)], [`aggregate`], [Required. Object with `aggregateType`, `aggregateId`, `aggregateVersion` per the envelope schema], [`actorId`, `issuerRole`], [Required. Named actor or system issuer. CMD-09 carries authorizer and witness identities where dual control applies (Proposed in DOM-EVENTS)], [`issuedAt`, `expiresAt`], [Required. Platform clock, UTC ISO 8601 with `Z` suffix. Expiry mapping sits in the companion protocol Section 3], [`schemaVersion`], [Required. Integer from 1], [`params`], [Optional open object. Command-class parameters per device profile. Writers fix zero per-model parameter field in this document])]]

=== 3.2 Ack payload (evt/ack)

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule*]), [`eventId`], [Required. One unique ID per ack append. Repeat publishes carry the original ID], [`eventType`], [Required. `EVT-01` for accepted acks. Rejection records carry the EVT-11 row identity in the translated envelope (Proposed)], [`commandId`], [Required. Echoes the command payload ID. Business dedup key for EVT-01], [`correlationId`], [Required. Echoes the command Correlation Data value where present], [`tenantId`, `deviceId`, `compartmentId`], [Required. Values match the enrolment record], [`outcome`], [Required. `accepted` or `rejected`], [`reason`], [Required where `outcome` is `rejected`. One value from expired, duplicate, stale credential, wrong compartment, offline (EVT-11 reasons in DOM-EVENTS)], [`deviceTime`], [Optional where the model reports time (Unknown per model). Maps to `occurredAt` at translation], [`schemaVersion`], [Required. Integer from 1])]]

The ack proves controller receipt of one `commandId` and zero door fact. Writers state ack semantics in full in the companion protocol Section 5.1.

=== 3.3 Door report payload (tel/door)

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule*]), [`eventId`], [Required. One unique ID per report], [`eventType`], [Required. `EVT-02`], [`tenantId`, `deviceId`, `compartmentId`], [Required. Compartment inside the enrolment record], [`correlationId`], [Optional. Present where the report joins an authorized step. Absent value records an unjoined report], [`doorState`, `latchState`], [Required where the model provides each signal (Unknown per model). Values from the physical track states in DOM-PHYSTATE], [`deviceTime`], [Optional where the model reports time. Maps to `occurredAt`], [`sequence`], [Optional. Device sequence number where the model provides values (Unknown per model)], [`schemaVersion`], [Required. Integer from 1])]]

=== 3.4 Occupancy report payload (tel/occupancy)

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule*]), [`eventId`, `eventType` (`EVT-03`), `tenantId`, `deviceId`, `compartmentId`], [Required, same rules as Section 3.3], [`occupancy`], [Required where the model provides the signal (Unknown per model). One value from the occupancy signal values in DOM-PHYSTATE (occupied sensed, empty sensed, occupancy unknown)], [`correlationId`], [Optional. Present where the report joins a step through correlation ID and compartment identity], [`deviceTime`, `sequence`], [Optional, same rules as Section 3.3], [`schemaVersion`], [Required. Integer from 1])]]

=== 3.5 Heartbeat payload (status/heartbeat)

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule*]), [`deviceId`, `tenantId`], [Required. Values match the topic segments], [`deviceTime`], [Optional where the model reports time (Unknown per model)], [`firmwareVersion`], [Optional. Mirror of the current value in `tel/firmware`], [`sessionSequence`], [Optional. Broker or controller session value where the profile provides values (Unknown per model and broker profile)], [`schemaVersion`], [Required. Integer from 1])]]

Writers fix zero heartbeat interval value in this document. Platform connectivity state derives from the broker session and Last Will handling in Sections 5 and 6, and derives zero business fact from a heartbeat alone.

=== 3.6 Firmware report payload (tel/firmware)

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule*]), [`deviceId`, `tenantId`], [Required], [`firmwareVersion`], [Required where the model reports a version (Unknown per model). Writers record the reported value with zero compatibility claim], [`controllerRevision`, `manufacturer`, `model`], [Optional where the profile provides each value (Unknown per model)], [`deviceTime`], [Optional where the model reports time], [`schemaVersion`], [Required. Integer from 1])]]

The gateway records each firmware value in the telemetry store per DATA-TELEMETRY. A firmware report proves the reported string and proves zero compatibility with a command payload form. Compatibility evidence sits in the hardware catalog work under A10.

== 4. Retained message rules

Writers propose retain rules per family. Retained values deliver to each new subscriber at subscribe time. Retained values carry stale risk after a disconnect. Writers mark each rule Proposed.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Family*], [*Retain*], [*Rule*]), [`cmd/*`], [False, mandatory], [Commands never retained. The gateway rejects a retained command publish. The broker rejects each retained publish outside `status`. A retained command delivered on reconnect would execute stale intent past expiry review], [`evt/ack`, `evt/alert`], [False], [Acks and alerts persist as event records downstream of the gateway. Retained delivery would replay a closed outcome as a current fact], [`tel/door`, `tel/occupancy`, `tel/firmware`], [False], [The gateway persists each report as a telemetry row per DATA-TELEMETRY and derives last known display values with stale flags and publish timestamps], [`status`], [True (Proposed)], [The single retained family. The payload carries `state`, `deviceId`, `tenantId`, `publishedAt` (device or last will publish time), and the current `firmwareVersion` where reported. Subscribers mark each retained value stale until a fresh publish arrives], [`status/heartbeat`], [False], [A retained heartbeat presents a dead controller as live. Zero heartbeat value retains])]]

Writers state one retained dispute for review: DOM-EVENTS and EVT-CAT carry retained state values for last known display on the predecessor tree. This document moves the retained duty to `status` and carries door and occupancy history in the telemetry store. A10 and A11 resolve the dispute with the namespace ruling in Section 9, item 1.

== 5. Last Will behaviour (Proposed)

Each controller sets a Last Will at connect time:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Will field*], [*Proposed value*]), [Will Topic], [`locksys/v1/{tenantId}/{deviceId}/status` for the enrolling controller], [Will Payload], [JSON object with `state` set to `offline`, `deviceId`, `tenantId`, and `willReason` set to `last-will`. The gateway validates the tenant and device values against the session identity], [Will QoS], [1], [Will Retain], [True, matching the `status` family rule], [Will Delay Interval], [Unknown pending broker profile evidence. Writers fix zero value])]]

Writers state four Will rules:

+ The broker publishes the Will on ungraceful disconnect. The gateway appends EVT-12 DeviceConnectivityChanged with the offline state and marks each compartment behind the device PHY-UNKNOWN in DOM-PHYSTATE.
+ On graceful disconnect, the controller publishes a retained `status` value with `state` set to `offline` before DISCONNECT, where the profile supports the publish (Unknown per model). MQTT 5 suppresses the Will on graceful DISCONNECT.
+ The Will Topic sits inside the controller publish ACL in Section 7. A Will Topic outside the own device scope rejects at connect time.
+ On reconnect, the controller publishes a fresh retained `status` value with `state` set to `online`, fresh `tel/door` and `tel/occupancy` reports where the model provides each signal, and queued uploads with original event IDs (companion protocol Sections 6 and 9).

== 6. Session expiry (values Unknown)

Writers distinguish session expiry from message expiry. Session Expiry Interval bounds how long the broker holds session state (subscriptions and queued QoS 1 and QoS 2 messages) for a disconnected client. Message Expiry Interval bounds one queued message. The companion protocol Section 3 governs message expiry per command.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Value*], [*Status*]), [Session Expiry Interval per device class], [Unknown pending device profiles and broker capacity evidence], [Clean Start flag on controller reconnect], [Proposed rule: the controller reconnects with Clean Start false where the profile supports session resume, and Clean Start true after decommission, credential revocation, or enrolment record replacement], [Receive Maximum and maximum packet size per broker profile], [Unknown])]]

Writers state three session guards:

+ A queued command inside a live session delivers zero execution past `expiresAt`. Message expiry and the payload check dominate session retention (companion protocol Section 3).
+ Writers fix zero Session Expiry Interval value in this document. A zero interval drops session state at disconnect and forces full resubscribe and state republishing on reconnect. Operations evidence selects the value per device class.
+ Gateway sessions carry tenant scope per subscription audience. A gateway reconnect resumes zero subscription outside the tenant audience in the gateway broker identity record.

== 7. Topic ACL duties per device identity

Writers bind each broker identity to one enrolment record. The identity record carries tenant, facility, device, and the enumerated compartment set per API-AUTHIDEM Section 2 (controller certificate row: mutual TLS, one client certificate per controller, zero shared fleet certificate authorization). Writers state ACL duties as Proposed pending broker product selection (Unknown).

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Principal*], [*Publish allowlist*], [*Subscribe allowlist*], [*Deny duties*]), [Controller (one certificate per `deviceId`)], [Own `evt/ack`, `evt/alert`, `tel/door`, `tel/occupancy`, `tel/firmware`, `status`, `status/heartbeat`; Last Will Topic inside own `status`], [Own `cmd/{commandType}` exact topics for the command classes in the device profile, plus the ack Response Topic pattern where the profile requires a subscription for responses], [Publish to any `cmd/*` topic. Subscribe with `+` or `#` wildcards. Publish outside the own tenant or device scope. Publish a retained message outside `status`], [Device gateway (broker client per tenant audience)], [Own-scope `cmd/*` publishes per tenant audience. Forwarding zero device payload to a second tenant scope], [`locksys/v1/{tenantId}/+/{family}/...` per tenant audience, exact fields per broker ACL syntax (Unknown per broker product)], [Publish with a tenant segment outside the audience record. Subscribe to a second tenant audience without a separate identity record], [Platform ingestion and operators], [Zero device-topic publish], [Zero direct device-topic subscription], [Device traffic reaches platform consumers through the gateway translation on the internal leg per ADR-020. Writers claim zero direct device-to-public-API path])]]

Writers state four ACL enforcement duties:

+ The broker binds the client certificate to one tenant, one facility, and one enrolled device with an enumerated compartment set. The broker rejects each publish and subscribe with mismatched topic and certificate binding, and the gateway writes a security audit event per rejection.
+ The gateway revalidates tenant, device, and compartment values from the payload against the enrolment record. Topic ACL passage substitutes for zero payload validation.
+ Decommission revokes the controller certificate and removes the ACL entries. A revoked identity receives zero publish or subscribe grant at the broker. Re-enrolment mints a new identity record.
+ ACL and enrolment changes write audit records with actor, tenant, device identity, and change reason. Retention of ACL audit records follows the audit schedule (value Unknown).

== 8. Schema evolution: additive-only rule

Writers state evolution practice as Proposed, from the additive rule in EVT-CAT Section 5:

+ \_Additive changes inside one `schemaVersion`.\_ Producers may add optional payload fields and add new topic leaves under a recorded decision. Consumers ignore unknown payload fields inside one `schemaVersion`. Producers never remove a field, rename a field, repurpose a field meaning, or tighten an optional field into a required field inside one `schemaVersion`.
+ \_Breaking changes bump `schemaVersion`.\_ A field removal, a type change, a meaning change, or a required-field tightening bumps `schemaVersion` by one integer step for the affected family. Consumers accept the prior version and the new version during a migration window. The window value stays Unknown pending contract approval and consumer release evidence.
+ \_Namespace changes mint a new version segment.\_ A topic segment, leaf name, or direction change is breaking at the namespace level. Writers mint `locksys/v2/...` under a recorded decision and run zero dual-publish period without a stated migration record.
+ \_Device payload changes follow the gateway rule.\_ The gateway translates per-model payloads into the shared envelope at the TZ-05 boundary. Per-model payload support stays Unknown per manufacturer, model, controller revision, and firmware version. Breaking per-model payload changes follow the device profile record under A10. Envelope translation absorbs zero breaking change for platform consumers inside one `schemaVersion` where the gateway maps each field with a stated rule.
+ \_Closed event identity set.\_ The envelope schema closes the `eventType` set at EVT-01 to EVT-12 and EVT-013 to EVT-018. A new device report class mints a new EVT identifier, revises the catalog row and the schema enum, and records the revision in one change.

== 9. Open decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*\#*], [*Decision*], [*Owner role*], [*Impact*]), [1], [Relationship between the proposed `locksys/v1` device-keyed tree and the predecessor tenant/facility/locker tree in DOM-EVENTS and EVT-CAT], [Ruled at Phase 10 integration (A0 coordinator): predecessor tree canonical, v1 tree rejected alternative. Retained-state dispute follows EVT-CAT rules.], [Closed as Proposed ruling; sponsor confirmation pending], [2], [Session Expiry Interval values, Clean Start enforcement per model, and Will Delay Interval], [A11 with A10 and broker capacity evidence], [Sections 5 and 6 values Unknown], [3], [Heartbeat interval and heartbeat-dependent alert thresholds], [A11 with A10], [Section 3.5 interval value Unknown], [4], [Broker ACL syntax, wildcard subscription form per tenant audience, and effective QoS configuration evidence], [A11 with A10], [Section 7 duties carry Proposed status], [5], [Per-model payload support per family: door, latch, occupancy, tamper, heartbeat form, firmware form, sequence numbers], [A10 with ACT-10 Hardware Integrator], [Section 3 per-model Unknown statements], [6], [Schema migration window per `schemaVersion` bump and consumer version records], [A11 with A12], [Section 8 compatibility duty, window value Unknown], [7], [Retained `status` payload field set and staleness display thresholds], [A11 with A10], [Section 4 status row])]]

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero rows.

== 10. Traceability

Writers trace CMD-01 to CMD-15 and EVT-01 to EVT-12 substance to domain events and commands. Writers trace envelope fields and evolution rules to event catalog and the event envelope schema. Writers trace device identity and tenant duties to authentication, tenant propagation, and idempotency. Writers trace the split topology and gateway translation duties to ADR-020 messaging topology. Writers trace telemetry persistence to telemetry and event storage. Writers trace door, latch, occupancy, and tamper signal values to the physical track in locker physical and digital state model. Writers trace command lifecycle, QoS rationale, ack semantics, dedup, ordering, dead-letter, and replay duties to the companion device command protocol. Writers claim zero implementation, zero broker configuration, and zero load record from a citation.

== 11. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A11-messaging-integration-architect with A10-iot-hardware-architect input], [Initial Phase 10 draft: Proposed locksys/v1 tenant and device topic namespace with predecessor conflict recorded, payload fields per family referencing the envelope schema, retained rules with status as the single retained family, Last Will behaviour, session expiry Unknown values, per-device ACL duties, and additive-only evolution rule], [])]]
