# LockSys Design System: Material Design 3

Status: Proposed. The UX Consultant for Material Design 3 and the UI Designer write this document jointly. Writers assign one design system to every LockSys interactive surface, map the current LockSys tokens into Material 3 roles, document screen-by-screen treatment in the design pack, and mark every generated colour value as an Assumption until a theme file states the value. Writers claim no accessibility compliance and no built interface from this document.

This document supersedes the earlier mixed-dialect assignment. Material 3 now covers office web, kiosk, operator, recipient, and API documentation surfaces. CLI keeps terminal conventions. The ruling is recorded in the LockSys decision log.

Governing standards:

- ISO 9241-210:2019 governs the human-centred design process for this document. The standards register states the scope as human-centred design covering UX research and usability evaluation steps (`docs/00-framework/standards-register.md`, ISO publisher page retrieved 2026-12-15).
- WCAG 2.2 governs accessibility checks for every user interface in this document. The standards register states the same scope for WCAG 2.2 (W3C publisher page retrieved 2026-12-15). Writers target WCAG 2.2 AA checks and claim no compliance. Contradiction C-71 keeps the governing WCAG edition contested.
- ISO/IEC 26514:2022 governs user guide and admin guide documents that teams later derive from the rules in this document. The standards register states that scope (ISO publisher page retrieved 2026-12-15).

Owner roles:

- UX Consultant, Material Design 3: owns Sections 1 to 5 and the surface component mappings in Section 6.
- UI Designer (`docs/01-roles/ui-designer.md`): owns token files, the screen detail files under `design/docs/m3/`, and the open decisions in Section 9.
- Frontend, Mobile, and Embedded engineers: consume M3 system roles and component tokens in their surface specifications.

## 1. Purpose and system selection

Writers select one design system across interactive surfaces so every team consumes one token vocabulary, one component set, one focus rule, and one target rule. Writers keep the current LockSys palette, type sizes, and spacing scale from [design tokens](../../../../design/mockups/design-tokens.json) as the shared brand input and map it to Material 3 system roles.

| Surface | Material 3 treatment | Rationale |
|---|---|---|
| Web office | Material 3 adaptive: expanded or collapsed navigation rail on Medium through Extra-large windows, navigation bar on Compact, top app bar, data tables, cards, filter chips, dialogs, side sheets | Dense administration, tenant switching, tables, and dialogs match adaptive panes and Material 3 components. |
| Mobile customer app | Material 3 phone: top app bar, navigation bar with five destinations or fewer, stacked cards, segmented buttons, filter chips, bottom sheets, banners, FAB only for one primary action | Touch-first rental, pickup, credential wallet, and notice tasks match Material 3 phone patterns. |
| Mobile courier and staff app | Material 3 phone with stacked task cards, stepper rows, filled primary action in the lower reach area, tonal recovery actions, state chips | Couriers and staff share the customer app theme and card, chip, and button vocabulary. |
| Kiosk | Material 3 large-screen: large panes, 24 to 28dp cards, pill filled and tonal buttons, text chips, 48dp minimum targets, high-contrast role pairing, no navigation rail | Walk-up tasks are linear and need large targets, clear pane hierarchy, and persistent help. |
| API documentation surface | Material 3 adaptive web: navigation rail, top app bar, code cards, callouts, tables | Integrators see the same hierarchy, focus, and status language as office users. |
| CLI | Terminal conventions, no GUI component | Help text, status words, exit codes, and machine-readable output serve scripted use. |
| Device and embedded UI | No design system for controller firmware; where a controller shows a display, apply kiosk large-screen rules | Firmware has no human interface unless a device profile states one. |

Writers record two tensions that surface phases keep visible. First, frame M5 draws a mobile pattern while contradiction C-07 keeps native mobile scope contested in [screen inventory](../../../../design/docs/screen-inventory.md). Second, sponsor approval of the channel set stays pending under DEC-P00-01; writers design responsive web and PWA forms and label native forms Proposed.

## 2. Verified Material 3 context

Writers verified the external Material 3 facts in this document on 2026-12-15 with Context7 and Firecrawl. Writers cite no unverified Material 3 claim.

### 2.1 Context7 retrieval

