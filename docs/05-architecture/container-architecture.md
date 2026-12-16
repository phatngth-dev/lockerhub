---
id: ARCH-CONT
title: LockSys Container Architecture (C4 Level 2)
status: draft
owner: A5-enterprise-system-architect
reviewers:
  - A7-dotnet-backend-architect
  - A6-domain-module-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Container Architecture (ARCH-CONT)

Owner: A5-enterprise-system-architect. Reviewers: A7-dotnet-backend-architect, A6-domain-module-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This file proves no product implementation.

Checker note for parallel writers: Phase 06 writers produce sibling documents in `docs/05-architecture/` in the same run. Writers link the module and dependency rules sibling from the companion component file. Link checks on sibling files stay transient during the parallel run.

## 1. Purpose and reading rules

A5 writes this C4 Level 2 view for reviewers who settle runtime structure before component and deployment work. A container is a deployable or vendor-supplied runtime unit with one responsibility set and one technology choice. Readers open the companion [component architecture](component-architecture.md) for the components inside each container, the [bounded contexts](../03-domain/bounded-contexts.md) for BC-01 to BC-15, and the [aggregate catalog](../03-domain/aggregates-entities-value-objects.md) for AGG-01 to AGG-13. Readers find channel scope in [product surface and channel scope](../01-product/product-surface-and-channel-scope.md) and stack evidence in the [technology stack record](../_discovery/technology-stack.md). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers source this view from the container and component rows in the [software architecture description](../05-projects/locksys/03-architecture/sad.md) Sections 5 and 9, the surface map in [design surface map](../../design/docs/surface-map.md), and the module rules in [module boundaries and dependencies](../03-domain/module-boundaries-and-dependencies.md). Writers mark a technology Proposed unless tracked evidence proves the technology in a product artifact. The tracked repository holds zero product artifacts of this kind, so each technology cell carries Proposed status in this file.

## 2. Current state and target state

Current state, stated plainly: the tracked repository holds a documentation set only, and zero product containers run. Documentation builders, mockup artifacts, and checkers in the tracked set serve documentation work. Writers assign zero product runtime role to those tools.

Target state in Section 3 proposes thirteen runtime units (CONT-01 to CONT-13) around one platform API host. Architects hold each target container at Proposed status pending a framework decision record, a hosting decision record, and device profile records per locker model. The deployment sibling file assigns hosting topology. Writers assign no region, zone, or network claim in this file.

## 3. Container catalog

