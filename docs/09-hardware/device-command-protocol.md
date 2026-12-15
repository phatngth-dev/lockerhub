---
id: HW-CMDPROTO
title: LockSys Device Command Protocol (HW-CMDPROTO)
status: draft
owner: A11-messaging-integration-architect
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
  - ISO/IEC/IEEE 42010:2022
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Device Command Protocol (HW-CMDPROTO)

Owner: A11-messaging-integration-architect, with IoT hardware input from A10-iot-hardware-architect. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim approval for zero protocol rows in this document. Person names stay Unknown.

Checker note for parallel writers: Phase 10 writers produce sibling documents in `docs/09-hardware/` in the same run. Writers link the companion document [MQTT topic and payload contracts](mqtt-topic-and-payload-contracts.md) from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim. The gate checker scans Markdown files only.

## 1. Purpose and scope

A11 defines the device command protocol for the MQTT device leg in this document. A10 supplies device facts and per-model limits. A12 reviews expiry, replay resistance, and device identity binding. Readers use this document to trace one command from issue to completion or expiry, to map each command field onto MQTT 5 properties, and to apply the retry, dedup, ordering, dead-letter, and replay rules at the gateway and the controller.

Writers take command substance from [domain events and commands](../03-domain/domain-events-and-commands.md) (DOM-EVENTS) CMD-01 to CMD-15 and EVT-01 to EVT-12, the envelope and evolution rules from [event catalog](../08-interfaces/event-contracts/event-catalog.md) (EVT-CAT) and the [event envelope schema](../08-interfaces/event-contracts/event-envelope.schema.json), correlation and idempotency duties from [authentication, tenant propagation, and idempotency](../08-interfaces/authentication-and-idempotency.md) (API-AUTHIDEM), the split-topology decision from [ADR-020 messaging topology](../05-architecture/architecture-decisions/ADR-020-messaging-topology.md), storage duties from [telemetry and event storage](../07-data/telemetry-and-event-storage.md) (DATA-TELEMETRY), and physical completion rules from [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) (DOM-PHYSTATE). Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite CMD, EVT, DIG, PHY, and DIV labels as trace anchors and claim zero implementation from a citation.

Writers hold hardware capability as Unknown per manufacturer, model, controller revision, and firmware version. Writers claim zero command payload support, zero secure clock, zero sequence number support, and zero dedup storage for a named model. Per-model payload support sits in the hardware catalog work under A10. Readers treat each per-model support statement in a device profile record as the governing evidence for a deployment.

**Transport boundary (A11, Proposed).** The Phase 00 audit confirms MQTT Version 5.0 as an OASIS Standard. MQTT QoS 2 gives exactly-once delivery per transport hop between broker parties. QoS never equals exactly-once business effect. QoS 2 gives zero end-to-end business guarantee across issuer retries, queued intents, reconnect replay, and consumer restarts. The gateway, the controller, and each platform consumer carry the dedup and expiry duties in Sections 6 and 9. Readers hold this boundary in force for each table in this document.

Writers split the command catalog by device-leg duty:

| Command class | Device-leg publish | Rule |
|---|---|---|
| CMD-01 UnlockDoor, CMD-02 LockDoor (platform form), CMD-09 EmergencyOpen | Gateway publishes one command to one controller | Sections 2 to 10 govern the full lifecycle |
| CMD-07 EnterMaintenanceMode, CMD-08 ExitMaintenanceMode | Gateway may publish a maintenance notice where the device profile supports the notice (Unknown per model) | The platform record governs entry and exit. A notice publish gives zero maintenance evidence |
| CMD-06 RevokeCredential | Gateway may publish a revocation cache notice where the profile supports the notice (Unknown per model) | The platform revocation record governs. Offline lag rules sit in DOM-EVENTS Section 5.3 |
| CMD-03 ConfirmDeposit, CMD-04 ConfirmPickup, CMD-05 TransferCustody, CMD-10 to CMD-15 | Zero device publish | The platform records each outcome on the internal leg under ADR-020. Writers add zero device topic for a platform-only command |

