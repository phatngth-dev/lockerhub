---
id: DS-M3-REC
title: Material 3 Recipient Screen Details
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

# Material 3 Recipient Screen Details

Owner: A8-frontend-accessibility-architect. Status: Proposed. The recipient surface is a Material 3 phone PWA at 390 x 844dp. It uses a top app bar, bottom navigation bar with five destinations at most, stacked cards, segmented buttons for duration or options, filter chips, banners for expired or overdue states, and filled primary actions. Credential values stay behind the wallet gate. Every price, locker identity, and expiry stays visible in text at 200 percent font scaling.

| Screen ID and name | Frame | M3 layout and components | States and rules |
|---|---|---|---|
| SCR-REC-001 Account activation and MFA enrolment | No rendered frame; spec | Onboarding card stack; outlined identity fields; tonal MFA method chips; filled Activate button | LDG; ERR field error; EXP expired link banner; DEN |
| SCR-REC-002 Rental request | Frame 08 pattern | Option cards and segmented buttons for size, duration, and charging need; price summary card; filled Continue; tonal Compare chips | LDG; ERR; DEN no matching compartment card; OFF banner |
| SCR-REC-003 Rental payment and subscription bind | Frame 08 payment pattern | Summary card; provider boundary action button; pending payment card; tonal Retry payment | LDG; ERR; PART assignment waits pending payment; EXP session dialog |
| SCR-REC-004 Rental confirmation and credential wallet | Frame 06 credential pattern | Confirmation card; credential wallet card with QR and masked PIN behind reveal action; tonal Save or print passport action | LDG; ERR; EXP; reveal and hide states label the action in text |
| SCR-REC-005 Active rental, notices, and extension | No rendered frame; spec | Rental card with term and metering rows; notice cards; filled Extend rental; tonal Open credential | LDG; ERR; EXP; STL banner |
| SCR-REC-006 Parcel pickup notice and credential | Frame 06 | Top app bar; expired banner when relevant; parcel and locker detail card; support steps card; filled Contact support and tonal Request new credential | LDG; ERR; EXP credential expired; DEN; no credential value before wallet gate |
| SCR-REC-007 Pickup status ladder | Frame 06 pattern | Progress card with text step rows from credential accepted to pickup recorded; filled Continue and tonal Report fault | LDG; ERR; DEN; EXP; PART; pickup completes only on door-closed plus empty evidence |
| SCR-REC-008 IT asset loan confirmation | No rendered frame; spec | Loan confirmation card with asset, period, and return instruction; filled Acknowledge loan; tonal View reminder | LDG; ERR; EXP overdue banner; text only, no unexplained icon |
| SCR-REC-009 Return, expiry, and overdue notices | Frame 06 expired pattern | Notice card with type chip and deadline text; filled Open record; tonal Extend where allowed; blurred support action | LDG; ERR; EXP; overdue wording stays explicit |
| SCR-REC-010 Report damage and lost credential | No rendered frame; spec | Report type cards or chips; linked record card; outlined details field; filled Submit report; tonal Request revocation | LDG; ERR; PART case opens while disposition stays with ACT-12 and ACT-03 |
| SCR-REC-011 History and receipts | No rendered frame; spec | Lifecycle filter chips; record list cards with outcome text; filled Open record; tonal Filter action | LDG; EMP; ERR; DEN |
| SCR-REC-012 Pickup door-failed variant | Frame 21 | Error-container banner; evidence card with credential, command, door, and parcel rows; recovery steps card; filled Contact support and tonal Request new credential | Door failed, parcel stays inside, pickup incomplete; fresh credential plus technician clearance before retry |

## Traceability

Screen IDs and state codes match [screen-inventory.md](../screen-inventory.md). Frames 06, 08, and 21 use Material 3 phone components. Writers mark every row Proposed and claim no approval or built interface.
