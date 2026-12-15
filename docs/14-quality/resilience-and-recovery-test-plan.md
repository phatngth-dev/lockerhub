---
id: QA-RESIL
title: LockSys Resilience and Recovery Test Plan
status: draft
owner: A15-performance-sre-engineer
reviewers:
  - A9-data-multitenancy-architect
  - A14-qa-verification-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "f6bc967e381799a89dca0b179b26346e07c1f682"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Resilience and Recovery Test Plan (QA-RESIL)

Owner: A15-performance-sre-engineer. Reviewers: A9-data-multitenancy-architect, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim Approved status for zero recovery targets in this plan. Writers claim a measured result for zero injections in this plan. Measured baseline at issue: none. The tracked repository holds zero product implementation evidence at the baseline commit named in the front matter, and this plan records zero drill result.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources in words in Section 2 and carry zero archive paths in this document.

## 1. Purpose and scope

A15-performance-sre-engineer owns this plan for Phase 12 activity 8: reliability, chaos and resilience practice, backup restore, and recovery verification. A9-data-multitenancy-architect supplies backup, restore, tenant isolation, and re-delete inputs. A14-qa-verification-engineer reviews evidence completeness for each injection and drill record. A10 contributes hardware-in-loop steps for power loss and door state scenarios in words at issue, under the hardware sibling record.

Scope in: the failure-injection catalogue RES-01 to RES-12 in Section 4; chaos duties and safety limits in Section 3; recovery verification duties in Section 5; the RTO and RPO Unknown register with Phase 13 owners in Section 6; and pass criteria as evidence duties in Section 7. Scope out: production operations runbooks, incident command roles, backup tooling selection, and deployment architecture design. Phase 13 operations work owns runbooks and recovery target approval. Sibling architecture documents own mechanism design in words at issue.

Writers state each pass rule in this plan as an evidence duty: a named actor records stated fields with stated timestamps and counts. Writers set zero invented numeric pass value in Sections 3 to 5 and Section 7. Section 6 quotes source Proposed figures with boundaries and Unknown governing values for Phase 13 approval.

## 2. Sources in words

Writers take recovery measures and target status from the [nonfunctional requirements catalog](../04-requirements/nonfunctional-requirements.md) (NFR-CAT): NFR-109 revocation latency, NFR-110 availability, NFR-111 offline queue durability, NFR-112 notification dispatch, NFR-113 audit durability, NFR-114 backup and restore, target register TR-01 to TR-34, and contradiction flags C-04 and C-13. Writers take scenario shape from the [quality attribute scenarios document](../05-architecture/quality-attribute-scenarios.md) (ARCH-QAS): QAS-02 revocation propagation, QAS-03 surge and reconnect storm, QAS-04 offline queue replay, QAS-06 door command timeout, QAS-07 notification provider outage, QAS-08 backup restore, QAS-09 availability zone loss, QAS-10 audit durability, and trade-off records TRADE-01 to TRADE-05. Writers take counting rules from KPI-06 and KPI-14 in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) (KPI-BA). Writers take restore steps from the [data migration and export document](../07-data/data-migration-and-export.md) (DATA-MIGRATION) Sections 4.1 to 4.3 and re-delete context from the [retention, deletion, and legal hold document](../07-data/retention-deletion-and-legal-hold.md) (DATA-RETENTION) conflict CONF-04. Writers take benchmark record elements from Section 2 of the documentation quality gates: a benchmark record names hardware, environment, workload, data volume, concurrency, duration, warmup, percentiles, sample size, and result artifact. Writers take evidence status meanings from the [evidence and traceability framework](../00-framework/evidence-and-traceability.md).

## 3. Chaos duties and safety limits

Writers propose a bar on chaos injection in the production environment at issue. Writers record the position in short form as: no chaos on production, Proposed. Writers run each injection in Section 4 in a simulator, staging, hardware-in-loop, or isolated restore environment per the rung in each entry. Rung mapping (Phase 12 integration): S maps to ENV-2 (ENV-3 with platform), T maps to ENV-5, H maps to ENV-4, isolated restore maps to ENV-3. A production game-day proposal needs a Phase 13 operations record with an accountable operator, an abort authority, and a tenant communication duty before any production injection counts as authorised. Writers set each production chaos value as Unknown at issue.

| Duty ID | Duty | Named actor |
|---|---|---|
| CD-01 | A15 designs each injection step set with step values, start and stop timestamps, and expected record fields before a run starts | A15-performance-sre-engineer |
| CD-02 | A9 approves each injection step set with a data-scope effect on tenant records, backups, queues, caches, or exports | A9-data-multitenancy-architect |
| CD-03 | A14 reviews the run record for completeness per Section 7 before a verdict counts, and records missing fields in the review note | A14-qa-verification-engineer |
| CD-04 | A10 approves each hardware-in-loop step set with a door actuation, power interruption, or controller restart effect | Hardware owner role through A10 input |
| CD-05 | The Operations Lead role approves each game-day window in Section 5 with start time, end time, and abort authority named in the window record | Operations Lead role |
| CD-06 | A15 records abort checks during each run and stops the injection on an abort condition in this section, with the abort timestamp and condition code in the run record | A15-performance-sre-engineer |
| CD-07 | A13 reviews each isolated restore record with a deleted-tenant scope per Section 5, step 4 of the re-delete duty | A13 function in DATA-MIGRATION Section 4.3 |

**Safety limits.** Writers set eight limits for each run in Section 4:

1. Rung limit: A15 runs each injection at the rung in the entry. A simulator-scale injection supports zero hardware claim, and a staging injection supports zero production availability claim.
2. Single-fault limit: A15 injects one fault class per run at issue and records compound faults in separate runs. Writers propose the single-fault limit as a test design rule for Section 4 runs.
3. Scope limit: An isolated restore run holds production tenant identities out of the test scope per DATA-MIGRATION Section 4.2, step 1. A staging injection holds production tenant data out of the fixture scope, with test tenant identities in the run record.
4. Abort conditions: A15 stops an injection on a cross-tenant data return, a door actuation on an expired command, a custody advance with zero observed door state, a revoked credential grant after the invalidation effective timestamp, or a record loss count past the scenario scope recorded before the run. Each condition names a count or observation a tester can record during the run.
5. Physical limit: A hardware-in-loop power or door step runs at a bench with recorded manufacturer, model, controller revision, and firmware per run. A tester records door state observations per step and holds custody steps open pending the hardware restore report plus an inspection record per QAS-04 and QAS-06 in ARCH-QAS.
6. Data limit: A15 records pre-injection counts per store in scope (primary store, queues, caches, telemetry store, audit log, backup manifest) and post-recovery counts per store. A run with a missing pre-count supports zero loss claim.
7. Time limit: A15 records injection start and end timestamps, fault declaration timestamp where Section 6 defines a recovery boundary, and recovery observation timestamps per step. A run with a missing timestamp supports zero duration claim.
8. Review limit: A14 counts a run as evidence with a complete record per Section 7. A tester presents each run report with rung, injection step values, pre-counts, during signals, recovery steps, post-counts, reconciliation results, and result artifact location.

## 4. Failure-injection catalogue

Writers summarise the catalogue in the index table. Each entry states the injection shape, the safety limit in scope, and the evidence duty. Writers claim a measured baseline of none for each entry at issue. Writers set each numeric pass value as Unknown with an owner in Section 6, and state each verdict rule as an evidence duty in Section 7.

| ID | Injection | Rung | Source scenario |
|---|---|---|---|
| RES-01 | Availability zone loss | T | QAS-09 |
| RES-02 | Database failover | T | QAS-08, NFR-114 |
| RES-03 | Broker outage | S and T | QAS-03 companion |
| RES-04 | Redis eviction and cache loss | T | Tenancy cache surface in NFR-115 |
| RES-05 | Device fleet partition | S, T, and H sample | QAS-04, QAS-06 |
| RES-06 | Power loss mid-command | H | QAS-04, QAS-06 |
| RES-07 | Payment partner outage | T | Notification and billing partner record, provider Unknown |
| RES-08 | Mail and notification provider outage | T | QAS-07 |
| RES-09 | Clock skew injection | S, T, and H sample | QAS-02, QAS-06, QAS-10 timestamp legs |
| RES-10 | Backup restore game-day | Isolated restore environment | QAS-08, DATA-MIGRATION Section 4.2 |
| RES-11 | Revoke-propagation failure | T and H sample | QAS-02, KPI-06 |
| RES-12 | Audit write interruption and restart | T | QAS-10 |

### RES-01 Availability zone loss

| Element | Entry |
|---|---|
| Injection shape | A15 removes one hosting failure domain (one availability zone in a cloud deployment shape, or the sole hosting site in a self-hosted shape) during a stated workload window. Deployment mode reads Unknown at issue per DEC-RACI-02 in the decision rights record, cited in words through NFR-CAT and ARCH-QAS. A15 records zone identity, workload values, and removal and restore timestamps in the run record. |
| Artifact and rung | The platform service inside the KPI-14 service boundary, at rung T (staging) with a zone-shaped staging layout the environment record names. Production availability counts use the monitoring record to be, status Unknown. |
| Safety limit | Single-fault limit in Section 3. A15 holds production tenant data out of the staging fixture scope. |
| Evidence duty | A15 records available-service signals per minute bucket in the run window, request error counts per bucket, connection counts per bucket, and restored-service timestamps per step. A15 states the service boundary used for minute counts in the run record, with the boundary value Unknown at issue per Section 6. |
| Recovery verification | A15 records remaining-capacity service behaviour per bucket after zone removal, and reconciliation counts for accepted commands, telemetry records, and notifications across the removal window. |
| Target status | Availability figure Proposed as a source target with the KPI-14 boundary in Section 6: 99.9 percent available service minutes per calendar month. Writers approve zero availability value in this plan per the operating owner rule in Section 6. Measured baseline: none. |

### RES-02 Database failover

| Element | Entry |
|---|---|
| Injection shape | A15 fails over the primary data store to a standby path in the staging layout, or simulates a failover step set the data record names, during a stated workload window. A9 approves the step set per CD-02. A15 records primary and standby identities, failover start and end timestamps, and in-flight transaction counts at the failover step. |
| Artifact and rung | The transactional data store and tenant-scoped record surfaces, at rung T (staging). Backup and replication mechanism values read Unknown in Section 6. |
| Safety limit | Single-fault limit in Section 3. A9 records the backup identity in scope before the step per DATA-MIGRATION Section 4.4, cited in words. |
| Evidence duty | A15 records pre-failover record counts per class, in-flight counts at the step, post-failover record counts per class, loss interval calculation per the RPO boundary in Section 6, and tenant isolation check results after failover. Each count rides with a query reference and timestamp in the run record. |
| Recovery verification | A15 runs record count reconciliation per class against the pre-failover snapshot and a tenant isolation negative check set per Section 5. A9 records remediation for a count or isolation defect before a rerun counts. |
| Target status | Source Proposed figures with boundaries in Section 6: RTO under 4 hours and RPO under 5 minutes per NFR-114 in NFR-CAT, with contradiction C-04 flagging the RPO figure under a Failover title. Governing values Unknown for Phase 13 approval in Section 6. Measured baseline: none. |

