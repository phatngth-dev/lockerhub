---
id: UX-A11YREV
title: LockSys Accessibility Review
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A14-qa-verification-engineer
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "fa73ce1d76f67667f62b4e887778d5d1ac8c3d6a"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Accessibility Review (UX-A11YREV)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this review with the QA and Verification Engineer (A14) as test-design contributor. The Security Architect (A12) and the Documentation Architect (A0) review this document. Writers record every checklist row in Section 5 as Not run. No built product exists for this review. Writers claim no certification result and no test execution result in this document. Design-stage inspection covers the frames named in Section 1 and the token and verification sources named in Section 3. A static frame proves no keyboard path, no focus behaviour, and no screen reader announcement.

## 1. Purpose and scope

Writers produce this review for Phase 05 activity 8: review accessibility, keyboard and screen reader use, contrast, focus, touch targets, language, and physical access. Writers take state substance from Section 5 of the UX guide (state coverage) and requirement substance from A11Y-001 to A11Y-010 in the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Writers take pass and fail conditions from AC-034 to AC-037 in the [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers review four human interface families:

| Family | Surfaces | Candidate design system | Review scope |
|---|---|---|---|
| Office web | SURF-01 office web; SURF-02 operator field web tasks | Fluent 2 | Keyboard grids, dialogs, realtime dashboard, dense office tables |
| Operator and recipient mobile | SURF-02 operator field tasks; SURF-03 recipient web tasks | Material Design 3 (M3) | Touch targets, font scaling, credential wallet, unlock stepper |
| Kiosk | SURF-04 kiosk at the locker bank | Vendor-labelled | LockSys-owned screens and prompts, vendor evidence gap, physical commissioning |
| CLI text | SURF-05 CLI | Terminal conventions | Text status, plain-language errors, keyboard-only operation |

Writers hold SURF-06 APIs outside human interface review scope. Writers include one API duty in Section 4.5: problem responses carry human-readable title and detail text for every client surface (A11Y-010).

Writers record one channel caveat for mobile rows. SEC-CAT records responsive web and PWA delivery as the v1 recommendation with the sponsor channel decision pending. Mobile checklist rows in Section 5.2 apply to the delivered form once the sponsor records the channel. Writers test no native behaviour claim in this review.

Writers state the frame inventory at write time (2026-12-15). The docs/17-visual-delivery/png/ folder held four Phase 05 exports at the close check (scr-off-exc-001-office-exceptions.png, scr-ops-dep-003-operator-deposit.png, scr-ops-off-001-operator-offline.png, scr-rec-pick-002-recipient-pickup.png). Writers inspected zero Phase 05 PNG exports for this review; design-stage evidence rests on the existing mockup pack frames named next. Existing frames sit in the mockup pack recorded in the [mockup README](../mockup/README.md): frames M1 to M12, S1 in connected, offline, and overdue states, W1 and W2 for the Fluent office, A1 to A4 for the M3 mobile patterns, and C1 for the CLI terminal. Writers name existing frames by file in Section 4 (for example docs/mockup/w1-office-dashboard.png and docs/mockup/a3-wallet.png). Writers viewed w1-office-dashboard.png and a3-wallet.png at design stage in this session. Builders recorded earlier visual spot checks for M1, M5, M9, M10, W1, A1, C1, and S1 connected in the mockup README. Writers treat sample names, amounts, locker identifiers, and the sample PIN in frame A3 as illustrative mockup data per the mockup README assumption record.

Checker note for parallel writers: Phase 05 writers produce sibling documents in the same run, and sibling paths stay unconfirmed until the phase gate. Writers reference sibling Phase 05 documents by title in words and link no sibling Phase 05 file from this review. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Governing target and open items

Writers govern every checklist row under the WCAG 2.2 AA candidate target. The [standards register](../00-framework/standards-register.md) lists WCAG 2.2, retrieved 2026-12-15. Contradiction C-71 in the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md) preserves two positions: a WCAG 2.1 AA contract in the source token table and in NFR-024, and WCAG 2.2 AA candidate checks in the register and in the end-to-end design set. A Sponsor and QA decision record names the governing version for new frame checks and for the NFR-024 correction. Until that record exists, writers label every result a candidate result and claim no compliance (A11Y-001, AC-037).

