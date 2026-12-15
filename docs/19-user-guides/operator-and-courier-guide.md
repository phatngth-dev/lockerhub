---
id: UG-OPERATOR
title: LockSys Operator and Courier Guide (UG-OPERATOR)
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A10-iot-hardware-architect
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

# LockSys Operator and Courier Guide (UG-OPERATOR)

Status: Proposed. No live LockSys system backs the steps in this guide. Writers claim zero implementation evidence, zero test results, and zero approvals from this guide. The A18 Technical Documentation Engineer owns this guide with A10 hardware input. The A10 IoT and Hardware Architect, the A8 Frontend and Accessibility Architect, and the A0 Documentation Architect review this guide.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial and support documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this guide.

## 1. Who this guide serves and screens in use

The Courier (ACT-05) uses this guide for deposit, pickup assistance at the bank, return-to-sender collection, offline queue handling, and end-of-shift sync checks. The Maintenance Technician (ACT-08) shares the field surface for work orders and the offline queue. The Maintenance Technician Guide (UG-TECHNICIAN), a sibling Phase 14 guide named in words, owns work-order execution and repair duties. This guide hands each repair task to ACT-08 under a work order.

Writers take process duties from PROC-04 (deposit), PROC-05 (pickup), PROC-08 (return), PROC-10 (maintenance), and PROC-11 (incident handling) in the [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-CAT). Writers take field screen duties from SCR-OPS-001 to SCR-OPS-011 in the [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS) and from the [operator application specification](../11-application-engineering/operator-application-specification.md) (APP-OPERATOR). Writers take jam, offline, and power-loss duties from the [physical safety and emergency access document](../09-hardware/physical-safety-and-emergency-access.md) (HW-SAFETY) and the [offline and reconnect behavior document](../09-hardware/offline-and-reconnect-behavior.md) (HW-OFFLINE). Writers take runbook pointers from the [operations runbook index](../15-platform-operations/runbooks/index.md) (OPS-RB-INDEX).

Frame values in this guide carry sample labels. Frame 04 (SCR-OPS-004) shows Locker L-08, Zone C, Parcel P-221, recipient C-118, and command CMD-8841. Frame 05 (SCR-OPS-006) shows three queued actions against L-08. Frame 20 (SCR-OPS-011) shows work order WO-104. Treat each frame value as a sample value from the mockup pack. Record the live value from the screen in your task record.

**Evidence rule.** Rule PHY-RULE-1 governs each door step: software authorization records an attempt. Sensor reports and inspection records record an outcome. Use the screen wording in Section 3 for each step. Write zero completion claim from command issue, from an acknowledgement, or from your own placement confirmation.

## 2. Start the shift

1. Sign in under your personal credential. Confirm tenant, assigned site, and zone in the task list header (SCR-OPS-001).
2. Refresh the task list. Read pending deposits, collections, pickup assists, and work orders. Read each entry in text: task type, parcel or work-order reference, compartment identity where assigned, and priority.
3. Open the offline queue (SCR-OPS-006). Count queued entries. Read each entry: correlation identity, queue time, send state, and reconciliation result. Record the count and each correlation identity for Section 9.
4. Read the sync state. Confirm online state from the connectivity banner. Record a stale banner with the disconnect time in text. Route an offline banner to Section 5 before you open a door task.
5. Open the notifications inbox (SCR-OPS-010). Read action notices for door faults, collections due, and work-order assignments. Open each door-fault notice for the named compartment and command reference.
6. Report a queue count from a prior shift, a stale task list, or a door-fault notice to the Site Manager role (ACT-03). Keep each queued entry in storage. Discard zero entry at shift start.

Stop condition: a task list with zero entries shows an empty message. Refresh the list. Invent zero task from a prior shift record.

## 3. Deposit a parcel (SCR-OPS-002 to SCR-OPS-004)

Entry: a deposit task from SCR-OPS-001.

