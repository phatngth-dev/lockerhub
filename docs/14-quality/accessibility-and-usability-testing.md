---
id: QA-A11YTEST
title: LockSys Accessibility and Usability Testing
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A14-qa-verification-engineer
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "648273323e929c1fbacf9543f9bfde8950371b9e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29119 series
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Accessibility and Usability Testing (QA-A11YTEST)

Owner: A8-frontend-accessibility-architect. Reviewers: A14-qa-verification-engineer, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers define accessibility checks and usability observation scripts in this plan. Writers record every execution cell Not run. The tracked repository holds zero product implementation evidence, and this plan proves no product behaviour.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

## 1. Purpose and scope

A8 uses this plan for Phase 12 activity 2 (accessibility and usability inside the test levels) with A14 QA input on run records and gates. Testers place accessibility checks at component, integration, end-to-end, hardware-in-loop, and UAT levels under Section 3. Testers run task-based usability scripts at UAT and field pilot level under Sections 9 to 11.

Writers seed duties from the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) rows A11Y-001 to A11Y-010, the [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT) rows AC-034 to AC-037, and the [control and evidence matrix](../13-privacy-compliance/control-and-evidence-matrix.md) (CTRL-MATRIX) rows CTRL-36 to CTRL-40. Writers take journey steps from [user journeys](../02-business-analysis/user-journeys.md) (UJ-CAT) and persona jobs from [personas and jobs to be done](../01-product/personas-and-jobs-to-be-done.md) (PERS-JTBD). Writers carry every row of the [accessibility review](../../design/docs/accessibility-review.md) (DS-A11Y) forward as Not run. DS-A11Y records inspection findings on design boards and claims zero executed test.

Writers set the accessibility target as a candidate. The [standards register](../00-framework/standards-register.md) lists WCAG 2.2 at https://www.w3.org/TR/WCAG22/, retrieved 2026-12-15, with scope covering accessibility requirements and checks for every user interface. Contradiction C-71 in the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md) preserves WCAG 2.1 AA against the WCAG 2.2 AA candidate. Testers record candidate results with zero compliance claim until the sponsor records the C-71 decision (A11Y-001, AC-037, CTRL-36). Writers never record WCAG certification from this plan.

## 2. How to read this plan

**AT cases.** Testers execute accessibility checks AT-01 to AT-18. Each row names seed A11Y rows, candidate WCAG 2.2 criteria, surfaces, tester procedure, and the record the tester produces. Testers confirm each criterion level against the publisher text at the register URL before the first recorded run.

**UT scripts.** The moderator runs usability scripts UT-01 to UT-05. Each script names the UJ journey and persona, the task steps the moderator reads, and the observation duties the moderator records. Section 9 fixes the threshold rule.

**Execution status.** Every AT and UT execution cell reads Not run at issue. A checker or reviewer upgrades a cell after a dated run record exists. Writers hold tool selection, lab inventory, assistive-technology versions, ADA numeric values, and usability thresholds Unknown under Section 12.

**Evidence vocabulary.** Writers use Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, and Contradictory. Testers record candidate observations and defects. Testers claim Approved status for zero rows from this plan.

## 3. Test levels and responsibility

Writers map Phase 12 activity 2 levels to accessibility and usability duties in Table 1. A pass at one level supports the next level and proves zero WCAG compliance on the higher level.

| Level | Accessibility and usability duties | Lead and record |
|---|---|---|
| Unit and component (L1) | Testers assert accessible names, roles, values, focus hooks, and error linkage per component (AT-02, AT-04). Testers measure token pair inputs for AT-06 and AT-07. Testers keep label assertions separate from golden images, because a screenshot proves zero label. | A8 owns duties. A14 owns run records. |
| Integration and API contract (L2) | Testers prove realtime patch preservation, polite announcements, and stale-data presentation (AT-03). Testers inspect problem title and detail text with zero credential echo (AT-16). Testers prove notice text carries locker identity in words (AT-05, AT-18). | A8 with A11 input on contract records. |
| End-to-end (L2 screens; L4 pilot legs) | Testers walk keyboard paths, 200 percent scaling frames, wallet gate states, and unlock ladder announcements on each surface (AT-02, AT-08, AT-10). Testers run automated scans per screen under Section 8. | A8 owns scripts. A14 owns gate evidence. |
| Hardware-in-loop and attended lab (L3) | Testers run kiosk warning, toggle, audio, and keypad checks on physical units and prove door-state display truth (AT-10 to AT-14). Testers commission ADA units with measured values (AT-14). | Lab owner owns rig and versions. Attendant present for door actuation. |
| UAT and field pilot (L4) | The moderator runs UT-01 to UT-05 and records field legibility observations (Section 11). Testers feed defects into triage by AT or UT identifier. | Moderator observes. Sponsor owns thresholds and pilot exit. |

