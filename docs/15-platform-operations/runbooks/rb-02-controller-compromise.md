---
id: RB-02
title: LockSys Runbook RB-02 Controller Compromise (RB-02)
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

# LockSys Runbook RB-02 Controller Compromise (RB-02)

Owner: A16-cloud-devsecops-architect, with A10-iot-hardware-architect hardware input and A11-messaging-integration-architect messaging input. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero executed incidents and zero drill results from this runbook.

Checker note for parallel writers: Phase 13 writers produce sibling documents in `docs/15-platform-operations/` in the same run. Writers link siblings inside this folder from the [runbook index](index.md). Link checks on sibling Phase 13 files outside this folder stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this runbook.

## 1. Purpose and scope

A16 uses this runbook for a suspected or confirmed locker controller compromise: a controller identity appears in a second session, a certificate fingerprint repeats across controllers, or topic identifiers diverge from certificate binding. The responder suspends the device identity, revokes the certificate on confirmation, freezes commands behind the controller, and reconciles custody for compartments behind the controller. Writers take identity signals and suspension duties from the [incident response and security operations document](../../12-security/incident-response-and-security-operations.md) (SEC-IR) Sections 3 and 4, row Locker controller, and from SEC-IR Table 2, row Controller identity signals. Writers take command freeze and expiry duties from the [device command protocol document](../../09-hardware/device-command-protocol.md) (HW-CMDPROTO) Sections 8 and 9.

## 2. Trigger signals

Each signal states an alert in words. Writers hold each alert identifier and each count threshold as Unknown pending gateway profile records and operations rulings.

| Signal in words | Record the responder books | Value status |
|---|---|---|
| Duplicate certificate fingerprint alert: one fingerprint in sessions for two controller identities | Clone suspect record with fingerprint reference (zero key value), both controller identifiers, session timestamps, and tenant scope | Identifier Unknown. Duplicate-session threshold Unknown |
| Second concurrent session alert: one device identity in two concurrent sessions | Session records per identity with connect timestamps and source session references | Threshold Unknown |
| Binding mismatch alert: topic identifiers diverge from certificate binding for tenant, device, or compartment set | Gateway rejection record with reason and zero key value per SEC-IR Table 2 | Identifier Unknown |
| Device gateway rejection surge: expired, revoked, suspended, or unknown-fingerprint certificate presentation | mTLS rejection records with reason per presentation | Surge count Unknown |
| Tamper or forced-open report with zero matching authorized command for a compartment behind the controller | Tamper record with compartment identifier and command search result | Identifier Unknown |

## 3. Severity pointer

