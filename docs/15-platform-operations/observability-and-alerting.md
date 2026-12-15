---
id: OPS-OBS
title: LockSys Observability and Alerting (OPS-OBS)
status: draft
owner: A15-performance-sre-engineer
reviewers:
  - A16-cloud-devsecops-architect
  - A14-qa-verification-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "d048e97d21b6993376faa212124a3eeaa33abc15"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 42010:2022
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Observability and Alerting (OPS-OBS)

Owner: A15-performance-sre-engineer. Reviewers: A16-cloud-devsecops-architect, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero deployed monitoring stack, zero firing alert, and zero measured signal in this document. The tracked repository holds zero product implementation evidence at the baseline commit in the front matter. A16 supplies cloud and DevSecOps input on hosting signals. A14 reviews evidence completeness for each signal record.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources in words in Section 2 and carry zero archive paths in this document.

Checker note for parallel writers: Phase 13 writers produce sibling operations documents and the runbooks folder in the same run. Writers cite runbook identifiers as text pointers in Section 7. Writers link the companion [SLO, SLI, SLA, and service ownership document](slo-sli-sla-and-service-ownership.md) from this folder. Link checks on sibling Phase 13 paths stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A15 uses this document for Phase 13 activity 5: logs, metrics, traces, device telemetry, correlation, tenant-safe dimensions, alerting, and dashboards. A16 supplies hosting and pipeline signal input. A14 reviews the gate pointer in Section 6.

Scope in: the signal catalogue in Section 4 for application logs, metrics, traces, device telemetry, and the audit stream; correlation duties in Section 5; tenant-safe dimension duties in Section 5; the secret-suppression duty in Section 6; the retention register in Section 8; the alert catalogue ALERT-01 to ALERT-08 in Section 7; and the dashboard list DASH-01 to DASH-06 in Section 9. Scope out: hosting topology, pipeline gates, backup mechanics, capacity values, and runbook procedure text. Sibling Phase 13 documents own those subjects. The runbooks folder owns procedure steps under the RB identifiers Section 7 names.

Writers mark each catalogue row Proposed. Writers hold each threshold value, sampling value, retention value, and product selection as Unknown unless a source row states a value with a boundary. Section 10 lists each Unknown value with an owner role.

## 2. Sources in words

Writers take SLI-01 to SLI-10, workload parameters PW-01 to PW-22, and scenario identifiers PERF-01 to PERF-10 from the [performance, load, and soak test plan](../14-quality/performance-load-and-soak-test-plan.md) (QA-PERF). Writers take QAS-01 to QAS-10 and TRADE-01 to TRADE-05 from the [quality attribute scenarios document](../05-architecture/quality-attribute-scenarios.md) (ARCH-QAS). Writers take telemetry classes, EVT-01 to EVT-12 persistence, broker duties, and retention classes from the [telemetry and event storage document](../07-data/telemetry-and-event-storage.md) (DATA-TELEMETRY). Writers take incident tiers Tier 1 to Tier 4, detection inputs, and containment records from the [incident response and security operations document](../12-security/incident-response-and-security-operations.md) (SEC-IR). Writers take correlation propagation, tenant propagation, and idempotency duties from the [authentication, tenant propagation, and idempotency standard](../08-interfaces/authentication-and-idempotency.md) (API-AUTHIDEM). Writers take tenant negative cases TEN-01 to TEN-16 from the [multi-tenancy and row-level security document](../07-data/multi-tenancy-and-rls.md) (DATA-TENANCY). Writers take the no-secret rule SEC-026 from the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Writers take gate QG-08 and severity labels SEV-1 to SEV-4 from the [quality gates and release criteria document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES). Writers take KPI-06, KPI-10, and KPI-14 counting rules from the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) (KPI-BA). Writers take container identifiers CONT-01 to CONT-13 from the [container architecture document](../05-architecture/container-architecture.md) (ARCH-CONT). Writers take delivery roles from the [stakeholder register](../01-product/stakeholder-register.md) (STK-REG) and decision classes from the [decision rights and RACI document](../00-governance/decision-rights-and-raci.md) (GOV-RACI).

