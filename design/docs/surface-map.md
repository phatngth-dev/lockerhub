---
id: DS-SURFACE
title: LockSys Product Surface Map
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A0-documentation-architect
  - A12-security-architect
source_baseline:
  repository_commit: "93cfea0"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Product Surface Map

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed. Writers rebuilt this map on 2026-12-15 and aligned every interactive surface to Material Design 3 per the recorded owner direction. The earlier mixed-dialect mapping is superseded and stays out of current design work. Sponsor approval of the v1 channel set stays pending (DEC-P00-01); writers target the Phase 02 recommendation (responsive web/PWA) and label native forms Proposed.

## Surfaces

| ID | Surface | Design system | Primary users | Connectivity | Owning modules | Phase 03 anchors |
|---|---|---|---|---|---|---|
| SURF-WEB | Office web portal | Material 3 adaptive: expanded or collapsed navigation rail, top app bar, cards, data tables, filter chips, dialogs, side sheets | Platform admin, tenant admin, site manager, finance, auditor | Online | MOD-01, 02, 10, 11, 13 | AGG tenant/facility, INV tenant isolation |
| SURF-OPS | Operator field app (PWA-first) | Material 3 phone: top app bar, bottom navigation bar, cards, stepper rows, filled and tonal buttons, state chips | Courier, technician, site manager | Offline-tolerant queue | MOD-03, 04, 05, 06, 08, 11 | SM-PARCEL, SM-KEY, SM-ITASSET, CMD/EVT |
| SURF-REC | Recipient experience (web/PWA) | Material 3 phone: top app bar, bottom navigation bar, cards, segmented buttons, filter chips, banner states | End user, renter | Online with offline-tolerant reads | MOD-05, 09, 04 | SM-PARCEL, SM-RENTAL, SM-CRED |
| SURF-KIOSK | Locker kiosk self-service | Material 3 large-screen: large panes, 24 to 28dp cards, pill filled and tonal buttons, text chips, 48dp minimum targets, high-contrast toggle | Walk-up customer, employee | Online validation; offline rules Unknown (fail-closed default) | MOD-04, 02 device leg | SM-DOOR, SM-CRED, PHY-RULE-1 |
| SURF-CLI | Operator CLI | Terminal conventions: text help, status words, exit codes, machine-readable output | Platform engineer, integrator, support | Online only | MOD-01, 02, 14 | CMD catalogue, exit codes |
| SURF-API | Partner/public API and device gateway | Material 3 web documentation surface: navigation rail, app bar, cards, code blocks, callouts, tables | Integrators, controllers, gateways | Online (device leg intermittent) | MOD-14, 02 device leg | EVT catalogue, MQTT topics Proposed |

## Cross-surface rules

- One Material 3 system across office web, kiosk, operator, recipient, and API documentation surfaces. Writers never reintroduce a second GUI dialect. CLI stays terminal text only.
- Role pairings come from Material 3 system roles: primary with on-primary, surface-container levels with on-surface, error-container with on-error-container, and outline for important boundaries.
- Shape and elevation stay consistent: 16dp cards and banners, 24 to 28dp dialogs and kiosk panes, pill buttons and chips, tonal surface steps before shadow.
- Touch targets measure at least 48 by 48dp on kiosk, phone, and touch-capable surfaces. Office pointer rows keep at least 24 CSS pixels and prefer 48px where rows are touch-capable.
- Tenant context stays visible on every web and phone screen after the first tenant selection. Tenant switching writes an audit event.
- Physical wording ladder governs every unlock screen on every surface: credential accepted, command submitted, acknowledged, door observed, item retrieved. Writers render only the strongest observed step.
- Kiosk screens label LockSys-owned versus vendor-supplied interface areas. Vendor hardware capability stays Unknown per model until a device profile record states it.
- CLI authority never exceeds web authority. CLI commands carry the same tenant scoping, dry-run, and audit duties as the partner API.
