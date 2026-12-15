---
id: ARCH-MODRULES
title: LockSys Module and Dependency Rules
status: draft
owner: A6-domain-module-architect
reviewers:
  - A9-data-multitenancy-architect
  - A5-enterprise-system-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Module and Dependency Rules (ARCH-MODRULES)

Owner: A6-domain-module-architect. Reviewers: A9-data-multitenancy-architect, A5-enterprise-system-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

Writers use this document at build time to accept or reject module code. Each rule states a fact a reviewer counts, scans, or tests. A failed count, scan, or test records a defect under Section 9. Writers mark every rule Proposed. The tracked repository holds zero product implementation evidence. Documentation proves documentation only.

Readers open [module boundaries and dependencies](../03-domain/module-boundaries-and-dependencies.md) for Rulings A to E and the reconciled dependency matrix, [bounded contexts](../03-domain/bounded-contexts.md) for BC-01 to BC-15, [aggregates, entities, and value objects](../03-domain/aggregates-entities-value-objects.md) for AGG-01 to AGG-13, [domain events and commands](../03-domain/domain-events-and-commands.md) for CMD-01 to CMD-09 and EVT-01 to EVT-12, the [dependency map](../_discovery/dependency-map.md) for source-cited edges and open conflicts, the [module inventory](../_discovery/module-inventory.md) for MOD-01 to MOD-15 identities, and the [ADR index](../05-projects/locksys/03-architecture/adr-index.md) for ADR-003. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 06 writers produce sibling architecture documents in the same run. Writers name ADR-025 in words in Section 8 and link zero sibling Phase 06 file from this document until the Phase 06 gate confirms each sibling path. Link checks on sibling files stay transient during the parallel run.

## 1. Baseline and reading rules

ADR-003 proposes CQRS with vertical slices: feature-based organization, separate read and write operations, testable self-contained slices. The ADR index records the source position as Accepted and the adopted evidence status as Proposed. The index records the rejected options as traditional N-tier organization and event sourcing for v1. Section 3 (RUL-17) turns the slice organization into a build-time rule. Transport, store, and assembly choices that implement these rules carry Unknown status until builders record a choice with evidence.

Writers apply four reading rules to every rule and table in this document.

1. Writers write each edge in depends-on form: "consumer depends on provider". A provider-to-consumer arrow in a source drawing maps to the reverse depends-on edge before a writer records a rule.
2. Writers count a code reference as a project reference, a namespace import, a shared type, or a direct table reach. Writers count an event subscription as a contract use. An event subscription creates zero code reference.
3. Writers state each rule with the actor first: the owning module, the handler, the reviewer, or the build gate. Writers state each verification as a scan, an inspection count, or a named test class outcome.
4. Writers keep evidence statuses apart. Proposed states a design rule. Unknown states a missing contract, mechanism, or value. Contradictory states a live source conflict with a ruling reference. No rule in this document upgrades a status in another document.

## 2. Layer model and allowed direction

Writers divide the modular monolith into four tiers. A surface flow travels from surface to kernel to custody to the device leg. Facts and events travel back from the device leg and from event publishers to consumers.

| Tier | Members | Depends-on target | State held |
|---|---|---|---|
| Surface | Feature handlers and endpoints for office web, mobile and PWA, operator kiosk, and CLI, organized as vertical slices per ADR-003. Surface holds zero MOD identity of its own. | Module CMD and QRY contracts from the kernel, custody, and support tiers | Zero domain tables. Zero controller calls. Zero provider calls |
| Kernel | MOD-01 Tenants, MOD-13 Identity and Users, MOD-02 Facilities registry and readiness facts, MOD-03 Assignment Engine, MOD-04 Access Credentials, MOD-15 Pricing Plans | MOD-01, plus the cross-cutting identity and tenant-resolution entry in RUL-02 | Tenancy, identity, facility, assignment, credential, and plan and price facts. Zero custody, billing, or dispatch state |
| Custody and support | MOD-05 Parcels, MOD-06 IT Assets, MOD-07 Evidence, MOD-08 Keys, MOD-09 Rentals, MOD-10 Billing, MOD-11 Maintenance, MOD-12 Notifications, MOD-14 Integrations | Kernel contracts, the module's own aggregates, and inbound EVT facts | Custody, billing, work order, dispatch, and registration facts per the ownership table in Section 7 |
| Device leg | MOD-02 device adapters for registration, door command issue, and telemetry ingestion; the MOD-04 validation edge to readers and controllers; external controllers and gateways | Adapter contracts from MOD-02 and MOD-04 | Device, binding, command correlation, and observation records. Zero custody lifecycle state |