### RES-03 Broker outage

| Element | Entry |
|---|---|
| Injection shape | A15 stops the message broker path for the ingestion gateway in the staging layout, or simulates a broker outage step set the environment record names, during a stated connected-device workload. A15 records broker identity, outage start and end timestamps, connected device count, and active device count per timestamp bucket. |
| Artifact and rung | The MQTT ingestion path and device gateway, at rung S (simulator) for fleet counts and rung T (staging) for gateway charge. |
| Safety limit | Single-fault limit in Section 3. A15 records queue acceptance behaviour during the outage with queue depth per bucket. |
| Evidence duty | A15 records accepted messages per second per bucket, dropped message count per bucket, queue depth per bucket, reconnect count per bucket, and gateway receipt to durable store latency p50 and p95 per bucket in a complete record per Section 7. |
| Recovery verification | A15 records replay counts after broker restore: accepted count during outage, recovered count, lost count, and duplicate count per NFR-111 counting rules in NFR-CAT. Section 5 states the queue reconciliation duty. |
| Target status | Loss bound, retention duration, and duplicate bound Unknown per NFR-111 and TR-30 in NFR-CAT. Approver needed: A15 with A9 and the hardware owner role. Measured baseline: none. |

### RES-04 Redis eviction and cache loss

| Element | Entry |
|---|---|
| Injection shape | A15 applies eviction pressure to the cache tier, or removes a cache node in the staging layout, during a stated workload window. Writers name the cache tier Redis as a Proposed selection from ARCH-CONT container rows, pending the cache values in REC-10. Cache topology, node count, and eviction policy values read Unknown at issue, with A15 recording each value in the run record at run time from the environment record. |
| Artifact and rung | The cache layer and each service part with a cache read path, at rung T (staging). |
| Safety limit | Single-fault limit in Section 3. A15 records tenant cache namespace identities per bucket, with test tenant identities in the fixture scope. |
| Evidence duty | A15 records cache hit and miss counts per tenant namespace per bucket, re-warm counts and timestamps per key class, service latency p50 and p95 per bucket for cache-dependent paths, and cross-tenant return counts (value Unknown at issue past a zero-return observation duty in Section 7). A tester records each evicted key class with a count and a timestamp. |
| Recovery verification | A15 records post-loss counts for session state, rate limit state, and cached credential-adjacent values per key class in scope, with a negative cross-tenant check per Section 5. A9 records remediation for a cross-tenant return observation before a rerun counts. |
| Target status | Cache loss tolerance, eviction bound, and re-warm duration bounds Unknown. Approver needed: A9 with A15 and A14, in the Phase 13 register in Section 6. Measured baseline: none. Writers claim zero cache resilience result in this plan. |

### RES-05 Device fleet partition

| Element | Entry |
|---|---|
| Injection shape | A15 partitions network reach between the platform and a stated fleet subset (one facility fleet, one gateway group, or a simulator fleet subset) for a stated duration, then restores reach. A15 records affected device count, partition start and end timestamps, disconnect duration per device group, and credential cache state per group with cache validity Unknown per QAS-02 in ARCH-QAS. |
| Artifact and rung | Device gateways, device queues, and the validation service session state, at rung S for fleet scale, rung T for gateway behaviour, and rung H sample runs for recorded model and firmware devices. |
| Safety limit | Single-fault limit in Section 3. A10 approves each rung H partition step set per CD-04. |
| Evidence duty | A15 records per bucket: connected device count, active device count, queue depth per gateway, accepted count during partition, credential presentation outcomes during partition with grant and deny counts per credential state, and door command outcomes with expired-command rejection counts. |
| Recovery verification | Section 5 states custody reconciliation after partition, queue replay reconciliation, and revocation reconciliation after partition. A15 records recovered, lost, and duplicate counts per NFR-111 and door step counts per QAS-06 in ARCH-QAS. |
| Target status | Offline loss bound, retention duration, duplicate bound, and cache validity window each Unknown per NFR-111, TR-30, and TRADE-01 in ARCH-QAS. Approver needed: Compliance Officer function for the offline ruling, with A15, A9, and the hardware owner role. Measured baseline: none. |

### RES-06 Power loss mid-command

