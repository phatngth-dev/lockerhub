# Access credentials module

Module folder: `access-credentials`. Epic 4. Functional requirements FR-018 to FR-024. Stories 4.1 to 4.7.

## Purpose

This module validates locker access and governs credential lifecycle. The system validates PIN, QR, RFID and biometric credentials, enforces brute-force lockout and revocation, issues time limited guest credentials and revokes credentials immediately. The module plan states the multi-modal authentication problem in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 3. The module plan claims 14 credential types while the FR set and Epic 4 carry PIN, QR, RFID and biometric validation, so this file keeps the wider hardware claim in the contradictions section.

## Actors

| Actor | Named in |
|---|---|
| Tenant Admin (ACT-02) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 4 |
| End User (Customer) (ACT-04) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; the module PRD names a Customer/Member persona in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 4 |
| Courier (ACT-05) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; the module PRD names a Courier/Delivery persona in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 4 |
| Maintenance Technician (ACT-08) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; the module PRD names a Technician persona in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 4 |
| Staff Operator | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 4 only |
| Evidence Officer | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 4 only; the inventory names a Law Enforcement Officer (ACT-07) without assigning the module PRD label |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source path | Status |
|---|---|---|---|---|---|
| FR-018 | System must validate PIN-based access | Must | 4.1, 5.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-018.md` | Proposed |
| FR-019 | System must validate QR code access | Must | 4.2, 5.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-019.md` | Proposed |
| FR-020 | System must validate RFID access | Must | 4.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-020.md` | Proposed |
| FR-021 | System must validate biometric access | Should | 4.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-021.md` | Proposed |
| FR-022 | System must enforce brute-force protection | Must | 4.5, 5.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-022.md` | Proposed |
| FR-023 | System must support guest access with temporary credentials | Should | 4.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-023.md` | Proposed |
| FR-024 | System must revoke credentials immediately | Must | 4.6, 4.7 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-024.md` | Proposed |

## Use cases

| ID | Title | Source path |
|---|---|---|
| UC-4.1 | Implement 6-Digit PIN Validation | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.1.md` |
| UC-4.2 | Implement QR/JWT Token Validation | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.2.md` |
| UC-4.3 | Implement RFID Tag Validation | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.3.md` |
| UC-4.4 | Add Biometric Validation Support | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.4.md` |
| UC-4.5 | Implement Lockout After Failed Authentication Attempts | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.5.md` |
| UC-4.6 | Build Guest Pass Generation and Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.6.md` |
| UC-4.7 | Implement Instant Credential Invalidation | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.7.md` |

## Acceptance criteria

### FR-018

1. 6-digit PIN validation.
2. Returns within 200ms.
3. Access event logged.

### FR-019

1. JWT token validation.
2. Returns within 200ms.
3. Access event logged.

### FR-020

1. RFID tag validation.
2. Returns within 200ms.
3. Access event logged.

### FR-021

1. Biometric validation.
2. Returns within 500ms.
3. Access event logged.

### FR-022

1. 5 failures → 30-minute lockout.
2. 10 failures → permanent revocation.
3. Lockout alerts sent.
4. Counters reset on success.

### FR-023

1. Guest pass generation.
2. Time-limited access.
3. Host notification.
4. Access logging.

### FR-024

1. Credential invalidated instantly.
2. Active sessions terminated.
3. Revocation logged.
4. Cannot be reactivated.

## SSSS evidence

No SSSS evidence in scoped trees. The freeze manifest controller sections 6 to 9 in `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` contain no credential validation controller (no CredentialController row, and no PIN, QR or RFID controller row by name). This file therefore keeps every FR-018 to FR-024 status at Proposed. The manifest lists authentication controllers in the scoped trees, for example `AuthController` in `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/AuthController.cs` (lineage 2025-06-15, Implemented dated). This task did not read that code, so this file does not claim an authentication controller as evidence for PIN, QR, RFID or biometric validation behaviour.

## Ideals sources

- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/project-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/implementation-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/test-strategy.md`
- Story 4.1 Implement 6-Digit PIN Validation, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/4.1.pin-validation.story.md`
- Story 4.2 Implement QR/JWT Token Validation, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/4.2.qr-validation.story.md`
- Story 4.3 Implement RFID Tag Validation, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/4.3.rfid-validation.story.md`
- Story 4.4 Add Biometric Validation Support, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/4.4.biometric-validation.story.md`
- Story 4.5 Implement Lockout After Failed Authentication Attempts, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/4.5.brute-force-protection.story.md`
- Story 4.6 Build Guest Pass Generation and Management, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/4.6.guest-access.story.md`
- Story 4.7 Implement Instant Credential Invalidation, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/4.7.credential-revocation.story.md`
- Functional requirements FR-018 to FR-024 and use cases UC-4.1 to UC-4.7 under `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/`.

## Contradictions and open questions

- Credential type count. Position A: the module PRD requires 14 credential types covering PIN, QR JWT, NFC, RFID UHF Gen2, BLE 5.2, OSDP v2, Biometric, Building Card Unification, Mobile HID, Apple HomeKey, Google SmartTap and TOTP, plus ATECC608B secure element integration (F-AC-001 and F-AC-040 to F-AC-043) in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 6. Position B: FR-018 to FR-024 cover PIN, QR, RFID and biometric validation only, and Epic 4 carries seven matching stories. Open question: which owner and requirement set govern the remaining hardware credential types?
- PIN reuse. Position A: the module PRD story US-1 invalidates a PIN after successful use as a single-use credential (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 5). Position B: FR-018 acceptance criteria require validation, a 200ms response and logging, with no single-use rule, and the test strategy valid PIN case asserts grant and logging with no invalidation step (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/test-strategy.md` Section 2.1). Open question: does a successful PIN validation consume the PIN?
- Multi-factor scope. Position A: the module PRD puts multi-factor authentication out of scope and allows a single factor per access event (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` Section 8). Position B: the same PRD persona table assigns an Evidence Officer a biometric plus dual-officer authentication need (Section 4). Open question: does evidence access require a second factor despite the single-factor rule?
- Biometric template storage. Position A: the module PRD puts biometric template storage on hardware readers and outside the LockSys database (Section 8). Position B: FR-021 requires biometric validation returning within 500ms with access logging and states no template location (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-021.md`). Open question: does the platform store templates, or does a reader return only a match result?
- C-01 implementation existence. Position A: the v2 SRS states that no requirement is evidenced as implemented or tested (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md`). Position B: SSSS code exists in four dated trees listed in `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` Sections 6 to 9. This file found no credential controller row, so FR-018 to FR-024 stay Proposed.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-018 | FR-018 | Submit a valid 6-digit PIN and assert grant within 200ms with a logged event, then submit an invalid PIN and assert denial with a recorded failure (test-strategy Section 2.1). |
| TH-FR-019 | FR-019 | Scan a QR credential, assert JWT validation within 200ms and a logged access event, covering rejection of an expired or invalid token (test-strategy Section 3, T301). |
| TH-FR-020 | FR-020 | Present a valid RFID tag and assert validation within 200ms with a logged event, then present an unknown tag and assert denial (test-strategy Sections 1 and 3, T310). |
| TH-FR-021 | FR-021 | Present a biometric credential and assert validation within the 500ms biometric budget with a logged event (test-strategy Section 1). |
| TH-FR-022 | FR-022 | Fail four times, assert lockout at the fifth failure for 30 minutes with an alert, assert permanent revocation at ten cumulative failures and assert counter reset on success (test-strategy Section 2.2). |
| TH-FR-023 | FR-023 | Generate a guest pass with a configured expiry, assert time limited access scoped to one locker and assert host notification plus access logging (test-strategy Section 3, T303; module PRD F-AC-031). |
| TH-FR-024 | FR-024 | Revoke an active credential and assert immediate invalidation, session termination, revocation logging and no reactivation path (test-strategy Section 2.3). |