Context7 library `/websites/m3_material_io` returned these facts for the queries on tokens, colour roles, typography, shape, and navigation rail:

- Material 3 has three token classes: reference tokens (`md.ref...`) hold raw values, system tokens (`md.sys...`) carry theme decisions and roles, and component tokens (`md.comp...`) bind component properties to system roles. Components consume system and component tokens, never raw hex values.
- The type system has one scale with 15 baseline styles and 15 emphasized styles from Display Large to Label Small across display, headline, title, body, and label roles.
- Shape token defaults use corner radii 4dp extra-small, 8dp small, 12dp medium, 16dp large, and 28dp extra-large.
- Tonal surface roles (`surface-container-lowest` through `surface-container-highest`) replaced elevation-based surface overlays; components update to these roles.
- Navigation rails serve medium, expanded, large, and extra-large windows and hold 3 to 7 destinations plus an optional FAB.

### 2.2 Firecrawl retrieval

Firecrawl scrapes of `https://m3.material.io/foundations/layout/breakpoints`, `https://m3.material.io/styles/color/roles`, and `https://m3.material.io/components/navigation-rail/overview` on 2026-12-15 returned:

- Breakpoint widths: Compact under 600dp, Medium 600 to 839dp, Expanded 840 to 1199dp, Large 1200 to 1599dp, Extra-large 1600dp and above.
- Pane guidance: single pane on Compact and Medium; one or two panes on Expanded and Large; one to three panes on Extra-large.
- Navigation selection: navigation bar on Compact; collapsed, modal expanded, or standard expanded navigation rail on larger widths; never show a navigation bar and rail together.
- Colour roles: 26 standard roles in six groups: primary, secondary, tertiary, error, surface, and outline. Roles pair with their `on` partner, containers are fills rather than text colours, and error roles stay static under dynamic colour.
- Navigation rail use on medium through extra-large windows with 3 to 7 destinations and an optional FAB.

## 3. Token method and colour roles

Writers build each theme at the system layer. Writers name colour roles as system tokens and let component tokens consume them. Writers never hardcode a hex value in a component. The mapping below replaces the earlier mixed-system mapping.

| LockSys source token | Source value | Material 3 role | Status rule |
|---|---|---|---|
| Primary | #1E40AF | `md.sys.color.primary` | Seed stated. Generated scheme values are Assumption. |
| On primary | #FFFFFF | `md.sys.color.on-primary` | Source pair states 8.6:1. Generated values are Assumption. |
| Primary Light | #3B82F6 | `md.sys.color.primary` state layer and focus indicator | Focus pair states 5.0:1 against white. Generated values are Assumption. |
| Primary Dark | #1E3A8A | `on-primary-container` or pressed state | Source value; generated role value is Assumption. |
| Accent | #7C3AED | `md.sys.color.tertiary`, `tertiary-container`, and paired `on` roles | Generated values are Assumption. |
| Neutral 50 | #F9FAFB | `md.sys.color.surface` | Generated values are Assumption. |
| Neutral 100 | #F3F4F6 | `md.sys.color.surface-container-low` | Generated values are Assumption. |
| White | #FFFFFF | `surface-container-lowest` or card surface | Generated values are Assumption. |
| Neutral 200 | #E5E7EB | `md.sys.color.outline-variant` for dividers and `outline` for boundaries | Input border pair measures 1.5:1 in source against a 3:1 requirement; OD-07 stays open. |
| Neutral 500 | #6B7280 | `md.sys.color.on-surface-variant` | Source value; generated role value is Assumption. |
| Neutral 700 | #374151 | `md.sys.color.on-surface` | Source value; generated role value is Assumption. |
| Neutral 900 | #111827 | `md.sys.color.on-surface` | Source value; generated role value is Assumption. |
| Error | #DC2626 | `md.sys.color.error` | Error roles stay static under dynamic colour. |
| Error Light | #FEE2E2 | `md.sys.color.error-container` | Paired with `on-error-container`. |
| Secondary | #059669 | Extended success role | Core Material 3 has no success role; component mapping stays OD-06. |
| Warning | #D97706 | Extended warning role | Core Material 3 has no warning role; component mapping stays OD-06. |
| Info | #2563EB | Extended info role | Core Material 3 has no info role; component mapping stays OD-06. |

