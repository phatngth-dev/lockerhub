---
id: PERS-JTBD
title: LockSys Personas and Jobs to Be Done
status: draft
owner: A3-product-business-analyst
reviewers:
  - A4-requirements-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: 9a8e1828fbfc5ea36f1cbb7d43932b490d731dea
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO 9241-210:2019
  - WCAG 2.2
created: 2026-12-15
last_reviewed: 2026-12-15
---

# LockSys Personas and Jobs to Be Done

## Purpose and scope

The A3 analyst refines runtime personas for Phase 02. The A4 requirements engineer reviews the refinement for requirement trace input. Writers reuse ACT-01 through ACT-12, the grouped Support/Operations entry, and ASTAKE-INT-01 from the [persona and role catalog](persona-role-catalog.md). Writers mint no rival runtime ID in this document.

Writers record roles and jobs only. Writers name no person, invent no biography, and quote no user. Writers mark every persona Proposed. Writers claim persona validation for zero rows.

Each persona carries one primary job statement in the form "When X, I want Y, so Z", pains from tracked sources, a current workaround field, and an observable success signal. Writers record the current workaround as Unknown for every persona. No field observation, interview record, or diary study exists in the tracked sources. Writers state workarounds in Phase 05 fieldwork plans, not as findings here.

## Sources

Writers take ACT IDs, surfaces, and top needs from Section 2 of [end-to-end system design discovery](../05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md). Writers take journey steps from Section 5 of the same discovery document. Writers take engagement goals and concerns from the [stakeholder register](stakeholder-register.md). Writers take ID discipline, aliases, and the three-family separation rule from the [persona and role catalog](persona-role-catalog.md). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers label the mobile customer app and the mobile courier app Proposed pending DEC-P00-01. Writers label offline behaviour Unknown per surface, as discovery Section 3 records. Writers carry discovery Section 8 questions 1, 2, 5, 6, 9, and 12 into persona unknowns where each question touches a persona.

## How to read a persona

Writers write each persona with six fields:

| Field | Meaning |
|---|---|
| Job statement | One job in "When X, I want Y, so Z" form. The job names the actor task and the outcome the actor needs. |
| Surfaces and context | Surfaces from the catalog plus journey context from discovery Section 5. |
| Pains | Obstacles from stakeholder-register concerns and discovery open questions. Writers label each pain Proposed until fieldwork confirms it. |
| Current workaround | Unknown for every persona. Writers fill this field from Phase 05 observations. |
| Success signal | An observable outcome a tester or operator can check. Writers state no numeric target. Phase 04 requirements and the KPI model set targets with measurement definitions. |
| Accessibility needs | Needs for Phase 05 to confirm and specify. Phase 05 owns WCAG 2.2 conformance targets. |

## Persona summary

| ACT ID | Runtime role | Primary surfaces | Primary job, short form |
|---|---|---|---|
| ACT-01 | Platform Admin (platform operations) | Web office, CLI, platform API | Create and govern tenants under audit |
| ACT-02 | Tenant Admin | Web office | Run organisation, users, facilities, and billing in one tenant |
| ACT-03 | Site Manager | Web office, kiosk oversight | Watch sites and dispatch help from one dashboard |
| ACT-04 | End User (Customer), recipient | Mobile customer app, kiosk | Rent a locker and retrieve items with a credential |
| ACT-05 | Courier | Mobile courier app, kiosk | Deposit and return parcels by assignment code |
| ACT-06 | IT Admin | Web office, CLI | Control device checkout, charging, and check-in |
| ACT-07 | Law Enforcement Officer, evidence custodian | Web office, kiosk, device layer | Hold evidence in an intact custody chain |
| ACT-08 | Maintenance Technician | Web office, kiosk for on-site work | Close work orders against true device state |
| ACT-09 | Finance Manager | Web office | Reconcile invoices, subscriptions, and revenue |
| ACT-10 | Hardware Integrator | CLI, platform API, device layer | Configure controllers and prove telemetry flow |
| ACT-11 | Security Auditor | Web office, platform API | Review trails and export audit evidence intact |
| ACT-12 | Support Agent | Web office, platform API | Resolve customer issues and escalate with context |
| Grouped, no new ID | Support/Operations duty roster | Web office, CLI | Cover site, IT, maintenance, and support duties as one roster |
| ASTAKE-INT-01 | API integrator | Platform API | Integrate through registered apps, signed webhooks, and rate limits |

## 1. ACT-01 Platform Admin (platform operations)

