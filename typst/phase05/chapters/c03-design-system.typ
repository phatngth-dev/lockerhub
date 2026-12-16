
= LockSys Design System

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: DS-SYSTEM - owner: A8-frontend-accessibility-architect - status: draft - evidence status: proposed_]]

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed. The token source of truth stays `design/mockups/design-tokens.json` (seed blue \#1E40AF and stated values). Page 01 of the design pack renders the board: Material 3 role mapping, colour roles, type scale, shape, state gallery, unlock wording ladder, and annotation legend.

== 1. One system, Material 3

LockSys uses Material Design 3 for every interactive surface: office web (adaptive), kiosk (large-screen), operator field app (phone PWA), recipient experience (phone PWA), and the API documentation surface. CLI output keeps terminal conventions and adds no GUI component. This mapping supersedes the earlier mixed-dialect notes; the decision is recorded in the LockSys decision log.

Source verification on 2026-12-15:

- Context7 library `/websites/m3_material_io` returned the token classes, colour role groups, type scale sets, shape corner scale, tonal surface container roles, and navigation rail guidance.
- Firecrawl search and scrapes of `https://m3.material.io/foundations/layout/breakpoints`, `https://m3.material.io/styles/color/roles`, and `https://m3.material.io/components/navigation-rail/overview` confirmed breakpoint widths, 26 standard colour roles in six groups, and navigation rail usage on medium and larger windows.

No generated theme file exists yet. Every hex value generated from the seed stays an Assumption until a theme file in the repository states it. The stated source values in this document are the shared brand input.

== 2. Token layers

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Layer*], [*Naming*], [*Rule*]), [Reference tokens], [`md.ref.palette.*`], [Hold raw palette values. Components never consume them directly.], [System tokens], [`md.sys.color.*`, `md.sys.typescale.*`, `md.sys.shape.*`], [Carry decisions and roles for the active theme. Components consume this layer.], [Component tokens], [`md.comp.*`], [Bind a component property to system roles. Override only where a component state needs a different role.])]]

LockSys components name system roles and component tokens, never raw hex values. `design/mockups/design-tokens.json` maps the stated LockSys source values into these layers.

== 3. Colour roles

Material 3 defines 26 standard colour roles in six groups: primary, secondary, tertiary, error, surface, and outline. Pair every role with its matching `on` role, and use container roles as fills rather than text or icon colours.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*LockSys source token*], [*Source value*], [*Material 3 system role*], [*Notes*]), [Primary], [\#1E40AF], [`md.sys.color.primary`], [Seed stand-in. Generated palette and role pairings are Assumption until a theme file lands.], [On primary], [\#FFFFFF], [`md.sys.color.on-primary`], [Text and icons on primary. Source pair states 8.6:1.], [Primary Light], [\#3B82F6], [`md.sys.color.primary` state layer or focus indicator], [Focus pair states 5.0:1 against white.], [Primary Dark], [\#1E3A8A], [`md.sys.color.primary` pressed state or `on-primary-container`], [Used for pressed and container text.], [Accent], [\#7C3AED], [`md.sys.color.tertiary` and `md.sys.color.tertiary-container`], [Badges and highlights. Generated values are Assumption.], [Secondary], [\#059669], [Extended success role], [Core Material 3 has no success role. Treat as an extended role and document its pair as Assumption (OD-06).], [Error], [\#DC2626], [`md.sys.color.error`], [Error roles stay static under dynamic colour.], [Error Light], [\#FEE2E2], [`md.sys.color.error-container`], [Error banners and cards.], [Warning], [\#D97706], [Extended warning role], [Core Material 3 has no warning role. Treat as an extended role and document its pair as Assumption (OD-06).], [Info], [\#2563EB], [Extended info role], [Core Material 3 has no info role. Treat as an extended role and document its pair as Assumption (OD-06).], [Neutral 50], [\#F9FAFB], [`md.sys.color.surface`], [Page background.], [Neutral 100], [\#F3F4F6], [`md.sys.color.surface-container-low`], [Cards and low-emphasis containers.], [White], [\#FFFFFF], [`md.sys.color.surface-container-lowest` or card surface], [Raised cards on low surfaces.], [Neutral 200], [\#E5E7EB], [`md.sys.color.outline-variant` for dividers; `md.sys.color.outline` for boundaries], [Input border pair measures 1.5:1 in source against a 3:1 requirement. OD-07 stays open.], [Neutral 500], [\#6B7280], [`md.sys.color.on-surface-variant`], [Secondary text.], [Neutral 700], [\#374151], [`md.sys.color.on-surface`], [Primary body text.], [Neutral 900], [\#111827], [`md.sys.color.on-surface`], [Headings.])]]

Colour never carries meaning alone. Every status chip, alarm, badge, and state dot carries a text label. The unlock wording ladder chips in Section 7 pair colour with explicit words.

== 4. Typography

Material 3 carries 15 baseline and 15 emphasized type styles from Display Large to Label Small across five roles: display, headline, title, body, and label. Teams read exact size, weight, line height, and tracking from the generated `md.sys.typescale.*` tokens. Until a theme file exists, LockSys keeps the stated Inter scale as a stand-in and maps it by role:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*LockSys use*], [*Material 3 role family*], [*Current stand-in*]), [Page title], [Headline Medium or Headline Small], [26 to 28px bold], [Section title], [Title Large], [18 to 20px semibold or bold], [Card title], [Title Medium], [15 to 16px bold], [Body copy], [Body Medium], [13 to 14px regular], [Supporting note], [Body Small], [11 to 12px regular], [Button and chip label], [Label Large], [12 to 14px bold], [Overline and table header], [Label Small], [11px bold uppercase])]]