| Element | Entry |
|---|---|
| Injection shape | A15 cuts power to a bench controller at a stated point in a door command sequence (before issue, after issue with zero acknowledgement, after acknowledgement with zero door state report, and after door state transition), then restores power per the hardware step record. A10 approves each step set per CD-04. A15 records command correlation identity per step, power cut timestamp, power restore timestamp, and controller boot report fields. |
| Artifact and rung | One bench controller and door actuator set, at rung H (hardware-in-loop) with manufacturer, model, controller revision, and firmware in the hardware record. Expiry duration per device profile reads Unknown per QAS-06 in ARCH-QAS. |
| Safety limit | Physical limit and abort conditions in Section 3. A15 holds custody steps open pending the hardware restore report plus an inspection record. |
| Evidence duty | A15 records per step: command issue timestamp at the platform, acknowledgement timestamp where a device returns one, observed door state report timestamp, actuations per correlation identity, expired-command rejections, duplicate acknowledgements reconciled, and steps held on a missing door state report. |
| Recovery verification | A15 reconciles each in-flight step from the hardware restore report after power restore per INV-24 as summarised in QAS-04 and QAS-06 in ARCH-QAS. Custody advances with zero advance on command issue and zero advance on acknowledgement alone. Section 5 states the custody reconciliation duty. |
| Target status | Timeout duration, acknowledgement window, and jam-hold duration Unknown per device profile. Approver needed: A10 through the device profile record, with A15 and A14. Counts reporting duty in this entry supports zero pass verdict on timeout duration at issue. Measured baseline: none. |

### RES-07 Payment partner outage

| Element | Entry |
|---|---|
| Injection shape | A15 simulates a payment partner outage step set (provider endpoint failure, timeout, or error response shape the contract record names) during a stated billing workload in staging. Writers name the payment partner role (Proposed selection from API-EXT provider rows; contract identity Unknown pending REC-08) Stripe as a Proposed selection (contract identity and recovery values Unknown pending REC-08). Provider contract identity, endpoint values, and error shape values read Unknown at issue. |
| Artifact and rung | The billing and payment reference path, at rung T (staging) with a provider sandbox or simulator endpoint. Production payment counts ride in the billing ledger to be, status Unknown. |
| Safety limit | Single-fault limit in Section 3. A15 holds real payment instrument values out of the fixture scope and records test instrument identities per run. |
| Evidence duty | A15 records per attempt: payment reference identity, request timestamp, provider response timestamp or timeout timestamp, outcome code per attempt, retry count per attempt, and ledger reference count after recovery. A tester records each failed attempt with a failure count line per bucket. |
| Recovery verification | A15 reconciles payment references after partner restore: attempted count, confirmed count, pending count, and duplicate-confirmation count per correlation identity. A9 records a remediation note for a duplicate-confirmation observation before a rerun counts. |
| Target status | Retry count, retry delay, backlog recovery bound, and duplicate bound Unknown. Approver needed: Product Owner with A15, A14, and A9, in the Phase 13 register in Section 6. Measured baseline: none. Writers claim zero payment resilience result in this plan. |

### RES-08 Mail and notification provider outage

| Element | Entry |
|---|---|
| Injection shape | A15 simulates a provider outage or stall on one or more notification channels (email, SMS, push, webhook) during a stated dispatch workload in staging. A15 records channel identities, outage start and end timestamps, notifications per second per channel in the fixture, and provider rate limit values from PW-17 in the performance plan, each Unknown at issue past fixture values a tester records at run time. |
| Artifact and rung | The notification dispatch path and dispatch log, at rung T (staging) with provider sandbox endpoints. Handset and inbox delivery sit outside the artifact boundary per QAS-07 in ARCH-QAS. |
| Safety limit | Single-fault limit per channel per run at issue. A15 records backlog depth per channel per bucket during the outage. |
| Evidence duty | A15 records dispatch attempts per channel per bucket with creation timestamps, handoff timestamps or failure timestamps, failure counts per channel, retry counts per attempt, and backlog depth per bucket. Dispatch latency p50 and p95 per channel report from the performance plan PERF-08 measures in the companion performance document. |
| Recovery verification | A15 records backlog recovery counts after provider restore: queued count at restore, dispatched count, failed count, and duplicate dispatch count per notification identity. Section 5 states the notification reconciliation duty. |
| Target status | Retry rule values and backlog recovery bound Unknown per QAS-07 in ARCH-QAS. Channel dispatch targets stand as Proposed source figures in the performance plan (email 30 seconds, SMS 60 seconds, push 10 seconds, webhook 30 seconds, boundary notification record creation to provider handoff acknowledgement per NFR-112). Approver needed: Product Owner with A15 and A14. Measured baseline: none. |

### RES-09 Clock skew injection

| Element | Entry |
|---|---|
| Injection shape | A15 applies a stated clock offset to a device controller clock, a gateway clock, or a service clock in the test layout, in timestamp buckets with skew value, skew start timestamp, and skew end timestamp per bucket. Skew magnitude values read Unknown at issue; A15 records each applied magnitude in the run record. A10 approves each rung H skew step set per CD-04. |
| Artifact and rung | Timestamp-producing parts in scope per run: device controller, gateway, validation service, audit log writer, and export job clock, at rung S for fleet timestamp shapes, rung T for service clocks, and rung H sample runs for recorded model and firmware controllers. |
| Safety limit | Single-part skew per run at issue. A15 records the unskewed reference clock identity per part in the run record. |
| Evidence duty | A15 records per step: applied skew magnitude, affected timestamps per record class (credential presentation, revocation record, invalidation effective, command issue, command expiry observation, audit commit, audit durable), clock divergence counts past a recorded observation line, and expiry accept and reject counts per credential and command class. |
| Recovery verification | A15 reconciles timestamp order per correlation identity after skew removal, with out-of-order event counts, and records each record class with a divergence count. A9 records a remediation note for an expiry accept observation on an expired credential or command before a rerun counts. |
| Target status | Clock skew tolerance per part Unknown. Approver needed: A15 with A9 and A10 input, in the Phase 13 register in Section 6. KPI-06 and KPI-14 counting rules in KPI-BA assume timestamp integrity for revocation and availability minutes; a skew run reports divergence counts with zero tolerance verdict at issue. Measured baseline: none. |

