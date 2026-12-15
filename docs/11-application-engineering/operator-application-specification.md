---
id: APP-OPERATOR
title: LockSys Operator Application Specification
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A3-product-business-analyst
  - A10-iot-hardware-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "a264d624500ceb3e20cc14763104bfcc0e6eef95"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Operator Application Specification (APP-OPERATOR)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this specification with input from the Product and Business Analyst (A3) and the IoT and Hardware Architect (A10). The Documentation Architect (A0) reviews this specification. No rule in this specification carries Approved status. Writers claim zero implementation evidence and zero test result from this specification.

## 1. Purpose and basis

Writers specify the operator field application (SURF-02) for the Frontend and Accessibility Architect duties in Phase 07 activity 3: tasks, scanning, deposit, pickup exception assists, maintenance execution, device diagnostics, network loss, and the offline queue. The operator surface serves ACT-05 (Courier) and ACT-08 (Maintenance Technician). ACT-03 (Site Manager) receives escalations from this surface and verifies returns to service. ACT-12 (Support Agent) owns recipient recovery cases and hands site work to the operator through work orders.

Writers take screen duties from SCR-OPS-001 to SCR-OPS-011 in the [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS), rendered frames 04 (deposit), 05 (offline queue), 19 (notifications), and 20 (jammed deposit) in the design frame pack, journey steps from UJ-02 and UJ-03 in the [user journeys catalog](../02-business-analysis/user-journeys.md) (UJ-CAT), exception classes EX-01 to EX-10 from the [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-CAT), credential and lockout rules from the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT), and interface duties from IFR-011 and IFR-012 and device duties DEV-005 to DEV-017 in the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite SCR, EX, IFR, DEV, SEC, and CMD labels as trace anchors and claim zero implementation from a citation.

Checker note for parallel writers: Phase 07 writers produce sibling documents in the same run. Writers reference sibling Phase 07 documents by title in words and link no sibling Phase 07 file from this specification. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

**Form factor.** Writers design responsive web and PWA behaviour for this surface. The native application form stays Proposed pending DEC-P00-01 (PWA-first). Writers design zero native-only behaviour in this specification. The ACT-08 on-site surface form stays Unknown in SM-MAINT, so Section 7 states execution duties with the form open.

**Evidence rule.** Rule PHY-RULE-1 in the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) governs each door screen in this specification: software authorization records an attempt, and sensor or inspection evidence records an outcome. Writers state the strongest observed evidence on each step. The screen states "command submitted" after issue, "device acknowledged" after acknowledgement, "door observed open" after the hardware report, and "deposit recorded" after closure plus occupancy confirmation. No screen states "opened" or "completed" on software intent.

## 2. Task list and assigned site (SCR-OPS-001)

Entry: operator sign-in. The session binds one actor, one tenant scope, and one role set under IFR-011 (courier scope for ACT-05, technician scope for ACT-08). Table 1 states the task list duties.

| Element | Screen duty |
|---|---|
| Assigned site | The header names tenant, site, and zone in text. The operator confirms the assigned site before the first task opens. |
| Task entries | Each entry names task type (deposit, collection, pickup assist, work order), parcel or work order reference, compartment identity where assigned, and priority in text. Colour carries zero task state alone (A11Y-004). |
| Empty state | A task list with zero entries shows an empty message in text and a refresh action. The screen invents zero task. |
| Refresh | The operator refreshes the list. The platform returns cursor-paged results under IFR-006. A refresh failure keeps the last loaded list and shows the stale state. |
| Stale state | A disconnect shows the disconnect time in text and stops value patching until reconnection (A11Y-003). The screen keeps focus, sort, and filter values across a realtime update. |
| Offline state | The screen shows the offline banner with the queue count from Section 8. Task actions that need a door command stay unavailable. |

## 3. Scan and lookup (SCR-OPS-002)

Entry: a deposit, collection, assist, or work order task from SCR-OPS-001. The operator scans a code or types the code. Manual entry mirrors each scan action for operators with zero scanner access (A11Y-007). Table 2 states each lookup key.

