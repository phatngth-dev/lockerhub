---
id: DATA-LOGICAL
title: LockSys Logical Data Model (DATA-LOGICAL)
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

# LockSys Logical Data Model (DATA-LOGICAL)

Owner: A9-data-multitenancy-architect. Reviewers: A6-domain-module-architect, A7-dotnet-backend-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

Readers use this document to name each LockSys domain entity in words, with key fields, relations, and tenant scope per entity. Readers open the [domain model](../03-domain/domain-model.md) (DOM-MODEL) for the physical hierarchy, the relationship map, and module objects MOD-01 to MOD-15. Readers open the [aggregate catalog](../03-domain/aggregates-entities-value-objects.md) (DOM-AGG) for aggregate roots AGG-01 to AGG-13, invariants, commands, and events. Readers open the [data architecture](data-architecture.md) (DATA-ARCH) for store placement and the Activity 1 search counts behind the tenant key gap in Section 5. Readers open the baseline [data model](../05-projects/locksys/03-architecture/data-model.md) for the 10 planned platform entities and the 77 lineage entity classes. This document restates zero lineage classes.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document restates source behaviour in LockSys terms and cites zero archive paths in the body.

Checker note for parallel writers: Phase 08 writers produce sibling documents in `docs/07-data/` in the same run. Writers link sibling Phase 08 files from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and reading rules

This document states the logical model per aggregate root AGG-01 to AGG-13. Section 2 gives one entity table per aggregate. Section 3 lists referenced records outside the thirteen roots. Section 4 reconciles the entity count with the 77-entity baseline. Section 5 lists gaps where domain concepts add structure past the planned entity set and the legacy trees. Section 6 carries open values.

Five reading rules apply to each table in Section 2:

1. Entity names use domain terms from DOM-MODEL. An entity carries identity and lifecycle. A value object carries equality by value and holds zero identity. Tables list value objects in the key fields column where a reader needs the field name for reserve checks.
2. Key fields state field names in words. Field types, lengths, and null rules belong to the sibling physical data model. Writers claim zero type for a field in this document.
3. The root row carries the tenant scope key form from DOM-MODEL Section 7. Child rows state inheritance from the root. A child record holds zero scope value apart from the root value.
4. A cross-aggregate reference carries tenant scope key plus referenced identity. The relation column names the referenced aggregate. A root holds zero navigable object reference into a foreign aggregate in domain terms. The physical model owns foreign key choices.
5. Retention periods read Unknown in each table through the retention class field where a class holds one. A13 owns schedule values per ADR-024. Writers state zero period value in this document.

Writers mark the full logical model Proposed. The tracked repository holds zero product implementation evidence at the baseline commit in the front matter. Legacy search counts in Section 5 carry Verified status through DATA-ARCH Table 3.

## 2. Logical model per aggregate

### 2.1 AGG-01 Tenant

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| Tenant (root) | Tenant identity; tenant slug; tenant status; name; branding profile; feature flag set; service level parameters; subscription plan reference | Parent of tenant member and role grant. Referenced by each other root with tenant scope key plus root identity. | Tenant identity as scope. Slug uniqueness check runs at platform scope at creation. |
| Tenant member | Member identity; tenant reference; user account reference; membership status | Child of Tenant. Holder reference source for credentials and assignments. | Inherited from Tenant root. |
| Role grant | Grant identity; tenant reference; member reference; role reference | Child of Tenant. Grants a role to one member in tenant scope. | Inherited from Tenant root. |

