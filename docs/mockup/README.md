# LockSys Mockups (OpenPencil, CLI build)

Status: Exported 2026-12-15. Frames M1 to M12 render natively in OpenPencil and stay Proposed until a UI reviewer checks each frame against its source requirements in [screens-reference.md](../05-projects/locksys/04-design/screens-reference.md).

## Method

The owner directed the CLI path instead of the desktop app on 2026-12-15. The build runs the OpenPencil MCP toolset headlessly through the `openpencil` CLI (v0.18.0):

1. `openpencil import` creates a blank seed document once.
2. `openpencil eval` (Figma plugin API) clears the seed page per screen.
3. `openpencil tool call render` renders each screen as native OpenPencil JSX (the same `render` tool the MCP server exposes). No HTML authoring remains in the build; an earlier HTML-import scaffold was discarded at the owner's direction.
4. `openpencil export --node <frame id>` writes one PNG per frame plus one PDF per frame. `build_mockups.py` merges the 12 PDFs into `locksys-mockup.pdf` (12 pages).
5. Verification runs through the MCP toolset: `openpencil tool call get_page_tree` (depth 1) confirms each file holds one root frame with the mandated name and size. All 12 frames verified 2026-12-15.

Design inputs come from inside this documentation set: [design-tokens.md](../05-projects/locksys/04-design/design-tokens.md) for palette, type, spacing, and radius values, and [screens-reference.md](../05-projects/locksys/04-design/screens-reference.md) for frame content and requirement citations. The frozen ideals archive stays provenance only, traced in the LockSys documents; it is not an input to this build.

## Rebuild

```bash
/tmp/opencode/pdfvenv/bin/python docs/mockup/source/build_mockups.py
```

Requires `openpencil` on PATH and pypdf (present in the PDF venv at `/tmp/opencode/pdfvenv`).

## Frame inventory

| Frame | Document (source/) | PNG | Size |
|---|---|---|---|
| M1 Dashboard | m01-dashboard.fig | m01-dashboard.png | 1440 x 900 |
| M2 Locker map | m02-locker-map.fig | m02-locker-map.png | 1440 x 900 |
| M3 Rental web | m03-rental-web.fig | m03-rental-web.png | 1440 x 900 |
| M4 Rental kiosk | m04-rental-kiosk.fig | m04-rental-kiosk.png | 1080 x 1350 |
| M5 Rental mobile | m05-rental-mobile.fig | m05-rental-mobile.png | 390 x 844 |
| M6 Credential PIN | m06-credential-pin.fig | m06-credential-pin.png | 960 x 1000 |
| M7 QR RFID guest | m07-credential-qr-rfid.fig | m07-credential-qr-rfid.png | 1080 x 1000 |
| M8 Parcel deposit | m08-parcel-deposit.fig | m08-parcel-deposit.png | 760 x 980 |
| M9 Parcel pickup | m09-parcel-pickup.fig | m09-parcel-pickup.png | 430 x 900 |
| M10 Billing | m10-billing.fig | m10-billing.png | 1440 x 900 |
| M11 Maintenance | m11-maintenance.fig | m11-maintenance.png | 1440 x 900 |
| M12 Evidence | m12-evidence.fig | m12-evidence.png | 1440 x 900 |

Merged vector pack: `locksys-mockup.pdf` (12 pages, one per frame). Per-frame PDFs sit in `source/` next to the `.fig` documents.

## Assumptions recorded

- Font: frames request Inter. The headless renderer substitutes a local sans when Inter is unavailable; letterforms in exports may differ from a desktop render with Inter installed. Recorded as an Assumption per design-tokens.md.
- QR codes draw as labelled dark blocks. No real QR payload exists in a mockup.
- M5 draws a mobile rental confirmation while contradiction C-07 keeps native mobile a v1 non-goal in one source position. The frame renders the mandated mobile pattern and records the tension here.
- M3 to M5 draw customer locker rental steps from FR-049 to FR-054. The rentals module records a booking-versus-subscription scope conflict; frames follow the FR steps.
- Icon needs render as text labels. DESIGN.md states no icon tokens.
- Sample content (names, amounts, locker identifiers, hashes) is illustrative mockup data, not source evidence.

## Verification record

- 2026-12-15: `get_page_tree` (MCP toolset, headless) on all 12 `.fig` files returned one root frame each with the exact name and pixel size in the inventory table.
- 2026-12-15: PNG exports measured at the mandated sizes (file headers checked per frame).
- Visual spot checks: M1, M5, M9, M10 inspected as rendered images after the build. M9 and M10 layout overflow found in the first native pass and fixed in the builder (fill widths, grid rows), then re-exported at exact size.