| Lookup key | Screen shows | Screen writes |
|---|---|---|
| Parcel assignment code (FR-025, FR-026) | Parcel reference, recipient reference in code form (frame 04 shows recipient C-118), compartment identity after assignment, size class | Assignment bind audit event through the platform. Lookup starts zero custody. |
| Recipient reference | Recipient reference code and site name. The screen shows zero credential value and zero contact detail for a recipient lookup. | Denial or lookup record where the platform requires a record. |
| Manifest code (Proposed lookup key) | The parcel tasks loaded for the run, each with parcel reference and task state. Writers hold the manifest aggregate model as an Assumption pending A3 review. | Zero custody step. Each parcel task keeps a separate task entry. |
| Work order code | Work order reference, priority, compartment or device identity, schedule window | Task open record under SM-MAINT (Section 7). |

A no-match result shows a denied message naming the lookup action and the entered reference in text, with zero protected content. The operator retries with manual entry or routes the task to ACT-03 through the exception path in Section 9.

## 4. Deposit flow and evidence ladder (SCR-OPS-003, SCR-OPS-004)

Entry: SCR-OPS-002 with a valid assignment code. Frame 04 renders this flow. SM-PARCEL in the [state machine index](../03-domain/state-machines/index.md) owns the parcel states. Table 3 states the ladder. Each step names the target compartment in the visible label and in the screen reader label (A11Y-004, A11Y-007).

| Ladder step | SM-PARCEL state | Screen wording | Evidence shown |
|---|---|---|---|
| Credential accepted | DepositPending | "Credential accepted for Locker L-08" with compartment in text | Compartment identity, presenter role, assignment reference |
| Command submitted | DepositAwaitingConfirmation | "Command submitted" | Command reference CMD-8841 in frame 04, issue time, compartment identity |
| Device acknowledged | DepositAwaitingConfirmation | "Device acknowledged" | Acknowledgement time beside the command reference. Acknowledgement proves transport receipt and proves zero door fact (DEV-007). |
| Door observed open | DepositAwaitingConfirmation | "Door observed open" | Door report reference for the assigned compartment, device time beside platform receipt time |
| Parcel placed, door closed by operator | DepositAwaitingConfirmation | "Parcel placed and door closed by operator" | Operator confirmation action. The operator confirms placement after the door observed open report. |
| Occupancy confirmed | StoredAwaitingPickup on match | "Occupancy confirmed" | Occupancy report reference with the value in text. Occupancy proves an item-presence signal and proves zero item identity (DEV-012). |
| Deposit recorded | StoredAwaitingPickup | "Deposit recorded" | Completion record joining compartment identity and correlation identity. The platform sends the recipient notice after this step. The platform sends zero notice for an unconfirmed deposit (SM-PARCEL). |

The operator places the parcel after the door observed open step and closes the door. The screen offers a cancel action before command issue. After command issue the screen replaces cancel with report fault and contact support actions. One correlation identity causes at most one door actuation and at most one business effect (SEC-021). The screen disables a retry of the same correlation after the first recorded outcome. A duplicate acknowledgement reconciles to the single recorded effect.

Frame 20 renders the jammed variant (SCR-OPS-011). After the sample timer in the frame, the door sensor still reports open. The frame timer value carries a sample label. The command confirmation timeout value reads Unknown per device profile (SM-DOOR, owner A10). The halted screen in Section 9 governs each halt from this state.

## 5. Pickup exception assists (SCR-OPS-005)

The recipient owns the pickup at SCR-REC-007 in the end-user specification. ACT-12 owns credential recovery. ACT-03 owns site exceptions. The operator assists at the bank under Table 4 duties and completes zero recipient step from the operator surface.

| Assist trigger | Operator duty |
|---|---|
| Recipient credential expired, locked, or revoked | The operator confirms the compartment identity from the record and directs the recipient to the support path. The operator reveals zero credential value and issues zero new credential. |
| Recipient reports a door fault | The operator opens the fault path in Section 9, keeps clear of the door, and records the compartment and command references. The operator issues zero second command to the faulted door. |
| Recipient present, record shows pickup pending | The operator confirms holder presence against the record reference and reports each hardware state in text. The operator records zero holder confirmation as a pickup. |
| Overdue parcel collection (SCR-OPS-005) | The operator scans the parcel code, confirms the compartment, and follows the deposit ladder in reverse: command submitted, device acknowledged, door observed open, parcel removed and door closed by operator, empty occupancy confirmed, return recorded (SM-PARCEL ReturnedToSender). |