### 2.2 AGG-02 Facility

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| Facility (root) | Facility identity; tenant scope key; name; address and geolocation; accessibility flag and facility count | Parent of zone. Referenced by device binding and work orders with scope key plus identity. | Tenant scope key on the root. |
| Zone | Zone identity; facility reference; name; assignment acceptance state | Child of Facility. Parent of bank. | Inherited from Facility root. |
| Bank | Bank identity; zone reference; name; hardware vendor reference where recorded | Child of Zone. Parent of compartment. Bound to one controller at a time through AGG-11. | Inherited from Facility root. |
| Compartment | Compartment identity; bank reference; unit reference; size class; security level; charging capability; readiness state | Child of Bank. Referenced by assignment, custody, rental, and work order records with scope key plus identity. | Inherited from Facility root. |
| Door record | Door identity; compartment reference; door reporting support entry | Child of compartment registration in AGG-02. Door state observations enter AGG-11. | Inherited from Facility root. |
| Sensor support record | Sensor support identity; compartment reference; occupancy support entry; tamper support entry; charging reporting entry | Child of compartment registration in AGG-02. Threshold readings enter the telemetry stream in Section 3. | Inherited from Facility root. |

Support entries for door reporting, occupancy sensing, tamper sensing, and battery reporting carry Unknown status per manufacturer model and firmware version. A10 owns device profile records per PROC-03.

### 2.3 AGG-03 CompartmentAssignment

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| CompartmentAssignment (root) | Assignment identity; tenant scope key; compartment reference; holder or item referral reference; assignment mode; hold window; assignment state | Links one compartment to one holder or item referral. Referenced by custody and rental roots with scope key plus identity. | Tenant scope key on the root. Compartment and holder references carry matching scope keys. |
| Reservation | Reservation identity; assignment reference; compartment reference; term window start; term window end | Child of the assignment root. Converts to an assignment at window start or lapses at window end. Opens zero doors. | Inherited from assignment root. |
| Assignment override record | Override identity; source assignment reference; replacement assignment reference; override reason; actor reference; time | Child of the assignment root. Records the override pair with the source release. | Inherited from assignment root. |

### 2.4 AGG-04 Credential

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| Credential (root) | Credential identity; tenant scope key; holder reference; credential type; credential scope; expiry time or use limit; failure counter value; credential state | Child holder records enter through AGG-01 member or external holder reference. Validated against an assignment in AGG-03 before a door command enters AGG-11. | Tenant scope key on the root. Holder and compartment references carry matching scope keys. |
| Presentation attempt record | Attempt identity; credential reference; compartment reference; presentation time; validation result; rejection reason where recorded | Child of Credential. Records each presentation with the counter effect. | Inherited from Credential root. |
| Lockout record | Lockout identity; credential reference; failure count at trigger; lockout start time; lockout end time or revocation marker | Child of Credential. Five failures trigger a 30 minute lockout and ten failures trigger revocation under BR-15. | Inherited from Credential root. |
| Guest pass scope record | Guest pass identity; credential reference; host reference; single compartment reference; duration window | Child of Credential. Limits use to one compartment for a stated duration. | Inherited from Credential root. |

### 2.5 AGG-05 ParcelCustody

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| ParcelCustody (root) | Parcel custody identity; tenant scope key; assignment reference; compartment reference; sender reference; recipient reference; custody state; hold window | Referenced assignment comes from AGG-03. Deposit and pickup completion rest on AGG-11 observations. | Tenant scope key on the root. Sender, recipient, and compartment references carry matching scope keys. External holder references carry the root scope. |
| Deposit record | Deposit identity; parcel custody reference; compartment reference; confirmed deposit time; door and occupancy observation references | Child of ParcelCustody. Starts custody on confirmed deposit. | Inherited from ParcelCustody root. |
| Pickup record | Pickup identity; parcel custody reference; compartment reference; confirmed pickup time; door and occupancy observation references | Child of ParcelCustody. Completes custody on confirmed retrieval. | Inherited from ParcelCustody root. |
| Return-to-sender record | Return identity; parcel custody reference; compartment reference; confirmed return time; observation references | Child of ParcelCustody. Alternate completion path after deposit. | Inherited from ParcelCustody root. |
| Overdue record | Overdue identity; parcel custody reference; overdue trigger time; reminder dispatch reference where issued | Child of ParcelCustody. Hold, reminder, grace, and auto-return timing values stay tenant configured. | Inherited from ParcelCustody root. |

