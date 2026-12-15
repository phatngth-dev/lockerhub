# LockSys Data Model

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products.
Owner role: Data Engineer ([data-engineer role](../../../01-roles/data-engineer.md)).
Reviewers: System Architect, Backend Engineer, Security Engineer, Compliance and Privacy roles, QA Engineer.
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

> Provenance: You find source paths, freeze dates, and entity file lists in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Table tags name hub lineage 2025-06-15 and rental lineage 2024-06-29.

## 1. Purpose and scope

You use this model to name entities, key fields, relations, and retention status for LockSys data. Planned platform rows restate the BMAD architecture data model section. Implemented rows name entity classes and property names from hub and rental Entity files. You read architecture views in the [SAD](sad.md).

Planned rows carry Proposed status. Implemented rows carry Implemented status with the lineage date in the Source and Status columns.

Sampled entity files give CLR property types and, in sample files, `Column(TypeName...)` attributes. Sample rows in Section 5 give types with field names. Remaining rows give field names and carry Unknown type detail in this table. Sources state no retention period per entity. Retention cells for implemented rows give Unknown. Design facts in sampled files include the BMAD audit table immutable comment, hub `BaseEntity.is_deleted`, rental `DelFlag` on multiple entities, hub `InvoiceInformation.expiry_time`, and rental `Transaction.DepositExpiryTime`. You treat field presence as a design fact. Retention periods stay Unknown.

## 2. Conceptual model (planned platform)

You read planned relations from BMAD DDL foreign keys:

- A tenant owns sites, users, assignments, and audit rows through `tenant_id`.
- A site owns zones. A zone owns locker banks. A locker bank owns locker units.
- A user owns credentials. An assignment links one locker unit to one user for one tenant.
- Telemetry rows carry `device_id` and `tenant_id`. The DDL declares no foreign key from telemetry to a device table. You mark the telemetry relation Unknown past the two identifier columns.
- Audit rows carry `tenant_id`, an optional `user_id`, `entity_type`, and `entity_id`. The DDL declares no foreign key for `user_id` on audit rows.

You take cardinality from DDL foreign keys. The conceptual model carries Proposed status.

Implemented sample relations: Hub `Locker` carries `terminalid`, `blockid`, and `locker_sizeid` with navigation properties for Terminal, Block, and LockerSize, plus a collection of SubTransaction rows. Hub `Transaction` carries collections of SubTransaction, TransactionLog, TransactionImage, PaymentLog, and NotificationLog rows. Rental `Locker` carries `TerminalId`, `BlockId`, and `LockerSizeId` with navigation properties for Terminal, Block, and LockerSize. Rental `Transaction` carries `LockerId`, `TerminalId`, `CustomerId`, and `LocationId` with navigation properties for Locker, Customer, Location, TransactionLog rows, and PaymentInfo.

## 3. Logical and physical model

You read storage statements in the [SAD](sad.md) Section 5: PostgreSQL 16 with row-level security for transactional tables, TimescaleDB hypertables for telemetry, and Redis or RabbitMQ or object storage for non-relational stores. The BMAD DDL calls `create_hypertable('telemetry', 'time')` for telemetry partitioning. You mark replication rules, backup schedules, platform index lists, and migration tooling Unknown at platform level. Physical model claims carry Proposed status apart from implemented entity presence in Section 5.

### 3.1 Planned platform entities

