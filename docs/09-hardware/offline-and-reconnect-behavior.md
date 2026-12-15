---
id: HW-OFFLINE
title: LockSys Offline and Reconnect Behavior (HW-OFFLINE)
status: draft
owner: A15-performance-sre-engineer
reviewers:
  - A10-iot-hardware-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "01649d2a3984326064fc218e0728693e567e5863"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Offline and Reconnect Behavior (HW-OFFLINE)

Owner: A15-performance-sre-engineer. Input: A10-iot-hardware-architect. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. A10 reviews device state and signal duties. A12 reviews the fail-closed default, expiry, and cached-credential duties. Status: draft. Evidence status: Proposed. Writers claim approval for zero rows in this document. Person names stay Unknown.

Checker note for parallel writers: Phase 10 writers produce sibling documents in `docs/09-hardware/` in the same run. Writers link sibling Phase 10 files from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers name sources in words in the body of this document and cite zero archive paths in the body.

## 1. Purpose and scope

A15 defines offline states, queue duties, reconnect guards, stale and duplicate handling, partial-completion reconciliation, and recovery verification for Phase 10 Activities 6 and 7. A10 supplies device lifecycle and signal facts. A12 reviews fail-closed and expiry duties. Readers use this document to state the platform posture at each loss condition, to trace a queued action to a send and dedup decision, and to verify recovery step by step.

Writers take physical and digital state substance from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) PHY-UNKNOWN, divergence cases DIV-01 to DIV-08, the reconciliation procedure in Section 5, and the safe defaults in Section 8, device transitions from the [device lifecycle state machine](../03-domain/state-machines/device-lifecycle.md) DegradedOffline and RestoredAwaitingReconciliation rows, door transitions from the [compartment door state machine](../03-domain/state-machines/compartment-door.md) Unknown and failure rows, command and event substance from [domain events and commands](../03-domain/domain-events-and-commands.md) Sections 5.1, 5.2, 5.4, and 5.5, exception classes EX-01, EX-05, and EX-07 from the [business process catalog](../02-business-analysis/business-process-catalog.md) Section 2, signal duties from [telemetry and health](telemetry-and-health.md) (HW-TELEMETRY), and event persistence and replay duties from [telemetry and event storage](../07-data/telemetry-and-event-storage.md) (DATA-TELEMETRY). Writers cite PROC, EX, CMD, EVT, DIV, PHY, DIG, SM, and ACT labels as trace anchors and claim zero implementation from a citation.

Writers hold device capability as Unknown per manufacturer, model, controller revision, and firmware version. Writers claim zero offline door authority, zero store-and-forward queue, and zero cached-credential acceptance for a named model. Phase 10 Activity 6 states the guard in one line: writers model local fallback and claim fallback and never assume offline unlock capability.

The operator offline queue frame (design screen SCR-OPS-006) shows the operator surface posture this document governs. The frame header reads Offline queue under an OPS offline banner. A notice states: Offline. No network connection. Actions queue on this device. The server received nothing yet. Three queued actions follow with QUEUED marks: a deposit confirmation for locker L-08 queued at 09:38 for parcel P-221 under CMD-8841 with the note Not sent. No server acknowledgement.; a door-closed report for L-08 queued at 09:40 as deposit step 4 of 5 with the note Not sent. Deposit stays unconfirmed.; a pickup start for L-08 queued at 09:41 for recipient C-118 with the note Not sent. Pickup stays incomplete. A reconnect panel states: Queue sends oldest first. Duplicate CMD-8841 rejected by idempotency key. Expired commands actuate no door. Custody steps wait for evidence. A footer states: Tell no recipient that a deposit succeeded until server acknowledgement. Section 4 translates each frame statement into a duty and a record.

![Operator offline queue frame SCR-OPS-006](../../design/mockups/screens/05-operator-offline-sync.png)

Companion document: [telemetry and health](telemetry-and-health.md) (HW-TELEMETRY) defines the signal catalogue, heartbeat duties, clock trust rule, and firmware evidence bar this document consumes at reconnect.

## 2. Offline state table

Writers name six loss and health postures. Each posture maps to SM-DEVICE and SM-DOOR states. The platform posture column states door commands, assignments, and evidence handling at the posture. Threshold values read Unknown per HW-TELEMETRY Section 3.

