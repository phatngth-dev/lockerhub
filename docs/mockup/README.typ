#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= LockSys Mockups (OpenPencil, CLI build)

Status: Exported 2026-12-15. Frames M1 to M12 render natively in OpenPencil and stay Proposed until a UI reviewer checks each frame against its source requirements in #link("../05-projects/locksys/04-design/screens-reference.md")[screens-reference.md].

== Method

The owner directed the CLI path instead of the desktop app on 2026-12-15. The build runs the OpenPencil MCP toolset headlessly through the `openpencil` CLI (v0.18.0):

+ `openpencil import` creates a blank seed document once.
+ `openpencil eval` (Figma plugin API) clears the seed page per screen.
+ `openpencil tool call render` renders each screen as native OpenPencil JSX (the same `render` tool the MCP server exposes). No HTML authoring remains in the build; an earlier HTML-import scaffold was discarded at the owner's direction.
+ `openpencil export --node <frame id>` writes one PNG per frame plus one PDF per frame. `build_mockups.py` merges the 12 PDFs into `locksys-mockup.pdf` (12 pages).
+ Verification runs through the MCP toolset: `openpencil tool call get_page_tree` (depth 1) confirms each file holds one root frame with the mandated name and size. All 12 frames verified 2026-12-15.

Design inputs come from inside this documentation set: #link("../05-projects/locksys/04-design/design-tokens.md")[design-tokens.md] for palette, type, spacing, and radius values, and #link("../05-projects/locksys/04-design/screens-reference.md")[screens-reference.md] for frame content and requirement citations. The removed frozen archive stays provenance only, traced in the LockSys documents; it is not an input to this build.

== Rebuild

#block(fill: luma(245), inset: 6pt, radius: 2pt)[
#text(font: "DejaVu Sans Mono", size: 7.5pt)[
/tmp/opencode/pdfvenv/bin/python docs/mockup/source/build\_mockups.py
]
]


Requires `openpencil` on PATH and pypdf (present in the PDF venv at `/tmp/opencode/pdfvenv`).

== Frame inventory

#text(size: 8.5pt)[
#table(columns: 4, table.header([*Frame*], [*Document (source/)*], [*PNG*], [*Size*]), [M1 Dashboard], [m01-dashboard.fig], [m01-dashboard.png], [1440 x 900], [M2 Locker map], [m02-locker-map.fig], [m02-locker-map.png], [1440 x 900], [M3 Rental web], [m03-rental-web.fig], [m03-rental-web.png], [1440 x 900], [M4 Rental kiosk], [m04-rental-kiosk.fig], [m04-rental-kiosk.png], [1080 x 1350], [M5 Rental mobile], [m05-rental-mobile.fig], [m05-rental-mobile.png], [390 x 844], [M6 Credential PIN], [m06-credential-pin.fig], [m06-credential-pin.png], [960 x 1000], [M7 QR RFID guest], [m07-credential-qr-rfid.fig], [m07-credential-qr-rfid.png], [1080 x 1000], [M8 Parcel deposit], [m08-parcel-deposit.fig], [m08-parcel-deposit.png], [760 x 980], [M9 Parcel pickup], [m09-parcel-pickup.fig], [m09-parcel-pickup.png], [430 x 900], [M10 Billing], [m10-billing.fig], [m10-billing.png], [1440 x 900], [M11 Maintenance], [m11-maintenance.fig], [m11-maintenance.png], [1440 x 900], [M12 Evidence], [m12-evidence.fig], [m12-evidence.png], [1440 x 900])
]

Merged vector pack: `locksys-mockup.pdf` (12 pages, one per frame). Per-frame PDFs sit in `source/` next to the `.fig` documents.

== Assumptions recorded

