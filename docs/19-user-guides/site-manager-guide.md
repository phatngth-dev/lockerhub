---
id: UG-SITE
title: LockSys Site Manager Guide (UG-SITE)
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A3-product-business-analyst
  - A8-frontend-accessibility-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "63fc369c2c6f3a45f349abeb5e719f0576be693e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 26514:2022
  - ISO/IEC/IEEE 15289
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Site Manager Guide (UG-SITE)

Status: Proposed. No live LockSys system backs the steps in this guide. Writers claim zero implementation evidence, zero test results, and zero approvals from this guide. The A18 Technical Documentation Engineer owns this guide with A3 product analysis input. The A3 Product and Business Analyst, the A8 Frontend and Accessibility Architect, and the A0 Documentation Architect review this guide.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial and support documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Who this guide serves

The Site Manager (ACT-03) uses this guide for assigned-site work: daily operations review, compartment inspection, exception queue triage, assignment oversight and manual override, maintenance dispatch, offline queue review, emergency opening requests, and zone acceptance with ADA commissioning checks. The Maintenance Technician (ACT-08) executes dispatched work orders under Section 8. The IT Admin (ACT-06) owns IT asset charging oversight in the asset region of the assigned site. The Support Agent (ACT-12) hands holder cases to the Site Manager (ACT-03) through the support case path.

The [role navigation permission matrix](../../design/docs/role-navigation-permission-matrix.md) (UX-RBAC) fixes the grant per role per surface. ACT-03 holds Full grant for facility, assignment, parcel oversight, and maintenance scopes on office web inside the assigned site (SEC-013). ACT-03 holds Assigned grant on the operator field application for site rounds under a roster assignment and Assigned attendant use at the kiosk inside the assigned site. ACT-03 holds zero custody edit and zero evidence export under the base grant. Evidence work routes to the Law Enforcement Officer (ACT-07) under custody rules or to a cleared administrator under SEC-019.

Prior iteration: writers link the [prior tenant admin guide](../05-projects/locksys/09-user/tenant-admin-guide.md) as the earlier record for Site Manager (ACT-03) dashboard, locker map, and assignment tasks on frames M1 and M2. This guide supersedes the ACT-03 portions of that prior guide and restates each step against the 69-ID screen inventory (57 priority plus 12 promoted appendix) with rebuilt frame files. Writers link the [prior user guide](../05-projects/locksys/09-user/user-guide.md) for courier deposit and recipient pickup task records the Site Manager (ACT-03) reads on oversight screens. Writers state evidence wording in Section 12 of this guide as the governing wording for site screens and read prior guide door wording as superseded by the ladder states in the screen inventory.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this guide.

## 2. Before you start

1. The Site Manager (ACT-03) holds an operator grant with a roster record naming the assigned site, the scope, and the grant dates before the first site task.
2. The Site Manager (ACT-03) signs in on the office sign-in screen (SCR-OFF-001) and completes MFA enrolment on first sign-in.
3. The Site Manager (ACT-03) confirms assigned site scope in the top bar and in the roster record before the Site Manager (ACT-03) opens site records.
4. The Site Manager (ACT-03) signs in on the operator field application at shift start under the roster assignment for field rounds (SCR-OPS-001 task list family).
5. The Site Manager (ACT-03) stops at a permission denied message and requests the grant through the tenant administrator path. The platform returns zero protected content on a denial with the next valid action in text.

Access duties hold across every task in this guide:

- The Site Manager (ACT-03) keeps the assigned site scope current and hands scope changes to the Tenant Admin (ACT-02) for a new roster record.
- The Site Manager (ACT-03) records a reason on manual override, zone hold, and emergency opening steps. The platform writes an audit record with actor, tenant, endpoint, and trace identity and zero credential values (SEC-025, SEC-026).
- The Site Manager (ACT-03) confirms holder identity through the support case path before credential actions and states zero PIN value in any record (SEC-006 to SEC-008 pattern).

