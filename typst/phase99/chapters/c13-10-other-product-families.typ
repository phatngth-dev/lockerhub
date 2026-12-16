
= Other Product Families Audit

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: AUDIT-INTERN-OTHER - owner: A19-independent-technical-auditor - status: draft - evidence status: source-presence-only_]]

Status: draft. Evidence status: source-presence-only. This file covers the remaining product families that are neither the four frozen locker lineages nor the vending, doors, asset distribution, identity, or LMS groups. All groups are outside the LockSys product baseline.

== 1. Inventory

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 10, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Snapshot*], [*Files*], [*.cs*], [*Proj*], [*Ctrl*], [*Ent*], [*Non-Designer mig files*], [*Tests*], [*TFM*], [*Signals*]), [`June-20th-2024/smartoffice_apis`], [432], [341], [8], [31], [28], [13], [0], [netcoreapp3.1, net6.0, netstandard2.0], [MQTT 2, SMTP 2, WS 14], [`Dec-30th-2024/smartoffice_apis`], [463], [386], [8], [33], [31], [20], [0], [netcoreapp3.1, net6.0, netstandard2.0], [MQTT 2, SMTP 2, LDAP 2, WS 15], [`Feb-04-2025/api-server-lta`], [526], [465], [10], [30], [37], [17], [2], [net8.0], [SMTP 1, WS 1], [`Sep-11-2025/lta-apis`], [500], [465], [10], [30], [37], [17], [2], [net8.0], [SMTP 1, WS 1], [`Nov-28th-2024/citi-gym-apis`], [704], [551], [12], [25], [36], [17], [2], [net8.0], [MQTT 1, SMTP 1, Telegram 4], [`Nov-04-2025/citi-gym-apis`], [598], [501], [12], [23], [34], [10], [2], [net8.0], [MQTT 1, SMTP 1, Telegram 4], [`July-17-2024/themeparkserver`], [495], [456], [9], [30], [43], [15], [1], [netcoreapp3.1, netstandard2.0], [SMTP 2, WS 9], [`July-05th-2024/HWL`], [492], [441], [8], [32], [40], [3], [0], [netcoreapp3.1, netstandard2.0], [MQTT 3, SMTP 3, WS 14], [`Mar-11-2025/sl.netapis_imda`], [590], [544], [5], [32], [41], [76], [0], [netcoreapp3.1, netstandard2.0], [MQTT 12, SMTP 2, WS 1], [`Jan-10th-2025/api-server-rp-ose`], [420], [384], [10], [24], [29], [22], [2], [net8.0], [SMTP 1, WS 1], [`Nov-25-2024/basic_net_apis_spll`], [443], [384], [10], [24], [29], [22], [2], [net8.0], [SMTP 1, WS 1], [`May-7th-2024/ktph-server`], [430], [391], [5], [24], [36], [23], [0], [netcoreapp3.1, netstandard2.0], [MQTT 3, SMTP 2, WS 1], [`Oct-17th-2024/astar`], [366], [325], [5], [23], [32], [0], [0], [net6.0, netstandard2.0], [MQTT 3, SMTP 2, WS 1], [`May-22th-2024/ah_server`], [375], [328], [5], [22], [32], [2], [0], [net6.0, netstandard2.0], [MQTT 3, SMTP 2, WS 1], [`May-29th-2024/shtf_apis`], [657], [589], [5], [28], [55], [35], [0], [net6.0, netstandard2.0], [MQTT 9, SMTP 2, WS 3], [`Sep-10th-2024/shtf_apis`], [640], [589], [5], [28], [55], [35], [0], [net6.0, netstandard2.0], [MQTT 9, SMTP 2, WS 3], [`May-22th-2024/sl.netapis_hardware`], [123], [93], [5], [11], [7], [7], [0], [v4.7.2, netstandard2.1, net6.0, netcoreapp3.1], [WS 1], [`May-30th-2024/sl.netapis_hardware_mandai`], [129], [101], [5], [11], [7], [8], [0], [v4.7.2, net6.0, netstandard2.1, netcoreapp3.1], [SMTP 1, WS 1])]]

== 2. SmartOffice

The two SmartOffice snapshots use the older locker platform layout with 8 projects and add office-specific controllers: `APController`, `ApController`, `AutoAssignGroupController`, `EROController`, `FreeModeController`, `GroupLockerController`, `IntegrationController`, `KioskConfigController`, `KioskInfoController`, `PortalRemoteOpenController`, `TaskManagementController`, `User3rdPartyController`, and `ZoneController`.

Entities include `AP`, `AutoAssignGroup`, `ERO`, `FreeModeGroup`, `GroupLocker`, `LockerAssignmentApproval`, `TaskManagement`, `TaskManagementDetail`, `TaskLog`, `Zone`, `User3rdParty`, `Integration`, `IntegratedSyncLog`, and `EpadSyncLog` in the earlier snapshot. Packages include MQTTnet, MySql.Data, EF Core SQL Server and SQLite, EASendMail, and FluentValidation.

