
= locker-hub-apis Lineage Audit

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: AUDIT-INTERN-HUB - owner: A19-independent-technical-auditor - status: draft - evidence status: source-presence-only_]]

Status: draft. Evidence status: source-presence-only. Source label: locker-hub-apis lineage, folder date June 15 2025. This tree sits in the source freeze manifest and in the current archive. Presence counts prove source text only; the tree was not built or run.

== 1. Lineage identity and structure

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 2, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Item*], [*Observed value*]), [Files counted], [605], [C\# files], [539], [Projects], [10], [Solutions], [1], [Controller files], [36 (33 unique class names, matching the freeze manifest)], [Active route-bearing controller files], [32 (29 unique active class names)], [Entity class files under Entities], [41], [Migration files], [45 total, 23 non-Designer files (scripts plus model snapshot)], [Test projects], [2], [Target framework], [net8.0 across projects], [External packages of note], [MQTTnet and MQTTnet.Extensions.ManagedClient 4.3.7.1207, Telegram.Bot 22.7.2], [Integration keyword signals], [MQTT 6 files, Telegram 7, SMTP 1, WebSocket 2, Stripe 0, LDAP 0])]]

The solution uses eight product and library projects plus two test projects: `gateway/ReverseProxy`, `library/Data`, `library/Entity`, `library/Helper`, `library/Mapping`, `library/Model`, `src/APIs_Kiosk_App_Service`, `src/APIs_Relacsys_Service`, `test/Test_Kiosk_App_Service`, and `test/Test_Relacsys_Service`. Data access uses Entity Framework Core SQL Server with Dapper; SQLite appears only in the Relacsys test project. The `gateway/ReverseProxy` project is a minimal ASP.NET Core project with Swagger and a weather template; source holds no YARP or reverse proxy package reference. Configuration files carry key names only in this audit; secret values were not copied.

The folder date is June 15 2025, but the migration names include `20250718030657_Update-change-request-fee-overnight`, `20250718072150_update-subtransaction-remin`, and later 2025 scripts. This repeats the freeze manifest warning that folder dates and file modification dates can differ. The audit keeps the folder label and records the later script names as evidence, not as a new canonical date.

== 2. Data model observed

Entity class files cover the locker operations core:

- Facilities and hardware: `Block`, `Location`, `Locker`, `LockerSize`, `LockerTemplate`, `Terminal`, `PublicHoliday`.
- Transactions: `Transaction`, `SubTransaction`, `PaymentLog`, `TransactionImage`, `CommandLog`.
- Users and permissions: `User`, `GroupUser`, `ExternalUser`, `FaceInfo`.
- Catalog and commercial data: `Package`, `PackageBase`, `PaymentMethod`, `Currency`, `TermAndCondition`, `TermAndConditionDetail`, `InvoiceInformation`, `InvoiceInformationDetail`.
- Notifications and settings: `NotificationTemplate`, `NotificationWaitSend`, `SendMethod`, `Setting`, `SettingValue`, `KioskLanguage`.
- Logging and audit: `LogEntity` files, `BaseEntity`.

Sampled entity properties confirm fields such as `BaseEntity` with `id`, `created_time`, `updated_time`, `is_deleted`, and `remark`; `ExternalUser` with name, email, card number, login code, mobile number, status, and type; `GroupUser` with locker system, kiosk app, and LMS root permission fields, `access_all_terminal`, and user and terminal links; `InvoiceInformation` with VAT, company, tax, address, postal code, status, expiry, transaction link, and detail rows; and `CommandLog` with content, response time, status, terminal link. These fields describe source structure only. No database was created or queried.

The entity list has no tenant, tenant-scoped account, subscription, work order, key, evidence record, API key, or integration registration class. The data model is single-operator and locker-operation centered.

== 3. Active route families

Static parsing found active route attributes in 32 controller files and 29 unique class names. The table groups the active surface. It does not claim that every route returns data or passes authorization at runtime.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 3, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Controller family*], [*Representative active routes*], [*Requirement relevance*]), [Kiosk Auth and Terminal], [`api/auth/terminal-login`, `admin-login`, `staff-login`, `terminal-hwc`, `service-open-locker`, `service-ab-log`; `api/terminal/settings`, `disable-locker`, `ab-log`, `packages`, `locker-sizes`, `payment-methods`, `term-and-conditions`, `get-sync`, `check-sensor-data`, `device-information`, `command-log`], [Access, terminal operations, settings, catalog reads], [Kiosk Transaction and SubTransaction], [`api/transaction` GET/POST, `{id}/sub-transactions`, `{id}/snapshot`, `transaction-log`, `{transaction_id}/transaction-log`, `payment-log`, `{transaction_id}/payment-log`, `{transaction_id}/invoice-information`; `api/sub-transaction` update and list], [Parcel and locker transaction workflow, invoice capture, payment log], [Kiosk Consumer], [`api/consumer/face-image`, `face-info`, `faces-info`], [Biometric credential presence, not LockSys biometric verification], [Relacsys Auth and Self], [`api/auth/login`, `refresh-token`, `logout`, `token-reset-pass`, `set-pass`, `forgot-pass`, `password-policy`, `start-system`, `test-decrypt-data`, `test-encrypt-data`; `api/self` profile, password update, access-code generate and revoke], [Identity, password policy, access code generation and revoke], [Basic and admin lookup], [`api/basic/terminals`, `terminals-dedicated`, `blocks`, `locker-sizes`, `users`, `group-users`, `external-users`, `send-method`, `package-bases`, `payment-methods`, `kiosk-languages`, `currencies`, `term-and-conditions`], [Facilities, user, catalog, and settings lookup], [Locker, size, template], [`api/locker` import, create, update, list, get, delete, `status/{id}`; `api/locker-size` CRUD; `api/layout-template` CRUD and preview], [Facilities and configuration], [External users and group users], [`api/external-user` CRUD, `import`, `promote/{id}`, status and mass actions; `api/group-user` CRUD], [Identity and permissions], [Currency, language, terms, settings], [CRUD for `api/currency`, `api/kiosk-language`, `api/term-and-condition`; `api/setting` workflow, system, kiosk-app, password-policy get and update], [Configuration and policy], [Media, notifications, send method], [`api/media/up-file`; `api/notification-template` create, get, list, update, delete, `init-template`, `send-test`; `api/send-method` CRUD], [Notifications and content], [Dashboard and transactions], [`api/dashboard/recents`, `transactions/parcel`, `locker/active`, `locker-sizes/report`, `revenue/locker-sizes`, `revenue/today`, `revenue/range`, `revenue/terminals`, `rating`, `revenue/packages`; `api/transaction` admin list, get, end, sub-transactions, logs, snapshots], [Reporting and transaction administration], [Payment method], [`api/payment-method` update, get, delete, `{id}/status`], [Payment method management], [Package and package base], [CRUD and status actions for `api/package` and `api/package-base`], [Pricing and package catalog], [Invoice information and customer invoice], [`api/invoice-information` list; `api/customer_invoice/{transaction_id}` get and update], [Invoice capture])]]

