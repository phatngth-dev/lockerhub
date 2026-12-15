# LockSys Verification Design: Per-Surface Test Architecture

Governing: ISO/IEC/IEEE 29119 series for test documentation, WCAG 2.2 for accessibility checks.
Owner: QA Consultant (test architect).

Writers govern this document under the ISO/IEC/IEEE 29119 series row in `docs/00-framework/standards-register.md`. The register lists the publisher page https://www.iso.org/standard/81291.html, retrieved 2026-12-15, and states that the project draws test documentation scope covering the test plan and test strategy templates for the series. Writers record no clause content from memory for the series.

Writers govern accessibility checks under WCAG 2.2. The register lists https://www.w3.org/TR/WCAG22/, retrieved 2026-12-15, and states that the project draws web accessibility scope covering accessibility requirements and checks for every user interface. Writers target WCAG 2.2 AA checks and claim no compliance from this document.

Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.
Overall status: Proposed. Sponsor approval date: Unknown. Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 1. Purpose and scope

Writers design per-surface verification over the platform test strategy in [../06-verification/test-strategy.md](../06-verification/test-strategy.md). Writers apply the level strategy in Section 2 of the strategy, the five-part result rule in Section 3, the environment assumptions in Section 4, and the entry, exit, and suspension rules in Section 6. Writers extend the module hook plan in [../06-verification/test-plans.md](../06-verification/test-plans.md) with surface-level design. Writers renumber no hook. Writers keep every TH-FR identifier and every NFR identifier exactly as [test-plans.md](../06-verification/test-plans.md) copies them from the module files.

Writers mark every hook and every NFR row Not run. No source records an execution. Writers count a result only with command, environment, outcome, date, and artifact path. Writers use the four result statuses from the strategy: Not run, Passed or Failed, Blocked with a cause, and Waived with a recorded owner decision. Writers never present a source target as a measured result. NFR-028 states a target of more than 80 percent unit test coverage. Writers treat that figure as a target, never as a result.

Writers assign one verification section to each design surface:

| Section in this document | Surface | Governing design |
|---|---|---|
| 2 | Web office, frames W1 and W2 and facets from M1, M2, M10, M11, and M12 content | [03-web-office-design.md](03-web-office-design.md) |
| 3 | Mobile customer app, frames A1, A2, and A3 | [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) |
| 4 | Mobile courier app, frame A4 | [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) |
| 5 | Kiosk at the locker bank | [06-kiosk-design.md](06-kiosk-design.md) |
| 6 | CLI, frames and commands for `lockerhub` | [07-cli-design.md](07-cli-design.md) Section 10 |
| 7 | Platform API and device layer | [08-api-device-design.md](08-api-device-design.md) Section 9 |

Writers trace every surface test to one or more TH-FR hooks in [test-plans.md](../06-verification/test-plans.md) Sections 3.1 to 3.15 and to one or more NFR rows in Section 4 of the same plan. Writers trace journey tests in Section 8 of this document to the journeys in Section 5 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md). Writers keep hardware-in-loop locker behaviour, load and soak volumes beyond the stated NFR thresholds, and compliance certification audits outside automated scope, following the exclusions in Section 8 of [test-plans.md](../06-verification/test-plans.md).

Writers carry the environment posture from Section 4 of the test strategy without inventing addresses or products. Writers assume a local developer environment for unit work. Writers assume an integration environment with PostgreSQL, Redis, RabbitMQ, and TimescaleDB test instances or containers where a hook needs them. Writers record the hardware test environment as Unknown. No source defines a rig, firmware versions, or a device inventory. Writers record the performance tool choice as Unknown. Writers record tool versions as Unknown where no source pins a version.

## 2. Web office verification

Writers verify the web office from [03-web-office-design.md](03-web-office-design.md) at component, unit, integration, API, end-to-end, security, and accessibility levels. Writers test every hook the office touches and writers add no new TH-FR identifier.

### 2.1 Component and unit tests

Writers run component and unit tests for validators, handlers, DataGrid rendering, Dialog focus behaviour, filter Inputs, and MessageBar presentation in isolation. Writers derive a test from one requirement acceptance criterion and writers name the traced TH-FR hook in the test record.

| Office area | Test design | TH-FR and FR trace |
|---|---|---|
| Dashboard W1 Cards and zone DataGrid | Writers feed fixed zone, locker count, occupied count, health text, and alert count values and writers assert the rendered text, the text summary for each chart Card, and the table view values stay identical. | TH-FR-008, TH-FR-009; FR-008, FR-009 |
| Locker map W2, detail Card, and locker DataGrid | Writers render one out-of-service locker and writers assert the out-of-service text label appears in the map, the detail Card, and the grid row. Writers assert no state uses colour alone. | TH-FR-008, TH-FR-010, TH-FR-011; FR-008, FR-010, FR-011 |
| Manual override Dialog | Writers submit an override with a reason, with no reason, and with a reason that names the original and new assignments. Writers assert the platform flow releases the original assignment, creates the new assignment, logs both assignments, and notifies affected users. The office client only presents the Dialog and the reason Input. | TH-FR-017; FR-017 |
| Billing facet from M10 | Writers render plan and invoice DataGrids, usage and revenue Cards, the payment-failure MessageBar, and the plan-change confirmation Dialog. Writers keep invoice number, tax figures, total, and payment status readable in the failure state and the print view. | TH-FR-055 to TH-FR-060, TH-FR-085 to TH-FR-090; FR-055 to FR-060, FR-085 to FR-090 |
| Maintenance facet from M11 | Writers render the work order DataGrid, assignment Dialog, priority and photo Inputs, the scheduling-conflict MessageBar, and parts and history Cards. | TH-FR-061 to TH-FR-066; TH-FR-064 carries the recorded partial gap for parts inventory |
| Evidence facet from M12 | Writers render the custody timeline DataGrid and the audit DataGrid with no edit or delete Button. Writers submit an export through the confirmation Dialog and writers assert the Dialog text states that the export enters the audit trail. | TH-FR-037 to TH-FR-042; FR-037 to FR-042 |

Writers assert tenant isolation at component level only as scoping of displayed records. Writers prove row-level security and cross-tenant denial at integration level, because a component test cannot prove the database rule.

### 2.2 DataGrid keyboard accessibility tests

Writers test DataGrid keyboard operation as a release gate for every grid screen: W1 zone grid, W2 locker grid, billing grids, maintenance grids, and evidence audit grids.

Writers drive the following keyboard paths from Section 6 of [03-web-office-design.md](03-web-office-design.md) and writers record each path against NFR-027, keyboard navigation for all interactive elements:

1. Writers move between cells with arrow keys and writers assert the focused cell, the visible focus indicator, and the cell text stay correct.
2. Writers activate a focused row action with Enter and writers assert the action names its target record in its visible text label.
3. Writers open a row menu and writers close the menu with Escape. Writers assert focus returns to the row that held focus.
4. Writers operate each sort control as a Button inside a header cell and writers assert a text name states the active sort for a screen reader user.
5. Writers tab through the Navigation rail, filter Inputs, map alternative grid, and row actions in document order and writers assert the operator reaches every interactive element.

Writers test Dialogs in the same suite. Writers assert focus traps inside an open Dialog, Escape closes the Dialog, and focus returns to the trigger Button. Writers assert field error text sits beside the affected Input and links to the Input label.

### 2.3 Automated accessibility scans per screen

Writers propose Playwright with axe scans for W1, W2, and every facet screen derived from M1, M2, M10, M11, and M12. Writers mark the tool selection Proposed. The test strategy records the accessibility checker tool choice as Unknown, so writers confirm the stack, the version, and the target browsers with the Frontend Engineer before the first recorded run.