### 2.6 AGG-06 RentalAgreement

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| RentalAgreement (root) | Agreement identity; tenant scope key; holder reference; compartment reference; rental mode; term window; agreement state | Starts on confirmed access under an AGG-03 assignment. Hands metering to AGG-12. | Tenant scope key on the root. Holder and compartment references carry matching scope keys. |
| Extension record | Extension identity; agreement reference; extended term window; actor reference; time | Child of RentalAgreement. | Inherited from RentalAgreement root. |
| Renewal record | Renewal identity; agreement reference; renewal term window; renewal terms reference | Child of RentalAgreement. | Inherited from RentalAgreement root. |
| Metering session record | Session identity; agreement reference; confirmed start reference; confirmed end reference; billing handover reference | Child of RentalAgreement. Source for rental metering in AGG-12. | Inherited from RentalAgreement root. |

### 2.7 AGG-07 KeyCustody

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| KeyCustody (root) | Key custody identity; tenant scope key; key identity; radio-frequency tag identity where fitted; custody state | One record per key. Checkout and return records hang from the root. | Tenant scope key on the root. Holder and compartment references carry matching scope keys. |
| Checkout record | Checkout identity; key custody reference; holder reference; issue time; return due window | Child of KeyCustody. Starts the open checkout for the key. | Inherited from KeyCustody root. |
| Return record | Return identity; key custody reference; holder reference; return time | Child of KeyCustody. Ends the open checkout on recorded return. | Inherited from KeyCustody root. |
| Bulk checkout group reference record | Group identity; tenant scope key; checkout references; group actor reference; group time | Groups one event per key under a bulk checkout action. | Tenant scope key on the group record, matched to each key root. |
| Custody dispute record | Dispute identity; key custody reference; dispute marker; actor reference; time; resolution reference | Child of KeyCustody. Freezes transfer for the key under dispute. | Inherited from KeyCustody root. |

### 2.8 AGG-08 ITAssetCustody

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| ITAssetCustody (root) | Asset custody identity; tenant scope key; serial identity; asset category; custody state | One record per asset. Checkout and check-in records hang from the root. | Tenant scope key on the root. Holder and compartment references carry matching scope keys. |
| Checkout record | Checkout identity; asset custody reference; holder reference; issue time; condition result; battery result; charging need marker | Child of ITAssetCustody. Starts custody on recorded checkout. | Inherited from ITAssetCustody root. |
| Check-in record | Check-in identity; asset custody reference; holder reference; return time; condition validation result; fault marker where recorded | Child of ITAssetCustody. Completes custody on recorded check-in with condition validation. | Inherited from ITAssetCustody root. |

### 2.9 AGG-09 EvidenceItem

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| EvidenceItem (root) | Evidence identity; tenant scope key; case number; item description; security level requirement; clearance reference; seal condition; retention class; item state | Parent of the custody event chain. Storage compartment comes from AGG-03 with scope key plus identity. | Tenant scope key on the root. Custodian and receiver references carry matching scope keys. |
| Custody event | Event identity; evidence reference; event kind; actor reference; receiver reference where the event carries one; event time; sequence position; signature and tamper-evidence reference | Append-only child of EvidenceItem. Registration starts the chain. Zero role edits a logged event. | Inherited from EvidenceItem root. |
| Legal hold record | Hold identity; evidence reference; hold marker; placing actor reference; placement time; release reference where recorded | Child of EvidenceItem. Blocks deletion and disposal while the hold stands. | Inherited from EvidenceItem root. |
| Export record | Export identity; evidence reference; chain reference; exporter reference; export time; object reference | Child of EvidenceItem. Logs each custody chain export until the retention schedule authorises disposal. | Inherited from EvidenceItem root. Export crosses the tenant boundary as a logged record. |
| Custody dispute record | Dispute identity; evidence reference; dispute marker; actor reference; time; resolution reference | Child of EvidenceItem. Freezes transfer under dispute. | Inherited from EvidenceItem root. |

