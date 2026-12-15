# Maintenance module

Epic and requirements anchor: Epic 11, FR-061, FR-062, FR-063, FR-064, FR-065, FR-066, stories 11.1 to 11.6.

> Provenance: Archivists recorded the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Fault report creates a work order with priority classification and photo attachments, and the maintenance team gets notification (FR-061). Assignment checks technician availability, matches skill, balances workload, and notifies the assignee (FR-062). Calendar scheduling integrates visits, detects conflicts, sends reminders, and supports rescheduling (FR-063). Parts inventory tracks stock levels and usage, and raises reorder alerts (FR-064). History keeps maintenance records with cost, downtime reports, and asset lifecycle tracking (FR-065). Preventive maintenance schedules from usage, sends alerts, creates work orders from alerts, and locks the asset during maintenance (FR-066).


## Actors

| Actor | Role in this module |
|---|---|
| Technician | Receives assignments, completes work orders, records parts use |
| Site Manager | Reports faults, owns site maintenance priorities |
| Tenant Admin | Owns maintenance policy and history review |
| Platform Admin | Oversees maintenance across tenants |

## Responsibilities

- Work order CRUD with priority levels, photo attachments, team notification
- Technician assignment with availability check, skill match, workload balance, assignee notice
- Maintenance scheduling with calendar, conflict detection, reminders, rescheduling
- Parts inventory CRUD with stock levels, usage tracking, reorder alerts
- Maintenance history with cost tracking, downtime reports, asset lifecycle
- Preventive maintenance from usage with alerts, work orders, asset lock

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-061 | System must create work orders | Must | 6.3, 11.1 | Proposed |
| FR-062 | System must assign technicians | Must | 11.2 | Proposed |
| FR-063 | System must schedule maintenance | Must | 11.3 | Proposed |
| FR-064 | System must manage parts inventory | Should | 11.4 | Proposed |
| FR-065 | System must track maintenance history | Must | 11.5 | Proposed |
| FR-066 | System must schedule preventive maintenance | Should | 6.5, 11.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-11.1 | Work Order CRUD |
| UC-11.2 | Technician Assignment Workflow |
| UC-11.3 | Maintenance Scheduling with Hangfire |
| UC-11.4 | Parts Inventory Management |
| UC-11.5 | Maintenance History Tracking |
| UC-11.6 | Preventive Maintenance Scheduling |

## Key flows

1. Site Manager reports a fault. You create a work order, classify priority, attach photos, and notify the maintenance team (FR-061, story 11.1).
2. Dispatcher assigns a technician. You check availability, match skill, balance workload, and notify the assignee (FR-062, story 11.2).
3. Scheduler books a visit. You integrate the calendar, detect conflicts, send reminders, and support rescheduling (FR-063, story 11.3).
4. Technician consumes parts. You decrement stock, track usage per work order, and raise reorder alerts at threshold (FR-064, story 11.4).
5. Work closes. You append history with cost, report downtime, and extend asset lifecycle records (FR-065, story 11.5).
6. Usage crosses a threshold. You alert, create a preventive work order, and lock the asset during maintenance (FR-066, story 11.6).

## Data

- Work order record: fault, asset, priority, photos, status, assignee
- Technician record: skills, availability windows, current workload
- Schedule entry: visit window, calendar link, conflict state, reminders
- Part record: stock level, reorder threshold, usage history
- History record: work, cost, downtime, asset lifecycle events
- Preventive trigger: usage counter, alert state, lock state

## Interfaces

- Target LockSys operations: work order CRUD, technician assignment, calendar scheduling, parts inventory, history reads, preventive scheduling.
- Hangfire runs scheduled maintenance jobs in the target design (ADR-008, UC-11.3). Job storage choice stays open in the SAD.
- Old code holds no work order, technician, scheduling, or parts controller in locker-hub lineage, snapshot 2025-06-15, net8.0, or lockerrental lineage, snapshot 2024-06-29, net6.0.
- Adjacent fault capture in old code: abnormality log routes on `api/logs`, AbnormalityLog and CommandLog entities, terminal item sensor checks, and kiosk ab-log reads. Fault capture records events. Work order behaviour needs new services.

## Acceptance criteria

### FR-061 Create work orders (stories 6.3, 11.1)

- Support work order CRUD.
- Classify work orders by priority level.
- Accept photo attachments on work orders.
- Notify the maintenance team.

### FR-062 Assign technicians (story 11.2)

- Check technician availability before assignment.
- Match technicians to work by skill.
- Balance workload across technicians.
- Notify the assigned technician.

### FR-063 Schedule maintenance (story 11.3)

- Integrate maintenance scheduling with a calendar.
- Detect scheduling conflicts.
- Send reminder notifications.
- Support rescheduling.

### FR-064 Manage parts inventory (story 11.4)

- Support parts CRUD.
- Track stock levels.
- Raise reorder alerts.
- Track parts usage.

### FR-065 Track maintenance history (story 11.5)

- Keep complete maintenance history.
- Track maintenance cost.
- Report downtime.
- Track asset lifecycle.

### FR-066 Schedule preventive maintenance (stories 6.5, 11.6)

- Schedule preventive maintenance by usage.
- Send automated preventive alerts.
- Create work orders from preventive alerts.
- Lock the asset during preventive maintenance.

## Old-code behaviour

Log routes return abnormality records for operators. Command logs record terminal commands. Terminal sensor checks report locker item state.
No work order entity, technician record, parts record, or scheduling service appears in hub lineage, snapshot 2025-06-15.
Builders create the work order engine, availability service, calendar scheduling, parts inventory, and preventive triggers from FR-061 to FR-066. Fault logs give a starting event source.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Log controller (abnormality routes), AbnormalityLog and CommandLog entities | Adjacent fault capture. No work orders |
| lockerrental lineage, snapshot 2024-06-29 | Log controllers in portal set | Adjacent fault capture, historical snapshot |

## Open decisions

- **Cross-module traces.** FR-061 traces to story 6.3 (IT asset check-in) in addition to story 11.1. FR-066 traces to story 6.5 (IT asset preventive maintenance) in addition to story 11.6. Owner decision pending: IT assets raise requests and maintenance owns work orders, or each module owns the behaviours in full.
- **Plan scope past the FR set.** The module plan adds inspection checklists, hardware lifecycle and warranty tracking, a maintenance dashboard, and vendor management. FR-061 to FR-066 cover lifecycle history in FR-065 and state no checklist, vendor, or warranty rule.
- **Scheduling tool.** UC-11.3 and story 11.3 name Hangfire. The test strategy names scheduling algorithms with no tool named. Owner decision pending: standardize maintenance jobs on Hangfire (see ADR-008 storage question in the SAD).
- **Test issue collision.** The test strategy assigns #T1110 to notification pipeline tests and to asset locking tests. Owner decision pending: renumber one issue in the test plan.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-061 | FR-061 | #T1100 work order validation unit tests; #T1101 priority logic unit tests. |
| TH-FR-062 | FR-062 | #T1110 notification pipeline integration tests (first #T1110 in source). |
| TH-FR-063 | FR-063 | #T1102 scheduling algorithm unit tests. |
| TH-FR-064 | FR-064 | No dedicated issue. #T1120 complete maintenance flow E2E test covers parts steps. Record the gap. |
| TH-FR-065 | FR-065 | #T1120 complete maintenance flow E2E test. |
| TH-FR-066 | FR-066 | #T1121 preventive maintenance cycle E2E test; #T1110 asset locking integration tests (second #T1110 in source). |
