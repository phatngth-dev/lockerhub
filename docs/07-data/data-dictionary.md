---
id: DATA-DICT
title: LockSys Data Dictionary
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
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Data Dictionary (DATA-DICT)

Owner: A9-data-multitenancy-architect. Privacy input: A13-privacy-compliance-specialist. Reviewers: A13-privacy-compliance-specialist, A7-dotnet-backend-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero table, zero column, and zero constraint as existing product artifacts. The tracked repository holds zero product implementation evidence at the baseline commit named in the front matter.

Checker note for parallel writers: Phase 08 writers produce sibling documents in `docs/07-data/` in the same run. Writers link sibling Phase 08 files under the file names from the Phase 08 output list. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers state source behaviour in LockSys terms in this document and cite zero archive paths in the body.

## 1. Purpose and scope

Writers define columns, tenant scope, sensitivity labels, and retention pointers for the core LockSys tables. Readers use this dictionary at schema build time and at review time for migrations, exports, and access queries.

Writers take aggregate ownership from the [aggregates catalog](../03-domain/aggregates-entities-value-objects.md) (DOM-AGG), AGG-01 to AGG-13. Writers take invariant duties from the [business invariants catalog](../03-domain/business-invariants.md) (DOM-INV), INV-01 to INV-35. Writers take baseline field names from the [baseline data model](../05-projects/locksys/03-architecture/data-model.md), Section 3.1 for planned platform entities and Section 5 for the 77 entity classes. Writers take physical rules from the [physical data model](physical-data-model.md) (DATA-PHYSICAL) in this folder. Writers take the tenant decision from [ADR-021](../05-architecture/architecture-decisions/ADR-021-multitenancy-rls.md).

Scope in: 27 dictionary entries covering 32 physical tables for tenants, facilities, assignments, credentials, custody verticals, devices, commands, events, maintenance, billing, plans, notifications, audit, and legal hold. The `custody_event` entry covers five per-vertical physical tables. The `credential` entry covers the `credential_scope` join table. Scope out: the remaining baseline entity classes and the billing account root table. Section 6 states the scope limit and the mapping pointer for the remainder.

Writers mark each row Proposed. Retention period values read Unknown in each row. The [retention deletion and legal hold](retention-deletion-and-legal-hold.md) sibling document owns period values, hold authority, and disposal gates under INV-31 and INV-32.

## 2. Reading rules and inherited columns

**Inherited columns.** Each table in Section 4 inherits the columns in Table 1 unless an entry states an exception. Per-entry tables list distinctive columns. Key codes in per-entry tables: PK forms part of the primary key, FK forms a foreign key, UQ forms each column part of a unique key named in the entry note, NN marks `NOT NULL`.

Table 1. Inherited columns.

| Column | Type | Nullable | Key and rule |
|---|---|---|---|
| `id` | `uuid` | No | PK on domain tables. Application writers generate values before insert per DATA-PHYSICAL Section 2.3. |
| `tenant_id` | `uuid` | No | FK to `tenant(id)`. Part of each parent unique key `(tenant_id, id)` for composite child keys. Exceptions: `tenant`, `plan`, and pre-binding `device` rows per Section 3. |
| `created_at` | `timestamptz` | No | Database transaction timestamp at insert. |
| `updated_at` | `timestamptz` | No | Mutable tables only. Append-only entries state the exception. |

Append-only entries use `bigint generated always as identity` for `id` and omit `updated_at`: `custody_event` tables, `credential_presentation_attempt`, `hardware_observation`, and `audit_event`. Application role grants on append-only tables follow DATA-PHYSICAL Table 1, INV-34 row, with the audit table under the same grant posture in the [audit and custody data model](audit-and-custody-data-model.md) sibling document.

**Status columns.** Each status column uses type `text` with a `CHECK` constraint. State value lists come from the domain state model documents per table. Writers list zero state value set in this dictionary.

**Sensitivity labels.** Writers assign one Proposed label per table in Section 3. The [data classification and flow](data-classification-and-flow.md) sibling document owns formal data classes. Column-level Restricted notes in Section 4 override the table label for the named column.

| Label | Meaning in this dictionary |
|---|---|
| Restricted | Secret material, authentication state, security logs, evidence chain data. Access follows the classification sibling document. |
| Confidential | Personal data, financial records, and contract terms tied to an identifiable holder. |
| Internal | Operational topology, device state, and assignment state with zero direct personal data. |
| Platform reference | Platform catalogue data with zero tenant data. |

**Tenant scope codes.** `Tenant` means a `tenant_id` column with `NOT NULL` and row-level security per DATA-PHYSICAL Section 3. `Tenant via parent` means the table carries `tenant_id` and composite foreign keys to the parent unique key. `Platform` means zero tenant column. `Platform pre-binding` means platform scope at staging with tenant scope from binding forward per DOM-AGG AGG-11.

**Retention pointer.** Section 3 carries the retention pointer per table. The pointer names the retention sibling document in each row, with the hold or expiry note for the table class. Period values read Unknown at issue per INV-32. A disposal run with zero schedule entry for a data class blocks deletion for the class.

## 3. Table summary matrix

Table 2. Core tables, tenant scope, sensitivity, and retention pointer.

