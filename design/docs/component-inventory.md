---
id: UX-COMP
title: LockSys Component Inventory (UX-COMP)
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A3-product-business-analyst
  - A0-documentation-architect
source_baseline:
  repository_commit: "fa73ce1d76f67667f62b4e887778d5d1ac8c3d6a"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - WCAG 2.2
  - ISO 9241-210:2019
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Component Inventory (UX-COMP)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this inventory. The Product and Business Analyst (A3) and the Documentation Architect (A0) review this inventory. Writers trace each row to the [design system](design-system.md) (UX-DESIGN), the [design tokens document](../mockups/design-tokens.json), and the [security, privacy, safety, and accessibility requirements](../../docs/04-requirements/security-privacy-safety-accessibility-requirements.md). Writers claim no built component and no accessibility compliance from this inventory.

## 1. How to read this inventory

Each row names one component, the surface and system the component belongs to, the states a spec must cover, accessibility notes, requirement traces, and the existing mockup frames that already draw the component or its nearest pattern.

State codes:

| Code | State |
|---|---|
| D | Default |
| H | Hover (pointer surfaces) |
| F | Focus-visible |
| Dis | Disabled |
| L | Loading |
| E | Error, including validation error beside the control |
| O | Offline, reconnecting, or stale data |
| Den | Permission denied or session expired |

Rules:

- A spec covers each listed state for the component variant the spec builds. A listed state with no design fails review.
- Hover applies to pointer surfaces. Touch and kiosk specs replace hover with a pressed treatment at the surface target size.
- Existing frames draw a default presentation for most components. Writers list a frame as a drawn reference for layout and content, and writers treat each frame as Proposed until a UI reviewer checks the frame against its source requirements. A frame reference proves no state coverage, no token conformance, and no accessibility pass.
- Target floors come from the design system Section 8.2: office web pointer targets prefer 32px, 40px, or 48px button heights, phone and PWA touch targets measure at least 48 by 48dp, and kiosk targets measure at least 48 by 48dp.
- Verification state at 2026-12-15: the OpenPencil CLI at version 0.18.0 built and size-checked the saved frame files headlessly. The desktop app connection stayed unavailable at the probe. Frame size checks prove geometry only.

Checker note for parallel writers: Phase 05 writers produce sibling documents in the same run, and sibling paths stay unconfirmed until the phase gate. Writers reference sibling Phase 05 documents by title in words and link no sibling Phase 05 file from this inventory. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Component inventory

