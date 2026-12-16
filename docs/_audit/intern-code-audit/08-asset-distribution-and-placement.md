---
id: AUDIT-INTERN-ASSETS
title: Asset Distribution, CSIT, HTX, and Placement Audit (AUDIT-INTERN-ASSETS)
status: draft
owner: A19-independent-technical-auditor
reviewers:
  - A1-repository-evidence-analyst
evidence_status: source-presence-only
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Asset Distribution, CSIT, HTX, and Placement Audit

Status: draft. Evidence status: source-presence-only. This file covers asset distribution snapshots, CSIT and HTX derivatives, and placement v2 snapshots. None sits inside the four manifest-listed locker lineages.

## 1. Snapshot inventory

| Snapshot | Files | .cs | Proj | Ctrl | Ent | Non-Designer mig files | Tests | TFM | Signals |
|---|---:|---:|---:|---:|---:|---:|---:|---|---|
| `Aug-5th-2025/asset-distribution-apis` | 692 | 599 | 5 | 29 | 52 | 53 | 0 | net6.0, netstandard2.0 | MQTT 9, SMTP 2, LDAP 1, WS 2 |
| `Augst-15-2024/csit_apis` | 608 | 580 | 5 | 28 | 51 | 49 | 0 | net6.0, netstandard2.0 | MQTT 9, SMTP 2, WS 3 |
| `May-13th-2024/csit_apis` | 657 | 580 | 5 | 28 | 51 | 49 | 0 | net6.0, netstandard2.0 | MQTT 9, SMTP 2, WS 3 |
| `May-13th-2024/csit_server` | 592 | 564 | 5 | 27 | 50 | 46 | 0 | net6.0, netstandard2.0 | MQTT 9, SMTP 2, WS 3 |
| `June-12th-2024/htx_cid_server` | 558 | 516 | 6 | 26 | 54 | 3 | 0 | net6.0, netstandard2.0, net8.0 | MQTT 9, SMTP 2, WS 3 |
| `June-12th-2024/htx_cid_request` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `June-22-2024/placement_v2_server` | 496 | 465 | 5 | 31 | 41 | 30 | 0 | netcoreapp3.1, netstandard2.0 | MQTT 9, SMTP 2, WS 1 |
| `Mar-24-2025/placement_v2_server` | 493 | 465 | 5 | 31 | 41 | 30 | 0 | netcoreapp3.1, netstandard2.0 | MQTT 9, SMTP 2, WS 1 |

No snapshot holds a test project or result artifact. The CSIT API pair shares 580 C# files, 5 projects, 28 controllers, and 51 entity names across two date folders. The audit treats them as likely duplicate snapshots and does not count them as independent implementations. The placement v2 pair shows the same 465 C# files and same controller and entity counts across June 2024 and March 2025.

## 2. Asset distribution API

`Aug-5th-2025/asset-distribution-apis` uses the `sl_APIs.Controller`, `sl_APIs.Data`, `sl_APIs.Entity`, `sl_APIs.Model`, and `sl_APIs_Relacsys.Controller` layout. Target frameworks are net6.0 and netstandard2.0. Packages include Dapper, EASendMail, FluentValidation, MQTTnet, EF Core SQL Server and SQLite, RestSharp, Serilog, and certificate authentication.

Controllers cover `AdminController`, `AuthController`, `BasicController`, `BlockController`, `CategoryController`, `CmsController`, `ConsumerController`, `DashboardController`, `GroupPermissionController`, `InventoryTransactionController`, `ItemController`, `LocationController`, `LockerController`, `LockerSizeController`, `LockerTemplateController`, `LogController`, `MediaInfoController`, `ModelController`, `MonthlyReportController`, `NotificationController`, `PortalController`, `ReturnItemController`, `SendMethodController`, `SettingController`, `TerminalController`, `TransactionController`, `UploadController`, and `UserController`.

The entity set holds both base locker platform tables and asset distribution additions:

- Asset and inventory: `Category`, `Item`, `ItemLog`, `Model`, `InventoryTransaction`, `InventoryTransactionItem`, `InventoryTransactionLog`.
- Commercial and reporting: `MonthlyReport`, `PackagePrice`, `Payment`, `PaymentInfo`, `PaymentMethod`, `TopupLog`.
- Credentials and certificates: `X509Certificate`, `CertDistinguishedName`, `CertValidityPeriod`, `PinLog`, `TokenChanging`, `TokenChangingLog`.
- Platform core: `AlarmLog`, `Block`, `Cms`, `ConsumerSurvey`, `EmergencyConsumerOpen`, `GroupUser`, `Language`, `Location`, `Locker`, `LockerLog`, `LockerSize`, `LockerTemplate`, `MediaInfo`, `Notification`, `NotificationWaitSend`, `PublicHoliday`, `SendMethod`, `Setting`, `SettingValue`, `SmsLog`, `SystemLog`, `TermAndCondition`, `Terminal`, `Transaction`, `TransactionImage`, `TransactionLog`, `User`, `VersionManage`.

The overlap of locker, payment, CMS, certificate, and asset inventory classes shows the asset distribution product reuses a common locker platform codebase. It is not the IT asset module described in FR-031 to FR-036, which requires charging checks, preventive maintenance, and MDM or CMDB integration.

## 3. CSIT and HTX snapshots

