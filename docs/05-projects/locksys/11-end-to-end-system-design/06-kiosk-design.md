# LockSys Kiosk Design: Walk-Up Rental, Parcel, and Credential Presentation at the Locker Bank

Governing standards:

- WCAG 2.2 governs accessibility checks for the kiosk interface. Writers target WCAG 2.2 AA checks and claim no compliance from this document.
- ADA Standards section 811 governs storage accessibility through the U.S. Access Board. Writers cite the Access Board retrieval recorded in `01-discovery-ba-domain.md` Section 6.4.
- ISO 9241-210:2019 governs the human-centred design process, including usability evaluation of each kiosk flow before builders freeze a frame.

Design system: Material Design 3, large-screen adaptation, following `02-design-systems.md` Sections 1, 5, and 6 and the screen-by-screen details in `design/docs/m3/kiosk.md`.

Owners: Kiosk UX Designer and Embedded/IoT Engineer, acting jointly.

Status: Proposed.

Writers design one walk-up surface for rental, parcel deposit and pickup, and credential presentation at the locker bank. Writers trace actors, journeys, and the ADA locker rule to `01-discovery-ba-domain.md`. Writers trace frame geometry and target sizes to `design/docs/screen-inventory.md (repository-root path)` rows M4, M6, M7, and M9 and to `02-design-systems.md` Sections 5, 6, and 7. Writers trace credential and facility requirements to `../modules/access-credentials.md` and `../modules/facilities.md`.

## 1. Purpose and scope

Writers scope the kiosk to work at the locker bank. The kiosk starts and finishes physical tasks at the bank and hands account, billing, and administration work to the mobile apps, the web office, and the platform API.

In scope:

- Walk-up rental for a walk-up customer. ACT-04 uses the kiosk with no account session, selects a locker need, receives a platform assignment, and pays or binds the rental under Journey A in `01-discovery-ba-domain.md` Section 5.1. Designers force no sign-in before the customer selects a size and duration.
- Credential presentation for ACT-04, ACT-05, and ACT-07 and for a guest holder. The customer, courier, or custodian presents a PIN, QR code, RFID tag, biometric credential where the unit equips a reader, or guest pass at the kiosk, and the device layer opens the assigned locker.
- Courier deposit assist for ACT-05. The courier scans or enters an assignment code, the platform assigns a locker, the courier deposits the parcel, and the kiosk confirms the deposit under Journey B in `01-discovery-ba-domain.md` Section 5.2.
- Parcel pickup for ACT-04 and parcel return completion with staff under FR-029. The kiosk opens the locker for pickup, confirms removal and door closure, and offers the survey trigger after pickup.
- Attendant mode for ACT-03 Site Manager oversight and ACT-08 on-site device work. An attendant assists the person at the bank, opens a faulted locker under a staff credential, and starts recovery without handling the customer credential.

Out of scope:

- Tenant, facility, and locker hierarchy administration. ACT-02 and ACT-03 manage Site, Zone, LockerBank, and LockerUnit records on the web office under FR-008 in `../modules/facilities.md`. The kiosk reads the hierarchy record for its own bank and edits no hierarchy record.
- Long-term account and billing management. The mobile customer app and the web office complete account binding, subscription work, payment method management, and invoice work. The kiosk hands the customer to those surfaces and records the durable platform result.
- Evidence registration and export. ACT-07 registers and exports evidence on the web office under FR-037 and FR-040 in the custody lifecycle. The kiosk only gates locker access and records access events.
- Remote screen-share support. No source authorizes remote viewing or control of the kiosk screen. Writers record support for remote screen-share as Unknown in Section 6.

Writers bind each kiosk unit to one facility hierarchy record under FR-008. The unit displays only lockers in its assigned LockerBank, sends telemetry for those lockers under FR-010, and reports ADA parameters for those lockers under FR-011.

## 2. Session design