Writers carry the input border contrast defect as open item OD-07. The source token table states 1.5:1 for the input border pair against a stated requirement of at least 3:1 for UI components. An owner lands a token patch or records a waiver with a named owner. Testers record OD-07 as a defect against A11Y-005 until a token value passes measurement. Section 3 records the full pair table.

## 3. Contrast evidence at design stage

Writers copy the ratios in this section from Section 7 of the [design tokens document](../05-projects/locksys/04-design/design-tokens.md). Writers claim no measured result from the source ratios. Generated Fluent and M3 theme files do not exist yet (design systems open items OD-02 and OD-03, recorded in the mockup README surface frames section). Builders retest every pair in each theme state, including device dynamic colour states where the platform offers dynamic colour ([verification design](../05-projects/locksys/11-end-to-end-system-design/11-verification-design.md), Section 3.4).

| Element | Foreground | Background | Ratio stated in source | Requirement stated in source | Design-stage verdict |
|---|---|---|---|---|---|
| Body text | Neutral 700 #374151 | White #FFFFFF | 10.4:1 | At least 4.5:1 | Passes stated requirement; measurement Not run |
| Secondary text | Neutral 500 #6B7280 | White #FFFFFF | 5.9:1 | At least 4.5:1 | Passes stated requirement; measurement Not run |
| Primary button | White #FFFFFF | Primary #1E40AF | 8.6:1 | At least 4.5:1 | Passes stated requirement; measurement Not run |
| Error text | Error #DC2626 | White #FFFFFF | 5.6:1 | At least 4.5:1 | Passes stated requirement on white; error pairs on tinted grounds need measurement |
| Link text | Primary #1E40AF | White #FFFFFF | 8.6:1 | At least 4.5:1 | Passes stated requirement; measurement Not run |
| Input border | Neutral 200 #E5E7EB | White #FFFFFF | 1.5:1 | At least 3:1 for UI components | Fails stated requirement; open defect OD-07 |
| Focus indicator | Primary Light #3B82F6 | White #FFFFFF | 5.0:1 | At least 3:1 | Passes stated requirement on white; focus pairs on tinted grounds need measurement |

Writers record three limits on this table. First, the seed scheme uses #1E40AF as the Fluent brand background and the M3 primary role in current exports (mockup README). Generated theme pairs carry Unknown status until theme files exist. Second, the kiosk high-contrast theme pair values read Unknown in current sources. Third, frame W1 draws a small grey subtitle line under the page heading and grey caption text in summary cards. Reviewers flag the small grey text pair for measurement at build stage. A PNG pixel sample proves no ratio, so writers record zero contrast measurements in this review.

## 4. Per-surface review

### 4.1 Office web (Fluent 2 candidate)

Keyboard operation carries the release gate for grid screens. Per A11Y-002, DataGrid cells move with arrow keys, Enter activates the focused row action, Escape closes a menu or dialog and returns focus to the triggering element, tab order follows document order, and an open dialog traps focus. Each row action names its target record in the visible text label (A11Y-004). Frame w1-office-dashboard.png shows text navigation destinations in the rail, a labelled alert grid (Alert, Locker, Severity, Age), severity words HIGH, MED, and INFO inside colour pills, zone bars with percentage numerals, and a text summary line repeating the four zone percentages. Reviewers credit the text redundancy at design stage. The build must keep the text summary beside any chart in the delivered surface (verification design Section 2.1).

Focus visibility and stability carry separate duties. Per A11Y-003, every interactive element shows a visible focus indicator with the focus pair in Section 3 as the seed value. A realtime patch preserves keyboard focus, active sort, filter values, and any open dialog. An alert change announces through a polite live region and moves focus to no element. A disconnect presents a stale-data message naming the disconnect time with a reconnect action and stops patching values until reconnection succeeds. Session expiry presents a sign-in again dialog and submits no queued mutation after sign-in (SEC-002). Testers run AC-034 against the built surface.

Screen reader semantics need named states. Each sort control states the active sort in text. Each locker state carries a text label in the map, the detail view, and the grid row. Chart cards carry a text summary with the table values (verification design Section 2.1). Office error text sits beside the affected input and links to the input label (A11Y-004), with the cause and the recovery step in plain language.

