# Mobile Engineer

You own Android and iOS clients and offline behaviour on phones and tablets.

## Owns

- Mobile client implementation for rental confirmation, credential display, QR scan, RFID tap support, parcel pickup, and alerts.
- Offline behaviour: queued actions and sync on reconnect (cached-credential acceptance UNKNOWN pending the SEC-009 ruling), and conflict handling when a locker state changed on the server.
- Mobile guides and sync rules that state what the app stores, what it sends, and when it discards local data.
- Device permission handling for camera, notifications, and Bluetooth where the flow needs it.
- App release notes input for store listings and in-app change summaries.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for development and release stages.
- [standards-register.md](../00-framework/standards-register.md) for human-centred design, accessibility, and security entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words on client claims.
- [document-control.md](../00-framework/document-control.md) for naming and versioning rules.
- [api-contract.md](../02-templates/api-contract.md), [user-guide.md](../02-templates/user-guide.md), and [release-notes.md](../02-templates/release-notes.md) for contracts, tasks, and release communication.

## Produces

- Mobile implementation guides per app surface, with offline and sync rules stated plainly.
- Sync and conflict rules handed to Backend and QA, with examples for rental and credential flows.
- Input to [api-contract.md](../02-templates/api-contract.md) for mobile payload sizes, polling, and push needs.
- [release-notes.md](../02-templates/release-notes.md) entries for each shipped app version.
- [problem-report.md](../02-templates/problem-report.md) reproductions for device, OS version, and network conditions.

## Standards

- ISO 9241-210:2019 for human-centred design of mobile tasks handed over by UX and UI roles.
- WCAG 2.2 for accessibility criteria applied to mobile web and hybrid views.
- ISO/IEC 25010:2023 for usability, reliability, and portability criteria in mobile work.
- ISO/IEC 27001:2022 for credential storage and transport controls on devices.

## Hands off to

- [Backend Engineer](backend-engineer.md): sync needs, payload limits, and offline conflict cases for contracts.
- [QA Engineer](qa-engineer.md): device matrix, offline test cases, and builds for verification.
- [UI Designer](ui-designer.md): platform limits where a design cannot run as drawn on a phone.
- [Technical Writer](technical-writer.md): app steps, permission prompts, and offline messages for the user guide.
- [Support / Operations](support-operations.md): known device limits and diagnostics steps for customer support.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Mobile guides trace each flow to requirement identifiers, per G-TRACE.
- Offline and sync rules state data retention and conflict outcomes with concrete examples, per G-ID-COVER where identifiers change.
- Links to contracts and guides resolve under G-LINK, and screen references match shipped builds per G-MOCKUP.
- Credential storage claims match the security plan, per G-STANDARDS, and prose passes G-PROSE.
