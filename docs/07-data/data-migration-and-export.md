---
id: DATA-MIGRATION
title: LockSys Data Migration, Export, Backup, and Restore
status: draft
owner: A9-data-multitenancy-architect
reviewers:
  - A7-dotnet-backend-architect
  - A13-privacy-compliance-specialist
  - A0-documentation-architect
source_baseline:
  repository_commit: "6ad365d56057191dd83abdaff8f8406a275ecb5e"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Data Migration, Export, Backup, and Restore (DATA-MIGRATION)

Status: draft. Evidence status: Proposed. The Data and Multitenancy Architect (A9) owns this document with input from the .NET Backend Architect (A7) on runtime and migration tooling. The Privacy and Compliance Specialist (A13) and the Documentation Architect (A0) review this document. Approval record: none. Approver: Unknown.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document names legacy trees in words with lineage and date. This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 08 writers produce sibling documents in the same run. Writers reference sibling Phase 08 documents by label in words and link no sibling Phase 08 file from this document until the Phase 08 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration.

## 1. Purpose and scope

A9 uses this document for Phase 08 activity 8: data migration, backup, restore, and export impacts. Readers use this document to plan a legacy-to-target data move per module, a tenant export at offboarding, and a backup and restore duty set with an acceptance gate per delivery wave.

This document covers:

- a legacy-to-target migration strategy with an inventory-first rule, an entity mapping table, expand and contract phases, data quality gates, and rollback duties;
- a tenant export and offboarding bundle per data class, a Proposed bundle format, and a deletion-after-export verification duty;
- backup and restore impacts, a Proposed PostgreSQL point-in-time recovery (PITR) position, an isolated restore test duty, and a restore re-delete duty after tenant deletion;
- migration acceptance gates tied to the four roadmap waves in the [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md).

This document leaves four topics to siblings: logical and physical schema design, tenant context propagation and row-level security enforcement, data classification labels, and retention periods with legal hold rules. Sibling documents own those topics. Sections below reference siblings by label.

Writers take the legacy entity baseline from the [data model](../05-projects/locksys/03-architecture/data-model.md): 77 entity classes in total, 41 classes in hub lineage 2025-06-15 and 36 classes in rental lineage 2024-06-29, plus 10 planned platform entities. Writers take target aggregates AGG-01 to AGG-13 and the physical hierarchy from the [domain model](../03-domain/domain-model.md) and the [aggregate catalog](../03-domain/aggregates-entities-value-objects.md). Writers take runtime dates from [ADR-016](../05-architecture/architecture-decisions/ADR-016-runtime-lifecycle.md). Writers take deployment mode status from DEC-P00-03 in the [decision log pointer](../00-governance/decision-log.md). Writers take offline queue and reconciliation duties from the [offline and error state model](../11-application-engineering/offline-and-error-state-model.md) (APP-OFFLINE).

The Phase 08 evidence search counts for live trees, schemas, indexes, and stores sit in the sibling data architecture document (DATA-ARCH). Writers read counts and store inventories from DATA-ARCH at the Phase 08 gate. This document sets zero count of its own past the verified legacy baseline counts in the data model. Row counts for a live tenant source read Unknown until an inventory run records a count with a date and a query.

## 2. Legacy-to-target migration strategy

### 2.1 Inventory first

A9 inventories a source before the migration team writes a transform for that source. An inventory record names the source tree in words, the entity or store, the row count at a stated time, the tenant assignment rule, and the disposition per Section 2.2. The A9 architect owns the inventory record. The A7 architect owns transform code on the target runtime.

The inventory covers five source groups:

1. Entity tables in hub lineage 2025-06-15 and rental lineage 2024-06-29, counted as 77 classes in the data model baseline.
2. Migration files in each legacy tree. The data model records file counts per tree and states zero schema content per file. DATA-ARCH carries the Phase 08 inspection result for schema and index content.
3. Media and file stores named in entity rows, such as transaction images, locker size images, customer cover images, and face enrolment records. Media location per tree reads Unknown until DATA-ARCH records a store location.
4. Queues, caches, and logs in a live deployment. APP-OFFLINE Section 9 scopes each queue entry, cache entry, message publication, log record, export record, job, and backup artifact to one tenant. A live inventory lists each store with a tenant scope rule or records the scope rule as missing.
5. Offline queues on operator and kiosk surfaces. APP-OFFLINE Section 3 defines queue marks, idempotency keys, and reconciliation duties. Section 3.4 of this document states the migration duty for queued entries.

