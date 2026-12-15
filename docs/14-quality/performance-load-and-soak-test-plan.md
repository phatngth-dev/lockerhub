---
id: QA-PERF
title: LockSys Performance, Load, and Soak Test Plan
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

# LockSys Performance, Load, and Soak Test Plan (QA-PERF)

Owner: A15-performance-sre-engineer. Reviewers: A9-data-multitenancy-architect, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim Approved status for zero performance targets in this plan. Writers claim a measured result for zero scenarios. Measured baseline at issue: none. The tracked repository holds zero product implementation evidence at the baseline commit named in the front matter, and this plan records zero benchmark result.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources in words in Section 2 and carry zero archive paths in this document.

## 1. Purpose and scope

A15-performance-sre-engineer owns this plan for Phase 12 activities 5, 6, and 7: testable thresholds with targets apart from baselines and measured results; performance scenarios for active devices against connected sessions, message rates, burst and reconnect behaviour, API concurrency, database query profiles, row-level security overhead, and telemetry ingestion; and SLO and SLI candidates with measurement boundaries. A9-data-multitenancy-architect supplies the data workload inputs in Sections 3 and 6. A14-qa-verification-engineer reviews evidence completeness for each run record.

Scope in: the scenario catalogue PERF-01 to PERF-10 in Section 5; the workload parameter register in Section 3; the row-level security overhead benchmark design in Section 6; the soak duties in Section 7; the SLO and SLI candidate table in Section 8; and the benchmark record duty in Section 9. Scope out: functional test procedure steps, tenant isolation suite design, hardware-in-loop procedure steps, release gate verdicts, and operations runbooks. Sibling Phase 12 documents own those subjects in words at issue, and Phase 13 operations work owns production SLO operation.

Writers propose each numeric figure in this plan as a Proposed target with a source label and a timing boundary, or as Unknown with a named approver. Writers set zero Approved value in this plan. Writers record zero measured value in this plan.

## 2. Sources in words

Writers take latency bounds, counts, counting rules, and target status from the [nonfunctional requirements catalog](../04-requirements/nonfunctional-requirements.md) (NFR-CAT): measurable requirements NFR-101 to NFR-118, target register TR-01 to TR-34, and contradiction flags C-04 and C-13. Writers take scenario shape and trade-off context from the [quality attribute scenarios document](../05-architecture/quality-attribute-scenarios.md) (ARCH-QAS): scenarios QAS-01 to QAS-10 and trade-off records TRADE-01 to TRADE-05. Writers take the revocation counting rule from KPI-06 and the availability counting rule from KPI-14 in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) (KPI-BA). Writers take benchmark record elements from Section 2 of the documentation quality gates: a benchmark record names hardware, environment, workload, data volume, concurrency, duration, warmup, percentiles, sample size, and result artifact. Writers take evidence status meanings from the [evidence and traceability framework](../00-framework/evidence-and-traceability.md).

## 3. Reading rules

**Status and measured baseline.** Writers mark each target Proposed target where a source row names a threshold or count with a boundary, and Unknown where a source row lacks a workload value, a percentile rule, a counting unit, or a test rule. Plan text states the measured baseline as none for each scenario. A14-qa-verification-engineer counts a benchmark result as evidence with a complete record under Section 9. A run with a missing record field supports no evidence claim, and a run at an Unknown workload supports no evidence claim against a Proposed target.

**Benchmark record elements.** Each run record names ten elements: hardware configuration; named test environment with rung per Section 3; workload; data volume; concurrency; duration; warmup method; percentile method; sample size; and result artifact location. Section 9 lists the record fields. Each record also names runtime version with support status per contradiction C-13: Microsoft support for .NET 8 LTS ended 2026-11-10, the freeze date 2026-12-15 sits past that date, and Microsoft support for .NET 10 LTS runs to 2028-11-14. A benchmark record on an unsupported runtime fails review until a decision record adopts .NET 10 or a funded support extension.

**Percentiles.** Writers use p50 for median, p95 for the 95th percentile, and p99 for the 99th percentile. Each latency scenario reports p50 and p95 samples, and reports p99 where Section 5 names a p99 duty. A source bound with no percentile gives writers an open decision: NFR-106 telemetry query latency carries a 5 minute Proposed bound with percentile Unknown, and NFR-108 row-level security overhead carries a 5 ms Proposed bound with a p95 delta measurement proposal. Approvers in Sections 5 and 6 record each percentile decision before a run counts against the bound.

**Timing boundaries and exclusions.** Each scenario in Section 5 states a start timestamp, an end timestamp, and the segments outside the boundary. Writers write device time, network transit, browser render time, sensor capture time, reader match time, handset delivery time, and inbox delivery time outside service boundaries where Section 5 lists each segment. A tester reports each excluded segment in a companion line with device or client timing evidence, and adds zero excluded segment time into a service latency percentile.

**Active devices and connected devices.** Writers separate three counts in each device workload:

- Registered device: one device record in registered status.
- Connected device: one device holding a live connection session at a stated instant, or holding a live session across a stated sustained-load window. Writers count connected devices and connected sessions per window and name the counting instant or window in each record.
- Active device: one registered device with an accepted telemetry record in the reporting window, per the KPI-02 counting unit in KPI-BA (registered status with a telemetry record in the window), and with accepted command or event traffic counted in a companion line where a scenario drives command traffic.

A connected device can sit idle with zero accepted messages in a window. An active device count drives message rate workload. A connected device count drives session, broker, and gateway connection workload. Writers report active device count, connected device count, and accepted message count in each device scenario record as three separate lines. Writers map the Proposed source count of 10,000 or more to concurrent connected devices sustained over the run window, with boundary gateway receipt to durable store per message for companion ingestion measures, per NFR-105 and TR-02. Writers record the active device count at that connected count as Unknown until approvers set workload values in Section 4.