The CSIT API and server snapshots keep the same five-project pattern and share entity names with asset distribution: `Category`, `Item`, `InventoryTransaction`, `ItemLog`, `Locker`, `LockerSize`, `PackagePrice`, `Payment`, `PaymentInfo`, `PinLog`, `TermAndCondition`, `Transaction`, `X509Certificate`, `EmergencyConsumerOpen`, `ConsumerSurvey`, and certificate classes. The 2024 CSIT API folder date is August 15 2024, and the other pair is May 13 2024. All use net6.0 and netstandard2.0, MQTTnet, EF Core SQL Server and SQLite, EASendMail, and RestSharp. No test project exists.

`June-12th-2024/htx_cid_server` holds 558 files, 516 C# files, 6 projects, 26 controllers, 54 entities, 3 non-Designer migration files, and net6.0, netstandard2.0, and net8.0 targets. It adds a sixth project to the shared pattern and has the largest entity count in this family. Its sibling `htx_cid_request` is one file with no C# content.

## 4. Placement v2 snapshots

The two placement v2 snapshots use the older `sl_APIs.Controller` plus `sl_APIs_Relacsys.Controller` layout with five projects targeting netcoreapp3.1 and netstandard2.0. Controllers include `AdminController`, `AuthController`, `BasicController`, `BlockController`, `CmsController`, `ConsumerSurveyDetailController`, `CurrencyController`, `DashboardController`, `EmergencyConsumerOpenController`, `GroupPermissionController`, `LanguageController`, `LocationController`, `LockerController`, `LockerSizeController`, `LogController`, `MediaInfoController`, `NotificationController`, `NotificationWaitSendController`, `PackagePriceController`, `PaymentMethodController`, `PublicHolidayController`, `SendMethodController`, `SettingController`, `TermAndConditionController`, `TerminalController`, `TokenChangingController`, `TransactionController`, `UploadController`, `UserController`, and `VersionManageController`.

Entities include `Block`, `Cms`, `Currency`, `ConsumerSurvey`, `EmergencyConsumerOpen`, `Language`, `Location`, `Locker`, `LockerSize`, `Notification`, `NotificationWaitSend`, `PackagePrice`, `Payment`, `PaymentInfo`, `PaymentMethod`, `PublicHoliday`, `SendMethod`, `Setting`, `SettingValue`, `SmsLog`, `TermAndCondition`, `Terminal`, `TokenChanging`, `TokenChangingLog`, `TopupLog`, `Transaction`, `TransactionImage`, `TransactionLog`, `User`, `VersionManage`, `X509Certificate`, and certificate classes. The product naming says placement, while the entity surface uses locker rental and payment terms. Requirement mapping therefore stays Assumption until a product owner confirms the placement domain.

## 5. Comparison with LockSys

| LockSys area | Asset, CSIT, HTX, placement evidence | Match |
|---|---|---|
| Facilities FR-008 to FR-011 | Location, block, locker, size, template, terminal queries and admin routes | Partial presence |
| Assignment FR-012 to FR-017 | Availability, change-locker, package price, placement flows. No policy engine or charging rule | Partial presence, Assumption |
| Access FR-018 to FR-024 | Auth, PIN-related entities, certificate classes, token changing, terminal login variants. No brute-force or revocation verification | Partial presence |
| Parcels FR-025 to FR-030 | Transaction, collect and deposit primitives in shared code; no direct case or delivery order in asset distribution route families | Partial presence |
| IT assets FR-031 to FR-036 | `Item`, `Model`, `Category`, `InventoryTransaction`, `ReturnItem` give asset inventory primitives. No charging status, maintenance schedule, IT asset checkout, or MDM or CMDB | Adjacent presence |
| Evidence FR-037 to FR-042 | No evidence or custody entity | No presence |
| Keys FR-043 to FR-048 | No key entity | No presence |
| Rentals FR-049 to FR-054 | `PackagePrice`, placement and monthly reports; no subscription lifecycle | Partial presence |
| Billing FR-055 to FR-060 | `Payment`, `PaymentInfo`, `PaymentMethod`, top-up logs, monthly report; no Stripe package, invoice workflow, subscription billing, or usage billing | Partial presence |
| Maintenance FR-061 to FR-066 | `ItemLog`, `InventoryChangeLog`-style records are stock history; no work orders or technician assignment | No direct presence |
| Notifications FR-067 to FR-072 | Notification and template entities, send method, SMS logs, EASendMail reference | Partial presence |
| Identity FR-073 to FR-078 | User, group permission, login, token changing, certificate login; no SSO or MFA flow verified | Partial presence |
| Integrations FR-079 to FR-084 | MQTT and portal or certificate connectivity; no generic webhook, API key, Zapier, ERP, health, or rate limiter | No direct presence |
| Pricing FR-085 to FR-090 | PackagePrice CRUD and monthly report; no plan comparison, discount, template, or pricing analytics | Partial presence |

## 6. Findings

1. **Common platform reuse:** asset distribution, CSIT, HTX, and placement share entity and controller vocabulary with locker rental. The archive shows product variants, not separate architectures.
2. **Duplicate snapshot risk:** the CSIT API pair and placement pair have identical file and class counts. Treating each folder as new implementation inflates coverage.
3. **Asset modules are adjacent:** inventory transaction and item metadata exist, but the LockSys IT asset requirement set needs charging state, check-in and checkout actor rules, maintenance linkage, and MDM or CMDB sync. Those fields and integrations are absent from reviewed source.
4. **No test evidence:** none of the eight groups holds a test project.
5. **Runtime drift:** net6.0 and netcoreapp3.1 targets are older than the net8.0 tree and move further from the .NET 10 support decision in C-13 and G-02.