A tenant assignment rule precedes every transform. Legacy hub rows name a terminal, and legacy rental rows name a terminal or a location. Legacy rows carry zero tenant identity column in the baseline entity list. The operator assigns each legacy terminal or location to one target tenant in the inventory record, with a named approver. A transform writes zero row with a platform scope value past device staging under AGG-11. A row with zero tenant assignment stops at the quarantine step in Section 2.5.

### 2.2 Entity mapping: legacy concepts to target aggregates

Table 1 maps legacy concepts to target aggregates AGG-01 to AGG-13. Column four states a Proposed disposition per concept. Disposition words carry this meaning: migrate moves rows into the target aggregate through a transform; split sends rows from one legacy concept into two or more target records; merge joins two or more legacy concepts into one target record; archive keeps rows in a read store with zero target write; retire drops a concept from the target model with a recorded reason. A7 and A9 confirm a disposition per legacy class at module review. DATA-ARCH may add a store-level mapping row per live deployment.

| Legacy concept (lineage) | Target aggregate | Target record in words | Proposed disposition |
|---|---|---|---|
| Terminal, Location (hub 2025-06-15; rental 2024-06-29) | AGG-02 Facility; AGG-11 Device binding | Facility record for the site; bank record for the station hardware group | Split. A terminal row carries site facts and station facts in one row. The transform writes one facility record and one or more bank records per site survey record. |
| Block (both lineages) | AGG-02 Facility | Zone record, or bank grouping inside a zone | Merge with review. Block carries a position in a terminal group. The inventory record states a zone mapping per block before the transform runs. |
| Locker, LockerUnit concepts (both lineages) | AGG-02 Facility | Compartment record with size class, security level, and charging capability | Migrate. Size class comes from the locker size row. Security level and charging capability read Unknown per compartment until a registration record states a value. |
| LockerSize (both lineages) | AGG-02 Facility | Size class value object on the compartment record | Migrate as a value. The target holds zero separate size entity in the aggregate catalog. |
| LockerTemplate (both lineages) | AGG-02 Facility | Diagram or template reference on a bank record | Archive pending a target design record for diagrams. |
| Transaction, SubTransaction (both lineages) | AGG-05 ParcelCustody; AGG-06 RentalAgreement; AGG-03 CompartmentAssignment | Deposit, pickup, rental term, and assignment records per vertical rule | Split per vertical. The domain model replaces the shared transaction word with per-vertical records under BR-06. A transform routes a row by recorded vertical markers. A row with zero vertical marker goes to quarantine for operator review. |
| TransactionLog, LockerLog, ActivityLog, SystemLog, LocationLog (both lineages) | AGG-05 to AGG-09 custody chains; platform audit trail | Custody event or audit record, per the log source | Split. Writers preserve source order and source timestamps. Writers edit zero source log row during the move. |
| TransactionImage, MediaInfo, Cms media rows (both lineages) | AGG-05 to AGG-09 evidence attachments; MOD-02 facilities media | Media record with a file reference in the target media store | Migrate with the file. Section 3.3 states the bundle rule for media at export. |
| User, Customer, ExternalUser (both lineages) | AGG-01 Tenant member; AGG-04 Credential holder reference | Tenant member record inside one tenant; holder reference on credential and custody records | Merge with dedupe. Section 2.5 states the duplicate gate. Password, PIN, and salt values enter the secret handling rule in Section 2.6. |
| GroupUser, GroupUser_User, GroupUser_Terminal (both lineages) | AGG-01 Tenant | Role grant record with a terminal or facility scope reference | Migrate. A role grant carries the tenant scope key of AGG-01. A grant with a cross-tenant reference fails the gate in Section 2.5. |
| FaceInfo (hub 2025-06-15) | AGG-04 Credential | Biometric enrolment reference on a credential record | Hold. Biometric template storage location reads Unknown in the domain model. A13 rules on storage before a transform moves a template value. |
| EmergencyConsumerOpen (rental 2024-06-29) | AGG-11 Device; AGG-09 EvidenceItem where the item class is evidence | Emergency opening record with authorizer, reason, and door state before and after (BR-23) | Split. An emergency row joins the device record set. A13 and A12 review dual control scope before the transform runs. |
| Package, PackageBase, Currency (both lineages) | AGG-12 BillingAccount plan reference; MOD-15 pricing catalogue | Plan reference with version on the billing account; catalogue record at platform scope | Split. Catalogue rows stay at platform scope under the AGG-12 exception in the domain model. Tenant rows carry a versioned plan reference. |
| PublicHoliday (hub 2025-06-15) | MOD-15 Pricing Plans reference data | Holiday calendar reference for fee calculation | Archive pending a billing month rule in Phase 09 contracts. |
| PaymentLog, PaymentInfo, PaymentMethod, Terminal_PaymentMethod, InvoiceInformation, InvoiceInformationDetail (both lineages) | AGG-12 BillingAccount | Metering record, invoice record, payment record, credit or refund record | Migrate per record type. Provider confirmation settles a charge under PROC-12. A payment row with zero provider confirmation migrates as a pending payment record. |
| NotificationLog, NotificationTemplate, NotificationWaitSend, Notification, SmsLog, SendMethod (both lineages) | AGG-13 NotificationDispatch | Dispatch record, delivery attempt record, template reference | Migrate. A queued wait-send row migrates as a dispatch record in a queued state. A13 reviews receiver lists for personal data scope. |
| Setting, SettingValue, TermAndCondition, TermAndConditionDetail, KioskLanguage (both lineages) | AGG-01 Tenant | Tenant configuration value; terms reference; language reference | Migrate per key group. A setting row with zero key-to-target mapping goes to quarantine. |
| CommandLog, VersionManage, AlarmLog (both lineages) | AGG-11 Device; AGG-10 MaintenanceWorkOrder | Door command record; device version record; fault or work-order source record | Split. A command row with zero correlation identity receives a migration correlation identity in the transform log. Writers claim zero equivalence between a legacy command log and a target door command record until A10 reviews device profile support. |
| AbnormalityLog, LoginLog (both lineages) | Platform audit trail; AGG-04 presentation attempt records for login failure rows | Audit record; presentation attempt record | Split. Login rows join credential attempt history where a holder reference resolves inside one tenant. |