| Posture | Detection evidence | SM-DEVICE and SM-DOOR mapping | Platform posture |
|---|---|---|---|
| Online | Fresh heartbeat and telemetry receipt inside the Unknown threshold. Fresh door, latch, occupancy, and tamper reports where the model fits each signal | SM-DEVICE AcceptedInService. SM-DOOR reconciled states: ClosedEmpty, ClosedOccupied, OpenEmpty, OpenOccupied, CommandPending during an authorized step | Assignment and door commands proceed under credential, assignment, and expiry validation. Step completion follows Rule PHY-RULE-1 in the state model |
| Degraded | Heartbeat or telemetry arriving late, one leg stale (telemetry stale with the command path live, or the command path failing with telemetry live), rising timeout or rejection counts | SM-DEVICE AcceptedInService held with health review flags under HW-TELEMETRY Section 7, or DegradedOffline at threshold expiry. Affected signals read stale per signal. SM-DOOR holds the last reconciled state with stale flags | The platform completes zero steps on stale evidence. The platform alerts ACT-03 and ACT-08 on sustained degradation. Writers hold new automatic assignment behind a degraded controller as a Proposed caution pending tenant policy. Door authority reads Unknown per failed leg and per model |
| Offline controller | Heartbeat and telemetry receipt past the Unknown threshold, or a Last Will offline payload | SM-DEVICE DegradedOffline. Each compartment behind the controller enters PHY-UNKNOWN. SM-DOOR reads Unknown | The platform refuses new door commands to the controller. The platform holds each assignment in a pending state under SM-ASSIGN, excludes the compartments from new automatic assignment, and alerts ACT-03 with ACT-08 and ACT-10. EX-01 handling applies |
| Cloud unreachable | Controller and site network live. Platform API, gateway, or broker unreachable from the site | SM-DEVICE holds the last accepted state with stale flags. SM-DOOR holds the last reconciled state with stale flags. Freshness fails at the cloud leg | The platform side completes zero steps and issues zero fresh commands. Controller-local behavior (queueing, display prompts, any fallback) reads Unknown per model. Writers claim zero cloud-unreachable door authority for a named model |
| Power loss | Power-loss report where fitted, heartbeat cessation, site power record from ACT-10 | SM-DEVICE RestoredAwaitingReconciliation on restore (Section 8), or ProvisioningFailed where loss interrupts a provisioning test. SM-DOOR Unknown during the loss | The platform completes zero steps from pre-loss intent. On restore, the controller reports door state, latch state, occupancy, tamper state, and last command outcome. EX-07 and DIV-06 handling applies (Section 7) |
| Network partition | Each side holds live local evidence with zero shared freshness. Retained values and cached records diverge between sides | SM-DEVICE state per side with stale flags. PHY-UNKNOWN for compartments with zero fresh shared evidence. SM-DOOR Unknown where the platform holds zero fresh report | Neither side treats the other side record as current. The platform marks retained values stale, completes zero steps on either side record alone, and reconciles on partition heal under Section 7. A partition raises ACT-03 and ACT-10 review |

Writers state one mapping rule: a posture describes platform handling. A posture proves zero physical facts. PHY-UNKNOWN governs each compartment with zero fresh evidence under any posture row.

## 3. Fail-closed default

Writers restate the fail-closed default from the state model Section 8 and the offline posture rule in the business process catalog Section 3. A12 owns the ruling record with the System Architect role. Writers mark the default Proposed pending the ruling.

1. **Zero offline unlock assumed.** No cached credential, queued intent, retained value, or local display state opens a door ahead of a platform-validated, unexpired command. Writers claim zero offline door authority in each posture row in Section 2.
2. **Cached-credential acceptance Unknown.** Offline credential presentation, the cached allowance window, and revocation enforcement lag read Unknown pending the Security Engineer ruling with the System Architect role. Domain events and commands Section 5.3 carries a Proposed window shape with Unknown values. This document copies zero window value.
3. **Evidence compartments.** Domain events and commands carries a Proposed stricter rule for evidence compartments: zero offline allowances build for evidence compartments, and each evidence access runs online custody and clearance checks. Writers carry the rule as Proposed pending the Security Engineer ruling.
4. **Expiry and dedup survive.** Expiry validation, command ID dedup, and evidence duties apply in full under each posture. An emergency command receives zero bypass of expiry, dedup, or evidence duties.
5. **Store-and-forward Unknown.** Controller store-and-forward behavior reads Unknown per model. Writers claim zero queued confirmation and zero queued door authority for a named model. Section 4 governs the operator surface queue the mockup frame shows, a queue with zero door authority.

