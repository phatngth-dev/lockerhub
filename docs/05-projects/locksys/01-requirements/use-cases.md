# Use Cases: LockSys

You apply ISO/IEC/IEEE 29148:2018 Requirements engineering. You find the source, URL, and check date in [Standards register](../../../00-framework/standards-register.md).
Business analyst owns this use-case index ([owner role](../../../01-roles/business-analyst.md)).

> Provenance: You read 91 use cases standalone. Business analyst restated frozen source archives with titles, epics, actors, linked FRs, and story numbers intact. You find full path traces in [requirement inventory](../10-maintenance/requirement-inventory.md) and [source-freeze manifest](../10-maintenance/source-freeze-manifest.md).

## 1. Purpose and scope

You get title, epic, primary actor, and linked requirements for 91 v2 use cases, UC-1.1 through UC-15.6. You read a planning intent statement in each v2 file, drawn from the story file: "Not implemented, not tested." You mark all 91 use cases Proposed. You map UC-x.y to story x.y. You find the mapping in [requirement inventory](../10-maintenance/requirement-inventory.md).

## 2. Use case index

| Use case | Title | Epic | Primary actor | Linked FRs | Story | Source | Status |
|---|---|---|---|---|---|---|---|
| UC-1.1 | Create Tenant with RLS and Slug Validation | 1: Tenant Management & Onboarding | Platform Admin | Unknown (story cites no FR) | 1.1 | BMAD story 1.1 | Proposed |
| UC-1.2 | White-Label Branding per Tenant | 1: Tenant Management & Onboarding | Tenant Admin | FR-002 | 1.2 | BMAD story 1.2 | Proposed |
| UC-1.3 | Feature Flag Management per Subscription | 1: Tenant Management & Onboarding | Platform Admin | FR-003 | 1.3 | BMAD story 1.3 | Proposed |
| UC-1.4 | SLA Configuration per Tenant | 1: Tenant Management & Onboarding | Tenant Admin | FR-004 | 1.4 | BMAD story 1.4 | Proposed |
| UC-1.5 | Tenant Suspension and Reactivation | 1: Tenant Management & Onboarding | Platform Admin | FR-005 | 1.5 | BMAD story 1.5 | Proposed |
| UC-1.6 | GDPR Data Export (JSON/CSV) | 1: Tenant Management & Onboarding | Tenant Admin | FR-006 | 1.6 | BMAD story 1.6 | Proposed |
| UC-1.7 | Tenant Deletion with PII Anonymization | 1: Tenant Management & Onboarding | Platform Admin | FR-007 | 1.7 | BMAD story 1.7 | Proposed |
| UC-2.1 | Facility Hierarchy: Site/Zone/Bank/Unit CRUD | 2: Facility & Locker Management | Facility Manager | Unknown (story cites no FR) | 2.1 | BMAD story 2.1 | Proposed |
| UC-2.2 | Real-Time Dashboard with WebSocket Occupancy/Health | 2: Facility & Locker Management | Facility Manager | Unknown (story cites no FR) | 2.2 | BMAD story 2.2 | Proposed |
| UC-2.3 | MQTT Telemetry Ingestion and Storage | 2: Facility & Locker Management | Platform Engineer | Unknown (story cites no FR) | 2.3 | BMAD story 2.3 | Proposed |
| UC-2.4 | ADA Compliance Tracking and Reporting | 2: Facility & Locker Management | Facility Manager | FR-011 | 2.4 | BMAD story 2.4 | Proposed |
| UC-2.5 | Device Health Monitoring and Alerts | 2: Facility & Locker Management | Facility Manager | FR-009 | 2.5 | BMAD story 2.5 | Proposed |
| UC-3.1 | Size-Based Locker Assignment | 3: Locker Assignment Engine | Courier / Warehouse Operator | FR-012 | 3.1 | BMAD story 3.1 | Proposed |
| UC-3.2 | Charging-Aware Assignment for IT Assets | 3: Locker Assignment Engine | IT Administrator | FR-013 | 3.2 | BMAD story 3.2 | Proposed |
| UC-3.3 | Security-Level Assignment for Evidence | 3: Locker Assignment Engine | Law Enforcement Officer / Evidence Custodian | FR-014 | 3.3 | BMAD story 3.3 | Proposed |
| UC-3.4 | Subscription-Based Locker Reservation | 3: Locker Assignment Engine | Subscriber / Facility Manager | FR-015 | 3.4 | BMAD story 3.4 | Proposed |
| UC-3.5 | Day-Use Time-Limited Assignment | 3: Locker Assignment Engine | Guest / Day-Use Customer | FR-016 | 3.5 | BMAD story 3.5 | Proposed |
| UC-3.6 | Manual Override with Audit Logging | 3: Locker Assignment Engine | Facility Manager / Platform Admin | FR-017 | 3.6 | BMAD story 3.6 | Proposed |
| UC-4.1 | Implement 6-Digit PIN Validation | 4: Access Control & Authentication | Locker User | FR-018 | 4.1 | BMAD story 4.1 | Proposed |
| UC-4.2 | Implement QR/JWT Token Validation | 4: Access Control & Authentication | Locker User | FR-019 | 4.2 | BMAD story 4.2 | Proposed |
| UC-4.3 | Implement RFID Tag Validation | 4: Access Control & Authentication | Locker User | FR-020 | 4.3 | BMAD story 4.3 | Proposed |
| UC-4.4 | Add Biometric Validation Support | 4: Access Control & Authentication | Locker User | FR-021 | 4.4 | BMAD story 4.4 | Proposed |
| UC-4.5 | Implement Lockout After Failed Authentication Attempts | 4: Access Control & Authentication | Platform Admin | FR-022 | 4.5 | BMAD story 4.5 | Proposed |
| UC-4.6 | Build Guest Pass Generation and Management | 4: Access Control & Authentication | Locker Owner | FR-023, FR-024 | 4.6 | BMAD story 4.6 | Proposed |
| UC-4.7 | Implement Instant Credential Invalidation | 4: Access Control & Authentication | Platform Admin | FR-024 | 4.7 | BMAD story 4.7 | Proposed |
| UC-5.1 | Parcel Pre-Registration | 5: Parcel Delivery & Pickup | Sender (Courier or Platform Admin) | FR-028 | 5.1 | BMAD story 5.1 | Proposed |
| UC-5.2 | Courier Deposit Workflow | 5: Parcel Delivery & Pickup | Courier | FR-012, FR-026, FR-028 | 5.2 | BMAD story 5.2 | Proposed |
| UC-5.3 | Customer Pickup with QR/PIN | 5: Parcel Delivery & Pickup | Customer (End User) | FR-018, FR-019, FR-022, FR-027 | 5.3 | BMAD story 5.3 | Proposed |
| UC-5.4 | Overdue Management | 5: Parcel Delivery & Pickup | Platform Admin or Facility Manager | FR-028 | 5.4 | BMAD story 5.4 | Proposed |
| UC-5.5 | Return-to-Sender Workflow | 5: Parcel Delivery & Pickup | Platform Admin or Facility Manager | FR-028, FR-029 | 5.5 | BMAD story 5.5 | Proposed |
| UC-5.6 | Damage Claims | 5: Parcel Delivery & Pickup | Customer (End User) | FR-030 | 5.6 | BMAD story 5.6 | Proposed |
| UC-6.1 | IT Asset Registration with Metadata | 6: IT Asset Management | IT Administrator | FR-031 | 6.1 | BMAD story 6.1 | Proposed |
| UC-6.2 | IT Asset Checkout Workflow with Charging Check | 6: IT Asset Management | IT Administrator | FR-013, FR-032 | 6.2 | BMAD story 6.2 | Proposed |
| UC-6.3 | IT Asset Check-In Workflow | 6: IT Asset Management | IT Administrator | FR-033, FR-061 | 6.3 | BMAD story 6.3 | Proposed |
| UC-6.4 | Real-Time Charging Status Monitoring | 6: IT Asset Management | IT Administrator | FR-034 | 6.4 | BMAD story 6.4 | Proposed |
| UC-6.5 | Preventive Maintenance Scheduling for IT Assets | 6: IT Asset Management | IT Administrator | FR-035, FR-066 | 6.5 | BMAD story 6.5 | Proposed |
| UC-6.6 | MDM/CMDB Integration for IT Asset Discovery | 6: IT Asset Management | IT Administrator | FR-036 | 6.6 | BMAD story 6.6 | Proposed |
| UC-7.1 | Evidence Registration with Metadata | 7: Evidence Management | Law Enforcement Officer | FR-037, FR-042 | 7.1 | BMAD story 7.1 | Proposed |
| UC-7.2 | Immutable Chain of Custody Tracking | 7: Evidence Management | Law Enforcement Officer | FR-038, FR-042 | 7.2 | BMAD story 7.2 | Proposed |
| UC-7.3 | Role-Based Access Control for Evidence | 7: Evidence Management | Security Administrator | FR-039 | 7.3 | BMAD story 7.3 | Proposed |
| UC-7.4 | Evidence Export with Chain of Custody Records | 7: Evidence Management | Law Enforcement Officer | FR-039, FR-040 | 7.4 | BMAD story 7.4 | Proposed |
| UC-7.5 | Evidence Retention Management (7-Year Policy) | 7: Evidence Management | Compliance Officer | FR-041 | 7.5 | BMAD story 7.5 | Proposed |
| UC-7.6 | Immutable Audit Trail with Cryptographic Integrity | 7: Evidence Management | Compliance Officer | FR-042 | 7.6 | BMAD story 7.6 | Proposed |
| UC-8.1 | Key Registration with RFID Association | 8: Key Management | Facility Manager | Unknown (story cites no FR) | 8.1 | BMAD story 8.1 | Proposed |
| UC-8.2 | Key Checkout Workflow | 8: Key Management | Staff Member | FR-044 | 8.2 | BMAD story 8.2 | Proposed |
| UC-8.3 | Key Return Workflow | 8: Key Management | Staff Member | FR-045 | 8.3 | BMAD story 8.3 | Proposed |
| UC-8.4 | Time-Based Access Scheduling | 8: Key Management | Facility Manager | FR-046 | 8.4 | BMAD story 8.4 | Proposed |
| UC-8.5 | Bulk Key Checkout | 8: Key Management | Facility Manager | FR-047 | 8.5 | BMAD story 8.5 | Proposed |
| UC-8.6 | Real-Time Key Location Tracking | 8: Key Management | Security Manager | FR-048 | 8.6 | BMAD story 8.6 | Proposed |
| UC-9.1 | Subscription Plan Management CRUD | 9: Rentals & Subscriptions | Platform Admin | FR-049 | 9.1 | BMAD story 9.1 | Proposed |
| UC-9.2 | Subscription Activation Workflow | 9: Rentals & Subscriptions | Tenant Admin | FR-050 | 9.2 | BMAD story 9.2 | Proposed |
| UC-9.3 | Usage Metering and Tracking | 9: Rentals & Subscriptions | Platform Admin | FR-051 | 9.3 | BMAD story 9.3 | Proposed |
| UC-9.4 | Plan Upgrade and Downgrade Workflows | 9: Rentals & Subscriptions | Tenant Admin | FR-052 | 9.4 | BMAD story 9.4 | Proposed |
| UC-9.5 | Subscription Cancellation | 9: Rentals & Subscriptions | Tenant Admin | FR-053 | 9.5 | BMAD story 9.5 | Proposed |
| UC-9.6 | Subscription Renewal Management | 9: Rentals & Subscriptions | Platform Admin | FR-054 | 9.6 | BMAD story 9.6 | Proposed |
| UC-10.1 | Payment Method Management via Stripe | 10: Billing & Payments | Tenant Admin | FR-055 | 10.1 | BMAD story 10.1 | Proposed |
| UC-10.2 | Invoice Generation Workflow | 10: Billing & Payments | Tenant Admin | FR-056 | 10.2 | BMAD story 10.2 | Proposed |
| UC-10.3 | Payment Processing via Stripe | 10: Billing & Payments | System (Automated Billing)** or **Tenant Admin (Manual Payment) | FR-057 | 10.3 | BMAD story 10.3 | Proposed |
| UC-10.4 | Subscription Billing Management | 10: Billing & Payments | Tenant Admin | FR-057, FR-058 | 10.4 | BMAD story 10.4 | Proposed |
| UC-10.5 | Usage-Based Billing | 10: Billing & Payments | Tenant Admin | FR-059 | 10.5 | BMAD story 10.5 | Proposed |
| UC-10.6 | Revenue Reporting Dashboard | 10: Billing & Payments | Platform Admin (Super Admin) | FR-060 | 10.6 | BMAD story 10.6 | Proposed |
| UC-11.1 | Work Order CRUD | 11: Maintenance & Work Orders | Facility Manager | FR-061 | 11.1 | BMAD story 11.1 | Proposed |
| UC-11.2 | Technician Assignment Workflow | 11: Maintenance & Work Orders | Facility Manager | FR-062 | 11.2 | BMAD story 11.2 | Proposed |
| UC-11.3 | Maintenance Scheduling with Hangfire | 11: Maintenance & Work Orders | Facility Manager | FR-063 | 11.3 | BMAD story 11.3 | Proposed |
| UC-11.4 | Parts Inventory Management | 11: Maintenance & Work Orders | Facility Manager | FR-064 | 11.4 | BMAD story 11.4 | Proposed |
| UC-11.5 | Maintenance History Tracking | 11: Maintenance & Work Orders | Facility Manager | FR-065 | 11.5 | BMAD story 11.5 | Proposed |
| UC-11.6 | Preventive Maintenance Scheduling | 11: Maintenance & Work Orders | Facility Manager | FR-066 | 11.6 | BMAD story 11.6 | Proposed |
| UC-12.1 | Email Notifications via SendGrid | 12: Notifications & Messaging | Platform User | FR-002, FR-067, FR-072 | 12.1 | BMAD story 12.1 | Proposed |
| UC-12.2 | SMS Notifications via Twilio | 12: Notifications & Messaging | Platform User | FR-068 | 12.2 | BMAD story 12.2 | Proposed |
| UC-12.3 | Push Notifications | 12: Notifications & Messaging | Mobile App User | FR-069 | 12.3 | BMAD story 12.3 | Proposed |
| UC-12.4 | Webhook Notifications | 12: Notifications & Messaging | System Integrator | FR-070 | 12.4 | BMAD story 12.4 | Proposed |
| UC-12.5 | In-App Notifications via SignalR | 12: Notifications & Messaging | Dashboard User | FR-071 | 12.5 | BMAD story 12.5 | Proposed |
| UC-12.6 | Notification Template Management | 12: Notifications & Messaging | Tenant Admin | FR-072 | 12.6 | BMAD story 12.6 | Proposed |
| UC-13.1 | Implement User Registration Workflow | 13: Identity & Access Management | Tenant Admin | FR-073 | 13.1 | BMAD story 13.1 | Proposed |
| UC-13.2 | Build JWT Authentication | 13: Identity & Access Management | LockSys User | FR-074 | 13.2 | BMAD story 13.2 | Proposed |
| UC-13.3 | Add User Profile Management | 13: Identity & Access Management | LockSys User | FR-075 | 13.3 | BMAD story 13.3 | Proposed |
| UC-13.4 | Implement RBAC Role Management | 13: Identity & Access Management | Tenant Admin | FR-076 | 13.4 | BMAD story 13.4 | Proposed |
| UC-13.5 | Add TOTP-Based MFA | 13: Identity & Access Management | LockSys User | FR-077 | 13.5 | BMAD story 13.5 | Proposed |
| UC-13.6 | Integrate SAML/OIDC SSO | 13: Identity & Access Management | Tenant Admin | FR-078 | 13.6 | BMAD story 13.6 | Proposed |
| UC-14.1 | Webhook Registration and Management | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.1 | BMAD story 14.1 | Proposed |
| UC-14.2 | API Key Generation and Management | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.2 | BMAD story 14.2 | Proposed |
| UC-14.3 | Zapier Integration | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.3 | BMAD story 14.3 | Proposed |
| UC-14.4 | ERP Integration Connector | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.4 | BMAD story 14.4 | Proposed |
| UC-14.5 | Integration Health Monitoring with OpenTelemetry | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.5 | BMAD story 14.5 | Proposed |
| UC-14.6 | API Rate Limiting via Redis | 14: Integrations & Webhooks | Platform Admin | Unknown (story cites no FR) | 14.6 | BMAD story 14.6 | Proposed |
| UC-15.1 | Subscription Plan Definition with CRUD | 15: Pricing & Plans | Platform Admin | FR-085 | 15.1 | BMAD story 15.1 | Proposed |
| UC-15.2 | Pricing Model Management | 15: Pricing & Plans | Platform Admin | FR-086 | 15.2 | BMAD story 15.2 | Proposed |
| UC-15.3 | Discount Code Management | 15: Pricing & Plans | Platform Admin | FR-087 | 15.3 | BMAD story 15.3 | Proposed |
| UC-15.4 | Plan Comparison Feature | 15: Pricing & Plans | Platform Admin | FR-088 | 15.4 | BMAD story 15.4 | Proposed |
| UC-15.5 | Plan Template System | 15: Pricing & Plans | Platform Admin | FR-089 | 15.5 | BMAD story 15.5 | Proposed |
| UC-15.6 | Pricing Analytics Dashboard | 15: Pricing & Plans | Platform Admin | FR-090 | 15.6 | BMAD story 15.6 | Proposed |

You enter Unknown under Linked FRs where the story file cites no FR. You preserve the gap as C-03 in [contradiction log](../10-maintenance/contradiction-log.md). You infer no links from neighboring stories.

## Traceability and status note

You trace each use case to story file, epic, and the FRs the story cites. You check requirement coverage in [traceability-matrix.md](traceability-matrix.md). You read requirement statements in [srs.md](srs.md).
