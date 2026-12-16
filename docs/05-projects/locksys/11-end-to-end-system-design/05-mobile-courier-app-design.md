# Mobile Courier App Design

Governing standards: ISO 9241-210 governs the human-centred design process for this document. WCAG 2.2 governs accessibility checks for every screen in this document. Writers target WCAG 2.2 AA checks and claim no compliance from this document. Writers cite both standards from the standards register summary in Section 5 of `02-design-systems.md` in this folder.

Owner roles: Mobile Architect (staff line of business) owns the app structure, the deposit flow, the offline proposal in Section 4, and the shift and device rules in Section 5. Material Design 3 UX Consultant owns the Material Design 3 component, token, and field usability rules in Sections 2, 3, 6, and 7. Domain Expert (parcels) owns the parcel rule traces to FR-025 to FR-030 in `docs/05-projects/locksys/modules/parcels.md`.

Status: Proposed. Writers mark the offline queue in Section 4 a Proposal. Writers mark mobile generated colour values Assumptions until a theme file states the values.

Writers ground the actor rows and the parcel journey in `01-discovery-ba-domain.md` Sections 2, 3, and 5.2 in this folder. Writers ground the Material Design 3 rules in `02-design-systems.md` Sections 2 to 7 in this folder. Screen-by-screen Material 3 rules for this surface live in [design/docs/m3/operator.md](../../../../design/docs/m3/operator.md). Writers trace frame A4 to row M8 in `design/docs/screen-inventory.md`. Writers verified external scan and offline facts through a Firecrawl search on 2026-12-15 and cite the thin retrieved evidence in Section 4.

## 1. Purpose and scope

Writers build this app for ACT-05 Courier as the primary actor. Section 2 of `01-discovery-ba-domain.md` assigns ACT-05 courier deposit, assignment code scanning, and deposit and return confirmation on this surface. Section 3 of the same document assigns ACT-05 the assignment code scan, the deposit confirmation, the return confirmation, and delivery notifications.

Writers grant ACT-08 Maintenance Technician access only for return and collection tasks. Section 3 of `01-discovery-ba-domain.md` assigns ACT-08 return and collection tasks on this surface for the tasks a surface design confirms. Writers keep maintenance diagnoses and work orders on the web office. Journey C in Section 5.3 of `01-discovery-ba-domain.md` completes maintenance work on the web office, and writers change no part of that completion path here.

Writers scope the parcel lifecycle from Journey B in Section 5.2 of `01-discovery-ba-domain.md`. A sender pre-registers a parcel and the platform generates an assignment code. The courier scans the code, the platform auto-assigns a locker, the door opens, the courier confirms the deposit, the platform notifies the recipient, and the platform starts the hold period. A customer completes pickup at the kiosk. The courier app shows pickup status and the courier completes only the return branch.

Writers adopt a shared staff device posture. The organization issues one phone to a pool of couriers. A courier signs in at shift start and hands the device to the next courier at shift end. Writers assume no personal account, no personal credential store, and no courier owned device history on the phone. Section 5 states the sign-in and wipe rules.

Writers include four capabilities in this surface:

- Deposit execution under FR-026 for ACT-05, from scan through recipient notification and hold start.
- Pre-registration checking under FR-025 before the app requests a locker.
- Return collection and return-to-sender execution under FR-029 for ACT-05 and, for confirmed return tasks, ACT-08.
- Deposit history, sync state, and status visibility for FR-027 pickup outcomes, FR-028 overdue states, and FR-030 damage claim states. The customer app and the kiosk own FR-027 credential validation and FR-030 claim submission. Writers define only the courier status view and the deposit condition flag here.

Writers exclude locker assignment logic, door actuation, recipient notification delivery, and damage investigation from this surface. The platform API owns assignment under FR-012. The device layer owns door actuation. The notifications service owns recipient notification under FR-026 and FR-028. The parcels module owns the FR-030 investigation workflow after intake.

