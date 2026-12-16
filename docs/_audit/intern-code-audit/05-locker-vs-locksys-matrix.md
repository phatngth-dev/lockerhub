---
id: AUDIT-INTERN-MATRIX
title: Archive Code to LockSys Requirement Matrix (AUDIT-INTERN-MATRIX)
status: draft
owner: A19-independent-technical-auditor
reviewers:
  - A1-repository-evidence-analyst
  - A0-documentation-architect
evidence_status: source-presence-only
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Archive Code to LockSys Requirement Matrix

Status: draft. Evidence status: source-presence-only. This file compares observed source in `SSSS/Intern` with the 90 FR rows in the [LockSys SRS](../../05-projects/locksys/01-requirements/srs.md) and the 15 module files under `docs/05-projects/locksys/modules/`. Every LockSys FR keeps its current Proposed status. A match label records source presence, not verified behavior.

## 1. Match rule

| Label | Rule |
|---|---|
| Direct presence | A named controller, route, entity, or package matches the requirement capability. Runtime behavior stays Unknown. |
| Partial presence | Building blocks exist but the workflow, fields, validation, or full scope is incomplete in source. |
| Adjacent presence | A nearby capability in another product family informs design only and does not satisfy the LockSys requirement. |
| No presence | No matching source was found in entity, route, controller, package, or targeted keyword review. |
| Unknown | The archive lacks the code or runtime evidence needed to decide. |

## 2. Module summary

| Module | FR range | Main archive evidence | Overall comparison |
|---|---|---|---|
| [tenants](../../05-projects/locksys/modules/tenants.md) | FR-001 to FR-007 | None. Entity and route lists show single-operator user management, no tenant entity or tenant scope. | No presence |
| [facilities](../../05-projects/locksys/modules/facilities.md) | FR-008 to FR-011 | `Location`, `Block`, `Terminal`, `Locker`, `LockerSize`, `LockerTemplate`; MQTTnet services; dashboard endpoints. No ADA field found. | Partial presence |
| [assignment-engine](../../05-projects/locksys/modules/assignment-engine.md) | FR-012 to FR-017 | Availability checks, locker sizes, change-locker, package catalog. No documented size, charging, or security policy engine. Contradictions C-18 and C-19. | Partial presence, Assumption |
| [access-credentials](../../05-projects/locksys/modules/access-credentials.md) | FR-018 to FR-024 | Terminal and user auth, access-code generate and revoke, PIN export, face-image upload, offline open. No documented brute-force counter or full credential revocation flow. Contradictions C-14 to C-17. | Partial presence |
| [parcels](../../05-projects/locksys/modules/parcels.md) | FR-025 to FR-030 | Rental confirm-deposit, confirm-collect, confirm-retrieve, transaction info, tracking checks, rating survey. Hub collect, deposit, and retrieve are commented out. No return-to-sender or damage claim flow found. Contradictions C-57 to C-61. | Partial presence |
| [it-assets](../../05-projects/locksys/modules/it-assets.md) | FR-031 to FR-036 | Asset distribution has `Item`, `Model`, `Category`, `InventoryTransaction`, `ReturnItem`; no charging status, IT asset checkout, MDM, or CMDB. Contradictions C-41 to C-46. | Adjacent presence only |
| [evidence](../../05-projects/locksys/modules/evidence.md) | FR-037 to FR-042 | No evidence entity, custody chain, retention, legal hold, or immutable audit implementation found. Generic log tables exist. Contradictions C-26 to C-31. | No presence |
| [keys](../../05-projects/locksys/modules/keys.md) | FR-043 to FR-048 | No key registry, RFID key tag, checkout, return, or location entity found. Contradictions C-47 to C-51. | No presence |
| [rentals](../../05-projects/locksys/modules/rentals.md) | FR-049 to FR-054 | Package and package-price entities, transaction booking, Stripe checkout. No subscription plan lifecycle, metering, upgrade, cancellation, or renewal flow confirmed. Contradictions C-67 to C-69. | Partial presence |
| [billing](../../05-projects/locksys/modules/billing.md) | FR-055 to FR-060 | `PaymentMethod`, `PaymentInfo`, `Payment`, `InvoiceInformation`, `CustomerInvoice`, Stripe webhook, revenue dashboard endpoints. No subscription or usage billing engine. Contradictions C-22 to C-25, C-40. | Direct and partial presence |
| [maintenance](../../05-projects/locksys/modules/maintenance.md) | FR-061 to FR-066 | No work order, technician, schedule, or maintenance history entity. `TaskManagement` in SmartOffice and vending parts are adjacent only. Contradictions C-52 to C-54. | No presence, adjacent only |
| [notifications](../../05-projects/locksys/modules/notifications.md) | FR-067 to FR-072 | Email package and SMTP signals, SMS log entities, notification templates and send method routes, Telegram package in hub, payment webhook in rental. No push provider found. Contradictions C-55, C-56. | Partial presence |
| [identity-users](../../05-projects/locksys/modules/identity-users.md) | FR-073 to FR-078 | `User`, `GroupUser`, `ExternalUser`, login, refresh, password reset and policy, group permissions, self profile and avatar routes. LDAP projects outside frozen trees. No MFA or SSO flow confirmed. Contradictions C-35 to C-38, C-36. | Direct and partial presence |
| [integrations](../../05-projects/locksys/modules/integrations.md) | FR-079 to FR-084 | Stripe webhook only; API token header attributes; no generic webhook management, API key lifecycle, Zapier, ERP, health monitor, or rate limiter found. Contradictions C-39, C-40, C-51. | Partial presence for FR-079 and FR-080 only |
| [pricing-plans](../../05-projects/locksys/modules/pricing-plans.md) | FR-085 to FR-090 | Package and package-price catalog, dashboard revenue endpoints. No plan comparison, discount, plan template, or pricing experiment flow. Contradictions C-62 to C-66. | Partial presence |