## 4. Queue duties

Writers separate two queues. Conflation of the two queues breaks the fail-closed default.

| Queue | Holder | Contents | Door authority |
|---|---|---|---|
| Operator surface queue | Operator device (phone, kiosk surface, or office surface session) | Business actions taken offline: deposit confirmation, door-closed report, pickup start, in the mockup frame at SCR-OPS-006 | Zero. A queued action records intent on the device. Server acknowledgement governs completion |
| Controller queue | Controller per model where a profile record states a queue | Device reports or intents the model stores across a disconnect | Unknown per model. Writers claim zero actuation from a queued intent |

Writers state queue duties for the operator surface queue. Each duty names the frame statement from Section 1 as the source in words.

| Duty | Rule | Record |
|---|---|---|
| Storage marking | The device marks each queued action QUEUED at capture with action type, target compartment, business reference (parcel, recipient, deposit step), command or intent ID where one exists, and queue time. The frame marks show QUEUED beside deposit confirmation for L-08 (parcel P-221, CMD-8841, 09:38), door-closed report for L-08 (deposit step 4 of 5, 09:40), and pickup start for L-08 (recipient C-118, 09:41) | Queued-action record on the device with queue time and device clock value beside receipt time on send |
| Server-received-nothing marking | The device states Not sent and names the pending acknowledgement state per action. The frame notes read No server acknowledgement, Deposit stays unconfirmed, and Pickup stays incomplete | Per-action status held on the device until send and acknowledgement |
| Completion bar | The device and the platform tell zero recipients of a successful deposit ahead of server acknowledgement. The frame footer states the bar in one line. The platform sends zero recipient notices for an unconfirmed deposit | Confirmation record on server acknowledgement plus evidence join under Rule PHY-RULE-1 |
| Oldest-first send | On reconnect the queue sends oldest first, per the frame reconnect panel. The platform processes each compartment queue in platform receipt order under DATA-TELEMETRY Section 4.2 | Send order record per queue with original IDs carried |
| Dedup | The platform dedups on idempotency key and command ID. The frame panel states duplicate CMD-8841 rejected by idempotency key. Each duplicate returns the recorded outcome and appends zero second business record | Dedup record per repeat delivery with reason duplicate |
| Expired rejection | The platform and the controller reject each expired command on reconnect handling. The frame panel states expired commands actuate no door. A queued intent past the freshness window receives a fresh command through human action where the step stays valid (Section 6) | EVT-11 rejection record with reason expired |
| Queued intent freshness | A queued unlock intent records an idempotency reference, a timestamp, a locker identity, and a credential event reference, in the shape domain events and commands Section 5.1 carries. Writers carry the 2 minute proposal value from the kiosk design as Proposed with the governing value Unknown pending firmware and Security decisions. Domain events and commands Section 5.1 governs revalidation before each fresh command | Freshness decision record per intent with revalidation outcome |
| Controller queue marking | Where a profile record states a controller queue, the controller marks each stored report with device time, original event ID, and compartment ID. Absent a profile record, writers assume zero controller queue (Section 3 rule 5) | Stored-report record per model claim with profile reference |

Writers state one queue rule: a queued action proves device-side capture at queue time. A queued action proves zero server receipt, zero controller acceptance, and zero physical outcome.

## 5. Reconnect storm guard

A15 owns the storm guard shape. A11 owns broker values with ACT-10 evidence. Writers state shapes as Proposed and values as Unknown.