### 2.10 AGG-10 MaintenanceWorkOrder

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| MaintenanceWorkOrder (root) | Work order identity; tenant scope key; facility reference; bank, compartment, or device reference where the fault carries one; priority; fault source; schedule window; order state | Opens maintenance state on the affected compartment through an AGG-02 signal. Returns the compartment after verified test readings. | Tenant scope key on the root. Facility and device references carry matching scope keys. |
| Technician assignment record | Assignment identity; work order reference; technician reference; assignment time; release time where recorded | Child of MaintenanceWorkOrder. One assignment stands at a time. | Inherited from MaintenanceWorkOrder root. |
| Parts reservation record | Reservation identity; work order reference; parts inventory reference; reservation state | Child of MaintenanceWorkOrder. A parts shortage holds the order. | Inherited from MaintenanceWorkOrder root. Inventory reference carries the root scope. |
| Repair record | Repair identity; work order reference; repair outcome; test readings reference; verification result | Child of MaintenanceWorkOrder. One or more records precede closure. | Inherited from MaintenanceWorkOrder root. |
| Preventive schedule record | Schedule identity; tenant scope key; facility or device reference; calendar or usage counter rule; next due marker | Generates preventive work orders per schedule rule. | Tenant scope key on the schedule record, matched to the facility reference. |

### 2.11 AGG-11 Device

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| Device (root) | Device identity; device role (controller, gateway, or reader); manufacturer model reference; firmware version; protocol version; capability profile | Binds to one bank at a time as controller. Bound to one tenant and one facility at acceptance. | Platform scope in staging state. Tenant scope key from binding forward. |
| Binding record | Binding identity; device reference; tenant scope key; facility reference; bank reference; binding time; unbinding marker where recorded | Child of Device. One controller binds one bank at a time. Assignment enablement follows acceptance. | Tenant scope key enters at binding. Staging fields before binding carry platform scope. |
| Provisioning test record | Test identity; device reference; test command reference; hardware confirmation reference; result; time | Child of Device. Records the provisioning test at registration. | Platform scope before acceptance. Tenant scope from acceptance forward. |
| Door command | Command identity; correlation identity; device reference; compartment reference; tenant scope key; issue time; expiry time; acknowledgement state; observation reference where received | Child of Device. One correlation identity per command. A duplicate identity receives zero duplicate actuation. | Tenant scope key from the bound device. Compartment reference carries a matching key. |
| Hardware observation record | Observation identity; device reference; compartment reference; observation kind (door state, occupancy, tamper); observed value; device time; platform received time | Child of Device. Completion evidence for AGG-03, AGG-05, AGG-06, AGG-07, AGG-08, and AGG-09 steps. | Tenant scope key from the bound device. |
| Emergency opening record | Opening identity; device reference; compartment reference; authorizer reference; reason; door state before; door state after; second person reference where the applicable rule requires one; time | Child of Device. Records the opening with authorizer and reason ahead of actuation. | Tenant scope key from the bound device. |

Capability profile entries for door reporting, occupancy sensing, tamper sensing, battery reporting, and controller expiry checks carry Unknown status per model where unsupported. A10 owns profile records. Device staging scope and the second person field carry open status in Section 6.

### 2.12 AGG-12 BillingAccount

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| BillingAccount (root) | Billing account identity; tenant scope key; plan reference with version; account state; billing period reference | One account per tenant subscription account. Metering source from AGG-06 arrives with scope key plus identity. | Tenant scope key on the root. Plan catalogue entries arrive as platform-scoped versioned references. |
| Metering record | Metering identity; billing account reference; metering kind (subscription or rental usage); period reference; confirmed start reference; confirmed end reference; amount basis reference | Child of BillingAccount. Subscription metering and rental usage metering hold separate record names and accounts. | Inherited from BillingAccount root. |
| Invoice record | Invoice identity; billing account reference; billing period; charge amount; currency; invoice state | Child of BillingAccount. | Inherited from BillingAccount root. |
| Payment record | Payment identity; billing account reference; invoice reference where issued; provider payment reference; provider confirmation time; settlement state | Child of BillingAccount. Settlement completes on provider confirmation with duplicate callback deduplication on the provider reference. | Inherited from BillingAccount root. |
| Credit or refund record | Credit identity; billing account reference; invoice or charge reference; amount; currency; approval reference; time | Child of BillingAccount. Carries an approval record. | Inherited from BillingAccount root. |
| Renter charge reference record | Charge reference identity; billing account reference; agreement reference; amount basis reference; state | Child of BillingAccount. Holds the renter charge line apart from subscription metering. | Inherited from BillingAccount root, with the agreement reference carrying a matching key. |