| # | Table | Tenant scope | Sensitivity | Retention pointer |
|---|---|---|---|---|
| 1 | `tenant` | Platform-self: `id` forms the scope | Confidential | Retention sibling; export-first offboarding gate per BR-26 |
| 2 | `tenant_member` | Tenant | Restricted | Retention sibling; period Unknown |
| 3 | `facility` | Tenant | Internal | Retention sibling; period Unknown |
| 4 | `zone` | Tenant via parent `facility` | Internal | Retention sibling; period Unknown |
| 5 | `locker_bank` | Tenant via parent `zone` | Internal | Retention sibling; period Unknown |
| 6 | `compartment` | Tenant via parent `locker_bank` | Internal | Retention sibling; period Unknown |
| 7 | `reservation` | Tenant via parent `compartment` | Confidential | Retention sibling; period Unknown |
| 8 | `assignment` | Tenant via parent `compartment` | Confidential | Retention sibling; period Unknown |
| 9 | `credential` and `credential_scope` | Tenant via parent `compartment` | Restricted | Retention sibling; credential expiry columns mark access expiry, with retention deletion under the schedule |
| 10 | `credential_presentation_attempt` | Tenant via parent `credential` | Restricted | Retention sibling; period Unknown |
| 11 | `parcel` | Tenant via parent `assignment` | Confidential | Retention sibling; period Unknown |
| 12 | `rental_agreement` | Tenant via parent `assignment` | Confidential | Retention sibling; period Unknown |
| 13 | `key_custody` | Tenant via parent `compartment` where placed | Confidential | Retention sibling; period Unknown |
| 14 | `it_asset_custody` | Tenant via parent `compartment` where placed | Confidential | Retention sibling; period Unknown |
| 15 | `evidence_item` | Tenant | Restricted | Retention sibling; hold gate per INV-31, schedule gate per INV-32 |
| 16 | `custody_event`, five per-vertical tables | Tenant via parent custody root | Restricted for evidence events; Confidential for the other four verticals | Retention sibling; hold gate per INV-31 for evidence events |
| 17 | `device` | Platform pre-binding, then Tenant | Internal, with Restricted device credential hash column | Retention sibling; period Unknown |
| 18 | `controller_binding` | Platform staging, then Tenant via parent `locker_bank` | Internal | Retention sibling; period Unknown |
| 19 | `door_command` | Tenant via parent `device` and `compartment` | Internal, with Confidential emergency authorizer references | Retention sibling; period Unknown |
| 20 | `hardware_observation` | Tenant from binding; platform staging rows carry zero tenant until binding | Internal | Retention sibling; telemetry period Unknown per INV-32 class list |
| 21 | `domain_event` | Tenant | Confidential | Retention sibling; period Unknown |
| 22 | `maintenance_work_order` | Tenant | Internal | Retention sibling; period Unknown |
| 23 | `invoice` | Tenant | Confidential | Retention sibling; period Unknown |
| 24 | `plan` | Platform | Platform reference | Retention sibling in the platform catalogue class; period Unknown |
| 25 | `notification_dispatch` | Tenant | Confidential | Retention sibling; period Unknown |
| 26 | `audit_event` | Tenant | Restricted | Retention sibling; period Unknown |
| 27 | `legal_hold_record` | Tenant | Restricted | Retention sibling; hold records persist past retention expiry of subject rows per INV-31; subject rows dispose only after hold clearance plus retention authorization lands (RETX-03) |

## 4. Column detail per table

### 4.1 tenant

Owning aggregate AGG-01. The row identity forms the tenant scope key. Slug uniqueness runs at platform scope per DOM-AGG Section 5.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `slug` | `text` | No | UQ platform-wide. Duplicate creation follows the PROC-01 rejection path. |
| `name` | `text` | No | Tenant display name. |
| `status` | `text` | No | `CHECK` list from the tenant state model. Suspension stays apart from deletion per PROC-01. |
| `plan_id` | `uuid` | Yes | FK to `plan(id)`. Versioned plan reference per DATA-PHYSICAL Section 6. |
| `branding_profile` | `jsonb` | Yes | Allowed JSONB home per DATA-PHYSICAL Section 6. |
| `feature_flags` | `jsonb` | No | Allowed JSONB home. Zero hot query filters inside the payload. |

### 4.2 tenant_member

Owning aggregate AGG-01 with identity rules from MOD-13. Member records stay in one tenant scope per BR-25.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `identity_subject` | `text` | Yes | External identity subject reference. Unique with `tenant_id` where present. |
| `email` | `text` | No | Confidential column. Unique with `tenant_id`. |
| `display_name` | `text` | No | Personal data column under the Confidential table label rule for member rows. |
| `role_code` | `text` | No | Role grant value from the identity design. |
| `mfa_enrolled` | `boolean` | No | Authentication state column. |
| `status` | `text` | No | `CHECK` list from the identity state model. |

### 4.3 facility

Owning aggregate AGG-02. The table maps to the baseline planned `sites` entity.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `name` | `text` | No | Facility name. |
| `address_text` | `text` | Yes | Site address. |
| `latitude` | `numeric(9,6)` | Yes | Geolocation pair with `longitude`. |
| `longitude` | `numeric(9,6)` | Yes | Geolocation pair with `latitude`. |
| `status` | `text` | No | `CHECK` list from the facility state model. |

### 4.4 zone