Writers base only the following tool statements on the retrieved evidence. Firecrawl search on 2026-12-15 retrieved the Playwright accessibility testing page at https://playwright.dev/docs/accessibility-testing. The retrieved page states that its examples rely on the `@axe-core/playwright` package, which adds support for running the axe accessibility testing engine as part of Playwright tests. The retrieved page shows an example that scans an entire page with `AxeBuilder` and asserts that the violations list equals an empty list. The retrieved page also states that `AxeBuilder.include()` constrains a scan to one specific part of a page. Date: 2026-12-15.

Writers design the scan gate from those retrieved statements and from no other tool claim:

| Screen | Scan design | Pass condition writers propose |
|---|---|---|
| W1 Dashboard | Writers scan the whole page, then run a scoped scan over the summary Card row and the alert MessageBar region with `include()`. | The recorded run shows zero violations for the scanned region, or writers record each violation as a defect. |
| W2 Locker map and rental operations | Writers scan the whole page, then run a scoped scan over the locker DataGrid and the override Dialog. | The recorded run shows zero violations for the scanned region, or writers record each violation as a defect. |
| Billing, maintenance, evidence, identity, and settings facets | Writers scan each rendered facet screen and each Dialog state the facet opens. | The recorded run shows zero violations, or writers record each violation as a defect. |

Writers state the limit of automated scanning plainly. A scan result proves only the scanned region in the scanned state. Writers still run the manual keyboard tests in Section 2.2, the chart text summary checks, the polite live region check in Section 2.4, and the colour pair checks from Section 6 of [03-web-office-design.md](03-web-office-design.md). Writers carry the Input border contrast failure forward as OD-07 from [02-design-systems.md](02-design-systems.md) Section 7. The source table states a 1.5 to 1 ratio against a requirement of at least 3 to 1 for UI components. Writers record OD-07 as a known open item until an owner resolves the token value. Writers claim no WCAG 2.2 compliance from a scan result.

Writers record one trace tension for the QA Engineer to resolve before the first run. NFR-024 in [test-plans.md](../06-verification/test-plans.md) Section 4 still states WCAG 2.1 AA. This document and the office design target WCAG 2.2 AA checks. Writers test to the WCAG 2.2 target in the governing header and writers flag the NFR-024 row for owner correction. Writers change no NFR text in this document.

**WCAG reconciliation (AG-08).** Writers record the reconciliation in this section and preserve both positions in C-71 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. WCAG 2.2 AA governs new frame checks in this document and in documents 02 to 06 in this folder. Writers carry the DESIGN.md Section 3 contrast ratios as provenance only and claim no measured result from the source ratios. The input border defect at 1.5:1 stays open against the stated at least 3:1 requirement until an owner lands a token patch, and writers carry the defect forward as OD-07. Writers keep every DESIGN.md Section 3 keyboard, touch target, and screen reader checklist item Not run until a test record exists. Writers close C-71 only on a Sponsor/QA decision record that names the governing WCAG version for new frame checks and for the NFR-024 correction.

### 2.4 SignalR realtime update tests for FR-009

Writers test the SignalR push pattern from Section 3.4 of [03-web-office-design.md](03-web-office-design.md) against TH-FR-009 and FR-009.

Writers open one authenticated session in the integration environment, connect the dashboard client, and publish occupancy, device health, and alert changes for the resolved tenant. Writers assert the following behaviours in order:

1. Writers assert the affected Card values and DataGrid rows patch in place.
2. Writers set keyboard focus on a DataGrid row, set an active sort, set filter Input values, and open a Dialog. Writers publish an update and writers assert focus, sort, filter values, and the open Dialog stay unchanged.
3. Writers publish an alert change and writers assert a polite live region announces the change and focus never moves to the alert.
4. Writers assert the office reconciles pushed values on the 30-second refresh cycle stated in the FR-009 acceptance criteria. Writers mark the combined push and refresh mechanism Proposed, because the FR set states both WebSocket updates and the 30-second refresh without stating the combined mechanism.
5. Writers drop the SignalR connection and writers assert the stale-data MessageBar names the disconnect time, states that values no longer update, offers a Reconnect Button, and stops patching until reconnection succeeds.
6. Writers reconnect and writers assert every visible value refreshes.

Writers measure the FR-009 loading target separately under NFR-001. Writers load 1,000 lockers and writers record dashboard load time against the target of less than 2 seconds at p95. Writers measure simultaneous WebSocket users under NFR-007 against the target of 500 or more per tenant. Writers mark both rows Not run until a measured run record exists with a defined performance environment and tool.

### 2.5 Role-view authorization matrix tests

Writers test the actor matrix in Section 4 of [03-web-office-design.md](03-web-office-design.md) as a two-sided gate. Writers assert the office hides facets and actions the signed-in actor lacks. Writers assert the platform API enforces the same permission and returns HTTP 403 on a clearance failure. Writers treat hiding as presentation only and writers never pass a test on hiding alone.

| Actor | Facets writers assert visible | Denials writers assert at UI and API |
|---|---|---|
| ACT-01 Platform Admin | Dashboard, Facilities and lockers, Billing and plans read, Maintenance cross-tenant, Identity and access for provisioning, Settings | No access inside a tenant without a selected tenant context; no bypass of tenant isolation |
| ACT-02 Tenant Admin | Dashboard, Facilities and lockers, Rentals and assignments, Parcels oversight read, Billing and plans, Maintenance, Identity and access, Settings for own tenant | No other tenant data; no Evidence custody detail without an evidence grant |
| ACT-03 Site Manager | Dashboard, Facilities and lockers, Rentals and assignments, Parcels oversight, Maintenance | No custody record edit; no evidence export |
| ACT-06 IT Admin | Dashboard device health, Facilities and lockers charging state, Maintenance scheduling | No tenant billing management; no user role management |
| ACT-07 Law Enforcement Officer | Dashboard evidence lockers, Facilities and lockers evidence read, Evidence | No logged custody event modification; no billing or identity administration |
| ACT-08 Maintenance Technician | Dashboard alerts, Facilities and lockers read state, Maintenance | No assignment of another technician work order without a Site Manager grant; no evidence or billing facet |
| ACT-09 Finance Manager | Dashboard revenue summary, Rentals and assignments subscription read, Billing and plans | No locker assignment change; no user role change |
| ACT-11 Security Auditor | Dashboard alerts read, Evidence audit read, Identity and access audit read | No audit record modification; no custody record modification |
| ACT-12 Support Agent | Dashboard read, Rentals and assignments lookup, Parcels oversight | No refund or billing change approval; no evidence custody detail |

Writers test the Evidence clearance gate as the highest risk row. Writers sign in as ACT-07, ACT-11, and a cleared ACT-01 or ACT-02 administrator and writers assert the Evidence facet and the M12 derived screens render with the words Admin only. Writers sign in as every other actor and writers assert the facet stays hidden, the API returns HTTP 403, the platform sends the security alert required by FR-039, and the denial MessageBar names the denial without naming custody content. Writers trace the matrix to FR-073 to FR-078 for identity, FR-076 for role and permission management, and FR-039 and FR-042 for evidence clearance and immutability. Writers trace hook coverage to TH-FR-073 to TH-FR-078, TH-FR-039, TH-FR-040, and TH-FR-042.

Writers add negative cases for every mutating action in the matrix. Writers call each denied endpoint directly and writers assert HTTP 403, no protected content in the response, and an audit record for the denial where FR-042 or NFR-013 applies. Writers test the session expiry re-authentication pattern from Section 7 of [03-web-office-design.md](03-web-office-design.md). Writers assert the office stops SignalR patching, opens the re-authentication Dialog, submits no mutating action automatically, returns focus to the prior control, and requires an explicit submit after sign-in. Writers record the session duration as Unknown, because no source states a value.