## 2. Information architecture

Writers build three bottom tabs and one pre-tab shift sign-in flow. Writers fill the navigation bar with a surface container role and mark the selected destination with an icon and a text label, following the navigation bar rule in Section 3.4 of `02-design-systems.md`. Writers keep a text label on every tab and never encode the selected tab with colour alone.

| Tab | Primary actor | Contents | Trace |
|---|---|---|---|
| Deposit | ACT-05 | Scan action, manual code entry, pre-registration result, locker assignment card, door state, deposit confirmation | FR-025 check, FR-026 deposit, FR-012 API assignment |
| Pickups/Returns | ACT-05, ACT-08 for confirmed return tasks | Return collection tasks the API assigns, overdue return tasks, scanned locker confirmation, returned parcel confirmation | FR-028 overdue state, FR-029 return workflow |
| History | ACT-05, ACT-08 for confirmed return tasks | Completed deposits and returns, locker identity, timestamps, API sync state, pending queue entries | FR-026 confirmation record, FR-029 audit event, Section 4 proposal |

Writers use the Pickups/Returns label for courier collection work only. A customer completes pickup at the kiosk under FR-027 and Journey B step 4 in Section 5.2 of `01-discovery-ba-domain.md`. The courier collects an overdue parcel from a locker under the return branch in Journey B steps 6 and 7 and under FR-029. Writers name the tab for the courier task, and writers show the customer pickup outcome only as a status line in History.

### Barcode scan entry and the FR-025 check

Writers place the Scan action as a large FAB on the Deposit tab. Section 3.4 of `02-design-systems.md` reserves the FAB for the single primary creation action on a screen and names starting a deposit as the example. Writers fill the FAB with the primary container role pair. Writers size the FAB and every other touch target at a minimum of 48 by 48dp, following Section 5.3 of `02-design-systems.md`.

The courier scans a QR code or a barcode, or the courier types the assignment code manually. FR-026 step 1 in `docs/05-projects/locksys/modules/parcels.md` requires the courier to scan a QR code or enter a code. Writers provide manual entry for damaged labels and for bright outdoor conditions that defeat the camera.

The app sends the scanned or typed code to the platform API. The API checks the code against a pre-registered parcel under FR-025. FR-025 in `docs/05-projects/locksys/modules/parcels.md` requires sender pre-registration, recipient notification at that stage, and assignment code generation. The app starts a deposit only after the API returns a valid pre-registered parcel record. The app blocks the deposit flow on an unknown code and shows the recovery actions in Section 3. Test hook TH-FR-026 in `docs/05-projects/locksys/modules/parcels.md` rejects an invalid assignment code, and writers preserve that rejection in the app state.

Writers show the signed-in courier identity, the current site, and the connectivity state in the top app bar. Writers keep the three tabs reachable at every step after sign-in and writers keep the Deposit tab as the default landing tab after shift sign-in.

## 3. Screen design: A4 deposit flow

Writers assign frame A4 to the courier deposit flow. Row M8 in `design/docs/screen-inventory.md` assigns the parcel courier deposit staff app pattern to ACT-05 Courier and Staff Operator and cites FR-025, FR-026, and FR-012. Section 6 of `02-design-systems.md` restyles M8 with Material Design 3 cards, chips, and a FAB for the primary deposit action, and writers carry that restyle into A4.

### Deposit happy path