| Guard | Shape (Proposed) | Value status |
|---|---|---|
| Retry backoff with jitter | Each controller, kiosk, and operator device retries connection and queued uploads with increasing delay and jitter. Delay rises per failed attempt and resets on a fresh session | Base delay, cap, jitter range, and retry ceilings read Unknown pending device profiles, broker capacity evidence, and A11 review |
| Per-compartment rate limits | The platform rate-limits commands per compartment and rejects expired commands in bulk under EX-05 storm handling, with alerts to ACT-10 under PROC-11 | Rate values read Unknown pending capacity evidence. Writers invent zero throughput, latency, or scale figures |
| Bulk dedup on replay | Each bulk upload after reconnect carries original event IDs and command IDs. Consumers dedup in bulk on event ID, command ID, and idempotency key before each side effect, and process each compartment queue in platform receipt order | Dedup retention durations read Unknown per command class and device profile |
| Session churn alerting | The gateway records EVT-12 session changes per device. Churn patterns raise ACT-10 alerts under SM-DEVICE duplicate and stale command storm handling | Churn thresholds read Unknown. Owner: A15-performance-sre-engineer with A11-messaging-integration-architect |
| Retained value handling | Retained state values deliver with stale flags on subscribe after reconnect. Fresh publishes replace stale flags per compartment. A retained value replayed in bulk proves zero current facts | Broker retention per topic and queue reads Unknown pending capacity evidence |

Writers state one storm rule: reconnect traffic receives the same validation as live traffic. Storm guards shape timing and volume. Storm guards waive zero expiry, dedup, tenant, or evidence check.

## 6. Stale command and duplicate or out-of-order handling

Writers state handling for each defect class. EX-05 and DIV-08 govern the platform duties.

| Defect | Platform duty | Controller duty where fitted | Record |
|---|---|---|---|
| Expired command (stale) | Reject before issue where the platform clock passes expiry, and on reconnect receipt. Route the sender to reconciliation on the rejection record. A human authorizer issues a fresh command with new IDs where the step stays valid | Reject at receipt where the profile supports the expiry check. Zero actuation occurs | EVT-11 with reason expired |
| Duplicate command ID or idempotency key | Record one business outcome. Return the recorded outcome to each duplicate sender. The frame panel duty for duplicate CMD-8841 sits in this row | Actuate at most once per command ID. Zero second actuation per command ID | Duplicate-suppressed record per repeat delivery |
| Stale credential presentation | Deny the door command, count the failure under FR-022 thresholds, and write a denial record. Offline presentation follows Section 3 rule 2 | Deny actuation for a discharged or revoked credential inside a validated allowance window where a profile states a window. Writers hold window support as Unknown per model | Denial record with reason stale credential |
| Out-of-order events | Order platform events by platform commit sequence per aggregate. Order per-compartment device reports by platform receipt sequence joined through correlation ID. Order zero custody records through device time. Per-topic broker order proves zero cross-topic order | Report sequence values read Unknown per model where a model provides sequence numbers | Commit and receipt sequence values on each record |
| Replayed events after reconnect | Dedup each replayed event on event ID and business key before each side effect: notice send, credential discharge, exclusion lift, export entry. Replay zero expired commands | Dedup on command ID inside the Unknown retention window. Platform dedup carries the full duty after controller retention expiry | Replay dedup record per bulk run |
| Wrong-compartment report on reconnect | Block the completion record, keep item state unchanged, alert ACT-03 with both compartment IDs (DIV-02, EX-02) | Report compartment ID per reading where fitted | Divergence record per Section 7 |

Writers state one ordering rule: platform receipt time and commit order govern each ordering decision. Device time serves forensic comparison and serves zero ordering duty, per HW-TELEMETRY Section 4.

## 7. Partial physical completion reconciliation

Writers apply the reconciliation procedure in the state model Section 5 to each EX-07 restore, each DIV-06 loss mid-cycle, and each reconnect with an in-flight step. A partial physical completion means the physical leg advanced (door opened, item placed or removed, door closed) with zero matching server record, or a server record advanced with zero matching physical evidence. ACT-03 owns the site-level outcome. ACT-07 owns evidence custody outcomes. ACT-06 owns IT asset condition outcomes. ACT-08 owns repair facts. ACT-10 owns device faults.