**Environment rungs.** Writers assign each scenario a rung. A rung names a role for the run environment. The named instance at each rung reads Unknown at issue, and each run record names the instance in use.

- Rung mapping (Phase 12 integration): Rung S maps to ENV-2 (simulator) for simulator-only runs and ENV-3 (integration) when platform and simulator run together. Rung T maps to ENV-5 (staging). Rung H maps to ENV-4 (HIL bench). Isolated restore runs map to ENV-3.
- Rung S (simulator): a device simulator or service stimulus generator drives load against the service in a test environment. Rung S supports scale counts and rate shapes with zero physical device evidence.
- Rung T (staging): an integrated staging environment holds the service parts for a scenario together, such as validation service with data store, ingestion gateway with broker, or notification service with a provider sandbox endpoint. Rung T supports service latency, query, ingestion, fan-out, audit, and export measures at approved data volumes.
- Rung H (hardware-in-loop): a physical controller and door hardware bench runs the scenario with named manufacturer, model, controller revision, and firmware in the hardware record. Rung H supports device timing, door state, and power interruption evidence for the exact model and firmware in the record.

A rung S result supports a scale claim at rung S. A rung S result supports zero HIL claim. A rung H result supports a claim for the recorded model and firmware. Writers state the rung beside each scenario verdict line in each run report.

## 4. Workload parameter register: Unknown values

Writers list each workload parameter a tester needs before a run counts as evidence. Each value reads Unknown at issue. Approver roles set each value in the test plan record before a benchmark run counts, and carry each approved value into the run record. Writers propose zero value in this register.

| Parameter ID | Parameter | Applies to | Value at issue | Supplier or approver role |
|---|---|---|---|---|
| PW-01 | Validations per second at steady state | PERF-01 | Unknown | Product Owner with A15 and A14 |
| PW-02 | Credential mix across PIN, QR, and RFID presentations | PERF-01 | Unknown | Product Owner with A15 and A14 |
| PW-03 | Credential record volume in the data set | PERF-01, PERF-02 | Unknown | A9 with A15 |
| PW-04 | Revocation writes per window for cohort backlog shape | PERF-02 | Unknown | Compliance Officer function with Product Owner |
| PW-05 | Concurrent dashboard viewers per tenant and per facility context | PERF-03 | Unknown | Product Owner with A15 and A14 |
| PW-06 | List page size, filter mix, and sort mix for list queries | PERF-03 | Unknown | Product Owner with A15 and A14; A9 for index set |
| PW-07 | Locker inventory count and occupancy data volume past the 1,000 locker dashboard basis | PERF-03, PERF-04 | Unknown past the source basis | A9 with A15 |
| PW-08 | Assignment requests per second with parcel size mix | PERF-04 | Unknown | Product Owner with A15 and A14 |
| PW-09 | Assignment search filter mix and result set size shape | PERF-04 | Unknown | Product Owner with A15 and A14 |
| PW-10 | Active device count at the connected device count under test | PERF-05, PERF-06, PERF-07 | Unknown | Product Owner with A15 and A14 |
| PW-11 | Messages per active device per second, per message class | PERF-05, PERF-06, PERF-07 | Unknown | Product Owner with A15 and A14 |
| PW-12 | Payload size per message class in bytes | PERF-05, PERF-06, PERF-07 | Unknown | A15 with A10 input on device message shape |
| PW-13 | Reconnect attempts per second during a surge or storm burst, with backoff distribution | PERF-05, PERF-06 | Unknown | A15 with A14 |
| PW-14 | Session state volume per connected device | PERF-05, PERF-06 | Unknown | A15 with A9 |
| PW-15 | Simultaneous realtime connections per tenant past the source count, with messages per connection per second | PERF-03 companion, PERF-05 companion | Unknown | Product Owner with A15 and A14 |
| PW-16 | Notifications per second per channel and recipients per notification event (fan-out multiplier) | PERF-08 | Unknown | Product Owner with A15 and A14 |
| PW-17 | Provider rate limits and provider sandbox endpoint identity per channel | PERF-08 | Unknown | Product Owner with A15; contract record owner supplies endpoint facts |
| PW-18 | Audit log volume, retention window in the data set, and audit search query mix | PERF-09 | Unknown | A9 with A15 and A14 |
| PW-19 | Export scope per tenant data volume, class row counts, and media file volume | PERF-10 | Unknown | A9 with A15 |
| PW-20 | Telemetry ingest records per second with stored record volume and retention days | PERF-07, PERF-09 | Unknown | A9 with Product Owner |
| PW-21 | Duration, warmup duration, and sample size per benchmark run | PERF-01 to PERF-10, Section 6, Section 7 | Unknown | A15 with A14 per scenario |
| PW-22 | Database host shape, query plan capture duty set, and tenant fixture counts per data volume step | PERF-03, PERF-04, PERF-09, PERF-10, Section 6 | Unknown | A9 with A15 |

Writers flag PW-10 to PW-14 as the device workload block: source counts name a device count with zero message rate, payload size, reconnect rate, or session volume. A surge run at an approver-set connected count with Unknown message rates supports a connection count claim at rung S and supports zero ingestion rate claim.

## 5. Performance scenario catalogue

Writers summarise the catalogue in the index table. Each scenario detail states the workload definition, the timing boundary with percentile, the environment rung, the evidence artifact duty, and the target status. Writers claim a measured baseline of none for each scenario at issue.

