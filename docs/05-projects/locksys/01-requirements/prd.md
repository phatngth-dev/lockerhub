# Product Requirements Document: LockSys Enterprise Smart Locker Platform

Governing standard: ISO/IEC/IEEE 29148:2018 Requirements engineering. You find the standards register entry in [standards-register.md](../../../00-framework/standards-register.md).
Owner role: [sponsor-product-owner.md](../../../01-roles/sponsor-product-owner.md).
Reviewers: product manager, business analyst, system architect, UX researcher, and delivery manager roles in the [roles folder](../../../01-roles/).
Source baseline: BMAD PRD, dated 2026-08-29, version 1.0 in the source. You restate the baseline on 2026-12-15. Mark each claim Proposed unless evidence in this document states a stronger status.

Provenance: full source paths and freeze details sit in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md).

## 1. Purpose and product problem

Source label: BMAD product brief Section 1 and SPEC.

Organizations across 14 or more business verticals struggle to manage smart locker networks. Fragmented solutions, complex compliance requirements, and vendor lock-in drive the struggle, per the product brief and SPEC. The sources state integration projects of 3 to 6 months, compliance project costs of 100K dollars or more per year, and lock-in to proprietary hardware ecosystems. Percentages in the sources cover organizations with multi-vendor integration trouble, compliance overspend, and unified management gaps.

Treat the percentages and dollar figures as Unknown. SPEC attributes the figures to interviews with 50 or more organizations, through the PRFAQ. No interview record exists in the repository. The v2 charter records the gap. Mark the problem statement itself Proposed.

Affected users in the product brief: property managers, logistics companies, healthcare facilities, educational institutions, government agencies, and enterprise IT departments. Inaction costs in the source: continued custom integration and compliance spending, audit failure risk with GDPR fines of up to 4 percent of revenue, and competitive disadvantage. Restate each cost claim as Unknown for the reason above.

## 2. Goals and success measures

Source label: BMAD product brief Sections 4 and 5 and SPEC. You restate targets here. No result evidence exists in the sources.

| Goal | Measure | Target | Review date | Status |
|---|---|---|---|---|
| Market penetration | Paying customers | 50 at 3 months, 100 at 6 months, 200 at 12 months | Unknown (source states month offsets, no calendar date) | Proposed |
| Revenue | Monthly recurring revenue | $50K at 3 months, $100K at 6 months, $200K at 12 months | Unknown | Proposed |
| Connected estate | Devices connected | 500 at 3 months, 2,000 at 6 months, 10,000 at 12 months | Unknown | Proposed |
| Reliability | Platform uptime | 99.9 percent | Unknown | Proposed |
| Compliance | Audit pass rate | 100 percent | Unknown | Proposed |
| Deployment speed | Deployment time per customer | 2 weeks at 3 months, 1 week at 6 months, 3 days at 12 months | Unknown | Proposed |
| Compliance cost | Reduction against a $100K per year baseline | 40 percent at 3 months, 60 percent at 6 months, 80 percent at 12 months | Unknown | Proposed |
| Customer satisfaction | Net Promoter Score | Greater than 50 at 12 months (product brief Section 4) | Unknown | Proposed |

Project context states headline targets of 500 or more tenants and 10,000 or more concurrent devices. Both target sets stay in force here. Contradiction C-12 in the [contradiction log](../10-maintenance/contradiction-log.md) records the tenant and customer tension. Define a counting unit, period, and source system for each measure before you report a value.

## 3. Users and personas

Source label: BMAD product brief Section 2 and BMAD project context. Actor IDs follow the v2 SRS in [srs.md](srs.md).

| Actor | Persona | Goal in source | Pain point in source | Proficiency in source |
|---|---|---|---|---|
| ACT-01 | Platform Admin | Manages tenant onboarding, feature flags, and SLA configuration to scale across 500 or more tenants | Multi-tenant data isolation and compliance automation | High |
| ACT-02 | Tenant Admin | Manages organization settings, users, billing, and branding | Complex user management and unclear billing | Medium |
| ACT-03 | Site Manager | Monitors facility operations, handles exceptions, and views dashboards to maintain 99.9 percent uptime | Real-time visibility and quick exception handling | Medium |
| ACT-04 | End User (Customer) | Picks up parcels, manages credentials, and views history | Complex authentication and lost credentials | Low |
| ACT-05 | Courier | Deposits parcels, scans QR codes, and confirms deliveries | Locker availability and size matching | Low |
| ACT-06 | IT Admin | Manages device checkout and check-in and maintenance scheduling | Charging status and maintenance scheduling | High |
| ACT-07 | Law Enforcement Officer | Manages evidence chain of custody, access control, and exports | Chain of custody integrity and compliance | Medium |
| ACT-08 | Maintenance Technician | Handles work orders, preventive maintenance, and parts inventory | Work order visibility and parts availability | Medium |
| ACT-09 | Finance Manager | Reviews invoices, manages subscriptions, and views revenue reports | Complex pricing models and usage tracking | Medium |
| ACT-10 | Hardware Integrator | Configures MQTT controllers, RFID readers, and biometric devices | Vendor-specific protocols and firmware updates | High |
| ACT-11 | Security Auditor | Reviews compliance logs, access trails, and audit reports | Audit trail completeness and data integrity | High |
| ACT-12 | Support Agent | Handles customer issues, tracks resolutions, and manages escalation | Issue visibility and escalation workflows | Medium |

