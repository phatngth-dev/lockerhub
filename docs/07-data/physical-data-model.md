---
id: DATA-PHYSICAL
title: LockSys Physical Data Model
status: draft
owner: A9-data-multitenancy-architect
reviewers:
  - A13-privacy-compliance-specialist
  - A7-dotnet-backend-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "6ad365d56057191dd83abdaff8f8406a275ecb5e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 12207:2017
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Physical Data Model (DATA-PHYSICAL)

Owner: A9-data-multitenancy-architect. Privacy input: A13-privacy-compliance-specialist. Reviewers: A13-privacy-compliance-specialist, A7-dotnet-backend-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero DDL, zero migration, zero index, and zero policy as existing product artifacts. The tracked repository holds zero product implementation evidence at the baseline commit named in the front matter.

Checker note for parallel writers: Phase 08 writers produce sibling documents in `docs/07-data/` in the same run. Writers link sibling Phase 08 files under the file names from the Phase 08 output list. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers state source behaviour in LockSys terms in this document and cite zero archive paths in the body.

## 1. Purpose and scope

Writers propose a PostgreSQL physical design for the LockSys transactional store. Readers use this document to review schema layout, keys, indexes, constraints, JSONB boundaries, and the two deferrals with owners in sibling Phase 08 documents.

Writers take aggregate boundaries and tenant scope keys from the [aggregates catalog](../03-domain/aggregates-entities-value-objects.md) (DOM-AGG), AGG-01 to AGG-13. Writers take enforcement layers from the [business invariants catalog](../03-domain/business-invariants.md) (DOM-INV), INV-01 to INV-35. Writers take planned field names and the 77 entity class baseline from the [baseline data model](../05-projects/locksys/03-architecture/data-model.md): 41 hub lineage classes dated 2025-06-15 and 36 rental lineage classes dated 2024-06-29. Writers take latency and capacity targets from the [nonfunctional requirements catalog](../04-requirements/nonfunctional-requirements.md) (NFR-CAT), NFR-101 to NFR-118. Writers take the tenancy decision from [ADR-021](../05-architecture/architecture-decisions/ADR-021-multitenancy-rls.md).

Scope in: one PostgreSQL database for transactional tables, key and index choices per hot query, constraint mechanisms for the seven database-primary invariants, JSONB boundaries, and pointer sections for telemetry storage and connection pooling. Scope out: tenant context propagation detail, retention periods, classification rules, migration sequencing, and export formats. Sibling Phase 08 documents own those subjects: [multi-tenancy and RLS](multi-tenancy-and-rls.md), [retention deletion and legal hold](retention-deletion-and-legal-hold.md), [data classification and flow](data-classification-and-flow.md), [telemetry and event storage](telemetry-and-event-storage.md), and [data migration and export](data-migration-and-export.md). The [data dictionary](data-dictionary.md) (DATA-DICT) owns column detail per table.

Writers mark each design statement Proposed. A statement gains Verified status from a reproducible observation against a named schema artifact. A statement gains Tested status from a named benchmark or test record under NFR-CAT Section 3 rules. This document holds zero such records.

## 2. Schema layout decision

Writers propose one database with one application schema and a `tenant_id` column on each tenant-scoped table. Table names use lower snake case plural nouns. Module ownership lives in code structure and in the dictionary ownership column. Schema boundaries carry zero tenant-isolation duty in this proposal.

### 2.1 Rationale

ADR-021 proposes PostgreSQL row-level security plus application-level tenant checks in one database, with a source target of 500 tenants or more and a source claim of overhead under 5 ms per query. NFR-117 carries the 500 tenant figure as a Proposed target with workload values Unknown. NFR-108 carries the per-query delta as a Proposed target under a paired benchmark design. ADR-021 rejects a separate database per tenant for operational complexity at scale. One schema plus `tenant_id` follows the one-database shape in ADR-021 and keeps cross-aggregate references inside one migration stream.

Cross-aggregate references drive the choice. An assignment references a compartment (AGG-03 into AGG-02), a credential references a compartment scope (AGG-04 into AGG-02), and each custody aggregate references an assignment (AGG-05 to AGG-09 into AGG-03). A schema per module forces cross-schema foreign keys and ordered migrations across 15 schemas for v1. The modular monolith adoption in ADR-019 leaves schema-per-module as an open follow-up for A9. Writers record the single-schema proposal here and route reconsideration through ADR-025 extraction triggers: a module extraction to a separate deployable service reopens schema placement for the extracted tables.

### 2.2 Tenant scope in table shape