| ID | Scenario | Rung | Target status in short form |
|---|---|---|---|
| PERF-01 | Credential validation latency | T, with S stimulus; H companion for device timing | Proposed target: p95 under 200 ms, service boundary |
| PERF-02 | Credential revocation propagation (KPI-06) | T; H companion for device leg | Unknown target; median and p95 reporting per KPI-06 |
| PERF-03 | Dashboard and list queries | T | Proposed target: dashboard p95 under 2 seconds at the 1,000 locker basis; list query bound Unknown |
| PERF-04 | Assignment search and decision | T | Proposed target: p95 under 500 ms, service boundary |
| PERF-05 | Device connect surge | S for scale; H sample for device timing | Proposed target: 10,000 or more concurrent connected devices sustained |
| PERF-06 | Reconnect storm burst | S; H sample for device timing | Proposed count via PERF-05; burst rate and latency bound Unknown |
| PERF-07 | Telemetry ingestion rate | S and T | Rate target Unknown; device count target Proposed via PERF-05 |
| PERF-08 | Notification fan-out | T with provider sandbox | Proposed targets per channel to provider handoff |
| PERF-09 | Audit search | T | Unknown target |
| PERF-10 | Export generation | T | Unknown target |

### PERF-01 Credential validation latency

| Element | Entry |
|---|---|
| Workload definition | The validation service returns a grant or deny decision for PIN, QR, and RFID credentials at steady-state workload PW-01 to PW-03. Each value reads Unknown in Section 4: validations per second, credential mix, and credential record volume. Companion biometric decisions report apart under NFR-102 with a Proposed p95 bound of 500 ms at the service boundary (validation request receipt to match decision at the service; sensor capture and reader match time outside the boundary). |
| Boundary and percentile | Start: request receipt timestamp at the validation service. End: decision timestamp at the same service. Device time and network transit sit outside the boundary. Report p95 latency as the primary measure, with p50 and p99 companion lines and sample size per Section 9. |
| Environment rung | Rung T (staging) for the service decision measure, with rung S stimulus generation for credential presentations. Rung H companion runs report device presentation time apart for the recorded model and firmware. |
| Evidence artifact duty | A15 records a complete benchmark record per Section 9 with workload PW-01 to PW-03 values, data volume, concurrency, duration, warmup, percentile method, and sample size. A14 counts the record as evidence with each field present. Device timing evidence rides in a companion HIL record with manufacturer, model, controller revision, and firmware fields. |
| Target status | Proposed target: p95 under 200 ms at the service boundary in this entry. Source: NFR-101 and TR-03 in NFR-CAT, and QAS-01 in ARCH-QAS. Approver needed: Product Owner with A15 and A14. Measured baseline: none. |

### PERF-02 Credential revocation propagation (KPI-06)

| Element | Entry |
|---|---|
| Workload definition | Each revocation record measures platform leg elapsed time from revocation record timestamp to invalidation effective timestamp, where the effective point marks the validation service record of the credential as invalid for new validations. Workload PW-04 reads Unknown: revocation writes per window. Device propagation to disconnected devices forms a separate leg with target Unknown: cache validity window and queued-confirmation rule read Unknown in ARCH-QAS QAS-02 and TRADE-01. |
| Boundary and percentile | Boundary per KPI-06 in KPI-BA: revocation record timestamp to invalidation effective timestamp per credential. Writers report median (p50) and p95 elapsed time with the revocation count for the calendar-month cohort opened in the month. Device leg elapsed time reports as a separate companion measure with a stated disconnect duration per test step. |
| Environment rung | Rung T for the platform leg timed tests. Rung H companion tests report the device leg for the recorded model and firmware after a stated disconnect step. Production cohort counts use the access record system to be, status Unknown. |
| Evidence artifact duty | A15 records a cohort report per window with revocation count, median, p95, and cohort window dates, plus timed revocation test records per Section 9 for test runs. Each disconnect step record names disconnect duration, reconnect timestamp, and first invalidation observation timestamp per device leg. |
| Target status | Target value Unknown. Source: KPI-06 target reads Unknown in KPI-BA, NFR-109 and TR-29 in NFR-CAT, and QAS-02 in ARCH-QAS. Approver needed: Compliance Officer function with Product Owner approval. Measured baseline: none. Writers set zero numeric bound for the platform leg and zero numeric bound for the device leg in this plan. |

### PERF-03 Dashboard and list queries

| Element | Entry |
|---|---|
| Workload definition | The dashboard service returns a complete dashboard payload for a facility context at workload PW-05 to PW-07 and PW-22: concurrent dashboard viewers read Unknown past the source basis, locker inventory volume carries a source basis count of 1,000 lockers, and occupancy data volume reads Unknown. List queries run with page size, filter mix, and sort mix PW-06, values Unknown. Companion realtime connections per tenant report under PW-15. |
| Boundary and percentile | Dashboard boundary: authenticated request receipt timestamp at the dashboard service to complete payload dispatch timestamp at the service. Browser render time and network transit sit outside the boundary. Report p95 latency as the primary measure, with p50 and p99 companion lines. List query boundary: query receipt timestamp at the service to result page dispatch timestamp at the service, with the same percentile reporting and a target bound Unknown. |
| Environment rung | Rung T (staging) with data fixtures at the 1,000 locker basis and at approver-set volumes past the basis. Rung S stimulus drives viewer concurrency counts. |
| Evidence artifact duty | A15 records a complete benchmark record per Section 9 per data volume step, with locker count, occupancy volume, viewer concurrency, page and filter mix for list steps, duration, warmup, percentile method, and sample size. A9 supplies tenant fixture counts and per-tenant data volume per PW-22. Browser timing evidence reports apart from service timing. |
| Target status | Proposed target: dashboard p95 under 2 seconds for the 1,000 locker basis at the service boundary in this entry. Source: NFR-104 and TR-01 in NFR-CAT. List query latency bound: Unknown. Approver needed: Product Owner with A15 and A14, including PW-05 to PW-07 values and a list bound decision. Measured baseline: none. |