1. Scan the assignment code or type the code (SCR-OPS-002). Confirm parcel reference and recipient reference in code form on the result screen.
2. Read the assigned compartment in text (SCR-OPS-003). Confirm compartment identity and size class. Confirm the instruction to place the parcel after a door-observed-open report.
3. Reject a no-match result to the exception path. Route the task to ACT-03. Enter zero manual compartment override. ACT-03 owns any manual override pair (release plus replacement with recorded reason per INV-09); the courier enters zero override.
4. Confirm the assignment. Wait for credential acceptance.
5. Place zero parcel in a compartment before the door-observed-open step.
6. Place the parcel after the door-observed-open report for the assigned compartment. Close the door. Confirm placement on the screen.
7. Wait for occupancy confirmation and the deposit-recorded step. Tell the recipient nothing about success before the deposit-recorded step.

Table 1 states the evidence ladder in frame 04 wording. Record each step in these words.

**Table 1: Deposit evidence ladder (SCR-OPS-004)**

| Step | Screen wording | Evidence shown | Your action |
|---|---|---|---|
| 1. Credential accepted | Credential accepted | Assignment reference, compartment identity, presenter role | Confirm the assigned compartment |
| 2. Command submitted | Command submitted | Command reference CMD-8841 (sample), issue time | Record the command reference |
| 3. Device acknowledged | Acknowledged | Controller acceptance time beside the command reference | Record the acknowledgement time. Claim zero door fact from the acknowledgement |
| 4. Door observed open | Door observed open. Waiting for a door sensor report | Door report for the assigned compartment, device time beside platform receipt time | Place the parcel. Close the door |
| 5. Parcel placed | Parcel placed and door closed by operator | Your placement confirmation | Confirm placement and closure |
| 6. Occupancy confirmed | Occupancy confirmed | Occupancy report with the value in text. Occupancy proves an item-presence signal. Occupancy proves zero item identity | Wait for the deposit-recorded step |
| 7. Deposit recorded | Deposit recorded | Completion record joining compartment identity and correlation identity | Report completion. The platform sends the recipient notice after this step |

Cancel the task before command issue. Replace cancel with report fault and contact support after command issue. Issue zero second command for the same correlation identity. A duplicate acknowledgement reconciles to the single recorded effect (EX-05).

## 4. Assist a recipient pickup

The recipient owns the pickup at the recipient surface and kiosk (SCR-REC-007). ACT-12 owns credential recovery cases. ACT-03 owns site exceptions. Complete zero recipient step from the operator surface.

1. Confirm the compartment identity from the record. Read each hardware state in text: credential result, command state, door state, occupancy value.
2. Route a recipient with an expired, locked, or revoked credential to the support path. Reveal zero credential value. Issue zero new credential. ACT-12 supports recovery under PROC-09. ACT-03 approval covers a replacement credential where policy requires approval (EX-06).
3. Route a recipient report of a door fault to Section 6. Issue zero second command to the faulted door.
4. Record holder presence against the record reference where the recipient stands at the bank. Record zero holder confirmation as a pickup.
5. Wait for door-closed and empty-occupancy reports before you describe a pickup as complete.

## 5. Work offline (SCR-OPS-006)

Entry: the connectivity banner on a field screen. Frame 05 shows the offline queue state.

1. Read the banner in text: offline, no network connection, server received nothing yet.
2. Read each queued entry. Confirm queue time, correlation identity, and send state. Frame 05 sample entries read: deposit confirmation for L-08 queued 09:38, command CMD-8841, not sent, no server acknowledgement; door-closed report for L-08 queued 09:40, deposit step 4 of 5, not sent, deposit unconfirmed; pickup start for L-08 queued 09:41, recipient C-118, not sent, pickup incomplete.
3. State storage status for each entry in your record: queued on this device, not sent. Write zero success claim for a queued entry. Tell no recipient a deposit succeeded before server acknowledgement.
4. Open zero door from queued material. The queue holds action reports and denial events. The queue confirms zero deposit and completes zero custody step.
5. Hold each assignment behind an offline controller pending. Accept a compartment behind a connected controller where the platform offers one. Alert ACT-03 for an offline controller (EX-01).
6. On reconnect, watch each entry move oldest first. Read the per-entry outcome on the screen. Record a duplicate rejection, an expired-command rejection, or a conflict state per entry. The platform revalidates assignment and credential state before the platform completes a queued item. The platform issues a fresh door command for each intent that stays valid. Route each conflict record to ACT-03. Discard an entry with a recorded reason. Record the discard in the audit record.

