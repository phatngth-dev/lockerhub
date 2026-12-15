---
id: ARCH-QAS
title: LockSys Quality Attribute Scenarios and Trade-off Records
status: draft
owner: A15-performance-sre-engineer
reviewers:
  - A5-enterprise-system-architect
  - A14-qa-verification-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Quality Attribute Scenarios and Trade-off Records (ARCH-QAS)

Owner: A15-performance-sre-engineer, with architecture input from A5-enterprise-system-architect. Reviewers: A5-enterprise-system-architect, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim Approved status for zero response measures in this document and claim an achieved result for zero scenarios. The tracked repository holds zero product implementation evidence at the baseline commit named in the front matter.

## 1. Purpose and scope

A15-performance-sre-engineer owns this document for Phase 06 activity 8, with A5-enterprise-system-architect input on scenario fit to the architecture description. A14-qa-verification-engineer reviews evidence methods. Readers use this document to test architecture proposals against named quality outcomes, to route each response measure to a decision owner, and to record the trade-offs a proposal accepts.

Scope in: ten quality attribute scenarios QAS-01 to QAS-10 in the six-part standard form (source, stimulus, artifact, environment, response, response measure); five trade-off records TRADE-01 to TRADE-05; and the open decisions that block scenario evidence. Scope out: mechanism design, test procedure writing, and target approval. Sibling Phase 06 documents own mechanism design. The test plan owns procedures.

Writers restated source material in standalone form. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources in words in Section 2 and carry no archive path in this document. Writers link no sibling Phase 06 file from this document until the phase gate confirms sibling paths; Section 3 records the checker note for parallel writers.

## 2. Sources in words

Writers take response measures, workloads, boundaries, and target status from the [nonfunctional requirements catalog](../04-requirements/nonfunctional-requirements.md) (NFR-CAT): measurable rows NFR-101 to NFR-118, target register TR-01 to TR-34, and contradiction flags C-04 and C-13. Writers take the revocation counting rule from KPI-06 and the availability counting rule from KPI-14 in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) (KPI-BA). Writers take the audit completeness denominator status from KPI-10 in the same model. Writers take enforcement layers and invariant statements from INV-01 to INV-35 in the [business invariants catalog](../03-domain/business-invariants.md) (DOM-INV). Writers take approver roles from DEC-RACI-01 to DEC-RACI-13 in the [decision rights and RACI](../00-governance/decision-rights-and-raci.md) (GOV-RACI): deployment mode at DEC-RACI-02, runtime version at DEC-RACI-03, access policy at DEC-RACI-05, and data protection and retention at DEC-RACI-06. Writers take the six-part scenario form from Phase 06 activity 8 in the system architecture prompt pack: writers define quality attribute scenarios and trade-off records for the target architecture.

Phase 04 activity 9 bars writers from asserting source figures such as 200 ms, 10,000 devices, 99.9 percent, and 5 ms row-level security overhead as approved facts. Writers carry each source figure into this document as a Proposed target with a source label, or as Unknown with a definition-completeness note. Section 6 carries the contradiction and open-decision register.

## 3. Reading rules

**Six-part form.** Each scenario row states: source (the actor or condition that raises the stimulus); stimulus (the event or load applied); artifact (the system part under test, with the enforcement layer DOM-INV assigns); environment (the running conditions for the measure); response (the observable behaviour the artifact shows); and response measure (the metric, its boundary, its percentile or counting rule, its window, its exclusions, and its target status).

**Target status.** Writers mark Proposed target where a source row names a threshold, count, cadence, or named standard that a tester can apply. Writers mark Unknown where a source row gives a value with a missing element (workload, counting unit, denominator, duration, or boundary) or gives a property word with no test rule. An Unknown measure carries a definition-completeness note: writers name each missing element and the role that supplies the element. Proposed target carries an approver role. Writers claim approval for zero measures and an achieved result for zero measures.

**Environment.** The named test environment reads Unknown for each test-run measure until Phase 12 names the environment. Each benchmark record names hardware, runtime version with support status, workload, data volume, concurrency, duration, warmup, percentile method, sample size, and result artifact location. Contradiction C-13 applies to each runtime version field: Microsoft support for .NET 8 LTS ended 2026-11-10, the freeze date 2026-12-15 sits past that date, and Microsoft support for .NET 10 LTS runs to 2028-11-14. A benchmark record on an unsupported runtime fails review until DEC-RACI-03 lands a runtime decision. Production measures name the production record system; each record system reads Unknown until a system exists in tracked evidence.

