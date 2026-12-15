# Requirement Inventory: LockSys (frozen archive sources)

One row per ID found by script extraction. FR detail and story text come from BMAD output; v2 FR pages restate them and supply the FR-to-story planning trace used in the `story ID if any` column. Module boundaries follow the ways-of-work catalog per design spec Section 10 precedence; BMAD epic titles name the same 15 modules in the epic and story tables.

Counts: 90 FRs (FR-001-FR-090), 38 unique NFR IDs (NFR-001-NFR-038; the PRD table carries 39 rows because NFR-016 appears twice: see `contradiction-log.md` C-04), 15 epics, 91 stories (90 `backlog`, story 1.1 `ready-for-dev` in its story file), 91 use cases (UC-1.1-UC-15.6), 12 actors (ACT-01-ACT-12, v2-added identifiers).

## Functional requirements (FR)

| requirement ID | module | frozen archive source path | story ID if any |
|---|---|---|---|
| FR-001 | Multi-Tenant Provisioning & Management | `v2 set: docs/01-requirements/functional/FR-001` | - |
| FR-002 | Multi-Tenant Provisioning & Management | `v2 set: docs/01-requirements/functional/FR-002` | 1.2, 12.1 |
| FR-003 | Multi-Tenant Provisioning & Management | `v2 set: docs/01-requirements/functional/FR-003` | 1.3 |
| FR-004 | Multi-Tenant Provisioning & Management | `v2 set: docs/01-requirements/functional/FR-004` | 1.4 |
| FR-005 | Multi-Tenant Provisioning & Management | `v2 set: docs/01-requirements/functional/FR-005` | 1.5 |
| FR-006 | Multi-Tenant Provisioning & Management | `v2 set: docs/01-requirements/functional/FR-006` | 1.6 |
| FR-007 | Multi-Tenant Provisioning & Management | `v2 set: docs/01-requirements/functional/FR-007` | 1.7 |
| FR-008 | Facility Management | `v2 set: docs/01-requirements/functional/FR-008` | - |
| FR-009 | Facility Management | `v2 set: docs/01-requirements/functional/FR-009` | 2.5 |
| FR-010 | Facility Management | `v2 set: docs/01-requirements/functional/FR-010` | - |
| FR-011 | Facility Management | `v2 set: docs/01-requirements/functional/FR-011` | 2.4 |
| FR-012 | Assignment Engine | `v2 set: docs/01-requirements/functional/FR-012` | 3.1, 5.2 |
| FR-013 | Assignment Engine | `v2 set: docs/01-requirements/functional/FR-013` | 3.2, 6.2 |
| FR-014 | Assignment Engine | `v2 set: docs/01-requirements/functional/FR-014` | 3.3 |
| FR-015 | Assignment Engine | `v2 set: docs/01-requirements/functional/FR-015` | 3.4 |
| FR-016 | Assignment Engine | `v2 set: docs/01-requirements/functional/FR-016` | 3.5 |
| FR-017 | Assignment Engine | `v2 set: docs/01-requirements/functional/FR-017` | 3.6 |
| FR-018 | Access & Credentials | `v2 set: docs/01-requirements/functional/FR-018` | 4.1, 5.3 |
| FR-019 | Access & Credentials | `v2 set: docs/01-requirements/functional/FR-019` | 4.2, 5.3 |
| FR-020 | Access & Credentials | `v2 set: docs/01-requirements/functional/FR-020` | 4.3 |
| FR-021 | Access & Credentials | `v2 set: docs/01-requirements/functional/FR-021` | 4.4 |
| FR-022 | Access & Credentials | `v2 set: docs/01-requirements/functional/FR-022` | 4.5, 5.3 |
| FR-023 | Access & Credentials | `v2 set: docs/01-requirements/functional/FR-023` | 4.6 |
| FR-024 | Access & Credentials | `v2 set: docs/01-requirements/functional/FR-024` | 4.6, 4.7 |
| FR-025 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/functional/FR-025` | - |
| FR-026 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/functional/FR-026` | 5.2 |
| FR-027 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/functional/FR-027` | 5.3 |
| FR-028 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/functional/FR-028` | 5.1, 5.2, 5.4, 5.5 |
| FR-029 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/functional/FR-029` | 5.5 |
| FR-030 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/functional/FR-030` | 5.6 |
| FR-031 | IT Asset Management | `v2 set: docs/01-requirements/functional/FR-031` | 6.1 |
| FR-032 | IT Asset Management | `v2 set: docs/01-requirements/functional/FR-032` | 6.2 |
| FR-033 | IT Asset Management | `v2 set: docs/01-requirements/functional/FR-033` | 6.3 |
| FR-034 | IT Asset Management | `v2 set: docs/01-requirements/functional/FR-034` | 6.4 |
| FR-035 | IT Asset Management | `v2 set: docs/01-requirements/functional/FR-035` | 6.5 |
| FR-036 | IT Asset Management | `v2 set: docs/01-requirements/functional/FR-036` | 6.6 |
| FR-037 | Evidence Management | `v2 set: docs/01-requirements/functional/FR-037` | 7.1 |
| FR-038 | Evidence Management | `v2 set: docs/01-requirements/functional/FR-038` | 7.2 |
| FR-039 | Evidence Management | `v2 set: docs/01-requirements/functional/FR-039` | 7.3, 7.4 |
| FR-040 | Evidence Management | `v2 set: docs/01-requirements/functional/FR-040` | 7.4 |
| FR-041 | Evidence Management | `v2 set: docs/01-requirements/functional/FR-041` | 7.5 |
| FR-042 | Evidence Management | `v2 set: docs/01-requirements/functional/FR-042` | 7.1, 7.2, 7.6 |
| FR-043 | Key Management | `v2 set: docs/01-requirements/functional/FR-043` | - |
| FR-044 | Key Management | `v2 set: docs/01-requirements/functional/FR-044` | 8.2 |
| FR-045 | Key Management | `v2 set: docs/01-requirements/functional/FR-045` | 8.3 |
| FR-046 | Key Management | `v2 set: docs/01-requirements/functional/FR-046` | 8.4 |
| FR-047 | Key Management | `v2 set: docs/01-requirements/functional/FR-047` | 8.5 |
| FR-048 | Key Management | `v2 set: docs/01-requirements/functional/FR-048` | 8.6 |
| FR-049 | Rentals & Subscriptions | `v2 set: docs/01-requirements/functional/FR-049` | 9.1 |
| FR-050 | Rentals & Subscriptions | `v2 set: docs/01-requirements/functional/FR-050` | 9.2 |
| FR-051 | Rentals & Subscriptions | `v2 set: docs/01-requirements/functional/FR-051` | 9.3 |
| FR-052 | Rentals & Subscriptions | `v2 set: docs/01-requirements/functional/FR-052` | 9.4 |
| FR-053 | Rentals & Subscriptions | `v2 set: docs/01-requirements/functional/FR-053` | 9.5 |
| FR-054 | Rentals & Subscriptions | `v2 set: docs/01-requirements/functional/FR-054` | 9.6 |
| FR-055 | Billing & Payments | `v2 set: docs/01-requirements/functional/FR-055` | 10.1 |
| FR-056 | Billing & Payments | `v2 set: docs/01-requirements/functional/FR-056` | 10.2 |
| FR-057 | Billing & Payments | `v2 set: docs/01-requirements/functional/FR-057` | 10.3, 10.4 |
| FR-058 | Billing & Payments | `v2 set: docs/01-requirements/functional/FR-058` | 10.4 |
| FR-059 | Billing & Payments | `v2 set: docs/01-requirements/functional/FR-059` | 10.5 |
| FR-060 | Billing & Payments | `v2 set: docs/01-requirements/functional/FR-060` | 10.6 |
| FR-061 | Maintenance Management | `v2 set: docs/01-requirements/functional/FR-061` | 6.3, 11.1 |
| FR-062 | Maintenance Management | `v2 set: docs/01-requirements/functional/FR-062` | 11.2 |
| FR-063 | Maintenance Management | `v2 set: docs/01-requirements/functional/FR-063` | 11.3 |
| FR-064 | Maintenance Management | `v2 set: docs/01-requirements/functional/FR-064` | 11.4 |
| FR-065 | Maintenance Management | `v2 set: docs/01-requirements/functional/FR-065` | 11.5 |
| FR-066 | Maintenance Management | `v2 set: docs/01-requirements/functional/FR-066` | 6.5, 11.6 |
| FR-067 | Notification Engine | `v2 set: docs/01-requirements/functional/FR-067` | 12.1 |
| FR-068 | Notification Engine | `v2 set: docs/01-requirements/functional/FR-068` | 12.2 |
| FR-069 | Notification Engine | `v2 set: docs/01-requirements/functional/FR-069` | 12.3 |
| FR-070 | Notification Engine | `v2 set: docs/01-requirements/functional/FR-070` | 12.4 |
| FR-071 | Notification Engine | `v2 set: docs/01-requirements/functional/FR-071` | 12.5 |
| FR-072 | Notification Engine | `v2 set: docs/01-requirements/functional/FR-072` | 12.1, 12.6 |
| FR-073 | Identity & Users | `v2 set: docs/01-requirements/functional/FR-073` | 13.1 |
| FR-074 | Identity & Users | `v2 set: docs/01-requirements/functional/FR-074` | 13.2 |
| FR-075 | Identity & Users | `v2 set: docs/01-requirements/functional/FR-075` | 13.3 |
| FR-076 | Identity & Users | `v2 set: docs/01-requirements/functional/FR-076` | 13.4 |
| FR-077 | Identity & Users | `v2 set: docs/01-requirements/functional/FR-077` | 13.5 |
| FR-078 | Identity & Users | `v2 set: docs/01-requirements/functional/FR-078` | 13.6 |
| FR-079 | Integrations Hub | `v2 set: docs/01-requirements/functional/FR-079` | - |
| FR-080 | Integrations Hub | `v2 set: docs/01-requirements/functional/FR-080` | - |
| FR-081 | Integrations Hub | `v2 set: docs/01-requirements/functional/FR-081` | - |
| FR-082 | Integrations Hub | `v2 set: docs/01-requirements/functional/FR-082` | - |
| FR-083 | Integrations Hub | `v2 set: docs/01-requirements/functional/FR-083` | - |
| FR-084 | Integrations Hub | `v2 set: docs/01-requirements/functional/FR-084` | - |
| FR-085 | Pricing & Plans | `v2 set: docs/01-requirements/functional/FR-085` | 15.1 |
| FR-086 | Pricing & Plans | `v2 set: docs/01-requirements/functional/FR-086` | 15.2 |
| FR-087 | Pricing & Plans | `v2 set: docs/01-requirements/functional/FR-087` | 15.3 |
| FR-088 | Pricing & Plans | `v2 set: docs/01-requirements/functional/FR-088` | 15.4 |
| FR-089 | Pricing & Plans | `v2 set: docs/01-requirements/functional/FR-089` | 15.5 |
| FR-090 | Pricing & Plans | `v2 set: docs/01-requirements/functional/FR-090` | 15.6 |

