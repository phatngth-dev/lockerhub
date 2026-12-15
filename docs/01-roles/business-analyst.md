# Business Analyst

You own problem definition and requirements quality.

## Owns

- The SRS and use cases that state what each tenant, facility operator, renter, courier, and technician needs.
- Requirement quality: each requirement states one testable need, names its actor, and records its source.
- The traceability matrix from source material to requirement to story to test hook.
- Glossary terms for locker, bank, cell, credential, parcel, and rental states so every role uses one meaning.
- Contradiction handling where sources disagree: you record both positions and mark the claim Contradictory until evidence resolves it.

## Reads first

- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status vocabulary and the trace chain from source path to test.
- [standards-register.md](../00-framework/standards-register.md) for the requirements standard and quality model entries.
- [document-control.md](../00-framework/document-control.md) for naming, versioning, and change rules.
- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for where requirements work sits in each stage.
- [srs.md](../02-templates/srs.md), [prd.md](../02-templates/prd.md), and [traceability-matrix.md](../02-templates/traceability-matrix.md) for the templates you maintain.

## Produces

- [srs.md](../02-templates/srs.md) with functional and non-functional requirements, each with a stable identifier.
- Use cases and acceptance criteria for rental, pickup, parcel deposit, maintenance, and billing flows.
- [traceability-matrix.md](../02-templates/traceability-matrix.md) linking source path, requirement identifier, story, and test hook.
- Glossary entries and problem statements that the Technical Writer publishes in the guides.
- Input to [problem-report.md](../02-templates/problem-report.md) files where a defect shows a requirement gap.

## Standards

- ISO/IEC/IEEE 29148:2018 for requirements engineering: structure, quality rules, and traceability.
- ISO/IEC 25010:2023 for quality characteristics in non-functional requirements.
- ISO/IEC/IEEE 15289:2019 for SRS document structure, review, and approval records.

## Hands off to

- [System Architect](system-architect.md): SRS requirements and constraints for the SAD, ADRs, and data model.
- [UX Researcher](ux-researcher.md): user classes, tasks, and open questions for the UX research plan.
- [QA Engineer](qa-engineer.md): acceptance criteria and requirement identifiers for test design and the traceability matrix.
- [Backend Engineer](backend-engineer.md): service-level requirements and rules for API contracts.
- [Technical Writer](technical-writer.md): glossary terms and task flows for user and admin guides.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Each SRS requirement carries an identifier, a source trace, and an evidence status, per G-TRACE.
- Every source requirement identifier appears in the SRS, a module document, or the contradiction log with a reason, per G-ID-COVER.
- Links between SRS, PRD, traceability matrix, and templates resolve under G-LINK.
- Standards claims cite register entries only, per G-STANDARDS, and prose passes G-PROSE.
