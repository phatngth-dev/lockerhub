
= LockSys Design System (UX-DESIGN)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: UX-DESIGN - owner: A8-frontend-accessibility-architect - status: draft - evidence status: proposed_]]

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this document. The Product and Business Analyst (A3) and the Documentation Architect (A0) review this document. A8 claims no accessibility compliance and no built interface from this document. Test evidence for this document: none. Product implementation evidence in the tracked repository: none.

== 1. Purpose, scope, and reading rules

A8 assigns one design system to each LockSys surface in Section 2. A8 defines one shared semantic token layer in Section 3, one token rule set for typography, spacing, colour, elevation, shape, motion, focus, and state in Sections 4 to 8, content rules in Section 9, and a localization model in Section 10.

Readers use the companion files for values and components:

- design-tokens.json holds every token value this document consumes, in W3C-style nested groups with `$value`, `$type`, and `description` on each token.
- component-inventory.md (UX-COMP) lists each component, surface, required states, accessibility notes, requirement traces, and existing mockup frame references.

Sources in the tracked set carry the substance. Readers find the token values in the design tokens document, the system assignment and consultant bridge in the end-to-end design systems document, the accessibility and safety rows in the security, privacy, safety, and accessibility requirements, and the frame inventory in the mockup README. Readers find full provenance in the source freeze manifest.

Checker note for parallel writers: Phase 05 writers produce sibling documents in the same run, and sibling paths stay unconfirmed until the phase gate. Writers reference sibling Phase 05 documents by title in words and link no sibling Phase 05 file from this document. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim. The token file and the component inventory named above belong to this document set and carry stable paths.

== 2. Strategy rationale per surface

A8 assigns one primary system per surface so each surface team consumes one token vocabulary, one component set, and one focus and target rule set. A8 keeps the LockSys seed colour and the stated token values as shared brand input (Section 3).

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Surface*], [*System*], [*Rationale*]), [Office web (tenant admin, site management, billing, maintenance, evidence)], [Microsoft Fluent 2], [Office staff drive dense data grids, tables, filters, dialogs, and command surfaces with a pointer and a keyboard. Fluent 2 supplies alias tokens, a web type ramp, and DataGrid and dialog patterns for that work.], [Operator and recipient touch surfaces (phone and PWA forms for deposit, pickup, rental, and credential wallet tasks)], [Material Design 3 (M3)], [Field and recipient tasks run at arm length, with one-handed touch, gloves on some sites, and a small set of primary actions per screen. M3 supplies touch targets, cards, chips, tonal surface hierarchy, and dynamic colour from a seed.], [Kiosk screen LockSys owns], [M3, large-screen adaptation], [Staff and recipients stand at the kiosk, enter PIN digits, present QR codes, and tap RFID zones. A8 keeps M3 cards and credential patterns from the touch surfaces, raises every target to the kiosk floor in Section 8, and enlarges type for arm-length reading.], [Kiosk or device screen a vendor supplies], [Vendor UI, labelled as vendor-provided], [The vendor controls layout, tokens, and update cadence for a vendor screen. A8 labels each such screen "Vendor-provided" in the screen inventory, applies the content rules in Section 9 to LockSys-owned prompts and error text placed on that screen, and claims no LockSys token conformance for vendor-controlled pixels.], [CLI], [Terminal conventions, no GUI system], [Operators and scripts consume help text, documented exit codes, text status words, and a machine-readable output mode. A8 applies terminal conventions in Section 8.5 and assigns no Fluent or M3 component to the CLI.], [Controller firmware display, where a controller presents one], [Kiosk rules in Section 8 where the display supports them], [A8 assigns no GUI system to firmware. Where hardware presents a display with no LockSys control over rendering, A8 treats the display under the vendor row.])]]

Channel caveat: the security requirements catalogue recommends responsive web and PWA delivery for v1 and records the sponsor channel decision as pending. The M3 patterns in this document apply to touch-first phone and PWA forms under that recommendation and to native surfaces when the sponsor records a native surface in scope. A8 claims no native application from a mockup frame.

== 3. Shared semantic token layer

A8 builds one brand bridge. The seed colour is Primary `#1E40AF` from the design tokens document. Fluent 2 generates brand and neutral alias values from that seed for the office web. M3 generates a colour scheme of system roles from that seed for touch surfaces and the kiosk. Every generated theme value carries Assumption status until a theme file in the repository states the value (open decisions OD-02 and OD-03 in Section 11). No theme file exists at issue, so this document states no generated hex value for any Fluent alias or M3 role.