## 3. Reading rules

**Signal record shape.** Writers require each source in Section 4 to emit records with the fields Section 4 names. A record team drops a signal from a dashboard or an alert calculation when a required field stays absent from the emitted record. The team records the absence as a signal defect with the source named.

**Correlation duties.** Writers take the propagation rule from API-AUTHIDEM Section 7. One correlation ID names one business attempt. The correlation ID joins the authorization record, the command, the acknowledgement, the sensor evidence set, and the completion or divergence record. A fresh business attempt after timeout, reconciliation, or human reissue carries a new correlation ID. A repeat delivery of one attempt reuses the recorded correlation ID and returns the recorded outcome. Section 5 states the field duties per hop.

**Tenant-safe dimensions.** Writers carry tenant identity in logs, traces, and audit records as a record field. Writers carry tenant identity in metrics under the cardinality duty in Section 5. A tenant-scoped reader sees tenant-scoped records for the reader tenant. TEN-14 governs log, telemetry, and search queries. TEN-02 governs list, search, and dashboard query scope.

**Severity pointers.** Writers use this document for alert catalogue shape. Writers take incident tiers from SEC-IR Section 2 and defect severity labels SEV-1 to SEV-4 from QA-GATES Section 5. Writers create zero rival tier ladder and zero rival severity ladder in this document. The Operations Lead owns incident severity decisions under DEC-RACI-11 in GOV-RACI. Section 7 records a Proposed severity pointer per alert for runbook writers. The pointer guides triage and grants zero approval.

**Threshold status.** Writers hold each alert threshold, burn window, and sampling rate as Unknown at issue. An alert row with an Unknown threshold fires in zero production rule until the owner role in Section 10 records a value. Test environment rules at Unknown workload values support zero production alert claim, in line with QA-PERF Section 3.

## 4. Signal catalogue

Writers summarise the catalogue in Table 1. Sections 4.1 to 4.5 state the field duties per source.

| Source ID | Source | Writers (Proposed) | Record store |
|---|---|---|---|
| SIG-LOG | Application logs | CONT-06 module handlers and CONT-08 workers | Log store to be; product Unknown |
| SIG-MET | Metrics | CONT-06, CONT-07, CONT-08, CONT-09, CONT-10, CONT-11, CONT-12, CONT-13 emitters | Metrics store to be; product Unknown |
| SIG-TRC | Traces | CONT-06 entry path and module handlers; CONT-07 device leg spans | Trace store to be; product Unknown |
| SIG-TEL | Device telemetry | CONT-07 gateway ingestion path from MQTT leg through CONT-13 | Telemetry store per DATA-TELEMETRY Section 2 |
| SIG-AUD | Audit stream | CONT-06 module handlers per mutation and per security denial | Audit log to be; append-only per SEC-025 |

### 4.1 SIG-LOG: application logs

The emitter writes one structured record per request outcome, job outcome, denial, and fault. Each record carries the fields in Table 2. The emitter writes zero free-text secret value into each field (Section 6).

| Field | Duty |
|---|---|
| Timestamp | Platform receipt timestamp in UTC with clock source named in the record header duty in Section 10 |
| Service and container | CONT identifier, module identifier MOD-01 to MOD-15 where a handler runs, environment name |
| Correlation ID and trace ID | Correlation ID per Section 5; trace ID where a trace exists for the attempt |
| Tenant and scope | Tenant identity from the resolved tenant context; facility identity and compartment identity where the attempt carries each identity |
| Actor reference | Actor identifier or service identity reference with zero credential value |
| Operation and outcome | Operation name in words, outcome class, HTTP status or job result where applicable, error code from the problem catalogue |
| Duration | Handler duration in milliseconds where the handler times the attempt; device time and network transit sit outside handler duration fields |
| Denial reason | Denial class for each authorization, tenant mismatch, and validation denial; cross-tenant failures name both tenant identities and the actor per SEC-017 |

CONT-08 workers write one record per job run with job identity, tenant scope from the job envelope, attempt count, and outcome. A job record with a missing tenant envelope writes a fault record and raises the TEN-07 case duty from DATA-TENANCY.

