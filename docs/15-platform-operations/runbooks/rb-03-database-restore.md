---
id: RB-03
title: LockSys Runbook RB-03 Database Restore (RB-03)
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

# LockSys Runbook RB-03 Database Restore (RB-03)

Owner: A16-cloud-devsecops-architect, with A10-iot-hardware-architect input for device records in scope and A11-messaging-integration-architect input for queue records in scope. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero executed incidents, zero restore drills, and zero recovery results from this runbook.

Checker note for parallel writers: Phase 13 writers produce sibling documents in `docs/15-platform-operations/` in the same run. Writers link siblings inside this folder from the [runbook index](index.md). Link checks on sibling Phase 13 files outside this folder stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this runbook.

## 1. Purpose and scope

A16 uses this runbook for a database restore after a primary data store failure declaration, a corruption report, or a restore order from the Operations Lead role. The restore operator restores a named backup set with point-in-time recovery into an isolated environment, passes integrity checks, applies the re-delete duty for deleted tenants, and promotes the restored scope to production on recorded approval. Writers take backup position, isolated restore steps, and re-delete steps from the [data migration, export, backup, and restore document](../../07-data/data-migration-and-export.md) (DATA-MIGRATION) Sections 4.1 to 4.3. Writers take drill evidence fields from the [resilience and recovery test plan](../../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL) Section 5 restore drill and RES-10 in QA-RESIL Section 4.

Writers propose PostgreSQL point-in-time recovery for transactional tables per DATA-MIGRATION Section 4.1. Writers hold PITR tooling, retention window, encryption values, backup schedule, and backup expiry as Unknown. Writers hold recovery time objective (RTO) and recovery point objective (RPO) values as Unknown per QA-RESIL REC-01 and REC-02. Writers set zero governing recovery value in this runbook.

## 2. Trigger signals

Each signal states a trigger in words. Writers hold each alert identifier and each failure declaration threshold as Unknown pending the observability and backup records.

| Signal in words | Record the responder books | Value status |
|---|---|---|
| Primary data store failure declaration from the Operations Lead role | Declaration record with declarer role, timestamp, affected store, and tenant scopes in the backup manifest | Identifier Unknown |
| Corruption report for transactional tables or custody records | Corruption report with table or record class names, detection source, and first observation timestamps | Identifier Unknown |
| PITR replay failure or backup manifest mismatch alert | Alert record with backup set identifier, manifest reference, and mismatch lines | Identifier Unknown |
| Restore order after a failed service acceptance check on the primary store | Order record with ordering role, scope, and service acceptance evidence reference | Order channel value Unknown |

## 3. Severity pointer

