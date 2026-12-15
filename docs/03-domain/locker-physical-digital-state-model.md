---
id: DOM-PHYSTATE
title: LockSys Locker Physical and Digital State Model
status: draft
owner: A10-iot-hardware-architect
reviewers:
  - A11-messaging-integration-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "67ea03cad0470cc5960532d146cb6bdb1dfede23"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Locker Physical and Digital State Model (DOM-PHYSTATE)

Owner: A10-iot-hardware-architect. Reviewers: A11-messaging-integration-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim approval for zero rules in this document. Person names stay Unknown.

## 1. Purpose and scope

The IoT and Hardware Architect (A10) defines one state model per compartment and door for Phase 03. The Messaging and Integration Architect (A11) reviews command, acknowledgement, and event handling. The Security Architect (A12) reviews authorization, revocation, emergency, and tamper handling. Readers use this document to trace a deposit, pickup, rental access, custody transfer, return, or maintenance visit from software intent to physical evidence, and to name the actor and the record at each divergence.

Writers take process substance from the [business process catalog](../02-business-analysis/business-process-catalog.md) processes PROC-03 to PROC-11 and exception classes EX-01 to EX-10, the door state machine and offline proposal in [06-kiosk-design.md](../05-projects/locksys/11-end-to-end-system-design/06-kiosk-design.md) Sections 5 and 6, and the device layer topics in [08-api-device-design.md](../05-projects/locksys/11-end-to-end-system-design/08-api-device-design.md) Section 7. Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite PROC and EX labels as trace anchors and claim no implementation from a citation.

Writers hold hardware capability as Unknown per manufacturer, model, controller revision, and firmware version. Writers claim no sensor, actuator, credential method, secure clock, or store-and-forward queue for any model. A device profile record states supported signals per model before a build or test relies on a signal in this document. Section 6 lists each signal with an Unknown availability statement.

Companion document: [domain events and commands](domain-events-and-commands.md) defines CMD-01 to CMD-09 and EVT-01 to EVT-12 for the transitions in this document.

## 2. Core rule and track separation

**Rule PHY-RULE-1 (Proposed).** Command submission and acknowledgement never prove physical completion; only sensor/actuator evidence does. The platform records a deposit, pickup, custody transfer, rental handover, or return complete on matching sensor or actuator evidence for the assigned compartment. The platform records each earlier step as intent, sent, or accepted. A timeout without evidence routes the step to the incident path under PROC-11 in the [business process catalog](../02-business-analysis/business-process-catalog.md).

Writers separate two tracks per compartment and door. The platform maintains each track as a distinct record with a distinct writer. No process merges the tracks into one status field.

| Track | Writer | Content | Proves |
|---|---|---|---|
| Digital track | Platform modules and surfaces (office web, kiosk service, courier surface, recipient surface, CLI through the platform API) | Reservation, assignment, actor authorization, credential validation, command issue, command acknowledgement, business step records | Intent, authorization, and controller acceptance. The digital track proves zero physical facts. |
| Physical track | Controller and sensors, reported per compartment | Door closed or open, latch engaged or released, occupancy sensed, tamper state, actuator outcome, fault flags | Physical facts at the reporting device, subject to sensor presence per model and device clock skew (Unknown tolerance) |

Writers apply three separation rules:

1. The platform completes a business step on a join of both tracks: a valid digital record plus matching physical evidence for the same compartment and the same correlation ID. Section 5 defines the join and the reconciliation procedure.
2. The platform never derives a physical fact from a digital record. A sent command, an accepted command, and a valid credential each record an attempt. Sensor reports and inspection records record outcomes.
3. The platform never derives a digital completion from a physical report alone. Occupancy change or door movement without a valid assignment and authorization raises a divergence under Section 4. The platform alerts ACT-03 under EX-02 or EX-04 handling and completes no business step.

ACT labels name roles from the [business process catalog](../02-business-analysis/business-process-catalog.md) Section 1 actor reuse rule. ACT-03 is the Site Manager. ACT-08 is the Maintenance Technician. ACT-10 is the Hardware Integrator. ACT-11 is the Security Auditor.

## 3. State tables

### 3.1 Digital track states

