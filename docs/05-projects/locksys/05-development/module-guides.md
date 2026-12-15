# LockSys Module Guides

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products.
Owner role: Backend Engineer ([backend-engineer.md](../../../01-roles/backend-engineer.md)).
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Provenance: full source paths and freeze details sit in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md).

You use one short section per LockSys module here. Source labels in words give each module purpose: the module feature PRD in the platform plan, backed by the BMAD coverage matrix FR range. Slice counts come from the platform plan module diagram. Mark design content Proposed. Hub lineage (2025-06-15) and rental lineage (2024-06-29) controller evidence counts as Implemented at the snapshot date for controller and route existence. Detail lives in the [module files](../modules/) and in the platform plan folder for each module. State no component beyond the sources named in each section.

Controller shape in the sampled hub lineage code: ASP.NET Core controllers delegate to injected service interfaces (ILockerService, IPackageService, IPaymentMethodService, ITransactionService, IUserService). A class-level header-key attribute (`[APIAuthenKey(HeaderAuthEnum.user_token)]`) guards each sampled controller, and action-level permission attributes (`[APIPermission(...)]`) gate each function such as CREATE, EDIT, VIEW, and DELETE. Entity names in the hub lineage data layer include Locker, LockerSize, Block, Terminal, Package, PaymentMethod, Transaction, SubTransaction, User, GroupUser, and ExternalUser. You treat route existence in a controller as evidence of a route. You treat service behaviour behind the route as Unknown until module review reads the service.

## 1. Tenants

Purpose: A Platform Admin provisions multi-tenant organisations and manages each tenant lifecycle: tenant creation, white-label branding, feature flags, SLA configuration, suspension, data export, and deletion under FR-001 to FR-007.

Components: Tenants module on PostgreSQL row-level security (ADR-002); Redis feature flags (ADR-005); monitoring for SLA settings (ADR-015). Slice count in source: 22.

Source label: platform plan tenants module PRD; BMAD architecture Section 6, FR-001 to FR-007. Lineage evidence: no tenant-named controller exists in hub lineage 2025-06-15 or rental lineage 2024-06-29, per Table 1 in [api-contracts.md](api-contracts.md). Tenant provisioning status in lineage code: Unknown. Design status: Proposed.

## 2. Facilities

Purpose: A Site Manager administers the physical hierarchy and locker estate: site, zone, bank, and unit administration plus real-time facility status under FR-008 to FR-011.

Components: Facilities module on PostgreSQL (ADR-002); MQTT telemetry ingestion (ADR-004); SignalR dashboard feed (ADR-007). Slice count in source: 52.

Source label: platform plan facilities module PRD; BMAD architecture Section 6, FR-008 to FR-011. Lineage evidence: LockerController, LockerSizeController, TerminalController, and BlockController carry active routes in hub lineage 2025-06-15 and in rental lineage 2024-06-29. Sampled hub code shows LockerController at `api/locker` with import, create, update, paginated list, get-by-id, delete, status update, and diagram actions, each action behind a permission attribute. Status: Proposed design; Implemented controller evidence by snapshot.

## 3. Assignment Engine

Purpose: The assignment engine allocates lockers under explicit rules: size-based, charging-aware, and security-level assignment, subscription and day-use allocation, and manual override under FR-012 to FR-017.

Components: Assignment engine under CQRS vertical slices (ADR-003). Slice count in source: 22.

Source label: platform plan assignment-engine module PRD; BMAD architecture Section 6, FR-012 to FR-017. Lineage evidence: no assignment-named controller exists in hub lineage 2025-06-15 or rental lineage 2024-06-29. Locker availability actions sit on locker and transaction controllers (see Table 1 in [api-contracts.md](api-contracts.md)). Allocation rule behaviour from controller inspection alone: Unknown. Design status: Proposed.

## 4. Access and Credentials

Purpose: Access control decides who may open which locker. Coverage: PIN, QR, RFID, and biometric access, brute-force protection, guest access, and credential revocation under FR-018 to FR-024.

Components: Access module with Redis credential material (ADR-005) and JWT authentication (ADR-010); RFID readers through MQTT (ADR-004); ATECC608B hardware security integration named in the platform plan technical enablers. Slice count in source: 34.

Source label: platform plan access-credentials module PRD; BMAD architecture Section 6, FR-018 to FR-024; BMAD experience document Section 3, authentication flow. Lineage evidence: AuthController and ConsumerController carry active routes in hub lineage 2025-06-15 and rental lineage 2024-06-29, including terminal login, staff login, service open locker, and face image actions. Credential validation behaviour behind those controllers: Unknown until module review inspects the services. Status: Proposed design; Implemented controller evidence by snapshot.

## 5. Parcels

Purpose: Parcel operations run the end-to-end parcel lifecycle: parcel pre-registration, courier deposit, customer pickup, overdue management, return to sender, and damage claims under FR-025 to FR-030.