The Incident Commander assigns SEV-1 to SEV-4 per the [quality gates and release criteria document](../../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Section 5 on observed outcomes. Starting pointer: SEV-1 where records show loss of the primary store, cross-tenant exposure, or a second business effect from restored records. Starting pointer SEV-2 where the primary store stays unavailable with zero tenant-escape outcome and zero secret disclosure in records. Lower the tier on a recorded disposition with the observed outcome that supports the lower tier. Writers hold tier thresholds and response clocks as Unknown per QA-GATES UK-07.

## 4. Immediate containment

1. **Operations Lead role.** Declare the failure in a declaration record with timestamp, affected store, and tenant scopes from the backup manifest. Open an incident record with runbook RB-03.
2. **Restore operator role.** Preserve the failed store state for diagnosis where the store stays readable. Book preservation actions with timestamps. Write zero destructive repair step on the failed store before the preservation record lands.
3. **A9-data-multitenancy-architect.** Name the backup set in scope: backup identifier, backup timestamp, database identifier, tenant identities in scope from the manifest, and data classes in scope per DATA-MIGRATION Section 4.1.
4. **Platform service owner role.** Hold writes to the failed store. Route holder-facing surfaces to a recorded unavailable posture with zero completion claim for steps with zero durable record.
5. **A12-security-architect with A13-privacy-compliance-specialist.** Preserve audit records, security log entries, and deletion proof records for the restore scope. Book preservation before any key rotation or log rotation step.
6. **Restore operator role.** Check the deletion proof registry for tenant identities with a completed deletion after the backup timestamp per DATA-MIGRATION Section 4.3, step 1. Book the registry query result with query time and identity list.

## 5. Recovery: restore to isolated environment

1. **Restore operator role.** Restore the named backup set with point-in-time recovery into the isolated environment with a test tenant identity. Production tenant identities stay out of the test scope per DATA-MIGRATION Section 4.2, step 1. Book backup identifier, restore start timestamp, and restored-service-available timestamp.
2. **Restore operator role.** Run the tenant isolation negative test: a query under the test tenant identity returns zero production tenant records, and a query under a foreign test identity returns zero test tenant records. Book query identities, result counts, and timestamps per check per DATA-MIGRATION Section 4.2, step 2.
3. **Restore operator role.** Run count reconciliation per data class against the backup manifest. Book source count, restored count, and delta per class. A custody chain restore adds a chain continuity check per DATA-MIGRATION Section 2.4: registration first, zero gap in source sequence where a sequence value exists, and receiver references inside one tenant scope.
4. **A9-data-multitenancy-architect.** Review integrity results per class. Record a remediation per failed class. A failed negative test blocks a production restore for the same backup class until A9 records a remediation per DATA-MIGRATION Section 4.2, step 4.
5. **Restore operator role.** Record duration and loss interval from timestamps in the drill record format in QA-RESIL Section 7: failure declaration timestamp, restored service available timestamp, and last durable point timestamp. Book each duration as an observed value. Writers claim zero target verdict from an observed value at issue.

## 6. Integrity checks

| Check | Rule | Record |
|---|---|---|
| Backup manifest match | Backup identifier, backup timestamp, database identifier, and tenant identities match the manifest named in Section 4, step 3 | Manifest reference with match result per field |
| Count reconciliation | Source count equals restored count plus named delta per class, with each delta cause named | Count line per class with query reference and timestamp |
| Custody chain continuity | Each restored chain starts at registration with append order preserved and zero edited event | Chain check result per item class |
| Tenant isolation negatives | Zero production tenant records under the test identity. Zero test tenant records under a foreign identity | Query identities, result counts, timestamps |
| Credential state | A revoked credential in restored records stays revoked after restore. Zero credential reactivates from a restored record per QA-RESIL Section 5 | Revoked-state check result per credential class in scope |
| Post-backup replay | Replay revocation and anonymization records issued after the backup point into the isolated restore. Block promotion on any open replay line. Book the replay count (records replayed, records rejected, open lines) in the evidence record. | A9-data-multitenancy-architect reviews the replay list; A13-privacy-compliance-specialist reviews anonymization replay |
| Secret values | Zero secret value in restore logs, drill records, or report lines per SEC-026 in SEC-IR | Log review line with reviewer role |

Checksum algorithm values read Unknown per DATA-MIGRATION Section 6. Writers book checksum fields as Unknown where a source record states no algorithm.

## 7. Re-delete duty and production promotion

1. **Restore operator role.** Apply the re-delete duty per DATA-MIGRATION Section 4.3: exclude each deleted tenant identity from the restore scope, or reapply the deletion job to the restored tenant scope after restore and book a new deletion proof.
2. **Restore operator role.** Hold each restored tenant scope with a pending re-delete job offline to tenant users until the re-delete proof records. Book the hold with scope and timestamps.
3. **A13-privacy-compliance-specialist.** Record a disposition per data class for a restore record covering a deleted tenant. Book the disposition with retention and legal hold references.
4. **A9-data-multitenancy-architect.** Approve production promotion per backup class on integrity results in Section 6 with zero open failed negative test in scope.
5. **Operations Lead role.** Promote the restored scope to production service. Book promotion timestamp, restored service available timestamp, and approver roles. Hold each promoted scope to tenant user traffic at promotion.
6. **Platform service owner role.** Resume writes to the promoted store. Route queued operator and device reports through dedup handling per RB-04 before any side effect. Replay zero expired door command.

## 8. Verification and evidence record

| Field | Content |
|---|---|
| Incident and runbook identifiers | Incident record identifier; RB-03 |
| Backup identity | Backup set identifier, backup timestamp, database identifier, manifest reference |
| Timestamps | Failure declaration, preservation, registry query, restore start, restored service available, re-delete proof, promotion |
| Integrity results | Per Section 6 check: result, counts, query references, actor role |
| Re-delete scope | Deleted tenant identities in scope, exclusion or deletion job reference, new deletion proof reference, A13 disposition references |
| Duration lines | Elapsed restore time from declaration to restored service available; data loss interval from last durable point to failure point; each value labelled observed with governing target Unknown |
| Actor roles | Role per containment, restore, check, re-delete, and promotion step |
| Unknown fields | Alert identifiers, PITR tooling values, RTO and RPO governing values, checksum algorithm, backup expiry values |
| Sign-off | Operations Lead sign-off with A9 promotion approval reference |

## 9. Escalation

Escalate to the Incident Commander at the declaration record in Section 4, step 1. The Incident Commander holds severity decisions per the [incident response and security operations document](../../12-security/incident-response-and-security-operations.md) (SEC-IR) Section 8 and GOV-RACI DEC-RACI-11, with the Operations Lead role Accountable. A9-data-multitenancy-architect holds backup class remediation and promotion approval per Section 5. A13-privacy-compliance-specialist routes personal-data facts to counsel per SEC-IR Section 5. Writers hold each notification timeline as Unknown until Legal Counsel records a determination.

## 10. Rollback and abort criteria

1. **Abort production promotion** on a failed tenant isolation negative test, a count delta with zero named cause, or a broken custody chain in scope. Keep the restored scope in the isolated environment. Book the block with gate lines per Section 6.
2. **Abort promotion for a backup class** until A9 records a remediation for the failed check in that class per DATA-MIGRATION Section 4.2, step 4.
3. **Abort tenant traffic** for a restored scope with a pending re-delete job. Resume traffic on a recorded re-delete proof per DATA-MIGRATION Section 4.3, step 3.
4. **Rollback a promotion** where post-promotion counts diverge from the drill record counts. Return the scope to the isolated posture, preserve post-promotion records, and book the rollback with actor role and timestamps. Writers edit zero custody event during rollback.

## 11. Open values

| Value | Status | Owner role |
|---|---|---|
| RTO governing value per restore exercise | Unknown per QA-RESIL REC-01 | Operations Lead role with A15 and A16 input; Product Owner approval |
| RPO governing value and loss interval bound | Unknown per QA-RESIL REC-02 | Operations Lead role with A15 and A16 input; Product Owner approval |
| PITR tooling, backup window, encryption, and expiry values | Unknown per DATA-MIGRATION Section 6 | A13-privacy-compliance-specialist with A16-cloud-devsecops-architect |
| Alert identifiers for failure and manifest mismatch signals | Unknown | A16-cloud-devsecops-architect |
| Checksum algorithm for bundle and manifest checks | Unknown per DATA-MIGRATION Section 6 | A12-security-architect with A9-data-multitenancy-architect |
| Tier count thresholds and response clocks | Unknown per QA-GATES UK-07 | QA Lead with A14; Sponsor as approver |

## 12. Traceability and drill pointer

Writers trace backup position and re-delete steps to DATA-MIGRATION Sections 4.1 to 4.3, isolated restore steps to DATA-MIGRATION Section 4.2, and chain continuity to DATA-MIGRATION Section 2.4. Writers trace drill fields to RES-10 backup restore game-day and RES-02 database failover in the [resilience and recovery test plan](../../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL) Section 4, the restore drill in QA-RESIL Section 5, and evidence duties in QA-RESIL Section 7. Writers trace severity assignment to QA-GATES Section 5. Writers claim zero drill result and zero recovery verdict from this runbook.

Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 13 draft: RB-03 database restore runbook with PITR restore to an isolated environment, integrity check table, re-delete duty, production promotion gates, evidence record format, and Unknown-value register | Pending A10, A12, and A0 review |