## 4. Scope

Source label: BMAD PRD Sections 1, 3, and 6 and SPEC.

Scope includes the 15 modules in Section 5, multi-tenant isolation, hardware-agnostic integration, assignment modes, real-time telemetry, compliance support, multi-channel notifications, subscription management, work order management, and the integration hub.

Scope excludes, per the PRD: native mobile applications, on-premise deployment, custom hardware firmware, custom ML/AI, internationalization, blockchain and Web3, video surveillance, a custom payment gateway, email and SMS provider development, and white-label mobile apps. The architecture plan offers a self-hosted design option. Contradiction C-06 records the conflict. This PRD keeps the exclusion and marks the topic Contradictory.

Release scope: no committed release date exists in the sources. The sources state a 6-month MVP target and a 12-month full-platform target with no start date. See [release-plan.md](../02-planning/release-plan.md).

## 5. Product requirements summary

Source label: BMAD PRD Section 1. Use SRS requirement IDs for each capability. State no capability here without an SRS row. The SRS in [srs.md](srs.md) carries full statements, priorities, acceptance items, and source labels in words.

| Capability group | Linked SRS requirements | Capability summary | Priority profile in SRS | Status |
|---|---|---|---|---|
| Multi-Tenant Provisioning & Management | FR-001 to FR-007 in [srs.md](srs.md) | Tenant creation, white-label branding, feature flags, SLA configuration, suspension, data export, and deletion with anonymization | Must 6, Should 1, Could 0 | Proposed |
| Facility Management | FR-008 to FR-011 in [srs.md](srs.md) | Hierarchical facilities, a real-time WebSocket dashboard, MQTT telemetry ingestion, and ADA compliance tracking | Must 3, Should 1, Could 0 | Proposed |
| Assignment Engine | FR-012 to FR-017 in [srs.md](srs.md) | Size-based, charging-aware, security-level, subscription-based, and day-use assignment, plus manual override | Must 4, Should 2, Could 0 | Proposed |
| Access & Credentials | FR-018 to FR-024 in [srs.md](srs.md) | PIN, QR, RFID, and biometric validation, brute-force protection, guest access, and credential revocation | Must 5, Should 2, Could 0 | Proposed |
| Parcel Delivery & Pickup | FR-025 to FR-030 in [srs.md](srs.md) | Parcel pre-registration, courier deposit, customer pickup, overdue handling, return to sender, and damage claims | Must 4, Should 2, Could 0 | Proposed |
| IT Asset Management | FR-031 to FR-036 in [srs.md](srs.md) | Asset registration, checkout with a charging check, check-in, charging monitoring, preventive maintenance, and MDM/CMDB integration | Must 3, Should 2, Could 1 | Proposed |
| Evidence Management | FR-037 to FR-042 in [srs.md](srs.md) | Evidence registration, chain of custody, role-based access, export, seven-year retention, and an immutable audit trail | Must 5, Should 1, Could 0 | Proposed |
| Key Management | FR-043 to FR-048 in [srs.md](srs.md) | Key registration with RFID tags, checkout, return, access scheduling, bulk checkout, and real-time location tracking | Must 4, Should 2, Could 0 | Proposed |
| Rentals & Subscriptions | FR-049 to FR-054 in [srs.md](srs.md) | Subscription plans, activation, usage tracking, upgrades and downgrades, cancellations, and renewals | Must 4, Should 2, Could 0 | Proposed |
| Billing & Payments | FR-055 to FR-060 in [srs.md](srs.md) | Payment methods, invoices, Stripe payment processing, subscription billing, usage-based billing, and revenue reporting | Must 4, Should 2, Could 0 | Proposed |
| Maintenance Management | FR-061 to FR-066 in [srs.md](srs.md) | Work orders, technician assignment, scheduling, parts inventory, maintenance history, and preventive maintenance | Must 4, Should 2, Could 0 | Proposed |
| Notification Engine | FR-067 to FR-072 in [srs.md](srs.md) | Email, SMS, push, webhook, and in-app notifications, plus notification template management | Must 4, Should 2, Could 0 | Proposed |
| Identity & Users | FR-073 to FR-078 in [srs.md](srs.md) | User registration, authentication, profiles, roles and permissions, MFA, and SSO integration | Must 5, Should 1, Could 0 | Proposed |
| Integrations Hub | FR-079 to FR-084 in [srs.md](srs.md) | Webhook and API key management, Zapier and ERP integration, health monitoring, and API rate limiting | Must 4, Should 1, Could 1 | Proposed |
| Pricing & Plans | FR-085 to FR-090 in [srs.md](srs.md) | Subscription plan definition, pricing models, discounts, plan comparison, plan templates, and pricing analytics | Must 2, Should 2, Could 2 | Proposed |