## 6. Maintenance execution (SCR-OPS-007)

Entry: a work order task from SCR-OPS-001. SM-MAINT owns the work order states: Raised, Triaged, AssignedScheduled, InProgress, Blocked, OnHoldOffline, RepairRecordedAwaitingVerification, VerificationFailed, ReturnedToService, Closed, Cancelled. Table 5 states the screen duties per state group.

| State group | Screen duty |
|---|---|
| AssignedScheduled | The screen shows priority, compartment or device identity, schedule window, and parts reserved where the task needs parts. The technician accepts the task in text. |
| InProgress | The technician records each repair step, parts use, and test result. The platform marks the compartment out of assignment at task start. Test commands issue under SM-DOOR with correlation identities. |
| Blocked | The technician records the blocker (parts shortage, persistent jam, scope escalation). The compartment stays out of assignment. The screen routes the block to ACT-03 and, for a persistent jam, to ACT-10. |
| OnHoldOffline | The technician records on-site findings. The work order holds open until telemetry confirms restored state or ACT-03 accepts the on-site verification record. The record marks the evidence source. |
| RepairRecordedAwaitingVerification | The technician submits work performed, parts consumed, and test readings. Command issue and acknowledgement pass zero test. |
| VerificationFailed | The screen shows the failed readings in text and returns the task to the technician with a revised plan action. |
| ReturnedToService, Closed | ACT-03 verification records the return. The technician confirms closure in the record. Repair completion alone returns zero compartment to assignment. |

## 7. Device diagnostics (SCR-OPS-008)

The diagnostics view shows readings from hardware reports for one compartment or controller. Writers hold each signal as Unknown per manufacturer, model, controller revision, and firmware version until a device profile record states support for the signal (DEV-011 to DEV-014, owner A10). Table 6 states the display rule per signal.

| Signal | Screen shows where the model reports the signal | Screen shows where the model reports zero signal |
|---|---|---|
| Door state (DEV-011) | Closed, ajar, or open in text with report time | "Unknown for this model" with a route to an inspection record (SCR-OPS-008) |
| Latch state | Engaged or released in text with report time | "No latch report" in text |
| Occupancy (DEV-012) | Occupied-sensed or empty-sensed in text with report time and stale flag after a disconnect | "No occupancy report" in text. Zero value in the display implies an empty compartment. |
| Tamper (DEV-013) | Alert state in text with alert time | "No tamper signal on this model" where the profile records absence. Absence states zero tamper detection for the model. |
| Telemetry (DEV-014) | Temperature, battery, and sensor readings the profile lists, each with report time | "No report" per missing field |
| Firmware and revision (DEV-010) | Reported firmware version, controller revision, supported schema versions | "Version Unknown" in text |
| Controller session (DEV-016) | Online or offline in text with last report time. A retained value carries a stale flag. | Offline state with the disconnect time |

The screen shows device time beside platform receipt time for each report (DEV-015). A clock skew flag extends zero command lifetime and zero credential lifetime. The inspection record capture (SCR-OPS-008) records compartment identity, occupancy reading, note, and a photo attachment where the tenant approves photo capture. The inspection record completes a held step where device reports fail, under the owning machine rule.

Diagnostics actions stay inside the work order scope. A test command from the diagnostics view carries a correlation identity and follows the ladder wording in Section 4. Writers claim zero diagnostic capability past the device profile record.

## 8. Offline queue behaviour (SCR-OPS-006)

Entry: the connectivity banner on each operator screen. Frame 05 renders this screen. The queue holds action reports and denial events from the operator device. The queue marks storage on each entry in text: "Queued 09:38 · Not sent. Server received nothing yet." (frame 05 sample times). Writers state eight queue rules.

