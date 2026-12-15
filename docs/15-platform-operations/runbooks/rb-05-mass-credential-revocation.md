---
id: RB-05
title: LockSys Runbook RB-05 Mass Credential Revocation (RB-05)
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

# LockSys Runbook RB-05 Mass Credential Revocation (RB-05)

Owner: A16-cloud-devsecops-architect, with A10-iot-hardware-architect input for kiosk and reader device legs and A11-messaging-integration-architect input for revocation notice paths. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero executed incidents and zero drill results from this runbook.

Checker note for parallel writers: Phase 13 writers produce sibling documents in `docs/15-platform-operations/` in the same run. Writers link siblings inside this folder from the [runbook index](index.md). Link checks on sibling Phase 13 files outside this folder stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this runbook.

## 1. Purpose and scope

A16 uses this runbook for a mass credential revocation: a revocation order covers a credential set in one tenant scope, one issuer scope, one credential type, or one compromise window. The responder revokes each credential in the platform record, terminates sessions, measures KPI-06 per credential, tracks kiosk and device propagation lag as a separate measure, and blocks zero reactivation path. Writers take lifecycle states and transitions from the [credential lifecycle state machine](../../03-domain/state-machines/credential-lifecycle.md) (SM-CRED) Sections 3 to 6. Writers take revocation effect and the KPI-06 counting rule from the [incident response and security operations document](../../12-security/incident-response-and-security-operations.md) (SEC-IR) Section 4, row Holder credentials. Writers hold the mass-scope count threshold as Unknown. Writers book the affected credential set from records at incident time.

FR-024 states revocation effect in source wording as instant effect in the platform record. SM-CRED Section 6 holds Revoked as terminal for one credential record with zero exit. A replacement credential takes a new record with a new identity.

## 2. Trigger signals

Each signal states an alert in words. Writers hold each alert identifier and each count threshold as Unknown pending operations rulings and the observability record.

| Signal in words | Record the responder books | Value status |
|---|---|---|
| Mass lockout pattern alert: lockout entries cluster on holders from one source in SEC-IR Table 1, Tier 1 | Lockout records per credential with counter lines, source references, and tenant scope | Identifier Unknown. Cluster count threshold Unknown |
| Compromised credential set report from A12-security-architect, an issuer role, or a tenant admin role | Report with credential set query scope in words: tenant, issuer, type, and time window fields with values from the report | Report channel value Unknown |
| Credential presentation failure surge toward lockout and revocation counters across a holder set | Denial records per attempt with zero credential value, per SEC-IR Table 2 | Surge count Unknown |
| Revocation order covering a credential set from the Incident Commander role | Order record with ordering role, scope fields, and approval references | Order channel value Unknown |

## 3. Severity pointer

