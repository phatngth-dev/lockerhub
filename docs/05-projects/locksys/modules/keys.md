# Keys module

LockSys module file for Key Management. Epic 8 carries stories 8.1 to 8.6. Functional requirements FR-043 to FR-048 come from the v2 functional set. The module plan lives in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/`. Every requirement in this file carries status `Proposed`: ideals sources state each requirement and the freeze manifest search found no physical key controller in the scoped SSSS trees. API key management under story 14.2 and FR-080 belongs to the integrations module and describes credential keys, not physical keys. This file never conflates the two domains.

## Purpose

The keys module tracks physical keys through registration, checkout, return, scheduled access, bulk checkout, and real-time location tracking. A facilities manager registers each key with an RFID tag. A staff member checks out a key under authorization and schedule rules. The staff member returns the key and the system clears the assignment. The system tracks key location through RFID detection and shows the inventory on a dashboard. The module PRD states the problem in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/prd.md` Section 3: manual key handling causes loss, unauthorized duplication, and compliance gaps, and missing keys force expensive lock replacement. The project plan scopes the work in `keys/project-plan.md` Section 1: RFID integration, access scheduling, bulk checkout, and key tracking.

## Actors

The module PRD names four personas in Section 4 of `keys/prd.md`. The table restates each persona and the need the PRD assigns to it.

| Actor | Role in the module | Key need stated in the PRD |
|---|---|---|
| Facilities Manager | Key custodian | Key inventory, checkout and return tracking, security enforcement |
| Employee | Key end user | Quick checkout, reliable access, clear return process |
| Security Officer | Security oversight | Security level enforcement, missing key escalation, audit logs |
| Site Manager | Operational oversight | Key availability dashboard, maintenance coordination |

## Restated requirements

The table restates FR-043 to FR-048 from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`. Each row names the v2 functional file that owns the statement. All rows carry status `Proposed`.

| ID | Statement | Priority | Story | Ideals source (v2 functional FR path) | Status |
|---|---|---|---|---|---|
| FR-043 | The system must register keys with RFID tags. | Must | none | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-043.md` | Proposed |
| FR-044 | The system must support key checkout. | Must | 8.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-044.md` | Proposed |
| FR-045 | The system must support key return. | Must | 8.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-045.md` | Proposed |
| FR-046 | The system must enforce access scheduling. | Must | 8.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-046.md` | Proposed |
| FR-047 | The system must support bulk key checkout. | Should | 8.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-047.md` | Proposed |
| FR-048 | The system must track key location in real time. | Should | 8.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-048.md` | Proposed |

FR-043 cites no story in the v2 trace. Story 8.1 covers key registration and the Contradictions section records the gap.

## Use cases

The v2 use case set derives one use case per BMAD story. Each file in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/` states planning intent only and marks the lifecycle status as backlog.

| Use case | Title | Primary actor | Story |
|---|---|---|---|
| UC-8.1 | Key Registration with RFID Association | Facility Manager | 8.1 |
| UC-8.2 | Key Checkout Workflow | Staff Member | 8.2 |
| UC-8.3 | Key Return Workflow | Staff Member | 8.3 |
| UC-8.4 | Time-Based Access Scheduling | Facility Manager | 8.4 |
| UC-8.5 | Bulk Key Checkout | Facility Manager | 8.5 |
| UC-8.6 | Real-Time Key Location Tracking | Security Manager | 8.6 |

## Acceptance criteria

The extract in `fr-statements.md` lists the acceptance criteria per FR. The subsections restate each list in full.

### FR-043 Key registration with RFID tags

1. The system creates, reads, updates, and deletes key records.
2. The system associates an RFID tag with each key.
3. The system records the key type.
4. The system tracks key location.

### FR-044 Key checkout

1. The system validates authorization.
2. The system assigns the key.
3. The system records the checkout.
4. The hold period starts.

### FR-045 Key return

1. The system validates the return.
2. The system updates key status.
3. The system releases the assignment.
4. The system logs the return.

### FR-046 Access scheduling

1. The system applies schedule rules.
2. The system denies out-of-schedule access.
3. The system supports emergency override.
4. The system logs the audit event.

### FR-047 Bulk key checkout

1. The supervisor selects multiple keys.
2. The system completes one transaction.
3. The system applies individual hold periods.
4. The system sends bulk notifications.

### FR-048 Real-time key location tracking