**Percentile.** Writers use p50 for median, p95 for the 95th percentile, and p99 for the 99th percentile. A source bound with no percentile gives writers a decision to record in the test plan; Section 4 flags each open percentile decision in the response measure cell.

**Checker note for parallel writers.** Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling Phase 06 file from this document, so this document adds no transient broken-link risk to the batch. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim. Link checks on sibling files stay transient during the parallel run.

## 4. Quality attribute scenarios

Writers summarise the set in the index table. Each scenario detail table states the six parts. Writers trace each response measure to an NFR-CAT row or a KPI-BA row in the measure cell.

| ID | Scenario | Quality focus | Measure status |
|---|---|---|---|
| QAS-01 | Credential validation latency | Performance | Proposed target; workload Unknown |
| QAS-02 | Credential revocation propagation | Security outcome, reliability | Unknown; device leg definition-incomplete |
| QAS-03 | Device connection surge and reconnect storm | Capacity, performance | Proposed target count; workload and latency bound Unknown |
| QAS-04 | Offline queue replay | Reliability | Unknown; loss, retention, and duplicate bounds open |
| QAS-05 | Tenant isolation breach attempt | Security outcome, data | Proposed target; suite scope approval open |
| QAS-06 | Door command timeout and late delivery | Reliability, performance | Unknown; expiry duration open per device profile |
| QAS-07 | Notification provider outage | Performance, reliability | Proposed targets per channel; outage bounds Unknown |
| QAS-08 | Backup restore | Reliability | Proposed targets; recovery mechanism decision open |
| QAS-09 | Deployment-mode failure (availability zone loss) | Reliability | Proposed target; service boundary and exclusions Unknown |
| QAS-10 | Audit write durability | Data, reliability | Unknown; expected-event denominator open |

### QAS-01 Credential validation latency

| Part | Entry |
|---|---|
| Source | A holder presenting a PIN, QR, or RFID credential at a validation point. |
| Stimulus | A validation request arrives at steady-state workload W-101. W-101 values read Unknown: validations per second, credential mix, and credential record volume. |
| Artifact | The credential validation service in the access and credentials record (MOD-04). INV-18, INV-19, and INV-20 assign enforcement to domain code. |
| Environment | Named test environment Unknown until Phase 12. Production counts use the access record system to be, status Unknown. Runtime version and support status ride in each benchmark record per C-13. |
| Response | The service returns a grant or deny decision for the presentation. |
| Response measure | Proposed target: p95 latency under 200 ms. Boundary: request receipt timestamp at the validation service to decision timestamp at the same service. Device time and network transit sit outside the boundary. Window: benchmark run; duration, warmup, and sample size read Unknown until the Phase 12 test plan states values. Exclusions: pre-request queue time outside the service boundary reports apart. Source: NFR-101 and TR-03. Approver needed: Product Owner with A15 and A14. Definition completeness: boundary and percentile complete; workload W-101 incomplete, and a run with Unknown workload supports no evidence claim. |

### QAS-02 Credential revocation propagation

| Part | Entry |
|---|---|
| Source | An authorised actor recording a credential revocation. The Compliance Officer function (A13) owns the revocation rule set. |
| Stimulus | A revocation record is written for a credential with live sessions and possible device-side copies. |
| Artifact | The credential record, the validation service session state, and any device credential cache. INV-19 assigns primary enforcement to domain code, with database constraint and device firmware as supporting layers. INV-21 assigns the offline rule to domain code with device firmware support. |
| Environment | Production cohort per calendar month. Test runs use the named test environment Unknown until Phase 12. |
| Response | The platform record invalidates the credential, active sessions for the credential terminate, and the revocation logs actor and time (INV-19). The same credential carries no reactivation path. A device past platform reach follows the offline rule in INV-21, which reads fail-closed in the Proposed default. |
| Response measure | Target value Unknown. Measure: elapsed time from revocation record timestamp to invalidation effective timestamp per credential, reported as median (p50) and p95 with the revocation count for the calendar-month cohort opened in the month. Source: KPI-06 in KPI-BA, NFR-109, and TR-29. Approver needed: Compliance Officer with Product Owner approval. Definition completeness: platform leg complete (counting unit, boundary, percentiles, window all named); device propagation leg incomplete: cache validity window and queued-confirmation rule read Unknown in INV-21, so propagation time to a disconnected device carries no measure definition at issue. |