Writers use the six role groups according to intent: primary for the strongest action and active state; secondary for less prominent selected and tonal actions such as filter chips; tertiary for contrasting badges and highlights; error for failure and destructive actions; surface roles for backgrounds and nested containers; outline for boundaries and dividers. Writers never put text or icons directly on a container role without its paired `on` role. Writers never use `outline-variant` as the boundary of an interactive target.

Writers generate theme values from the #1E40AF seed. Writers record generated role values as Assumption until a theme file exists in the repository and mark dynamic colour behaviour in OD-10.

## 4. Typography and type roles

Writers map the LockSys type scale to Material 3 roles by size and weight until a generated typescale exists. Writers read exact size, weight, line height, and tracking from `md.sys.typescale.*` tokens when a theme file states them.

| LockSys style | Current size | Material 3 role | Use |
|---|---|---|---|
| Heading 1 | 32px bold | Headline Medium | Page title on office and kiosk headers |
| Heading 2 | 24px bold | Headline Small | Major pane title |
| Heading 3 | 20px semibold | Title Large | Section heading and card group title |
| Card title | 15 to 16px bold | Title Medium | Card and dialog heading |
| Body | 14px regular | Body Medium | Primary reading text and table cells |
| Small body | 12 to 13px regular | Body Small | Supporting detail and helper text |
| Label | 11 to 12px bold | Label Medium or Label Small | Buttons, chips, table headers, overline |

Writers keep plain typeface for body and label styles and may use the brand typeface for display and headline styles once a theme file states the font. Writers record the Inter versus Roboto choice in OD-05.

## 5. Shape, elevation, and adaptive layout

Writers use the Material 3 shape scale: 4dp extra-small for tight inline chips, 8dp small, 12dp medium for inputs and inner containers, 16dp large for cards, banners, and panels, and 28dp extra-large for dialogs, sheets, and large kiosk panes. Buttons, chips, and active navigation indicators use pill shapes.

Writers express elevation through tonal surface container steps rather than shadow first. Writers use `surface-container-lowest` for raised cards on low surfaces, `surface-container-low` for page cards, `surface-container` for nested panels, and higher containers for dialogs and overlays. Writers reserve shadows for components whose component token requires them. Writers build light and high-contrast theme contexts from the same role map.

Adaptive layout follows the verified breakpoint table:

| Breakpoint | Width | Panes | Navigation | LockSys use |
|---|---|---|---|---|
| Compact | Under 600dp | 1 | Navigation bar or modal expanded navigation rail | Operator and recipient phone PWA at 390 x 844dp |
| Medium | 600 to 839dp | 1, 2 for low-density content | Navigation bar or navigation rail | Tablet office review and hands-on operator use |
| Expanded | 840 to 1199dp | 1 or 2 | Collapsed or modal expanded rail | Small office browser window |
| Large | 1200 to 1599dp | 2 | Collapsed or expanded rail | Office web frame at 1440 x 900px |
| Extra-large | 1600dp and above | 1 to 3 | Expanded rail | Wide office monitors and landscape kiosk panes |

Writers keep panes in reading order when switching breakpoints and keep task order, labels, and focus order unchanged. Writers redesign no task for a second form factor. Writers keep the navigation rail in the same place on every office screen and never show a navigation bar and rail at the same time.

## 6. Component mapping per surface

| Surface | Required components and rules |
|---|---|
| Office web (adaptive) | Expanded or collapsed navigation rail with 3 to 7 top-level facets plus optional FAB; top app bar with tenant and site context; cards and data tables on surface containers; filter chips and search field; filled, tonal, outlined, and text buttons; dialogs at 28dp radius with focus trap and Escape close; side sheets for detail edits; snackbars; outlined text fields with error text beside the field; status chips always paired with text. |
| Kiosk (large-screen) | Top app bar with service context, high-contrast toggle, and session timer; large pane cards at 24 to 28dp radius; one primary filled action per pane; tonal secondary actions; text chips for progress and state; 48dp minimum keypad; full-width sheets and dialogs; persistent help action; privacy clear overlay on surface-container-highest. |
| Operator and recipient (phone) | Top app bar; navigation bar with five destinations or fewer; stacked cards; stepper rows; segmented buttons for duration and options; filter chips; filled primary action in the lower reach area; tonal recovery action; state chips and banners; bottom sheets; switches for binary settings only. |
| API documentation (adaptive web) | Same tokens and components as office web; documentation navigation rail; code cards with copy action labelled in text; callout containers for info, warning, and error; endpoint tables; status chips with text labels. |
| CLI | Text help, text status words, documented exit codes, machine-readable mode. Writers never encode status with colour alone and keep progress and errors off standard output. |

