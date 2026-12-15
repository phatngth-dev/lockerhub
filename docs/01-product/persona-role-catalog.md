---
id: PRC-CAT
title: LockSys Persona and Role Catalog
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
  - ISO/IEC/IEEE 29148:2018
  - ISO 9241-210:2019
  - WCAG 2.2
created: 2026-12-15
last_reviewed: 2026-12-15
---

# LockSys Persona and Role Catalog

## Purpose and scope

The A3 analyst inventories roles for Phase 01. The A4 requirements engineer reviews the inventory for requirement trace input. Phase 02 refines personas with goals, tasks, context, and accessibility needs. Writers fix IDs and aliases in Phase 01 and reuse the same IDs in Phase 02. Writers mint no rival runtime ID in this catalog.

Writers record three role families: runtime persona roles, delivery-team roles, and platform authorization roles. Section 5 states the separation rule for the three families. Persons stay Unknown in Phase 01. Writers name roles, ACT anchors, surfaces, and organisation types, and writers name no person.

## Sources

Writers take runtime actors ACT-01 through ACT-12, surfaces, and top needs from Section 2 of [end-to-end system design discovery](../05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md). Writers take alias judgments from the source persona label table in the same section. Writers take the 18 delivery role guides from the [role index](../01-roles/README.md). Writers take decision authority context from the [LockSys project charter](../05-projects/locksys/00-governance/project-charter.md) and engagement rows from the [stakeholder register](stakeholder-register.md). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers carry contradiction C-07 into surface labels. The charter records native mobile apps as a v1 non-goal. Discovery Section 7 records owner direction on 2026-12-15 for mobile customer and courier app design in the end-to-end effort. Writers label mobile surfaces Proposed pending DEC-P00-01, the channel decision from the Phase 00 handoff Section 6. The sponsor role STK-01 and the product owner role STK-03 own the decision input path.

## 1. Runtime persona roles

Writers reuse ACT IDs from discovery Section 2. Writers add no new ACT ID. Writers keep the grouped Support/Operations entry with no new ID, as discovery records the entry. Writers keep ASTAKE-INT-01 as an Assumption per discovery. Alias basis Exact label marks a verbatim name match between the epic persona label and the ACT register name. Alias basis Assumption marks a judgment mapping in discovery.

| ACT ID | Runtime role | Alias labels from epic persona names | Alias basis | Surfaces | Top needs |
|---|---|---|---|---|---|
| ACT-01 | Platform Admin | Platform Admin | Exact label | Web office, CLI, platform API | Creates tenants; sets feature flags and SLA parameters; suspends, exports, and deletes tenants |
| ACT-02 | Tenant Admin | Tenant Admin | Exact label | Web office | Manages organisation settings, users, billing, and branding for one tenant |
| ACT-03 | Site Manager | Site Manager; Staff Operator (grouped part) | Exact label; Assumption for Staff Operator | Web office, kiosk oversight | Monitors facility operations; handles exceptions; views occupancy and device dashboards |
| ACT-04 | End User (Customer) | Customer / Member | Assumption | Mobile customer app, kiosk | Rents lockers; picks up parcels with QR or PIN; manages credentials; views history |
| ACT-05 | Courier | Courier / Delivery | Assumption | Mobile courier app, kiosk | Deposits parcels; scans assignment codes; confirms deposits and returns |
| ACT-06 | IT Admin | IT Admin; Staff Operator (grouped part) | Exact label; Assumption for Staff Operator | Web office, CLI | Manages device checkout and check-in, charging lockers, maintenance schedules, and MDM exchange |
| ACT-07 | Law Enforcement Officer | Evidence Officer | Assumption | Web office, kiosk, device layer | Registers evidence; maintains custody; exports evidence with the custody chain |
| ACT-08 | Maintenance Technician | Technician; Staff Operator (grouped part) | Assumption | Web office, kiosk for on-site device work | Acts on work orders; runs preventive maintenance; consumes parts inventory |
| ACT-09 | Finance Manager | Corporate Account Manager; Finance Admin | Assumption | Web office | Reviews invoices; manages subscriptions and payment methods; views revenue reports |
| ACT-10 | Hardware Integrator | No epic alias recorded in the discovery mapping | Unknown | CLI, platform API, device layer | Configures MQTT controllers, RFID readers, and biometric devices; proves telemetry flow |
| ACT-11 | Security Auditor | Compliance Auditor | Assumption | Web office, platform API | Reviews compliance logs, access trails, and audit reports; exports audit evidence |
| ACT-12 | Support Agent | Staff Operator (grouped part) | Assumption | Web office, platform API | Handles customer issues; tracks resolutions; escalates to Site Manager or Technician |
| Grouped, no new ID | Support/Operations | Staff Operator | Assumption | Web office, CLI | Operates facilities, devices, and customer support as one duty roster across ACT-03, ACT-06, ACT-08, and ACT-12 |
| ASTAKE-INT-01 | API integrator | No epic alias recorded | Assumption | Platform API | Registers applications; holds API keys; sends and receives signed webhooks; stays inside rate limits |

