# Assignment Engine module

Epic and requirements anchor: Epic 3, FR-012, FR-013, FR-014, FR-015, FR-016, FR-017, stories 3.1 to 3.6.

> Provenance: Writers recorded the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

You hand the engine a parcel or item plus constraints, and the engine returns a locker. Size match leads the search: locker size at or above parcel size, closest zone wins, answer inside 500 ms, audit event recorded. Charging-aware picks for IT assets require battery at 80 percent or higher, skip lockers under maintenance, and return charging-capable lockers. Evidence picks match security level, enforce access control, and log custody. Subscription reserves hold lockers for subscribers across renewals. Day-use picks expire on schedule and release the locker. Operator override releases the first assignment, records a reason, logs both assignments, and notifies affected users.


## Actors

| Actor | Role in this module |
|---|---|
| Tenant Admin (ACT-02) | Owns assignment rules for the estate |
| Site Manager (ACT-03) | Reviews assignments and overrides at the site |
| End User (Customer) (ACT-04) | Receives assignments for deposits and pickups |
| Courier (ACT-05) | Receives locker assignments at deposit |
| IT Admin (ACT-06) | Uses charging-aware picks for device checkout |
| Staff Operator | Runs manual overrides with audit reasons |

## Responsibilities

- Size-based locker matching with closest-zone preference
- Charging-aware matching for IT assets (battery at 80 percent or higher, maintenance lockers excluded)
- Security-level matching for evidence with access control
- Subscription-based reservation with period and renewal handling
- Day-use assignment with expiry and auto-release
- Manual override with reason, dual audit records, user notification

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-012 | System must auto-assign lockers based on parcel size | Must | 3.1, 5.2 | Proposed |
| FR-013 | System must assign lockers with charging awareness for IT assets | Must | 3.2, 6.2 | Proposed |
| FR-014 | System must assign lockers based on security level for evidence | Must | 3.3 | Proposed |
| FR-015 | System must support subscription-based locker assignment | Should | 3.4 | Proposed |
| FR-016 | System must support day-use locker assignment | Should | 3.5 | Proposed |
| FR-017 | System must support manual override of automated assignments | Must | 3.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-3.1 | Size-Based Locker Assignment |
| UC-3.2 | Charging-Aware Assignment for IT Assets |
| UC-3.3 | Security-Level Assignment for Evidence |
| UC-3.4 | Subscription-Based Locker Reservation |
| UC-3.5 | Day-Use Time-Limited Assignment |
| UC-3.6 | Manual Override with Audit Logging |

## Key flows

1. Sender presents parcel size. You return lockers with size at or above parcel size, prefer the closest zone, answer inside 500 ms, and record an audit event (FR-012, story 3.1).
2. Employee presents an IT asset at battery 80 percent or higher. You exclude maintenance lockers, assign a charging-capable locker, and record the pick (FR-013, story 3.2).
3. Officer presents evidence with a security level. You match level, enforce access control, and write a custody log entry (FR-014, story 3.3).
4. Subscriber books a locker. You reserve the unit for the subscription period and carry the reservation across renewal (FR-015, story 3.4).
5. Customer takes a day-use locker. Hold expiry releases the unit and usage counters record the window (FR-016, story 3.5).
6. Staff Operator overrides a pick. You release the first assignment, create a new assignment with reason, log both, and notify affected users (FR-017, story 3.6).

## Data

- Assignment record: locker, parcel or item, mode, reason, created and expiry timestamps, status
- Candidate attributes: locker size, zone, charging capability, maintenance state, security level
- Reservation window for subscription and day-use holds
- Override audit pair: released assignment, replacement assignment, operator, reason

## Interfaces