## 2. Command lifecycle

The platform door-control flow issues each door-moving command. The device gateway validates tenant scope, correlation identity, and expiry at the TZ-05 boundary per ADR-020. The gateway records each rejected command under EVT-11 in DOM-EVENTS. The controller returns one ack per command ID and separate sensor evidence. The platform completes a business step on the evidence join under Rule PHY-RULE-1 in DOM-PHYSTATE. Writers state each stage rule as Proposed.

| Stage | Actor | Record | Exit condition |
|---|---|---|---|
| 1. Issue | Platform door-control flow; named authorizer for CMD-09 | Authorization record plus command record with `commandId`, `idempotencyKey`, `correlationId`, `issuedAt`, `expiresAt`, `schemaVersion` | Pre-issue validation fails: writers record EVT-11 and publish zero command. Validation passes: gateway publishes the command |
| 2. Publish | Device gateway | Command record moves to the DIG-COMMAND-SENT state in DOM-PHYSTATE | Broker accepts the publish at the class QoS in Section 4, or the publish attempt exhausts the retry ceiling in Section 5 and routes to dead-letter handling in Section 8 |
| 3. Ack | Controller | EVT-01 ack record carrying the command ID; writers dedup on `commandId` | Ack outcome accepted moves the step to DIG-ACKNOWLEDGED. Ack outcome rejected records EVT-11 with the stated reason |
| 4. Evidence | Controller sensors and actuator reports | EVT-02 door and latch reports, EVT-03 occupancy reports, EVT-04 tamper alerts, joined through `correlationId` and compartment identity | The evidence set matches the step: the platform completes the step at Stage 5. Evidence contradicts the step or stays partial: Section 10 governs |
| 5. Complete | Platform assignment join on CMD-03 or CMD-04 | EVT-05 DepositConfirmed or EVT-06 PickupConfirmed, append-only custody record under EVT-07 where the item class requires custody records | Full evidence match under PHY-RULE-1. Writers complete zero step on ack alone and zero step on holder confirmation alone |
| 5b. Expire | Gateway, controller, broker session handling per Section 3 | DIG-EXPIRED record in DOM-PHYSTATE; EVT-11 with reason expired where a validator rejects the command | The platform clock passes `expiresAt` with no completion, or the controller or broker drops the command past expiry. Writers replay zero expired command |

Writers state three lifecycle invariants:

1. The gateway records intent at issue time and completion on evidence. Writers treat publish, ack, and evidence as three distinct records with three distinct writers.
2. The platform holds each step in DIG-EXCHANGE-PENDING in DOM-PHYSTATE between the first door-movement evidence and the full evidence match. Writers complete zero step on a partial evidence set.
3. Timeout handling holds the step in DIG-BLOCKED in DOM-PHYSTATE and alerts ACT-03. A human authorizer reissues a fresh command with new IDs where the step stays valid (Section 5).

Ack timeout and evidence timeout values stay Unknown per command class, tenant policy, and device profile. Writers fix zero timeout value in this document.

```text
issue (validate) -> publish (QoS per Section 4) -> ack (EVT-01)
  -> evidence (EVT-02, EVT-03, EVT-04) -> complete (EVT-05 / EVT-06 on join)
  -> expire (DIG-EXPIRED, EVT-11 expired) at any stage past expiresAt
```

## 3. Envelope mapping: CMD fields to MQTT 5 properties

Writers carry each command in one JSON payload and carry routing facts in MQTT 5 properties. The gateway sets each property at publish time. The controller reads the payload as the governing record and reads properties as transport facts. Writers mark each mapping Proposed.