## 3. Mobile customer app verification

Writers verify frames A1, A2, and A3 from [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) with widget tests, golden screenshot tests, platform integration tests with stubs, and manual accessibility review. Writers record the mobile test framework choice as Unknown. No source in the reading set names a framework, a device farm, or a screenshot tool version. Writers propose golden capture as a design method and writers confirm the tool with the Mobile Architect before the first recorded run.

### 3.1 Widget and golden screenshot tests for A1 to A3

Writers render A1 Home, A2 Rental flow, and A3 Credential wallet at the 390 by 844 frame size from Section 8 of [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md). Writers capture the default content state, the warning state, the 200 percent font scaling state, and a label review state for each frame.

| Frame | Golden states writers capture | Assertions beyond the image |
|---|---|---|
| A1 Home | Active rental card, parcel ready card, overdue banner variant, empty state with no rental and no parcel | Writers assert locker identity, site and zone labels, expiry, and remaining time come from the platform record. Writers assert the overdue banner carries text and never uses colour alone. |
| A2 Rental flow | Size chips step, duration segmented buttons step, review and payment step, confirmation card with Wallet action | Writers assert one segmented option stays selected, price and expiry consequence text sits beside the control, and the assigned locker identity stays read-only. |
| A3 Credential wallet | Biometric gate locked state, QR card, masked PIN card, RFID note card, guest pass card, revoked or expired state | Writers assert no credential value renders before the unlock gate passes. Writers assert the QR card shows locker identity and expiry and keeps the PIN text alternative visible. |

Writers treat a golden image change as a review signal, not as an automatic pass. A reviewer approves every golden update with a trace note that names the FR or design section that changed. Writers run semantics and label assertions separately from image capture, because a screenshot cannot prove a screen reader label. Writers assert the QR image label states purpose, locker identity, expiry, and the PIN alternative. Writers assert the PIN reveal button label states its current reveal or hide state.

### 3.2 Offline QR proposal tests and the revocation lag scenario

Writers test the offline proposal in Section 4 of [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) as a Proposed design, pending Security Engineer and System Architect approval. Writers trace the same lag risk to the kiosk offline proposal in Section 5.1 of [06-kiosk-design.md](06-kiosk-design.md) and to the joint assessment in Section 4 of [10-security-design.md](10-security-design.md). Section 4 of the security design states the residual risk plainly, requires Sponsor and Product Owner acceptance of the bounded revocation lag in writing with the Security Engineer recording the acceptance, and blocks go-live for offline pickup until that acceptance record exists. Writers assert the acceptance record as an entry gate for the offline scenarios in this section. Writers flag the scope conflict the security design records: the customer app proposal limits offline verification to signed QR, and the kiosk proposal extends the cached window to PIN, QR, and RFID allowances. Writers require one reconciled scope before builders implement either contract, and writers test PIN and RFID offline allowances only after that decision. Writers set no expiry value and no refresh interval in this document, because no source FR states those values and the security design records each value as Unknown.

Writers design the following scenarios against FR-019 and FR-024:

1. Writers issue a signed QR JWT for one locker and one expiry window, cache the credential in the wallet, and cache tenant public keys and a short revocation denylist on the receiving device during a normal online sync.
2. Writers disconnect the receiving device. Writers present the unexpired QR credential and writers assert the device verifies signature and expiry locally, queues the access event, and opens only the assigned locker path the platform contract allows.
3. Writers reconnect the device and writers assert the queued access event uploads and reconciles into the access log under FR-019.
4. Writers advance past JWT expiry and past the maximum offline window the Security Engineer sets. Writers assert the device fails closed and queues the denial event.
5. Writers revoke the credential at the platform while the device stays offline. Writers present the revoked credential before the next denylist refresh. Writers assert the known lag outcome from Section 4 of [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md): the credential may pass signature and expiry checks until denylist refresh or JWT expiry. Writers record this scenario as a bounded risk test. Writers never assert instant revocation on an offline device, because FR-024 instant revocation and the offline proposal conflict by design and the proposal bounds the lag with short expiry, frequent denylist refresh during online sync, and fail-closed expiry behaviour.

Writers limit the offline scenarios to signed QR presentation. Writers assert PIN, RFID, and biometric locker validation stay on the online validation path until an owner records a separate offline rule for each method. Writers trace hook coverage to TH-FR-019 for QR validation and logging, TH-FR-024 for revocation, TH-FR-018 for PIN, TH-FR-020 for RFID, and TH-FR-021 for biometric validation at the locker surface.

### 3.3 Push deep-link tests

Writers test every push signal and landing route from Sections 2 and 5 of [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md). Writers deliver stub push payloads through FCM and APNs test harnesses the Mobile Architect confirms, and writers assert identical payload identifiers and landing routes on both transports. Writers record the harness choice as Unknown until the owner states it.

| Push signal | Route writers assert | Negative cases writers assert |
|---|---|---|
| Parcel ready | Parcels destination, parcel detail, pickup credential action highlighted, locker identity from the platform record | No PIN, QR payload, or guest-pass secret appears in the push payload or the deep link path |
| Parcel overdue warning | Parcels destination, parcel detail, M9 overdue banner with platform threshold text | The app hard-codes no 72-hour hold value and no 7-day auto-return value |
| Rental expiry warning | Rentals destination, rental detail, expiry time, remaining period, platform renewal action | A signed-out or wrong-tenant session lands on sign-in, never on the record |
| Guest pass created or used | Wallet destination, guest pass card, host notification state, pass expiry | No new credential value appears in push text |
| Credential revoked or locked | Wallet destination, credential detail, revoked or locked text, presentable credential removed from display | The wallet shows no presentable value after the platform returns the state |

Writers test rental resume through Android App Links and iOS universal links from Section 7 of [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md). Writers assert the app confirms a signed customer session and a platform-returned rental for that customer under the active tenant context before the app opens Rentals detail or an A2 step. Writers assert an expired or completed rental shows the expired-link state. Writers assert the app checks the minimum supported API version at sign-in and on foreground return and shows the blocking upgrade screen outside the supported range. Writers never assert a silent credential downgrade to an older schema.

### 3.4 Font-scale and touch-target tests

Writers set system font scaling to 200 percent on A1, A2, and A3 and writers capture the golden state from Section 3.1. Writers assert cards grow vertically, chip and segmented-button labels wrap, card actions stack, and price, locker identity, and expiry stay visible without truncation. Writers assert every interactive target stays at least 48 by 48dp, including chips, segmented buttons, card actions, NavigationBar destinations, and the PIN reveal button. Writers assert content scrolls inside the 390 by 844 frame rather than shrinking targets below the floor.

Writers run the same frames under the LockSys seed scheme and under device dynamic colour where the platform offers it, following Section 6 of [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md). Writers retest every colour pair after any dynamic colour change and writers pair every status colour with text. Writers honour reduced motion and writers assert nonessential card transition motion stops when the platform setting turns on.

## 4. Courier app verification

Writers verify frame A4 and the three-tab structure from [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) with device tests on representative phones, API stub tests, and manual field usability review. Writers record the device inventory, the test device farm, and the camera test rig as Unknown. Writers require a named device set before writers record any scan result as Passed.

### 4.1 Scan flow device tests

Writers test the Deposit tab happy path from Section 3 of [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) step by step:

1. Writers scan a valid assignment QR code and writers assert the app checks the code against a pre-registered parcel under FR-025 before the app requests a locker.
2. Writers type the same code through manual entry and writers assert the identical check and assignment card path.
3. Writers present an unknown or invalid code and writers assert the app stops before any locker request, shows the rejection text beside the scan action, and offers Rescan and Enter code manually. Writers trace the rejection to TH-FR-026.
4. Writers receive an assignment for locker L-08 and writers assert the card shows locker identity, bank and zone text, and a size matched chip with a text label. Writers assert the app shows the API supplied door-open countdown value and hard-codes no duration. Writers record the countdown duration as Unknown in the FR set.
5. Writers scan a physical locker label that reads L-09 against an assignment for L-08. Writers assert the app blocks the door-open request, shows both identities as text, and creates no courier-picked locker. Writers route reassignment through the API under FR-012 and FR-017.
6. Writers simulate a door that stays open and writers assert Confirm deposit stays disabled until the API reports a closed door. Writers mark the disabled-confirm rule a Proposal from [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md), because the FR set states no door-closed precondition for the courier confirmation step.
7. Writers request an assignment with no suitable locker and writers assert a text state that names the parcel code, directs the courier to site operations, and creates no local assignment.

Writers test the return flow in the same device suite. Writers list a return task in Pickups/Returns, scan the parcel code and the locker label, and writers assert the app checks both identities against the task record before the courier opens the locker. Writers confirm removal, door closure, and Confirm return, and writers assert the completed task moves to History with locker identity and timestamp under FR-029. Writers assert the app displays only API supplied overdue and return states and hard-codes neither timing set from the C-58 conflict.

Writers run camera scan tests in bright outdoor conditions, at glare angles, and with damaged labels that force manual entry. Writers record those runs as manual exploratory results with device, lighting, and outcome in the run record, following the strategy rule that keeps hardware behaviour exploratory until an owner defines a rig.

### 4.2 Offline queue conflict scenarios

Writers test the store-and-forward queue in Section 4 of [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) as a Proposal. Writers state the baseline plainly in every test record: the courier app runs online for assignment and deposit confirmation, and offline deposit behaviour stays Unknown until an owner approves the proposal.

Writers design the conflict scenarios against a stub API that implements the proposal contract:

1. Writers scan a code offline after the app displays an intent preview. Writers assert the app seals the intent with the parcel code reference, shift identity, device identity, client timestamp, and any API supplied locker, signs the intent, and attaches one idempotency key.
2. Writers queue a second intent and writers reconnect. Writers assert the app retries in intent order, shows a pending count and per-entry sync state in History, and the API deduplicates by idempotency key after signature verification.
3. Writers fill the original locker with another parcel before sync. Writers assert the API assigns the next suitable locker under the FR-012 size and closest-zone rules, returns the reassignment, and the app shows a Locker changed alert with both locker identities as text. Writers assert the courier scans the new locker label before the API opens the new locker and the app never opens the original locker on a stale assignment.
4. Writers replay one intent twice with the same idempotency key. Writers assert one accepted deposit record and no duplicate deposit.

Writers record the stated risks as test outcomes to watch, not as defects to hide: a physical deposit before the server records the deposit, a pickup that precedes the sync record, and a disputed client timestamp. Writers block implementation tests for queue retention limits, clock skew handling, and signature key rotation until the API and security owners state values. Writers record signature verification, key storage, and retention values as Unknown.

### 4.3 Shared-device logout wipe checks

Writers test the shift and handover sequence from Section 5 of [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) on a shared pool device.

Writers sign in courier one at shift start and writers assert no tab renders before sign-in. Writers record the courier sign-in PIN length, retry limit, and lockout rule as Unknown, because no source states a courier sign-in PIN rule. Writers apply the FR-022 locker PIN lockout only to locker credentials.

Writers tap End shift for courier one and writers assert the following wipe outcomes:

1. The app attempts to sync the sealed queue where connectivity allows.
2. The app wipes the session token, the signed-in courier display data, cached parcel lists, and the local History view for courier one.
3. The app retains only sealed, signed queue entries until the API acknowledges each entry. Courier two sees a pending sync count after sign-in and cannot open sealed entries from the prior shift.
4. Courier two completes sign-in and the app opens the Deposit tab for the new shift identity with no courier one parcel data in cache, History, or display state.

Writers assert the organization revocation path for a lost device only as an owner decision. Writers record the revocation mechanism, remote wipe path, device enrollment rule, and MDM support for courier phones as Unknown. Writers claim no MDM enrollment or wipe from FR-036.

Writers add field checks for the 48dp touch floor, one-hand reach for the Scan FAB and Confirm deposit button, high tonal separation under glare, and haptic pulses paired with visible success text. Writers mark haptic pattern values a Proposal and writers require a field usability test under ISO 9241-210 before release, following Section 6 of [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md).

## 5. Kiosk verification

Writers verify the kiosk from [06-kiosk-design.md](06-kiosk-design.md) in an attended device lab. Writers run software suites against stubs and the in-process broker from Section 7, and writers run door, reader, keypad, audio, reach, and fault behaviour as attended manual tests against physical units. Writers record the hardware lab inventory, firmware versions, and unit list as Unknown until the Embedded and IoT Engineer defines the rig. Writers never record a stub result as a physical door result.

### 5.1 Attended device lab method

Writers commission each lab unit with a site, zone, and LockerBank binding under FR-008, a controller identity, reader inventory, payment device inventory where the unit equips one, and known-good credential sets for PIN, QR, RFID, and guest pass presentation. Writers record reach, force, knee space, and door swing facts per unit at commissioning under Section 5.3. Writers photograph or record each commissioning check in the unit record.

Writers run every flow with an attendant present for door actuation, jam recovery, and attendant override. Writers keep the customer credential in the customer hands during attended runs. Writers assert the attendant enters a personal PIN for every override and never enters a customer PIN on behalf of a customer, following Section 6.1 of [06-kiosk-design.md](06-kiosk-design.md).

### 5.2 Door state machine tests

Writers test the five door states from Section 5 of [06-kiosk-design.md](06-kiosk-design.md) against controller sensor facts and kiosk display text:

| State transition | Attended test | Expected outcome |
|---|---|---|
| Locked to Unlocked-pending-open | Writers present a valid credential at a locked locker and writers grant access through the FR-018, FR-019, or FR-020 path for the equipped reader. | The kiosk shows the locker number and pull-open prompt only after grant. The controller energizes the latch and awaits a door change. |
| Unlocked-pending-open to Open | Writers pull the door open inside the pending window. | The kiosk shows deposit or removal guidance and a close-and-confirm prompt. |
| Unlocked-pending-open timeout to Locked | Writers leave the door closed past the Proposed 30-second pending window. | The controller relocks only because the door sensor confirms the closed position, logs the relock event, and returns the kiosk to the credential prompt. Writers state no PIN consumption rule. |
| Open to Locked | Writers close the door and the latch confirms engagement. | The kiosk marks the transaction complete only after the Locked report. |
| Open to Closed-unlatched | Writers close the door with the latch unconfirmed. | The kiosk prompts push-door-closed in text and spoken prompt where audio runs. |
| Closed-unlatched to Locked | Writers push the door fully closed and the latch confirms. | The locker reaches Locked and the transaction completes. |
| Closed-unlatched timeout to Fault | Writers leave the latch unconfirmed past the Proposed 30-second prompt window. | The locker enters Fault, the platform alerts, personal data clears, and no transaction completes. |
| Fault to Locked | Writers clear the fault through the attendant path, fresh telemetry reports normal sensors, and one test credential acceptance passes at the repaired locker. | The controller returns the locker to Locked only after those checks pass, following Section 6.2 of [06-kiosk-design.md](06-kiosk-design.md). |