Non-functional summary from [srs.md](srs.md) Section 7: 39 rows under 38 distinct IDs, NFR-001 to NFR-038, with NFR-016 duplicated for tenant capacity and device capacity. Group counts: Performance 8 rows, Security 7 rows, Scalability 4 rows, Reliability 5 rows, Usability 4 rows, Maintainability 4 rows, Compliance 7 rows. The v2 SRS marks each row Not measured. State each NFR as Proposed and Untested. Listing a framework in a table claims no compliance. Contradiction C-04 preserves the duplicated NFR-016 ID and the NFR-023 metric mismatch.

Acceptance counts from [srs.md](srs.md) Section 6: 359 acceptance items across the 90 v2 FR files. The BMAD PRD executive summary claims 95 stories with 435 acceptance criteria. BMAD PRD Section 4 claims 95 stories with 475 criteria. Story files and the epic map list 91 stories. Contradiction C-02 preserves all three totals. Treat 91 stories and the 359 counted items as the restated baseline.

## 6. Experience and accessibility expectations

Source label: BMAD PRD FR-009 and NFR-001, NFR-007, NFR-024 to NFR-027, plus BMAD product brief Section 3.

Expect a real-time dashboard with WebSocket updates, an occupancy view per zone, device health status, and active alerts. Targets: dashboard load under 2 seconds for 1,000 lockers, and 500 or more concurrent WebSocket users per tenant.

Accessibility target in the source: WCAG 2.1 AA, keyboard navigation for all interactive elements, mobile responsiveness from 320px viewport width, and support for the latest two versions of Chrome, Firefox, Safari, and Edge. The framework standards map names WCAG 2.2. Restate 2.1 AA here, mark the edition choice Unknown, and get a sponsor decision before any document claims a WCAG level. Checking method for accessibility: Unknown in the sources.

## 7. Business constraints

Source label: BMAD product brief Section 4, SPEC, and BMAD project context.

- Technology constraint in source: .NET 8 (C# 12), PostgreSQL 16, MQTT 5.0, Redis 7, RabbitMQ, TimescaleDB, modular monolith with vertical slices and CQRS, PostgreSQL row-level security for tenancy, cloud-only deployment on AWS or GCP, and certified hardware partners MetroClick, Gantner, LocknCharge, and Zebra FX9600. Mark the .NET 8 element Contradictory under C-13. The v2 charter records a Microsoft end of support date in the past relative to the freeze date.
- Compliance constraint in source: GDPR, HIPAA, PCI-DSS, FedRAMP, and CJIS mandatory. Mark applicability Unknown per framework until an assessment records data, roles, jurisdiction, and evidence.
- Timeline constraint in source: MVP in 6 months and full platform in 12 months. Calendar start date: Unknown.
- Budget: Unknown. No source states a budget.
- Pricing assumption: subscription-based tiers with transparent pricing, per the product brief. Price values: Unknown in the PRD and brief sections restated here.

## 8. Dependencies and risks

Source label: BMAD PRD Section 8, BMAD product brief Sections 7 and 8, and BMAD project context.

Dependencies in the PRD: PostgreSQL 16 with RLS support, an MQTT 5.0 broker, hardware partner integration agreements, SOC 2 Type II certification, and HIPAA BAA templates. The product brief adds owners and statuses: architecture owns the .NET 8 selection as Confirmed, business development owns hardware partner agreements as In Progress, security owns SOC 2 certification as Planned for Q4 2026, and design owns a UI/UX design system as Not Started at brief date. Mark each status Proposed. The brief states the statuses with no dated evidence in the repository. Record risks in [risk-register.md](../02-planning/risk-register.md).

Assumptions in the PRD and brief: enterprise customers prefer SaaS over on-premise for compliance workloads, hardware vendors integrate with open APIs, .NET 8 suits IoT workloads at scale, PostgreSQL RLS holds under 5ms overhead per query, and MQTT 5.0 becomes the locker IoT standard. Mark each assumption Assumption.

## 9. Acceptance and release decision

Sponsor approval record: Unknown. No source in the restated set records sponsor approval of the BMAD PRD. Go or no-go criteria: Unknown in the sources. Entry evidence for milestones sits in [roadmap.md](../02-planning/roadmap.md) and [release-plan.md](../02-planning/release-plan.md). Require recorded approvals before you claim a release.

## Traceability and status note

Trace each capability group to FR and NFR IDs in [srs.md](srs.md), to stories in [use-cases.md](use-cases.md) and the BMAD epics list, and to actors ACT-01 to ACT-12. Mark a claim Implemented with hub lineage controller evidence or release evidence in module files. Mark conflicts Contradictory. Source version in the BMAD PRD: 1.0, dated 2026-08-29. Sponsor approval date: Unknown.