Fluent component sizes read Proposed in current sources. The token table states button heights of 32px (small), 40px (medium), and 48px (large) with a 44 by 44px minimum touch target on mobile patterns. Builders confirm each delivered Fluent component size against the candidate target and record dense desktop pointer sizes as Proposed values in the component inventory (sibling Phase 05 document, title in words). Writers claim no Fluent accessibility conformance from the candidate system selection.

### 4.2 Operator and recipient mobile (M3 candidate)

Touch targets carry a project floor. Per A11Y-006, interactive targets measure at least 48 by 48dp on phone and PWA surfaces. The floor covers chips, segmented buttons, card actions, navigation destinations, and the PIN reveal action (verification design Section 3.4). Content scrolls inside the frame at large text sizes. Builders shrink no target below the floor to fit content.

Font scaling at 200 percent drives layout change. Per A11Y-006 and AC-035, cards grow vertically, labels wrap, actions stack, and part count, locker identity, price, and expiry stay visible with zero truncation. Testers capture frames A1, A2, and A3 at 200 percent system font scaling in the built surface. Writers record the frame A3 guest pass validity text (valid today 14:00 to 18:00 in docs/mockup/a3-wallet.png) as a locale finding: the delivered surface labels the time zone beside absolute times (see Section 4.6).

The unlock stepper carries the screen reader duty for recipient flows. Per A11Y-007, the QR image label states purpose, locker identity, expiry, and the PIN text alternative. The PIN reveal action states the current reveal or hide state. No credential value renders before the wallet gate passes. Frame a3-wallet.png draws the QR block with a text alternative line (Scan QR or enter PIN at the locker) and the locker identity in text (Locker A-12 credential). Reviewers record the drawn PIN digits as illustrative sample data. Builders gate the delivered wallet behind the biometric or PIN check and testers assert zero credential rendering before the gate.

State ladder announcements follow Section 5 of the UX guide and Phase 05 activity 7. The stepper states credential accepted, command submitted, device acknowledgement received, door state observed, and item retrieved or transaction complete, in sequence. Each announcement states the strongest observed evidence. The surface shows no opened wording on a sent command. The transaction completes on the Locked report at the kiosk path (A11Y-007) and on hardware door confirmation in platform records (SAF-001, stated in words in SEC-CAT). Testers assert polite live region announcements for each step transition and assert focus stays on the current step control.

Operator field tasks (frame A4 pattern) add field conditions. Testers check the 48dp floor under glare, one-hand reach for the scan action and the confirm action, and haptic pulses paired with visible success text (verification design Section 4). Offline queue states name the pending count and the per-entry sync state in text. Writers mark haptic pattern values Proposed.

Reduced motion applies on mobile surfaces. Testers turn on the platform reduced motion setting and assert nonessential card transition motion stops (verification design Section 3.4). Motion tokens in the token table read Unknown. The token document cites transition durations from its motion source (page 200ms, modal open 150ms, modal close 100ms, dropdown 100ms, toast 300ms, skeleton shimmer 1.5s) and records the token gap. Builders replace shimmer and spinner motion with static status text under reduced motion.

### 4.3 Kiosk (vendor-labelled)

Writers label every kiosk screen LockSys-owned or vendor-provided in the screen inventory (sibling Phase 05 document, title in words). The vendor supplies the kiosk hardware and, for vendor-supplied units, the device user interface surface. LockSys review covers LockSys-owned task screens, prompts, and error text, plus the commissioning evidence for physical controls. A vendor screen with no vendor accessibility evidence records an open evidence gap in Section 6. Writers claim no accessibility property for a vendor screen from a LockSys frame.

Keyboard parity at the kiosk runs through the tactile keypad. Per A11Y-008, the tactile keypad mirrors every on-screen PIN action through numeric, enter, and clear keys with tactile markers. On-screen PIN entry and keypad entry reach the same actions with the same confirmation text.

Audio and high-contrast operation carry session duties. Per A11Y-008, spoken prompts start on jack insertion or accessibility activation, mirror the screen text, and stop at session end, at the privacy clear, and at jack removal. Spoken prompts speak zero entered PIN digits and zero receipt destinations. The high-contrast toggle sits on the attract screen and on every task screen header and resets to the standard theme at the privacy clear. Kiosk targets in the high-contrast theme measure at least 44 by 44px (A11Y-006). The inactivity warning presents a countdown with a More time action on the same path for audio and high-contrast users. Idle start and countdown values read Proposed in the kiosk design.