MOD-02 and MOD-04 each present two faces. The kernel face exposes registry, readiness, and credential contracts upward. The device-leg face accepts commands downward and returns observations upward. Writers keep the two faces in separate adapter namespaces or assemblies. A custody module calls a kernel contract. A custody module holds zero call to a controller, a reader, or a broker topic.

Support modules consume domain events and return side effects as events or as commands to the owning module. A support module writes zero domain tables. Section 3 (RUL-05) names the three event-mediated feedback pairs. The pairs carry contract flows in each direction on separate facts. The pairs hold zero mutual code references.

## 3. Normative dependency rules RUL-01 to RUL-18

Writers verify each rule by inspection or test at build. The build gate records the scan counts named in each row. A count above zero records a defect. Section 9 states the defect handling.

| ID | Normative rule | Verification at build |
|---|---|---|
| RUL-01 | Surface isolation. A surface handler depends on module CMD and QRY contracts. A surface handler holds zero direct table access, zero controller or broker call, and zero provider call. Count of surface-to-table, surface-to-device, and surface-to-provider reaches: 0. | Namespace and call scan over surface assemblies. Handler inspection at slice review |
| RUL-02 | Kernel foundation and entry order. MOD-01 depends on zero modules. MOD-13 and MOD-15 depend on MOD-01. Each request handler runs MOD-13 authentication and MOD-01 tenant resolution before the handler body. A failed check stops the handler with zero domain writes. | Reference scan: MOD-01 in-degree from modules = 0. Pipeline test: unauthenticated and cross-tenant requests produce zero handler writes |
| RUL-03 | Allowed depends-on direction. A custody or support module holds code references to kernel contracts, to contracts named in the Section 4 matrix, and to its own module. A kernel module holds zero code reference to a custody or support module. A surface handler holds references per RUL-01. | Reference-graph extraction per build. Diff against the Section 4 matrix. Count of unlisted references: 0 |
| RUL-04 | Device leg isolation. MOD-02 and MOD-04 adapter code forms the sole path for door command issue and hardware observation intake. A custody completion joins door-closed and occupancy observations per BR-19. A command issue record completes zero custody, rental, or billing step. Count of direct controller calls from MOD-05 to MOD-15 business handlers: 0. | Call scan for controller, reader, and broker adapter types outside MOD-02 and MOD-04 adapters. CMD-01, CMD-03, and CMD-04 integration tests |
| RUL-05 | Acyclic code references. The code-reference graph across MOD-01 to MOD-15 contains zero cycles. Event-mediated feedback exists for three named pairs and for zero other pairs: MOD-06 raises preventive request facts and MOD-11 returns completion facts (Ruling E); MOD-09 publishes usage facts and MOD-10 returns charge and payment facts (Ruling C); MOD-05 to MOD-09 publish domain events and MOD-12 returns delivery facts. Each direction travels on a separate named contract. Mutual code references per pair: 0. | Cycle detection on the extracted reference graph. Contract registry diff: each feedback direction has one named CMD, QRY, or EVT entry |
| RUL-06 | One writer per store. Each aggregate table has exactly one owning module. Tables with two or more writers: 0. Custody contexts MOD-05 to MOD-09 share zero tables. A consumer reads provider state through a QRY contract or an EVT fact. | Schema ownership scan against the Section 7 table. Table count per owner matches the registry |
| RUL-07 | Zero universal item entity. No table, entity, or shared lifecycle spans MOD-05, MOD-06, MOD-07, MOD-08, and MOD-09. AGG-05 ParcelCustody, AGG-06 RentalAgreement, AGG-07 KeyCustody, AGG-08 ITAssetCustody, and AGG-09 EvidenceItem each hold a separate root, state set, child records, and end events. Shared envelope fields stay limited to tenant scope key, identity references, holder reference, compartment reference, and correlation identity. Shared lifecycle fields across the five roots: 0. | Schema and model scan for a generic item or order entity over custody roots. Field-list diff across AGG-05 to AGG-09 |
| RUL-08 | Contracts across contexts. Cross-context interaction uses named CMD, QRY, and EVT contracts. CMD-01 to CMD-09 and EVT-01 to EVT-12 in the events document form the initial registry. A root holds zero navigable object reference into a foreign aggregate. A foreign aggregate enters a root as tenant scope key plus referenced identity. Partner payload types appear in MOD-14 code and in zero domain module code. | Contract registry diff against cross-module call sites. Type scan for partner payload types outside MOD-14 |
| RUL-09 | Tenant scope on every aggregate table. Each aggregate table in AGG-02 to AGG-10 and AGG-12 to AGG-13 carries the tenant scope key on the root record. AGG-11 carries platform scope in pre-binding staging and tenant scope from binding forward. Each CMD, QRY, and EVT payload carries tenant scope. A cross-tenant read or write fails and raises a security log entry. Three exceptions hold: tenant slug uniqueness at MOD-01 runs at platform scope; AGG-11 pre-binding staging runs at platform scope with zero assignment enablement; MOD-15 catalogue access runs through a platform-scoped versioned plan reference stored on AGG-06 and AGG-12. Aggregate tables missing a scope key outside the exception list: 0. A new exception needs an A9-recorded decision naming the table and the review date. | Schema scan for scope columns. Cross-tenant integration tests per aggregate. Exception list diff: three entries |
| RUL-10 | MOD-14 anti-corruption layer (Ruling B). MOD-14 owns endpoint registrations, event filters, signing secrets, API key records, partner connector configuration, and connector health facts. MOD-14 translates external payloads into platform events or commands and translates platform events into external payloads at the connector edge. MOD-14 holds zero parcel, asset, evidence, key, rental, billing, or pricing state and decides zero lifecycle transitions. Domain modules hold zero partner payload types. | Schema scan: MOD-14 tables contain zero domain state. Namespace scan per RUL-08. Translation tests per connector with Unknown contract status held per RUL-18 |
| RUL-11 | Pricing and billing split (Ruling C). MOD-15 owns plan definitions, feature mapping, pricing models, discounts, templates, and price facts. MOD-10 owns metering application, invoices, charges, credits, refunds, payment retries, and receipts. The edge runs MOD-10 depends on MOD-15 for price facts. MOD-15 depends on MOD-10 for zero facts. MOD-09 owns subscription lifecycle per tenant account and consumes plan facts from MOD-15 and charge facts from MOD-10. | Reference scan: MOD-15 to MOD-10 references = 0. Schema scan: plan definition tables sit in MOD-15, charge tables sit in MOD-10 |
| RUL-12 | Webhook split (Ruling D, C-40). MOD-14 owns endpoint registration, event filters, signing secrets, and per-endpoint retry policy. MOD-12 owns dispatch: payload rendering from a domain event, signing at send time with MOD-14 secrets, delivery runs, and delivery history. A domain module publishes an event once. MOD-12 routes the event to each registered endpoint. A registration change takes effect on the next dispatch run. MOD-12 writes to endpoint registration tables: 0. MOD-14 writes to delivery run tables: 0. | Schema and write-path scan per owner. Dispatch test with a registration change between runs |
| RUL-13 | Maintenance split (Ruling E, C-44). MOD-11 owns each work order: fault-driven and preventive orders, scheduling, assignment, parts, and completion. MOD-06 owns asset maintenance attributes: service interval flags, usage counters feeding preventive triggers, and asset lock state during service. MOD-06 raises a preventive request fact. MOD-11 converts the fact into a scheduled work order and reports completion. MOD-06 clears the asset lock and updates the interval flag on completion. MOD-11 writes to asset registry or custody tables: 0. MOD-06 writes to work order tables: 0. | Schema and write-path scan per owner. PROC-10 flow test from request fact to completion event |
| RUL-14 | Provisional MOD-03 to MOD-04 edge (Ruling A). MOD-03 depends on MOD-04 for holder eligibility and credential-state facts at assignment time. MOD-03 writes zero credential state. A credential denial blocks assignment completion. The edge carries Proposed status and holds single-source support in the source record. A reviewer changes or removes the edge through an updated ruling in the boundaries document and a matching update to this rule. | Reference scan: MOD-03 to MOD-04 references limited to the eligibility read contract. Assignment test with a denied credential |
| RUL-15 | Transaction boundary per aggregate. Consistency runs strong inside one aggregate root and eventual across roots. A handler opens a local transaction against one owning aggregate. A cross-aggregate step travels as an EVT fact plus a compensating CMD where a reversal rule exists. A local transaction spanning two roots: 0. A physical or financial step completes on hardware or provider confirmation. A command issue record completes zero such step. | Transaction-scope inspection per handler. PROC-04 to PROC-13 flow tests with delayed confirmation events |
| RUL-16 | Sync and async discipline. Writers place each interaction in Section 6. A sync handler waits on zero notification send, zero telemetry append, and zero provider settlement. An async consumer deduplicates on event identity, command identity, or provider reference before each side effect. Duplicate side effects per identity in test replay: 0. | Handler call scan per tier. Replay tests per EVT consumer |
| RUL-17 | CQRS vertical slices (ADR-003 baseline). A slice serves one feature inside one owning module. A write slice mutates one aggregate through the aggregate root command handler. A read slice writes zero state and reads through the owning module QRY contract or a projection the owner maintains. A slice spanning two module writers: 0. A composing flow across modules calls contracts per RUL-08 and places each write in the owning module slice. | Slice inventory inspection per module. Write-path scan over read handlers: write count = 0 |
| RUL-18 | External contract boundary. Payment, email, SMS, push, ITSM, MDM, and hardware provider contracts carry Unknown status. Adapter code for each named provider sits in MOD-10, MOD-12, MOD-14, MOD-02, or MOD-04 per Section 7. Domain modules hold zero provider types. A writer upgrades a provider from Unknown on contract, configuration, or test evidence recorded in the owning module record. | Provider type scan. Contract registry status diff per release |

