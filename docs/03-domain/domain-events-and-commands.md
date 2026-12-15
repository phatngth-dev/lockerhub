---
id: DOM-EVENTS
title: LockSys Domain Events and Commands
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

# LockSys Domain Events and Commands (DOM-EVENTS)

Owner: A10-iot-hardware-architect. Reviewers: A11-messaging-integration-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim approval for zero catalogue rows. Person names stay Unknown.

## 1. Purpose and scope

The IoT and Hardware Architect (A10) catalogues domain commands and domain events for Phase 03 door, deposit, pickup, custody, credential, maintenance, and emergency flows. The Messaging and Integration Architect (A11) reviews transport, ordering, replay, and reconnect rules. The Security Architect (A12) reviews expiry, revocation, and replay-resistance rules. Readers use this catalogue to trace each command from issuer to compensation, and each event from producer to consumer and replay handling.

Writers take process substance from the [business process catalog](../02-business-analysis/business-process-catalog.md) processes PROC-03 to PROC-11 and exception classes EX-01 to EX-10, door timing proposals and offline intent handling from [06-kiosk-design.md](../05-projects/locksys/11-end-to-end-system-design/06-kiosk-design.md) Sections 5 and 6, and the device topic tree and acknowledgement correlation from [08-api-device-design.md](../05-projects/locksys/11-end-to-end-system-design/08-api-device-design.md) Section 7. Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite PROC, EX, FR, CMD, and EVT labels as trace anchors and claim no implementation from a citation.

Writers hold hardware capability as Unknown per manufacturer, model, controller revision, and firmware version. Writers claim no command payload support, sensor report, secure clock, or offline queue for any model. Section 2 restates the topic tree from Section 7 of the device design document. The device design document owns topic naming decisions. Writers change zero topic names in this catalogue.

Companion document: [locker physical and digital state model](locker-physical-digital-state-model.md) defines the digital and physical tracks, divergence cases DIV-01 to DIV-08, and reconciliation for each command and event below.

## 2. Reading rules and shared envelope

Writers use three terms with fixed meanings:

- **Command.** An instruction a named issuer sends to a target aggregate with an expiry time and an acknowledgement expectation. A command asserts intent. A command proves zero physical outcomes.
- **Event.** A statement a producer appends after a fact occurs. An event records one outcome for one subject. Consumers treat each event ID once (Section 4).
- **Confirmation.** Platform completion of a business step on joined digital and physical evidence under Rule PHY-RULE-1 in the companion document. Confirmation commands in Section 3 (CMD-03 and CMD-04) record platform join outcomes. Confirmation commands actuate zero doors.

The platform carries device traffic on the topic tree in [08-api-device-design.md](../05-projects/locksys/11-end-to-end-system-design/08-api-device-design.md) Section 7:

```text
locksys/{tenantId}/{facilityId}/{lockerId}/telemetry
locksys/{tenantId}/{facilityId}/{lockerId}/state
locksys/{tenantId}/{facilityId}/{lockerId}/command
locksys/{tenantId}/{facilityId}/{lockerId}/ack
```

Writers carry the device design rulings in words for this catalogue: controllers publish telemetry, state, and ack messages under each controller identity scope and subscribe to the command topic for the enrolled locker set. The broker rejects each message with mismatched topic and certificate binding. Commands carry zero retain flag. State messages carry retain for last known display. Each command carries a unique command identifier, and each ack carries the same identifier.

**Transport boundary (A11 input, Proposed).** MQTT QoS 2 gives exactly-once delivery per transport hop between broker parties. QoS 2 provides zero end-to-end business guarantee across issuer retries, queued intents, reconnect replay, and consumer restarts. The platform and each consumer deduplicate on the fields in Section 2.1. Message quality settings provide transport behaviour and provide zero single-delivery business guarantee. Writers restate the EX-05 rule from the [business process catalog](../02-business-analysis/business-process-catalog.md) Section 2.

### 2.1 Envelope fields

Each command and each event carries the fields in this table. Writers mark field rules Proposed pending Phase 04 requirement tracing and Phase 06 contract decisions.