## 4. Candidate governance (AT-01)

| ID | Seed and candidate criteria | Surfaces | Tester procedure | Record expected | Execution |
|---|---|---|---|---|---|
| AT-01 | A11Y-001; AC-037; CTRL-36. Candidate check: governance inspection, zero WCAG criterion claim. | All surfaces | The tester inspects run records for the WCAG 2.2 AA candidate label, the open C-71 note, and the OD-07 disposition. The tester fails any record that claims WCAG compliance before the decision record exists. | Governance inspection record with decision pointer or open-contradiction note | Not run |

The sponsor with QA (A14) closes C-71 through a decision record naming the governing version for new checks and for the NFR-024 correction. CTRL-36 evidence holds after the decision record and the candidate register both exist. Until that point, testers label every AT result a candidate result.

## 5. Accessibility test plan per surface

### 5.1 Office web (Material 3, SURF-01)

Testers cover the dashboard, locker map, billing, maintenance, and evidence facets. The surface carries tenant selector, filters, DataGrids, dialogs, cards, banners, and live regions per the [client architecture](../11-application-engineering/client-architecture.md).

- Testers tab from the tenant selector through filters to the first row action and assert document order at each stop (AT-02).
- Testers move DataGrid cells with arrow keys, activate row actions with Enter, close menus and dialogs with Escape, and assert focus return (AT-02).
- Testers publish a realtime update with focus, sort, filter values, and an open dialog in place and assert zero state loss (AT-03).
- Testers cut the connection and assert the stale-data banner names the disconnect time, offers reconnect, and stops value patching (AT-03).
- Testers read severity and state with text labels beside colour in the map, detail card, and grid row (AT-04).
- Testers submit billing, assignment, and export dialogs and assert field errors sit beside inputs and export wording states audit entry (AT-04).

### 5.2 Operator phone (Material 3, SURF-02)

Testers cover deposit, pickup exception assist, maintenance, and diagnostics tasks for ACT-05 and ACT-08. The stepper carries task position. Scanning input carries the same permission and audit rules as typed entry.

- Testers step through deposit and maintenance flows and assert each stepper state announces in text with zero colour-only or icon-only meaning (AT-04, AT-10).
- Testers present a valid assignment code by scan and by manual entry and assert the identical check path. Testers present an unknown code and assert rejection text beside the scan action with Rescan and manual entry paths (AT-05).
- Testers assert Confirm deposit stays disabled until the API reports a closed door. Testers record the disabled-confirm rule as a Proposal from the operator design.
- Testers measure primary actions at the 48 by 48dp floor and record haptic pulses paired with visible success text (AT-08).
- Testers record one-hand reach, gloved-hand input, and outdoor-light readability with device, lighting, and outcome per observation (AT-17). PERS-JTBD lists each item as an ACT-05 need for confirmation. Testers claim zero field result at issue.

### 5.3 Recipient phone (Material 3, SURF-03)

Testers cover rental, parcel pickup, credential wallet, and expiry states for ACT-04. The surface serves recipients with low digital confidence and recipients with zero account session through the kiosk path.

- Testers assert zero credential value renders before the wallet gate passes (AT-10).
- Testers read the QR label for purpose, locker identity, expiry, and PIN text alternative. Testers toggle PIN reveal and assert the action states reveal or hide (AT-10).
- Testers open expired, locked, and revoked states and assert each state names the recovery action in text (AT-05).
- Testers read credential and expiry instructions and record plain-language comprehension points without staff help (AT-18).
- Testers confirm pickup notices and loan confirmations carry a second channel, so the kiosk screen holds zero sole copy (AT-18).

### 5.4 Kiosk (Material 3 large-screen, SURF-04 screen and unit)

Testers run LockSys-specified kiosk screens in an attended lab on physical units. The vendor boundary document owns the split between LockSys-specified screens and vendor-supplied areas. Vendor capability per model reads Unknown until the device profile record states support.