The unlock ladder at the kiosk states locker number and pull-open prompt after a grant and marks the transaction complete after the Locked report (A11Y-007). Fault states state the fault in text and spoken prompt, name the next step (attendant help), and complete zero transaction steps.

Physical access runs through commissioning records. Per A11Y-009 and AC-036, each facility commissions compliant lockers at a count of at least 5 percent of lockers and at least one of each type, subject to owner confirmation of facility classes. Writers cite the locker rule by label: ADA Standards section 811 (locker provision at section 225.2.1), as recorded in Phase 00 discovery Section 6.4. The commissioning record per unit records reach height, operating force, knee space, approach floor clearance, door swing clearance, and the placement of the tactile keypad, audio jack, volume control, tap zone marker, and high-contrast toggle. Staff operate every control from a seated approach and record pass or fail per control with measured values. Numeric reach, force, and clearance values read Unknown until the hardware owner records commissioning values per unit against section 811. Section 5.3 carries the physical rows with hardware-in-loop execution in the attended device lab.

### 4.4 CLI text surface

The CLI presents a text-only surface. Per A11Y-010, status rides in text with zero colour dependence, progress and errors stay off standard output, and API problems map through the stable problem type with plain-language error text on standard error. Colour-disabled output keeps full information parity: testers capture table, JSON, and YAML snapshots with colour disabled and assert key parity and text status cues (verification design Section 6.1). Frame C1 (docs/mockup/c1-cli-terminal.png) draws text status cues with no colour dependence in the design record.

Keyboard operation covers the full command surface. Every leaf command runs from the keyboard, prompts accept typed answers, and destructive actions require a deliberate confirmation flag. Screen reader users read linear text output. Writers require each help text to state the target record and the effect of the command in plain language. Exit codes carry machine outcomes; human outcomes ride in standard error text.

### 4.5 API error text (supporting duty)

Per A11Y-010 and SEC-026, problem responses carry a human-readable title and detail, map through the stable type, and echo zero submitted credential values. Client surfaces render the detail text beside the affected control. Writers review API text at the client surface; contract tests sit outside this review scope.

### 4.6 Cross-cutting checks

Language and locale. The kiosk attract screen carries a language entry and an accessibility entry in fixed positions. Language buttons name each language in that language, carry large text targets, and stay reachable mid-session (kiosk design Section 2.1, cited in words). The tenant configures the language list per site; configured values read Unknown. The selected language drives labels, prompts, errors, spoken prompts, and receiptless confirmations for the session. Office and recipient surfaces set the page language and mark part-language changes. Writers require date, time, number, and currency formatting to follow the selected locale, with the time zone labelled beside absolute times such as credential expiry and guest pass validity. Countdown text (remaining time) avoids zone ambiguity and still names the expiry action.

Error identification. No state relies on colour alone (A11Y-004). Each status carries a text label in the map, the detail view, and the grid row. Each field error sits beside the input, links to the input label, and states the correction. Exception text names both identities on a mismatch (locker identity scanned against locker identity assigned) and names the next action. Testers run AC-034 and AC-035 negative cases against built surfaces.

Cognitive load in exception flows. Each exception screen states the cause in plain language, names one next action, and keeps the target record identity in text. Offline and stale states state what stopped updating and name the disconnect time plus the reconnect action. Session expiry states sign-in again and submits no queued mutation on the user behalf (SEC-002). Kiosk timeout states the countdown, offers More time, and wipes personal data at expiry (A11Y-008, PRI-008 in words in SEC-CAT). Recipient credential instructions use plain language for users with low digital confidence, with the kiosk path at full strength for recipients with no account session (A11Y-010). Writers record cognitive load checks as inspection against AC-034 to AC-037 conditions; no usability test execution exists for this review.

## 5. Checklists per surface

Status values in every table: Not run. No built product exists. Design-stage inspection in Sections 3 and 4 informs the check design and proves no runtime behaviour. Criterion labels carry the WCAG 2.2 AA candidate status from Section 2 until the Sponsor and QA decision record closes C-71. Owners name the accountable role for the check in the built product phase.

### 5.1 Office web (Fluent 2 candidate; frames W1, W2, M1, M2, M10 to M12 patterns)