Specs and components consume semantic roles. Specs never hardcode a raw hex value in a component. The semantic layer holds these role groups, with the stated source value each role carries in v1 mockups and the generated-theme status:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Semantic role*], [*Stated value in source*], [*Fluent 2 mapping*], [*M3 mapping*], [*Value status*]), [Brand primary], [Primary `#1E40AF`], [`colorBrandBackground` group], [`md.sys.color.primary`], [Seed value stated. Generated values: Assumption.], [Brand hover], [Primary Light `#3B82F6`], [`colorBrandBackgroundHover`], [`md.sys.color.primary` through component state tokens], [Source value stated. Generated values: Assumption.], [Brand pressed], [Primary Dark `#1E3A8A`], [`colorBrandBackgroundPressed`], [`md.sys.color.primary` through component state tokens], [Source value stated. Generated values: Assumption.], [On brand], [White `#FFFFFF` on Primary, 8.6:1 in source], [Foreground alias the generated theme pairs with the brand background], [`md.sys.color.on-primary`], [Pair stated in source. Generated values: Assumption.], [Text primary], [Neutral 700 `#374151`], [`colorNeutralForeground1`], [`md.sys.color.on-surface`], [Source value stated. Generated values: Assumption.], [Text heading], [Neutral 900 `#111827`], [`colorNeutralForeground1`], [`md.sys.color.on-surface`], [Source value stated. Generated values: Assumption.], [Text secondary], [Neutral 500 `#6B7280`], [Lower-emphasis neutral foreground alias, per generated theme], [`md.sys.color.on-surface-variant`], [Source value stated. Generated alias and values: Assumption.], [Surface background], [Neutral 50 `#F9FAFB`], [`colorNeutralBackground1`], [`md.sys.color.surface`], [Source value stated. Generated values: Assumption.], [Surface card], [Neutral 100 `#F3F4F6`], [Neutral background alias for cards, per generated theme], [`md.sys.color.surface-container`], [Source value stated. Generated values: Assumption.], [Border and divider], [Neutral 200 `#E5E7EB`], [Neutral stroke group, per generated theme], [`md.sys.color.outline-variant` for dividers, `md.sys.color.outline` for important boundaries], [Source value stated. Generated values: Assumption. The stated input border pair fails its 3:1 requirement (Section 4).], [Error], [Error `#DC2626`], [Red palette alias group, per generated theme], [`md.sys.color.error`], [Source value stated. Generated values: Assumption.], [Error container], [Error Light `#FEE2E2`], [Red palette background alias group, per generated theme], [`md.sys.color.error-container`], [Source value stated. Generated values: Assumption.], [Success], [Secondary `#059669`, Secondary Light `#10B981`], [Green palette alias group, per generated theme], [No success role in the retrieved M3 role groups. Component-level Assumption (OD-06).], [Source values stated. Both generated mappings: Assumption.], [Warning], [Warning `#D97706`, Warning Light `#FEF3C7`], [Dark-orange palette alias group, per generated theme], [No warning role in the retrieved M3 role groups. Component-level Assumption (OD-06).], [Source values stated. Both generated mappings: Assumption.], [Info], [Info `#2563EB`, Info Light `#DBEAFE`], [`colorBrandForeground1` group, per generated theme], [No info role in the retrieved M3 role groups. Component-level Assumption (OD-06).], [Source values stated. Generated values: Assumption.], [Accent], [Accent `#7C3AED`], [Brand or palette alias group, per generated theme], [`md.sys.color.tertiary`, `md.sys.color.on-tertiary`], [Source value stated. Generated values: Assumption.])]]

A8 records the gaps the source leaves open. Neutral 400, Neutral 600, and Neutral 800 carry no stated value: Unknown. Dark mode colour tokens: Unknown. Builders take no invented step for a missing neutral value and escalate the gap at theme generation. The token file in this package carries the stated values only.

=== 3.1 No-mixing rule per screen

A8 applies one system per screen.

