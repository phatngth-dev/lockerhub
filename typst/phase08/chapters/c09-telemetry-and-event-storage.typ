
= LockSys Telemetry and Event Storage (DATA-TELEMETRY)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: DATA-TELEMETRY - owner: A11-messaging-integration-architect - status: draft - evidence status: proposed_]]

Owner: A11-messaging-integration-architect. Reviewers: A9-data-multitenancy-architect, A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. A9 reviews the data split and tenant scope. A10 reviews device signal duties. A12 reviews replay and custody boundaries. Status: draft. Evidence status: Proposed. Writers claim approval for zero rows. Approver: Unknown.

Checker note for parallel writers: Phase 08 writers produce sibling documents in the same run. Writers link sibling Phase 08 files from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns the gate check at integration before any commit claim.

== 1. Purpose and scope

A11 defines the storage split for transactional records, telemetry readings, and domain events. A9 reviews tenant scope and retention duties. A10 supplies signal and firmware constraints. Readers use this document to place each record class in a store, name the writer for each class, and trace each event to a persistence rule.

Writers take command and event substance from domain events and commands CMD-01 to CMD-09 and EVT-01 to EVT-12, signal substance from the locker physical and digital state model, the split-topology decision from ADR-020 messaging topology, the TimescaleDB baseline from the ADR index ADR-012 row, and custody duties from the evidence custody state machine. Writers name sources in words. Readers find full source paths in the source freeze manifest.

Writers hold device fleet size, message rate, and payload size as Unknown. Writers claim zero throughput figure, zero latency figure, and zero device count from a source claim. The ADR-004 source rationale names 10,000 devices or more. Writers carry the figure as a source claim with zero load record.

Companion document: audit and custody data model defines custody and audit record duties. Custody facts live in the transactional store under the rules in Section 2.

== 2. Storage split

A11 splits storage into three classes with three writers. Each class carries tenant scope on each row.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Class*], [*Contents*], [*Store (Proposed)*], [*Writer*]), [Transactional], [Tenant, facility, device, compartment, assignment, credential, parcel, rental, asset, key, and evidence register rows; custody events; audit records], [PostgreSQL with row-level security, per ADR-002 in the ADR index], [Platform modules in one transaction per business step], [Telemetry], [Door, latch, occupancy, tamper, actuator, connectivity, and firmware readings per compartment and device], [Time-series store under Section 3, or PostgreSQL time-partitioned tables absent approval in Section 3], [Device gateway ingestion path from the MQTT leg], [Event persistence], [EVT-01 to EVT-12 records with envelope fields from the domain events catalogue Section 2.1], [PostgreSQL event tables for platform events; telemetry store for device reports EVT-02 to EVT-04 and EVT-12], [Platform modules for EVT-05 to EVT-11; gateway for device reports])]]

Writers state the split rule: a business step commits in PostgreSQL in one transaction, and the outbox row for the step commits in the same transaction. Telemetry ingestion writes zero transactional rows. A telemetry reading joins a business step through correlation ID and compartment ID under Rule PHY-RULE-1 in the state model. A reading completes zero steps alone.

== 3. TimescaleDB design, approved use

Baseline ADR-012 in the ADR index states TimescaleDB for Telemetry Storage at Proposed (source: Accepted). ADR-020 relates the MQTT leg landing store to ADR-012. Writers design TimescaleDB use here. Writers build zero hypertable before approval records TimescaleDB adoption for a named deployment. Absent approval, the gateway writes telemetry rows to PostgreSQL tables with time partitions and a stated migration path to hypertables.

=== 3.1 Hypertable candidates

A11 proposes three hypertable candidates. Each candidate partitions on time and carries tenant\_id, facility\_id, compartment\_id, and device\_id columns.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Candidate*], [*Rows*], [*Time column*], [*Partition note*]), [door\_state\_readings], [EVT-02 door and latch values per compartment, with device time and platform receipt time], [Platform receipt time], [Chunk interval Proposed; value Unknown pending volume evidence], [occupancy\_readings], [EVT-03 occupancy values per compartment, with signal value, device time, and platform receipt time], [Platform receipt time], [Chunk interval Proposed; value Unknown pending volume evidence], [telemetry\_readings], [EVT-04 tamper values, actuator outcomes, EVT-12 connectivity values, and firmware version reports], [Platform receipt time], [Chunk interval Proposed; value Unknown pending volume evidence])]]

Each row carries event\_id, correlation\_id where the report joins a step, command\_id where an ack joins a command, schema\_version, and the raw signal values from the state model Section 6. Each row carries zero custody outcome fields. Retention and rollup rules in Section 3.2 govern each candidate. Volume per candidate stays Unknown per device fleet size, report rate per model, and retention ruling.

=== 3.2 Retention and rollup

