---
id: DATA-ARCH
title: LockSys Data Architecture (DATA-ARCH)
status: draft
owner: A9-data-multitenancy-architect
reviewers:
  - A6-domain-module-architect
  - A7-dotnet-backend-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "6ad365d56057191dd83abdaff8f8406a275ecb5e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289:2019
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Data Architecture (DATA-ARCH)

Owner: A9-data-multitenancy-architect. Reviewers: A6-domain-module-architect, A7-dotnet-backend-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed for target design statements. Search count rows in Section 3 carry Verified status. Approval record: none. Approver: Unknown.

Readers use this document to place each LockSys store, to read the legacy search evidence behind each store claim, and to follow tenant scope from a store back to an aggregate root. Readers open the companion [logical data model](logical-data-model.md) (DATA-LOGICAL) for entities per aggregate AGG-01 to AGG-13. Readers open the [domain model](../03-domain/domain-model.md) (DOM-MODEL) for the physical hierarchy and the tenant boundary rule, and the [aggregate catalog](../03-domain/aggregates-entities-value-objects.md) (DOM-AGG) for roots, child records, and transactional boundaries. Readers open the baseline [data model](../05-projects/locksys/03-architecture/data-model.md) for the 10 planned platform entities and the 77 lineage entity classes. This document restates zero lineage classes.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document restates source behaviour in LockSys terms and cites zero archive paths in the body.

Checker note for parallel writers: Phase 08 writers produce sibling documents in `docs/07-data/` in the same run. Writers link sibling Phase 08 files from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A9 architects the store layer in this document. Section 2 states five design principles. Section 3 records Activity 1 searches in four legacy locker trees with finger counts per tree. Section 4 gives the target store narrative. Section 5 summarizes the tenancy rule and points to the sibling tenancy document for the full rule set.

Sibling Phase 08 documents own six topics. The physical data model owns tables, column types, and index lists. The data dictionary owns field definitions. The multi-tenancy document (`multi-tenancy-and-rls.md`) owns tenant context propagation, pool safety, the privileged support path, and negative isolation tests. The classification document owns personal data classes and access rules. The audit and custody document owns tamper-evidence wording per record class. The retention document owns schedule values and disposal gates. The telemetry storage document owns telemetry retention and aggregation rules. The migration and export document owns backup, restore, and export mechanics. This document links each sibling by role and claims zero sibling detail.

Evidence wording follows one rule. A target store choice carries Proposed status under a named architecture decision record. A search count in Section 3 carries Verified status for the stated pattern, tree, and exclusion set. Writers claim zero product implementation from search counts. The tracked repository holds zero product implementation evidence at the baseline commit in the front matter.

## 2. Principles

Table 1 states the five principles A9 applies to every store decision in Phase 08.

| Principle | Rule in LockSys terms | Status and source |
|---|---|---|
| Shared database with row-level security plus application checks | Writers store tenant-scoped transactional records in one shared PostgreSQL database. Writers enforce tenant scope at two layers: PostgreSQL row-level security policies on tenant-scoped tables, and application-level tenant checks in domain code on each aggregate write. Application checks also cover caches, background jobs, exports, message topics, logs, and backup sets. Pooled connections reset tenant context per request. | Proposed. [ADR-021](../05-architecture/architecture-decisions/ADR-021-multitenancy-rls.md) recommends option A and records approval evidence as Unknown. The under 5 ms overhead figure in the baseline source stays a source claim. Writers record zero benchmark at baseline. |
| Tenant key on each record | Each tenant-scoped record carries exactly one tenant scope key. An aggregate root carries the key. Child records inherit the key from the root. A cross-aggregate reference carries the tenant scope key with the referenced identity. A command validates scope match at the receiving aggregate before state change. | Proposed. DOM-MODEL Section 7 states the boundary rule under BR-25. AGG-01 to AGG-13 scope keys appear in DATA-LOGICAL. |
| Custody append-only | Writers append custody events and audit records. Zero role edits a logged custody event. A correction enters the record set as a new compensating record with a source reference. Append-only states an application rule for writers and readers of the store. Writers claim tamper-evidence for a record class in the sibling audit document, with the mechanism and test evidence named there. | Proposed. BR-11 and INV-34 carry the rule through DOM-AGG AGG-09 and [ADR-024](../05-architecture/architecture-decisions/ADR-024-data-retention.md). |
| Telemetry apart from transactional records | Writers keep high-volume device telemetry and hardware observation streams apart from transactional tables. Threshold rules on the telemetry stream raise maintenance work orders and alert dispatches as eventual effects in receiving aggregates. Writers hold each telemetry record separate from custody chains. A custody completion claim rests on a hardware observation record in AGG-11, with the observation identity carried into the receiving aggregate. | Proposed. DOM-AGG Section 5 places the telemetry stream outside root child records. Section 3 of this document records zero legacy telemetry store evidence. |
| Disposal fail-closed | Writers block deletion for a data class with no retention schedule entry. Writers check the legal hold register at disposal execution time, ahead of retention expiry checks. | Proposed. ADR-024 recommends the per-class schedule with the hold gate. Period values per class read Unknown pending the A13 schedule. |