Journey basis: [user journeys catalog](../02-business-analysis/user-journeys.md) (UJ-CAT) UJ-01 to UJ-05 carry Site Manager (ACT-03) decision points on acceptance, assignment, exception, and override steps. Screen basis: [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS) holds SCR-OFF, SCR-OPS, and SCR-KIOSK rows for every task in this guide.

## 3. Review daily operations

Screens: SCR-OFF-010 (operations dashboard), SCR-OFF-011 (locker map and compartment detail). Frames: `02-web-dashboard.png` in the [mockup screens folder](../../design/mockups/screens/02-web-dashboard.png) and `03-web-lockers-assignment.png` in the [mockup screens folder](../../design/mockups/screens/03-web-lockers-assignment.png), Proposed.

1. The Site Manager (ACT-03) signs in on SCR-OFF-001 and opens the operations dashboard (SCR-OFF-010) from the office web home.
2. The Site Manager (ACT-03) reads occupancy per zone, device health, and the alert list with text labels.
3. The Site Manager (ACT-03) filters and sorts the alert list and opens each alert in the assigned site scope.
4. The Site Manager (ACT-03) opens the locker map (SCR-OFF-011) from a dashboard alert or from the facility view.
5. The Site Manager (ACT-03) reads locker state in text, occupancy reading, maintenance state, and compliant locker flag on the compartment detail panel.
6. The Site Manager (ACT-03) places a faulty compartment in maintenance state and records the fault reference for dispatch in Section 8.

**Expected response.** The platform shows occupancy, device health, and alerts scoped to the assigned site with status in text and zero colour-only state (A11Y-004 pattern). A disconnect states the disconnect time in text and stops value patching until reconnection (STL state, SCR-OFF-010). An out-of-service compartment holds maintenance state in text on the detail panel and holds assignment at zero for the compartment.

## 4. Triage the exception queue

Screen: SCR-OFF-012 (exception queue and incident triage). Frame: `02-web-dashboard.png` in the [mockup screens folder](../../design/mockups/screens/02-web-dashboard.png) for the queue surface, Proposed. The screen inventory assigns SCR-OFF-012 a new frame for the office exception queue in the Phase 05 mockup set. Frame `20-deposit-jammed.png` in the [mockup screens folder](../../design/mockups/screens/20-deposit-jammed.png) covers the jam branch on the operator surface (SCR-OPS-011 in the rebuilt appendix), Proposed.

1. The Site Manager (ACT-03) opens the exception queue (SCR-OFF-012) from a dashboard alert or from the exception menu.
2. The Site Manager (ACT-03) reads the exception list per store code EX-01 to EX-10 with compartment identity, assignment identity, and linked work order in text.
3. The Site Manager (ACT-03) opens one exception record and reads door state, occupancy reading, and credential outcome for the held step.
4. The Site Manager (ACT-03) assigns a technician, freezes or releases a record, or escalates the case per Section 11.
5. The Site Manager (ACT-03) records an inspection request for a held step and hands field capture to Section 7.

**Expected response.** The platform holds each exception step at the strongest observed evidence and lists completed and failed ladder steps in text (PART state). A door fault holds the step and blocks a second command to the same door. An occupancy mismatch freezes parcel, rental, or custody state for the compartment and holds release behind an inspection record plus fresh hardware confirmation. Section 12 states the evidence wording rule in full.

## 5. Oversee assignments, custody records, and rental overrides

Screens: SCR-OFF-013 (assignment and custody oversight), SCR-OFF-022 (rental oversight and manual override). Frame: `03-web-lockers-assignment.png` in the [mockup screens folder](../../design/mockups/screens/03-web-lockers-assignment.png), Proposed.

1. The Site Manager (ACT-03) opens assignment and custody oversight (SCR-OFF-013) from the operations menu.
2. The Site Manager (ACT-03) filters assignment records by lifecycle and opens one parcel, rental, asset, or evidence record.
3. The Site Manager (ACT-03) reads assignment identity, compartment identity, door evidence, and occupancy evidence apart on the record.
4. The Site Manager (ACT-03) opens the rental record (SCR-OFF-022) and applies a manual override pair with a recorded reason: the Site Manager (ACT-03) releases the original assignment and creates the replacement assignment.
5. The Site Manager (ACT-03) confirms the affected holder notice state and the settlement line on the override record.