Table 1 keeps legacy class names as source labels. Writers claim zero equivalence between a legacy class and a target aggregate from a table row. A9 records equivalence per class at module review with a test record.

### 2.3 Expand and contract phases

Writers run migration per module in four phases. A module completes a phase gate before the team starts the next phase for that module. A phase gate record names the module, the tenant scope, the row counts in and out, and the approver role.

| Phase | Work in the phase | Exit record |
|---|---|---|
| Expand | The team adds target tables, tenant scope columns, and reference records beside legacy tables. Legacy tables stay live. New writes go to the legacy store under a recorded dual-write or change-capture rule, or writers freeze writes to a module for a stated window. DATA-ARCH states the write rule per store. | Target schema live in a test environment with a restore test passed under Section 4. |
| Backfill | A transform reads legacy rows in source order, maps each row under Table 1, and writes target records with a migration batch identity per row. Source timestamps and source identities ride in a source reference field on the target record. | Row count reconciliation per class: source count equals target count plus quarantine count plus archive count, with each difference named. |
| Verify | A9 and A7 run the gates in Section 2.5. The team runs tenant isolation negative tests on migrated records. Custody chains receive the chain verification duty in Section 2.4. | Gate report per module with a pass or block result per gate. |
| Cutover, then contract | The team points reads and writes at target records for the module. After a stated soak window with zero rollback event, the team contracts: legacy columns and tables leave the live schema under a recorded approval. A backup taken before contract stays available under Section 4. | Cutover record with a date, a module, a tenant scope, and a rollback expiry time. Contract record after the soak window. |

Contract stays irreversible past the rollback expiry time. Section 2.7 states the rollback duty per phase.

### 2.4 Dual-run against big-bang: Proposed position