### 2.13 AGG-13 NotificationDispatch

| Entity | Key fields in words | Relation | Tenant scope |
|---|---|---|---|
| NotificationDispatch (root) | Dispatch identity; tenant scope key; recipient reference; source reference (aggregate type plus identity); template key; channel | One dispatch per source event, recipient, and template. Follows a confirmed source event. | Tenant scope key on the root. Recipient and source references carry matching scope keys. |
| Delivery attempt record | Attempt identity; dispatch reference; channel; attempt time; provider confirmation reference; delivery state | Child of NotificationDispatch. Delivery completes on provider confirmation. | Inherited from NotificationDispatch root. |

## 3. Referenced records outside the thirteen roots

Table 1 lists six record classes DOM-AGG Section 5 places outside AGG-01 to AGG-13. Each class enters a root as a contained record, a referenced record, or an observation store. A placement introduces zero new aggregate root in this model.

| Record class | Logical home | Tenant scope |
|---|---|---|
| User account, authentication result, and multi-factor state | Contained member and role records in AGG-01. Authentication results enter AGG-04 presentation attempts as validated references. Session termination on credential revocation runs as an AGG-04 effect. | One tenant scope per member record. |
| Pricing plan catalogue, plan version, and rental tariff | Referenced record. AGG-06 and AGG-12 store plan reference with version. | Platform scope. Tenant aggregates consume a versioned reference. |
| Integration endpoint, webhook subscription, and external event mapping | Referenced record. AGG-12 payment webhooks and AGG-13 webhook channel store endpoint references. | Tenant scope travels with the referencing dispatch or account record. Endpoint credentials carry Unknown status pending the integrations design. |
| Parts inventory | Referenced record. AGG-10 parts reservations store inventory references. | Tenant scope travels with the work order root. Ledger ownership carries Unknown status. |
| Telemetry stream record | Observation store referenced by AGG-11 threshold rules. Planned telemetry records carry device identity and tenant identity columns in the baseline data model. | Tenant scope key per row. High-volume appends stay outside root child records. |
| Platform audit trail record | Append-only observation store per tenant, apart from custody chains in AGG-05 to AGG-09. | Tenant scope key per row. Custody chains stay inside vertical roots with vertical append rules. |

## 4. Entity count reconciliation with the 77-entity baseline

Writers reconcile counts in Table 2 preferring named sets over arithmetic on unlike sets. The baseline [data model](../05-projects/locksys/03-architecture/data-model.md) Section 3.1 lists 10 planned platform entities. Baseline Section 5 lists 77 lineage entity classes: 41 hub lineage classes dated 2025-06-15 and 36 rental lineage classes dated 2024-06-29. Baseline Section 5 marks lineage rows Implemented at class level with type detail Unknown for rows outside the sampled files. Writers claim zero equivalence between a lineage class and a domain entity in Section 2. DOM-MODEL Section 1 states the same rule.

| Set | Count | Contents |
|---|---|---|
| Baseline planned platform entities | 10 | Tenants, sites, zones, locker banks, locker units, users, credentials, assignments, telemetry, and audit logs. Status Proposed in the baseline. |
| Baseline lineage entity classes | 77 | 41 hub lineage classes and 36 rental lineage classes. Status Implemented at class level in the baseline. Writers restate zero classes in this document. |
| Domain entities in Section 2 | 57 | Root and child entity records inside AGG-01 to AGG-13, counted from DOM-AGG Section 2. Value objects excluded. Referenced records in Section 3 excluded. |
| Referenced record classes in Section 3 | 6 | Classes outside the thirteen roots, counted in Table 1 rows. |