| Entity | Key fields | Module | Retention rule | Status |
|---|---|---|---|---|
| `tenants` | id (primary key), slug (unique), name, status, subscription_plan, created_at, updated_at | tenants | Unknown (no retention period stated in the source) | Proposed |
| `sites` | id (primary key), tenant_id (foreign key to tenants), name, address, geolocation, created_at | facilities | Unknown | Proposed |
| `zones` | id (primary key), site_id (foreign key to sites), name, ada_compliant, created_at | facilities | Unknown | Proposed |
| `locker_banks` | id (primary key), zone_id (foreign key to zones), name, hardware_vendor, mqtt_topic, created_at | facilities | Unknown | Proposed |
| `locker_units` | id (primary key), bank_id (foreign key to locker_banks), unit_number, size, status, created_at | facilities | Unknown | Proposed |
| `users` | id (primary key), tenant_id (foreign key to tenants), email (unique), password_hash, role, mfa_enabled, created_at | identity-users | Unknown | Proposed |
| `credentials` | id (primary key), user_id (foreign key to users), type (pin, qr, rfid, biometric per source comment), value, status, expires_at, created_at | access-credentials | Unknown. expires_at marks credential expiry | Proposed |
| `assignments` | id (primary key), tenant_id (foreign key to tenants), locker_unit_id (foreign key to locker_units), user_id (foreign key to users), mode, status, hold_until, created_at | assignment-engine | Unknown. hold_until marks assignment hold expiry | Proposed |
| `telemetry` | time (hypertable partition column per source), device_id, tenant_id, metric_type, value, metadata | facilities | Unknown | Proposed |
| `audit_logs` | id (primary key, BIGSERIAL), tenant_id, user_id, action, entity_type, entity_id, old_value, new_value, created_at | evidence | Unknown. Source DDL comments the table immutable and states no retention period | Proposed |

### 3.2 Entity relationships (planned)

| Relationship | Cardinality as stated | Optionality | Status |
|---|---|---|---|
| tenants to sites | One tenant to many sites (sites.tenant_id foreign key) | tenant_id NOT NULL in source DDL | Proposed |
| sites to zones | One site to many zones | site_id NOT NULL | Proposed |
| zones to locker_banks | One zone to many locker banks | zone_id NOT NULL | Proposed |
| locker_banks to locker_units | One bank to many locker units | bank_id NOT NULL | Proposed |
| tenants to users | One tenant to many users | tenant_id NOT NULL | Proposed |
| users to credentials | One user to many credentials | user_id NOT NULL | Proposed |
| tenants, locker_units, users to assignments | One row links one tenant, one locker unit, and one user | All three foreign keys NOT NULL | Proposed |
| tenants to telemetry | One tenant to many telemetry rows (tenant_id column, no foreign key in source) | tenant_id NOT NULL | Proposed |
| tenants to audit_logs | One tenant to many audit rows (tenant_id column, no foreign key in source) | tenant_id NOT NULL | Proposed |

## 4. Data lifecycle

Sources state no retention period, archival rule, deletion rule, or backup schedule at entity level. Retention cells in Section 5 give Unknown. Privacy duties belong in the security plan.

Lifecycle facts in sampled sources: the planned credentials table carries `expires_at`, the planned assignments table carries `hold_until`, the planned audit table carries an immutability comment, hub `BaseEntity` carries `is_deleted`, and rental entities carry `DelFlag` on multiple classes. Each fact gives no retention period.

## 5. Implemented entities

Table rows list 77 entity classes: 41 hub lineage classes and 36 rental lineage classes. The Entity column gives the class name. The Source column gives the lineage tag. The Status column gives the lineage date.

The Module column assigns each entity to the nearest of the 15 LockSys modules for navigation. You confirm module assignments at module review. Hub `PublicHoliday` and rental `Customer` rows serve as navigation aids; source files name no module owner for these classes.

Key fields give property names for each class. Sampled rows give types: hub `BaseEntity`, `Locker`, and `Transaction`, plus rental `Locker` and `Transaction`. Remaining rows carry Unknown type detail in this table.