| CMD field (DOM-EVENTS Section 2.1) | MQTT 5 carrier | Rule |
|---|---|---|
| `commandId` | Payload field, plus User Property `commandId` | The issuer generates the ID once per issuance and reuses the ID across retries of one intent. The controller dedups on `commandId` (Section 6). A mismatch between payload and User Property rejects at the gateway or records EVT-11 duplicate at the controller |
| `idempotencyKey` | Payload field, plus User Property `idempotencyKey` | One key per business intent. Retries of one intent reuse one key. The platform dedups on the key and returns the recorded outcome (Section 6) |
| `correlationId` | Correlation Data property (UTF-8 bytes, Proposed), plus payload field copy | One ID joins the authorization record, the command, the ack, the sensor evidence set, and the completion or divergence record. The ack echoes the Correlation Data value in the response publish (Section 4 ack row in HW-MQTT) |
| `tenantId` | Topic segment (HW-MQTT Section 2), plus payload field | The gateway compares the topic segment, the payload value, and the certificate binding tenant. The gateway rejects each mismatch and writes a security audit event |
| `deviceId`, `compartmentId` | Topic segment for `deviceId`; payload field for `compartmentId` | The topic names one enrolled controller. The payload names the compartment inside the device enrolment record. The gateway rejects a compartment outside the enrolment record with EVT-11 reason wrong compartment |
| `commandType` (CMD-01, CMD-02, CMD-09, device forms of CMD-06, CMD-07, CMD-08) | Payload field, plus User Property `commandType` | The topic leaf carries the same CMD identifier per HW-MQTT Section 2. The controller rejects a payload and topic mismatch |
| Actor and issuer role (`actorId`) | Payload fields | Door commands name the validating platform flow and the presenter role. CMD-09 names the authorizer in the payload. The controller treats the gateway broker identity as the publisher authority. Zero payload actor value grants the controller an issuer check duty (Unknown per model where a profile states a check) |
| `aggregateId`, `aggregateVersion` | Payload fields inside the `aggregate` object per the event envelope schema | Target aggregate identity and version at issue. Final aggregate boundaries stay Proposed in DOM-EVENTS pending Phase 03 consolidation |
| `issuedAt` | Payload field (platform clock, UTC ISO 8601 with `Z` suffix) | The platform clock governs expiry and freshness decisions (Proposed). The controller records its device time beside `issuedAt` where the model reports time |
| `expiresAt` | Payload field, plus Message Expiry Interval property | See the expiry mapping paragraph after this table |
| `schemaVersion` | Payload field, plus Content Type property `application/json` (Proposed) and Payload Format Indicator 1 | Writers restate the DOM-EVENTS rule in words: payload version per message class. Consumers ignore unknown payload fields inside one `schemaVersion` per HW-MQTT Section 8 |
| Response destination | Response Topic property | The gateway sets Response Topic to the ack topic for the target device (`locksys/v1/{tenantId}/{deviceId}/evt/ack` per HW-MQTT). The controller publishes the ack to the Response Topic value. The controller rejects a Response Topic value outside the ack pattern for the enrolled tenant and device and records EVT-11. Absent Response Topic, the controller falls back to the default ack topic pattern where the profile supports the fallback (Unknown per model) |

**Expiry mapping (Proposed).** The gateway derives the Message Expiry Interval at publish time as `expiresAt` minus the publish time in whole seconds, rounded up. The payload `expiresAt` governs the business decision. The interval governs broker queue retention for a disconnected session. Writers state four guards:

1. The gateway sets a positive interval on each door-moving command. Writers forbid interval value 0 (no expiry in MQTT 5) on CMD-01, CMD-02, and CMD-09.
2. The controller validates the payload `expiresAt` at receipt where the device profile supports the check (Unknown per model) and rejects an expired command with EVT-11 reason expired. The broker drop of an interval-expired queued message creates zero EVT-11 record alone. The gateway records expiry on publish timeout or ack timeout under DIG-EXPIRED handling.
3. Interval rounding grants the controller less than one second past `expiresAt` at the transport layer. The payload check dominates. A skew flag extends zero command lifetime (DOM-EVENTS Section 5.5).
4. Queued intents past the interval receive zero execution on reconnect. The platform revalidates assignment and credential status and issues a fresh command for each intent that stays valid, with a new `correlationId` where a human reissue follows (DOM-EVENTS Section 5.1).

