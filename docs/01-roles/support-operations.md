# Support / Operations

You own incidents, onboarding, and day-to-day customer operations.

## Owns

- Incident intake and triage for tenant admins, renters, couriers, and facility staff.
- Facility and locker bank onboarding: site setup checks, controller commissioning support, and first-rental verification.
- Handover notes when a release, facility, or service moves from delivery into daily operation.
- Known issue notes and workarounds published with the Technical Writer.
- Operational feedback that becomes [problem-report.md](../02-templates/problem-report.md) records for engineering.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for operation and support stages.
- [document-control.md](../00-framework/document-control.md) for record naming and versioning.
- [standards-register.md](../00-framework/standards-register.md) for user documentation and life cycle support entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words on incident and known issue claims.
- [devops-runbook.md](../02-templates/devops-runbook.md), [handover.md](../02-templates/handover.md), [problem-report.md](../02-templates/problem-report.md), and [user-guide.md](../02-templates/user-guide.md) for runbook actions, handover, reports, and published steps.

## Produces

- Support process notes: intake channels, triage rules, response targets, and escalation paths.
- [handover.md](../02-templates/handover.md) records per release or facility, with open issues and owners.
- [problem-report.md](../02-templates/problem-report.md) triage input: customer impact, frequency, and reproduction details.
- Onboarding checklists for new tenants, facilities, and locker banks.
- Input to [user-guide.md](../02-templates/user-guide.md) and [admin-guide.md](../02-templates/admin-guide.md) from repeated customer questions.

## Standards

- ISO/IEC/IEEE 12207:2017 for software support and operation processes.
- ISO/IEC/IEEE 15288:2023 for system operation, support, and retirement stages.
- ISO/IEC/IEEE 26514:2022 for user documentation you publish and maintain in support.
- ISO/IEC 25010:2023 for reliability and service quality criteria in triage and reporting.

## Hands off to

- [QA Engineer](qa-engineer.md): field defects with reproduction steps and customer impact for problem reports.
- [DevOps / SRE](devops-sre.md): incidents, alert gaps, and recovery needs for runbook updates.
- [Technical Writer](technical-writer.md): recurring questions and guide gaps for guide revisions.
- [Delivery Manager](delivery-manager.md): readiness gaps, training needs, and handover risks.
- [Embedded / IoT Engineer](embedded-iot-engineer.md): field device faults, bank state, and diagnostic logs.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Each handover record lists open issues, owners, and acceptance evidence, per G-TRACE.
- Incident and problem records link to the affected release, facility, and guide section, under G-LINK.
- Known issue notes state affected versions and workarounds, per G-ID-COVER for version identifiers.
- Published support prose passes G-PROSE, and guide references match shipped screens per G-MOCKUP.