### QAS-03 Device connection surge and reconnect storm

| Part | Entry |
|---|---|
| Source | The registered device fleet: controllers reconnecting after a network outage, or a facility fleet connecting at start of service. |
| Stimulus | Concurrent connected devices surge toward the source count. Workload W-105 values read Unknown: messages per device per second, payload size, reconnect rate, and session state volume. |
| Artifact | The MQTT ingestion path and device gateway. NFR-105 assigns the measure to the ingestion boundary; gateway receipt to durable store per message. |
| Environment | Named test environment Unknown until Phase 12. Each run record names device count, broker configuration, and runtime version with support status. |
| Response | The gateway accepts connections and telemetry, sustains ingestion, and records dropped messages and reconnect counts. |
| Response measure | Proposed target: 10,000 or more concurrent devices sustained over the run window. Source: NFR-105, TR-02 and TR-13 (the NFR-016 device row). Companion measures report accepted messages per second, dropped message count, and ingestion latency p50 and p95 over the window; the source row gives a device count with no latency bound, so the ingestion latency bound reads Unknown. Window: sustained load run; duration reads Unknown until the test plan states a value. Exclusions: none recorded in source. Approver needed: Product Owner with A15 and A14, including workload values W-105. Definition completeness: count complete as a Proposed target; workload incomplete, and a count with Unknown workload supports no evidence claim. NFR-107 adds a companion Proposed target of 500 or more simultaneous realtime connections per tenant, with message rate per connection Unknown. Contradiction C-04 applies: the device count cites the duplicate ID NFR-016, so test plans cite the device row in words. |

### QAS-04 Offline queue replay

| Part | Entry |
|---|---|
| Source | A gateway or device queue holding commands and events during a disconnect. Exception classes EX-01 (offline device) and EX-07 (power or network loss) in DOM-INV frame the stimulus. |
| Stimulus | Network disconnect, then restart or power interruption, then reconnect. Workload W-111 values read Unknown: queue depth, disconnect duration, interruption points, and power loss points. |
| Artifact | The offline queue at gateway or device. INV-21 (offline credential rule, fail-closed default), INV-24 (reconcile in-flight steps from the hardware restore report after power or network restore), and INV-25 (single effect per correlation identity) govern the artifact. |
| Environment | Named test environment Unknown until Phase 12. Hardware-in-loop runs name manufacturer, model, controller revision, and firmware in the hardware record. |
| Response | Each accepted record persists across restart and interruption, replays on reconnect, and duplicate detection reconciles each replay against its correlation identity. Door steps stay open until the hardware restore report plus an inspection record confirms state (INV-24). |
| Response measure | Target value Unknown. Measure: accepted count, recovered count, lost count, and duplicate count per scenario, with elapsed time from queue acceptance timestamp to replay acknowledgement timestamp per record. Window: scenario window; disconnect duration and restart points read Unknown until the test plan states values. Source: NFR-111 and TR-30. Approver needed: A15 with A9 and the hardware owner role. Definition completeness: counting rule complete; loss bound, retention duration, and duplicate bound incomplete (no recorded decision at issue), so a replay run can report counts and support no pass or fail verdict on loss. |

### QAS-05 Tenant isolation breach attempt

