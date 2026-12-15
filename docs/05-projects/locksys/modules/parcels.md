# Parcels module

LockSys module file for Parcel Delivery and Pickup. Epic 5 carries stories 5.1 to 5.6. Functional requirements FR-025 to FR-030 come from the v2 functional set. The module plan lives in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/`. Status words follow the project vocabulary: `Proposed` means an ideals source states the requirement and no implementation evidence supports it yet. `Implemented` with a date means the freeze manifest records the SSSS file in a dated tree. Presence claims nothing about verified behaviour.

## Purpose

The parcels module runs the end to end parcel lifecycle in smart lockers. A sender pre-registers a parcel. A courier deposits the parcel in an assigned locker. A customer picks the parcel up with a QR code or PIN. The system manages overdue parcels, returns parcels to the sender, and handles damage claims. The module PRD states the goal in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/prd.md` Section 3: operators need efficient intake, tracking, and pickup so they avoid lost items, missed pickups, and revenue loss from expired hold periods. The project plan repeats the scope in `parcels/project-plan.md` Section 1: pre-registration, size based assignment, courier deposit, multi-factor pickup, and exception handling for overdue parcels, returns, and damage claims.

## Actors

The module PRD names five personas in Section 4 of `parcels/prd.md`. The table restates each persona and the need the PRD assigns to it.

| Actor | Role in the module | Key need stated in the PRD |
|---|---|---|
| Courier / Delivery | External delivery personnel | Fast barcode scanning, locker assignment, photo confirmation |
| Customer / Member | End user picking up parcels | Quick pickup, access code validation, notifications |
| Staff Operator | Daily operations staff | Parcel intake and release, access override, issue reporting |
| Site Manager | On-site operational manager | Occupancy dashboard, overdue parcel management, returns processing |
| Tenant Admin | Organization administrator | Hold period policies, cold-chain configuration, BOPIS settings |

## Restated requirements

The table restates FR-025 to FR-030 from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`. Each row names the v2 functional file that owns the statement. FR-026 and FR-027 carry status `Implemented (2025-06-15)` because the freeze manifest records matching kiosk controllers in the June 15 2025 tree. All other rows stay `Proposed`.

| ID | Statement | Priority | Story | Ideals source (v2 functional FR path) | Status |
|---|---|---|---|---|---|
| FR-025 | The system must support parcel pre-registration. | Must | none | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-025.md` | Proposed |
| FR-026 | The system must support the courier deposit workflow. | Must | 5.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-026.md` | Implemented (2025-06-15) |
| FR-027 | The system must support customer pickup with QR or PIN. | Must | 5.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-027.md` | Implemented (2025-06-15) |
| FR-028 | The system must manage overdue parcels. | Must | 5.1, 5.2, 5.4, 5.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-028.md` | Proposed |
| FR-029 | The system must support the return-to-sender workflow. | Should | 5.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-029.md` | Proposed |
| FR-030 | The system must support damage claims. | Should | 5.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-030.md` | Proposed |

FR-025 cites no story in the v2 trace. Story 5.1 covers parcel pre-registration and the Contradictions section records the gap.

## Use cases

The v2 use case set derives one use case per BMAD story. Each file in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/` states planning intent only and marks the lifecycle status as backlog.

| Use case | Title | Primary actor | Story |
|---|---|---|---|
| UC-5.1 | Parcel Pre-Registration | Sender (Courier or Platform Admin) | 5.1 |
| UC-5.2 | Courier Deposit Workflow | Courier | 5.2 |
| UC-5.3 | Customer Pickup with QR/PIN | Customer (End User) | 5.3 |
| UC-5.4 | Overdue Management | Platform Admin or Facility Manager | 5.4 |
| UC-5.5 | Return-to-Sender Workflow | Platform Admin or Facility Manager | 5.5 |
| UC-5.6 | Damage Claims | Customer (End User) | 5.6 |

## Acceptance criteria

The extract in `fr-statements.md` lists the acceptance criteria per FR. The subsections restate each list in full.

### FR-025 Parcel pre-registration

1. The sender pre-registers the parcel.
2. The system notifies the recipient.
3. The system generates an assignment code.

### FR-026 Courier deposit workflow

1. The courier scans a QR code or enters a code.
2. The system auto-assigns a locker.
3. The courier confirms the deposit.
4. The system notifies the recipient.
5. The hold period starts.

### FR-027 Customer pickup with QR or PIN

1. The system validates the credential.
2. The system opens the locker.
3. The customer confirms removal.
4. The system closes the locker.
5. The system triggers a survey.

### FR-028 Overdue parcels

1. The system sends notifications at configured thresholds.
2. The system applies escalation levels.
3. The system auto-returns the parcel after 7 days.

### FR-029 Return-to-sender workflow

1. Staff initiate the return to sender.
2. The system notifies the courier.
3. The courier returns the parcel.
4. The system logs the audit event.

### FR-030 Damage claims

1. The customer submits a claim.
2. The customer attaches evidence.
3. The system runs an investigation workflow.
4. The system tracks the resolution.

## SSSS evidence

