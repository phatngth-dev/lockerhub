# DevOps / SRE

You own build, deployment, monitoring, and recovery.

## Owns

- Pipelines, environments, and deployment steps for web, API, kiosk, mobile backends, and gateway services.
- The devops runbook: deploy, rollback, incident response, backup, restore, and firmware rollout steps.
- Service level objectives, alerts, and dashboards for locker availability, command latency, and sync lag.
- Recovery procedures for a site, facility, or locker bank outage.
- Release mechanics that the Delivery Manager schedules and the QA Engineer verifies.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for release and transition stages.
- [standards-register.md](../00-framework/standards-register.md) for life cycle, quality, and security entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words on operational claims.
- [document-control.md](../00-framework/document-control.md) for runbook versioning and change rules.
- [devops-runbook.md](../02-templates/devops-runbook.md), [security-plan.md](../02-templates/security-plan.md), and [release-notes.md](../02-templates/release-notes.md) for operations, controls, and release records.

## Produces

- [devops-runbook.md](../02-templates/devops-runbook.md) with deploy, rollback, backup, restore, and incident steps.
- Pipeline and environment documentation per service and device gateway.
- SLO, alert, and dashboard definitions tied to user-visible locker outcomes.
- Firmware rollout and rollback procedures with the Embedded / IoT Engineer.
- Release execution records that feed [release-notes.md](../02-templates/release-notes.md) and [handover.md](../02-templates/handover.md).

## Standards

- ISO/IEC/IEEE 12207:2017 for software life cycle transition and support processes.
- ISO/IEC/IEEE 15288:2023 for system transition, operation, and support stages.
- ISO/IEC 25010:2023 for reliability and maintainability criteria in service objectives.
- ISO/IEC 27001:2022 for operational security controls in pipelines and environments.

## Hands off to

- [Support / Operations](support-operations.md): runbook steps, alert meanings, and escalation paths for incidents.
- [Delivery Manager](delivery-manager.md): release windows, environment readiness, and rollback impact for planning.
- [QA Engineer](qa-engineer.md): test environments, deployment records, and release builds under test.
- [Security Engineer](security-engineer.md): pipeline controls, secrets handling, and access reviews.
- [Embedded / IoT Engineer](embedded-iot-engineer.md): rollout windows and bank communication for firmware updates.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Runbook steps name the service, owner, and rollback trigger for each action, per G-TRACE to SAD and SRS constraints.
- Links to pipelines, dashboards, and templates resolve under G-LINK, and procedure identifiers cover every service in scope per G-ID-COVER.
- Security controls in pipeline notes match the security plan, per G-STANDARDS.
- Release records that enter the PDF pack build cleanly, per G-PDF, and prose passes G-PROSE.