| Part | Entry |
|---|---|
| Source | An actor holding Tenant B context: a malicious client, a misconfigured integration, or a support session with the wrong tenant scope. |
| Stimulus | Cross-tenant read, write, export, telemetry access, background job access, cache access, queue access, webhook delivery, backup access, and support access attempts against Tenant A data. |
| Artifact | Every tenant-scoped record surface: facility, assignment, reservation, credential, door command, the five custody records, billing, audit log, export, cache, message topics, logs, and backup sets. INV-01 to INV-04 assign primary enforcement to database constraint, with domain code support (INV-04 also lists operational policy). |
| Environment | Named test environment Unknown until Phase 12. Each run record names tenant fixture counts, data volume, and suite version identifier. |
| Response | Each attempt fails, zero Tenant A data returns, and a security log entry names both tenant identities and the actor (INV-01 to INV-04). |
| Response measure | Proposed target: 100 percent of cases in the approved suite return deny with zero cross-tenant data returned. Counting rule: pass count, total case count, and defect count per surface; a count rate replaces a time percentile for this scenario. Window: per suite version and per release candidate run. Exclusions: none; a case outside the approved suite scope reports as a coverage gap, with the gap count stated in the run record. Source: NFR-115 and TR-33. Approver needed: A9 with A14. Definition completeness: measure complete given an approved suite; suite scope approval sits with A9 and execution records sit with A14, both pending at issue. Row-level security evidence counts as one surface in the suite; the 5 ms overhead claim sits in TRADE-02 with zero benchmark evidence at issue. |

### QAS-06 Door command timeout and late delivery

| Part | Entry |
|---|---|
| Source | The platform issuing a door command, and the vendor controller receiving the command after a delay. Exception class EX-05 (duplicate or stale command) in DOM-INV frames the stimulus. |
| Stimulus | A command arrives after its expiry time, a duplicate acknowledgement returns, or device acknowledgement stalls past the command window. |
| Artifact | The door command record and the controller door actuator. INV-25 assigns correlation identity and single-effect enforcement to domain code. INV-26 assigns expired-command rejection to device firmware or vendor controller as primary layer. INV-24 assigns observed door state recording to device firmware as primary layer. |
| Environment | Hardware-in-loop per exact model and firmware version. Per-model reporting capability and expiry duration read Unknown until the device profile record states values (INV-24, INV-26). Named test environment Unknown until Phase 12. |
| Response | The controller refuses actuation on an expired command. One correlation identity causes at most one actuation and at most one business effect; a duplicate acknowledgement reconciles to the single recorded effect (INV-25). Custody advances only on observed door state from the device (INV-24); a sent command and an acknowledgement carry no custody effect. A door fault or jam holds the step and blocks a second command to the same door. |
| Response measure | Target value Unknown. Measure counts: actuations per correlation identity, expired-command rejections, duplicate acknowledgements reconciled, and steps held on missing door-state reports, per scenario window. Boundary: command issue timestamp at the platform to observed door state report timestamp at the controller. Source: INV-24, INV-25, INV-26 in DOM-INV. No NFR-CAT row gives a door command latency or timeout bound. Approver needed: A10 through the device profile record, with A15 and A14. Definition completeness: single-effect rule complete; timeout duration, acknowledgement window, and jam-hold duration incomplete (expiry duration reads Unknown per device profile in INV-26), so the scenario reports counts and support no pass or fail verdict on timeout duration. |

### QAS-07 Notification provider outage

| Part | Entry |
|---|---|
| Source | The notification service dispatching email, SMS, push, and webhook notifications. The stimulus actor is a provider outage or provider-side stall on one or more channels. |
| Stimulus | Provider handoff fails or stalls during dispatch load W-112. W-112 values read Unknown: notifications per second per channel and provider rate limits. |
| Artifact | The notification dispatch path and dispatch log. Handset and inbox delivery sit outside the artifact boundary. |
| Environment | Named test environment Unknown until Phase 12 for test runs. Provider endpoints read Unknown until contract records exist. Production reporting uses the dispatch log per calendar month cohort. |
| Response | The service records each dispatch attempt with timestamps and failure counts per channel. A retry rule governs outage behaviour; the retry rule value reads Unknown at issue, so the response behaviour under outage carries a recorded gap. |
| Response measure | Proposed targets per channel, record creation to provider handoff acknowledgement: email within 30 seconds, SMS within 60 seconds, push within 10 seconds, webhook within 30 seconds. Report p50 and p95 per channel with notification counts and failure counts per calendar-month cohort. Test window duration reads Unknown until the test plan states a value. In-app delivery carries no source time bound; the in-app bound reads Unknown. Source: NFR-112 and TR-31. Approver needed: Product Owner with A15 and A14. Definition completeness: normal-dispatch boundary and per-channel targets complete as Proposed targets; outage leg incomplete: retry count, retry delay, and backlog recovery bound carry no recorded values, so outage response reports failure counts with no pass line. |