Two platform-scope exceptions bound the tenant key rule. Writers run the tenant slug uniqueness check at platform scope at tenant creation, and writers hold pricing plan catalogue records at platform scope with a versioned reference into tenant aggregates. A device staging record before tenant binding also carries platform scope and enables zero assignments. Binding moves the device record into tenant scope at acceptance. DOM-MODEL Section 7 states each exception. Section 5 of this document points to the sibling tenancy document for the enforcement detail.

Writers use four evidence words with distinct meanings in Phase 08 documents:

- Append-only: application code inserts records and issues zero update or delete path for the class. Readers can audit insertion order from record identities and timestamps.
- Immutable: writers hold a record class as zero-change after insertion at the store layer as well as at the application layer. Writers claim immutable status for a class in the physical model, with the store rule named there.
- Tamper-evident: a verification step detects an altered record or an altered chain. Writers name the verification mechanism and the test result in the sibling audit document before a reader relies on the claim.
- Auditable: records carry actor, tenant scope, action, and time fields in a form a reviewer can reconstruct. Auditable status states field coverage. Auditable status proves zero tamper-evidence.

## 3. Store catalogue

Table 2 places each store class. Status values follow the Phase 08 brief and the decision records linked in the table.

| Store | Role | Status | Tenant rule | Next artefact |
|---|---|---|---|---|
| PostgreSQL, transactional | System of record for tenant, facility, assignment, credential, custody, rental, billing, maintenance, device, and notification records in AGG-01 to AGG-13 | Proposed per ADR-021 | Tenant scope key on each tenant-scoped table. Row-level security policy per table. Application check per aggregate write. Connection pool reset per request. | Physical data model names tables, policies, and indexes. Sibling tenancy document names the reset rule and negative tests. |
| Redis, cache | Cache for credential validation reads and other short-lived read copies the backend design approves | Proposed | Cache key carries tenant scope. Cache entry inherits tenant scope from the source record. A cross-tenant cache read fails at the application check. | Backend design names cached classes. Sibling tenancy document names the key rule per surface. |
| RabbitMQ, internal events | Broker for internal domain events from the transactional outbox, with routing and dead-letter handling | Proposed per [ADR-020](../05-architecture/architecture-decisions/ADR-020-messaging-topology.md) | Exchange, queue, and routing key naming carries tenant scope per publication. Message headers carry tenant scope key with the source identity. | Messaging design in Phase 09 contracts names exchanges and queues. |
| TimescaleDB, telemetry | Time-partitioned store for device telemetry rows, conditional on approval | Proposed only if approved | Telemetry row carries device identity and tenant scope key. Threshold evaluation reads tenant-scoped rows. | Approval record needed before a build claim. Sibling telemetry document owns retention and aggregation rules. |
| Object storage, exports and photos | Store for custody chain exports, transaction images, and facility or locker images | Unknown | Object key carries tenant scope. Export record in AGG-09 logs each custody export with the object reference. Photo records carry the tenant scope of the parent record. | Store choice and key rule need a decision record. Sibling migration and export document owns export mechanics. |

Four non-store surfaces inherit tenant scope from the source record and sit outside the database policy engine: background jobs, search indexes, backup sets, and log lines. Writers apply the application check on each surface per ADR-021. The sibling tenancy document owns the per-surface rule set and the negative test list. Writers claim zero enforcement on each surface at baseline.

## 4. Activity 1 search evidence

Writers ran the searches in Table 3 on 2026-12-15 at HEAD `6ad365d56057191dd83abdaff8f8406a275ecb5e` on branch `feat/mockup-business-logic`. Writers ran each search read-only in four legacy locker trees. Writers named the trees in words in Table 3 with lineage and date. Writers excluded the `bin`, `obj`, `.git`, `node_modules`, and `.vs` folders from file walks. Writers counted files, with occurrence counts added for HasIndex rows.

Search definitions:

