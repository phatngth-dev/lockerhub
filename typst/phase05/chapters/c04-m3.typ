
= LockSys Material 3 Screen Details

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: DS-M3 - owner: A8-frontend-accessibility-architect - status: draft - evidence status: proposed_]]

Owner: A8-frontend-accessibility-architect. Status: Proposed. Writers spell out the Material 3 treatment of every screen in the LockSys screen inventory. This folder is modular by surface so a designer, frontend engineer, or BA can open one surface detail file without scrolling through the others.

== 1. Reading order

+ Read design-system.md for token roles, type, shape, elevation, breakpoints, components, and the accessibility floor.
+ Read screen-inventory.md for screen IDs, requirements, and state codes.
+ Read the surface detail file for the screen family under review.
+ For office web module work, read office-web-modules.md. For kiosk module work, read kiosk-modules.md. For deliverable files, read package-manifest.md.
+ Open the frame named in the Frame column under `design/mockups/screens/` and check the annotation entry in annotations.json when a frame exists.

== 2. Surface detail files

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*File*], [*Surface*], [*Screen IDs*], [*Frames and boards*]), [office-web.md], [Office web, Material 3 adaptive], [SCR-OFF-001 to SCR-OFF-030], [02, 03, 09, 12 to 18, 23, 24, 31 to 35 patterns], [office-web-modules.md], [Office web by module, MOD-01 to MOD-15], [FR-001 to FR-090 mapped to office pages, variants, rules, and test hooks], [Frames 02, 03, 09, 12 to 18, 23 plus spec only pages], [kiosk.md], [Locker kiosk, Material 3 large-screen], [SCR-KIOSK-001 to SCR-KIOSK-012], [07, 22, 25 to 30], [kiosk-modules.md], [Kiosk by module and service flow], [MOD-01 to MOD-15 relevance, session lifecycle, device signals, failure branches], [Frames 07, 22 plus spec only pages], [package-manifest.md], [Design packages by module], [Documentation, builder, frame, image, PDF, annotation, token, book, and test packages], [Current 36 frame pack, p24 to p35 rendered], [operator.md], [Operator field PWA, Material 3 phone], [SCR-OPS-001 to SCR-OPS-011], [04, 05, 19, 20], [recipient.md], [Recipient PWA, Material 3 phone], [SCR-REC-001 to SCR-REC-012], [06, 08, 21], [api-cli.md], [API docs and CLI], [SCR-CLI-001 to SCR-CLI-004 plus API surface], [Terminal frame C1; no API docs frame])]]

== 3. Shared Material 3 rules

- Use system roles only: primary and on-primary for the strongest action, secondary and on-secondary for less prominent actions, surface and surface-container roles for backgrounds and nested panels, outline for boundaries, error-container and on-error-container for failure states.
- Use 16dp corners for cards and banners, 24 to 28dp corners for dialogs, sheets, and kiosk panes, and pill shapes for buttons, chips, and navigation indicators.
- Use the breakpoint scale from design-system.md: Compact under 600dp, Medium 600 to 839dp, Expanded 840 to 1199dp, Large 1200 to 1599dp, Extra-large 1600dp and above.
- Use 48dp minimum targets on phone, kiosk, and touch-capable surfaces. Keep 24px minimum pointer targets in office rows.
- Every state code in the screen inventory maps to a concrete M3 component pattern: loading skeleton, empty card, error container, offline banner, stale banner, denied dialog or banner, expired banner, and partial progress list.
- Every screen keeps the Phase 03 wording ladder and honest status wording: software submission never claims door movement, custody transfer, or completion.

== 4. Source verification recorded on 2026-12-15

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Tool*], [*Source*], [*Retrieved fact used here*]), [Context7], [`/websites/m3_material_io`], [Three token classes, 26 colour roles in six groups, 15 baseline plus 15 emphasized type styles, shape corners 4/8/12/16/28dp, tonal surface container roles, navigation rail guidance], [Firecrawl search and scrape], [`https://m3.material.io/foundations/layout/breakpoints`], [Five width breakpoints, pane count guidance, navigation component choice by width], [Firecrawl scrape], [`https://m3.material.io/styles/color/roles`], [26 standard roles in primary, secondary, tertiary, error, surface, and outline groups with pairing rules], [Firecrawl scrape], [`https://m3.material.io/components/navigation-rail/overview`], [Navigation rail for medium through extra-large windows with 3 to 7 destinations plus an optional FAB])]]

== 5. Status note

Every row in the surface files stays Proposed. No screen or component is Approved, Implemented, Tested, or Verified from design evidence. Frames remain design drafts until a UI reviewer signs off under gap G-03. Writers trace requirements to the project SRS and module files and claim no accessibility compliance.
