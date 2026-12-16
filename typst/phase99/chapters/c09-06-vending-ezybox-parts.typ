
= EzyBox, SingHealth, and Parts Vending Audit

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: AUDIT-INTERN-VENDING - owner: A19-independent-technical-auditor - status: draft - evidence status: source-presence-only_]]

Status: draft. Evidence status: source-presence-only. These snapshots implement vending and clinic vending software and hardware controllers. They are outside the four manifest-listed locker lineages and do not satisfy a LockSys FR directly.

== 1. Snapshot inventory

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 10, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Snapshot*], [*Files*], [*.cs*], [*Proj*], [*Ctrl*], [*Ent*], [*Non-Designer mig files*], [*Tests*], [*TFM*], [*Signals*]), [`Sep-04th-2024/ezybox-APIs`], [600], [506], [6], [27], [44], [47], [0], [net8.0, netstandard2.1, netcoreapp3.1], [MQTT 3, SMTP 2, WS 10], [`Feb-04-2025/ezybox-APIs`], [576], [511], [6], [26], [44], [49], [0], [net8.0, netstandard2.1, netcoreapp3.1], [MQTT 3, SMTP 2, WS 10], [`Sep-04th-2024/ezybox-HWCs`], [154], [130], [7], [12], [9], [2], [0], [netcoreapp3.1, netstandard2.1, v4.7.2], [WS 23], [`Feb-04-2025/ezybox-HWCs`], [169], [147], [7], [12], [9], [2], [0], [net8.0, netcoreapp3.1, netstandard2.1, v4.7.2], [WS 36], [`Sep-04th-2024/singhealth`], [426], [387], [6], [25], [37], [14], [0], [netcoreapp3.1, netstandard2.0], [MQTT 3, SMTP 2, WS 10], [`Sep-04th-2024/vandingmachinehardware`], [154], [130], [7], [12], [9], [2], [0], [netcoreapp3.1, netstandard2.1, v4.7.2], [WS 23], [`Dec-1-2025/parts-vending-apis`], [527], [489], [6], [25], [44], [12], [0], [net8.0, netcoreapp3.1], [MQTT 3, SMTP 2, WS 10])]]

No group holds a test project, test result, or coverage artifact.

== 2. EzyBox and SingHealth API structure

The API snapshots use the older `sl_APIs.Controller`, `sl_APIs.Data`, `sl_APIs.Entity`, `sl_APIs.Model`, `sl_APIs_ControlHardware`, and `sl_APIs_Relacsys.Controller` layout. Controller classes cover:

- \_Vending operations:\_ `CartridgesController`, `ItemController`, `TopUpItemController`, `TestVendingmachineController`, `TransactionController`, `UnitOfMeasureController`, `KioskUpdateController`.
- \_Admin and catalog:\_ `AdminController`, `AuthController`, `BasicController`, `CategoryController`, `DashboardController`, `GroupPermissionController`, `InterOpController`, `LogController`, `MediaInfoController`, `NotificationController`, `NotificationWaitSendController`, `SendMethodController`, `SettingController`, `TerminalController`, `UserController`, `X509CertificatesController`.
- \_Clinic or polyclinic variant:\_ `PolyclinicController`, `Polyclinic` entity, `Order` and `OrderDetail` entities in EzyBox; SingHealth holds `Polyclinic`, `TopUpItem`, `TopUpItemDetail`, `Cartridge`, `Item`, `SensorReport`, and temperature entities.

Entities include `Cartridge`, `Item`, `ItemLog`, `InventoryChangeLog`, `TopUpItem`, `TopUpItemDetail`, `Order`, `OrderDetail`, `Package`, `SensorReport`, `TemperatureLevel`, `Terminal`, `Transaction`, `TransactionDetail`, `TransactionImage`, `TransactionLog`, `UnitOfMeasure`, `X509Certificate`, `CertDistinguishedName`, `CertValidityPeriod`, `Notification`, `SmsLog`, `MediaInfo`, and `GroupUser`.

Packages include EASendMail, FluentValidation, MQTTnet, EF Core SQL Server and SQLite, RestSharp, SSH.NET, and Serilog. The business domain is vending item dispensing, top-up, polyclinic or clinic flows, order creation, and hardware telemetry, not locker rental or LockSys parcel custody.

== 3. Hardware controller snapshots