Plain typeface carries smaller styles and brand typeface can carry display and headline styles once the font decision closes. Inter versus Roboto stays open at OD-05.

== 5. Shape, elevation, and state layers

Shape scale from Context7 retrieval:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Shape token*], [*Corner radius*], [*LockSys use*]), [`md.sys.shape.corner.extra-small`], [4dp], [Dense table chips and inline badges where space is tight], [`md.sys.shape.corner.small`], [8dp], [Compact controls and inline fields], [`md.sys.shape.corner.medium`], [12dp], [Input fields and inner containers], [`md.sys.shape.corner.large`], [16dp], [Cards, panels, and banners], [`md.sys.shape.corner.extra-large`], [28dp], [Dialogs, sheets, kiosk panes, and large cards])]]

Buttons, chips, and navigation active indicators use pill shapes. LockSys maps office cards and banners to 16dp, dialogs and large kiosk panels to 24 to 28dp, and PIN keys to 16 to 20dp.

Elevation is tonal. Step surfaces through `surface-container-lowest`, `surface-container-low`, `surface-container`, `surface-container-high`, and `surface-container-highest` before using shadow. Shadows stay limited to components whose component tokens require them. A theme switch changes role values, not layout.

Interactive states use state layers on top of the role pair: hover, focus, pressed, dragged, and disabled. Focus stays visible in every state and never hides behind a pointer-only affordance.

== 6. Adaptive layout and breakpoints

Firecrawl scrape of the Material 3 breakpoints page on 2026-12-15 records five width breakpoints, renamed from window size classes:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Breakpoint*], [*Width*], [*Panes*], [*Navigation*], [*LockSys surface use*]), [Compact], [Under 600dp], [1], [Navigation bar or modal expanded navigation rail], [Operator and recipient phone PWA frames at 390 x 844dp], [Medium], [600 to 839dp], [1 recommended, 2 for low-density content], [Navigation bar or navigation rail], [Tablet office review and hands-on operator use], [Expanded], [840 to 1199dp], [1 or 2 recommended], [Collapsed or modal navigation rail], [Small office browser window], [Large], [1200 to 1599dp], [2 recommended], [Collapsed or expanded navigation rail], [Office web at 1440 x 900px canvas], [Extra-large], [1600dp and above], [1 to 3 recommended], [Expanded navigation rail], [Wide office monitors and kiosk landscape])]]

Navigation rules from the M3 navigation rail overview and guidelines:

- Use a navigation rail on medium, expanded, large, or extra-large windows with 3 to 7 destinations and an optional FAB.
- Use a navigation bar on compact windows; never show a navigation bar and a navigation rail at the same time.
- Keep the rail in the same place across screens. An expanded rail names destinations in text; a collapsed rail keeps accessible labels and the selected indicator.
- Kiosk screens use large-screen pane layouts, not multi-step navigation chrome. Every visible action stays at 48dp or larger.

== 7. Components per surface

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Surface*], [*Primary components*], [*Layout and target rules*]), [Office web (Material 3 adaptive)], [Expanded or collapsed navigation rail, top app bar, cards, data tables and lists, filter chips, search bar, filled, tonal, outlined, and text buttons, FAB for one primary creation action, dialogs at 28dp radius, side sheets, snackbars, outlined text fields, status chips, tooltips], [Use the 1440 x 900px board. Comfortable density on forms and dialogs; compact density only inside pointer-driven table rows. 24px minimum pointer target, 48px preferred for touch-capable rows.], [Kiosk (Material 3 large-screen)], [Top app bar with service context and high-contrast toggle, large cards and panes for each step, filled and tonal buttons, chips for progress and state, large PIN keypad, dialogs and full-width sheets, persistent help action], [48dp minimum target on every control. One primary action per pane. High-contrast role pairing swaps to the strongest surface and on-surface contrast. Session wipe clears credential text at timeout and privacy clear.], [Operator PWA (Material 3 phone)], [Top app bar, navigation bar with three or fewer destinations, stacked cards, stepper rows, filled button for the next physical step, tonal button for support or recovery, chips for queued and stale states, bottom sheets, snackbars], [48dp minimum target. Primary action stays in the lower reach area. Offline and stale states show a banner with text, not colour alone.], [Recipient PWA (Material 3 phone)], [Top app bar, cards for parcel, rental, credential, and notice records, segmented buttons for duration or options, filter chips, wallet card, banner for expired or overdue state, filled and tonal buttons], [48dp minimum target. Credential values stay behind the wallet gate. Every price, locker identity, and expiry stays visible in text at 200 percent font scaling.], [API documentation (Material 3 web)], [Same tokens and typography as office web, documentation navigation rail, code blocks, cards, callouts, tables], [Keeps the same contrast and focus rules. Mark every example as Proposed until an endpoint exists.], [CLI (terminal conventions)], [Text help, status words, exit codes, machine-readable output mode], [No GUI component. Status is carried in words, never colour alone. Progress and errors stay off standard output.])]]