| Field | Rule |
|---|---|
| `commandId` / `eventId` | One unique ID per command issuance and per event append. The issuer generates the ID once and reuses the ID across retries of the same intent. A new intent receives a new ID. |
| `idempotencyKey` | One key per business intent. Retries of one intent reuse one key. The first successful processing records the outcome under the key. Each repeat delivery returns the recorded outcome and appends zero second business record (Section 5.2). |
| `correlationId` | One ID per business attempt, shared by the authorization record, the command, the ack, the sensor evidence set, and the completion or divergence record. A human reissue after timeout or reconciliation receives a new correlation ID (companion document, Section 5 Step 7). |
| `tenantId`, `facilityId`, `compartmentId` (lockerId in topic segments) | Tenant and site scope on each message. Consumers reject each cross-tenant reference and write a security audit event. Topic segment IDs match REST resource IDs per the device design document. |
| `actorId` / issuer role | Named actor or system issuer per message. Door commands name the validating platform flow and the presenting holder role. Emergency commands name the authorizer (CMD-09). |
| `aggregateId` and `aggregateVersion` | Target aggregate identity and version at issue. Writers hold final aggregate boundaries as Proposed pending Phase 03 domain model consolidation in the parallel Phase 03 documents. |
| `issuedAt` (platform clock) and `deviceTime` where reported | The platform clock governs expiry and freshness decisions (Proposed). Each consumer records platform receipt time beside device time. Clock skew tolerance stays Unknown (Section 4). |
| `expiresAt` (commands) | Issue time plus a short lifetime. The lifetime value stays Unknown per command class, tenant policy, and device profile. Section 5.1 governs rejection practice. |
| `schemaVersion` | Payload version per message class. Consumers ignore unknown fields inside one major version per the device design versioning rule. |

## 3. Command catalogue

Writers catalogue CMD-01 to CMD-09. Each row states issuer role, target aggregate, idempotency key rule, expiry, correlation ID, acknowledgement expectation, and compensation on timeout. ACT labels name roles from the [business process catalog](../02-business-analysis/business-process-catalog.md). "Platform" names the validating platform flow for the presenting holder.