**Expected response.** The platform records the override pair as release record plus replacement assignment plus holder notice, each with actor and timestamp. A partial outcome lists completed and failed steps and holds the pair open (PART state). Evidence records stay apart by lifecycle on SCR-OFF-013 and hold zero custody edit under the ACT-03 base grant. Writers state override policy past the recorded pair as Proposed in the screen inventory.

## 6. Dispatch and close maintenance work

Screens: SCR-OFF-017 (maintenance work orders), SCR-OPS-007 (work order execution and repair checklist). Frame: `16-maintenance-workorders.png` in the [mockup screens folder](../../design/mockups/screens/16-maintenance-workorders.png), Proposed. The appendix maps the frame to SCR-OFF-027 in the rebuilt pack and the inventory main table maps SCR-OFF-017 to the same task family.

1. The Site Manager (ACT-03) opens maintenance work orders (SCR-OFF-017) from an exception record or from the maintenance menu.
2. The Site Manager (ACT-03) creates a work order with priority, compartment identity, fault reference, and linked exception record.
3. The Site Manager (ACT-03) assigns the work order to the Maintenance Technician (ACT-08) inside the roster scope and schedules the visit.
4. The Maintenance Technician (ACT-08) records test readings and parts use on the field checklist (SCR-OPS-007) and submits the work order for verification.
5. The Site Manager (ACT-03) closes the work order on verification readings and returns the compartment to service on the locker map (SCR-OFF-011).

**Expected response.** The platform holds the compartment in maintenance state during repair and holds assignment at zero for the compartment. A second command to a jammed door stays blocked during the work order (EX-03 posture). Closure records test result, parts use, and verification actor on the work order history. Writers state preventive maintenance scheduling depth and parts inventory depth as later inventory-only screens in the screen inventory Section 8.

## 7. Record the inspection a held step waits for

Screen: SCR-OPS-008 (inspection record capture). The screen inventory assigns SCR-OPS-008 a new frame in the Phase 05 mockup set. The rebuilt frame pack holds zero dedicated inspection frame file in the `design/mockups/screens/` listing at issue. Frame `05-operator-offline-sync.png` in the [mockup screens folder](../../design/mockups/screens/05-operator-offline-sync.png) covers the offline queue surface the Site Manager (ACT-03) reviews in Section 10, Proposed.

1. The Site Manager (ACT-03) opens the exception record (SCR-OFF-012) for a held deposit, pickup, custody, rental, or check-in step.
2. The Site Manager (ACT-03) records the on-site inspection (SCR-OPS-008) with compartment identity, occupancy reading, and a note in text.
3. The Site Manager (ACT-03) attaches a photo record where the tenant approves photo attachment for the site.
4. The Site Manager (ACT-03) saves the inspection record and reads the record identity back on the exception record.

**Expected response.** The platform joins the inspection record to the held step and holds completion behind fresh hardware confirmation after the inspection. An occupancy mismatch clears on inspection record plus hardware confirmation agreeing with item state. A power or network restore reconciles each in-flight step from the hardware restore report plus the inspection record, with zero step completing from pre-loss intent (EX-07 posture).

## 8. Request an emergency opening

Screen: SCR-OPS-009 (emergency opening request). The screen inventory assigns SCR-OPS-009 a new frame in the Phase 05 mockup set. The rebuilt frame pack holds zero emergency opening frame file in the `design/mockups/screens/` listing at issue.

**Proposed dual control.** Writers state the dual control rule as the Proposed default pending the A12 ruling recorded in UX-RBAC Section 8. One person completes zero emergency opening alone under the Proposed default. Writers record the per-tenant policy variation as Contradictory.