FRs with no story in their planning trace: FR-001, FR-008, FR-010, FR-025, FR-043, FR-079, FR-080, FR-081, FR-082, FR-083, FR-084. Cross-check: `v2 set: docs/10-maintenance/documentation-readiness-review` DR-008 lists the same 11 FRs.

## Non-functional requirements (NFR)

Source path names the PRD, which owns NFR text. The story column lists epics whose in-scope list cites the NFR in `epics.md`. NFR-016 carries two PRD rows (tenant capacity; device capacity) under one ID.

| requirement ID | module | frozen archive source path | story ID if any |
|---|---|---|---|
| NFR-001 | Performance: Dashboard load time | `BMAD prd (frozen archive)` | Epic 2 |
| NFR-002 | Performance: MQTT ingestion throughput | `BMAD prd (frozen archive)` | Epic 2 |
| NFR-003 | Performance: Credential validation | `BMAD prd (frozen archive)` | Epic 4 |
| NFR-004 | Performance: Biometric validation | `BMAD prd (frozen archive)` | Epic 4 |
| NFR-005 | Performance: Assignment engine response | `BMAD prd (frozen archive)` | Epic 3 |
| NFR-006 | Performance: Telemetry query latency | `BMAD prd (frozen archive)` | Epic 2 |
| NFR-007 | Performance: WebSocket concurrent users | `BMAD prd (frozen archive)` | - |
| NFR-008 | Performance: RLS overhead | `BMAD prd (frozen archive)` | - |
| NFR-009 | Security: Data encryption at rest | `BMAD prd (frozen archive)` | - |
| NFR-010 | Security: Data encryption in transit | `BMAD prd (frozen archive)` | - |
| NFR-011 | Security: Authentication | `BMAD prd (frozen archive)` | Epic 4, Epic 13 |
| NFR-012 | Security: Authorization | `BMAD prd (frozen archive)` | Epic 4, Epic 13 |
| NFR-013 | Security: Audit logging | `BMAD prd (frozen archive)` | - |
| NFR-014 | Security: Penetration testing | `BMAD prd (frozen archive)` | - |
| NFR-015 | Security: Vulnerability scanning | `BMAD prd (frozen archive)` | - |
| NFR-016 | Tenant capacity; device capacity (second PRD row under same ID) | `BMAD prd (frozen archive)` | Epic 1 |
| NFR-017 | Scalability: Storage scalability | `BMAD prd (frozen archive)` | - |
| NFR-018 | Scalability: Horizontal scaling | `BMAD prd (frozen archive)` | - |
| NFR-019 | Reliability: Platform uptime | `BMAD prd (frozen archive)` | - |
| NFR-020 | Reliability: Data durability | `BMAD prd (frozen archive)` | - |
| NFR-021 | Reliability: Backup frequency | `BMAD prd (frozen archive)` | - |
| NFR-022 | Reliability: Disaster recovery | `BMAD prd (frozen archive)` | - |
| NFR-023 | Reliability: Failover | `BMAD prd (frozen archive)` | - |
| NFR-024 | Usability: WCAG compliance | `BMAD prd (frozen archive)` | - |
| NFR-025 | Usability: Mobile responsiveness | `BMAD prd (frozen archive)` | - |
| NFR-026 | Usability: Browser support | `BMAD prd (frozen archive)` | - |
| NFR-027 | Usability: Keyboard navigation | `BMAD prd (frozen archive)` | - |
| NFR-028 | Maintainability: Code coverage | `BMAD prd (frozen archive)` | - |
| NFR-029 | Maintainability: Code review | `BMAD prd (frozen archive)` | - |
| NFR-030 | Maintainability: Documentation | `BMAD prd (frozen archive)` | - |
| NFR-031 | Maintainability: Monitoring | `BMAD prd (frozen archive)` | - |
| NFR-032 | Compliance: GDPR compliance | `BMAD prd (frozen archive)` | Epic 1 |
| NFR-033 | Compliance: HIPAA compliance | `BMAD prd (frozen archive)` | - |
| NFR-034 | Compliance: PCI-DSS compliance | `BMAD prd (frozen archive)` | Epic 7 |
| NFR-035 | Compliance: FedRAMP compliance | `BMAD prd (frozen archive)` | Epic 10 |
| NFR-036 | Compliance: CJIS compliance | `BMAD prd (frozen archive)` | - |
| NFR-037 | Compliance: SOC 2 Type II | `BMAD prd (frozen archive)` | Epic 7 |
| NFR-038 | Compliance: ISO 27001 | `BMAD prd (frozen archive)` | - |