Clock skew tolerance stays Unknown per device class. Each consumer records platform receipt time beside device time. Custody and audit order follow platform commit order.

## 4. QoS choice per command class

Writers propose the class QoS values in this table. Writers mark each value Proposed pending device profile evidence under A10 and broker capacity evidence under A11. QoS never equals exactly-once business effect. QoS 2 gives exactly-once delivery per transport hop between broker parties and gives zero guarantee across issuer retries, session queues, and consumer restarts. Dedup in Section 6 carries the business duty at each hop.

| Message class | QoS (Proposed) | Retain | Rationale |
|---|---|---|---|
| CMD-01 UnlockDoor command | 2 | False | Short-lived and door-moving. Loss surfaces as ack timeout and a controlled reissue, and duplicate delivery dedups on `commandId` at the controller. QoS 2 removes redelivery volume on the gateway to controller hop |
| CMD-09 EmergencyOpen command | 2 | False | Same transport rationale as CMD-01. Writers grant zero QoS upgrade as evidence. Expiry, dedup, dual evidence, and inspection duties apply in full (DOM-EVENTS CMD-09) |
| CMD-02 LockDoor command (platform form) | 2 | False | A platform lock instruction moves a latch. Duplicate delivery dedups on `commandId`. Timer relock runs inside the controller and carries zero publish |
| CMD-07 and CMD-08 device notices, CMD-06 revocation cache notice | 1 | False | The platform record governs each outcome. A lost notice resends on reconnect or on the next cache refresh. At-least-once delivery plus event dedup covers the repeat cases |
| EVT-01 ack (controller to gateway) | 2 | False | The ack joins a door-moving command. Duplicate acks dedup on `commandId` at the platform and return the recorded outcome |
| EVT-02, EVT-03 reports | 1 | False | Reports repeat on state change and on reconnect. Platform receipt order governs display. History persists in the telemetry store per DATA-TELEMETRY |
| EVT-04 tamper alert | 2 | False | The platform freezes custody state on the alert. Loss of an alert defeats the freeze duty, and repeat episodes carry new event IDs |
| Heartbeat | 0 | False | The next heartbeat replaces a lost value. Connectivity state derives from the broker session and Last Will handling in HW-MQTT, and derives zero business fact from a heartbeat alone |
| Firmware report | 1 | False | The current version value repeats on reconnect and in the retained status value per HW-MQTT Section 4 |

Writers state two QoS guards:

1. **Effective QoS check (Proposed).** MQTT 5 permits a subscription maximum QoS below the publish QoS, and the broker grants the lower value. The gateway records the effective QoS on the command record. The gateway rejects issue where commissioning evidence grants a subscription QoS below the table value for a door-moving command, and alerts ACT-10. Writers hold broker configuration evidence as Unknown at this issue date.
2. **Retain guard.** Writers set Retain False on each command publish. The broker and the gateway reject a retained command publish (HW-MQTT Section 4). A retained command delivered after reconnect would execute stale intent, and writers treat the retained flag as a defect at the publisher.

## 5. Acknowledgement semantics and retry guards

### 5.1 Ack meaning

The ack (EVT-01 in DOM-EVENTS) proves controller receipt of one `commandId` and the controller acceptance or rejection outcome for the command. The ack proves zero latch state, zero door position, zero occupancy fact, and zero business completion. Writers restate Rule PHY-RULE-1 from DOM-PHYSTATE: platform completion requires sensor or actuator evidence joined through `correlationId`.

| Ack outcome | Platform record | Platform next action |
|---|---|---|
| Accepted | DIG-ACKNOWLEDGED with the ack record | Await EVT-02 and EVT-03 evidence. Evidence timeout moves the step to DIG-BLOCKED and alerts ACT-03 |
| Rejected, reason expired | EVT-11 with reason expired; DIG-EXPIRED | Writers reissue zero expired command. A human authorizer issues a fresh command where the step stays valid |
| Rejected, reason duplicate | Recorded outcome returned under `commandId` | Writers append zero second authorization or actuation record. The step continues on the original evidence set |
| Rejected, reason wrong compartment or stale credential | EVT-11 with the stated reason | The issuing flow stops the attempt. ACT-03 dispositions the holder interaction |
| Rejected, reason offline | EVT-11 with reason offline | The platform holds or cancels the step per tenant policy (value Unknown). Writers execute zero queued intent on reconnect (Section 3 expiry guards) |

