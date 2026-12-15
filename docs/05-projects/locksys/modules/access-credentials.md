# Access and Credentials module

Epic and requirements anchor: Epic 4, FR-018, FR-019, FR-020, FR-021, FR-022, FR-023, FR-024, stories 4.1 to 4.7.

> Provenance: Writers pinned the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

End User presents a credential at a kiosk or reader, and the access module validates the credential and logs the event. PIN validation takes a 6-digit PIN and answers inside 200 ms (Proposed target). QR validation checks a JWT-bearing code inside 200 ms (Proposed target). RFID tag validation answers inside 200 ms (Proposed target, Section 2 boundary). Biometric validation answers inside 500 ms. Brute-force protection counts failures: 5 failures lock the account for 30 minutes, 10 failures revoke the credential, lockout alerts go out, and success resets counters. Guest passes carry a time window, notify the host, and write access logs. Revocation ends the credential and active sessions at once, logs the event, and blocks reactivation.


## Actors

| Actor | Role in this module |
|---|---|
| Tenant Admin (ACT-02) | Owns credential policy and revocation |
| End User (Customer) (ACT-04) | Presents PIN, QR, RFID, and biometric credentials |
| Courier (ACT-05) | Presents credentials at deposit and pickup |
| Maintenance Technician (ACT-08) | Uses staff credentials for service access |
| Staff Operator | Issues guest passes and handles lockouts |
| Evidence Officer | Presents biometric credentials for evidence access |

## Responsibilities

- PIN validation (6 digits, 200 ms target, event log)
- QR and JWT validation (200 ms target, event log)
- RFID tag validation (200 ms target, event log)
- Biometric validation (500 ms target, event log)
- Brute-force protection: 5 failures lock for 30 minutes, 10 failures revoke, alerts, counter reset on success
- Guest passes with time limits, host notification, access logging
- Instant revocation with session termination and reactivation block

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-018 | System must validate PIN-based access | Must | 4.1, 5.3 | Proposed |
| FR-019 | System must validate QR code access | Must | 4.2, 5.3 | Proposed |
| FR-020 | System must validate RFID access | Must | 4.3 | Proposed |
| FR-021 | System must validate biometric access | Should | 4.4 | Proposed |
| FR-022 | System must enforce brute-force protection | Must | 4.5, 5.3 | Proposed |
| FR-023 | System must support guest access with temporary credentials | Should | 4.6 | Proposed |
| FR-024 | System must revoke credentials at once | Must | 4.6, 4.7 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-4.1 | Implement 6-Digit PIN Validation |
| UC-4.2 | Implement QR/JWT Token Validation |
| UC-4.3 | Implement RFID Tag Validation |
| UC-4.4 | Add Biometric Validation Support |
| UC-4.5 | Implement Lockout After Failed Authentication Attempts |
| UC-4.6 | Build Guest Pass Generation and Management |
| UC-4.7 | Implement Instant Credential Invalidation |

## Key flows

1. End User enters a 6-digit PIN. You validate inside 200 ms, grant or deny, and log the access event (FR-018, story 4.1).
2. Courier scans a QR code. You validate the JWT inside 200 ms and log the event (FR-019, story 4.2).
3. End User taps an RFID tag. You validate inside 200 ms and log the event (FR-020, story 4.3).
4. Evidence Officer presents a biometric sample. You validate inside 500 ms and log the event (FR-021, story 4.4).
5. Attacker repeats failures. At 5 failures you lock the account for 30 minutes and alert staff. At 10 failures you revoke the credential. Success resets the counter (FR-022, story 4.5).
6. Staff Operator issues a guest pass with an expiry window. You notify the host and log guest access (FR-023, story 4.6).
7. Tenant Admin revokes a credential. You end the credential and sessions at once, log revocation, and block reactivation (FR-024, story 4.7).

## Data

- Credential record: type (PIN, QR, RFID, biometric), subject, expiry, status, failure count
- Guest pass record: guest, host, window start and end, status
- Access event log: credential, result, timestamp, terminal
- Face info record for biometric enrollment in old code
- Lockout state: locked until timestamp, revocation flag

## Interfaces