## Epics

| requirement ID | module | frozen archive source path | story ID if any |
|---|---|---|---|
| Epic 1 | Tenant Management & Onboarding | `BMAD epics (frozen archive)` | 1.1-1.7 (7 stories) |
| Epic 2 | Facility & Locker Management | `BMAD epics (frozen archive)` | 2.1-2.5 (5 stories) |
| Epic 3 | Locker Assignment Engine | `BMAD epics (frozen archive)` | 3.1-3.6 (6 stories) |
| Epic 4 | Access Control & Authentication | `BMAD epics (frozen archive)` | 4.1-4.7 (7 stories) |
| Epic 5 | Parcel Delivery & Pickup | `BMAD epics (frozen archive)` | 5.1-5.6 (6 stories) |
| Epic 6 | IT Asset Management | `BMAD epics (frozen archive)` | 6.1-6.6 (6 stories) |
| Epic 7 | Evidence Management | `BMAD epics (frozen archive)` | 7.1-7.6 (6 stories) |
| Epic 8 | Key Management | `BMAD epics (frozen archive)` | 8.1-8.6 (6 stories) |
| Epic 9 | Rentals & Subscriptions | `BMAD epics (frozen archive)` | 9.1-9.6 (6 stories) |
| Epic 10 | Billing & Payments | `BMAD epics (frozen archive)` | 10.1-10.6 (6 stories) |
| Epic 11 | Maintenance & Work Orders | `BMAD epics (frozen archive)` | 11.1-11.6 (6 stories) |
| Epic 12 | Notifications & Messaging | `BMAD epics (frozen archive)` | 12.1-12.6 (6 stories) |
| Epic 13 | Identity & Access Management | `BMAD epics (frozen archive)` | 13.1-13.6 (6 stories) |
| Epic 14 | Integrations & Webhooks | `BMAD epics (frozen archive)` | 14.1-14.6 (6 stories) |
| Epic 15 | Pricing & Plans | `BMAD epics (frozen archive)` | 15.1-15.6 (6 stories) |