Writers hold offline door authority Unknown pending the SEC-009 ruling. The Proposed default fails closed: no cached credential opens a door without a platform-validated, unexpired command (EX-01, EX-07). Claim zero offline deposit confirmation.

Power or network loss mid-cycle (EX-07): the platform holds each in-flight step pending. On restore, the controller reports door state, occupancy, and last command outcome. ACT-03 records an inspection outcome for each unconfirmed step. Issue zero automatic replay command. A human reissue carries fresh identifiers after revalidation.

## 6. Handle a jammed door (SCR-OPS-011, EX-03)

Entry: the halted screen in frame 20, a door-fault notice, or a door report past the prompt window with zero door-closed report.

1. Keep clear of the compartment door path. Keep hands clear of the door and latch.
2. Read the halted evidence in text. Frame 20 sample evidence: credential accepted at 09:41; command CMD-8841 submitted and acknowledged; door open, latch report missing; deposit unconfirmed, custody not transferred.
3. Record compartment identity, command reference, credential time, and each missing report by name.
4. Issue zero second command to the same door. The platform blocks a second command during a door fault.
5. Contact support with the command reference. Attach photos where tenant policy allows photo capture.
6. Open a work order for the compartment (frame 20 sample: WO-104) or confirm the platform work-order record from the fault. Route repair to ACT-08 under PROC-10. Alert ACT-03.
7. State the deposit status in each update: unconfirmed, custody not transferred.
8. Wait for ACT-08 fault clearance and fresh door, latch, and occupancy reports. The platform reconciles each custody-affected step from fresh reports before the platform records completion.

Door-left-open and closed-unlatched cases: prompt the holder to close and confirm the door. Record zero automatic relock from the door-open state. Route a prompt timeout to ACT-03. ACT-08 confirms closure before the platform records completion in a closed-unlatched case (HW-SAFETY Section 5). Timer values read Unknown per firmware version. Frame sample values carry sample labels.

Escalation: a surge of door-fault reports at one site follows runbook RB-06 in the [runbook index](../15-platform-operations/runbooks/index.md). Route the surge record to ACT-03 with compartment and command references per report.

## 7. Correct a wrong-compartment opening (EX-02)

1. Stop the deposit or pickup step. Read assigned compartment identity and reported compartment identity in text.
2. Record both identities, the command reference, and the report time.
3. Block the completion record in your wording. State item state unchanged. Claim zero deposit and zero pickup for the opened compartment.
4. Alert ACT-03 with both identities. Confirm the alert record from the screen or contact support with both identities.
5. Direct the presenter to the assigned compartment as ACT-03 directs. ACT-03 releases a wrong assignment under the override pair rule (FR-017): release record, new assignment with reason, notices to affected users. Record zero assignment edit from the operator surface.
6. Wait for an ACT-03 inspection record and a fresh hardware report where the platform freezes the compartment (EX-04 pattern). Resume work from the platform record.

Reject a wrong compartment before command issue at SCR-OPS-003. Use the report fault path for a mismatch after command issue.

## 8. Collect a return-to-sender parcel (SCR-OPS-005, FR-028, FR-029)

Entry: a collection task from SCR-OPS-001, raised from the overdue schedule or the office exception queue. ACT-03 initiates return-to-sender at the governing return point. Hold and auto-return timing stays Contradictory: 72 hours against 7 days (EX-08). Work from the collection task in the assigned site list. Set zero hold value of your own.

1. Scan the parcel code or type the code. Confirm parcel reference and compartment identity in text.
2. Follow the deposit ladder in reverse. Record each step in ladder wording: command submitted; device acknowledged; door observed open; parcel removed and door closed by the performing actor (courier for collection; recipient for pickup per SCR-REC-007); empty occupancy confirmed.
3. Confirm collection on door-closed plus empty-occupancy evidence. Record the return-recorded step.
4. Claim zero return completion from the scan, the acknowledgement, or the door-open report.

