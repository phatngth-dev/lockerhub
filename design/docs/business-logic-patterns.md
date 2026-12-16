---
id: DS-PATTERNS
title: Business-Logic Mockup Patterns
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

# Business-Logic Mockup Patterns

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed for pattern choices; Verified for tool runs in the export manifest. Writers rebuilt the LockSys design pack from scratch on 2026-12-15 in the taphoa-pos-dev3 modular layout. Writers inspected the sample design README, annotation schema, generator scripts, design-system board, and sell screen. Writers read no sample application code for this pattern pass.

## 1. Sample patterns adopted

| # | Sample pattern | LockSys adoption |
|---|---|---|
| 1 | One OpenPencil document with numbered pages, one theme per page | Numbered boards 00 to 11 with per-frame `.fig` sources, PNG/PDF exports, and one merged pack PDF |
| 2 | Tall design-system board: tokens, type, components, data, feedback, navigation, rhythm | Page 01 renders Material 3 on one board: adaptive web and API docs, large-screen kiosk, phone operator and recipient, shared seed tokens, state gallery, wording ladder |
| 3 | Dense operational screens with real business data | Boards carry parcel and command IDs, fee lines, custody actors, compartment states, and sync outcomes. Sample values carry Assumption labels. |
| 4 | State-named screen files | Frame files name the proven state: offline queue, expired credential pickup, jammed-door variant, replay rejection |
| 5 | Per-module and per-audience decks | Decks ship as merged subsets: business (cover, system, journeys, pricing, evidence), design (system, dashboard, kiosk), engineering (system, lockers, sync) |
| 6 | Mandatory annotations: module, stories, frame, business note, UI note; generator fails on gaps | `design/mockups/annotations.json` plus `gen_annotations.py --check` gate every exported PNG |
| 7 | Canvas discipline: 1440 desktop, 390 x 844 phone compositions | LockSys keeps 1440 wide boards (900/1100 tall, 1500 for the system board) and 390 x 844 phone frames |
| 8 | Behaviour decisions in a decisions document, never in file comments | Rulings live in `design/docs/` and handoffs. Frames carry rule chips (BR, INV, FR, CMD, EVT, SM labels) |
| 9 | Clickable prototype as a separate artifact plus prototype map export | CLI 0.18.0 exposes no frame-navigation tool, so `design/prototype/README-boards.md` carries step order. Writers claim no clickable prototype. |
| 10 | Whole-document PDF plus per-screen PNGs with generated names | Merged `locksys-design-pack.pdf` (36 pages) plus per-frame PNG/PDF files from the builder |

## 2. System-design mapping (owner direction 2026-12-15)

| Surface | System design | Why it fits |
|---|---|---|
| Office web | Material 3 adaptive | Dense tables, navigation rail, tenant switching, and dialog-heavy administration match M3 adaptive patterns |
| Operator and recipient phone | Material 3 phone | Touch-first tasks, offline queues, and step ladders match M3 cards, sheets, and steppers |
| Kiosk | Material 3 large-screen | Walk-up linear pane flow, 48dp targets, tonal surface containers, high-contrast toggle, and pill actions suit unattended devices |
| CLI | Terminal conventions | Exit-code honesty and scriptable output suit engineers and integrators |
| Partner API docs | Material 3 web (future surface) | One web dialect for operator-facing documentation |

Material 3 runs on every interactive surface: adaptive on office web and API docs, large-screen on kiosk, and phone on operator and recipient. The earlier mixed-dialect mapping is superseded and recorded in the LockSys decision log. Sponsor confirmation of the channel set (DEC-P00-01) stays pending.

## 3. Production rules

1. Builder source is modular. Writers edit the owning module under `design/source/pages/pXX_*.py` or shared `helpers.py` / `kit.py`, never an exported `.fig` by hand. `design/source/main.py` records build order.
2. Exact-size verification. Writers run `get_page_tree` per frame and confirm one root at the declared size.
3. Rendered inspection. Writers view every exported PNG. Overflow, stacked text, and clipped footers fail the frame.
4. Annotation gate. Writers add the `annotations.json` entry with the export and run `gen_annotations.py --check`.
5. Honest states only. Frames render the strongest evidence wording the business rule allows. Unknown values stay Unknown on canvas.