| ID | Container | Responsibility | Technology | Communicates with (protocol) | Data ownership | Status |
|---|---|---|---|---|---|---|
| CONT-01 | Office web application | Serves administration and operations for tenant, facility, billing, maintenance, identity, and audit tasks (SURF-WEB) | Material 3 adaptive design system per the design surface map; web framework Unknown | HTTPS and REST to CONT-06; real-time dashboard push from CONT-06 (SignalR named in the SAD, Proposed) | Owns zero system-of-record tables; holds presentation state for the signed-in session | Proposed |
| CONT-02 | Operator PWA | Serves courier and field-staff tasks for assignment, deposit, checkout, check-in, and on-site maintenance (SURF-OPS) | Material 3 phone design system; progressive web application form; framework Unknown | HTTPS and REST to CONT-06; queued confirmations sync to CONT-06 on reconnect (Proposed offline tolerance) | Owns device-local cache and queue copies; CONT-06 tables hold the system of record | Proposed |
| CONT-03 | Recipient web and PWA | Serves credential delivery and pickup or return confirmation for recipients and renters (SURF-REC) | Material 3 phone design system; responsive web form; framework Unknown | HTTPS and REST to CONT-06 | Owns zero system-of-record tables; displays credential values the platform issued through CONT-06 | Proposed |
| CONT-04 | Vendor kiosk application (vendor-owned) | Serves walk-up self-service at the locker bank: credential presentation, door progress wording, deposit and pickup steps (SURF-KIOSK) | Material 3 large-screen dialect for LockSys-specified kiosk screens per the design surface map; kiosk software and firmware sit under vendor ownership | HTTPS and REST to CONT-06 for validation and command issue; device leg through CONT-07 and CONT-13 | Owns zero platform tables; vendor device-local state scope stays Unknown per model | Proposed; vendor boundary labelled in Section 5 |
| CONT-05 | Operator and integrator CLI | Runs terminal commands for platform operations, support, and integrator tasks with authority at or below web authority (SURF-CLI) | Terminal conventions per the design surface map; runtime Unknown | HTTPS and REST to CONT-06, online access with zero offline authority (Proposed) | Owns zero tables; carries the caller credential and tenant scope on each call | Proposed |
| CONT-06 | Platform API host with partner API surface | Hosts MOD-01 to MOD-15 handlers behind authentication and tenant resolution; exposes the partner and public API for integrators (SURF-API) | .NET runtime with version Proposed pending an ADR; REST with JSON:API envelope Proposed per SAD ADR-001 | Synchronous HTTPS and REST in; RabbitMQ publish through the outbox to CONT-12 (Proposed); MQTT handoff through CONT-07 (Proposed); provider calls to payment and delivery services (Proposed) | Owns transaction entry per module handler; each module writes the tables named in Sections 2 and 3 of the companion component file | Proposed |
| CONT-07 | Device gateway | Validates and routes the device leg: MQTT subscription, telemetry validation, door command dispatch, connectivity state | MQTT client and bridge components; broker product Unknown, with source names in conflict (Section 4) | MQTT 5.0 (Proposed) to controllers and readers through CONT-13; internal handoff to CONT-06 and CONT-08 | Owns transient command and acknowledgement correlation copies; owns zero transactional tables | Proposed |
| CONT-08 | Background workers | Runs renewals, overdue and hold timers, notification retries, preventive schedule generation, metering handovers, and reconciliation sweeps | .NET worker and job host Proposed; job store placement Unknown with a storage conflict open in the SAD | RabbitMQ consume from CONT-12 (Proposed); SQL to CONT-09 and CONT-10 (Proposed); provider calls (Proposed) | Owns job state records (Proposed); routes domain writes through CONT-06 module handlers | Proposed |
| CONT-09 | PostgreSQL 16 | Holds transactional tenant records under row-level security | PostgreSQL 16, Proposed-not-verified | SQL from CONT-06, CONT-07, and CONT-08 | Owns the system-of-record tables per module, each row under one tenant scope | Proposed-not-verified |
| CONT-10 | TimescaleDB telemetry store | Holds device telemetry series and serves time-series queries | TimescaleDB extension on PostgreSQL, Proposed-not-verified; extension version Unknown | SQL from CONT-07 ingestion and CONT-06 queries (Proposed) | Owns telemetry series records with device and tenant identity; holds zero custody state | Proposed-not-verified |
| CONT-11 | Redis 7 | Holds cache entries, sessions, feature flags, rate-limit counters, and credential access material for fast validation | Redis 7, Proposed-not-verified | Redis protocol from CONT-06 and CONT-08 (Proposed) | Owns rebuildable cache and session entries under tenant-scoped keys; owns zero system-of-record tables | Proposed-not-verified |
| CONT-12 | RabbitMQ broker | Carries internal domain events between CONT-06, CONT-08, and the CONT-07 handoff | RabbitMQ, Proposed-not-verified; version Unknown | AMQP (Proposed) publish and consume among platform containers | Owns in-flight messages and delivery state; owns zero domain records | Proposed-not-verified |
| CONT-13 | MQTT broker | Carries device telemetry ingest and door command delivery between controllers, readers, and CONT-07 | MQTT 5.0, Proposed-not-verified; broker product name in conflict across sources | MQTT 5.0 (Proposed) publish and subscribe with controllers, readers, and CONT-07 | Owns broker sessions and retained messages in broker scope; owns zero domain tables | Proposed-not-verified |

## 4. Messaging and store assignments (Proposed)

Writers state each assignment as a Proposed assignment with a rationale drawn from a named source driver. Writers flag each row Proposed-not-verified because tracked evidence assigns zero responsibility to any named technology today. The technology stack record states the same caution for MQTT, Redis, RabbitMQ, and TimescaleDB.

| Technology | Proposed assignment | Rationale in source words | Flag |
|---|---|---|---|
| MQTT 5.0 (CONT-13, through CONT-07) | Device telemetry ingest and the door command delivery leg | The SAD names MQTT 5.0 for IoT telemetry (ADR-004) and records a trade-off favouring MQTT for lightweight transport, QoS support, and IoT standard fit at a 10,000-device driver | Proposed-not-verified |
| RabbitMQ (CONT-12) | Internal domain event transport, published through the outbox pattern | SAD ADR-006 assigns RabbitMQ to event publishing, and the monolith decision needs an extraction path for later service splits (SAD Section 9 trade-offs) | Proposed-not-verified |
| Redis 7 (CONT-11) | Cache, sessions, feature flags, rate-limit counters, and credential access material | SAD ADR-005 assigns Redis to caching and session management, and the credential validation target under 200 ms drives a cache read in the access path | Proposed-not-verified |
| TimescaleDB (CONT-10) | Device telemetry series storage and time-series queries | SAD ADR-012 assigns TimescaleDB to telemetry hypertables under the 10,000-device driver, and the rental flow meters usage into the same store | Proposed-not-verified |
| PostgreSQL 16 (CONT-09) | Transactional system of record with row-level security per tenant | SAD ADR-002 assigns PostgreSQL row-level security for multi-tenancy, and the single-database trade-off records operational simplicity plus TimescaleDB extension support | Proposed-not-verified |