1. The courier opens the Deposit tab and taps Scan.
2. The courier scans the assignment code or types the code, and the app checks the code with the API under the FR-025 rule in Section 2.
3. The API auto-assigns a locker. The app shows a short progress state during the API call. Writers state the 500 ms bound as API behaviour under FR-012, not as app behaviour. Section 6.1 of `01-discovery-ba-domain.md` states the FR-012 rule: the system auto-assigns a locker with size at or above parcel size, prioritises the closest zone, returns the assignment within 500 ms, and records an audit event. Section 3 of `02-design-systems.md` assigns generated Material Design 3 colour values as Assumptions, and writers claim no measured assignment time from the app.
4. The app shows the assigned locker on a card. Writers use locker L-08 as the worked example from the M8 pattern. The card shows the locker identity as headline text, the locker bank and zone as body text, and a size matched chip with a text label. Writers never encode the assignment result with colour alone.
5. The API commands the device layer to open the assigned locker door. The app shows a door-open countdown component and the locker identity together. The API supplies the countdown window value. Writers record the countdown duration as Unknown in the FR set and writers hard-code no duration in the app.
6. The courier places the parcel in locker L-08 and closes the door.
7. The courier taps Confirm deposit. Writers size the confirm button at a minimum height of 48dp and writers place the button in the lower thumb zone. The app sends the confirmation to the API with the assignment code and the locker identity.
8. The API records the deposit, notifies the recipient, and starts the hold period under FR-026 steps 4 and 5 in `docs/05-projects/locksys/modules/parcels.md`. The app shows a success card with the locker identity, the confirmation timestamp, and a recipient notified text status. Writers pair the success text with a status icon and writers assign no success colour role, because Section 4 of `02-design-systems.md` records no success role in the retrieved Material Design 3 role groups and carries the mapping as an open decision.

### Return-to-sender flow

Writers trace the return-to-sender flow to FR-029 in `docs/05-projects/locksys/modules/parcels.md`. FR-029 requires staff initiation, courier notification, courier return of the parcel, and audit logging. FR-030 covers damage claims in the same module, and writers trace FR-030 separately in the traceability note.

1. Staff initiate the return to sender on the office surface under FR-029 step 1.
2. The system notifies the courier under FR-029 step 2. The app lists the task in the Pickups/Returns tab with the locker identity, the parcel code reference, and the API supplied return state.
3. The courier scans the parcel code and the locker label. The app checks both identities against the task record before the courier opens the locker.
4. The courier removes the parcel, closes the door, and taps Confirm return. The API records the return and logs the audit event under FR-029 step 4.
5. The app moves the completed task to History with the locker identity and the confirmation timestamp.

Writers handle the overdue trigger through FR-028. FR-028 in `docs/05-projects/locksys/modules/parcels.md` requires notifications at configured thresholds, escalation levels, and auto-return after 7 days. Section 6.3 of `01-discovery-ba-domain.md` records a timing conflict between the module PRD 72 hour hold and the FR-028 auto-return after 7 days, carried as C-58. Writers display only API supplied overdue and return states in the app and writers hard-code neither timing set.

### Failed-deposit recovery

| Failure | App state and recovery action | Owner of the fix |
|---|---|---|
| Invalid or unregistered code | The app stops the flow before any locker request. The app shows an error card with the rejection text beside the scan action and offers Rescan and Enter code manually. Test hook TH-FR-026 requires rejection of an invalid assignment code. | API validates under FR-025 and FR-026. Courier rescans or types the code. |
| Locker mismatch | The courier scans the physical locker label. The app compares the scanned identity with the assigned identity, for example scanned L-09 against assigned L-08. The app blocks the door-open request on a mismatch and shows both identities as text. Writers route reassignment through the API and site operations. Writers allow no courier picked locker in the app. | API owns reassignment. Operations own any manual override under FR-017. |
| Door not closed | The app keeps the deposit in an incomplete state. The app shows a Close the door instruction, repeats the locker identity, and keeps Confirm deposit disabled until the API reports a closed door. Writers mark the disabled confirm rule a Proposal, because the FR set states no door-closed precondition for the courier confirmation step. | Device layer reports door state. Courier closes the door. |
| No suitable locker | The API returns no assignment. The app shows a text state that names the parcel code and directs the courier to site operations, and the app creates no local assignment. | API applies FR-012 size and zone rules. Operations resolve the exception. |

## 4. Offline design decision