Writers keep component states in [component inventory](../../../../design/docs/component-inventory.md) and screen-by-screen treatments in [design/docs/m3/README.md](../../../../design/docs/m3/README.md). Writers record no component as built from design evidence.

## 7. Accessibility rules

Writers target WCAG 2.2 AA checks on every surface and claim no compliance from any statement in this document. Teams run checks per frame and record results in verification artifacts.

Writers restate the contrast pairs from `design-tokens.json` Section 7. Writers copy the ratios from the source and claim no measured result.

| Element | Foreground | Background | Ratio in source | Requirement in source | Status |
|---|---|---|---|---|---|
| Body text | Neutral 700 #374151 | White #FFFFFF | 10.4:1 | At least 4.5:1 | Proposed |
| Secondary text | Neutral 500 #6B7280 | White #FFFFFF | 5.9:1 | At least 4.5:1 | Proposed |
| Primary button | White #FFFFFF | Primary #1E40AF | 8.6:1 | At least 4.5:1 | Proposed |
| Error text | Error #DC2626 | White #FFFFFF | 5.6:1 | At least 4.5:1 | Proposed |
| Link text | Primary #1E40AF | White #FFFFFF | 8.6:1 | At least 4.5:1 | Proposed |
| Input border | Neutral 200 #E5E7EB | White #FFFFFF | 1.5:1 | At least 3:1 for UI components | Proposed, fails stated requirement, OD-07 |
| Focus indicator | Primary #3B82F6 | White #FFFFFF | 5.0:1 | At least 3:1 | Proposed |

Surface rules:

- Writers pair every colour role with its `on` role and retest contrast after any generated theme change.
- Writers keep touch targets at least 48 by 48dp on kiosk, phone, and touch-capable surfaces. Writers keep office pointer targets at least 24 CSS pixels and prefer 48px where the row is touch-capable.
- Writers keep visible focus on every interactive element in keyboard order and honour high-contrast mode and reduced motion.
- Writers pair every status colour with a text label. Writers state locker, alarm, occupancy, credential, and payment state in words.
- Writers trap focus inside dialogs and sheets, close on Escape, and return focus to the trigger. Writers keep focus, sort, filter values, and dialog state stable across live updates.
- Writers support 200 percent font scaling without clipping price, locker identity, expiry, or primary actions.
- Writers keep kiosk PIN digits spoken never, masked on screen, and cleared with session data at timeout and privacy clear.

## 8. Frame mapping from M1 to M12

Writers keep frame IDs, screen purpose, and requirement citations in [screen inventory](../../../../design/docs/screen-inventory.md). Writers reskin each frame with Material 3 rather than changing its purpose.

| Frame | Surface | Material 3 change |
|---|---|---|
| M1 tenant admin dashboard (web) | Office web adaptive | Navigation rail with pill active indicator, top app bar, summary cards on surface-container-low, exception table with text-paired severity chips, filled Review buttons. |
| M2 facility locker map (web) | Office web adaptive | Two-pane map and detail card at 16dp radius, filter chips, status chips with text, out-of-service label repeated in card and table equivalent. |
| M3 rental flow (web) | Office web adaptive | Stepper chips, size cards on surface containers, segmented duration buttons, summary card and filled Continue button. |
| M4 rental flow (kiosk) | Kiosk large-screen | Large pane cards at 24 to 28dp radius, pill size and duration choices, 48dp targets, high-contrast toggle in header. |
| M5 rental confirmation (mobile) | Phone | Confirmation card, wallet credential card behind reveal action, filled primary button in reach zone. |
| M6 credential entry with PIN (kiosk and web pattern) | Kiosk large-screen and office web | Kiosk uses tonal PIN keys at 48dp plus filled Enter; web uses outlined text field and dialog at 28dp radius. |
| M7 credential methods (mobile and kiosk) | Phone and kiosk large-screen | QR, RFID, and guest cards on surface containers with text instructions and status chips. |
| M8 parcel courier deposit (staff app) | Phone | Stacked task cards, stepper rows, filled primary action, chips for assigned and pending states. |
| M9 parcel pickup (recipient and kiosk) | Phone and kiosk large-screen | Notice card, pickup code card, overdue warning container, filled Open locker action. |
| M10 billing (web) | Office web adaptive | Plan cards, invoice and usage tables with state chips and text-paired emphasis, provider boundary action. |
| M11 maintenance work orders (web) | Office web adaptive | Work-order table with priority and state chips, assignment dialog at 28dp radius, detail cards. |
| M12 evidence and audit view (web, admin only) | Office web adaptive | Admin-only chip in header, append-only timeline card, no edit or delete control, export dialog at 28dp radius. |