### PERF-04 Assignment search and decision

| Element | Entry |
|---|---|
| Workload definition | The assignment engine returns a locker assignment decision, with search steps inside the service counted in the decision latency at workload PW-07 to PW-09: assignment requests per second Unknown, locker inventory volume Unknown past the source basis, parcel size mix Unknown, search filter mix Unknown, and result set size shape Unknown. |
| Boundary and percentile | Start: assignment request receipt timestamp at the assignment service. End: assignment decision dispatch timestamp at the service. Report p95 latency as the primary measure, with p50 and p99 companion lines and a search-step breakdown line inside the boundary where instrumentation supplies step timestamps. |
| Environment rung | Rung T (staging) with inventory fixtures per PW-07 and PW-22. Rung S stimulus drives request rates. |
| Evidence artifact duty | A15 records a complete benchmark record per Section 9 with inventory data volume, request rate, filter mix, duration, warmup, percentile method, and sample size. A14 counts the record as evidence with each field present. |
| Target status | Proposed target: p95 under 500 ms at the service boundary in this entry. Source: NFR-103 and TR-05 in NFR-CAT. Approver needed: Product Owner with A15 and A14, with PW-08 and PW-09 values. Measured baseline: none. |

### PERF-05 Device connect surge

| Element | Entry |
|---|---|
| Workload definition | The ingestion path accepts connections and MQTT telemetry from concurrent connected devices at workload PW-10 to PW-14: active device count Unknown, messages per active device per second Unknown, payload size Unknown, reconnect rate Unknown, and session state volume Unknown. Writers report active device count, connected device count, and accepted message count as three separate lines per Section 3. |
| Boundary and percentile | Count boundary: concurrent connected devices sustained over the run window. Companion measure boundary: gateway receipt timestamp to durable store timestamp per message, with accepted messages per second, dropped message count, and ingestion latency p50 and p95 over the window. Connection setup time reports apart. Source gives a device count with no ingestion latency bound, so the ingestion latency bound reads Unknown. |
| Environment rung | Rung S (simulator) for scale counts at the Proposed connected count. Rung H sample runs validate connection behaviour for the recorded model and firmware at counts the bench supports. Rung T runs validate gateway and broker configuration at staging scale. |
| Evidence artifact duty | A15 records a complete benchmark record per Section 9 with device count lines (registered, connected, active), messages per second accepted, dropped message count, reconnect count, broker configuration, duration, warmup, percentile method, and sample size. Gateway logs supply drop and reconnect counts. |
| Target status | Proposed target: 10,000 or more concurrent connected devices sustained over the run window, with the count boundary in this entry. Source: NFR-105, TR-02, and TR-13 (the NFR-016 device row) in NFR-CAT, and QAS-03 in ARCH-QAS. Approver needed: Product Owner with A15 and A14, including PW-10 to PW-14 values with the count. Measured baseline: none. |

### PERF-06 Reconnect storm burst

| Element | Entry |
|---|---|
| Workload definition | A device fleet reconnects after a network outage or at start of service, at burst workload PW-11 to PW-14 with reconnect attempts per second and backoff distribution PW-13, values Unknown. Writers report connected device count over time in timestamp buckets, active device count per bucket, and accepted message count per bucket as three separate lines. |
| Boundary and percentile | Burst boundary: outage end timestamp in the scenario record to the timestamp bucket where connected device count reaches the restored plateau value stated in the run record. Report reconnect attempts per second per bucket, connection setup latency p50 and p95 per bucket, dropped message count per bucket, and accepted messages per second per bucket. Source gives zero burst latency bound and zero burst duration bound, so each bound reads Unknown. |
| Environment rung | Rung S (simulator) for fleet-scale storm shapes. Rung H sample runs report per-device reconnect behaviour for the recorded model and firmware. |
| Evidence artifact duty | A15 records a complete benchmark record per Section 9 plus the outage step record (outage start and end timestamps, affected device count, backoff values in use), per-bucket count lines, gateway drop and reconnect logs, duration, warmup, percentile method, and sample size. |
| Target status | Proposed target count via PERF-05: 10,000 or more concurrent connected devices sustained, with the window boundary in PERF-05. Burst rate, burst duration, and storm latency bounds: Unknown. Source: NFR-105 in NFR-CAT and QAS-03 in ARCH-QAS. Approver needed: Product Owner with A15 and A14, with PW-13 values. Measured baseline: none. |

### PERF-07 Telemetry ingestion rate

| Element | Entry |
|---|---|
| Workload definition | The ingestion path accepts MQTT telemetry records and the telemetry store retains records under a retention rule, at workload PW-10 to PW-12 and PW-20: active device count Unknown, messages per active device per second Unknown, payload size Unknown, ingest records per second Unknown, stored record volume Unknown, retention days Unknown, and replication factor Unknown. |
| Boundary and percentile | Ingestion boundary: gateway receipt timestamp to durable store timestamp per message, with accepted records per second and dropped record count over the run window. Queryable boundary: ingestion record timestamp to query return timestamp for a lookup of the same record, reported in PERF-03 companion telemetry queries and under NFR-106 with p50, p95, and maximum values; the percentile rule for the 5 minute Proposed bound reads Unknown and needs a test plan decision recorded in Section 10. |
| Environment rung | Rung S (simulator) for ingest rate shapes at scale. Rung T (staging) for store volume, retention, and queryable measures at approver-set data volumes. |
| Evidence artifact duty | A15 records a complete benchmark record per Section 9 with ingest rate, payload size, stored volume, retention value in the fixture, accepted and dropped counts, broker and store configuration, duration, warmup, percentile method, and sample size. A9 supplies retention and replication values per PW-20. |
| Target status | Accepted message rate target: Unknown, since source rows give a device count with zero message rate. Device count target Proposed via PERF-05, with the boundaries in PERF-05. Queryable bound Proposed source figure: within 5 minutes from ingestion to queryable, percentile rule Unknown. Source: NFR-105, NFR-106, and NFR-118 in NFR-CAT. Approver needed: Product Owner with A15 and A14 for rate values; A9 with Product Owner for retention and volume values. Measured baseline: none. |