`ezybox-HWCs`, `vandingmachinehardware`, and the later `Feb-04-2025/ezybox-HWCs` hold seven projects: `sl.LIBs_AccessDevice`, `sl.LIBs_Data`, `sl.LIBs_Entity`, `sl.LIBs_Kerong` or `sl.LIBs_Singhealth`, `sl.LIBs_Model`, `sl.NETAPIs_Hardware`, and `sl.Oauth_IdentityServer4`.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 2, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Element*], [*Observed source*]), [Controllers], [`APIBaseController`, `AuthsController`, `InteropController`, `LockersRelacsysController`, `LogsController`, `ServicesController`, `SettingsController`, `TerminalRelacsysController`, `TerminalsController`, `UsersController`, `WeatherForecastController`, `WebhooksController`], [Entities], [`ActivityLog`, `Locker`, `LockerLog`, `Setting`, `Terminal`, `Transaction`, `TransactionDetail`, `User`, `Webhook`], [Packages], [FluentValidation, IdentityServer4, JwtBearer, EF Core SQLite, QRCoder, RestSharp, Serilog, WindowsServices hosting, Newtonsoft.Json], [Target frameworks], [.NET Framework v4.7.2 in some projects; netcoreapp3.1, netstandard2.1, and later net8.0])]]

The hardware trees use SQLite instead of SQL Server, host as Windows services, use IdentityServer4 for OAuth, and expose a webhook entity and controller. `LockersRelacsysController` and `TerminalRelacsysController` names show reuse of locker or terminal naming in a vending hardware context. The `Locker` entity here does not establish LockSys locker behavior.

== 4. Parts vending snapshot

`Dec-1-2025/parts-vending-apis` is the newest vending snapshot by folder date. It has six projects, including `sl_APIs_ControlHardware`, and mixes net8.0 with netcoreapp3.1. Controllers include:

- `CartridgesController`, `CategoryController`, `CollectController`, `DashboardController`, `GroupPermissionController`, `InterOpController`, `ItemController`, `LocationController`, `LogController`, `MediaInfoController`, `NotificationController`, `NotificationWaitSendController`, `SendMethodController`, `SettingController`, `TerminalController`, `TestVendingmachineController`, `TopUpItemController`, `TransactionController`, `UserController`, `X509CertificatesController`.

Entities add `Cartridge`, `UnitOfMeasure`, `Order`, `OrderDetail`, `TopUpItem`, `TopUpItemDetail`, `InventoryChangeLog`, `SensorReport`, `AlarmLog`, `EcoLog`, `TemperatureLevel`, and certificate entities. Packages include SSH.NET and MQTTnet alongside EASendMail, FluentValidation, EF Core SQL Server and SQLite, and RestSharp. The controller set lacks an explicit `OrderController` despite `Order` and `OrderDetail` entities, so the order creation path stays Unknown at route level.

== 5. Comparison with LockSys

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 3, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*LockSys area*], [*Vending evidence*], [*Match*]), [Parcels FR-025 to FR-030], [Vending collect, top-up, order, and item inventory flows. No parcel pre-registration, courier deposit, or return-to-sender], [No presence], [IT assets FR-031 to FR-036], [Items and inventory changes are vending stock, not IT assets or charging lockers], [No presence], [Maintenance FR-061 to FR-066], [`InventoryChangeLog`, `SensorReport`, `AlarmLog`, and `TopUpItem` track consumables, not maintenance work orders or technicians], [Adjacent presence for FR-064 only], [Notifications FR-067 to FR-072], [Notification entities, send method routes, EASendMail, SmsLog], [Partial, analogous only], [Identity FR-073 to FR-078], [IdentityServer4 OAuth in hardware, user and group permission controllers, X509 terminal certificates], [Adjacent presence], [Integrations FR-079 to FR-084], [`WebhooksController` and `Webhook` entity in hardware; MQTT; X509 certificate endpoints], [Adjacent presence, no generic integration hub], [Facilities FR-008 to FR-011], [Location, terminal, locker-like hardware records, sensor telemetry], [Adjacent presence], [Billing FR-055 to FR-060], [Payment or top-up transaction data, no subscription billing or invoice workflow], [No direct presence])]]

== 6. Risks and observations

- \_Runtime mismatch:\_ vending hardware uses .NET Framework v4.7.2, netcoreapp3.1, and netstandard projects alongside net8.0. It cannot serve as a runtime baseline for the current .NET 8, soon .NET 10, decision.
- \_Older identity package:\_ IdentityServer4 appears in hardware projects. The audit did not verify the package version, support status, or security posture.
- \_Hardware coupling:\_ MQTT, SSH.NET, serial or device control, SQLite, and Windows service hosting show device-side patterns. These are operationally different from the LockSys multi-tenant cloud architecture.
- \_No test evidence:\_ none of the seven vending snapshots has a test project.
- \_No direct FR credit:\_ vending is adjacent evidence only. It must not be cited as implementation for LockSys parcel, maintenance, or integration requirements.