The Incident Commander assigns SEV-1 to SEV-4 per the [quality gates and release criteria document](../../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Section 5 on observed outcomes. Starting pointer: SEV-1 where records show a compromised credential set with misuse attempts, a door opened on a revoked credential, or a tenant-escape outcome. Starting pointer SEV-2 where revocation runs on a reported compromise with zero door outcome in records. Lower the tier on a recorded disposition with the observed outcome that supports the lower tier. Writers hold tier thresholds and response clocks as Unknown per QA-GATES UK-07. SEC-IR Tier 1 covers a mass credential lockout pattern with a single source.

## 4. Immediate containment

1. **Incident Commander.** Open an incident record with runbook RB-05. Book the trigger report, tenant scope, and severity pointer with observed outcomes.
2. **A12-security-architect with A13-privacy-compliance-specialist.** Define the affected credential set from records: tenant scope, issuer scope, credential type, status values in IssuedInactive, Active, or LockedOut per SM-CRED Section 3, and assignment scope. Book the set query with counts per status line. Writers hold the mass count threshold as Unknown; the set definition rides in the incident record.
3. **ACT-01 Platform Admin role with the issuer role per credential.** Revoke each credential in the set in the platform record per SM-CRED Section 4, row Active to Revoked and LostReported to Revoked. Book actor role, revocation reason, and revocation record timestamp per credential. Repeat revocation of one credential returns the recorded revoked outcome with zero second record per the CMD-06 rule in SM-CRED trace sources.
4. **Platform session service role.** Terminate active sessions for each revoked credential at revocation. Book session termination references per credential.
5. **Platform credential service role.** Block each revoked credential at each surface validation path. Book validation denial test results per surface in scope: office web, kiosk service, and device gateway path.
6. **A12-security-architect.** State the containment limit in the incident record: revocation reaches the platform record at once in source wording and reaches a disconnected kiosk or controller through the offline propagation path with lag Unknown per SEC-IR Section 4. Claim zero instant device effect past platform reach.
7. **ACT-12 Support Agent with ACT-03 Site Manager.** Hold replacement issue for each affected holder pending step 8 in Section 5. Route holder loss reports and recovery cases inside the base grant and elevation rules in SEC-IR Section 8.

## 5. Recovery steps

1. **Platform credential service role.** Publish a revocation cache notice to each connected kiosk and controller where the device profile supports the notice per the CMD-06 device form. Book publish outcomes per device. A lost notice resends on reconnect or on the next cache refresh per the device command protocol QoS table cited in RB-04.
2. **Kiosk service role.** Withdraw each device-bound kiosk credential under site compromise handling per SEC-IR Section 4, row Kiosk service, where a kiosk sits in the affected scope. Reroute holder tasks to attendant handling or a healthy kiosk enrolment. Book the reroute per site.
3. **ACT-03 Site Manager.** Approve each replacement credential where the assignment stays live, per SM-CRED Section 5, row Lost credential. Book approval per holder with assignment reference.
4. **Issuer role.** Issue each replacement as a new credential record with a new identity, holder binding, tenant scope, and expiry or use-count rule. Reactivate zero revoked record. Book issuance records joined to revocation records through correlation identifiers.
5. **ACT-10 Hardware Integrator with A10-iot-hardware-architect.** Collect first invalidation observation timestamps per disconnected device on reconnect, with device time beside platform receipt time. Book disconnect start and end timestamps per device leg.
6. **A13-privacy-compliance-specialist.** Run KPI-06 reporting per Section 6 for the calendar-month cohort opened in the month of the incident. Book the cohort with revocation count, median elapsed value, and 95th percentile elapsed value. Writers hold the KPI-06 target value as Unknown.

## 6. Measurement: FR-024 effect and KPI-06 reporting

| Measure | Definition in records | Reporting line |
|---|---|---|
| FR-024 platform effect | Revocation record timestamp to invalidation effective timestamp per credential, where the effective point is the timestamp with the credential recorded invalid for new validations and sessions terminated | Per credential elapsed line in the incident evidence record |
| KPI-06 cohort report | Median and 95th percentile elapsed values with revocation count over the calendar-month cohort opened in the month, per SEC-IR Section 4 and KPI-06 owner A13 | Cohort line with count, median, and 95th percentile; target value Unknown with owner named |
| Kiosk and device propagation lag | Reconnect timestamp and first invalidation observation timestamp per disconnected device, with presentation grant and deny counts per window after the effective timestamp | Separate device-leg line per device with lag value or Unknown where a timestamp record is absent |
| Post-revocation presentations | Presentation outcomes after the effective timestamp per credential, with grant count and deny count per surface | Grant count line; a grant after the effective timestamp raises the severity pointer per Section 3 |

Writers hold each propagation lag target, cached allowance window value, and offline acceptance limit as Unknown per SM-CRED Section 7. Writers record each offline presentation inside a window as a bounded lag line for ACT-11 review.

## 7. Verification and evidence record

| Field | Content |
|---|---|
| Incident and runbook identifiers | Incident record identifier; RB-05 |
| Affected set | Set definition fields with values from records, count per SM-CRED status line, tenant scopes, issuer scopes |
| Revocation lines | Per credential: revocation record timestamp, actor role, reason, session termination reference, invalidation effective timestamp |
| KPI-06 lines | Elapsed value per credential; cohort count, median, and 95th percentile; target Unknown with A13 owner line |
| Device-leg lines | Per disconnected device: disconnect window, reconnect timestamp, first invalidation observation timestamp or Unknown, grant and deny counts after the effective timestamp |
| Replacement lines | Per replacement: new credential identifier reference, ACT-03 approval reference where an assignment stays live, join reference to the revocation record |
| Actor roles | Role per containment and recovery step with step timestamps |
| Unknown fields | Alert identifiers, mass count threshold, cached allowance window, propagation lag targets, KPI-06 target value |
| Sign-off | Incident Commander sign-off with A12 security disposition and A13 KPI-06 lines referenced |

## 8. Escalation

Escalate to the Incident Commander at step 1 in Section 4. The Incident Commander holds severity decisions per the [incident response and security operations document](../../12-security/incident-response-and-security-operations.md) (SEC-IR) Section 8 and GOV-RACI DEC-RACI-11, with the Operations Lead role Accountable. A12-security-architect holds security disposition and tier proposals. A13-privacy-compliance-specialist owns KPI-06 target values and routes personal-data facts to Legal Counsel per SEC-IR Section 5. ACT-11 Security Auditor receives revocation records for evidence scope per SEC-IR Section 8. Writers hold each notification timeline as Unknown until Legal Counsel records a determination.

## 9. Rollback and abort criteria

1. **Abort replacement issue** for a holder with a live assignment and zero ACT-03 approval record. Hold the holder case with ACT-12. Book the hold per holder.
2. **Abort device return** for a device with a grant after the effective timestamp in records. Hold the device leg open. Book the grant lines with credential and surface references and raise the severity pointer per Section 3.
3. **Rollback of a revocation** exists in zero case. SM-CRED Section 6 holds Revoked terminal with zero exit. Correct a revocation error through a new credential record joined to the incident record. Edit zero revocation record.
4. **Abort cohort closure** where a credential in the set holds zero invalidation effective timestamp. Book the credential line as Unknown with the missing record named. Report the cohort with the open line count.

## 10. Open values

| Value | Status | Owner role |
|---|---|---|
| Mass revocation count threshold and surge counts | Unknown | Incident Commander role with A12 input |
| KPI-06 target value | Unknown per KPI-06 owner record in SEC-IR Section 8 | Compliance Officer function (A13) with Product Owner approval |
| Cached allowance window and offline acceptance limit | Unknown per SM-CRED Section 7 | Compliance Officer function (A13) with Security Engineer role |
| Revocation propagation lag target per device class | Unknown | A12-security-architect with A10 input |
| Alert identifiers for lockout pattern and failure surge signals | Unknown | A16-cloud-devsecops-architect with A12 input |
| Tier count thresholds and response clocks | Unknown per QA-GATES UK-07 | QA Lead with A14; Sponsor as approver |

## 11. Traceability and drill pointer

Writers trace lifecycle states to SM-CRED Section 3, revocation transitions to SM-CRED Section 4, failure handling to SM-CRED Section 5, and terminal rules to SM-CRED Section 6. Writers trace FR-024 effect, session termination, KPI-06 measurement, and the containment limit to SEC-IR Section 4, row Holder credentials, and to SEC-IR Table 1, Tier 1. Writers trace kiosk withdrawal to SEC-IR Section 4, row Kiosk service. Writers trace the drill duty to RES-11 revoke-propagation failure in the [resilience and recovery test plan](../../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL) Section 4, revocation reconciliation in QA-RESIL Section 5, and evidence duties in QA-RESIL Section 7. Writers trace severity assignment to QA-GATES Section 5. Writers claim zero drill result from this runbook.

Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 13 draft: RB-05 mass credential revocation runbook with affected-set definition, FR-024 platform effect and KPI-06 cohort measurement, kiosk propagation lag lines, terminal revocation rollback rule, and Unknown-value register | Pending A10, A12, and A0 review |