Writers propose the expand and contract sequence per module. Writers reject a single big-bang move of all modules at one time. Table 2 states the trade-off record.

| Option | Gain | Cost and risk |
|---|---|---|
| Expand and contract per module (Proposed) | A module team verifies one vertical at a time. A failed gate blocks one module and leaves sibling modules on legacy stores. Rollback stays open per module until contract. Custody data moves with chain verification per AGG-09 and the parcel, key, and asset custody rules in BR-07 to BR-12. | Dual stores run in parallel for a period per module. Reconciliation queries run per phase gate. Operator effort rises per module. |
| Big-bang move of all modules | One cutover date and one contract step. | A single defect blocks every module. Custody chain defects surface across verticals at one time. Rollback after contract needs a full restore. Backup restore duty in Section 4 carries the full platform. |
| Dual-run with parallel writes until contract | Read comparison runs against two live stores for a stated period. | Write conflict rules need a design record. APP-OFFLINE idempotency and correlation rules govern queued writes during the dual-run, with store scope per tenant. |

Custody data migrates under a chain verification rule in each option. The transform writes custody events in source append order. A verification query checks chain continuity per item: registration first, zero gap in source sequence where a sequence value exists, zero edited event, and a receiver reference inside one tenant scope. A chain with a gap or a cross-tenant receiver stops at quarantine. A9 records the verification result per chain class. Tamper-evidence mechanism values read Unknown. Section 5 lists the open value.

Offline entries join the verify phase. APP-OFFLINE Section 3 states: a queued entry holds a report or a denial event, completes zero custody step, and reconciles on reconnect with dedupe on the correlation identity. A module cutover waits until queued entries for that module reach a recorded outcome or a conflict mark with an ACT-03 disposition. A queued door intent executes zero door action after migration. The platform revalidates assignment and credential state and issues a fresh command through human action where the step stays valid, per APP-OFFLINE Section 3 rule 3. Device time orders zero custody record. Platform commit order governs custody order.

### 2.5 Data quality gates

A gate blocks cutover for the module in scope. A block record names the gate, the count of failing rows, the tenant scope, and the remediation owner. Remediation writes a new record or a corrected source row under operator approval. Writers edit zero migrated custody event to pass a gate.

| Gate | Check | Block rule |
|---|---|---|
| G-MIG-01 Orphan compartments | Each compartment row resolves to one bank, each bank resolves to one facility, and each facility resolves to one assigned tenant. Legacy locker rows with a null terminal, block, or size reference fail. | One orphan compartment row blocks the facilities module cutover for the tenant in scope. |
| G-MIG-02 Duplicate credentials and holders | Each holder resolves to one tenant member. Duplicate mobile numbers, card numbers, emails, and login codes across User, Customer, and ExternalUser rows surface in a dedupe report. A credential binds one holder, one tenant, and one scope under BR-13. | One unresolved duplicate holder or one credential with two holders blocks the identity and credentials cutover for the tenant in scope. |
| G-MIG-03 Broken custody chains | Each evidence chain starts at registration. Each parcel, key, and asset chain starts at a confirmed deposit, checkout, or registration record per BR-07 to BR-11. A log row joins a chain through a transaction or item reference that resolves inside one tenant. | One broken chain blocks the vertical module cutover. The chain rows stay in quarantine with source references intact. |
| G-MIG-04 Cross-tenant references | Each reference on a migrated row carries the tenant scope key of the root record under BR-25. A credential, assignment, custody, billing, or notification reference to a row in a foreign tenant fails. | One cross-tenant reference blocks cutover for the module and writes a security audit record naming both tenant identities and the actor. |
| G-MIG-05 Deleted-row disposition | Hub `is_deleted` rows and rental `DelFlag` rows receive a recorded disposition: migrate as a deleted record, archive, or exclude with a count in the reconciliation. | One deleted row with zero disposition blocks the module gate. |
| G-MIG-06 Secret values | Password, PIN, salt, token, and biometric values route under Section 2.6. A transform log records zero secret value. | One secret value in a log or quarantine export blocks the gate until A12 reviews the record. |
| G-MIG-07 Counts and sums | Source count equals target count plus quarantine count plus archive count plus excluded count, per class. Billing classes add a sum check per currency and period. | A count or sum difference with zero named cause blocks cutover. |
| G-MIG-08 Queue state | Each offline queue entry for the module carries a reconciled mark, a conflict mark with an ACT-03 disposition, or a discarded mark with a recorded reason, per APP-OFFLINE Section 3. | One queued entry in a sending or queued state at cutover blocks the module gate. |