Zero ack elements substitute for each other: ack, door evidence, latch evidence, occupancy evidence, and the inspection record (CMD-09) each carry a distinct record.

### 5.2 Retries and backoff

Writers propose retry practice with zero values fixed. Each value in the table stays Unknown pending device profiles, broker capacity evidence, and A11 review.

| Value | Status |
|---|---|
| Publish retry ceiling per command | Unknown |
| Backoff base delay, cap, and jitter range (gateway publish retries; controller reconnect and queued upload retries) | Unknown |
| Ack timeout per command class | Unknown |
| Evidence timeout per command class | Unknown |
| Per-compartment and per-device command rate limits | Unknown |

Writers state seven guard rules for each retry:

1. A retry of one intent reuses one `commandId`, one `idempotencyKey`, and one `correlationId`. Writers mint zero new ID for a transport retry.
2. The gateway retries zero publish past `expiresAt`. Expiry routes the command to DIG-EXPIRED handling and EVT-11 where a validator rejects the command.
3. Increasing delay with jitter (Proposed) governs reconnect attempts and queued upload retries at the controller and kiosk. Writers fix zero base, cap, or jitter value.
4. After the retry ceiling, the gateway routes the publish outcome to dead-letter handling in Section 8 and records the command as unacknowledged. Writers mark zero command complete on ceiling exhaustion.
5. A human reissue after timeout or reconciliation carries a new `correlationId` and a new `commandId` under the same or a new `idempotencyKey` per the intent rule in Section 6. Writers treat the reissue as a fresh business attempt.
6. The platform rate-limits commands per compartment and rejects expired commands in bulk under storm handling, with alerts to ACT-10. Bulk reconnect uploads carry original event IDs and command IDs. Consumers dedup in bulk (Section 6).
7. The controller actuates at most once per `commandId` across retries, reconnects, and session restores, subject to dedup storage in Section 6.

## 6. Deduplication

Writers state dedup duties at two layers. The controller dedups door commands on `commandId`. The platform dedups on `commandId`, `idempotencyKey`, and `eventId`. Platform dedup carries the full business duty after controller dedup retention expiry. Writers mark each rule Proposed.

| Duplicate case | Controller practice | Platform practice |
|---|---|---|
| Same `commandId` delivered twice | Actuates at most once per `commandId`. Returns the original ack per repeat delivery | Records one outcome. Returns the recorded ack or rejection to each sender. Appends zero second business record |
| Same `idempotencyKey` with a new `commandId` for one intent | Records the key with the outcome where the profile supports key storage (Unknown per model). Zero key storage places the full duty on the platform | Returns the recorded outcome under the key. Appends zero second authorization, deposit, pickup, custody, entry, exit, or emergency record |
| Same `commandId` with a different payload hash (Proposed) | Rejects the repeat and returns EVT-11 reason duplicate where the profile supports the check | Records an `idempotency_conflict` style rejection with zero state change (API-AUTHIDEM Section 6) and alerts ACT-10 |
| Same `eventId` delivered twice (EVT-01 to EVT-04 device reports) | Each repeat publish carries the original `eventId`. The controller stores zero event outcome | Dedups before each side effect: notice send, credential discharge, exclusion lift, or export entry. Appends zero second business record |

Dedup retention duration stays Unknown per command class and device profile. Retention expiry weakens controller dedup practice. Writers record each controller dedup store value in the device profile record before a deployment relies on controller dedup.

## 7. Ordering scope

Writers guarantee ordering inside one device scope, per compartment within the device enrolment record:

- The platform orders EVT-01 to EVT-04 and EVT-12 device reports through platform receipt sequence per device, joined through `correlationId` and compartment identity for each step.
- Device sequence numbers assist ordering where a model provides sequence values (Unknown per model). Writers order zero custody record through device time or device sequence alone.
- MQTT orders publishes from one publisher on one topic within one session. Writers claim zero ordering across devices, across tenants, and across the gateway to internal leg boundary. Platform commit order governs custody and audit records (EVT-05 to EVT-11, EVT-013 to EVT-018 in EVT-CAT).
- Delayed evidence joins the `correlationId` on arrival. Out-of-order evidence (a closed report arriving before an open report for one `correlationId`) holds the step in DIG-EXCHANGE-PENDING in DOM-PHYSTATE until the evidence set resolves or a timeout routes the step to DIG-BLOCKED. Writers complete zero step on a partial set.
- The gateway issues zero second door-moving command to a compartment with a non-terminal door command, except a technician test command under maintenance handling and CMD-09 under DOM-PHYSTATE divergence rules. Writers state the serialization rule as Proposed pending device profile evidence.

## 8. Dead-letter handling

MQTT 5 provides zero broker dead-letter queue for application publishes. Writers route undeliverable and poison device-leg messages to an internal dead-letter store on the RabbitMQ leg per ADR-020 (Proposed). The device gateway writes each dead-letter record and raises an operator alert to ACT-10, with ACT-03 copied where a live assignment step waits on the command.

| Dead-letter case | Gateway action |
|---|---|
| Malformed payload, schema validation failure (critical field absent or type wrong) | Dead-letters the message with the validation reason. Zero translation to the envelope. Zero side effect |
| Publish retries exhaust the ceiling in Section 5.2 | Dead-letters the command outcome as unacknowledged. The command record stays open to DIG-EXPIRED or DIG-BLOCKED handling |
| Ack arrives with an unknown `commandId` | Dead-letters the ack for controller defect investigation. Writers link zero ack to a business step |
| Response Topic mismatch, tenant or device binding mismatch | Dead-letters the message, writes a security audit event, and alerts ACT-11 through the platform audit path |
| Consumer processing failure after envelope translation (internal leg) | The internal leg dead-letters under EVT-CAT Section 6.4. Manual replay dedups on `eventId` before each side effect |

Each dead-letter record carries tenant identity, device identity, topic, `commandId` or `eventId` where present, payload copy or payload hash, reason, receipt time, and attempt count. Manual replay runs under the owning tenant scope. The replaying operator revalidates `expiresAt` at replay time, and replay of an expired door command routes to EVT-11 handling with zero publish. Maximum attempts, backoff schedule, and dead-letter retention stay Unknown pending operations evidence.

## 9. Replay rejection

Writers state replay controls as Proposed pending security design (A12). Each control rejects a replayed door command past lifetime or past the first actuation outcome:

1. **Expiry.** Payload `expiresAt` plus Message Expiry Interval (Section 3). Each validator rejects an expired command with EVT-11 reason expired and actuates zero door.
2. **Command dedup.** `commandId` dedup at the controller and `idempotencyKey` dedup at the platform (Section 6). A repeat delivery returns the recorded outcome and actuates zero second time.
3. **Correlation scope.** One `correlationId` per business attempt. A replayed command joins a closed or expired correlation ID and receives rejection where the platform holds the terminal outcome.
4. **Device identity binding.** Topic segment, payload tenant and device values, and the mutually authenticated controller identity must agree (HW-MQTT Section 7). The broker rejects each mismatched publish and subscribe.
5. **Transport contribution.** QoS 2 contributes per-hop delivery practice. QoS 2 contributes zero replay resistance across restarts, session queues, and reconnects. Writers state the boundary from Section 1 in each replay review.

Reconnect replay carries original event IDs and command IDs. Consumers dedup in bulk and process each device queue in platform receipt order. Retained status values deliver with stale flags until a fresh publish arrives (HW-MQTT Section 4).

## 10. Partial completion