- Old code, kiosk surface: `api/auth` accepts terminal-login, admin-login, staff-login, and service-open-locker. Terminal and staff door access runs there.
- Old code, kiosk surface: `api/consumer` accepts face image upload and face info reads and updates. Biometric enrollment data lives there.
- Old code, relacsys surface: `api/auth` accepts login, refresh-token, logout, token-reset-pass, set-pass, and password policy reads.
- Header auth in old code: the APIAuthenKey filter reads header names on protected actions. JwtMiddleware reads api_token and user_token headers and attaches the caller to context. Relacsys actions carry permission attributes.
- Target LockSys operations add PIN, QR, RFID, and biometric validation endpoints with the FR-022 lockout counters (FR-018 to FR-024). No credential-validation controller by name appears in locker-hub lineage, snapshot 2025-06-15.

## Acceptance criteria

### FR-018

- 6-digit PIN validation.
- Return within 200ms.
- Log access event.

### FR-019

- JWT token validation.
- Return within 200ms.
- Log access event.

### FR-020

- RFID tag validation.
- Return within 200ms.
- Log access event.

### FR-021

- Biometric validation.
- Return within 500ms.
- Log access event.

### FR-022

- 5 failures → 30-minute lockout.
- 10 failures → permanent revocation.
- Lockout alerts sent.
- Counter reset on success.

### FR-023

- Guest pass generation.
- Time-limited access.
- Host notification.
- Access logging.

### FR-024

- Credential ends at revocation.
- Active sessions terminated.
- Revocation logged.
- Block reactivation.

## Old-code behaviour

Auth services back terminal, admin, and staff logins on the kiosk surface and operator logins on the relacsys surface. JWT services issue and decrypt tokens for user and terminal callers.
Consumer routes upload face images and serve face info records. FaceInfo records sit beside User records in the entity set.
Commented-out Collect code in the kiosk service holds a login action for pickup. The code serves no requests in locker-hub lineage, snapshot 2025-06-15, net8.0. PIN, QR, and RFID validation flows in FR-018 to FR-020 have no named controller in that snapshot or in lockerrental lineage, snapshot 2024-06-29, net6.0. Lockout counters, guest passes, and revocation rules stay target behaviours.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Auth controllers (kiosk and relacsys), Consumer controller (face image and info), JWT and header-auth helpers | Implemented for routes. PIN, QR, RFID, biometric rules unproven |
| lockerrental lineage, snapshot 2024-06-29 | Auth controllers in kiosk and relacsys sets | Implemented for routes, historical snapshot |

## Open decisions

- **Credential type count.** The module plan requires 14 credential types: PIN, QR JWT, NFC, RFID UHF Gen2, BLE 5.2, OSDP v2, biometric, building card unification, mobile HID, Apple HomeKey, Google SmartTap, and TOTP, plus secure element integration. FR-018 to FR-024 cover PIN, QR, RFID, and biometric. Remaining types need owners and requirements.
- **PIN reuse.** The module plan treats a PIN as single-use: success consumes the PIN. FR-018 requires validation, a 200 ms answer, and logging, with no consumption rule. Owner decision pending: consume the PIN on success or keep reuse.
- **Factor count.** The module plan puts multi-factor authentication out of scope and allows one factor per access event. The same plan assigns Evidence Officer a biometric plus dual-officer need. Owner decision pending: exempt evidence access from the single-factor rule or drop the dual-officer need.
- **Biometric template storage.** The module plan stores biometric templates on hardware readers, outside the LockSys database. FR-021 requires validation with no storage rule. Owner decision pending: state template storage in requirements.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-018 | FR-018 | Submit a valid 6-digit PIN and assert grant within 200ms with a logged event, then submit an invalid PIN and assert denial with a recorded failure. |
| TH-FR-019 | FR-019 | Scan a QR credential, assert JWT validation within 200ms and a logged access event, covering rejection of an expired or invalid token. |
| TH-FR-020 | FR-020 | Present a valid RFID tag and assert validation within 200ms with a logged event, then present an unknown tag and assert denial. |
| TH-FR-021 | FR-021 | Present a biometric credential and assert validation within the 500ms biometric budget with a logged event. |
| TH-FR-022 | FR-022 | Fail four times, assert lockout at the fifth failure for 30 minutes with an alert, assert permanent revocation at ten cumulative failures and assert counter reset on success. |
| TH-FR-023 | FR-023 | Generate a guest pass with a configured expiry, assert time limited access scoped to one locker and assert host notification plus access logging. |
| TH-FR-024 | FR-024 | Revoke an active credential and assert immediate invalidation, session termination, revocation logging and no reactivation path. |