Writers count the 57 domain entities as follows: AGG-01 carries 3, AGG-02 carries 6, AGG-03 carries 3, AGG-04 carries 4, AGG-05 carries 5, AGG-06 carries 4, AGG-07 carries 5, AGG-08 carries 3, AGG-09 carries 5, AGG-10 carries 5, AGG-11 carries 6, AGG-12 carries 6, and AGG-13 carries 2. The sum is 57.

Table 3 maps each planned platform entity to a logical home in words. A map row states conceptual correspondence for navigation. A map row claims zero class equivalence.

| Planned entity in the baseline | Logical home in this model |
|---|---|
| Tenants | Tenant root in AGG-01, with member and role grant children. |
| Sites | Facility root in AGG-02. |
| Zones | Zone child in AGG-02. |
| Locker banks | Bank child in AGG-02. |
| Locker units | Compartment child in AGG-02, with door and sensor support children. |
| Users | Tenant member in AGG-01 plus the user account reference in Section 3. |
| Credentials | Credential root in AGG-04, with attempt, lockout, and guest pass children. |
| Assignments | CompartmentAssignment root in AGG-03, with reservation and override children. |
| Telemetry | Hardware observation records in AGG-11 plus the telemetry stream record in Section 3. |
| Audit logs | Platform audit trail record in Section 3, apart from custody chains in AGG-05 to AGG-09. |

Writers warn readers against a subtraction reading of Table 2. The 57 domain entities and the 77 lineage classes count unlike sets with unlike granularity. A lineage class can cover a cross-vertical transaction shape DOM-AGG splits across AGG-05 to AGG-09. A domain child record can have zero lineage class counterpart. Section 5 lists each structural addition by name.

## 5. Gap list

Table 4 lists concepts the domain model adds past the planned entity set and past the legacy trees. Gap rows 1 to 14 restate DOM-MODEL Section 8 in data terms. Row 15 carries the verified legacy tenant key result from DATA-ARCH Table 3.

| # | Domain addition past the planned set and legacy trees | Gap evidence |
|---|---|---|
| 1 | Device aggregate with controller, gateway, and reader roles, binding record, firmware and protocol versions, and capability profile | The planned set carries a device identity column on telemetry with zero foreign key to a device record and zero planned device entity. |
| 2 | Door, lock, and sensor support records per compartment | The planned compartment record carries size and status fields. Door reporting, occupancy sensing, tamper sensing, and actuator behaviour sit outside the planned fields. |
| 3 | Security level, charging capability, and accessibility count per compartment and facility | The planned zone record carries one accessibility flag. The planned compartment record carries zero security level and zero charging capability fields. |
| 4 | Reservation as a record apart from assignment | The planned assignment record carries one mode field and one hold expiry field for reservation, assignment, and occupancy claims. |
| 5 | Door command record with correlation identity, expiry, acknowledgement state, and observation linkage | Zero planned command record exists. Command logs appear in lineage classes. |
| 6 | Hardware observation record for door state, occupancy, and tamper, with device time and platform received time | Zero planned observation entity exists. The planned telemetry record carries metric type and value with zero door state semantics. |
| 7 | Per-vertical custody records for parcel, key, IT asset, and evidence, with an evidence custody event chain | The planned set carries assignments and a generic audit record. Zero vertical item records exist in the planned set. BR-06 requires separate lifecycles per vertical. |
| 8 | Credential scope, holder binding, use limit, failure counter, lockout record, and guest pass scope record | The planned credential record carries type, value, status, and expiry fields. Holder scope, guest single-compartment scope, and counter rules sit outside the planned fields. |
| 9 | Rental agreement with term, extension, renewal, and metering session records | Zero planned rental agreement entity exists. The planned assignment mode covers stay allocation with zero term or renewal semantics. |
| 10 | Billing account, metering, invoice, payment, and credit or refund records apart from the tenant plan field | The planned tenant record carries one subscription plan field. Zero billing account, invoice, or payment entities exist in the planned set. |
| 11 | Maintenance work order with technician assignment, parts reservation, repair record, and return-to-service verification | Zero planned maintenance entity exists. |
| 12 | Notification dispatch with template reference, channel, delivery attempt, and provider confirmation | Zero planned notification entity exists. Lineage classes carry notification log concepts. |
| 13 | Legal hold record and retention class per custody record, with disposal blocked under hold | The planned audit record carries an immutability comment and zero retention period. Legal hold semantics sit outside the planned set. |
| 14 | Emergency opening record with authorizer, reason, and door state before and after | Zero planned emergency record exists. |
| 15 | Tenant scope key on each aggregate root and child record, with matching keys on cross-aggregate references | Verified search result: zero TenantId or tenant_id files in each of the four legacy trees, zero ROW LEVEL SECURITY files, and zero CREATE POLICY files per DATA-ARCH Table 3. The planned set carries tenant_id on a subset of planned entities. Writers carry the target key as Proposed per ADR-021. |

