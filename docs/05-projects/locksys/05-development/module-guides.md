# LockSys Module Guides

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products.
Owner role: Backend Engineer (`docs/01-roles/backend-engineer.md`).
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Writers give one short guide section per LockSys module. Writers take each module purpose from the feature PRD subtitle in the matching ways-of-work folder and from the BMAD coverage matrix FR range. Writers take slice counts from the platform plan module diagram in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md`. Writers mark design content Proposed. Writers mark SSSS controller evidence Implemented at the snapshot date in the path and only for controller and route existence. Writers keep detail in the module files under `docs/05-projects/locksys/modules/` and in the ways-of-work folder for each module. Writers state no component beyond the sources named in each section.

## 1. Tenants

Purpose: Writers provision multi-tenant organisations and manage each tenant lifecycle. The module covers tenant creation, white-label branding, feature flags, SLA configuration, suspension, data export, and deletion under FR-001 to FR-007.

Key components: Tenants module on PostgreSQL row-level security (ADR-002); Redis feature flags (ADR-005); monitoring for SLA settings (ADR-015). Slice count in source: 22.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-001 to FR-007. SSSS evidence: no tenant-named controller exists in either snapshot tree inspected for `docs/05-projects/locksys/05-development/api-contracts.md` Table 1. Status: Proposed design; SSSS tenant provisioning Unknown.

## 2. Facilities

Purpose: Writers administer the physical hierarchy and locker estate. The module covers site, zone, bank, and unit administration plus real-time facility status under FR-008 to FR-011.

Key components: Facilities module on PostgreSQL (ADR-002); MQTT telemetry ingestion (ADR-004); SignalR dashboard feed (ADR-007). Slice count in source: 52.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-008 to FR-011. SSSS evidence: LockerController, LockerSizeController, TerminalController, and BlockController carry active routes in both snapshot trees (Implemented at 2025-06-15 in `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/` and at 2024-06-29 in `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/`). Status: Proposed design; Implemented controller evidence by snapshot.

## 3. Assignment Engine

Purpose: Writers allocate lockers under explicit rules. The module covers size-based, charging-aware, and security-level assignment, subscription and day-use allocation, and manual override under FR-012 to FR-017.

Key components: Assignment engine under CQRS vertical slices (ADR-003). Slice count in source: 22.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-012 to FR-017. SSSS evidence: no assignment-named controller exists in either snapshot tree. Locker availability actions exist on locker and transaction controllers (see Table 1 in `docs/05-projects/locksys/05-development/api-contracts.md`). Writers mark allocation rule behaviour Unknown from controller inspection alone. Status: Proposed design; SSSS assignment behaviour Unknown.

## 4. Access and Credentials

Purpose: Writers validate who may open which locker. The module covers PIN, QR, RFID, and biometric access, brute-force protection, guest access, and credential revocation under FR-018 to FR-024.

Key components: Access module with Redis credential material (ADR-005) and JWT authentication (ADR-010); RFID readers through MQTT (ADR-004); ATECC608B hardware security integration named in the platform plan technical enablers. Slice count in source: 34.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-018 to FR-024; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md` Section 3 authentication flow. SSSS evidence: AuthController and ConsumerController carry active routes in both trees, including terminal login, staff login, service open locker, and face image actions (Implemented at 2025-06-15 and 2024-06-29 respectively; see Table 1). Writers mark credential validation behaviour behind those controllers Unknown until module review inspects the services. Status: Proposed design; Implemented controller evidence by snapshot.

## 5. Parcels

Purpose: Writers run the end-to-end parcel lifecycle. The module covers parcel pre-registration, courier deposit, customer pickup, overdue management, return to sender, and damage claims under FR-025 to FR-030.