Writers record three catalog notes. First, writers record ACT-09 once. Discovery treats the Finance Admin label as ACT-09 until an owner records a separate finance role. Second, writers grant ASTAKE-INT-01 no human user interface. The integrator acts through the platform API and holds no office, mobile, kiosk, or CLI session. Third, writers leave technician surface choice open. Discovery Section 8, question 2, asks the Business Analyst, with the Domain Expert, to settle the on-site surface for ACT-08.

Phase 02 builds a persona per ACT row. Each Phase 02 persona records goals, tasks, context, connectivity, and accessibility needs under the ACT ID. Writers mark persona depth Unknown in Phase 01.

## 2. Delivery-team roles

Writers list the 18 delivery roles from the [role index](../01-roles/README.md). Each row links the delivery guide for the role. The Owns cell restates the index duty in short form. The Authorization effect cell records the catalog rule for every row.

| Delivery role | Guide | Owns | Authorization effect |
|---|---|---|---|
| Sponsor / Product Owner | [sponsor-product-owner.md](../01-roles/sponsor-product-owner.md) | Value, budget, final acceptance | None from the delivery role |
| Product Manager | [product-manager.md](../01-roles/product-manager.md) | Roadmap, priorities, release scope | None from the delivery role |
| Business Analyst | [business-analyst.md](../01-roles/business-analyst.md) | Problem definition, requirements quality | None from the delivery role |
| System Architect | [system-architect.md](../01-roles/system-architect.md) | System structure, decisions, trade-offs | None from the delivery role |
| UX Researcher | [ux-researcher.md](../01-roles/ux-researcher.md) | Evidence about users, usability findings | None from the delivery role |
| UI Designer | [ui-designer.md](../01-roles/ui-designer.md) | Visual system, screens, tokens | None from the delivery role |
| Frontend Engineer | [frontend-engineer.md](../01-roles/frontend-engineer.md) | Web and kiosk clients | None from the delivery role |
| Backend Engineer | [backend-engineer.md](../01-roles/backend-engineer.md) | Services, APIs, data, integrations | None from the delivery role |
| Mobile Engineer | [mobile-engineer.md](../01-roles/mobile-engineer.md) | Android and iOS clients, offline behaviour | None from the delivery role |
| Embedded / IoT Engineer | [embedded-iot-engineer.md](../01-roles/embedded-iot-engineer.md) | Lock controllers, telemetry, protocols | None from the delivery role |
| Data Engineer | [data-engineer.md](../01-roles/data-engineer.md) | Data pipelines, reporting, retention | None from the delivery role |
| QA Engineer | [qa-engineer.md](../01-roles/qa-engineer.md) | Verification strategy and evidence | None from the delivery role |
| DevOps / SRE | [devops-sre.md](../01-roles/devops-sre.md) | Build, deployment, monitoring, recovery | None from the delivery role |
| Security Engineer | [security-engineer.md](../01-roles/security-engineer.md) | Threats, controls, audit | None from the delivery role |
| Technical Writer | [technical-writer.md](../01-roles/technical-writer.md) | Documentation quality and consistency | None from the delivery role |
| Delivery Manager | [delivery-manager.md](../01-roles/delivery-manager.md) | Plan, dependencies, risk, reporting | None from the delivery role |
| Support / Operations | [support-operations.md](../01-roles/support-operations.md) | Incidents, onboarding, customer success | None from the delivery role |
| Compliance / Privacy | [compliance-privacy.md](../01-roles/compliance-privacy.md) | Personal data, retention, accessibility duties | None from the delivery role |