### 4.2 SIG-MET: metrics

Emitters publish counters, histograms, and gauges per container. Table 3 states the metric families. Each family feeds one or more SLI measures in the companion SLO document.

| Family | Measure shape | SLI feed |
|---|---|---|
| Request rate and errors | Counter per operation and outcome class; error counter per error code | SLI-01 availability inputs; ALERT-03 error-rate burn |
| Latency histograms | Histogram buckets per operation; p50, p95, and p99 computed at query time (percentile rules per QA-PERF Section 3) | SLI-02, SLI-04, SLI-05, SLI-08, SLI-10 companion measures |
| Device connections | Gauge per connected device count; counter per connection attempt, rejection, and reconnect | SLI-06; ALERT-01 fleet offline surge |
| Ingestion acceptance | Counter per accepted message, counter per dropped message, histogram for gateway receipt to durable store duration | SLI-06 companion measure; QAS-03 and QAS-04 counts |
| Queue depth and age | Gauge per queue depth; gauge or histogram for oldest record age; counter per dead-letter entry | ALERT-04 queue depth; SOAK-03 bucket signals in QA-PERF Section 7 |
| Revocation cohort | Counter per revocation record; histogram for revocation record timestamp to invalidation effective timestamp | SLI-03; ALERT-02 revocation lag |
| Audit write counts | Counter per mutation commit; counter per audit record durable; gauge for matched minus missing count per reconciliation run | SLI-09 counts; ALERT-07 audit gap |
| Backup and certificate state | Gauge for last successful backup timestamp age; gauge for nearest certificate expiry timestamp per identity class | ALERT-05 backup failure; ALERT-06 certificate expiry |

Each metric carries the dimension duties in Section 5. Each emitter records metric name, unit, and aggregation window in a metric registry record to be. Registry value: Unknown at issue.

### 4.3 SIG-TRC: traces

The entry path starts one trace per client request and per device command attempt. Each span carries service, container, module, operation, outcome, and duration. Span attributes carry correlation ID, trace ID linkage, tenant identity, facility identity, and compartment identity under the dimension duties in Section 5. A span carries zero credential value, zero token value, and zero payload secret (Section 6).

Sampling duties read Unknown at issue. Writers propose head sampling for error and denial traffic and a recorded sample rate for success traffic. Approver role: A15 with A12 review. A trace query under a tenant scope returns zero foreign span per TEN-14. The gateway account for platform-scope trace queries carries an audit record per query batch under SEC-025.

### 4.4 SIG-TEL: device telemetry

CONT-07 validates each device message, stamps tenant identity from the certificate binding at the crossing, and writes telemetry rows per DATA-TELEMETRY Sections 2 and 3. A payload tenant field naming a second tenant writes a security log entry and stores zero row under the payload tenant identity per TEN-08 and TEN-14.

| Stream | Events | Fields per row |
|---|---|---|
| Door and latch state | EVT-02 | Event ID, correlation ID where the report joins a step, command ID where an acknowledgement joins a command, tenant, facility, compartment, device, device time, platform receipt time, schema version, signal values from the state model |
| Occupancy | EVT-03 | Same envelope fields; signal value per compartment; OCCUPANCY-UNKNOWN where a model lacks a signal |
| Tamper and actuator | EVT-04 and actuator outcomes | Same envelope fields; alert episode identity; command ID for actuator outcomes |
| Connectivity | EVT-12 | Device identity, session identity where the broker supplies a session value, publish timestamp, stale flag for retained values |
| Command acknowledgements | EVT-01 | Command ID, correlation ID, outcome, rejection reason where applicable |

Telemetry rows carry zero custody outcome fields per DATA-TELEMETRY Section 3.1. CONT-07 and CONT-10 operators read telemetry gaps as Unknown device state until a fresh report lands. A retained value delivers with a stale flag until a fresh publish arrives per DATA-TELEMETRY Section 4.2.

### 4.5 SIG-AUD: audit stream