- Target LockSys operations: assign by size, assign with charging check, assign by security level, reserve for subscription, assign day-use window, override assignment.
- Old code, kiosk surface: `api/terminal/locker/available` returns available lockers for terminal screens. The data pool behind the engine search lives there.
- Old code, relacsys surface: `api/locker` CRUD, import, status, and diagram routes maintain the candidate pool. `api/locker-size` maintains size records.
- Deposit actions in old kiosk code sit in commented-out controllers (see Old-code behaviour). No allocation-rule route serves requests in locker-hub lineage, snapshot 2025-06-15.

## Acceptance criteria

### FR-012

- Find lockers with size >= parcel.
- Prioritize closest zone.
- Return assignment within 500ms.
- Record audit event.

### FR-013

- Check battery level >=80%.
- Exclude maintenance lockers.
- Assign charging-capable lockers.

### FR-014

- Match evidence security requirements.
- Enforce access controls.
- Log chain of custody.

### FR-015

- Reserve lockers for subscribers.
- Manage subscription periods.
- Handle renewals.

### FR-016

- Time-limited assignments.
- Auto-release on expiry.
- Usage tracking.

### FR-017

- Release original assignment.
- Create new assignment with reason.
- Log both assignments.
- Notify affected users.

## Old-code behaviour

Kiosk terminal screens list available lockers and all lockers through the terminal surface. Locker records expose size links, status, availability, hardware address, and position for candidate search.
Deposit, Collect, and Retrieve controllers in the kiosk service carry every line commented out in locker-hub lineage, snapshot 2025-06-15, net8.0. Deposit-time assignment routes (locker-available read, transaction create) serve no requests in that snapshot.
Allocation rules in FR-012 to FR-017 (size match, battery check, security match, reservation, expiry, override audit) have no dedicated controller in locker-hub lineage or lockerrental lineage, snapshot 2024-06-29, net6.0. Route presence for available lockers proves a candidate pool exists. Rule behaviour needs service-level inspection.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Locker controller, LockerSize controller, kiosk Terminal controller (available lockers), commented-out Deposit controller | Implemented for routes. Allocation rules unproven |
| lockerrental lineage, snapshot 2024-06-29 | Locker controller, Terminal controllers | Implemented for routes, historical snapshot |

## Open decisions

- **Assignment mode count.** The module plan requires 14 modes or more (DayUse, Subscription, ParcelDelivery, ItAssetCheckout, EvidenceStorage, KeyCheckout, EventBased, DedicatedAllocation, RetailClickCollect, and more). FR-012 to FR-017 cover six modes. Modes past the six need owners.
- **Policy and optimization.** The module plan requires a policy engine with priority resolution, wear balancing, fragmentation minimization, and learned size preferences. The FR set states no policy, balancing, or learning rule.
- **Charging check object.** One source checks locker devices outside a charging cycle. The test strategy rejects assignment at battery below 80 percent and returns a device message, a check on the requesting device. FR-013 states a battery check at 80 percent or higher with no object named. Owner decision pending: name the battery under test.
- **Override limits.** The module plan bars overrides past policy constraints such as security level. FR-017 requires release, replacement with reason, dual logs, and notification, with no constraint rule. Owner decision pending: state override limits in requirements.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-012 | FR-012 | Submit a 30x20x15 cm parcel, assert assignment to a Medium or larger locker within 500ms, then repeat with no suitable locker and assert a no available locker outcome. |
| TH-FR-013 | FR-013 | Request an IT asset checkout below 80% battery and assert rejection, then place a candidate locker in maintenance and assert exclusion. |
| TH-FR-014 | FR-014 | Submit an evidence assignment request through the policy evaluator and assert security level matching, access control enforcement and custody logging. |
| TH-FR-015 | FR-015 | Reserve a locker for a subscriber for a subscription period and assert renewal handling without a conflicting assignment. |
| TH-FR-016 | FR-016 | Create a day-use assignment, advance time past expiry and assert automatic release with usage tracking recorded. |
| TH-FR-017 | FR-017 | Override an automated assignment with a reason, then assert original release, new assignment, dual logging and user notification. |
