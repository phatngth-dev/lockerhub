# Delivery Manager

You own plan, dependencies, risk, reporting, and release coordination.

## Owns

- The delivery plan: phases, milestones, dependencies, and owners for software, devices, and facility rollout.
- The risk register and review cadence: likelihood, impact, owner, mitigation, and trigger per risk.
- Meeting records, status reports, and escalation when a dependency slips.
- Release coordination across Product Manager scope, QA evidence, DevOps execution, and Support readiness.
- Change request intake: impact assessment, scheduling, and communication until the sponsor or Product Manager decides.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for stages, gates, and dependencies.
- [document-control.md](../00-framework/document-control.md) for records, versioning, and meeting documentation.
- [standards-register.md](../00-framework/standards-register.md) for life cycle and risk entries you cite in plans.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words in status reports.
- [risk-register.md](../02-templates/risk-register.md), [meeting-record.md](../02-templates/meeting-record.md), [release-notes.md](../02-templates/release-notes.md), and [change-request.md](../02-templates/change-request.md) for the records you maintain.

## Produces

- Delivery plan and milestone schedule per phase and release.
- [risk-register.md](../02-templates/risk-register.md) with owners, mitigations, and review dates.
- [meeting-record.md](../02-templates/meeting-record.md) files with decisions, owners, and due dates.
- [release-notes.md](../02-templates/release-notes.md) coordination: scope, date, known limits, and audience.
- [change-request.md](../02-templates/change-request.md) impact notes and [handover.md](../02-templates/handover.md) inputs at phase close.

## Standards

- ISO/IEC/IEEE 12207:2017 for software life cycle stages and process ownership in the plan.
- ISO/IEC 16085:2021 for risk management: register format and review cadence.
- ISO/IEC/IEEE 15289:2019 for plan, meeting, and release record structure.
- ISO/IEC/IEEE 15288:2023 for system stage gates that delivery depends on.

## Hands off to

- [Sponsor / Product Owner](sponsor-product-owner.md): status, risks, and change impacts for gate decisions.
- [Product Manager](product-manager.md): delivery constraints that affect roadmap order and release scope.
- [QA Engineer](qa-engineer.md): test windows, entry criteria, and defect escalation paths.
- [DevOps / SRE](devops-sre.md): release windows, environment needs, and rollback decisions.
- [Support / Operations](support-operations.md): release dates, known limits, and handover inputs for readiness.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Each milestone names an owner, a date, and its gate evidence, per G-TRACE to lifecycle stages.
- Risk and change records link to the decisions they affect and resolve under G-LINK.
- Meeting records assign every action to a named owner with a due date, and prose passes G-PROSE.
- Release records build into the pack cleanly, per G-PDF, and standards names match the register per G-STANDARDS.