## Stories

| requirement ID | module | frozen archive source path | story ID if any |
|---|---|---|---|
| 1.1 | Tenant Management & Onboarding | `BMAD story file 1.1.create-tenant.story` | 1.1 |
| 1.2 | Tenant Management & Onboarding | `BMAD story file 1.2.white-label-branding.story` | 1.2 |
| 1.3 | Tenant Management & Onboarding | `BMAD story file 1.3.feature-flags.story` | 1.3 |
| 1.4 | Tenant Management & Onboarding | `BMAD story file 1.4.sla-config.story` | 1.4 |
| 1.5 | Tenant Management & Onboarding | `BMAD story file 1.5.tenant-suspension.story` | 1.5 |
| 1.6 | Tenant Management & Onboarding | `BMAD story file 1.6.data-export.story` | 1.6 |
| 1.7 | Tenant Management & Onboarding | `BMAD story file 1.7.tenant-deletion.story` | 1.7 |
| 10.1 | Billing & Payments | `BMAD story file 10.1.payment-methods.story` | 10.1 |
| 10.2 | Billing & Payments | `BMAD story file 10.2.invoice-generation.story` | 10.2 |
| 10.3 | Billing & Payments | `BMAD story file 10.3.payment-processing.story` | 10.3 |
| 10.4 | Billing & Payments | `BMAD story file 10.4.subscription-billing.story` | 10.4 |
| 10.5 | Billing & Payments | `BMAD story file 10.5.usage-billing.story` | 10.5 |
| 10.6 | Billing & Payments | `BMAD story file 10.6.revenue-reporting.story` | 10.6 |
| 11.1 | Maintenance & Work Orders | `BMAD story file 11.1.work-orders.story` | 11.1 |
| 11.2 | Maintenance & Work Orders | `BMAD story file 11.2.technician-assignment.story` | 11.2 |
| 11.3 | Maintenance & Work Orders | `BMAD story file 11.3.maintenance-scheduling.story` | 11.3 |
| 11.4 | Maintenance & Work Orders | `BMAD story file 11.4.parts-inventory.story` | 11.4 |
| 11.5 | Maintenance & Work Orders | `BMAD story file 11.5.maintenance-history.story` | 11.5 |
| 11.6 | Maintenance & Work Orders | `BMAD story file 11.6.preventive-maintenance.story` | 11.6 |
| 12.1 | Notifications & Messaging | `BMAD story file 12.1.email-notifications.story` | 12.1 |
| 12.2 | Notifications & Messaging | `BMAD story file 12.2.sms-notifications.story` | 12.2 |
| 12.3 | Notifications & Messaging | `BMAD story file 12.3.push-notifications.story` | 12.3 |
| 12.4 | Notifications & Messaging | `BMAD story file 12.4.webhook-notifications.story` | 12.4 |
| 12.5 | Notifications & Messaging | `BMAD story file 12.5.in-app-notifications.story` | 12.5 |
| 12.6 | Notifications & Messaging | `BMAD story file 12.6.template-management.story` | 12.6 |
| 13.1 | Identity & Access Management | `BMAD story file 13.1.user-registration.story` | 13.1 |
| 13.2 | Identity & Access Management | `BMAD story file 13.2.user-authentication.story` | 13.2 |
| 13.3 | Identity & Access Management | `BMAD story file 13.3.profile-management.story` | 13.3 |
| 13.4 | Identity & Access Management | `BMAD story file 13.4.role-management.story` | 13.4 |
| 13.5 | Identity & Access Management | `BMAD story file 13.5.mfa.story` | 13.5 |
| 13.6 | Identity & Access Management | `BMAD story file 13.6.sso-integration.story` | 13.6 |
| 14.1 | Integrations & Webhooks | `BMAD story file 14.1.webhook-management.story` | 14.1 |
| 14.2 | Integrations & Webhooks | `BMAD story file 14.2.api-key-management.story` | 14.2 |
| 14.3 | Integrations & Webhooks | `BMAD story file 14.3.zapier-integration.story` | 14.3 |
| 14.4 | Integrations & Webhooks | `BMAD story file 14.4.erp-integration.story` | 14.4 |
| 14.5 | Integrations & Webhooks | `BMAD story file 14.5.health-monitoring.story` | 14.5 |
| 14.6 | Integrations & Webhooks | `BMAD story file 14.6.rate-limiting.story` | 14.6 |
| 15.1 | Pricing & Plans | `BMAD story file 15.1.plan-definition.story` | 15.1 |
| 15.2 | Pricing & Plans | `BMAD story file 15.2.pricing-models.story` | 15.2 |
| 15.3 | Pricing & Plans | `BMAD story file 15.3.discount-management.story` | 15.3 |
| 15.4 | Pricing & Plans | `BMAD story file 15.4.plan-comparison.story` | 15.4 |
| 15.5 | Pricing & Plans | `BMAD story file 15.5.plan-templates.story` | 15.5 |
| 15.6 | Pricing & Plans | `BMAD story file 15.6.pricing-analytics.story` | 15.6 |
| 2.1 | Facility & Locker Management | `BMAD story file 2.1.facility-hierarchy.story` | 2.1 |
| 2.2 | Facility & Locker Management | `BMAD story file 2.2.real-time-dashboard.story` | 2.2 |
| 2.3 | Facility & Locker Management | `BMAD story file 2.3.mqtt-telemetry.story` | 2.3 |
| 2.4 | Facility & Locker Management | `BMAD story file 2.4.ada-compliance.story` | 2.4 |
| 2.5 | Facility & Locker Management | `BMAD story file 2.5.device-health.story` | 2.5 |
| 3.1 | Locker Assignment Engine | `BMAD story file 3.1.size-based-assign.story` | 3.1 |
| 3.2 | Locker Assignment Engine | `BMAD story file 3.2.charging-assign.story` | 3.2 |
| 3.3 | Locker Assignment Engine | `BMAD story file 3.3.security-assign.story` | 3.3 |
| 3.4 | Locker Assignment Engine | `BMAD story file 3.4.subscription-assign.story` | 3.4 |
| 3.5 | Locker Assignment Engine | `BMAD story file 3.5.day-use-assign.story` | 3.5 |
| 3.6 | Locker Assignment Engine | `BMAD story file 3.6.manual-override.story` | 3.6 |
| 4.1 | Access Control & Authentication | `BMAD story file 4.1.pin-validation.story` | 4.1 |
| 4.2 | Access Control & Authentication | `BMAD story file 4.2.qr-validation.story` | 4.2 |
| 4.3 | Access Control & Authentication | `BMAD story file 4.3.rfid-validation.story` | 4.3 |
| 4.4 | Access Control & Authentication | `BMAD story file 4.4.biometric-validation.story` | 4.4 |
| 4.5 | Access Control & Authentication | `BMAD story file 4.5.brute-force-protection.story` | 4.5 |
| 4.6 | Access Control & Authentication | `BMAD story file 4.6.guest-access.story` | 4.6 |
| 4.7 | Access Control & Authentication | `BMAD story file 4.7.credential-revocation.story` | 4.7 |
| 5.1 | Parcel Delivery & Pickup | `BMAD story file 5.1.parcel-preregister.story` | 5.1 |
| 5.2 | Parcel Delivery & Pickup | `BMAD story file 5.2.courier-deposit.story` | 5.2 |
| 5.3 | Parcel Delivery & Pickup | `BMAD story file 5.3.customer-pickup.story` | 5.3 |
| 5.4 | Parcel Delivery & Pickup | `BMAD story file 5.4.overdue-management.story` | 5.4 |
| 5.5 | Parcel Delivery & Pickup | `BMAD story file 5.5.return-to-sender.story` | 5.5 |
| 5.6 | Parcel Delivery & Pickup | `BMAD story file 5.6.damage-claims.story` | 5.6 |
| 6.1 | IT Asset Management | `BMAD story file 6.1.asset-registration.story` | 6.1 |
| 6.2 | IT Asset Management | `BMAD story file 6.2.asset-checkout.story` | 6.2 |
| 6.3 | IT Asset Management | `BMAD story file 6.3.asset-checkin.story` | 6.3 |
| 6.4 | IT Asset Management | `BMAD story file 6.4.charging-monitor.story` | 6.4 |
| 6.5 | IT Asset Management | `BMAD story file 6.5.preventive-maintenance.story` | 6.5 |
| 6.6 | IT Asset Management | `BMAD story file 6.6.mdm-integration.story` | 6.6 |
| 7.1 | Evidence Management | `BMAD story file 7.1.evidence-registration.story` | 7.1 |
| 7.2 | Evidence Management | `BMAD story file 7.2.chain-of-custody.story` | 7.2 |
| 7.3 | Evidence Management | `BMAD story file 7.3.evidence-access-control.story` | 7.3 |
| 7.4 | Evidence Management | `BMAD story file 7.4.evidence-export.story` | 7.4 |
| 7.5 | Evidence Management | `BMAD story file 7.5.retention-management.story` | 7.5 |
| 7.6 | Evidence Management | `BMAD story file 7.6.immutable-audit.story` | 7.6 |
| 8.1 | Key Management | `BMAD story file 8.1.key-registration.story` | 8.1 |
| 8.2 | Key Management | `BMAD story file 8.2.key-checkout.story` | 8.2 |
| 8.3 | Key Management | `BMAD story file 8.3.key-return.story` | 8.3 |
| 8.4 | Key Management | `BMAD story file 8.4.access-scheduling.story` | 8.4 |
| 8.5 | Key Management | `BMAD story file 8.5.bulk-checkout.story` | 8.5 |
| 8.6 | Key Management | `BMAD story file 8.6.key-tracking.story` | 8.6 |
| 9.1 | Rentals & Subscriptions | `BMAD story file 9.1.plan-management.story` | 9.1 |
| 9.2 | Rentals & Subscriptions | `BMAD story file 9.2.subscription-activation.story` | 9.2 |
| 9.3 | Rentals & Subscriptions | `BMAD story file 9.3.usage-metering.story` | 9.3 |
| 9.4 | Rentals & Subscriptions | `BMAD story file 9.4.plan-upgrade-downgrade.story` | 9.4 |
| 9.5 | Rentals & Subscriptions | `BMAD story file 9.5.cancellation.story` | 9.5 |
| 9.6 | Rentals & Subscriptions | `BMAD story file 9.6.renewals.story` | 9.6 |