- Font: frames request Inter. The headless renderer substitutes a local sans when Inter is unavailable; letterforms in exports may differ from a desktop render with Inter installed. Recorded as an Assumption per design-tokens.md.
- QR codes draw as labelled dark blocks. No real QR payload exists in a mockup.
- M5 draws a mobile rental confirmation while contradiction C-07 keeps native mobile a v1 non-goal in one source position. The frame renders the mandated mobile pattern and records the tension here.
- M3 to M5 draw customer locker rental steps from FR-049 to FR-054. The rentals module records a booking-versus-subscription scope conflict; frames follow the FR steps.
- Icon needs render as text labels. DESIGN.md states no icon tokens.
- Sample content (names, amounts, locker identifiers, hashes) is illustrative mockup data, not source evidence.

== Verification record

- 2026-12-15: `get_page_tree` (MCP toolset, headless) on all 12 `.fig` files returned one root frame each with the exact name and pixel size in the inventory table.
- 2026-12-15: PNG exports measured at the mandated sizes (file headers checked per frame).
- Visual spot checks: M1, M5, M9, M10 inspected as rendered images after the build. M9 and M10 layout overflow found in the first native pass and fixed in the builder (fill widths, grid rows), then re-exported at exact size.

== Surface frames (end-to-end design, 2026-12-15)

The end-to-end system design in `docs/05-projects/locksys/11-end-to-end-system-design/` adds ten native OpenPencil frames through `source/build_surface_mockups.py` (same CLI pipeline: eval clear, `tool call render` JSX, export by node, pypdf merge into `locksys-system-design.pdf`, 10 pages). Design inputs: Fluent 2 for the web office, Material Design 3 for both mobile apps, terminal conventions for the CLI. Theme stand-in: the LockSys seed blue \#1E40AF from design-tokens.md plays the Fluent brand background and the M3 primary role in exports; generated theme files do not exist yet (02-design-systems.md OD-02/OD-03), so generated-theme values stay Assumptions.

#text(size: 8.5pt)[
#table(columns: 5, table.header([*Frame*], [*Document (source/)*], [*PNG*], [*Size*], [*Spec source*]), [S1 connected], [s1-system-connected.fig], [s1-system-connected.png], [1440 x 900], [09 Section 7 (boxes, arrows, callouts N1 to N4)], [S1 offline], [s1-system-offline.fig], [s1-system-offline.png], [1440 x 900], [09 Section 7.4 state 2], [S1 overdue], [s1-system-overdue.fig], [s1-system-overdue.png], [1440 x 900], [09 Section 7.4 state 3], [W1 Fluent dashboard], [w1-office-dashboard.fig], [w1-office-dashboard.png], [1440 x 900], [03-web-office-design.md], [W2 Fluent lockers], [w2-office-lockers.fig], [w2-office-lockers.png], [1440 x 900], [03-web-office-design.md], [A1 App home], [a1-home.fig], [a1-home.png], [390 x 844], [04-mobile-customer-app-design.md], [A2 App rental], [a2-rental.fig], [a2-rental.png], [390 x 844], [04-mobile-customer-app-design.md], [A3 App wallet], [a3-wallet.fig], [a3-wallet.png], [390 x 844], [04-mobile-customer-app-design.md], [A4 Courier deposit], [a4-courier-deposit.fig], [a4-courier-deposit.png], [430 x 900], [05-mobile-courier-app-design.md], [C1 CLI terminal], [c1-cli-terminal.fig], [c1-cli-terminal.png], [1200 x 760], [07-cli-design.md Section 9])
]

Verification 2026-12-15: `get_page_tree` (MCP toolset, headless) on all 10 surface `.fig` files returned one root frame each at the exact size above. Visual checks: S1 connected (module chips fixed after grid collapse in the first pass), M9/M10-class overflow checks on W1 (bar widths reduced), A1, and C1 inspected as rendered images.

Rebuild surface frames:

#block(fill: luma(245), inset: 6pt, radius: 2pt)[
#text(font: "DejaVu Sans Mono", size: 7.5pt)[
/tmp/opencode/pdfvenv/bin/python docs/mockup/source/build\_surface\_mockups.py
]
]