1. **Queue scope.** The queue opens zero door, confirms zero deposit, and completes zero custody step. Each entry carries an idempotency reference, timestamp, locker identity, and credential event reference (IFR-012).
2. **Storage mark.** Each entry shows queue time, correlation identity, and send state in text. The entry label separates queued work from sent work for the operator and for ACT-03 review.
3. **Oldest-first sync.** On reconnect the device sends entries oldest first (frame 05). The screen shows send progress per entry and stops zero entries from passing each other.
4. **Revalidation.** The platform revalidates assignment state and credential state, including revocation, before the platform completes a queued item. The platform issues a fresh door command for each still-valid intent (IFR-012, DEV-009).
5. **Dedup.** The platform deduplicates on correlation identity, idempotency key, and event identity (IFR-021, IFR-022, DEV-008). A duplicate CMD-8841 in frame 05 actuates zero door and appends zero second business record. The platform returns the recorded outcome to the duplicate sender.
6. **Expired rejection.** The platform and the controller reject an expired command with zero actuation (DEV-006, SEC-022). EVT-11 with reason expired records the rejection in the [domain events and commands catalogue](../03-domain/domain-events-and-commands.md) (CMD-01 to CMD-09, EVT-01 to EVT-12). The screen shows the expired state and offers a fresh attempt under a new correlation identity through human action where the step stays valid.
7. **Conflict state.** A queued item that conflicts with a platform record enters the reconciliation state (PART). The screen shows the conflict record reference and the platform outcome per item. The operator discards an entry with a recorded reason. The discard writes an audit record.
8. **Offline door rule.** Writers hold offline presentation Unknown with a fail-closed Proposed default: no cached credential opens a door without a platform-validated, unexpired command (SEC-009, IFR-012). Door commands stay online pending the recorded security ruling. Writers claim zero offline deposit confirmation.

Shared device handover wipes the session token, courier display data, cached parcel lists, and local history. Sealed queue entries stay in storage with zero access for the incoming courier (PRI-008). Queue retention limits read Unknown pending the offline ruling (owner: Security Engineer with System Architect, A10 input).

## 9. Jam, mismatch, and escalation paths (EX-01 to EX-10)

Frame 20 renders the jammed deposit (SCR-OPS-011). The halted screen shows current evidence in text (credential accepted, command submitted and acknowledged, door open with latch report missing, deposit unconfirmed with custody not transferred), safe next steps (keep clear, contact support with the command reference and photos where policy allows, technician clears the fault under the work order, fresh reports reconcile before each custody step), and actions contact support and open work order. Table 7 states the operator duty per exception class from PROC-CAT.

| Class | Platform state | Operator screen duty | Escalation |
|---|---|---|---|
| EX-01 device offline | Assignment pending, zero new door command to the offline controller | Shows the offline controller identity and offers a compartment behind a connected controller where one exists for deposit | ACT-03 alert |
| EX-02 wrong compartment | Completion record blocked, item state unchanged, parcel in SM-PARCEL ExceptionFrozen | Shows assigned and reported compartment identities in text and directs the presenter to the assigned compartment | ACT-03 alert with both identities |
| EX-03 door jam or not closed | Step held in DoorFault, second command to the door blocked, SM-MAINT task opened | Shows the halted screen from frame 20. The operator keeps clear and contacts support with the command reference. | ACT-08 clears the fault. ACT-03 verifies custody-affected steps. |
| EX-04 occupancy mismatch | Custody and rental records frozen | Shows the frozen state and the inspection route. The operator advances zero parcel step. | ACT-03 inspection record plus fresh hardware confirmation |
| EX-05 duplicate or stale command | Duplicate correlation rejected, expired command rejected with zero actuation | Shows the recorded outcome and the fresh attempt path under a new correlation identity | Platform reconciles on the single acknowledgement |
| EX-06 credential failure | Attempt denied and counted under SEC-007 thresholds | Shows the denial state in text with zero credential value. The operator offers the support path. | ACT-12 supports recovery. ACT-03 approval covers a replacement where policy requires. |
| EX-07 power or network loss mid-cycle | In-flight step reconciles on restore reports plus an inspection record | Shows the pending reconciliation state after restore. The operator reissues zero command on device motion. | ACT-10 and ACT-03 reconcile (PROC-11) |
| EX-08 overdue hold | Threshold and escalation notices follow the tenant schedule | Shows the collection task in the task list at the governing return point. Writers hard-code zero hold value (72 hours against 7 days stays Contradictory). | ACT-03 initiates return to sender |
| EX-09 emergency opening | Custody-grade audit event, ACT-03 and ACT-11 alerts | Section 10 governs the screen. | Named authorizers under PROC-11 |
| EX-10 damage or disputed custody | Transfers frozen, condition records preserved | The operator records damage with a photo where policy allows and withdraws zero record. | ACT-03 disposition. ACT-07 for evidence, ACT-06 for assets. |