- DbContext subclass file: a `.cs` file declaring a class with a direct DbContext base class. Writers also ran a filename pattern search for files with DbContext in the file name.
- Migration file: a `.cs` file under a folder named Migrations. The count includes Designer files and the model snapshot file in each tree.
- HasIndex file: a `.cs` file containing the word HasIndex. Writers report a second count over `.cs` files outside Migrations folders.
- Row-level security phrases: text files containing the phrase ROW LEVEL SECURITY or CREATE POLICY, matched with case-insensitive search.
- Provider and client patterns: text files containing Npgsql, a Redis client pattern, or a RabbitMQ client pattern. Redis patterns cover StackExchange Redis, ConnectionMultiplexer, and RedisCache. RabbitMQ patterns cover RabbitMQ Client, BasicPublish, and connection factory types. Writers also ran word searches for Redis and Rabbit in code and project files.
- Tenant identifier files: `.cs`, `.sql`, and `.json` files containing TenantId or tenant_id. Writers ran the search as a supplement to the brief list.
- Connection string keys: key names from GetConnectionString calls in `.cs` files, keys under the ConnectionStrings section in application settings JSON files, and name attributes in connectionStrings blocks in config files. Writers record key names in Table 3. Writers record zero connection values in this document.

| Search | Locker hub APIs lineage, 2025-06-15 | Locker rental APIs lineage, 2025-06-15 | Rental lineage, 2024-06-29 | Locker hub APIs lineage, 2025-03-24 | Status |
|---|---|---|---|---|---|
| DbContext subclass files | 1 | 1 | 1 | 1 | Verified |
| Files with DbContext in the file name | 0 | 0 | 0 | 0 | Verified |
| Migration `.cs` files under Migrations folders, snapshot included | 45 | 17 | 11 | 21 | Verified |
| HasIndex files, all `.cs` files | 56 files, 1708 occurrences | 9 files, 342 occurrences | 6 files, 228 occurrences | 41 files, 843 occurrences | Verified |
| HasIndex files outside Migrations folders | 33 files, 86 occurrences | 0 | 0 | 30 files, 80 occurrences | Verified |
| Files matching ROW LEVEL SECURITY | 0 | 0 | 0 | 0 | Verified |
| Files matching CREATE POLICY | 0 | 0 | 0 | 0 | Verified |
| Files matching Npgsql | 0 | 0 | 0 | 0 | Verified |
| Files calling UseSqlServer | 6 | 3 | 3 | 6 | Verified |
| Files matching Redis client patterns | 0 | 0 | 0 | 0 | Verified |
| Files matching RabbitMQ client patterns | 0 | 0 | 0 | 0 | Verified |
| Files containing Redis as a word in code or project files | 0 | 0 | 0 | 0 | Verified |
| Files containing Rabbit as a word in code or project files | 0 | 0 | 0 | 0 | Verified |
| Files containing TenantId or tenant_id in `.cs`, `.sql`, or `.json` files | 0 | 0 | 0 | 0 | Verified |
| Connection string key names recorded, values withheld | Default | Default | Default | Default | Verified |

Writers draw four conclusions from Table 3. Each conclusion states a search result and the design status the result supports.

1. Each tree carries one DbContext subclass file and a migration set. Counts in the migration row match the baseline [data model](../05-projects/locksys/03-architecture/data-model.md) migration counts for the same four trees. Writers treat the match as a cross-check on the walk method.
2. Each tree calls UseSqlServer and carries zero Npgsql hits. Legacy persistence evidence points to a SQL Server provider in EF Core. The PostgreSQL store in Table 2 carries Proposed status from ADR-021 with zero legacy provider evidence.
3. Each tree carries zero ROW LEVEL SECURITY hits, zero CREATE POLICY hits, and zero TenantId or tenant_id files. Writers claim zero legacy RLS policy evidence and zero legacy tenant key evidence. The shared database and tenant key principles in Table 1 carry Proposed status.
4. Each tree carries zero Redis client hits and zero RabbitMQ client hits. Writers claim zero legacy cache client evidence and zero legacy broker client evidence. The Redis and RabbitMQ rows in Table 2 carry Proposed status from target architecture records.

Writers add one reading note on HasIndex rows. Rental trees carry HasIndex hits in migration files with zero hits outside Migrations folders. Hub trees carry HasIndex hits in migration files and in mapping code outside Migrations folders. Writers use the outside-Migrations count as the mapping-code signal and use the all-files count as the schema-history signal. The physical data model owns the target index list.

## 5. Target architecture narrative

Writers route each record class to a store through five steps. Steps name the aggregate boundary from DOM-AGG and the store from Table 2.