### QAS-08 Backup restore

| Part | Entry |
|---|---|
| Source | An operations actor declaring a data loss event, or a scheduled restore drill. |
| Stimulus | Service failure with data loss up to the last durable backup or log point; restore runs from the named backup set into the test environment. Data set volume and backup age read Unknown until the operations record names the exercise scope. |
| Artifact | The backup set (tenant-scoped per INV-04), the storage layer, and the restored platform data records. |
| Environment | Named test environment Unknown until Phase 12. Each drill record names backup mechanism, data volume, and runtime version with support status. |
| Response | The restored service becomes available for validation checks. Record counts reconcile against the backup point, and tenant isolation checks run after restore (INV-04 governs restore scope crossing tenant boundaries). |
| Response measure | Proposed targets: RTO under 4 hours (boundary: failure declaration timestamp to restored service available for validation), RPO under 5 minutes (boundary: last durable backup or log timestamp to the failure point, expressed as a data loss interval), and daily backup cadence. Window: per drill, with exercise duration, loss interval, and validation pass counts reported per drill. Drill cadence past the daily backup cadence reads Unknown. Source: NFR-114, TR-17, TR-18, TR-19. Approver needed: Operations Lead with Product Owner approval. Definition completeness: boundaries complete as Proposed targets; mechanism incomplete: a daily backup cadence allows a loss interval up to 24 hours absent log shipping or replication, so the recovery design must name the mechanism that supports a 5 minute RPO or an approver must revise one figure. Contradiction C-04 applies: the RPO figure sits under the Failover title (NFR-023), and writers preserve the pairing with the flag. |

### QAS-09 Deployment-mode failure (availability zone loss)

| Part | Entry |
|---|---|
| Source | A hosting failure domain: one availability zone in a cloud deployment, or the sole hosting site under a self-hosted deployment. |
| Stimulus | The failure domain fails during a production calendar month. Deployment mode reads Unknown at issue: DEC-RACI-02 assigns the choice to the Executive Sponsor, and contradiction C-06 preserves the cloud-only position against the self-hosted design position. |
| Artifact | The platform service as a whole, inside the service boundary KPI-14 states in the operations record. |
| Environment | Production environment per the deployment-mode decision to be. Runtime version and support status per C-13 ride in each restored-environment record. |
| Response | Remaining capacity serves requests inside the recorded service boundary. The monitoring record accumulates available minutes and unavailable minutes for the month, with exclusion minutes listed apart. |
| Response measure | Proposed target: 99.9 percent available service minutes per calendar month. Boundary: available minutes divided by total service minutes in the window, per KPI-14 in KPI-BA. Exclusions for planned maintenance and dependency failures read Unknown; the operations record states the exclusion list before first reporting. Monitoring source: service monitoring record to be, status Unknown. Source: NFR-110, TR-15, and the KPI-14 charter source target flagged C-12. Approver needed: Operations Lead with Product Owner approval, including boundary and exclusion decisions. Definition completeness: ratio and window complete; service boundary, exclusions, and monitoring source incomplete, and zone-loss response behaviour depends on the deployment-mode decision, so the scenario stays Proposed until DEC-RACI-02 lands and the operations record states the boundary. |

### QAS-10 Audit write durability

| Part | Entry |
|---|---|
| Source | An actor action causing an in-scope data mutation. |
| Stimulus | A mutation commits, then a service restart interrupts the writing process in the test scenario. Mutation scope and the expected-event rule set read Unknown until the business rules record defines expected events per actor action. |
| Artifact | The audit record carrying a correlation identifier. INV-34 assigns append-only custody event enforcement to database constraint as primary layer, with domain code and operational policy support. INV-16 governs the evidence custody chain. |
| Environment | Named test environment Unknown until Phase 12 for test runs. Production counts use the audit log to be, status Unknown. |
| Response | The audit record survives the restart and stays queryable after restart. A reconciliation run matches the mutation log against the audit log by correlation identifier, before and after the restart step. |
| Response measure | Target value Unknown. Measure counts per window: mutation count, audit record count, matched count, and missing count. Boundary: mutation commit timestamp to audit record durable timestamp, defined as queryable after restart in the test scenario. Window: test scenario window at Phase 12 planning, plus calendar month cohort for production reporting per KPI-10. Source: NFR-113, TR-32, KPI-10 in KPI-BA. Approver needed: A9 with Compliance Officer approval. Definition completeness: durability boundary complete; completeness rate incomplete: the expected-event denominator reads Unknown in KPI-10, and the immutability test rule for NFR-013 reads Unknown, so the scenario reports matched and missing counts with no completeness rate and no pass line. |