Owning aggregate AGG-02. Parent records share one tenant scope per INV-01.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `facility_id` | `uuid` | No | FK part of composite `(tenant_id, facility_id)` to `facility`. |
| `name` | `text` | No | Zone name. |
| `ada_compliant` | `boolean` | No | Accessibility flag from the baseline planned entity. |
| `assignment_enabled` | `boolean` | No | Zone withdrawal blocks new assignments and preserves live assignments per PROC-02. |
| `status` | `text` | No | `CHECK` list from the zone state model. |

### 4.5 locker_bank

Owning aggregate AGG-02.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `zone_id` | `uuid` | No | FK part of composite `(tenant_id, zone_id)` to `zone`. |
| `name` | `text` | No | Bank name. |
| `hardware_vendor` | `text` | Yes | Vendor label from the baseline planned entity. |
| `mqtt_topic` | `text` | Yes | Topic reference. Topic naming rules live in the messaging design. |
| `status` | `text` | No | `CHECK` list from the bank state model. |

### 4.6 compartment

Owning aggregate AGG-02. Registration requires size class and security level before assignment eligibility per BR-01 and BR-02.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `bank_id` | `uuid` | No | FK part of composite `(tenant_id, bank_id)` to `locker_bank`. |
| `unit_number` | `text` | No | UQ with `(tenant_id, bank_id)`. |
| `size_class` | `text` | No | Eligibility field. Typed column per DATA-PHYSICAL Section 6. |
| `security_level` | `text` | No | Eligibility field. Typed column per DATA-PHYSICAL Section 6. |
| `charging_capable` | `boolean` | No | Eligibility field for IT asset storage per BR-01. |
| `accessibility_flag` | `boolean` | No | Per-facility floor duty sits in domain code per PROC-02. |
| `state` | `text` | No | Ready and maintenance values come from the state model. Maintenance state excludes new assignments per INV-29. |
| `device_id` | `uuid` | Yes | FK part of composite `(tenant_id, device_id)` to `device` where bound. |

### 4.7 reservation

Owning aggregate AGG-03. A reservation opens zero doors and transfers zero custody per INV-07.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `compartment_id` | `uuid` | No | FK part of composite `(tenant_id, compartment_id)` to `compartment`. |
| `holder_type` | `text` | No | Holder class label. |
| `holder_ref` | `text` | No | Holder reference in tenant scope. Confidential column. |
| `window_start` | `timestamptz` | No | `CHECK` window end after window start. |
| `window_end` | `timestamptz` | No | Conversion at window start, lapse at window end per BR-04. |
| `status` | `text` | No | `CHECK` list from the reservation state model. |
| `assignment_id` | `uuid` | Yes | FK part of composite `(tenant_id, assignment_id)` to `assignment` after conversion. |

### 4.8 assignment

Owning aggregate AGG-03. One active assignment per compartment holds under INV-05 through the DATA-PHYSICAL Section 5 partial unique index.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `compartment_id` | `uuid` | No | FK part of composite `(tenant_id, compartment_id)` to `compartment`. |
| `holder_type` | `text` | No | Holder class label. |
| `holder_ref` | `text` | No | Holder reference in tenant scope. Confidential column. |
| `mode` | `text` | No | Assignment mode value from DOM-AGG AGG-03. |
| `status` | `text` | No | `CHECK` list from the assignment state model. Active values feed the partial unique index predicate. |
| `window_start` | `timestamptz` | No | Term window start where the mode carries a window. |
| `window_end` | `timestamptz` | Yes | Term window end where the mode carries a window. |
| `hold_until` | `timestamptz` | Yes | Hold expiry from the baseline planned entity. |
| `override_of_id` | `uuid` | Yes | FK to `assignment(id)` in tenant scope. INV-09 pair completeness reads this reference with `override_reason`. |
| `override_reason` | `text` | Yes | Required with `override_of_id` under a `CHECK` rule per INV-09. |

### 4.9 credential and credential_scope

Owning aggregate AGG-04. Issuance carries one tenant, one scope, and an expiry or use limit per INV-18. Writers store secret hashes. Raw PIN, QR payload, RFID token, and biometric template values stay out of this table per the classification sibling document. Biometric template storage location reads Unknown pending the A13 and A12 records, with `template_ref` as the placeholder reference column.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `holder_type` | `text` | No | Holder class label. |
| `holder_ref` | `text` | No | Holder reference in tenant scope. Confidential column. |
| `credential_type` | `text` | No | `CHECK` list from DOM-AGG AGG-04: PIN, QR code, RFID, biometric, guest pass. Part of the lookup unique key in DATA-PHYSICAL Section 4. |
| `secret_hash` | `text` | No | Restricted column. Part of the lookup unique key with `tenant_id` and `credential_type`. |
| `template_ref` | `text` | Yes | Restricted column. Reference placeholder for biometric enrolment. Storage rule Unknown. |
| `expires_at` | `timestamptz` | Yes | Access expiry. `CHECK` rule: `expires_at` present or `use_limit` present per INV-18. |
| `use_limit` | `integer` | Yes | `CHECK` value greater than zero where present. |
| `failed_attempts` | `integer` | No | Counter for INV-20 lockout and revocation thresholds. |
| `locked_until` | `timestamptz` | Yes | Lockout expiry under INV-20. |
| `status` | `text` | No | `CHECK` list from the credential state model. Revoked credentials carry zero reactivation path per INV-19. |
| `issued_by` | `uuid` | No | FK part of composite `(tenant_id, issued_by)` to `tenant_member`. |
| `guest_host_ref` | `text` | Yes | Host reference for guest passes per INV-22. Duration value Unknown, tenant configured. |

