# Product Requirements Document: LockSys Enterprise Smart Locker Platform

Governing standard: ISO/IEC/IEEE 29148:2018 Requirements engineering. See the standards register entry in `docs/00-framework/standards-register.md`.
Owner role: `docs/01-roles/sponsor-product-owner.md`.
Reviewers: product manager, business analyst, system architect, UX researcher, and delivery manager roles in `docs/01-roles/`.
Source baseline: `ideals/ReSys.AnyLock/bmad-output/prd.md` (dated 2026-08-29, version 1.0 in the source), restated 2026-12-15. Writers cite the ideals path in each section and mark every claim Proposed unless evidence states otherwise.

## 1. Purpose and product problem

Source: `ideals/ReSys.AnyLock/bmad-output/product-brief.md` Section 1 and `ideals/ReSys.AnyLock/bmad-output/SPEC.md`.

Organizations across 14 or more business verticals struggle to manage smart locker networks. The sources name fragmented solutions, complex compliance requirements, and vendor lock-in as causes. The sources state that current solutions require integration projects of 3 to 6 months, cost 100K dollars or more per year in compliance projects, and lock customers into proprietary hardware ecosystems. The sources state percentages for organizations that struggle with multi-vendor integration, compliance overspend, and unified management. The v2 charter notes that the SPEC attributes those figures to interviews with 50 or more organizations and that no interview record exists in the repository. Writers therefore mark the problem percentages and dollar figures Unknown until a cited record supports them, and mark the problem statement itself Proposed.

Affected users: property managers, logistics companies, healthcare facilities, educational institutions, government agencies, and enterprise IT departments, per the product brief. Cost of inaction in the source: continued custom integration and compliance spending, audit failure risk including GDPR fines of up to 4 percent of revenue, and competitive disadvantage. Writers restate those cost claims as Unknown for the reason above.

## 2. Goals and success measures

Source: `ideals/ReSys.AnyLock/bmad-output/product-brief.md` Sections 4 and 5 and `ideals/ReSys.AnyLock/bmad-output/SPEC.md`. Writers restate targets only. No result evidence exists in the sources.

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

Project context states headline targets of 500 or more tenants and 10,000 or more concurrent devices. Writers preserve both target sets and log the tenant and customer target tension under contradiction C-12 in `10-maintenance/contradiction-log.md`. Each measure needs a defined counting unit, period, and source system before any reader reports it.

## 3. Users and personas

Source: `ideals/ReSys.AnyLock/bmad-output/product-brief.md` Section 2 and `ideals/ReSys.AnyLock/bmad-output/project-context.md`. Actor IDs follow the v2 SRS in [srs.md](srs.md).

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

Source: `ideals/ReSys.AnyLock/bmad-output/prd.md` Sections 1, 3, and 6 and `ideals/ReSys.AnyLock/bmad-output/SPEC.md`.

In scope: the 15 modules in Section 5, multi-tenant isolation, hardware-agnostic integration, assignment modes, real-time telemetry, compliance support, multi-channel notifications, subscription management, work order management, and the integration hub. Out of scope, restated from the PRD: native mobile applications, on-premise deployment, custom hardware firmware, custom ML/AI, internationalization, blockchain and Web3, video surveillance, a custom payment gateway, email and SMS provider development, and white-label mobile apps. The on-premise exclusion conflicts with a self-hosted design option in the architecture plan under contradiction C-06. Writers keep the exclusion here and mark the topic Contradictory.

Release scope: writers record no committed release date because the sources state a 6-month MVP target and a 12-month full-platform target without a start date. See [release-plan.md](../02-planning/release-plan.md).

## 5. Product requirements summary

Source: `ideals/ReSys.AnyLock/bmad-output/prd.md` Section 1. Writers reference SRS requirement IDs and state no capability here without an SRS row. The SRS in [srs.md](srs.md) carries the full statements, priorities, acceptance items, and ideals source paths.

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

Non-functional summary: writers restate 39 rows under 38 distinct IDs (NFR-001 to NFR-038, with NFR-016 duplicated for tenant capacity and device capacity) in [srs.md](srs.md) Section 7. Groups: Performance 8 rows, Security 7 rows, Scalability 4 rows, Reliability 5 rows, Usability 4 rows, Maintainability 4 rows, Compliance 7 rows. The v2 SRS marks every row Not measured. Writers state every NFR as Proposed and Untested and claim no compliance from listing a framework. Writers preserve the duplicated NFR-016 ID and the NFR-023 metric mismatch under contradiction C-04.