| Criterion (WCAG 2.2 AA candidate) | Check | Method | Status | Owner |
|---|---|---|---|---|
| 2.1.1 Keyboard; 2.4.3 Focus Order | Arrow keys move DataGrid cells; Enter activates the row action naming the target record; tab reaches every interactive element in document order | Test | Not run. No built product | A8-frontend-accessibility-architect; execution A14-qa-verification-engineer |
| 2.4.7 Focus Visible; 1.4.11 Non-text Contrast | Visible focus indicator on every interactive element; seed focus pair 5.0:1 stated in Section 3 | Test, Analysis | Not run. No built product | A8-frontend-accessibility-architect |
| 2.2.1 Timing Adjustable; 4.1.3 Status Messages | Realtime patch preserves focus, sort, filters, open dialog; alert announces via polite live region with zero focus move; stale message names disconnect time with reconnect action | Test | Not run. No built product | A14-qa-verification-engineer |
| 1.3.1 Info and Relationships; 4.1.2 Name Role Value | Sort controls state active sort in text; chart cards carry text summaries matching table values; locker states carry text labels in map, detail, grid | Test, Inspection | Not run. Design-stage text redundancy seen in frame W1; runtime labels Not run | A8-frontend-accessibility-architect |
| 3.3.1 Error Identification; 1.4.1 Use of Color | Field errors sit beside inputs, link to labels, state cause and correction; zero states rely on colour alone; severity pills carry words | Test, Inspection | Not run. Design-stage severity words seen in frame W1; runtime errors Not run | A8-frontend-accessibility-architect |
| 1.4.3 Contrast (Minimum); 1.4.11 Non-text Contrast | Text pairs and UI pairs meet AA values per theme state; input border pair passes 3:1 after OD-07 patch | Analysis, Test | Not run. Source ratios in Section 3; OD-07 open | A8-frontend-accessibility-architect |
| 2.5.8 Target Size (Minimum) | Fluent component sizes meet candidate target; touch surfaces meet the 44px mobile floor from the token table | Inspection, Test | Not run. Component sizes Proposed | A8-frontend-accessibility-architect |
| 1.4.4 Resize Text; 1.4.10 Reflow | Text resize to 200 percent and reflow at narrow widths keep actions operable with scrolling in place of target shrinkage | Test | Not run. No built product | A14-qa-verification-engineer |
| 3.1.1 Language of Page; 3.1.2 Language of Parts | Page language set; part-language changes marked; dates, times, numbers, currency follow locale; time zone labelled beside absolute times | Inspection, Test | Not run. No built product | A8-frontend-accessibility-architect |
| Dialog focus management (2.4.3, 2.4.7 candidate set) | Dialog traps focus; Escape closes; focus returns to trigger; session expiry dialog submits no queued mutation | Test | Not run. No built product | A14-qa-verification-engineer |

### 5.2 Operator and recipient mobile (M3 candidate; frames A1 to A4, M3, M5, M6, M9 patterns)

| Criterion (WCAG 2.2 AA candidate) | Check | Method | Status | Owner |
|---|---|---|---|---|
| 2.5.8 Target Size (Minimum); project floor A11Y-006 | Every target measures at least 48 by 48dp, covering chips, segmented buttons, card actions, navigation destinations, PIN reveal action | Test | Not run. No built product | A8-frontend-accessibility-architect; execution A14-qa-verification-engineer |
| 1.4.4 Resize Text; 1.4.10 Reflow | At 200 percent font scaling cards grow, labels wrap, actions stack; price, locker identity, expiry, part count stay visible; content scrolls in frame | Test | Not run. No built product | A14-qa-verification-engineer |
| 4.1.2 Name Role Value; 4.1.3 Status Messages | QR label states purpose, locker identity, expiry, PIN alternative; PIN reveal action states reveal or hide state; zero credential values render before wallet gate | Test, Demonstration | Not run. Design-stage text alternative seen in frame A3; runtime labels Not run | A8-frontend-accessibility-architect |
| Unlock stepper announcements (4.1.3 candidate; strongest-evidence wording per UX guide Section 5) | Stepper announces credential accepted, command submitted, acknowledgement received, door state observed, transaction complete; opened wording waits for door state | Test | Not run. No built product | A8-frontend-accessibility-architect; execution A14-qa-verification-engineer |
| 1.4.3 Contrast (Minimum); 1.4.11 Non-text Contrast | Seed and dynamic colour pairs meet AA values; each status colour pairs with text; retest after dynamic colour change | Analysis, Test | Not run. Source ratios in Section 3; generated theme pairs Unknown | A8-frontend-accessibility-architect |
| 1.4.1 Use of Color; 3.3.1 Error Identification | Overdue banners, revoked states, and sync states carry text labels; errors state cause and next action beside the control | Test, Inspection | Not run. No built product | A8-frontend-accessibility-architect |
| 2.3.3 Animation from Interactions (AAA candidate; project requirement) | Platform reduced motion setting stops nonessential card transitions; shimmer and spinner motion give way to static status text | Test | Not run. Motion tokens Unknown | A8-frontend-accessibility-architect |
| 3.1.1 Language of Page; 3.1.2 Language of Parts | Session language drives labels and errors; number, date, currency formats follow locale; absolute expiry times carry a time zone label | Inspection, Test | Not run. Frame A3 validity text lacks a zone label at design stage | A8-frontend-accessibility-architect |
| Operator field conditions (2.5.8 candidate set; project requirement) | 48dp floor holds in field use; scan and confirm actions reachable one-handed; haptic pulse pairs with visible success text; offline queue count and per-entry state in text | Demonstration | Not run. No built product; haptic values Proposed | A14-qa-verification-engineer |

