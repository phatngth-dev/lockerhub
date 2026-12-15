---
id: RB-06
title: LockSys Runbook RB-06 Door Jam Surge (RB-06)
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

# LockSys Runbook RB-06 Door Jam Surge (RB-06)

Owner: A16-cloud-devsecops-architect, with A10-iot-hardware-architect hardware input and A11-messaging-integration-architect input for door command holds. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero executed incidents and zero drill results from this runbook.

Checker note for parallel writers: Phase 13 writers produce sibling documents in `docs/15-platform-operations/` in the same run. Writers link siblings inside this folder from the [runbook index](index.md). Link checks on sibling Phase 13 files outside this folder stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this runbook.

## 1. Purpose and scope

A16 uses this runbook for a door jam surge: jam, ajar, or door-not-closed reports arrive as a batch across compartments at one site, one bank, or one controller group. The responder holds each affected step, blocks second commands to each affected door, opens PROC-10 maintenance work, dispatches ACT-08 technicians in batch order, and holds custody for affected compartments. Writers take EX-03 handling from the business process catalog substance restated in the [incident response and security operations document](../../12-security/incident-response-and-security-operations.md) (SEC-IR) Table 2, row Telemetry and device health, and Table 3, row Door operations. Writers take door fault storm handling from the [offline and reconnect behavior document](../../09-hardware/offline-and-reconnect-behavior.md) (HW-OFFLINE) Section 6. Writers take drill shape from RES-06 power loss mid-command in the [resilience and recovery test plan](../../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL) Section 4.

Writers hold the surge count threshold as Unknown. The responder books the batch from device fault records at incident time.

## 2. Trigger signals

Each signal states an alert in words. Writers hold each alert identifier and each count threshold as Unknown pending device profile records and operations rulings.

| Signal in words | Record the responder books | Value status |
|---|---|---|
| Door jam or ajar report surge across compartments in one site, bank, or controller group | Fault records per compartment with sensor values, report timestamps, and correlation identifiers where present | Identifier Unknown. Surge count threshold Unknown |
| Door not closed report after a deposit, pickup, or return step across a batch of steps | Step records per assignment with door state lines and step identifiers | Identifier Unknown |
| Occupancy mismatch reports joined to jam reports in the same batch | Divergence records per compartment with both compartment references where a wrong-compartment line appears | Identifier Unknown |
| PROC-10 work order backlog alert from ACT-03 Site Manager or ACT-08 maintenance role | Work order list with open lines, site identifiers, and first fault timestamps | Identifier Unknown |

## 3. Severity pointer