Designers run every kiosk task inside one short, clearable session. A session starts at the attract screen, holds personal data only while the person works at the screen, and clears personal data at completion, at timeout, and at every return to the attract screen.

### 2.1 Attract screen and language select

1. The attract screen loops a plain invitation with three primary actions: Rent a locker, Deposit a parcel, and Pick up a parcel. The screen shows no personal data, no locker contents, and no prices the platform has not confirmed for the current session.
2. The attract screen carries a language entry and an accessibility entry in a fixed position. The accessibility entry pauses animation, starts spoken prompts through the audio jack, and offers the high-contrast mode toggle before the person starts a task.
3. The first touch on an action opens language select. Language buttons carry large text targets and name each language in the language itself. The tenant configures the language list for the site, and writers record the configured list values as Unknown until a site configuration states them.
4. The selected language drives every label, prompt, error message, spoken prompt, and receiptless confirmation for the session. The language entry stays reachable on task screens so the person changes language mid-session without restarting.
5. Any touch on the attract screen stops the loop promptly and opens the selected task path. The kiosk honours the reduced-motion rule that `02-design-systems.md` Section 5.3 states for touch surfaces and stops looping motion on accessibility activation.

### 2.2 Inactivity timeout, countdown, and data wipe

1. **Proposal:** the kiosk starts a visible warning countdown after 90 seconds without input. The countdown counts down the final 15 seconds on screen, speaks the remaining time when audio prompts run, and offers a large More time action. Any touch, keypad press, card tap, or scan resets the idle timer.
2. The More time action restarts the idle period once per warning. The kiosk repeats the warning after the restarted period. Designers give audio and high-contrast users the same More time path as every other user.
3. At countdown expiry, the kiosk wipes the session from the screen and from local session storage. The wipe clears PIN digits, the email or SMS destination, the rental summary, the credential presentation state, and the spoken-prompt queue, and then the kiosk returns to the attract screen.
4. The wipe clears screen-local data only. The platform keeps the assignment, payment, and access-event records, and the person resumes pickup or rental later by presenting a credential. The kiosk never deletes a platform assignment at screen timeout.
5. The inactivity timer pauses while the device layer reports a locker door in the Open state from Section 5. The timer resumes when the door reaches the Locked state, and the privacy clear in Section 2.3 then runs.

### 2.3 Privacy clear and receiptless confirmation

1. The kiosk masks PIN entry digit by digit and clears each field as soon as the person leaves the step. The kiosk never speaks entered PIN digits, never prints a PIN, and never shows the previous session data at any step.
2. On completion, the kiosk shows a short confirmation with the locker number and the next action, holds the confirmation only long enough for the person at the bank to read it, and then clears every personal field and returns to the attract screen.
3. The kiosk offers a receiptless option on the confirmation screen. The person optionally enters an email address or mobile number, and the platform sends the confirmation to that destination. The receipt carries the locker reference, duration or hold status, and a platform reference number, and the receipt carries no PIN and no full QR credential.
4. A person who declines the receiptless option proceeds without printing. Designers print no paper receipt with credential material by default, and the confirmation screen tells the person how the mobile app or a later kiosk visit resumes the task.
5. For a courier deposit, the receiptless confirmation carries the deposit reference the courier needs for the delivery record. For a pickup, the confirmation carries no parcel content description beyond the platform pickup reference.

## 3. Flow designs

Designers reuse the M4 rental pattern, the M6 PIN pattern, the M7 QR and RFID pattern, and the M9 pickup pattern at kiosk geometry. Every interactive target measures at least 48 by 48dp under `02-design-systems.md` Section 7, and designers enlarge primary actions past that floor where space allows. Large type from the display and headline roles supports PIN entry, QR presentation, and RFID prompts at arm length, and no flow depends on hover.

### 3.1 Walk-up rental on the M4 pattern

Trace: FR-012 to FR-017 in `docs/05-projects/locksys/modules/assignment-engine.md`; FR-049 to FR-054 in `docs/05-projects/locksys/modules/rentals.md`; FR-008 in `../modules/facilities.md`; Journey A in `01-discovery-ba-domain.md` Section 5.1.

