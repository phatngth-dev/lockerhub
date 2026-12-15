---
id: DS-SYSTEM
title: LockSys Design System
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A0-documentation-architect
  - A3-product-business-analyst
source_baseline:
  repository_commit: "93cfea0"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO 9241-210
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Design System

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed. The token source of truth stays `design/mockups/design-tokens.json` (seed blue #1E40AF and stated values). Page 01 of the design pack renders the board: system mapping, colour roles, type scale, state gallery, unlock wording ladder, annotation legend.

## Dialects

| Dialect | Surfaces | Signature patterns |
|---|---|---|
| Material 3 adaptive | Office web (SURF-WEB), API docs area | Navigation rail with pill active states, app bar, tonal cards, data lists, modal sheets, snackbar feedback |
| Material 3 phone | Operator and recipient (SURF-OPS, SURF-REC) | Top brand row, large title, stacked cards, full-width pill actions, steppers |
| Fluent 2 | Kiosk (SURF-KIOSK) | Dark welcome panel, large type (22px steps), square-corner panels, one action per screen, persistent help |
| Successor mapping | Web office, mobile, kiosk (`02-design-systems.md` §1) | Fluent 2 web office; Material 3 mobile/kiosk supersedes this dialects mapping for new work |
| Terminal | CLI (SURF-CLI) | Monospace output blocks, exit-code honesty, dry-run previews (legacy frames) |

## Shared token layer

- Colour: semantic roles only (primary, success, warning, error, surface, outline). Token pairs carry text. Colour never carries meaning alone; every severity chip also carries a text label.
- Type: display, title, body, and label scales as rendered on page 01. Product fonts follow the token dictionary at implementation.
- Rhythm: 8px grid. Touch targets meet 48dp on phone and kiosk surfaces and 24px minimum on desktop rows.
- Focus: visible outline on every interactive element in every state. The token dictionary value governs at implementation; frame focus strokes stay Assumption until theme files exist.
- Motion: instant state changes in mockups. Reduced-motion behaviour counts as a 2.2 AA candidate duty in the accessibility review.

## Business wording rules

- Unlock ladder: credential accepted, command submitted, acknowledged, door observed, item retrieved. Writers render only the strongest observed step (BR-19, PHY-RULE-1 from Phase 03).
- Offline states say Queued and name device storage. Queued sends no success claim (SEC offline rows, fail-closed default).
- Pricing screens label every sample rate as an Assumption next to its line. Open tensions (metering start) render as warning cards, never as silent choices.
- Custody screens name the holder and the evidence that moved custody. Assignment screens name the binding, never occupancy, before door evidence exists.
