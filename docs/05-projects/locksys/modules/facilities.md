# Facilities module

Module folder: `facilities`. Epic 2. Functional requirements FR-008 to FR-011. Stories 2.1 to 2.5.

## Purpose

This module models the physical locker network as a hierarchy of Site, Zone, LockerBank and LockerUnit. The system manages each hierarchy level, shows occupancy, device health and alerts on a real-time dashboard, ingests MQTT telemetry from hardware controllers and tracks ADA compliance per facility. The module plan states the problem and solution in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` Section 3. The module carries four functional requirements for five Epic 2 stories, so this file records the mapping gaps instead of smoothing them.

## Actors

| Actor | Named in |
|---|---|
| Tenant Admin (ACT-02) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` Section 4 |
| Site Manager (ACT-03) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` Section 4 |
| Maintenance Technician (ACT-08) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; the module PRD names a Technician persona in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` Section 4 |
| Platform Admin (ACT-01) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` Section 4 |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source path | Status |
|---|---|---|---|---|---|
| FR-008 | System must manage hierarchical facilities (Site → Zone → LockerBank → LockerUnit) | Must | None recorded | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-008.md` | Proposed |
| FR-009 | System must provide real-time dashboard with WebSocket updates | Must | 2.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-009.md` | Proposed |
| FR-010 | System must ingest MQTT telemetry from hardware controllers | Must | None recorded | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-010.md` | Proposed |
| FR-011 | System must track ADA compliance per facility | Should | 2.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-011.md` | Proposed |

## Use cases

| ID | Title | Source path |
|---|---|---|
| UC-2.1 | Facility Hierarchy, Site/Zone/Bank/Unit CRUD | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.1.md` |
| UC-2.2 | Real-Time Dashboard with WebSocket Occupancy/Health | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.2.md` |
| UC-2.3 | MQTT Telemetry Ingestion and Storage | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.3.md` |
| UC-2.4 | ADA Compliance Tracking and Reporting | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.4.md` |
| UC-2.5 | Device Health Monitoring and Alerts | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.5.md` |

## Acceptance criteria

### FR-008

1. CRUD for each level.
2. Parent-child relationships.
3. ADA compliance tracking.
4. Geolocation support.

### FR-009

1. Occupancy percentage per zone.
2. Device health status.
3. Active alerts.
4. Data refreshes every 30 seconds.
5. Loads within 2 seconds.

### FR-010

1. Validates against schema.
2. Stored with tenant_id.
3. Threshold monitoring.
4. Supports 10,000+ devices.
5. Queryable within 5 minutes.

### FR-011

1. ADA parameters configured.
2. Compliance reports generated.
3. Non-compliance alerts.

## SSSS evidence

No SSSS evidence in scoped trees. The freeze manifest controller sections 6 to 9 in `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` contain no facility controller (no FacilityController row). This file therefore keeps every FR-008 to FR-011 status at Proposed. The manifest lists adjacent dated locker, location and dashboard controllers, for example `LocationController` in `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/LocationController.cs` (lineage 2025-06-15, Implemented dated) and `DashboardController` in `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/DashboardController.cs` (lineage 2025-06-15, Implemented dated). This task did not read that code, so this file does not claim those controllers as evidence for hierarchy CRUD, ADA tracking or MQTT ingestion behaviour.

## Ideals sources

- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/project-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/implementation-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/test-strategy.md`
- Story 2.1 Facility Hierarchy, Site/Zone/Bank/Unit CRUD, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/2.1.facility-hierarchy.story.md`
- Story 2.2 Real-Time Dashboard with WebSocket Occupancy/Health, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/2.2.real-time-dashboard.story.md`
- Story 2.3 MQTT Telemetry Ingestion and Storage, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/2.3.mqtt-telemetry.story.md`
- Story 2.4 ADA Compliance Tracking and Reporting, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/2.4.ada-compliance.story.md`
- Story 2.5 Device Health Monitoring and Alerts, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/2.5.device-health.story.md`
- Functional requirements FR-008 to FR-011 and use cases UC-2.1 to UC-2.5 under `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/`.

## Contradictions and open questions

- C-08 naming and counts. Position A: the ways-of-work catalog names this folder Facilities and titles the module Facility Management (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` Section 1). Position B: the BMAD epic names the same capability Facility and Locker Management (`ideals/ReSys.AnyLock/bmad-output/epics.md`), and the module carries 4 functional requirements against 5 Epic 2 stories (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-008.md` to `FR-011.md`; `ideals/ReSys.AnyLock/bmad-output/stories/`). Both positions stay recorded in `docs/05-projects/locksys/10-maintenance/contradiction-log.md` C-08. Open question: which story owns device health if FR-009 maps to story 2.5?
- C-03 trace gaps. Position A: the v2 planning trace records no story for FR-008 and no story for FR-010. Position B: stories 2.1 and 2.3 cover facility hierarchy and MQTT telemetry by title, and the readiness review records stories 2.1 to 2.3 among story files that cite no FR (`ideals/ReSys.AnyLock/bmad-output/stories/2.1.facility-hierarchy.story.md`; `ideals/ReSys.AnyLock/bmad-output/stories/2.3.mqtt-telemetry.story.md`; `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/10-maintenance/documentation-readiness-review.md`). Open question: does the traceability matrix record stories 2.1 and 2.3 as the owners of FR-008 and FR-010?
- Dashboard story mapping. Position A: FR-009 requires a real-time dashboard and its v2 trace cites story 2.5 (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-009.md`). Position B: story 2.2 titles the dashboard story and story 2.5 titles device health (`ideals/ReSys.AnyLock/bmad-output/stories/2.2.real-time-dashboard.story.md`; `ideals/ReSys.AnyLock/bmad-output/stories/2.5.device-health.story.md`). Open question: does FR-009 belong to story 2.2, to story 2.5, or to both?
- Module PRD story count. Position A: the module PRD lists seven user stories covering site creation, zone configuration, locker bank setup, locker unit configuration, dashboard, telemetry and ADA tracking (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` Section 5). Position B: BMAD lists five Epic 2 stories and merges site, zone, bank and unit work into story 2.1, then adds a separate device health story 2.5 with no module PRD user story of its own. Open question: does story 2.5 expand the module scope beyond the module PRD?
- Geolocation scope. Position A: FR-008 requires geolocation support and site GPS coordinates (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-008.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` F-FM-003). Position B: the module PRD puts geofencing and GPS based locker discovery out of scope (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` Section 8). Open question: does geolocation mean stored site coordinates only, or does it also mean discovery behaviour?
- C-01 implementation existence. Position A: the v2 SRS states that no requirement is evidenced as implemented or tested (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md`). Position B: SSSS code exists in four dated trees listed in `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` Sections 6 to 9. This file found no facility controller row, so FR-008 to FR-011 stay Proposed.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-008 | FR-008 | Create site, zone, bank and unit records, then assert parent and child links and an audited site creation with a default zone (test-strategy Section 3.1; checklist T100 to T103). |
| TH-FR-009 | FR-009 | Connect a dashboard client over WebSocket, assert occupancy, device health and alert updates, then load 1,000 lockers and assert completion within 2 seconds (test-strategy Section 3.3). |
| TH-FR-010 | FR-010 | Publish controller telemetry over MQTT, assert schema validation, storage with tenant_id, threshold alerting and load handling for 10,000 devices (test-strategy Section 3.2; checklist T110 and T130). |
| TH-FR-011 | FR-011 | Configure zone ADA reach height, force and touchless parameters, then assert stored parameters, hierarchy visibility and a generated compliance report (test-strategy Section 3.1). |