Writers record two naming conflicts without settling either conflict. The SAD names Eclipse Mosquitto or AWS IoT Core for the MQTT broker in one row and EMQX or HiveMQ in a platform plan row. The SAD names SQL Server storage for the background job host while the stack standardizes on PostgreSQL 16. Reviewers hold broker product selection and job store placement open for the deployment and decision records.

Writers record one lifecycle conflict for CONT-06 and CONT-08. The claimed .NET 8 baseline ended LTS support on 2026-11-10 per the technology stack record, with .NET 10 LTS support ending 2028-11-14. A sponsor decision record adopts a supported runtime before any manifest pins a target framework. Host toolchain presence proves zero project adoption.

## 5. Communication paths and trust boundaries

1. **User request path.** CONT-01, CONT-02, CONT-03, CONT-04, and CONT-05 call CONT-06 over HTTPS. CONT-06 authenticates the caller and resolves tenant scope before a module handler runs. The trust boundary sits at CONT-06 entry, per the SAD runtime sequence.
2. **Partner path.** Integrators and partner systems call the CONT-06 partner API surface with partner credentials in the unresolved contract form (UNKNOWN pending A12 ruling), registered under MOD-14. Domain modules receive translated platform requests at the MOD-14 edge and hold zero partner payload shapes.
3. **Device telemetry path.** Controllers and readers publish telemetry to CONT-13. CONT-07 validates each message and lands the record in CONT-10. Threshold breaches raise fault facts for CONT-06 and CONT-08.
4. **Door command path.** MOD-04 validates a presentation in CONT-06. CONT-06 issues the command through CONT-07 to CONT-13 and onward to the addressed controller. Acknowledgements and door evidence return on the reverse leg, and custody completion waits for observed evidence in the receiving aggregate.
5. **Internal event path.** CONT-06 publishes domain events to CONT-12 through the outbox. CONT-08 and peer handlers consume events for notification dispatch, metering handovers, and reconciliation. Event consumers deduplicate on event identity before side effects.
6. **Vendor boundary.** CONT-04 runs under vendor ownership per model. Kiosk screens label LockSys-owned areas apart from vendor-supplied areas. LockSys records zero vendor capability claim per model until a device profile record states door, occupancy, tamper, and battery reporting support.

## 6. Data ownership summary

CONT-09 owns transactional tables per module: tenant and identity records (MOD-01, MOD-13), facility and device records (MOD-02), assignment and credential records (MOD-03, MOD-04), custody records per vertical (MOD-05 to MOD-09), billing records (MOD-10), work orders (MOD-11), dispatch records (MOD-12), and endpoint registration records (MOD-14). Plan catalogue records (MOD-15) sit at platform scope as a versioned reference under the aggregate catalog exception. CONT-10 owns telemetry series apart from every custody root. CONT-11 owns rebuildable entries. CONT-12 and CONT-13 own transport state. Client containers CONT-01 to CONT-05 own zero system-of-record tables. The companion [component architecture](component-architecture.md) states the owning module and transaction boundary per table group.

Readers find tenant scope rules in [bounded contexts](../03-domain/bounded-contexts.md) BC-01 and BR-25, and data store design detail sits with the data architecture work in a later phase.

## 7. Scaling and failure notes

Writers mark each posture Proposed. The SAD quality summary records targets at Proposed and Untested status, and zero load evidence exists in the tracked set. Architects claim zero achieved capacity in this file.