The Incident Commander assigns SEV-1 to SEV-4 per the [quality gates and release criteria document](../../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Section 5 on observed outcomes. Starting pointer: SEV-2 for a surge with steps held in a recorded door-fault state, zero second command per door, and zero custody completion on a jammed door in records. Raise to SEV-1 on a safety outcome, an actuation on a jammed door, a custody completion on a wrong-compartment report, or a second actuation for one identity in records, per QA-GATES QG-10 lines. Lower to SEV-3 where each affected compartment holds a recorded work order and records show alternate compartment capacity. Writers hold tier thresholds and response clocks as Unknown per QA-GATES UK-07.

## 4. Immediate containment

1. **Incident Commander with ACT-03 Site Manager.** Open an incident record with runbook RB-06. Book batch scope in compartment, bank, controller, and site identifiers, first fault timestamp per compartment, and tenant scopes.
2. **Platform door-control flow.** Hold each affected step in a door-fault state per EX-03 handling. Complete zero deposit, pickup, return, or checkout step on a jam or ajar report. Book hold lines per step with correlation identifiers.
3. **Platform door-control flow.** Block a second door command to each jammed door. Issue zero second command to a compartment with a non-terminal door command, with two recorded exceptions per the serialization rule in HW-CMDPROTO Section 7: a technician test command under maintenance handling, and CMD-09 emergency handling under dual control. Book each block with command identifiers.
4. **Platform assignment flow.** Hold each affected compartment out of new automatic assignment. Exclude each jammed compartment from assignment eligibility pending ACT-08 clearance and ACT-03 verification.
5. **Platform custody role.** Hold custody for each affected compartment: freeze transfers for items in a jammed evidence compartment per SEC-IR Section 4, row Evidence compartments, and hold parcel, key, and rental steps for other verticals in the pending state from step 2. Release zero recipient notice for a held step.
6. **ACT-03 Site Manager with A10-iot-hardware-architect.** Triage the batch from fault records: one line per compartment with jam state, ajar state, latch state where reported, occupancy value where reported, tamper value where reported, and open step references. Book the triage list as the EX-03 batch record.
7. **ACT-08 maintenance role.** Open or continue a PROC-10 work order per compartment in the batch, grouped per site visit where compartments share one site. Book work order references in the batch record.
8. **A12-security-architect.** Confirm fail-closed handling for the batch: zero custody advance on command issue or acknowledgement alone, zero completion on a partial evidence set, and expiry rejection for each expired command attempt in bulk per SEC-IR Tier 3 storm handling.

## 5. EX-03 batch and technician dispatch

| Batch element | Rule | Actor role |
|---|---|---|
| Batch record | One fault line per compartment with door, latch, occupancy, and tamper values or Unknown flags, step references, and hold lines from Section 4 | ACT-03 Site Manager with ACT-10 fault facts |
| Work orders | One PROC-10 work order per compartment or per site visit group, each line joined to the batch record | ACT-08 maintenance role |
| Dispatch order | A10-iot-hardware-architect with ACT-03 orders technician visits from the batch record: evidence compartments first where custody holds apply, then compartments with live holder steps, then empty compartments. Writers hold dispatch timing values as Unknown | A10-iot-hardware-architect with ACT-03 Site Manager |
| Site attendance | Each technician records observed door state, latch state, contents observed where a step stays open, repair facts, and clearance or blocked outcome per compartment | ACT-08 maintenance role |
| Escalation on persistent jam | A jam persisting after repair escalates from ACT-08 to ACT-10, keeps the compartment out of assignment, and records blocked state in the work order | ACT-08 maintenance role to ACT-10 Hardware Integrator |

## 6. Recovery steps

1. **ACT-08 maintenance role.** Clear each jammed door under the work order in scope. Record repair facts per compartment: fault cause lines where observed, parts or actions in words, door state after repair, and actor role with timestamp. Writers claim zero repair method per model in this runbook; per-model repair facts ride in the work order record.
2. **Platform door-control flow.** Collect fresh door, latch, and occupancy reports per cleared compartment. Book each fresh report with device time beside platform receipt time.
3. **ACT-03 Site Manager.** Verify each cleared compartment from fresh reports or an inspection record. Book verification per compartment with record references.
4. **Platform door-control flow.** Complete each held step on joined evidence per the evidence join rule, or reopen the step through a human authorizer fresh command with new identifiers where the step stays valid. Complete zero step on acknowledgement alone. Complete zero step with a replayed command.
5. **Platform custody role.** Lift each custody hold on a recorded custodian or ACT-03 disposition joined to clearance records. Book each lift with compartment identifier and disposition reference. Edit zero prior custody event.
6. **Platform assignment flow.** Return each verified compartment to assignment eligibility on fresh door and occupancy evidence. Book return lines per compartment.
7. **ACT-03 Site Manager.** Close each work order on clearance records, or keep the compartment blocked in the work order with an escalation line to ACT-10 per Section 5.

## 7. Verification and evidence record

| Field | Content |
|---|---|
| Incident and runbook identifiers | Incident record identifier; RB-06 |
| Batch scope | Compartment, bank, controller, and site identifiers; tenant scopes; fault lines per compartment |
| Hold lines | Per step: hold timestamp, second-command blocks with command identifiers, assignment exclusion lines, custody hold lines |
| Work order lines | PROC-10 references per compartment or visit group, dispatch order lines, technician attendance records |
| Clearance lines | Per compartment: repair facts reference, fresh report references or inspection reference, ACT-03 verification reference |
| Completion lines | Per step: completed on joined evidence, reopened through fresh human command, or blocked with reason; second actuation count per correlation identity |
| Actor roles | Role per containment, triage, dispatch, repair, verification, and release step |
| Unknown fields | Alert identifiers, surge count threshold, dispatch timing values, per-model repair values, jam-hold durations |
| Sign-off | Incident Commander sign-off with ACT-03 batch closure reference |

## 8. Escalation

Escalate to the Incident Commander at step 1 in Section 4. The Incident Commander holds severity decisions per the [incident response and security operations document](../../12-security/incident-response-and-security-operations.md) (SEC-IR) Section 8 and GOV-RACI DEC-RACI-11, with the Operations Lead role Accountable. ACT-03 Site Manager owns site outcomes for faults and compartment freezes. ACT-08 maintenance role owns repair facts. ACT-10 Hardware Integrator owns device fault facts and receives persistent-jam escalations. ACT-07 custodian role joins custody holds for evidence compartments. Route security facts to A12-security-architect and personal-data facts to A13-privacy-compliance-specialist per SEC-IR Section 5. Writers hold each notification timeline as Unknown until Legal Counsel records a determination.

## 9. Rollback and abort criteria

1. **Abort step completion** for a compartment with conflicting fresh reports, an occupancy mismatch, or a wrong-compartment line. Hold the step in a blocked state. Route the compartment to DoorFault handling with an inspection record per Section 6, step 3.
2. **Abort compartment release** where ACT-08 records a persistent jam after repair. Keep the compartment out of assignment. Escalate the work order line to ACT-10 per Section 5.
3. **Abort a fresh command** where revalidation shows an expired or revoked credential, a closed assignment, or a non-terminal door command in place. Book the abort per attempt with reason. Issue zero second command.
4. **Rollback a custody hold lift** where clearance evidence comes from a stale report. Writers re-hold the compartment and book the rollback with actor role and timestamps. Edit zero prior custody event.

## 10. Open values

| Value | Status | Owner role |
|---|---|---|
| Alert identifiers for door fault surge signals | Unknown | A16-cloud-devsecops-architect with A10 input |
| Surge count threshold defining the batch | Unknown | Incident Commander role with A10 and ACT-03 input |
| Jam-hold duration and door command expiry per model and firmware | Unknown per QA-GATES UK-06 | A10-iot-hardware-architect through the device profile record |
| Technician dispatch timing and visit capacity values | Unknown | ACT-03 Site Manager role with A10 input |
| Tier count thresholds and response clocks | Unknown per QA-GATES UK-07 | QA Lead with A14; Sponsor as approver |

## 11. Traceability and drill pointer

Writers trace EX-03 hold, second-command block, and PROC-10 handling to the business process substance in SEC-IR Table 2 and Table 3 and HW-OFFLINE Section 6. Writers trace custody freezes to SEC-IR Section 4, row Evidence compartments, and SAF-004. Writers trace persistent-jam escalation to ACT-10 through the PROC-10 handling cited in Section 5. Writers trace the drill duty to RES-06 power loss mid-command, door leg, in the [resilience and recovery test plan](../../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL) Section 4, custody reconciliation in QA-RESIL Section 5, and evidence duties in QA-RESIL Section 7. QA-RESIL holds zero dedicated door-jam surge row at issue. Writers trace severity assignment to QA-GATES Section 5 and QG-10. Writers claim zero drill result from this runbook.

Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 13 draft: RB-06 door jam surge runbook with EX-03 batch triage, second-command block, custody holds, PROC-10 technician dispatch, evidence record format, and Unknown-value register | Pending A10, A12, and A0 review |