| ID and name | Issuer role | Target aggregate | Idempotency key rule | Expiry | Correlation ID | Ack expectation | Compensation on timeout |
|---|---|---|---|---|---|---|---|
| CMD-01 UnlockDoor | Platform access authorization on a validated presentation by ACT-04, ACT-05, ACT-06, ACT-07, or ACT-10 (provisioning test); ACT-08 for a maintenance test cycle | Door / compartment control | One key per authorized access attempt. Retries reuse the key and return the first ack outcome. The controller actuates at most once per command ID. | Short-lived lifetime per attempt. Value Unknown per tenant policy and device profile. Controller rejects each command past expiry (Section 5.1). | New correlation ID per attempt. The ID joins authorization, command, ack, door evidence, occupancy evidence, and completion or divergence records. | Controller ack on the ack topic carrying the command ID, plus separate sensor evidence (EVT-02 and EVT-03). Ack proves acceptance. Ack proves zero door facts. | Acknowledgement timeout or evidence timeout holds the step in DIG-BLOCKED, alerts ACT-03, and opens incident handling. A human authorizer reissues a fresh command with new IDs where the step stays valid. The platform replays zero expired commands. |
| CMD-02 LockDoor | Controller relock policy on pending-open expiry; platform where a device profile supports an explicit lock instruction (support Unknown per model) | Door / compartment control | One key per lock intent. Timer relock records the originating command ID as the idempotency source. Duplicate lock intents return the first outcome. | Timer value Proposed in the kiosk design (30 second pending-open hold) with firmware value Unknown per model. The controller relocks a closed door. The controller relocks zero open doors on a timer. | Same correlation ID as the originating unlock attempt for timer relock. A platform lock instruction carries the step correlation ID. | Latch-engaged sensor evidence (EVT-02). An ack without latch evidence leaves the compartment in PHY-CLOSED-UNLATCHED or PHY-FAULT. | Missing latch evidence after close enters PHY-CLOSED-UNLATCHED handling, prompts the holder, and escalates to PHY-FAULT and ACT-03 on timeout (DIV-03). A second lock instruction to a faulted door stays blocked except technician test handling. |
| CMD-03 ConfirmDeposit | Depositor surface submits holder confirmation; the platform records completion on evidence join | Assignment / parcel, custody, or rental record per vertical | One key per assignment and deposit attempt. Duplicate confirmations for one correlation ID return the recorded deposit outcome and append zero second deposit or custody-start record. | Assignment and hold expiry per tenant policy and vertical rules (values Unknown, including the Contradictory hold timing carried in EX-08). An expired assignment rejects confirmation and routes handling to PROC-08 and PROC-11 paths. | Joins assignment, CMD-01 records, door-open evidence, door-closed and latch evidence, occupancy evidence, and holder confirmation. | Zero device ack. The platform outcome is the confirmation record plus EVT-05. Recipient notice issues after confirmation. The platform sends zero recipient notices for an unconfirmed deposit. | Missing or mismatched evidence holds the deposit pending, withholds the recipient notice, freezes the compartment under DIV-04 handling where occupancy contradicts, and requires inspection before release. |
| CMD-04 ConfirmPickup | Holder surface (kiosk or recipient surface) submits holder confirmation; the platform records completion on evidence join | Assignment / parcel, custody, or rental record per vertical | One key per assignment and pickup attempt. The platform discharges credential use on the first confirmed retrieval. Each later attempt with the used credential rejects as a discharged credential. | Credential and assignment expiry bind the attempt. Value per credential scope (Unknown per tenant policy for guest pass duration). Expired credentials reject before CMD-01 issue. | Joins credential presentation, CMD-01 records, door evidence, empty-occupancy evidence, and holder confirmation. | Zero device ack. The platform outcome is the confirmation record plus EVT-06. Survey trigger under FR-027 follows EVT-06. | Occupied-after-removal or missing latch evidence holds pickup incomplete, alerts ACT-03, and opens maintenance handling (DIV-03, DIV-04). Credential reissue follows PROC-09 after revocation of a lost credential. |
| CMD-05 TransferCustody | Custodian ACT-07 (evidence), ACT-06 (assets), or ACT-02 / ACT-03 (keys); receiving actor confirms on the surface | Custody record per item | One key per transfer intent. A mistaken transfer records a compensating custody event referencing the original event ID. Writers edit zero original custody events. | Transfer intent expiry per tenant policy (value Unknown). An expired intent requires a fresh custodian instruction. Legal hold and dispute freeze state block each transfer (EX-10). | One correlation ID per transfer attempt, joining authorization, CMD-01 records, occupancy direction evidence, giver, receiver, item, compartment, and time. Bulk key checkout joins per-key records under one parent reference. | Receiver confirmation on the surface plus EVT-07. Door evidence joins the transfer record where a locker move occurs. A transfer with zero locker move records both signatures where tenant policy requires signatures. | Clearance failure denies the transfer with HTTP 403 to the surface, a security alert, and a denial audit event. Evidence mismatch freezes the custody record. Disputed identity or condition freezes further transfers pending custodian disposition. |
| CMD-06 RevokeCredential | Issuer role, ACT-01 for platform credentials, or ACT-12 / ACT-03 path for holder-reported loss under PROC-09 | Credential | One key per revocation intent. Repeat revocation returns the recorded revoked outcome. Revocation holds zero reactivation path (FR-024). | Effect is immediate in the platform record. Offline propagation lag bounds through the cached allowance window expiry (Proposed in the kiosk design). Lag value stays Unknown pending the Security Engineer ruling. | Joins loss report or issuer instruction, revocation record, session termination records, holder notices, and replacement issue records. | Platform revocation record plus session termination. Kiosk and controller confirmation returns on reconnect or next presentation (EVT-08). Each offline acceptance inside the window records a bounded lag for ACT-11 review. | Replacement issue requires revocation first, then ACT-03 approval where the assignment stays live. The platform preserves the revoked record in audit history. A disconnected surface that misses revocation enforces revocation at next connection or window expiry, whichever arrives first (Proposed). |
| CMD-07 EnterMaintenanceMode | ACT-03 creates and assigns; ACT-08 accepts and enters mode under the work order | Compartment / device maintenance state | One key per work order entry. Duplicate entries return the recorded entry outcome. | Mode persists until CMD-08. Each work order carries a schedule window per PROC-10 (value per work order). | Joins work order, fault or schedule record, entry record, assignment exclusion record, and holder interruption notices. | Platform entry record plus DIG-MAINTENANCE state. Physical reports continue where the model provides each signal. Zero device ack is required for entry where a device stays offline; the work order stays open until telemetry or on-site verification confirms state. | Parts shortage or device offline during repair holds the work order open and alerts ACT-03. A live assignment blocked by entry follows ACT-03 disposition with holder notice. |
| CMD-08 ExitMaintenanceMode | ACT-03 on ACT-08 test evidence | Compartment / device maintenance state | One key per exit verification. A failed verification returns the compartment to DIG-MAINTENANCE under the same work order. | Zero expiry. Exit requires fresh readings at verification time. | Joins work order, repair record, test readings, test cycle records, and the ACT-03 verification record. | Fresh door, latch, occupancy, and tamper readings where the model provides each signal, plus one passing test cycle where the profile supports the test. Repair completion alone acknowledges zero exits. | Failed test readings keep the compartment out of assignment, return the task to ACT-08 with the failed readings, and escalate a persistent fault to ACT-10. |
| CMD-09 EmergencyOpen | Named authorizer (role list Unknown per tenant). Proposed dual control: authorizer plus witness, each with a personal credential | Door / compartment control, plus custody record where the item class requires custody records | One key per emergency intent. Duplicate delivery returns the first ack outcome and writes zero second openings. | Short-lived lifetime per opening. Value Unknown per tenant policy and device profile. Expired emergency commands reject under Section 5.1 with zero exceptions. | Joins reason record, authorizer and witness identities, command, ack, door evidence, inspection record, and custody-chain entry. | Controller ack plus sensor evidence plus post-opening inspection record. Zero elements in this set substitute for the others. Alerts to ACT-03 and ACT-11 issue at command time where connectivity allows. | Missing evidence leaves the emergency entry open in PROC-11 handling. ACT-03 records contents, occupancy, and reseal state. For evidence, ACT-07 appends the emergency event to the custody chain. Writers grant zero bypass of expiry, dedup, or evidence duties to emergency commands. |