- An office web screen consumes Fluent 2 components and Fluent alias tokens. The screen carries no M3 component, M3 role name, or M3 state treatment.
- A touch screen and a LockSys-owned kiosk screen consume M3 components and M3 system roles. The screen carries no Fluent component or alias name.
- A screen that embeds a vendor panel labels the panel "Vendor-provided" and keeps LockSys-owned controls outside the panel border. The mixing exception covers the labelled panel only.
- A pattern that serves two surfaces, such as PIN entry on web and kiosk, splits into one variant per surface. Specs name the variant, the system, and the target size for each variant.
- Shared semantic roles cross surfaces at the role layer (Section 3). Teams map a role to a Fluent alias on web screens and to an M3 system role on touch screens. Teams change no role meaning at the mapping step.
- A mixed screen needs a decision record naming the exception, the surface, and the exit condition. Writers record no exception in this document.

== 4. Colour rules

A8 states the contrast pairs the source already states. A8 copies each ratio from the source and claims no measured result from this document.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Element*], [*Foreground*], [*Background*], [*Ratio in source*], [*Requirement in source*], [*Status*]), [Body text], [Neutral 700 `#374151`], [White `#FFFFFF`], [10.4:1], [At least 4.5:1], [Proposed], [Secondary text], [Neutral 500 `#6B7280`], [White `#FFFFFF`], [5.9:1], [At least 4.5:1], [Proposed], [Primary button], [White `#FFFFFF`], [Primary `#1E40AF`], [8.6:1], [At least 4.5:1], [Proposed], [Error text], [Error `#DC2626`], [White `#FFFFFF`], [5.6:1], [At least 4.5:1], [Proposed], [Link text], [Primary `#1E40AF`], [White `#FFFFFF`], [8.6:1], [At least 4.5:1], [Proposed], [Input border], [Neutral 200 `#E5E7EB`], [White `#FFFFFF`], [1.5:1], [At least 3:1 for UI components], [Proposed, fails stated requirement], [Focus indicator], [Primary Light `#3B82F6`], [White `#FFFFFF`], [5.0:1], [At least 3:1], [Proposed])]]

Rules:

- Teams pair colour roles together: primary with on-primary, error with on-error, surface with on-surface. Teams retest each pair after a generated theme lands (A11Y-005).
- Teams carry the input border row as defect OD-07 until a theme patch or a recorded waiver closes the row (A11Y-001, A11Y-005). Teams bind a text field border to the stronger boundary role and test the pair. Teams claim no pass for the stated Neutral 200 border on white.
- Teams state no dark mode value in a v1 screen. Both systems support theme contexts, and LockSys dark values stay Unknown until a generated theme states them.
- Teams pair every status colour with a text label. A locker status dot, a payment state, and an alarm state each carry a text label in the map, the detail view, and the grid row (A11Y-004).

== 5. Typography rules

A8 keeps the stated LockSys type scale as the shared input. The token file carries each size, weight, and line height.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Token*], [*Font*], [*Size*], [*Weight*], [*Line height*]), [Heading 1], [Inter], [32px], [700], [40px], [Heading 2], [Inter], [24px], [600], [32px], [Heading 3], [Inter], [20px], [600], [28px], [Heading 4], [Inter], [16px], [600], [24px], [Body Large], [Inter], [16px], [400], [24px], [Body], [Inter], [14px], [400], [20px], [Body Small], [Inter], [12px], [400], [16px], [Caption], [Inter], [11px], [400], [16px], [Code], [JetBrains Mono], [14px], [400], [20px])]]

Surface mapping:

- Office web maps the stated sizes to Fluent web ramp roles by size first: Heading 1 at 32px and 40px to Title 1, Heading 3 at 20px and 28px near Subtitle 1, Body at 14px and 20px to Body 1. The retrieved Fluent page assigns Segoe UI to the web ramp and Segoe UI Variable to the Windows ramp. A8 holds the Windows face choice open (OD-04, Section 11).
- Touch surfaces map the stated sizes to M3 type roles: display, headline, title, body, and label, in baseline and emphasized sets. The retrieved M3 pages state Roboto as the default typeface. A8 holds the Inter-versus-default choice open (OD-05, Section 11).
- Kiosk screens take display and headline roles for PIN entry, locker numbers, and status prompts at arm-length reading distance. Screen teams test each kiosk prompt at the large size before release.
- Fallback font stack, letter spacing, and font loading rules: Unknown in the source. Writers record any fallback choice a build makes as an Assumption beside the build record.

Text scaling: at 200 percent font scaling each card grows vertically, each label wraps, each action stacks, and part count, locker identity, price, and expiry stay visible with no truncation. Content scrolls inside the frame in place of a target size reduction (A11Y-006).

