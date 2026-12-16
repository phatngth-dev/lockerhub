# Mobile Customer App Design: LockSys Material Design 3 Customer Surface

Status: Proposed. Writers design the mobile customer app for ACT-04 and trace every screen to the discovery document, the Material Design 3 baseline, the screens reference rows, the rental, credential, and parcel modules, and SAD Section 6.4. Writers take Material Design 3 token classes, colour roles, and type roles from [02-design-systems.md](02-design-systems.md) Sections 2 to 7 as the baseline for this document. Screen-by-screen Material 3 rules for this surface live in [design/docs/m3/recipient.md](../../../../design/docs/m3/recipient.md). Writers claim no accessibility compliance and no built interface from this document.

Governing standards:

- ISO 9241-210:2019 governs the human-centred design process for this document. The standards register states the scope as human-centred design covering UX research and usability evaluation steps (`docs/00-framework/standards-register.md`, ISO publisher page retrieved 2026-12-15).
- WCAG 2.2 governs accessibility checks for every screen in this document. Writers target WCAG 2.2 AA checks and claim no compliance.
- ISO/IEC 26514:2022 governs user guide documents that teams later derive from the rules in this document. The standards register states that scope (ISO publisher page retrieved 2026-12-15).

Owner roles:

- Mobile Architect: owns information architecture, platform parity, deep links, push delivery, offline credential proposal, and API version handling in this document.
- UX Consultant (Material 3): owns screen patterns, Material Design 3 component choices, colour role pairing, type roles, and accessibility targets in this document.

## 1. Purpose and scope

Writers design one customer surface for ACT-04 End User (Customer). Discovery Section 2 traces ACT-04 to `docs/05-projects/locksys/01-requirements/srs.md` Section 3 and states the actor needs as follows: the customer rents lockers, picks up parcels with QR or PIN, manages credentials, and views history.

Writers record the C-07 tension in full. Position A keeps native mobile apps out of v1 scope. Position B records owner direction on 2026-12-15 that mandates mobile customer app design in this end-to-end effort. Writers follow Position B for this design document, preserve Position A in the trace, and change no v1 requirement status from the direction alone. Discovery Section 7 records C-07 as resolved-by-direction for this design effort with the source tension preserved.

Writers include four customer jobs in this surface:

- The customer starts and manages a locker rental and receives confirmation.
- The customer receives a parcel-ready signal and presents a pickup credential.
- The customer stores issued QR, PIN, RFID, biometric-gate, and guest-pass credentials in one wallet.
- The customer reads rental expiry, renewal, and parcel overdue signals without opening a desktop surface.

Writers exclude the courier deposit flow, kiosk credential entry, web office administration, and device actuation from this document. The courier surface belongs to document 05, the kiosk surface belongs to document 06, and the platform API and device layer belong to document 08 in this folder.

Writers flag one naming risk at the start of the rental design. The rentals module Contradictions section in `docs/05-projects/locksys/modules/rentals.md` separates customer locker booking periods from tenant subscription management under FR-049 to FR-054. Writers therefore label screen A2 as a customer locker rental flow, trace plan activation, usage, upgrade, cancellation, and renewal steps to FR-049 to FR-054, and trace locker assignment steps to FR-012 to FR-017. Writers do not label a tenant plan catalogue screen as a locker booking screen.

## 2. Information architecture