Components: Parcels module with assignment allocation (ADR-003), access validation (ADR-010), and Hangfire overdue jobs (ADR-008). Slice count in source: 46.

Source label: platform plan parcels module PRD; BMAD architecture Section 6, FR-025 to FR-030; BMAD experience document Journey 2. Lineage evidence: TransactionController, SubTransactionController, and DashboardController parcel actions carry active routes in hub lineage 2025-06-15. Sampled TransactionController at `api/transaction` exposes transaction list and get, end transaction, payment logs, sub-transactions, logs, snapshots, mark-paid-outstanding, and refund marking actions. DepositController and RetrieveController exist in hub lineage 2025-06-15 with each line commented out. Claim no active deposit or retrieve route from that snapshot (see Section 5 of [api-contracts.md](api-contracts.md)). Status: Proposed design; partial Implemented controller evidence at 2025-06-15.

## 6. IT Assets

Purpose: IT asset custody tracks enterprise devices in lockers: asset registration, checkout, check-in, charging status, preventive maintenance, and MDM integration under FR-031 to FR-036.

Components: IT Assets module with access validation (ADR-010), telemetry charging status (ADR-004), Hangfire preventive schedules (ADR-008), and the integrations hub for MDM exchange. Slice count in source: 44.

Source label: platform plan it-assets module PRD; BMAD architecture Section 6, FR-031 to FR-036; BMAD experience document Journey 3. Lineage evidence: rental lineage 2024-06-29 holds ItemController, InventoryTransactionController, and ReturnItemController files with each line commented out. Claim no active IT asset route from that snapshot. IT asset behaviour from the inspected snapshots: Unknown. Design status: Proposed.

## 7. Evidence

Purpose: Evidence custody preserves records a court can rely on: evidence registration, chain of custody, access control, export, retention management, and the immutable audit trail under FR-037 to FR-042.

Components: Evidence module on PostgreSQL audit storage (ADR-002); RBAC access control (ADR-011); Hangfire retention jobs (ADR-008); Ed25519 signing service and WORM storage adapter named in the platform plan technical enablers. Slice count in source: 30.

Source label: platform plan evidence module PRD; BMAD architecture Section 6, FR-037 to FR-042; BMAD experience document Journey 4. Lineage evidence: LogController carries active routes in hub lineage 2025-06-15 (activity, login, locker, payment, notification, and abnormality logs) and in rental lineage 2024-06-29 (open locker, transaction, alarm, and system logs). Log existence counts as Implemented by snapshot. Chain-of-custody behaviour: Unknown. Design status: Proposed.

## 8. Keys

Purpose: Key custody tracks physical keys: key registration, checkout, return, access scheduling, bulk checkout, and tracking under FR-043 to FR-048.

Components: Keys module with access validation (ADR-010), telemetry tracking (ADR-004), and Hangfire access scheduling (ADR-008). Slice count in source: 22.

Source label: platform plan keys module PRD; BMAD architecture Section 6, FR-043 to FR-048. Lineage evidence: no key-named controller exists in hub lineage 2025-06-15 or rental lineage 2024-06-29. Key custody behaviour from controller inspection: Unknown. Design status: Proposed.

## 9. Rentals

Purpose: Rentals sell recurring and day-use locker access: plan management, subscription activation, usage metering, plan changes, cancellation, and renewals under FR-049 to FR-054.

Components: Rentals module with billing activation (ADR-001), TimescaleDB usage metering (ADR-012), and Hangfire renewals (ADR-008). Slice count in source: 36.

Source label: platform plan rentals module PRD; BMAD architecture Section 6, FR-049 to FR-054. Lineage evidence: TransactionController and SubTransactionController carry active rental transaction routes in hub lineage 2025-06-15. PortalController actions `rental-locker`, `payment-status`, and transaction history carry active routes in rental lineage 2024-06-29. Status: Proposed design; Implemented controller evidence by snapshot.

## 10. Billing

Purpose: Billing charges tenants and customers with a trace you can follow from invoice to payment: payment methods, invoice generation, payment processing, subscription and usage billing, and revenue reporting under FR-055 to FR-060.

Components: Billing module on Stripe (ADR-001); usage billing from TimescaleDB metering (ADR-012); WORM storage and PDF export enablers named in the platform plan for evidence and billing records. Slice count in source: 38.

Source label: platform plan billing module PRD; BMAD architecture Section 6, FR-055 to FR-060; BMAD experience document Section 3, payment flow. Lineage evidence: PaymentMethodController carries active routes in hub lineage 2025-06-15 and rental lineage 2024-06-29. Sampled hub code shows PaymentMethodController at `api/payment-method` delegating create, update, status update, paginated list, get-by-id, and delete to IPaymentMethodService. CustomerInvoiceController and InvoiceInformationController carry active routes in hub lineage 2025-06-15. WebhookController carries a Stripe payment webhook action in rental lineage 2024-06-29. Status: Proposed design; Implemented controller evidence by snapshot.