## 10. Emergency access screen (SCR-OPS-009)

Entry: an SCR-OFF-012 incident or an EX-09 alert. CMD-09 in the domain events and commands catalogue governs the command. Table 8 states the screen duties.

| Element | Screen duty | Record written |
|---|---|---|
| Reason | The authorizer enters a reason in text before actuation. Zero opening starts with an empty reason. | Reason record joined to the correlation identity |
| Authorizer identity | The screen names one authorizer with a personal credential, role, and time. | Authorizer identity on the emergency record |
| Second person | The screen requires a second authorized person under the Proposed dual-control default. Each person confirms with a personal credential. | Witness identity beside authorizer identity |
| Door state | The screen shows door state before the opening and door state after the opening from device reports. | Before and after values on the record |
| Post-opening inspection | The screen routes ACT-03 to record contents, occupancy, door and latch state, and reseal state where the model applies. | Inspection record joined to the emergency record |
| Audit | The screen shows the custody-grade audit event reference and the post-action review state. | Audit event with alerts to ACT-03 and ACT-11 |

**Dual-control ruling (open).** Writers record a Contradictory rule. BR-23 and INV-30 state dual control with zero tenant variation. The EX-09 row in PROC-CAT states a witnessing second person where tenant policy requires dual control and holds the per-tenant policy Unknown. SEC-027 carries the same conflict. Writers propose the reconciled default from SEC-027: dual control applies unless a recorded tenant policy with compensating audit states otherwise. The authorized-person list per tenant reads Unknown. The Information Security Lead function (A12) owns the ruling with ACT-11 review. One person completes zero emergency opening alone under the Proposed default. An emergency command carries zero bypass of expiry, dedup, or evidence duties (CMD-09, DEV-006).

## 11. Notifications inbox (SCR-OPS-010)

Frame 19 renders the inbox. The inbox lists operator notices from the platform record: task assignments, collection due notices, door fault alerts, work order assignments, and escalations. Each entry shows a text label (NEW, ACTION, INFO in frame 19) beside the notice title. Colour carries zero state alone (A11Y-004). Table 9 states the inbox duties.

| Duty | Rule |
|---|---|
| Entry content | Notice title, compartment or task identity in text, time, and the action the notice needs. A push payload and a deep link carry record identifiers with zero PIN, QR payload, or guest pass secret (PRI-001). |
| Action notices | A door fault notice (frame 19 ACTION entry) opens the halted screen in Section 9 for the named compartment and command reference. |
| Delivery failure | A failed delivery queues a retry through the platform notification path. Retry values read Unknown. A sent notification proves zero physical step (frame 19). |
| Preferences | The screen shows channel states from the platform record (push and email in frame 19). Quiet hours values come from tenant policy. Frame 19 values carry sample labels. Writers set zero preference value in this specification. |
| Read state | Opening a notice marks the read state on the platform record. The inbox state survives a session refresh from the platform record, and the screen shows zero local-only read state after sign-in. |

## 12. Session, permissions, and API dependencies

The platform scopes each session to the owning tenant and the actor record under IFR-011. The platform enforces scope and role together under IFR-004 and denies a session with a `forbidden` problem at HTTP 403. Common REST rules IFR-001 to IFR-009 apply to each call in Table 10. Token lifetimes and refresh rotation read Unknown (SEC-010). A refresh failure blocks a new door command and holds queued reports in Section 8. Table 10 states the screen dependencies.

| Screen | API dependency | Permission rule |
|---|---|---|
| SCR-OPS-001 task list | Task list read with cursor paging (IFR-006) | Courier or technician scope for the session tenant |
| SCR-OPS-002 scan and lookup | Assignment lookup and bind (FR-025, FR-026) | Courier scope. A foreign tenant identifier returns `not_found` (IFR-003). |
| SCR-OPS-004 deposit ladder | Door command through the gateway (IFR-018, CMD-01) | Platform validation of actor, tenant, credential, assignment, and expiry before issue |
| SCR-OPS-006 offline queue | Queue sync with idempotency references (IFR-012, IFR-007) | Session tenant scope. Revalidation on reconnect governs each item. |
| SCR-OPS-007 work order | Work order update (FR-061 to FR-065) | Technician scope. ACT-03 verifies return to service. |
| SCR-OPS-009 emergency | Emergency command (CMD-09) | Authorizer and second person credentials under Section 10 |