1. The Site Manager (ACT-03) opens the incident record (SCR-OFF-012) for the compartment and records authorizer, reason, and time before actuation.
2. The Site Manager (ACT-03) names a second authorized person and records the second person identity on the request (SCR-OPS-009).
3. The second authorized person, distinct from the authorizer in step 1, confirms the request on the record before the platform issues the emergency command.
4. The Site Manager (ACT-03) reads door state before and after the opening and records the post-opening inspection in Section 7.

**Expected response.** The platform writes a custody-grade audit event with door state before and after, enters the action into post-action review, and alerts the Security Auditor (ACT-11). A single-person attempt fails under the Proposed dual control default with zero actuation. Writers trace the rule to SEC-027 and SAF-008 in the screen inventory linked requirements.

## 9. Accept zones into service and run ADA commissioning checks

Screens: SCR-OFF-006 (facility hierarchy builder), SCR-OFF-007 (facility and device acceptance), SCR-OFF-011 (locker map and compartment detail). Frames: `13-facilities-devices.png` in the [mockup screens folder](../../design/mockups/screens/13-facilities-devices.png) and `03-web-lockers-assignment.png` in the [mockup screens folder](../../design/mockups/screens/03-web-lockers-assignment.png), Proposed.

**ADA commissioning checks pointer.** Writers state the commissioning check sequence in this section as a pointer. The hardware integrator guide in Phase 14 (sibling writer, title in words) owns the device commissioning sequence for ACT-10. The FR-011 floor and the zone acceptance hold in this section govern the Site Manager (ACT-03) decision. Writers claim zero measured reach, guidance surface, or hardware performance value from this guide.

1. The Site Manager (ACT-03) opens the facility hierarchy builder (SCR-OFF-006) and reads compartment counts and the compliant locker count per facility in text.
2. The Site Manager (ACT-03) compares the compliant count against the FR-011 floor: at least 5 percent of lockers and no fewer than one of each locker type.
3. The Site Manager (ACT-03) opens facility and device acceptance (SCR-OFF-007) and reads zone list, device test result, and telemetry state per zone.
4. The Site Manager (ACT-03) accepts each zone with a passing provisioning test and holds each zone with a failed test or an ADA count below the floor.
5. The Site Manager (ACT-03) records a remediation plan for a held zone and reads enabled zones in assignment-ready state on the locker map (SCR-OFF-011).

**Expected response.** The platform enables assignment per accepted zone and holds held zones closed (PART state). An ADA count below the FR-011 floor flags the facility in text on SCR-OFF-006 and alerts the Site Manager (ACT-03) before remaining zones open. Applicability of the count per facility class reads Unknown pending the compliance owner. Writers state compartment flagging on SCR-OFF-011 in text with zero colour-only state.

## 10. Review the offline queue at the assigned site

Screen: SCR-OPS-006 (offline queue). Frame: `05-operator-offline-sync.png` in the [mockup screens folder](../../design/mockups/screens/05-operator-offline-sync.png), Proposed.

1. The Site Manager (ACT-03) opens the offline queue (SCR-OPS-006) from the connectivity banner on the operator surface or from the exception queue (SCR-OFF-012).
2. The Site Manager (ACT-03) reads each queued item with correlation identity, queue time, send state, and reconciliation result in text.
3. The Site Manager (ACT-03) retries a send for a queued action report and reads the reconciliation result after platform contact restores.
4. The Site Manager (ACT-03) discards a conflicted queued item with a recorded reason after the platform reconciliation record states the evidence join.

**Expected response.** The queue holds action reports and denial events from operators and technicians at the site. The queue opens zero door, confirms zero deposit, and completes zero custody step. Writers state the offline presentation rule as Unknown with a fail-closed Proposed default: zero cached credential opens a door with zero platform-validated, unexpired command (SEC-009, AC-026 pattern in the screen inventory). Acceptance rules stay UNKNOWN pending the SEC-009 ruling; queue review opens zero door and completes zero custody step. On reconnect the platform reconciles each queued item from the hardware restore report plus an inspection record and deduplicates on the correlation identity.

## 11. Exception paths