Each handler writes one audit record per mutation and per security denial. Each record carries actor, tenant, endpoint, timestamp, correlation ID, trace ID, outcome, and a reference to the mutated record per SEC-025 and API-AUTHIDEM Section 7. Custody events stay append-only. A correction appends a compensating record with a reference to the original record per INV-34 in the business invariants catalogue, cited in words in SEC-IR.

The audit stream feeds three consumers: the evidence path for ACT-11 review under SEC-015, the reconciliation count in QAS-10, and the audit completeness panel DASH-04 in Section 9. Each consumer reads the stream under the reader tenant scope or a recorded platform audit scope with an audit record per export batch. KPI-10 denominator status gates the completeness rate in DASH-04 (Section 9).

## 5. Correlation and tenant-safe dimension duties

### 5.1 Correlation fields per hop

| Hop | Duty (Proposed) | Source |
|---|---|---|
| Client to gateway | The client sends a correlation identifier on each mutating call where the client owns the business attempt. The gateway accepts the identifier or generates one where the client sends zero identifier. Header name value: Unknown pending the API guidelines record per API-AUTHIDEM Section 10 item 4 | API-AUTHIDEM Section 7 |
| Gateway to handlers | The resolved correlation ID rides the per-request context with tenant identity. Audit records carry the correlation ID and the trace identifier per mutation and per denial | API-AUTHIDEM Section 7; SEC-025 |
| Handlers to jobs and events | The enqueue transaction stamps tenant identity, correlation ID, and idempotency key on the job record and each queue message. EVT-01 to EVT-12 carry the correlation ID of the originating attempt | API-AUTHIDEM Section 7; DATA-TELEMETRY Section 4.1 |
| Handlers to device commands | Each door command carries command ID, idempotency key, correlation ID, expiry, and schema version. Each acknowledgement carries the same command ID | API-AUTHIDEM Section 7 |
| Device evidence to confirmation | Sensor evidence joins a step through correlation ID and compartment ID. Platform receipt order governs custody order | API-AUTHIDEM Section 7; DATA-TELEMETRY Section 4.2 |

Each log record, span, metric event record, telemetry row, and audit record carries correlation ID and trace ID where the emitting path holds each identifier. An emitter records identifier absence in a signal defect record with the hop named. A human reissue carries a new correlation ID and a new command ID per API-AUTHIDEM Section 7.

### 5.2 Tenant identity handling in metrics

Writers state five duties for tenant identity in metrics. A9 owns the cardinality budget value with A15 input. Budget value: Unknown at issue.

1. **Default dimension set.** Default metrics carry service, container, module, operation, outcome class, error code, and environment. Default metrics carry zero tenant identity dimension. Platform-scope panels aggregate across tenants from the default set.
2. **Tenant-scoped rollups.** Tenant health panels in DASH-02 group metrics by tenant identity under a tenant scope read. The read carries the reader tenant identity or a recorded platform scope. TEN-02 and TEN-14 govern query results: zero foreign tenant row returns to a tenant-scoped reader.
3. **Cardinality budget.** Writers set one budget for active tenant dimension values per metric family. Budget value: Unknown. Approver role: A9 with A15. An emitter exceeding the budget records a signal defect and drops the tenant dimension for the family until A9 records a budget revision. Writers invent zero budget value in this document.
4. **High-cardinality ban list.** Metrics carry zero actor identifier, zero compartment identifier, zero device identifier, and zero correlation ID as dimensions. Logs, traces, telemetry rows, and audit records carry each identifier as a field. Device-scoped metrics in DASH-03 group by device class and facility from low-cardinality dimensions and join device identity at query time in the telemetry store.
5. **Cross-tenant failure records.** Security log entries for cross-tenant failures name both tenant identities and the actor per SEC-017. Writers carry both identities in log and audit records. Writers carry zero cross-tenant pair dimension in metrics.

TEN pointers for operators: TEN-06 covers cache, idempotency, and rate limit reads under a tenant scope. TEN-07 covers job envelopes and dead-letter replay. TEN-08 covers device topic scope. TEN-09 covers webhook subscription scope. TEN-11 covers backup restore scope. TEN-12 covers pooled connection context. Each case feeds the tenant-safe test duty in QA-PERF and QG-05 in QA-GATES. Execution evidence per case reads Unknown at issue.