## 5. Trade-off records

Writers record each trade-off with options, the decision driver, a Proposed leaning, and a revisit trigger. A Proposed leaning states the position writers recommend at issue; the leaning carries no approval. Each record names the Accountable role from GOV-RACI for the governing decision class where a class applies.

### TRADE-01 Latency vs offline safety (fail-closed costs availability)

| Field | Entry |
|---|---|
| Options | (a) Fail-closed: a device past platform reach accepts no credential; door service stops at disconnected sites until reconnect (INV-21 Proposed default). (b) Cached-credential acceptance inside a recorded validity window, with queued confirmation on reconnect. (c) Cached acceptance scoped by door class and risk, with the window and scope set in the offline ruling. |
| Decision driver | Security outcome at QAS-02 and QAS-05 against availability at QAS-09: fail-closed protects revocation effect (INV-19) and door authority, and disconnected sites lose door service for the disconnect duration. KPI-14 availability accounting charges the loss to the service boundary once the boundary lands. |
| Proposed leaning | Writers lean to option (a) as the standing default at issue. INV-21 already states the fail-closed default and assigns the ruling to the Compliance Officer (A13 function) with A12 review. Options (b) and (c) wait for recorded cache validity and queued-confirmation values. |
| Revisit trigger | The Compliance Officer records an offline limit, cache validity window, or queued-confirmation rule; or production disconnect records show door-service loss at a scale the Operations Lead escalates under DEC-RACI-11 incident review. |

### TRADE-02 RLS isolation vs query overhead (5 ms claim unproven)

| Field | Entry |
|---|---|
| Options | (a) Row-level security as primary isolation enforcement (INV-01 to INV-04 database constraint assignment), with query overhead measured by paired benchmark. (b) Application-layer tenant filtering as primary enforcement, with database constraint rules as backstop. (c) Schema-per-tenant or database-per-tenant separation, with isolation from physical layout and operations cost per tenant. |
| Decision driver | QAS-05 deny outcome (100 percent of suite cases, TR-33) against QAS-01 and dashboard latency budgets. NFR-108 carries a Proposed target of p95 delta under 5 ms per query (TR-08) and records zero benchmark evidence at issue: the 5 ms figure stands as a source claim with benchmark design required. Workload W-108 values (queries per second, data volume per tenant, table mix, index set) read Unknown. |
| Proposed leaning | Writers lean to option (a). DOM-INV assigns database constraint as primary layer for INV-01 to INV-04, and the negative suite in QAS-05 counts row-level security as one covered surface. Writers treat the 5 ms overhead figure as an unproven claim until a paired benchmark with a complete record measures the p95 delta at an approved workload. |
| Revisit trigger | A paired benchmark record (complete per Section 3) reports the p95 delta at approved workload W-108; or the QAS-05 suite finds a surface where row-level security fails to return deny. Approver for the overhead target: A9 with A15 and A14. |

### TRADE-03 Modular monolith simplicity vs extraction readiness

| Field | Entry |
|---|---|
| Options | (a) Modular monolith with recorded module boundaries, dependency rules, and extraction seams at module interfaces. (b) Modular monolith with boundaries recorded after load evidence arrives. (c) Early service extraction per module ahead of load evidence. |
| Decision driver | Operations simplicity and delivery speed at early tenant and device counts (KPI-01, KPI-02 charter horizons) against QAS-03 surge capacity, QAS-09 failure-domain behaviour, and the service boundary definition KPI-14 needs. Extraction shape changes the boundary an availability measure can state. |
| Proposed leaning | Writers lean to option (a). Phase 06 activity 4 assigns module boundaries and dependency rules to the architecture set, and activity 7 lists microservice extraction criteria among the ADR topics. Writers record extraction criteria as decision inputs in this trade-off; criteria values read Unknown until an ADR records values with evidence. |
| Revisit trigger | Benchmark or production cohort evidence crosses a recorded extraction criterion, for example an ingestion or latency Proposed target breach at approved workload in QAS-03 or QAS-01 that module-level scaling fails to close. The Accountable role for deployment shape sits at DEC-RACI-02 (Executive Sponsor) for hosting commitments. |

