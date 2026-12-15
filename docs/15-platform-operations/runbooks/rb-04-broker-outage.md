---
id: RB-04
title: LockSys Runbook RB-04 Broker Outage (RB-04)
status: draft
owner: A16-cloud-devsecops-architect
reviewers:
  - A10-iot-hardware-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "d048e97d21b6993376faa212124a3eeaa33abc15"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 15289
  - ISO/IEC 27001:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Runbook RB-04 Broker Outage (RB-04)

Owner: A16-cloud-devsecops-architect, with A10-iot-hardware-architect hardware input and A11-messaging-integration-architect messaging ownership. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero executed incidents and zero drill results from this runbook.

Checker note for parallel writers: Phase 13 writers produce sibling documents in `docs/15-platform-operations/` in the same run. Writers link siblings inside this folder from the [runbook index](index.md). Link checks on sibling Phase 13 files outside this folder stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this runbook.

## 1. Purpose and scope

A16 uses this runbook for a message broker outage on the device leg, the internal leg, or each leg. The responder holds queue duties for operator surfaces and controllers, routes undeliverable messages to dead-letter handling, and recovers traffic with dedup on event, command, and idempotency keys. Writers take retry, dedup, ordering, and dead-letter duties from the [device command protocol document](../../09-hardware/device-command-protocol.md) (HW-CMDPROTO) Sections 5 to 9. Writers take queue duties and reconnect storm guards from the [offline and reconnect behavior document](../../09-hardware/offline-and-reconnect-behavior.md) (HW-OFFLINE) Sections 4 and 5. Writers take drill counting rules from the [resilience and recovery test plan](../../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL) RES-03 in Section 4 and the queue reconciliation duty in QA-RESIL Section 5.

Writers state the transport boundary from HW-CMDPROTO Section 1 in each recovery record: MQTT QoS gives per-hop delivery practice and gives zero end-to-end business guarantee across retries, queued intents, reconnect replay, and consumer restarts. Platform dedup carries the business duty.

## 2. Trigger signals

Each signal states an alert in words. Writers hold each alert identifier, retry ceiling, queue depth threshold, and retention duration as Unknown pending broker capacity evidence and operations records.

| Signal in words | Record the responder books | Value status |
|---|---|---|
| Broker outage alert on the device leg or the internal leg | Alert record with broker identity, leg scope, first failure timestamp, and tenant scopes in flight | Identifier Unknown |
| Gateway publish failure surge: publish attempts exhaust the retry ceiling | Publish outcome records per command with attempt counts and dead-letter references | Retry ceiling Unknown per HW-CMDPROTO Section 5 |
| Queue depth surge per queue or per tenant scope | Queue depth lines per bucket with queue identity and tenant scope | Depth threshold Unknown |
| Session churn alert on reconnect after broker restore | Session change records per device with platform receipt timestamps | Churn threshold Unknown per HW-OFFLINE Section 5 |
| Dead-letter surge for one endpoint or one message class | Dead-letter records per HW-CMDPROTO Section 8 with reason per record | Surge count Unknown |

## 3. Severity pointer