### 2.6 Secret and credential handling in migration

A transform moves a credential record in two parts. The record part carries holder reference, tenant scope, credential type, scope, status, and expiry. The secret part carries a password hash, PIN value, salt value, token value, or biometric template under the handling rule for the credential type.

- Password and PIN values: A12 rules on a hash upgrade path before a transform runs. A transform with zero A12 ruling writes zero secret value to the target store and records the credential as requiring re-enrolment. Re-enrolment volume reads Unknown until the inventory run counts active credentials per tenant.
- Card numbers and RFID values: the transform writes a holder reference and a card-type value. A full card number value migrates under an A12 encryption ruling with a key owner named.
- Biometric templates: FaceInfo rows hold under the hold in Table 1. A13 rules on template storage location and retention before any template value moves.
- Tokens: a legacy token value retires at cutover. AGG-04 session termination on credential revocation under BR-14 governs target token state.

### 2.7 Runtime upgrade urgency and rollback duties

ADR-016 records the runtime lifecycle evidence. Microsoft ended .NET 8 LTS support on 2026-11-10. Microsoft supports .NET 10 LTS to 2028-11-14. Microsoft ended .NET 6 LTS support on 2024-11-12. Hub lineage 2025-06-15 targets net8.0, past support at the 2026-12-15 baseline date. Rental lineage 2024-06-29 targets net6.0, past support since 2024-11-12, with a netstandard2.0 model library and a net8.0 interop placeholder per ADR-016.

Writers draw three migration duties from the dates:

1. The migration tool runs on the .NET 10 LTS target runtime under ADR-016 Option A, status Proposed. A7 records a per-library compatibility list for retained prior code, with net6.0 items apart from net8.0 items, per the ADR-016 follow-up. Sponsor approval for ADR-016 reads Unknown. DEC-P00-03 carries the sponsor decision request.
2. A transform that reuses rental lineage code crosses two LTS steps: net6.0 to net8.0 to .NET 10. A7 budgets a compatibility pass per reused library. A module with zero retained code carries a build-only cost on the target runtime.
3. A legacy store stays in read service during expand and backfill. The operator records a support risk note per legacy store with an expired runtime, with an owner and a review date. The risk note states an upgrade or retirement date per store. A risk note with zero date blocks the contract phase for that store.

Rollback duties per phase:

| Phase at failure | Rollback action | Owner |
|---|---|---|
| Expand | Drop target tables in the test or staging scope. Legacy stores carry zero change. | A7 with A9 review |
| Backfill | Delete target rows under the migration batch identity. Source rows stay intact. A batch delete writes a batch record with tenant scope and row count. | A7 |
| Verify | Hold cutover. Remediate quarantine rows and rerun gates. Target rows stay in a non-live schema. | A9 with the module owner |
| Cutover, before contract | Point reads and writes back at legacy stores under the cutover record. Reconcile target writes made after cutover through compensating records per module rules. Writers edit zero custody event. | A9 with A7; A13 reviews personal data records in the rollback set |
| After contract | Rollback needs a backup restore under Section 4 plus a re-migration plan. A13 approves a restore that reintroduces personal data past a deletion duty under Section 4.3. | A9 with A13 and the release approver role, identity Unknown |

## 3. Tenant export and offboarding

### 3.1 Scope and entry conditions

PROC-13 in the domain model states the offboarding completion proof: verified export plus retention checks before deletion. BR-25 scopes each export to one tenant. BR-21, BR-22, and BR-26 block deletion under retention schedule and legal hold, with period values Unknown pending the A13 retention schedule in the sibling retention document (DATA-RETENTION).

Entry conditions for a tenant export:

1. The tenant record sits in an offboarding state under AGG-01. Suspension apart from offboarding keeps export duties in a read-only posture with a recorded reason.
2. Each live assignment and each open custody chain carries a disposition record: completed, transferred to a named receiver inside the tenant scope, or held under a legal hold with a hold reference. An open chain with zero disposition blocks export sign-off.
3. A13 records a retention and legal hold position per data class for the tenant. A class under hold exports under hold, with the hold reference in the bundle manifest.