== 6. Spacing and layout rules

A8 keeps the stated spacing scale. The scale follows an 8px grid and steps at 4px for the smallest step.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Token*], [*Value*]), [spacing-0], [0px], [spacing-1], [4px], [spacing-2], [8px], [spacing-3], [12px], [spacing-4], [16px], [spacing-5], [20px], [spacing-6], [24px], [spacing-8], [32px], [spacing-10], [40px], [spacing-12], [48px], [spacing-16], [64px])]]

Steps spacing-7, spacing-9, spacing-11, spacing-13, spacing-14, and spacing-15 carry no stated value: Unknown. Teams map each stated step into the host system spacing tokens by value and invent no value for a missing step.

Breakpoints carry the stated values: mobile 320px, tablet 768px, desktop 1024px, desktop-xl 1440px.

Density: office web teams set comfortable density as the default across navigation, forms, and dialogs. Teams allow compact density inside DataGrid and table rows where a pointer drives input. Teams apply compact density to no touch surface. A density change alters spacing tokens only and shrinks no target below Section 8.

== 7. Shape, elevation, and motion rules

Shape carries the stated radius tokens: radius-sm 4px, radius-md 6px, radius-lg 8px, radius-xl 12px, radius-2xl 16px, radius-full 9999px. Border width tokens past the 2px focus outline, z-index tokens, and opacity tokens past the stated loading and overlay values: Unknown.

Elevation:

- Office web cards consume shadow-sm by default and shadow-md on hover or interactive states until the generated Fluent theme states elevation tokens.
- Touch and kiosk cards, sheets, dialogs, and navigation areas step through M3 surface container levels. Teams build hierarchy with tonal surface steps and reserve shadows for components the M3 component tokens assign shadows to.
- The stated shadow tokens carry these values: shadow-sm `0 1px 2px rgba(0,0,0,0.05)`, shadow-md `0 4px 6px rgba(0,0,0,0.1)`, shadow-lg `0 10px 15px rgba(0,0,0,0.1)`, shadow-xl `0 20px 25px rgba(0,0,0,0.15)`.

Motion carries Proposed durations. The token source states no duration or easing token, so each value here reads Proposed until a surface phase confirms the value:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Motion*], [*Duration*]), [Page transition], [200ms], [Modal open], [150ms], [Modal close], [100ms], [Dropdown], [100ms], [Toast], [300ms], [Skeleton shimmer], [1.5s], [Spinner rotation], [1s linear])]]

Teams honour the reduced-motion setting on each surface: a user who sets reduced motion gets state changes with no transition animation, and loading indicators keep a text status. Teams state no easing curve in v1 screens. Easing token: Unknown.

== 8. Focus, state, and target rules

=== 8.1 Focus

- Teams show a visible focus indicator on every interactive element. The stated focus value is a 2px solid Primary Light `#3B82F6` outline, at 5.0:1 against white in the source table. Teams keep the 2px value until a generated theme states a focus stroke value.
- Teams remove no focus indicator by stylesheet reset, component default, or pointer-only design.
- Keyboard operation covers each surface: Tab order follows document order and reaches each interactive element, arrow keys move DataGrid cells, Enter activates the focused row action, Escape closes a menu or dialog and returns focus to the trigger, and a dialog traps focus while open (A11Y-002).
- A realtime dashboard update preserves keyboard focus, active sort, filter values, and any open dialog. An alert change announces through a polite live region and moves focus to no element (A11Y-003).

=== 8.2 Targets

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Surface*], [*Minimum target*], [*Basis*]), [Office web, pointer input], [At least 24 CSS pixels in each dimension. Teams prefer the stated button heights: 32px small, 40px medium, 48px large.], [Requirements A11Y-006 and the stated component heights.], [Phone and PWA touch surfaces], [At least 48 by 48dp], [A11Y-006], [Kiosk], [At least 44 by 44px, with primary actions enlarged past the floor where space allows], [A11Y-006; the 44px floor matches the stated kiosk frame rule], [CLI], [No pointer target. Teams keep each command and flag discoverable in help text.], [A11Y-010])]]

Teams override the 32px small button height on each touch surface. A touch button meets the row for the surface.

=== 8.3 State rules

