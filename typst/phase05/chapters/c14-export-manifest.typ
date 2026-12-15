
= LockSys Visual Delivery Export Manifest

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: VIS-MANIFEST - owner: A18-technical-documentation-engineer - status: draft - evidence status: verified_]]

Owner: A18-technical-documentation-engineer. Author session: A0 coordinator, Phase 05 integration. Status: draft. Evidence status: Verified for tool runs and inspections recorded here. Writers claim no approval record for any frame.

== 1. Toolchain

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Tool*], [*Version*], [*Probe*]), [OpenPencil CLI], [0.18.0], [`openpencil --version` printed 0.18.0; `openpencil --help` lists eval, export, tool, info among 20 commands], [OpenPencil tool list], [120 tools], [`openpencil tool list`; search for prototype/interaction/navigate returned zero frame-navigation tools], [Python venv], [reportlab 4.5.1, pypdf 7.4.0], [`/tmp/opencode/pdfvenv/bin/python` imports both packages], [Typst], [0.15.1], [`typst --version`; Phase 05 book build in `typst/phase05/`])]]

The builder uses the headless CLI pipeline only: copy the seed document, clear with `openpencil eval`, render JSX through `openpencil tool call render`, export PNG and PDF by node, merge PDFs with pypdf. The desktop app played no part in this export set.

== 2. Build command

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("/tmp/opencode/pdfvenv/bin/python docs/10-ux-and-design/mockups/build_phase05_mockups.py", block: true)]]

The builder ran four times during the fix cycle. Round 1 overflowed three frames past their root sizes. Round 4 produced the final exports below. No step failed. No SVG fallback ran.

== 3. Frames and exports

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Screen ID (frame)*], [*Screen inventory ID*], [*.fig source*], [*PNG export*], [*PDF export*], [*Size*], [*Inspection*]), [SCR-OPS-DEP-003 Deposit confirmation], [SCR-OPS-004], [`docs/10-ux-and-design/mockups/source/scr-ops-dep-003-operator-deposit.fig`], [`docs/17-visual-delivery/png/scr-ops-dep-003-operator-deposit.png`], [`docs/17-visual-delivery/pdf/scr-ops-dep-003-operator-deposit.pdf`], [390 x 844], [PASS after two overflow fixes], [SCR-REC-PICK-002 Recipient pickup], [SCR-REC-007], [`docs/10-ux-and-design/mockups/source/scr-rec-pick-002-recipient-pickup.fig`], [`docs/17-visual-delivery/png/scr-rec-pick-002-recipient-pickup.png`], [`docs/17-visual-delivery/pdf/scr-rec-pick-002-recipient-pickup.pdf`], [390 x 844], [PASS after overflow fix], [SCR-OFF-EXC-001 Exception queue], [SCR-OFF-012], [`docs/10-ux-and-design/mockups/source/scr-off-exc-001-office-exceptions.fig`], [`docs/17-visual-delivery/png/scr-off-exc-001-office-exceptions.png`], [`docs/17-visual-delivery/pdf/scr-off-exc-001-office-exceptions.pdf`], [1440 x 900], [PASS after pill and button fixes], [SCR-OPS-OFF-001 Offline queue], [SCR-OPS-006], [`docs/10-ux-and-design/mockups/source/scr-ops-off-001-operator-offline.fig`], [`docs/17-visual-delivery/png/scr-ops-off-001-operator-offline.png`], [`docs/17-visual-delivery/pdf/scr-ops-off-001-operator-offline.pdf`], [390 x 844], [PASS on first export])]]

Merged review PDF: `docs/17-visual-delivery/pdf/phase05-mockups.pdf` (4 pages, one per frame at frame size).

Verification per file: `openpencil tool call get_page_tree <fig> --args '{"depth":1}'` returned one root FRAME at the exact size in the table. PNG headers confirm the same pixel sizes. Writers inspected every final PNG as a rendered image. The A8 builder recorded round-by-round verdicts. The A0 coordinator re-inspected the deposit, exceptions, and offline frames, caught the round-1 pill, button, and overflow defects, and confirmed the final exceptions and offline frames clean.

== 4. Screen ID alias map

The screen inventory mints numbered IDs. The Phase 05 builder brief minted descriptive IDs that the frames render on screen. Writers keep both sets and map them here instead of renumbering either set in Phase 05:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Inventory ID*], [*Frame-rendered ID*], [*Frame file*]), [SCR-OPS-004], [SCR-OPS-DEP-003], [scr-ops-dep-003-operator-deposit], [SCR-OPS-006], [SCR-OPS-OFF-001], [scr-ops-off-001-operator-offline], [SCR-REC-007], [SCR-REC-PICK-002], [scr-rec-pick-002-recipient-pickup], [SCR-OFF-012], [SCR-OFF-EXC-001], [scr-off-exc-001-office-exceptions])]]

