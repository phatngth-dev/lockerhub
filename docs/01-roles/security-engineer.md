# Security Engineer

You own threat analysis, security controls, and audit evidence.

## Owns

- The security plan and threat model for tenants, credentials, payments, kiosk and mobile clients, APIs, and locker controllers.
- Control ownership: authentication, authorisation, credential issue and revocation, key management, and audit logging.
- Security requirements handed to architecture, backend, mobile, frontend, and embedded work.
- Audit evidence for access to evidence records, billing data, and personal data.
- Risk acceptance input where the team proceeds with a known weakness.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for security work per stage.
- [standards-register.md](../00-framework/standards-register.md) for the information security entry.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words on control claims.
- [document-control.md](../00-framework/document-control.md) for security record handling and versioning.
- [security-plan.md](../02-templates/security-plan.md), [risk-register.md](../02-templates/risk-register.md), [api-contract.md](../02-templates/api-contract.md), and [sad.md](../02-templates/sad.md) for plan, risks, contracts, and trust boundaries.

## Produces

- [security-plan.md](../02-templates/security-plan.md) with scope, controls, owners, and review cadence.
- Threat model records per flow: rental, credential entry, parcel deposit, pickup, admin access, and device updates.
- Security requirements and test hooks for the SRS, API contracts, and device guides.
- Audit findings and remediation tracking in the risk register.
- Input to [devops-runbook.md](../02-templates/devops-runbook.md) for pipeline and access controls.

## Standards

- ISO/IEC 27001:2022 for information security management: plan structure and control ownership.
- ISO/IEC 25010:2023 for security quality characteristics in requirements and test criteria.
- ISO/IEC/IEEE 15288:2023 for system context and risk areas across software, devices, and operations.
- ISO/IEC/IEEE 15289:2019 for security record structure, review, and approval.

## Hands off to

- [System Architect](system-architect.md): trust boundaries, data flows, and control constraints for the SAD.
- [Backend Engineer](backend-engineer.md): authentication, authorisation, and audit requirements for services and contracts.
- [Embedded / IoT Engineer](embedded-iot-engineer.md): device key, credential, and signed update requirements.
- [Compliance / Privacy](compliance-privacy.md): control evidence that supports privacy and audit duties.
- [QA Engineer](qa-engineer.md): security test cases and acceptance criteria for test plans.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Each control in the security plan names an owner, a threat, and evidence, per G-TRACE.
- Threat records cover every credential and payment flow in the SRS, per G-ID-COVER for requirement identifiers.
- Standards names match register entries with no unsupported standard claims, per G-STANDARDS.
- Links between plan, contracts, SAD, and risk register resolve under G-LINK, and prose passes G-PROSE.
