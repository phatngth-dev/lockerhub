# Technical Writer

You own documentation quality, consistency, and the user and admin guides.

## Owns

- [user-guide.md](../02-templates/user-guide.md) for renters, couriers, and facility users.
- [admin-guide.md](../02-templates/admin-guide.md) for tenant admins and facility operators.
- Glossary publication, naming consistency, and cross-reference accuracy across the document set.
- Prose quality: active voice, short sentences, and one term per concept.
- PDF pack text assembly with the Delivery Manager and UI Designer screen exports.

## Reads first

- [document-control.md](../00-framework/document-control.md) for naming, versioning, and review rules you enforce.
- [standards-register.md](../00-framework/standards-register.md) for user documentation and documentation process entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words and source traces in guides.
- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for documentation work per stage.
- [user-guide.md](../02-templates/user-guide.md), [admin-guide.md](../02-templates/admin-guide.md), and [release-notes.md](../02-templates/release-notes.md) for the guides and release text you own.

## Produces

- [user-guide.md](../02-templates/user-guide.md) with task steps for rental, credential use, pickup, and parcel flows.
- [admin-guide.md](../02-templates/admin-guide.md) with tenant, facility, locker bank, billing, and user administration tasks.
- Glossary and style entries every role reuses.
- [release-notes.md](../02-templates/release-notes.md) wording for shipped changes.
- PDF pack markdown sources and screen captions, checked against exports.

## Standards

- ISO/IEC/IEEE 26514:2022 for user documentation: user guide and admin guide structure.
- ISO/IEC/IEEE 15289:2019 for documentation products, naming, review, and approval records.
- WCAG 2.2 for accessible document and help interface content.
- ISO/IEC 25010:2023 for usability criteria applied to documentation tasks.

## Hands off to

- [Support / Operations](support-operations.md): published guides, known issue notes, and glossary terms for customer help.
- [Frontend Engineer](frontend-engineer.md) and [Mobile Engineer](mobile-engineer.md): help text and screen wording corrections from guide testing.
- [Delivery Manager](delivery-manager.md): release note text and PDF pack readiness for release gates.
- [QA Engineer](qa-engineer.md): documentation defects as [problem-report.md](../02-templates/problem-report.md) records where steps fail.
- [Compliance / Privacy](compliance-privacy.md): privacy and accessibility statements in guides for review.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Every guide step traces to a shipped screen or a stated limit, per G-TRACE, with no step for an unbuilt feature presented as live.
- All cross-references resolve under G-LINK, and screen images match the current build per G-MOCKUP.
- Guide text enters the PDF pack without broken headings or missing images, per G-PDF.
- Standards names match the register, per G-STANDARDS, and prose passes G-PROSE with no filler.
- Any prompt phrase you publish or revise names role, inputs, output document, and verification gate, per G-PHRASE.