1. The system detects keys through RFID.
2. The system updates key location.
3. The system integrates location into the dashboard.
4. The system tracks location history.

## SSSS evidence

The freeze manifest search found no controller with Key in its name in the four scoped trees (`locker-hub-apis`, `lockerrental`, `api-server-locker-hub`, `locker-rental-apis`). No SSSS evidence supports any FR in this module, so every row keeps status `Proposed`. Webhook and API key surfaces in the scoped trees belong to integrations functionality and do not evidence physical key management.

Open question: does any SSSS tree outside the scoped lineages hold RFID key cabinet code, or does the new set build the module fresh from the ideals plan?

## Ideals sources

- Module PRD: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/prd.md` (freeze manifest status Verified, modified 2026-08-29)
- Project plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/project-plan.md`
- Implementation plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/implementation-plan.md`
- Test strategy: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/test-strategy.md`
- V2 functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-043.md` to `FR-048.md`
- V2 use cases: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.1.md` to `UC-8.6.md`
- BMAD stories: 8.1 Key Registration with RFID Association (backlog, `8.1.key-registration.story.md`); 8.2 Key Checkout Workflow (backlog, `8.2.key-checkout.story.md`); 8.3 Key Return Workflow (backlog, `8.3.key-return.story.md`); 8.4 Time-Based Access Scheduling (backlog, `8.4.access-scheduling.story.md`); 8.5 Bulk Key Checkout (backlog, `8.5.bulk-checkout.story.md`); 8.6 Real-Time Key Location Tracking (backlog, `8.6.key-tracking.story.md`), all under `ideals/ReSys.AnyLock/bmad-output/stories/`

## Contradictions and open questions

- FR-043 cites no story in the v2 trace, yet story 8.1 and use case UC-8.1 cover key registration. The trace needs an explicit link or an accepted gap note. Status: Contradictory until the owner records the link.
- The module PRD defines four security levels with escalating authentication (F-KM-020 to F-KM-023), dual-officer authorization for Critical keys (F-KM-012), and a missing key escalation timeline at 2, 4, 8, and 24 hours (F-KM-030 to F-KM-033). FR-043 to FR-048 state none of those behaviours. FR-046 covers scheduling and an emergency override without defining either. Open question: do security levels, dual-officer checkout, and missing key escalation enter the new module scope, and which FR owns each behaviour?
- RFID detection latency conflicts. The module PRD non-functional requirement NFR-KM-002 allows 200 ms. The project plan and the test strategy require detection under 100 ms. Open question: which bound acceptance testing uses.
- The module PRD audits keys for 7 years (NFR-KM-005). The evidence module retains evidence indefinitely under one source and 7 years under another. Open question: do key audit logs share the evidence retention decision, or does each module keep its own period?
- Bulk checkout notifications differ by source. FR-047 sends bulk notifications to assignees. The module PRD treats bulk checkout as a supervisor action on the inventory dashboard (US-5, F-KM-040 to F-KM-043) and test strategy Section 2.2 notifies all assignees. Open question: who receives bulk checkout notifications, the supervisor, each assignee, or both?
- Naming collision: API keys (FR-080, story 14.2) and physical keys share the word key. This file covers physical keys only. Open question: does the new set rename one domain in user-facing text to stop readers conflating them?

## Test hooks

Each hook traces one FR to the module test strategy in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/test-strategy.md`.

| Hook | FR | Test hook from the test strategy |
|---|---|---|
| TH-FR-043 | FR-043 | Unit tests for key CRUD (#T800) cover registration; the strategy scope lists key registration in Section 1. |
| TH-FR-044 | FR-044 | Section 2.1 tests single key checkout and records the checkout event with the hold period start. |
| TH-FR-045 | FR-045 | The end to end test covers the complete key lifecycle (#T820); the strategy scope lists the checkout and return workflow in Section 1. |
| TH-FR-046 | FR-046 | Section 2.1 tests out-of-schedule denial; unit tests cover schedule validation (#T801) and integration tests cover the schedule engine (#T811). |
| TH-FR-047 | FR-047 | Section 2.2 tests bulk checkout of 10 keys in one transaction; the load test covers 50-key bulk checkout (#T831). |
| TH-FR-048 | FR-048 | Section 2.3 tests RFID detection within 100 ms and real-time location update; performance tests cover RFID latency (#T830). |