| Field | Detail |
|---|---|
| Job statement | When a new tenant must go live, I want to create the tenant with plan, branding, feature flags, and SLA parameters in one controlled pass, so the tenant starts isolated, configured, and auditable. |
| Surfaces and context | Web office, CLI, platform API. Journey D steps 1 to 4 show web creation, then CLI repeat or repair against the platform API. |
| Pains | A partial web setup needs a CLI repair pass (discovery Journey D, step 3). CLI authority past web office and audit parity stay open (discovery Section 8, question 12). |
| Current workaround | Unknown. No provisioning observation record exists in tracked sources. |
| Success signal | The tenant exists with slug, organisation details, and plan. The default tenant admin stands provisioned. The audit event records the creation. |
| Accessibility needs | Web office and CLI work needs full keyboard operation, visible focus, and screen reader labels on tenant tables and flag controls. Phase 05 confirms targets. |

## 2. ACT-02 Tenant Admin

| Field | Detail |
|---|---|
| Job statement | When my organisation adopts LockSys, I want to set users, roles, branding, facility hierarchy, and billing in the web office, so my staff act inside one tenant scope. |
| Surfaces and context | Web office. Journey D steps 5 to 7 show user registration with MFA, the Site, Zone, LockerBank, and LockerUnit hierarchy, and subscription activation. |
| Pains | Tenant admin actions affect every user in the tenant [stakeholder register](stakeholder-register.md) row STK-47. The word subscription names a tenant plan and a customer locker rental in current sources, so tenant screens can confuse the two (discovery Section 8, question 7). |
| Current workaround | Unknown. No tenant administration observation record exists in tracked sources. |
| Success signal | Users hold roles with MFA enforced. The facility hierarchy stands built. The subscription and a payment method stand active. |
| Accessibility needs | Web office administration needs keyboard operation, labelled form errors, and screen reader support on hierarchy trees and billing tables. Phase 05 confirms targets. |

## 3. ACT-03 Site Manager

| Field | Detail |
|---|---|
| Job statement | When a site alert fires, I want occupancy, device state, and exceptions in one dashboard, so I can create and assign a work order before lockers fail for users. |
| Surfaces and context | Web office, kiosk oversight. Journey C steps 2 to 3 show threshold alerts reaching operators, then dashboard review, work order creation, and technician assignment. |
| Pains | Alarm volume hides tamper and jam events [stakeholder register](stakeholder-register.md) row STK-48. |
| Current workaround | Unknown. No site operations observation record exists in tracked sources. |
| Success signal | The manager reviews the dashboard, creates a work order with priority, and assigns a technician. The platform records history and releases the asset after repair. |
| Accessibility needs | Dashboard work needs keyboard navigation, non-colour-only alert cues, and screen reader labels on charts and alarm lists. Phase 05 confirms targets. |

## 4. ACT-04 End User (Customer), recipient

| Field | Detail |
|---|---|
| Job statement | When I need a locker or expect a parcel, I want to rent a locker or present a QR or PIN credential at the kiosk or phone, so I can store and retrieve items without staff help and see my history. |
| Surfaces and context | Mobile customer app, kiosk. Journey A shows walk-up rental, account binding, credential delivery, and pickup. Journey B steps 4 to 5 show parcel pickup and the survey trigger. |
| Pains | PIN or QR loss triggers lockout under FR-022 rules [stakeholder register](stakeholder-register.md) row STK-53. Discovery records five failures, a 30-minute lockout, and ten failures to permanent revocation in Section 6.6. Offline credential presentation stays Unknown (discovery Section 8, question 1). |
| Current workaround | Unknown. No pickup observation record exists in tracked sources. |
| Success signal | The platform issues rental or credential. A valid credential opens the locker. The platform confirms removal, closes metering, and lists the event in history. |
| Accessibility needs | Phase 05 must confirm kiosk reach range, seated operation, text size, contrast, focus order, and screen reader labels. Mobile flows need large touch targets and plain-language error recovery for lost credentials. |

## 5. ACT-05 Courier