| Container | Scaling posture (Proposed) | Failure behaviour and open points |
|---|---|---|
| CONT-01 Office web | Stateless presentation boxes scale horizontally behind a load balancer | A failed instance loses zero domain state; session recovery reads CONT-11; instance count stays Unknown pending the deployment record |
| CONT-02 Operator PWA | Server side carries zero local state; device copies hold queued confirmations (Proposed) | Disconnect holds queued confirmations on device with reconciliation on reconnect; door commands stay online pending a security rule (BR-16, Proposed fail-closed default) |
| CONT-03 Recipient web and PWA | Stateless presentation boxes scale horizontally | A failed instance delays credential display; the platform reissues credential values from CONT-06 records |
| CONT-04 Vendor kiosk | Vendor-scoped instances sit at each bank; fleet count Unknown per site | Connectivity loss holds validation online with a Proposed fail-closed door default; offline queued door commands stay Unknown per model |
| CONT-05 CLI | Stateless caller; each host runs zero shared state | A failed call returns a failure outcome with zero local write authority; retry rules sit with the API contract work |
| CONT-06 Platform API host | Stateless handler boxes scale horizontally (Proposed); tenant resolution and authentication run per request | A failed instance drops in-flight requests; committed transactions survive in CONT-09, and outbox events replay from CONT-12 |
| CONT-07 Device gateway | Stateless bridge instances per broker leg (Proposed); session stickiness per device stays Unknown | A failed instance stalls command dispatch and telemetry ingest until a peer instance connects; retained broker state in CONT-13 bounds resync |
| CONT-08 Background workers | Stateless worker boxes scale horizontally (Proposed); job store placement Unknown | A failed job retries from job state records; duplicate execution guards sit with the worker design record |
| CONT-09 PostgreSQL 16 | Stateful single logical store in this view; replica and partitioning topology sits with the deployment record | Backup and recovery targets from the SAD (daily backups, recovery under 4 hours) carry Proposed and Untested status; row-level security travels with each tenant row |
| CONT-10 TimescaleDB | Stateful telemetry store; hypertable partitioning follows the extension design (Proposed) | Ingest failure holds source messages at CONT-13 or CONT-07 retry; telemetry gaps mark device state Unknown until fresh reports arrive |
| CONT-11 Redis 7 | Stateful cache with rebuildable contents; replica topology stays Unknown in this view | Cache loss degrades reads to CONT-09 queries; session loss forces sign-in refresh through CONT-06 |
| CONT-12 RabbitMQ broker | Stateful transport with durable queues (Proposed); clustering topology sits with the deployment record | Broker failure pauses event delivery; senders reconcile on acknowledgement records with zero automatic command replay |
| CONT-13 MQTT broker | Stateful broker with per-device sessions (Proposed); clustering stays Unknown | Broker failure marks devices offline through connectivity events; controllers reconnect and republish retained state |

## 8. Open decisions carried

| Item | Status | Impact on this view |
|---|---|---|
| Runtime version for CONT-06 and CONT-08 (.NET 8 claim against the 2026-11-10 support end) | Proposed pending an ADR; .NET 10 LTS ends 2028-11-14 | Writers pin zero target framework in this file |
| Deployment mode (cloud Kubernetes against self-hosted options) | Contradictory per SAD Section 7 | Writers assign zero hosting topology per container in this file |
| MQTT broker product and job store placement | Proposed with source name conflicts open | CONT-07, CONT-08, and CONT-13 carry product Unknown |
| Vendor kiosk capability per model (door, occupancy, tamper, battery reporting) | Unknown per model | CONT-04 holds zero capability claim; completion rules wait for device profile records |
| Offline credential and door behaviour | Unknown with a Proposed fail-closed default (BR-16) | CONT-02 and CONT-04 hold door commands online in this view |
| TimescaleDB placement inside or beside PostgreSQL 16 | Proposed as a distinct container row | The deployment record settles physical placement |

## 9. Traceability and status note

Writers trace container rows to the SAD container view in Section 5 and trade-offs in Section 9, surface rows SURF-WEB, SURF-OPS, SURF-REC, SURF-KIOSK, SURF-CLI, and SURF-API to the design surface map, channel options to [product surface and channel scope](../01-product/product-surface-and-channel-scope.md), module ownership MOD-01 to MOD-15 to [module boundaries and dependencies](../03-domain/module-boundaries-and-dependencies.md), tenant scope to BC-01 and BR-25 in [bounded contexts](../03-domain/bounded-contexts.md), and stack claims plus the .NET lifecycle dates to the [technology stack record](../_discovery/technology-stack.md). Writers trace full source paths to the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers mark each container and each technology assignment Proposed. Test evidence for this file: zero. Product implementation evidence in the tracked repository: zero.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A5-enterprise-system-architect with A7-dotnet-backend-architect | Initial Phase 06 container view ARCH-CONT, C4 Level 2, CONT-01 to CONT-13 | Pending A7, A6, and A0 review |
