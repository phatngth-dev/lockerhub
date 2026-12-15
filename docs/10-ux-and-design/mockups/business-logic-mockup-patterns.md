---
id: UX-BIZPAT
title: Business-Logic Mockup Patterns
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A0-documentation-architect
  - A3-product-business-analyst
source_baseline:
  repository_commit: "8d1f586"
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

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed for pattern choices; Verified for tool runs recorded in the export manifest addendum. Writers adapted the patterns below from the taphoa-pos-dev3 sample package (design/README.md, design/mockups/annotations.json, design/source builders) and applied them to LockSys business logic in the BIZ frame set. Writers inspected the sample design README, annotation schema, generator scripts, design-system board, and sell screen. Writers read no sample application code for this pattern pass.

## 1. Sample patterns adopted

| # | Sample pattern (taphoa-pos-dev3) | LockSys adoption |
|---|---|---|
| 1 | One OpenPencil document with numbered pages, one theme per page (43 pages, 101 artboards) | Business frames ship as a numbered BIZ set with per-frame `.fig` sources, PNGs, PDFs, and one merged PDF. A future consolidation merges pages into one document at Phase 06. |
| 2 | Tall design-system board page: tokens, type, components, data, feedback, navigation, rhythm on one canvas | BIZ-01 renders the same board for Fluent plus M3: colour roles with hex labels, type specimens, component and chip rows, spacing/radius rhythm, state gallery, annotation legend. |
| 3 | Dense operational screens with real business data (prices, stock counts, cart totals, sync chip, shift time) | BIZ frames carry parcel IDs, compartment states, fee lines, custody actors, and command IDs. Sample values carry Assumption labels where no source value exists. |
| 4 | State-named screen files (sell-scan-state, payment-cash-sheet, payment-success) | Frame files name the state they prove: deposit confirmation ladder, credential-expired pickup, offline queue, sync replay. Screen inventory keeps state columns per screen. |
| 5 | Per-module and per-audience decks (module-sell, module-pay, role decks for business/design/engineering/quality) | BIZ-02 to BIZ-05 each anchor one module decision (assignment, pricing, evidence, sync). Role decks stay future work; the annotation gate below carries the per-role reading path today. |
| 6 | Mandatory per-frame annotations: module, stories, frame ID, business note, UI note; generator fails on missing notes | `annotations.json` covers all nine Phase 05 plus business frames. `gen_annotations.py --check` fails on any exported PNG without an entry. |
| 7 | Canvas discipline: 1440 desktop boards, 390 x 844 phone compositions inside the same pack | LockSys keeps 1440 x 900 office boards and 390 x 844 phone frames. BIZ-01 extends height to 1500 for the tall board, following the sample licence for taller technical pages. |
| 8 | Behaviour decisions live in a decisions document, never in file comments | Pattern rulings live here and in Phase 05 documents. Frames carry rule chips (BR/INV/FR/CMD/EVT/SM labels), not prose comments. |
| 9 | Clickable HTML prototype as a separate artifact, plus an exported prototype map page | OpenPencil CLI 0.18.0 exposes no frame-navigation tool, so the board note in prototypes/ carries the step order. Writers claim no clickable prototype. |
| 10 | Whole-document merged PDF plus per-screen PNGs with generated filenames | Merged `business-logic-mockups.pdf` (5 pages) plus per-frame PNG/PDF files. Filenames generate from the builder; writers rename none by hand. |

## 2. LockSys business-logic patterns in the BIZ set

| Pattern | Frame | Business logic made visible | Governing records |
|---|---|---|---|
| Design-system board | BIZ-01 | Token pairs, type scale, component states, rhythm, state gallery, annotation legend | UX-DESIGN-TOKENS, CMP rows |
| Decision board with rejects | BIZ-02 | Five assignment checks in order; size, tenant, and maintenance rejects stay visible with reasons; priority order flagged Assumption | BR-01, INV-02, SM-ASSIGN, FR-017 |
| Pricing breakdown with open tension | BIZ-03 | Fee lines build base, uplift, and overdue into one total; metering-start tension (PROC-06 against BR-24) blocks charging until Finance Lead rules | BR-24, PROC-12, KPI-09 |
| Append-only chain timeline | BIZ-04 | Five custody events with actors; legal hold blocks disposal; disposal gate needs retention expiry plus hold release plus ACT-11 record | SM-EVIDENCE, BR-21, FR-041 |
| Offline replay board | BIZ-05 | Oldest-first queue, duplicate CMD rejected by idempotency key, expired CMD rejected with no actuation, discrepancies open for ACT-03 | CMD-01..09, EVT-01..12, EX-07, PHY-RULE-1 |

## 3. Software patterns for mockup production

Writers keep five production rules for every future frame:

1. Builder script is the source. Writers edit the `.py` builder, never an exported `.fig` by hand. Rebuilds stay reproducible from the seed document.
2. Exact-size verification. Writers run `get_page_tree` per frame and confirm one root at the declared size before export review.
3. Rendered inspection. Writers view every exported PNG. Overflow, stacked text, and clipped footers fail the frame regardless of tree checks.
4. Annotation gate. Writers add the `annotations.json` entry in the same commit as the export and run `gen_annotations.py --check`.
5. Honest states only. Frames render the strongest evidence wording the business rule allows. Sample values carry Assumption labels. Unknown values stay Unknown on canvas.

## 4. Open items

- Consolidated canvas: the sample uses one multi-page document. LockSys ships per-frame files in Phase 05. Phase 06 decides whether to consolidate pages or keep per-frame sources.
- Role decks: the sample ships per-audience decks. LockSys carries one pack with the annotation gate. Phase 06 may split business, design, engineering, and quality decks from the same frames.
- Clickable prototype: blocked on tooling (no frame-navigation tool in CLI 0.18.0). The board note carries step order until a tool supports links.