Comparison: `AutoAssignGroup`, `FreeModeGroup`, `GroupLocker`, and `LockerAssignmentApproval` are the closest archive evidence for assignment policy under FR-012 to FR-017. They are group and approval primitives, not a documented size, charging, or security policy engine. `TaskManagement` and `TaskLog` are adjacent to maintenance FR-061 to FR-066 but do not carry technician, parts, or preventive schedule fields. No test project exists.

== 3. LTA and RP-OSE and basic APIs

Three net8.0 solution families share 10 projects, 2 test projects, and a modern API layout:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 4, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Family*], [*Controllers of note*], [*Entities of note*], [*Comparison*]), [LTA (`Feb-04-2025`, `Sep-11-2025`)], [`CardController`, `CollectController`, `DepositController`, `ExternalUserController`, `FileController`, `RecipientController`, `ReservationController`, `TagController`, `TeamController`], [`AlternativeCard`, `File`, `FileLog`, `Reservation`, `ReservationLog`, `Tag`, `TagLog`, `Team`], [Reservation, recipient, card, and tag primitives for access and parcel-style flows. No tenant or subscription model.], [RP-OSE (`Jan-10th-2025`)], [`CollectController`, `DepositController`, `RetrieveController`, `ExternalUserController`, `LocationController`, `LockerController`, `TransactionController`], [`ExternalUser`, `GroupUser_Location`, `Location`, `Locker`, `Reservation`, `Transaction`, `NotificationTemplate`], [Modern parcel and locker flow with test projects. No evidence, key, maintenance, or billing module.], [Basic APIs (`Nov-25-2024`)], [Same 24 controller names as RP-OSE, including collect, deposit, retrieve, external user, locker, transaction], [Same 29 entity names as RP-OSE], [Base template or sibling snapshot. Treat as duplicate pattern, not independent coverage.])]]

These trees use `APIs_Authentication`, `APIs_Kiosk_App_Service`, `APIs_Relacsys_Service`, gateway, Data, Entity, Helper, Mapping, Model, and two test projects. They give stronger parcel and facility route presence than locker-hub-apis. They still hold no tenant, evidence, keys, work order, API key, or pricing analytics.

== 4. CityGym

The two CityGym snapshots use 12 projects, 2 test projects, net8.0, MQTT, and Telegram signals. The 2024 snapshot adds `CheckInManagementController`, `CustomerManagementController`, `CheckInManagement`, `CheckInManagementDetail`, and `Customer`-like management; the 2025 snapshot keeps `FaceInfoController`, `AccessLog`, `FaceInfo`, `Terminal_FaceInfo`, `SubTransaction`, and the common locker and user routes.

Comparison: CityGym is a gym access and biometric check-in product. `FaceInfo`, `Terminal_FaceInfo`, and access log entities are adjacent to FR-021 biometric access and FR-042 audit logging. `CheckInManagement` is a check-in workflow, not parcel or IT asset custody. It does not implement LockSys tenant, evidence, key, or maintenance scope. Telegram package presence is a notification signal, not mobile push under FR-069.

== 5. ThemePark and HWL

ThemePark (`July-17-2024`) and HWL (`July-05th-2024`) are theme park or hospitality locker variants with older target frameworks, MQTT, MySQL packages, and 1 test project in ThemePark only.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 3, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Element*], [*ThemePark*], [*HWL*]), [Controllers of note], [`CheckInCheckOutController`, `TagController`, `ZoneController`, `TaskManagementController`, `TerminalManagementController`, `WebHookController`, `OnlinePayController`, `PaymentController`, `PackagePriceController`], [`OnlinePayController` with Zalo pay callback, `PaymentController`, `PaymentSettingController`, `RegisterController`, `CustomerController`, `TemperatureLevelController`, `X509CertificatesController`], [Entities of note], [`LockerAssign`, `Zone`, `Tag`, `TaskManagement`, `TaskManagementDetail`, `Payment`, `PaymentInfo`, `PackagePrice`], [`Register`, `Customer`, `PaymentSetting`, `Price`, `TemperatureReport`, `PackagePrice`], [Comparison], [Check-in and check-out, zone, tag, task, terminal management, webhook, online pay], [Register and customer, online pay, temperature, payment setting, certificate])]]

ThemePark and HWL provide adjacent evidence for facility zones, check-in and check-out, payment callbacks, and terminal management. They do not implement LockSys tenant provisioning, evidence custody, key checkout, maintenance work orders, or subscription plans. The Zalo payment callback in HWL shows a second payment gateway pattern but not the Stripe and Adyen decision in C-22.

== 6. IMDA

`Mar-11-2025/sl.netapis_imda` holds 590 files, 544 C\# files, 5 projects, 32 controllers, 41 entities, 76 non-Designer migration files, no tests, and netcoreapp3.1 plus netstandard2.0 targets. It has 12 MQTT keyword hits, the highest in this family.