### PERF-08 Notification fan-out

| Element | Entry |
|---|---|
| Workload definition | The notification service dispatches email, SMS, push, and webhook notifications for one event to a recipient set at workload PW-16 and PW-17: notifications per second per channel Unknown, recipients per event (fan-out multiplier) Unknown, and provider rate limits Unknown. In-app delivery carries no source time bound. |
| Boundary and percentile | Start: notification record creation timestamp. End: provider handoff acknowledgement timestamp in the test environment, or dispatch log timestamp in production reporting. Handset and inbox delivery sit outside the boundary. Report p50 and p95 per channel with notification counts and failure counts. Test window duration reads Unknown per PW-21. |
| Environment rung | Rung T (staging) with provider sandbox endpoints per PW-17. Endpoint identity reads Unknown until contract records exist. Rung S stimulus drives recipient fan-out counts. |
| Evidence artifact duty | A15 records dispatch log sampling per channel with record creation timestamps, handoff acknowledgement timestamps, counts, failure counts, fan-out multiplier in the fixture, provider endpoint identity, duration, warmup, percentile method, and sample size in a complete record per Section 9. |
| Target status | Proposed targets per channel at the boundary in this entry: email within 30 seconds, SMS within 60 seconds, push within 10 seconds, and webhook within 30 seconds. Source: NFR-112 and TR-31 in NFR-CAT, and QAS-07 in ARCH-QAS. In-app bound: Unknown. Approver needed: Product Owner with A15 and A14. Measured baseline: none. |

### PERF-09 Audit search

| Element | Entry |
|---|---|
| Workload definition | An actor queries the audit log by correlation identifier, actor, time range, or event type at workload PW-18 and PW-20: audit log volume in the data set Unknown, retention window Unknown, and search query mix Unknown. Audit write durability and completeness counts report under the resilience plan companion entry RES-12, with the expected-event denominator Unknown per KPI-10 in KPI-BA. |
| Boundary and percentile | Start: audit search query receipt timestamp at the audit query service. End: complete result dispatch timestamp at the same service. Report p50, p95, and p99 latency with result row counts and sample size. Source gives zero audit search latency bound, so the bound reads Unknown. |
| Environment rung | Rung T (staging) with audit fixtures at approver-set volumes. Rung S stimulus drives query mix counts. |
| Evidence artifact duty | A15 records a complete benchmark record per Section 9 with audit volume, query mix, index set per PW-22, duration, warmup, percentile method, sample size, and result counts per query shape. A9 supplies audit volume and index facts. |
| Target status | Target value Unknown. Source: NFR-113 in NFR-CAT gives audit durability and completeness with zero search latency bound, and KPI-10 in KPI-BA records the completeness denominator as Unknown. Approver needed: A9 with A15 and A14 for a search bound decision, with Compliance Officer approval for audit scope. Measured baseline: none. Writers set zero numeric bound for audit search in this plan. |

### PERF-10 Export generation

| Element | Entry |
|---|---|
| Workload definition | An export job builds a tenant export bundle (manifest, structured dump per data class, media files, custody chain export) at workload PW-19 and PW-22: tenant data volume Unknown, class row counts Unknown, and media file volume Unknown. Concurrent export jobs during a run read Unknown. |
| Boundary and percentile | Start: export request receipt timestamp at the export service. End: bundle-ready timestamp where the manifest and per-file checksums record complete. Report elapsed duration per run, files produced, row counts per class, and bundle bytes, with p50 and p95 duration across runs at a stated sample size. Source gives zero export duration bound, so the bound reads Unknown. |
| Environment rung | Rung T (staging) with tenant fixtures at approver-set volumes. Export generation at production volume reports from the export job log to be, status Unknown, after Phase 13 operations records exist. |
| Evidence artifact duty | A15 records a complete benchmark record per Section 9 with export scope, class row counts, media volume, concurrent job count, duration, warmup, percentile method, sample size, and the bundle manifest with per-file checksums as the result artifact. A9 supplies fixture volumes per PW-19. |
| Target status | Target value Unknown. Source: NFR-CAT gives zero export generation bound, and the data migration record in DATA-MIGRATION proposes bundle mechanics with format values Unknown. Approver needed: A9 with Product Owner approval, with A15 and A14 for the bound decision. Measured baseline: none. Writers set zero numeric bound for export generation in this plan. |

## 6. Row-level security overhead benchmark design

Writers state a method in this section. Writers record zero benchmark result in this section. A9-data-multitenancy-architect owns the query set and the policy-count matrix inputs. A15-performance-sre-engineer owns benchmark execution shape. A14-qa-verification-engineer owns record completeness review.

**Method.** A15 runs paired benchmarks in rung T (staging):

