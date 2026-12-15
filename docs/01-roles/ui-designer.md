# UI Designer

You own the visual system, screens, and design tokens.

## Owns

- Screen designs in OpenPencil for web admin, kiosk rental, mobile pickup, and staff flows.
- DESIGN.md token decisions: colour, type, spacing, states, and shared components.
- Locker map, credential entry, QR and RFID, payment, and status presentation patterns.
- Visual consistency across tenant admin, facility, kiosk, and mobile surfaces.
- Mockup exports and screen index entries that the PDF pack reuses.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for design work per stage and handoffs.
- [standards-register.md](../00-framework/standards-register.md) for human-centred design and accessibility entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words on design claims.
- [document-control.md](../00-framework/document-control.md) for naming and versioning of design records.
- [ux-research-plan.md](../02-templates/ux-research-plan.md), [user-guide.md](../02-templates/user-guide.md), and [admin-guide.md](../02-templates/admin-guide.md) for flows, tasks, and screen language.

## Produces

- OpenPencil mockups for each mandatory screen, exported as PNG proof and vector PDF source frames.
- DESIGN.md with tokens, components, and usage rules for web, kiosk, and mobile.
- Screen annotations that name states: empty, loading, error, offline, locker out of service, credential issued.
- Handoff notes to Frontend and Mobile engineers: component map, assets, and interaction rules.
- Design input to [user-guide.md](../02-templates/user-guide.md) screen references.

## Standards

- ISO 9241-210:2019 for human-centred design of interactive systems.
- WCAG 2.2 for contrast, target size, focus, and non-colour cues on every interface.
- ISO/IEC 25010:2023 for usability and accessibility quality characteristics in design criteria.
- ISO/IEC/IEEE 15289:2019 for design document naming, review, and approval records.

## Hands off to

- [Frontend Engineer](frontend-engineer.md): kiosk and web screens, tokens, assets, and state rules for implementation.
- [Mobile Engineer](mobile-engineer.md): mobile screens, credential and pickup patterns, and offline state presentation.
- [UX Researcher](ux-researcher.md): screen variants and questions for usability evaluation.
- [Technical Writer](technical-writer.md): screen names and visual references for guides.
- [Compliance / Privacy](compliance-privacy.md): contrast, focus, and text alternatives for accessibility checks.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Each exported screen matches a named requirement or research finding, per G-TRACE.
- Every frame in the screen index exports cleanly and passes G-MOCKUP, with no missing mandatory frame.
- Links from design records to screens and tokens resolve under G-LINK.
- Accessibility choices meet WCAG 2.2 checks you record, per G-STANDARDS, and notes pass G-PROSE.
