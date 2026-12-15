# IT Assets module

Epic and requirements anchor: Epic 6, FR-031, FR-032, FR-033, FR-034, FR-035, FR-036, stories 6.1 to 6.6.

> Provenance: Archivists pinned the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

IT Admin registers a device with type, serial number, ownership, and status. Employee checkout runs an authorization check, confirms battery at 80 percent or higher, assigns a charging locker, records checkout, and sends confirmation. Check-in validates device condition, updates asset status, releases the locker, and logs the return. Charging view tracks battery level and charging state in real time, alerts on charging failure, and feeds the dashboard. Preventive maintenance schedules from usage, sends alerts, creates work orders, and locks the asset during maintenance. MDM and CMDB sync discovers assets and reports compliance.


## Actors

| Actor | Role in this module |
|---|---|
| IT Admin | Registers assets, owns sync and registry duties |
| Employee | Checks out and returns devices |
| Site Manager | Watches asset availability at the site |
| Technician | Services assets under preventive maintenance |

## Responsibilities

- Asset registration with metadata CRUD, type, serial, ownership, status
- Checkout with authorization and battery check at 80 percent or higher
- Check-in with condition check, status update, locker release, log
- Real-time charging status with failure alerts and dashboard feed
- Preventive maintenance scheduling from usage with work orders
- MDM and CMDB integration with discovery and compliance reports

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-031 | The system must register IT assets with metadata | Must | 6.1 | Proposed |
| FR-032 | The system must support the checkout workflow with a charging check | Must | 6.2 | Proposed |
| FR-033 | The system must support the check-in workflow | Must | 6.3 | Proposed |
| FR-034 | The system must monitor charging status in real time | Should | 6.4 | Proposed |
| FR-035 | The system must schedule preventive maintenance | Should | 6.5 | Proposed |
| FR-036 | The system must integrate with MDM and CMDB systems | Could | 6.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-6.1 | IT Asset Registration with Metadata |
| UC-6.2 | IT Asset Checkout Workflow with Charging Check |
| UC-6.3 | IT Asset Check-In Workflow |
| UC-6.4 | Real-Time Charging Status Monitoring |
| UC-6.5 | Preventive Maintenance Scheduling for IT Assets |
| UC-6.6 | MDM/CMDB Integration for IT Asset Discovery |

## Key flows

1. IT Admin creates an asset record with device type, serial number, and ownership. You track status from registration (FR-031, story 6.1).
2. Employee requests checkout. You validate authorization, check battery at 80 percent or higher, assign a charging locker, record checkout, and send confirmation (FR-032, story 6.2).
3. Employee returns the device. You validate condition, update status, release the locker, and log check-in (FR-033, story 6.3).
4. Charging locker reports state. You track battery and charging status, alert on failure, and push state to the dashboard (FR-034, story 6.4).
5. Usage counters cross a threshold. You schedule preventive maintenance, alert the team, create a work order, and lock the asset (FR-035, story 6.5).
6. Sync job runs against MDM and CMDB. You discover assets, reconcile records, and report compliance (FR-036, story 6.6).

## Data

- Asset record: device type, serial number, ownership, status
- Checkout record: employee, locker, battery reading, timestamps
- Charging state: battery level, charging status, failure alert
- Maintenance link: schedule entry, work order reference, lock state
- Sync record: source system, discovered assets, compliance state

## Interfaces

- Target LockSys operations: register asset, checkout with charging check, check-in, charging status feed, preventive schedule, MDM and CMDB sync.
- Old code, relacsys surface: Terminal routes include an item sensor check action. Terminal records carry an item_detector flag for locker contents sensing.
- Lockerrental lineage (snapshot 2024-06-29, net6.0) holds Item, InventoryTransaction, and ReturnItem controllers with every line commented out in the rental snapshot map. Commented routes serve no requests.
- No asset-named controller appears in locker-hub lineage, snapshot 2025-06-15, net8.0. Registration, checkout, check-in, charging feed, and sync operations under FR-031 to FR-036 have no active controller counterpart.

