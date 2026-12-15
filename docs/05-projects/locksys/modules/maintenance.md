# Maintenance Management (Epic 11)

Requirements FR-061 through FR-066. Stories 11.1 through 11.6. Status: Proposed. The freeze manifest lists no work order, technician, scheduling, or parts controller in the scoped SSSS trees, so this file claims no implemented maintenance behaviour.

## Purpose

The maintenance module keeps locker hardware in service. It creates work orders for faults, assigns technicians by availability and skill, schedules maintenance visits, tracks spare parts, records maintenance history and cost, and raises preventive maintenance work before usage limits trigger failures. The module PRD also plans inspection checklists, hardware lifecycle and warranty tracking, a maintenance dashboard, and vendor management. Those capabilities carry no FR in FR-061 through FR-066, so this file records them as open scope in the contradictions section.

## Actors

| Actor | Inventory ID | Role in this module | Source |
|---|---|---|---|
| Technician | ACT-08 Maintenance Technician | Reports faults, completes work orders and inspections | Module PRD persona table |
| Site Manager | ACT-03 | Oversees the maintenance dashboard, vendors, and SLA tracking | Module PRD persona table |
| Tenant Admin | ACT-02 | Sets maintenance policies, tracks cost and lifecycle | Module PRD persona table |
| Platform Admin | ACT-01 | Views cross-tenant maintenance and manages vendors | Module PRD persona table |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source | Status |
|---|---|---|---|---|---|
| FR-061 | System must create work orders | Must | 6.3, 11.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-061.md` | Proposed |
| FR-062 | System must assign technicians | Must | 11.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-062.md` | Proposed |
| FR-063 | System must schedule maintenance | Must | 11.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-063.md` | Proposed |
| FR-064 | System must manage parts inventory | Should | 11.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-064.md` | Proposed |
| FR-065 | System must track maintenance history | Must | 11.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-065.md` | Proposed |
| FR-066 | System must schedule preventive maintenance | Should | 6.5, 11.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-066.md` | Proposed |

## Use cases

| Use case | Title | Story | Ideals source |
|---|---|---|---|
| UC-11.1 | Work Order CRUD | 11.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.1.md` |
| UC-11.2 | Technician Assignment Workflow | 11.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.2.md` |
| UC-11.3 | Maintenance Scheduling with Hangfire | 11.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.3.md` |
| UC-11.4 | Parts Inventory Management | 11.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.4.md` |
| UC-11.5 | Maintenance History Tracking | 11.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.5.md` |
| UC-11.6 | Preventive Maintenance Scheduling | 11.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.6.md` |

## Acceptance criteria

### FR-061 Create work orders (stories 6.3, 11.1)

- The system supports work order CRUD.
- The system classifies work orders by priority level.
- The system accepts photo attachments on work orders.
- The system notifies the maintenance team.

### FR-062 Assign technicians (story 11.2)

- The system checks technician availability before assignment.
- The system matches technicians to work by skill.
- The system balances workload across technicians.
- The system notifies the assigned technician.

### FR-063 Schedule maintenance (story 11.3)

- The system integrates maintenance scheduling with a calendar.
- The system detects scheduling conflicts.
- The system sends reminder notifications.
- The system supports rescheduling.

### FR-064 Manage parts inventory (story 11.4)

- The system supports parts CRUD.
- The system tracks stock levels.
- The system raises reorder alerts.
- The system tracks parts usage.

### FR-065 Track maintenance history (story 11.5)

- The system keeps complete maintenance history.
- The system tracks maintenance cost.
- The system reports downtime.
- The system tracks asset lifecycle.

### FR-066 Schedule preventive maintenance (stories 6.5, 11.6)

- The system schedules preventive maintenance by usage.
- The system sends automated preventive alerts.
- The system creates work orders from preventive alerts.
- The system locks the asset during preventive maintenance.

## SSSS evidence

The manifest lists no controller for work orders, technician assignment, maintenance scheduling, or parts inventory in any scoped tree. Two fault log entities sit adjacent to this module. Adjacent presence does not evidence work order behaviour.