A9 owns retention values. A11 proposes the mechanism. Each rule carries Proposed status.

- Raw readings: retain at full resolution for a period per signal class. Period value: Unknown. Owner: A9 with A13 schedule input.
- Continuous aggregates: roll raw readings into hourly and daily aggregates per compartment and per facility for dashboards. Rollup jobs read raw rows and write aggregate rows. Aggregate rows carry source row count and window bounds.
- Archive and drop: archive aged raw chunks to cold storage, then drop source chunks after archive confirmation. Legal hold blocks drop for rows in scope. Custody and audit rows sit outside this rule under Section 5.

A11 states one volume warning: writers size chunks, indexes, and rollup windows from measured fleet evidence. Writers fix zero chunk interval and zero retention period in this document.

== 4. Event store and broker duties

ADR-020 proposes MQTT 5.0 on the device leg and RabbitMQ on the internal leg, with a device gateway at the boundary. Writers hold RabbitMQ transport as Proposed. The gateway validates tenant scope, command correlation identity, and expiry before issue or forwarding, and the gateway records each rejected command.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Duty*], [*Broker (Proposed)*], [*Event store*]), [Device leg transport], [MQTT topics per ADR-020: telemetry, state, command, ack per tenant, facility, and locker], [Gateway ingestion writes telemetry rows and EVT-01, EVT-02, EVT-03, EVT-04, and EVT-12 records], [Internal transport], [RabbitMQ with outbox relay for EVT-05 to EVT-11], [Platform modules append event rows in PostgreSQL in the step transaction], [Ordering], [Per-topic and per-queue order within one hop], [Per-aggregate commit order in Section 4.1], [Replay], [Redelivery with original IDs], [Dedup on event\_id before each side effect])]]

=== 4.1 EVT catalogue persistence rules

Writers persist each EVT row under the catalogue in the domain events document. Each row carries the envelope fields in Section 2.1 of the catalogue: eventId or commandId, idempotencyKey, correlationId, tenantId, facilityId, compartmentId, actorId, aggregateId, aggregateVersion, issuedAt, deviceTime where reported, and schemaVersion.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Event*], [*Persistence rule*], [*Dedup key*]), [EVT-01 DoorCommandAcked], [Append one row per command ID; duplicate acks return the recorded outcome], [commandId], [EVT-02 DoorStateReported], [Append one telemetry row per report; latest receipt order governs display], [eventId], [EVT-03 OccupancyReported], [Append one telemetry row per report; joins join through correlationId and compartmentId], [eventId], [EVT-04 TamperAlerted], [Append one row per alert episode; each distinct episode appends one event], [eventId, plus compartment alert sequence where the model provides sequence values (Unknown per model)], [EVT-05 DepositConfirmed], [Append one platform event row per deposit attempt in the step transaction], [(assignmentId, correlationId)], [EVT-06 PickupConfirmed], [Append one platform event row per pickup attempt; first confirmation discharges credential use], [(assignmentId, correlationId)], [EVT-07 CustodyEventWritten], [Append one custody row per item commit in platform commit order; corrections append compensating rows], [eventId plus item commit sequence], [EVT-08 CredentialStateChanged], [Append one row per credential state change; revocation takes precedence at each consumer], [eventId], [EVT-09 MaintenanceModeEntered], [Append one row per work order activation], [(workOrderId, correlationId)], [EVT-10 MaintenanceModeExited], [Append one row per verified exit; zero exits emit on repair completion], [(workOrderId, correlationId)], [EVT-11 CommandRejected], [Append one row per rejection reason; repeated identical rejections aggregate for alerting], [(commandId, reason)], [EVT-12 DeviceConnectivityChanged], [Append one row per session change; retained values carry publish timestamps and stale flags], [(deviceId, session sequence) where the broker provides session values (Unknown per model and broker profile)])]]

=== 4.2 Ordering, dedup, and replay

A11 states three rules as Proposed:

+ \_Ordering per aggregate.\_ The platform orders EVT-05 to EVT-11 by platform commit sequence per aggregate. The platform orders custody rows per item by commit sequence. Consumers order zero custody rows through device time. Per-compartment device reports order through platform receipt sequence, joined through correlation ID for each step.
+ \_Dedup keys.\_ Consumers dedup EVT-01 to EVT-12 on eventId before each side effect: notice send, credential discharge, exclusion lift, or export entry. Platform dedup on commandId, idempotencyKey, and eventId carries the full business duty after controller dedup retention expiry. Dedup retention duration stays Unknown per command class and device profile.
+ \_Replay windows.\_ Reconnect replay carries original event IDs and command IDs. Consumers dedup in bulk and process each compartment queue in platform receipt order. Retained state values deliver with stale flags until a fresh publish arrives. The platform replays zero expired commands. Replay window duration, broker retention per topic and queue, and dead-letter retention stay Unknown pending broker capacity evidence and A11 review.