The platform assigns each compartment and door one digital state at a time. Writers mark each transition Proposed. The platform records actor, tenant, compartment, correlation ID, and timestamp on each transition.

| State | Entry condition | Exit condition | Evidence the platform holds at entry |
|---|---|---|---|
| DIG-AVAILABLE | PROC-02 records the compartment ready, or a completed step releases the compartment with fresh door and occupancy evidence or an ACT-03 inspection record | Reservation or assignment created, maintenance entry, or site withdrawal | Registration record, readiness flags, last physical report timestamp |
| DIG-RESERVED | A rental, parcel, or custody request holds the compartment for a named holder or item under tenant policy | Assignment activates on payment binding or deposit start, reservation expires, or ACT-03 releases the hold | Reservation record with holder, scope, and expiry rule (duration Unknown, tenant policy owns the value) |
| DIG-ASSIGNED | The platform binds one compartment to one parcel, rental, asset, key, evidence item, or return under PROC-04, PROC-06, PROC-07, or PROC-08 rules | Access authorization granted, assignment released under FR-017 manual override, expiry, or maintenance entry after ACT-03 disposition of live records | Assignment record with compartment ID, item or rental ID, holder credential scope, and assignment audit event |
| DIG-AUTHORIZED | The platform validates actor, tenant, credential state, assignment match, and expiry, and issues a door command with a correlation ID and an expiry time | Controller acknowledgement received, command timeout, or command expiry | Authorization record and command record. Entry proves authorization and issue. Entry proves zero door facts. |
| DIG-COMMAND-SENT | The platform publishes the door command to the controller | Acknowledgement received, acknowledgement timeout, or device-offline rejection | Command record with command ID, idempotency key, correlation ID, issue time, and expiry time |
| DIG-ACKNOWLEDGED | The controller returns an acknowledgement carrying the command ID | Matching sensor evidence completes the step, evidence timeout moves the step to DIG-BLOCKED, or a further door cycle starts under the same authorized step | Acknowledgement record. Entry proves controller acceptance of one command ID. Entry proves zero latch, door, or occupancy facts. |
| DIG-EXCHANGE-PENDING | Sensor evidence shows door movement for the assigned compartment during an authorized step | Evidence match completes the step, or a divergence under Section 4 blocks the step | Door and occupancy reports joined to the correlation ID. The business step stays incomplete in this state. |
| DIG-STEP-COMPLETE | Physical evidence matches the authorized step for the assigned compartment: correct door opened, door closed and latched, occupancy change in the direction the step requires | Assignment continues in an occupied state (deposit), assignment closes and the compartment releases (pickup, return), custody event appends (transfer), or a linked next step starts | Completion record naming the evidence message IDs, the compartment ID, and the correlation ID |
| DIG-BLOCKED | A divergence under Section 4, an evidence timeout, a credential failure at the door step, or conflicting sensor reports | Reconciliation under Section 5 completes the step, reopens the step for a fresh command, or routes the compartment to maintenance | Blocked record with divergence code, both track values, and the alert record to ACT-03 (and ACT-07 for evidence custody) |
| DIG-EXPIRED | Reservation, assignment, credential, or command expiry passes with no completed step | A new reservation, assignment, or command starts under a new ID. The expired record stays in audit history | Expiry record. An expired command actuates no door under any reconnect or replay path (see the companion events document, Section 5). |
| DIG-MAINTENANCE | ACT-03 or ACT-08 enters maintenance mode under a work order (Section 7.2) | ACT-03 verifies fresh sensor readings and returns the compartment to service | Work order reference, entry record, and assignment exclusion flag |
| DIG-EMERGENCY | A named authorizer records reason, actor, and time, and the platform issues an emergency command (Section 7.1) | Post-opening inspection record closes the emergency entry, or incident handling under PROC-11 takes ownership | Emergency record as a custody-grade audit event, with alerts to ACT-03 and ACT-11 |

Writers state two digital track invariants:

- One active assignment binds one compartment at a time. A second assignment for one compartment fails validation and writes an audit event.
- The platform excludes DIG-MAINTENANCE, DIG-BLOCKED, and compartments behind an offline controller from new automatic assignment. EX-01 handling holds a new assignment pending and offers a compartment behind a connected controller where one exists.

### 3.2 Physical track states