| ID | Component | Surface / system | States required | Accessibility notes | Requirement traces | Existing mockup frame refs |
|---|---|---|---|---|---|---|
| CMP-01 | Button: primary, secondary, and text actions | Web: Material 3 adaptive filled, tonal, and text button variants. Touch: M3 phone variants. Kiosk: Material 3 large-screen filled, tonal, and outlined button variants. The no-mixing rule in the design system Section 3.1 governs each screen. | D, H (web), F, Dis, L. E and Den apply through the paired banner and dialog components (CMP-08, CMP-16). | Each label names the target record. Teams keep the 2px focus outline. A loading button states the pending action in text and carries the stated 70 percent loading opacity treatment. Touch variants meet the 48dp floor; kiosk variants meet the 48dp floor. Teams override the 32px small height on touch surfaces. | A11Y-002, A11Y-003, A11Y-004, A11Y-005, A11Y-006 | M1, M2, M3, M4, M5, M10, M11, M12; W1, W2; A1, A2, A3, A4 |
| CMP-02 | Icon button: menu, account, and utility actions | Web: Material 3 adaptive icon button. Touch: M3 phone icon button. Kiosk: Material 3 large-screen icon button. | D, H (web), F, Dis. L and E apply through CMP-16 and CMP-17 where the action loads data or fails. | Each icon button carries a text label for screen readers and a visible tooltip or adjacent label where space allows. Teams pair each icon with text where the action targets a record. Touch targets meet the surface floor. | A11Y-002, A11Y-004, A11Y-006 | M1 (user entry, mobile hamburger pattern), M4, M5; W1; A1 |
| CMP-03 | Web navigation: rail, top bar, and destination list | Office web: Material 3 adaptive. | D, F, Dis (a destination the role cannot open), Den. H on pointer destinations. Selected state carries text and icon. | The landmark carries role `navigation` and `aria-label="Main navigation"`. The active destination carries `aria-current="page"`. Teams mark the selected item with text and icon and with colour alone in no case. Teams hide a facet as presentation; the API enforces the denial. | A11Y-002, A11Y-004; SEC-011, SEC-012 to SEC-016 | M1, M2, M10, M11, M12; W1, W2 |
| CMP-04 | Mobile navigation bar and hamburger entry | Touch: M3 navigation bar. Web mobile form: the stated hamburger button pattern. | D, F, Dis, Den. Selected state carries icon, label, and role colour. | The hamburger button carries `aria-expanded` and `aria-controls`. Teams keep a text label on each destination. Teams state each destination in the visible label. | A11Y-002, A11Y-004, A11Y-006 | M5; A1, A3 |
| CMP-05 | DataGrid and table with sort and filter toolbar | Office web: Material 3 adaptive. | D, F, L, E, O, Den. Empty result. Row selected state. | Arrow keys move cells. Enter activates the focused row action. Each sort control states the active sort in text for a screen reader user. Row actions carry visible text labels. A realtime update preserves focus, sort, and filter values. Compact density applies inside rows on pointer surfaces only. | A11Y-002, A11Y-003, A11Y-004, A11Y-005 | M1 (dashboard lists), M10 (billing tables), M11 (work orders), M12 (audit view); W1 (lists), W2 (locker rows) |
| CMP-06 | Card: locker, rental, parcel, credential, and summary content | Web: Material 3 adaptive card. Touch: M3 phone card. Kiosk: Material 3 large-screen card. | D, H (web interactive cards), F (interactive cards), Dis, L (skeleton form). | Teams keep card text in document order. At 200 percent font scaling each card grows vertically and shows locker identity, price, and expiry with no truncation. Teams encode no status with card colour alone. | A11Y-004, A11Y-006 | M2 (locker detail), M3, M4, M5, M8, M9; W2; A1, A2, A3, A4 |
| CMP-07 | Text input and form field with label and error text | Web: Material 3 adaptive text field. Touch: M3 phone text field. Kiosk: Material 3 large-screen text field. | D, H (web), F, Dis, E. L applies where a field resolves a lookup. | Teams link each error text to the input label and place the error beside the input. Teams bind the default border to the stronger boundary role pending defect OD-07 and test the pair against the 3:1 requirement. Teams echo no submitted credential value in error text. | A11Y-002, A11Y-004, A11Y-005; SEC-026 | M3 (rental steps), M10 (billing forms); W2 (filters) |
| CMP-08 | Dialog and modal: confirm, assign, and session-expired sign-in | Web: Material 3 adaptive dialog. Touch: M3 phone dialog. Kiosk: Material 3 large-screen dialog. | D, F, Dis, L, E, Den (session-expired variant). | A dialog traps focus while open, closes on Escape, and returns focus to the trigger. The session-expired variant states the expiry, offers sign-in again, and submits no queued mutation automatically after sign-in. | A11Y-002, A11Y-003; SEC-002 | M11 (assignment panels); W1 |
| CMP-09 | Status badge and status dot with text label | Shared semantic pattern, rendered per surface system: M3 chip on web and touch. Material 3 large-screen chip on kiosk. | D, E (fault form), O (stale form). | Each badge pairs the colour with a text label in the map, the detail view, and the grid row. Teams state locker, payment, and alarm status in words. | A11Y-004, A11Y-007 | M2 (out-of-service label), M9 (overdue state), M12; W2 |
| CMP-10 | Filter chip and locker-size chip | Touch: M3 chip. Kiosk: Material 3 large-screen chip. Web: Material 3 adaptive filter chip. | D, H (web), F, Dis, selected. | Each chip carries a text label at body or label size. Teams state the selected chip in text for a screen reader user. Touch chips meet the 48dp floor. | A11Y-002, A11Y-004, A11Y-006 | M4 (size choices), M8; A2 |
| CMP-11 | Segmented duration picker with locker size and price readout | Touch: M3 segmented button. Kiosk: Material 3 large-screen segmented button. Web: Material 3 adaptive segmented form. | D, F, Dis, selected, E (no duration selected). | One segment holds selection. Each segment carries a text label. Teams show the current locker size and price beside the control. Teams meet the surface target floor on each segment. | A11Y-004, A11Y-006 | M4 (rental steps); A2 |
| CMP-12 | Switch for binary rental and notification settings | Touch: M3 switch. Kiosk: Material 3 large-screen switch. Web: Material 3 adaptive switch. | D, F, Dis, L (pending save). | Teams pair each switch with a text label and state the on or off state in text. Teams reserve switches for binary settings. | A11Y-002, A11Y-004 | No existing frame draws CMP-12. The component applies at the screen phase for settings screens. |
| CMP-13 | Floating action button for the single primary creation action | Touch: M3 FAB. No web variant. | D, F, Dis, L. | Teams reserve the FAB for one primary creation action per screen, such as starting a deposit, and label the action. Teams place no second primary action in FAB form on the same screen. | A11Y-004, A11Y-006 | M8 (parcel deposit), A4 (courier deposit) |
| CMP-14 | PIN entry: on-screen pad, masked field, and tactile keypad mirror | Kiosk: Material 3 large-screen PIN pad pattern. Web pattern: Material 3 adaptive form. Vendor kiosk: vendor pad labelled vendor-provided where the vendor controls the pad. | D, F, Dis, E (wrong PIN), L (validating), O (no platform contact). Denied after repeated failures through CMP-16 text. | Teams mirror each on-screen PIN action through numeric, enter, and clear keys with tactile markers. Teams speak no entered PIN digits. Teams wipe PIN digits at completion, timeout, and return to the attract screen. Kiosk keys meet the 48dp floor and take large type at arm-length reading. | A11Y-007, A11Y-008; SEC-003, SEC-007, SEC-009 | M6 (credential PIN, kiosk form); M6 web pattern pending the surface split in the design-systems bridge |
| CMP-15 | Credential presentation panel: QR image, PIN reveal, and RFID prompt | Touch and kiosk: M3 card panel. Web wallet: Material 3 card panel. | D, F, Dis, L, E (expired or invalid), O, Den. Reveal and hide states on the PIN text alternative. | The QR image label states purpose, locker identity, expiry, and the PIN text alternative. The PIN reveal action states the current reveal or hide state. No credential value renders before the wallet gate passes. Teams show no PIN value, QR payload, or guest pass secret in a push payload or deep link. | A11Y-007; SEC-003, SEC-006, SEC-008, SEC-009, SEC-026; PRI-001 | M5 (credential prompt), M7 (QR, RFID, guest grant); A3 (wallet) |
| CMP-16 | Banner and alert: error, warning, success, info, and overdue | Shared semantic pattern: Material 3 banner on web, touch, and kiosk. | D, E, O, Den forms. Dismiss action where the message allows dismissal. | Teams pair each banner background with a text heading and a left border in the stated banner colours. Teams state the next action in text. An overdue banner states the overdue condition and the action the user takes next. Teams move focus to no banner. | A11Y-003, A11Y-004; SAF-002, SAF-005 | M1 (alerts), M9 (overdue banner); W1 |
| CMP-17 | Loading indicator: spinner, skeleton, and progress text | Shared semantic pattern per surface system. | L. E form when a load fails, through CMP-16. | Teams pair each spinner and skeleton with a text status. Teams honour reduced motion. A realtime refresh keeps the pending text current. | A11Y-003, A11Y-010 | No existing frame draws a loading state. Frames draw content states; loading variants apply at the screen phase. |
| CMP-18 | Connection state banner: offline, reconnecting, stale, and retry | Shared semantic pattern per surface system. | O (offline with disconnect time), reconnecting, stale, recovered. | Teams state the disconnect time in text, stop patching values while disconnected, and offer a reconnect action. Teams state an offline door denial in text where SEC-009 applies. | A11Y-003; SEC-009 | No UI frame draws CMP-18. The S1 system frames draw connected, offline, and overdue system states and draw no user interface component. |
| CMP-19 | Live region announcement and toast text | Shared semantic pattern per surface system. | D, E (error announcement). | An alert change announces through a polite live region and moves focus to no element. Toast text persists long enough for a screen reader user to receive the message, and the toast carries no sole copy of a required action. | A11Y-003 | No existing frame draws CMP-19. |
| CMP-20 | Locker map and facility hierarchy selector with detail card | Office web: Material 3 adaptive. | D, F, Dis (out-of-service compartment), Den, O (stale map data). | Teams pair each map status with a text label and state the out-of-service condition in words. Teams keep the detail card text in document order and name the compartment in each action label. | A11Y-002, A11Y-004; SAF-003 | M2 (facility locker map); W2 (office lockers) |
| CMP-21 | Custody timeline and audit list, read-only | Office web: Material 3 adaptive. | D, L, E, O, Den (clearance failure). | Teams render no edit or delete action on a custody or audit view. Teams state the admin-only marker in the frame. Teams log each evidence export where the screen offers export. | A11Y-004; SEC-019, SEC-025 | M12 (evidence and audit view); W1 (evidence entry where the role grants access) |
| CMP-22 | Toolbar and command bar with row actions | Office web: Material 3 adaptive. Touch: M3 app bar actions. | D, H (web), F, Dis, Den (action the role cannot run). | Row actions carry visible text labels. Teams disable an action with a stated reason. Teams hide a facet as presentation and enforce the denial at the API. | A11Y-002, A11Y-004; SEC-011 | M1, M10, M11; W1, W2; A4 (courier actions) |
| CMP-23 | CLI output block: help text, status word, error text, and exit code | CLI: terminal conventions. No GUI system. | Success, E, O, and Den forms carry text status words. Machine-readable mode form. | Teams carry status in text with no colour dependence, keep progress and errors off standard output, and map API problems through a stable problem type with plain-language error text on standard error. Teams echo no credential value in output. | A11Y-010; SEC-004, SEC-026 | C1 (CLI terminal frame) |
| CMP-24 | Kiosk attract prompt, inactivity warning, and high-contrast toggle | Kiosk: Material 3 large-screen adaptation for LockSys-owned screens. Vendor attract screens: labelled vendor-provided. | D, F, Dis, L. Timeout warning form with countdown. | Teams present an inactivity warning with a countdown and a More time action on the same path for audio and high-contrast users. Teams place the high-contrast toggle on the attract screen and on each task screen header and reset the toggle to the standard theme at the privacy clear. Audio prompts start on jack insertion or accessibility activation and stop at session end, privacy clear, and jack removal. | A11Y-006, A11Y-008; SEC-003; PRI-008 | M4 and M6 (kiosk task screens). No frame in the inventory draws the attract screen or the inactivity warning. |