MQTT QoS 2 gives per-hop delivery practice. QoS 2 gives zero end-to-end business guarantee across issuer retries, queued intents, reconnect replay, and consumer restarts. Writers restate the transport boundary from the domain events catalogue Section 2.

== 5. Sensor signal retention

A10 holds signal availability as Unknown per manufacturer, model, controller revision, and firmware version. Writers claim zero sensor, zero report rate, and zero sequence support for a named model. Retention follows signal class, with period values Unknown.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Signal (state model Section 6)*], [*Retention class*], [*Period*]), [Door-closed and latch reports], [Telemetry raw, then rollup], [Unknown per tenant policy and device profile], [Occupancy reports], [Telemetry raw, then rollup], [Unknown per tenant policy and device profile], [Tamper and forced-open reports], [Telemetry raw; tamper episodes also append custody and audit records], [Unknown; custody records follow the companion document], [Actuator outcomes], [Telemetry raw, joined to commandId], [Unknown per model report granularity], [Command acknowledgements (EVT-01)], [Event persistence], [Unknown per command class], [Retained state values], [Last known display value with stale flag], [Replaced on fresh publish; history follows EVT-02 rows], [Inspection records], [Transactional evidence for one reconciliation step], [Unknown; retention schedule owns the value])]]

A11 states one retention rule: a signal absent on a model writes zero rows and raises zero retention duty. The platform records OCCUPANCY-UNKNOWN and TAMPER-UNKNOWN values from the state model where a signal stays absent. Absence of a tamper signal states zero tamper detection.

== 6. Aggregation jobs and custody preservation

Background jobs (Hangfire per baseline ADR-008 in the ADR index, storage Contradictory) run rollups, dashboard aggregates, and retention sweeps. A11 states four job rules:

+ \_Custody preservation.\_ Telemetry never overwrites custody events. Rollup and aggregation jobs read telemetry rows and write aggregate rows. Jobs write zero rows to custody, audit, assignment, or credential tables. A rollup correction appends a new aggregate row and supersedes the prior row through a supersedes reference; jobs edit zero aggregate history in place.
+ \_Join discipline.\_ A dashboard aggregate derived from telemetry carries zero completion claim. Step completion writes through the platform join under Rule PHY-RULE-1. Aggregation jobs perform zero joins for business completion.
+ \_Tenant scope.\_ Each job run carries tenant context and processes one tenant scope per run, or carries a stated cross-tenant operator role with audit records. Negative isolation tests cover jobs under the multi-tenancy document.
+ \_Idempotent reruns.\_ Each rollup window carries a window identity. A rerun for one window replaces the aggregate for the window through the supersedes reference and appends zero duplicate aggregates.

Custody events, audit records, and export logs persist in PostgreSQL under the companion document. Retention sweeps for telemetry chunks touch zero custody rows. Legal hold on a custody chain blocks disposal of the chain and blocks drop of telemetry chunks named in the hold scope.

== 7. Open decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*\#*], [*Decision*], [*Owner role*], [*Impact*]), [1], [TimescaleDB adoption approval per deployment, chunk intervals, and index set], [A9 with A11, approval by System Architect role], [Section 3 design stays gated; PostgreSQL partitions govern absent approval], [2], [Raw retention periods per signal class and rollup windows], [A9 with A13 schedule input], [Sections 3.2 and 5 period values Unknown], [3], [Replay windows, broker retention per topic and queue, dead-letter retention], [A11 with capacity evidence], [Section 4.2 replay values Unknown], [4], [Dedup retention durations per command class and device profile], [A11 with A10 evidence], [Section 4.2 dedup duty after expiry], [5], [Per-model report rates, sequence support, and payload sizes], [A10 with Hardware Integrator (ACT-10)], [Volume sizing Unknown per fleet], [6], [Background job storage for ADR-008 (SQL Server against PostgreSQL stack)], [System Architect role], [Section 6 job storage Contradictory])]]

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero rows.

== 8. Traceability

Writers trace EVT-01 to EVT-12 persistence and CMD-01 to CMD-09 envelope duties to the domain events catalogue. Writers trace signal rows and rollup classes to Section 6 signals and Section 3.2 physical states in the state model. Writers trace the two-leg topology to ADR-020 and the TimescaleDB baseline to ADR-012 in the ADR index. Writers trace custody preservation to SM-EVIDENCE append-only custody rules. Writers claim zero implementation, zero load test, and zero broker configuration from a citation.

== 9. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A11-messaging-integration-architect], [Initial Phase 08 draft: storage split, TimescaleDB gated design, EVT persistence, ordering and replay rules, signal retention, aggregation custody rules], [])]]