Writers state three catalogue invariants:

1. Each door-moving command (CMD-01, CMD-02 platform form, CMD-09) requires platform validation of actor, tenant, credential or authorizer state, assignment match, and expiry before issue. The platform records intent at issue time and completion on evidence.
2. Each confirmation and transfer command (CMD-03, CMD-04, CMD-05) requires evidence joined under the companion document Rule PHY-RULE-1. Holder confirmation alone completes zero steps.
3. Each state-changing command (CMD-06, CMD-07, CMD-08) writes an append-only record. Corrections use new records referencing the original IDs.

## 4. Event catalogue

Writers catalogue EVT-01 to EVT-12. Each row states producer, consumers, ordering and dedup rule, replay handling, and clock skew tolerance. Writers state clock skew tolerance as Unknown in each row. Section 5.5 states the shared skew rule.

| ID and name | Producer | Consumers | Ordering and dedup rule | Replay handling | Clock skew tolerance |
|---|---|---|---|---|---|
| EVT-01 DoorCommandAcked | Controller per command ID | Platform door control, assignment records, ACT-03 fault alerts | Dedup on command ID. Duplicate acks return the recorded outcome. Per-compartment order follows command issue sequence. | Replayed acks after reconnect dedup on command ID and append zero second outcomes. | Unknown |
| EVT-02 DoorStateReported | Controller per compartment (door and latch values) | Platform physical track, kiosk displays, telemetry monitoring, ACT-03 alerts | Dedup on event ID. Latest platform receipt order governs display. Custody order follows platform commit order. Device sequence numbers order reports where the model provides sequence values (Unknown per model). | Retained state values deliver last known state on subscribe with a stale flag. Fresh publishes replace stale values. Replayed reports dedup on event ID. | Unknown |
| EVT-03 OccupancyReported | Controller per compartment | Platform physical track, assignment joins, ACT-03 alerts, custody joins | Dedup on event ID. Occupancy joins a step through correlation ID and compartment ID, with zero reliance on device time alone. | Replayed reports dedup on event ID. A stale occupied or empty value after reconnect marks each affected step pending inspection until a fresh report or inspection record arrives. | Unknown |
| EVT-04 TamperAlerted | Controller per compartment | Platform physical track, ACT-03, ACT-11, custody freeze handling | Dedup on event ID plus compartment alert sequence where the model provides sequence values (Unknown per model). Each distinct alert episode appends one event. | Replayed alerts dedup on event ID. Repeat physical episodes with new event IDs each append. | Unknown |
| EVT-05 DepositConfirmed | Platform assignment join | Parcel, custody, rental modules; recipient notification; ACT-03 | Dedup on (assignmentId, correlationId). One confirmation per deposit attempt. Order follows platform commit order. | Replayed confirmations return the recorded outcome. Notification consumers dedup on event ID and send zero duplicate recipient notices. | Unknown |
| EVT-06 PickupConfirmed | Platform assignment join | Parcel, custody, rental modules; credential discharge; survey trigger; ACT-03 | Dedup on (assignmentId, correlationId). The first confirmed retrieval discharges each linked credential use. | Replayed confirmations dedup on event ID. Each later pickup attempt with a discharged credential rejects under CMD-04. | Unknown |
| EVT-07 CustodyEventWritten | Platform custody module on CMD-05 join and on deposit, retrieval, transfer, storage condition, tamper, and release steps | Custodian roles, ACT-11 audit review, evidence export under PROC-11 | Append-only order by platform commit sequence per item. Consumers never reorder custody events by device time. Each event names giver, receiver, item, compartment, actor, and time. | Replay appends zero duplicates. Dedup on event ID plus item commit sequence. Corrections append compensating events referencing original event IDs. | Unknown |
| EVT-08 CredentialStateChanged | Platform credential module (issued, activated, locked, discharged, revoked, replaced) | Surfaces, kiosk and controller allowance caches, ACT-12, ACT-11 for evidence scope | Dedup on event ID. Per-credential order follows platform commit sequence. Revocation events take precedence over each earlier state at each consumer. | Offline consumers apply each queued revocation on reconnect and record the lag. Replayed state events dedup on event ID and apply zero state regressions past a recorded revocation. | Unknown |
| EVT-09 MaintenanceModeEntered | Platform maintenance module on CMD-07 | Assignment engine (exclusion), ACT-03, ACT-08, holder notices | Dedup on (workOrderId, correlationId). One entry per work order activation. | Replayed entries dedup on event ID. Assignment consumers keep the compartment excluded until EVT-10. | Unknown |
| EVT-10 MaintenanceModeExited | Platform maintenance module on CMD-08 verification | Assignment engine, ACT-03, ACT-08 | Dedup on (workOrderId, correlationId). Exit emits after EVT-09 per work order. Zero exits emit on repair completion alone. | Replayed exits dedup on event ID. Each replay returns the verification record without a second assignment release. | Unknown |
| EVT-11 CommandRejected | Platform (pre-issue validation) and controller (receipt validation), each with reason expired, duplicate, stale credential, wrong compartment, or offline) | Issuing flow, ACT-03, ACT-10 for storm patterns, audit records | Dedup on (commandId, reason). Each rejection appends one record. Repeated identical rejections for one command ID aggregate under one correlation ID for alerting. | Replayed rejections dedup on command ID. Senders reconcile on the rejection record and issue fresh commands through human action where the step stays valid. | Unknown |
| EVT-12 DeviceConnectivityChanged | Broker and platform ingestion (retained state publish, Last Will offline payload, reconnect publish) | Platform physical track (PHY-UNKNOWN entry and exit), ACT-03, ACT-10, dashboards | Dedup on (deviceId, session sequence) where the broker provides session values (Unknown per model and broker profile). Last known values carry publish timestamps. | Reconnect publishes fresh state and clears stale flags. Each retained value replayed on subscribe marks stale until a fresh publish arrives. Bulk reconnect handling follows Section 5.4. | Unknown |