- Each component carries the states Section 8.4 and the component inventory list for the component. A spec that omits a listed state fails review.
- Teams encode no state with colour alone. Each status carries a text label, and each error sits beside the affected input and links to the input label (A11Y-004).
- A denied action states the denial in text. Facet hiding in the interface presents a permission decision; the platform API enforces the same decision, and a hidden facet passes no authorization test (SEC-011).
- A disabled control states why the control stays disabled where the reason helps the user act, such as an empty required field or a compartment in maintenance state (SAF-003).
- An offline surface states the disconnect time, stops patching values, and offers a reconnect action (A11Y-003). An offline door action follows SEC-009: under the Proposed fail-closed default, the system accepts no credential at a device that cannot reach the platform record, and the surface states the denial in text.

=== 8.4 Required state set

Specs cover these states as applicable per component: default, hover (pointer surfaces), focus-visible, disabled, loading, error, offline, reconnecting, stale, permission denied, session expired, empty result, and partial completion. The component inventory marks the applicable subset per component. A screen with a device or a door step also covers the unlock wording ladder in Section 9.

=== 8.5 CLI conventions

- Teams print help text to standard output for each command and document each exit code beside the help.
- Teams carry status in text with no colour dependence, keep progress and errors off standard output, and map API problems through a stable problem type with plain-language error text on standard error (A11Y-010).
- Teams keep the machine-readable output mode free of colour and decoration.

== 9. Content guidelines and the unlock wording ladder

Content rules:

- Teams name the target record in each action label: "Open locker B-12" names the locker, and "Save" alone fails review where a record name helps the user confirm the target (A11Y-004).
- Teams write error text in plain language, place the error beside the affected control, and state the next action. Error text echoes no submitted credential value (SEC-026).
- Teams write recipient credential and expiry instructions in plain language for recipients with low digital confidence (A11Y-010).
- Teams keep status words stable across surfaces. A compartment state uses the same label in the office grid, the touch card, and the kiosk prompt.

Unlock wording ladder: teams use the strongest evidence the system holds at the moment of display. Each step states the evidence behind the wording.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Step*], [*Evidence the system holds*], [*Allowed wording*], [*Forbidden wording at this step*]), [1. Credential accepted], [The platform validated the presented credential against the platform record for one locker and one task.], ["Credential accepted for locker B-12. Sending the open request."], ["Locker opened." "Door open."], [2. Command submitted], [The platform published one door command with a correlation identity and an expiry time.], ["Open request sent for locker B-12. Waiting for the locker reply."], ["Locker opened." "Door open."], [3. Acknowledged], [The controller acknowledged the command by its correlation identity. An acknowledgement proves receipt, and an acknowledgement proves no door movement (SEC-021, SEC-023).], ["Locker B-12 received the request. Waiting for the door state."], ["Locker opened." "Door open."], [4. Door state observed], [The hardware reported the door state, and the reported opened compartment identity equals the assigned compartment identity (SAF-001, SAF-002).], ["Locker B-12 door is open. Take your item and close the door."], ["Item retrieved." (before the completion step)], [5. Item retrieved], [The completion step recorded the item state from the occupancy reading and the closed or completed door cycle for the task (SAF-001, SAF-002).], ["Item retrieved from locker B-12. Thank you."], ["Taken" claims for a second compartment.])]]

Teams exit the ladder on hardware evidence at each step. A timeout at step 2 or step 3 states "No reply from locker B-12 yet" and offers a retry or an attendant action, and the surface changes no custody record. A jam at step 4 states the fault beside the control and routes the fault to a maintenance work order (SAF-005). A mismatch at step 4 freezes the compartment record and alerts the Site Manager role with both compartment identities (SAF-002). A power or network loss mid-step completes zero steps from the pre-loss intent record, and the surface states the reconciliation need after restore (SAF-006).

Screen reader text follows the same ladder. The QR image label states purpose, locker identity, expiry, and the PIN text alternative. The PIN reveal action states the current reveal or hide state. The kiosk shows the locker number and the pull-open prompt after a grant and marks the transaction complete after the Locked report (A11Y-007). Spoken prompts mirror screen text and speak no entered PIN digits and no receipt destination (A11Y-007, A11Y-008).

== 10. Localization model

The project charter states English-only for v1 as a Proposed source position. A8 designs v1 strings in English and prepares each string for translation in a later phase.

