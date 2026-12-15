# LockSys User Guide

Governing standard: ISO/IEC/IEEE 26514:2022 user documentation, following the user guide template in `docs/02-templates/user-guide.md`.
Owner role: Technical Writer (`docs/01-roles/technical-writer.md`).
Reviewers: UX Researcher, Frontend Engineer, Support and Operations, Compliance and Privacy roles.
Status: Proposed. Writers restate the planned end-user journeys from EXPERIENCE.md Journey 2 and the module files. No built interface backs these steps yet. Writers mark every step as the intended behaviour for the first release and remove or correct any step the built product rejects at verification.

Audience: End User (Customer) (ACT-04) for rental and pickup tasks, and Courier (ACT-05) for the deposit task. Writers write in second person.

## 1. About this guide

You use this guide to rent a locker, open your locker with a credential, deposit a parcel as a courier, and pick up a parcel as a customer. You find screen behaviour for each task in the frame list in [screen inventory](../../../../design/docs/screen-inventory.md). You read the full step sequences in [journeys](../../../../design/docs/journeys.md).

## 2. Getting started

You need an account or a valid credential for your locker, parcel, or rental. You need access to a web browser, a kiosk, or the mobile pattern screen for your task. You follow the task for your surface below.

Sign-in behaviour: Writers state the exact sign-in steps as Unknown until the built product defines them. You ask your organisation administrator for access when you hold no account.

## 3. Task guides

### Rent a locker on the web, kiosk, or mobile pattern

Goal: you reserve a locker, pay, and receive a credential.

1. Choose your locker size.
2. Choose a duration or a plan. Compare plans where the comparison screen appears.
3. Confirm the locker the system assigns to you. Choose another locker or another location when the system reports no suitable locker.
4. Pay with your stored card or a new card.
5. Save the credential the system issues to you and read the pickup prompt on your confirmation screen.

You see a confirmation with your locker location, your credential, and your rental period. Requirement trace: FR-049 to FR-054 in `rentals.md`, FR-012 to FR-017 in `assignment-engine.md`. Frames: M3 (web), M4 (kiosk), M5 (mobile pattern).

### Open your locker with a PIN

Goal: you unlock your locker with a 6-digit PIN.

1. Enter your 6-digit PIN on the credential screen.
2. Wait for the locker to open.
3. Take your items and close the locker.

You see an access confirmation. When your PIN fails, you read the remaining attempts message and you retry within the limit. After 5 failed attempts the system locks the credential for 30 minutes and returns it to Active when the lock window ends. You contact your administrator only if the credential stays locked after the window or is revoked at ten failures. Requirement trace: FR-018 and FR-022 in `access-credentials.md`. Frame: M6.

### Open your locker with a QR code or RFID tag, or grant guest access

Goal: you unlock with a QR code or RFID tag, or you grant a guest time-limited access.

1. Scan your QR code or tap your RFID credential on the reader.
2. Wait for the locker to open.
3. Take your items and close the locker.

To grant guest access, you generate a guest pass for one locker with an expiry time. You give the pass to your guest and the system notifies you when your guest accesses the locker. Requirement trace: FR-019, FR-020, and FR-023 in `access-credentials.md`. Frame: M7, where the guest grant appears as a panel beside the QR and RFID methods.

### Deposit a parcel as a courier

Goal: you deposit a pre-registered parcel and the system notifies the recipient.

1. Scan the assignment QR code or enter the assignment code.
2. Wait for the assigned locker door to open.
3. Place the parcel inside and confirm the deposit.
4. Close the locker door.

You see the deposit confirmation. The system notifies the recipient and starts the hold period. When no suitable locker exists, you follow the suggestion to another location. Requirement trace: FR-025 and FR-026 in `parcels.md`, FR-012 in `assignment-engine.md`. Frame: M8.

### Pick up a parcel as a customer

Goal: you collect your parcel with the QR code or PIN from your notification.

1. Open the notification that carries your QR code or PIN.
2. Go to the locker location and open the pickup screen.
3. Scan your QR code or enter your PIN.
4. Take your parcel and confirm the removal.
5. Close the locker door.

You see the pickup confirmation and the locker releases. A short survey follows the pickup in the FR-027 acceptance criteria. When your credential fails, you read the error and you retry. When your parcel passes its hold period, you read the overdue status banner on the pickup screen and you contact the site team. Requirement trace: FR-027 and FR-028 in `parcels.md`. Frame: M9.

### Change or cancel your rental plan

Goal: you change plan, cancel, or renew your rental subscription.