## 6. Secret-suppression duty for logs and traces

Writers take the rule from SEC-026 in SEC-CAT: zero PIN value, zero full QR payload, zero access token, zero refresh token, zero client secret, zero webhook signing secret, and zero Authorization value enter a log, an audit record, an error response, a dry-run preview, or a crash report. Records carry a credential event reference, locker identity, actor reference, tenant identity, and trace identifier with zero credential value. A problem response echoes zero submitted credential value in the detail field.

Writers state four duties for observability emitters:

1. **Field allowlists.** Each emitter writes fields from the allowlist in Section 4. A field carrying credential material stays outside each allowlist. Payload dumps, header dumps, and raw request bodies stay outside log, trace, and metric records.
2. **Reference logging.** Credential events log by credential event reference, locker identity, actor reference, tenant identity, and trace identifier per SEC-026. Device events log by device identity, certificate fingerprint, correlation ID, and outcome with zero key value per HW-IDENTITY duties cited in SEC-IR Section 3.
3. **Scan duty.** A15 records a secret-pattern scan over a dated log and trace sample per release candidate. Finding count target: zero. The scan record feeds gate QG-08 in QA-GATES. QG-08 passes on the zero-secret lines of the gate. QG-08 records Blocked on the audit completeness rate line while the KPI-10 denominator reads Unknown. A scan finding raises a defect and routes to SEC-IR handling as a security signal.
4. **Alert and dashboard hygiene.** Alert text, dashboard annotations, and handoff records carry record references with zero secret value per SEC-IR Section 7. A responder pastes zero log line holding a secret pattern into an incident record. The responder records the log record reference and the scan finding reference.

Control owner pointer: CTRL-18 in the control and evidence matrix assigns the zero-secret rule to A12-security-architect with A13 consulted. Writers take ops duties from the control row. Writers claim zero scan result at issue.

## 7. Alert catalogue

Writers state eight alerts. Each row states the condition in words, a Proposed severity pointer, a runbook pointer, and an owner role. Threshold values read Unknown in each row apart from source-stated shapes. Runbook pointers name files in the runbooks folder (index OPS-RB-INDEX, runbooks RB-01 to RB-06) where a runbook covers the alert trigger. Rows marked Runbook to be carry zero runbook file at issue. The runbook owner creates each pending runbook under a new RB identifier and the coordinator records the identifier in the alert registry at integration.

Severity pointer reading: SEV labels point at QA-GATES Section 5. Tier labels point at SEC-IR Section 2. The Operations Lead confirms the incident tier per firing record under DEC-RACI-11. An alert firing creates an incident record with condition values, correlation IDs in scope, tenant scope, and first containment action per SEC-IR Section 5 step 1.

