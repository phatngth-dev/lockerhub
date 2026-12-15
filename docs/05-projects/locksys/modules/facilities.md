# Facilities module

Epic and requirements anchor: Epic 2, FR-008, FR-009, FR-010, FR-011, stories 2.1 to 2.5.

> Provenance: Editors pinned the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Site Manager builds the locker estate as Site, Zone, LockerBank, and LockerUnit. You link each locker unit to a terminal and a block, set hardware address, board address, position, dimensions, and geolocation. Operators watch occupancy, device health, and alerts on a dashboard with WebSocket updates every 30 seconds and load times inside 2 seconds at 1,000 lockers.

Hardware controllers publish MQTT telemetry. You validate messages against schema, store records with tenant_id, watch thresholds, and alert on breaches. Tenant Admin tracks ADA parameters per zone and reads compliance reports. Four requirements (FR-008 to FR-011) cover five Epic 2 stories, and the mapping gaps stay visible in Open decisions.


## Actors

| Actor | Role in this module |
|---|---|
| Tenant Admin (ACT-02) | Owns facility records and ADA tracking |
| Site Manager (ACT-03) | Builds sites, zones, banks, and units, watches the dashboard |
| Maintenance Technician (ACT-08) | Acts on device health alerts from the dashboard |
| Platform Admin (ACT-01) | Oversees facility data across tenants |

## Responsibilities

- Site, Zone, LockerBank, LockerUnit hierarchy with parent-child links
- Geolocation on site records
- Real-time dashboard: occupancy per zone, device health, active alerts
- MQTT telemetry ingestion with schema validation and tenant_id storage
- Threshold monitoring with alerts, query access inside 5 minutes at 10,000 devices
- ADA parameters per facility, compliance reports, non-compliance alerts

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-008 | System must manage hierarchical facilities (Site → Zone → LockerBank → LockerUnit) | Must | None recorded | Proposed |
| FR-009 | System must provide real-time dashboard with WebSocket updates | Must | 2.5 | Proposed |
| FR-010 | System must ingest MQTT telemetry from hardware controllers | Must | None recorded | Proposed |
| FR-011 | System must track ADA compliance per facility | Should | 2.4 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-2.1 | Facility Hierarchy, Site/Zone/Bank/Unit CRUD |
| UC-2.2 | Real-Time Dashboard with WebSocket Occupancy/Health |
| UC-2.3 | MQTT Telemetry Ingestion and Storage |
| UC-2.4 | ADA Compliance Tracking and Reporting |
| UC-2.5 | Device Health Monitoring and Alerts |

## Key flows

1. Site Manager creates site, zone, bank, and unit records, sets geolocation, and links units to terminals and blocks. You audit site creation and seed a default zone (FR-008, story 2.1 by title).
2. Operator connects a dashboard client over WebSocket. You push occupancy, health, and alert updates, and you serve 1,000 lockers inside 2 seconds (FR-009, story 2.5 in the trace, story 2.2 by title).
3. Hardware controller publishes telemetry to the MQTT broker. Ingestion validates schema, stores the record with tenant_id, checks thresholds, and alerts on breach (FR-010, story 2.3 by title).
4. Tenant Admin configures zone ADA reach height, force, and touchless parameters. You generate compliance reports and alert on non-compliance (FR-011, story 2.4).

## Data

- Site record: name, geolocation coordinates
- Zone record: ADA parameters (reach height, force, touchless), parent site
- LockerBank and LockerUnit records with parent links
- Locker record: name, hardware_address, board_address, position, type, status, is_available, width, height, latitude, longitude, terminal, block
- LockerSize record: key, name, width, height, depth, order
- Telemetry record: tenant_id, timestamp, door state, battery, temperature, threshold state

## Interfaces

- Old code, relacsys surface: `api/locker` accepts import, create, update, status change, diagram read, and delete. Operators manage locker units there.
- `api/locker-size` accepts create, update, read, and delete for size records. `api/terminal` accepts terminal CRUD, terminal settings, command log reads, payment method assignment, and item sensor checks.
- Old code, kiosk surface: `api/terminal` serves settings, available lockers, all lockers, disable-locker, ab-log, packages, locker sizes, payment methods, terms, and data sync for terminal screens.
- `api/dashboard` serves recent transactions, parcel transaction reads, active locker reads, and utilization and revenue reports by locker size, date, terminal, and package.
- Target LockSys operations add MQTT ingestion and WebSocket dashboard push (FR-009, FR-010). Old code holds no MQTT ingestion route in either snapshot.

## Acceptance criteria

### FR-008

- CRUD for each level.
- Parent-child relationships.
- ADA compliance tracking.
- Geolocation support.

### FR-009

- Occupancy percentage per zone.
- Device health status.
- Active alerts.
- Data refreshes every 30 seconds.
- Load within 2 seconds.

### FR-010

- Validate against schema.
- Stored with tenant_id.
- Threshold monitoring.
- Support 10,000+ devices.
- Queryable within 5 minutes.

### FR-011

- ADA parameters configured.
- Compliance reports generated.
- Non-compliance alerts.

## Old-code behaviour

Locker records carry hardware_address, board_address, position, type, status, and availability. Size records carry width, height, and depth. Block records carry a name and a terminal link. Terminal records carry token, operation type, status, online state, and sensor flags.
Dashboard routes aggregate transactions, active lockers, and revenue by locker size, package, terminal, and date. Kiosk terminal routes return available lockers and locker lists for door screens.
Hierarchy CRUD for Site, Zone, and LockerBank has no named controller in locker-hub lineage, snapshot 2025-06-15, net8.0, or lockerrental lineage, snapshot 2024-06-29, net6.0. Locker, LockerSize, Block, and Terminal controllers cover the unit level. MQTT ingestion, ADA tracking, and WebSocket push stay target behaviours under FR-009 to FR-011.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Locker controller, LockerSize controller, Terminal controllers (kiosk and relacsys), Dashboard controller | Implemented for routes. Hierarchy CRUD, ADA, MQTT rules unproven |
| lockerrental lineage, snapshot 2024-06-29 | Locker controller, Location controller, Terminal controllers, Dashboard controller | Implemented for routes, historical snapshot |

## Open decisions

- **Story links for FR-008 and FR-010.** The trace records no story for either requirement. Story 2.1 titles facility hierarchy and story 2.3 titles MQTT telemetry. Owner decision pending: record the title matches as owners.
- **Dashboard story owner.** FR-009 traces to story 2.5. Story 2.2 titles the dashboard story and story 2.5 titles device health. Owner decision pending: assign FR-009 to story 2.2, story 2.5, or both.
- **Story count.** The module plan lists seven user stories. Epic 2 carries five stories and merges site, zone, bank, and unit work into story 2.1. Device health (story 2.5) has no module plan story of its own.
- **Geolocation scope.** FR-008 requires geolocation support and site GPS coordinates. The module plan puts geofencing and GPS locker discovery out of scope. LockSys stores site coordinates under FR-008. Discovery behaviour needs a separate decision.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-008 | FR-008 | Create site, zone, bank and unit records, then assert parent and child links and an audited site creation with a default zone. |
| TH-FR-009 | FR-009 | Connect a dashboard client over WebSocket, assert occupancy, device health and alert updates, then load 1,000 lockers and assert completion within 2 seconds. |
| TH-FR-010 | FR-010 | Publish controller telemetry over MQTT, assert schema validation, storage with tenant_id, threshold alerting and load handling for 10,000 devices. |
| TH-FR-011 | FR-011 | Configure zone ADA reach height, force and touchless parameters, then assert stored parameters, hierarchy visibility and a generated compliance report. |