- Teams store each user-visible string as a named key in a string resource. Teams hardcode no display string in a component file.
- Teams build each sentence from one string resource. Teams concatenate no sentence from fragments, and teams place no noun, number, or date into a sentence by code-side interpolation.
- Teams format each date, time, number, currency amount, and locker identifier from locale-aware formatters at render time. Locale list for v1: English only. Values for a second locale: Unknown.
- Teams state each plural with a plural-aware string form and each duration, countdown, and expiry as a formatted value drawn from the platform record.
- Teams keep each text container able to grow: labels wrap, cards grow vertically, and actions stack under longer strings and at 200 percent font scaling (A11Y-006). Teams place no essential text inside an image.
- Teams name each string key by surface and task, such as `kiosk.unlock.accepted`, so a translator and a screen reader label share one source of truth.
- Translation-memory, pseudo-localization testing, and locale certification rules: Unknown. A later phase owns those values.

== 11. Accessibility posture, verification state, and open decisions

A8 sets the accessibility target as a candidate. The requirements catalogue proposes WCAG 2.2 AA as the candidate target for new frame checks pending a sponsor and QA decision record on contradiction C-71 (A11Y-001). Writers test to the WCAG 2.2 AA candidate and record each result as a candidate result with no compliance claim until the decision record exists.

Verification state at 2026-12-15, from the tooling readiness record: the OpenPencil CLI at version 0.18.0 reads and builds saved `.fig` files headlessly, and the mockup frames passed size checks on that date. The OpenPencil desktop app connection stayed unavailable at the probe, so no desktop document session supports this document. Frame size checks prove frame geometry only. No accessibility test record, screen reader pass, or contrast measurement run supports a claim in this document, and A8 claims none.

Open decisions carried from the design-systems bridge, each with one owner:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Decision*], [*Owner*]), [OD-02], [Generate the Fluent 2 theme from seed `#1E40AF`, publish each alias value, retire Assumption marks for web tokens.], [Fluent consultant with UI Designer], [OD-03], [Generate the M3 colour scheme from seed `#1E40AF`, publish each `md.sys.color` value, retire Assumption marks for touch tokens.], [M3 consultant with UI Designer], [OD-04], [Decide Segoe UI Variable for Windows-hosted office surfaces against the Segoe UI web ramp.], [Fluent consultant], [OD-05], [Decide Inter against the M3 default typeface for touch and kiosk surfaces.], [M3 consultant with UI Designer], [OD-06], [Decide success, warning, and info colour mappings for M3 surfaces.], [Both consultants jointly, UI Designer approves], [OD-07], [Fix the input border contrast failure (Neutral 200 on white at 1.5:1 against a stated 3:1 requirement) and retest the pair.], [UI Designer with the Fluent consultant], [OD-08], [Confirm exact Fluent neutral stroke alias names, focus stroke values, and the customer-facing treatment of the web rental flow.], [Fluent consultant], [OD-09], [Confirm the office pointer target minimum and density breakpoints through usability evaluation.], [UI Designer], [OD-10], [Decide seed-generated scheme only against device dynamic colour for mobile apps, and retest each pair under the chosen behaviour.], [M3 consultant], [OD-11], [Confirm the large-screen M3 adaptation for the kiosk, including the 44px target floor at large sizes.], [M3 consultant with UI Designer], [C-71], [Record the governing WCAG version for new checks and for the NFR-024 correction.], [Sponsor with QA (A14)])]]

== 12. Traceability and status note

Writers trace surface assignments, token mappings, component rules, contrast pairs, and open decisions to the end-to-end design systems document Sections 1 to 7. Writers trace each token value to the design tokens document Sections 1 to 7. Writers trace focus, target, contrast, spoken prompt, ladder, and CLI duties to A11Y-001 to A11Y-010, SEC-009, SEC-011, SEC-021, SEC-023, and SEC-026, and SAF-001, SAF-002, SAF-005, and SAF-006 in the security, privacy, safety, and accessibility requirements. Writers trace frame titles and sizes to the mockup README.

Writers mark each rule and each generated-theme mapping Proposed. Writers mark dark mode values, Neutral 400, Neutral 600, Neutral 800, missing spacing steps, fallback font stack, letter spacing, easing, and second-locale values Unknown. Approval record: none. Approver: Unknown. Test evidence: none.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A8-frontend-accessibility-architect], [Initial Phase 05 design system (UX-DESIGN)], [Pending A3 and A0 review])]]