| ID | Alert | Condition (threshold Unknown unless stated) | Severity pointer (Proposed) | Runbook | Owner role |
|---|---|---|---|---|---|
| ALERT-01 | Device fleet offline surge | Connected device count falls or reconnect attempts surge past the recorded baseline shape for the fleet; dropped message count grows in the same window. Baseline shape inputs: PW-10 to PW-14 in QA-PERF, values Unknown. Alignment: QAS-03 in ARCH-QAS, SEC-IR Tier 4 single-device offline episode at low counts, Tier 3 storm handling at surge counts | SEV-2 candidate; SEC-IR Tier 3 candidate at surge counts, Tier 4 candidate for a single device episode | RB-01 Fleet offline | Operations Lead with A10-iot-hardware-architect input |
| ALERT-02 | Revocation lag breach | Revocation cohort median or p95 elapsed time from revocation record timestamp to invalidation effective timestamp exceeds the approved bound for the calendar-month cohort per KPI-06. Bound value: Unknown (SLI-03 target Unknown). Platform leg and device leg report apart per QAS-02 | SEV-1 candidate on confirmed stale access path; SEV-2 candidate on cohort lag with zero confirmed use | RB-05 Mass credential revocation (procedure); lag check companion in firing record | Operations Lead with Compliance Officer function (A13) |
| ALERT-03 | Error-rate burn | Service error rate or availability burn crosses the approved burn shape for SLI-01. Burn shape and budget values: Unknown pending SLO approval in the companion SLO document. Error codes split by class in the firing record | SEV-2 candidate; SEV-1 candidate on service boundary loss in KPI-14 terms | Runbook to be (new RB identifier pending) | Operations Lead with A15-performance-sre-engineer |
| ALERT-04 | Queue depth growth | Queue depth or oldest record age grows across consecutive windows for the outbox relay, notification dispatch per channel, webhook delivery, or dead-letter queue. Growth bound values: Unknown. Workload inputs PW-16 and PW-20 in QA-PERF, values Unknown. SOAK-03 signals in QA-PERF Section 7 supply the test shape | SEV-3 candidate at growth with alternate channel delivery recorded; SEV-2 candidate on dispatch stop per channel | RB-04 Broker outage (device leg and internal leg queue triggers) | Operations Lead with A11-messaging-integration-architect input |
| ALERT-05 | Backup failure | Backup job failure record, missed backup cadence record, or restore drill overdue record. Daily backup cadence stands as a Proposed source figure in QAS-08. Mechanism and approved cadence values: Unknown pending the backup sibling document | SEV-2 candidate; SEV-1 candidate on backup failure conjoined with a data loss declaration | RB-03 Database restore (restore procedure on declaration) | Operations Lead with A9-data-multitenancy-architect input |
| ALERT-06 | Certificate expiry approach | Nearest controller certificate expiry or platform TLS certificate expiry enters the renewal window. Renewal window and expiry period values: Unknown per API-AUTHIDEM Table 2 and HW-IDENTITY duties. Alert fires on approach shape with days-to-expiry value from the certificate register to be | SEV-3 candidate at approach with renewal path recorded; SEV-2 candidate on expired identity in service | Runbook to be (renewal procedure); RB-02 Controller compromise companion on misuse signals | Operations Lead with A10-iot-hardware-architect and A16-cloud-devsecops-architect input |
| ALERT-07 | Audit completeness gap | Reconciliation run shows missing count above zero for the window, or matched count falls below mutation count in QAS-10 terms. Completeness rate stays unreported while the KPI-10 denominator reads Unknown. Missing count threshold: zero for the firing shape; approver records a tolerance value or confirms zero | SEV-2 candidate per QA-GATES QG-08 lines; SEC-IR Tier 2 candidate where a denial cluster joins the gap | Runbook to be (new RB identifier pending) | Operations Lead with A9-data-multitenancy-architect; ACT-11 review pointer |
| ALERT-08 | Notification provider outage and dead-letter surge | Provider handoff failure counts grow per channel, or dead-letter count for one endpoint surges. Per-channel Proposed figures stand in SLI-07 of the companion SLO document. Retry rule value: Unknown per QAS-07 | SEV-3 candidate per channel with alternate delivery recorded; SEV-2 candidate on single-channel outage at cohort scale | Runbook to be (provider outage procedure); RB-04 Broker outage companion on internal queue legs | Operations Lead with A11-messaging-integration-architect input |

Writers state three catalogue duties:

1. **Firing record.** Each firing writes signal values, window bounds, tenant scope in impact, correlation IDs for sampled attempts, severity pointer used, and runbook identifier. The record carries zero secret value (Section 6).
2. **Threshold record.** The owner role records each threshold value, window, and percentile rule in the alert registry to be before a production rule fires. Registry value at issue: Unknown for each alert.
3. **Silence duty.** A silence or maintenance suppression carries scope, start, end, approver role, and reason. Writers record silence handling in the companion SLO document maintenance duties. A silenced alert stays visible in DASH-01 with the silence reference.

## 8. Retention register

