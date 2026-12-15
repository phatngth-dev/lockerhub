# IT assets module

LockSys module file for IT Asset Management. Epic 6 carries stories 6.1 to 6.6. Functional requirements FR-031 to FR-036 come from the v2 functional set. The module plan lives in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/`. Every requirement in this file carries status `Proposed`: ideals sources state each requirement and the freeze manifest search found no asset controller in the scoped SSSS trees.

## Purpose

The IT assets module manages enterprise devices through registration, checkout, check-in, charging, and maintenance. An IT administrator registers devices with metadata. An employee checks out a charged device. The employee returns the device and the system updates its status and releases the locker. The system monitors charging in real time, schedules preventive maintenance, and integrates with MDM and CMDB systems. The module PRD states the problem in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/prd.md` Section 3: manual checkout loses assets, leaves devices uncharged, and creates compliance gaps. The project plan scopes the work in `it-assets/project-plan.md` Section 1: checkout and check-in, charging-aware assignment, maintenance scheduling, and MDM/CMDB integration.

## Actors

The module PRD names four personas in Section 4 of `it-assets/prd.md`. The table restates each persona and the need the PRD assigns to it.

| Actor | Role in the module | Key need stated in the PRD |
|---|---|---|
| IT Admin | Corporate IT asset manager | Asset inventory, checkout and return tracking, ITSM sync, compliance |
| Employee | Device end user | Quick checkout, reliable device, easy return |
| Site Manager | On-site operational manager | Device availability dashboard, maintenance coordination |
| Technician | Hardware maintenance | Device inspection, break-fix workflow, firmware updates |

## Restated requirements

The table restates FR-031 to FR-036 from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`. Each row names the v2 functional file that owns the statement. All rows carry status `Proposed`.

| ID | Statement | Priority | Story | Ideals source (v2 functional FR path) | Status |
|---|---|---|---|---|---|
| FR-031 | The system must register IT assets with metadata. | Must | 6.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-031.md` | Proposed |
| FR-032 | The system must support the checkout workflow with a charging check. | Must | 6.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-032.md` | Proposed |
| FR-033 | The system must support the check-in workflow. | Must | 6.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-033.md` | Proposed |
| FR-034 | The system must monitor charging status in real time. | Should | 6.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-034.md` | Proposed |
| FR-035 | The system must schedule preventive maintenance. | Should | 6.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-035.md` | Proposed |
| FR-036 | The system must integrate with MDM and CMDB systems. | Could | 6.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-036.md` | Proposed |

## Use cases

The v2 use case set derives one use case per BMAD story. Each file in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/` states planning intent only and marks the lifecycle status as backlog. The v2 set names the IT Administrator as the primary actor for all six use cases. The module PRD assigns execution to the employee at checkout and check-in. The Contradictions section records the actor mismatch.

| Use case | Title | Primary actor | Story |
|---|---|---|---|
| UC-6.1 | IT Asset Registration with Metadata | IT Administrator | 6.1 |
| UC-6.2 | IT Asset Checkout Workflow with Charging Check | IT Administrator | 6.2 |
| UC-6.3 | IT Asset Check-In Workflow | IT Administrator | 6.3 |
| UC-6.4 | Real-Time Charging Status Monitoring | IT Administrator | 6.4 |
| UC-6.5 | Preventive Maintenance Scheduling for IT Assets | IT Administrator | 6.5 |
| UC-6.6 | MDM/CMDB Integration for IT Asset Discovery | IT Administrator | 6.6 |

## Acceptance criteria

The extract in `fr-statements.md` lists the acceptance criteria per FR. The subsections restate each list in full.

### FR-031 Asset registration with metadata

1. The system creates, reads, updates, and deletes asset records.
2. The system records the device type.
3. The system records the serial number.
4. The system records ownership.
5. The system tracks asset status.

### FR-032 Checkout workflow with charging check

1. The system validates authorization.
2. The system checks battery level at 80 percent or higher.
3. The system assigns a charging locker.
4. The system records the checkout.
5. The system sends a confirmation.

### FR-033 Check-in workflow

1. The system validates device condition.
2. The system updates asset status.
3. The system releases the locker.
4. The system logs the check-in.

### FR-034 Real-time charging monitoring

1. The system tracks battery level.
2. The system tracks charging status.
3. The system alerts on charging failure.
4. The system integrates charging status into the dashboard.

### FR-035 Preventive maintenance scheduling

1. The system schedules maintenance from usage.
2. The system sends automated alerts.
3. The system creates work orders.
4. The system locks the asset during maintenance.

### FR-036 MDM and CMDB integration

1. The system connects to the MDM.
2. The system syncs with the CMDB.
3. The system discovers assets.
4. The system reports compliance.

## SSSS evidence

The freeze manifest search found no controller with Asset in its name in the four scoped trees (`locker-hub-apis`, `lockerrental`, `api-server-locker-hub`, `locker-rental-apis`). The manifest does record item and inventory controllers in the two rental lineages. The table lists those adjacent controllers with lineage dates. The mapping from item controllers to IT assets stays unconfirmed, so every FR in this module keeps status `Proposed`.