### 5.3 Kiosk (vendor-labelled; frames M4, M6, M7, M9 patterns)

| Criterion (WCAG 2.2 AA candidate) | Check | Method | Status | Owner |
|---|---|---|---|---|
| 2.1.1 Keyboard (candidate set) | Tactile keypad mirrors every on-screen PIN action: numeric, enter, clear keys with tactile markers | Demonstration | Not run. No commissioned unit | A8-frontend-accessibility-architect with A10 (IoT and Hardware Architect) |
| 4.1.2 Name Role Value; 4.1.3 Status Messages | Spoken prompts mirror screen text; prompts start on jack insertion or activation and stop at session end, privacy clear, jack removal; zero PIN digits and zero receipt destinations spoken | Demonstration | Not run. No commissioned unit | A8-frontend-accessibility-architect with A10 (IoT and Hardware Architect) |
| 2.2.1 Timing Adjustable | Inactivity warning shows countdown with More time action on the same path for audio and high-contrast users; privacy wipe at expiry | Demonstration | Not run. Timing values Proposed | A14-qa-verification-engineer |
| 1.4.3 Contrast (Minimum); 1.4.11 Non-text Contrast; 2.5.8 Target Size (Minimum) | High-contrast theme meets AA pair values; every target at least 44 by 44px in high-contrast theme; toggle on attract screen and task headers; reset at privacy clear | Test, Demonstration | Not run. High-contrast pair values Unknown | A8-frontend-accessibility-architect |
| Unlock stepper announcements (4.1.3 candidate) | Locker number and pull-open prompt show after grant; transaction completes after Locked report; fault states name fault and next step in text and speech | Demonstration | Not run. No commissioned unit | A14-qa-verification-engineer |
| 1.4.1 Use of Color; 3.3.1 Error Identification | Credential errors, empty states, and fault states carry text and spoken wording with zero colour-only meaning | Inspection, Demonstration | Not run. Vendor screen evidence open | A8-frontend-accessibility-architect |
| 3.1.1 Language of Page; 3.1.2 Language of Parts | Attract screen language entry in fixed position; language buttons name each language in that language; selected language drives labels, prompts, errors, confirmations | Inspection, Demonstration | Not run. Site language list values Unknown | A8-frontend-accessibility-architect |
| Physical access: ADA Standards section 811; locker provision section 225.2.1 (Phase 00 discovery Section 6.4 label) | Facility count at least 5 percent and at least one per type; per-unit record of reach, force, knee space, floor clearance, door swing, control placement; seated operation pass or fail per control with measured values | Inspection, Demonstration | Not run. Numeric values Unknown until commissioning records land; hardware-in-loop required (AC-036) | A8-frontend-accessibility-architect with A10 (IoT and Hardware Architect) |
| Vendor evidence (project requirement) | Each vendor-provided screen carries vendor accessibility evidence or an open gap record with owner; LockSys-owned screens meet Sections 4.3 rows | Inspection | Not run. Vendor evidence open | A8-frontend-accessibility-architect |