Join table `credential_scope` columns: `tenant_id` inherited, `credential_id` uuid, `compartment_id` uuid. Primary key forms the three columns. Composite foreign keys bind each row to `credential (tenant_id, id)` and `compartment (tenant_id, id)` per INV-02.

### 4.10 credential_presentation_attempt

Owning aggregate AGG-04. Append-only entry: `id` uses the identity form from Section 2 and `updated_at` stays absent.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `credential_id` | `uuid` | Yes | FK part of composite `(tenant_id, credential_id)` to `credential`. Null where presentation matches zero credential. |
| `compartment_id` | `uuid` | Yes | FK part of composite `(tenant_id, compartment_id)` to `compartment`. |
| `device_id` | `uuid` | Yes | Presenting device reference. |
| `presented_at` | `timestamptz` | No | Presentation timestamp. |
| `result` | `text` | No | Outcome label from the credential state model events in DOM-AGG AGG-04. |
| `failure_count_after` | `integer` | Yes | Counter value after the attempt for INV-20 evidence. |

### 4.11 parcel

Owning aggregate AGG-05. Custody starts at confirmed deposit and ends at confirmed pickup or confirmed return-to-sender per INV-12.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `assignment_id` | `uuid` | No | FK part of composite `(tenant_id, assignment_id)` to `assignment`. |
| `compartment_id` | `uuid` | No | FK part of composite `(tenant_id, compartment_id)` to `compartment`. |
| `assignment_code` | `text` | No | UQ with `tenant_id`. Value object from DOM-AGG AGG-05. |
| `sender_ref` | `text` | Yes | Sender or courier reference in tenant scope. Confidential column. |
| `recipient_ref` | `text` | No | Recipient reference in tenant scope. Confidential column. |
| `recipient_email` | `text` | Yes | Confidential column. Notice follows confirmed deposit per PROC-04. |
| `recipient_mobile` | `text` | Yes | Confidential column. |
| `status` | `text` | No | `CHECK` list from the parcel state model. |
| `deposited_at` | `timestamptz` | Yes | Set at confirmed deposit. Completion proof sits in door and occupancy observations per BR-07. |
| `picked_up_at` | `timestamptz` | Yes | Set at confirmed pickup or confirmed return-to-sender. |
| `hold_until` | `timestamptz` | Yes | Tenant configured hold timing. Values read Contradictory to Unknown per DOM-AGG Section 7. |

### 4.12 rental_agreement

Owning aggregate AGG-06. Term start follows confirmed access and term end follows return release or expiry release after inspection per INV-13.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `assignment_id` | `uuid` | No | FK part of composite `(tenant_id, assignment_id)` to `assignment`. |
| `compartment_id` | `uuid` | No | FK part of composite `(tenant_id, compartment_id)` to `compartment`. |
| `holder_ref` | `text` | No | Renter reference in tenant scope. Confidential column. |
| `mode` | `text` | No | Day-use, short rental, or subscriber reservation per BR-04 and BR-05. |
| `term_start` | `timestamptz` | No | Confirmed access timestamp. Metering handover reads this boundary per INV-35. |
| `term_end` | `timestamptz` | Yes | Confirmed return or expiry release timestamp. |
| `status` | `text` | No | `CHECK` list from the rental state model. |
| `plan_ref` | `uuid` | Yes | FK to `plan(id)`. Rental tariff version reference. |
| `release_reason` | `text` | Yes | Required at release with `term_end` under domain rules per INV-13. |
| `damage_record_ref` | `text` | Yes | Return inspection damage reference per PROC-06. |

### 4.13 key_custody

Owning aggregate AGG-07. Each row forms one custody episode for one key. Holder, key identity, issue time, and return time record per episode per INV-14.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `key_code` | `text` | No | Key identity in tenant scope. Part of the open-episode partial unique key with `tenant_id` per INV-10. |
| `rfid_tag_ref` | `text` | Yes | RFID tag identity reference. |
| `holder_ref` | `text` | No | Borrower reference in tenant scope. Confidential column. |
| `compartment_id` | `uuid` | Yes | Storage compartment reference where placed. |
| `bulk_checkout_group_id` | `uuid` | Yes | Group reference for bulk checkout, one event per key per PROC-07. |
| `checked_out_at` | `timestamptz` | No | Issue timestamp. |
| `returned_at` | `timestamptz` | Yes | Return timestamp. Null marks an open episode. |
| `status` | `text` | No | `CHECK` list from the key custody state model. Disputed episodes freeze transfer per INV-17. |

### 4.14 it_asset_custody

Owning aggregate AGG-08. Each row forms one custody episode for one asset. Checkout records condition and battery result per INV-15.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `serial_number` | `text` | No | Asset identity in tenant scope. Part of the open-episode partial unique key with `tenant_id` per INV-10. |
| `asset_category` | `text` | No | Asset class label. |
| `holder_ref` | `text` | No | Borrower reference in tenant scope. Confidential column. |
| `compartment_id` | `uuid` | Yes | Storage compartment reference where placed. Charging capability sits on the compartment row. |
| `checked_out_at` | `timestamptz` | No | Checkout timestamp. |
| `checked_in_at` | `timestamptz` | Yes | Check-in timestamp. Null marks an open episode. |
| `condition_out` | `text` | No | Checkout condition result. |
| `condition_in` | `text` | Yes | Check-in condition result. Fault values route to custodian disposition per PROC-08. |
| `battery_result_state` | `text` | No | Reported or Unknown per device profile per INV-23. Unknown carries zero pass meaning. |
| `battery_percent` | `numeric(5,2)` | Yes | Present where the device class reports battery state. The 80 percent denial rule sits in domain code per INV-23. |
| `status` | `text` | No | `CHECK` list from the IT asset custody state model. |