- Testers run one action per screen with large type and assert the support number persists across task screens (AT-02, AT-12). Writers carry consistent help as a candidate check under WCAG 2.2 SC 3.2.6 (A).
- Testers grant access and assert the kiosk shows locker number and pull-open prompt after grant. Testers mark transaction complete after the Locked report (AT-10).
- Testers idle each session type and assert the countdown warning offers More time on the same path for audio and high-contrast users (AT-11).
- Testers toggle high contrast on the attract screen and task headers, assert the 48 by 48dp floor, and assert reset at the privacy clear (AT-12).
- Testers insert the audio jack, activate accessibility entry, and remove the jack. Testers assert prompt start and stop points, screen-text mirroring, and zero spoken PIN digits or receipt destinations (AT-13).
- Testers enter PIN by tactile keypad and by screen and assert action parity with tactile markers (AT-13).

Section 10 states the physical commissioning method. Screen checks in this section prove zero reach or force result.

### 5.5 CLI (text, SURF-05) and API problem text (SURF-06)

Testers operate the CLI end to end with a screen reader and with colour disabled. The CLI holds zero authority past office web authority for the same actor.

- Testers assert status rides in text with zero colour dependence (AT-15).
- Testers assert progress, prompts, counts, and errors stay off standard output and errors ride standard error as plain language (AT-15).
- Testers invoke success, usage, auth, validation, network, and conflict outcomes and assert exit codes carry meaning without colour (AT-15).
- Testers assert quiet mode suppresses progress and preserves the full standard output payload and error output (AT-15).
- Testers map recorded problem responses by stable problem type and assert human-readable title and detail with zero credential echo (AT-16).

SURF-06 carries no human interface. AT-16 inspects recorded responses and claims zero interface result.

## 6. Candidate criteria map (AT-02 to AT-18)

Table 2 maps each A11Y row to tester procedures. Candidate criteria name WCAG 2.2 success criteria at A or AA level. Testers treat AAA criteria as informative observation only and record zero AA claim from an AAA observation.