== 8. State vocabulary

Every list, form, and task surface covers these states. Frames 23 and page builders show the visual specimens.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Code*], [*State*], [*Material 3 treatment*]), [LDG], [Loading], [Skeleton rows on `surface-container-low` plus a text status and progress indicator. Reduced motion removes shimmer.], [EMP], [Empty], [Card on `surface-container-low` with a text explanation and one clear next action.], [ERR], [Error], [`error-container` with `on-error-container` text, an error icon with text label, and a recovery action. Field errors sit beside the field and link to its label.], [OFF], [Offline], [Extended warning role container with text naming what is queued or denied. No success wording.], [STL], [Stale], [Banner states the disconnect time and stops value patching until reconnect.], [DEN], [Denied], [Text names the denial without protected content. The API enforces the denial.], [EXP], [Expired], [Expired credential or session text with a re-issue or sign-in action.], [PART], [Partial], [Lists completed and failed steps in text beside the affected step.])]]

== 9. Accessibility floor

- Target WCAG 2.2 AA checks and claim no compliance from this document. C-71 keeps the governing WCAG edition contested; screen checks target 2.2 AA as a candidate.
- Keep every touch target at least 48 by 48dp on phone, kiosk, and touch-capable surfaces. Pointer-only office rows keep at least 24 CSS pixels in each dimension.
- Pair every colour with text or an accessible label. Keep visible focus on all interactive elements and never remove focus indicator on state change.
- Honour reduced motion, 200 percent font scaling, high contrast, and keyboard order. Dialogs trap focus, close on Escape, and return focus to the trigger.
- Carry OD-07 forward: the source input border pair measures 1.5:1 against a 3:1 requirement. The theme fix lands with the generated theme file.

== 10. Business wording rules

- Unlock ladder: credential accepted, command submitted, acknowledged, door observed, item retrieved. Writers render only the strongest observed step (BR-19, PHY-RULE-1 from Phase 03).
- Offline states say Queued and name device storage. Queued sends no success claim (SEC offline rows, fail-closed default).
- Pricing screens label every sample rate as an Assumption next to its line. Open tensions (metering start) render as warning cards, never as silent choices.
- Custody screens name the holder and the evidence that moved custody. Assignment screens name the binding, never occupancy, before door evidence exists.

== 11. Screen-by-screen details

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Surface detail file*], [*Screens covered*]), [m3/README.md], [Index and shared reading rules], [m3/office-web.md], [SCR-OFF-001 to SCR-OFF-030], [m3/office-web-modules.md], [MOD-01 to MOD-15 office functionality, page variants, and FR mapping], [m3/kiosk.md], [SCR-KIOSK-001 to SCR-KIOSK-012], [m3/kiosk-modules.md], [MOD-01 to MOD-15 kiosk relevance, session flows, device signals, and failure branches], [m3/package-manifest.md], [Documentation, builder, frame, image, PDF, annotation, token, book, and test packages], [m3/operator.md], [SCR-OPS-001 to SCR-OPS-011], [m3/recipient.md], [SCR-REC-001 to SCR-REC-012], [m3/api-cli.md], [SCR-CLI-001 to SCR-CLI-004 and API documentation surface])]]

== 12. Traceability and status note

Writers trace LockSys token values and contrast pairs to `design/mockups/design-tokens.json`, screen IDs to screen-inventory.md, and component IDs to component-inventory.md. Writers trace external Material 3 facts to Context7 `/websites/m3_material_io` and Firecrawl retrievals on 2026-12-15:

- Context7 query on tokens, colour roles, typography, shape, and elevation returned the three token classes, 15 baseline plus 15 emphasized styles, shape corner radii 4/8/12/16/28dp, tonal surface container roles, and navigation rail guidance.
- Firecrawl scrape `https://m3.material.io/foundations/layout/breakpoints` returned Compact under 600dp, Medium 600 to 839dp, Expanded 840 to 1199dp, Large 1200 to 1599dp, Extra-large 1600dp and above, pane counts, and navigation component selection.
- Firecrawl scrape `https://m3.material.io/styles/color/roles` returned 26 standard colour roles in six groups and the intended pairing and layering rules.
- Firecrawl scrape `https://m3.material.io/components/navigation-rail/overview` returned navigation rail use on medium through extra-large windows with 3 to 7 destinations plus an optional FAB.

Writers mark every generated role value, component mapping, screen rule, and responsive rule Proposed or Assumption until a theme file and UI review exist. Writers claim no accessibility compliance and no built interface from this document. Approval record: none. Approver: Unknown. Date: 2026-12-15.