Writers build top-level navigation as a Material Design 3 NavigationBar with five destinations. The retrieved Material Design 3 components page states that components fall into Action, containment, communication, navigation, selection, and text input categories (https://m3.material.io/components, retrieved 2026-12-15). Firecrawl search on 2026-12-15 retrieved the navigation bar statement that navigation bars let people switch between UI views on smaller devices (https://m3.material.io/components/navigation-bar, retrieved 2026-12-15).

| Destination | Customer job | First screen | Badge rule |
|---|---|---|---|
| Home | The customer scans current rental and parcel state at a glance. | A1 Home | Writers show a badge count only when the platform returns an active parcel, an overdue warning, or a rental expiry warning. |
| Rentals | The customer starts a rental, reads rental detail, and acts on renewal or cancellation states that the platform returns. | Rentals list, then A2 Rental flow for a new rental | Writers show no badge as the default. Writers show a badge only for a platform-returned expiry or renewal action. |
| Parcels | The customer tracks parcels that couriers deposit for pickup and reads overdue state. | Parcels list, then parcel detail | Writers show a badge for a parcel-ready count and replace the count with text status inside the parcel card. |
| Wallet | The customer unlocks and presents rental, pickup, and guest-pass credentials. | A3 Credential wallet | Writers show no credential value in the badge. Writers show a text warning inside Wallet when the platform returns a locked or revoked credential state. |
| Account | The customer manages profile, payment method entry points, notification permission state, and app settings. | Account home | Writers show no badge as the default. |

Writers keep each destination at one NavigationBar level and push detail screens over the destination that owns the record. Writers preserve the selected destination and scroll position when the customer returns from a detail screen. Writers never move a credential value into a destination label, a badge, or a push payload.

### Deep links from push notifications

Writers route every push tap through a signed customer session check and then open the owning record.

| Push signal | Route | Landing state |
|---|---|---|
| Parcel ready | Parcels destination, parcel detail | Writers highlight the pickup credential action and show locker identity from the platform record. |
| Parcel overdue warning | Parcels destination, parcel detail | Writers show the M9 overdue banner state with platform-supplied threshold text. |
| Rental expiry warning | Rentals destination, rental detail | Writers show expiry time, remaining period, and any platform-returned renewal action. |
| Guest pass created or used | Wallet destination, guest pass card | Writers show host notification state and pass expiry without revealing a new credential value in the push text. |
| Credential revoked or locked | Wallet destination, credential detail | Writers show the platform-returned revoked or locked state and remove the presentable credential from display. |

Writers carry only record identifiers in deep link paths. Writers never carry a PIN, a QR payload, or a guest-pass secret in a push notification or in a deep link URL.

## 3. Screen designs

### 3.1 A1 Home

Writers inherit the mobile confirmation pattern from screens-reference row M5 and the mobile pickup pattern from row M9. Writers place current obligations before marketing or help content.

A1 presents content in this order:

1. An app bar names the screen Home and carries the customer account action at the trailing edge.
2. An active rental card shows locker identity, site and zone labels from the platform record, locker size, rental start, rental expiry, and remaining time. The card action opens Wallet for credential presentation and opens Rentals detail for rental state. Writers trace the rental record to FR-050 activation and FR-051 usage tracking in `docs/05-projects/locksys/modules/rentals.md`.
3. A parcel ready card shows that a courier deposited a parcel, names the pickup locker, and shows the hold expiry that the platform returns. The card action opens Wallet at the matching pickup credential. Writers trace pickup presentation to FR-027 in `docs/05-projects/locksys/modules/parcels.md` and row M9 in `design/docs/screen-inventory.md`.
4. An overdue banner replaces or sits inside the parcel card when the platform returns an overdue state. Writers render the banner with the error-container role pair and a text label. Writers never encode overdue state with colour alone.
5. An empty state replaces both cards when the platform returns no active rental and no ready parcel. The empty state offers one primary action that opens A2 Rental flow.

Writers update A1 counts and expiry labels from platform records on foreground return. Writers do not calculate remaining time from a device clock alone, because the kiosk and the platform share the expiry record in Journey A and Journey B in `01-discovery-ba-domain.md` Section 5.

### 3.2 A2 Rental flow

Writers inherit row M3 rental steps and row M5 mobile confirmation steps from `design/docs/screen-inventory.md`. Row M3 traces size, duration, payment, and credential steps to FR-049 to FR-054 and FR-012 to FR-017. Row M5 adds mobile confirmation and credential issue under FR-018 to FR-020.

| Step | Screen element | Platform action | Trace |
|---|---|---|---|
| 1. Size | Writers present locker sizes as filter chips with text labels for size and capacity guidance from the platform record. | The platform excludes unsuitable lockers and auto-assigns a locker at or above the requested size. | FR-012 size assignment; FR-013 maintenance and charging exclusion |
| 2. Duration | Writers present duration choices as segmented buttons with one selected segment and a text label, price, and expiry consequence beside the control. | The platform applies reservation and day-use rules and returns the assignment. | FR-015 subscription reservation; FR-016 day-use time limit and auto-release |
| 3. Review and payment | Writers show selected size, duration, locker or assignment state returned by the platform, total price, and payment action. | The platform activates the rental or subscription-backed rental after payment processing. | FR-050 plan selection, payment processing, feature enablement, confirmation sent |
| 4. Confirmation | Writers show a confirmation card, locker identity, expiry, and one primary action that opens Wallet. | The platform issues rental and pickup credential material for wallet delivery. | FR-018 to FR-020 credential issue in row M5; FR-051 usage tracking starts after activation |

Writers keep the assignment result read-only on A2. Writers route a manual override request to the platform and record the reason through the platform flow under FR-017. Writers do not let the customer edit the assigned locker identity on the phone.

Writers place plan change, cancellation, and renewal actions on Rentals detail and Account surfaces. The first rental purchase step carries none of these actions:

- FR-052 upgrade takes immediate effect and downgrade takes effect at the next billing cycle, with prorated billing and feature adjustment.
- FR-053 cancellation shows request state, confirmation, data retention handling, and a reactivation option.
- FR-054 renewal shows auto-renewal state, renewal reminders, failed renewal handling, and grace period state from platform records.
- FR-051 usage shows locker usage hours after activation.

Writers state no renewal reminder timing, grace period length, or retry count on A2, because FR-054 states no timing values in `docs/05-projects/locksys/modules/rentals.md`.

### 3.3 A3 Credential wallet

Writers inherit QR and RFID presentation plus the guest grant panel from row M7 and PIN entry context from row M6 in `design/docs/screen-inventory.md`. Row M7 traces QR validation to FR-019, RFID validation to FR-020, and guest access to FR-023. Row M6 traces PIN validation and lockout handling to FR-018 and FR-022.

Writers gate A3 behind a biometric unlock step before the app reveals any credential value. Writers trace the gate to story 4.4 in `docs/05-projects/locksys/modules/access-credentials.md`, which carries FR-021 biometric validation. Writers treat the phone gate as a local reveal control for the wallet and treat locker biometric validation as a separate platform and reader action under FR-021 at the locker surface. Writers state no biometric template storage location in this app design. The access-credentials module Contradictions section leaves template storage on hardware readers against platform storage as an open question.

A3 presents credential cards in this order after the customer passes the unlock gate:

1. A QR card shows the scannable QR code at a size the kiosk camera reads at arm length, locker identity, credential expiry, and a text alternative action for PIN use. Writers fill the card with a surface container role and keep the QR payload unobscured by badges or status dots.
2. A PIN display card shows the 6-digit PIN in grouped digits, masked by default, with a reveal and hide button that carries a text label. Writers trace PIN issue and display to FR-018. Writers show a lockout explanation when the platform returns the FR-022 state after five failures for 30 minutes or permanent revocation after ten failures.
3. An RFID note card states that the customer presents the issued RFID tag or card at the locker reader. Writers do not draw the phone as an RFID tag emulator in this design. Writers trace reader validation to FR-020 and keep the physical presentation action at the locker hardware.
4. A guest pass card shows a time-limited guest credential inside a separate panel, names the one locker that the pass scopes to under discovery Section 6.6, shows expiry countdown from the platform record, and shows host notification state. Writers trace guest pass generation, time-limited access, host notification, and access logging to FR-023.
5. A revoked or expired state replaces the presentable value when the platform returns that state. Writers show the state as text and direct the customer to Rentals or Parcels detail for the underlying record.

Writers lock A3 again when the app moves to the background for the platform session period that the Mobile Architect sets in the app security configuration. Writers state no lock timeout value in this document, because no source FR states a wallet lock timeout.

## 4. Offline credential design decision

Writers label this section as a design proposal, not as a source requirement. SAD Section 6.4 in `docs/05-projects/locksys/03-architecture/sad.md` states no offline credential rule. Discovery Section 8, question 1 leaves offline validation open and assigns the decision to the Security Engineer with the System Architect.

### Proposal: device-side verification of signed QR JWT

Writers propose the following flow for QR credentials under FR-019:

1. The platform issues a signed QR JWT for one locker access purpose and one expiry window.
2. The app caches the issued QR credential for display and shows expiry state on the QR card.
3. The kiosk or reader device caches tenant public keys and a short revocation denylist during normal online sync.
4. The receiving device verifies the QR JWT signature and expiry locally and records the access event in a local queue.
5. The device sends the queued access event to the platform when connectivity returns. The platform reconciles the event into the access log under FR-019.
6. The device fails closed after JWT expiry or after the maximum offline window that the Security Engineer sets.

Writers trace this proposal to FR-019 JWT validation within 200ms with access logging in `docs/05-projects/locksys/modules/access-credentials.md`. Writers trace the tension to FR-024 instant revocation in the same module. An offline device cannot learn a new revocation instantly, so the proposal creates a revocation lag window between platform revocation and device denylist refresh.

Writers state the revocation lag risk plainly: a revoked QR credential may pass signature and expiry checks on an offline device until the device refreshes the denylist or the JWT expires. Writers mitigate the risk with short JWT expiry, small denylist refresh intervals during online sync, key rotation overlap, fail-closed behaviour after expiry, and prominent expiry labelling on the wallet card. Writers state no expiry value or refresh interval in this document because no source FR states those values. The Security Engineer owns both values with the System Architect.

Writers limit this proposal to signed QR presentation. Writers keep PIN, RFID, and biometric locker validation on the online validation path in SAD Section 6.4 until an owner records a separate offline rule for each method.

### Rejected alternative: online-only validation for every pickup

Writers reject online-only QR validation for the pickup moment. Online-only validation forces the kiosk or reader to reach the platform before the customer presents a valid unexpired QR credential. A network or backhaul failure at the locker then blocks a legitimate pickup even though the platform issued the credential and the customer holds it in Wallet. The proposal in this section keeps online validation as the normal path, adds signed local verification as a bounded fallback, and preserves a queued audit event for later reconciliation. Writers adopt the proposal at Proposed status and submit the revocation lag window to the Security Engineer and the System Architect for approval before builders implement the kiosk contract.

## 5. Notifications

SAD Section 4 names push providers FCM and APNs for the notifications module in `docs/05-projects/locksys/03-architecture/sad.md`. Writers therefore design one notification permission pattern and two platform transports: FCM carries Android pushes and APNs carries iOS pushes. Writers keep credential values out of every push payload.

| Signal | Trigger record | App landing | Trace |
|---|---|---|---|
| Parcel ready | Courier deposit confirms and starts the hold period | Parcels detail with pickup credential action | FR-026 deposit workflow and recipient notification in `docs/05-projects/locksys/modules/parcels.md` |
| Parcel overdue warning | Platform threshold job reaches a configured threshold | Parcels detail with overdue banner text | FR-028 notifications at configured thresholds and escalation levels |
| Parcel auto-return warning | Platform returns a return-to-sender state | Parcels detail with return state text | FR-028 auto-return rule; FR-029 return-to-sender workflow |
| Rental expiry warning | Platform rental record nears expiry | Rentals detail with expiry and renewal state | FR-054 renewal reminders in `docs/05-projects/locksys/modules/rentals.md`; FR-016 day-use expiry in assignment rules |
| Guest pass activity | Platform records guest pass creation or use | Wallet guest pass card | FR-023 host notification |

Writers render every threshold label, hold period, grace period, and expiry value from the platform record. Writers hard-code no 72-hour hold value and no 7-day auto-return value on the phone. The parcels module Contradictions section records a 72-hour module PRD hold against the FR-028 7-day auto-return rule, and discovery Section 6.3 carries that timing conflict forward as C-58. The app therefore displays tenant or platform configuration values and leaves the governing timing decision to the Domain Expert with the Product Manager.

### Permission rationale pattern

Writers show a rationale surface before the operating system permission prompt. Writers trigger the rationale at a moment of clear customer benefit, such as the first parcel-ready state on A1 or the rental confirmation step on A2. The rationale surface states the exact benefit in plain text: parcel-ready alerts, overdue warnings, and rental expiry warnings. Writers offer one primary action that opens the operating system permission prompt and one dismiss action that closes the rationale without penalty.

Writers repeat the rationale only when the underlying record state changes, such as a new ready parcel after an earlier dismissal. Writers show current permission state in Account with a switch control for in-app notification preferences and a separate button that opens operating system settings when the operating system blocks prompts. Writers never describe the in-app switch as operating system permission.

## 6. Accessibility

Writers target WCAG 2.2 AA checks on A1, A2, and A3 and claim no compliance from this document. Writers take the Material Design 3 baseline from [02-design-systems.md](02-design-systems.md) Section 5.3: teams pair colour roles in intended pairs, keep status text beside status colour, and test flows with large text settings.

- Touch targets: Writers size every interactive target at least 48 by 48dp on phone surfaces. Writers apply the same floor to chips, segmented buttons, card actions, NavigationBar destinations, and the PIN reveal button.
- Dynamic colour contrast: Writers generate the LockSys scheme from the seed colour in the design-systems baseline and retest every colour pair after any dynamic colour change. Firecrawl search on 2026-12-15 retrieved the Android Compose statement that dynamic colour is available on Android 12 and above and that teams fall back to a defined scheme when dynamic colour is unavailable (https://developer.android.com/develop/ui/compose/designsystems/material3, retrieved 2026-12-15). Writers therefore test A1 to A3 under the LockSys seed scheme and under device dynamic colour where the platform offers it.
- Font scaling: Writers support system font scaling to 200 percent on A1, A2, and A3. Writers let cards grow vertically, wrap chip and segmented-button labels, stack card actions, and keep price, locker identity, and expiry visible without truncation.
- Screen reader labels: Writers give the QR image a content label that states purpose, locker identity, expiry, and the PIN text alternative. Writers label the PIN reveal button with its current state, group the 6-digit PIN for reading, and announce locked, expired, and revoked states as text. Writers keep every icon-only control under a text label.
- Status without colour alone: Writers pair every rental, parcel, overdue, and credential status colour with a text label. Writers use badges only as a supplement to list and card text.
- Motion: Writers honour the platform reduced-motion setting and remove nonessential card transition motion when the customer turns that setting on.

## 7. Platform notes

Writers keep one information architecture and one credential model on Android and iOS. Writers accept platform differences only where the transport, prompt, or dynamic colour system forces a difference.

| Concern | Android | iOS | Parity rule |
|---|---|---|---|
| Navigation and cards | NavigationBar, cards, chips, segmented buttons | NavigationBar equivalent, cards, chips, segmented buttons | Writers keep destination order, labels, card hierarchy, and action order identical. |
| Push transport | FCM | APNs | Writers keep payload identifiers and landing routes identical, per SAD Section 4 provider naming. |
| Biometric wallet gate | Platform biometric prompt with device credential fallback | Platform biometric prompt with device passcode fallback | Writers keep the locked wallet state and reveal behaviour identical. |
| Dynamic colour | Device dynamic colour on Android 12 and above, with LockSys seed fallback | LockSys seed scheme as the default proposal | Writers retest contrast under each scheme and keep one seed scheme for cross-platform brand review. |
| QR display | Brightness-safe QR card screen | Brightness-safe QR card screen | Writers keep QR size, quiet zone, expiry label, and PIN alternative identical. |
| Payment handoff | Platform payment flow from A2 review step | Platform payment flow from A2 review step | Writers keep payment confirmation state identical and leave card handling to the platform payment provider. |

### Deep link and universal link rental resume

Writers support rental resume through Android App Links and iOS universal links. A kiosk rental QR code, a push notification, or a confirmation message carries a rental identifier in the link path. The app opens the matching Rentals detail or the matching A2 step only after the app confirms a signed customer session and confirms that the platform returns the rental for that customer under the active tenant context. Writers restore the server-returned step state rather than a phone-local copy. Writers show an expired-link state when the platform returns an expired or completed rental.

### App version compatibility with API /v1

Writers target the /v1 API surface in the app. SAD Section 6.4 cites the sampled endpoint `POST /api/v1/access/validate` in `docs/05-projects/locksys/03-architecture/sad.md`. Writers therefore version every wallet credential payload, deep link route, and offline queue record with the API version that issued the record. The app checks minimum supported version at sign-in and on foreground return. The platform returns a minimum-version state when the installed build falls outside the supported /v1 range. The app then shows a blocking upgrade screen with the store action and keeps issued credential display rules under the platform-returned state. Writers never silently downgrade a credential payload to an older schema.

## 8. Mockup frame plan

Writers render three phone frames at 390x844. The components overview retrieved on 2026-12-15 states that cards display content and actions about a single subject, chips help people make selections, segmented buttons help people select options, and floating action buttons help people take primary actions (https://m3.material.io/components, retrieved 2026-12-15). Firecrawl search on 2026-12-15 retrieved the FAB statement that Material Design 3 FABs support dynamic colour and use a boxier shape (https://m3.material.io/components/floating-action-button, retrieved 2026-12-15).

| Frame | Size | Composition from top to bottom | Named Material Design 3 components | Source rows |
|---|---|---|---|---|
| A1 Home | 390x844 | App bar; active rental card; parcel ready card; overdue banner variant; NavigationBar | App bar, Card, Badge on Parcels and Rentals destinations, Navigation bar, Button | M5 mobile confirmation context; M9 parcel pickup and overdue banner |
| A2 Rental flow | 390x844 | App bar with back action; size chips; duration segmented buttons; review summary card; payment button; confirmation variant with Wallet action | App bar, Chip set, Segmented buttons, Card, Button, Progress indicator during platform assignment | M3 rental flow; M5 mobile confirmation |
| A3 Credential wallet | 390x844 | App bar; biometric gate state; QR card; PIN card with masked digits and reveal button; RFID note card; guest pass card | App bar, Card, Button, Icon button with text label, Divider, Bottom sheet for locked or revoked explanation | M6 PIN context; M7 QR, RFID, and guest grant context; M9 pickup credential use |

Writers render each frame in four states: default content, overdue or locked warning state, 200 percent font scaling state, and screen reader label review state. Writers keep the 390x844 frame size fixed in every state and let content scroll inside the frame rather than shrink targets below 48dp.

## Traceability and status note

Writers trace ACT-04 to `docs/05-projects/locksys/01-requirements/srs.md` Section 3 through `01-discovery-ba-domain.md` Section 2. Writers trace C-07 to `01-discovery-ba-domain.md` Section 7 and to C-07 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Writers trace rental steps to FR-049 to FR-054 in `docs/05-projects/locksys/modules/rentals.md` and to FR-012 to FR-017 assignment rules in `01-discovery-ba-domain.md` Section 6.1. Writers trace wallet credentials to FR-018 PIN, FR-019 QR JWT, FR-020 RFID, FR-021 biometric story 4.4, FR-022 lockout, FR-023 guest pass, and FR-024 revocation in `docs/05-projects/locksys/modules/access-credentials.md`. Writers trace parcel-ready and pickup states to FR-025 to FR-030 in `docs/05-projects/locksys/modules/parcels.md`, with FR-028 overdue thresholds and the 72-hour against 7-day timing conflict carried forward without a hard-coded value. Writers trace screen inheritance to rows M3, M5, M6, M7, and M9 in `design/docs/screen-inventory.md`. Writers trace credential validation flow and the absence of an offline rule to SAD Section 6.4, push providers to SAD Section 4, and module responsibilities to SAD Section 5 in `docs/05-projects/locksys/03-architecture/sad.md`.

Writers trace the Material Design 3 baseline to [02-design-systems.md](02-design-systems.md) Sections 3 to 5: reference, system, and component token classes; primary, secondary, tertiary, error, surface, and outline colour role groups; display, headline, title, body, and label type roles; tonal surface-container hierarchy; and 48dp touch targets. Writers trace every external Material Design 3 fact in this document to a Firecrawl retrieval on 2026-12-15:

- https://m3.material.io/components: component categories, cards display content and actions about a single subject, chips support selection, segmented buttons support option selection, FABs support primary actions, and badges show notification or status information.
- https://m3.material.io/components/navigation-bar: navigation bars let people switch between UI views on smaller devices.
- https://m3.material.io/components/floating-action-button: Material Design 3 FABs support dynamic colour.
- https://developer.android.com/develop/ui/compose/designsystems/material3: dynamic colour is available on Android 12 and above, with fallback scheme handling.

Writers mark every screen rule, platform parity rule, notification pattern, and mockup frame Proposed. Writers mark Section 4 as a design proposal pending Security Engineer and System Architect approval. Writers record no approver. Approval date: Unknown. Document date: 2026-12-15.