## Acceptance criteria

### FR-031 Asset registration with metadata

- Creates, reads, updates, and deletes asset records.
- Record the device type.
- Record the serial number.
- Record ownership.
- Track asset status.

### FR-032 Checkout workflow with charging check

- Validate authorization.
- Check battery level at 80 percent or higher.
- Assign a charging locker.
- Record the checkout.
- Send a confirmation.

### FR-033 Check-in workflow

- Validate device condition.
- Update asset status.
- Release the locker.
- Log the check-in.

### FR-034 Real-time charging monitoring

- Track battery level.
- Track charging status.
- Alert on charging failure.
- Integrate charging status into the dashboard.

### FR-035 Preventive maintenance scheduling

- Schedule maintenance from usage.
- Send automated alerts.
- Create work orders.
- Lock the asset during maintenance.

### FR-036 MDM and CMDB integration

- Connect to the MDM.
- Sync with the CMDB.
- Discover assets.
- Report compliance.

## Old-code behaviour

Locker and terminal records carry sensor flags and item checks. Operators read terminal command logs and sensor states through terminal routes.
Item and inventory controllers in lockerrental lineage sit commented out. ReturnItem actions serve no requests in snapshot 2024-06-29.
Hub lineage holds no Asset entity and no asset controller. Charging-aware assignment runs through locker candidate attributes (size, status, terminal link). Asset registry, checkout records, charging feeds, and MDM sync stay target behaviours.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| lockerrental lineage, snapshot 2024-06-29 | Item controller, InventoryTransaction controller, ReturnItem controller (commented out in snapshot map) | No active routes. Asset mapping unconfirmed |
| locker-hub lineage, snapshot 2025-06-15 | Terminal controller with item sensor check | Adjacent sensing. No asset register |

## Open decisions

- **Checkout actor.** Use cases name IT Administrator as the primary actor for checkout and check-in. The module plan assigns both actions to the employee, with registry and sync duties for IT Admin. Owner decision pending: govern the actor model.
- **Plan scope past the FR set.** The module plan adds asset pools, RFID-verified checkout with photo capture, shift-based auto-assignment, and break-fix with vendor RMA. FR-031 to FR-036 state charging-aware checkout and sync, with no pool, shift, or RMA rule.
- **Connector scope.** FR-036 (priority Could) names a generic MDM and CMDB connector. The module plan requires two-way sync with ServiceNow CMDB, Jamf, and Intune, with conflict resolution and retry. Owner decision pending: name connectors and sync direction.
- **Maintenance overlap.** FR-035 schedules preventive maintenance and creates work orders here. The maintenance module owns work orders and preventive maintenance under FR-061 to FR-066. Owner decision pending: raise a request here or own scheduling here.
- **Checkout bound.** The module plan allows 2 minutes from badge scan to door open. Project plan and test strategy set checkout under 60 seconds. Owner decision pending: govern the bound for acceptance tests.
- **Exclusions.** The module plan assigns software deployment, license management, procurement, and device wiping to MDM products. FR-036 compliance reporting sits near that boundary. Owner decision pending: draw the line in requirements.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-031 | FR-031 | Unit tests for asset CRUD (#T600) cover registration; the strategy scope lists asset registration in Section 1. |
| TH-FR-032 | FR-032 | Section 2.1 tests successful checkout and rejects checkout below 80 percent battery; unit tests cover checkout validation (#T601). |
| TH-FR-033 | FR-033 | The end to end test covers the complete asset lifecycle (#T620); the strategy scope lists the check-in workflow in Section 1. |
| TH-FR-034 | FR-034 | Section 2.2 tests real-time charging status updates and failure alerts; unit tests cover battery monitoring (#T602). |
| TH-FR-035 | FR-035 | Section 2.2 tests the maintenance alert at the usage threshold; the end to end test covers maintenance scheduling (#T621). |
| TH-FR-036 | FR-036 | Integration tests cover the MDM connector (#T610); the strategy scope lists MDM/CMDB integration in Section 1. |