| ID | Seed and candidate criteria | Surfaces | Tester procedure | Record expected | Execution |
|---|---|---|---|---|---|
| AT-02 | A11Y-002; SC 2.1.1 Keyboard (A), SC 2.1.2 No Keyboard Trap (A), SC 2.4.3 Focus Order (A), SC 2.4.7 Focus Visible (AA), SC 2.4.11 Focus Not Obscured Minimum (AA) | SURF-01 to SURF-04 screens | The tester tabs in document order over every interactive element. The tester moves DataGrid cells by arrow keys, activates the focused row action by Enter, closes menus and dialogs by Escape, and traps focus in open dialogs. | Keyboard path record per surface with focus stops and return points | Not run |
| AT-03 | A11Y-003; SC 2.4.7 Focus Visible (AA), SC 4.1.3 Status Messages (AA) | SURF-01; SURF-02; SURF-03 | The tester sets focus, sort, filters, and an open dialog, publishes an update, and asserts preservation. The tester publishes an alert and asserts polite announcement with zero focus movement. The tester disconnects and reads the stale-data banner. | Live region and stale-data record per surface | Not run |
| AT-04 | A11Y-004; SC 1.3.1 Info and Relationships (A), SC 1.4.1 Use of Color (A), SC 2.4.6 Headings and Labels (AA), SC 3.3.2 Labels or Instructions (A), SC 4.1.2 Name Role Value (A) | SURF-01 to SURF-04 screens | The tester reads each action label for its target record, each sort control for active sort text, and each chart card for its text summary. The tester checks map, detail, and row states for text beside colour. | Label inspection record per screen group | Not run |
| AT-05 | A11Y-004, A11Y-010; SC 3.3.1 Error Identification (A), SC 3.3.3 Error Suggestion (AA) | SURF-02; SURF-03; SURF-04 | The tester submits invalid codes, expired credentials, and locked attempts. The tester asserts error text beside the affected input, linkage to the label, and a named recovery action in text. | Error identification record per failure type | Not run |
| AT-06 | A11Y-005; SC 1.4.3 Contrast Minimum (AA), SC 1.4.11 Non-text Contrast (AA) | All surfaces; design tokens | The tester measures each text and UI pair per theme state against candidate AA values: normal text at least 4.5 to 1, large text at least 3 to 1, UI components at least 3 to 1. The tester remeasures generated theme pairs after each generation change. | Token pair measurement record per pair and theme state | Not run |
| AT-07 | A11Y-001, A11Y-005; SC 1.4.11 Non-text Contrast (AA). Defect OD-07. | All surfaces; design tokens | The tester measures the input border pair in each theme state. The source token record states 1.5 to 1 against a requirement of at least 3 to 1. The tester records a defect until a token patch passes measurement or an owner records a waiver. The tester reruns AT-07 on each token change as the regression check. | OD-07 measurement record with defect or waiver reference | Not run |
| AT-08 | A11Y-006; SC 1.4.4 Resize Text (AA), SC 1.4.10 Reflow (AA), SC 2.5.8 Target Size Minimum (AA) | SURF-02; SURF-03; SURF-04; SURF-01 text resize | The tester measures targets at 48 by 48dp on phone and PWA surfaces and 48 by 48dp in the kiosk high-contrast theme. The tester sets 200 percent scaling and asserts card growth, label wrap, action stacking, and visible identity, price, and expiry with zero truncation. | Target and scaling record per surface and theme | Not run |
| AT-09 | Project reduced-motion duty; SC 2.3.3 Animation from Interactions (AAA, informative) | SURF-01; SURF-02; SURF-03; SURF-04 screens | The tester turns the platform reduced-motion setting on and asserts nonessential transitions stop. The tester records the AAA observation apart from AA candidate results. | Reduced-motion record per surface | Not run |
| AT-10 | A11Y-007; SC 1.1.1 Non-text Content (A), SC 4.1.2 Name Role Value (A), SC 4.1.3 Status Messages (AA) | SURF-02; SURF-03; SURF-04 | The tester walks the unlock ladder with a screen reader: credential accepted, command submitted, acknowledged, door observed, item retrieved. The tester asserts the strongest observed step renders, the QR label states purpose, locker identity, expiry, and PIN alternative, and the PIN reveal action states reveal or hide. The tester asserts zero credential render before the wallet gate and kiosk completion after the Locked report. | Screen reader script record per unlock step | Not run |
| AT-11 | A11Y-008; SC 2.2.1 Timing Adjustable (A) | SURF-04 | The tester idles rental, pickup, and attendant sessions. The tester asserts countdown warning, More time restart, wipe at expiry, and pause while a door reports Open. | Timeout wipe demonstration record per session type | Not run |
| AT-12 | A11Y-008, A11Y-005, A11Y-006; SC 1.4.3 (AA), SC 1.4.11 (AA) | SURF-04 | The tester toggles high contrast from the attract screen and each task header, measures targets, and asserts reset at the privacy clear. | High-contrast demonstration record | Not run |
| AT-13 | A11Y-007, A11Y-008; SC 1.3.3 Sensory Characteristics (A) with project audio duties | SURF-04 | The tester runs jack insertion, accessibility activation, jack removal, session end, and privacy clear. The tester asserts spoken prompts mirror screen text, speak zero PIN digits and zero receipt destinations, and stop at each stop point. The tester mirrors each PIN action on the tactile keypad. | Attended audio and keypad record | Not run |
| AT-14 | A11Y-009; AC-036. Physical commissioning method, zero WCAG web criterion claim. | SURF-04 facility units | The tester counts compliant lockers, measures reach, force, knee space, and clearances per control, records assistive control placement, and operates each control from a seated approach. Section 10 states the method. | Commissioning record per unit; Blocked where no record exists | Not run |
| AT-15 | A11Y-010; SC 1.4.1 Use of Color (A) as informative check on text-only operation | SURF-05 | The tester runs each command class with a screen reader and colour disabled. The tester asserts text status, standard error placement, stable problem mapping, exit code meaning, and quiet-mode duties. | CLI text operation record per command class | Not run |
| AT-16 | A11Y-010; SEC-026 touchpoint | SURF-06 records | The tester inspects recorded problem responses for human-readable title and detail and scans each response for credential echo. | Problem text inspection record | Not run |
| AT-17 | A11Y-002, A11Y-004, A11Y-006 operator slice | SURF-02 field use | The tester records stepper text, scan and manual parity, disabled-confirm behaviour, target size, one-hand reach, gloved input, and outdoor readability with device, lighting, and outcome. | Field observation record per device and lighting condition | Not run |
| AT-18 | A11Y-010; SC 3.1.5 Reading Level (AAA, informative) | SURF-03; SURF-04 | The tester presents credential and expiry instructions to recipients with low digital confidence and records comprehension points. The tester completes pickup with zero account session at the kiosk and asserts second-channel confirmation. | Plain-language observation record | Not run |