| Field | Detail |
|---|---|
| Job statement | When I arrive with a parcel, I want to scan the assignment code and confirm deposit or return promptly, so the platform assigns a locker, notifies the recipient, and starts the hold period. |
| Surfaces and context | Mobile courier app, kiosk. Journey B steps 1 to 3 and step 7 show pre-registration, assignment code scan, deposit confirmation, and the overdue return branch. |
| Pains | Assignment scan fails under delivery time pressure [stakeholder register](stakeholder-register.md) row STK-50. Overdue handling carries two timing sets until an owner decides (discovery Section 6.3, contradiction C-58). |
| Current workaround | Unknown. No courier ride-along or deposit observation record exists in tracked sources. |
| Success signal | The platform auto-assigns a suitable locker. The door cycle completes. The platform notifies the recipient and starts the hold period. A return ends with a logged audit event. |
| Accessibility needs | Phase 05 must confirm one-handed operation while carrying parcels, gloved-hand input, outdoor-light readability, and screen reader support on courier and kiosk screens. |

## 6. ACT-06 IT Admin

| Field | Detail |
|---|---|
| Job statement | When staff need devices, I want checkout authorisation, charging locker assignment, check-in validation, and maintenance schedules in one roster, so assets stay charged, located, and accounted for. |
| Surfaces and context | Web office, CLI. Journey E shows badge-plus-PIN checkout, the 80 percent battery branch, charging state oversight, and check-in with condition validation. |
| Pains | The no-charging-locker branch needs IT Admin attention while the kiosk states the wait in text (discovery Journey E, step 4). The battery check subject stays open (discovery Section 8, question 4). |
| Current workaround | Unknown. No asset desk observation record exists in tracked sources. |
| Success signal | The platform authorises checkout, handles the battery branch, and assigns a charging locker. Check-in updates asset status, releases the locker, and logs the event. |
| Accessibility needs | Web office and CLI work needs keyboard operation and screen reader labels on asset tables and charging-state views. Kiosk checkout needs the ACT-04 kiosk confirmations from Phase 05. |

## 7. ACT-07 Law Enforcement Officer, evidence custodian

| Field | Detail |
|---|---|
| Job statement | When evidence enters custody, I want registration, every access, and every transfer logged immutably, so the custody chain stands up for court or audit export. |
| Surfaces and context | Web office, kiosk, device layer. Journey C steps 5 to 6 show custody review, the immutable audit trail, and signed export with a logged export event. |
| Pains | Custody chain gaps fail court or audit review [stakeholder register](stakeholder-register.md) rows STK-19 and STK-54 context. Retention length and legal hold ownership stay open (discovery Section 8, question 10). PIN consumption and second-factor rules stay open (discovery Section 8, question 5). |
| Current workaround | Unknown. No evidence handling observation record exists in tracked sources. |
| Success signal | Registration starts the chain. Clearance gates every access. Export delivers the record with custody chain and signatures, and the platform logs the export. |
| Accessibility needs | Web office custody review needs keyboard operation, labelled custody tables, and screen reader support on export dialogs. Phase 05 confirms targets with the compliance owner. |

## 8. ACT-08 Maintenance Technician

| Field | Detail |
|---|---|
| Job statement | When a work order reaches me, I want fault detail, photos, and live device state before I travel, so I fix the fault, prove restored state, and close the order with the right parts. |
| Surfaces and context | Web office, kiosk for on-site device work. Journey C steps 3 to 4 show assignment, on-site repair, restored-state reporting, and maintenance history. The on-site surface stays open (discovery Section 8, question 2). |
| Pains | Door state on site disagrees with platform state [stakeholder register](stakeholder-register.md) row STK-51. Repeat faults recur at unattended banks (row STK-17 concern). |
| Current workaround | Unknown. No field service observation record exists in tracked sources. |
| Success signal | The technician completes preventive or corrective work. The device layer reports restored state. The platform records history and releases the asset from maintenance. |
| Accessibility needs | Phase 05 must confirm the on-site surface first, then gloved-hand input, sunlight readability, and screen reader support for work order screens. |

## 9. ACT-09 Finance Manager

| Field | Detail |
|---|---|
| Job statement | When a billing period closes, I want invoices, subscriptions, payment methods, and revenue reports I can reconcile, so renewals, failures, and refunds stay clean and explainable. |
| Surfaces and context | Web office. Discovery Section 6.5 traces activation, usage metering, upgrade and downgrade timing, monthly invoices, and revenue reporting. |
| Pains | FR-054 states renewal grace and reminders with no timing values [stakeholder register](stakeholder-register.md) row STK-42. Charter money targets lack a counting unit, period, and source system (row STK-41). Writers state no timing value and no money target in this document. |
| Current workaround | Unknown. No billing close observation record exists in tracked sources. |
| Success signal | The platform generates the monthly invoice with PDF download. Payment confirms with a receipt, or failed-payment handling runs. Revenue views export for reconciliation. |
| Accessibility needs | Web office finance work needs keyboard operation, labelled data tables, and screen reader support on invoice and revenue exports. Phase 05 confirms targets. |

