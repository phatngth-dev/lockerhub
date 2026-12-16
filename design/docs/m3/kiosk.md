---
id: DS-M3-KIOSK
title: Material 3 Kiosk Screen Details
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A0-documentation-architect
  - A3-product-business-analyst
source_baseline:
  repository_commit: "93cfea0"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - WCAG 2.2
  - ISO 9241-210:2019
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Material 3 Kiosk Screen Details

Owner: A8-frontend-accessibility-architect. Status: Proposed. The kiosk is a Material 3 large-screen surface. It uses large panes, 24 to 28dp cards, pill filled and tonal buttons, text-labelled chips, and tonal surface containers. It does not use a navigation rail or bottom navigation bar because a walk-up task is linear. LockSys-owned panes and vendor-supplied hardware UI stay labelled separately.

Shared kiosk rules: 48dp minimum target on every action; one primary filled action per pane; high-contrast toggle in the top header; session timer visible near the header; text status for every state; supported help action persists; no credential value stays on screen after privacy clear.

Exhaustive module relevance, session lifecycle, service flow steps, device signals, failure branches, and vendor evidence rules live in [kiosk-modules.md](kiosk-modules.md). Deliverable file packages live in [package-manifest.md](package-manifest.md).

| Screen ID and name | Frame | M3 layout and components | States and rules |
|---|---|---|---|
| SCR-KIOSK-001 Attract, service choice, and accessibility entry | Frame 25 | Full-screen surface with three large filled or tonal cards for Rent a locker, Deposit a parcel, Pick up a parcel; high-contrast toggle and language chips in top header; audio activation tonal button | LDG; ERR banner; OFF device unavailable banner with text; no credential value shown |
| SCR-KIOSK-002 PIN credential entry | Frame 22 | Two-pane layout: left status pane with masked PIN dots on primary-container card; right 3 by 4 keypad of 48dp plus tonal keys and filled Enter key; Clear uses outlined style | LDG validating; ERR wrong PIN text and remaining attempts; DEN; EXP locked credential; OFF denial banner; digits never spoken |
| SCR-KIOSK-003 QR, RFID, and guest credential entry | Frame 26 | Left pane card names the method; right pane shows large QR scan frame or RFID tap target card; guest scope shown in tonal card; text instruction beside every target | LDG; ERR; DEN; EXP; guest scope names one compartment; host notified state in text |
| SCR-KIOSK-004 Rental locker choice and payment | Frame 07 locker pane pattern | Two-pane layout: size and duration cards or segmented chips on left; summary card on right with price, term, and compartment; filled Continue and tonal Back | LDG; ERR; DEN no matching compartment; PART pending payment card; OFF warning banner |
| SCR-KIOSK-005 Parcel deposit at kiosk | Frame 27 | Four-step linear cards: step indicator chips, assignment result card, named compartment card, and filled Confirm placement action | LDG; ERR; OFF banner; PART steps list completed and waiting states; ladder wording follows SCR-OPS-004 |
| SCR-KIOSK-006 Parcel pickup at kiosk | Frame 27 | Step cards for credential, named compartment, door observed, and close-empty confirmation; filled Continue and tonal Report fault | LDG; ERR; DEN; EXP; OFF denial card; PART progress ladder never claims completion before empty report |
| SCR-KIOSK-007 IT asset checkout | Frame 28 | Auth card, asset offer card with identity and battery text, filled Accept and tonal Wait action; wait state card names queue position or Unknown | LDG; ERR; DEN; OFF fail-closed banner; PART wait and offer states kept distinct |
| SCR-KIOSK-008 IT asset check-in and condition | Frame 28 | Compartment instruction card, condition checklist chips, filled Confirm return and tonal Report fault | LDG; ERR; DEN condition fault holds loan; OFF banner; PART completed and failed checks |
| SCR-KIOSK-009 Evidence deposit and access at kiosk | Frame 29 | Clearance result banner, compartment card, custody event confirmation card, filled Confirm placement and tonal Report tamper | LDG; ERR; DEN 403 card with no custody content; OFF denial; PART custody event waits for hardware confirmation |
| SCR-KIOSK-010 Rental access during term | Frame 07/22 access pattern | Named compartment card, term status chip, filled Open compartment and tonal Report fault | LDG; ERR; DEN; EXP expired rental card; OFF denial banner |
| SCR-KIOSK-011 Timeout, privacy clear, and offline denial | Frame 30 pattern | Full-screen overlay card on surface-container-highest; countdown text; filled More time and tonal End session; privacy clear statement | EXP session timeout; OFF denial; DEN; overlay clears credential text and returns to attract screen |
| SCR-KIOSK-012 Kiosk PIN lockout | Frame 22 | Primary-container lockout card above keypad; locked state chip; filled Return to start after lockout; tonal Get help | Wrong PIN, locked with countdown text, wipe on timeout; BR-15 and SEC-007 wording; 48dp keys and no PIN digits in text |

## Traceability

Screen IDs, requirements, and states match [screen-inventory.md](../screen-inventory.md). Material 3 breakpoints and large-screen navigation rules match [design-system.md](../design-system.md). Frames 07, 22, and 25 to 30 render Material 3 large-screen kiosk layouts with the shared Material 3 token and component rules. Writers mark every row Proposed and claim no approval, hardware validation, or accessibility compliance.