Writers assert the Open state carries no automatic relock timer and telemetry under FR-010 reports open duration. Writers assert the controller never relocks an open door on a timer. Writers test the offline branch from Section 5.1 of [06-kiosk-design.md](06-kiosk-design.md) as a Proposal: offline stops new rentals, new payments, and new courier deposits; cached credential windows fail closed at expiry; evidence lockers receive no offline allowance; queued unlock intents older than the Proposed 2-minute freshness window discard on reconnect with a logged discard. Writers carry the offline scope conflict from Section 4 of [10-security-design.md](10-security-design.md) forward and writers test PIN, QR, and RFID cached allowances only after owners reconcile the QR-only customer proposal with the wider kiosk cached window.

### 5.3 Timeout wipe tests

Writers test the session rules from Section 2 of [06-kiosk-design.md](06-kiosk-design.md). Writers mark the 90-second idle start and the 15-second warning countdown as Proposals from that section.

Writers start a rental, a pickup, and an attendant session. Writers assert the following outcomes for each session type:

1. Any touch, keypad press, card tap, or scan resets the idle timer.
2. The kiosk shows the warning countdown after the idle period, speaks remaining time when audio prompts run, and offers a large More time action with the same path for audio and high-contrast users.
3. More time restarts the idle period once per warning and the warning repeats after the restarted period.
4. At countdown expiry the kiosk wipes PIN digits, email or SMS destination, rental summary, credential presentation state, and the spoken-prompt queue from screen and local session storage, then returns to the attract screen.
5. The platform keeps assignment, payment, and access-event records after the screen wipe. Writers assert the kiosk deletes no platform assignment at screen timeout.
6. The timer pauses while the device layer reports a locker door in the Open state and resumes when the door reaches Locked, and the privacy clear then runs.
7. The attendant session wipes the attendant panel at timeout and requires a fresh personal PIN for a new attendant session.

Writers assert the attract screen shows no personal data, no locker contents, and no unconfirmed prices at every return. Writers assert the receiptless confirmation carries no PIN and no full QR credential, and writers assert a declined receipt proceeds with no printed credential material.

### 5.4 ADA reach verification method

Writers verify ADA locker provision and reach through hardware commissioning records, per unit, before site staff place a unit in service. Writers trace the count rule to Section 6.4 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md): where lockers exist, at least 5 percent of lockers, and no fewer than one of each type, comply with ADA Standards section 811. Writers trace facility tracking to FR-011 and hook TH-FR-011.

Writers record exact ADA numeric measurements as Unknown until the Embedded and IoT Engineer records commissioning verification against ADA 811 per unit. Writers invent no reach height, force, or clearance number in this document. Writers apply the following method to every commissioned unit:

1. Writers record the locker count by type for the facility and writers identify the compliant locker identities against FR-008 and FR-011. Writers assert the count meets at least 5 percent and at least one of each type, subject to the compliance owner confirmation of facility classes carried as an open question in discovery.
2. Writers measure and record reach height, operating force, and touchless parameters per zone for every operable control, credential reader, PIN keypad, audio jack, and tap zone on the main unit and the lowered controls unit.
3. Writers verify the lowered controls unit keeps clear knee space underneath the control surface, keeps the approach floor clear, and keeps every locker door swing out of the knee space during opening.
4. Writers operate every control from a seated approach in the attended lab and writers record pass or fail per control with the measured values in the unit record.
5. Writers record the tactile keypad, audio jack, volume control, tap zone marker, and high-contrast toggle placement per unit as commissioning facts.

Writers mark the Accessible locker assignment preference a Proposal under FR-011 and FR-012, because FR-012 states no accessibility preference. Writers test the preference only after an owner approves the proposal.

### 5.5 Audio prompt and assistive operation checks

Writers test audio prompts with headphones connected and removed, with the accessibility entry activated before a task, and with audio inactive. Writers assert spoken prompts start on jack insertion or accessibility activation, mirror the screen text for deposit, pickup, PIN entry, tap zone, and door guidance steps, and stop at session end, at the privacy clear, and at jack removal.

Writers assert spoken prompts never speak entered PIN digits and never speak receiptless email or SMS destinations. Writers assert the high-contrast toggle sits on the attract screen and every task screen header, switches the session pairing, keeps every target at least 44 by 44px, and resets to the standard theme at the privacy clear. Writers assert the tactile keypad mirrors every on-screen PIN action through numeric keys and enter and clear keys with tactile markers. Writers target WCAG 2.2 AA checks for the kiosk interface and claim no compliance result from an attended run alone.

## 6. CLI verification

Writers verify the CLI from Section 10 of [07-cli-design.md](07-cli-design.md). Writers run snapshot, contract, safety, idempotency, authentication, completion, and exit-code suites in the pipeline the DevOps and SRE role owns. Writers mark every hook Proposed until a test run records a result. Writers claim no Implemented or Tested status from the design.

### 6.1 Snapshot tests for help and output

Writers capture a golden `--help` snapshot for every leaf in the command tree in Section 2.1 of [07-cli-design.md](07-cli-design.md). Writers fail a snapshot on any argument, option, or global option change until the CLI Designer updates the golden file with a traceability note and the Backend Engineer confirms the contract in [08-api-device-design.md](08-api-device-design.md) still holds.

Writers capture output snapshots for every leaf in table, JSON, and YAML modes with a fixed terminal width, colour disabled, a fixed profile, and scrubbed IDs and timestamps. Writers assert stdout matches the golden payload and writers assert the JSON and YAML key sets match exactly, key for key. Writers assert progress, prompts, counts, and errors stay off stdout and writers assert error objects stay on stderr. Writers assert `--quiet` suppresses progress and still emits the full stdout payload, and writers assert `--quiet` never suppresses error output. Writers assert the frame C1 shapes from Section 9 of [07-cli-design.md](07-cli-design.md) by reviewer check: the 1200 by 760 canvas, the multi-row table, the single-record diagnostics field block, text status cues with no colour dependence, and annotations C1-A to C1-D. Writers mark C1 colour values and sample data Assumptions from the source design.

### 6.2 Exit-code contract tests

Writers run one scripted invocation per row of the exit-code tables in Section 7 of [07-cli-design.md](07-cli-design.md). Writers assert the process exit code equals the documented code for success, usage error, authentication or authorization failure, API validation failure, network or transient failure, and conflict or idempotency replay. Writers reserve exit 1 for an unhandled internal CLI fault and writers route every classified outcome through codes 0, 2, 3, 4, 5, and 6.

Writers feed recorded RFC 9457 problem responses through a stub API and writers assert the CLI maps each problem through the stable `type` suffix, never through `detail` text. Writers assert `tenant sla check` without `--strict` exits 0 on a completed read with drift reported in the payload, and writers assert `tenant sla check --strict` exits 6 on drift. Writers assert a page-size value above the documented cap exits 2 before any API call, a tenant mismatch between flag and token claim exits 2 and prints both values on stderr, and a destructive leaf without `--yes` in a non-interactive shell exits 2 with zero mutating requests sent.

### 6.3 Completion script generation checks

Writers run `lockerhub completion <shell>` for bash, zsh, and pwsh. Writers assert each generated script contains every group and leaf name from the command tree and every declared option, including global options. Writers extend the same generation check to fish and nushell where the shipped build offers those shells, because Section 8 of [07-cli-design.md](07-cli-design.md) names all five shells.

Writers test the hidden `__complete` callback against a stub API. Writers assert static candidates complete command names, leaf verbs, and options with no network path. Writers assert dynamic candidates return tenant-scoped IDs from cache for the tenant argument, the `--tenant` option, and locker, facility, device, invoice, parcel, rental, and audit event arguments. Writers assert a completion failure returns static candidates only and exits 0 in every case. Writers assert the cache holds identifiers and display names only, holds no token and no customer, parcel recipient, or evidence metadata, and never mixes locker IDs across tenants. Writers mark the Proposed five-minute cache lifetime and the Proposed page-size cap of 500 as owner decisions from the CLI design.

