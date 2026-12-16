# Design assets

LockSys mockups are generated natively with the OpenPencil CLI from a modular
Python source tree modelled on taphoa-pos-dev3 (`helpers`, `kit`, `pages/*`,
`main`, `build.sh`). Earlier Phase 05 design folders were replaced by this
pack. Legacy frames under `docs/mockup/` stay untouched because the PDF
communication pack and checker gate embed them.

```
design/
├── README.md                  this file: structure, rules, rebuild commands
├── docs/
│   ├── surface-map.md         surface inventory, all Material 3
│   ├── design-system.md       tokens, roles, type, shape, breakpoints, components
│   ├── m3/                    screen-by-screen Material 3 details per surface
│   │   ├── README.md          index and shared rules
│   │   ├── office-web.md      SCR-OFF-001 to SCR-OFF-030
│   │   ├── office-web-modules.md  MOD-01 to MOD-15 office functionality
│   │   ├── kiosk.md           SCR-KIOSK-001 to SCR-KIOSK-012
│   │   ├── kiosk-modules.md   MOD-01 to MOD-15 kiosk flows and signals
│   │   ├── package-manifest.md  design packages by module
│   │   ├── operator.md        SCR-OPS-001 to SCR-OPS-011
│   │   ├── recipient.md       SCR-REC-001 to SCR-REC-012
│   │   └── api-cli.md         SCR-CLI-001 to SCR-CLI-004 and API docs
│   ├── screen-inventory.md    screen IDs, states, requirements
│   ├── component-inventory.md component IDs and states
│   ├── journeys.md + journeys/ UJ-01 to UJ-05
│   ├── accessibility-review.md
│   ├── business-logic-patterns.md
│   ├── information-architecture.md
│   ├── role-navigation-permission-matrix.md
│   └── export-manifest.md     toolchain, frame sizes, warnings
├── source/
│   ├── helpers.py             Material 3 palette and JSX primitives
│   ├── kit.py                 composed cards, panels, steppers, shells
│   ├── pages/
│   │   ├── __init__.py        ordered page list and audience decks
│   │   └── p00_*.py to p35_*.py  one builder per frame
│   ├── main.py                OpenPencil build and export pipeline
│   ├── build_design.py        entry point wrapper called by build.sh
│   ├── build.sh               rebuild every frame and PDF
│   ├── export.sh              rebuild and run annotation check
│   ├── seed.fig               blank seed
│   └── frames/                generated .fig sources (do not hand-edit)
├── mockups/
│   ├── annotations.json       frame -> module/requirements/business/UI gate
│   ├── gen_annotations.py     frame-annotations.md generator and --check gate
│   ├── frame-annotations.md   generated annotation table
│   ├── pages/                 one PNG strip per page (same exports as screens)
│   ├── screens/               one PNG per frame (36)
│   └── locksys-design-pack.pdf merged pack (36 pages)
├── presentations/             audience decks (business, design, engineering)
└── prototype/
    └── README-boards.md       step order; no clickable claim
```

## Rebuild

Requires the `openpencil` CLI on PATH and reportlab/pypdf in the venv.

```bash
bash design/source/build.sh
python3 design/mockups/gen_annotations.py --check
```

`build.sh` runs `design/source/build_design.py`, which imports `main.py` and
replaces every `.fig` from the page modules. Do not hand-edit a `.fig` file and
then rebuild. Edit the owning `pages/pXX_*.py` file, or add a page module and
wire it into `pages/__init__.py`. Export sizes are exact: desktop boards 1440
wide (900 or 1100 tall), phone frames 390 x 844, design-system board 1440 x
1500, kiosk frame 1440 x 900.

## Rules

- Design system (owner direction 2026-12-15): Material 3 on every interactive
  surface. Office web and API docs use Material 3 adaptive, kiosk uses Material
  3 large-screen, and operator and recipient use Material 3 phone. CLI keeps
  terminal conventions. Seed blue #1E40AF is the shared stand-in until a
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