Each tenant-scoped table carries `tenant_id` as `uuid`, `NOT NULL`, with a foreign key to `tenant(id)`. Each parent table carries a unique key on `(tenant_id, id)`. Child tables reference parents through composite foreign keys on `(tenant_id, parent_id)`. The composite pattern enforces same-tenant parents at the store for INV-01, INV-02, and INV-03. Section 5 states the pattern per invariant.

Three platform-scope exceptions carry zero tenant row filtering at store level:

| Table group | Scope rule | Source |
|---|---|---|
| `tenant` | The row identity forms the tenant scope. Platform administration reads the table under the platform role in the multi-tenancy sibling document. | DOM-AGG AGG-01 |
| `plan` | Platform catalogue rows carry a code and a version. Tenant tables store a plan reference with version. | DOM-AGG Section 5 platform exception |
| `device` pre-binding rows and `controller_binding` staging rows | Platform scope holds until binding and acceptance assign a tenant. Assignment enablement starts at acceptance. | DOM-AGG AGG-11; INV-28 |

Writers mark the exception list Proposed. A9 and A13 review the list at gate review. The multi-tenancy sibling document owns policy text per exception row.

### 2.3 Key and type conventions

Writers propose `uuid` primary keys on domain tables, generated by the application writer before insert. Writers propose `bigint generated always as identity` primary keys on append-only high-volume tables: audit events, custody events, hardware observations, and domain events. Foreign key types match referenced key types with zero casts.

Writers propose `timestamptz` on each created, updated, occurred, and received timestamp. Application writers set `created_at` and `updated_at` from the database transaction timestamp. Device time and received time stay as separate columns on observation tables per DOM-AGG AGG-11. Device clock skew bounds read Unknown per model.

Writers propose `text` status columns with `CHECK` constraints listing state values from the domain state model documents. This document lists no state value set. The state model owner supplies value lists per table at schema build time.

Writers propose foreign keys with `ON DELETE RESTRICT` on tenant, facility hierarchy, assignment, and device parents. Disposal jobs owned by the retention sibling document delete child rows under schedule and hold gates in INV-31 and INV-32. Cascade deletes carry zero role in this proposal.

Extension use carries an approval gate. Writers propose zero extension in the core transactional design. Application-side `uuid` generation avoids a generation extension dependency. TimescaleDB enters the design through Section 8 under a separate approval. Exclusion constraints for overlapping assignment windows enter as a candidate in Section 5 under review by A7.

## 3. Row-level security syntax basis

The Phase 00 audit records Context7-verified PostgreSQL syntax for two statement forms: `ALTER TABLE ... ENABLE ROW LEVEL SECURITY` and `CREATE POLICY ... USING (...)`. Writers cite the two syntax forms as Verified. Writers mark each table assignment, each policy expression, and each role grant Proposed. Zero policy exists in the tracked repository at the baseline commit.

Illustrative shape, with the tenant-context expression left as a placeholder for the multi-tenancy sibling document:

```sql
-- Proposed illustration. Zero policy exists in the tracked repository.
ALTER TABLE compartment ENABLE ROW LEVEL SECURITY;
CREATE POLICY compartment_tenant_isolation ON compartment
  USING (tenant_id = <tenant-context-expression>)
  WITH CHECK (tenant_id = <tenant-context-expression>);
```

Tenant context arrives from the authenticated claim per ADR-021. The expression form, the setting name, the transaction scope rule, and the privileged support path live in [multi-tenancy and RLS](multi-tenancy-and-rls.md). Writers state one physical dependency here: each tenant-scoped query runs inside a transaction scope with tenant context present. A query without context returns zero tenant rows under the policy shape and writes the security log entry INV-01 to INV-04 require, through the application layer in the sibling document.

Writers claim zero measured RLS overhead. NFR-108 sets a Proposed target of p95 delta under 5 ms per query under a paired benchmark with policy active against policy inactive. Workload values W-108 read Unknown. A15 and A14 own the benchmark record under NFR-CAT Section 3 rules.

## 4. Key and index strategy per hot query

Writers propose composite B-tree indexes with `tenant_id` as the leading column on each tenant-scoped hot table. RLS filtering and index filtering then share the leading predicate. Writers name indexes `ix_<table>_<column list>` and unique indexes `uq_<table>_<column list>`. Writers claim zero measured latency for each row. Workload values in NFR-CAT read Unknown for NFR-101, NFR-103, NFR-105, and NFR-106. Index placement stands as design input to the Phase 12 benchmark plan in NFR-CAT.