## 11. Maintenance

Purpose: Maintenance keeps the locker estate healthy: work orders, technician assignment, scheduling, parts inventory, maintenance history, and preventive maintenance under FR-061 to FR-066. The BMAD matrix maps preventive maintenance for IT assets under FR-035 in the IT Assets module.

Components: Maintenance module with Hangfire scheduling (ADR-008). Slice count in source: 28.

Source label: platform plan maintenance module PRD; BMAD architecture Section 6, FR-061 to FR-066. Lineage evidence: TerminalController carries a maintenance action in rental lineage 2024-06-29 and terminal command log actions in hub lineage 2025-06-15 and rental lineage 2024-06-29. Work-order behaviour from controller inspection: Unknown. Status: Proposed design; partial Implemented controller evidence by snapshot.

## 12. Notifications

Purpose: Notifications reach users on the right channel: email, SMS, push, webhook, and in-app notifications plus template management under FR-067 to FR-072.

Components: Notifications module on SendGrid and Twilio (ADR-001), RabbitMQ webhook events (ADR-006), and SignalR in-app delivery (ADR-007); Liquid template engine named in the platform plan enablers. Slice count in source: 26.

Source label: platform plan notifications module PRD; BMAD architecture Section 6, FR-067 to FR-072. Lineage evidence: NotificationTempleteController carries active template routes in hub lineage 2025-06-15 (spelling as in file name). NotificationController carries active routes in rental lineage 2024-06-29. SendMethodController carries active routes in hub lineage 2025-06-15 and rental lineage 2024-06-29. Status: Proposed design; Implemented controller evidence by snapshot.

## 13. Identity and Users

Purpose: Identity control governs who can act in the platform: user registration, authentication, profile management, role management, MFA, and SSO integration under FR-073 to FR-078.

Components: Identity module on JWT with TOTP MFA (ADR-010) and RBAC roles (ADR-011). Slice count in source: 36.

Source label: platform plan identity-users module PRD; BMAD architecture Section 6, FR-073 to FR-078. Lineage evidence: UserController, GroupUserController, ExternalUserController, SelfController, and AuthController carry active routes in hub lineage 2025-06-15 and rental lineage 2024-06-29. Sampled hub code shows UserController at `api/user` delegating create, update, paginated list, get-by-id, delete, delete-all, status, mass status, and reset-pass actions to IUserService under the header-key attribute and per-action permission attributes. Equivalence between the `[APIAuthenKey]` and `[APIPermission]` attributes and ADR-010 or ADR-011 behaviour: Contradictory. Status: Proposed design; Implemented controller evidence by snapshot.

## 14. Integrations

Purpose: Integrations connect LockSys to external systems: webhook management, API key management, Zapier and ERP integration, health monitoring, and rate limiting under FR-079 to FR-084.

Components: Integrations hub with OpenTelemetry health monitoring (ADR-015), Redis rate limiting (ADR-005), and RabbitMQ events (ADR-006). Slice count in source: 26.

Source label: platform plan integrations module PRD; BMAD architecture Section 6, FR-079 to FR-084. Lineage evidence: WebhookController carries an active Stripe payment webhook action in rental lineage 2024-06-29. No API key management controller exists in hub lineage 2025-06-15 or rental lineage 2024-06-29. Broader integration behaviour: Unknown. Status: Proposed design; partial Implemented controller evidence at 2024-06-29.

## 15. Pricing and Plans

Purpose: Pricing defines what each locker service costs: plan definition, pricing models, discounts, plan comparison, plan templates, and pricing analytics under FR-085 to FR-090.

Components: Pricing module under the REST contract (ADR-001), feeding rentals and billing. Slice count in source: 20.

Source label: platform plan pricing-plans module PRD; BMAD architecture Section 6, FR-085 to FR-090. Lineage evidence: PackageController, PackageBaseController, and PaymentMethodController carry active routes in hub lineage 2025-06-15 and rental lineage 2024-06-29. Sampled hub code shows PackageController at `api/package` delegating create, update, status update, paginated list, get-by-id, and delete to IPackageService, with PackageBaseController present in hub lineage 2025-06-15 and PackageController carrying the package price surface in rental lineage 2024-06-29. Status: Proposed design; Implemented controller evidence by snapshot.

## Traceability and status note

Trace each section to the platform plan module PRD and implementation plan folder named in words, to the BMAD FR range in the section, to the SAD component row in [sad.md](../03-architecture/sad.md) Section 5, and to Table 1 controller rows in [api-contracts.md](api-contracts.md) where lineage evidence exists. Full module detail sits in the [module files](../modules/). Mark design content Proposed. Mark lineage controller existence Implemented at the stated snapshot date. State no component beyond the named sources.
