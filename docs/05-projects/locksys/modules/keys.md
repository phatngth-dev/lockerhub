# Keys module

Epic and requirements anchor: Epic 8, FR-043, FR-044, FR-045, FR-046, FR-047, FR-048, stories 8.1 to 8.6.

> Provenance: Editors froze the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Facilities Manager registers a physical key with an RFID tag, key type, and location tracking. Staff checkout validates authorization and schedule, assigns the key, records checkout, and starts the hold period. Return validates the key, updates status, releases the assignment, and logs the event. Schedule rules deny out-of-window access, support emergency override, and write audit events. Supervisor bulk checkout completes multiple keys in one transaction with per-key hold periods and bulk notices to assignees. RFID readers update key location in real time, feed the dashboard, and keep location history.


## Actors

| Actor | Role in this module |
|---|---|
| Facilities Manager | Key custodian for inventory, checkout, return, and security rules |
| Employee | Checks out and returns keys |
| Security Officer | Owns security levels, missing key escalation, and audit review |
| Site Manager | Watches key availability on the site dashboard |

## Responsibilities

- Key registration CRUD with RFID association, type, location
- Checkout with authorization check, assignment record, hold start
- Return with validation, status update, assignment release, log
- Access scheduling with out-of-window denial and emergency override
- Bulk checkout as one transaction with per-key holds and assignee notices
- Real-time RFID location tracking with dashboard feed and history

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-043 | The system must register keys with RFID tags | Must | none | Proposed |
| FR-044 | The system must support key checkout | Must | 8.2 | Proposed |
| FR-045 | The system must support key return | Must | 8.3 | Proposed |
| FR-046 | The system must enforce access scheduling | Must | 8.4 | Proposed |
| FR-047 | The system must support bulk key checkout | Should | 8.5 | Proposed |
| FR-048 | The system must track key location in real time | Should | 8.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-8.1 | Key Registration with RFID Association |
| UC-8.2 | Key Checkout Workflow |
| UC-8.3 | Key Return Workflow |
| UC-8.4 | Time-Based Access Scheduling |
| UC-8.5 | Bulk Key Checkout |
| UC-8.6 | Real-Time Key Location Tracking |

## Key flows

1. Facilities Manager registers a key with RFID tag and type. You start location tracking at registration (FR-043, story 8.1 by title).
2. Employee requests a key inside schedule. You validate authorization, assign the key, record checkout, and start the hold (FR-044, story 8.2).
3. Employee returns the key. You validate the return, update status, release the assignment, and log the event (FR-045, story 8.3).
4. Request lands outside schedule. You deny access, allow emergency override with audit entry, and enforce window rules (FR-046, story 8.4).
5. Supervisor selects multiple keys. You complete one bulk transaction, apply per-key holds, and send bulk notices (FR-047, story 8.5).
6. RFID reader detects a key. You update location, refresh the dashboard, and append history (FR-048, story 8.6).

## Data

- Key record: RFID tag, key type, security level state, status, current location
- Checkout and return records: holder, timestamps, hold period
- Schedule windows per key group, override audit entries
- Bulk transaction record: key set, per-key holds, notice state
- Location history: reader, timestamp, position

## Interfaces

- Target LockSys operations: register key with RFID tag, checkout, return, schedule check with override, bulk checkout, location feed.
- No Key controller and no physical key entity appear in locker-hub lineage, snapshot 2025-06-15, net8.0, or lockerrental lineage, snapshot 2024-06-29, net6.0.
- Basic lookup routes in old relacsys code serve users, terminals, blocks, locker sizes, and groups. Lookup routes support dashboards and records. Lookup routes hold no key register.
- API key surfaces in old code belong to integrations and security tokens. Physical key management in FR-043 to FR-048 has no controller counterpart in either snapshot. Builders create the register, checkout path, schedule gate, and RFID feed from the FR set.

## Acceptance criteria

### FR-043 Key registration with RFID tags

- Creates, reads, updates, and deletes key records.
- Associate an RFID tag with each key.
- Record the key type.
- Track key location.

### FR-044 Key checkout

- Validate authorization.
- Assign the key.
- Record the checkout.
- The hold period starts.

### FR-045 Key return

- Validate the return.
- Update key status.
- Release the assignment.
- Log the return.

### FR-046 Access scheduling

- Apply schedule rules.
- Deny out-of-schedule access.
- Support emergency override.
- Log the audit event.

### FR-047 Bulk key checkout

- The supervisor selects multiple keys.
- Complete one transaction.
- Apply individual hold periods.
- Send bulk notifications.

### FR-048 Real-time key location tracking

- Detect keys through RFID.
- Update key location.
- Integrate location into the dashboard.
- Track location history.

## Old-code behaviour

Terminal and locker records carry hardware addresses and sensor flags. Operators manage those records through locker and terminal routes.
No RFID key cabinet controller, key entity, checkout record, or location feed appears in locker-hub lineage, snapshot 2025-06-15. Lockerrental lineage, snapshot 2024-06-29, shows the same absence.
FR-043 to FR-048 stay target behaviours. Registration, schedule enforcement, bulk checkout, and location tracking need new services and reader integration.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | No key controller. Basic lookup controllers present | No evidence for physical keys |
| lockerrental lineage, snapshot 2024-06-29 | No key controller in relacsys portal set | No evidence for physical keys |

## Open decisions

- **Story link for FR-043.** The trace records no story for key registration. Story 8.1 and UC-8.1 cover registration by title. Owner decision pending: record the link or accept the gap.
- **Security levels and escalation.** The module plan defines four security levels with escalating authentication, dual-officer authorization for Critical keys, and missing key escalation at 2, 4, 8, and 24 hours. FR-043 to FR-048 state no level, dual-officer, or escalation rule. FR-046 covers scheduling and emergency override with no definitions. Owner decision pending: add requirements or defer the behaviours.
- **RFID latency.** The module plan allows 200 ms detection. Project plan and test strategy require detection under 100 ms. Owner decision pending: govern the bound for acceptance tests.
- **Audit retention.** The module plan audits keys for 7 years. Evidence retention carries a 7 year rule in one source and an indefinite rule in another. Owner decision pending: share one retention decision or keep module periods.
- **Bulk notice audience.** FR-047 sends bulk notices to assignees. The module plan treats bulk checkout as a supervisor action on the inventory dashboard. Owner decision pending: name notice recipients in requirements.
- **Word collision.** API keys (FR-080, story 14.2) and physical keys share the word key. This module covers physical keys. Owner decision pending: rename one domain in user-facing text.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-043 | FR-043 | Unit tests for key CRUD (#T800) cover registration; the strategy scope lists key registration in Section 1. |
| TH-FR-044 | FR-044 | Section 2.1 tests single key checkout and records the checkout event with the hold period start. |
| TH-FR-045 | FR-045 | The end to end test covers the complete key lifecycle (#T820); the strategy scope lists the checkout and return workflow in Section 1. |
| TH-FR-046 | FR-046 | Section 2.1 tests out-of-schedule denial; unit tests cover schedule validation (#T801) and integration tests cover the schedule engine (#T811). |
| TH-FR-047 | FR-047 | Section 2.2 tests bulk checkout of 10 keys in one transaction; the load test covers 50-key bulk checkout (#T831). |
| TH-FR-048 | FR-048 | Section 2.3 tests RFID detection within 100 ms and real-time location update; performance tests cover RFID latency (#T830). |