Writers state two event invariants:

1. Each physical event (EVT-02, EVT-03, EVT-04) records device time and platform receipt time. Consumers join events through IDs in Section 2.1. Consumers order zero custody records through device time.
2. Each platform event (EVT-05 to EVT-10) appends through platform commit order. Consumers dedup on event ID before each side effect (notice, discharge, exclusion lift, export entry).

## 5. Temporal rules

### 5.1 Expired command rejection

Writers state the expiry rule as Proposed. The platform validates expiry before issue. The controller validates expiry at receipt where the device profile supports the check (Unknown per model). Each validator rejects an expired command with EVT-11 reason expired and actuates zero doors.

Writers distinguish three lifetimes. The door command lifetime (CMD-01, CMD-02, CMD-09) stays short per attempt, value Unknown. The credential allowance lifetime for offline presentation stays Proposed in the kiosk design with a cached window and secure clock enforcement, value and mechanism Unknown pending device profiles and the Security Engineer ruling. The assignment, reservation, and hold lifetimes stay tenant policy values, value Unknown. A long assignment lifetime extends zero door command lifetime. A valid credential extends zero expired command lifetime.

Queued intent freshness follows the kiosk design proposal in [06-kiosk-design.md](../05-projects/locksys/11-end-to-end-system-design/06-kiosk-design.md) Section 5.1 in words: a queued unlock intent records an idempotency reference, a timestamp, a locker identity, and a credential event reference. The controller executes zero queued intents on reconnect past the freshness window or after assignment or locker state changes. The platform revalidates assignment and credential status, including revocation, and issues a fresh command for each still-valid intent. Writers carry the 2 minute proposal value from the kiosk design as Proposed with the governing value Unknown pending firmware and Security decisions.