| Entity | Key fields | Module | Retention rule | Source | Status |
|---|---|---|---|---|---|
| `BaseEntity` | id (Guid, primary key), created_time (DateTime), updated_time (DateTime), is_deleted (bool), remark (string, nullable, nvarchar(MAX)) (base fields, inherited by entities) | cross-cutting (all modules) | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `Block` | terminal_id, lockers | facilities | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `CommandLog` | response_time, status, terminalid, terminal | maintenance | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `Currency` | display_name, position, payment_methods, package_bases | pricing-plans | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `ExternalUser` | card_number, login_code, mobile_number, status, type | identity-users | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `FaceInfo` | terminalid, terminal (face enrolment record linked to a terminal) | access-credentials | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `GroupUser` | name, permission_locker_system, permission_kiosk_app, permission_lms_root, access_all_terminal | identity-users | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `InvoiceInformation` | vat, full_name, company_name, tax_id, email, mobile_number, address, postal_code, status, expiry_time, transactionid | billing | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `InvoiceInformationDetail` | receipt_no, quantity, price, amount, payment_method, action_time, invoice_informationid | billing | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `KioskLanguage` | status, term_and_condition_details | facilities | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `Locker` | name (string, required, varchar(20)), hardware_address (short), board_address (short), position (int), type (short), is_available (bool), status (short), group (int), width (double), height (double), latitude (double), longitude (double), terminalid (Guid, nullable), blockid (Guid, nullable), locker_sizeid (Guid, nullable) | facilities | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `LockerSize` | width, height, depth, order, image_url, display_name, lockers, package_bases | facilities | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `LockerTemplate` | image_preview, status, locker_template_data | facilities | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `AbnormalityLog` | terminal_id, terminal_name, locker_id, locker_name (plus BaseLogEntity fields) | evidence | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `ActivityLog` | create_by (plus BaseLogEntity fields) | evidence | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `BaseLogEntity` | id, created_time, action_time, action, content | evidence | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `LockerLog` | terminal_id, terminal_name, locker_id, locker_name, flow, transaction_id, created_by | evidence | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `LoginLog` | access_to, terminal_id, terminal_name, login_info, login_result, method | evidence | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `NotificationLog` | notification_name, send_method_name, send_method_type, status, receivers, transaction_id | evidence | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `SmsLog` | sended_by, receivers (plus BaseLogEntity fields as coded) | evidence | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `TransactionLog` | transactionid, transaction, lockers | evidence | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `NotificationTemplate` | subject, to_groups, to_users, cc_groups, cc_users, bcc_groups, bcc_users, default_message, html_message, is_active, template_will_use, send_methodid | notifications | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `NotificationWaitSend` | receivers, cc, bcc, send_time, method_sent, method_config | notifications | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `Package` | price, overdue_fee, overdue_block, free_of_charge, overnight_fee, status, is_update, order, terminalid, package_baseid | pricing-plans | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `PackageBase` | display_name, duration, price, overdue_fee, overdue_block, free_of_charge, status, overnight_fee, locker_sizeid, currencyid | pricing-plans | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `PaymentLog` | payment_id, content, payment_method_id, payment_method_key, payment_method_name, status, paid_time, currency_id, amount, raw_message_device | billing | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `PaymentMethod` | display_name, image_url, status, currencyid, terminal_payment_methods | billing | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `PublicHoliday` | name, holiday_date, last_modified_by (plus BaseEntity fields: id, created_time, updated_time, is_deleted, remark) | pricing-plans | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `SendMethod` | type, is_active, notification_templates | notifications | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `Setting` | type, executed_time | tenants | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `SettingValue` | setting_id, terminal_id, is_update, version | tenants | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `SubTransaction` | pin_collect, version, is_update, operation_type, status, storage_rating, collection_rating, completion_time, deposited_by, deposited_time, end_reason, end_by | rentals | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `TermAndCondition` | url, status, term_and_condition_detail, terminals | tenants | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `TermAndConditionDetail` | term_and_conditionid, languageid, language | tenants | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `Terminal` | display_name, token, operation_type, payment_platform_fee, sharing_profit_tenant, status, is_online, is_show_full_diagram, item_detector, enforce_contact_info, address, postcode | facilities | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `Transaction` | version (int), email (string, nullable), mobile_number (string, nullable), registration_type (short), status (short), auth_token (string, nullable), terminalid (Guid, nullable), terminal_name (string, nullable), completion_time (DateTime, nullable), sub_transactions, transaction_logs, transaction_images, payment_logs, notification_logs | rentals | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `TransactionImage` | action, transactionid, Transaction | rentals | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `User` | password, avatar, mobile_number, card_number, status, token, activation_code, user_type, login_attempts, pass_expiry_time, last_login, salt | identity-users | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `GroupUser_Terminal` | id (relationship row as coded) | identity-users | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `GroupUser_User` | id, group_userid, userid | identity-users | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `Terminal_PaymentMethod` | id, payment_methodid, terminalid, is_update, is_delete | billing | Unknown | hub lineage 2025-06-15 | Implemented (2025-06-15) |
| `AlarmLog` | Id, LockerIds, Type, CreatedTime, LockerNames, UserCheck, CheckTime, Status, TerminalId | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Block` | Id, Name, Group, Rota, Width, Height, Position, Type, Active, Status, DelFlag, CreatedTime | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Cms` | Id, Name, Title, Description, Status, DelFlag, CreatedTime, UpdatedTime, StartTime, ExpiryTime, EndTime, Position | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `ConsumerSurvey` | Id, One, Two, Three, Four, Five, CreatedTime, UpdateTime, TerminalId | rentals | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `ConsumerSurveyDetail` | Id, NotificationMobile, NotificationEmail, ConsumerActionMobile, Point, CreatedTime, ActionTime, RatingType, TransactionId, TerminalId | rentals | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Currency` | Id, Name, Code, DisplayName, DelFlag, Position, Remark, CreatedTime, UpdatedTime | pricing-plans | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Customer` | Id, PhoneNumber, PhoneNumberTail, Password (backing field _Password), Salt, Status, DelFlag, CreatedTime, UpdatedTime, DeviceToken, LastLogin, Transactions | identity-users | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `EcoLog` | Id, CreatedTime, ImageUrl, EmergencyConsumerOpenId | evidence | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `EmergencyConsumerOpen` | Id, EcoCode, OTP, ConsumerName, ConsumerMobile, Supporter, Status, CreatedTime, OpenLockerTime, EndTime, Reason, LockerId | access-credentials | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `FrequentlyAskedQuestion` | Id, Language, Remark, Content, DelFlag, CreatedTime, UpdatedTime | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `GroupUser` | Id, Name, DelFlag, CreatedTime, UpdatedTime, PermissionLockerSystem, PermissionKioskApp, PermissionLmsRoot, UserType, Description, AccessAllLocation, ExcludeTerminals | identity-users | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Language` | Id, Name, Code, IconUrl, Remark, Status, DelFlag, CreatedTime, UpdatedTime | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Location` | Id, LocationId, Name, Type, Status, Remark, LocationIntroduction, CoverImage, BackgroundImage, Address, StatusRental, RentalIntroduction | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `LocationLog` | Id, UserName, Action, Content, CreatedTime, LocationId | evidence | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Locker` | Id (long, primary key), LockerId (string, required, varchar(50)), Name (string, required, varchar(20)), HardwareAddress (short), BoardAddress (int), Position (int), Type (short), Active (short), Status (short), DelFlag (bool), CreatedTime (DateTime, nullable), UpdatedTime (DateTime, nullable), Group (int), Width (double), Height (double), Lat (double), Long (double), PinCode (string, varchar(10)), LastGeneratePin (DateTime, nullable), TerminalId (int, nullable), BlockId (int, nullable), LockerSizeId (long, nullable) | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `LockerLog` | Id, UserId, CreatedByUser, CreatedByTransactionId, RfidNumber, Action, Result, Flow, CreatedTime, LockerId | evidence | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `LockerSize` | Id, Name, DisplayName, Key, Length, Width, Height, Weight, Quantity, Order, Remark, ImageUrl | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `LockerTemplate` | Id, Name, Remark, ImagePreview, Status, DelFlag, DataTemplate, CreatedTime, UpdatedTime | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `LoginLog` | Id, LoginType, AuthenticateType, AuthenticateId, LoginTime, TerminalId, ImageUrl, DelFlag, CreatedTime, TerminalName, Description | evidence | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `MediaInfo` | Id, MediaUrl, MediaName, MediaType, DelFlag, CreatedTime, UpdatedTime, Status, Position, Size, CmsId | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Notification` | Id, Name, Key, Subject, ToGroups, ToUsers, CcGroups, CcUsers, BccGroups, BccUsers, Description, DefaultMessage | notifications | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `NotificationLog` | Id, CreatedTime, CreatedBy, MessageId, DeliveryId, Receiver, Content, Description, Status, GroupUserId, SendMethodId | evidence | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `NotificationWaitSend` | Id, Title, Content, ContentHTML, Receivers, CC, BCC, CreatedTime, SendTime, MethodSent, CreatedBy, MethodConfig | notifications | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Package` | Id, Name, Type, Status, DelFlag, Price, Remark, Description, StartTime, EndTime, ImageUrl, CreatedTime | pricing-plans | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `PaymentInfo` | Id, Amount, PackageName, StartTime, EndTime, CurrencyName, CurrencyCode, Status, CreatedTime, Description, PaymentId, PaymentType | billing | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `PaymentMethod` | Id, Type, Status, Name, Config, CreateTime, UpdateTime, Remark, DelFlag | billing | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `SendMethod` | Id, Name, Config, SendMethodType, DelFlag, CreatedTime, UpdatedTime, IsActive | notifications | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Setting` | Id, Groups, Name, Keys, Value, Type, Unit, Position, CreatedTime, UpdatedTime, Description, ExecutedTime | tenants | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `SettingValue` | Id, Value, SettingId, TerminalId, CreatedTime, UpdateTime, DelFlag, IsUpdate, Version | tenants | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `SystemLog` | Id, UserId, CreatedBy, Action, Type, CreatedTime | evidence | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Terminal` | Id, TerminalId, LockerStationId, Name, Address, DisplayName, Description, PostalCode, ContactNumber, Token, DelFlag, Status | facilities | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `Transaction` | Id (long, primary key), TransactionId (string, required, varchar(50)), CancellationReason (string, varchar(500)), Status (short), Remark (string), EndBy (string, varchar(255)), DepositTime (DateTime, nullable), CollectTime (DateTime, nullable), DepositExpiryTime (DateTime, nullable), CollectExpiryTime (DateTime, nullable), PaymentExpiryTime (DateTime, nullable), CreatedTime (DateTime, nullable), UpdatedTime (DateTime, nullable), EndTime (DateTime, nullable), ReminderOverdueTime (DateTime, nullable), ReminderOverdueSended (bool), Pin (string), DelFlag (bool), IsUpdate (short), Version (long), LockerId (long), TerminalId (int, nullable), CustomerId (int, nullable), LocationId (int, nullable) | rentals | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `TransactionImage` | Id, ImageUrl, ImageName, DelFlag, CreatedTime, UpdatedTime, CaptureEvent, TransactionId | rentals | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `TransactionLog` | Id, UserId, KeyId, Action, Type, From, CreatedTime, TransactionId | evidence | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `User` | Id, Email, FullName, Avatar, Initials, MobileNumber, Status, Token, DelFlag, CreatedTime, UpdatedTime, Username, RfidNumber, NricNumber, ActivationCode, UserType, LoginAttempts, PassExpiryTime, LastLogin, Salt, IncludePermission, ExcludePermission, CustomMenu, LoginCode | identity-users | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |
| `VersionManage` | Id, VersionName, VersionId, Url, IsUpdateNow, Description, DeployTime, TerminalIds, DeployAllSystem, DelFlag, CreatedTime, UpdateTime | maintenance | Unknown | rental lineage 2024-06-29 | Implemented (2024-06-29) |

## 6. Migrations and change policy

The manifest records migration file counts per tree: hub 45 files, rental2025 tree 17 files, rental2024 tree 11 files, hub March 2025 tree 21 files. Counts give no schema content. Migration policy stays Unknown. You update this model in the same change as a schema migration.

## Traceability and status note

You trace planned entities to BMAD Section 4, to SRS requirements in the [SRS](../01-requirements/srs.md), and to ADR-002 and ADR-012 in the [ADR index](adr-index.md). You trace implemented entities via Source tags to the manifest and to controller evidence in [API contracts](../05-development/api-contracts.md) Table 1. Planned schemas carry Proposed status. No source pair gives conflicting fields for the same planned entity, and this document records no Contradictory modelling case. Model version 1.0, restated 2026-12-15 from BMAD architecture version 1.0 dated 2026-08-29.

## Appendix A. Evidence

- Lineages: Legacy code contributes hub lineage 2025-06-15 (locker hub Entity files, net8.0) and rental lineage 2024-06-29 (lockerrental Entity files, net6.0).
- Coverage: Section 5 covers 77 entity classes (41 hub lineage, 36 rental lineage). Section 3.1 covers 10 planned entities and Section 3.2 covers 9 planned relationships.
- Groups sampled in the correction pass: hub Entity files BaseEntity, Locker, and Transaction, plus the hub LogEntity folder listing; rental Entity files Locker and Transaction. Sample files give CLR types, `Column(TypeName...)` values on selected properties, index declarations, and query filters in hub files.
- You find full entity file paths in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md).