Controllers include `LspCompanyController`, `LspController`, `LspUserController`, `RamsDecryptionKeyController`, `InterOpController`, `ConsumerController`, `EmergencyConsumerOpenController`, `TransactionController`, `VersionManageController`, and the common locker and admin set. Entities include `LspCompany`, `LspUser`, `RamsDecryptionKey`, `KeyAccess`, `Job`, `GroupLocker`, `TransactionEvent`, `Package`, and `Payment`.

`KeyAccess` and `RamsDecryptionKey` are digital access and decryption concepts. They do not establish the physical key registry, checkout, return, or location tracking in FR-043 to FR-048. The LSP company and user entities are partner tenancy primitives but not the LockSys tenant model with slug, branding, feature flags, SLA, export, and deletion.

== 7. KTPH, ASTAR, and AH

These hospital and laboratory locker snapshots use five projects and the older locker layout:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 3, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Snapshot*], [*Distinguishing source*], [*Comparison*]), [KTPH (`May-7th-2024`)], [`AlarmLogDetail`, `SAPReport`, `Payment`, `PaymentMethod`, temperature entities, certificate entities, 23 non-Designer migration files], [Hospital locker operations with payment and SAP report naming. No tenant, evidence, key, or work order.], [ASTAR (`Oct-17th-2024`)], [23 controllers, 32 entities, zero non-Designer migration files, MySQL packages, temperature and certificate entities], [Laboratory locker operations. Zero migrations means schema provenance is absent from the snapshot.], [AH (`May-22th-2024`)], [22 controllers, 32 entities, 2 non-Designer migration files, MQTT, temperature entities], [Older hospital or facility locker variant with a thin migration set.])]]

All three have no test project and no direct LockSys multi-tenant capability.

== 8. SHTF

The two SHTF snapshots hold 589 C\# files each, 5 projects, 28 controllers, 55 entities, 35 non-Designer migration files, no tests, and net6.0 plus netstandard2.0 targets. Controllers include `CalendarController`, `CmsController`, `ConsumerController`, `EmergencyConsumerOpenController`, `FrequentlyAskedQuestionController`, `PublicHolidayController`, `ReportController`, `TemperatureLevelController`, and the common locker admin set.

Entities include `InventoryTransaction`, `InventoryTransactionItem`, `InventoryTransactionLog`, `Item`, `ItemLog`, `Model`, `PackagePrice`, `Payment`, `PaymentInfo`, `PaymentMethod`, `PinLog`, `SummaryLog`, `TemperatureLevel`, `TemperatureReport`, `TermAndCondition`, `TokenChanging`, `TopupLog`, `VersionManage`, and `X509Certificate`.

Comparison: SHTF is an asset or inventory locker variant with temperature and reporting. It gives adjacent evidence for inventory transaction and item metadata, not the LockSys IT asset module with charging, checkout, maintenance, and MDM. It has no test project. The sibling `May-29th-2024/shtf_apis__request` holds three non-code files and adds no source evidence.

== 9. Hardware API labs

`May-22th-2024/sl.netapis_hardware` and `May-30th-2024/sl.netapis_hardware_mandai` hold 11 controllers, 7 entities, 5 projects, and 7 or 8 non-Designer migration files. Target frameworks include .NET Framework v4.7.2, netstandard2.1, net6.0, and netcoreapp3.1. Packages include IdentityServer4, JwtBearer, SQLite, QRCoder, RestSharp, Serilog, and Windows service hosting in the broader hardware family.

Controllers are `AuthsController`, `LockersController`, `LockersRelacsysController`, `LogsController`, `SettingsController`, `TerminalRelacsysController`, `TerminalsController`, `UsersController`, `WeatherForecastController`, and `WebhooksController`. Entities are `ActivityLog`, `Locker`, `LockerLog`, `Setting`, `Terminal`, `User`, and `Webhook`.

Comparison: these labs show a device-side API with OAuth, SQLite, QR, and webhook primitives. They are adjacent to integration and hardware design, not a LockSys product module. No test project exists.

== 10. Cross-family findings

+ \_Product variants repeat a common codebase.\_ Locker, asset, vending, hospital, gym, theme park, and lab products reuse controller, entity, and package patterns. The archive is a portfolio of variants, not a set of independent LockSys implementations.
+ \_Assignment and maintenance evidence is shallow.\_ SmartOffice has group assignment and task entities, ThemePark has task management, and asset variants have inventory transactions. None implements the FR-012 to FR-017 policy engine or FR-061 to FR-066 work order lifecycle.
+ \_Payment callbacks vary by product.\_ Rental has Stripe; HWL and ThemePark have online pay and Zalo callback patterns; vending has top-up. This widens gateway choice and reinforces the need to settle C-22 before design reuse.
+ \_Test projects cluster in newer net8.0 trees.\_ LTA, CityGym, RP-OSE, and basic APIs hold two test projects each. Older net6.0 and netcoreapp3.1 trees hold none. Test presence still says nothing about execution under G-01.
+ \_No family holds tenant isolation, evidence custody, physical key management, or pricing analytics.\_ Those remain the largest LockSys capability gaps in the archive.