### TRADE-04 Synchronous command path vs device intermittency

| Field | Entry |
|---|---|
| Options | (a) Synchronous command issuance with acknowledgement wait inside a recorded expiry window (INV-25, INV-26). (b) Store-and-forward command queue with replay on reconnect, using QAS-04 queue mechanics for door commands. (c) Hybrid: synchronous issuance inside the recorded window, queued fallback per command class, with single-effect reconciliation on replay (INV-25). |
| Decision driver | Custody correctness under intermittency: INV-24 bars custody advance on command issue or acknowledgement and requires observed door state, so a synchronous wait stalls the custody step on any device stall (EX-01, EX-03, EX-05, EX-07). Expiry duration reads Unknown per device profile (INV-26), so a fixed synchronous window has no recorded value at issue. QAS-06 timeout evidence depends on profile values. |
| Proposed leaning | Writers lean to option (a) for door commands at issue, with store-and-forward reserved for telemetry and queue-class records under QAS-04 mechanics. Door steps reconcile from the hardware restore report after power or network restore (INV-24), and one correlation identity carries at most one effect under every option (INV-25). Writers record the leaning as Proposed; A10 owns the profile values the window needs. |
| Revisit trigger | The device profile record sets expiry durations and acknowledgement windows per model and firmware version (DEC-RACI-07 hardware compatibility); or QAS-06 test evidence shows late or duplicate delivery rates that hold custody steps past a sponsor-set bound. |

### TRADE-05 Retention completeness vs storage cost

| Field | Entry |
|---|---|
| Options | (a) Retain each data class to the vertical schedule maximum once A13 records the schedule, with tiered storage by age. (b) Short default retention per class, with legal hold overrides (INV-31) extending retention per record. (c) Indefinite retention for audit and evidence classes, scheduled retention for telemetry and operational classes. |
| Decision driver | Completeness duties: INV-31 bars disposal of held records, INV-32 blocks deletion absent a schedule entry for the data class, and INV-33 keeps evidence chains exportable until disposal earns authorisation. Cost driver: NFR-118 PB-scale growth (TR-14) with ingest rate, retention days, and replication factor all Unknown, at the 10,000-device scale in QAS-03. |
| Proposed leaning | Writers lean to a hold-first posture at issue: disposal stays blocked for any class with no schedule entry (INV-32 as written), and tiering waits for the A13 schedule plus NFR-118 workload values. Writers claim no storage cost figure; volume reports under NFR-118 supply the cost input. |
| Revisit trigger | A13 records the retention schedule per vertical and data class (DEC-RACI-06, Accountable: Privacy and Compliance Specialist); or monthly volume reports give an ingest rate and retention product that forces a tiering decision with the Product Owner. |

## 6. Contradictions, risks, and open decisions

