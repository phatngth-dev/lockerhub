---
id: OPS-RB-INDEX
title: LockSys Operations Runbook Index (OPS-RB-INDEX)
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

# LockSys Operations Runbook Index (OPS-RB-INDEX)

Owner: A16-cloud-devsecops-architect. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim zero executed incidents, zero drills, and zero product implementation from this index.

Checker note for parallel writers: Phase 13 writers produce sibling documents in `docs/15-platform-operations/` in the same run. Writers link runbook siblings inside this folder from this index. Link checks on sibling Phase 13 files outside this folder stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this index.

## 1. Purpose and scope

A16 uses this index for Phase 13 activity 6: service ownership, on-call, runbooks, incident severity, escalation, and drill pointers for critical device and platform failures. Readers pick one runbook from the trigger in words, confirm the owner role, and book the drill row in the resilience plan before a live response counts as rehearsed practice.

This index covers six runbooks: fleet offline, controller compromise, database restore, broker outage, mass credential revocation, and door jam surge. Each runbook states trigger signals in words, a severity pointer to SEV-1 to SEV-4, numbered containment steps with a named actor role per step, recovery steps, an evidence record format, escalation to the Incident Commander with a pointer to SEC-IR, and rollback and abort criteria.

Writers take severity assignment rules from the [quality gates and release criteria document](../../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Section 5. Writers take incident tiers, containment order, and escalation roles from the [incident response and security operations document](../../12-security/incident-response-and-security-operations.md) (SEC-IR). Writers take drill rows and recovery evidence duties from the [resilience and recovery test plan](../../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL). Writers take offline posture from the [offline and reconnect behavior document](../../09-hardware/offline-and-reconnect-behavior.md) (HW-OFFLINE) and command, dedup, and dead-letter duties from the [device command protocol document](../../09-hardware/device-command-protocol.md) (HW-CMDPROTO). Writers take restore duties from the [data migration, export, backup, and restore document](../../07-data/data-migration-and-export.md) (DATA-MIGRATION). Writers take revocation duties from the [credential lifecycle state machine](../../03-domain/state-machines/credential-lifecycle.md) (SM-CRED). Writers hold each timer, threshold, count bound, and elapsed-time target in this index and in each runbook as Unknown pending an owner record.

## 2. Runbook table

The Owner column names the accountable operational role for a live response. A16-cloud-devsecops-architect owns each runbook document. The Incident Commander owns severity calls and escalation in each incident record per SEC-IR Section 8 and GOV-RACI DEC-RACI-11.

| Runbook | Trigger in words | Owner | Drill pointer (QA-RESIL) |
|---|---|---|---|
| [RB-01 Fleet offline](rb-01-device-fleet-offline.md) | Device fleet offline alert, heartbeat stale alert, or Last Will offline reports across a site or device group. Alert identifier: Unknown | Incident Commander, with ACT-03 Site Manager and ACT-10 Hardware Integrator | RES-05 device fleet partition. Companion: RES-06 power loss mid-command |
| [RB-02 Controller compromise](rb-02-controller-compromise.md) | Duplicate certificate fingerprint alert, second concurrent session alert, or topic binding mismatch alert for one controller identity. Alert identifier: Unknown | Incident Commander, with A12-security-architect and ACT-10 Hardware Integrator | RES-11 revoke-propagation failure, device leg. QA-RESIL holds zero dedicated controller-compromise row at issue; the drill gap stands open with A10 approval per CD-04 |
| [RB-03 Database restore](rb-03-database-restore.md) | Primary data store failure declaration, corruption report, or restore order from the Operations Lead role. Alert identifier: Unknown | Operations Lead role, with A9-data-multitenancy-architect as restore authority | RES-10 backup restore game-day. Companion: RES-02 database failover |
| [RB-04 Broker outage](rb-04-broker-outage.md) | Broker outage alert, gateway publish failure surge, or queue depth surge on the device leg or the internal leg. Alert identifier: Unknown | A11-messaging-integration-architect, with the gateway operator role and A15-performance-sre-engineer input | RES-03 broker outage |
| [RB-05 Mass credential revocation](rb-05-mass-credential-revocation.md) | Mass credential lockout pattern alert, compromised credential set report, or revocation order covering a credential set in one scope. Alert identifier: Unknown | Incident Commander, with A13-privacy-compliance-specialist as KPI-06 owner and A12-security-architect for security disposition | RES-11 revoke-propagation failure |
| [RB-06 Door jam surge](rb-06-door-jam-surge.md) | Door fault report surge, jam or ajar report surge, or EX-03 batch across compartments at one site. Alert identifier: Unknown | ACT-03 Site Manager, with ACT-08 maintenance role and ACT-10 Hardware Integrator | RES-06 power loss mid-command, door leg. QA-RESIL holds zero dedicated door-jam surge row at issue; the drill gap stands open with A10 approval per CD-04 |

## 3. Shared rules for each runbook

1. **Severity.** The Incident Commander assigns SEV-1 to SEV-4 per QA-GATES Section 5 on observed outcomes in records. Each runbook names a starting pointer. A safety outcome, a tenant-escape outcome, a secret disclosure, or a second physical or business effect for one identity raises SEV-1 per QA-GATES Section 5. Writers hold response clocks and count thresholds for each tier as Unknown per QA-GATES UK-07.
2. **Containment order.** Each responder preserves audit records, security log entries, device reports, and denial records before rotation or deletion of any record per SEC-IR Section 4. Each containment step names an actor role. Incident records carry zero secret values per SEC-026 in SEC-IR.
3. **Fail-closed doors.** Zero door command issues on a cached credential with zero platform validation. Zero automatic replay of a door command follows power or network restore. A human reissue carries fresh identifiers per HW-OFFLINE Sections 3 and 7 and HW-CMDPROTO Section 5.
4. **Evidence record.** Each runbook closes with an evidence record format: incident identifier, runbook identifier, actor role per step, timestamps from platform receipt (device time recorded beside platform time, zero ordering duty on device time), tenant scope, device and compartment identifiers, counts in and out per class, record references, result per check, Unknown fields by name, and sign-off by the approver role. A record with a missing field supports zero completion claim.
5. **Escalation.** Each runbook escalates to the Incident Commander and routes security disposition per SEC-IR. Legal Counsel owns breach determinations per SEC-IR Section 5. Writers hold each notification timeline as Unknown until counsel records a determination.
6. **Values.** Writers set zero timer, threshold, retry ceiling, retention duration, or elapsed-time target in this index or in a runbook. Each such value reads Unknown with an owner named in the runbook open-values table.

## 4. Traceability and status note

Writers trace Section 2 drill pointers to RES-03, RES-05, RES-06, RES-10, and RES-11 in QA-RESIL Section 4 and to the recovery verification duties in QA-RESIL Section 5. Writers trace the severity pointer to QA-GATES Section 5 and UK-07. Writers trace escalation roles to SEC-IR Section 8 and GOV-RACI DEC-RACI-11. Writers trace fail-closed and queue duties to HW-OFFLINE Sections 3 to 7 and HW-CMDPROTO Sections 5 to 9. Writers trace restore duties to DATA-MIGRATION Sections 4.1 to 4.3. Writers trace revocation duties to SM-CRED Sections 4 to 6 and the KPI-06 counting rule in SEC-IR Section 4. Writers claim zero implementation, zero drill result, and zero incident outcome from a citation.

Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 13 draft: runbook index OPS-RB-INDEX for RB-01 to RB-06 with trigger in words, operational owner, QA-RESIL drill pointer per runbook, and shared severity, containment, evidence, escalation, and Unknown-value rules | Pending A10, A12, and A0 review |
