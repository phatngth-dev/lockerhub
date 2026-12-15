# Assignment engine module

Module folder: `assignment-engine`. Epic 3. Functional requirements FR-012 to FR-017. Stories 3.1 to 3.6.

## Purpose

This module allocates a locker to an item without manual selection. The system matches parcel size to locker size, checks charging and maintenance state, matches security level for evidence, reserves lockers for subscriptions, assigns lockers for a limited day-use period and supports a manual override with audit logging. The module plan states the allocation problem in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` Section 3. The module plan claims 14 or more assignment modes while the FR set and Epic 3 carry six modes, so this file keeps the wider claim in the contradictions section.

## Actors

| Actor | Named in |
|---|---|
| Tenant Admin (ACT-02) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` Section 4 |
| Site Manager (ACT-03) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` Section 4 |
| End User (Customer) (ACT-04) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; the module PRD names a Customer/Member persona in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` Section 4 |
| Courier (ACT-05) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` Section 5, US-1 |
| IT Admin (ACT-06) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` Section 5, US-2 |
| Staff Operator | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` Section 4 only |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source path | Status |
|---|---|---|---|---|---|
| FR-012 | System must auto-assign lockers based on parcel size | Must | 3.1, 5.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-012.md` | Proposed |
| FR-013 | System must assign lockers with charging awareness for IT assets | Must | 3.2, 6.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-013.md` | Proposed |
| FR-014 | System must assign lockers based on security level for evidence | Must | 3.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-014.md` | Proposed |
| FR-015 | System must support subscription-based locker assignment | Should | 3.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-015.md` | Proposed |
| FR-016 | System must support day-use locker assignment | Should | 3.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-016.md` | Proposed |
| FR-017 | System must support manual override of automated assignments | Must | 3.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-017.md` | Proposed |

## Use cases

| ID | Title | Source path |
|---|---|---|
| UC-3.1 | Size-Based Locker Assignment | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.1.md` |
| UC-3.2 | Charging-Aware Assignment for IT Assets | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.2.md` |
| UC-3.3 | Security-Level Assignment for Evidence | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.3.md` |
| UC-3.4 | Subscription-Based Locker Reservation | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.4.md` |
| UC-3.5 | Day-Use Time-Limited Assignment | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.5.md` |
| UC-3.6 | Manual Override with Audit Logging | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.6.md` |

## Acceptance criteria

### FR-012

1. Finds lockers with size >= parcel.
2. Prioritizes closest zone.
3. Returns assignment within 500ms.
4. Records audit event.

### FR-013

1. Checks battery level >=80%.
2. Excludes maintenance lockers.
3. Assigns charging-capable lockers.

### FR-014

1. Matches evidence security requirements.
2. Enforces access controls.
3. Logs chain of custody.

### FR-015

1. Reserves lockers for subscribers.
2. Manages subscription periods.
3. Handles renewals.

### FR-016

1. Time-limited assignments.
2. Auto-release on expiry.
3. Usage tracking.

### FR-017

1. Releases original assignment.
2. Creates new assignment with reason.
3. Logs both assignments.
4. Notifies affected users.

## SSSS evidence

The freeze manifest controller sections in `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` list dated locker controllers in the scoped trees. Each row below supports Implemented at its own lineage date only. No row supports a claim about current behaviour.

| SSSS path | Lineage date | Status |
|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LockerController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LockerSizeController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/DepositController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/LockerController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/LockerSizeController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/LockerController.cs` | 2024-06-29 | Implemented (dated 2024-06-29) |

Controller presence does not prove the FR-012 to FR-017 allocation rules. This task did not read the controller code, so the FR rows stay Proposed and the controllers stay recorded as dated evidence for later code mapping.

## Ideals sources

- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/project-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/implementation-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/test-strategy.md`
- Story 3.1 Size-Based Locker Assignment, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/3.1.size-based-assign.story.md`
- Story 3.2 Charging-Aware Assignment for IT Assets, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/3.2.charging-assign.story.md`
- Story 3.3 Security-Level Assignment for Evidence, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/3.3.security-assign.story.md`
- Story 3.4 Subscription-Based Locker Reservation, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/3.4.subscription-assign.story.md`
- Story 3.5 Day-Use Time-Limited Assignment, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/3.5.day-use-assign.story.md`
- Story 3.6 Manual Override with Audit Logging, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/3.6.manual-override.story.md`
- Functional requirements FR-012 to FR-017 and use cases UC-3.1 to UC-3.6 under `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/`.

## Contradictions and open questions

- Assignment mode count. Position A: the module PRD requires 14 or more assignment modes and lists DayUse, Subscription, ParcelDelivery, ItAssetCheckout, EvidenceStorage, KeyCheckout, EventBased, DedicatedAllocation and RetailClickCollect among others (F-AE-001) in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` Section 6. Position B: FR-012 to FR-017 cover six modes and Epic 3 carries six stories (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-012.md` to `FR-017.md`; `ideals/ReSys.AnyLock/bmad-output/stories/3.1.size-based-assign.story.md` to `3.6.manual-override.story.md`). Open question: which modes beyond the six carry requirements in this module, and which module owns each remaining mode?
- Policy and optimization scope. Position A: the module PRD requires a policy engine with priority resolution, wear balancing, fragmentation minimization and learnable size preferences (F-AE-013, F-AE-030 to F-AE-033, F-AE-040 to F-AE-043) in the same Section 6. Position B: FR-012 to FR-017 state no policy priority rule, no wear balancing rule and no learning rule. Open question: does a later requirement set add policy and optimization rules, or does the module PRD overstate this module?
- Charging check object. Position A: the module PRD story US-2 searches for lockers with device battery at or above 80% and excludes lockers with devices in a charging cycle (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` Section 5). Position B: the test strategy rejects assignment when battery level is below 80% and returns a device not fully charged message (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/test-strategy.md` Section 2.2), which reads as a check on the requesting device. FR-013 states only a battery level check at or above 80%. Open question: which battery does the engine check, the requesting asset battery or the battery of a device already in a candidate locker?
- Manual override limits. Position A: the module PRD requires that manual overrides do not violate policy constraints such as security level (F-AE-053). Position B: FR-017 requires release, reasons, logging and notification and states no policy constraint. Open question: may an operator override a security level assignment, or does policy block the override?
- C-09 duplicate SSSS lineages. Position A: `locker-rental-apis` at lineage 2025-06-15 shares 446 relative paths with `lockerrental` at lineage 2024-06-29 (`SSSS/Intern/June-15-2025/locker-rental-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`). Position B: `locker-hub-apis` at lineage 2025-06-15 shares 480 relative paths with `api-server-locker-hub` at lineage 2025-03-24 (`SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/Mar-24-2025/api-server-locker-hub/`). Both positions stay recorded in `docs/05-projects/locksys/10-maintenance/contradiction-log.md` C-09. Open question: which tree and date form the canonical predecessor for assignment mapping?
- C-01 implementation existence. Position A: the v2 SRS states that no requirement is evidenced as implemented or tested (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md`). Position B: dated locker controllers exist in SSSS trees as listed in the SSSS evidence section. This file keeps FR-012 to FR-017 at Proposed until code mapping proves each allocation rule.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-012 | FR-012 | Submit a 30x20x15 cm parcel, assert assignment to a Medium or larger locker within 500ms, then repeat with no suitable locker and assert a no available locker outcome (test-strategy Section 2.1). |
| TH-FR-013 | FR-013 | Request an IT asset checkout below 80% battery and assert rejection, then place a candidate locker in maintenance and assert exclusion (test-strategy Section 2.2). |
| TH-FR-014 | FR-014 | Submit an evidence assignment request through the policy evaluator and assert security level matching, access control enforcement and custody logging (test-strategy Sections 1 and 3, T202). |
| TH-FR-015 | FR-015 | Reserve a locker for a subscriber for a subscription period and assert renewal handling without a conflicting assignment (test-strategy Sections 1 and 3, T202). |
| TH-FR-016 | FR-016 | Create a day-use assignment, advance time past expiry and assert automatic release with usage tracking recorded (test-strategy Sections 1 and 3, T210). |
| TH-FR-017 | FR-017 | Override an automated assignment with a reason, then assert original release, new assignment, dual logging and user notification (test-strategy Section 3, T211). |