### RES-10 Backup restore game-day

| Element | Entry |
|---|---|
| Injection shape | The Operations Lead role declares a game-day window in an isolated restore environment. A15 restores a named backup set or tenant export bundle into the isolated environment with a test tenant identity, per DATA-MIGRATION Section 4.2 step duties in Section 5 of this plan. A15 records backup identity, backup timestamp, restore start timestamp, restored-service-available timestamp, and data volume per class. |
| Artifact and rung | The backup set, backup manifest, storage layer, and restored data records in the isolated restore environment, apart from production stores. Production tenant identities stay out of the test scope. |
| Safety limit | Scope limit in Section 3 and CD-05 window approval. A15 holds the restored tenant scope offline to tenant users pending Section 5 checks. |
| Evidence duty | A15 records duration per the RTO boundary in Section 6 (failure declaration timestamp to restored service available for validation checks), loss interval calculation per the RPO boundary in Section 6 (last durable backup or log timestamp to the failure point), row counts per class against the backup manifest, tenant isolation negative results per Section 5, and custody chain continuity results per Section 5. |
| Recovery verification | Section 5 states the full restore-to-isolated-tenant drill, the re-delete duty, and custody reconciliation duties. A failed negative test blocks a production restore for the same backup class until A9 records a remediation, per DATA-MIGRATION Section 4.2. |
| Target status | Governing RTO and RPO values Unknown for Phase 13 approval in Section 6. Source Proposed figures with boundaries: RTO under 4 hours, RPO under 5 minutes, daily backup cadence, per NFR-114 and TR-17 to TR-19 in NFR-CAT, with C-04 and mechanism-gap flags in Section 6. Measured baseline: none. |

### RES-11 Revoke-propagation failure

| Element | Entry |
|---|---|
| Injection shape | A15 writes a revocation record for a credential with live sessions and a device-side copy, with the propagation path disrupted per step (validation service session state lag, device disconnect, gateway partition). A15 records revocation record timestamp, invalidation effective timestamp per platform leg, disconnect start and end timestamps per device leg, and reconnect timestamp per device. |
| Artifact and rung | The credential record, validation service session state, and device credential cache, at rung T (staging) for the platform leg and rung H sample runs for the device leg per recorded model and firmware. |
| Safety limit | Single-fault limit in Section 3. A15 tests each disrupted path step in a separate run at issue. |
| Evidence duty | A15 records per credential: presentation outcomes before the effective timestamp and after the effective timestamp with grant and deny counts, session termination observations, device leg first invalidation observation timestamp after reconnect, and queued confirmation records per device. Platform leg elapsed time reports per KPI-06 counting in Section 5, with median and p95 per cohort window in production reporting. |
| Recovery verification | A15 reconciles each credential after path restore: revoked state in the primary record, session state invalid, device cache state observed, and zero grant observations after the effective timestamp in the resumed window. A presentation grant after the effective timestamp triggers the abort condition in Section 3 and a remediation record from the credential service owner role before a rerun counts. |
| Target status | Platform leg target Unknown per KPI-06, NFR-109, and TR-29 in NFR-CAT. Device leg target, cache validity window, and queued-confirmation rule Unknown per QAS-02 and TRADE-01 in ARCH-QAS. Approver needed: Compliance Officer function with Product Owner approval. Measured baseline: none. |

### RES-12 Audit write interruption and restart

| Element | Entry |
|---|---|
| Injection shape | A15 commits a stated set of in-scope mutations with correlation identifiers, then restarts the audit writing service part mid-sequence in staging, then queries the audit log after restart. Mutation scope and expected-event rule values read Unknown at issue per QAS-10 in ARCH-QAS; A9 records the fixture scope and expected-event set version in the run record. |
| Artifact and rung | The audit record and audit log, at rung T (staging). Production counts use the audit log to be, status Unknown. |
| Safety limit | Single-fault limit in Section 3. A15 records mutation commit timestamps and restart timestamps per step. |
| Evidence duty | A15 records mutation count, audit record count, matched count, and missing count per window, with a reconciliation run matching the mutation log against the audit log by correlation identifier before and after the restart step. Audit search latency reports under the performance plan PERF-09 companion entry. |
| Recovery verification | A15 records post-restart queryability per audit record class, append-only custody event checks per INV-34 as summarised in QAS-10 in ARCH-QAS, and missing-count lines per correlation identifier in the run report. |
| Target status | Completeness rate target Unknown with denominator Unknown per KPI-10 in KPI-BA, NFR-113, and TR-32 in NFR-CAT. Approver needed: A9 with Compliance Officer approval. Measured baseline: none. Writers report matched and missing counts with zero completeness verdict at issue. |

## 5. Recovery verification duties

Writers state recovery verification as duties with named actors. Each duty names the record a tester produces after an injection in Section 4.

**Restore-to-isolated-tenant drill (DATA-MIGRATION Section 4.2).** A15 runs four steps in an isolated environment apart from production stores:

1. Restore step: A15 restores a backup set or a tenant export bundle into the isolated environment with a test tenant identity. Production tenant identities stay out of the test scope.
2. Isolation step: A15 runs a tenant isolation negative test. A query under the test tenant identity returns zero production tenant records, and a query under a foreign test identity returns zero test tenant records. A15 records query identities, result counts, and timestamps per check.
3. Count step: A15 runs a count reconciliation per data class against the backup manifest or bundle manifest, with count deltas per class in the drill record.
4. Record step: A15 records duration, row counts, and test result per class. A failed negative test blocks a production restore for the same backup class until A9 records a remediation.