Writers define zero partial completion state in this document. DOM-PHYSTATE owns the digital track states DIG-*, the physical track states PHY-*, divergence cases DIV-01 to DIV-08, and reconciliation. Readers apply the mapping in this table at the protocol boundary:

| Protocol outcome | DOM-PHYSTATE outcome |
|---|---|
| Publish accepted, zero ack | DIG-COMMAND-SENT. Evidence timeout routes the step to DIG-BLOCKED (DIV-01) |
| Ack accepted, zero sensor evidence | DIG-ACKNOWLEDGED. Entry proves controller acceptance and proves zero door facts |
| Ack plus door-movement evidence, evidence set partial | DIG-EXCHANGE-PENDING. Writers complete zero step |
| Full evidence match through `correlationId` | DIG-STEP-COMPLETE on the CMD-03 or CMD-04 join (EVT-05, EVT-06) |
| Evidence contradicts the step, or occupancy contradicts the step direction | DIG-BLOCKED under DIV-03 or DIV-04. ACT-03 dispositions the step and records an inspection outcome |
| Expiry at any stage | DIG-EXPIRED. Writers actuate zero door and replay zero expired command |
| Ack or evidence timeout with zero terminal record | DIG-BLOCKED with alert to ACT-03 and a maintenance task where ACT-08 inspection applies |

## 11. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Command lifetimes, ack timeouts, evidence timeouts, and queued intent freshness window | A11 with A10 and A12 | Sections 2, 3, and 5 values Unknown |
| 2 | Publish retry ceiling, backoff base, cap, jitter range, and per-compartment rate limits | A11 with ACT-10 and broker capacity evidence | Section 5 values Unknown |
| 3 | Dedup retention durations and controller key storage per model | A11 with A10 evidence | Section 6 controller duty after retention expiry |
| 4 | Clock skew tolerance per device class and skew flag threshold | A10 with A11 and A12 | Section 3 expiry validation |
| 5 | Effective QoS evidence per broker subscription profile | A11 with A10 | Section 4 guard 1 |
| 6 | Dead-letter maximum attempts and retention | A11 with operations evidence | Section 8 values Unknown |
| 7 | Per-model command payload support, secure clock, sequence numbers, and Response Topic fallback support | A10 with ACT-10 Hardware Integrator | Sections 2 to 4 per-model Unknown statements |
| 8 | Device forms of CMD-06, CMD-07, and CMD-08 notices per model | A10 with A11 and A12 | Section 1 device-form rows |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero rows.

## 12. Traceability

Writers trace CMD-01 to CMD-15 and EVT-01 to EVT-12 substance to [domain events and commands](../03-domain/domain-events-and-commands.md). Writers trace envelope fields, dedup keys, ordering, replay, and dead-letter duties to [event catalog](../08-interfaces/event-contracts/event-catalog.md) and the [event envelope schema](../08-interfaces/event-contracts/event-envelope.schema.json). Writers trace correlation and idempotency duties to [authentication, tenant propagation, and idempotency](../08-interfaces/authentication-and-idempotency.md). Writers trace the split topology and gateway duties to [ADR-020 messaging topology](../05-architecture/architecture-decisions/ADR-020-messaging-topology.md). Writers trace persistence and retention duties to [telemetry and event storage](../07-data/telemetry-and-event-storage.md). Writers trace completion, divergence, and partial completion states to Rule PHY-RULE-1 and Sections 3 to 5 of [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md). Writers trace topic names, retained rules, Last Will duties, session expiry, and ACL duties to the companion [MQTT topic and payload contracts](mqtt-topic-and-payload-contracts.md). Writers claim zero implementation, zero broker configuration, and zero load record from a citation.

## 13. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A11-messaging-integration-architect with A10-iot-hardware-architect input | Initial Phase 10 draft: command lifecycle, CMD to MQTT 5 property mapping with Proposed expiry and Response Topic rules, QoS table per command class, ack semantics, retry guards with Unknown values, dedup, ordering scope per device, dead-letter handling, replay rejection, and partial completion pointer to DOM-PHYSTATE | |