| Hot query | Source target | Proposed index or key | Predicate notes |
|---|---|---|---|
| Assignment candidate search: ready compartments fitting size, security level, and charging capability for one facility | NFR-103: p95 under 500 ms, Proposed target, workload W-103 Unknown | Partial index on `compartment (tenant_id, facility_id, status, size_class, security_level, charging_capable)` with predicate on the ready state value from the state model | Domain code in AGG-03 applies eligibility rules INV-06 states. The index serves the facility and tenant predicates. A partial predicate on ready state keeps maintenance rows out of the candidate index. |
| Credential lookup at presentation: resolve one credential, read status, expiry or use limit, and lockout state | NFR-101: p95 under 200 ms for PIN, QR, and RFID, Proposed target, workload W-101 Unknown. NFR-102 covers the biometric companion at p95 under 500 ms, Proposed target | Unique index on `credential (tenant_id, credential_type, secret_hash)`; lookup index on `credential_scope` join rows `(tenant_id, credential_id, compartment_id)` | Writers store a hash of the presented secret. Raw PIN, QR payload, and RFID token values stay out of the store per the classification sibling document. The same row carries `status`, `expires_at`, `use_limit`, `failed_attempts`, and `locked_until` for INV-18 to INV-22 checks. |
| Custody chain walk: ordered events for one item from registration to current state | INV-16 and INV-34; export duty in INV-33 | Unique index on each per-vertical custody event table `(tenant_id, item_id, sequence_no)` | Writers keep five physical event tables, one per custody aggregate in DOM-AGG Table 1. The walk reads `sequence_no` order per item. A `correction_of_id` reference links compensating events to originals with originals unchanged. |
| Audit search: actor history and entity history for one tenant | NFR-113: target Unknown under a reconciliation method | Index on `audit_event (tenant_id, entity_type, entity_id, occurred_at DESC)`; index on `audit_event (tenant_id, actor_id, occurred_at DESC)`; index on `audit_event (tenant_id, correlation_id)` | Audit writes ride the mutation transaction. A correlation index serves the NFR-113 matched and missing counts. Query filters on actor or entity use typed columns. Snapshot payloads sit in JSONB columns outside the index keys per Section 6. |
| Telemetry latest-per-device: newest observation per device for one tenant | NFR-106: queryable within 5 minutes from ingestion, Proposed target, percentile decision open. NFR-105: 10,000 concurrent devices, Proposed target, workload Unknown. NFR-118: PB-scale source claim, rate and retention Unknown | Index on `hardware_observation (tenant_id, device_id, received_at DESC)` | The latest reading per device resolves with a distinct-on-device read ordered by the index. Section 8 states the TimescaleDB variant under separate approval. |
| Dashboard facility counts by compartment state | NFR-104: p95 under 2 seconds on a 1,000 locker basis, Proposed target, workload W-104 values Unknown apart from the locker count | Index on `compartment (tenant_id, facility_id, status)` | The partial candidate index in row 1 and this index share the `(tenant_id, facility_id, status)` prefix. A7 reviews consolidation at schema build time against query plans from the benchmark plan. |
| Door command duplicate check at issue and at acknowledgement | INV-25 supporting layer; BR-20 | Unique index on `door_command (tenant_id, correlation_id)` | One correlation identity resolves to one command row. Duplicate presentations reconcile on the single acknowledgement record per DOM-AGG Section 6. |

Writers record a revisit trigger per index: a benchmark record with a complete NFR-CAT Section 3 field set, or a production query plan showing a sequential scan on a hot predicate. A15 owns benchmark records. A9 owns index changes after review against those records.

## 5. Constraints for the seven database-primary invariants

DOM-INV Section 5 counts seven invariants with database constraint as the primary enforcement layer: INV-01, INV-02, INV-03, INV-04, INV-05, INV-10, and INV-34. Writers propose one store mechanism per invariant in Table 1. Domain code carries the supporting layer on each row per DOM-INV. Writers claim zero implemented constraint.

Table 1. Database mechanisms per database-primary invariant.

