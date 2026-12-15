# LockSys Design Systems: Fluent 2 and Material Design 3

Status: Proposed. The Fluent 2 consultant and the Material Design 3 consultant write this document jointly. Writers assign one design system to each LockSys surface, map the current LockSys tokens into each system, and mark every generated colour value as an Assumption until a theme file states the value. Writers claim no accessibility compliance and no built interface from this document.

Governing standards:

- ISO 9241-210:2019 governs the human-centred design process for this document. The standards register states the scope as human-centred design covering UX research and usability evaluation steps (`docs/00-framework/standards-register.md`, ISO publisher page retrieved 2026-12-15).
- WCAG 2.2 governs accessibility checks for every user interface in this document. The standards register states the same scope for WCAG 2.2 (W3C publisher page retrieved 2026-12-15). Writers target WCAG 2.2 AA checks and claim no compliance.
- ISO/IEC 26514:2022 governs user guide and admin guide documents that teams later derive from the rules in this document. The standards register states that scope (ISO publisher page retrieved 2026-12-15).

Owner roles:

- UX Consultant, Microsoft Fluent 2: owns Section 2 and the Fluent 2 side of Sections 4 and 5.
- UX Consultant, Material Design 3: owns Section 3 and the Material Design 3 side of Sections 4 and 5.
- UI Designer (`docs/01-roles/ui-designer.md`): owns the token files, the frame updates in Section 6, and the open decisions in Section 7.

## 1. Purpose and system selection

Writers select one primary design system per surface so that each surface team consumes one token vocabulary, one component set, and one focus and target rule set. Writers keep the current LockSys palette, type sizes, and spacing scale from [design tokens](../../../../design/mockups/design-tokens.json) as the shared brand input. Each system then generates its own theme from that input by its own method (Section 4).

| Surface | Design system | Rationale |
|---|---|---|
| Web office | Microsoft Fluent 2 | Writers run tenant admin, site management, billing, maintenance, and evidence work as desktop-class productivity tasks with dense data grids, tables, filters, and dialogs. Fluent 2 supplies the token layers, type ramp, and component set for that work (Section 2). |
| Mobile customer app | Material Design 3 | Writers build Android-first customer flows for rental confirmation, credential display, QR presentation, and pickup. Material Design 3 supplies expressive components, dynamic colour from a seed, and tonal surface hierarchy (Section 3). |
| Mobile courier and staff app | Material Design 3 | Writers reuse the customer app system for courier deposit and staff patterns so that couriers and customers share cards, chips, and status treatments. Teams keep one M3 theme for both apps. |
| Kiosk | Material Design 3, large-screen adaptation | Writers keep the 44px minimum touch targets already stated for frames M4 and M6 in [screens-reference.md](../../../../design/docs/screen-inventory.md) and raise every target to at least that size. Writers adapt M3 layout and surface containers to the large touch screen and keep PIN and credential entry patterns from M6 and M7. |
| CLI | Terminal conventions, no GUI design system | Writers apply CLI conventions instead of a GUI system: teams print a help text for every command, return documented exit codes for every outcome, and emit a machine-readable output mode for scripts. Writers keep 12-factor CLI app guidance as the reference frame for those three rules and mark implementation detail as a surface-phase decision. |
| Device and embedded UI | None | Writers assign no design system to controller firmware. Where a controller presents a display, writers apply the kiosk rules in Section 5 to that display. |

Writers record two tensions that surface phases must resolve. First, frames M5 draws a mobile pattern while contradiction C-07 keeps native mobile scope contested, as screens-reference.md already records. Second, the web rental frame M3 serves customers on a web surface, while this table assigns the desktop-class Fluent 2 system to web work. Section 6 keeps M3 on the Fluent 2 web ramp and Section 7 carries the customer web treatment as an open decision.

## 2. Fluent 2 for the web office

The Fluent 2 consultant owns this section.

### 2.1 Token method