### 4.15 evidence_item

Owning aggregate AGG-09. Registration starts the custody chain per INV-16. Clearance validation gates each access with denial records in the custody event table.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `case_number` | `text` | Yes | Case reference. Restricted column. |
| `description` | `text` | No | Item description. Restricted column. |
| `security_level_required` | `text` | No | Clearance gate value. Typed column per DATA-PHYSICAL Section 6. |
| `clearance_ref` | `text` | Yes | Clearance reference for access checks. |
| `seal_condition` | `text` | Yes | Seal state at registration and transfer checks. |
| `retention_class` | `text` | No | Schedule class reference. Period values read Unknown per INV-32. |
| `compartment_id` | `uuid` | Yes | Storage compartment reference where placed. |
| `registered_by` | `uuid` | No | FK part of composite `(tenant_id, registered_by)` to `tenant_member`. |
| `status` | `text` | No | `CHECK` list from the evidence state model. |

### 4.16 custody_event

Five physical tables share this column shape: `parcel_custody_event`, `rental_custody_event`, `key_custody_event`, `it_asset_custody_event`, and `evidence_custody_event`. Writers keep lifecycle separation per INV-11 through separate tables and separate event type lists. Append-only entry: `id` uses the identity form from Section 2 and `updated_at` stays absent. Application grants follow DATA-PHYSICAL Table 1, INV-34 row.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `item_id` | `uuid` | No | FK part of composite `(tenant_id, item_id)` to the vertical custody root for the table. |
| `sequence_no` | `integer` | No | UQ with `(tenant_id, item_id)`. Chain order per item. |
| `event_type` | `text` | No | `CHECK` list from the vertical state model for the table. |
| `actor_ref` | `text` | No | Actor reference in tenant scope. |
| `from_holder_ref` | `text` | Yes | Transfer giver reference where the event carries a transfer. |
| `to_holder_ref` | `text` | Yes | Transfer receiver reference where the event carries a transfer. |
| `compartment_id` | `uuid` | Yes | Compartment reference where the event touches a compartment per INV-12. |
| `occurred_at` | `timestamptz` | No | Event occurrence timestamp. |
| `door_state_reported` | `text` | Yes | Hardware-reported door state. Null with an Unknown marker where the model reports zero door state per INV-24. |
| `occupancy_reported` | `text` | Yes | Hardware-reported occupancy state where reported. |
| `condition_result` | `text` | Yes | IT asset and evidence condition results where the vertical records condition. |
| `correction_of_id` | `bigint` | Yes | FK to `custody_event(id)` in the same vertical table. Compensating events link to originals per INV-34. |
| `prev_event_id` | `bigint` | Yes | Previous chain row reference for tamper-evidence checks. |
| `row_hash` | `text` | Yes | Restricted column on evidence events. Hash mechanism and verification live in the audit sibling document. Writers claim zero tamper-evidence from the column alone. |
| `notes_text` | `text` | Yes | Free text detail. Zero state, holder, or gate field lives in this column per DATA-PHYSICAL Section 6. |

### 4.17 device

Owning aggregate AGG-11 with registration in MOD-02. Pre-binding rows carry platform scope. Binding and acceptance assign tenant scope per DOM-AGG AGG-11. The inherited `tenant_id` column reads nullable on this entry pending binding. Writers mark the nullability exception Proposed for A9 and A13 review.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `device_code` | `text` | No | UQ platform-wide. Device identity in words. |
| `device_role` | `text` | No | Controller, gateway, or reader role per DOM-AGG AGG-11. |
| `manufacturer` | `text` | Yes | Model record fields. Values per hardware profile records. |
| `model` | `text` | Yes | Model record field. |
| `firmware_version` | `text` | Yes | Recorded at provisioning per INV-28. |
| `protocol_version` | `text` | Yes | Recorded at provisioning per INV-28. |
| `credential_hash` | `text` | Yes | Restricted column. Device credential hash. Raw device secrets stay out of the store. |
| `capability_profile` | `jsonb` | Yes | Allowed JSONB home with version guard per DATA-PHYSICAL Section 6. |
| `capability_profile_version` | `integer` | No | Version guard beside `capability_profile`. |
| `status` | `text` | No | `CHECK` list from the device state model. |

### 4.18 controller_binding

Owning aggregate AGG-11. One controller binds one bank at a time per INV-28. History rows stay in the table with `bound_to` null on the open row.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `device_id` | `uuid` | No | FK to `device(id)`. |
| `tenant_id` | `uuid` | Yes | Null in platform staging. Set at binding. Exception to the inherited rule, marked Proposed. |
| `bank_id` | `uuid` | Yes | FK part of composite `(tenant_id, bank_id)` to `locker_bank` where bound. |
| `bound_from` | `timestamptz` | No | Binding start timestamp. |
| `bound_to` | `timestamptz` | Yes | Binding end timestamp. Null marks the open binding. |
| `provisioning_test_ref` | `text` | Yes | Provisioning test record reference per INV-28. |
| `accepted_at` | `timestamptz` | Yes | Acceptance into service timestamp. Assignment enablement follows acceptance. |
| `status` | `text` | No | `CHECK` list from the binding state model. Partial unique keys on open rows per device and per bank follow DATA-PHYSICAL Section 5 supporting rows. |