## 4. Reconciled dependency matrix

Writers verify code references against the matrix in this section. The boundaries document owns the reconciliation record for each edge, including both source positions per conflicted edge. Writers record each row in depends-on form.

| Consumer | Depends on (code-reference providers) |
|---|---|
| MOD-01 Tenants | No module. Foundation module |
| MOD-02 Facilities | MOD-01 |
| MOD-03 Assignment Engine | MOD-02; MOD-04 (RUL-14, provisional) |
| MOD-04 Access Credentials | MOD-01 |
| MOD-05 Parcels | MOD-02, MOD-03 |
| MOD-06 IT Assets | MOD-02, MOD-04 |
| MOD-07 Evidence | MOD-02, MOD-04 |
| MOD-08 Keys | MOD-02, MOD-04 |
| MOD-09 Rentals | MOD-02, MOD-10 |
| MOD-10 Billing | MOD-01; MOD-15 price facts (RUL-11) |
| MOD-11 Maintenance | MOD-02; MOD-06 asset facts (RUL-13) |
| MOD-12 Notifications | MOD-01; domain events from MOD-05, MOD-06, MOD-07, MOD-08, and MOD-09 |
| MOD-13 Identity and Users | MOD-01 |
| MOD-14 Integrations | MOD-01; domain events from MOD-05 to MOD-09 through the MOD-12 dispatch path (RUL-10, RUL-12) |
| MOD-15 Pricing Plans | MOD-01. MOD-15 holds zero dependency on MOD-10 (RUL-11) |