A custody chain restore test adds a chain continuity check on restored chains: A15 records event count and append order per chain against the source manifest.

**Re-delete duty after restore (DATA-MIGRATION Section 4.3, DATA-RETENTION CONF-04).** A15 carries four steps for a restore with a deleted-tenant scope:

1. Registry check: Before a production restore, the restore operator checks the deletion proof registry for tenant identities with a completed deletion after the backup timestamp, and records the registry query result in the drill record.
2. Exclusion or re-application: A restore scope covering a deleted tenant excludes that tenant identity, or the operator reapplies the deletion job to the restored tenant scope after the restore and records a new deletion proof.
3. Offline hold: A restored tenant scope with a pending re-delete job stays offline to tenant users until the re-delete proof records.
4. Disposition review: A13 records a disposition per data class for a restore record covering a deleted tenant, under DATA-RETENTION rules cited in words through Section 2 of this plan.

A restore with a reintroduced deleted or anonymized record returns the record to the disposal queue at restore time per DATA-RETENTION CONF-04. The restored record serves zero read path before re-deletion or re-anonymization completes. A credential record from a backup configures zero credential reactivation: a revoked credential stays revoked after restore per RES-11 state checks.

**Custody reconciliation after partition (RES-05, RES-06).** A15 reconciles door and custody steps after partition or power restore with these counts per scenario window: actuations per correlation identity, expired-command rejections, duplicate acknowledgements reconciled, steps held on a missing door state report, and custody advances with an observed door state source per advance. A15 records the hardware restore report identity and inspection record identity per held step. Custody advances on observed door state from the device; zero custody advance rides on command issue or acknowledgement alone.

**Queue and telemetry reconciliation after partition or broker outage (RES-03, RES-05).** A15 records accepted count during the fault window, recovered count after replay, lost count, and duplicate count per queue, with queue acceptance timestamp to replay acknowledgement timestamp elapsed time per record class in companion lines. Writers reference NFR-111 counting rules in NFR-CAT for each count line.

**Revocation reconciliation after partition (RES-05, RES-11).** A15 records per credential: revocation record timestamp, invalidation effective timestamp, reconnect timestamp, first invalidation observation timestamp, and grant and deny counts per presentation window. Platform leg cohort reporting follows KPI-06 in KPI-BA: median and p95 elapsed time with revocation count per calendar-month cohort.

**Notification reconciliation after provider restore (RES-07, RES-08).** A15 records per channel and per payment reference class: queued count at restore, dispatched or confirmed count after restore, failed count, duplicate count per correlation identity, and oldest queued record age at restore. Writers set zero backlog recovery bound at issue in Section 6.

**Audit reconciliation after restart (RES-12).** A15 records mutation count, audit record count, matched count, and missing count per window, with a correlation identifier match run before and after the restart step.

## 6. RTO and RPO Unknown register with Phase 13 owners

Writers record each governing recovery value as Unknown at issue. Phase 13 operations work owns each value with the approver roles in the table. Writers quote source Proposed figures in the table with boundaries and flags from NFR-CAT, DATA-MIGRATION Section 4.1, and ARCH-QAS QAS-08 and QAS-09. Writers approve zero governing value in this plan.

