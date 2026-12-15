---
id: STK-REG
title: LockSys Stakeholder Register
status: draft
owner: A3-product-business-analyst
reviewers:
  - A4-requirements-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: d80e65d6ac7bef056799ab0d3c3b725b72fb624f
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 12207
  - ISO/IEC/IEEE 29148:2018
created: 2026-12-15
last_reviewed: 2026-12-15
---

# LockSys Stakeholder Register

## Purpose

The A3 analyst records the engagement design for LockSys stakeholder groups in Phase 01. The A4 requirements engineer reviews the register for requirement trace input. Readers use rows STK-01 through STK-56 to plan interviews, workshops, reviews, and decision records. Writers mark every row Proposed. Writers name roles and organisation types and name no person. Person names stay Unknown in Phase 01.

The companion [persona and role catalog](persona-role-catalog.md) fixes runtime role IDs, delivery role guides, and platform authorization anchors. Readers open the catalog for ACT IDs and authorization scope. Readers use this register for engagement ownership, goals, concerns, influence, and impact.

## Sources and scope

Writers draw decision authority from the [LockSys project charter](../05-projects/locksys/00-governance/project-charter.md). Writers draw runtime actor names ACT-01 through ACT-12 from Section 2 of [end-to-end system design discovery](../05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md). Writers draw Phase 00 decision requests DEC-P00-01, DEC-P00-02, and DEC-P00-03 and contradictions C-06, C-07, and C-13 from the Phase 00 handoff Sections 6 and 7. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

The charter assigns scope and priority to the Product Owner, architecture and stack to the System Architect, implementation approach to the development team, quality gates and release readiness to the QA Lead, regulatory requirements to the Compliance Officer, and infrastructure to the DevOps Engineer. The charter states an approval rule: a record with a name and a date proves an approval, and a generated document proves nothing. Writers honour the rule in this register. Writers record person names as Unknown, so writers claim approval for zero rows.

## Scale for influence and impact

Writers rate influence High for a role that approves, funds, or blocks a decision. Writers rate influence Medium for a role that shapes scope, design, or operations in one domain. Writers rate influence Low for a role that gives task feedback from daily work.

Writers rate impact High for a role with legal, safety, custody, tenant-wide, or release-wide effect. Writers rate impact Medium for a role with site-wide, workflow-wide, or contract-wide effect. Writers rate impact Low for a role with single-transaction effect. The A3 analyst applies the scale in each row and records the basis in the goals and concerns cells.

## Separation note: three role families

Writers keep three role families in separate lists. Writers cross-reference the families with IDs and grant none across families from a job title.

1. Business and runtime roles: people and organisations who use or receive the operated LockSys service. Rows STK-47 through STK-56 name this family. The family includes tenant administrators, site managers, operators, couriers, technicians, security staff, recipients, auditors, partner leads, and external provider leads. Section 2 of the discovery document anchors the family in ACT-01 through ACT-12, the grouped Support/Operations entry, and ASTAKE-INT-01.
2. Delivery-team roles: people who build and document LockSys. Rows STK-03 through STK-46 name this family, with rows STK-01 and STK-02 in sponsor and steering oversight. Rows STK-13 through STK-19 name consultants and vendor specialists who advise the delivery team. Consultants advise, and the delivery team owns the resulting document or code.
3. Platform authorization roles: assignments the platform grants inside the product. The catalog in [persona-role-catalog.md](persona-role-catalog.md) lists platform admin, tenant admin, operator, auditor, and support with elevated access, with ACT anchors and surfaces. A platform grant records a person, an ACT anchor, a tenant or site scope, an approver, and dates.

A delivery-team role confers no platform authorization. A runtime role confers no delivery-team authority. Writers state the rule in full in the catalog, Section 5.

## Register

