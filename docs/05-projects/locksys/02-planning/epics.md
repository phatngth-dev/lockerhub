# Epics: LockSys

Status: Proposed planning intent. Writers restate the 15 epics, goals, requirement coverage, ordered stories, and cross-epic dependencies from the BMAD epics document in the frozen source archive, with epic priority from Section 3 of the BMAD PRD outline in the frozen source archive and story status from the BMAD sprint status document in the frozen source archive. Readers find full source paths in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md).

Writers count 91 stories across the 15 epics from the story files and sprint-status records. The epic map delivery tracking states 87 stories. Writers preserve that claim as a claim and log the totals conflict under contradiction C-02 in `10-maintenance/contradiction-log.md`. Epic 1 carries in-progress status in sprint status while its stories carry backlog or ready-for-dev status. Writers log that tension under contradiction C-11.

## Epic summary

| Epic | Goal | FR coverage | Stories | Priority | Blocked by | Blocks | Sprint status |
|---|---|---|---|---|---|---|---|

| Epic 1: Tenant Management & Onboarding | Enable multi-tenant provisioning with white-label branding, feature flags, and compliance-ready data isolation. | FR-001 to FR-007 | 7 | Must | None (foundation epic) | Epic 10 (Billing), Epic 13 (Identity), Epic 14 (Integrations) | in-progress (epic level in sprint status) |
| Epic 2: Facility & Locker Management | Manage hierarchical facilities (Site → Zone → LockerBank → LockerUnit) with real-time dashboards and telemetry ingestion. | FR-008 to FR-011 | 5 | Must | Epic 1 (Tenant RLS) | Epic 3 (Assignment), Epic 11 (Maintenance) | backlog |
| Epic 3: Locker Assignment Engine | Auto-assign lockers based on size, charging, security, and subscription modes with manual override support. | FR-012 to FR-017 | 6 | Must | Epic 2 (Facilities), Epic 1 (Tenants) | Epic 5 (Parcels), Epic 6 (IT Assets), Epic 7 (Evidence) | backlog |
| Epic 4: Access Control & Authentication | Validate PIN, QR, RFID, and biometric credentials with brute-force protection and instant revocation. | FR-018 to FR-024 | 7 | Must | Epic 1 (Tenants), Epic 13 (Identity) | Epic 5 (Parcels), Epic 6 (IT Assets), Epic 7 (Evidence), Epic 8 (Keys) | backlog |
| Epic 5: Parcel Delivery & Pickup | Manage parcel pre-registration, courier deposit, customer pickup, and overdue handling. | FR-025 to FR-030 | 6 | Must | Epic 3 (Assignment), Epic 4 (Access) | Epic 10 (Billing), Epic 12 (Notifications) | backlog |
| Epic 6: IT Asset Management | Register IT assets with checkout/check-in workflows, charging monitoring, and MDM integration. | FR-031 to FR-036 | 6 | Must | Epic 3 (Assignment), Epic 4 (Access) | Epic 11 (Maintenance) | backlog |
| Epic 7: Evidence Management | Manage evidence with chain of custody, role-based access, and 7-year retention. | FR-037 to FR-042 | 6 | Must | Epic 3 (Assignment), Epic 4 (Access) | Epic 12 (Notifications) | backlog |
| Epic 8: Key Management | Register keys with RFID tags, manage checkout/return, and enforce access scheduling. | FR-043 to FR-048 | 6 | Must | Epic 3 (Assignment), Epic 4 (Access) | Epic 10 (Billing) | backlog |
| Epic 9: Rentals & Subscriptions | Manage subscription plans, usage metering, upgrades/downgrades, and renewals. | FR-049 to FR-054 | 6 | Must | Epic 1 (Tenants), Epic 15 (Pricing) | Epic 10 (Billing) | backlog |
| Epic 10: Billing & Payments | Process payments via Stripe, generate invoices, and manage subscription/usage-based billing. | FR-055 to FR-060 | 6 | Must | Epic 9 (Rentals), Epic 1 (Tenants) | Epic 12 (Notifications) | backlog |
| Epic 11: Maintenance & Work Orders | Manage work orders, technician assignment, scheduling, and parts inventory. | FR-061 to FR-066 | 6 | Should | Epic 2 (Facilities), Epic 6 (IT Assets) | Epic 12 (Notifications) | backlog |
| Epic 12: Notifications & Messaging | Send email, SMS, push, webhook, and in-app notifications with template management. | FR-067 to FR-072 | 6 | Must | Epic 1 (Tenants), Epic 13 (Identity) | None (leaf epic) | backlog |
| Epic 13: Identity & Access Management | Manage user registration, authentication, RBAC, MFA, and SSO integration. | FR-073 to FR-078 | 6 | Must | Epic 1 (Tenants) | Epic 4 (Access), Epic 12 (Notifications) | backlog |
| Epic 14: Integrations & Webhooks | Manage webhooks, API keys, Zapier/ERP integrations, and rate limiting. | FR-079 to FR-084 | 6 | Should | Epic 1 (Tenants) | None (leaf epic) | backlog |
| Epic 15: Pricing & Plans | Define subscription plans, pricing models, discounts, and plan comparison. | FR-085 to FR-090 | 6 | Should | Epic 1 (Tenants) | Epic 9 (Rentals), Epic 10 (Billing) | backlog |