## 13. Accessibility duties

Writers apply the A11Y rows in SEC-CAT to each operator screen. Writers test to the WCAG 2.2 AA candidate with zero compliance claim pending the C-71 ruling (A11Y-001). Defect OD-07 (input border contrast) stays open against A11Y-005.

| Duty | Rule |
|---|---|
| Targets and scaling | Interactive targets measure at least 48 by 48dp on phone and PWA surfaces (A11Y-006). At 200 percent font scaling, compartment identity, command reference, price-free task data, and expiry text stay visible with zero truncation. Content scrolls inside the frame. |
| Status in text | Each ladder step, queue state, fault reason, and notice label carries a text label. Zero state relies on colour alone (A11Y-004). |
| Screen reader labels | Each ladder step announces the result in text (A11Y-007). The compartment identity sits in the visible label and the screen reader label for each door action. |
| Focus and stale data | Realtime updates preserve focus, sort, filter values, and open dialog state. A disconnect names the disconnect time and stops value patching (A11Y-003). |
| Field errors | Each field error sits beside the affected input and links to the input label (A11Y-004). Each action names the target record in the visible label. |
| Scan alternative | Manual code entry mirrors each scan action. Keyboard operation covers each interactive element (A11Y-002). |

## 14. Open values

| Item | Status | Owner |
|---|---|---|
| Native form against PWA-first delivery (DEC-P00-01) | Proposed, pending decision | Product Owner with sponsor |
| ACT-08 on-site surface form | Unknown | Business Analyst with Domain Expert |
| Offline presentation and queue retention | Unknown, fail-closed Proposed default in Section 8 | Security Engineer with System Architect, A10 input |
| Command confirmation timeout, command lifetimes, jam detection timer | Unknown per device profile. Frame sample values carry sample labels. | A10-iot-hardware-architect |
| Door, latch, occupancy, tamper, telemetry, and firmware reporting per model | Unknown per model and firmware | A10-iot-hardware-architect through device profile records |
| Emergency dual control variation and authorizer list | Contradictory pending ruling. Section 10 states the Proposed default. | Information Security Lead (A12) with ACT-11 review |
| Parcel hold, reminder, grace, and auto-return timing | Contradictory: 72 hours against 7 days. Writers hard-code neither value. | Domain Expert with Product Manager |
| Token lifetimes, refresh rotation, signing key rotation | Unknown (SEC-010) | Security Engineer function with A12 review |
| Notification retry values and quiet hours | Unknown, tenant policy owns values | Product Owner |
| Manifest aggregate model for the Section 3 lookup key | Assumption | A3-product-business-analyst with A6-domain-module-architect |

## 15. Evidence and status note

Writers mark each rule Proposed at issue on 2026-12-15. Test evidence for this specification: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace Section 2 to SCR-OPS-001, IFR-006, and A11Y-003. Writers trace Section 4 to SCR-OPS-003, SCR-OPS-004, SM-PARCEL, PHY-RULE-1, and CMD-01. Writers trace Section 6 to SCR-OPS-007, SM-MAINT, and FR-061 to FR-065. Writers trace Section 7 to SCR-OPS-008 and DEV-010 to DEV-016. Writers trace Section 8 to SCR-OPS-006, IFR-012, IFR-021, IFR-022, DEV-006, DEV-008, DEV-009, and EVT-11. Writers trace Section 9 to EX-01 to EX-10. Writers trace Section 10 to SCR-OPS-009, SEC-027, SAF-008, and CMD-09. Writers trace Section 11 to SCR-OPS-010 and PRI-001.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 07 draft: task list, scan and lookup, deposit ladder, pickup assists, maintenance execution, diagnostics, offline queue, exception paths, emergency screen, notifications inbox | Pending A3, A10, and A0 review |