| Invariant | Proposed store mechanism | Supporting check |
|---|---|---|
| INV-01 Facility hierarchy tenant identity | `tenant_id NOT NULL` with foreign key to `tenant(id)` on `facility`, `zone`, `locker_bank`, and `compartment`. Composite foreign keys `(tenant_id, parent_id)` reference the parent unique key `(tenant_id, id)`. | A cross-tenant parent reference fails the composite key at insert. Domain code writes the security log entry on failure per INV-01. |
| INV-02 Assignment, credential, and command tenant identity | `tenant_id NOT NULL` on `assignment`, `credential`, `door_command`, and `reservation`. Composite foreign keys bind `assignment` to `compartment`, `credential_scope` rows to `compartment`, and `door_command` to `device` and `compartment` under matching tenant keys. | A credential or command naming a second tenant compartment fails composite key validation. |
| INV-03 Custody tenant identity | `tenant_id NOT NULL` on `parcel`, `rental_agreement`, `managed_key` custody rows, `it_asset` custody rows, and `evidence_item`. Each custody root carries a composite foreign key `(tenant_id, assignment_id)` to `assignment (tenant_id, id)` where an assignment link exists. | A custody event naming a second tenant compartment fails at the root insert and at each event append through the root key. |
| INV-04 Billing, audit, export, log, and backup scope | `tenant_id NOT NULL` on `invoice`, `audit_event`, `export_record`, and `notification_dispatch`. RLS policies per Section 3 cover the database slice. | Cache, topic, log, and backup surfaces sit outside the policy engine. The multi-tenancy sibling document owns application checks on those surfaces per ADR-021. |
| INV-05 One active assignment per compartment | Partial unique index on `assignment (tenant_id, compartment_id)` with a predicate on the active state values from the state model. Proposed candidate for A7 review: an exclusion constraint over `tstzrange(window_start, window_end)` for overlapping active windows, subject to extension approval in Section 2.3. | Domain code rejects a second active assignment and returns both identities per INV-05. Reservation rows carry a separate status and convert under INV-07. |
| INV-10 One open custody record per item per lifecycle | One partial unique index per vertical custody root on `(tenant_id, item_id)` with a predicate on open state values from the state model. | A transfer moves holder responsibility inside the open record with a custody event naming giver and receiver per INV-10. |
| INV-34 Append-only custody events | Application role grants on each custody event table: `INSERT` and `SELECT` only. Writers revoke `UPDATE` and `DELETE` from the application role. A unique key on `(tenant_id, item_id, sequence_no)` orders the chain. | A correction writes a compensating event with `correction_of_id` set. Originals stay unchanged. Tamper-evidence protection for evidence events rides a hash column per DATA-DICT with the verification mechanism owned by [audit and custody data model](audit-and-custody-data-model.md). Privilege grants alone give zero tamper-evidence claim. |

Supporting `CHECK` constraints serve invariants with a domain-code primary layer. Writers propose: expiry-or-use-limit enforcement on `credential` for INV-18; non-null `expires_at` and unique `(tenant_id, correlation_id)` on `door_command` for INV-25 and INV-26, with the expiry duration value Unknown per device profile; emergency command rows requiring authorizer, second authorizer, and reason for INV-30; window end after window start on `reservation` and `assignment` for INV-07 and INV-08. Domain code owns each rule at write time per DOM-INV.

## 6. JSONB boundaries

Writers propose JSONB for versioned payloads with a named owner and a schema version column. Writers propose typed columns for each field a query filters, joins, sorts, or constrains, and for each field an invariant reads.

Forbidden in JSONB, with typed columns in DATA-DICT:

- Custody state, custody event type, holder references, and item references on each custody root and event table. A schema-less custody record breaks INV-16 chain reads and INV-34 append checks.
- Compartment tenant scope, state, size class, security level, and charging capability. Assignment candidate search filters on each field per Section 4.
- Credential scope, expiry, use limit, status, and lockout fields. Presentation validation reads each field on the hot path in Section 4.
- Door command correlation identity, expiry, type, and emergency authorizer references.
- Invoice amounts, currency, status, and provider payment references. Billing queries and duplicate callback deduplication read each field per PROC-12 in the process catalog.
- Evidence clearance references, retention class, and legal hold references.

Allowed in JSONB, with the stated guard per row:

| JSONB home | Guard |
|---|---|
| `tenant.branding_profile` and `tenant.feature_flags` | Versioned by tenant row update time. Zero hot query filters inside the payload. |
| `device.capability_profile` | Carries a `capability_profile_version` integer column beside the payload. Per-model reporting support reads Unknown where the profile lacks a capability per INV-23 and INV-24. |
| `audit_event.before_snapshot` and `audit_event.after_snapshot` | Append-only rows. Audit search filters on typed actor, entity, action, and correlation columns per Section 4. |
| `domain_event.payload` | Carries `schema_version` integer beside the payload. Event type and correlation identity stay typed. |
| `hardware_observation.metadata` | Defined in the telemetry sibling document under Section 8 approval rules. Tenant, device, and timestamp columns stay typed outside the payload. |
| `plan.features` | Platform catalogue payload per plan version. Tenant rows store the plan reference with version. |