## Stories by epic

Writers list each story with the slug the epic map states. Story detail lives in the frozen BMAD story files in the frozen source archive.


### Epic 1: Tenant Management & Onboarding (7 stories)

| Story | Slug |
|---|---|
| 1.1 | create-tenant |
| 1.2 | white-label-branding |
| 1.3 | feature-flags |
| 1.4 | sla-config |
| 1.5 | tenant-suspension |
| 1.6 | data-export |
| 1.7 | tenant-deletion |

### Epic 2: Facility & Locker Management (5 stories)

| Story | Slug |
|---|---|
| 2.1 | facility-hierarchy |
| 2.2 | real-time-dashboard |
| 2.3 | mqtt-telemetry |
| 2.4 | ada-compliance |
| 2.5 | device-health |

### Epic 3: Locker Assignment Engine (6 stories)

| Story | Slug |
|---|---|
| 3.1 | size-based-assign |
| 3.2 | charging-assign |
| 3.3 | security-assign |
| 3.4 | subscription-assign |
| 3.5 | day-use-assign |
| 3.6 | manual-override |

### Epic 4: Access Control & Authentication (7 stories)

| Story | Slug |
|---|---|
| 4.1 | pin-validation |
| 4.2 | qr-validation |
| 4.3 | rfid-validation |
| 4.4 | biometric-validation |
| 4.5 | brute-force-protection |
| 4.6 | guest-access |
| 4.7 | credential-revocation |

### Epic 5: Parcel Delivery & Pickup (6 stories)

| Story | Slug |
|---|---|
| 5.1 | parcel-preregister |
| 5.2 | courier-deposit |
| 5.3 | customer-pickup |
| 5.4 | overdue-management |
| 5.5 | return-to-sender |
| 5.6 | damage-claims |

### Epic 6: IT Asset Management (6 stories)

| Story | Slug |
|---|---|
| 6.1 | asset-registration |
| 6.2 | asset-checkout |
| 6.3 | asset-checkin |
| 6.4 | charging-monitor |
| 6.5 | preventive-maintenance |
| 6.6 | mdm-integration |

### Epic 7: Evidence Management (6 stories)

| Story | Slug |
|---|---|
| 7.1 | evidence-registration |
| 7.2 | chain-of-custody |
| 7.3 | evidence-access-control |
| 7.4 | evidence-export |
| 7.5 | retention-management |
| 7.6 | immutable-audit |

### Epic 8: Key Management (6 stories)

| Story | Slug |
|---|---|
| 8.1 | key-registration |
| 8.2 | key-checkout |
| 8.3 | key-return |
| 8.4 | access-scheduling |
| 8.5 | bulk-checkout |
| 8.6 | key-tracking |

### Epic 9: Rentals & Subscriptions (6 stories)

| Story | Slug |
|---|---|
| 9.1 | plan-management |
| 9.2 | subscription-activation |
| 9.3 | usage-metering |
| 9.4 | plan-upgrade-downgrade |
| 9.5 | cancellation |
| 9.6 | renewals |

### Epic 10: Billing & Payments (6 stories)

| Story | Slug |
|---|---|
| 10.1 | payment-methods |
| 10.2 | invoice-generation |
| 10.3 | payment-processing |
| 10.4 | subscription-billing |
| 10.5 | usage-billing |
| 10.6 | revenue-reporting |

### Epic 11: Maintenance & Work Orders (6 stories)

| Story | Slug |
|---|---|
| 11.1 | work-orders |
| 11.2 | technician-assignment |
| 11.3 | maintenance-scheduling |
| 11.4 | parts-inventory |
| 11.5 | maintenance-history |
| 11.6 | preventive-maintenance |

### Epic 12: Notifications & Messaging (6 stories)

| Story | Slug |
|---|---|
| 12.1 | email-notifications |
| 12.2 | sms-notifications |
| 12.3 | push-notifications |
| 12.4 | webhook-notifications |
| 12.5 | in-app-notifications |
| 12.6 | template-management |

### Epic 13: Identity & Access Management (6 stories)

| Story | Slug |
|---|---|
| 13.1 | user-registration |
| 13.2 | user-authentication |
| 13.3 | profile-management |
| 13.4 | role-management |
| 13.5 | mfa |
| 13.6 | sso-integration |

### Epic 14: Integrations & Webhooks (6 stories)

| Story | Slug |
|---|---|
| 14.1 | webhook-management |
| 14.2 | api-key-management |
| 14.3 | zapier-integration |
| 14.4 | erp-integration |
| 14.5 | health-monitoring |
| 14.6 | rate-limiting |

### Epic 15: Pricing & Plans (6 stories)

| Story | Slug |
|---|---|
| 15.1 | plan-definition |
| 15.2 | pricing-models |
| 15.3 | discount-management |
| 15.4 | plan-comparison |
| 15.5 | plan-templates |
| 15.6 | pricing-analytics |

## Traceability and status note

Writers trace each epic to FR coverage in the [SRS](../01-requirements/srs.md), to stories in the frozen story files, to use cases in [use-cases.md](../01-requirements/use-cases.md), and to waves in [roadmap.md](roadmap.md). Writers mark stories Implemented or Tested only with legacy code evidence and test records in module files. Writers mark every epic Proposed in this restatement because the sources state planning intent only.