| Step | Duty | Actor |
|---|---|---|
| 1. Freeze | The platform holds the affected assignment, custody, rental, and credential-discharge records in DIG-BLOCKED. The platform releases zero events and zero notices for the step to any recipient. Alerting stays active during the freeze. The frame duty reads in the reconnect panel: custody steps wait for evidence | Platform. ACT-03 receives the freeze alert |
| 2. Collect fresh evidence | The platform requests or awaits a fresh controller report per compartment: door state, latch state, occupancy value, tamper value, fault flags, last command ID and outcome, and device timestamp for each value. Each absent signal carries the PHY-UNKNOWN flag. Each retained topic value carries a stale flag | Controller reports. ACT-10 restores service |
| 3. Join | The platform joins digital and physical records on compartment ID and correlation ID. The platform checks direction per step type (deposit requires an occupied reading after placement, pickup requires an empty reading after removal, return requires an occupied reading after placement) and sequence (open report, placement or removal interval, closed report, latch report) | Platform |
| 4. Decide | The platform records one outcome per step: completed on a full match, blocked on a mismatch or a missing signal, or unknown on absent evidence. The platform writes the outcome as a new reconciliation record and edits zero prior records | Platform |
| 5. Inspect | Where evidence stays missing or conflicting, ACT-03 records an inspection: compartment ID, door and latch state observed, contents observed, occupancy observed, actor, and time. ACT-08 records repair facts beside the inspection where a fault caused the divergence. The inspection record substitutes for a missing signal for that step and edits zero sensor reports | ACT-03 records inspection. ACT-08 records repair facts |
| 6. Complete, reopen, or route | On a match or a recorded inspection outcome, the platform completes or reopens the step from the reconciliation record. On a physical fault, the platform opens or continues a PROC-10 work order and holds the compartment out of assignment. On a custody dispute, the platform freezes transfers and routes disposition to the custodian role under EX-10 | Platform with ACT-03 |
| 7. Reissue by human action | The platform replays zero door commands on reconnect or on reconciliation. A human authorizer reissues a fresh command with a new command ID, a new idempotency key, and a new expiry where the step stays valid, after revalidation of assignment, credential state, and revocation state | Human authorizer |

Writers state one reconciliation invariant, restated from the state model: reconciliation completes a step on evidence joined in Steps 2 to 5, or on an inspection record from Step 5. Reconciliation completes zero steps on the pre-loss digital record alone. The mockup frame door-closed report in the queue (deposit step 4 of 5, Not sent) illustrates the blocked state: the deposit stays unconfirmed until the platform holds the joined evidence or an ACT-03 inspection record.

## 8. Recovery verification steps (SM-DEVICE and SM-DOOR)

Writers state recovery as a verification sequence. Each step names the state machine guard the step satisfies. A failed guard routes the device or door to the failure row at the end of the table.

| Step | Verification | Guard served |
|---|---|---|
| 1. Reconnect detected | The broker records a fresh session (EVT-12). The gateway records platform receipt time for the first heartbeat and the first fresh sensor report per compartment | SM-DEVICE DegradedOffline to RestoredAwaitingReconciliation entry |
| 2. Restore report collected | The controller reports door state, latch state, occupancy value, tamper value, fault flags, and last command outcome per compartment behind the controller. Each value carries device time and receipt time. Absent signals carry Unknown flags | SM-DEVICE RestoredAwaitingReconciliation state |
| 3. Door states reconciled | SM-DOOR moves each compartment Unknown to ClosedEmpty or ClosedOccupied on a fresh report naming the compartment ID, or to DoorFault where reports conflict, jam, ajar, wrong-compartment, or occupancy-mismatch conditions hold. PHY-UNKNOWN exits on the first fresh report or on an ACT-03 or ACT-08 inspection record | SM-DOOR Unknown exit transitions |
| 4. In-flight steps reconciled | The platform runs Section 7 per in-flight step. Each step records completed, blocked, reopened, or unknown with evidence references. Zero steps complete from pre-loss intent | SM-DEVICE RestoredAwaitingReconciliation to AcceptedInService guard: each in-flight step reconciled, or inspection outcomes recorded for contradictory reports |
| 5. Acceptance recorded | ACT-03 acceptance returns the device to AcceptedInService where the guard passes. The audit event records the reconciliation outcome per step | SM-DEVICE acceptance transition |
| 6. Fresh commands only | Door steps resume on fresh commands with new IDs through human action where a step stays valid. Queued and replayed commands receive Section 6 handling | SM-DOOR CommandPending entry guards (assignment active, credential valid, device AcceptedInService) |
| 7. Return to assignment | The platform returns each compartment to assignment eligibility on reconciled fresh readings. DIG-AVAILABLE entry requires fresh door and occupancy evidence or an ACT-03 inspection record | State model DIG-AVAILABLE entry condition |