## 3. FR-level matrix

| FR | Requirement summary | Strongest archive evidence | Match | Notes |
|---|---|---|---|---|
| FR-001 | Create tenants with unique slug and plan | None; entity lists hold no tenant class | No presence | Single-operator model |
| FR-002 | White-label branding per tenant | Media, CMS, layout templates in locker trees; no tenant branding | No presence | Layout templates are physical locker layouts |
| FR-003 | Feature flags per tenant | None | No presence | No flag service or tenant scope |
| FR-004 | SLA parameters per tenant | None | No presence | No SLA entity or setting |
| FR-005 | Suspend tenants with data preservation | User status actions exist; no tenant suspension | No presence | User status is not tenant lifecycle |
| FR-006 | Export tenant data JSON or CSV | Location PIN export route only | No presence | PIN export is not tenant data export |
| FR-007 | Delete tenant with PII anonymization | User delete and delete-all routes only | No presence | No anonymization or tenant deletion |
| FR-008 | Hierarchical facilities | `Location`, `Block`, `Locker`, `LockerSize`, `LockerTemplate`, `Terminal`; floor or group permission locations | Partial presence | Names differ from Site, Zone, LockerBank, LockerUnit |
| FR-009 | Real-time dashboard with WebSocket | Dashboard endpoints; MQTT real-time services; WebSocket keyword hits | Partial presence | WebSocket push behavior Unknown; no test run |
| FR-010 | MQTT telemetry from hardware | MQTTnet clients in hub, rental, DNC, asset, vending trees; sensor and command routes | Direct presence | Broker and load behavior Unknown; NFR-002 untested |
| FR-011 | ADA compliance per facility | No ADA field found in entity or route review | No presence | Unknown if hardware config carries ADA outside reviewed files |
| FR-012 | Auto-assign locker by parcel size | Availability and locker-size routes, package reads | Partial presence | No documented assignment policy engine |
| FR-013 | Charging-aware IT asset assignment | No charging field found; no IT asset assignment route | No presence | Adjacent asset inventory is not charging locker assignment |
| FR-014 | Security-level assignment for evidence | No evidence or security-level entity | No presence | Contradiction C-18 on mode scope |
| FR-015 | Subscription-based locker assignment | `Package`, `PackagePrice`, transaction links | Partial presence | No recurring subscription assignment flow confirmed |
| FR-016 | Day-use locker assignment | Transaction and availability primitives; rental booking route | Partial presence | No explicit day-use policy or duration rule observed |
| FR-017 | Manual override of automated assignment | Admin locker status, `change-locker`, EndTransaction, remote unlock routes | Partial presence | Override audit and policy limits not verified |
| FR-018 | PIN-based access validation | PIN export route; access-code generate and revoke; terminal and kiosk auth | Partial presence | No validated PIN entry flow in reviewed routes |
| FR-019 | QR code access validation | QR code packages in HWL and LTA hardware; kiosk auth routes | Adjacent presence | QRCoder package in non-locker hardware, not locker QR validation |
| FR-020 | RFID access validation | `AddCardToLocker` in HWL hardware controller | Adjacent presence | No RFID validation route in locker trees |
| FR-021 | Biometric access validation | `FaceInfo`, consumer face-image and face-info routes in hub; CityGym face service | Partial presence | Template storage and match latency Unknown; C-17 |
| FR-022 | Brute-force protection | No lockout counter or rate policy found in reviewed auth | Unknown | Audit found no explicit implementation; absence not proof |
| FR-023 | Guest access with temporary credentials | `ExternalUser`, access-code generate and revoke; commented emergency consumer open | Partial presence | No guest lifecycle confirmed |
| FR-024 | Revoke credentials immediately | `SelfController` access-code revoke; user status and delete routes | Partial presence | Propagation to devices not verified |
| FR-025 | Parcel pre-registration | Deposit and transaction primitives; pre-registration route not found | Partial presence | Deposit workflow in hub is commented out |
| FR-026 | Courier deposit workflow | Rental `confirm-deposit`; hub Deposit commented out | Partial presence | No runtime verification |
| FR-027 | Customer pickup with QR or PIN | Rental `confirm-collect`; hub Collect commented out; OTP route | Partial presence | No proof of QR or PIN pickup completion |
| FR-028 | Overdue parcel management | `GetTransactionsOverdue` in HWL and adjacent task trees; transaction logs | Partial presence | Hold rules absent; C-58 timing conflict |
| FR-029 | Return-to-sender workflow | `ReturnItemController` commented in rental; return-item in asset distribution | No presence | Asset return is not parcel return-to-sender |
| FR-030 | Damage claims | No damage claim entity or route | No presence | Contradiction C-59 scope |
| FR-031 | Register IT assets with metadata | Asset distribution `Item`, `Model`, `Category`, `ItemLog` | Adjacent presence | Asset distribution domain differs from IT asset registry |
| FR-032 | IT asset checkout with charging check | Inventory transaction and return item primitives | Adjacent presence | No charging state field found |
| FR-033 | IT asset check-in workflow | Inventory transaction and item return primitives | Adjacent presence | No charging check and actor model conflict C-41 |
| FR-034 | Monitor charging status real-time | No charging or battery telemetry field found in reviewed entities | No presence | Requires hardware profile evidence |
| FR-035 | Schedule preventive maintenance | No work order or preventive schedule entity | No presence | SmartOffice task management is adjacent |
| FR-036 | Integrate with MDM or CMDB | No MDM or CMDB connector found | No presence | Contradiction C-43 lists specific connectors |
| FR-037 | Register evidence with metadata | No evidence entity | No presence | No evidence domain in entity lists |
| FR-038 | Track chain of custody | No custody event entity | No presence | C-28 hardware mechanisms unresolved |
| FR-039 | Evidence access control by role | `GroupUser`, group permission routes, permission fields in hub and admin trees | Adjacent presence | Permission primitives exist; no evidence-specific role model |
| FR-040 | Export evidence with chain of custody | No evidence export route | No presence | C-31 format obligations unresolved |
| FR-041 | Evidence retention for seven years | No retention policy or deletion workflow | No presence | C-26 and C-30 conflict |
| FR-042 | Immutable audit trail | Activity, access, locker, transaction, login, alarm logs exist | Partial presence | Log tables exist; immutability and append-only behavior Unknown |
| FR-043 | Register keys with RFID tags | No key entity or tag registry | No presence | Locker RFID hardware is not key registry |
| FR-044 | Key checkout | No key entity or checkout route | No presence | No key module source |
| FR-045 | Key return | No key return route | No presence | No key module source |
| FR-046 | Access scheduling for keys | No key schedule or calendar link | No presence | LTA reservation is locker booking, not key schedule |
| FR-047 | Bulk key checkout | No key bulk operation | No presence | No key module source |
| FR-048 | Real-time key location tracking | No key location entity or reader flow | No presence | No key module source |
| FR-049 | Manage subscription plans | `Package`, `PackageBase`, `PackagePrice` CRUD in locker families | Partial presence | Package catalog is not a subscription plan lifecycle; C-62 |
| FR-050 | Activate subscriptions | No subscription entity or activation route | No presence | Payment success in Stripe is transaction-related, not plan activation |
| FR-051 | Track usage metrics | Dashboard utilization and revenue endpoints; transaction and locker logs | Partial presence | Metrics primitives exist; no metering contract |
| FR-052 | Plan upgrades and downgrades | No plan change flow | No presence | Package CRUD does not perform plan migration |
| FR-053 | Plan cancellations | No cancellation workflow | No presence | No subscription state for cancellation |
| FR-054 | Manage renewals | No subscription renewal flow; migration reminders are not renewal | No presence | C-69 timing values unresolved |
| FR-055 | Manage payment methods | `PaymentMethod`, admin CRUD and status routes; terminal payment method lookup | Direct presence | PCI-DSS handling not verified; NFR-034 untested |
| FR-056 | Generate invoices | `InvoiceInformation`, `InvoiceInformationDetail`, `CustomerInvoice` routes | Partial presence | Invoice metadata capture present; PDF and tax rules Unknown |
| FR-057 | Process payments via Stripe | Rental Stripe.net 45.6.0, checkout creation, signed webhook handler | Direct presence | Gateway scope conflict C-22; webhook behavior not run |
| FR-058 | Subscription billing | No recurring billing entity or scheduler found | No presence | No invoice subscription cycle |
| FR-059 | Usage-based billing | No metering or overage charge engine | No presence | Dashboard metrics are reporting only; C-63 |
| FR-060 | Revenue reporting | Dashboard revenue by today, range, locker size, terminal, package | Direct presence | Analytics scope and accuracy not verified; NFR-001 untested |
| FR-061 | Create maintenance work orders | No work order entity; SmartOffice `TaskManagement` adjacent | No presence | Adjacent task tool is not maintenance work order |
| FR-062 | Assign technicians | No technician entity or assignment route | No presence | Contradiction C-52 and duplicate test issue C-54 |
| FR-063 | Schedule maintenance | No maintenance schedule entity | No presence | No scheduler evidence |
| FR-064 | Manage parts inventory | Vending `TopUpItem`, `Cartridge`, `Order`, `InventoryChangeLog`; asset `InventoryTransaction` | Adjacent presence | Vending parts are not maintenance parts inventory |
| FR-065 | Track maintenance history | Locker, transaction, alarm, and system log entities | Partial presence | Operational logs exist; no maintenance record lifecycle |
| FR-066 | Schedule preventive maintenance | No preventive maintenance flow | No presence | Contradiction C-44 shares scope with IT assets |
| FR-067 | Send email notifications | EASendMail in rental; SMTP keyword hits; notification template send test | Direct presence | Delivery and template rendering not tested |
| FR-068 | Send SMS notifications | `SmsLog` entities, send method entities and CRUD routes | Partial presence | SMS provider call not verified in review |
| FR-069 | Send push notifications | No iOS or Android push provider found; Telegram package in hub | No presence | Telegram bot is not mobile push; C-07 and G-06 |
| FR-070 | Send webhook notifications | Rental `POST api/webhook/stripe-payment` with signature verification | Partial presence | Payment callback only; generic notification webhook absent |
| FR-071 | Send in-app notifications | `Notification`, `NotificationWaitSend`, notification CRUD, kiosk notification route | Partial presence | No full in-app inbox UI or read state verified |
| FR-072 | Manage notification templates | `NotificationTemplate` entity and CRUD, init and send-test routes | Direct presence | Channel rendering and approvals Unknown |
| FR-073 | Register users | `UserController` create, `ExternalUser` import and promote, CityGym user management | Direct presence | Password and lifecycle policy not verified |
| FR-074 | Authenticate users | Login, refresh token, logout, password reset, terminal login, staff login, OTP route | Direct presence | MFA and session hardening not verified; NFR-011 untested |
| FR-075 | Manage user profiles | `SelfController` profile and password update; user avatar and status routes | Direct presence | Privacy rules not verified |
| FR-076 | Manage roles and permissions | `GroupUser`, `GroupPermissionController`, locker system, kiosk app, LMS root permission fields | Direct presence | Permission granularity differs from LockSys RBAC |
| FR-077 | Support MFA | Rental `verify-otp` route; OTP generation in commented emergency open | Partial presence | No complete MFA enrollment and challenge flow found |
| FR-078 | Integrate SSO providers | Jan-01st-2025 LDAP projects; IdentityServer4 in hardware OAuth; SAML and OIDC not found | Adjacent presence | C-36 records LDAP outside frozen trees; SSO provider scope open |
| FR-079 | Manage webhooks | Rental Stripe webhook handler; no webhook registry or subscription CRUD | Partial presence | C-40 ownership conflict |
| FR-080 | Manage API keys | `APIAuthenKey` header attributes and token settings; no API key CRUD entity found | Partial presence | Token auth presence, not full key lifecycle or rotation |
| FR-081 | Integrate with Zapier | No Zapier code or connector found | No presence | C-39 connector scope |
| FR-082 | Integrate with ERP | No ERP connector found | No presence | C-39 connector scope |
| FR-083 | Monitor integration health | No integration health endpoint or monitor found; Serilog logging exists | No presence | Logging is not integration health |
| FR-084 | Enforce API rate limiting | No rate limiter middleware or policy found in reviewed project files | Unknown | Negative search only; not verified at runtime |
| FR-085 | Define subscription plans | `Package` and `PackageBase` CRUD in hub; package structures in rental and asset trees | Partial presence | Physical or service package catalog differs from plan definition; C-62 |
| FR-086 | Support pricing models | `PackagePrice` and `PackagePriceController` in HWL, placement, and rental families | Partial presence | No usage or tiered model confirmed; C-63 |
| FR-087 | Manage discounts | No discount code or promotion entity found | No presence | No promo workflow |
| FR-088 | Plan comparison | No comparison endpoint or UI code in archive | No presence | Archive is backend and LMS only |
| FR-089 | Plan templates | No subscription plan template; `LockerTemplate` is physical layout | No presence | Naming collision risk only |
| FR-090 | Pricing analytics | Dashboard revenue endpoints; no pricing experiment or A/B code | Partial presence | A/B scope conflict C-64; no pricing analytics model |

## 4. Cross-cutting comparison findings

- **Single-tenant architecture:** no tenant entity, tenant key, row-level security policy, or tenant provisioning route appears in the archive. This blocks direct reuse for FR-001 to FR-007 and NFR-008.
- **Predecessor, not product baseline:** the locker lineages map to operational facilities, transactions, templates, and some billing and identity primitives. They do not map to the LockSys multi-tenant SaaS contract.
- **Requirement conflicts surface in source:** Stripe exists in rental but not hub (C-22), LDAP exists outside frozen trees (C-36), webhook ownership is split (C-40), and booking versus subscription scope is unresolved (C-67 and C-68). Source presence does not resolve those conflicts.
- **Test presence is not test evidence:** 30 groups hold test projects, including 2 in locker-hub-apis, but the archive holds no result artifact and the audit ran zero test command. G-01 stays open.
- **Runtime baseline:** source targets net6.0, net8.0, netcoreapp3.1, netstandard, and .NET Framework v4.7.2. The current docs target .NET 8, whose support ended 2026-11-10 per C-13 and G-02. The archive gives no update to the needed .NET 10 decision.