### 3.2 Bundle contents per data class

The sibling classification document (DATA-CLASS) owns data class labels, owners, and access rules. Table 3 uses descriptive class names in words. A9 maps each descriptive name to a DATA-CLASS label at the Phase 08 gate and records the mapping in the export manifest template. A class with zero DATA-CLASS label receives a label from A13 before an export job runs for that class.

| Data class in words | Bundle contents |
|---|---|
| Tenant and member records | Tenant record, member records, role grants, configuration values, terms references, language references |
| Personal data on holders and recipients | Holder references, contact values on record, survey responses, notification receiver lists. Secret values stay out of the bundle under Section 2.6. |
| Credentials | Credential records with type, scope, status, and expiry. Secret values move under the Section 2.6 ruling for the credential type, or the bundle records a re-enrolment note per credential. |
| Facility and device records | Facility, zone, bank, compartment, device binding, firmware and protocol versions, capability profile references |
| Assignment and transaction records | Assignment records, reservation records, rental agreements, metering session references, parcel deposit and pickup records |
| Custody chains | Parcel, key, IT asset, and evidence custody records with the full event chain in append order, per BR-11 and BR-22 |
| Financial records | Billing account, metering records, invoices, payment records, credit and refund records, plan references with version |
| Operational telemetry | Telemetry rows and hardware observation records in the retained window for the tenant |
| Notifications and logs | Dispatch records, delivery attempts, audit records, and security logs scoped to the tenant |
| Media | Transaction images, media files, and document files linked from migrated records, with file references resolved inside the bundle |

### 3.3 Bundle format: Proposed position

Writers propose a structured dump plus media files plus a custody chain export in one bundle. A bundle carries four parts:

1. A manifest file in a text format with tenant identity, export time, schema version, class list, row count per class, file list, and a checksum per file. A checksum algorithm value reads Proposed pending an A12 ruling.
2. A structured data dump per class in a documented open format with a schema description file. Dump format reads Unknown pending the Phase 09 contract work and the deployment mode decision under DEC-P00-03.
3. Media files in a folder tree keyed by record identity, with the manifest mapping each file to a source record.
4. A custody chain export per custody item: item identity, chain events in append order, source timestamps, platform receipt timestamps where recorded, and receiver references. An evidence chain export carries the full chain with zero event edited, per BR-22.

A bundle carries zero secret value past the Section 2.6 ruling. A bundle carries zero record from a foreign tenant. A cross-tenant record in a bundle fails the export gate and writes a security audit record.

An export job writes a log record with actor, time, scope, and format, per APP-OFFLINE Section 6. An interrupted export holds at the last recorded record and resumes from that record. Each exported custody record holds on record past an interruption.

### 3.4 Deletion after export: verification duty

Deletion starts after export verification passes. Verification covers five checks:

1. Count check: a count per class in the bundle equals a count per class in the source scope at export time, with quarantine and hold counts named.
2. Checksum check: each bundle file checksum matches the manifest.
3. Chain check: each custody chain in the bundle preserves append order and event count from the source scope, per Section 2.4.
4. Restore check: the team restores the bundle into an isolated test scope and runs a read query per class. Section 4.2 states the isolated restore duty.
5. Retention check: A13 records a retention and legal hold position per class. A class under legal hold stays out of the deletion set until hold clearance plus retention authorization lands. A class past its schedule permission date enters the deletion set only after verified export, hold check, and per-class disposal record.

A deletion job deletes per tenant scope across transactional tables, telemetry stores, queues, caches, search indexes, object storage, and export staging areas. DATA-ARCH lists each store. A store with zero tenant scope rule blocks the deletion job until A9 records a scope rule or an exclusion with a reason.

Deletion proof records a zero-count query result per store per class, the job identity, the actor, and the time. A13 receives the deletion proof record.

Backup copies carry tenant data past a deletion job until backup expiry. Section 4.3 states the restore re-delete duty. DATA-RETENTION owns backup lag values and expiry rules. This document sets zero backup lag value.