## 9. Close the shift and verify sync

1. Open the offline queue (SCR-OPS-006). Count entries in queued state. List each queued entry by correlation identity, queue time, and send state.
2. Confirm a server outcome per entry: sent and reconciled, conflict with ACT-03 routing, or discarded with a recorded reason.
3. Hand each entry with queued state to ACT-03 and the incoming operator in a written handover record. Name compartment, command or correlation reference, queue time, and last screen state per entry. Write zero completion claim for a handed-over entry.
4. Refresh the task list. Record pending deposits, collections, and door-fault notices with references.
5. List each unconfirmed deposit, pickup assist, and collection by compartment and command reference. Attach the held evidence line per item: last ladder step reached, missing report by name.
6. Confirm session handover on a shared device. The device wipes the session token, courier display data, cached parcel lists, and local history at handover. Sealed queue entries stay in storage with zero access for the incoming courier.
7. Sign out under your personal credential.

Queue retention limits read Unknown pending the offline ruling (owner: Security Engineer with System Architect, A10 input).

## 10. Escalate and record

**Table 2: Escalation pointers**

| Condition | Contact | Record to carry |
|---|---|---|
| Fleet or controller offline at a site (EX-01) | ACT-03; runbook RB-01 in the [runbook index](../15-platform-operations/runbooks/index.md) | Controller identity, last contact time, queued entries |
| Door jam or door not closed (EX-03) | ACT-03 and support; ACT-08 under the work order; runbook RB-06 for a surge | Command reference, compartment identity, missing reports |
| Wrong compartment (EX-02) | ACT-03 with both identities | Assigned ID, reported ID, command reference |
| Occupancy mismatch (EX-04) | ACT-03; ACT-07 for evidence compartments | Frozen state, both readings in text |
| Credential failure (EX-06) | ACT-12 support path; ACT-03 for replacement approval | Denial state in text, zero credential value |
| Power or network loss mid-cycle (EX-07) | ACT-03 and ACT-10 under PROC-11 | In-flight step list, restore report status |

Record actor role, compartment identity, command or correlation reference, timestamps from platform receipt, and result per check in each escalation. A record with a missing field supports zero completion claim.

## 11. Open values

| Item | Status | Owner |
|---|---|---|
| Command confirmation timeout, pending-open hold, closed-unlatched prompt window, evidence timeout | Unknown per firmware version. Frame values carry sample labels | A10-iot-hardware-architect |
| Offline door authority and queue retention | Unknown. Fail-closed Proposed default in Section 5 | Security Engineer with System Architect, A10 input |
| Hold, grace, and auto-return timing | Contradictory: 72 hours against 7 days (EX-08) | Domain Expert with Product Manager |
| ACT-08 on-site surface form | Unknown | Business Analyst with Domain Expert |
| Per-model door, latch, occupancy, and tamper signal support | Unknown per model and firmware | A10-iot-hardware-architect through device profile records |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

Writers trace Section 2 to SCR-OPS-001, SCR-OPS-006, and SCR-OPS-010. Writers trace Section 3 to SCR-OPS-002, SCR-OPS-003, SCR-OPS-004, PROC-04, and PHY-RULE-1. Writers trace Section 4 to PROC-05 and EX-06. Writers trace Section 5 to SCR-OPS-006, EX-01, EX-05, and EX-07. Writers trace Section 6 to SCR-OPS-011, EX-03, PROC-10, HW-SAFETY Section 5, and RB-06. Writers trace Section 7 to EX-02 and EX-04. Writers trace Section 8 to SCR-OPS-005, PROC-08, and EX-08. Writers trace Section 9 to SCR-OPS-001 and SCR-OPS-006.

## 12. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer with A10-iot-hardware-architect input | Initial Phase 14 draft: shift start with device queue and sync checks, deposit evidence ladder, pickup assistance, offline queue procedure, jammed-door procedure, wrong-compartment correction, return-to-sender collection, and end-of-shift sync verification | Pending A10, A8, and A0 review |
