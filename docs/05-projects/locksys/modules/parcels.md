# Parcels module

Epic and requirements anchor: Epic 5, FR-025, FR-026, FR-027, FR-028, FR-029, FR-030, stories 5.1 to 5.6.

> Provenance: Editors recorded the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Sender pre-registers a parcel and the recipient gets an assignment code. Courier scans the code or enters a code at the kiosk, the engine assigns a locker, courier confirms deposit, recipient notification goes out, and the hold period starts. Customer presents QR code or PIN at pickup, locker opens, customer confirms removal, locker closes, survey prompt follows. Overdue handling sends threshold notices, applies escalation levels, and auto-returns parcels after 7 days (FR-028). Staff initiate return-to-sender, courier returns the parcel, audit event records the flow. Customer files a damage claim with evidence attachments, investigation runs, resolution tracks to close.


## Actors

| Actor | Role in this module |
|---|---|
| Courier / Delivery | Deposits parcels and returns parcels to sender |
| Customer / Member | Picks up parcels with QR code or PIN, files damage claims |
| Staff Operator | Handles intake, release, overrides, and issue reports |
| Site Manager | Manages overdue parcels, returns, and occupancy |
| Tenant Admin | Sets hold period policies and returns settings |

## Responsibilities

- Parcel pre-registration with recipient notice and assignment code
- Courier deposit: scan, auto-assign, confirm, notify, start hold
- Customer pickup with QR or PIN: validate, open, confirm removal, close, survey
- Overdue management: threshold notices, escalation, auto-return after 7 days
- Return-to-sender workflow with courier notice and audit log
- Damage claims with evidence, investigation, tracked resolution

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-025 | The system must support parcel pre-registration | Must | none | Proposed |
| FR-026 | The system must support the courier deposit workflow | Must | 5.2 | Proposed |
| FR-027 | The system must support customer pickup with QR or PIN | Must | 5.3 | Proposed |
| FR-028 | The system must manage overdue parcels | Must | 5.1, 5.2, 5.4, 5.5 | Proposed |
| FR-029 | The system must support the return-to-sender workflow | Should | 5.5 | Proposed |
| FR-030 | The system must support damage claims | Should | 5.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-5.1 | Parcel Pre-Registration |
| UC-5.2 | Courier Deposit Workflow |
| UC-5.3 | Customer Pickup with QR/PIN |
| UC-5.4 | Overdue Management |
| UC-5.5 | Return-to-Sender Workflow |
| UC-5.6 | Damage Claims |

## Key flows

1. Sender pre-registers parcel details. You notify the recipient and generate an assignment code (FR-025, story 5.1 by title).
2. Courier scans QR code or enters a code. You auto-assign a locker, record confirmation, notify the recipient, and start the hold period (FR-026, story 5.2).
3. Customer presents QR code or PIN. You validate, open the locker, record removal confirmation, close the locker, and trigger a survey (FR-027, story 5.3).
4. Hold window passes thresholds. You send notices per configuration, escalate levels, and auto-return the parcel after 7 days (FR-028, stories 5.1, 5.2, 5.4, 5.5).
5. Staff Operator starts return-to-sender. You notify the courier, record the return, and write the audit event (FR-029, story 5.5).
6. Customer submits a damage claim with evidence. You run an investigation workflow and track resolution (FR-030, story 5.6).

## Data

- Preregistration record: sender, recipient, parcel details, assignment code
- Transaction record: email, mobile number, registration type, status, terminal, completion time
- SubTransaction records: locker, action, timestamps, snapshot link
- TransactionImage records for deposit and pickup snapshots
- Hold state: expiry, notice thresholds, escalation level
- Damage claim record: evidence attachments, investigation state, resolution

## Interfaces

- Old code, kiosk surface: `api/transaction` accepts create, sub-transaction upsert, snapshot upload, transaction log reads and updates, payment log reads and updates, and invoice information capture.
- `api/sub-transaction` accepts snapshot upload, sub-transaction updates, and sub-transaction reads.
- Deposit, Collect, and Retrieve controllers exist in old kiosk code with every line commented out. Deposit routes cover recipient-email check, locker-available read, and transaction create. Collect routes cover login, confirm, skip, and rating. Retrieve routes cover get, confirm, and skip. Commented routes serve no requests in locker-hub lineage, snapshot 2025-06-15.
- Target LockSys flows map deposit to FR-026 and collect and retrieve flows to FR-027 pickup. Notifications for recipient alerts run through the notifications module.