## 4. Backup and restore impacts

### 4.1 Proposed backup position

Writers propose PostgreSQL point-in-time recovery (PITR) for transactional tables, with a backup schedule from the deployment decision under DEC-P00-03. PITR tooling, retention window, and encryption values read Unknown. Deployment mode reads Proposed under DEC-P00-03 and contradiction C-06 in the decision log pointer. A self-hosted deployment carries PITR duties on operator-run tooling. A cloud deployment carries PITR duties under a provider record with a named service and region. Writers record zero provider name in this document.

Backup artifacts inherit tenant scope from source records under BR-25. A backup manifest lists tenant identities in scope, backup time, and database identity. A restore job reads the manifest before a restore starts.

Recovery time objective (RTO) and recovery point objective (RPO) values read Unknown. Phase 13 operations work owns RTO and RPO values with A15 and A16 input at the Phase 13 gate. Phase 13 entry also carries deployment mode evidence under DEC-P00-03. A restore test in Section 4.2 records an observed recovery duration per test, with zero target value claimed.

### 4.2 Restore-to-isolated-tenant test duty

A restore test runs in an isolated environment apart from production stores. The test duty covers four steps:

1. Restore a backup or a tenant export bundle into the isolated environment with a test tenant identity. Production tenant identities stay out of the test scope.
2. Run a tenant isolation negative test: a query under the test tenant identity returns zero production tenant records, and a query under a foreign test identity returns zero test tenant records. AC-CAT negative test criteria from Phase 07 input govern the test assertions at Phase 12 test mapping.
3. Run a count reconciliation per class against the backup manifest or bundle manifest.
4. Record duration, row counts, and test result per class. A failed negative test blocks a production restore for the same backup class until A9 records a remediation.

A custody chain restore test adds a chain continuity check per Section 2.4 on restored chains.

### 4.3 Restore after tenant deletion: re-delete duty

A restore can reintroduce records of a deleted tenant from a backup taken before deletion. The restore operator carries a re-delete duty:

1. Before a production restore, the operator checks the deletion proof registry for tenant identities with a completed deletion after the backup time.
2. A restore scope covering a deleted tenant excludes that tenant identity, or the operator reapplies the deletion job to the restored tenant scope after the restore and records a new deletion proof.
3. A restored tenant scope with a pending re-delete job stays offline to tenant users until the re-delete proof records.
4. A13 reviews a restore record covering a deleted tenant and records a disposition per data class under DATA-RETENTION.

A backup expiry purge and a legal hold over a backup copy follow DATA-RETENTION. This document sets zero expiry value.

### 4.4 Migration interaction with backup

A backup taken before a module contract step stays available through the rollback window in Section 2.7. A module contract record names the backup identity in scope. A restore test under Section 4.2 passes for that backup identity before contract approval. A13 reviews the backup scope for personal data classes.

## 5. Acceptance gates per roadmap wave

Writers tie migration gates to the four delivery waves in the [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) Section 4. Wave 1 Foundation covers MOD-01 to MOD-04. Wave 2 MVP verticals covers MOD-05 to MOD-08. Wave 3 Enterprise covers MOD-09 to MOD-12. Wave 4 Monetization covers MOD-13, MOD-15, and MOD-14 in that wave order. A wave gate passes on recorded evidence. A status label with zero evidence passes zero gate.