## 10. ACT-10 Hardware Integrator

| Field | Detail |
|---|---|
| Job statement | When a locker bank goes in, I want to configure MQTT controllers, RFID readers, and biometric devices and watch telemetry land, so the platform shows true door and sensor state from day one. |
| Surfaces and context | CLI, platform API, device layer. Journey C step 1 shows controller telemetry reaching the validator and alert engine. |
| Pains | Teams read a sent unlock command as proof of an open door [stakeholder register](stakeholder-register.md) row STK-35. Writers treat command acknowledgement and door-open proof as separate signals. |
| Current workaround | Unknown. No bench or site commissioning observation record exists in tracked sources. |
| Success signal | Controllers and readers publish telemetry. The platform stores records and fires a threshold alert on a test breach. Device state matches bench observation. |
| Accessibility needs | CLI work needs a text interface a screen reader can operate end to end. Phase 05 confirms diagnostic screen targets after the CLI scope decision in discovery Section 8, question 12. |

## 11. ACT-11 Security Auditor

| Field | Detail |
|---|---|
| Job statement | When I review controls, I want compliance logs, access trails, and audit reports I can export without alteration, so findings rest on intact evidence. |
| Surfaces and context | Web office, platform API. Discovery Section 2 ties ACT-11 to compliance logs, access trails, and audit export. |
| Pains | Export handling alters or truncates a custody chain [stakeholder register](stakeholder-register.md) row STK-54. Audit arriving after a release ships weakens control value (row STK-24 concern, delivery side). |
| Current workaround | Unknown. No audit session observation record exists in tracked sources. |
| Success signal | The auditor reviews logs and trails, exports evidence, and confirms the export matches platform records. The platform logs the export. |
| Accessibility needs | Web office and API evidence work needs keyboard operation, labelled log tables, and screen reader support on filters and exports. Phase 05 confirms targets. Document formats for assistive review stay an open Phase 05 item. |

## 12. ACT-12 Support Agent

| Field | Detail |
|---|---|
| Job statement | When a customer reports a problem, I want case history, credential state, and locker state in one queue, so I resolve the issue or escalate to the site manager or technician with full context. |
| Surfaces and context | Web office, platform API. The catalog ties ACT-12 to issue handling, resolution tracking, and escalation to ACT-03 or ACT-08. |
| Pains | Support work lacks elevated access grant rules for ACT-12 [stakeholder register](stakeholder-register.md) row STK-45. Handoff context loss stays a Proposed pain until case reviews confirm it. |
| Current workaround | Unknown. No support queue observation record exists in tracked sources. |
| Success signal | The platform tracks the resolution. An escalation reaches ACT-03 or ACT-08 with case context attached. Elevated sessions carry grant scope and audit records per the catalog Section 3. |
| Accessibility needs | Web office queue work needs keyboard operation, visible focus, and screen reader labels on case lists and escalation forms. Phase 05 confirms targets. |

## 13. Grouped Support/Operations duty roster (no new ID)

| Field | Detail |
|---|---|
| Job statement | When front-line duty covers site, IT asset, maintenance, and support work, I want one roster view across ACT-03, ACT-06, ACT-08, and ACT-12, so cover holds with no unassigned queue. |
| Surfaces and context | Web office, CLI. Discovery Section 2 groups these four actors under one duty roster. The Staff Operator alias maps here as an Assumption per the catalog. |
| Pains | A single roster spans four duty families with different surfaces and urgency. Writers record assignment and ownership detail as a Phase 02 service design input, not as a new actor. |
| Current workaround | Unknown. No roster observation record exists in tracked sources. |
| Success signal | Each duty queue shows an owner. Handoffs between ACT-03, ACT-06, ACT-08, and ACT-12 carry case or work-order context. |
| Accessibility needs | Roster views inherit the ACT-03, ACT-06, ACT-08, and ACT-12 needs. Phase 05 confirms one target set for the shared web office surfaces. |

## 14. ASTAKE-INT-01 API integrator