The materialized package price, subscription recurring billing, checkout gateway, webhook handling, refund, usage metering, and revenue analytics claims are not supported by this route list. Dashboard revenue endpoints show reporting primitives only.

== 4. Commented-out and absent surfaces

The audit verified by direct file read that these files hold one non-comment code line and large commented blocks:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 4, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*File*], [*Total lines*], [*Non-comment code lines*], [*Audit effect*]), [`CollectController.cs`], [123], [1], [No active collect route claim], [`DepositController.cs`], [98], [1], [No active deposit route claim], [`RetrieveController.cs`], [102], [1], [No active retrieve route claim], [`CollectService.cs`], [528], [1], [No active collect workflow claim], [`DepositService.cs`], [261], [1], [No active deposit workflow claim], [`RetrieveService.cs`], [225], [1], [No active retrieve workflow claim], [`RatingReportController.cs`], [49], [1], [No active rating report claim])]]

Static route extraction must therefore treat these entries as commented source, not live endpoints. The archive provides no build artifact or runtime log to prove any active endpoint works.

== 5. Integration and security observations

- \_MQTT:\_ MQTTnet references sit in Kiosk and Relacsys projects. Source files under Kiosk `Services/MQTT` include background service, real-time client base, client maker, and send service classes. This gives direct presence for device messaging primitives, but no sustained load or broker test exists.
- \_Telegram:\_ the Helper project references `Telegram.Bot` 22.7.2 and seven files contain Telegram references. Source presence exists; delivery behavior is Unknown.
- \_SMTP:\_ the keyword scan found one SMTP-related file hit, but no SMTP package reference appeared in the inspected project files. Notification template test sending exists as a route. Email transport mechanism stays Unknown.
- \_Authentication:\_ terminal login uses an API token header attribute, kiosk admin and staff login use API token attributes, and Relacsys auth includes login, refresh, logout, password reset, set password, password policy, token reset, and encrypt and decrypt test routes. The audit found no explicit MFA flow, brute-force lockout counter, rate-limiter policy, or tenant role hierarchy in the reviewed files. Those capabilities stay Unknown or absent.
- \_Access codes:\_ `SelfController` exposes access-code state, generate, and revoke routes. This is direct presence for a code lifecycle primitive; the code format, expiry, single-use rule, and brute-force rule were not verified.
- \_Stripe:\_ zero Stripe references appear in locker-hub-apis. Payment gateway processing is not present in this lineage.

== 6. Test project presence

Two test projects exist: `Test_Kiosk_App_Service` and `Test_Relacsys_Service`. Their source includes NUnit, xUnit, Moq, NSubstitute, FluentAssertions, Shouldly, EF Core InMemory, SQLite, and `WebApplicationFactory` references. The Relacsys test folder includes service tests for location, locker size, terminal, user, and send method plus fixtures and SQL Server test database helpers. A static attribute scan found 63 test attribute occurrences across the test source.

This proves test source presence only. The audit ran zero test command. No test result, pass count, coverage value, CI log, or environment record exists in the archive. G-01 remains open.

== 7. Comparison summary

Against the current LockSys set, locker-hub-apis gives the strongest direct presence for facilities configuration, terminal operations, locker and transaction administration, template and media management, basic notification templates, user and group management, password policy, currency, terms, and package catalog. It gives no direct presence for tenant provisioning, white-label branding, feature flags, SLA management, ADA tracking, proof of charging or RFID, evidence custody, keys, maintenance work orders, API keys, generic webhook registration, Zapier, ERP, or pricing analytics. Its parcel collect, deposit, and retrieve flows are commented out. Detailed FR mapping sits in 05-locker-vs-locksys-matrix.md.

Related contradiction links: C-01 on implementation existence, C-09 on duplicate lineages, C-13 on runtime support, C-36 on LDAP outside frozen trees, C-40 on webhook ownership, and C-57 to C-61 on parcel scope. Known gaps G-01, G-02, and G-04 still apply.