| Wave | Modules in scope | Migration gate evidence |
|---|---|---|
| Wave 1: Foundation | MOD-01 Tenants; MOD-02 Facilities; MOD-03 Assignment Engine; MOD-04 Access Credentials | Inventory record per legacy terminal and location with a tenant assignment approver. G-MIG-01, G-MIG-02, G-MIG-04, and G-MIG-07 pass per tenant in scope. Tenant isolation negative tests record results on migrated records. A7 records the ADR-016 compatibility list for net6.0 and net8.0 items in the migrated set. DEC-P00-03 deployment and runtime decisions record or the wave entry gate E1 stays open per the strategy document. |
| Wave 2: MVP verticals | MOD-05 Parcels; MOD-06 IT Assets; MOD-07 Evidence; MOD-08 Keys | G-MIG-03 chain verification passes per vertical. G-MIG-08 queue reconciliation passes with zero queued entry in a sending state at cutover. Custody chain export test passes on restored chains under Section 4.2. A13 records a retention position per vertical class before an evidence module contract step. |
| Wave 3: Enterprise | MOD-09 Rentals; MOD-10 Billing; MOD-11 Maintenance; MOD-12 Notifications | G-MIG-07 count and sum checks pass per currency and period for billing classes. Metering records reconcile from confirmed start to confirmed end per BR-24 on migrated agreements. Contested interval from payment bind to confirmed first access carries the COM-METER §5 tension flag; charge treatment UNKNOWN pending the Finance Lead ruling. A payment record with zero provider confirmation migrates as pending, with a count in the gate report. |
| Wave 4: Monetization | MOD-13 Identity and Users; MOD-15 Pricing Plans; MOD-14 Integrations | Identity migration completes under an A12 ruling for authentication records. Pricing catalogue migration preserves platform scope with versioned tenant references. Integration endpoint migration records zero endpoint secret in a transform log under G-MIG-06. SSO checks record results where a story claims the behaviour, per the strategy wave exit criteria. |

Standing gates per wave from the strategy document apply to migration work: Gate E1 records deployment mode, runtime version, and compliance applicability before a release candidate counts as releasable. Gate X1 records command, environment, and result per test run. Gate X2 records human review of security-relevant changes. Release approver identity reads Unknown at issue.

A module contract step in Section 2.3 needs the wave gate evidence for the wave holding the module, plus the module gate report from Section 2.5. A wave gate with a blocked module records the block and the remediation owner.

## 6. Open values and unknowns

| Item | Status | Owner |
|---|---|---|
| Live row counts per tenant, per store, and per legacy tree | Unknown until an inventory run under Section 2.1 records counts with a query and a date | A9 with A7 |
| Tenant assignment per legacy terminal or location | Unknown until an operator records an assignment with an approver per row | Operations Lead function with A9 review |
| RTO and RPO values | Unknown | Phase 13 operations gate, A15 with A16 input |
| PITR tooling, backup window, encryption, and backup expiry values | Unknown, in DATA-RETENTION and the deployment decision under DEC-P00-03 | A13 with A16 |
| Custody chain tamper-evidence mechanism and checksum algorithm | Unknown | A12 with A9 |
| Password hash upgrade path, card value handling, and biometric template storage | Unknown | A12; A13 for biometric storage |
| Bundle dump format and media store location | Unknown pending Phase 09 contracts and DATA-ARCH store inventory | A9 with A11 |
| Data class labels for export bundle mapping | Unknown until DATA-CLASS issues labels | A13 with A9 |
| Retention periods per class and legal hold release rules | Unknown, in DATA-RETENTION | A13 |

## 7. Traceability and status note

Writers trace legacy entity classes and migration file counts to the [data model](../05-projects/locksys/03-architecture/data-model.md). Writers trace aggregates AGG-01 to AGG-13, physical levels, and BR-25 tenant scope to the [domain model](../03-domain/domain-model.md) and the [aggregate catalog](../03-domain/aggregates-entities-value-objects.md). Writers trace runtime dates and the net6.0 upgrade duty to [ADR-016](../05-architecture/architecture-decisions/ADR-016-runtime-lifecycle.md) and DEC-P00-03 in the [decision log pointer](../00-governance/decision-log.md). Writers trace queue, reconciliation, and export job duties to APP-OFFLINE Sections 3, 6, and 9 in the [offline and error state model](../11-application-engineering/offline-and-error-state-model.md). Writers trace wave order and standing gates E1, E2, X1, and X2 to the [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md). Writers trace Phase 07 entry constraints to the [Phase 07 handoff](../../_handoffs/PHASE-07-handoff.md).

Writers mark each rule and disposition Proposed at issue on 2026-12-15. Test evidence for this document: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A9-data-multitenancy-architect | Initial Phase 08 draft: inventory-first migration strategy, entity mapping to AGG-01 to AGG-13, expand and contract phases, data quality gates G-MIG-01 to G-MIG-08, tenant export bundle, PITR backup position, isolated restore test duty, and wave gates | Pending A7, A13, and A0 review |