Writers record three event-feedback flows beside the matrix. MOD-11 returns completion facts to MOD-06. MOD-10 returns charge and payment facts to MOD-09. MOD-12 returns delivery facts to the publishing domain. Each flow travels on a named contract per RUL-05 and RUL-08. Card-level reads in the boundaries document, such as holder linkage facts for MOD-04, travel through QRY contracts under RUL-08 and add zero table access.

## 5. Rulings A to E as normative rules

Writers restate each coordinator ruling from the boundaries document as a build rule. A6 proposes each ruling. Reviewers A9, A5, and A0 hold review. Approval record: none. A named decision record with a date converts a ruling from Proposed to Approved class and triggers a matching update to the cited RUL row.

| Ruling | Normative effect | Rules | Open record |
|---|---|---|---|
| A: MOD-03 to MOD-04 edge | MOD-03 reads holder eligibility and credential-state facts from MOD-04 at assignment time. MOD-03 writes zero credential state. A denial blocks assignment completion | RUL-03, RUL-14 | Single-source support. Status Proposed |
| B: MOD-14 edges and role | MOD-14 scopes registrations and API keys under MOD-01 tenant facts, consumes domain events through the MOD-12 dispatch path, owns zero domain state, and translates payloads at each connector edge | RUL-08, RUL-10 | Connector scope splits C-39 and C-43 in words. Provider contracts Unknown |
| C: Pricing and billing direction | MOD-15 owns definitions and prices. MOD-10 owns charges and metering application. MOD-10 depends on MOD-15. MOD-09 owns subscription lifecycle | RUL-05, RUL-11 | Plan definition ownership C-62 and usage pricing ownership C-63 in words |
| D: Webhook ownership | MOD-14 owns registration, filters, signing secrets, and per-endpoint retry policy. MOD-12 owns rendering, signing at send, dispatch runs, and delivery history | RUL-12 | Webhook ownership C-40 in words |
| E: Preventive maintenance ownership | MOD-11 owns each work order. MOD-06 owns asset maintenance attributes and raises preventive request facts. MOD-11 completion facts clear the asset lock in MOD-06 | RUL-05, RUL-13 | Preventive maintenance ownership C-44 in words |