| Code | Exception the Site Manager (ACT-03) triages | Platform posture (Proposed) | Actor step |
|---|---|---|---|
| EX-01 | Device offline at the assigned bank | The platform refuses new door commands to the offline controller, holds the assignment pending, and alerts the Site Manager (ACT-03). | The Site Manager (ACT-03) opens SCR-OFF-012, holds the assignment, and offers a compartment behind a connected controller where one exists (Section 4). |
| EX-02 | Wrong compartment opened | The platform compares opened compartment identity with assigned compartment identity, blocks the completion record, keeps item state unchanged, and alerts the Site Manager (ACT-03) with both identities. | The Site Manager (ACT-03) freezes the compartment and routes the case to inspection in Section 7. |
| EX-03 | Door jam or door not closed | The platform holds the step in door-fault state, blocks a second command to the same door, and opens a maintenance task. | The Site Manager (ACT-03) dispatches a work order in Section 6 and holds the compartment out of assignment. Frame `20-deposit-jammed.png` covers the operator jam surface. |
| EX-04 | Occupancy mismatch | The platform freezes custody and rental state for the compartment and holds release behind an inspection record plus fresh hardware confirmation. | The Site Manager (ACT-03) records the inspection in Section 7 and holds release until readings agree. |
| EX-05 | Duplicate or stale door command | Each command carries correlation identity and expiry. The platform and the controller reject a duplicate identity and reject an expired command. | The Site Manager (ACT-03) reads the rejection record on SCR-OFF-012 and holds reissue behind a fresh command identity. |
| EX-06 | Credential failure, lockout, or lost credential | The platform counts failures, locks at five failures, revokes at ten failures, and routes recovery through holder verification. | The Site Manager (ACT-03) hands the holder case to the Support Agent (ACT-12) through SCR-OFF-021 and approves replacement issue after revocation records complete. |
| EX-07 | Power or network loss mid-cycle | The platform reconciles each in-flight step from the hardware restore report plus an inspection record. Zero step completes from pre-loss intent. | The Site Manager (ACT-03) records the inspection in Section 7 after the restore report lands. |
| EX-08 | Unclaimed item or overdue hold | The platform sends threshold and escalation notices per tenant schedule. Writers state hold timing values as Contradictory and hard-code zero value in this guide. | The Site Manager (ACT-03) initiates return-to-sender at the governing hold value and hands collection to the Courier (ACT-05) task list (SCR-OPS-005 family). |
| EX-09 | Emergency opening | A named authorizer and a second authorized person record reason and time before actuation under the Proposed dual control default. | The Site Manager (ACT-03) runs Section 8 and records the post-opening inspection. |
| EX-10 | Damaged locker or disputed custody | The platform preserves condition records and audit trail, freezes transfers for the item, and routes disposition to the custodian role. | The Site Manager (ACT-03) records damage with photo evidence where the tenant approves and freezes the record on SCR-OFF-012. |

Writers take EX-01 to EX-10 definitions from the [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-CAT) Section 2.

## 12. Evidence wording: assignment, command, door, and occupancy

Writers state the strongest observed evidence in each screen and record. The Site Manager (ACT-03) reads the wording at each stage as follows:

| Wording on screen or record | Evidence behind the wording | Advance the wording supports |
|---|---|---|
| Assignment recorded | Software authorization matched a compartment to one assignment. | Assignment state only. Occupancy holds zero value from an assignment record. |
| Command submitted | The platform issued a door command with correlation identity and expiry. | Intent state only. Door state holds zero value from a command record. |
| Device acknowledged | The controller accepted the command. | Acceptance state only. |
| Door observed open / door observed closed | The hardware report states door state for the assigned compartment. | Door state for the reported compartment. |
| Occupancy confirmed occupied / empty | The occupancy reading agrees with item state for the compartment. | Occupancy state for the reported compartment. |
| Deposit recorded / pickup recorded / custody event written / rental released | Door closed plus occupancy confirmation joined the holder confirmation. | Business step completion for the joined record. |

