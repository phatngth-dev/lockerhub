# System Architect

You own system structure, architecture decisions, and trade-offs.

## Owns

- The SAD: system context, containers, module boundaries, and the views each stakeholder needs.
- ADRs for decisions with lasting cost: tenant isolation, locker controller communication, credential methods, and offline behaviour on kiosk and mobile clients.
- Cross-cutting constraints for APIs, data ownership, telemetry, and device protocols.
- Trade-off records where cost, safety, security, and delivery date pull against each other.
- Consistency between the PRD, SRS, SAD, and data model as scope changes.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for architecture work per stage and gate ownership.
- [standards-register.md](../00-framework/standards-register.md) for architecture description and life cycle entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words on design claims and traces to requirements.
- [document-control.md](../00-framework/document-control.md) for ADR numbering, review, and change rules.
- [sad.md](../02-templates/sad.md), [adr.md](../02-templates/adr.md), [data-model.md](../02-templates/data-model.md), and [api-contract.md](../02-templates/api-contract.md) for the templates you own or shape.

## Produces

- [sad.md](../02-templates/sad.md) with context and container views, module boundaries, and rationale.
- [adr.md](../02-templates/adr.md) records: context, options, decision, consequences, and review trigger.
- Architecture constraints handed to Backend, Mobile, Frontend, Embedded / IoT, and Data engineers.
- Input to [data-model.md](../02-templates/data-model.md) for aggregate boundaries and ownership per module.
- Security architecture input for [security-plan.md](../02-templates/security-plan.md): trust boundaries for kiosk, mobile, API, and controller links.

## Standards

- ISO/IEC/IEEE 42010:2022 for architecture description: stakeholders, concerns, views, and decisions.
- ISO/IEC/IEEE 15288:2023 for system life cycle context, stakeholder needs, and verification and validation split.
- ISO/IEC/IEEE 12207:2017 for software life cycle processes that carry architecture work.
- IEEE 1016-2009 for software design description structure where a formal design document applies.
- ISO/IEC 25010:2023 for quality characteristics in architecture trade-offs.

## Hands off to

- [Backend Engineer](backend-engineer.md): module boundaries, API constraints, and ADR decisions for service design.
- [Embedded / IoT Engineer](embedded-iot-engineer.md): controller communication patterns, telemetry needs, and device constraints for the SAD.
- [Data Engineer](data-engineer.md): aggregate boundaries and retention constraints for the data model.
- [DevOps / SRE](devops-sre.md): deployment topology and environment needs for the devops runbook.
- [Security Engineer](security-engineer.md): trust boundaries and data flows for the security plan and threat model.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- The SAD and each ADR trace to SRS requirements or record a new constraint with a source, per G-TRACE.
- Each ADR names options considered, the decision, and consequences, and links resolve under G-LINK.
- Views cover every stakeholder concern named in the SAD introduction, with no orphan requirements, per G-ID-COVER.
- Standards names match the register and carry no unsupported standard claim, per G-STANDARDS.
- Prose passes G-PROSE and mockup or diagram references pass G-MOCKUP where the pack includes them.