### 5.2 Duplicate delivery handling

Writers state one dedup practice for commands and one for events.

| Duplicate case | Platform practice (Proposed) | Controller practice (Proposed) |
|---|---|---|
| Same command ID delivered twice | Records one outcome. Returns the recorded ack or rejection to each sender. | Actuates at most once per command ID. Returns the original ack per repeat delivery. |
| Same idempotency key with a new command ID for one intent | Returns the recorded outcome under the key. Appends zero second authorization, deposit, pickup, custody, entry, exit, or emergency record. | Records the key with the command outcome where the profile supports key storage (Unknown per model). Zero key storage places the full dedup duty on the platform, and the platform holds each step pending-event inspection where a second actuation report arrives. |
| Same event ID delivered twice (EVT-01 to EVT-12) | Dedups before each side effect. Appends zero second business record. | Stores zero event outcomes. Each repeat publish carries the original event ID. |
| Duplicate presentation after discharge or revocation | Rejects the attempt, records the attempt, and counts failures under FR-022 thresholds where the presentation fails validation. | Denies actuation for each discharged or revoked credential presented inside a validated allowance window, and queues the denial event. |

Dedup retention duration stays Unknown per command class and device profile. Retention expiry weakens controller dedup practice. Platform dedup on command ID, idempotency key, and event ID carries the full business duty after controller retention expiry.

### 5.3 Stale credential handling

Writers state stale credential handling through PROC-09 in the [business process catalog](../02-business-analysis/business-process-catalog.md):

- The platform rejects each expired, revoked, locked, discharged, wrong-tenant, and assignment-mismatched credential before CMD-01 issue. Each rejection writes EVT-11 with reason stale credential or records the PROC-09 failure path, per reason.
- Lockout practice follows FR-022: five failures lock a credential for 30 minutes and ten failures revoke the credential. Success resets the failure counter. Writers restate each threshold from PROC-CAT and claim zero values as Approved.
- Revocation (CMD-06) reaches connected surfaces at once. Connected surfaces enforce revocation at once. Offline cached-allowance behaviour stays UNKNOWN pending the SEC-009 ruling; if a ruling permits cached allowances, revocation applies at next connection or window expiry with each offline acceptance recording bounded lag. Each offline acceptance inside the window records a bounded lag (value Unknown) for ACT-11 review.
- Evidence lockers carry a Proposed fail-closed offline rule in the kiosk design: zero offline allowances build for evidence compartments, and each evidence access runs online custody and clearance checks. Writers carry the rule as Proposed pending the Security Engineer ruling.

### 5.4 Delayed and out-of-order events, replay, and reconnect storms

Writers state ordering practice as Proposed:

1. **Per-compartment order.** The platform orders door and occupancy reports per compartment through platform receipt sequence, joined through correlation ID for each step. Device sequence numbers assist ordering where a model provides values (Unknown per model).
2. **Delayed evidence.** A delayed ack or sensor report joins the correlation ID on arrival. The platform completes the step on a full delayed match and records receipt times beside device times. A delayed report that contradicts a recorded inspection outcome appends a divergence record and freezes the step for ACT-03 disposition. Writers edit zero recorded outcomes.
3. **Out-of-order evidence.** A closed report arriving before an open report for one correlation ID holds the step in DIG-EXCHANGE-PENDING until the evidence set resolves or a timeout routes the step to DIG-BLOCKED. The platform completes zero steps on partial sets.
4. **Replayed events after reconnect.** Consumers dedup each replayed event on event ID (Section 4). Retained state values publish with stale flags. The physical track enters PHY-UNKNOWN for each compartment with zero fresh report after reconnect.
5. **Command replay resistance (A12 input).** Expiry, correlation ID, command ID dedup, device identity binding, and tenant scoping reject each replayed door command past its lifetime or past its first actuation outcome. Writers state each control as Proposed pending Phase 06 contract and security design. Transport QoS 2 contributes per-hop delivery practice and contributes zero replay resistance across restarts, queues, and reconnects.