Writers trace rows 1 to 14 to DOM-MODEL Table 6 for process and rule sources PROC-02 to PROC-13 and BR-01 to BR-26. Writers trace row 15 to DATA-ARCH Section 4 with patterns and counts stated there.

## 6. Open values and traceability

| Item | Status | Owner for the decision |
|---|---|---|
| Retention period per data class and legal hold authority | Unknown periods | A13-privacy-compliance-specialist |
| Door reporting, occupancy, tamper, and battery reporting per model and firmware | Unknown per model | A10-iot-hardware-architect through device profile records |
| Offline credential acceptance limit | Unknown, fail-closed default in AGG-04 | A13 with Security Engineer |
| Emergency dual control scope | Contradictory across BR-23 and PROC-11 | Information Security Lead with Security Engineer |
| Parcel hold, reminder, grace, and auto-return timing values | Contradictory values in source processes, tenant configured in AGG-05 | Domain Expert with Product Manager |
| Device staging scope entry rule at binding | Proposed in DOM-MODEL Section 7 | A9 confirms at gate review with A6 |
| Parts inventory ledger ownership | Unknown | A9 with A6 at physical model gate |
| Integration endpoint credentials and signing rules | Unknown | A11-messaging-integration-architect in Phase 09 contracts |
| Biometric template storage location | Unknown | A13-privacy-compliance-specialist |
| Field types, lengths, and null rules for each key field | Proposed in the sibling physical data model | A9 with A7-dotnet-backend-architect review |

Writers trace AGG-01 to PROC-01 and PROC-13, AGG-02 to PROC-02, AGG-03 to PROC-04 and PROC-06, AGG-04 to PROC-09, AGG-05 to PROC-04, PROC-05, and PROC-08, AGG-06 to PROC-06, AGG-07 and AGG-08 to PROC-07 and PROC-08, AGG-09 to PROC-07 and PROC-11, AGG-10 to PROC-10, AGG-11 to PROC-03 and PROC-11, AGG-12 to PROC-12, and AGG-13 to PROC-04, PROC-05, PROC-11, and PROC-12 in the [business process catalog](../02-business-analysis/business-process-catalog.md). Writers trace tenant scope keys to DOM-MODEL Section 7. Writers trace planned entities and lineage classes to the baseline [data model](../05-projects/locksys/03-architecture/data-model.md). Writers trace store placement and search counts to DATA-ARCH.

Writers mark the logical model Proposed. Test evidence for this model: zero. Product implementation evidence in the tracked repository: zero.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A9-data-multitenancy-architect | Initial Phase 08 logical data model DATA-LOGICAL | Pending A6, A7, and A0 review |