### 4.19 door_command

Owning aggregate AGG-11. Each command carries a unique correlation identity and an expiry per INV-25 and INV-26.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `correlation_id` | `uuid` | No | UQ with `tenant_id`. One identity causes zero second actuation per INV-25. |
| `device_id` | `uuid` | No | FK part of composite `(tenant_id, device_id)` to `device`. |
| `compartment_id` | `uuid` | No | FK part of composite `(tenant_id, compartment_id)` to `compartment`. |
| `command_type` | `text` | No | Command class label from the device profile. |
| `status` | `text` | No | `CHECK` list from the command state model. Sent and acknowledged states stay apart from observed completion per INV-24. |
| `issued_by` | `uuid` | No | FK part of composite `(tenant_id, issued_by)` to `tenant_member`. |
| `expires_at` | `timestamptz` | No | Expiry timestamp. Duration values read Unknown per device profile. |
| `reason` | `text` | Yes | Required for emergency type under a `CHECK` rule per INV-30. |
| `emergency_authorizer_ref` | `text` | Yes | Required for emergency type. Confidential column. Second authorized person sits in the next column per INV-30. |
| `emergency_second_ref` | `text` | Yes | Required for emergency type. Confidential column. |
| `door_opened_observation_id` | `bigint` | Yes | FK to `hardware_observation(id)` where observed. |
| `door_closed_observation_id` | `bigint` | Yes | FK to `hardware_observation(id)` where observed. |

### 4.20 hardware_observation

Owning aggregate AGG-11 observation store. Append-only entry. Telemetry home under the approval rules in DATA-PHYSICAL Section 8. Device time and received time stay as separate columns per DOM-AGG AGG-11.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `device_id` | `uuid` | No | FK to `device(id)`. |
| `compartment_id` | `uuid` | Yes | Observed compartment reference in tenant scope where bound. |
| `observation_type` | `text` | No | Door, occupancy, tamper, battery, or fault label from the device profile. |
| `door_state` | `text` | Yes | Hardware-reported door state. Unknown per model where reporting lacks support per INV-24. |
| `occupancy_state` | `text` | Yes | Hardware-reported occupancy state. |
| `battery_percent` | `numeric(5,2)` | Yes | Present where the model reports battery state per INV-23. |
| `tamper_state` | `text` | Yes | Tamper sensor reading where supported. |
| `correlation_id` | `uuid` | Yes | Door command correlation identity where the observation answers a command. |
| `device_time` | `timestamptz` | Yes | Device clock timestamp. Skew bounds read Unknown per model. |
| `received_at` | `timestamptz` | No | Platform receipt timestamp. Latest-per-device reads order on this column per DATA-PHYSICAL Section 4. |
| `metadata` | `jsonb` | Yes | Allowed JSONB home under telemetry sibling rules. Typed columns carry each indexed field. |

### 4.21 domain_event

Cross-aggregate event rows from DOM-AGG Section 4 flows. The events sibling catalog owns payload shapes and delivery semantics. This entry owns store shape.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `correlation_id` | `uuid` | No | UQ with `tenant_id`. Receivers deduplicate on this identity per DOM-AGG Section 6. |
| `aggregate_type` | `text` | No | Source aggregate label in AGG-01 to AGG-13 words. |
| `aggregate_id` | `uuid` | No | Source root identity. |
| `event_type` | `text` | No | Past-tense outcome label from the events catalog. |
| `schema_version` | `integer` | No | Payload version guard. |
| `payload` | `jsonb` | No | Allowed JSONB home. Minimization rules live in the classification sibling document. Typed tenant and correlation columns sit outside the payload. |
| `occurred_at` | `timestamptz` | No | Event occurrence timestamp. |
| `published_at` | `timestamptz` | Yes | Publication timestamp. Null marks an unpublished row. |

### 4.22 maintenance_work_order

Owning aggregate AGG-10. Return to service requires a verification record plus hardware test readings per PROC-10 and INV-29.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `facility_id` | `uuid` | Yes | FK part of composite `(tenant_id, facility_id)` to `facility`. |
| `compartment_id` | `uuid` | Yes | FK part of composite `(tenant_id, compartment_id)` to `compartment`. |
| `device_id` | `uuid` | Yes | FK part of composite `(tenant_id, device_id)` to `device`. At least one scope reference is required under a `CHECK` rule. |
| `priority` | `text` | No | Priority value from DOM-AGG AGG-10. |
| `fault_source` | `text` | No | Threshold alert, door or occupancy fault, damage report, schedule, or manual request per DOM-AGG AGG-10. |
| `status` | `text` | No | `CHECK` list from the work order state model. |
| `assigned_technician_ref` | `text` | Yes | Technician reference in tenant scope. |
| `verification_ref` | `text` | Yes | Return-to-service verification record reference. |
| `opened_at` | `timestamptz` | No | Order creation timestamp. Inherited `created_at` carries the same moment at insert. |
| `closed_at` | `timestamptz` | Yes | Closure timestamp after verification per PROC-10. |

### 4.23 invoice