1. The customer selects a locker size need from large cards or chips. The kiosk shows size guidance in plain units the site configures and shows no locker the platform excludes.
2. The customer selects a duration from a segmented duration picker with one selected segment, a text label on every segment, and the size and price basis beside the control, following the component rule in `02-design-systems.md` Section 3.4.
3. The platform returns one assignment. The assignment logic in FR-012 to FR-017 selects a locker at or above the requested size, prefers the closest zone, excludes maintenance lockers under FR-013, and applies the day-use limit under FR-016. The kiosk displays the assigned locker number and the duration and claims no internal scoring detail.
4. The customer pays or binds the rental to an account under Journey A step 3 and the activation rule in FR-050. The Embedded/IoT Engineer confirms the payment device each kiosk unit equips before builders wire payment capture, and writers record the payment hardware per unit as a commissioning fact.
5. The kiosk offers three credential paths and lets the customer choose one: continue in the mobile customer app for QR or PIN delivery, receive the receiptless confirmation from Section 2.3, or present a credential at the same kiosk for first use. The platform delivers the credential under FR-018 and FR-019, and the mobile app completes account confirmation under Journey A step 4.
6. When no locker meets the request, the kiosk states the shortage in text, offers the next available size the platform returns, and offers attendant help. The kiosk assigns no maintenance locker and no locker below the requested size without the customer accepting the platform result on screen.

### 3.2 Credential presentation on the M6 PIN pattern and the M7 QR and RFID pattern

Trace: FR-018, FR-019, FR-020, FR-021, FR-022, FR-023, and FR-024 in `../modules/access-credentials.md`.

1. PIN path on M6: the customer enters a 6-digit PIN on the on-screen keypad or the tactile physical keypad from Section 4. The platform validates the PIN and returns within 200 ms (Proposed target), and the access module logs the access event, under FR-018. The kiosk shows a progress state during validation and shows the result only after the platform or the controller grants or denies access.
2. QR path on M7: the customer holds a QR code steady in the scanner frame. The platform validates the JWT and returns within 200 ms (Proposed target), and the access module logs the access event, under FR-019. The kiosk guides the customer with a frame graphic and text and accepts a phone screen or a printed code in the frame.
3. RFID path on M7: the customer taps an RFID credential on the marked tap zone. The platform validates the tag and returns within 200 ms (Proposed target), and the access module logs the access event, under FR-020. The tap zone graphic and the spoken prompt name the tap action for users who cannot see the zone marker.
4. Biometric path where the unit equips a reader: the customer presents a biometric credential at the reader, and the platform validates the presentation within the 500ms biometric budget and logs the access event under FR-021. Designers show the biometric option only on reader-equipped units, and the kiosk offers the PIN, QR, or RFID path after a biometric failure. Writers record template storage location as Unknown from the contradiction recorded in `../modules/access-credentials.md`, and the kiosk claims no template handling location.
5. Guest pass path on the M7 panel: a guest presents a temporary credential the host issued under FR-023. The platform limits the guest pass in time, scopes access to one locker, notifies the host, and logs access, following FR-023 and the domain rule in `01-discovery-ba-domain.md` Section 6.6. The kiosk accepts a guest pass and issues no guest pass, because the web office and the platform API issue guest passes in the credential lifecycle.
6. Failure path: the kiosk states the failure in text beside the entry control and keeps the session open for another presentation. FR-022 applies five failures for a 30-minute lockout, ten failures for permanent revocation, lockout alerts, and counter reset on success. The kiosk shows lockout and revocation states as text with an attendant help path and grants no access during lockout.
7. Revocation path: FR-024 invalidates a revoked credential instantly, terminates active sessions, and logs the revocation with no reactivation path. The kiosk denies a revoked credential at presentation and shows a contact-support message with no credential detail.
8. Grant path: the kiosk shows the locker number only after a grant. The device layer then moves the locker through the states in Section 5, and the kiosk confirms door opening from the door sensor before the kiosk tells the customer to take the contents.
9. IT asset checkout entry: the employee presents a badge and enters a PIN at the kiosk to start Journey E in `01-discovery-ba-domain.md` Section 5.5. The platform validates the presentation and the checkout authorization under FR-032 in `docs/05-projects/locksys/modules/it-assets.md` before the device layer assigns and opens a charging locker. Writers reuse the M6 PIN pattern for this step and land no new frame in this patch.