1. A9 supplies the tenant-scoped query set with tenant context values, table mix, and index set per PW-22. A9 records the query set version in the run record.
2. A15 seeds data fixtures at approver-set volume per tenant and records data volume per tenant, database version, and runtime version with support status.
3. A15 runs the query set with row-level security policy active and tenant context present, and records per-query execution time at the data layer with a query plan capture per query.
4. A15 runs the same query set, same fixtures, and same tenant contexts with policy inactive, and records per-query execution time with a query plan capture per query.
5. A15 interleaves active and baseline runs in blocks the run record names, and records warmup method, duration, and sample size per block per PW-21.
6. A15 computes the per-query delta between active and baseline runs and reports the p95 delta per query as the primary measure, with p50 delta companion lines. Writers propose the p95 delta measurement in NFR-108; approvers record the percentile decision before a verdict counts.
7. A14 checks the complete record per Section 9, including both query plan captures, before A14 counts the run as evidence.

**Policy-count matrix: Unknown values.** Writers record each matrix dimension as Unknown at issue. A9 supplies each value with the query set.

| Matrix dimension | Value at issue | Supplier role |
|---|---|---|
| Tables in the query set, with tenant key per table | Unknown | A9-data-multitenancy-architect |
| Policies per table in the active policy set | Unknown | A9-data-multitenancy-architect |
| Predicates and tenant context dimensions per policy | Unknown | A9-data-multitenancy-architect |
| Roles and role mappings in tenant context | Unknown | A9-data-multitenancy-architect |
| Tenant fixture count and data volume per tenant | Unknown | A9-data-multitenancy-architect with A15 |
| Index set per table and planner statistics state | Unknown | A9-data-multitenancy-architect |
| Queries per second workload and concurrent session count | Unknown | A15 with A14 |

**Target status and verdict duty.** Proposed target: p95 delta under 5 ms per query, with the paired-run boundary in this section (per-query execution time at the data layer, active policy against inactive baseline, same fixtures). Source: NFR-108 and TR-08 in NFR-CAT, and TRADE-02 in ARCH-QAS. TRADE-02 records the 5 ms figure as a source claim with zero benchmark evidence at issue. Approver needed: A9 with A15 and A14, including workload W-108 values (queries per second, data volume per tenant, table mix, and index set, each Unknown in Section 4). Measured baseline: none.

Writers bar a pass or fail verdict from a run with an Unknown matrix dimension, an Unknown workload value, or an incomplete record per Section 9. A9 records remediation for a policy defect a paired run exposes, and A15 reruns the paired benchmark after remediation under a new record.

## 7. Soak duties

Writers propose a soak duration shape of 72 hours or longer per soak run. Approver roles set the exact duration, warmup duration, and sample buckets before a run counts. Writers record each soak duration value as Unknown at issue past the 72 hour Proposed shape. A14 owns soak record review. A15 owns soak execution shape.

Writers run four soak shapes at rung T, with rung S stimulus for device counts and rung H pass-through checks after a soak run completes:

| Soak ID | Shape | Workload drivers in Section 4 |
|---|---|---|
| SOAK-01 | Service latency soak: credential validation, dashboard, and assignment decisions at steady workload | PW-01, PW-02, PW-05, PW-08 |
| SOAK-02 | Connected fleet and ingestion soak: connected sessions held across the soak window with telemetry ingest at a steady active-device rate | PW-10 to PW-14, PW-20 |
| SOAK-03 | Notification queue soak: dispatch load per channel with queue depth recorded per channel | PW-16, PW-17 |
| SOAK-04 | Audit write and export job soak: audit writes at mutation rate shape with periodic audit search and export job steps | PW-18, PW-19, PW-20 |

**Reporting duty per hour bucket.** A15 records one bucket per hour across the soak window with these signals per shape:

- Latency drift: p50 and p95 per hour bucket for each latency measure in scope, with bucket sample counts. A tester compares bucket p95 values against the first measurement bucket after warmup and reports the bucket series with zero threshold verdict at issue.
- Memory growth signal: process memory per service part per bucket, recorded from the monitoring record in the test environment. A tester reports the bucket series and the end-bucket minus post-warmup-bucket delta. Writers set zero leak threshold value at issue; approvers set a threshold with the soak plan record.
- Connection drift: connected device count, active device count, and realtime connection count per bucket for SOAK-02, with reconnect count per bucket. A tester reports count series with zero drift bound at issue.
- Queue growth signal: queue depth per queue and per notification channel per bucket for SOAK-03, with accepted count, dropped count, and oldest-record age per bucket. A tester reports depth slope per bucket series with zero growth bound at issue.
- Storage growth accounting: stored telemetry volume and audit volume per bucket for SOAK-02 and SOAK-04 against accepted record counts, with ingest and write rates per bucket. A tester reports volume series with zero growth bound at issue.
- Error signal: error count and failure count per bucket per shape, with error code counts. A tester reports the series with zero error bound at issue.

**Verdict duty.** Writers claim zero pass value for soak signals at issue. Approver roles (Product Owner with A15 and A14 for SOAK-01 to SOAK-03; A9 with A15 and A14 for SOAK-04) set leak, drift, growth, and error threshold values in the soak plan record before a soak run counts as a verdict. A soak record with a missing hour bucket, a missing workload value, or a missing Section 9 field supports no verdict.

## 8. SLO and SLI candidates

Writers define SLI candidates (measures) in this section. Writers list SLO candidates (target values for a measure) with source labels. Writers claim Approved status for zero SLO candidates and zero error budget values in this section. Phase 13 operations work owns SLO operation after an operating owner exists.