## 6. Transaction boundaries and sync or async guidance

### 6.1 Transaction boundary per aggregate

Writers keep strong consistency inside one aggregate root. Writers join roots through events and compensating commands. The aggregates document owns invariant detail and child records per root. Writers claim zero coordinator mechanism in this document.

| Aggregate | Owning module | Strong inside | Eventual across roots |
|---|---|---|---|
| AGG-01 Tenant | MOD-01, with MOD-13 identity rules | Tenant, members, role grants | Billing account opening, plan activation, assignment blocking |
| AGG-02 Facility | MOD-02 | Hierarchy, registration attributes, readiness state | Device acceptance signals, assignment creation |
| AGG-03 CompartmentAssignment | MOD-03 | One-active-assignment rules, reservations, overrides | Deposit, custody, rental, and metering effects |
| AGG-04 Credential | MOD-04, with MOD-13 authentication rules | Credential state, failure counters, lockout | Door actuation and custody completion after hardware confirmation |
| AGG-05 ParcelCustody | MOD-05 | Parcel state and vertical record set | Assignment release, credential discharge, notification dispatch |
| AGG-06 RentalAgreement | MOD-09, with MOD-15 and MOD-10 references | Agreement term and rental state | Metering settlement, charging, compartment release, credential discharge |
| AGG-07 KeyCustody | MOD-08 | Per-key custody record | Occupancy, credential, and reminder effects |
| AGG-08 ITAssetCustody | MOD-06 | Per-asset custody record | Compartment, credential, charging, and reminder effects |
| AGG-09 EvidenceItem | MOD-07 | Item record, append-only chain, legal hold, export log | Compartment, credential, and assignment effects. Court or audit export travels as a logged export record |
| AGG-10 MaintenanceWorkOrder | MOD-11 | Order state, assignments, parts reservations, repair records | Facility readiness change in AGG-02 and assignment eligibility in AGG-03 |
| AGG-11 Device | MOD-02 registration; MOD-11 support | Device identity, binding, command correlation, observation records | Custody, rental, and assignment completion in receiving aggregates |
| AGG-12 BillingAccount | MOD-10, with MOD-15 reference | Account, metering, invoice, and payment reference records | Provider calls, metering handovers, feature restriction effects |
| AGG-13 NotificationDispatch | MOD-12 | Dispatch state and attempt records | Source workflow effects in the requesting aggregate |

### 6.2 Sync or async per interaction