### 3.3 Courier deposit assist and parcel pickup on the M9 pattern

Trace: FR-025, FR-026, and FR-012 for deposit; FR-027, FR-028, and FR-029 in `docs/05-projects/locksys/modules/parcels.md` for pickup, overdue handling, and return; FR-008 for the bank record.

1. Deposit start: the courier selects Deposit a parcel, scans the assignment QR code or enters the assignment code, and the platform auto-assigns a locker under FR-026 and FR-012. The sender pre-registration under FR-025 supplies the assignment code before the courier reaches the bank.
2. Deposit execution: the device layer opens the assigned locker, the courier places the parcel, closes the door, and confirms the deposit on the kiosk. The platform notifies the recipient and starts the hold period under FR-026, and the kiosk shows the receiptless deposit confirmation from Section 2.3.
3. Pickup start on M9: the customer selects Pick up a parcel and presents a QR code or PIN through Section 3.2. The platform validates the credential under FR-027, FR-018, and FR-019, and the device layer opens the pickup locker.
4. Pickup execution: the customer removes the parcel, closes the door, and confirms removal on the kiosk. The kiosk completes the transaction only after the latch confirms the Locked state in Section 5, the platform triggers the survey under FR-027, and the kiosk offers the survey with a skip action that blocks no completion step.
5. Overdue banner on M9: when the platform reports an overdue state for the parcel, the kiosk shows the overdue state as a banner with status text beside the pickup action, following the M9 treatment in `02-design-systems.md` Section 6. Writers record the hold, reminder, grace, and auto-return timing conflict from `01-discovery-ba-domain.md` Section 6.3 as unresolved, and the kiosk displays the platform status text without calculating a hold expiry on the device.
6. Return branch: after the platform instructs a return under FR-028 and FR-029, the kiosk denies pickup presentation for the returned parcel, shows a return-in-progress message, and directs the customer to attendant help. Staff complete the return and the platform logs the audit event under FR-029.

## 4. Assistive operation

Writers apply the ADA locker rule from `01-discovery-ba-domain.md` Section 6.4: where lockers exist, at least 5 percent of lockers, and no fewer than one of each type, comply with ADA Standards section 811. The source cites U.S. Access Board ADA Standards section 225.2.1 Lockers at https://www.access-board.gov/ada/, retrieved 2026-12-15, and section 811 states the storage technical requirements. The platform tracks ADA compliance per facility under FR-011, and facility staff record compliant locker identities against the hierarchy under FR-008.

Writers retrieved three self-service kiosk accessibility results through Firecrawl search on 2026-12-15. The Access Board Self-Service Transaction Machines page at https://www.access-board.gov/sstm/ returned as the first result. The Vispero kiosk accessibility guide at https://vispero.com/resources/guide-to-kiosk-accessibility/ states in the retrieved snippet that kiosks support comfortable approach and operation regardless of mobility, reach, or assistive device use. The PMC paper at https://pmc.ncbi.nlm.nih.gov/articles/PMC8855367/ states in the retrieved snippet that kiosks serve the widest range of users, including people with various types and severities of disability. Writers cite only the retrieved snippets and claim no clause content from the search results.

Designers meet ADA section 811 through hardware placement and software operation together:

- Reach ranges: designers place every operable control, the credential readers, the PIN keypad, the audio jack, and the tap zone inside reach ranges a seated user reaches without leaning across the locker bank. The Embedded/IoT Engineer records reach height, operating force, and touchless parameters per zone under the FR-011 test hook in `../modules/facilities.md` and verifies each value against ADA 811 during commissioning.
- Lowered controls unit: each kiosk bank equips one lowered controls unit with a tilted screen, lowered PIN keypad, lowered readers, and the audio jack at seated reach height. Walk-up rental offers an Accessible locker choice, and the platform assignment returns a locker recorded against FR-011 parameters (per-unit commissioning values Unknown pending unit records) of the chosen type when the customer selects that choice, subject to availability. Writers mark the assignment preference a proposal under FR-011 and FR-012, because FR-012 states no accessibility preference.
- Tactile keypad: designers equip every PIN entry point with a physical keypad that carries tactile markers on the numeric keys and on the enter and clear keys. The physical keypad mirrors each on-screen action so a user enters a PIN by touch without looking at the screen.
- Audio jack with spoken prompts: designers equip the main unit and the lowered unit with a headphone jack and a tactile volume control. Spoken prompts mirror the screen text, start on jack insertion or accessibility activation, and stop at session end, at the privacy clear, and at jack removal. Spoken prompts never speak entered PIN digits or receiptless destinations.
- High-contrast mode toggle: designers place a high-contrast toggle on the attract screen and on every task screen header. The toggle switches the session to a high-contrast pairing of the Material Design 3 roles from `02-design-systems.md` Section 3, keeps every target at the 48dp floor, and resets to the standard theme at the privacy clear. Writers target WCAG 2.2 AA checks for the high-contrast pairing and claim no compliance result.
- Wheelchair knee space as a hardware requirement: the lowered controls unit provides clear knee space underneath the control surface, keeps the approach floor clear, and keeps every locker door swing out of the knee space during opening. The Embedded/IoT Engineer treats knee space, approach, and door swing clearance as commissioning requirements and records the verification result per unit against ADA 811 before site staff place the unit in service.

## 5. Device state machine

Writers model each locker door through five states. The kiosk, the platform API, and the locker controller share one state record per locker, and the controller reports door and latch sensor facts and telemetry under FR-010. The kiosk shows the user only the current locker prompt and never shows sensor internals.

| State | Entry fact | Kiosk display | Exit event |
|---|---|---|---|
| Locked | The latch engages and the door sensor reports closed. | Credential prompt for the next presentation. | A valid credential grant moves the locker to Unlocked-pending-open. |
| Unlocked-pending-open | The controller energizes the latch after a grant and awaits a door change. | Locker number and a pull-open prompt, spoken when audio prompts run. | A door-open sensor report moves the locker to Open. A pending timeout with the door still closed relocks the locker to Locked. |
| Open | The door sensor reports open. | Deposit or removal guidance and a close-and-confirm prompt. | A door-closed report with the latch confirmed moves the locker to Locked. A door-closed report without latch confirmation moves the locker to Closed-unlatched. |
| Closed-unlatched | The door sensor reports closed and the latch sensor reports unlatched. | A push-door-closed prompt with text and spoken prompt. | A confirmed latch moves the locker to Locked. A prompt timeout moves the locker to Fault and alerts the platform. |
| Fault | Sensors conflict, the door jams, the latch fails, or a timeout expires in Closed-unlatched. | Locker number, a staff-help-requested message, and no personal data. | An attendant or technician clears the fault, telemetry reports normal sensors, and the locker returns to Locked under Section 6. |

Timeout relock rules, stated as proposals for controller firmware confirmation:

1. **Proposal:** the controller holds the Unlocked-pending-open state for 30 seconds. At expiry with the door still closed, the controller relocks the door, logs the relock event, and returns the kiosk to the credential prompt. The customer presents a credential again for a new attempt. Writers state no PIN consumption rule, because `../modules/access-credentials.md` records PIN reuse as an open question, and the platform rule decides credential reuse after a relock.
2. The controller relocks a locker only when the door sensor confirms the closed position. The controller never relocks an open door on a timer.
3. The Open state carries no automatic relock timer. The kiosk keeps deposit or removal guidance on screen, telemetry under FR-010 reports open duration, and an attendant handles an abandoned open door under Section 6.
4. **Proposal:** the controller holds the Closed-unlatched prompt for 30 seconds while the kiosk prompts the customer to push the door fully closed. At expiry without latch confirmation, the locker enters Fault, the platform raises an alert, and the attendant path in Section 6 takes ownership. The kiosk marks no deposit, removal, rental, or pickup complete until the controller reports the Locked state.

### 5.1 Offline posture: discovery Unknown turned into a design proposal

`01-discovery-ba-domain.md` Section 3 records the kiosk offline posture as Unknown, and Section 8 question 1 assigns the offline credential decision to the Security Engineer with the System Architect. Writers turn that Unknown into the following proposal and mark the proposal Proposed until the Security Engineer and the System Architect approve it.

1. Offline display: on connection loss, the kiosk shows an offline state in text, stops new rentals and new payments, and stops new courier deposits. The kiosk keeps pickup presentation available only inside the cached credential window in rule 2.
2. Safety rule: the kiosk and the controller accept no offline PIN presentation beyond the cached credential window. The platform pushes a locker-scoped, time-bounded credential allowance to the kiosk or controller during the last successful connection, with an expiry timestamp the controller enforces on its secure clock. Inside the window, the controller validates the PIN locally, opens only the assigned locker, and queues the access event for upload. Past the window expiry, the controller denies the PIN, queues the denial event, and shows an attendant-help message. Designers apply the same window discipline to cached QR and RFID allowances, and the Embedded/IoT Engineer confirms the secure storage each controller equips before builders cache verifier material.
3. Fail-closed classes: the kiosk builds no offline allowance for evidence lockers. The kiosk denies access to an evidence locker while offline and shows attendant help, so custody checks under FR-038 and FR-039 in `01-discovery-ba-domain.md` Section 6.2 govern every evidence access online. Writers mark the evidence exclusion a proposal inside the wider offline proposal.
4. Queued door commands: the kiosk queues an unlock request only as a pending intent with an idempotency reference, a timestamp, a locker identity, and a credential event reference. The controller executes no queued intent on reconnect when the intent timestamp exceeds a short freshness window (value UNKNOWN pending the SEC-009 ruling; 2 minutes in the kiosk design source carries no governing value) or when the locker state or assignment changes in the platform record. On reconnect, the platform revalidates the assignment and the credential status, including revocation under FR-024, and issues a fresh door command for a still-valid intent. The controller discards stale intents, logs each discard, and uploads queued access and telemetry events in order under FR-010.
5. Revocation lag: FR-024 revocation reaches a connected kiosk instantly. An offline kiosk enforces revocation at the next connection or at cached window expiry, whichever arrives first, and the proposal bounds the lag through the window expiry in rule 2. Writers record the bounded lag as the accepted residual risk of the proposal for Security approval.

## 6. Attendant and recovery modes

### 6.1 Staff override with a staff credential

1. An attendant starts attendant mode from the help action on the attract screen or a task screen. The attendant enters a personal PIN on the M6 pad, and the platform validates the PIN under the FR-018 path and checks the attendant role before the kiosk opens the attendant panel. FR-022 lockout applies to the staff credential at the same thresholds as every other credential.
2. The attendant panel shows the locker identity, the current door state from Section 5, the open transaction type, and the fault code text the platform returns. The panel shows no customer PIN, no receiptless destination, and no parcel content description.
3. The attendant performs an override only after the role check passes. Override actions cover opening a locker after a verified customer presentation, pushing a session to the privacy clear, marking a locker unavailable, and requesting a work order. The attendant enters a reason for every override, and the platform logs the actor, the reason, the locker, and the door state before and after the action. A manual assignment change follows FR-017: the platform releases the original assignment, creates the new assignment with the reason, logs both assignments, and notifies affected users.
4. The attendant uses a personal credential for every override and enters no customer PIN on behalf of the customer. The customer presents a personal credential for pickup, deposit confirmation, and rental first use.
5. The attendant session runs the Section 2 inactivity countdown and the privacy clear. At timeout, the kiosk wipes the attendant panel and returns to the attract screen, and the attendant re-enters a personal PIN for a new attendant session.