**Reconnect storms (backoff Proposed, values Unknown).** Writers propose each storm practice in this document with zero values fixed:

- Each controller and kiosk retries connection and queued uploads with increasing delay and jitter (Proposed). Backoff base, cap, jitter range, and retry ceilings stay Unknown pending device profiles, broker capacity evidence, and A11 review.
- The platform rate-limits commands per compartment and rejects expired commands in bulk under EX-05 storm handling, with alerts to ACT-10 under PROC-11. Rate values stay Unknown pending capacity evidence. Writers invent zero throughput, latency, or scale figures.
- Each bulk upload after reconnect carries original event IDs and command IDs. Consumers dedup in bulk under Section 5.2 and process each compartment queue in platform receipt order.
- Retained state floods on mass reconnect mark each value stale until fresh publishes arrive. Dashboards display last known state with last publish time during each flood.

### 5.5 Clock skew rule

Writers state one skew rule for each command and each event. Clock skew tolerance stays Unknown for each row in Sections 3 and 4 and for each new row Phase 04 adds.

- The platform clock governs each expiry, freshness, and allowance decision (Proposed).
- Each consumer records platform receipt time and device time beside each report. ACT-10 reviews each device with repeated skew flags under device health handling.
- A skew flag extends zero command lifetime, zero credential lifetime, and zero queued intent freshness. Platforms and controllers reject each message past expiry under the platform clock practice in this document, and record the dual timestamps for incident review.
- Custody and audit order follows platform commit order. Device time serves forensic comparison and serves zero ordering duty.

## 6. Trace notes

| Catalogue range | Process trace | State trace |
|---|---|---|
| CMD-01, CMD-02 | PROC-03 provisioning test, PROC-04 deposit, PROC-05 pickup, PROC-06 rental access, PROC-07 custody move, PROC-08 return | Companion document DIG-AUTHORIZED to DIG-ACKNOWLEDGED, PHY states in Section 3.2 |
| CMD-03, CMD-04 | PROC-04, PROC-05, PROC-06, PROC-08 | DIG-STEP-COMPLETE on evidence join; DIV-03 and DIV-04 holds |
| CMD-05, EVT-07 | PROC-07 custody transfer, PROC-11 dispute freeze | Append-only custody records; EX-10 freeze |
| CMD-06, EVT-08 | PROC-09 credential lifecycle | Revocation instant online; offline lag Proposed |
| CMD-07, CMD-08, EVT-09, EVT-10 | PROC-10 maintenance | DIG-MAINTENANCE entry and verified exit |
| CMD-09, EVT-01 to EVT-04 emergency joins | PROC-11 emergency opening (EX-09) | DIG-EMERGENCY entry; custody-grade audit event |
| EVT-11, EVT-12, Section 5 practices | PROC-11 incident handling; EX-01, EX-05, EX-07 | DIG-BLOCKED, DIG-EXPIRED, PHY-UNKNOWN |

## 7. Open decisions carried by this document

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Command and allowance lifetimes, queued intent freshness window, dedup retention durations | A10 with A11, A12, and ACT-10 evidence | Sections 3 and 5 values Unknown |
| 2 | Offline credential presentation, offline deposit confirmation, and evidence offline exclusion | Security Engineer with System Architect | CMD-01, CMD-06, Section 5.3 |
| 3 | Each per-model payload support: command forms, ack forms, sequence numbers, key storage, secure clock | A10 with ACT-10 Hardware Integrator | Sections 2 to 4 per-model Unknown statements |
| 4 | Clock skew tolerance per device class and skew flag threshold | A10 with A11 and A12 | Sections 4 and 5.5 |
| 5 | Reconnect backoff values, per-compartment rate limits, and broker capacity practice | A11 with ACT-10 evidence | Section 5.4 Proposed practice with Unknown values |
| 6 | Dual-control policy and authorizer list for CMD-09 | Security Engineer with ACT-11 reviewer | CMD-09 Proposed dual control |
| 7 | Final aggregate boundaries and names for target aggregates | A6 domain consolidation in Phase 03 | Section 3 target column, Proposed names |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero rows.

## 8. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A10-iot-hardware-architect | Initial Phase 03 draft: CMD-01 to CMD-09, EVT-01 to EVT-12, temporal, dedup, replay, skew, and reconnect storm rules | |