**Uptime target status.** Writers keep the uptime figure unapproved at issue. The Proposed source figure of 99.9 percent availability per calendar month carries the KPI-14 boundary in SLI-01 of this section: available service minutes divided by total service minutes in the calendar month, with service boundary, exclusions, and monitoring source each Unknown at issue. Writers approve zero uptime target in this plan, since a measurement model with a stated service boundary and an operating owner with accountability for monthly reporting do not exist in tracked evidence at issue. The Operations Lead role in KPI-BA and NFR-CAT names the approver role for the boundary decision; a named role label supplies zero operating owner evidence. Phase 13 operations work records the operating owner, the service boundary, the exclusion list, and the monitoring source before first availability reporting.

| SLI ID | Measure (SLI candidate) | Boundary and window | SLO candidate and status | Error budget |
|---|---|---|---|---|
| SLI-01 | Service availability: available service minutes divided by total service minutes | Calendar month, per KPI-14 in KPI-BA. Service boundary Unknown; exclusions for planned maintenance and dependency failures Unknown; monitoring source Unknown (service monitoring record to be) | Candidate: 99.9 percent per calendar month at the KPI-14 boundary in this row. Source: NFR-110, TR-15, and the KPI-14 charter source target flagged C-12 in NFR-CAT. Status: Proposed source figure, unapproved per the uptime paragraph in this section. Approver needed: Operations Lead with Product Owner approval | Unknown. Approvers set an error budget value with the approved boundary, window, and operating owner in Phase 13 |
| SLI-02 | Credential validation decision latency | Validation service receipt to decision timestamp at the same service; device time and network transit outside the boundary. Benchmark run window per PW-21 | Candidate: p95 under 200 ms at the boundary in this row. Source: PERF-01, NFR-101, TR-03. Status: Proposed target. Approver: Product Owner with A15 and A14 | Unknown |
| SLI-03 | Credential revocation latency (platform leg) | Revocation record timestamp to invalidation effective timestamp per credential, per KPI-06. Calendar-month cohort opened in the month; report median and p95 with count | Candidate: Unknown. Source: PERF-02, KPI-06, NFR-109, TR-29. Approver: Compliance Officer function with Product Owner approval | Unknown |
| SLI-04 | Dashboard payload latency | Authenticated request receipt to complete payload dispatch at the dashboard service; browser render and network transit outside. Benchmark run window per PW-21 | Candidate: p95 under 2 seconds at the 1,000 locker basis, boundary in this row. Source: PERF-03, NFR-104, TR-01. Status: Proposed target. Approver: Product Owner with A15 and A14 | Unknown |
| SLI-05 | Assignment decision latency | Assignment request receipt to decision dispatch at the assignment service. Benchmark run window per PW-21 | Candidate: p95 under 500 ms at the boundary in this row. Source: PERF-04, NFR-103, TR-05. Status: Proposed target. Approver: Product Owner with A15 and A14 | Unknown |
| SLI-06 | Connected device capacity with ingestion acceptance | Concurrent connected devices sustained over the run window; companion boundary gateway receipt to durable store per message, with accepted rate and dropped count over the window | Candidate: 10,000 or more concurrent connected devices sustained at the count boundary in this row. Source: PERF-05, NFR-105, TR-02, TR-13. Status: Proposed target. Ingestion latency candidate: Unknown. Approver: Product Owner with A15 and A14, with PW-10 to PW-14 values | Unknown |
| SLI-07 | Notification dispatch latency per channel | Notification record creation to provider handoff acknowledgement; handset and inbox delivery outside the boundary. Calendar-month cohort per channel for production reporting; test window per PW-21 | Candidates per channel at the boundary in this row: email within 30 seconds, SMS within 60 seconds, push within 10 seconds, webhook within 30 seconds. Source: PERF-08, NFR-112, TR-31. Status: Proposed targets. In-app candidate: Unknown. Approver: Product Owner with A15 and A14 | Unknown per channel |
| SLI-08 | Telemetry queryable latency | Ingestion record timestamp to query return timestamp for the same record. Calendar-month production window; test window per PW-21 | Candidate: queryable within 5 minutes from ingestion, percentile rule Unknown. Source: PERF-07, NFR-106, TR-06. Approver: Product Owner with A15 and A14 with the percentile decision | Unknown |
| SLI-09 | Audit durability and search | Durability boundary: mutation commit to audit record queryable after restart in the test scenario. Search boundary in PERF-09. Test scenario window plus calendar-month cohort per KPI-10 | Candidate: Unknown. Source: PERF-09, NFR-113, TR-32, KPI-10 denominator Unknown. Approver: A9 with Compliance Officer approval | Unknown |
| SLI-10 | Row-level security overhead | Per-query execution time at the data layer, paired active-policy against inactive-baseline runs in rung T. Benchmark run window per PW-21 | Candidate: p95 delta under 5 ms per query at the paired boundary in this row. Source: Section 6, NFR-108, TR-08. Status: Proposed target with zero benchmark evidence at issue. Approver: A9 with A15 and A14 | Unknown |

Writers set zero SLA value in this plan. A service level agreement needs an approved SLO, an accountable operating owner, and a countersigning party record; each element reads Unknown at issue. Writers record each error budget value as Unknown in the table. Phase 13 operations work sets error budget values with approved SLO values, windows, and boundaries.

## 9. Benchmark record duty

A14-qa-verification-engineer counts a benchmark result as evidence with a complete record. A15 records each field in Table 9.1 for each run in Sections 5 to 7. A record with a missing field counts as incomplete evidence in the run report, and A14 states the missing fields in the review note.