| ID | Group / role | Organisation type | Goals | Concerns | Influence | Impact | Engagement method | Evidence status |
|---|---|---|---|---|---|---|---|---|
| STK-01 | Executive sponsor | internal | Funds the programme; approves the scope envelope; owns the channel decision DEC-P00-01 | Spend commits before channel scope and deployment mode hold decisions | High | High | Steering gate review; decision record with name and date | Proposed |
| STK-02 | Steering committee | internal | Arbitrates priority conflicts; approves phase gates | Department demands conflict on scope and dates | High | High | Phase gate review; decision record per gate | Proposed |
| STK-03 | Product owner | internal | Sets scope and priority per the charter; accepts product outcome | Scope drift grows from module counts and channel claims | High | High | Product review; decision input for DEC-P00-01 and DEC-P00-03 | Proposed |
| STK-04 | Product manager | internal | Owns roadmap, release scope, and backlog priority | Roadmap dates assume evidence from later phases | Medium | High | Roadmap review; release acceptance session | Proposed |
| STK-05 | Portfolio and programme manager | internal | Coordinates dependencies, cadence, and cross-team risks | Dependency gaps recur across phases, as GAP-13 records | Medium | Medium | Programme review; dependency review | Proposed |
| STK-06 | Business analyst | internal | Defines the problem, stakeholder needs, and process scope | Teams state solutions before problem evidence exists | Medium | High | Stakeholder interviews; problem workshops | Proposed |
| STK-07 | Process analyst | internal | Maps current and target operating processes | Process maps hide manual workarounds at sites | Medium | Medium | Process walkthrough with STK-47 through STK-53 | Proposed |
| STK-08 | Requirements engineer | internal | Writes testable requirements with trace links and verification methods | Vague claims enter the SRS without a verification method | Medium | High | Requirements review; trace check to ACT and FR IDs | Proposed |
| STK-09 | Domain expert | internal | Supplies locker lifecycle rules and exception cases | Parcel hold values conflict, as C-58 records for FR-028 | Medium | High | Domain workshop; rule exception review | Proposed |
| STK-10 | Service designer | internal | Designs the end-to-end service blueprint across surfaces | Surface silos break handoffs among kiosk, mobile, and office work | Medium | Medium | Service blueprint workshop | Proposed |
| STK-11 | Enterprise architect | internal | Aligns capability, data, and integration choices across tenants | Tenant variants diverge into incompatible forms | High | High | Architecture review session | Proposed |
| STK-12 | Solution and system architect | internal | Decides system structure, stack, and ADR inputs per the charter | C-06 deployment conflict and C-13 runtime support date block a build target | High | High | ADR review; DEC-P00-03 decision record | Proposed |
| STK-13 | Parcel and logistics operations consultant | consultant | Gives deposit, pickup, return, and overdue rules from carrier practice | Carrier cut-off and return handling vary by partner | Medium | High | Recorded operations interview; workflow sign-off | Proposed |
| STK-14 | Facility and building operations consultant | consultant | Advises on site power, space, staffing, and locker bank placement | Sites lack power or network capacity for a bank | Medium | High | Site survey template; facility review | Proposed |
| STK-15 | Physical access control consultant | consultant | Defines credential, tailgating, and emergency access rules at the door | PIN sharing and guest pass misuse open lockers | High | High | Threat workshop; door event review | Proposed |
| STK-16 | Locker manufacturer, controller, and firmware specialist | vendor | Supplies exact model, controller revision, firmware, protocol, and SDK facts | Teams accept a vendor claim without model and version evidence | High | High | Document review per exact model, revision, and firmware version; lab test record | Proposed |
| STK-17 | Maintenance and field service consultant | consultant | Advises on preventive schedules, work orders, and parts practice | Repeat faults recur at unattended banks | Medium | High | Maintenance process review; work order sample review | Proposed |
| STK-18 | Asset custody consultant | consultant | Advises on checkout, check-in, and custody transfer for IT assets | Asset loss disputes lack a timestamped custody record | Medium | Medium | Custody workshop; exception case review | Proposed |
| STK-19 | Evidence and custody consultant | consultant | Advises on evidence registration, transfer, export, and retention | Custody chain gaps fail court or audit review | High | High | Custody chain review; export sample inspection | Proposed |
| STK-20 | Legal counsel | internal | Advises on contracts, liability, and jurisdiction duties | Teams name compliance regimes without an applicability assessment | High | High | Counsel review against a jurisdiction list; written applicability note | Proposed |
| STK-21 | Privacy officer and data protection officer | internal | Owns the personal data inventory, retention, and subject rights | Biometric templates and location history persist past need | High | High | Privacy review; data map review | Proposed |
| STK-22 | Information security lead | internal | Owns threat model, authentication scopes, and incident duties | Offline credential use and device command abuse | High | High | Security review; threat workshop with STK-15 | Proposed |
| STK-23 | Risk and compliance lead | internal | Holds the charter Compliance Officer duty for regulatory requirements | Audit claims outrun test and audit evidence | High | High | Compliance review against standards register rows | Proposed |
| STK-24 | Internal audit lead | internal | Audits controls and records with independence from delivery | Audit arrives after a release ships | Medium | Medium | Audit plan review; evidence sample review | Proposed |
| STK-25 | Procurement and vendor management lead | internal | Owns vendor selection, contracts, and document packs | Vendor lock-in and undocumented firmware change | Medium | High | Procurement review; vendor document pack check by model and version | Proposed |
| STK-26 | UX researcher | internal | Gathers task evidence from couriers, recipients, and operators | Samples miss night work, low connectivity, and assistive technology use | Medium | Medium | Contextual interviews; usability study by role group | Proposed |
| STK-27 | UX and UI designer | internal | Designs flows and a visual system for office, mobile, and kiosk surfaces | Screens omit empty, fault, and offline states | Medium | Medium | Design review against the seven surfaces in discovery Section 1 | Proposed |
| STK-28 | Accessibility specialist | internal | Advises on WCAG 2.2 AA as a candidate target and on FR-011 locker counts | Kiosk reach, focus order, and screen reader labels block tasks | Medium | High | Accessibility audit; facility count review with STK-14 | Proposed |
| STK-29 | Localization and content specialist | internal | Owns tenant branding text, plain language content, and terminology | English-only v1 content conflicts with tenant language needs | Low | Medium | Content review; terminology check | Proposed |
| STK-30 | Backend engineer | internal | Builds services, APIs, data access, and tenant isolation | Cross-tenant data paths leak through jobs, cache, or exports | Medium | High | Design review; tenant isolation test review | Proposed |
| STK-31 | Frontend engineer | internal | Builds web office and kiosk clients | Clients hide stale data and fault states from operators | Medium | Medium | Client review; state coverage check | Proposed |
| STK-32 | Mobile and PWA engineer | internal | Builds mobile and PWA clients for customers and couriers | DEC-P00-01 changes channel scope after design starts | Medium | High | Channel decision review; offline behaviour review | Proposed |
| STK-33 | API and integration engineer | internal | Owns platform API contracts and integrator support for ASTAKE-INT-01 | Integrator traffic drifts from signed contract versions | Medium | High | Contract review; webhook and rate limit review | Proposed |
| STK-34 | Data engineer | internal | Owns pipelines, reporting, retention, and export data | Retention deletes custody records past a legal hold | Medium | High | Data model review; retention review with STK-21 | Proposed |
| STK-35 | IoT, embedded, and vendor integration engineer | internal | Integrates controllers, readers, sensors, and telemetry | Teams read a sent unlock command as proof of an open door | Medium | High | Hardware-in-the-loop review with STK-16 documents | Proposed |
| STK-36 | QA engineer | internal | Holds quality gates and release readiness per the charter QA Lead duty | Test evidence exists without hardware in the loop | Medium | High | Test strategy review; gate evidence audit | Proposed |
| STK-37 | Performance engineer | internal | Defines workload and latency measurement for assignment targets | The FR-012 500 ms target lacks a workload definition | Medium | Medium | Workload review; benchmark plan review | Proposed |
| STK-38 | SRE and operations engineer | internal | Owns infrastructure, monitoring, recovery, and runbooks per the charter DevOps duty | Device network faults lack alert and recovery paths | Medium | High | Operations review; incident game day record | Proposed |
| STK-39 | DevSecOps engineer | internal | Owns pipeline security, secrets, signed builds, and patching | C-13 support end date leaves a runtime unpatched | Medium | High | Pipeline review; dependency and secret scan review | Proposed |
| STK-40 | Release engineer | internal | Owns release packaging, approval records, and rollback steps | Release approval lacks a name, a date, or a rollback record | Medium | High | Release review; rollback rehearsal record | Proposed |
| STK-41 | Finance lead | internal | Owns company budget and pricing inputs for the platform | Charter targets lack a counting unit, period, and source system | Medium | High | Finance review; metric definition session | Proposed |
| STK-42 | Billing and revenue operations lead | internal | Operates invoices, payments, refunds, and renewal handling | FR-054 states renewal grace and reminders without timing values | Medium | Medium | Billing rules workshop with STK-09 | Proposed |
| STK-43 | Sales lead | internal | Owns tenant pipeline and partner commitments | Sales promises exceed the DEC-P00-01 channel scope | Medium | Medium | Deal review against charter scope and channel decision | Proposed |
| STK-44 | Customer success lead | internal | Owns tenant onboarding and adoption tracking | Tenant admin turnover stops adoption gains | Medium | Medium | Onboarding review; adoption metric review | Proposed |
| STK-45 | Support and service desk lead | internal | Owns incident intake and escalation to site and technician roles | Support work lacks elevated access grant rules for ACT-12 | Medium | Medium | Support process review; escalation case review | Proposed |
| STK-46 | Training and change management lead | internal | Owns operator, courier, and administrator training packs | Training omits fault, tamper, and emergency paths | Low | Medium | Training material review; drill record review | Proposed |
| STK-47 | Tenant administrator | tenant | Manages organisation settings, users, billing, and branding for one tenant, ACT-02 | Tenant admin actions affect every user in the tenant | Medium | High | Tenant admin interview; web office task review | Proposed |
| STK-48 | Site manager | tenant | Monitors facility operations, handles exceptions, and reviews occupancy, ACT-03 | Alarm volume hides tamper and jam events | Medium | High | Site operations interview; dashboard task review | Proposed |
| STK-49 | Operator | tenant | Runs daily locker operations at an assigned site | Manual override lands without a reason and an audit event | Low | Medium | Task observation at kiosk and web office | Proposed |
| STK-50 | Courier | partner | Deposits parcels, scans assignment codes, and confirms returns, ACT-05 | Assignment scan fails under delivery time pressure | Low | Medium | Courier interview; deposit task test | Proposed |
| STK-51 | Technician | tenant | Acts on work orders and runs preventive maintenance, ACT-08 | Door state on site disagrees with platform state | Low | High | Work order review; on-site task observation | Proposed |
| STK-52 | Security staff | tenant | Guards the site, witnesses tamper events, and supports emergency access | Emergency opening lacks a second witness and a record | Low | High | Security post interview; incident case review | Proposed |
| STK-53 | Recipient and end user | tenant | Rents lockers, presents credentials, and picks up parcels, ACT-04 | PIN or QR loss triggers lockout under FR-022 rules | Low | Medium | Pickup task test; credential loss interview | Proposed |
| STK-54 | Auditor | regulator | Reviews compliance logs, access trails, and audit exports, ACT-11 | Export handling alters or truncates a custody chain | Medium | High | Evidence export review; audit trail inspection | Proposed |
| STK-55 | Partner organisation lead | partner | Commits partner workflows for carriers and facility owners | Partner cut-off times conflict with hold and return rules | Medium | High | Partner workshop; contract workflow review | Proposed |
| STK-56 | External provider lead | vendor | Operates device, payment, and notification services under contract | Provider outage blocks pickup, payment, or notification | Medium | High | Provider review; service terms check by service and version | Proposed |