Writers trace AT-02 to AT-05 to A11Y-002 to A11Y-004, AT-06 and AT-07 to A11Y-005 with A11Y-001, AT-08 to A11Y-006, AT-10 to A11Y-007, AT-11 to AT-13 to A11Y-008, AT-14 to A11Y-009, and AT-15 to AT-18 to A11Y-010. Reduced motion (AT-09) tests a project duty from the verification design. WCAG 2.2 AA sets zero reduced-motion criterion, and the tester records the AAA observation apart from candidate AA results.

## 7. Assistive-technology matrix

Table 3 names candidate combinations for the lab owner to confirm. Writers record Unknown in every status cell. The lab owner records exact assistive-technology and browser versions, device models, and kiosk firmware before the first recorded run. A later revision replaces Unknown cells with versioned run references.

| Surface | Candidate combination | Status |
|---|---|---|
| Office web (SURF-01) | NVDA with Chrome on Windows | Unknown pending lab |
| Office web (SURF-01) | JAWS with Edge on Windows | Unknown pending lab |
| Office web (SURF-01) | VoiceOver with Safari on macOS | Unknown pending lab |
| Office web (SURF-01) | Keyboard-only operation in Chrome, Edge, and Firefox; zoom to 200 percent | Unknown pending lab |
| Operator phone (SURF-02) | TalkBack with Chrome on Android | Unknown pending lab |
| Operator phone (SURF-02) | VoiceOver with Safari on iOS | Unknown pending lab |
| Recipient phone (SURF-03) | TalkBack with Chrome on Android | Unknown pending lab |
| Recipient phone (SURF-03) | VoiceOver with Safari on iOS | Unknown pending lab |
| Kiosk (SURF-04) | Headphone audio path, tactile keypad, high-contrast theme per unit | Unknown per model pending device profile |
| CLI (SURF-05) | Screen reader with terminal on each shipped operating system | Unknown pending lab |

Native phone form stays Proposed pending the sponsor channel decision, so phone rows state responsive web and PWA behaviour at issue. A native ruling adds platform rows at the next revision. Testers claim zero assistive-technology support from candidate rows.

## 8. Automated checks scope

Writers propose an axe-class scan in browser tests. The verification design records a Playwright proposal with the `@axe-core/playwright` package on 2026-12-15: whole-page scans with `AxeBuilder` and scoped scans with `AxeBuilder.include()`. Writers hold the tool selection Proposed. The Frontend Engineer confirms stack, version, and target browsers before the first recorded run, and A14 records the confirmation beside the first run record.

Testers scan each office screen whole-page and scan DataGrid and dialog regions scoped. Testers record each violation as a defect with screen, region, and state. A scan proves the scanned region in the scanned state and zero conduct past that region. Testers assert zero violations or record defects. Testers claim zero WCAG compliance from a scan result (A11Y-001, AC-034).

Manual duties remain with testers:

- Keyboard paths, focus trap, and focus return (AT-02).
- Realtime preservation, polite announcement, and stale-data wording (AT-03).
- Action labels, sort text, field error linkage, and chart text summaries (AT-04).
- Token pair measurements including the OD-07 regression check (AT-06, AT-07).
- Unlock ladder wording truth against door reports (AT-10).
- Kiosk audio mirroring, keypad parity, and privacy clear behaviour (AT-11 to AT-13).
- Seated physical operation with measured values (AT-14).

Testers treat golden image changes as review signals. A reviewer approves each golden update with a trace note naming the changed requirement or design section. Label assertions run apart from image capture in every suite.

## 9. Usability testing: task scripts and observation duties

The moderator runs UT-01 to UT-05 with participants who hold the named persona jobs. The moderator reads task goals in plain words, withholds method hints, and records assists, errors, and verbatim confusion points. The moderator records step completion, completion time, and error counts as observations. The sponsor owns pass thresholds.

**Threshold rule.** Writers record usability thresholds Unknown pending sponsor adoption. Writers adopt zero SUS score, zero completion-rate target, and zero time bound in this plan. A later sponsor record may adopt a survey instrument or a completion threshold with a counting rule. Until that record exists, the moderator reports observations and A14 gates zero script on an invented number.