Writers state the baseline first. Section 3 of `01-discovery-ba-domain.md` states the courier app posture as online for assignment and deposit confirmation, with offline deposit behaviour Unknown. Writers change no baseline requirement in this section. Writers label the queue design in this section a Proposal for owner decision.

Writers ran the Firecrawl search `courier delivery app barcode scan UX offline-first` with a limit of 4 on 2026-12-15. The search returned thin evidence for this design. Writers cite only the retrieved snippet fact from the search result: the LinkedIn article at https://www.linkedin.com/pulse/why-offline-first-mobile-app-development-matters-field-operations-4tpfc states that an offline-first application allows selected information and workflows to remain available locally on the device (https://www.linkedin.com/pulse/why-offline-first-mobile-app-development-matters-field-operations-4tpfc, retrieved 2026-12-15). The retrieved snippets state no barcode scan interaction rule that writers can cite. Writers design Sections 2, 3, 5, and 6 from the Material Design 3 baseline in Sections 3 to 5 of `02-design-systems.md` and from the parcel rules in `docs/05-projects/locksys/modules/parcels.md`.

### Proposal: store-and-forward queue

- The app stores an offline deposit intent only after the courier scans a code and the app displays the intent preview. The intent records the parcel code reference, the courier shift identity, the device identity, a client timestamp, and the requested locker where the API supplied one before the connection dropped.
- The app signs each intent with a device-held signing key and attaches a unique idempotency key to each intent. The next courier cannot view or edit a sealed intent from the prior shift.
- The app queues intents locally and shows a pending count and a per-entry sync state in History. The app retries on reconnect in intent order and preserves order in the queue display.
- The API deduplicates retried intents by idempotency key and verifies the device signature before the API accepts an intent.
- Conflict rule: the API processes the intent and finds the original locker already holding another parcel or carrying a withdrawn state. The API assigns the next suitable locker under the FR-012 size and closest zone rules, returns the reassignment, and puts the task into a courier alert state. The app shows a Locker changed alert with both locker identities as text in the Pickups/Returns flow and in History. The courier scans the new locker label before the API opens the new locker. The app never opens the original locker on a stale assignment.

Writers state the risk plainly. A courier physically deposits a parcel before the server records the deposit in a full offline case. The design then risks a duplicate deposit on retry, a wrong locker deposit, a pickup that precedes the sync record, and a disputed client timestamp. Writers require the API idempotency check, the signed intent, and the locker label scan as minimum controls, and writers require a named owner decision on queue retention limits, clock skew handling, and signature key rotation before builders implement the queue. Writers record signature verification, key storage, and queue retention values as Unknown until the API and security owners state them.

## 5. Shift and device security

Writers require shift sign-in before the app shows any tab. The courier enters a staff identity and a PIN at shift start. Writers require PIN re-authentication at every shift start and writers reuse no prior courier session across a handover. Writers record the PIN length, the retry limit, and the lockout rule for courier sign-in as Unknown, because no source in the reading set states a courier sign-in PIN rule. Writers apply the FR-022 locker PIN lockout rule only to locker credentials, and writers claim no courier sign-in rule from FR-022.

Writers run a handover sequence at shift end:

1. The outgoing courier taps End shift.
2. The app attempts to sync the sealed queue where connectivity allows.
3. The app wipes the session token, the signed-in courier display data, cached parcel lists, and the local History view for the outgoing courier.
4. The app retains only sealed, signed queue entries until the API acknowledges each entry. The next courier sees a pending sync count and cannot open the sealed entries.
5. The incoming courier completes PIN sign-in and the app opens the Deposit tab for the new shift identity.

Writers require the organization to revoke the session of a lost device through the platform identity service. Writers record the revocation mechanism, the remote wipe path, and the device enrollment rule as Unknown for courier phones. Section 2 of `01-discovery-ba-domain.md` assigns ACT-06 IT Admin device checkout, check-in, and MDM exchange work, and FR-036 in the same register row names MDM and CMDB sync for IT assets. Writers claim no MDM enrollment, no MDM wipe, and no operating system update rule for courier phones from those rows. Writers mark MDM support for this app Unknown pending an owner decision.

