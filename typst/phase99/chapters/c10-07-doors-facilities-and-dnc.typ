
= Doors, DNC, Hospital, and TTSH Audit

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: AUDIT-INTERN-DOORS - owner: A19-independent-technical-auditor - status: draft - evidence status: source-presence-only_]]

Status: draft. Evidence status: source-presence-only. These four snapshots use the newer `Solution_NET_APIs_SPLL` layout with a separate authentication API, kiosk app API, Relacsys admin API, and test projects. They sit outside the manifest-listed locker lineages.

== 1. Snapshot inventory

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 10, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Snapshot*], [*Files*], [*.cs*], [*Proj*], [*Ctrl*], [*Ent*], [*Non-Designer mig files*], [*Tests*], [*TFM*], [*Signals*]), [`June-11-2025/hospital-dnc-apis`], [731], [458], [12], [23], [32], [16], [3], [net8.0], [SMTP 1], [`July-28th-2025/dnc-v2-apis`], [833], [498], [12], [23], [33], [24], [3], [net8.0], [SMTP 1], [`Aug-5th-2025/dnc-v2-doors-apis`], [705], [474], [12], [23], [32], [17], [3], [net8.0], [SMTP 1], [`May-13-2025/ttsh_f5-server-apis`], [511], [429], [12], [23], [34], [13], [3], [net8.0], [SMTP 1])]]

Each tree has 12 projects: ReverseProxy gateway, Data, Entity, Helper, Mapping, Model, `APIs_Authentication`, `APIs_Kiosk_App_Service`, `APIs_Relacsys_Service`, and three test projects `Test_Kiosk_App_Service`, `Test_Library_Data`, and `Test_Relacsys_Service`. Source packages include Coravel, Dapper, FluentValidation, FluentAssertions, EF Core SQL Server, SQLite, InMemory, NUnit, Moq, NSubstitute, and `WebApplicationFactory`. The integration keyword scan found no MQTT or WebSocket hit in these four trees and one SMTP-related file each.

== 2. Domain and data model

Shared entities include `AbnormalityLog`, `ActivityLog`, `BaseEntity`, `BaseLogEntity`, `Block`, `ConsumerSurvey`, `ConsumerSurveyDetail`, `GroupUser`, `GroupUser_Location`, `GroupUser_User`, `Location`, `Locker`, `LockerLog`, `LockerSize`, `LockerTemplate`, `LoginLog`, `NotificationLog`, `NotificationTemplate`, `NotificationWaitSend`, `PublicHoliday`, `Reservation`, `ReservationLog`, `SendMethod`, `Setting`, `SettingValue`, `SmsLog`, `Terminal`, `Transaction`, `TransactionLog`, `User`, and temperature entities.

Variant entities show product differences:

- DNC v2 adds `DeliveryOrder`.
- DNC doors variants show `TemperatureLevel` and `TemperatureReport` in the shared inventory while the inventory printout for `dnc-v2-doors-apis` lists 32 entities without temperature classes; doors focus is on door or locker control.
- TTSH adds `FileLog` and `TagLog`.

`Reservation` and `ReservationLog` mark a booking or reservation domain, but they do not establish LockSys subscription plans. `GroupUser_Location` gives location-scoped admin permission, which is closer to facility assignment than the older hub lineage.

== 3. Active route behavior observed

Static route extraction on these snapshots shows active kiosk collect, deposit, and retrieve controllers, unlike the commented controllers in locker-hub-apis:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 5, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Flow*], [*hospital-dnc-apis*], [*dnc-v2-apis*], [*dnc-v2-doors-apis*], [*ttsh\_f5-server-apis*]), [Collect], [`api/collect/transaction`, `mobile-number`, `confirm`, `rating`, `generate-otp`, `verify-otp`], [`api/collect/collection-code`, `confirm`, `rating`, `signature-image`, `generate-otp`, `verify-otp`], [Same collect route family as hospital], [`api/collect/transaction`, `mobile-number`, `confirm`, `rating`], [Deposit], [`api/deposit/check-case-number`, `locker-available`, `confirm`, `create-transaction`, `transaction-prepared`, `change-locker`], [`api/deposit/check-delivery-order-number`, `locker-available`, `confirm`, `create-transaction`, `transaction-prepared`, `change-locker`], [Same deposit family as hospital], [Same deposit family as hospital], [Retrieve], [`api/retrieve/get-transaction`, `check-transaction`, `confirm`], [`get-transaction`, `check-transaction`, `confirm`], [Same as hospital], [`get-transaction`, `confirm`], [Transaction extra], [`api/transaction/end`], [`api/transaction/end`], [`api/transaction/end`], [`end`, `ignore`, `forward`, `verify-tag-info`], [Log], [`api/log/transaction`, `ab`, `door-opening`], [Same], [Same], [Same])]]