The controller reports physical facts per compartment. Writers align door states with the five door states in [06-kiosk-design.md](../05-projects/locksys/11-end-to-end-system-design/06-kiosk-design.md) Section 5 and add an evidence-absent state for offline, power loss, and sensor absence. Proposal values in the kiosk design (30 second pending-open hold, 30 second closed-unlatched prompt) stay Proposed pending controller firmware confirmation. Writers carry each timer value as Proposed with the firmware value Unknown per model.

| State | Entry fact (sensor or actuator evidence) | Exit event | Separate signals the platform records beside door state |
|---|---|---|---|
| PHY-LOCKED | Door sensor reports closed and latch sensor reports engaged | A valid command releases the latch (PHY-UNLOCKED-PENDING-OPEN), a forced-open report raises tamper handling, or evidence stops (PHY-UNKNOWN) | Occupancy sensed value and tamper state with device timestamps |
| PHY-UNLOCKED-PENDING-OPEN | Controller reports latch released after a command, door sensor still reports closed | Door-open report enters PHY-OPEN. Timer expiry with the door still closed relocks to PHY-LOCKED and logs the relock. The controller relocks a closed door. The controller never relocks an open door on a timer. | Command ID that released the latch; relock report on timer expiry |
| PHY-OPEN | Door sensor reports open | Door-closed report with latch engaged enters PHY-LOCKED. Door-closed report without latch confirmation enters PHY-CLOSED-UNLATCHED. No automatic relock timer runs in this state | Open duration in telemetry; occupancy reports during the open interval |
| PHY-CLOSED-UNLATCHED | Door sensor reports closed and latch sensor reports released | Confirmed latch enters PHY-LOCKED. Prompt timeout without latch confirmation enters PHY-FAULT and alerts the platform. The platform completes no deposit, pickup, rental, or custody step in this state | Latch reports and prompt counts where the model provides them (Unknown per model) |
| PHY-FAULT | Sensors conflict, the door jams, the latch fails, or PHY-CLOSED-UNLATCHED times out | ACT-08 clears the fault, fresh telemetry reports normal sensors, and a test cycle under Section 7.2 returns the compartment to PHY-LOCKED under ACT-03 verification | Fault code, conflicting signal values, and the work order reference |
| PHY-UNKNOWN | No fresh evidence: device offline, power loss, telemetry gap, sensor absent on the model, or provisioning incomplete | First fresh door, latch, occupancy, and tamper report after reconnect or restore enters the matching state. An ACT-03 or ACT-08 inspection record substitutes where a signal stays absent | Last known values with last-contact timestamp. Last known values carry a stale flag and prove zero current facts |

Writers record occupancy and tamper as signal values beside door state, with a value and a device timestamp for each report:

| Signal value | Meaning | Platform rule |
|---|---|---|
| OCCUPIED-SENSED | The occupancy sensor reports an item present | Evidence for one half of a deposit or return join. Occupancy alone completes zero steps. |
| EMPTY-SENSED | The occupancy sensor reports no item present | Evidence for one half of a pickup join. An empty reading before placement raises DIV-04. |
| OCCUPANCY-UNKNOWN | Sensor absent on the model, sensor fault, or no fresh report | The platform holds the step pending inspection under Section 5. The platform completes no step on door evidence alone where the process requires occupancy evidence, unless ACT-03 records an inspection outcome. |
| TAMPER-CLEAR | Tamper signal reports no alert where the model provides the signal | Recorded with each state report. Absence of the signal on a model states zero facts about tamper. |
| TAMPER-ALERT | Tamper or forced-open signal reports an alert | The platform raises a security alert to ACT-03 and ACT-11, freezes custody and rental state for the compartment, and routes handling to PROC-11. A missing or expired digital authorization beside a tamper alert raises DIV-07. |
| TAMPER-UNKNOWN | Signal absent on the model or no fresh report | The platform records Unknown. Writers claim no tamper detection for the compartment. |

## 4. Divergence cases

Writers code each divergence with a DIV label and map each case to EX classes in the [business process catalog](../02-business-analysis/business-process-catalog.md) Section 2. The platform holds the business step in DIG-BLOCKED on each divergence. The platform blocks a second command to the same door while a divergence stays open, except a technician test command under Section 7.2 and an emergency command under Section 7.1.