Writers retrieved the Fluent 2 design tokens page on 2026-12-15 (https://fluent2.microsoft.design/design-tokens). The page states that Fluent uses two token layers. Global tokens store raw values, such as hex codes for colour, and also store typography, border radius, stroke width, and animation information. Alias tokens form the second layer and add semantic meaning to the stored values. The page also states that the token set supports operating system theming for light, dark, high-contrast, and branded elements and that the Fluent tokens support sufficient colour contrast across the system.

Writers map LockSys styles to alias tokens and never hardcode a raw hex value in a web office component. Writers consume these alias groups, which the Fluent 2 colour tokens page lists (https://fluent2.microsoft.design/color-tokens, retrieved through Firecrawl search on 2026-12-15):

- Neutral background and foreground groups, including `colorNeutralBackground1` and `colorNeutralForeground1` with hover, pressed, and selected variants.
- Brand background and foreground groups, including `colorBrandBackground` with hover, pressed, and selected variants, `colorBrandBackgroundStatic`, and `colorBrandForeground1`.
- Neutral stroke tokens for borders and dividers.
- Overlay and palette groups for dialogs and status colour, including `colorBackgroundOverlay` and the red palette background group.

Writers treat every alias value in a LockSys theme as per generated theme until the Fluent theme file states the value (Section 4).

### 2.2 Type scale method

Writers retrieved the Fluent typography page on 2026-12-15 (https://fluent2.microsoft.design/typography). The page states that the Fluent type ramp for web uses Segoe UI as the default typeface and that the Windows ramp uses Segoe UI Variable. The page lists the web ramp with named roles and size and line-height pairs, for example Caption 1 at 12px and 16px, Body 1 at 14px and 20px, Subtitle 1 at 20px and 26px, Title 1 at 32px and 40px, and Display at 68px and 92px.

Writers assign the web office to the Fluent web ramp and name Segoe UI Variable only for Windows-hosted surfaces. Writers record that split as a decision the Fluent consultant must confirm in OD-04 (Section 7), because the retrieved page assigns the Variable face to the Windows ramp and the Segoe UI face to the web ramp. Writers map current LockSys heading and body sizes to ramp roles by size first: Heading 1 at 32px and 40px maps to Title 1, Heading 3 at 20px and 28px maps near Subtitle 1, and Body at 14px and 20px maps to Body 1. Section 6 lists the resulting deltas.

### 2.3 Component set for the web office

Writers adopt this component set for every web office screen. Each component consumes alias tokens from Section 2.1 and current LockSys sizes from design-tokens.json Section 6 until the theme file replaces a value.

| Component | LockSys rule |
|---|---|
| Button | Writers style the primary action with the brand background alias group and the foreground alias the generated theme pairs with that background. Writers keep the current button heights: 32px small, 40px medium, and 48px large. |
| Card | Writers fill cards with the neutral background alias group, bound the card with a neutral stroke token, and apply the current shadow tokens until the theme file states elevation tokens. |
| DataGrid and table | Writers build every dense admin list as a DataGrid or table pattern (M1 dashboard lists, M10 billing tables, M11 work orders, M12 audit view). Writers bind header text, row text, and separators to neutral foreground and stroke aliases and keep row actions as text buttons with visible labels. |
| Navigation | Writers build the office navigation rail and top bar from neutral background and brand foreground aliases and mark the selected item with text and icon, never with colour alone. |
| Dialog | Writers place dialogs on the overlay alias group, trap focus inside the dialog, close on Escape, and return focus to the trigger, following the current modal rule in design-tokens.json Section 6. |
| Input | Writers bind the default border to a neutral stroke token, the hover border to a stronger neutral stroke, and the focus and error states to brand and error palette aliases. Section 5 records the known contrast failure on the current default border. |

### 2.4 Density and focus indicator rules

Writers set comfortable density as the office default across navigation, forms, and dialogs. Writers allow compact density only inside DataGrid and table rows where a pointer drives the input, and writers never apply compact density to a touch surface. Density changes change spacing tokens only. Density never shrinks a target below the rule in Section 5.

Writers never remove a focus indicator. Teams render a visible focus stroke around the focused component, keep the current 2px focus outline value from design-tokens.json Section 6 until the generated theme states a focus stroke value, and honour the high-contrast theme context that the retrieved Fluent tokens page describes. Microsoft Fluent web component theming exposes focus stroke controls, including `focusStrokeWidth`, in component theme keys (https://learn.microsoft.com/en-us/fluent-ui/web-components/getting-started/styling, retrieved through Firecrawl search on 2026-12-15). Writers record the exact LockSys focus stroke values as per generated theme.

## 3. Material Design 3 for the mobile apps and the kiosk

The Material Design 3 consultant owns this section.

### 3.1 Token classes

Writers retrieved the Material Design 3 design tokens overview on 2026-12-15 (https://m3.material.io/foundations/design-tokens/overview). The page states that Material Design has three token classes:

- Reference tokens (`md.ref...`) hold all available options with associated values, such as a colour hex code or a font size. Reference tokens do not change by context.
- System tokens (`md.sys...`) record decisions and roles that give the theme its character. Theming happens at this layer, and a system token can point to different reference tokens for a light or dark theme.
- Component tokens (`md.comp...`) assign design properties to elements inside a component, such as the container colour of a FAB in `md.comp.fab.primary.container.color`.

Writers build each M3 theme at the system layer. Writers name colour roles as system tokens, for example `md.sys.color.primary`, `md.sys.color.on-primary`, and `md.sys.color.primary-container`, and writers let component tokens consume those roles. Writers never hardcode a hex value in a component.

### 3.2 Colour roles

Writers retrieved the Material Design 3 colour roles page on 2026-12-15 (https://m3.material.io/styles/color/roles). The page states that Material Design 3 tokenizes colour roles, that teams apply colours only in the intended pairs and layering orders, and that the system builds accessible pairings such as a surface colour with its paired text colour. Writers use these role groups:

- Primary group: `primary` for high-emphasis fills, text, and icons, `on-primary` for text and icons on primary, `primary-container` for standout fills such as a FAB, and `on-primary-container` for text and icons on primary container.
- Secondary group: `secondary`, `on-secondary`, `secondary-container`, and `on-secondary-container` for less prominent elements such as filter chips and tonal buttons.
- Tertiary group: `tertiary`, `on-tertiary`, `tertiary-container`, and `on-tertiary-container` for contrasting accents and badges.
- Error group: `error`, `on-error`, `error-container`, and `on-error-container` for error states. The retrieved page states that error roles stay static in dynamic colour schemes and still adapt between light and dark themes.
- Surface group: `surface` as the default background, `on-surface` and `on-surface-variant` for text and icons on surfaces, and five surface container levels (`surface-container-lowest` through `surface-container-highest`) for cards, navigation areas, sheets, and dialogs. The retrieved page states that surface container roles help teams build hierarchy and nested containers.
- Outline group: `outline` for important boundaries such as a text field outline, and `outline-variant` for dividers and decorative elements. The retrieved page warns teams against using outline for dividers and against using outline-variant to define the boundary of a target.

Writers generate every role value from the LockSys seed colour in Section 4 and mark each generated value as per generated theme.

### 3.3 Type scale

Writers retrieved the Material Design 3 typography pages on 2026-12-15 (https://m3.material.io/styles/typography/overview and https://m3.material.io/styles/typography/type-scale-tokens). The pages state five type roles: display, headline, title, body, and label. The scale runs from Display Large to Label Small and carries 15 baseline styles plus 15 emphasized styles. The retrieved pages assign the plain typeface to smaller styles such as body and label and the brand typeface to larger styles such as display and headline, and the pages state Roboto as the default typeface for both. Writers record no example font sizes in this document because the retrieved page text does not state size values outside its interactive token modules. Teams read each size, weight, line height, and tracking value from the `md.sys.typescale...` tokens in the generated theme. Section 7 carries the Inter-versus-Roboto decision as OD-05.

### 3.4 Component set for the mobile apps and the kiosk

Writers adopt this component set for the customer app, the courier and staff app, and the kiosk pattern.

| Component | LockSys rule |
|---|---|
| Navigation bar | Writers fill the bar with a surface container role and mark the selected destination with icon, label, and the secondary or primary role the theme assigns. |
| FAB | Writers reserve the FAB for the single primary creation action on a screen (for example, start a deposit) and fill it with the primary container role pair. |
| Cards | Writers place rental, locker, parcel, and credential content on cards that consume surface container roles, and writers build hierarchy with tonal surface steps rather than shadow alone. |
| Chips | Writers use filter and locker-size chips with the secondary container pair and keep chip labels as text at body or label size. |
| Segmented duration picker | Writers present rental duration choices as a segmented control with one selected segment, a text label for every segment, and the current locker size and price beside the control. |
| Switch | Writers use switches for binary rental and notification settings only, pair every switch with a text label, and bind the off state to the surface container roles the retrieved roles page assigns to switches. |

### 3.5 Dynamic colour and tonal elevation

Writers retrieved the dynamic colour definition on the colour roles page: dynamic colour takes a single colour from a wallpaper or in-app content and creates an accessible colour scheme for the UI. Writers generate the LockSys M3 scheme from the single seed colour in Section 4 by that method and record the seed-scheme behaviour as a surface-phase decision in OD-10. Writers keep error roles static under dynamic colour, following the retrieved roles page statement.

Writers express elevation tonally. Writers step cards, sheets, dialogs, and navigation areas through the five surface container levels and reserve shadows for the small set of components the M3 component tokens assign shadows to. Writers retain the current LockSys shadow tokens from design-tokens.json Section 4 as the starting values until component tokens replace them.

## 4. Shared brand bridge

Writers keep one brand input for both systems: the LockSys blue seed colour Primary #1E40AF from design-tokens.json Section 1. Each system generates its theme from that seed by its own method. Fluent 2 generates brand and neutral alias values for the Fluent theme. Material Design 3 generates a colour scheme of system roles from the seed, by the dynamic colour method in Section 3.5. Writers mark every generated hex value an Assumption until a theme file in the repository states the value. No theme file exists at the time writers write this document, so writers state no generated hex value in this section.

| Current LockSys token (design-tokens.json) | LockSys use | Fluent 2 token or group | Material Design 3 system role | Value status |
|---|---|---|---|---|
| Primary #1E40AF | Primary actions, navigation, links | `colorBrandBackground` group | `md.sys.color.primary` | Seed stated. Generated values: Assumption, per generated theme. |
| Primary Light #3B82F6 | Hover states, secondary buttons | `colorBrandBackgroundHover` | `md.sys.color.primary` through component state tokens | Seed-side value stated. Generated values: Assumption. |
| Primary Dark #1E3A8A | Active states, focus indicators | `colorBrandBackgroundPressed`, plus focus stroke tokens | `md.sys.color.primary` through component state tokens | Seed-side value stated. Generated values: Assumption. |
| White #FFFFFF on Primary (Section 7 pair, 8.6:1 in source) | Text on primary buttons | Foreground alias the generated theme pairs with `colorBrandBackground` | `md.sys.color.on-primary` | Pair stated in source. Generated values: Assumption. |
| Neutral 900 #111827 | Headings | `colorNeutralForeground1` | `md.sys.color.on-surface` | Source value stated. Generated values: Assumption. |
| Neutral 700 #374151 | Primary text | `colorNeutralForeground1` | `md.sys.color.on-surface` | Source value stated. Generated values: Assumption. |
| Neutral 500 #6B7280 | Secondary text | Lower-emphasis neutral foreground alias, per generated theme | `md.sys.color.on-surface-variant` | Source value stated. Generated alias name and values: Assumption. |
| Neutral 50 #F9FAFB | Backgrounds | `colorNeutralBackground1` | `md.sys.color.surface` | Source value stated. Generated values: Assumption. |
| Neutral 100 #F3F4F6 | Card backgrounds | Neutral background alias for cards, per generated theme | `md.sys.color.surface-container` | Source value stated. Generated values: Assumption. |
| Neutral 200 #E5E7EB | Borders, dividers | Neutral stroke token group, per generated theme | `md.sys.color.outline-variant` for dividers, `md.sys.color.outline` for important boundaries | Source value stated. Generated values: Assumption. |
| Error #DC2626 | Error states, destructive actions | Red palette alias group, per generated theme | `md.sys.color.error` | Source value stated. Generated values: Assumption. |
| Error Light #FEE2E2 | Error backgrounds | Red palette background alias group, per generated theme | `md.sys.color.error-container` | Source value stated. Generated values: Assumption. |
| Secondary #059669 and Secondary Light #10B981 | Success states | Green palette alias group, per generated theme | No success role exists in the retrieved role groups. Writers carry success colour as a component-level Assumption (OD-06). | Source values stated. Both generated mappings: Assumption. |
| Accent #7C3AED | Highlights, badges, notifications | Brand or palette alias group, per generated theme | `md.sys.color.tertiary` and `md.sys.color.on-tertiary` | Source value stated. Generated values: Assumption. |
| Warning #D97706 and Warning Light #FEF3C7 | Warning states | Dark-orange palette alias group, per generated theme | No warning role exists in the retrieved role groups. Writers carry warning colour as a component-level Assumption (OD-06). | Source values stated. Both generated mappings: Assumption. |
| Info #2563EB and Info Light #DBEAFE | Informational messages | `colorBrandForeground1` group and brand background variants, per generated theme | No info role exists in the retrieved role groups. Writers carry info colour as a component-level Assumption (OD-06). | Source values stated. Generated values: Assumption. |

Writers keep the remaining current tokens as shared input until a theme file replaces them: the Inter type sizes in design-tokens.json Section 2, the 4px-based spacing scale in Section 3, and the radius and shadow tokens in Section 4. Writers record the known gaps exactly as design-tokens.json records them: Neutral 400, Neutral 600, and Neutral 800 stay Unknown, dark mode colour tokens stay Unknown, and spacing steps with no stated value stay Unknown.

## 5. Accessibility rules per system

Writers target WCAG 2.2 AA checks on every surface and claim no compliance from any statement in this document. Teams run the checks per frame and record results in the verification artifacts. The Fluent consultant owns the web office rows. The Material Design 3 consultant owns the mobile and kiosk rows.

### 5.1 Contrast pairs the source already states

Writers restate the contrast pairs from design-tokens.json Section 7. Writers copy the ratios from the source and claim no measured result. Writers carry the failing input border row forward as a defect for OD-07.

| Element | Foreground | Background | Ratio in source | Requirement in source | Status |
|---|---|---|---|---|---|
| Body text | Neutral 700 #374151 | White #FFFFFF | 10.4:1 | At least 4.5:1 | Proposed |
| Secondary text | Neutral 500 #6B7280 | White #FFFFFF | 5.9:1 | At least 4.5:1 | Proposed |
| Primary button | White #FFFFFF | Primary #1E40AF | 8.6:1 | At least 4.5:1 | Proposed |
| Error text | Error #DC2626 | White #FFFFFF | 5.6:1 | At least 4.5:1 | Proposed |
| Link text | Primary #1E40AF | White #FFFFFF | 8.6:1 | At least 4.5:1 | Proposed |
| Input border | Neutral 200 #E5E7EB | White #FFFFFF | 1.5:1 | At least 3:1 for UI components, flagged in source as needing the focus state | Proposed, fails stated requirement |
| Focus indicator | Primary #3B82F6 | White #FFFFFF | 5.0:1 | At least 3:1 | Proposed |

### 5.2 Web office rules (Fluent 2)

- Writers keep standard text at a contrast ratio of at least 4.5:1 and large text at at least 3:1. The retrieved Fluent typography page states the same thresholds.
- Writers keep a visible focus indicator on every interactive element in keyboard order and honour the high-contrast theme context (Section 2.4).
- Writers keep every pointer target at least 24 CSS pixels in each dimension and prefer the current button heights of 32px, 40px, and 48px from design-tokens.json Section 6. Writers treat touch use of the office web UI as a kiosk or mobile case instead.
- Writers never encode locker status, alarm state, or payment state with colour alone. Writers pair every status colour with a text label or an icon with a text alternative.

### 5.3 Mobile app rules (Material Design 3)

- Writers pair colour roles exactly as the retrieved roles page directs: primary with on-primary, primary-container with on-primary-container, error with on-error, and surface roles with on-surface or on-surface-variant. Writers retest contrast after any dynamic colour change.
- Writers size every touch target at least 48 by 48dp. Firecrawl search retrieved the Material Design guidance on 2026-12-15 (https://m3.material.io/foundations/designing/structure) stating that teams consider touch targets of at least 48 by 48dp for most platforms.
- Writers keep text labels on every icon-only control and keep status text beside every status colour dot.
- Writers honour the reduced-motion rule that design-tokens.json Section 5 cites from EXPERIENCE.md, and writers test every flow with large text settings before release.

### 5.4 Kiosk rules

- Writers keep every kiosk target at least 44 by 44px, following the existing rule for frames M4 and M6 in screens-reference.md and design-tokens.json. Writers treat 44px as a floor and enlarge primary actions past that floor where space allows.
- Writers keep PIN entry, QR presentation, and RFID prompts usable with gloves and at arm length: large type from the display and headline roles, high tonal separation between card and background, and no hover-only affordance.
- Writers present errors as text beside the affected control, following the error role pair rule in Section 5.3.

### 5.5 CLI rules

- Writers print help text to standard output for every command and document every exit code beside the help.
- Writers never encode success, warning, or failure with colour alone in terminal output. Writers print a text status word for every result and keep the machine-readable mode free of colour and decoration.

## 6. What changes from the M1 to M12 generic frames

Writers keep the frames M1 to M12 in [screens-reference.md](../../../../design/docs/screen-inventory.md) as the layout and content record. Writers change no frame ID, no screen purpose, and no requirement citation. Writers reskin each frame with the system this document assigns to its surface. New surface frames that carry S, W, A, and C prefixes in the surface phases adopt these systems at creation; writers do not restyle the M frames into those frames.

| Frame | Surface assignment | Change writers apply |
|---|---|---|
| M1 tenant admin dashboard (web) | Fluent 2 | Writers restyle dashboard lists as DataGrid patterns and bind cards and alerts to neutral and brand aliases. |
| M2 facility locker map (web) | Fluent 2 | Writers restyle the map panel and locker detail card with Fluent neutral and stroke aliases and keep the out-of-service text label. |
| M3 rental flow (web) | Fluent 2 | Writers restyle the size, duration, payment, and credential steps with Fluent components. OD-08 in Section 7 tracks the customer-facing web treatment. |
| M4 rental flow (kiosk) | Material Design 3, large-screen | Writers rebuild the steps with M3 cards, chips, and a segmented duration picker at kiosk target sizes. |
| M5 rental confirmation (mobile) | Material Design 3 | Writers restyle the confirmation and credential prompt with M3 cards and roles. Contradiction C-07 on mobile scope stays open. |
| M6 credential entry with PIN (kiosk and web pattern) | Kiosk: Material Design 3. Web pattern: Fluent 2 | Writers split the pattern by surface and keep the PIN pad at kiosk sizes on the kiosk variant. |
| M7 credential methods (mobile and kiosk pattern) | Material Design 3 | Writers restyle QR and RFID panels and the guest grant panel with M3 cards and surface roles. |
| M8 parcel courier deposit (staff app pattern) | Material Design 3 | Writers restyle the deposit flow with M3 cards, chips, and a FAB for the primary deposit action. |
| M9 parcel pickup with overdue banner (mobile and kiosk pattern) | Material Design 3 | Writers restyle the pickup screen and carry the overdue state as an error-container banner with text. |
| M10 billing (web) | Fluent 2 | Writers restyle plan, invoice, and usage tables as DataGrid patterns. |
| M11 maintenance work orders (web) | Fluent 2 | Writers restyle work order lists and assignment panels with Fluent DataGrid and dialog patterns. |
| M12 evidence and audit view (web, admin only) | Fluent 2 | Writers restyle the custody timeline and audit table with Fluent patterns and keep the admin-only marker in the frame. |

Token deltas writers apply to the generic frames:

- Colour: writers replace direct hex fills with Fluent alias tokens on web frames and with M3 system roles on mobile and kiosk frames. Writers keep Primary #1E40AF as the seed on every frame and mark generated values per Section 4.
- Type: writers map Inter sizes to Fluent web ramp roles on web frames and to M3 type roles on mobile and kiosk frames. Writers keep Caption at 11px only where a current frame already uses it and otherwise move small text to the nearest ramp role.
- Spacing: writers keep the current spacing scale values from design-tokens.json Section 3. Writers map each step into the host system spacing tokens by value and leave unstated steps Unknown.
- Radius and shadow: writers keep the current radius tokens and apply shadow tokens on web frames until Fluent elevation tokens land. Writers replace shadow-led card hierarchy on mobile and kiosk frames with tonal surface container steps (Section 3.5).
- Targets: writers override the 32px small button height on every touch surface. Mobile targets follow the 48dp minimum and kiosk targets follow the 44px floor (Section 5).
- Dark mode: writers state no dark mode values. Both systems support theme contexts, but LockSys dark values stay Unknown until a generated theme states them.

## 7. Open decisions for surface phases

Writers assign each decision to one owner. The owner records the decision in the surface phase document and updates this document or the theme file before builders consume the value.

1. OD-01: Confirm the expansion of the S, W, A, and C frame prefixes and assign frame IDs for the new surface frames. Owner: UI Designer.
2. OD-02: Generate the Fluent 2 theme from the seed colour #1E40AF, publish every alias value, and retire the Assumption marks in Section 4 for web tokens. Owner: UX Consultant, Microsoft Fluent 2, with the UI Designer.
3. OD-03: Generate the Material Design 3 colour scheme from the seed colour #1E40AF, publish every `md.sys.color` value, and retire the Assumption marks in Section 4 for mobile and kiosk tokens. Owner: UX Consultant, Material Design 3, with the UI Designer.
4. OD-04: Decide whether Windows-hosted office surfaces use Segoe UI Variable and whether the web office stays on the retrieved web ramp Segoe UI default. Owner: UX Consultant, Microsoft Fluent 2.
5. OD-05: Decide whether mobile and kiosk surfaces keep Inter from design-tokens.json or adopt the retrieved Material Design default typeface for plain and brand roles. Owner: UX Consultant, Material Design 3, with the UI Designer.
6. OD-06: Decide the success, warning, and info colour mappings for Material Design 3 surfaces, since the retrieved role groups carry no such roles. Owner: both UX consultants jointly, UI Designer approves.
7. OD-07: Fix the input border contrast failure (Neutral 200 on white at 1.5:1 against a stated 3:1 requirement) in the Fluent theme and the M3 outline role choice, then retest the pair. Owner: UI Designer, with the Fluent 2 consultant.
8. OD-08: Confirm the exact Fluent neutral stroke alias names and focus stroke values in the generated theme, and confirm the customer-facing treatment of the web rental flow M3. Owner: UX Consultant, Microsoft Fluent 2.
9. OD-09: Confirm the office pointer target minimum and the comfortable and compact density breakpoints through usability evaluation under ISO 9241-210. Owner: UI Designer.
10. OD-10: Decide whether the mobile apps apply the seed-generated scheme only or accept device dynamic colour, and retest every colour pair under the chosen behaviour. Owner: UX Consultant, Material Design 3.
11. OD-11: Confirm the large-screen M3 adaptation for the kiosk, including breakpoints and the 44px target floor at large sizes. Owner: UX Consultant, Material Design 3, with the UI Designer.

## Traceability and status note

Writers trace current LockSys tokens, component values, and contrast pairs to [design tokens](../../../../design/mockups/design-tokens.json) Sections 1 to 7. Writers trace frame IDs, surfaces, and requirement citations to [screens-reference.md](../../../../design/docs/screen-inventory.md). Writers trace standards scope statements to [standards-register.md](../../../00-framework/standards-register.md). Writers trace every external design system fact to a Firecrawl CLI retrieval on 2026-12-15:

- https://fluent2.microsoft.design/design-tokens: global and alias token layers, raw value storage, light, dark, high-contrast, and branded theming support.
- https://fluent2.microsoft.design/color-tokens: alias names including `colorNeutralBackground1`, `colorNeutralForeground1`, and `colorBrandBackground` with state variants. Firecrawl search retrieved this content on 2026-12-15. A direct Firecrawl scrape retry on 2026-12-15 returned a connection-closed error, so writers cite the search retrieval and mark exact alias names for confirmation in OD-08.
- https://fluent2.microsoft.design/typography: web ramp on Segoe UI, Windows ramp on Segoe UI Variable, named ramp roles with size and line-height pairs, and the 4.5:1 and 3:1 text contrast thresholds.
- https://m3.material.io/foundations/design-tokens/overview: reference, system, and component token classes, token name parts, and dynamic colour support through tokens.
- https://m3.material.io/styles/color/roles: role groups, intended pairings, surface container levels, outline rules, static error roles under dynamic colour, and the dynamic colour definition.
- https://m3.material.io/styles/typography/overview and https://m3.material.io/styles/typography/type-scale-tokens: display, headline, title, body, and label roles, baseline and emphasized style sets, and Roboto as the default typeface.
- https://m3.material.io/foundations/designing/structure: 48 by 48dp touch target guidance, retrieved through Firecrawl search on 2026-12-15.
- https://learn.microsoft.com/en-us/fluent-ui/web-components/getting-started/styling: Fluent web component focus stroke theme keys, retrieved through Firecrawl search on 2026-12-15.

Writers state no generated hex value for any Fluent alias token or M3 system role. Writers mark each generated value an Assumption until a theme file exists. Writers mark every system assignment, component rule, and generated mapping Proposed until the UI Designer reviews the surface frames and a test record exists. Writers dispatched no subagents for this document and claim no accessibility compliance from it.
