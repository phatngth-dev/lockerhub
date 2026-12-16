---
id: AUDIT-INTERN-RENTAL
title: locker-rental-apis and lockerrental Lineage Audit (AUDIT-INTERN-RENTAL)
status: draft
owner: A19-independent-technical-auditor
reviewers:
  - A1-repository-evidence-analyst
evidence_status: source-presence-only
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# locker-rental-apis and lockerrental Lineage Audit

Status: draft. Evidence status: source-presence-only. Source labels: locker-rental-apis lineage (June 15 2025) and lockerrental lineage (June 29 2024). Both trees sit in the source freeze manifest and the current archive. Presence counts prove source text only.

## 1. Identity and structure

| Item | locker-rental-apis (2025-06-15) | lockerrental (2024-06-29) |
|---|---:|---:|
| Files counted | 538 | 518 |
| C# files | 457 | 446 |
| Projects | 6 | 6 |
| Solutions | 1 | 1 |
| Controller files | 42 (35 unique class names) | 42 (35 unique class names) |
| Active route-bearing controller files | 33 (27 unique active class names) | 33 (27 unique active class names) |
| Entity class files | 36 | 36 |
| Non-Designer migration files | 9 (17 total) | 6 (11 total) |
| Test projects | 0 | 0 |
| Target frameworks | net6.0, netstandard2.0, net8.0 | net6.0, netstandard2.0, net8.0 |
| Integration packages of note | MQTTnet 4.1.4.563, Stripe.net 45.6.0, EASendMail 7.7.0.5 | MQTTnet, EASendMail, Stripe references |
| Keyword signals | MQTT 9 files, Stripe 5, SMTP 2, WebSocket 2 | MQTT 9 files, Stripe 4, SMTP 2, WebSocket 2 |

Projects use the `sl_APIs.Controller`, `sl_APIs.Data`, `sl_APIs.Entity`, `sl_APIs.Model`, `sl_APIs_Relacsys.Controller`, and `sl_APIs_Interop` layout. Relacsys `appsettings.json` top-level keys include `AppSettings`, `HostURLConfig`, `ConnectionStrings`, `WebConfig`, `MediaSetting`, `StripeConfig`, `UrlUpdateCache`, and `AllowedHosts`. The audit read key names only and copied no secret value. The EASendMail reference supports an email transport presence signal; actual delivery was not tested.

## 2. Snapshot relationship and C-09

The contradiction log records that locker-rental-apis and lockerrental share 446 relative C# paths: 414 files are byte-identical, 32 differ, and 11 paths exist only in the 2025 snapshot. The 2025 tree adds migration scripts and small code changes but keeps the same project layout, controller class set, and entity names.

Neither rental snapshot has a test project, test result, CI record, or coverage artifact. Both carry Stripe references in controllers and services. The 2025 snapshot is the later source candidate for this lineage, while the 2024 snapshot documents the earlier state. The current repository still has no canonical tree decision, so G-04 and C-09 remain open.

## 3. Active route surface

Static route parsing found 42 controller files, 35 unique controller class names, and 33 route-bearing files with 27 unique active class names. Nine files hold zero active route methods: two `APIBaseController` files plus `ConsumerController`, `EmergencyConsumerOpenController`, `InventoryTransactionController`, `ItemController`, `LspController`, `ReturnItemController`, and `X509CertificatesController`. Those seven feature controllers are fully or effectively commented out, so the audit does not list their routes as active.

Active route families in locker-rental-apis (June 15 2025):

| Area | Representative active routes |
|---|---|
| Kiosk auth and service | `terminal-login`, `staff-login`, `verify-otp`, `get-data-terminal`, `login-log`, `logout`, `update-cache`, `service-open-locker`, `ablog` |
| Locker and log | `api/locker/update-status`, `lockers`, `check-locker-available`, `report-locker-door-opening`; `api/log/open-locker`, `transaction-log`, `open-locker-offline`, `transaction-log-offline`, `sync-token`, `ablog` |
| Kiosk terminal and media | `api/terminal/settings`, `maintenance`, `active`, `close-app`, `list-locker-size`, `faqs`, `temperature-levels`, `noti-from-kiosk`; `api/media-info/get-all-cms-info`, `get-media-info`; `api/upload/transaction-image`, `loginlog-image`, `eco-image` |
| Consumer transaction flow | `change-locker`, `check-tracking-no`, `verify-tracking-no`, `update-capture-sign-info`, `transaction-info`, `confirm-collect`, `rating`, `transaction-list`, `confirm-retrieve`, `availability-locker`, `confirm-deposit` |
| Admin auth and basic data | `api/auth/user-login`, `refresh-token`, `user-update-pass`, `forgot-password`, `logout`, `start-system`, `decryption-value`, `encryption-value`, `check-token-reset-pass`, `get-password-policy`; `api/basic` lookups for group permissions, locker sizes, blocks, currencies, packages, locations, lockers, users, terminals, workflow settings, password policy, locker templates, send methods |
| Admin location and locker setup | `api/location` list, get, URLs, PIN export, create, terminal detail; `api/locker`, `api/lockersize`, `api/locker-template`, `api/block` CRUD and query routes |
| Admin content and configuration | `api/cms`, `api/currency`, `api/faq`, `api/notification`, `api/media-info`, `api/setting`, `api/send-method`, `api/term-and-condition`, `api/group-permission`, `api/payment-method` |
| Admin transaction and dashboard | `api/dashboard/get-active-parcels-info`, `get-locker-utilization-info`; `api/transaction` get, list, end, sub-transactions, logs, snapshots; `api/portal/login` |
| Stripe webhook | `POST api/webhook/stripe-payment` |