## Acceptance criteria

### FR-025 Parcel pre-registration

- The sender pre-registers the parcel.
- Notify the recipient.
- Generate an assignment code.

### FR-026 Courier deposit workflow

- The courier scans a QR code or enters a code.
- Auto-assign a locker.
- The courier confirms the deposit.
- Notify the recipient.
- The hold period starts.

### FR-027 Customer pickup with QR or PIN

- Validate the credential.
- Open the locker.
- The customer confirms removal.
- Close the locker.
- Trigger a survey.

### FR-028 Overdue parcels

- Send notifications at configured thresholds.
- Apply escalation levels.
- Auto-return the parcel after 7 days.

### FR-029 Return-to-sender workflow

- Staff initiate the return to sender.
- Notify the courier.
- The courier returns the parcel.
- Log the audit event.

### FR-030 Damage claims

- The customer submits a claim.
- The customer attaches evidence.
- Run an investigation workflow.
- Track the resolution.

## Old-code behaviour

Transaction services record locker sessions on both surfaces. Transaction records hold email, mobile number, registration type, status, terminal link, and completion time. SubTransaction records hold per-locker actions inside a transaction. Snapshot uploads attach images to transactions and sub-transactions.
Deposit, Collect, and Retrieve controllers in the kiosk service carry no active code in locker-hub lineage, snapshot 2025-06-15, net8.0. Courier deposit entry and customer pickup entry routes serve no requests in that snapshot. Transaction create and sub-transaction flows stay active and carry the session record.
Lockerrental lineage, snapshot 2024-06-29, net6.0, holds Transaction controllers on kiosk and relacsys surfaces and a portal controller with rental and transaction history actions. Parcel-named controllers appear in no snapshot. Pre-registration, hold escalation, return, and claims rules in FR-025 to FR-030 stay target behaviours.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Transaction controller, SubTransaction controller, commented-out Deposit, Collect, and Retrieve controllers | Implemented for transaction routes. Deposit and pickup entry routes commented out |
| lockerrental lineage, snapshot 2024-06-29 | Transaction controllers, portal controller with transaction history | Implemented for routes, historical snapshot |

## Open decisions

- **Story link for FR-025.** The trace records no story for pre-registration. Story 5.1 and UC-5.1 cover pre-registration by title. Owner decision pending: record the link or accept the gap.
- **Hold timing.** The module plan sets a 72 hour default hold, notices at 24, 4, and 1 hour before expiry, and a 24 hour grace period. FR-028 sets auto-return after 7 days. Owner decision pending: govern hold, notice, and grace values, plus tenant override scope.
- **Plan scope past the FR set.** The module plan adds cold-chain monitoring, BOPIS click-and-collect, intake photo capture, and an immutable parcel custody chain. FR-025 to FR-030 state no cold-chain, BOPIS, photo, or custody rule.
- **Damage claim ownership.** The module plan puts insurance claims out of scope and assigns claims to carriers. FR-030 requires claim intake, evidence, investigation, and tracked resolution in this module. Owner decision pending: intake step or full investigation.
- **Survey step.** FR-027 triggers a survey after pickup. The module plan pickup story lists no survey step. Owner decision pending: keep or drop the survey trigger.
- **Courier channel.** The module plan puts real-time carrier API integration out of scope. FR-029 notifies the courier on return. Owner decision pending: name the courier notification channel.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-025 | FR-025 | Unit tests for the parcel lifecycle (#T500) cover pre-registration; the strategy scope lists parcel pre-registration in Section 1. |
| TH-FR-026 | FR-026 | Section 2.1 tests a successful deposit and rejects an invalid assignment code; integration tests cover the Assignment Engine (#T510). |
| TH-FR-027 | FR-027 | Section 2.2 tests QR pickup and PIN pickup; the end to end test covers multi-factor pickup (#T521). |
| TH-FR-028 | FR-028 | Section 2.3 tests overdue notification and escalation; unit tests cover hold period calculation (#T502) and overdue escalation (#T503). |
| TH-FR-029 | FR-029 | Section 2.3 tests auto return to sender after 7 days; the end to end test covers the RTS flow (#T522). |
| TH-FR-030 | FR-030 | The strategy scope lists damage claims in Section 1; unit tests for the parcel lifecycle (#T500) and the notification pipeline (#T511) carry the claim flow until a dedicated case exists. |