| Interaction | Mode | Rule for builders |
|---|---|---|
| Authentication, tenant resolution, and role checks | Sync | The handler waits for a decision before domain code runs (RUL-02) |
| Validation reads: credential and holder eligibility, assignment eligibility, compartment readiness, plan and price lookup | Sync | The caller needs an accept or reject decision before a write or an actuation. MOD-03 reads MOD-04 facts under RUL-14 |
| Command issue: assign, reserve, credential issue or revoke, door command CMD-01 and CMD-09, work order raise, registration create | Sync accept or reject | The response records acceptance and correlation identity. Completion waits for a confirmation event |
| Query reads through owner QRY contracts | Sync | Read slices write zero state (RUL-17) |
| Custody completion joins | Async events | Door and occupancy observations travel as EVT-02 and EVT-03. The receiving aggregate completes the step per BR-19 |
| Notifications and webhook dispatch | Async | Domain events trigger MOD-12 dispatch. MOD-14 holds registration facts (RUL-12) |
| Telemetry ingestion | Async append | High-volume observations append to the observation store outside AGG-11 child records. Threshold breaches raise work order and alert events |
| Billing settlement legs | Async | MOD-09 publishes usage events. MOD-10 applies metering and settles on provider confirmation. Duplicate callbacks deduplicate on the provider reference |
| Maintenance and assignment signals | Async events | EVT-09 and EVT-10 carry maintenance entry and exit. MOD-02 applies readiness. MOD-03 reads eligibility at assignment time |
| Partner inbound records | Async translation | MOD-14 translates a partner record into a platform event or command. The owning context confirms each operational fact |
| Audit feed | Async append | Audit rows append to the per-tenant audit store. Custody chains stay inside AGG-05 to AGG-09 |

## 7. Module ownership

Writers assign one accountable role per module. The accountable role owns boundary decisions for the module and answers rule violations in module code. Assignment values carry Proposed status. A5 and A0 confirm role assignments at review.

| Module | Owned state (summary) | Accountable role (Proposed) |
|---|---|---|
| MOD-01 Tenants | Tenant records, slug, scope and suspension state, branding, feature flags, export and deletion record | A9-data-multitenancy-architect |
| MOD-02 Facilities | Site, zone, bank, and compartment hierarchy; device and controller registration; occupancy and telemetry records; readiness state | A10-iot-hardware-architect |
| MOD-03 Assignment Engine | Assignment and reservation records, override record with reason | A6-domain-module-architect |
| MOD-04 Access Credentials | Physical credentials per holder and compartment scope, lockout and revocation state, guest pass scope | A6-domain-module-architect |
| MOD-05 Parcels | Parcel records, deposit and pickup lifecycle, damage claim record | A6-domain-module-architect |
| MOD-06 IT Assets | Asset registry, checkout and check-in custody, charging state, maintenance attributes | A6-domain-module-architect |
| MOD-07 Evidence | Held item records, custody chain records, retention and legal hold state | A6-domain-module-architect |
| MOD-08 Keys | Key registry, checkout and return state, location history | A6-domain-module-architect |
| MOD-09 Rentals | Rental terms, subscription lifecycle, usage counters as consumed facts | A6-domain-module-architect |
| MOD-10 Billing | Invoices, charges, credits, refunds, receipts, metering application, retry state | A17-commercial-billing-analyst |
| MOD-11 Maintenance | Work orders, priority, assignment, schedule, parts, and completion state | A6-domain-module-architect |
| MOD-12 Notifications | Templates, channel settings, dispatch runs, delivery and retry state | A11-messaging-integration-architect |
| MOD-13 Identity and Users | User records, sign-in authentication, roles and permissions, federation settings, audit export facts | A12-security-architect |
| MOD-14 Integrations | Endpoint registrations, signing secrets, API keys, connector configuration and health facts | A11-messaging-integration-architect |
| MOD-15 Pricing Plans | Plan definitions, feature mapping, pricing models, discounts, templates, price facts | A17-commercial-billing-analyst |

## 8. Extraction signals toward service boundaries

The modular monolith holds as the baseline structure. ADR-025, the microservice extraction decision named in the Phase 06 architecture set, owns thresholds, evaluation method, and the extraction decision record. This section lists trigger signals for an ADR-025 evaluation. This section sets zero numeric thresholds.

Writers raise an ADR-025 evaluation request on an observed signal from the list below. The request names the module, the signal, the measurement window, and the build evidence. ADR-025 weighs the signals against the owned thresholds and records a keep-or-extract outcome per module.

1. Cross-module change coupling: feature work forces coordinated changes in two or more modules across successive releases.
2. Independent scale pressure: load, telemetry volume, or job backlog concentrates in one module and skews monolith capacity planning.
3. Release coupling pain: a module change forces full-system regression cycles or blocks release trains for sibling modules.
4. Failure blast radius: a module fault degrades custody, device, or billing flows beyond the module boundary in incident records.
5. Ownership contention: two accountable roles dispute boundary decisions or write paths in the same module.
6. Data growth pressure: store growth, query latency, or retention duties in one module pressure the shared store design.
7. Latency sensitivity: a sync validation or command path misses latency goals from sibling module load in measurements.
8. Provider churn: a connector or provider adapter changes at a pace that destabilizes the host module release path.