## 4. Stripe checkout and webhook evidence

The rental lineage holds the only Stripe package reference and route evidence among the four manifest-listed locker trees.

- **Checkout creation:** `sl_APIs_Relacsys.Controller/Services/Booking/TerminalBooking.cs` references `Stripe.Checkout`, `Stripe`, and `PaymentService.CreatePaymentAsync`. Source text links a terminal booking path to Stripe checkout payment creation.
- **Webhook endpoint:** `sl_APIs_Relacsys.Controller/Controller/WebhookController.cs` defines `POST api/webhook/stripe-payment`, reads and verifies the `Stripe-Signature` header, handles `CheckoutSessionAsyncPaymentSucceeded` and `CheckoutSessionCompleted`, updates `PaymentInfo` and `Transaction` status, and sends a notification.
- **Configuration:** Relacsys `appsettings.json` includes a `StripeConfig` key at the top level. Values were not inspected or copied.
- **Status:** direct source presence for Stripe checkout session creation and a signed webhook handler. Compilation, secret handling, signature tolerance, idempotency, replay defense, failure retries, and live gateway behavior stay Unknown.

This evidence bears on contradiction C-22 (FR-057 names Stripe while the billing PRD names Stripe and Adyen) and C-40 (webhook ownership between integrations and notifications). The webhook is a payment gateway callback, not a generic webhook registration and management feature under FR-079.

## 5. Comparison with LockSys

| LockSys area | Rental lineage observation | Match label |
|---|---|---|
| Tenant management FR-001 to FR-007 | No tenant entity, no tenant scope, no white-label, feature flag, SLA, export, or deletion flow in classes | No presence |
| Facilities FR-008 to FR-011 | `Location`, `Block`, `Terminal`, `Locker`, `LockerSize`, `LockerTemplate`, kiosk diagram and query routes | Partial presence |
| Assignment FR-012 to FR-017 | `availability-locker`, `change-locker`, package and size data. No documented parcel-size assignment policy or charging-aware IT asset assignment | Partial presence, Assumption |
| Access FR-018 to FR-024 | Terminal login, staff and user login, OTP verify route, PIN export route, locker open and offline open. No clear credential validation, brute-force counter, or revocation workflow in source | Partial presence |
| Parcels FR-025 to FR-030 | Active `confirm-collect`, `confirm-deposit`, `confirm-retrieve`, transaction info, tracking number check, rating survey, overdue query naming in other trees. No clear pre-registration, courier deposit, return-to-sender, or damage claim workflow in reviewed rental routes | Partial presence |
| IT assets FR-031 to FR-036 | None. Item and inventory controllers are commented out | No presence |
| Evidence FR-037 to FR-042 | None | No presence |
| Keys FR-043 to FR-048 | None | No presence |
| Rentals FR-049 to FR-054 | Booking and payment services exist, package price exists. No recurring subscription, plan lifecycle, upgrade or downgrade, or renewal entity and flow confirmed | Partial presence, contradiction C-67 and C-68 |
| Billing FR-055 to FR-060 | `PaymentMethod`, `PaymentInfo`, `Payment`, booking checkout, Stripe webhook, transaction status update. No invoice generation, subscription billing, usage metering, or revenue analytics in route list | Partial presence |
| Maintenance FR-061 to FR-066 | None | No presence |
| Notifications FR-067 to FR-072 | `Notification`, `NotificationTemplate`, `NotificationLog`, `NotificationWaitSend`, `SendMethod`, EASendMail package, notification send method route | Partial presence |
| Identity FR-073 to FR-078 | `User`, `GroupUser`, login, refresh, password reset, password policy, group permissions, OTP route. No SSO or MFA flow confirmed | Partial presence |
| Integrations FR-079 to FR-084 | Stripe webhook only. No generic webhook management, API key lifecycle, Zapier, ERP, health, or rate limiting | No presence for FR-079 to FR-084 scope |
| Pricing FR-085 to FR-090 | `Package`, `PackagePrice`, dashboard utilization. No plan comparison, discount, template, pricing analytics, or A/B testing | Partial presence |

## 6. Findings and risks

1. **Stripe evidence is real source presence, not an approved architecture.** The rental lineage gives a working reference for gateway callback handling, but the current docs still conflict on Stripe versus Adyen and on webhook ownership.
2. **Booking name does not settle the LockSys rental model.** The code uses booking and locker transaction language, while FR-049 to FR-054 describe plan management, activation, metering, upgrade, cancellation, and renewal. C-67 and C-68 need owner decisions before any mapping becomes authoritative.
3. **No test evidence exists in either rental snapshot.** G-01 remains open.
4. **The two rental snapshots duplicate paths.** The archive should not be counted twice as independent implementation coverage.
5. **Legacy code is single-tenant and configuration-driven.** It stores gateway and broker configuration in appsettings key blocks and has no tenant isolation model, so builders cannot treat it as a LockSys data-model baseline.