Phase 06 consolidates to one naming scheme at integration.

== 5. Warnings and open items

+ No clickable prototype exists. The installed CLI exposes no frame-navigation tool. `docs/10-ux-and-design/prototypes/README-boards.md` records step order as a board. Product code owns click behaviour.
+ Focus outline mismatch: the exceptions frame draws a 3px outline in \#1E3A8A. The token dictionary records 2px in \#3B82F6. Developers follow the token dictionary value at implementation until a ruling updates one side. Status: Assumption.
+ Desktop columns hug content in the W1 pattern. Developers build a real table grid at implementation. The frame proves row content, order, and labels only.
+ Pickup completion and exception detail screens carry no frame in this set. The board note carries their wording rules.
+ Theme stand-in: seed blue \#1E40AF plays the M3 primary and Fluent brand roles. Generated container and page values stay Assumptions until theme files exist (OD-02, OD-03).
+ Sample data in frames (parcel P-221, locker L-08, command CMD-8841, tenant Acme Corp) marks Assumption content, following the existing mockup builder practice.
+ Checker scope: `check_docs.py` G-MOCKUP counts the legacy `docs/mockup/` folder (pngs=12). Phase 05 PNGs in `docs/17-visual-delivery/png/` sit outside that count. Writers inspect this folder by the table above.

== 6. Rebuild

Run the build command in Section 2, then verify each `.fig` with `get_page_tree`, read each PNG header for size, and view each PNG. Commit sources, PNGs, and PDFs together. Never hand-edit an exported PNG or PDF.

== 7. Business-logic addendum (fork branch feat/mockup-business-logic, 2026-12-15)

Pattern source: taphoa-pos-dev3 design package (one multi-page OpenPencil document, tall design-system board, state-named dense screens, mandatory per-frame annotations). LockSys adaptation lives in `docs/10-ux-and-design/mockups/business-logic-mockup-patterns.md`.

Build command:

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("/tmp/opencode/pdfvenv/bin/python docs/10-ux-and-design/mockups/build_business_mockups.py", block: true)]]

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Frame*], [*Inventory link*], [*PNG*], [*PDF*], [*Size*], [*Inspection*]), [BIZ-01 Design system board], [UX-DESIGN], [`docs/17-visual-delivery/business/biz-01-design-system-board.png`], [`docs/17-visual-delivery/business/biz-01-design-system-board.pdf`], [1440 x 1500], [PASS after state-gallery enrichment], [BIZ-02 Assignment decision], [SCR-OPS-004 family], [`docs/17-visual-delivery/business/biz-02-assignment-decision.png`], [`docs/17-visual-delivery/business/biz-02-assignment-decision.pdf`], [1440 x 900], [PASS after grid and audit enrichment], [BIZ-03 Rental pricing], [SCR-REC rental family], [`docs/17-visual-delivery/business/biz-03-rental-pricing.png`], [`docs/17-visual-delivery/business/biz-03-rental-pricing.pdf`], [390 x 844], [PASS first build], [BIZ-04 Evidence custody chain], [SCR-OFF evidence family], [`docs/17-visual-delivery/business/biz-04-evidence-chain.png`], [`docs/17-visual-delivery/business/biz-04-evidence-chain.pdf`], [1440 x 900], [PASS after verification-strip enrichment], [BIZ-05 Offline sync and replay], [SCR-OPS-006 family], [`docs/17-visual-delivery/business/biz-05-sync-replay.png`], [`docs/17-visual-delivery/business/biz-05-sync-replay.pdf`], [1440 x 900], [PASS after timeline enrichment])]]

Merged PDF: `docs/17-visual-delivery/business/business-logic-mockups.pdf` (5 pages). Sources: `docs/10-ux-and-design/mockups/source/biz-*.fig`. Annotations: `docs/10-ux-and-design/mockups/annotations.json` with gate `gen_annotations.py --check`. Verification: `get_page_tree` returned one root FRAME at exact size per file, PNG headers confirm sizes, and the coordinator viewed all five rendered PNGs. Round-1 desktop frames left half the canvas empty; enrichment sections fixed density before sign-off. Sample values (rates, hashes, clock times, command IDs) carry Assumption labels on canvas or in annotations.
