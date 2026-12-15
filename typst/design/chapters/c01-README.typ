= Design assets

LockSys mockups rebuilt from scratch in the taphoa-pos-dev3 modular layout.
The previous Phase 05 design folders (`docs/10-ux-and-design/`,
`docs/17-visual-delivery/`, `typst/phase05/`) were dropped on this branch.
Legacy frames under `docs/mockup/` stay untouched: the PDF communication
pack and the checker gate embed them.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("design/\n\u251c\u2500\u2500 README.md                  this file: structure, rules, rebuild commands\n\u251c\u2500\u2500 docs/                      surface map, design system, screen inventory,\n\u2502                              journeys, accessibility, patterns (Markdown)\n\u251c\u2500\u2500 source/\n\u2502   \u251c\u2500\u2500 build_design.py        one builder, twelve page functions (P00-P11)\n\u2502   \u251c\u2500\u2500 build.sh               run the builder\n\u2502   \u251c\u2500\u2500 export.sh              rebuild + verify sizes (same builder)\n\u2502   \u2514\u2500\u2500 frames/                generated .fig sources (do not hand-edit)\n\u251c\u2500\u2500 mockups/\n\u2502   \u251c\u2500\u2500 annotations.json       frame -> module/requirements/business/UI gate\n\u2502   \u251c\u2500\u2500 gen_annotations.py     frame-annotations.md generator + --check gate\n\u2502   \u251c\u2500\u2500 frame-annotations.md   generated annotation table\n\u2502   \u251c\u2500\u2500 pages/                 one PNG strip per page (same exports as screens)\n\u2502   \u251c\u2500\u2500 screens/               one PNG per frame (12)\n\u2502   \u2514\u2500\u2500 locksys-design-pack.pdf  merged pack (12 pages)\n\u251c\u2500\u2500 presentations/             audience decks (business, design, engineering)\n\u2514\u2500\u2500 prototype/\n    \u2514\u2500\u2500 README-boards.md       step-order boards; no clickable claim", block: true)]]

== Rebuild

Requires the `openpencil` CLI on PATH and reportlab/pypdf in the venv.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("bash design/source/build.sh\npython3 design/mockups/gen_annotations.py --check", block: true)]]

`build.sh` regenerates every `.fig` from `build_design.py`. Do not hand-edit
a `.fig` file and then rebuild. Edit the page function instead. Export sizes
are exact: desktop boards 1440 wide (900 or 1100 tall), phone frames
390 x 844, design-system board 1440 x 1500.

== Rules

- Design-system mapping (owner direction 2026-12-15): Material 3 for office
  web and phone surfaces; Fluent 2 for the kiosk flow; terminal conventions
  for CLI (legacy frames). One dialect per screen. Seed blue \#1E40AF is the
  shared stand-in until generated theme files exist.
- Every exported PNG needs an entry in `mockups/annotations.json`
  (module, frame, requirements, business note, UI note). Regenerate
  `frame-annotations.md` and run the gate after every export.
- Every frame traces to Phase 03 domain records (SM, BR, INV, CMD, EVT,
  PHY-RULE-1) as on-canvas chips. Screen wording never claims physical
  completion from command submission.
- Behaviour decisions live in `design/docs/` and phase handoffs, never in
  comments inside design files.
- Writers inspect every final PNG visually. Overflow, stacked text, and
  clipped footers fail the frame.
