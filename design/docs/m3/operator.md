---
id: DS-M3-OPS
title: Material 3 Operator Screen Details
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

# Material 3 Operator Screen Details

Owner: A8-frontend-accessibility-architect. Status: Proposed. The operator surface is a Material 3 phone PWA at 390 x 844dp. It uses a top app bar, bottom navigation bar with three destinations, stacked cards, step rows, filled primary buttons in the lower reach zone, tonal recovery actions, state chips, and banners. Every target measures at least 48dp. Offline and stale states never claim success.

| Screen ID and name | Frame | M3 layout and components | States and rules |
|---|---|---|---|
| SCR-OPS-001 Task list and assigned site | No rendered frame; spec | Top app bar with site selector; bottom navigation bar; task cards with type and state chips; filled Open task button; tonal Refresh action | LDG skeleton cards; EMP card; ERR banner; OFF queued banner; STL card naming disconnect time |
| SCR-OPS-002 Scan or enter assignment code | Frame 04 pattern | Code field card with camera scan target and outlined manual field; filled Continue button; tonal Scan action | LDG; ERR field error beside input; DEN; OFF queued action with no success claim |
| SCR-OPS-003 Assignment result and door-open instruction | Frame 04 target card pattern | Compartment result card on primary-container; text identity and size class; filled Confirm assignment; tonal Reject to exception | LDG; ERR; DEN no matching compartment; OFF banner; identity named in text before any command |
| SCR-OPS-004 Deposit confirmation ladder | Frame 04 | Target compartment card; progress card with five step rows and text state chips; filled Confirm placement and tonal Report fault | LDG; ERR; OFF queued; PART; jam and timeout keep deposit unconfirmed; ladder stops at strongest observed evidence |
| SCR-OPS-005 Return-to-sender collection | No rendered frame; spec | Parcel and compartment card; scan field; filled Confirm collection; tonal Report fault | LDG; ERR; OFF queue banner; PART completes only on door-closed plus occupancy evidence |
| SCR-OPS-006 Offline queue | Frame 05 | Warning banner above queue card; queued item rows with correlation identity and queued chip; tonal Retry send, outlined View conflict, text Discard with reason | OFF; LDG sending; ERR; PART reconciliation required; queue sends no server acknowledgement claim |
| SCR-OPS-007 Work order execution and repair checklist | Frame 20 pattern | Work order card with checklist step rows; outlined reading fields; tonal Save step; filled Submit for verification | LDG; ERR; OFF; PART completed and pending steps listed in text |
| SCR-OPS-008 Inspection record capture | No rendered frame; spec | Compartment identity card; reading fields; outlined note field; tonal Attach photo only where tenant approves; filled Save inspection | LDG; ERR; OFF; PART saved locally versus submitted state kept distinct |
| SCR-OPS-009 Emergency opening request | No rendered frame; spec | Danger card on error-container; authorizer, second person, reason text, and time rows; filled Submit request; tonal Second person confirm | LDG; ERR; DEN; PART request submitted and second confirmation pending kept distinct |
| SCR-OPS-010 Notifications centre | Frame 19 | Top app bar; notification cards with type and action chips; preference card with switches; filled Open action; tonal Mark read | LDG; EMP; ERR; action-required state pairs colour with text; a sent notice proves no pickup |
| SCR-OPS-011 Deposit jammed-door variant | Frame 20 | Error-first layout: error-container banner, evidence card with compartment and command rows, tonal Contact support and outlined Open work order | Jammed, unconfirmed custody, PHY-RULE-1 wording; no completion claim before cleared reports |

## Traceability

Screen IDs and state codes match [screen-inventory.md](../screen-inventory.md). Frames 04, 05, 19, and 20 use Material 3 phone components. Writers mark every row Proposed and claim no approval or built interface.