Owning aggregate AGG-12. Settlement completes on provider confirmation with duplicate callback deduplication on the provider reference per PROC-12.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `billing_account_id` | `uuid` | No | Reference to the billing account root table. Column detail for the root table sits in Section 6 scope notes. |
| `invoice_number` | `text` | No | UQ with `tenant_id`. |
| `plan_ref` | `uuid` | Yes | FK to `plan(id)`. Plan version at issue. |
| `period_start` | `timestamptz` | No | Billing period start. |
| `period_end` | `timestamptz` | No | Billing period end. `CHECK` period end after period start. |
| `amount_due` | `numeric(12,2)` | No | Amount in `currency` units. Typed column per DATA-PHYSICAL Section 6. |
| `currency` | `text` | No | Three-letter currency code. |
| `status` | `text` | No | `CHECK` list from the billing state model. |
| `provider_payment_ref` | `text` | Yes | UQ with `tenant_id` where present. Raw card data stays at the payment provider per the classification sibling document. |
| `issued_at` | `timestamptz` | No | Invoice issue timestamp. |
| `paid_at` | `timestamptz` | Yes | Provider confirmation timestamp. |

### 4.24 plan

Platform catalogue from MOD-15. Tenant aggregates store a reference with version per DOM-AGG Section 5. Zero tenant column sits on this table.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `code` | `text` | No | UQ with `version`. Platform-wide catalogue key. |
| `version` | `integer` | No | Catalogue version. Part of the unique key. |
| `name` | `text` | No | Plan display name. |
| `price_amount` | `numeric(12,2)` | No | Catalogue price amount. |
| `currency` | `text` | No | Three-letter currency code. |
| `features` | `jsonb` | Yes | Allowed JSONB home per plan version. |
| `effective_from` | `timestamptz` | No | Catalogue effective start. |
| `effective_to` | `timestamptz` | Yes | Catalogue effective end. Null marks the current version. |

### 4.25 notification_dispatch

Owning aggregate AGG-13. One dispatch forms per source event, recipient, and template per DOM-AGG AGG-13.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `source_aggregate_type` | `text` | No | Source aggregate label. Part of the dispatch unique key with `tenant_id`. |
| `source_aggregate_id` | `uuid` | No | Source root identity. Part of the dispatch unique key. |
| `recipient_ref` | `text` | No | Recipient reference in tenant scope. Part of the dispatch unique key. Confidential column. |
| `channel` | `text` | No | Email, SMS, push, webhook, or in-app per DOM-AGG AGG-13. |
| `template_key` | `text` | No | Template identity. Part of the dispatch unique key. |
| `recipient_email` | `text` | Yes | Confidential column. Present for the email channel. |
| `recipient_mobile` | `text` | Yes | Confidential column. Present for the SMS channel. |
| `status` | `text` | No | `CHECK` list from the dispatch state model. Delivery completes on provider confirmation per PROC-12 pattern. |
| `provider_ref` | `text` | Yes | Provider dispatch reference where issued. |
| `provider_confirmed_at` | `timestamptz` | Yes | Provider confirmation timestamp where recorded. |
| `payload_snapshot` | `jsonb` | Yes | Allowed JSONB home for template rendering detail. Secret values stay out of the snapshot per the classification sibling document. |

### 4.26 audit_event

Platform audit trail per DOM-AGG Section 5. Custody chains stay in per-vertical custody event tables. Append-only entry: `id` uses the identity form from Section 2 and `updated_at` stays absent.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `actor_type` | `text` | No | Actor class label. |
| `actor_ref` | `text` | Yes | Actor reference in tenant scope. Null for system actions. |
| `action` | `text` | No | Action label from the audit design in the audit sibling document. |
| `entity_type` | `text` | No | Subject table or aggregate label. Part of the entity search index in DATA-PHYSICAL Section 4. |
| `entity_id` | `uuid` | No | Subject row identity. Part of the entity search index. |
| `correlation_id` | `uuid` | No | Mutation correlation identity for NFR-113 reconciliation. |
| `before_snapshot` | `jsonb` | Yes | Allowed JSONB home. Search filters read typed columns. |
| `after_snapshot` | `jsonb` | Yes | Allowed JSONB home. Secret values stay out of snapshots per the classification sibling document. |
| `occurred_at` | `timestamptz` | No | Action timestamp. Audit search orders on this column. |

Export rows for evidence chains and tenant offboarding sit in an `export_record` table owned by the [data migration and export](data-migration-and-export.md) sibling document. Each export writes an audit row in this table with actor, scope, and format in typed columns per INV-33.

### 4.27 legal_hold_record

Cross-aggregate hold register per INV-31. A disposal job reads this table at execution time. Hold placement and release append rows. Zero row update carries the release. A release row sets `released_at` and `released_by` on the placement row through a guarded update owned by the retention sibling document.

| Column | Type | Nullable | Key and note |
|---|---|---|---|
| `subject_type` | `text` | No | Evidence item, custody root, credential, audit, or billing class label. |
| `subject_id` | `uuid` | No | Subject row identity in tenant scope. |
| `matter_ref` | `text` | No | Legal matter reference. Restricted column. |
| `placed_by` | `uuid` | No | FK part of composite `(tenant_id, placed_by)` to `tenant_member`. Placement authority reads Unknown per INV-31. |
| `placed_at` | `timestamptz` | No | Placement timestamp. |
| `released_by` | `uuid` | Yes | FK part of composite `(tenant_id, released_by)` to `tenant_member`. Set at release. |
| `released_at` | `timestamptz` | Yes | Release timestamp. Null marks an active hold. Partial unique posture on active holds per subject sits in the retention sibling document. |
| `status` | `text` | No | `CHECK` list from the retention sibling document. |