| Field | Entry duty |
|---|---|
| Hardware configuration | A15 names host shape, processor and memory class where the environment record supplies values, and device manufacturer, model, controller revision, and firmware for rung H runs |
| Named test environment | A15 names the environment instance and rung (S, T, or H) per scenario, with broker, database, cache, and provider sandbox configuration identifiers where a scenario uses each part |
| Runtime version and support status | A15 names runtime version per service part and support status per contradiction C-13 in Section 3 |
| Workload | A15 names workload values per Section 4 parameter IDs, with active device count, connected device count, and message rates as separate lines for device scenarios |
| Data volume | A15 names record counts and volume per store in the fixture, with tenant fixture counts per PW-22 and query set version for Section 6 runs |
| Concurrency | A15 names concurrent viewers, sessions, connections, jobs, and requests per second shape in the run |
| Duration | A15 names run start and end timestamps and the measurement window in scope for each measure |
| Warmup method | A15 names warmup duration and warmup workload, with warmup samples excluded from percentile samples and stated in the record |
| Percentile method | A15 names percentile definitions used (p50, p95, p99), sample counts per percentile, and step boundaries for paired or bucketed measures |
| Sample size | A15 names total sample count per measure and per bucket or cohort |
| Result artifact | A15 names the result artifact location for raw samples, gateway and dispatch logs, query plan captures, cohort reports, soak bucket series, and export manifests in scope for the run |

Writers propose an artifact naming convention in the sibling test environment record. Writers set zero artifact retention duration in this plan; A14 records the retention value with the environment record.

## 10. Contradictions, risks, and open decisions

| Item | Effect on this plan | Owner role | Next action |
|---|---|---|---|
| C-13: .NET 8 LTS support ended 2026-11-10; freeze date 2026-12-15 sits past support end; .NET 10 LTS support runs to 2028-11-14 | Benchmark records on .NET 8 run on an unsupported runtime, and A14 fails review for each such record | Product Owner with A15 | Record a decision adopting .NET 10 or a funded support extension before implementation and before the environment freeze for PERF runs |
| C-04: duplicate NFR-016 ID on tenant and device rows | PERF-05 and SLI-06 cite the device row in words; tenant capacity runs cite the tenant row in words | Product Owner | Record a numbering decision; writers keep both rows as NFR-016 until the decision lands |
| Workload values Unknown in PW-01 to PW-22, matching W-101 to W-118 gaps in NFR-CAT | PERF-01 to PERF-10 runs at Unknown workload values support zero evidence claim against Proposed targets | A15 with A14; A9 for data rows | Approvers set parameter values with duration, warmup, and sample size before benchmark runs count |
| Percentile rule open for telemetry queryable latency (NFR-106) and row-level security delta (NFR-108) | SLI-08 and SLI-10 verdicts depend on the percentile choice for a source bound | A15 and A14 for NFR-106; A9 and A14 for NFR-108 | Record percentile decisions in the run plan and carry each decision into the target register |
| Service boundary, exclusions, and monitoring source Unknown for availability (NFR-110, KPI-14) | SLI-01 monthly values stay incomparable across boundary choices, and the uptime candidate stays unapproved | Operations Lead role with Product Owner; operating owner record in Phase 13 | Phase 13 operations record states boundary, exclusions, monitoring source, and operating owner before first reporting |
| Offline credential cache validity and queued-confirmation rule Unknown (QAS-02, TRADE-01) | PERF-02 device leg carries zero measure definition at issue past disconnect-step reporting | Compliance Officer function with A12 review | Record the offline limit, cache validity window, and queued-confirmation rule |
| Provider endpoints and rate limits Unknown for notification channels (PW-17) | PERF-08 fan-out runs need a sandbox endpoint record before a run counts | Product Owner with A15; contract record owner | Record provider endpoint identities and rate limits per channel in contract records |
| Expected audit event denominator Unknown (NFR-113, KPI-10) | PERF-09 and SLI-09 report counts with zero completeness rate | A9 with Compliance Officer | Define expected events per actor action in the business rules record |
| Deployment mode Unknown (DEC-RACI-02) | Rung T instance shape for staging runs stays undecided at issue | Executive Sponsor accountable role, System Architect responsible role | Record the mode in an architecture decision record before the rung T instance freeze |

## 11. Traceability and status note

Writers trace PERF-01 to NFR-101, TR-03, and QAS-01. Writers trace PERF-02 to KPI-06 in KPI-BA, NFR-109, TR-29, and QAS-02. Writers trace PERF-03 to NFR-104, TR-01, and NFR-107 companion connections. Writers trace PERF-04 to NFR-103 and TR-05. Writers trace PERF-05 and PERF-06 to NFR-105, TR-02, TR-13, and QAS-03. Writers trace PERF-07 to NFR-105, NFR-106, and NFR-118. Writers trace PERF-08 to NFR-112, TR-31, and QAS-07. Writers trace PERF-09 to NFR-113, TR-32, and KPI-10 in KPI-BA. Writers trace PERF-10 to the export bundle duties in DATA-MIGRATION, cited in words as the data migration and export document. Writers trace Section 6 to NFR-108, TR-08, and TRADE-02. Writers trace SLI-01 to KPI-14 in KPI-BA, NFR-110, and TR-15. Writers trace contradiction flags to C-04 and C-13 in the contradiction log through NFR-CAT.

Approval record: none. Approver for target values: per scenario entries in Section 5, Section 6, and Section 8. Date: 2026-12-15. Writers mark each target in this plan Proposed target or Unknown. Measured baseline: none. Writers claim an approved or achieved value for zero targets and zero scenarios.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A15-performance-sre-engineer | Initial Phase 12 draft: PERF-01 to PERF-10 catalogue, PW-01 to PW-22 Unknown workload register, row-level security paired benchmark design, SOAK-01 to SOAK-04 duties at a 72 hour Proposed duration shape, and SLI-01 to SLI-10 candidates with error budgets Unknown | Pending A9, A14, and A0 review |
