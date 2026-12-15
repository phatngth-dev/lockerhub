---
id: DS-SCREENS
title: LockSys Screen Inventory
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A4-requirements-engineer
  - A0-documentation-architect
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

# LockSys Screen Inventory

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed. Each row names the frame file under `design/mockups/screens/`, the design system, the Phase 03 records the screen renders, and the states the screen must ship. Writers trace every screen to Phase 04 requirement families by label.

| Screen ID | Frame file | Surface and system | Primary role | Task | States shipped | Phase 03 traces | Requirements |
|---|---|---|---|---|---|---|---|
| SCR-WEB-DASH | 02-web-dashboard.png | Office web, M3 adaptive | Site manager | Monitor exceptions and occupancy | Loading, empty queue, live | EX-03, EX-06, PROC-11 | FR ops family, SEC-001.. |
| SCR-WEB-LOCK | 03-web-lockers-assignment.png | Office web, M3 adaptive | Tenant admin, operator | Assign a compartment under five checks | Reserved, fault, maintenance exclusion | SM-ASSIGN, BR-01, INV-02 | FR-017, KPI-03 |
| SCR-OPS-DEPO | 04-operator-deposit.png | Operator PWA, M3 phone | Courier | Deposit with evidence ladder | Waiting, jammed-door variant | SM-PARCEL, PHY-RULE-1, CMD-8841 sample | FR deposit family |
| SCR-OPS-OFFL | 05-operator-offline-sync.png | Operator PWA, M3 phone | Courier, technician | Work offline, sync on reconnect | Offline, queued, reconnecting | EX-07, CMD/EVT dedup rules | SEC offline rows |
| SCR-REC-PICK | 06-recipient-pickup.png | Recipient web/PWA, M3 phone | End user | Recover from expired credential, then pick up | Expired, support path, complete | SM-PARCEL, SM-CRED, BR-15 | FR pickup family |
| SCR-KIOSK-FLOW | 07-kiosk-fluent-flow.png | Kiosk, Fluent 2 | Walk-up customer | Authenticate and open the named locker | Welcome, authenticate, door observed, done, timeout | SM-DOOR, SM-CRED, EX-03 | SEC auth rows, SAF rows |
| SCR-REC-PRICE | 08-rental-pricing.png | Recipient/operator, M3 phone | Renter, finance | Review metered charges before payment | Active, overdue line, tension warning | SM-RENTAL, BR-24, PROC-12 | KPI-09, FR billing family |
| SCR-WEB-EVID | 09-evidence-chain.png | Office web, M3 adaptive | Evidence officer, auditor | Build and export the custody chain | Hold active, disposal blocked | SM-EVIDENCE, BR-21, INV legal hold | FR-041, SEC audit rows |
| SCR-SYS-MAP | 10-system-design.png | Board (all surfaces) | Architect, engineer | Read surface-to-aggregate-to-device mapping | n/a (reference board) | AGG-01..13, INV-01..35 | SYS family |
| SCR-UJ-LANES | 11-journeys.png | Board (all surfaces) | BA, designer, engineer | Read five journeys over PROC lanes | n/a (reference board) | PROC-01..13, UJ-01..05 | NEED/SR families |
| SCR-DS-BOARD | 01-design-system.png | Board (all surfaces) | Designer, engineer | Fix tokens, components, states, wording | State gallery specimens | BR-19 wording rule | A11Y family |
| SCR-COVER | 00-cover.png | Board (all surfaces) | All readers | Open the pack and read the index | n/a | n/a | n/a |

Later screens (inventory only until Phase 06): tenant onboarding wizard, facility hierarchy editor, credential registry and revocation console, maintenance work-order detail, billing invoice detail, audit search, API key and webhook management, CLI reference screens. Writers add frames for these in the Phase 06 client work, never by renaming existing files.