Failure exits from the sequence:

| Failed guard | Exit state | Response |
|---|---|---|
| Restore reports absent after reconnect (provisioning or service) | SM-DEVICE ProvisioningFailed where a test was running, or DegradedOffline held in service | ACT-10 repeats the test or attends site. ACT-03 receives alerts. Assignment behind the controller stays blocked or held |
| Firmware or protocol mismatch on rejoin | SM-DEVICE ProvisioningFailed | The platform records both versions in the audit event. ACT-10 corrects firmware or profile and repeats the cycle (HW-TELEMETRY Section 6) |
| Conflicting restore reports | SM-DOOR DoorFault with reason code | ACT-08 clears the fault. Return follows repair verification: fresh readings, a passing test cycle where the profile supports the test, and ACT-03 verification |
| Occupancy mismatch at restore | SM-DOOR DoorFault, reason OccupancyMismatch, then Unknown where readings stay contradictory | ACT-03 inspection record plus a fresh hardware report before release. ACT-07 joins for evidence compartments |
| Prolonged offline in service | SM-DEVICE DegradedOffline held | ACT-10 attends site under SM-MAINT. ACT-03 withdraws compartments from new assignment after the Unknown tenant threshold. On-site removal verification closes a retired device record where the device stays unreachable |

Writers state one recovery rule: recovery completes on verified evidence per step. A reconnect event alone returns zero devices to service and completes zero steps.

## 9. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Offline credential presentation, cached allowance window, revocation lag, and evidence offline exclusion | Security Engineer (A12-security-architect) with System Architect role | Section 3 rules 2 and 3 stay Proposed, values Unknown |
| 2 | Per-model store-and-forward and controller queue support | A10-iot-hardware-architect with ACT-10 evidence | Section 4 controller queue rows Unknown per model |
| 3 | Heartbeat interval, stale threshold, and assignment withdrawal timing | A10-iot-hardware-architect with tenant policy | Section 2 posture boundaries Unknown |
| 4 | Backoff base, cap, jitter range, retry ceilings, per-compartment rate limits, session churn thresholds | A11-messaging-integration-architect with A15-performance-sre-engineer and ACT-10 evidence | Section 5 shapes Proposed, values Unknown |
| 5 | Queued intent freshness window governing value and revalidation set | A10-iot-hardware-architect with A12-security-architect | Section 4 freshness duty, proposal value 2 minutes carries Proposed status |
| 6 | Dedup retention durations per command class and device profile, replay window, broker retention | A11-messaging-integration-architect with A10 evidence | Sections 5 and 6 retention values Unknown |
| 7 | Degraded posture assignment caution and tenant policy shape | A15-performance-sre-engineer with A10-iot-hardware-architect and tenant policy | Section 2 Degraded row Proposed caution |

## 10. Traceability

Writers trace posture rows to SM-DEVICE DegradedOffline and RestoredAwaitingReconciliation transitions and SM-DOOR Unknown entries, queue duties to the operator offline queue frame SCR-OPS-006 duties in words and to domain events and commands Sections 5.1 and 5.2, storm guards to domain events and commands Section 5.4 and SM-DEVICE storm handling, stale and duplicate rows to EX-05, DIV-08, EVT-11, and CMD-01 to CMD-09 expiry and dedup rules, reconciliation steps to the state model Section 5 procedure and EX-07 with DIV-06, and recovery guards to SM-DEVICE and SM-DOOR transition guards. Writers trace offline evidence handling to EX-01 and power-loss handling to EX-07 in the business process catalog. Writers claim zero implementation, zero broker configuration, and zero device evidence from a citation.

## 11. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A15-performance-sre-engineer | Initial Phase 10 draft: six-posture offline state table mapped to SM-DEVICE and SM-DOOR, fail-closed default with cached-credential Unknown, operator and controller queue duties from screen SCR-OPS-006, Proposed reconnect storm guard shapes, stale and duplicate handling, ACT-03 inspection reconciliation, recovery verification sequence | |