1. The authenticated claim supplies tenant identity for the request. Domain code checks tenant identity at the receiving aggregate root before state change. A cross-tenant reference fails validation and writes a security audit event.
2. Writers set the tenant context for the database transaction from the validated claim. The row-level security policy on each tenant-scoped table blocks a query that lacks tenant context. Pooled connections reset tenant context per request. The sibling tenancy document states the reset rule, the privileged support path, and the negative test list.
3. Writers persist transactional records in PostgreSQL: tenant and facility hierarchy records, assignments, credentials, custody records per vertical, rental agreements, billing records, work orders, device binding and command records, and notification dispatches. Writers persist custody events as appends. A correction enters as a new record with a source reference.
4. Writers publish domain events to RabbitMQ through the transactional outbox. Device traffic rides the device leg in ADR-020. Writers keep notification dispatch records in PostgreSQL and carry delivery attempts as child records of AGG-13. Cache copies in Redis carry tenant-scoped keys and inherit scope from the source record.
5. Writers route telemetry rows and hardware observation streams to the telemetry store apart from transactional tables. TimescaleDB enters the platform conditional on approval. Threshold breaches raise work order and alert effects in AGG-10 and AGG-13. Writers store exports and photos in object storage under tenant-scoped object keys. The export record in AGG-09 logs each custody export. Backup sets inherit tenant scope from the source records. The sibling migration and export document owns backup and restore mechanics.

Text form of the routing:

```text
Authenticated claim (tenant identity)
  -> application check at aggregate root
  -> transaction tenant context, reset per request
      -> PostgreSQL transactional tables with row-level security
      -> RabbitMQ internal events via outbox
      -> Redis cache copies with tenant-scoped keys
      -> telemetry store for observation streams (TimescaleDB conditional)
      -> object storage for exports and photos with tenant-scoped keys
```

Writers hold three values open in the target narrative. Writers hold the RLS overhead figure as a source claim with zero benchmark at baseline per ADR-021. Writers hold TimescaleDB adoption conditional on an approval record. Writers hold the object storage product and key rule as Unknown pending a decision record. Each open value carries an owner in Section 7.

## 6. Tenancy summary

DOM-MODEL Section 7 states the boundary rule and the scope key form per aggregate root. DATA-LOGICAL carries the scope key per entity in each aggregate table. This section summarizes the store-facing rule and points to the sibling tenancy document for the full rule set.

- Root rule: an aggregate root carries the tenant scope key. Child records inherit the key from the root.
- Reference rule: a cross-aggregate reference carries the tenant scope key with the referenced identity. The receiving aggregate validates scope match before state change.
- Store rule: PostgreSQL policies enforce the key in the store. Application checks enforce the key on cache keys, jobs, exports, message topics, logs, search indexes, and backup sets.
- Exception rule: platform scope covers the tenant slug uniqueness check, the pricing plan catalogue, and device staging records before tenant binding. Each exception carries a stated entry rule into tenant scope in DOM-MODEL Section 7.

Readers open the sibling tenancy document (`multi-tenancy-and-rls.md`) for tenant context propagation end to end, transaction-scoped policy context, connection pool safety, the privileged support path, and negative isolation tests per surface. Writers claim zero isolation test evidence at baseline. ADR-021 records the negative test suite as a follow-up for A12 with zero test run at baseline.

## 7. Open values and traceability

| Item | Status | Owner for the decision |
|---|---|---|
| RLS overhead under 5 ms per query | Proposed source claim, zero benchmark | A15 proposes the paired benchmark design per ADR-021. A9 records results in the physical model. |
| TimescaleDB adoption for telemetry | Proposed, conditional on approval | System Architect role with A9 input |
| Object storage product and key rule for exports and photos | Unknown | A9 with A7 review |
| Retention period per data class | Unknown | A13-privacy-compliance-specialist per ADR-024 |
| Privacy plan catalogue entry and device staging entry rules at build time | Proposed in DOM-MODEL Section 7 | A9 confirms at gate review with A6 |
| Privileged support path and pool reset rule | Proposed per ADR-021 follow-ups | A9 with A12-security-architect |

Writers trace store positions to [ADR-021](../05-architecture/architecture-decisions/ADR-021-multitenancy-rls.md), [ADR-020](../05-architecture/architecture-decisions/ADR-020-messaging-topology.md), and [ADR-024](../05-architecture/architecture-decisions/ADR-024-data-retention.md). Writers trace the tenant boundary rule to DOM-MODEL Section 7 and the scope key per root to DOM-AGG Section 2. Writers trace planned entities, lineage classes, and migration counts to the baseline [data model](../05-projects/locksys/03-architecture/data-model.md). Writers trace decision requests DEC-P00-01 to DEC-P00-03 in the [decision log pointer](../00-governance/decision-log.md). The pointer records zero data store decision. Writers trace entity-level tenant scope to DATA-LOGICAL.

Writers mark the target architecture Proposed. Test evidence for store enforcement: zero. Product implementation evidence in the tracked repository: zero. Search counts in Table 3 carry Verified status for the stated patterns and exclusion set.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A9-data-multitenancy-architect | Initial Phase 08 data architecture DATA-ARCH | Pending A6, A7, and A0 review |