| ID | Divergence | Digital track value | Physical track value | Platform rule and resolving actor |
|---|---|---|---|---|
| DIV-01 | Command sent or acknowledged, no latch release and no door-open report (EX-03, EX-05, EX-07) | DIG-COMMAND-SENT, DIG-ACKNOWLEDGED, then evidence timeout | PHY-LOCKED or PHY-UNKNOWN | The platform completes zero steps, alerts ACT-03, and opens a maintenance task. ACT-08 inspects the actuator and reports door state. A human authorizer reissues a fresh command with a new correlation ID where the step stays valid. The platform replays no expired command. |
| DIV-02 | Door opens on a compartment different from the assigned compartment (EX-02) | Assignment names compartment A; authorization granted for A | Door-open report names compartment B | The platform blocks the completion record, keeps item state unchanged, and alerts ACT-03 with both compartment IDs. ACT-03 directs the holder to the assigned compartment and records the outcome. |
| DIV-03 | Door left open after placement or removal, or door closed without latch confirmation (EX-03) | DIG-EXCHANGE-PENDING | PHY-OPEN past the Proposed prompt window, or PHY-CLOSED-UNLATCHED | The platform holds the step incomplete. The kiosk prompts the holder to close and confirm in PHY-CLOSED-UNLATCHED. Timeout enters PHY-FAULT, ends the holder session, and alerts ACT-03. ACT-08 confirms closure before the platform records completion. |
| DIV-04 | Occupancy mismatch: sensor reads empty after confirmed placement, occupied before placement, or occupied after reported removal (EX-04) | DIG-EXCHANGE-PENDING or DIG-STEP-COMPLETE candidate | Door cycle matches, occupancy contradicts the step direction | The platform freezes custody and rental state for the compartment, alerts ACT-03 (and ACT-07 for evidence), and requires a physical inspection record before release. ACT-03 or ACT-08 records contents observed, door state, and occupancy observed. |
| DIV-05 | Jam or actuator fault during a cycle (EX-03) | DIG-EXCHANGE-PENDING, then DIG-BLOCKED | PHY-FAULT, conflicting latch or door reports | The platform blocks a second command to the same door and opens a PROC-10 work order. ACT-08 performs repair. Return to service follows Section 7.2 verification. |
| DIV-06 | Power or network loss mid-cycle (EX-01, EX-07) | Assignment and authorization records hold pre-loss intent | PHY-UNKNOWN at loss; restore report on recovery | The platform completes zero steps from pre-loss intent. On restore the controller reports door state, latch, occupancy, tamper, and last command outcome. The platform reconciles each in-flight step under Section 5 and routes each unconfirmed step to PROC-11. |
| DIV-07 | Tamper or forced-open report with no matching authorized command (EX-09 adjacent, EX-10 adjacent) | Zero active authorization, or authorization expired before the report | TAMPER-ALERT, or PHY-OPEN with zero command record | The platform raises alerts to ACT-03 and ACT-11, freezes transfers for items in the compartment, and preserves all reports for incident handling under PROC-11. The platform reconciles the door cycle against a later-arriving command record through an ACT-03 incident record. Sensor timestamps alone reconcile zero cases in this divergence. |
| DIV-08 | Duplicate, stale, or replayed command arrives after a completed or expired step (EX-05) | DIG-STEP-COMPLETE or DIG-EXPIRED for the correlation ID | Zero new door movement, or a second actuation report | The controller deduplicates on command ID and the platform deduplicates on idempotency key (companion document, Section 5). The platform records one business outcome and logs each rejected duplicate with reason expired, duplicate, or stale credential. |

## 5. Reconciliation procedure

Writers define reconciliation as one procedure for DIV-01 to DIV-08 and for every EX-07 restore. The platform runs reconciliation per affected compartment and per in-flight step. ACT-03 owns the site-level outcome. ACT-07 owns the outcome for evidence custody. ACT-06 owns the outcome for IT asset condition. ACT-08 owns repair facts. ACT-10 owns device faults.