Acceptance: writers restate 359 acceptance items from the 90 v2 FR files in [srs.md](srs.md) Section 6. The BMAD PRD claims 95 stories with 435 acceptance criteria in its executive summary and 95 stories with 475 criteria in its Section 4 table. The story files and epic map list 91 stories. Writers preserve all three totals under contradiction C-02 and treat 91 stories and the 359 counted items as the restated baseline.

## 6. Experience and accessibility expectations

Source: `ideals/ReSys.AnyLock/bmad-output/prd.md` FR-009 and NFR-001, NFR-007, NFR-024 to NFR-027, and `ideals/ReSys.AnyLock/bmad-output/product-brief.md` Section 3.

The sources expect a real-time dashboard with WebSocket updates, an occupancy view per zone, device health status, and active alerts. The sources set a dashboard load target under 2 seconds for 1,000 lockers and a target of 500 or more concurrent WebSocket users per tenant. For accessibility the source target states WCAG 2.1 AA with keyboard navigation for all interactive elements, mobile responsiveness from 320px viewport width, and support for the latest two versions of Chrome, Firefox, Safari, and Edge. The framework standards map names WCAG 2.2. Writers restate the source target of 2.1 AA here, mark the edition choice Unknown, and require a sponsor decision before any document claims a WCAG level. Checking method for accessibility: Unknown in the sources.

## 7. Business constraints

Source: `ideals/ReSys.AnyLock/bmad-output/product-brief.md` Section 4, `ideals/ReSys.AnyLock/bmad-output/SPEC.md`, and `ideals/ReSys.AnyLock/bmad-output/project-context.md`.

- Technology constraint in source: .NET 8 (C# 12), PostgreSQL 16, MQTT 5.0, Redis 7, RabbitMQ, TimescaleDB, modular monolith with vertical slices and CQRS, PostgreSQL row-level security for tenancy, cloud-only deployment on AWS or GCP, and certified hardware partners MetroClick, Gantner, LocknCharge, and Zebra FX9600. Writers mark the .NET 8 element Contradictory under C-13 because the v2 charter records a Microsoft end of support date in the past relative to the freeze date.
- Compliance constraint in source: GDPR, HIPAA, PCI-DSS, FedRAMP, and CJIS mandatory. Writers mark applicability Unknown per framework until an assessment records data, roles, jurisdiction, and evidence.
- Timeline constraint in source: MVP in 6 months and full platform in 12 months. Calendar start date: Unknown.
- Budget: Unknown. No source states a budget.
- Pricing assumption: subscription-based tiers with transparent pricing, per the product brief. Price values: Unknown in the PRD and brief sections restated here.

## 8. Dependencies and risks

Source: `ideals/ReSys.AnyLock/bmad-output/prd.md` Section 8, `ideals/ReSys.AnyLock/bmad-output/product-brief.md` Sections 7 and 8, and `ideals/ReSys.AnyLock/bmad-output/project-context.md`.

Dependencies stated in the PRD: PostgreSQL 16 with RLS support, an MQTT 5.0 broker, hardware partner integration agreements, SOC 2 Type II certification, and HIPAA BAA templates. The product brief adds dependency owners and statuses: architecture owns the .NET 8 selection as Confirmed, business development owns hardware partner agreements as In Progress, security owns SOC 2 certification as Planned for Q4 2026, and design owns a UI/UX design system as Not Started at brief date. Writers mark each status Proposed because the brief states it without dated evidence in the repository. Writers link risks in [risk-register.md](../02-planning/risk-register.md).

Assumptions stated in the PRD and brief: enterprise customers prefer SaaS over on-premise for compliance workloads, hardware vendors integrate with open APIs, .NET 8 suits IoT workloads at scale, PostgreSQL RLS holds under 5ms overhead per query, and MQTT 5.0 becomes the locker IoT standard. Writers mark each assumption Assumption.

## 9. Acceptance and release decision

Sponsor approval record: Unknown. No source in the restated set records sponsor approval of the BMAD PRD. Go or no-go criteria: Unknown in the sources. Writers state entry evidence for milestones in [roadmap.md](../02-planning/roadmap.md) and [release-plan.md](../02-planning/release-plan.md) and require recorded approvals before any release claim.

## Traceability and status note

Writers trace each capability group to FR and NFR IDs in [srs.md](srs.md), to stories in [use-cases.md](use-cases.md) and `ideals/ReSys.AnyLock/bmad-output/epics.md`, and to actors ACT-01 to ACT-12. Writers mark claims Implemented only with SSSS or release evidence in module files and mark conflicts Contradictory. Source version in the BMAD PRD: 1.0, dated 2026-08-29. Sponsor approval date: Unknown.