| SSSS path | Lineage date | Status | Supports |
|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/AbnormalityLog.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-061 (fault capture adjacent) |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/AlarmLog.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-061 (alarm capture adjacent) |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/AlarmLog.cs` | 2024-06-29 | Implemented (presence, adjacent only, historical) | FR-061 (alarm capture adjacent) |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/AbnormalityLog.cs` | 2025-03-24 | Implemented (presence, adjacent only, historical) | FR-061 (fault capture adjacent) |

All six FRs stay Proposed. A builder must create the work order engine, availability service, and parts system from the module plans (project plan technical enablers #1110 through #1112). Nobody verified maintenance behaviour in SSSS code.

## Ideals sources

- Module plans: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/maintenance/prd.md`, `project-plan.md`, `implementation-plan.md`, `test-strategy.md` (Verified in the freeze manifest).
- Functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-061.md` through `FR-066.md`.
- Stories: `ideals/ReSys.AnyLock/bmad-output/stories/11.1.work-orders.story.md` (11.1 Work Order CRUD), `11.2.technician-assignment.story.md` (11.2 Technician Assignment Workflow), `11.3.maintenance-scheduling.story.md` (11.3 Maintenance Scheduling with Hangfire), `11.4.parts-inventory.story.md` (11.4 Parts Inventory Management), `11.5.maintenance-history.story.md` (11.5 Maintenance History Tracking), `11.6.preventive-maintenance.story.md` (11.6 Preventive Maintenance Scheduling). Each story file states Status: backlog.
- Epic: `ideals/ReSys.AnyLock/bmad-output/epics.md`, Epic 11 Maintenance and Work Orders.
- Use cases: UC-11.1 through UC-11.6 in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/`.
- FR statements, priorities, and acceptance criteria come from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`, Maintenance Management section.

## Contradictions and open questions

- Cross-module story traces: FR-061 also traces to story 6.3 (IT asset check-in). FR-066 also traces to story 6.5 (IT asset preventive maintenance). Question: does the IT assets module own check-in triggered work orders, or does this module own all work orders? Status: Open.
- Untraced PRD scope: the PRD plans inspection checklists (US-3), hardware lifecycle and warranty tracking (US-4), a maintenance dashboard (US-5), and vendor management (US-6). No FR in FR-061 through FR-066 covers checklists, vendors, or warranty state. FR-065 covers asset lifecycle history only. Question: which FRs own checklists and vendors? Status: Unknown.
- Scheduling tool wording: UC-11.3 and story 11.3 name Hangfire. The test strategy names scheduling algorithms without a tool. Question: does the platform standardise on Hangfire for maintenance jobs? See also C-04 on ADR-008 storage wording. Status: Open.
- Duplicate test issue ID: the module test strategy assigns #T1110 to both notification pipeline integration tests and asset locking integration tests. Question: which issue owns FR-062 notifications and which owns FR-066 asset locking? Status: Contradictory in source numbering.
- Implementation existence: ideals sources state that no verified implementation exists in the v2 set, and the manifest lists no maintenance controller in SSSS (see C-01). This file records Proposed status for every FR. Status: Contradictory until the owner declares a baseline.

## Test hooks

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-061 | FR-061 | #T1100 work order validation unit tests; #T1101 priority logic unit tests | Unit | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/maintenance/test-strategy.md` |
| TH-FR-062 | FR-062 | #T1110 notification pipeline integration tests (first #T1110 in source) | Integration | Same test strategy |
| TH-FR-063 | FR-063 | #T1102 scheduling algorithm unit tests | Unit | Same test strategy |
| TH-FR-064 | FR-064 | No dedicated issue. #T1120 complete maintenance flow E2E test covers parts steps. Gap recorded. | E2E (partial) | Same test strategy |
| TH-FR-065 | FR-065 | #T1120 complete maintenance flow E2E test | E2E | Same test strategy |
| TH-FR-066 | FR-066 | #T1121 preventive maintenance cycle E2E test; #T1110 asset locking integration tests (second #T1110 in source) | E2E, integration | Same test strategy |