1. **Freeze.** The platform holds the affected assignment, custody, rental, and credential-discharge records in DIG-BLOCKED. The platform releases events and notifications for the step to no recipient. The platform keeps alerting active during the freeze.
2. **Collect fresh evidence.** The platform requests or awaits a fresh controller report per compartment: door state, latch state, occupancy value, tamper value, fault flags, last command ID and outcome, and device timestamp for each value. Each value carries the PHY-UNKNOWN flag where a signal stays absent. The platform marks each retained topic value with a stale flag. A retained value proves zero current facts after a disconnect.
3. **Join.** The platform joins digital and physical records on compartment ID and correlation ID. The platform checks direction: a deposit requires an occupied reading after placement, a pickup requires an empty reading after removal, a return requires an occupied reading after placement, and a custody transfer requires the occupancy direction the transfer step states. The platform checks sequence: open report, placement or removal interval, closed report, latch report.
4. **Decide.** The platform records one outcome per step: completed on a full match, blocked on a mismatch or a missing signal, or unknown on absent evidence. The platform writes the outcome as a new reconciliation record. The platform edits zero prior command, acknowledgement, sensor, or custody records.
5. **Inspect where evidence stays missing or conflicting.** ACT-03 records an inspection: compartment ID, door and latch state observed, contents observed, occupancy observed, actor, and time. ACT-08 records repair facts beside the inspection where a fault caused the divergence. The inspection record substitutes for a missing signal for that step. The inspection record edits zero sensor reports.
6. **Complete, reopen, or route.** On a match or a recorded inspection outcome, the platform completes or reopens the step from the reconciliation record and discharges or restores credential use per PROC-09 and PROC-05 in the [business process catalog](../02-business-analysis/business-process-catalog.md). On a physical fault, the platform opens or continues a PROC-10 work order and holds the compartment out of assignment. On a custody dispute, the platform freezes transfers and routes disposition to the custodian role under EX-10.
7. **Reissue by human action.** The platform replays no door command on reconnect or on reconciliation. A human authorizer reissues a fresh command with a new command ID, a new idempotency key, and a new expiry where the business step stays valid. The platform revalidates assignment, credential state, and revocation state before each reissue (companion document, CMD-01 and CMD-09 rules).

Writers state one reconciliation invariant: reconciliation completes a step on evidence joined in Steps 2 to 5, or on an inspection record from Step 5. Reconciliation completes zero steps on the pre-divergence digital record alone.

## 6. Trust level per signal

Writers assign each signal a trust statement and an availability statement. Availability stays Unknown per model until a device profile record states the signal. Trust states what a signal proves where the model provides the signal. No signal in this table proves a business completion alone.

| Signal | Source | Proves (where present) | Does not prove | Availability and trust status |
|---|---|---|---|---|
| Door-closed sensor report | Controller per compartment | Door position (closed or ajar or open) at the device timestamp | Latch engagement, occupancy, holder identity, business completion | Unknown per model. Some models may report a binary closed value with zero ajar resolution. Device profile record states resolution. |
| Latch sensor report | Controller per compartment | Latch engaged or released at the device timestamp | Door position apart from the closed sensor, occupancy, completion | Unknown per model. Models without a latch sensor report zero latch facts. The platform holds completion pending inspection where latch evidence is required and absent. |
| Occupancy sensor report | Controller per compartment; sensor technology Unknown | Item-presence signal value at the device timestamp | Item identity, item count, owner, custody state | Unknown per model and per technology. Writers invent no weight, optical, or radio method in this document. |
| Tamper or forced-open report | Controller per compartment | Alert state at the device timestamp | Cause of the alert, actor identity, contents state | Unknown per model. Absence of a tamper signal on a model states zero tamper detection. |
| Actuator outcome report | Controller per compartment | Actuator result for one command ID (moved, failed, jam reported) | Door position after actuation, latch engagement after actuation, occupancy change | Unknown per model for report granularity. An actuator outcome joins the completion evidence and substitutes for zero sensor reports. |
| Command acknowledgement | Controller per command ID | Controller acceptance and dedup outcome for one command ID | Latch release, door movement, occupancy, completion | Transport and payload support per device profile (Unknown per model). Business meaning fixed by Rule PHY-RULE-1 in Section 2. |
| Retained state topic value | Broker last known value per compartment | Last published state before disconnect, with publish time | Current door, latch, occupancy, or tamper fact after disconnect or partition | Platform marks stale on disconnect. A fresh publish after reconnect replaces the stale flag. |
| Last Will offline payload | Broker on ungraceful disconnect | Inference of connection loss for the controller session | Door state, power state at the compartment, cause of disconnect | Platform marks the compartment offline and raises the alert path. ACT-10 confirms cause where the site record requires it. |
| Kiosk display state | Kiosk service per session | Prompt shown to the holder at the display time | Sensor facts, completion, latch state | Display follows physical reports. The kiosk confirms zero transactions complete in PHY-FAULT or PHY-CLOSED-UNLATCHED. |
| Inspection record | ACT-03 or ACT-08 on site | Observed door, latch, contents, and occupancy at the inspection time | Sensor history before the inspection, actor identity at the door | Human record under Section 5 Step 5. The platform treats the record as step evidence for one reconciliation and as zero sensor history. |