| Field | Detail |
|---|---|
| Job statement | When my system integrates with LockSys, I want registered applications, held API keys, signed webhooks, and clear rate limits, so my traffic stays inside the signed contract. |
| Surfaces and context | Platform API only. Writers grant ASTAKE-INT-01 no human user interface, per the catalog. The actor holds no office, mobile, kiosk, or CLI session. |
| Pains | Integrator traffic drifts from signed contract versions [stakeholder register](stakeholder-register.md) row STK-33. Writers mark this actor an Assumption, as discovery Section 2 records. |
| Current workaround | Unknown. No integrator traffic record exists in tracked sources. |
| Success signal | The platform registers the application and issues keys. Signed webhooks deliver and validate. Rate-limit responses state the limit and the reset condition. |
| Accessibility needs | No human interface exists for this actor. Developer documentation accessibility stays Unknown. Phase 05 decides whether API reference material carries WCAG targets. |

## 15. Delivery roles, pointer only

Writers list the 18 delivery roles from the [role index](../01-roles/README.md) with one pointer line each. Writers record no persona detail for delivery roles here. A delivery role confers no runtime authorization, per the catalog Section 5 separation rule.

| Delivery role | Guide pointer |
|---|---|
| Sponsor / Product Owner | Value, budget, final acceptance: [sponsor-product-owner.md](../01-roles/sponsor-product-owner.md) |
| Product Manager | Roadmap, priorities, release scope: [product-manager.md](../01-roles/product-manager.md) |
| Business Analyst | Problem definition, requirements quality: [business-analyst.md](../01-roles/business-analyst.md) |
| System Architect | System structure, decisions, trade-offs: [system-architect.md](../01-roles/system-architect.md) |
| UX Researcher | Evidence about users, usability findings: [ux-researcher.md](../01-roles/ux-researcher.md) |
| UI Designer | Visual system, screens, tokens: [ui-designer.md](../01-roles/ui-designer.md) |
| Frontend Engineer | Web and kiosk clients: [frontend-engineer.md](../01-roles/frontend-engineer.md) |
| Backend Engineer | Services, APIs, data, integrations: [backend-engineer.md](../01-roles/backend-engineer.md) |
| Mobile Engineer | Android and iOS clients, offline behaviour: [mobile-engineer.md](../01-roles/mobile-engineer.md) |
| Embedded / IoT Engineer | Lock controllers, telemetry, protocols: [embedded-iot-engineer.md](../01-roles/embedded-iot-engineer.md) |
| Data Engineer | Data pipelines, reporting, retention: [data-engineer.md](../01-roles/data-engineer.md) |
| QA Engineer | Verification strategy and evidence: [qa-engineer.md](../01-roles/qa-engineer.md) |
| DevOps / SRE | Build, deployment, monitoring, recovery: [devops-sre.md](../01-roles/devops-sre.md) |
| Security Engineer | Threats, controls, audit: [security-engineer.md](../01-roles/security-engineer.md) |
| Technical Writer | Documentation quality and consistency: [technical-writer.md](../01-roles/technical-writer.md) |
| Delivery Manager | Plan, dependencies, risk, reporting: [delivery-manager.md](../01-roles/delivery-manager.md) |
| Support / Operations (delivery) | Incidents, onboarding, customer success: [support-operations.md](../01-roles/support-operations.md) |
| Compliance / Privacy | Personal data, retention, accessibility duties: [compliance-privacy.md](../01-roles/compliance-privacy.md) |

Writers note one naming guard. The delivery Support / Operations guide trains the build team. The runtime grouped Support/Operations roster in Section 13 serves operated sites. Readers trace runtime behaviour to ACT anchors and trace document ownership to delivery guides. Writers reject any trace that swaps the two.

## 16. Unknowns and validation path

| Item | Status | Next step |
|---|---|---|
| Person names for every ACT row | Unknown | Sponsor office names participants or confirms role-only operation |
| Current workaround per persona | Unknown | Phase 05 fieldwork: contextual interviews and task observation per stakeholder-register engagement methods |
| Offline behaviour per persona and surface | Unknown | Security Engineer with System Architect settles validation rules (discovery Section 8, question 1) |
| ACT-08 on-site surface | Unknown | Business Analyst with Domain Expert settles the surface (discovery Section 8, question 2) |
| Channel scope for ACT-04 and ACT-05 mobile surfaces | Proposed pending DEC-P00-01 | Sponsor decision with Phase 05 comparison as input |
| Accessibility conformance targets | Unknown | Phase 05 specifies WCAG 2.2 targets per surface with STK-28 input |
| Pain confirmation | Proposed | UX Researcher validates each pain with role-group studies; samples cover night work, low connectivity, and assistive technology use (stakeholder register row STK-26) |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark every persona Proposed and claim field validation for zero rows.
