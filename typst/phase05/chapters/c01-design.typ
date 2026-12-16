= Design assets

LockSys mockups are generated natively with the OpenPencil CLI from a modular
Python source tree modelled on taphoa-pos-dev3 (`helpers`, `kit`, `pages/*`,
`main`, `build.sh`). Earlier Phase 05 design folders were replaced by this
pack. Legacy frames under `docs/mockup/` stay untouched because the PDF
communication pack and checker gate embed them.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("design/\n\u251c\u2500\u2500 README.md                  this file: structure, rules, rebuild commands\n\u251c\u2500\u2500 docs/\n\u2502   \u251c\u2500\u2500 surface-map.md         surface inventory, all Material 3\n\u2502   \u251c\u2500\u2500 design-system.md       tokens, roles, type, shape, breakpoints, components\n\u2502   \u251c\u2500\u2500 m3/                    screen-by-screen Material 3 details per surface\n\u2502   \u2502   \u251c\u2500\u2500 README.md          index and shared rules\n\u2502   \u2502   \u251c\u2500\u2500 office-web.md      SCR-OFF-001 to SCR-OFF-030\n\u2502   \u2502   \u251c\u2500\u2500 office-web-modules.md  MOD-01 to MOD-15 office functionality\n\u2502   \u2502   \u251c\u2500\u2500 kiosk.md           SCR-KIOSK-001 to SCR-KIOSK-012\n\u2502   \u2502   \u251c\u2500\u2500 kiosk-modules.md   MOD-01 to MOD-15 kiosk flows and signals\n\u2502   \u2502   \u251c\u2500\u2500 package-manifest.md  design packages by module\n\u2502   \u2502   \u251c\u2500\u2500 operator.md        SCR-OPS-001 to SCR-OPS-011\n\u2502   \u2502   \u251c\u2500\u2500 recipient.md       SCR-REC-001 to SCR-REC-012\n\u2502   \u2502   \u2514\u2500\u2500 api-cli.md         SCR-CLI-001 to SCR-CLI-004 and API docs\n\u2502   \u251c\u2500\u2500 screen-inventory.md    screen IDs, states, requirements\n\u2502   \u251c\u2500\u2500 component-inventory.md component IDs and states\n\u2502   \u251c\u2500\u2500 journeys.md + journeys/ UJ-01 to UJ-05\n\u2502   \u251c\u2500\u2500 accessibility-review.md\n\u2502   \u251c\u2500\u2500 business-logic-patterns.md\n\u2502   \u251c\u2500\u2500 information-architecture.md\n\u2502   \u251c\u2500\u2500 role-navigation-permission-matrix.md\n\u2502   \u2514\u2500\u2500 export-manifest.md     toolchain, frame sizes, warnings\n\u251c\u2500\u2500 source/\n\u2502   \u251c\u2500\u2500 helpers.py             Material 3 palette and JSX primitives\n\u2502   \u251c\u2500\u2500 kit.py                 composed cards, panels, steppers, shells\n\u2502   \u251c\u2500\u2500 pages/\n\u2502   \u2502   \u251c\u2500\u2500 __init__.py        ordered page list and audience decks\n\u2502   \u2502   \u2514\u2500\u2500 p00_*.py to p35_*.py  one builder per frame\n\u2502   \u251c\u2500\u2500 main.py                OpenPencil build and export pipeline\n\u2502   \u251c\u2500\u2500 build_design.py        entry point wrapper called by build.sh\n\u2502   \u251c\u2500\u2500 build.sh               rebuild every frame and PDF\n\u2502   \u251c\u2500\u2500 export.sh              rebuild and run annotation check\n\u2502   \u251c\u2500\u2500 seed.fig               blank seed\n\u2502   \u2514\u2500\u2500 frames/                generated .fig sources (do not hand-edit)\n\u251c\u2500\u2500 mockups/\n\u2502   \u251c\u2500\u2500 annotations.json       frame -> module/requirements/business/UI gate\n\u2502   \u251c\u2500\u2500 gen_annotations.py     frame-annotations.md generator and --check gate\n\u2502   \u251c\u2500\u2500 frame-annotations.md   generated annotation table\n\u2502   \u251c\u2500\u2500 pages/                 one PNG strip per page (same exports as screens)\n\u2502   \u251c\u2500\u2500 screens/               one PNG per frame (36)\n\u2502   \u2514\u2500\u2500 locksys-design-pack.pdf merged pack (36 pages)\n\u251c\u2500\u2500 presentations/             audience decks (business, design, engineering)\n\u2514\u2500\u2500 prototype/\n    \u2514\u2500\u2500 README-boards.md       step order; no clickable claim", block: true)]]

== Rebuild

Requires the `openpencil` CLI on PATH and reportlab/pypdf in the venv.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("bash design/source/build.sh\npython3 design/mockups/gen_annotations.py --check", block: true)]]

`build.sh` runs `design/source/build_design.py`, which imports `main.py` and
replaces every `.fig` from the page modules. Do not hand-edit a `.fig` file and
then rebuild. Edit the owning `pages/pXX_*.py` file, or add a page module and
wire it into `pages/__init__.py`. Export sizes are exact: desktop boards 1440
wide (900 or 1100 tall), phone frames 390 x 844, design-system board 1440 x
1500, kiosk frame 1440 x 900.

== Rules

- Design system (owner direction 2026-12-15): Material 3 on every interactive
  surface. Office web and API docs use Material 3 adaptive, kiosk uses Material
  3 large-screen, and operator and recipient use Material 3 phone. CLI keeps
  terminal conventions. Seed blue \#1E40AF is the shared stand-in until a
  generated theme file exists. Detailed rules live in `docs/design-system.md`
  and `docs/m3/`.
- Context was verified on 2026-12-15 through Context7
  `/websites/m3_material_io` and Firecrawl `m3.material.io` pages: breakpoints,
  colour roles, typography scale, shape corners, tonal surface containers, and
  navigation rail guidance. Retrieval records live in `docs/design-system.md`.
- Every exported PNG needs an entry in `mockups/annotations.json` (module,
  frame, requirements, business note, UI note). Regenerate
  `frame-annotations.md` and run the gate after every export.
- Every frame traces to Phase 03 domain records (SM, BR, INV, CMD, EVT,
  PHY-RULE-1) as on-canvas chips. Screen wording never claims physical
  completion from command submission.
- Behaviour decisions live in `design/docs/` and the decision log, never in
  comments inside design files.
- Writers inspect every final PNG visually. Overflow, stacked text, and
  clipped footers fail the frame.