Writers state one trust rule for timestamps: the platform records platform receipt time and device time for each report. Device clock skew tolerance stays Unknown (companion document, Section 4). The platform orders custody records by platform commit order and flags each report with a skew beyond the Unknown tolerance for ACT-10 review. A skew flag extends zero command lifetime and moves zero expiry decision.

## 7. Emergency, break-glass, and maintenance entries

### 7.1 Emergency opening and break-glass

Writers model emergency opening as a digital entry (DIG-EMERGENCY) plus physical evidence duties. Writers record break-glass as a physical bypass path with Unknown capability per model.

| Element | Rule (Proposed unless a row states Unknown) |
|---|---|
| Authorizer | A named authorizer records reason, actor, and time before the platform issues an emergency command (EX-09). The authorizer role list stays Unknown per tenant pending the Security Engineer ruling. |
| Dual control | Proposed: two persons approve and witness each emergency opening, each with a personal credential, each recorded in the emergency record. Writers hold the tenant dual-control policy as Unknown. A tenant policy with a single-authorizer rule records the policy reference in the emergency record and routes the record to ACT-11 review. Dual control proposes a control. Dual control carries zero Approved status in this document. |
| Command | The platform issues a short-lived emergency command with command ID, idempotency key, correlation ID, and expiry per CMD-09 in the companion document. EX-05 duplicate and expiry handling applies in full. |
| Physical evidence | Door-open, door-closed, latch, occupancy, and tamper reports follow the same collection duty as a holder cycle. Break-glass mechanical bypass capability stays Unknown per model. Where a model supports a mechanical bypass, the platform learns of the opening through sensor reports or the inspection record. Writers claim zero break-glass sensor for any model. |
| Post-opening inspection | ACT-03 records contents, occupancy, door and latch state, and reseal state where applicable. For evidence, ACT-07 records the emergency event in the custody chain. Custody records stay append-only through the emergency entry. |
| Alerts and audit | The platform logs the emergency as a custody-grade audit event and alerts ACT-03 and ACT-11 before or at issue where connectivity allows, and on reconnect where connectivity fails. The platform marks each delayed alert with issue time and delivery time. |

Writers state one emergency invariant: an emergency command authorizes an attempt. Sensor evidence and the inspection record prove the opening and its outcome. An emergency entry with zero evidence stays open in incident handling under PROC-11.

### 7.2 Maintenance mode

Writers model maintenance mode as DIG-MAINTENANCE with continued physical reporting. ACT-03 creates and assigns each work order. ACT-08 executes repair. ACT-10 owns device faults beyond technician repair.

| Element | Rule |
|---|---|
| Entry | Software authorization marks the compartment out of assignment at work order start (PROC-10). The platform excludes the compartment from automatic assignment, blocks holder commands, and preserves live assignment records under ACT-03 disposition (release and reassignment under FR-017 handling in the [business process catalog](../02-business-analysis/business-process-catalog.md), or hold with holder notice where policy states). Entry records actor, work order ID, and linked fault or schedule. |
| During maintenance | The physical track keeps reporting door, latch, occupancy, and tamper values where the model provides each signal. Technician test commands carry a distinct maintenance correlation ID and record test outcomes as maintenance evidence. Test door cycles write zero custody, deposit, pickup, or rental completion records. |
| Exit | ACT-08 records work performed, parts consumed, and test results. Fresh telemetry reports normal door and latch sensors. One test credential acceptance or technician test cycle passes at the repaired compartment where the device profile supports the test. ACT-03 verifies the readings and returns the compartment to DIG-AVAILABLE. Repair completion alone returns zero compartments to service. |
| Failed exit | A failed test reading keeps the compartment in DIG-MAINTENANCE, returns the task to ACT-08 with the failed readings, and escalates a persistent door fault to ACT-10 under PROC-10. |

