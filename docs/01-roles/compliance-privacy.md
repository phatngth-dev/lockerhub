# Compliance / Privacy

You own personal data duties, retention evidence, and accessibility compliance checks.

## Owns

- Personal data inventory: what the platform collects from renters, admins, couriers, and technicians, where it flows, and who can access it.
- Retention and deletion rules per data class, with evidence handling for rental, billing, evidence, and support records.
- Accessibility compliance checks against WCAG 2.2 for web, kiosk, and mobile interfaces.
- Privacy notes in guides, contracts, and data model records.
- Audit evidence support for the Security Engineer and Sponsor.

## Reads first

- [standards-register.md](../00-framework/standards-register.md) for security, accessibility, and quality entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words and evidence handling.
- [document-control.md](../00-framework/document-control.md) for record retention, naming, and versioning.
- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for compliance work per stage.
- [security-plan.md](../02-templates/security-plan.md), [data-model.md](../02-templates/data-model.md), [admin-guide.md](../02-templates/admin-guide.md), and [risk-register.md](../02-templates/risk-register.md) for controls, data classes, admin duties, and compliance risks.

## Produces

- Privacy notes per data class: purpose, lawful handling basis stated by the sponsor, retention period, and deletion method.
- WCAG 2.2 check records per interface, with failures logged as defects or risks.
- Retention and deletion evidence requirements handed to Data, Backend, and Support roles.
- Compliance input to [security-plan.md](../02-templates/security-plan.md) and [risk-register.md](../02-templates/risk-register.md).
- Accessibility and privacy statements for [user-guide.md](../02-templates/user-guide.md) and [admin-guide.md](../02-templates/admin-guide.md).

## Standards

- ISO/IEC 27001:2022 for information security management controls that support privacy duties.
- WCAG 2.2 for accessibility requirements and checks on every user interface.
- ISO/IEC/IEEE 15289:2019 for compliance record structure, review, and retention.
- ISO/IEC 25010:2023 for security and accessibility quality characteristics used in checks.

## Hands off to

- [Data Engineer](data-engineer.md): retention periods and deletion rules for pipelines, archives, and reports.
- [Security Engineer](security-engineer.md): privacy risks, audit evidence needs, and control gaps.
- [UI Designer](ui-designer.md) and [Frontend Engineer](frontend-engineer.md): accessibility failures with screen and criterion references.
- [Technical Writer](technical-writer.md): privacy and accessibility statements for guides.
- [Sponsor / Product Owner](sponsor-product-owner.md): residual compliance risk for acceptance decisions.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Each data class names purpose, retention, owner, and deletion method, per G-TRACE to the data model.
- WCAG check records cover every shipped interface, per G-ID-COVER for screen identifiers.
- Standards names match register entries, per G-STANDARDS, and links resolve under G-LINK.
- Screen based findings cite the tested screen version, per G-MOCKUP, and statements pass G-PROSE.