1. Open your plan screen.
2. Choose upgrade, downgrade, cancellation, or renewal.
3. Confirm the change and read the effective date the system shows you.

Upgrades take effect immediately. Downgrades take effect at the next billing cycle. Requirement trace: FR-049 to FR-054 in `rentals.md`.

## 4. Screens and controls reference

| Frame | Screen you use | Controls you press |
|---|---|---|
| M3 | Rental on the web | Size picker, duration or plan picker, payment form, confirm button |
| M4 | Rental on the kiosk | Size tiles, locker choice, pay button, confirm button |
| M5 | Rental confirmation on mobile pattern | Credential view, pickup prompt, done button |
| M6 | PIN entry | PIN pad, submit button, retry action after a failure |
| M7 | QR, RFID, and guest panel | Scan view, RFID tap prompt, guest pass generator |
| M8 | Courier deposit | Assignment code entry, confirm deposit button |
| M9 | Customer pickup | QR scan view, PIN pad, overdue banner with site contact action |

Writers trace control names to the frame inventory in [screen inventory](../../../../design/docs/screen-inventory.md). Writers state exact control labels as Unknown until the built product fixes the wording.

## 5. Accessibility and language

Writers state the accessibility target as WCAG 2.2 checks for every screen in Section 4. The SRS states a WCAG 2.1 AA target at NFR-024 and DESIGN.md states a WCAG 2.1 AA contract. Writers run the checks below at WCAG 2.2 level for the framework and record the result per check. Writers claim no pass until a checker records a result.

| Interface or flow | WCAG 2.2 check | Method | Result | Status |
|---|---|---|---|---|
| M3, M4, M5 rental flows | Keyboard operation and visible focus for size, plan, payment, and confirm controls | Keyboard walkthrough | No run recorded | Not run |
| M6 PIN entry and M7 QR, RFID, and guest flows | Labels for PIN, scan, and tap controls; error identification for failed attempts | Screen reader pass plus manual review | No run recorded | Not run |
| M8 deposit and M9 pickup flows | Text contrast for body text, banners, and buttons at the ratios DESIGN.md states | Automated scan plus manual review | No run recorded | Not run |
| M9 overdue banner flow | Status shown in text and not by colour alone; banner reachable by keyboard | Manual review | No run recorded | Not run |
| All frames | Text scaling without overlapping controls at enlarged text sizes; 44x44px touch targets on kiosk patterns and at least 48 by 48dp targets on mobile patterns per A11Y-006 | Manual review at mobile width | No run recorded | Not run |
| All flows | Reduced motion honoured; dynamic confirmations announced to assistive technology | Manual review | No run recorded | Not run |

You navigate every web screen with the keyboard. You hear form labels, errors, and confirmations through your screen reader where the built product exposes them. You enlarge text in your browser settings and the layout keeps controls usable. Writers state available languages as Unknown in the sources. The sources state English only for v1 as a Proposed position. Writers record the language list as Unknown until an owner confirms it.

## 6. Troubleshooting and support

| Symptom you see | Likely cause | Action you take | Status |
|---|---|---|---|
| Invalid PIN with attempts remaining | Wrong PIN entered | Read the remaining attempts count and retry within the limit | Proposed, from FR-022 |
| Account locked message | Five failed attempts reached | Contact your administrator to unlock the account | Proposed, from EXPERIENCE.md authentication table |
| No available lockers message | No locker matches your size at this location | Choose another size, zone, or location as the system suggests | Proposed, from EXPERIENCE.md assignment table |
| Payment failed message | Card declined or insufficient funds | Update your card or add a payment method, then pay again | Proposed, from EXPERIENCE.md payment table |
| Overdue banner on the pickup screen | Hold period expired or near expiry | Contact the site team from the banner action before the return deadline | Proposed, from FR-028 |
| Locker does not open after a valid credential | Device or locker fault | Contact support and give the locker number, location, and time | Unknown device behaviour in sources |

You reach support through your organisation administrator or the support process in [../08-operations/support-process.md](../08-operations/support-process.md). You share your locker number, location, credential type, and the exact error message you saw. You never share your PIN with support staff.

## Traceability and status note

Writers trace each task to FR identifiers in [../01-requirements/srs.md](../01-requirements/srs.md) and to module files under `../modules/`. Writers trace screen names to frames M3 to M9 in [screen inventory](../../../../design/docs/screen-inventory.md). Writers mark this guide Proposed. Writers record the reviewed product version as: none shipped. Writers update every step against the built product at the first release verification.