The Incident Commander assigns SEV-1 to SEV-4 per the [quality gates and release criteria document](../../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Section 5 on observed outcomes. Starting pointer: SEV-1 on a confirmed controller clone, certificate misuse in records, or a door actuation linked to the compromised identity. Starting pointer SEV-2 on a suspected compromise with zero actuation in records. Raise a suspected case to SEV-1 on a confirmed fact in records. Lower a case on a recorded disposition with zero confirmed misuse. Writers hold tier thresholds and response clocks as Unknown per QA-GATES UK-07. SEC-IR Tier 1 covers a confirmed controller clone or certificate misuse; SEC-IR Tier 2 covers a single-target compromise.

## 4. Immediate containment

1. **Incident Commander.** Open an incident record with runbook RB-02, controller identifier, certificate fingerprint reference with zero key value, tenant scope, and device group. Book the severity pointer with the observed outcomes that support the tier.
2. **A12-security-architect.** Preserve audit records, security log entries, gateway session records, and device reports for the controller scope before rotation of any record per SEC-IR Section 4.
3. **ACT-10 Hardware Integrator with A10-iot-hardware-architect.** Confirm or clear the signal from gateway session records, certificate binding records, and enrollment records. Book the disposition per identity: suspected, confirmed, or cleared, with evidence record references per line.
4. **A12-security-architect.** Suspend the device identity on a suspected compromise. Revoke the certificate on a confirmed compromise per SEC-IR Section 4, row Locker controller.
5. **Device gateway operator role.** Reject new controller sessions for a suspended or revoked identity at the gateway. Book each rejection with reason and zero key value.
6. **Platform door-control flow.** Freeze door commands behind the controller: issue zero new door command to any compartment behind a suspended, revoked, or decommissioned controller. Assignment enablement behind the controller stops per SEC-IR Section 4.
7. **Platform door-control flow.** Route each in-flight command behind the controller to expiry or blocked handling per HW-CMDPROTO Section 10. Replay zero command. A human authorizer reissues a fresh command with new identifiers where a step stays valid and where the controller returns to service under Section 6.
8. **ACT-03 Site Manager with ACT-07 custodian role where an evidence compartment sits behind the controller.** Freeze transfers for items in each affected compartment on a tamper report per SEC-IR Section 4, row Evidence compartments. Book each freeze with compartment identifier, actor role, and timestamp.
9. **A12-security-architect.** State the containment limit in the incident record: revocation reaches the platform record and the gateway at once in source wording, and reaches a disconnected controller through the reconnect path with propagation lag Unknown per SEC-IR Section 4.

## 5. Command freeze scope

| Surface behind the controller | Freeze rule | Lift condition |
|---|---|---|
| Door commands to compartments behind the controller | Zero new command issues. In-flight commands expire or block per HW-CMDPROTO Section 10 | Fresh enrolment under Section 6 with a new provisioning token, plus ACT-03 acceptance per compartment |
| Assignment enablement behind the controller | Zero assignment enables behind a suspended, revoked, or decommissioned controller per SEC-IR Section 4 | Return books a fresh enrolment with a new provisioning token |
| Dead-letter replay for commands tied to the controller | Zero replay of a door command. Manual replay revalidates expiry at replay time per HW-CMDPROTO Section 8 and routes an expired command to EVT-11 handling with zero publish | Human reissue with new identifiers after return to service |
| Custody transfers for frozen compartments | Transfers freeze on a tamper report. Custody events stay append-only | Recorded custodian disposition with ACT-11 visibility per SEC-IR Section 4 |

## 6. Recovery steps

1. **ACT-10 Hardware Integrator.** Attend site for the affected controller. Record controller state observations: manufacturer, model, controller revision, firmware, compartment door states, latch states, and tamper states, each with actor role and timestamp.
2. **A10-iot-hardware-architect.** Rule on physical return conditions per model and firmware from the device profile record. Book each condition with the profile reference. A model with zero profile record stays out of return scope.
3. **Platform enrolment role.** Book a fresh enrolment with a new provisioning token for a replacement or restored controller. Bind one certificate to one tenant, one facility, and an enumerated locker set per the enrolment record. Writers hold provisioning token handling values as Unknown pending the device identity record.
4. **Device gateway operator role.** Test the fresh identity at the gateway: session acceptance for the bound set, rejection for a publication outside the bound set, and rejection for the revoked fingerprint. Book each test result with timestamps.
5. **ACT-03 Site Manager.** Record acceptance per compartment on fresh door, latch, and occupancy reports or on an inspection record per the HW-OFFLINE recovery guards cited in RB-01 Section 6.
6. **Platform door-control flow.** Reconcile custody for each compartment behind the compromised controller per Section 7. Complete zero step on command issue or acknowledgement alone.
7. **Human authorizer.** Reissue a fresh door command with a new command identifier, a new idempotency key, and a new expiry where a held step stays valid, after revalidation of assignment, credential state, and revocation state.

## 7. Custody reconciliation

1. **Platform door-control flow.** List each compartment behind the controller with open assignments, open custody chains, and in-flight steps. Book the list with correlation identifiers per step.
2. **ACT-03 Site Manager.** Record an inspection per compartment with conflicting or missing evidence: compartment identifier, door and latch state observed, contents observed, occupancy observed, actor role, and time. ACT-07 joins for evidence compartments. ACT-08 records repair facts beside the inspection where a fault caused a divergence.
3. **Platform custody role.** Join inspection outcomes to custody records as new append-only events. Edit zero prior custody event. Where contents diverge from the custody record, freeze transfers and route disposition to the custodian role.
4. **A12-security-architect.** Book the security disposition per controller, compartment, and custody chain: suspended, revoked, re-enrolled, or cleared, with record references per line.

## 8. Verification and evidence record

| Field | Content |
|---|---|
| Incident and runbook identifiers | Incident record identifier; RB-02 |
| Identity scope | Controller identifier, fingerprint reference with zero key value, tenant scope, facility, enumerated locker set |
| Disposition timeline | Signal time, preservation time, suspension time, revocation time per identity, gateway rejection counts with reasons |
| Command freeze | Count of commands frozen, expired, or blocked behind the controller; count of fresh reissues with new identifiers |
| Custody reconciliation | Per compartment: inspection record reference or fresh report reference, custody outcome, freeze lift record reference where a freeze lifted |
| Return tests | Gateway acceptance and rejection test results per bound and unbound publication |
| Actor roles | Role per containment, reconciliation, and recovery step with step timestamps |
| Unknown fields | Alert identifiers, duplicate-session threshold, provisioning token values, propagation lag to a disconnected controller |
| Sign-off | Incident Commander sign-off with A12 security disposition reference |

## 9. Escalation

Escalate to the Incident Commander at step 1 in Section 4. The Incident Commander holds severity decisions per SEC-IR Section 8 and GOV-RACI DEC-RACI-11, with the Operations Lead role Accountable. A12-security-architect holds clone calls, suspension calls, and security disposition per SEC-IR Section 8. ACT-11 Security Auditor reviews tier calls and revocation records with zero modification rights per SEC-IR Section 8. Route personal-data facts to A13-privacy-compliance-specialist for counsel handling per [SEC-IR](../../12-security/incident-response-and-security-operations.md) Section 5. Writers hold each notification timeline as Unknown until Legal Counsel records a determination.

## 10. Rollback and abort criteria

1. **Abort return to service** for a controller with a confirmed compromise and zero fresh enrolment. The revoked certificate stays revoked. Return needs a fresh enrolment with a new provisioning token per SEC-IR Section 4.
2. **Abort compartment release** where inspection evidence conflicts with the custody record. Hold the freeze. Route disposition to the custodian role.
3. **Abort gateway promotion** of a fresh identity where a test shows acceptance outside the bound set or acceptance of the revoked fingerprint. Keep the identity suspended. Book the failed test lines.
4. **Rollback of a suspension** on a cleared disposition needs a recorded A12 disposition with evidence record references. Writers edit zero prior record.

## 11. Open values

| Value | Status | Owner role |
|---|---|---|
| Alert identifiers for duplicate fingerprint and concurrent session signals | Unknown | A16-cloud-devsecops-architect with A12 and A10 input |
| Duplicate-session threshold and surge counts | Unknown per SEC-IR Section 9 | A12-security-architect with A10 and A11 input |
| Certificate expiry, rotation, and provisioning token values | Unknown pending device profile records | A10-iot-hardware-architect |
| Revocation propagation lag to a disconnected controller | Unknown | A12-security-architect with A10 input |
| Tier count thresholds and response clocks | Unknown per QA-GATES UK-07 | QA Lead with A14; Sponsor as approver |

## 12. Traceability and drill pointer

Writers trace identity signals to SEC-IR Table 2 and suspension, revocation, and gateway rejection duties to SEC-IR Section 4, row Locker controller. Writers trace command freeze expiry and dead-letter replay rules to HW-CMDPROTO Sections 8 to 10. Writers trace custody freezes to SEC-IR Section 4, row Evidence compartments, and SAF-004 in SEC-IR Table 3. Writers trace the drill duty to RES-11 revoke-propagation failure, device leg, in the [resilience and recovery test plan](../../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL) Section 4, with hardware steps under A10 approval per QA-RESIL CD-04. QA-RESIL holds zero dedicated controller-compromise row at issue. A drill record follows QA-RESIL Section 7 evidence duties. Writers claim zero drill result from this runbook.

Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 13 draft: RB-02 controller compromise runbook with certificate suspension and revocation steps, command freeze scope table, custody reconciliation through ACT-03 inspection, evidence record format, and Unknown-value register | Pending A10, A12, and A0 review |