The freeze manifest search found no controller with Parcel in its name in the four scoped trees. The manifest does record kiosk controllers with deposit, retrieve, and collect names in two locker-hub lineages. The table cites each path with its lineage date and the manifest status `Implemented`.

| SSSS path | Lineage date | Status | Relates to |
|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/DepositController.cs` | 2025-06-15 (folder name) | Implemented (2025-06-15) | FR-026 courier deposit |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/RetrieveController.cs` | 2025-06-15 (folder name) | Implemented (2025-06-15) | FR-027 customer pickup |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/CollectController.cs` | 2025-06-15 (folder name) | Implemented (2025-06-15) | FR-027 customer pickup |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/DepositController.cs` | 2025-03-24 (folder name) | Implemented (2025-03-24) | FR-026 courier deposit, earlier snapshot |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/RetrieveController.cs` | 2025-03-24 (folder name) | Implemented (2025-03-24) | FR-027 customer pickup, earlier snapshot |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/CollectController.cs` | 2025-03-24 (folder name) | Implemented (2025-03-24) | FR-027 customer pickup, earlier snapshot |

The June 2025 snapshot supports current behaviour claims. The March 2025 snapshot supports historical statements only. Package and PackageBase controllers also appear in the scoped trees. Those controllers sit in rental and Relacsys services and name subscription packages. This file does not treat them as parcel evidence without a confirmed mapping.

## Ideals sources

- Module PRD: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/prd.md` (freeze manifest status Verified, modified 2026-08-29)
- Project plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/project-plan.md`
- Implementation plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/implementation-plan.md`
- Test strategy: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/test-strategy.md`
- V2 functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-025.md` to `FR-030.md`
- V2 use cases: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.1.md` to `UC-5.6.md`
- BMAD stories: 5.1 Parcel Pre-Registration (backlog, `5.1.parcel-preregister.story.md`); 5.2 Courier Deposit Workflow (backlog, `5.2.courier-deposit.story.md`); 5.3 Customer Pickup with QR/PIN (backlog, `5.3.customer-pickup.story.md`); 5.4 Overdue Management (backlog, `5.4.overdue-management.story.md`); 5.5 Return-to-Sender Workflow (backlog, `5.5.return-to-sender.story.md`); 5.6 Damage Claims (backlog, `5.6.damage-claims.story.md`), all under `ideals/ReSys.AnyLock/bmad-output/stories/`

## Contradictions and open questions

- FR-025 cites no story in the v2 trace, yet story 5.1 and use case UC-5.1 cover pre-registration. The trace needs an explicit link or an accepted gap note. Status: Contradictory until the owner records the link.
- The module PRD adds cold-chain monitoring (F-PD-030 to F-PD-033), BOPIS click-and-collect (F-PD-040 to F-PD-042), photo capture at intake, and an immutable parcel chain-of-custody (F-PD-001 to F-PD-053). None of FR-025 to FR-030 states those behaviours. Open question: do cold-chain and BOPIS belong to this module in the new set, or do they move to a later epic?
- Hold timing conflicts across sources. The module PRD sets a default 72 hour hold, reminders at 24, 4, and 1 hour before expiry, and a 24 hour grace period before return (F-PD-020 to F-PD-023). FR-028 sets auto-return after 7 days. The test strategy checks auto-return at overdue greater than 7 days. Open question: which hold, reminder, and grace values govern, and does a tenant override change them?
- The module PRD lists insurance claims as out of scope and assigns them to carriers (Section 8). FR-030 requires damage claims with evidence attachment, investigation, and tracked resolution. Open question: does the module own damage claim intake only, or does it own the full investigation workflow?
- FR-027 acceptance criterion 5 triggers a survey after pickup. The module PRD story US-2 acceptance criteria do not mention a survey. Open question: does the new set keep the survey step?
- The module PRD lists real-time carrier API integration as out of scope. FR-029 notifies the courier and returns the parcel. Open question: which carrier notification channel satisfies FR-029 without a carrier API?

## Test hooks

Each hook traces one FR to the module test strategy in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/test-strategy.md`.

| Hook | FR | Test hook from the test strategy |
|---|---|---|
| TH-FR-025 | FR-025 | Unit tests for the parcel lifecycle (#T500) cover pre-registration; the strategy scope lists parcel pre-registration in Section 1. |
| TH-FR-026 | FR-026 | Section 2.1 tests a successful deposit and rejects an invalid assignment code; integration tests cover the Assignment Engine (#T510). |
| TH-FR-027 | FR-027 | Section 2.2 tests QR pickup and PIN pickup; the end to end test covers multi-factor pickup (#T521). |
| TH-FR-028 | FR-028 | Section 2.3 tests overdue notification and escalation; unit tests cover hold period calculation (#T502) and overdue escalation (#T503). |
| TH-FR-029 | FR-029 | Section 2.3 tests auto return to sender after 7 days; the end to end test covers the RTS flow (#T522). |
| TH-FR-030 | FR-030 | The strategy scope lists damage claims in Section 1; unit tests for the parcel lifecycle (#T500) and the notification pipeline (#T511) carry the claim flow until a dedicated case exists. |
