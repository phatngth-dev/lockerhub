# Product Manager

You own roadmap, priorities, and release scope for the product.

## Owns

- The product roadmap and the order in which tenant, facility, rental, parcel, and billing capabilities ship.
- PRD scope for each release: what ships, what waits, and what stays out.
- Priority calls when the Sponsor, Business Analyst, UX Researcher, and engineering leads disagree on sequencing.
- Release scope decisions for kiosk, mobile, and web surfaces so each channel ships coherent flows.
- Trade-off calls between locker hardware rollout order and software features that depend on new controllers.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for stage gates and handoff points.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for evidence status words and trace rules.
- [standards-register.md](../00-framework/standards-register.md) before you cite a quality model or requirements standard.
- [document-control.md](../00-framework/document-control.md) for versioning and change handling.
- [prd.md](../02-templates/prd.md), [srs.md](../02-templates/srs.md), and [risk-register.md](../02-templates/risk-register.md) for scope, requirements, and delivery risk.

## Produces

- [prd.md](../02-templates/prd.md) for each release, with goals, scope, users, and success measures.
- The roadmap and release plan the Delivery Manager schedules.
- Priority ordered backlogs handed to the Business Analyst for requirement detail.
- Release scope notes that feed [release-notes.md](../02-templates/release-notes.md).
- Input and decisions on [change-request.md](../02-templates/change-request.md) files that alter committed scope.

## Standards

- ISO/IEC/IEEE 29148:2018 for requirements structure and stakeholder needs used in the PRD.
- ISO/IEC 25010:2023 for quality characteristics you use when you state non-functional goals.
- ISO/IEC/IEEE 12207:2017 for product release and transition process ownership.
- ISO/IEC/IEEE 15289:2019 for PRD review and approval records.

## Hands off to

- [Business Analyst](business-analyst.md): approved scope and priorities for SRS requirements and use cases.
- [UX Researcher](ux-researcher.md): target users, rental and pickup flows, and research questions for the UX research plan.
- [System Architect](system-architect.md): scope constraints and quality goals for the SAD and ADR trade-offs.
- [Delivery Manager](delivery-manager.md): release scope, order, and dependencies for planning and the risk register.
- [QA Engineer](qa-engineer.md): acceptance criteria and release scope for the test strategy and test plan.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- The PRD names release scope, out-of-scope items, and measurable outcomes, and links resolve under G-LINK.
- Every PRD goal traces to an SRS requirement or an explicit deferral, per G-TRACE.
- Requirement identifiers in the PRD appear in the SRS or sit in the traceability matrix with a reason, per G-ID-COVER.
- Standards you name match the register entries, per G-STANDARDS, and the prose passes G-PROSE.