### 6.2 Jammed door and fault recovery

1. On entry to the Fault state, the kiosk shows the locker number and a staff-help-requested message, suppresses personal data, and ends the customer session through the privacy clear. The kiosk confirms no transaction complete for a faulted locker.
2. The attendant follows the device offline and telemetry gap procedure in Section 3 of the runbook at [../08-operations/runbook.md](../08-operations/runbook.md). The attendant identifies the device and site from the alert, filters health by site, zone, bank, and status, checks whether the whole bank stays silent, and records last-seen time, battery state, and error counts on the incident record.
3. The attendant marks the affected locker unavailable so the assignment logic excludes the locker under FR-013, and creates a maintenance work order under FR-061 with the device reference. The Site Manager assigns a technician under FR-062, and the technician completes the physical repair at the bank.
4. Writers record jam-specific physical intervention steps as Unknown in the runbook sources. The runbook owns those steps, and the runbook status stays Draft and Not exercised until an owner exercises a jam procedure in the field and records the result.
5. Recovery closes only through evidence: fresh telemetry reports normal door and latch sensors, one test credential acceptance passes at the repaired locker, and the platform records the alert and the resolution in the audit record, following the verification line in runbook Section 3. The controller returns the repaired locker to the Locked state only after those checks pass.

### 6.3 Remote screen-share support

Support status: Unknown. No source authorizes a remote operator to view or control the kiosk screen, and no source states consent, masking, or audit rules for remote viewing. Designers build no remote screen-share or remote control capability into the kiosk in this design, and an attendant assists the person on site. Writers assign the decision to the Security Engineer with the System Architect, and any future proposal must state consent prompts, PIN and receiptless field masking, session recording rules, and audit events before builders add the capability.

## 7. Mockup frame plan

Decision: designers need no new K1 frame. The M-series suffices for every core kiosk flow, and designers draw session, accessibility, offline, and fault states as annotated variants on the M4 and M6 frames.

| Frame | Kiosk reuse | Variant states designers annotate on the frame |
|---|---|---|
| M4 rental flow (kiosk) | Base geometry for walk-up rental steps, size and duration selection, and the attract and language entry points that start a session. | Attract screen, language select, inactivity countdown, privacy clear confirmation, offline banner, and accessible locker choice. |
| M6 credential entry with PIN | Base geometry for the PIN pad for customer, courier, guest, and attendant entry. | Lockout message, revocation denial, high-contrast pad, tactile keypad callout, and attendant panel entry. |
| M7 credential methods | QR scanner frame, RFID tap zone, and guest grant panel for presentation flows. | Scanner failure prompt, tap zone prompt, and cached-window offline denial text. |
| M9 parcel pickup with overdue banner | Pickup steps and the overdue banner with status text. | Fault message with staff-help request and return-in-progress denial after FR-029. |
| M8 parcel courier deposit pattern | Deposit step sequence for assignment code entry, door opening, placement, and confirmation, redrawn at M4 and M6 kiosk geometry. | Offline deposit denial and receiptless deposit confirmation. |

Rationale:

1. `design/docs/screen-inventory.md (repository-root path)` freezes frame IDs M1 to M12 and directs the mockup task to keep every frame ID unchanged. A new K1 frame duplicates the M4 rental geometry and the M6 PIN geometry with no new task.
2. `02-design-systems.md` Section 6 already assigns the Material Design 3 large-screen reskin to M4, M6, M7, and M9 without changing frame purpose or requirement citations, and OD-11 in that document assigns breakpoint confirmation to the surface phase. Variants on the frozen frames carry the new states into the existing review path.
3. Hardware placement evidence belongs in commissioning records, not in a screen frame. Engineers record reach, knee space, and door swing verification per unit under Section 4, and the lowered controls unit appears as a hardware callout on M4 and M6 variants.
4. Designers revisit a K1 decision only after usability evaluation under ISO 9241-210 shows that M4 and M6 variants confuse users or that the attendant panel needs a standalone task frame. The Kiosk UX Designer with the UI Designer owns that revisit decision.

## Traceability and status note

Writers trace walk-up actors, the kiosk surface row, Journeys A and B, the ADA locker rule, and the offline Unknown to `01-discovery-ba-domain.md` Sections 3, 5, 6.4, and 8. Writers trace Material Design 3 large-screen adaptation, the 48dp target floor, and the M4, M6, M7, and M9 reskin rules to `02-design-systems.md` Sections 5, 6, and 7 and `design/docs/m3/kiosk.md`. Writers trace frame definitions to `design/docs/screen-inventory.md (repository-root path)` rows M4, M6, M7, and M9.

- Facility traces: FR-008 hierarchy binds the kiosk to one LockerBank; FR-010 telemetry carries door, latch, fault, and offline events; FR-011 tracks ADA compliance per facility. Source: `../modules/facilities.md`.
- Assignment and rental traces: FR-012 to FR-017 govern assignment, maintenance exclusion, day-use expiry, and manual override; FR-049 to FR-054 govern activation, usage, and subscription-backed rental steps on the M4 pattern. Sources: `docs/05-projects/locksys/modules/assignment-engine.md` and `docs/05-projects/locksys/modules/rentals.md`.
- Credential traces: FR-018 PIN validation within 200ms with access logging; FR-019 QR JWT validation within 200ms with logging; FR-020 RFID validation within 200ms with logging; FR-021 biometric validation within 500ms with logging; FR-022 lockout at five failures for 30 minutes and revocation at ten failures; FR-023 time-limited guest access scoped to one locker with host notification; FR-024 instant revocation with no reactivation. Source: `../modules/access-credentials.md`.
- Parcel traces: FR-025 pre-registration, FR-026 deposit with auto-assignment and recipient notification, FR-027 pickup with QR or PIN and survey trigger, FR-028 overdue notifications, escalation, and auto-return, FR-029 staff return with courier notification and audit log. Source: `docs/05-projects/locksys/modules/parcels.md`.
- Recovery traces: FR-061 work order creation and FR-062 technician assignment govern fault recovery, and runbook Section 3 in `../08-operations/runbook.md` governs device identification, locker unavailability, and recovery verification.
- ADA trace: at least 5 percent of lockers, and no fewer than one of each type, comply with ADA Standards section 811 where lockers exist. Writers retrieved the U.S. Access Board ADA Standards section 225.2.1 text at https://www.access-board.gov/ada/ on 2026-12-15 and verified the text in `01-discovery-ba-domain.md` Section 6.4.
- Search traces: writers retrieved the Access Board Self-Service Transaction Machines page at https://www.access-board.gov/sstm/, the Vispero kiosk accessibility guide at https://vispero.com/resources/guide-to-kiosk-accessibility/, and the PMC kiosk guidelines paper at https://pmc.ncbi.nlm.nih.gov/articles/PMC8855367/ through Firecrawl search on 2026-12-15 with the limit of three results. Writers cite retrieved snippet content only.

Writers mark every flow, timeout value, assignment preference, and offline rule in this document Proposed. Writers mark remote screen-share support Unknown and jam-specific physical intervention steps Unknown in the runbook sources. Writers mark exact ADA numeric measurements Unknown until the Embedded/IoT Engineer records commissioning verification against ADA 811 per unit. Writers mark the runbook procedures Draft and Not exercised until an owner exercises a procedure in the field. Approval record: none. Approver: Unknown. Date: 2026-12-15.