## 3. Coverage gaps and build order

Writers record the gaps a screen phase must close. Each gap names the component and the missing design.

1. Loading states (CMP-17), offline and stale treatments (CMP-18), live region text (CMP-19), switches (CMP-12), and the kiosk attract screen with the inactivity warning (CMP-24) hold no drawn frame. Screen specs draw each listed state before build starts on the screen.
2. Hover, focus-visible, disabled, error, and denied treatments hold no drawn frame for most components. The frame inventory shows default presentations. Screen specs add each treatment per component row.
3. The web variant of PIN entry (CMP-14) splits from the kiosk variant at the screen phase. The kiosk variant keeps the pad at kiosk sizes.
4. Material 3 governs every interactive variant: adaptive on office web, large-screen on kiosk, and phone on operator and recipient surfaces. The earlier mixed-dialect direction is superseded.
5. Success, warning, and info colour mappings on M3 surfaces stay open (OD-06). CMP-09 and CMP-16 touch variants consume the stated source values as component-level Assumptions until the joint decision lands.

## 4. Traceability and status note

Writers trace component rules to the [design system](design-system.md) Sections 2 to 9 and to the token values in the [design tokens document](../mockups/design-tokens.json) Sections 1 to 7 through the token file named in the design system. Writers trace accessibility notes to A11Y-001 to A11Y-010, denial and credential notes to SEC-002, SEC-003, SEC-004, SEC-006 to SEC-009, SEC-011 to SEC-016, SEC-019, SEC-021, SEC-023, SEC-025, and SEC-026, safety notes to SAF-002, SAF-003, and SAF-005, and privacy notes to PRI-001 and PRI-008 in the [security, privacy, safety, and accessibility requirements](../../docs/04-requirements/security-privacy-safety-accessibility-requirements.md). Writers trace frame references to the [mockup README](../README.md) frame inventory: M1 to M12, W1, W2, A1 to A4, and C1.

Writers mark each row Proposed. Approval record: none. Approver: Unknown. Test evidence: none. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 05 component inventory (UX-COMP), CMP-01 to CMP-24 | Pending A3 and A0 review |