### 6.4 Keychain storage checks

Writers test token storage against the operating system store interface with the store mocked in the automated suite, following the authentication test row in Section 10 of [07-cli-design.md](07-cli-design.md). Writers assert the CLI stores tokens only through that interface, refreshes silently on expiry, exits 3 on refresh failure, and writes no token to the config file, an argument, stdout, stderr, or a log line. Writers assert `auth logout` revokes at the server where reachable, deletes the local entry even on revocation failure, and exits with the documented code. Writers assert service account tokens stay in memory for the process lifetime and vanish at process exit.

Writers run platform-specific manual checks on each operating system the CLI ships for: macOS Keychain, Windows Credential Manager, and the Linux Secret Service through libsecret, because Section 4 of [07-cli-design.md](07-cli-design.md) names those three stores. Writers record each real-store result per platform and per build. Writers record the real-store verification status as Unknown until an owner runs each platform check and records the artifact. Writers assert an unavailable operating system store fails closed with exit 3 and no plaintext file fallback on every platform.

Writers test the safety and idempotency rows from Section 10 of [07-cli-design.md](07-cli-design.md): dry-run and unconfirmed destructive calls send zero mutating requests to the stub API, a confirmed call sends exactly one mutating request, one mutating call with one transport retry changes state once, a deliberate replay with `--idempotency-key` prints `replayed: true` and exits 6, and a same-key different-payload replay exits 6 and changes no state.

## 7. API and device verification

Writers verify the platform API and device layer from Section 9 of [08-api-device-design.md](08-api-device-design.md). Writers mark all verification Proposed and Untested until test records exist.

### 7.1 OpenAPI contract tests

Writers validate live responses against the published OpenAPI 3.1 document for paths, schemas, security requirements, pagination envelopes, ETags, rate limit headers, and Problem Details bodies. Writers fail the build on any drift between annotations and runtime behaviour. Writers republish the contract with each release from the running annotations and writers test the republished document, following Section 8 of [08-api-device-design.md](08-api-device-design.md).

Writers assert the versioning rules from Section 8 of the API design: additive changes inside `/api/v1`, no removed or renamed field inside a major version, clients ignore unknown response fields, and a breaking change moves to a new major version. Writers record the sunset notice period and support window as Unknown owner decisions.

### 7.2 Consumer-driven checks per surface

Writers run one consumer check set per surface against the contract: web office, mobile customer app, mobile courier app, kiosk service, CLI, and the ASTAKE-INT-01 integrator. Each surface team runs its checks in its own pipeline. The platform team runs the full set before each release. Writers run the CLI checks against real problem responses and writers assert the exit-code table in Section 4 of [08-api-device-design.md](08-api-device-design.md).

Writers base only the following consumer-driven statements on retrieved evidence. Firecrawl search on 2026-12-15 retrieved the Pact documentation introduction at https://docs.pact.io/. The retrieved page states that Pact is a code-first consumer-driven contract testing tool and that the tool generates the contract when the automated consumer tests run. Date: 2026-12-15. The same search retrieved a comparison article at https://www.speakeasy.com/blog/pact-vs-openapi. The retrieved article states that Pact implements consumer-driven contract testing, where API consumers define their expectations in advance, and that OpenAPI is a provider-driven spec that provides a single contract for every consumer. Date: 2026-12-15.

Writers design two layers from those statements. Writers keep the OpenAPI document as the provider contract in Section 7.1. Writers add consumer-generated expectations per surface as a Proposed layer, following the consumer-driven pattern in the retrieved Pact documentation. Writers record the contract tool selection, any broker or contract store choice, and tool versions as Unknown. The third result in the search returned only a short snippet about one practitioner experience with consumer-driven contract testing at https://dev.to/muratkeremozcan/my-thoughts-and-notes-about-consumer-driven-contract-testing-11id. Writers draw no broker capability and no hosting rule from that thin result.

### 7.3 RFC 9457 error shape tests

Writers assert every error response uses `application/problem+json` and carries `type`, `title`, `status`, `detail`, and `instance` on every problem. Writers assert the three extension members on every problem: `traceId`, `tenantId`, and `errorCode` from the closed version 1 enum in Section 4 of [08-api-device-design.md](08-api-device-design.md). Writers assert the `type` URI, the HTTP status, and the `errorCode` agree for every row of that table, including `validation_failed`, `unauthenticated`, `token_expired`, `forbidden`, `tenant_mismatch`, `feature_disabled`, `credential_locked`, `not_found`, `precondition_failed`, `idempotency_conflict`, `locker_unavailable`, `rate_limited`, `device_offline`, `device_timeout`, and `internal_error`.

Writers assert clients fall back to HTTP status for an unknown `errorCode` and ignore unrecognised extension members. Writers assert the CLI maps problems through the `type` suffix and never through `detail` text, and writers assert internal errors return no internal detail beyond `traceId`.

### 7.4 Idempotency, concurrency, and tenant isolation tests

Writers send an `Idempotency-Key` header on every POST create endpoint and every POST action that creates a payment, a rental, a parcel, or a door command, following Section 2 of [08-api-device-design.md](08-api-device-design.md). Writers assert the server scopes each key to tenant, authenticated subject, and endpoint, stores the first response, replays the stored response with `X-Idempotency-Replayed: true` for a repeated key with an identical body, changes no state on replay, and rejects a repeated key with a different body with HTTP 409 and `idempotency_conflict`. Writers record the key retention window as an open decision.

Writers assert `If-Match` and `ETag` behaviour: a stale ETag on PUT or PATCH returns HTTP 412 with `precondition_failed`. Writers assert rate limit headers on every response and `Retry-After` on every HTTP 429 response, with numeric limits recorded as Unknown. Writers assert webhook deliveries carry HMAC-SHA256 signatures over timestamp and body, consumers verify before parsing, duplicate at-least-once deliveries deduplicate on the event identifier, and retries honour `Retry-After` and stop on permanent 4xx responses other than 429.

Writers run negative tenant isolation tests as a release requirement. Writers assert a token tenant claim mismatched against the path tenantId returns `tenant_mismatch`, a foreign resource identifier under the caller tenant scope returns `not_found`, and cache keys, jobs, and exports respect tenant scope. Writers trace the cases to TH-FR-003 for a disabled feature returning 403, TH-FR-039 for evidence clearance denial, TH-FR-076 for RBAC, and NFR-012 for authorization on all API endpoints.

### 7.5 MQTT integration tests with an in-process broker

Writers run broker-backed tests against an in-process broker for the device layer in Section 7 of [08-api-device-design.md](08-api-device-design.md). Writers state the limit plainly: in-process broker tests prove broker, schema, topic, and command correlation behaviour. Writers prove physical door, reader, and sensor behaviour only in the attended lab in Section 5.

Writers assert the following broker behaviours:

| Behaviour | Test design | Expected outcome |
|---|---|---|
| mTLS accept and reject | Writers connect a controller with a valid per-controller client certificate with CA validation. Writers connect with an expired certificate, a certificate for a different device, a revoked decommissioned certificate, and no certificate. | Writers accept only the valid bound certificate. Writers reject every invalid credential at the broker and writers forbid shared fleet certificates in the enrolment test. |
| Topic authorisation | Writers publish telemetry outside the certificate-bound tenant, facility, and locker set and writers subscribe to another locker command topic. | Writers reject each message where topic identifiers and certificate binding disagree. |
| QoS behaviour | Writers publish telemetry at QoS 1 without retain, state at QoS 1 with retain, commands at QoS 2 without retain, acknowledgements at QoS 2, and alarm events at QoS 2 with message identifiers. | Writers assert each message class carries the QoS and retain flag from the table in Section 7 of [08-api-device-design.md](08-api-device-design.md) and receivers deduplicate on message identifiers. |
| Retained state | Writers publish a retained online state payload, disconnect a fresh subscriber, and reconnect the subscriber. | Writers deliver the last known state immediately after connect or reconnect. |
| LWT offline marking | Writers connect a controller with a Last Will offline payload and writers terminate the connection ungracefully. | Writers receive the retained offline state, the platform marks the locker offline, and the dashboard and alarm path under FR-009 and FR-010 raises. Writers reconnect the controller and writers assert a retained online payload clears the offline mark. |
| Command and acknowledgement correlation | Writers issue a door command with one unique command identifier, deliver the command twice, and assert one actuation and acknowledgements carrying the same identifier. | Writers deduplicate the repeated identifier, actuate at most once, and record one audit result. Writers assert a missing acknowledgement converts to `device_timeout` and a missing controller session converts to `device_offline`. |
| Schema rejection | Writers publish malformed telemetry missing required fields or carrying unknown enum values. | Writers reject the message, store no record, and record the validation failure. Writers trace storage with tenant_id to TH-FR-010. |
| Provisioning token single use | Writers enrol a controller with a one-time provisioning token, submit a certificate signing request, and replay the same token. | Writers issue one client certificate, burn the token, bind the certificate identity to the device record, and reject the replay. |

Writers record certificate expiry periods, rotation windows, acknowledgement deadlines, and offline store-and-forward behaviour as Unknown owner decisions. Writers fix no value for any of those settings in this document.

## 8. Cross-surface end-to-end scenarios

Writers map each journey from Section 5 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md) to automated and manual layers. Writers run automated layers in the local and integration environments and writers run attended layers in the device lab. Writers record the performance environment as an Assumption with dataset size following each NFR target and tool choice Unknown.

| Journey | Automated layers | Manual or attended layers | Environment | TH-FR and FR trace |
|---|---|---|---|---|
| Journey A, Section 5.1: walk-up rental, mobile credential, pickup | API contract and assignment tests for FR-012 to FR-017; mobile A2 and A3 widget and golden tests; kiosk software tests against stubs for size and duration selection, payment or account binding result, and credential issue; push deep-link tests for expiry | Attended kiosk rental at M4 geometry, physical presentation of the issued QR or PIN, door open and close through the state machine in Section 5.2, closure confirmation, and day-use expiry release observation | Integration environment for API and broker-backed tests; attended device lab for door actuation; local environment for widget suites | TH-FR-012 to TH-FR-021, TH-FR-049 to TH-FR-051; FR-012 to FR-021, FR-049 to FR-051 |
| Journey B, Section 5.2: courier deposit, customer pickup, overdue branch | API tests for pre-registration, auto-assignment, deposit confirmation, recipient notification, and hold start; courier A4 stub scan tests; customer push and wallet tests; overdue threshold job tests against stubbed time | Attended courier scan and deposit at the bank, attended customer pickup at the kiosk, overdue banner review at M9 geometry, and staff return-to-sender completion with audit review | Integration environment; attended device lab | TH-FR-025 to TH-FR-030, TH-FR-012, TH-FR-018, TH-FR-019, TH-FR-027, TH-FR-028, TH-FR-029 |
| Journey C, Section 5.3: alarm to work order to evidence export | MQTT in-process broker tests for telemetry, threshold alerting, and retained state; web office SignalR tests; work order API tests; evidence export tests with custody chain assertions | Attended fault creation at a lab locker, technician repair observation, fault recovery verification with fresh telemetry and one test credential acceptance, and custodian export review | Integration environment with in-process broker; attended device lab for the fault and repair branch | TH-FR-009, TH-FR-010, TH-FR-061 to TH-FR-066, TH-FR-037 to TH-FR-042; FR-009, FR-010, FR-061 to FR-066, FR-037 to FR-042 |
| Journey D, Section 5.4: tenant onboarding, office web to CLI provisioning | Web office tenant, branding, feature flag, and SLA tests; CLI snapshot, contract, safety, and exit-code suites against the same stub or staging API; identity and hierarchy API tests; audit assertions for provisioning | Reviewer check of CLI frame C1; operator provisioning rehearsal in a non-production profile; human review of security-relevant provisioning changes | Integration environment for both surfaces against one API contract | TH-FR-001 to TH-FR-008, TH-FR-049, TH-FR-050, TH-FR-055 to TH-FR-058, TH-FR-073, TH-FR-076, TH-FR-077 |

Writers test negative branches inside each journey. Separate negative journeys would repeat the same setup and assertions. Writers assert no suitable locker in Journeys A and B, locker mismatch in Journey B, a clearanced evidence denial in Journey C, and a CLI tenant mismatch and dry-run preview with zero mutations in Journey D. Writers assert the overdue timing conflict C-58 stays visible in Journey B: tests display platform-supplied threshold values and writers hard-code no hold timing on any surface.

Writers apply one release entry gate and one release exit gate from Section 6 of the test strategy to every journey, and writers add the per-surface gates below as Proposed additions:

| Surface | Entry gate writers propose | Exit gate writers propose |
|---|---|---|
| Web office | Component and unit suites compile, API contract checks pass, and rendered W1 and W2 screens exist for accessibility scans | Keyboard path records pass, scan records show zero violations or recorded defects, SignalR patch records pass, and the role matrix shows UI and API agreement with no open Critical or High defect |
| Mobile customer app | Widget suites render A1 to A3, stub push and deep-link harnesses exist, and the offline proposal carries an owner decision or an explicit Proposed label | Golden records carry reviewer approval, deep-link records pass for every push signal, the 200 percent font-scale record passes, and the revocation lag scenario records the bounded outcome with the risk stated |
| Mobile courier app | Representative scan devices exist in the lab inventory and the stub API implements the FR-025 check | Scan, mismatch, return, and conflict records pass on device, and the handover wipe record shows no prior-shift data for the incoming courier |
| Kiosk | Lab units carry commissioning records and the door state machine suite runs against stubs before attended runs | Attended door, timeout wipe, audio, and ADA reach records pass per unit, and writers record every uncommissioned unit as Blocked with the commissioning cause |
| CLI | Golden help and output baselines exist and stub API problem fixtures cover every `type` suffix row | Snapshot, contract, safety, idempotency, completion, and exit-code records pass, and writers record real keychain checks per platform or mark the platform Unknown |
| API and device | The published OpenAPI document exists for the build under test and the in-process broker suite runs in the pipeline | Contract, consumer, error shape, idempotency, isolation, and MQTT records pass with no open Critical or High defect |

Writers hold the strategy release gates above every per-surface gate. Writers record the deployment decision for C-06 and the runtime decision for C-13 before any release claim, writers complete compliance applicability assessments, and writers hold five-part run records for the release scope. Writers suspend a cycle when the build fails to compile, when the integration environment lacks the named services, or when seed data fails to load, and writers restart only after a recorded fix run passes the failed entry check.

## 9. Evidence and reporting

Writers deliver one result record per run under the verification folder, linking this design to Section 12 of [../06-verification/test-plans.md](../06-verification/test-plans.md). Writers write no result into a locked story testing section.

Writers carry every field the sources name in one record shape, so a reviewer finds the five-part record without hunting across documents:

| Record field | Content writers record |
|---|---|
| Run identifier and date | One identifier per run and the run date in UTC |
| Surface, journey, and section | The surface document section and, for cross-surface runs, the journey identifier from discovery Section 5 |
| Hook and requirement identifiers | Every TH-FR hook executed and the traced FR or NFR identifier per hook |
| Command | The exact command or manual procedure identifier that produced the result |
| Environment | Local developer, integration, attended device lab with unit identity, or performance environment, with service and device versions where the run records them |
| Test and report | The suite or procedure name and the report artifact the run produced |
| Outcome | Not run, Passed, Failed, Blocked with a cause, or Waived with a recorded owner decision and reason |
| Evidence path | The artifact path for screenshots, golden images, scan output, broker captures, commissioning records, and recordings |
| Contract version | The OpenAPI document version and CLI golden baseline version where a contract or snapshot test ran |
| Defect links | One link per defect with severity and status from Section 9.2 |

Writers refresh seed data before each recorded run and writers record the refresh command in the run artifact. Writers ban production personal data from test environments. Writers generate seed data per tenant so isolation tests prove that one tenant sees zero rows belonging to another tenant.

### 9.1 Defect severity proposal

Writers adopt only the labels the sources state. The tenants module exit line requires no open Critical or High severity defect at exit. Writers state severity definitions as Unknown until the QA Engineer records approved definitions through a change request, following Section 3 of the test strategy. Writers invent no adopted definition in this document.

Writers submit the following draft proposal for that change request. Writers mark every definition Proposed and unapproved. Writers use the proposal only to triage defects before approval, and writers gate release only on the sourced Critical and High labels until an approver records adopted definitions.

| Severity | Draft proposal writers submit for approval |
|---|---|
| Critical | The defect breaches tenant isolation, opens a locker for an unauthorised credential, corrupts or loses evidence custody, loses durable assignment or payment records, or blocks every path in a release journey with no workaround |
| High | The defect fails a release journey step, a security denial, a door state transition, a timeout wipe, or a contract gate, and a workaround exists that keeps the journey usable without weakening a security rule |
| Medium | The defect fails a non-journey behaviour, an error presentation, or an accessibility check for one state, screen, or device type, and the affected journey completes through the primary path |
| Low | The defect affects cosmetic rendering, label wording, or golden image drift with no behaviour, security, or accessibility consequence |

Writers record the approver and approval date beside the adopted definitions when the QA Engineer files the change request. Approval record: none. Approver: Unknown.

### 9.2 Gate dashboard fields

Writers publish one gate dashboard view per run set. Writers compute every figure only from executed runs with five-part records. Writers review flaky hooks at each release gate and writers assign automation maintenance to the QA Engineer, following Section 7 of the test strategy.

| Dashboard field | Writers populate the field from |
|---|---|
| Run set identifier, date, and build or contract version | The result records in Section 9 |
| Hooks executed, passed, failed, blocked, and waived counts per surface and per journey | The outcome field grouped by TH-FR hook and surface section |
| Open defects by severity | Defect links, with Critical and High counts shown before every other figure |
| Blocked items with causes | Blocked outcomes, including uncommissioned kiosk units, missing devices, and Unknown owner decisions |
| Waivers with owner and reason | Waived outcomes, each with the recorded owner decision |
| NFR measured results or Unknown labels | Section 4 of [test-plans.md](../06-verification/test-plans.md) rows, with the measured value and the five-part record link, or the explicit Unknown label with the reason |
| Accessibility scan summary per screen | Scan records for W1, W2, each facet, and each mobile frame state, with violation counts and defect links |
| Coverage figure | Executed unit coverage only, against the NFR-028 target of more than 80 percent, never as a forecast |
| Flaky hook list | Hooks with inconsistent outcomes across recorded runs in the run set |

Writers show Unknown items on the dashboard as Unknown. Writers never convert an Unknown environment, tool, value, or approval into a pass, a zero defect count, or a measured result.

## Traceability and status note

Writers trace surface tests to [03-web-office-design.md](03-web-office-design.md) Sections 3.4, 4, 6, and 7 for W1, W2, SignalR FR-009 behaviour, the role matrix, states, and error states; to [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) Sections 2 to 8 for A1 to A3, deep links, the offline QR proposal, notifications, font scaling, and the 390 by 844 frame plan; to [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) Sections 2 to 7 for the A4 scan flow, the offline queue Proposal, shift handover, and field usability; to [06-kiosk-design.md](06-kiosk-design.md) Sections 2 to 6 for session timeout wipe, credential paths, ADA commissioning, the five-state door machine, offline Proposal, and attendant recovery; to Section 10 of [07-cli-design.md](07-cli-design.md) for CLI snapshots, contract, safety, idempotency, authentication, completion, exit-code, and frame C1 checks; to Section 9 of [08-api-device-design.md](08-api-device-design.md) for OpenAPI contract tests, consumer-driven checks, MQTT integration tests, negative isolation tests, and concurrency tests; and to Section 4 of [10-security-design.md](10-security-design.md) for the joint offline credential assessment, the bounded revocation lag residual risk, the sponsor acceptance gate, and the reconciled offline scope decision.

Writers trace TH-FR hooks and NFR rows to [../06-verification/test-plans.md](../06-verification/test-plans.md) Sections 3 and 4 without renumbering. Writers trace the strategy levels, result rule, environments, severity labels, and entry and exit gates to [../06-verification/test-strategy.md](../06-verification/test-strategy.md). Writers trace journeys to Section 5 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md) and actor identifiers ACT-01 to ACT-12 to Section 2 of the same document. Writers trace the 5 percent and one-of-each-type ADA count rule to Section 6.4 of the discovery document.

Writers trace the standards register rows used in the header to `docs/00-framework/standards-register.md`: ISO/IEC/IEEE 29119 series at https://www.iso.org/standard/81291.html and WCAG 2.2 at https://www.w3.org/TR/WCAG22/, both retrieved 2026-12-15.

Writers trace every external tool fact in this document to a Firecrawl search on 2026-12-15:

- Playwright accessibility testing: https://playwright.dev/docs/accessibility-testing states that the examples rely on the `@axe-core/playwright` package, which adds support for running the axe accessibility testing engine as part of Playwright tests, shows a whole-page `AxeBuilder` scan asserting an empty violations list, and states that `AxeBuilder.include()` constrains a scan to one specific part of a page. Retrieved 2026-12-15.
- Pact consumer-driven contract testing: https://docs.pact.io/ states that Pact is a code-first consumer-driven contract testing tool and that the tool generates the contract when the automated consumer tests run. Retrieved 2026-12-15.
- Pact and OpenAPI comparison: https://www.speakeasy.com/blog/pact-vs-openapi states that Pact implements consumer-driven contract testing where API consumers define their expectations in advance, and that OpenAPI is a provider-driven spec that provides a single contract for every consumer. Retrieved 2026-12-15.

Writers claim no capability from the thin remaining results in those searches. The first search returned a dev.to article title about combining Playwright with Axe and a Reddit request for automated accessibility methods for a React application. Writers draw no rule from either result beyond the statements on the Playwright documentation page. The second search returned a dev.to practitioner notes article. Writers draw no broker hosting rule and no broker capability from that result. Writers record the Playwright and axe selection, the consumer contract tool selection, any contract store, mobile test framework, screenshot tool, performance tool, and all tool versions as Unknown or Proposed choices pending owner confirmation.

Writers mark every test design, gate addition, tool selection, offline scenario, and severity definition proposal in this document Proposed. Writers mark the hardware lab inventory Unknown, ADA numeric measurements Unknown, session durations Unknown, door countdown duration Unknown, courier sign-in PIN rules Unknown, token lifetimes Unknown, rate limit numbers Unknown, idempotency retention Unknown, certificate expiry and acknowledgement deadlines Unknown, and offline window values Unknown. Writers record no execution. Every TH-FR hook and every NFR row stays Not run until a five-part run record exists under [../06-verification/test-plans.md](../06-verification/test-plans.md) Section 12. Approval record: none. Approver: Unknown. Date: 2026-12-15.