| SSSS path | Lineage date | Status | Relates to |
|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/ItemController.cs` | 2025-06-15 (folder name) | Implemented (2025-06-15) | Adjacent item inventory; asset mapping unconfirmed |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/InventoryTransactionController.cs` | 2025-06-15 (folder name) | Implemented (2025-06-15) | Adjacent inventory transactions; checkout mapping unconfirmed |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/ReturnItemController.cs` | 2025-06-15 (folder name) | Implemented (2025-06-15) | Adjacent item return; check-in mapping unconfirmed |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/ItemController.cs` | 2024-06-29 (folder name) | Implemented (2024-06-29) | Adjacent item inventory, earlier snapshot |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/InventoryTransactionController.cs` | 2024-06-29 (folder name) | Implemented (2024-06-29) | Adjacent inventory transactions, earlier snapshot |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/ReturnItemController.cs` | 2024-06-29 (folder name) | Implemented (2024-06-29) | Adjacent item return, earlier snapshot |

No asset-specific controller exists in the scoped trees. Open question: does any SSSS tree outside the scoped lineages hold the asset checkout code, or does the new set build the module fresh from the ideals plan?

## Ideals sources

- Module PRD: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/prd.md` (freeze manifest status Verified, modified 2026-08-29)
- Project plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/project-plan.md`
- Implementation plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/implementation-plan.md`
- Test strategy: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/test-strategy.md`
- V2 functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-031.md` to `FR-036.md`
- V2 use cases: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.1.md` to `UC-6.6.md`
- BMAD stories: 6.1 IT Asset Registration with Metadata (backlog, `6.1.asset-registration.story.md`); 6.2 IT Asset Checkout Workflow with Charging Check (backlog, `6.2.asset-checkout.story.md`); 6.3 IT Asset Check-In Workflow (backlog, `6.3.asset-checkin.story.md`); 6.4 Real-Time Charging Status Monitoring (backlog, `6.4.charging-monitor.story.md`); 6.5 Preventive Maintenance Scheduling for IT Assets (backlog, `6.5.preventive-maintenance.story.md`); 6.6 MDM/CMDB Integration for IT Asset Discovery (backlog, `6.6.mdm-integration.story.md`), all under `ideals/ReSys.AnyLock/bmad-output/stories/`

## Contradictions and open questions

- The v2 use cases name the IT Administrator as primary actor for checkout (UC-6.2) and check-in (UC-6.3). The module PRD assigns both actions to the employee and gives the IT Admin the registry and sync duties. Open question: which actor model governs the new set?
- The module PRD adds asset pools, RFID-verified checkout with photo capture, shift-based auto-assignment, and a break-fix workflow with vendor RMA (F-IT-001 to F-IT-043). FR-031 to FR-036 state none of those behaviours except charging-aware checkout and MDM/CMDB sync. Open question: do pools, shift assignment, and break-fix enter the new module scope?
- FR-036 priority reads Could and names a generic MDM/CMDB connector. The module PRD requires bi-directional sync with ServiceNow CMDB, Jamf, and Intune, with conflict resolution and retry (F-IT-030 to F-IT-034). Open question: which connectors and which sync direction does the new set promise?
- FR-035 schedules preventive maintenance for IT assets and creates work orders. The maintenance module owns work orders and preventive maintenance as well (FR-061 to FR-066 in the same v2 set). Open question: does this module raise a maintenance request, or does it own scheduling and work order creation?
- Checkout duration targets conflict. The module PRD non-functional requirement NFR-IT-001 allows 2 minutes from badge scan to door open. The project plan and the test strategy set checkout under 60 seconds. Open question: which bound acceptance testing uses.
- The module PRD excludes software deployment, license management, procurement, and device wiping (Section 8) and assigns them to MDM products. FR-036 compliance reporting sits close to license compliance. Open question: where does compliance reporting stop inside this module?

## Test hooks

Each hook traces one FR to the module test strategy in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/test-strategy.md`.

| Hook | FR | Test hook from the test strategy |
|---|---|---|
| TH-FR-031 | FR-031 | Unit tests for asset CRUD (#T600) cover registration; the strategy scope lists asset registration in Section 1. |
| TH-FR-032 | FR-032 | Section 2.1 tests successful checkout and rejects checkout below 80 percent battery; unit tests cover checkout validation (#T601). |
| TH-FR-033 | FR-033 | The end to end test covers the complete asset lifecycle (#T620); the strategy scope lists the check-in workflow in Section 1. |
| TH-FR-034 | FR-034 | Section 2.2 tests real-time charging status updates and failure alerts; unit tests cover battery monitoring (#T602). |
| TH-FR-035 | FR-035 | Section 2.2 tests the maintenance alert at the usage threshold; the end to end test covers maintenance scheduling (#T621). |
| TH-FR-036 | FR-036 | Integration tests cover the MDM connector (#T610); the strategy scope lists MDM/CMDB integration in Section 1. |