Writers hold each retention period as Unknown at issue. A13 owns the retention schedule under DEC-RACI-06 in GOV-RACI with A9 input on store mechanics. Legal hold blocks disposal of held records per INV-31 and INV-32 in the business invariants catalogue, cited in words in DATA-TELEMETRY Section 6. TRADE-05 in ARCH-QAS records a hold-first posture: disposal stays blocked for a class with zero schedule entry.

| Signal class | Retention period at issue | Owner role | Gate on disposal |
|---|---|---|---|
| Application logs (SIG-LOG) | Unknown | A13 with A9 input | Schedule entry plus hold clearance record |
| Metrics raw samples (SIG-MET) | Unknown | A13 with A15 input | Schedule entry plus hold clearance record |
| Metric rollups and aggregates | Unknown | A13 with A15 input | Schedule entry; aggregate supersedes history per DATA-TELEMETRY Section 6 job rules |
| Traces (SIG-TRC) | Unknown | A13 with A15 input | Schedule entry plus hold clearance record |
| Device telemetry raw readings (SIG-TEL) | Unknown per signal class per DATA-TELEMETRY Section 5 | A9 with A13 schedule input | Schedule entry; legal hold on a custody chain blocks chunk drop in hold scope |
| Telemetry rollups | Unknown | A9 with A13 schedule input | Schedule entry |
| Audit stream (SIG-AUD) | Unknown | A13 with Compliance Officer function | Schedule entry plus hold clearance; custody rows follow append-only rules |
| Security log entries | Unknown | A13 with A12-security-architect input | Schedule entry plus hold clearance |
| Alert firing and handoff records | Unknown | Operations Lead with A13 input | Schedule entry plus hold clearance |

Writers set zero period value in this register. A sweep job deletes zero record from a class with an Unknown period. DATA-TELEMETRY Section 3.2 states the same gate for telemetry chunks and rollups.

## 9. Dashboard list

Writers state six dashboards. Access duties follow Section 5.2: a tenant-scoped reader sees tenant-scoped panels; platform-scope readers hold a recorded platform grant with audit records. Each panel states source system, window, and Unknown flags beside values with incomplete definitions.

| ID | Dashboard | Panels (Proposed) | Unknown flags on the face of each panel |
|---|---|---|---|
| DASH-01 | Operations overview | Service availability inputs for SLI-01; error rate per operation; ALERT-01 to ALERT-08 firing state; silence references; queue depth gauges | Service boundary Unknown; burn shape Unknown; threshold registry Unknown |
| DASH-02 | Tenant health | Per-tenant rollups under tenant scope read: request outcomes, validation latency companion panels for SLI-02, assignment latency companion panels for SLI-05, dashboard latency companion panels for SLI-04 | Metric cardinality budget Unknown; workload values PW-01 to PW-09 Unknown |
| DASH-03 | Device fleet | Connected, registered, and active device counts as three separate lines per QA-PERF Section 3; reconnect attempts per window; accepted and dropped message counts; per-facility offline episodes | PW-10 to PW-14 Unknown; reporting interval for KPI-07 Unknown pending operations record |
| DASH-04 | Audit completeness | Mutation count, audit record count, matched count, and missing count per QAS-10 window; reconciliation run state | **Denominator Unknown flag:** KPI-10 expected-event denominator reads Unknown. The panel shows counts and zero completeness rate until A9 with the Compliance Officer function records expected events per actor action |
| DASH-05 | Credential and revocation | Revocation cohort median and p95 with count per KPI-06 calendar-month cohort; lockout and denial counters; device leg companion counts per disconnect step | SLI-03 target Unknown; offline cache validity window and queued-confirmation rule Unknown per QAS-02 |
| DASH-06 | Queues, backup, and certificates | Queue depth and oldest age per queue and channel; last backup success age and last restore drill date; days to nearest certificate expiry per identity class | Queue growth bounds Unknown; backup mechanism and approved cadence Unknown; certificate renewal window Unknown |

Writers state one dashboard duty: each panel carries the SLI identifier from the companion SLO document where a panel feeds an SLI measure. A panel with an Unknown denominator, boundary, or threshold shows the Unknown label beside the value. A screenshot exports zero evidence claim.