Writers restate the office, kiosk, and phone frame rules in [03-web-office-design.md](03-web-office-design.md), [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md), [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md), and [06-kiosk-design.md](06-kiosk-design.md).

## 9. Open decisions and known defects

| ID | Decision or defect | Owner | Closing record |
|---|---|---|---|
| OD-01 | Confirm S, W, A, and C frame prefix use and the binding of the new surface frames | UI Designer | Decision-log entry with frame prefix map |
| OD-02 | Generate the Material 3 theme from seed #1E40AF and publish every role value | UI Designer | Theme file that retires Assumption marks on generated colours |
| OD-03 | Retest every role pair under light, dark, and high-contrast schemes once the theme file exists | UI Designer and QA | Contrast report with measured pairs |
| OD-05 | Choose Inter or Roboto for plain and brand type roles | UI Designer and Brand owner | Theme file with font decision |
| OD-06 | Define extended success, warning, and info roles and their `on` pairs | UI Designer and Accessibility reviewer | Token file update and contrast record |
| OD-07 | Fix input border contrast failure: Neutral 200 on white at 1.5:1 against a 3:1 requirement | UI Designer | Updated outline role pair and contrast record |
| OD-08 | Confirm focus stroke role value and visible focus pair in the generated theme | UI Designer | Theme file and frame check |
| OD-10 | Confirm dynamic colour behaviour for tenant branding and the fixed error roles | UI Designer and System Architect | Theme file and decision-log entry |
| OD-11 | Confirm kiosk large-screen pane breakpoints and 48dp target floor in hardware frames | UI Designer and Embedded/IoT Engineer | Kiosk frame check and device profile note |

## Traceability and status note

Writers trace current LockSys tokens, component values, and contrast pairs to [design tokens](../../../../design/mockups/design-tokens.json) Sections 1 to 7. Writers trace screen IDs, surfaces, and frame assignments to [screen inventory](../../../../design/docs/screen-inventory.md) and the [Material 3 screen details](../../../../design/docs/m3/README.md). Writers trace standards scope statements to [standards-register.md](../../../00-framework/standards-register.md). Writers trace external Material 3 facts to Context7 `/websites/m3_material_io` and Firecrawl retrievals on 2026-12-15:

- Context7 `/websites/m3_material_io`: three token classes; 15 baseline plus 15 emphasized type styles; shape corners 4/8/12/16/28dp; tonal surface container roles; navigation rail use with 3 to 7 destinations on medium through extra-large windows.
- https://m3.material.io/foundations/layout/breakpoints: Compact under 600dp, Medium 600 to 839dp, Expanded 840 to 1199dp, Large 1200 to 1599dp, Extra-large 1600dp and above; pane guidance and navigation component choice.
- https://m3.material.io/styles/color/roles: 26 standard colour roles in six groups, paired `on` roles, container use, and static error roles under dynamic colour.
- https://m3.material.io/components/navigation-rail/overview: navigation rail for medium, expanded, large, or extra-large windows with 3 to 7 destinations and an optional FAB.

Writers state no generated hex value for any Material 3 role. Writers mark each generated value an Assumption until a theme file exists. Writers mark every system assignment, component rule, and generated mapping Proposed until the UI Designer reviews the surface frames and a test record exists. Writers claim no accessibility compliance from this document. Approval record: none. Approver: Unknown. Date: 2026-12-15.