### 5.4 CLI text (frame C1 pattern)

| Criterion (WCAG 2.2 AA candidate) | Check | Method | Status | Owner |
|---|---|---|---|---|
| 1.4.1 Use of Color | Status rides in text with zero colour dependence; colour-disabled snapshots keep full information parity | Test | Not run. No built CLI | A8-frontend-accessibility-architect; execution A14-qa-verification-engineer |
| 2.1.1 Keyboard | Every leaf command and prompt runs from the keyboard; confirmation flags guard destructive actions | Test | Not run. No built CLI | A14-qa-verification-engineer |
| 3.3.1 Error Identification; 3.3.3 Error Suggestion | Problems map through the stable type; plain-language error text on standard error states cause and recovery; progress and errors stay off standard output; quiet mode keeps error output | Test | Not run. No built CLI | A8-frontend-accessibility-architect |
| 1.3.1 Info and Relationships | Help text states target record and command effect in plain language; tables carry header text readable in linear screen reader order | Inspection, Test | Not run. Frame C1 design record; built CLI absent | A8-frontend-accessibility-architect |
| 1.4.4 Resize Text (candidate) | Terminal zoom and narrow widths keep locker identity and status text visible with zero truncation of identity fields | Test | Not run. No built CLI | A14-qa-verification-engineer |

## 6. Findings and open items

| Item | Status | Owner | Blocking effect |
|---|---|---|---|
| Governing WCAG version (C-71) | Contradictory: WCAG 2.1 AA source contract against WCAG 2.2 AA candidate | Sponsor with A14 decision record | Checks run under the candidate label with zero compliance claims |
| Input border contrast (OD-07) | Open defect: 1.5:1 stated against at least 3:1 | A8-frontend-accessibility-architect assigns patch or waiver owner | A11Y-005 stays open until a token value passes measurement |
| Generated Fluent and M3 theme pairs | Unknown: theme files do not exist (OD-02, OD-03 labels) | A8-frontend-accessibility-architect | Contrast rows stay Not run per theme state |
| Kiosk high-contrast pair values | Unknown | A8-frontend-accessibility-architect with A10 (IoT and Hardware Architect) | Kiosk contrast row stays Not run |
| Vendor kiosk screen evidence | Unknown | A8-frontend-accessibility-architect | Vendor screens carry open gaps; zero vendor conformance claims |
| ADA numeric measurements per unit | Unknown: reach, force, clearance values await commissioning records against section 811 | A10 (IoT and Hardware Architect) through commissioning records | Count and method rules hold; numeric pass lines wait for unit records |
| Facility class confirmation for the 5 percent count | Unknown | Compliance owner function with A8 review | Count rule applies subject to confirmation (A11Y-009) |
| Accessibility tool selection for built surfaces | Unknown pending owner confirmation; Playwright with axe stands as a proposal in the verification design | A14-qa-verification-engineer with A8 review | Scan rows stay Not run until tool, version, and browsers record |
| Motion tokens | Unknown in the token table; durations cited from the motion source | A8-frontend-accessibility-architect | Reduced motion rows test platform-setting behaviour at build stage |
| Site language list values | Unknown per site configuration | Tenant configuration owner with A8 review | Language rows test the configured list once a site record exists |
| Attended device lab inventory | Unknown: units, firmware versions, reader sets | A10 (IoT and Hardware Architect) | Kiosk and physical rows stay Not run until commissioned units exist (AC-036) |

## 7. Evidence and status note

Writers mark this review Proposed at issue on 2026-12-15. Writers mark execution evidence Unknown for every checklist row. Writers mark the governing WCAG version Contradictory per C-71, the input border pair a failing open defect per OD-07, generated theme pairs Unknown, kiosk high-contrast pair values Unknown, vendor screen evidence Unknown, ADA numeric values Unknown, the accessibility tool selection Unknown, motion tokens Unknown, site language list values Unknown, and the attended lab inventory Unknown. Writers claim no WCAG certification, no scan pass, and no test execution in this document. Writers trace A11Y-001 to A11Y-010 rows to AC-034 to AC-037 conditions, token pair values to Section 7 of the design tokens document, frame names to the mockup README inventory, and physical commissioning duties to AC-036.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 05 accessibility review (UX-A11YREV) with per-surface checklists | Pending A14, A12, and A0 review |
