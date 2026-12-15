
= LockSys Product Surface Map

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: DS-SURFACE - owner: A8-frontend-accessibility-architect - status: draft - evidence status: proposed_]]

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed. Writers rebuilt this map from scratch on the fork branch per owner direction (2026-12-15): Material 3 for web, Fluent 2 for the kiosk app, and matched design systems for the remaining surfaces. This mapping supersedes the Phase 05 mapping (Fluent office web, Material phone) inside the new `design/` tree. The Phase 05 documents on `main` stay as historical records. Sponsor approval of the v1 channel set stays pending (DEC-P00-01); writers target the Phase 02 recommendation (responsive web/PWA) and label native forms Proposed.

== Surfaces

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Surface*], [*Design system*], [*Primary users*], [*Connectivity*], [*Owning modules*], [*Phase 03 anchors*]), [SURF-WEB], [Office web portal], [Material 3 adaptive: navigation rail, app bar, cards, data tables, dialogs], [Platform admin, tenant admin, site manager, finance, auditor], [Online], [MOD-01, 02, 10, 11, 13], [AGG tenant/facility, INV tenant isolation], [SURF-OPS], [Operator field app (PWA-first)], [Material 3 phone: cards, stepper, bottom actions, sheets], [Courier, technician, site manager], [Offline-tolerant queue], [MOD-03, 04, 05, 06, 08, 11], [SM-PARCEL, SM-KEY, SM-ITASSET, CMD/EVT], [SURF-REC], [Recipient experience (web/PWA)], [Material 3 phone: simple linear flow, large targets], [End user, renter], [Online with offline-tolerant reads], [MOD-05, 09, 04], [SM-PARCEL, SM-RENTAL, SM-CRED], [SURF-KIOSK], [Locker kiosk self-service], [Fluent 2: large touch targets, high contrast, square corners, linear steps], [Walk-up customer, employee], [Online validation; offline rules Unknown (fail-closed default)], [MOD-04, 02 device leg], [SM-DOOR, SM-CRED, PHY-RULE-1], [SURF-CLI], [Operator CLI], [Terminal conventions (legacy frames in docs/mockup)], [Platform engineer, integrator, support], [Online only], [MOD-01, 02, 14], [CMD catalogue, exit codes], [SURF-API], [Partner/public API and device gateway], [Material 3 web documentation surface (future)], [Integrators, controllers, gateways], [Online (device leg intermittent)], [MOD-14, 02 device leg], [EVT catalogue, MQTT topics Proposed])]]

== Cross-surface rules

- One dialect per screen. Writers never mix Material and Fluent controls on one screen. The shared token layer (seed blue, semantic colour roles, type scale, spacing) carries brand identity across dialects.
- Tenant context stays visible on every web and phone screen after the first tenant selection. Tenant switching writes an audit event.
- Physical wording ladder governs every unlock screen on every surface: credential accepted, command submitted, acknowledged, door observed, item retrieved. Writers render only the strongest observed step.
- Kiosk screens label LockSys-owned versus vendor-supplied interface areas. Vendor hardware capability stays Unknown per model until a device profile record states it.
- CLI authority never exceeds web authority. CLI commands carry the same tenant scoping, dry-run, and audit duties as the partner API.