An extraction outcome preserves RUL-01 to RUL-18 across the new service boundary. A network hop replaces an in-process contract. Tenant scope, contract identity, dedup identity, and aggregate ownership travel unchanged. ADR-025 records the boundary, the data split, and the event contracts per extracted module.

## 9. Enforcement at build

Writers enforce the rules with architecture tests and inspection. The build gate runs the scans and records counts per rule. A violation counts as a defect. The accountable role in Section 7 owns the fix or the exception request.

| Gate check | Rules | Pass condition |
|---|---|---|
| Reference-graph extraction with cycle detection | RUL-02, RUL-03, RUL-05, RUL-11, RUL-14 | Cycle count = 0. Unlisted references = 0 |
| Schema ownership and tenant scope scan | RUL-06, RUL-07, RUL-09, RUL-10, RUL-11, RUL-12, RUL-13 | Multi-writer tables = 0. Missing scope keys outside exceptions = 0. Unowned tables = 0 |
| Namespace, type, and call scan | RUL-01, RUL-04, RUL-08, RUL-18 | Surface reaches = 0. Direct device calls outside MOD-02 and MOD-04 adapters = 0. Partner and provider types outside adapter modules = 0 |
| Contract registry diff | RUL-05, RUL-08, RUL-16 | Each cross-module call site maps to one named CMD, QRY, or EVT entry |
| Handler and slice inspection | RUL-15, RUL-16, RUL-17 | Multi-root transactions = 0. Sync waits on async side effects = 0. Read-slice writes = 0 |
| Integration and replay tests | RUL-02, RUL-09, RUL-12, RUL-13, RUL-14, RUL-15, RUL-16 | Cross-tenant access attempts fail. Duplicate events and callbacks produce zero duplicate side effects |

Writers record an exception through a superseding decision record. The record names the rule ID, the module scope, the accountable role, reviewer roles A9, A5, and A0, and a review date. An exception without a record counts as a defect. A defect blocks merge for the affected module and blocks release for any rule with an open defect in a custody, device, billing, or tenancy path.

## 10. Open points

1. Assembly layout, event transport, and store separation mechanisms carry Unknown status. A7 and A9 record the mechanism choices with build evidence in later architecture records. Writers claim zero enforcement evidence from this document.
2. Provider contracts for payment, messaging channels, ITSM, MDM, and hardware models carry Unknown status (RUL-18). Writers upgrade zero provider edge on a name in a diagram.
3. CAP-17 custody handover and CAP-18 audit export primary ownership await A5 confirmation in the boundaries document. Writers hold the trace Proposed.
4. ADR-025 thresholds and evaluation method sit outside this document. Writers raise extraction requests on Section 8 signals and await the ADR-025 record.
5. Hardware capability facts per model carry Unknown status. Writers hold door, occupancy, tamper, and battery reporting claims per model profile.

## Traceability and status note

Writers trace Rulings A to E and the Section 4 matrix to [module boundaries and dependencies](../03-domain/module-boundaries-and-dependencies.md), tier upstream and downstream readings to [bounded contexts](../03-domain/bounded-contexts.md), aggregate boundaries and tenant scope exceptions to [aggregates, entities, and value objects](../03-domain/aggregates-entities-value-objects.md), CMD-01 to CMD-09 and EVT-01 to EVT-12 to [domain events and commands](../03-domain/domain-events-and-commands.md), conflict history and open edges (C-39, C-40, C-43, C-44, C-62, and C-63 in words) to the [dependency map](../_discovery/dependency-map.md) and the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md), module identities MOD-01 to MOD-15 to the [module inventory](../_discovery/module-inventory.md), and the CQRS baseline to ADR-003 in the [ADR index](../05-projects/locksys/03-architecture/adr-index.md). Writers trace full source paths to the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers mark every rule Proposed. Approval record: none. Approver: Unknown. Test evidence for this document: none. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A6-domain-module-architect | Initial Phase 06 module and dependency rules ARCH-MODRULES with RUL-01 to RUL-18 | Pending A9, A5, and A0 review |