Each JSONB-bearing table carries `tenant_id` as a typed column outside the payload. RLS policies read the typed column per Section 3. Secret values stay out of JSONB payloads and out of typed secret columns. Credential rows store secret hashes per Section 4. The classification sibling document owns secret handling rules and provider payload rules.

## 7. Partitioning posture

Rate, volume, and retention values read Unknown in NFR-105, NFR-106, and NFR-118. Writers propose zero partitioning on transactional tables in the v1 physical sketch. Writers record range partitioning on `audit_event` by month as a candidate with a trigger: a benchmark record or a production query plan under Section 4 revisit rules. A9 and A15 own the trigger decision with evidence in hand. A partition count or a retention period appears in zero row of this proposal.

## 8. TimescaleDB pointer, proposed-if-approved

Writers propose TimescaleDB hypertable storage for telemetry rows under a separate approval recorded outside this document. Approval status at issue: Unknown. The transactional design in Sections 2 to 7 stands with a plain `hardware_observation` table and the Section 4 index.

The [telemetry and event storage](telemetry-and-event-storage.md) sibling document owns hypertable shape, chunk interval, compression, retention, and aggregation rules. Writers state the physical dependency in one sentence: a hypertable variant replaces the plain table home for telemetry rows and keeps `tenant_id`, `device_id`, and time columns typed for the latest-per-device read in Section 4. Writers claim zero hypertable as existing. Baseline planned rows in the baseline data model name a hypertable call at Proposed status.

## 9. Connection pooling pointer

Tenant context propagation, pool mode, and reset rules live in [multi-tenancy and RLS](multi-tenancy-and-rls.md). Writers state the physical dependency in one sentence: each pooled connection carries tenant context for one transaction scope, with context cleared at transaction end before the connection returns to the pool. Pool sizing values read Unknown pending an environment record under NFR-CAT. ADR-021 records the pooled-connection reset rule as a follow-up owned by A9 in the sibling document.

## 10. Open values and decisions carried

| Item | Status | Owner role | Effect on this design |
|---|---|---|---|
| Workloads W-101, W-103, W-105, W-106, W-108 rates, mixes, and volumes | Unknown in NFR-CAT | A15 with A14; A9 for W-108 | Index placement stands as proposal. Latency claims wait for benchmark records. |
| RLS overhead under 5 ms per query | Proposed target in NFR-108, source claim with zero benchmark | A9 with A15 and A14 | Writers claim zero measured overhead. |
| Active and open state value lists per table | Owned by domain state model documents | A6 domain owner per table | Partial index predicates in Section 5 take values at schema build time. |
| Overlapping assignment window enforcement at store level | Candidate exclusion constraint, extension approval Unknown | A7 review with A9 | Section 5 carries the partial unique index as the proposal and the exclusion constraint as a reviewed candidate. |
| TimescaleDB adoption, chunk interval, and telemetry retention | Unknown, approval open | A9 with Product Owner approval per NFR-118, detail in telemetry sibling | Plain table design carries v1. Section 8 states the variant path. |
| Retention periods per data class and legal hold authority | Unknown per INV-31 and INV-32 | A13-privacy-compliance-specialist, detail in retention sibling | Disposal paths in Section 2.3 stay gated. Zero period appears in this document. |
| Tenant-context expression form and privileged support path | Owned by multi-tenancy sibling | A9 with A12 review | Section 3 carries syntax forms with a placeholder expression. |
| Audit table partitioning trigger evidence | Unknown volume in NFR-118 | A9 with A15 | Section 7 defers partitioning under stated triggers. |

## 11. Traceability and status note

Writers trace schema layout and RLS direction to ADR-021 and to NFR-108, NFR-115, and NFR-117 in NFR-CAT. Writers trace the seven constraint rows to INV-01, INV-02, INV-03, INV-04, INV-05, INV-10, and INV-34 in DOM-INV Section 5. Writers trace aggregate references to AGG-01 to AGG-13 in DOM-AGG. Writers trace hot query targets to NFR-101, NFR-102, NFR-103, NFR-104, NFR-105, NFR-106, NFR-113, and NFR-118 in NFR-CAT. Writers trace column detail to DATA-DICT in this folder. Writers trace planned baseline field names to the baseline data model, Section 3.1 for planned platform entities and Section 5 for the 77 entity classes.

Writers mark each statement in this document Proposed, apart from the two RLS syntax forms marked Verified in Section 3 and apart from source-status facts restated with a source label. Test evidence for this document: zero. Benchmark evidence: zero. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A9-data-multitenancy-architect with A13-privacy-compliance-specialist privacy input | Initial Phase 08 physical data model DATA-PHYSICAL | Pending A13, A7, and A0 review |