Writers note a scope gap for Phase 02. The [stakeholder register](stakeholder-register.md) names delivery-adjacent roles with no guide in the 18-role index, such as legal counsel, performance engineer, release engineer, and DevSecOps engineer. A guide absence grants no authorization and removes no engagement duty. Phase 02 maps each such role to a guide owner or records a guide gap with an owner.

## 3. Platform authorization roles

Writers map five authorization roles to ACT anchors and surfaces. The table covers the five roles named for Phase 01. The ACT table in Section 1 covers customer, courier, finance, hardware integrator, and integrator actors with platform permissions for the security design phase. Writers mark grant rules Proposed. Security design confirms each grant rule with test evidence in a later phase.

| Authorization role | ACT anchor | Surfaces | Scope | Grant source, Proposed |
|---|---|---|---|---|
| Platform admin | ACT-01 Platform Admin | Web office, CLI, platform API | Tenant creation, feature flags, SLA parameters, suspend, export, and delete across tenants | Platform operations grant approved by the sponsor role STK-01; audit record per grant |
| Tenant admin | ACT-02 Tenant Admin | Web office | Organisation settings, users, billing, and branding inside one tenant | Platform Admin grant at tenant creation, per discovery Journey D; tenant scope bound to one tenant |
| Operator | Grouped Support/Operations across ACT-03, ACT-06, ACT-08, and ACT-12 | Web office, CLI, kiosk for on-site work per ACT row | Assigned site, zone, or asset scope from the tenant roster | Tenant Admin grant or Site Manager assignment inside tenant scope; roster record per assignment |
| Auditor | ACT-11 Security Auditor | Web office, platform API | Compliance logs, access trails, and audit reports; export of audit evidence | Platform Admin grant for platform scope or Tenant Admin grant for tenant scope; read and export scope |
| Support with elevated access | ACT-12 Support Agent | Web office, platform API | Customer issue handling and escalation to ACT-03 or ACT-08, with elevated access per grant | Platform Admin or Tenant Admin grant with scope, approver, and dates; platform audit per elevated session |

Writers state scope limits per row. The platform admin anchor holds tenant lifecycle duties in discovery. The tenant admin anchor holds one-tenant scope. The operator anchor uses the grouped entry and mints no new ACT ID. The auditor anchor reviews and exports audit evidence. The support anchor escalates cases to the site manager or technician in discovery. Writers leave CLI authority past web office and audit parity for platform admin and operator roles to discovery Section 8, question 12, owned by the System Architect with the Security Engineer.

## 4. Surface labels and channel status

Writers reuse surface names from discovery Section 1 and Section 3: web office, mobile customer app, mobile courier app, kiosk, CLI, platform API, and device layer. Writers label mobile customer app and mobile courier app Proposed pending DEC-P00-01. Writers label offline behaviour Unknown per surface in discovery. Phase 02 records connectivity per persona and per surface with the ACT anchor.

## 5. Separation rule

Delivery roles never imply runtime authorization. A person holds a delivery role on the build team and holds a platform authorization through a separate grant. The grant record names the person, the ACT anchor, the tenant or site scope, the approver, and the grant dates. The platform records grant use in audit logs for platform admin, auditor, and elevated support sessions.

Writers keep the three families apart in trace links. A requirement traces to an ACT anchor for runtime behaviour. A work assignment traces to a delivery role guide for document or code ownership. An access test traces to an authorization role row in Section 3. Writers reject a trace that substitutes a delivery role name for an ACT anchor.

## 6. Unknowns and Phase 02 entry

Writers record persona goals, tasks, and context as Unknown per ACT row. Writers record person names as Unknown for every role. Writers record tenant and site assignments as Unknown. Phase 02 refines one persona per ACT row under the existing ACT ID and records channel, connectivity, and accessibility needs per surface. Phase 02 also maps delivery-adjacent stakeholder roles with no guide to an owner.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the catalog Proposed and claim persona validation for zero rows.