## 8. Safe failure defaults

Writers state each default as Proposed, pending the Security Engineer offline ruling and per-model device profiles. The documentation architect (A0) records each default for Phase 04 requirements tracing.

| Condition | Safe default (Proposed) | Record written |
|---|---|---|
| Device offline or network partition (EX-01) | The platform refuses new door commands to the offline controller, holds each assignment pending, and alerts ACT-03. Writers claim zero offline door authority and zero store-and-forward queue per model. Queued intent handling follows the companion document, Section 5. | Offline hold record per assignment; alert record |
| Expired command presented (EX-05) | The platform and the controller reject the command. Zero actuation occurs. The sender reconciles on the rejection record. | Command-rejected record with reason expired |
| Duplicate command ID or idempotency key (EX-05) | The controller actuates at most once per command ID. The platform records one business outcome and returns the original outcome to each duplicate sender. | Duplicate-suppressed record per repeat delivery |
| Conflicting sensor reports (EX-03, EX-04) | PHY-FAULT or DIG-BLOCKED. The platform blocks a second command to the same door and freezes custody and rental state for the compartment. | Divergence record per Section 4 |
| Power or network loss mid-cycle (EX-07) | PHY-UNKNOWN for each affected compartment. Zero steps complete from pre-loss intent. Reconciliation under Section 5 governs each step on restore. | In-flight step list at loss; reconciliation record per step |
| Credential revoked, expired, locked, or discharged (EX-06) | The platform denies the door command and counts the failure under FR-022 thresholds in the [business process catalog](../02-business-analysis/business-process-catalog.md) PROC-09. Zero door commands issue on a stale credential. Offline presentation follows the fail-closed Proposed default in PROC-CAT Sections 2 and 3 pending the Security Engineer ruling. | Denial record with reason; failure counter record |
| Sensor absent on the model for a required signal | The platform holds the step pending an inspection record. The platform completes zero steps on partial evidence where the process requires the absent signal. | Missing-signal flag on the step record; inspection record on resolution |
| Clock skew beyond tolerance (tolerance Unknown) | The platform flags the device for ACT-10 review, records both clocks on each report, and extends zero command or credential lifetime. | Skew flag on the device record; dual timestamps on each report |
| Tamper alert (Section 4, DIV-07) | The platform freezes transfers and credential discharge for the compartment and routes handling to PROC-11 with ACT-11 visibility. | Tamper alert record; freeze record |

## 9. Open decisions carried by this document

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Per-model sensor and actuator inventory: door resolution, latch sensor, occupancy method, tamper signal, actuator report granularity, secure clock, store-and-forward queue | A10 with ACT-10 Hardware Integrator | Sections 3, 4, and 6 availability Unknown per model |
| 2 | Offline credential presentation and offline deposit behaviour | Security Engineer with System Architect | Section 8 offline default, EX-01 and EX-06 handling |
| 3 | Door timer values: pending-open hold, closed-unlatched prompt, evidence timeout per step | A10 with ACT-10 feeder evidence | Section 3.2 Proposed values from the kiosk design |
| 4 | Dual-control policy and authorizer list for emergency opening, plus break-glass capability per model | Security Engineer with ACT-11 reviewer | Section 7.1 Proposed dual-control rule |
| 5 | Device clock skew tolerance and freshness window for queued intents and commands | A10 with A11 and A12 | Section 6 trust rule; companion document Sections 4 and 5 |
| 6 | Hold, grace, and auto-return timing values for overdue steps | Domain Expert with Product Manager | DIG-RESERVED and DIG-EXPIRED durations per tenant policy |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero rows.

## 10. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A10-iot-hardware-architect | Initial Phase 03 draft: two-track model, divergence cases, reconciliation, trust levels, safe defaults, emergency and maintenance entries | |