Key components: Parcels module with assignment allocation (ADR-003), access validation (ADR-010), and Hangfire overdue jobs (ADR-008). Slice count in source: 46.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-025 to FR-030; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md` Journey 2. SSSS evidence: TransactionController, SubTransactionController, and DashboardController parcel actions carry active routes in the 2025-06-15 hub tree. DepositController and RetrieveController exist in that tree with every line commented out, so writers claim no active deposit or retrieve route from that snapshot (see Section 5 of `docs/05-projects/locksys/05-development/api-contracts.md`). Status: Proposed design; partial Implemented controller evidence at 2025-06-15.

## 6. IT Assets

Purpose: Writers manage enterprise device custody in lockers. The module covers asset registration, checkout, check-in, charging status, preventive maintenance, and MDM integration under FR-031 to FR-036.

Key components: IT Assets module with access validation (ADR-010), telemetry charging status (ADR-004), Hangfire preventive schedules (ADR-008), and the integrations hub for MDM exchange. Slice count in source: 44.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-031 to FR-036; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md` Journey 3. SSSS evidence: lockerrental ItemController and InventoryTransactionController and ReturnItemController exist with every line commented out at 2024-06-29, so writers claim no active IT asset route from that snapshot. Writers mark IT asset behaviour Unknown from the inspected snapshots. Status: Proposed design; SSSS evidence Unknown (commented out files only).

## 7. Evidence

Purpose: Writers preserve legally usable custody records. The module covers evidence registration, chain of custody, access control, export, retention management, and the immutable audit trail under FR-037 to FR-042.

Key components: Evidence module on PostgreSQL audit storage (ADR-002); RBAC access control (ADR-011); Hangfire retention jobs (ADR-008); Ed25519 signing service and WORM storage adapter named in the platform plan technical enablers. Slice count in source: 30.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-037 to FR-042; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md` Journey 4. SSSS evidence: LogController carries active routes in both trees (activity, login, locker, payment, notification, and abnormality logs at 2025-06-15; open locker, transaction, alarm, and system logs at 2024-06-29). Writers mark log existence Implemented by snapshot and chain-of-custody behaviour Unknown. Status: Proposed design; Implemented controller evidence by snapshot.

## 8. Keys

Purpose: Writers track physical key custody. The module covers key registration, checkout, return, access scheduling, bulk checkout, and tracking under FR-043 to FR-048.

Key components: Keys module with access validation (ADR-010), telemetry tracking (ADR-004), and Hangfire access scheduling (ADR-008). Slice count in source: 22.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-043 to FR-048. SSSS evidence: no key-named controller exists in either snapshot tree inspected. Writers mark key custody behaviour Unknown from controller inspection. Status: Proposed design; SSSS evidence Unknown.

## 9. Rentals

Purpose: Writers sell recurring and day-use locker access. The module covers plan management, subscription activation, usage metering, plan changes, cancellation, and renewals under FR-049 to FR-054.

Key components: Rentals module with billing activation (ADR-001), TimescaleDB usage metering (ADR-012), and Hangfire renewals (ADR-008). Slice count in source: 36.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-049 to FR-054. SSSS evidence: TransactionController and SubTransactionController carry active rental transaction routes at 2025-06-15. PortalController actions `rental-locker`, `payment-status`, and transaction history carry active routes at 2024-06-29 in `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/PortalController.cs` (Implemented 2024-06-29). Status: Proposed design; Implemented controller evidence by snapshot.

## 10. Billing

Purpose: Writers bill tenants and customers correctly. The module covers payment methods, invoice generation, payment processing, subscription and usage billing, and revenue reporting under FR-055 to FR-060.

Key components: Billing module on Stripe (ADR-001); usage billing from TimescaleDB metering (ADR-012); WORM storage and PDF export enablers named in the platform plan for evidence and billing records. Slice count in source: 38.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/billing/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-055 to FR-060; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md` Section 3 payment flow. SSSS evidence: PaymentMethodController carries active routes in both trees. CustomerInvoiceController and InvoiceInformationController carry active routes at 2025-06-15. WebhookController carries a Stripe payment webhook action at 2024-06-29. Status: Proposed design; Implemented controller evidence by snapshot.

## 11. Maintenance