## Charter decision mapping

Writers map charter decision duties to register rows. The mapping records duties and assigns no person.

| Charter duty | Register rows | Status |
|---|---|---|
| Product Owner sets scope and priority | STK-03, with STK-01 and STK-02 oversight | Proposed; person Unknown |
| System Architect decides architecture, stack, and patterns | STK-12, with STK-11 | Proposed; person Unknown |
| Development team decides implementation approach | STK-30 through STK-40 | Proposed; person Unknown |
| QA Lead holds quality gates and release readiness | STK-36, with STK-40 | Proposed; person Unknown |
| Compliance Officer owns regulatory requirements | STK-23, with STK-20 and STK-21 | Proposed; person Unknown |
| DevOps Engineer owns infrastructure | STK-38, with STK-39 | Proposed; person Unknown |

## Open decisions with owners

Writers carry three Phase 00 decision requests into Phase 01 engagement. Each request names a decision owner role from this register. Writers record no decision in this register.

| Decision | Owner role | Engagement step | Status |
|---|---|---|---|
| DEC-P00-01, application channel scope for v1, contradiction C-07 | STK-01 executive sponsor, with STK-03 product owner | Sponsor review of channel options with STK-26, STK-27, STK-28, and STK-32 input | Proposed |
| DEC-P00-02, prompt pack installation path | STK-01 executive sponsor as project owner role | Sponsor decision record with name and date | Proposed |
| DEC-P00-03, deployment mode and runtime lifecycle, contradictions C-06 and C-13 | STK-01 and STK-03, with STK-12 system architect | ADR review with STK-16 vendor facts and STK-38 operations input | Proposed |

## Unknowns and next actions

Writers record person names as Unknown for STK-01 through STK-56. Writers record organisation names as Unknown past organisation type, vendor identity, and partner identity. Writers record regulator jurisdictions as Unknown. The Phase 01 governance workstream records decision rights and RACI assignments from these rows. Phase 02 refines runtime personas from ACT anchors in the companion catalog.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark engagement design Proposed and claim stakeholder agreement for zero rows.