This is direct source presence for a hospital or case-based deposit and collect workflow, OTP generation and verification, signature image capture in DNC v2, and tag verification in TTSH. It is not runtime verification. The route parsing was static and no endpoint was called.

Admin and authentication route families repeat across the four trees: login with username or auth key, terminal login, staff login, refresh token, password reset and policy, location, locker, size, template, block, terminal, group permission, media, notification, send method, setting, and user administration. `APIs_Authentication` adds `location-accept` and `admin-login-by-authkey` endpoints.

== 4. Comparison with LockSys

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 3, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*LockSys area*], [*Observed source*], [*Match*]), [Tenants FR-001 to FR-007], [No tenant entity or tenant scope], [No presence], [Facilities FR-008 to FR-011], [Location, block, locker, locker size, template, group user location, terminal; no ADA field found], [Partial presence], [Assignment FR-012 to FR-017], [Reservation, availability, change-locker, dedicated terminals and locations; no documented policy engine], [Partial presence], [Access FR-018 to FR-024], [Terminal and staff auth, generate and verify OTP, terminal accept, location accept; no verified brute-force or immediate revocation flow], [Partial presence], [Parcels FR-025 to FR-030], [Active deposit, collect, retrieve, case or delivery order checks, tracking checks, signature capture, rating. No return-to-sender or damage claim flow], [Partial presence], [IT assets FR-031 to FR-036], [No item registry in these trees], [No presence], [Evidence FR-037 to FR-042], [No evidence or custody entity], [No presence], [Keys FR-043 to FR-048], [No key entity], [No presence], [Rentals FR-049 to FR-054], [Reservation and reservation log entities; no subscription plan lifecycle], [Partial presence, Assumption], [Billing FR-055 to FR-060], [Transaction data; no payment gateway package, invoice, or subscription billing found in these four trees], [No direct presence], [Maintenance FR-061 to FR-066], [No work order or maintenance entity], [No presence], [Notifications FR-067 to FR-072], [Notification template and log entities, send method, SMS logs, one SMTP signal; no push provider], [Partial presence], [Identity FR-073 to FR-078], [Separate authentication service, login, refresh, staff and terminal login, location accept, group user location permissions], [Partial presence], [Integrations FR-079 to FR-084], [No generic webhook, API key, rate limiter, or integration health code found], [No presence], [Pricing FR-085 to FR-090], [No package or pricing CRUD in the inspected route families], [No presence])]]

== 5. Findings

+ \_Newer reference architecture:\_ these trees separate the authentication service from kiosk and admin services and include three test projects. That layout is closer to a service boundary discussion than the older monolithic hub project, but it still lacks tenant isolation, identity provider SSO, and evidence or key modules.
+ \_Parcel workflow richer than hub:\_ active deposit, collect, retrieve, OTP, and signature routes exist in these trees. The hub lineage has the same controller classes but comments them out, so a builder comparing lineages must not report hub collect routes as active.
+ \_Test projects do not close G-01:\_ each of the four trees holds three test projects. No test was run and no result artifact was found.
+ \_Domain naming differs by site:\_ `check-case-number` is hospital-style, `check-delivery-order-number` is DNC v2 courier-style, and `verify-tag-info` in TTSH adds tag verification. Mapping to FR-025 to FR-030 needs product owner confirmation.
+ \_No runtime evidence:\_ .NET 8 projects exist, but build status, package vulnerability state, runtime behavior, and test outcomes are Unknown.