Purpose: Writers keep the locker estate healthy. The module covers work orders, technician assignment, scheduling, parts inventory, maintenance history, and preventive maintenance under FR-061 to FR-066. The BMAD matrix also maps preventive maintenance for IT assets under FR-035 in the IT Assets module.

Key components: Maintenance module with Hangfire scheduling (ADR-008). Slice count in source: 28.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/maintenance/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-061 to FR-066. SSSS evidence: TerminalController carries a maintenance action at 2024-06-29 and terminal command log actions at both snapshots. Writers mark work-order behaviour Unknown from controller inspection. Status: Proposed design; partial Implemented controller evidence by snapshot.

## 12. Notifications

Purpose: Writers notify users on the right channel. The module covers email, SMS, push, webhook, and in-app notifications plus template management under FR-067 to FR-072.

Key components: Notifications module on SendGrid and Twilio (ADR-001), RabbitMQ webhook events (ADR-006), and SignalR in-app delivery (ADR-007); Liquid template engine named in the platform plan enablers. Slice count in source: 26.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/notifications/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-067 to FR-072. SSSS evidence: NotificationTempleteController carries active template routes at 2025-06-15 (spelling as in file name). NotificationController carries active routes at 2024-06-29. SendMethodController carries active routes in both trees. Status: Proposed design; Implemented controller evidence by snapshot.

## 13. Identity and Users

Purpose: Writers control who can act in the platform. The module covers user registration, authentication, profile management, role management, MFA, and SSO integration under FR-073 to FR-078.

Key components: Identity module on JWT with TOTP MFA (ADR-010) and RBAC roles (ADR-011). Slice count in source: 36.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/identity-users/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-073 to FR-078. SSSS evidence: UserController, GroupUserController, ExternalUserController, SelfController, and AuthController carry active routes in both trees (Implemented at 2025-06-15 and 2024-06-29; see Table 1). Writers mark the equivalence between SSSS `[APIAuthenKey]` and `[APIPermission]` attributes and ADR-010 or ADR-011 behaviour Contradictory. Status: Proposed design; Implemented controller evidence by snapshot.

## 14. Integrations

Purpose: Writers connect LockSys to external systems. The module covers webhook management, API key management, Zapier and ERP integration, health monitoring, and rate limiting under FR-079 to FR-084.

Key components: Integrations hub with OpenTelemetry health monitoring (ADR-015), Redis rate limiting (ADR-005), and RabbitMQ events (ADR-006). Slice count in source: 26.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/integrations/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-079 to FR-084. SSSS evidence: WebhookController carries an active Stripe payment webhook action at 2024-06-29. No API key management controller exists in either tree inspected. Writers mark broader integration behaviour Unknown. Status: Proposed design; partial Implemented controller evidence at 2024-06-29.

## 15. Pricing and Plans

Purpose: Writers configure what each locker service costs. The module covers plan definition, pricing models, discounts, plan comparison, plan templates, and pricing analytics under FR-085 to FR-090.

Key components: Pricing module under the REST contract (ADR-001), feeding rentals and billing. Slice count in source: 20.

Source paths: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/pricing-plans/prd.md`; `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 6 FR-085 to FR-090. SSSS evidence: PackageController, PackageBaseController, and PaymentMethodController carry active routes in both trees (PackageBaseController present at 2025-06-15; PackageController carries the package price surface at 2024-06-29). Status: Proposed design; Implemented controller evidence by snapshot.

## Traceability and status note

Writers trace each section to its ways-of-work PRD and implementation plan folder, to the BMAD FR range named in the section, to the SAD component row in `docs/05-projects/locksys/03-architecture/sad.md` Section 5, and to Table 1 controller rows in `docs/05-projects/locksys/05-development/api-contracts.md` where SSSS evidence exists. Writers place full module detail in `docs/05-projects/locksys/modules/` files. Writers mark design content Proposed and SSSS controller existence Implemented at the stated snapshot date. Writers state no component beyond the named sources.
