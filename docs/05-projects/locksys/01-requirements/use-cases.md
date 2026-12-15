# Use Cases: LockSys

Governing standard: ISO/IEC/IEEE 29148:2018 Requirements engineering. See the standards register entry in `docs/00-framework/standards-register.md`.
Owner role: `docs/01-roles/business-analyst.md`.

## 1. Purpose and scope

Writers restate the title, epic, primary actor, and linked requirements for all 91 v2 use cases, UC-1.1 to UC-15.6. Each v2 file states planning intent from its story file and states "Not implemented, not tested." Writers therefore mark every use case Proposed. Writers map use case UC-x.y to story x.y following the requirement inventory in `10-maintenance/requirement-inventory.md`.

## 2. Use case index

| Use case | Title | Epic | Primary actor | Linked FRs | Story | Ideals source | Status |
|---|---|---|---|---|---|---|---|

| UC-1.1 | Create Tenant with RLS and Slug Validation | 1: Tenant Management & Onboarding | Platform Admin | Unknown (story cites no FR) | 1.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.1.md` | Proposed |
| UC-1.2 | White-Label Branding per Tenant | 1: Tenant Management & Onboarding | Tenant Admin | FR-002 | 1.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.2.md` | Proposed |
| UC-1.3 | Feature Flag Management per Subscription | 1: Tenant Management & Onboarding | Platform Admin | FR-003 | 1.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.3.md` | Proposed |
| UC-1.4 | SLA Configuration per Tenant | 1: Tenant Management & Onboarding | Tenant Admin | FR-004 | 1.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.4.md` | Proposed |
| UC-1.5 | Tenant Suspension and Reactivation | 1: Tenant Management & Onboarding | Platform Admin | FR-005 | 1.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.5.md` | Proposed |
| UC-1.6 | GDPR Data Export (JSON/CSV) | 1: Tenant Management & Onboarding | Tenant Admin | FR-006 | 1.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.6.md` | Proposed |
| UC-1.7 | Tenant Deletion with PII Anonymization | 1: Tenant Management & Onboarding | Platform Admin | FR-007 | 1.7 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.7.md` | Proposed |
| UC-2.1 | Facility Hierarchy: Site/Zone/Bank/Unit CRUD | 2: Facility & Locker Management | Facility Manager | Unknown (story cites no FR) | 2.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.1.md` | Proposed |
| UC-2.2 | Real-Time Dashboard with WebSocket Occupancy/Health | 2: Facility & Locker Management | Facility Manager | Unknown (story cites no FR) | 2.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.2.md` | Proposed |
| UC-2.3 | MQTT Telemetry Ingestion and Storage | 2: Facility & Locker Management | Platform Engineer | Unknown (story cites no FR) | 2.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.3.md` | Proposed |
| UC-2.4 | ADA Compliance Tracking and Reporting | 2: Facility & Locker Management | Facility Manager | FR-011 | 2.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.4.md` | Proposed |
| UC-2.5 | Device Health Monitoring and Alerts | 2: Facility & Locker Management | Facility Manager | FR-009 | 2.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.5.md` | Proposed |
| UC-3.1 | Size-Based Locker Assignment | 3: Locker Assignment Engine | Courier / Warehouse Operator | FR-012 | 3.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.1.md` | Proposed |
| UC-3.2 | Charging-Aware Assignment for IT Assets | 3: Locker Assignment Engine | IT Administrator | FR-013 | 3.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.2.md` | Proposed |
| UC-3.3 | Security-Level Assignment for Evidence | 3: Locker Assignment Engine | Law Enforcement Officer / Evidence Custodian | FR-014 | 3.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.3.md` | Proposed |
| UC-3.4 | Subscription-Based Locker Reservation | 3: Locker Assignment Engine | Subscriber / Facility Manager | FR-015 | 3.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.4.md` | Proposed |
| UC-3.5 | Day-Use Time-Limited Assignment | 3: Locker Assignment Engine | Guest / Day-Use Customer | FR-016 | 3.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.5.md` | Proposed |
| UC-3.6 | Manual Override with Audit Logging | 3: Locker Assignment Engine | Facility Manager / Platform Admin | FR-017 | 3.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.6.md` | Proposed |
| UC-4.1 | Implement 6-Digit PIN Validation | 4: Access Control & Authentication | Locker User | FR-018 | 4.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.1.md` | Proposed |
| UC-4.2 | Implement QR/JWT Token Validation | 4: Access Control & Authentication | Locker User | FR-019 | 4.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.2.md` | Proposed |
| UC-4.3 | Implement RFID Tag Validation | 4: Access Control & Authentication | Locker User | FR-020 | 4.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.3.md` | Proposed |
| UC-4.4 | Add Biometric Validation Support | 4: Access Control & Authentication | Locker User | FR-021 | 4.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.4.md` | Proposed |
| UC-4.5 | Implement Lockout After Failed Authentication Attempts | 4: Access Control & Authentication | Platform Admin | FR-022 | 4.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.5.md` | Proposed |
| UC-4.6 | Build Guest Pass Generation and Management | 4: Access Control & Authentication | Locker Owner | FR-023, FR-024 | 4.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.6.md` | Proposed |
| UC-4.7 | Implement Instant Credential Invalidation | 4: Access Control & Authentication | Platform Admin | FR-024 | 4.7 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.7.md` | Proposed |
| UC-5.1 | Parcel Pre-Registration | 5: Parcel Delivery & Pickup | Sender (Courier or Platform Admin) | FR-028 | 5.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.1.md` | Proposed |
| UC-5.2 | Courier Deposit Workflow | 5: Parcel Delivery & Pickup | Courier | FR-012, FR-026, FR-028 | 5.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.2.md` | Proposed |
| UC-5.3 | Customer Pickup with QR/PIN | 5: Parcel Delivery & Pickup | Customer (End User) | FR-018, FR-019, FR-022, FR-027 | 5.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.3.md` | Proposed |
| UC-5.4 | Overdue Management | 5: Parcel Delivery & Pickup | Platform Admin or Facility Manager | FR-028 | 5.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.4.md` | Proposed |
| UC-5.5 | Return-to-Sender Workflow | 5: Parcel Delivery & Pickup | Platform Admin or Facility Manager | FR-028, FR-029 | 5.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.5.md` | Proposed |
| UC-5.6 | Damage Claims | 5: Parcel Delivery & Pickup | Customer (End User) | FR-030 | 5.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.6.md` | Proposed |
| UC-6.1 | IT Asset Registration with Metadata | 6: IT Asset Management | IT Administrator | FR-031 | 6.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.1.md` | Proposed |
| UC-6.2 | IT Asset Checkout Workflow with Charging Check | 6: IT Asset Management | IT Administrator | FR-013, FR-032 | 6.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.2.md` | Proposed |
| UC-6.3 | IT Asset Check-In Workflow | 6: IT Asset Management | IT Administrator | FR-033, FR-061 | 6.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.3.md` | Proposed |
| UC-6.4 | Real-Time Charging Status Monitoring | 6: IT Asset Management | IT Administrator | FR-034 | 6.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.4.md` | Proposed |
| UC-6.5 | Preventive Maintenance Scheduling for IT Assets | 6: IT Asset Management | IT Administrator | FR-035, FR-066 | 6.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.5.md` | Proposed |
| UC-6.6 | MDM/CMDB Integration for IT Asset Discovery | 6: IT Asset Management | IT Administrator | FR-036 | 6.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.6.md` | Proposed |
| UC-7.1 | Evidence Registration with Metadata | 7: Evidence Management | Law Enforcement Officer | FR-037, FR-042 | 7.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.1.md` | Proposed |
| UC-7.2 | Immutable Chain of Custody Tracking | 7: Evidence Management | Law Enforcement Officer | FR-038, FR-042 | 7.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.2.md` | Proposed |
| UC-7.3 | Role-Based Access Control for Evidence | 7: Evidence Management | Security Administrator | FR-039 | 7.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.3.md` | Proposed |
| UC-7.4 | Evidence Export with Chain of Custody Records | 7: Evidence Management | Law Enforcement Officer | FR-039, FR-040 | 7.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.4.md` | Proposed |
| UC-7.5 | Evidence Retention Management (7-Year Policy) | 7: Evidence Management | Compliance Officer | FR-041 | 7.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.5.md` | Proposed |
| UC-7.6 | Immutable Audit Trail with Cryptographic Integrity | 7: Evidence Management | Compliance Officer | FR-042 | 7.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.6.md` | Proposed |
| UC-8.1 | Key Registration with RFID Association | 8: Key Management | Facility Manager | Unknown (story cites no FR) | 8.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.1.md` | Proposed |
| UC-8.2 | Key Checkout Workflow | 8: Key Management | Staff Member | FR-044 | 8.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.2.md` | Proposed |
| UC-8.3 | Key Return Workflow | 8: Key Management | Staff Member | FR-045 | 8.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.3.md` | Proposed |
| UC-8.4 | Time-Based Access Scheduling | 8: Key Management | Facility Manager | FR-046 | 8.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.4.md` | Proposed |
| UC-8.5 | Bulk Key Checkout | 8: Key Management | Facility Manager | FR-047 | 8.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.5.md` | Proposed |
| UC-8.6 | Real-Time Key Location Tracking | 8: Key Management | Security Manager | FR-048 | 8.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.6.md` | Proposed |
| UC-9.1 | Subscription Plan Management CRUD | 9: Rentals & Subscriptions | Platform Admin | FR-049 | 9.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.1.md` | Proposed |
| UC-9.2 | Subscription Activation Workflow | 9: Rentals & Subscriptions | Tenant Admin | FR-050 | 9.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.2.md` | Proposed |
| UC-9.3 | Usage Metering and Tracking | 9: Rentals & Subscriptions | Platform Admin | FR-051 | 9.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.3.md` | Proposed |
| UC-9.4 | Plan Upgrade and Downgrade Workflows | 9: Rentals & Subscriptions | Tenant Admin | FR-052 | 9.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.4.md` | Proposed |
| UC-9.5 | Subscription Cancellation | 9: Rentals & Subscriptions | Tenant Admin | FR-053 | 9.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.5.md` | Proposed |
| UC-9.6 | Subscription Renewal Management | 9: Rentals & Subscriptions | Platform Admin | FR-054 | 9.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.6.md` | Proposed |
| UC-10.1 | Payment Method Management via Stripe | 10: Billing & Payments | Tenant Admin | FR-055 | 10.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.1.md` | Proposed |
| UC-10.2 | Invoice Generation Workflow | 10: Billing & Payments | Tenant Admin | FR-056 | 10.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.2.md` | Proposed |
| UC-10.3 | Payment Processing via Stripe | 10: Billing & Payments | System (Automated Billing)** or **Tenant Admin (Manual Payment) | FR-057 | 10.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.3.md` | Proposed |
| UC-10.4 | Subscription Billing Management | 10: Billing & Payments | Tenant Admin | FR-057, FR-058 | 10.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.4.md` | Proposed |
| UC-10.5 | Usage-Based Billing | 10: Billing & Payments | Tenant Admin | FR-059 | 10.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.5.md` | Proposed |
| UC-10.6 | Revenue Reporting Dashboard | 10: Billing & Payments | Platform Admin (Super Admin) | FR-060 | 10.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.6.md` | Proposed |
| UC-11.1 | Work Order CRUD | 11: Maintenance & Work Orders | Facility Manager | FR-061 | 11.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.1.md` | Proposed |
| UC-11.2 | Technician Assignment Workflow | 11: Maintenance & Work Orders | Facility Manager | FR-062 | 11.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.2.md` | Proposed |
| UC-11.3 | Maintenance Scheduling with Hangfire | 11: Maintenance & Work Orders | Facility Manager | FR-063 | 11.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.3.md` | Proposed |
| UC-11.4 | Parts Inventory Management | 11: Maintenance & Work Orders | Facility Manager | FR-064 | 11.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.4.md` | Proposed |
| UC-11.5 | Maintenance History Tracking | 11: Maintenance & Work Orders | Facility Manager | FR-065 | 11.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.5.md` | Proposed |
| UC-11.6 | Preventive Maintenance Scheduling | 11: Maintenance & Work Orders | Facility Manager | FR-066 | 11.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.6.md` | Proposed |
| UC-12.1 | Email Notifications via SendGrid | 12: Notifications & Messaging | Platform User | FR-002, FR-067, FR-072 | 12.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.1.md` | Proposed |
| UC-12.2 | SMS Notifications via Twilio | 12: Notifications & Messaging | Platform User | FR-068 | 12.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.2.md` | Proposed |
| UC-12.3 | Push Notifications | 12: Notifications & Messaging | Mobile App User | FR-069 | 12.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.3.md` | Proposed |
| UC-12.4 | Webhook Notifications | 12: Notifications & Messaging | System Integrator | FR-070 | 12.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.4.md` | Proposed |
| UC-12.5 | In-App Notifications via SignalR | 12: Notifications & Messaging | Dashboard User | FR-071 | 12.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.5.md` | Proposed |
| UC-12.6 | Notification Template Management | 12: Notifications & Messaging | Tenant Admin | FR-072 | 12.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.6.md` | Proposed |
| UC-13.1 | Implement User Registration Workflow | 13: Identity & Access Management | Tenant Admin | FR-073 | 13.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.1.md` | Proposed |
| UC-13.2 | Build JWT Authentication | 13: Identity & Access Management | LockSys User | FR-074 | 13.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.2.md` | Proposed |
| UC-13.3 | Add User Profile Management | 13: Identity & Access Management | LockSys User | FR-075 | 13.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.3.md` | Proposed |
| UC-13.4 | Implement RBAC Role Management | 13: Identity & Access Management | Tenant Admin | FR-076 | 13.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.4.md` | Proposed |
| UC-13.5 | Add TOTP-Based MFA | 13: Identity & Access Management | LockSys User | FR-077 | 13.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.5.md` | Proposed |
| UC-13.6 | Integrate SAML/OIDC SSO | 13: Identity & Access Management | Tenant Admin | FR-078 | 13.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.6.md` | Proposed |
| UC-14.1 | Webhook Registration and Management | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.1.md` | Proposed |
| UC-14.2 | API Key Generation and Management | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.2.md` | Proposed |
| UC-14.3 | Zapier Integration | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.3.md` | Proposed |
| UC-14.4 | ERP Integration Connector | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.4.md` | Proposed |
| UC-14.5 | Integration Health Monitoring with OpenTelemetry | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.5.md` | Proposed |
| UC-14.6 | API Rate Limiting via Redis | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.6.md` | Proposed |
| UC-15.1 | Subscription Plan Definition with CRUD | 15: Pricing & Plans | Platform Admin | FR-085 | 15.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.1.md` | Proposed |
| UC-15.2 | Pricing Model Management | 15: Pricing & Plans | Platform Admin | FR-086 | 15.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.2.md` | Proposed |
| UC-15.3 | Discount Code Management | 15: Pricing & Plans | Platform Admin | FR-087 | 15.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.3.md` | Proposed |
| UC-15.4 | Plan Comparison Feature | 15: Pricing & Plans | Platform Admin | FR-088 | 15.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.4.md` | Proposed |
| UC-15.5 | Plan Template System | 15: Pricing & Plans | Platform Admin | FR-089 | 15.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.5.md` | Proposed |
| UC-15.6 | Pricing Analytics Dashboard | 15: Pricing & Plans | Platform Admin | FR-090 | 15.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.6.md` | Proposed |

Writers write Unknown for linked FRs where the story file cites no FR. Writers preserve that gap under contradiction C-03 in `10-maintenance/contradiction-log.md` and do not infer links from neighboring stories.

## Traceability and status note

Writers trace each use case to its story file, its epic, and the FRs the story cites. Writers trace requirement coverage in [traceability-matrix.md](traceability-matrix.md) and requirement statements in [srs.md](srs.md).