## 10. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Log, metrics, and trace product selection and store topology | A16-cloud-devsecops-architect with A15 input | SIG-LOG, SIG-MET, and SIG-TRC store cells stay to be |
| 2 | Trace sampling rates and trace retention mechanics | A15-performance-sre-engineer with A12-security-architect review | SIG-TRC sample shape stays Proposed |
| 3 | Metric registry format and tenant cardinality budget value | A9-data-multitenancy-architect with A15 | Section 5.2 budget duty awaits a value |
| 4 | Alert thresholds, burn shapes, and baseline shapes for ALERT-01 to ALERT-08 | Operations Lead with A15; A9 input on ALERT-07 | Production firing rules stay disabled at Unknown thresholds |
| 5 | Retention periods per signal class in Section 8 | A13-privacy-compliance-specialist with A9 input | Disposal gates hold at blocked for each class |
| 6 | Clock source and device time discipline for telemetry timestamps | A10-iot-hardware-architect with A15 | Device time fields carry model evidence per record |
| 7 | Correlation header name on client-to-gateway calls | A7-dotnet-backend-architect with A12 review per API-AUTHIDEM Section 10 item 4 | First hop field name stays Proposed |
| 8 | Pending runbooks for ALERT-03, ALERT-06, ALERT-07, and ALERT-08 creation and upkeep | Operations Lead with A15; runbook owner A16-cloud-devsecops-architect per OPS-RB-INDEX | Alert rows marked Runbook to be carry zero procedure file at issue; RB-01 to RB-06 in the runbooks folder cover ALERT-01, ALERT-02, ALERT-04, and ALERT-05 per Section 7 |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 11. Traceability and status note

Writers trace SIG-LOG, SIG-MET, and SIG-TRC field duties to API-AUTHIDEM Section 7, SEC-025, and SEC-026. Writers trace SIG-TEL fields to DATA-TELEMETRY Sections 2 to 5 and EVT-01 to EVT-12. Writers trace SIG-AUD duties to SEC-025, INV-34 cited in SEC-IR, and QAS-10 in ARCH-QAS. Writers trace tenant-safe duties to DATA-TENANCY TEN-02, TEN-06, TEN-07, TEN-08, TEN-09, TEN-11, TEN-12, and TEN-14. Writers trace the secret-suppression duty to SEC-026 in SEC-CAT, CTRL-18 in the control and evidence matrix cited in words, and QG-08 in QA-GATES. Writers trace ALERT-01 to QAS-03 and SEC-IR Tier 3 and Tier 4 rows. Writers trace ALERT-02 to KPI-06 in KPI-BA, SLI-03 in QA-PERF, and QAS-02 in ARCH-QAS. Writers trace ALERT-03 to KPI-14 in KPI-BA and SLI-01 in QA-PERF. Writers trace ALERT-04 to PW-16 and PW-20 in QA-PERF and SOAK-03 in QA-PERF Section 7. Writers trace ALERT-05 to QAS-08 in ARCH-QAS. Writers trace ALERT-06 to API-AUTHIDEM Table 2 and SEC-020 duties cited in SEC-IR. Writers trace ALERT-07 to QAS-10 in ARCH-QAS and KPI-10 in KPI-BA. Writers trace ALERT-08 to QAS-07 in ARCH-QAS and SLI-07 in QA-PERF. Writers trace DASH-04 to KPI-10 in KPI-BA. Writers trace severity pointers to QA-GATES Section 5 and SEC-IR Section 2 under DEC-RACI-11 in GOV-RACI.

Writers mark each rule in this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A15-performance-sre-engineer | Initial Phase 13 draft (OPS-OBS): signal catalogue SIG-LOG to SIG-AUD with correlation duties, tenant-safe metric dimensions with TEN pointers, SEC-026 secret-suppression duty with QG-08 pointer, retention register with period values Unknown, alert catalogue ALERT-01 to ALERT-08 with runbook pointers to RB-01 to RB-06 and pending runbooks marked to be, and dashboard list DASH-01 to DASH-06 with KPI-10 denominator Unknown flag on DASH-04 | Pending A16, A14, and A0 review |
