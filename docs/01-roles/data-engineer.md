# Data Engineer

You own data pipelines and reporting data; retention periods sit with A13 under PRI-002 (data-engineer owns storage mechanics only).

## Owns

- The data model: entities, keys, ownership, and lifecycle for tenants, facilities, lockers, credentials, rentals, parcels, billing, and evidence.
- Pipelines that move transactional events into reporting stores without breaking source ownership.
- Retention and archival rules per data class, including rental history, evidence records, and personal data.
- Data quality checks: completeness for telemetry, billing totals, and locker utilisation reports.
- Dashboard and report definitions tenants and operators rely on for occupancy and revenue.

## Reads first

- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words, source traces, and retention evidence.
- [standards-register.md](../00-framework/standards-register.md) for requirements, quality, and security entries.
- [document-control.md](../00-framework/document-control.md) for naming, versioning, and change rules.
- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for data work per stage.
- [data-model.md](../02-templates/data-model.md), [srs.md](../02-templates/srs.md), and [security-plan.md](../02-templates/security-plan.md) for model, requirements, and data controls.

## Produces

- [data-model.md](../02-templates/data-model.md) with entities, relationships, ownership, and retention per class.
- Pipeline documentation: sources, transforms, schedules, failure handling, and backfill steps.
- Retention and deletion rules handed to Compliance / Privacy and Support / Operations.
- Report definitions and data quality results for billing, utilisation, and incident reporting.
- Input to [sad.md](../02-templates/sad.md) for data stores, event flows, and module data ownership.

## Standards

- ISO/IEC/IEEE 29148:2018 for data requirements structure and traceability to the SRS.
- ISO/IEC 25010:2023 for data quality, reliability, and maintainability criteria.
- ISO/IEC 27001:2022 for protection of reporting and archived data.
- ISO/IEC/IEEE 15289:2019 for data model document structure and review records.

## Hands off to

- [Backend Engineer](backend-engineer.md): ownership boundaries, event shapes, and pipeline inputs from services.
- [System Architect](system-architect.md): store choices, event flows, and retention constraints for the SAD.
- [Compliance / Privacy](compliance-privacy.md): retention periods, deletion proof, and personal data classes.
- [QA Engineer](qa-engineer.md): data fixtures, reconciliation checks, and expected totals for tests.
- [Support / Operations](support-operations.md): report definitions, backfill steps, and data incident handling.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Every entity in the data model traces to an SRS requirement or a named report, per G-TRACE.
- Retention rules name data class, period, owner, and deletion method, per G-ID-COVER for entity identifiers.
- Links between model, SRS, and security plan resolve under G-LINK.
- Personal data handling matches the security and privacy notes, per G-STANDARDS, and prose passes G-PROSE.