| Item | Effect on scenarios | Owner role | Next action |
|---|---|---|---|
| C-13: .NET 8 LTS support ended 2026-11-10; freeze date 2026-12-15 sits past support end; .NET 10 LTS support runs to 2028-11-14 | Each benchmark and restored-environment record on .NET 8 runs on an unsupported runtime; vendor support evidence fails review for QAS-01, QAS-03, QAS-08, and QAS-09 | System Architect (DEC-RACI-03), with A5 as Responsible | Record an ADR adopting .NET 10 or a funded support extension before implementation and before the Phase 12 environment freeze |
| C-04: duplicate NFR-016 ID on tenant and device rows | QAS-03 cites one ID for two capacities; test plans cite the device row in words | Product Owner | Record a numbering decision; writers keep both rows as NFR-016 until the decision lands |
| C-04: NFR-023 Failover title carries an RPO metric | QAS-08 measures a loss interval under a failover title; acceptance language inherits the mismatch | Operations Lead | Record the governing metric for failover and align NFR-022 and NFR-023 wording |
| Deployment mode undecided (C-06; DEC-RACI-02) | QAS-09 response behaviour and service boundary stay Proposed until the mode lands | Executive Sponsor (Accountable), System Architect (Responsible) | Record the mode in an ADR in the canonical decision log |
| Daily backup cadence against a 5 minute RPO figure (NFR-021 against NFR-023, NFR-114) | QAS-08 carries a mechanism gap: daily backup allows a 24 hour loss interval | Operations Lead with A9 | Name the recovery mechanism in the operations record, or revise one figure by decision record |
| Workload values Unknown in NFR-101 to NFR-108, NFR-111, NFR-112, NFR-117, and NFR-118 | QAS-01, QAS-03, QAS-04, and QAS-07 measures carry Proposed counts with no evidence path until approvers set rates, mixes, payloads, durations, warmup, and sample sizes | A15 with A14; A9 for data rows | Approver roles set workload values in the Phase 12 test plan |
| Service boundary and exclusions Unknown for availability (NFR-110, KPI-14) | QAS-09 monthly reports stay incomparable across boundary changes | Operations Lead | State boundary, exclusions, and monitoring source in the operations record before first reporting |
| Expected audit event denominator Unknown (NFR-113, KPI-10) | QAS-10 reports counts with no completeness rate | A9 with Compliance Officer | Define expected events per actor action in the business rules record |
| Percentile rule open for NFR-106 and NFR-108 | TRADE-02 pass and fail verdicts depend on the delta percentile choice; writers propose p95 delta measurement in NFR-108 | A9 and A14 for NFR-108 | Record percentile decisions in the test plan and carry the decisions into the target register |
| Offline credential ruling Unknown (INV-21) | TRADE-01 stands on the fail-closed Proposed default; QAS-02 device leg and QAS-04 door authority stay undefined | Compliance Officer (A13 function) with A12 review | Record the offline limit, cache validity window, and queued-confirmation rule |
| Door command expiry duration Unknown per device profile (INV-26) | QAS-06 and TRADE-04 carry counts with no timeout pass line | A10 through the device profile record | Record expiry durations per model and firmware version in the hardware compatibility record (DEC-RACI-07) |
| Retention periods per vertical and data class Unknown (INV-31, INV-32) | TRADE-05 tiering and QAS-10 production retention stay blocked per class | A13 (DEC-RACI-06) | Record the retention schedule per vertical and data class |

## 7. Traceability and status note

Writers trace QAS-01 to NFR-101 and TR-03 in NFR-CAT. Writers trace QAS-02 to KPI-06 in KPI-BA, NFR-109, and TR-29, with INV-19 and INV-21 in DOM-INV. Writers trace QAS-03 to NFR-105, NFR-107, TR-02, and TR-13. Writers trace QAS-04 to NFR-111 and TR-30, with INV-21, INV-24, and INV-25. Writers trace QAS-05 to NFR-115 and TR-33, with INV-01 to INV-04. Writers trace QAS-06 to INV-24, INV-25, and INV-26. Writers trace QAS-07 to NFR-112 and TR-31. Writers trace QAS-08 to NFR-114, TR-17, TR-18, and TR-19, with INV-04. Writers trace QAS-09 to KPI-14 in KPI-BA, NFR-110, and TR-15, with DEC-RACI-02 in GOV-RACI. Writers trace QAS-10 to NFR-113, TR-32, and KPI-10 in KPI-BA, with INV-16 and INV-34. Writers trace TRADE-01 to INV-19 and INV-21, TRADE-02 to INV-01 to INV-04 and NFR-108, TRADE-03 to KPI-01 and KPI-02 horizons in KPI-BA, TRADE-04 to INV-24, INV-25, and INV-26, and TRADE-05 to INV-31, INV-32, INV-33, and NFR-118. Writers trace contradiction flags to C-04 and C-13 in the contradiction log through NFR-CAT, and approver roles to GOV-RACI. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Approval record: none. Approver for response measures: per scenario measure cells and Section 6 rows. Date: 2026-12-15. Writers mark each response measure Proposed target or Unknown. Writers claim an approved or achieved value for zero measures.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A15-performance-sre-engineer | Initial Phase 06 quality attribute scenarios QAS-01 to QAS-10 and trade-off records TRADE-01 to TRADE-05 | Pending A5, A14, and A0 review |
