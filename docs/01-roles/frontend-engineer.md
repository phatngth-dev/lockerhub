# Frontend Engineer

You own web and kiosk client implementation and its implementation notes.

## Owns

- Web tenant admin and facility clients: locker maps, rental oversight, billing views, and maintenance boards.
- Kiosk client behaviour: rental flow, payment step, credential entry, and offline and error states at the locker bank. Frontend owns LockSys-specified screens; kiosk service and vendor areas stay UNKNOWN per device profile (see SUP-BOUNDARY).
- Component map from DESIGN.md tokens to built components, with state rules per component.
- Client handling of API contracts, error codes, and empty or unavailable locker states.
- Accessibility implementation on every screen you ship.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for development and verification stages.
- [standards-register.md](../00-framework/standards-register.md) for accessibility and quality entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words on implementation claims.
- [document-control.md](../00-framework/document-control.md) for naming and review rules.
- [api-contract.md](../02-templates/api-contract.md), [sad.md](../02-templates/sad.md), and [user-guide.md](../02-templates/user-guide.md) for contracts, views, and task language.

## Produces

- UI implementation notes that map each screen to requirements, components, and API endpoints.
- Component map and kiosk behaviour notes, including offline, session timeout, and payment failure paths.
- Defect fixes and [problem-report.md](../02-templates/problem-report.md) responses for client defects.
- Client input to [api-contract.md](../02-templates/api-contract.md) where a screen needs a field or state the contract lacks.
- Accessibility check results per screen for the Compliance / Privacy role.

## Standards

- WCAG 2.2 for accessibility of web and kiosk interfaces you build.
- ISO 9241-210:2019 for human-centred design decisions handed to you by UX and UI roles.
- ISO/IEC 25010:2023 for usability, reliability, and compatibility criteria in client work.
- ISO/IEC/IEEE 29148:2018 for tracing screens back to requirements.

## Hands off to

- [Backend Engineer](backend-engineer.md): contract gaps, error handling needs, and screen state requirements.
- [QA Engineer](qa-engineer.md): testable builds, known limits, and defect fixes for test plans.
- [UI Designer](ui-designer.md): implementation limits and token gaps where a screen cannot follow the design.
- [Technical Writer](technical-writer.md): implemented screen names, states, and help text for guides.
- [Mobile Engineer](mobile-engineer.md): shared component patterns and state rules reused on mobile web views.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Each screen notes the requirement identifiers it implements, per G-TRACE.
- Contract links and component references resolve under G-LINK, and no screen claims a feature the API cannot support.
- Accessibility checks pass WCAG 2.2 criteria you list per screen, per G-STANDARDS.
- Mockup-to-build differences sit in the notes with reasons, per G-MOCKUP, and prose passes G-PROSE.