`epics.md` lists all 91 stories as `backlog`; story file 1.1 alone states `ready-for-dev`. See C-11 in `contradiction-log.md`.

## Use cases (v2)

| requirement ID | module | frozen archive source path | story ID if any |
|---|---|---|---|
| UC-1.1 | Tenant Management & Onboarding | `v2 set: docs/01-requirements/use-cases/UC-1.1` | 1.1 |
| UC-1.2 | Tenant Management & Onboarding | `v2 set: docs/01-requirements/use-cases/UC-1.2` | 1.2 |
| UC-1.3 | Tenant Management & Onboarding | `v2 set: docs/01-requirements/use-cases/UC-1.3` | 1.3 |
| UC-1.4 | Tenant Management & Onboarding | `v2 set: docs/01-requirements/use-cases/UC-1.4` | 1.4 |
| UC-1.5 | Tenant Management & Onboarding | `v2 set: docs/01-requirements/use-cases/UC-1.5` | 1.5 |
| UC-1.6 | Tenant Management & Onboarding | `v2 set: docs/01-requirements/use-cases/UC-1.6` | 1.6 |
| UC-1.7 | Tenant Management & Onboarding | `v2 set: docs/01-requirements/use-cases/UC-1.7` | 1.7 |
| UC-10.1 | Billing & Payments | `v2 set: docs/01-requirements/use-cases/UC-10.1` | 10.1 |
| UC-10.2 | Billing & Payments | `v2 set: docs/01-requirements/use-cases/UC-10.2` | 10.2 |
| UC-10.3 | Billing & Payments | `v2 set: docs/01-requirements/use-cases/UC-10.3` | 10.3 |
| UC-10.4 | Billing & Payments | `v2 set: docs/01-requirements/use-cases/UC-10.4` | 10.4 |
| UC-10.5 | Billing & Payments | `v2 set: docs/01-requirements/use-cases/UC-10.5` | 10.5 |
| UC-10.6 | Billing & Payments | `v2 set: docs/01-requirements/use-cases/UC-10.6` | 10.6 |
| UC-11.1 | Maintenance & Work Orders | `v2 set: docs/01-requirements/use-cases/UC-11.1` | 11.1 |
| UC-11.2 | Maintenance & Work Orders | `v2 set: docs/01-requirements/use-cases/UC-11.2` | 11.2 |
| UC-11.3 | Maintenance & Work Orders | `v2 set: docs/01-requirements/use-cases/UC-11.3` | 11.3 |
| UC-11.4 | Maintenance & Work Orders | `v2 set: docs/01-requirements/use-cases/UC-11.4` | 11.4 |
| UC-11.5 | Maintenance & Work Orders | `v2 set: docs/01-requirements/use-cases/UC-11.5` | 11.5 |
| UC-11.6 | Maintenance & Work Orders | `v2 set: docs/01-requirements/use-cases/UC-11.6` | 11.6 |
| UC-12.1 | Notifications & Messaging | `v2 set: docs/01-requirements/use-cases/UC-12.1` | 12.1 |
| UC-12.2 | Notifications & Messaging | `v2 set: docs/01-requirements/use-cases/UC-12.2` | 12.2 |
| UC-12.3 | Notifications & Messaging | `v2 set: docs/01-requirements/use-cases/UC-12.3` | 12.3 |
| UC-12.4 | Notifications & Messaging | `v2 set: docs/01-requirements/use-cases/UC-12.4` | 12.4 |
| UC-12.5 | Notifications & Messaging | `v2 set: docs/01-requirements/use-cases/UC-12.5` | 12.5 |
| UC-12.6 | Notifications & Messaging | `v2 set: docs/01-requirements/use-cases/UC-12.6` | 12.6 |
| UC-13.1 | Identity & Access Management | `v2 set: docs/01-requirements/use-cases/UC-13.1` | 13.1 |
| UC-13.2 | Identity & Access Management | `v2 set: docs/01-requirements/use-cases/UC-13.2` | 13.2 |
| UC-13.3 | Identity & Access Management | `v2 set: docs/01-requirements/use-cases/UC-13.3` | 13.3 |
| UC-13.4 | Identity & Access Management | `v2 set: docs/01-requirements/use-cases/UC-13.4` | 13.4 |
| UC-13.5 | Identity & Access Management | `v2 set: docs/01-requirements/use-cases/UC-13.5` | 13.5 |
| UC-13.6 | Identity & Access Management | `v2 set: docs/01-requirements/use-cases/UC-13.6` | 13.6 |
| UC-14.1 | Integrations & Webhooks | `v2 set: docs/01-requirements/use-cases/UC-14.1` | 14.1 |
| UC-14.2 | Integrations & Webhooks | `v2 set: docs/01-requirements/use-cases/UC-14.2` | 14.2 |
| UC-14.3 | Integrations & Webhooks | `v2 set: docs/01-requirements/use-cases/UC-14.3` | 14.3 |
| UC-14.4 | Integrations & Webhooks | `v2 set: docs/01-requirements/use-cases/UC-14.4` | 14.4 |
| UC-14.5 | Integrations & Webhooks | `v2 set: docs/01-requirements/use-cases/UC-14.5` | 14.5 |
| UC-14.6 | Integrations & Webhooks | `v2 set: docs/01-requirements/use-cases/UC-14.6` | 14.6 |
| UC-15.1 | Pricing & Plans | `v2 set: docs/01-requirements/use-cases/UC-15.1` | 15.1 |
| UC-15.2 | Pricing & Plans | `v2 set: docs/01-requirements/use-cases/UC-15.2` | 15.2 |
| UC-15.3 | Pricing & Plans | `v2 set: docs/01-requirements/use-cases/UC-15.3` | 15.3 |
| UC-15.4 | Pricing & Plans | `v2 set: docs/01-requirements/use-cases/UC-15.4` | 15.4 |
| UC-15.5 | Pricing & Plans | `v2 set: docs/01-requirements/use-cases/UC-15.5` | 15.5 |
| UC-15.6 | Pricing & Plans | `v2 set: docs/01-requirements/use-cases/UC-15.6` | 15.6 |
| UC-2.1 | Facility & Locker Management | `v2 set: docs/01-requirements/use-cases/UC-2.1` | 2.1 |
| UC-2.2 | Facility & Locker Management | `v2 set: docs/01-requirements/use-cases/UC-2.2` | 2.2 |
| UC-2.3 | Facility & Locker Management | `v2 set: docs/01-requirements/use-cases/UC-2.3` | 2.3 |
| UC-2.4 | Facility & Locker Management | `v2 set: docs/01-requirements/use-cases/UC-2.4` | 2.4 |
| UC-2.5 | Facility & Locker Management | `v2 set: docs/01-requirements/use-cases/UC-2.5` | 2.5 |
| UC-3.1 | Locker Assignment Engine | `v2 set: docs/01-requirements/use-cases/UC-3.1` | 3.1 |
| UC-3.2 | Locker Assignment Engine | `v2 set: docs/01-requirements/use-cases/UC-3.2` | 3.2 |
| UC-3.3 | Locker Assignment Engine | `v2 set: docs/01-requirements/use-cases/UC-3.3` | 3.3 |
| UC-3.4 | Locker Assignment Engine | `v2 set: docs/01-requirements/use-cases/UC-3.4` | 3.4 |
| UC-3.5 | Locker Assignment Engine | `v2 set: docs/01-requirements/use-cases/UC-3.5` | 3.5 |
| UC-3.6 | Locker Assignment Engine | `v2 set: docs/01-requirements/use-cases/UC-3.6` | 3.6 |
| UC-4.1 | Access Control & Authentication | `v2 set: docs/01-requirements/use-cases/UC-4.1` | 4.1 |
| UC-4.2 | Access Control & Authentication | `v2 set: docs/01-requirements/use-cases/UC-4.2` | 4.2 |
| UC-4.3 | Access Control & Authentication | `v2 set: docs/01-requirements/use-cases/UC-4.3` | 4.3 |
| UC-4.4 | Access Control & Authentication | `v2 set: docs/01-requirements/use-cases/UC-4.4` | 4.4 |
| UC-4.5 | Access Control & Authentication | `v2 set: docs/01-requirements/use-cases/UC-4.5` | 4.5 |
| UC-4.6 | Access Control & Authentication | `v2 set: docs/01-requirements/use-cases/UC-4.6` | 4.6 |
| UC-4.7 | Access Control & Authentication | `v2 set: docs/01-requirements/use-cases/UC-4.7` | 4.7 |
| UC-5.1 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/use-cases/UC-5.1` | 5.1 |
| UC-5.2 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/use-cases/UC-5.2` | 5.2 |
| UC-5.3 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/use-cases/UC-5.3` | 5.3 |
| UC-5.4 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/use-cases/UC-5.4` | 5.4 |
| UC-5.5 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/use-cases/UC-5.5` | 5.5 |
| UC-5.6 | Parcel Delivery & Pickup | `v2 set: docs/01-requirements/use-cases/UC-5.6` | 5.6 |
| UC-6.1 | IT Asset Management | `v2 set: docs/01-requirements/use-cases/UC-6.1` | 6.1 |
| UC-6.2 | IT Asset Management | `v2 set: docs/01-requirements/use-cases/UC-6.2` | 6.2 |
| UC-6.3 | IT Asset Management | `v2 set: docs/01-requirements/use-cases/UC-6.3` | 6.3 |
| UC-6.4 | IT Asset Management | `v2 set: docs/01-requirements/use-cases/UC-6.4` | 6.4 |
| UC-6.5 | IT Asset Management | `v2 set: docs/01-requirements/use-cases/UC-6.5` | 6.5 |
| UC-6.6 | IT Asset Management | `v2 set: docs/01-requirements/use-cases/UC-6.6` | 6.6 |
| UC-7.1 | Evidence Management | `v2 set: docs/01-requirements/use-cases/UC-7.1` | 7.1 |
| UC-7.2 | Evidence Management | `v2 set: docs/01-requirements/use-cases/UC-7.2` | 7.2 |
| UC-7.3 | Evidence Management | `v2 set: docs/01-requirements/use-cases/UC-7.3` | 7.3 |
| UC-7.4 | Evidence Management | `v2 set: docs/01-requirements/use-cases/UC-7.4` | 7.4 |
| UC-7.5 | Evidence Management | `v2 set: docs/01-requirements/use-cases/UC-7.5` | 7.5 |
| UC-7.6 | Evidence Management | `v2 set: docs/01-requirements/use-cases/UC-7.6` | 7.6 |
| UC-8.1 | Key Management | `v2 set: docs/01-requirements/use-cases/UC-8.1` | 8.1 |
| UC-8.2 | Key Management | `v2 set: docs/01-requirements/use-cases/UC-8.2` | 8.2 |
| UC-8.3 | Key Management | `v2 set: docs/01-requirements/use-cases/UC-8.3` | 8.3 |
| UC-8.4 | Key Management | `v2 set: docs/01-requirements/use-cases/UC-8.4` | 8.4 |
| UC-8.5 | Key Management | `v2 set: docs/01-requirements/use-cases/UC-8.5` | 8.5 |
| UC-8.6 | Key Management | `v2 set: docs/01-requirements/use-cases/UC-8.6` | 8.6 |
| UC-9.1 | Rentals & Subscriptions | `v2 set: docs/01-requirements/use-cases/UC-9.1` | 9.1 |
| UC-9.2 | Rentals & Subscriptions | `v2 set: docs/01-requirements/use-cases/UC-9.2` | 9.2 |
| UC-9.3 | Rentals & Subscriptions | `v2 set: docs/01-requirements/use-cases/UC-9.3` | 9.3 |
| UC-9.4 | Rentals & Subscriptions | `v2 set: docs/01-requirements/use-cases/UC-9.4` | 9.4 |
| UC-9.5 | Rentals & Subscriptions | `v2 set: docs/01-requirements/use-cases/UC-9.5` | 9.5 |
| UC-9.6 | Rentals & Subscriptions | `v2 set: docs/01-requirements/use-cases/UC-9.6` | 9.6 |

## Actors (v2 SRS)

| requirement ID | module | frozen archive source path | story ID if any |
|---|---|---|---|
| ACT-01 | Platform Admin (Primary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-02 | Tenant Admin (Primary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-03 | Site Manager (Primary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-04 | End User (Customer) (Primary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-05 | Courier (Primary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-06 | IT Admin (Primary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-07 | Law Enforcement Officer (Primary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-08 | Maintenance Technician (Primary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-09 | Finance Manager (Primary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-10 | Hardware Integrator (Secondary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-11 | Security Auditor (Secondary) | `v2 set: docs/01-requirements/srs` | - |
| ACT-12 | Support Agent (Secondary) | `v2 set: docs/01-requirements/srs` | - |

## Module catalog mapping (ways-of-work folder → FR module → epic)

Ways-of-work folders: access-credentials, assignment-engine, billing, evidence, facilities, identity-users, integrations, it-assets, keys, maintenance, notifications, parcels, pricing-plans, rentals, tenants. Each folder's `prd.md` opens with its feature title; FR module names and epic titles differ in wording for the same capabilities: facilities holds 4 FRs (FR-008-FR-011) against 5 epic-2 stories. See C-08 in `contradiction-log.md`.