## 5. Sensitivity and access notes for A13 review

A13-privacy-compliance-specialist reviews five column groups at gate review:

1. Credential secret hashes, biometric template references, and presentation attempts in Sections 4.9 and 4.10. Template storage location and matching location read Unknown pending the A13 and A12 records.
2. Recipient contact columns in Sections 4.11 and 4.25, with member email in Section 4.2. Column encryption, masking, and provider transfer rules live in the classification sibling document.
3. Evidence case data and custody row hashes in Sections 4.15 and 4.16. Export logging duties follow INV-33.
4. Audit snapshots in Section 4.26. Snapshot content follows a minimization rule owned by the classification sibling document. Secret values carry zero snapshot home.
5. Legal hold matter references in Section 4.27. Hold ownership and placement authority read Unknown per INV-31.

Writers assign zero sensitivity label as Approved. Labels stand as Proposed shorthand for the classification sibling document.

## 6. Scope limit and remainder pointer

This dictionary covers 27 entries and 32 physical tables. The baseline data model Section 5 lists 77 entity classes: 41 hub lineage classes dated 2025-06-15 and 36 rental lineage classes dated 2024-06-29. Writers restate zero of the 77 classes field by field in this dictionary. Table 3 maps baseline class groups to dictionary homes for orientation. The [data migration and export](data-migration-and-export.md) sibling document owns the full legacy-to-target mapping and migration sequencing. The [logical data model](logical-data-model.md) sibling document owns relational detail for tables outside the 32 covered here, including the billing account root table referenced in Section 4.23.

Table 3. Baseline class groups and dictionary homes.

| Baseline class group | Dictionary home |
|---|---|
| `Transaction`, `SubTransaction`, and transaction image classes | `parcel`, `rental_agreement`, `assignment`, and custody event tables |
| `Locker`, `LockerSize`, `Block`, `Terminal`, and locker template classes | `compartment`, `locker_bank`, `facility`, and `device`, with size class values on `compartment` |
| `User`, `GroupUser`, `Customer`, and `ExternalUser` classes | `tenant_member` and `credential` |
| `FaceInfo` class | `credential.template_ref` placeholder, storage rule Unknown |
| Log classes across both lineages, including activity, locker, login, transaction, payment, notification, alarm, and system logs | `audit_event`, `hardware_observation`, `notification_dispatch`, and custody event tables per subject |
| `InvoiceInformation`, invoice detail, and `PaymentInfo` classes | `invoice` |
| `Package`, `PackageBase`, and `Currency` classes | `plan` |
| `NotificationTemplate`, `NotificationWaitSend`, `SendMethod`, and notification classes | `notification_dispatch` |
| `Setting`, `SettingValue`, and term and condition classes | `tenant` configuration columns and JSONB homes |
| Survey, content, language, holiday, and media classes | Remainder, owned by the logical model and migration sibling documents |

Readers find full baseline field lists in the [baseline data model](../05-projects/locksys/03-architecture/data-model.md) Section 5. Writers link the baseline table for the remainder and carry zero restated rows.

## 7. Open values and decisions carried

| Item | Status | Owner role | Effect on this dictionary |
|---|---|---|---|
| Retention periods per table class | Unknown per INV-32 | A13-privacy-compliance-specialist | Section 3 carries pointers with zero period values. |
| Legal hold ownership and placement authority | Unknown per INV-31 | A13-privacy-compliance-specialist | Section 4.27 records columns with zero authority rule. |
| Biometric template storage and matching location | Unknown | A13 with A12 review | Section 4.9 carries `template_ref` as a placeholder. |
| Contact column encryption and masking rules | Owned by classification sibling | A13-privacy-compliance-specialist | Sections 4.2, 4.11, and 4.25 label columns Confidential with zero mechanism rule. |
| Device pre-binding tenant nullability | Proposed exception in Sections 4.17 and 4.18 | A9 with A13 review | Inherited `tenant_id` rule carries a stated exception pending gate review. |
| State value lists per status column | Owned by state model documents | A6 domain owner per table | Status columns carry type and `CHECK` posture with zero value list. |
| Billing account root columns | Remainder scope in Section 6 | Logical model sibling owner | Section 4.23 carries the reference column with a scope note. |
| Evidence export record columns | Owned by migration sibling | A9 with A13 review | Section 4.26 carries the pointer and the audit row duty per INV-33. |

## 8. Traceability and status note

Writers trace table ownership to AGG-01 to AGG-13 in DOM-AGG. Writers trace tenant scope columns to INV-01, INV-02, INV-03, and INV-04 in DOM-INV. Writers trace append-only posture to INV-34. Writers trace hold and schedule columns to INV-31 and INV-32. Writers trace physical conventions to DATA-PHYSICAL Sections 2, 4, 5, and 6. Writers trace baseline field names to the baseline data model Section 5. Writers trace sensitivity labels to the classification sibling document as Proposed shorthand, with formal classes owned there.

Writers mark each row in this dictionary Proposed. Test evidence for this dictionary: zero. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A9-data-multitenancy-architect with A13-privacy-compliance-specialist privacy input | Initial Phase 08 data dictionary DATA-DICT, 27 entries covering 32 physical tables | Pending A13, A7, and A0 review |
