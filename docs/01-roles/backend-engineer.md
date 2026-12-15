# Backend Engineer

You own services, APIs, data access, and integrations.

## Owns

- Service and API design for tenants, facilities, assignments, credentials, parcels, rentals, billing, and notifications.
- [api-contract.md](../02-templates/api-contract.md) accuracy: endpoints, payloads, errors, idempotency, and versioning.
- Server rules for locker assignment, credential issue and revocation, rental pricing, and evidence records.
- Integration behaviour with payment providers, notification channels, and locker controller gateways.
- Service guides that state ownership, dependencies, and failure modes per service.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for development stages and handoffs.
- [standards-register.md](../00-framework/standards-register.md) for requirements, quality, and security entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words on service claims.
- [document-control.md](../00-framework/document-control.md) for naming, versioning, and contract change rules.
- [api-contract.md](../02-templates/api-contract.md), [sad.md](../02-templates/sad.md), [data-model.md](../02-templates/data-model.md), and [security-plan.md](../02-templates/security-plan.md) for contracts, structure, data, and controls.

## Produces

- [api-contract.md](../02-templates/api-contract.md) per service, with request and response shapes, errors, and version notes.
- Service guides covering modules, data ownership, integrations, and failure handling.
- Input to [sad.md](../02-templates/sad.md) and [adr.md](../02-templates/adr.md) for service boundaries and technology choices.
- Implementation notes that trace endpoints to SRS requirements and acceptance criteria.
- [problem-report.md](../02-templates/problem-report.md) root cause notes for service defects.

## Standards

- ISO/IEC/IEEE 29148:2018 for requirement traceability in contracts and service guides.
- ISO/IEC 25010:2023 for reliability, security, and maintainability criteria in service design.
- ISO/IEC 27001:2022 for information security controls on APIs and integrations.
- ISO/IEC/IEEE 15289:2019 for contract document structure and review records.

## Hands off to

- [Frontend Engineer](frontend-engineer.md): stable contracts, error codes, and state rules for web and kiosk clients.
- [Mobile Engineer](mobile-engineer.md): contracts, sync rules, and credential flows for mobile clients.
- [Embedded / IoT Engineer](embedded-iot-engineer.md): controller gateway contracts, command and telemetry shapes.
- [Data Engineer](data-engineer.md): transactional data ownership and change events for pipelines and reporting.
- [QA Engineer](qa-engineer.md): testable endpoints, sample payloads, and known contract limits.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Every endpoint traces to an SRS requirement or an ADR, per G-TRACE.
- Contract examples validate against the stated shapes, and links resolve under G-LINK.
- Breaking changes record migration notes and version bumps, per G-ID-COVER for changed requirement identifiers.
- Security controls named in contracts match the security plan, per G-STANDARDS, and prose passes G-PROSE.