The Incident Commander assigns SEV-1 to SEV-4 per the [quality gates and release criteria document](../../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Section 5 on observed outcomes. Starting pointer: SEV-2 for a broker outage with door steps held in a recorded blocked state and zero second business effect in records. Raise to SEV-1 on a second actuation or a second custody record for one correlation identity, a tenant-escape outcome, or a secret disclosure in records. Lower to SEV-3 where each affected step holds a recorded alternate path with zero loss in counts. Writers hold tier thresholds and response clocks as Unknown per QA-GATES UK-07. SEC-IR Tier 3 covers a denial surge and a command storm with expired commands in bulk.

## 4. Immediate containment

1. **Incident Commander.** Open an incident record with runbook RB-04, broker identity, leg scope (device leg, internal leg, or each leg), first failure timestamp, and tenant scopes in flight. Book the severity pointer with observed outcomes.
2. **A11-messaging-integration-architect with the gateway operator role.** Preserve broker session records, gateway publish records, queue depth lines, and dead-letter records for the outage window before rotation of any record. Book record references with zero secret values.
3. **Gateway operator role.** Stop retries past command expiry per HW-CMDPROTO Section 5, guard 2. Route each command past expiry to DIG-EXPIRED handling with an EVT-11 record where a validator rejects the command.
4. **Platform door-control flow.** Hold door steps with zero broker path in a blocked state. Issue zero fresh door command on a path with zero broker acceptance. Alert ACT-03 where a live assignment step waits on a command per HW-CMDPROTO Section 8.
5. **Device gateway.** Route each undeliverable or poison message to the internal dead-letter store per HW-CMDPROTO Section 8. Book tenant identity, device identity, topic, command or event identifier where present, reason, receipt time, and attempt count per dead-letter record.
6. **A11-messaging-integration-architect.** Alert ACT-10 Hardware Integrator on the device-leg dead-letter surge, with ACT-03 copied where a live assignment step waits. Book alert references in the incident record.
7. **A12-security-architect.** Confirm denial and expiry handling at the gateway during the outage per SEC-IR Table 3, row Door operations: zero door command on a cached credential with zero platform validation, and zero automatic replay after restore.

## 5. Queue duties during the outage

| Queue | Holder | Duty during the outage | Record |
|---|---|---|---|
| Operator surface queue | Operator device (phone, kiosk surface, or office surface session) | Mark each queued action QUEUED at capture with action type, target compartment, business reference, command identifier where one exists, and queue time. State Not sent per action with zero server acknowledgement claim per HW-OFFLINE Section 4 | Queued-action record per action with queue time and device clock value beside receipt time on send |
| Controller queue | Controller per model where a device profile record states a queue | Mark each stored report with device time, original event identifier, and compartment identifier. Absent a profile record, assume zero controller queue per HW-OFFLINE Section 4 | Stored-report record per model claim with profile reference |
| Internal leg queues and dead-letter store | Platform consumers on the internal leg | Dead-letter each consumer processing failure per HW-CMDPROTO Section 8. Manual replay runs under the owning tenant scope with expiry revalidation at replay time | Dead-letter record per failure with reason and attempt count |

Writers state one queue rule: a queued action proves device-side capture at queue time. A queued action proves zero server receipt, zero controller acceptance, and zero physical outcome per HW-OFFLINE Section 4.

## 6. Recovery steps

1. **Gateway operator role.** Restore the broker path per leg in scope. Book broker identity, restore start timestamp, and first accepted publish timestamp per leg.
2. **A11-messaging-integration-architect.** Confirm effective QoS on door-moving command paths per HW-CMDPROTO Section 4, guard 1. Book effective QoS per subscription profile in scope. Reject issue where commissioning evidence grants a subscription QoS below the HW-CMDPROTO Section 4 table value for a door-moving command.
3. **Platform door-control flow.** Send each operator surface queue oldest first per HW-OFFLINE Section 4. Process each compartment queue in platform receipt order per HW-OFFLINE Section 4 and HW-CMDPROTO Section 7.
4. **Platform consumers.** Dedup each replayed message on event identifier, command identifier, and idempotency key before each side effect per HW-CMDPROTO Section 6. Return the recorded outcome to each duplicate sender. Append zero second business record per duplicate.
5. **Gateway operator role.** Reject each expired command on reconnect handling with an EVT-11 record, reason expired. Route each sender to reconciliation. Replay zero expired door command.
6. **Dead-letter operator role under the owning tenant scope.** Review each dead-letter record in scope. Revalidate expiry, tenant binding, and device binding at replay time per HW-CMDPROTO Sections 8 and 9. Publish zero expired door command. Route a valid held step to a human authorizer for a fresh command with new identifiers.
7. **A11-messaging-integration-architect with ACT-10.** Watch session churn and queue depth buckets during the reconnect window. Apply per-compartment rate limits per HW-OFFLINE Section 5. Book bucket lines per QA-RESIL RES-03 evidence duty: accepted count, dropped count, queue depth, reconnect count, and receipt to durable store latency lines where the run record states a latency measure.

## 7. Verification and evidence record

| Field | Content |
|---|---|
| Incident and runbook identifiers | Incident record identifier; RB-04 |
| Broker scope | Broker identity, leg scope, outage start and end timestamps, tenant scopes in flight |
| Queue counts | Accepted count during outage, recovered count after replay, lost count, duplicate count per queue per QA-RESIL Section 5 queue reconciliation duty |
| Dead-letter lines | Count per reason class; replay count per tenant scope; expired replay rejections with EVT-11 references |
| Dedup lines | Duplicate suppressions per key class (event, command, idempotency) with recorded outcome references; second business record count per correlation identity, target zero in records |
| Expiry lines | Expired rejection count with EVT-11 references; fresh reissues by human action with new identifiers |
| Actor roles | Role per containment, queue, dead-letter, and recovery step with step timestamps |
| Unknown fields | Alert identifiers, retry ceilings, backoff values, retention durations, depth thresholds, churn thresholds |
| Sign-off | Incident Commander sign-off with A11 recovery confirmation reference |

## 8. Escalation

Escalate to the Incident Commander at step 1 in Section 4. The Incident Commander holds severity decisions per the [incident response and security operations document](../../12-security/incident-response-and-security-operations.md) (SEC-IR) Section 8 and GOV-RACI DEC-RACI-11, with the Operations Lead role Accountable. A11-messaging-integration-architect holds broker values and recovery confirmation with ACT-10 evidence per HW-OFFLINE Section 5. A12-security-architect holds security disposition for binding mismatch dead-letters per HW-CMDPROTO Section 8. Route personal-data facts to A13-privacy-compliance-specialist per SEC-IR Section 5. Writers hold each notification timeline as Unknown until Legal Counsel records a determination.

## 9. Rollback and abort criteria

1. **Abort the replay run** where dedup counts show a second business record or a second actuation for one correlation identity. Stop the run. Preserve replay records. Raise the severity pointer per QA-GATES Section 5.
2. **Abort dead-letter replay** for a record class with a binding mismatch, an expired door command, or a tenant scope mismatch. Hold the records in the dead-letter store. Book the abort per record with reason.
3. **Abort reconnect promotion** where queue depth buckets keep rising past the run record scope with zero drain line. Writers set zero numeric drain bound in this runbook; the abort line records observed bucket counts with threshold Unknown.
4. **Rollback a resumed door step** to blocked handling where evidence contradicts the step. Route the step to ACT-03 disposition per HW-CMDPROTO Section 10.

## 10. Open values

| Value | Status | Owner role |
|---|---|---|
| Alert identifiers for broker outage, publish failure, and dead-letter surge signals | Unknown | A16-cloud-devsecops-architect with A11 input |
| Publish retry ceiling, backoff base, cap, and jitter range | Unknown per HW-CMDPROTO Section 5 | A11-messaging-integration-architect with ACT-10 and broker capacity evidence |
| Dedup retention durations and broker retention per topic and queue | Unknown per HW-OFFLINE Sections 5 and 6 | A11-messaging-integration-architect with A10 evidence |
| Dead-letter maximum attempts and retention | Unknown per HW-CMDPROTO Section 8 | A11-messaging-integration-architect with operations evidence |
| Queue loss bound and duplicate bound | Unknown per QA-RESIL REC-07 | A15-performance-sre-engineer with A9 and the hardware owner role |
| Tier count thresholds and response clocks | Unknown per QA-GATES UK-07 | QA Lead with A14; Sponsor as approver |

## 11. Traceability and drill pointer

Writers trace retry guards, dedup duties, ordering scope, and dead-letter handling to HW-CMDPROTO Sections 5 to 9. Writers trace queue marks, oldest-first send, and storm guards to HW-OFFLINE Sections 4 and 5. Writers trace counting rules to RES-03 broker outage in the [resilience and recovery test plan](../../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL) Section 4 and the queue reconciliation duty in QA-RESIL Section 5. Writers trace severity assignment to QA-GATES Section 5 and containment order to SEC-IR Sections 3 and 4. Writers claim zero drill result and zero broker capacity evidence from this runbook.

Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 13 draft: RB-04 broker outage runbook with queue duties per holder, dead-letter handling, dedup and expiry recovery steps, evidence counts per QA-RESIL RES-03, and Unknown-value register | Pending A10, A12, and A0 review |