## 6. Accessibility and field usability

Writers target WCAG 2.2 AA checks on every screen and claim no compliance. Writers pair Material Design 3 colour roles exactly as Section 5.3 of `02-design-systems.md` directs: primary with on-primary, primary-container with on-primary-container, error with on-error and on-error-container, and surface roles with on-surface or on-surface-variant. Writers retest every pair after a dynamic colour change. Section 3.5 of `02-design-systems.md` records the seed-generated scheme decision and the static error role rule, and writers carry the seed-only versus device dynamic colour choice as open decision OD-10 in `02-design-systems.md`.

Writers design for outdoor glare with three rules. Writers use high tonal separation between cards and background with the surface container levels from Section 3.2 of `02-design-systems.md`. Writers show the locker identity, the countdown, and the confirm action in headline and title roles, and writers read every size and weight value from the generated `md.sys.typescale` tokens per Section 3.3 of `02-design-systems.md`. Writers avoid `outline-variant` as a target boundary, following the warning in Section 3.2 of `02-design-systems.md`, and writers use the `outline` role only for important boundaries such as the manual code field. Writers pair every status colour with text and an icon. Writers claim no measured outdoor contrast result from this document and writers require a field usability test under ISO 9241-210 before release.

Writers place the primary actions in the one-hand reach zone. Writers place the Scan FAB and the Confirm deposit button above the navigation bar in the lower half of the screen. Writers keep the locker identity and the error text in the middle zone so the courier thumb never covers the locker identity during confirmation. Writers size every touch target at a minimum of 48 by 48dp. Section 5.3 of `02-design-systems.md` cites Material Design guidance retrieved on 2026-12-15 (https://m3.material.io/foundations/designing/structure) for targets of at least 48 by 48dp. Writers test every flow with large text settings and honour the reduced-motion rule from Section 5.3 of `02-design-systems.md`.

Writers add haptic confirmation only after the API reports a closed door and a recorded deposit. The app plays one short haptic pulse on the door-closed event and one short haptic pulse on the recorded confirmation. Writers pair every haptic pulse with visible success text and writers encode no success state in haptics alone. Writers record haptic pattern values as a Proposal, because no source in the reading set states a haptic rule for this app.

## 7. Mockup frame plan

Writers render frame A4 on a 430 x 900 phone canvas. Writers keep the M8 content trace and writers apply the Material Design 3 component set from Section 3.4 of `02-design-systems.md`. Writers name each component in the frame plan and writers mark generated colour values as Assumptions per generated theme.

| Frame state | Components | Content rule |
|---|---|---|
| A4-1 Scan | Top app bar, locker scan card, FAB, navigation bar | Top app bar shows courier identity, site, and connectivity text. The card shows the scan instruction and the Enter code manually text button. The FAB shows the Scan label with an icon and fills with the primary container role pair. |
| A4-2 Assignment | Top app bar, assignment card, chip, navigation bar | The card shows locker L-08 in headline text, bank and zone in body text, and a Size matched chip (secondary container pair) with a text label. A progress indicator covers the card during the API assignment call. |
| A4-3 Door open | Top app bar, countdown card, chip, navigation bar | The countdown card shows the locker identity and the API supplied timer value as large title text. Writers draw no duration value as a requirement in the mockup and writers label the timer field API timer value in the frame annotation. |
| A4-4 Confirm deposit | Top app bar, assignment card, filled confirm button, navigation bar | The filled button shows Confirm deposit on the primary and on-primary pair at a minimum 48dp height. Writers place the button in the lower thumb zone above the navigation bar. |
| A4-5 Success and errors | Top app bar, status banner card, navigation bar | The success state shows locker identity and timestamp text with a status icon. Error variants reuse the same card slot with the error and on-error-container pair and show both identities as text for a locker mismatch. An offline pending variant shows the queue count text from the Section 4 proposal. |

Writers draw the navigation bar with three destinations: Deposit, Pickups/Returns, and History. Writers mark the Deposit destination with an icon and a label in A4 states 1 to 5. Writers keep every text label at body or label role size from the generated theme and writers keep Caption text only where a current frame already uses that size, following the token delta rule in Section 6 of `02-design-systems.md`.

## Traceability and status note

Writers trace ACT-05 and the ACT-08 return task scope to Section 2 and the mobile courier app row in Section 3 of `01-discovery-ba-domain.md`. Writers trace the deposit sequence to Journey B in Section 5.2 of `01-discovery-ba-domain.md` and to FR-025 and FR-026 acceptance steps in `docs/05-projects/locksys/modules/parcels.md`. Writers trace the 500 ms assignment bound to FR-012 in Section 6.1 of `01-discovery-ba-domain.md` and state the bound as API behaviour. Writers trace frame A4 to row M8 in `design/docs/screen-inventory.md` and to the Material Design 3 restyle rule for M8 in Section 6 of `02-design-systems.md`. Writers trace the component, token, target, and contrast rules to Sections 3 to 5 of `02-design-systems.md`.

| Requirement | App treatment in this document | Status |
|---|---|---|
| FR-025 pre-registration | The app checks the scanned or typed code against a pre-registered parcel before any locker request (Sections 2 and 3). | Proposed |
| FR-026 courier deposit | The courier scans or enters a code, the API auto-assigns a locker, the courier confirms the deposit, the API notifies the recipient, and the hold period starts (Section 3). | Proposed |
| FR-027 customer pickup | The kiosk completes credential validation and pickup. The courier app shows pickup outcome status only (Sections 1, 2, and 3). | Proposed, customer surface owns completion |
| FR-028 overdue management | The API sends threshold notifications and escalation. The app shows API supplied overdue and return states and hard-codes no hold timing (Sections 1 and 3). | Proposed. C-58 timing conflict stays open. |
| FR-029 return to sender | Staff initiate the return, the system notifies the courier, the courier returns the parcel, and the system logs the audit event (Section 3). | Proposed |
| FR-030 damage claims | The customer submits a claim and attaches evidence. The system runs the investigation and tracks resolution outside this app. Writers limit this app to a deposit condition flag and a status view as a Proposal (Section 1). | Proposed, intake and investigation sit outside the courier app |
| FR-012 auto-assignment | The API assigns a locker at or above parcel size, prioritises the closest zone, returns the assignment within 500 ms, and records an audit event (Section 3). | Proposed, API behaviour |

Writers cite the retrieved offline snippet fact at https://www.linkedin.com/pulse/why-offline-first-mobile-app-development-matters-field-operations-4tpfc, retrieved 2026-12-15, in Section 4. Writers state the thin search result plainly in Section 4 and writers ground the remaining rules in `02-design-systems.md` Sections 3 to 5 and in `docs/05-projects/locksys/modules/parcels.md`.

Writers map no legacy code controller behaviour to this design. Contradiction C-09 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md` carries status Unknown, and Section 7 of `01-discovery-ba-domain.md` states that no source declares supersession between the duplicate trees. `docs/05-projects/locksys/modules/parcels.md` records FR-026 status Implemented (2025-06-15) from the freeze manifest. Writers keep this document Proposed and writers claim no verified behaviour from a legacy code tree.

Writers mark the Section 4 queue a Proposal with the stated risk. Writers mark MDM support Unknown, the door-open countdown duration Unknown, courier sign-in PIN rules Unknown, and haptic pattern values a Proposal. Writers mark every generated Material Design 3 colour value an Assumption per generated theme. Approval record: none. Approver: Unknown. Date: 2026-12-15.