**Participant duties.** The moderator recruits participants by persona and includes screen reader users, keyboard-only users, low-vision users under scaling, and seated kiosk users across the script set. The sponsor with the UX Researcher owns sample sizes, consent text, and session recording consent. Writers record sample size Unknown at issue. The moderator briefs support paths (ACT-12 recovery, ACT-03 site help) before each script and stops any step that risks a door, a custody record, or a payment.

### UT-01 Deposit (UJ-02, ACT-05 courier)

Surfaces: operator phone and kiosk. Task: deposit one pre-registered parcel and confirm the deposit.

1. The moderator hands the participant an assignment code. The participant scans the code, receives the locker assignment card, opens the assigned door, places the parcel, closes the door, and confirms.
2. The moderator hands an unknown code. The participant reads the rejection, chooses manual entry, and completes deposit through typed entry.
3. The moderator presents a locker label that mismatches the assignment. The participant reads both identities and follows the reassignment path.

Observation duties: the moderator records scan success per attempt, manual-entry recovery, identity-match comprehension, disabled-confirm understanding, and outdoor readability notes. The moderator records each assist with the step identifier.

### UT-02 Pickup recovery (UJ-02, ACT-04 recipient with ACT-12 support)

Surfaces: recipient phone and kiosk. Task: retrieve a parcel, then recover from credential failure.

1. The participant presents a valid QR or PIN credential at the kiosk, removes the parcel, closes the door, and confirms retrieval.
2. The moderator expires the credential. The participant reads the expired state, finds the recovery action in text, and contacts support through the stated path.
3. The moderator locks the credential through failed attempts. The participant reads the lockout text and completes the ACT-12 recovery handoff with zero credential value spoken or shown to a second person.

Observation duties: the moderator records credential entry success per method, expired-state comprehension, lockout recovery completion, and plain-language points from AT-18. The moderator records zero PIN or destination disclosure during support contact.

### UT-03 Checkout (UJ-03, ACT-04 employee with ACT-06 oversight)

Surfaces: kiosk. Task: borrow a charged asset and return the asset in recorded condition.

1. The participant presents badge and PIN, reads the battery outcome in text, retrieves the assigned device, and closes the door.
2. The moderator forces the below-threshold battery branch. The participant reads the alternative-device offer and completes checkout on the offered device.
3. The participant returns the device, reads the condition outcome, and confirms check-in closure.

Observation duties: the moderator records authorization comprehension, battery-branch understanding, wait-state reading where no charging compartment exists, and check-in completion. The moderator records second-channel confirmation receipt.

### UT-04 Evidence export (UJ-04, ACT-07 officer with ACT-11 review)

Surfaces: office web and kiosk. Task: register evidence, review the custody trail, and export the chain.

1. The participant registers an item, deposits through the kiosk, and reads door and clearance outcomes in text sentences.
2. The participant reviews the custody trail by keyboard and opens the export dialog.
3. The participant exports in PDF, CSV, and JSON and confirms the export log entry with actor, time, scope, and format.

Observation duties: the moderator records keyboard completion per screen, trail comprehension, export-format selection, CSV and JSON assistive-technology review, and export log confirmation. The moderator attempts one clearance-denied access and records denial-text comprehension with zero bypass offered.

### UT-05 Rental settle (UJ-05, ACT-04 renter)

Surfaces: recipient phone, kiosk, and office billing view. Task: rent one locker, access contents, return, and confirm settlement.

1. The participant states size, duration, and charging need, reads price and term before payment confirmation, pays or binds an account, and activates the credential.
2. The participant accesses the locker during the term, extends or renews where the script tenant policy allows, and reads expiry notices in text.
3. The participant removes contents, closes the door, and reads release confirmation and the settlement line handoff to billing records.

Observation duties: the moderator records assignment comprehension, price-before-payment reading, credential activation success, expiry-notice comprehension, extension completion, and settlement-line location. The moderator records duplicate-start prevention wording where kiosk and phone starts collide.

UJ-01 tenant onboarding carries zero UT script in this plan. Office form duties for onboarding ride on AT-02 and AT-04 label and keyboard checks. A later revision adds an onboarding script after the sponsor confirms participant access to platform admin tasks.

## 10. Physical access checks

Testers commission each facility unit before site staff place the unit in service (A11Y-009, AC-036, CTRL-40). The hardware owner records numeric reach, force, and clearance values per unit against ADA Standards section 811. Writers invent zero numeric pass line in this plan.

Commissioning steps per unit:

1. The tester counts lockers by type and identifies compliant units at a count of at least 5 percent of lockers and at least one of each type. Facility-class confirmation reads Unknown pending the owner record.
2. The tester measures and records reach height, operating force, knee space, approach floor clearance, and door swing clearance for the credential reader, PIN keypad, audio jack, volume control, tap zone, and high-contrast toggle.
3. The tester records tactile keypad, audio jack, volume control, tap zone marker, and high-contrast toggle placement as commissioning facts with photographs or video markers in the unit record.
4. A seated operator works each control from a seated approach. The tester records pass or fail per control beside measured values and date.
5. The tester records a unit with zero commissioning record as Blocked with the commissioning cause.

The accessible assignment preference stays a Proposal under FR-011 and FR-012. Testers test the preference after an owner approves the proposal. All execution in this section reads Not run. Hardware lab inventory reads Unknown pending the lab owner rig definition.

## 11. Field pilot duties

The pilot lead opens field pilot after candidate AT records exist for office, phone, and kiosk screens, the OD-07 disposition stands as defect or waiver with an owner, per-unit commissioning records exist for pilot units, and support paths stand briefed for ACT-12 and ACT-03. The pilot lead records pilot sites, device models, firmware versions, and lighting conditions per observation.

During pilot sessions, observers record:

- Courier one-hand reach, gloved input, scan success under glare, and manual-entry recovery (UT-01, AT-17).
- Recipient credential recovery comprehension at unattended banks (UT-02).
- Offline fail-closed wording comprehension where connectivity drops mid-task. Writers hold offline behaviour Unknown with a fail-closed Proposed default and claim zero offline confirmation.
- Shared-device shift handover understanding, with zero prior-shift parcel data visible to the incoming courier.
- Kiosk audio intelligibility with headphones and ambient site noise, and privacy clear completion at unattended timeout.

Observers file defects by AT or UT identifier with surface, device, assistive technology or input method, and step. The sponsor owns pilot exit criteria and knows zero threshold in this plan. The pilot lead closes pilot with an observation report and a defect list. A release claim waits for A14 gate records apart from this plan.

## 12. Open values

| Item | Status | Owner and blocking effect |
|---|---|---|
| Governing WCAG version per C-71 (A11Y-001) | Contradictory: WCAG 2.1 AA against WCAG 2.2 AA candidate | Sponsor with QA (A14) decision record. Checks run to the 2.2 AA candidate with zero compliance claim. |
| Input border contrast defect OD-07 | Open defect at 1.5 to 1 against at least 3 to 1 | A8 owns token patch or waiver. AT-07 regresses the pair on each token change. |
| Generated theme pairs (OD-02, OD-03) | Assumption | A8 tests generated pairs at build under AT-06. |
| Accessibility tool selection and versions | Proposed (axe-class scan); stack, version, browsers Unknown | Frontend Engineer confirms before first run. Manual duties in Section 8 remain. |
| Assistive-technology matrix | Unknown pending lab | Lab owner records versions before first run (Section 7). |
| Hardware lab inventory and kiosk vendor capability per model | Unknown | IoT and Hardware Architect (A10) through device profile records. Kiosk AT rows wait for unit records. |
| ADA numeric measurements per unit (A11Y-009) | Unknown | Hardware owner records measured values per unit. Method in Section 10 holds. |
| Usability thresholds, survey instrument, sample sizes | Unknown pending sponsor | Sponsor with UX Researcher records thresholds with counting rules. Moderators collect observations under Section 9. |
| Phone surface form (DEC-P00-01) | Proposed: responsive web and PWA for v1 | Sponsor decision. Phone AT and UT rows state web behaviours at issue. |
| Kiosk idle and countdown values | Proposed in kiosk design | Testers record configured values per unit under AT-11. Writers hard-code zero value in this plan. |

Writers trace AT-01 to AT-18 to A11Y-001 to A11Y-010, AC-034 to AC-037, and CTRL-36 to CTRL-40. Writers trace UT-01 to UT-05 to UJ-02 to UJ-05 and to ACT-04, ACT-05, ACT-06, ACT-07, and ACT-11 in PERS-JTBD. Writers trace CTRL-40 physical duties to Section 10 and CLI duties to AT-15 and AT-16.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 12 plan QA-A11YTEST: AT-01 to AT-18, UT-01 to UT-05, all execution Not run | Pending A14, A12, and A0 review |