| Register ID | Value | Source Proposed figure and boundary | Governing value at issue | Phase 13 owner and approver |
|---|---|---|---|---|
| REC-01 | Recovery time objective (RTO) per restore exercise | Proposed source figure: under 4 hours. Boundary: failure declaration timestamp to restored service available for validation checks. Source: NFR-114 and TR-18 in NFR-CAT, QAS-08 in ARCH-QAS | Unknown | Phase 13 operations gate owner: Operations Lead role, with A15 and A16 input per DATA-MIGRATION Section 4.1; Product Owner approval |
| REC-02 | Recovery point objective (RPO) data loss interval | Proposed source figure: under 5 minutes. Boundary: last durable backup or log timestamp to the failure point, expressed as a data loss interval. Source: NFR-114 and TR-19 in NFR-CAT, with C-04 flagging the figure under a Failover title (NFR-023) | Unknown | Phase 13 operations gate owner: Operations Lead role, with A15 and A16 input; Product Owner approval; C-04 governing metric decision with the Operations Lead role |
| REC-03 | Backup cadence and recovery mechanism supporting REC-02 | Proposed source figure: daily backup cadence. Source: NFR-114 and TR-17 in NFR-CAT. Mechanism gap: a daily cadence allows a loss interval up to 24 hours absent log shipping or replication, per NFR-CAT and QAS-08 in ARCH-QAS. DATA-MIGRATION Section 4.1 proposes PostgreSQL point-in-time recovery (PITR) with tooling, window, and encryption values Unknown | Unknown for cadence governing value and mechanism values | Phase 13 operations gate owner: Operations Lead role with A9 for mechanism values; A13 with A16 for tooling, window, encryption, and expiry values per DATA-MIGRATION Section 6 |
| REC-04 | Restore drill cadence past the daily backup cadence | Source: NFR-114 drill window per exercise, cadence past daily backup Unknown in NFR-CAT | Unknown | Phase 13 operations gate owner: Operations Lead role with A15 input |
| REC-05 | Data durability percentage and counting unit | Proposed source figure: 99.999999999 percent. Counting unit Unknown: record-years, object-years, or byte-years each give a different denominator. Source: NFR-116 and TR-16 in NFR-CAT | Unknown for counting unit and window | Phase 13 owner: A9-data-multitenancy-architect with Product Owner approval |
| REC-06 | Service availability boundary, exclusions, and monitoring source | Proposed source figure: 99.9 percent available service minutes per calendar month. Boundary: available minutes divided by total service minutes per KPI-14 in KPI-BA. Source: NFR-110 and TR-15 in NFR-CAT, QAS-09 in ARCH-QAS | Unknown for boundary, exclusion list, and monitoring source | Phase 13 owner: Operations Lead role with Product Owner approval. Writers keep the uptime figure unapproved until a measurement model with a stated boundary and an accountable operating owner exist in tracked evidence |
| REC-07 | Offline queue loss bound, retention duration, and duplicate bound | Source: NFR-111 and TR-30 in NFR-CAT, QAS-04 in ARCH-QAS. Counting rule complete in NFR-CAT; bounds carry zero recorded decision at issue | Unknown | Phase 13 owner: A15-performance-sre-engineer with A9 and the hardware owner role |
| REC-08 | Notification and payment retry counts, retry delays, and backlog recovery bounds | Source: NFR-112 in NFR-CAT, QAS-07 in ARCH-QAS. Retry rule value Unknown at issue per QAS-07 | Unknown | Phase 13 owner: Product Owner with A15 and A14; A9 input for payment reference reconciliation in RES-07 |
| REC-09 | Clock skew tolerance per timestamp-producing part | Source: QAS-02, QAS-06, and QAS-10 timestamp legs in ARCH-QAS, KPI-06 and KPI-14 counting in KPI-BA. Zero tolerance value in source rows at issue | Unknown | Phase 13 owner: A15-performance-sre-engineer with A9 and A10 input |
| REC-10 | Cache loss tolerance, eviction bound, and re-warm duration bounds | Source: RES-04 entry in this plan, cache surface in NFR-115 in NFR-CAT. Zero tolerance value in source rows at issue | Unknown | Phase 13 owner: A9-data-multitenancy-architect with A15 and A14 |
| REC-11 | Backup rotation, expiry values, and restore re-delete timing values | Source: DATA-MIGRATION Section 4.3 re-delete duty and DATA-RETENTION CONF-04 backup lag context, cited in Section 2. Backup rotation values Unknown in DATA-RETENTION | Unknown past the re-delete duty rule in Section 5 | Phase 13 owner: A9-data-multitenancy-architect with A13 review; A13 with A16 for expiry values per DATA-MIGRATION Section 6 |

## 7. Pass criteria as evidence duties

Writers state each verdict rule as an evidence duty. A14-qa-verification-engineer counts a run as evidence with a complete record. Writers set zero numeric pass value in this section. An approver in Section 6 sets a numeric pass value with a governing target value in Phase 13, and A14 applies the value to reruns after the approval date.

A run record passes evidence review with each field present:

| Field | Duty entry |
|---|---|
| Hardware configuration | A15 names host shape per run and, for rung H runs, manufacturer, model, controller revision, and firmware |
| Named test environment | A15 names the environment instance and rung per entry, with failure domain, broker, cache, database, provider sandbox, and isolated restore identities in scope per run |
| Runtime version and support status | A15 names runtime version per service part with support status per C-13: .NET 8 LTS support ended 2026-11-10 and .NET 10 LTS support runs to 2028-11-14, per NFR-CAT and ARCH-QAS |
| Workload | A15 names workload values per run: connected device count, active device count, message rates, request rates, data volume, and tenant fixture counts as separate lines where Section 4 needs each line |
| Data volume | A15 names record counts per store and per data class in fixtures, pre-fault snapshots, and post-recovery snapshots |
| Concurrency | A15 names concurrent connections, sessions, jobs, and in-flight transaction counts at each injection step |
| Duration | A15 names injection start and end timestamps, fault declaration timestamp where Section 6 defines a boundary, recovery observation timestamps, and exercise duration per boundary |
| Warmup method | A15 names warmup duration and warmup workload before a fault step, with warmup samples apart from fault-window samples |
| Percentile method | A15 names percentile definitions per latency measure (p50, p95, p99 where Section 4 states a percentile duty) with sample counts per percentile |
| Sample size | A15 names total sample count per measure, per bucket, and per cohort |
| Result artifact | A15 names the result artifact location for raw counts, gateway and dispatch logs, backup manifests, drill records, reconciliation reports, and query captures in scope for the run |
| Injection record | A15 names injection actor, approver per CD-02 and CD-04, step values, abort checks, and abort timestamp with condition code where an abort fires |
| Reconciliation record | A15 names post-recovery counts per Section 5 duty in scope, with delta lines against pre-fault snapshots and manifest counts |

A record with a missing field counts as incomplete evidence. A14 records each missing field in the review note and withholds an evidence verdict for the run. A complete record supports a verdict from the approver role in Section 6 with a governing value in place; a complete record at issue supports an evidence completeness verdict from A14 and zero recovery pass verdict, since governing RTO, RPO, loss, retry, skew, and cache values read Unknown in Section 6.

Writers propose one additional verdict duty for source Proposed figures: A15 reports each exercise duration and loss interval against the REC-01 and REC-02 boundaries in Section 6 as observed values with sample counts, and labels each comparison as a source-figure comparison with Proposed status in the run report. A source-figure comparison supports zero Approved pass claim in this plan.