Writers trace the wording rule to the SCR-OPS-004 deposit ladder and the SCR-REC-007 pickup ladder in the [screen inventory](../../design/docs/screen-inventory.md): command submitted, device acknowledged, door observed open, parcel placed or removed with door closed by the holder, occupancy confirmed, and the deposit or pickup recorded. A wrong-compartment report (EX-02) and an occupancy mismatch (EX-04) block the completion record and alert the Site Manager (ACT-03) with both identities or both readings. The Site Manager (ACT-03) holds every held step at the ladder stage the hardware evidence supports and records the stage in text on SCR-OFF-012.

## 13. Escalation and related procedures

Escalation pointer: the Phase 14 support model and service catalog document (sibling writer, title in words) owns support tiers, service desk intake, and the escalation ladder for site cases. The Phase 14 incident intake and escalation document (sibling writer, title in words) owns intake and severity routing for holder cases. The [incident response and security operations document](../12-security/incident-response-and-security-operations.md) (SEC-IR) owns incident tiers Tier 1 to Tier 4 and containment order. The Site Manager (ACT-03) escalates holder cases to the Support Agent (ACT-12), device faults to the Hardware Integrator (ACT-10), and security disposition to the Security Architect function under SEC-IR. Writers state support tier thresholds and response clocks as Unknown pending the support model record. This guide mints zero rival tier ladder.

Related runbooks from the [runbook index](../15-platform-operations/runbooks/index.md):

| Runbook | Use in this guide |
|---|---|
| [RB-01 Fleet offline](../15-platform-operations/runbooks/rb-01-device-fleet-offline.md) | Device fleet offline reports across the assigned site (EX-01 at fleet scale). The Site Manager (ACT-03) joins the Incident Commander on site scope. |
| [RB-02 Controller compromise](../15-platform-operations/runbooks/rb-02-controller-compromise.md) | Duplicate controller certificate or second concurrent session at the assigned site. |
| [RB-04 Broker outage](../15-platform-operations/runbooks/rb-04-broker-outage.md) | Queue depth growth affecting site device reports or operator sync (Section 10). |
| [RB-05 Mass credential revocation](../15-platform-operations/runbooks/rb-05-mass-credential-revocation.md) | Mass lockout pattern or compromised credential set at the assigned site. |
| [RB-06 Door jam surge](../15-platform-operations/runbooks/rb-06-door-jam-surge.md) | Door fault surge at the assigned site (EX-03 batch). The Site Manager (ACT-03) owns site execution with the Maintenance Technician (ACT-08). |

## 14. Traceability and status note

Writers trace dashboard tasks to FR-009 and FR-010, facility and acceptance tasks to FR-008 to FR-011, assignment oversight to FR-012 to FR-017, credential handoffs to FR-018 to FR-024, parcel and return tasks to FR-025 to FR-030, and maintenance tasks to FR-061 to FR-066 in the screen inventory linked requirements. Writers trace screens to SCR-OFF-001, SCR-OFF-006, SCR-OFF-007, SCR-OFF-010 to SCR-OFF-013, SCR-OFF-017, and SCR-OFF-022, and SCR-OPS-006 to SCR-OPS-009 in the [screen inventory](../../design/docs/screen-inventory.md), with rebuilt frame coverage in the screen inventory appendix for frames `02-web-dashboard.png`, `03-web-lockers-assignment.png`, `05-operator-offline-sync.png`, `13-facilities-devices.png`, `16-maintenance-workorders.png`, and `20-deposit-jammed.png`. Writers trace journeys to UJ-01 to UJ-05 in the [user journeys catalog](../02-business-analysis/user-journeys.md). Writers trace grants to SEC-011 to SEC-014, SEC-019, SEC-025 to SEC-027, and SAF-001 to SAF-008 in UX-RBAC and the screen inventory.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this guide Proposed and claim zero implementation evidence, zero test evidence, and zero approval from this guide.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 14 draft (UG-SITE): daily operations, exception triage, assignment oversight, maintenance dispatch, inspection capture, emergency opening, zone acceptance with ADA pointer, and offline queue review with SCR and frame ties, EX paths, and RB pointers | Pending A3, A8, and A0 review |