## 8. Contradictions, risks, and open decisions

| Item | Effect on this plan | Owner role | Next action |
|---|---|---|---|
| C-04: NFR-023 Failover title carries an RPO metric, paired with NFR-022 Disaster recovery carrying an RTO metric | RES-02 and RES-10 measure loss interval and restore duration under mismatched titles, and acceptance language inherits the mismatch | Operations Lead role | Record the governing metric for failover and align NFR-022 and NFR-023 wording in Phase 13 |
| C-13: .NET 8 LTS support ended 2026-11-10; freeze date 2026-12-15 sits past support end; .NET 10 LTS support runs to 2028-11-14 | Each run record on .NET 8 carries an unsupported runtime field, and A14 fails review for each such record | Product Owner with A15 | Record a decision adopting .NET 10 or a funded support extension before implementation and before the environment freeze for RES runs |
| Daily backup cadence against a 5 minute RPO source figure (REC-03) | RES-10 drills at a daily cadence carry a loss interval up to 24 hours absent a named mechanism | Operations Lead role with A9 | Name the recovery mechanism in the Phase 13 operations record, or revise one figure by decision record |
| Deployment mode Unknown (DEC-RACI-02) | RES-01 zone-loss shape and RES-02 staging layout stay undecided at issue, and REC-06 boundary work waits for the mode | Executive Sponsor accountable role, System Architect responsible role | Record the mode in an architecture decision record |
| Offline credential ruling Unknown (TRADE-01 fail-closed Proposed default) | RES-05 and RES-11 device legs carry zero cache validity and queued-confirmation values | Compliance Officer function with A12 review | Record the offline limit, cache validity window, and queued-confirmation rule |
| Door command expiry duration Unknown per device profile (QAS-06) | RES-06 reports counts with zero timeout pass line | A10 through the device profile record | Record expiry durations per model and firmware version |
| Expected audit event denominator Unknown (KPI-10) | RES-12 reports matched and missing counts with zero completeness rate | A9 with Compliance Officer | Define expected events per actor action in the business rules record |
| Provider contract identities Unknown for payment and notification partners (RES-07, RES-08) | Sandbox endpoint and error shape values ride in run records at run time, with zero contract evidence at issue | Product Owner with A15 | Record provider endpoint identities, rate limits, and error shapes in contract records |
| Cache topology and eviction policy Unknown (RES-04) | Eviction pressure step values ride in run records at run time, with zero topology evidence at issue | A9 with A15 | Record cache topology and eviction policy values in the environment record |
| Service boundary and operating owner Unknown for availability (REC-06) | RES-01 minute counts vary with boundary choice, and writers approve zero uptime value in this plan | Operations Lead role with Product Owner; Phase 13 operations record | Phase 13 record states boundary, exclusions, monitoring source, and operating owner before first reporting |

## 9. Traceability and status note

Writers trace RES-01 to QAS-09 in ARCH-QAS, NFR-110 in NFR-CAT, and KPI-14 in KPI-BA. Writers trace RES-02 and RES-10 to QAS-08 in ARCH-QAS, NFR-114 in NFR-CAT, and DATA-MIGRATION Sections 4.1 to 4.4 in words. Writers trace RES-03 to QAS-03 in ARCH-QAS and NFR-105 in NFR-CAT. Writers trace RES-04 to the cache surface in NFR-115 in NFR-CAT. Writers trace RES-05 to QAS-04 and QAS-06 in ARCH-QAS and NFR-111 in NFR-CAT. Writers trace RES-06 to QAS-04 and QAS-06 in ARCH-QAS. Writers trace RES-07 to the billing partner scope in this plan with provider values Unknown. Writers trace RES-08 to QAS-07 in ARCH-QAS and NFR-112 in NFR-CAT. Writers trace RES-09 to QAS-02, QAS-06, and QAS-10 in ARCH-QAS with KPI-06 and KPI-14 counting rules in KPI-BA. Writers trace RES-11 to QAS-02 in ARCH-QAS, KPI-06 in KPI-BA, and NFR-109 in NFR-CAT. Writers trace RES-12 to QAS-10 in ARCH-QAS, NFR-113 in NFR-CAT, and KPI-10 in KPI-BA. Writers trace Section 5 restore steps to DATA-MIGRATION Sections 4.2 and 4.3 and re-delete context to DATA-RETENTION CONF-04, each cited in words in Section 2. Writers trace Section 6 register rows REC-01 to REC-11 to NFR-CAT TR-16 to TR-19 and TR-30 to TR-32 rows, DATA-MIGRATION Sections 4.1 and 6, and ARCH-QAS Sections 4 and 6.

Approval record: none. Approver for recovery values: per Section 6 register rows at the Phase 13 operations gate. Date: 2026-12-15. Writers mark each governing recovery value Unknown in Section 6 and quote each source figure as a Proposed source figure with a boundary. Measured baseline: none. Writers claim an approved or achieved value for zero targets, zero injections, and zero drills.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A15-performance-sre-engineer | Initial Phase 12 draft: RES-01 to RES-12 injection catalogue, CD-01 to CD-07 chaos duties with production chaos Proposed bar, Section 5 recovery verification duties, REC-01 to REC-11 Unknown register with Phase 13 owners, and Section 7 evidence-duty pass criteria | Pending A9, A14, and A0 review |
