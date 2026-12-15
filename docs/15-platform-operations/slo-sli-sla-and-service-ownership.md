---
id: OPS-SLO
title: LockSys SLO, SLI, SLA, and Service Ownership (OPS-SLO)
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

# LockSys SLO, SLI, SLA, and Service Ownership (OPS-SLO)

Owner: A15-performance-sre-engineer. Reviewers: A16-cloud-devsecops-architect, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers approve zero SLO target, zero error budget value, and zero SLA in this document. Writers claim zero operating service, zero measured month, and zero named operating owner person. The tracked repository holds zero product implementation evidence at the baseline commit in the front matter.

Availability target status, stated at the head of this document: the 99.9 percent availability figure stays unapproved until a measurement model with a stated service boundary, exclusion list, and monitoring source exists in tracked evidence and an operating owner holds accountability for monthly reporting. Writers restate the figure as a Proposed source figure with the KPI-14 boundary in Section 5. Section 8 records the operating owner duties.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources in words in Section 2 and carry zero archive paths in this document.

Checker note for parallel writers: Phase 13 writers produce sibling operations documents in the same run. Writers link the companion [observability and alerting document](observability-and-alerting.md) from this folder. Writers cite sibling Phase 13 documents in words apart from the companion link. Link checks on other sibling Phase 13 paths stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A15 uses this document for Phase 13 activity 6: service ownership, on-call, runbooks pointer, incident severity pointer, escalation pointer, vendor coordination pointer, maintenance windows, and customer communications pointer. A16 supplies hosting operations input. A14 reviews gate alignment for target approval.

Scope in: the SLI register SLI-01 to SLI-10 in Section 4 adopted from QA-PERF; SLO candidates in Section 5; error budget status in Section 6; the SLA statement in Section 7; service ownership per container and per module in Section 8; on-call duties in Section 9; maintenance window duties in Section 10; and customer communication duties in Section 11. Scope out: incident tier definitions, breach workflow text, runbook procedure steps, and measurement tooling. SEC-IR owns tiers and workflow text. The runbooks folder owns procedure steps. The companion observability document owns signal production for each SLI measure.

Writers mark each target Proposed source figure or Unknown. Writers hold each error budget value as Unknown. Writers state zero SLA claim (Section 7).

## 2. Sources in words

Writers adopt SLI-01 to SLI-10, PERF-01 to PERF-10, PW-01 to PW-22, and the uptime status paragraph from the [performance, load, and soak test plan](../14-quality/performance-load-and-soak-test-plan.md) (QA-PERF). Writers take QAS-01 to QAS-10 response measures from the [quality attribute scenarios document](../05-architecture/quality-attribute-scenarios.md) (ARCH-QAS). Writers take KPI-06, KPI-10, and KPI-14 counting rules from the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) (KPI-BA). Writers take incident tiers, detection inputs, containment duties, and breach workflow structure from the [incident response and security operations document](../12-security/incident-response-and-security-operations.md) (SEC-IR). Writers take gate QG-14 target approval duties and SEV-1 to SEV-4 labels from the [quality gates and release criteria document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES). Writers take container identifiers CONT-01 to CONT-13 from the [container architecture document](../05-architecture/container-architecture.md) (ARCH-CONT) and module accountable roles MOD-01 to MOD-15 from the [module and dependency rules document](../05-architecture/module-and-dependency-rules.md) (ARCH-MODRULES). Writers take decision classes DEC-RACI-01 to DEC-RACI-13 and the escalation ladder from the [decision rights and RACI document](../00-governance/decision-rights-and-raci.md) (GOV-RACI). Writers take stakeholder role duties STK-37, STK-38, STK-39, and STK-45 from the [stakeholder register](../01-product/stakeholder-register.md) (STK-REG).

## 3. Reading rules

**Adoption rule.** Writers restate each SLI from QA-PERF Section 8 with definition, boundary, and window. Writers change zero definition at adoption. QA-PERF carries target status and approver roles per SLI. Section 5 records the Sponsor pending approval gate from QA-GATES QG-14 on top of the QA-PERF approver roles.

**Target status.** Writers mark a target Proposed source figure where a source row states a value with a boundary. Writers mark a target Unknown where a source row states zero value or states a value with a missing percentile rule, workload value, or denominator. A Proposed source figure carries zero approval.

**Error budgets.** Writers hold each error budget value as Unknown. Approvers set a budget value with an approved SLO value, boundary, window, and operating owner. Burn alerting in the companion observability document uses ALERT-03 placeholder shape until a budget record lands.

**Ownership reading.** Section 8 names accountable roles from GOV-RACI decision classes and responsible roles from delivery assignments. Persons for each role read Unknown at issue. The Sponsor records names in the canonical decision log per GOV-RACI Section 6. A delivery role grant confers zero runtime authorization and a runtime role grant confers zero delivery authority per GOV-RACI principle 5.

## 4. SLI register adopted from QA-PERF

Writers adopt SLI-01 to SLI-10 from QA-PERF Section 8. Each row restates definition, boundary, and window. Workload inputs carry PW identifiers from QA-PERF Section 4 with values Unknown at issue. Error budget stays Unknown in each row (Section 6).

| SLI ID | Measure (definition) | Boundary | Window | Workload inputs |
|---|---|---|---|---|
| SLI-01 | Service availability: available service minutes divided by total service minutes in the window | Service boundary Unknown; exclusions for planned maintenance and dependency failures Unknown; monitoring source Unknown (service monitoring record to be) | Calendar month per KPI-14 in KPI-BA | Production traffic shape Unknown; PW-21 duration rule for test windows |
| SLI-02 | Credential validation decision latency | Validation service receipt timestamp to decision timestamp at the same service; device time and network transit outside the boundary | Benchmark run window per PW-21; production cohort window Unknown pending operations record | PW-01, PW-02, PW-03 |
| SLI-03 | Credential revocation latency, platform leg | Revocation record timestamp to invalidation effective timestamp per credential per KPI-06. Device leg reports apart with disconnect duration per record | Calendar-month cohort opened in the month; report median and p95 with count | PW-04 |
| SLI-04 | Dashboard payload latency | Authenticated request receipt to complete payload dispatch at the dashboard service; browser render time and network transit outside the boundary | Benchmark run window per PW-21; production cohort window Unknown pending operations record | PW-05, PW-06, PW-07, PW-22 |
| SLI-05 | Assignment decision latency | Assignment request receipt to decision dispatch at the assignment service; search steps inside the service count in the decision latency | Benchmark run window per PW-21; production cohort window Unknown pending operations record | PW-07, PW-08, PW-09 |
| SLI-06 | Connected device capacity with ingestion acceptance | Concurrent connected devices sustained over the run window; companion boundary gateway receipt to durable store timestamp per message with accepted rate and dropped count | Benchmark run window per PW-21; production window Unknown pending operations record | PW-10, PW-11, PW-12, PW-13, PW-14 |
| SLI-07 | Notification dispatch latency per channel | Notification record creation timestamp to provider handoff acknowledgement timestamp; handset and inbox delivery outside the boundary | Calendar-month cohort per channel for production reporting; test window per PW-21 | PW-16, PW-17 |
| SLI-08 | Telemetry queryable latency | Ingestion record timestamp to query return timestamp for the same record | Calendar-month production window; test window per PW-21 | PW-20; PW-10, PW-11, PW-12 for ingest shape |
| SLI-09 | Audit durability and search | Durability boundary: mutation commit timestamp to audit record queryable after restart in the test scenario. Search boundary per PERF-09 in QA-PERF: query receipt to complete result dispatch at the audit query service | Test scenario window plus calendar-month cohort per KPI-10 for production counts | PW-18, PW-20 |
| SLI-10 | Row-level security overhead | Per-query execution time at the data layer in paired active-policy against inactive-baseline runs in rung T per QA-PERF Section 6 | Benchmark run window per PW-21 | PW-22; query set and policy-count matrix inputs Unknown per QA-PERF Section 6 |

Writers record the active device count, connected device count, and accepted message count as three separate lines for SLI-06 reporting per QA-PERF Section 3. A connected device can sit idle with zero accepted messages in a window. An SLI-06 report with a merged count fails review.

## 5. SLO candidates

Writers list one candidate row per SLI. Target status carries Proposed source figure or Unknown. Approver for adoption into operations: Sponsor pending a canonical decision log entry per QG-14 in QA-GATES. Each row also names the recommending approver role from QA-PERF. A candidate row grants zero approved target. A run record measured against a Proposed source figure records zero pass verdict on target value (QG-14 verdict rule in QA-GATES).

| SLI ID | SLO candidate (target Proposed source figure or Unknown) | Boundary and window carried from Section 4 | Status | Approver |
|---|---|---|---|---|
| SLI-01 | 99.9 percent available service minutes per calendar month at the KPI-14 boundary: available minutes divided by total service minutes | Calendar month; service boundary, exclusions, and monitoring source each Unknown | Proposed source figure, unapproved. Source: QA-PERF Section 8, NFR-110 and TR-15 in the nonfunctional requirements catalogue cited in words in QA-PERF, KPI-14 charter source target flagged C-12 in KPI-BA | Sponsor pending; recommending roles: Operations Lead with Product Owner approval |
| SLI-02 | p95 latency under 200 ms | Validation service receipt to decision at the same service; device time and network transit outside | Proposed target. Source: PERF-01 in QA-PERF, NFR-101 and TR-03 cited in QA-PERF, QAS-01 in ARCH-QAS | Sponsor pending; recommending roles: Product Owner with A15 and A14 |
| SLI-03 | Unknown | Revocation record to invalidation effective per credential; calendar-month cohort, median and p95 with count | Unknown target. Source: KPI-06 in KPI-BA, NFR-109 and TR-29 cited in QA-PERF, QAS-02 in ARCH-QAS | Sponsor pending; recommending roles: Compliance Officer function with Product Owner approval |
| SLI-04 | p95 latency under 2 seconds at the 1,000 locker basis | Authenticated request receipt to complete payload dispatch at the dashboard service | Proposed target at the stated basis. Source: PERF-03 in QA-PERF, NFR-104 and TR-01 cited in QA-PERF | Sponsor pending; recommending roles: Product Owner with A15 and A14 |
| SLI-05 | p95 latency under 500 ms | Assignment request receipt to decision dispatch at the assignment service | Proposed target. Source: PERF-04 in QA-PERF, NFR-103 and TR-05 cited in QA-PERF | Sponsor pending; recommending roles: Product Owner with A15 and A14 |
| SLI-06 | 10,000 or more concurrent connected devices sustained over the run window. Ingestion latency candidate: Unknown | Count boundary in Section 4; companion gateway receipt to durable store boundary per message | Proposed target for the count; Unknown for ingestion latency. Source: PERF-05 in QA-PERF, NFR-105, TR-02, and TR-13 cited in QA-PERF, QAS-03 in ARCH-QAS | Sponsor pending; recommending roles: Product Owner with A15 and A14 with PW-10 to PW-14 values |
| SLI-07 | Per channel at the Section 4 boundary: email within 30 seconds, SMS within 60 seconds, push within 10 seconds, webhook within 30 seconds. In-app candidate: Unknown | Notification record creation to provider handoff acknowledgement; calendar-month cohort per channel | Proposed targets per channel; Unknown for in-app. Source: PERF-08 in QA-PERF, NFR-112 and TR-31 cited in QA-PERF, QAS-07 in ARCH-QAS | Sponsor pending; recommending roles: Product Owner with A15 and A14 |
| SLI-08 | Queryable within 5 minutes from ingestion. Percentile rule: Unknown | Ingestion record timestamp to query return timestamp for the same record | Proposed source figure with percentile rule Unknown. Source: PERF-07 in QA-PERF, NFR-106 and TR-06 cited in QA-PERF | Sponsor pending; recommending roles: Product Owner with A15 and A14 with the percentile decision |
| SLI-09 | Unknown | Durability and search boundaries in Section 4; KPI-10 denominator Unknown | Unknown target. Source: PERF-09 in QA-PERF, NFR-113 and TR-32 cited in QA-PERF, KPI-10 in KPI-BA | Sponsor pending; recommending roles: A9-data-multitenancy-architect with Compliance Officer approval |
| SLI-10 | p95 delta under 5 ms per query in paired runs | Per-query execution time at the data layer, active policy against inactive baseline, same fixtures | Proposed target with zero benchmark evidence at issue. Source: QA-PERF Section 6, NFR-108 and TR-08 cited in QA-PERF, TRADE-02 in ARCH-QAS | Sponsor pending; recommending roles: A9 with A15 and A14 |

Writers state the availability hold in full: SLI-01 stays unapproved until (a) a measurement model states the service boundary, the exclusion list for planned maintenance and dependency failures, and the monitoring source, and (b) an operating owner holds accountability for monthly reporting with a named person recorded in the canonical decision log. The Operations Lead role label in KPI-BA names an approver role for the boundary decision. A role label supplies zero operating owner evidence. Section 8 assigns the operating duties to roles. Section 12 lists the missing records.

## 6. Error budgets

Writers record each error budget value as Unknown for SLI-01 to SLI-10. An error budget record needs an approved SLO value, the Section 4 boundary, the Section 4 window, and an operating owner for monthly reporting. Each element reads Unknown or Proposed at issue in Section 5. Writers set zero budget value and zero burn threshold value in this document.

The budget-setting duty sits with the recommending approver roles in Section 5 with Sponsor approval recorded in the canonical decision log. A15 records measured values per window in the signal feeds of the companion observability document. A budget breach record needs the measured numerator, the denominator from the Section 4 boundary, the window dates, and the budget value reference. A breach record citing a Proposed source figure as the budget basis records Fail under QG-14.

## 7. SLA statement

Writers state the SLA position in full:

- **Zero SLA exists at issue.** Writers claim zero service level agreement for LockSys service levels.
- **Zero SLA value stands in this document.** The 99.9 percent figure in Section 5 carries Proposed source figure status with KPI-14 boundary gaps. A sales statement, a tenant contract draft, and a support script cite the figure with the Proposed label and the boundary Unknown flags from Section 4.
- **Missing elements.** An SLA needs an approved SLO, an accountable operating owner with a named person, a measurement model with boundary and exclusions, and a countersigning party record. Each element reads Unknown at issue.

A countersigned tenant agreement with service level terms creates an SLA record outside this document. Writers record each such agreement as a contract record with parties, approved SLO reference, measurement model reference, remedy terms, and decision log entry. Writers claim zero contract record at issue. Legal Counsel holds standards applicability duties under DEC-RACI-12 in GOV-RACI. Contract drafting sits outside this document scope.

## 8. Service ownership

Writers assign one accountable role per container in Table 1 and one accountable role per module in Table 2. Accountable roles come from GOV-RACI decision classes. Responsible roles carry delivery assignments from STK-REG and ARCH-MODRULES. All assignments carry Proposed status. Persons read Unknown for each role. The Sponsor records names in the canonical decision log.

Writers state the operating owner duty for the platform: the Operations Lead role holds incident response plan and severity decisions under DEC-RACI-11 and holds monthly SLO reporting duties proposed in Section 5. A named person for the Operations Lead role reads Unknown at issue. SLO monthly reporting stays unstarted until the Sponsor records the person and the boundary record lands (Section 5 availability hold).

### 8.1 Container ownership

| Container | Accountable role (GOV-RACI) | Responsible role (Proposed) | Decision classes in scope |
|---|---|---|---|
| CONT-01 Office web | Product Owner | Frontend engineer (STK-31) with A15 input on dashboard signals | DEC-RACI-01 scope; DEC-RACI-11 operations for incidents |
| CONT-02 Operator PWA | Product Owner | Mobile and PWA engineer (STK-32) | DEC-RACI-01 scope; DEC-RACI-05 access policy for field surfaces |
| CONT-03 Recipient web and PWA | Product Owner | Frontend engineer (STK-31) | DEC-RACI-01 scope |
| CONT-04 Vendor kiosk | Product Owner for platform screens; IoT and Hardware Architect (A10) for device profile evidence | IoT and embedded engineer (STK-35) with vendor counterpart per model | DEC-RACI-07 hardware compatibility; DEC-RACI-01 scope |
| CONT-05 Operator and integrator CLI | Product Owner | API and integration engineer (STK-33) | DEC-RACI-01 scope; DEC-RACI-05 access policy |
| CONT-06 Platform API host | Operations Lead for operation; System Architect for structure decisions | SRE and operations engineer (STK-38) with backend engineer (STK-30); A15 for performance signals; A16 for hosting signals | DEC-RACI-11 incidents; DEC-RACI-02 deployment; DEC-RACI-03 runtime; DEC-RACI-10 release |
| CONT-07 Device gateway | Operations Lead | IoT and embedded engineer (STK-35) with A15 input on ingestion signals | DEC-RACI-11 incidents; DEC-RACI-07 hardware compatibility |
| CONT-08 Background workers | Operations Lead | SRE and operations engineer (STK-38) with backend engineer (STK-30) | DEC-RACI-11 incidents; DEC-RACI-10 release for job changes |
| CONT-09 PostgreSQL 16 | Operations Lead for operation; Privacy and Compliance Specialist (A13) for retention schedule | Data engineer (STK-34) with A9-data-multitenancy-architect | DEC-RACI-06 data protection and retention; DEC-RACI-11 incidents |
| CONT-10 TimescaleDB telemetry store | Operations Lead for operation; A13 for retention schedule | Data engineer (STK-34) with A9 input | DEC-RACI-06 retention; DEC-RACI-11 incidents |
| CONT-11 Redis 7 | Operations Lead | SRE and operations engineer (STK-38) | DEC-RACI-11 incidents; DEC-RACI-02 deployment |
| CONT-12 RabbitMQ broker | Operations Lead | SRE and operations engineer (STK-38) with A11-messaging-integration-architect input | DEC-RACI-11 incidents; DEC-RACI-02 deployment |
| CONT-13 MQTT broker | Operations Lead | SRE and operations engineer (STK-38) with IoT engineer (STK-35) input | DEC-RACI-11 incidents; DEC-RACI-07 hardware compatibility for device leg evidence |

Writers record vendor ownership for CONT-04 software and firmware per ARCH-CONT Section 5. Vendor capability claims per model carry zero weight in ownership records until a device profile record states values under DEC-RACI-07.

### 8.2 Module ownership

Table 2 restates module accountable roles from ARCH-MODRULES Section 7. The GOV-RACI column names the decision class holding the escalation and approval path for the module in operation.

| Module | Module accountable role (Proposed) | GOV-RACI decision class in scope |
|---|---|---|
| MOD-01 Tenants | A9-data-multitenancy-architect | DEC-RACI-06 data protection and retention for tenant lifecycle records |
| MOD-02 Facilities | A10-iot-hardware-architect | DEC-RACI-07 hardware compatibility for device registration facts |
| MOD-03 Assignment Engine | A6-domain-module-architect | DEC-RACI-04 business rules |
| MOD-04 Access Credentials | A6-domain-module-architect | DEC-RACI-05 access policy and credential rules (Compliance Officer accountable) |
| MOD-05 Parcels | A6-domain-module-architect | DEC-RACI-04 business rules |
| MOD-06 IT Assets | A6-domain-module-architect | DEC-RACI-04 business rules |
| MOD-07 Evidence | A6-domain-module-architect | DEC-RACI-06 retention for custody and hold state; DEC-RACI-05 for clearance facts |
| MOD-08 Keys | A6-domain-module-architect | DEC-RACI-04 business rules |
| MOD-09 Rentals | A6-domain-module-architect | DEC-RACI-04 business rules; DEC-RACI-09 pricing facts consumed from MOD-15 |
| MOD-10 Billing | A17-commercial-billing-analyst | DEC-RACI-09 pricing and billing rules (Finance Lead accountable) |
| MOD-11 Maintenance | A6-domain-module-architect | DEC-RACI-04 business rules; DEC-RACI-08 emergency access where maintenance mode interacts with door operations |
| MOD-12 Notifications | A11-messaging-integration-architect | DEC-RACI-04 business rules for dispatch facts |
| MOD-13 Identity and Users | A12-security-architect | DEC-RACI-05 access policy (Compliance Officer accountable) |
| MOD-14 Integrations | A11-messaging-integration-architect | DEC-RACI-05 access policy for partner credentials |
| MOD-15 Pricing Plans | A17-commercial-billing-analyst | DEC-RACI-09 pricing and billing rules (Finance Lead accountable) |

Writers state one boundary rule for Table 2: a module accountable role owns boundary decisions and rule violations in module code per ARCH-MODRULES Section 7. The GOV-RACI accountable role owns the decision class record in the canonical decision log. Governance forums and the escalation ladder sit in GOV-RACI Section 4. Writers create zero rival approval path in this table.

## 9. On-call duties (Proposed)

Writers propose the rota shape and record duties in this section. Values for rota size, shift length, response times, and compensation read Unknown at issue. Persons for each role read Unknown. SEC-IR Section 9 item 5 assigns roster names to the Operations Lead with Sponsor recording in the canonical decision log.

**Rota shape (Proposed).** Each shift carries one primary responder role and one secondary responder role. The Incident Commander role per DEC-RACI-11 joins Tier 1 and Tier 2 incidents per SEC-IR Section 2. The Operations Lead holds accountable ownership for the rota and for severity decisions. Support intake routes through the Support Lead role (STK-45) for holder cases. A tenant runtime role holds zero rota duty under GOV-RACI principle 5: Site Manager (ACT-03) and Technician (ACT-08) duties cover site outcomes per SEC-IR Section 8, and rota membership covers delivery roles.

**Handoff record.** The outgoing responder writes one handoff record per shift with these fields:

| Field | Entry duty |
|---|---|
| Open alerts | Alert identifiers from the companion observability catalogue with firing state and runbook identifier |
| Open incidents | Incident tier per SEC-IR Section 2, containment state, next action with owner role |
| Revocation and device risks | Cohort lag state for SLI-03, fleet offline episodes, certificate approach state for ALERT-06 |
| Maintenance and change state | Active maintenance windows per Section 10, pending change records, silence references |
| Vendor state | Provider outage state per channel, vendor ticket references with notice periods Unknown per SEC-IR Section 6 |
| Decision references | Canonical decision log entries opened or resolved in the shift, with maker and date |

The handoff record carries zero secret value per SEC-026 duties in the companion observability document. Tenancy scope for the record covers platform-scope operations facts. A site-scope handoff note for ACT-03 carries zero cross-tenant record content.

**Escalation pointer.** Writers take escalation shape from two sources with zero rival ladder in this document: incident tiers Tier 1 to Tier 4 and containment order from SEC-IR Section 2, and the four-level escalation ladder from GOV-RACI Section 4 (working level, specialist forum, Steering Committee, Executive Sponsor). Alert severity pointers SEV-1 to SEV-4 come from QA-GATES Section 5 through the companion observability catalogue. The Operations Lead confirms tier and severity assignment per incident record under DEC-RACI-11. Threshold values for tier boundaries and response times read Unknown per SEC-IR Section 9 item 1.

**Drill duty (Proposed).** The Operations Lead schedules incident drills covering the runbook identifiers in Section 7 of the companion observability catalogue (RB-01 to RB-06 in the runbooks folder at issue, plus pending runbooks marked to be). Each drill record names scenario, participants by role, timeline from record timestamps, and corrective actions with owner roles per SEC-IR Section 7. Drill evidence at issue: none.

## 10. Maintenance window duties

Writers state maintenance window record duties. Window clock times, time zones, notice lead times, and freeze durations read Unknown at issue. Change approval sits with the Release Manager under DEC-RACI-10 and incident authority sits with the Operations Lead under DEC-RACI-11.

**Window record fields.** Each planned maintenance record carries: scope by container and module identifiers from Section 8; start timestamp and end timestamp with time zone named; affected tenant scope; customer notice reference per Section 11; rollback trigger and rollback owner role; and the KPI-14 exclusion claim with excluded minutes listed apart per QAS-09 in ARCH-QAS. An exclusion claim walks with the maintenance record into monthly availability reporting. Monthly reporting carries excluded minutes as a separate line and zero exclusion minute inside available minutes.

**Availability accounting guard.** Writers hold the exclusion list as Unknown at issue. The SLI-01 measurement model needs an approved exclusion list before first monthly reporting (Section 5 hold). A maintenance record with zero exclusion reference records zero excluded minutes. Writers bar a retroactive exclusion entry after month close in the Proposed duty: the Operations Lead records corrections as a new reporting line with reason and decision log reference.

**Device and site maintenance.** Site maintenance mode entry and exit follow EVT-09 and EVT-10 records per DATA-TELEMETRY Section 4.1. ACT-03 owns site outcomes and ACT-10 owns device fault facts per SEC-IR Section 8. A window touching door operations carries fail-closed handling per SEC-IR Section 4 door operations row. Writers claim zero maintenance procedure text in this document; runbook files own steps.

**Freeze and conflict duties (Proposed).** The Operations Lead records freeze windows for release candidates under DEC-RACI-10. A maintenance window overlapping a freeze needs a decision log entry with maker, date, and scope. Overlapping windows for CONT-06 and CONT-07 carry one combined record with container scope listed per container.

## 11. Customer communication duties

Writers take breach and incident communication structure from SEC-IR Sections 5 and 7. Writers add zero timeline value and zero recipient rule in this section. Legal Counsel owns applicability determinations, notification duties, recipients, and deadlines per jurisdiction and data class under DEC-RACI-12. A13 prepares facts, routes records to counsel, and executes notices per recorded determinations per SEC-IR Section 5.

Writers state operational communication duties for service incidents with zero legal conclusion:

1. **Notice content fields.** Each customer notice record carries incident identifier, affected service scope by container or tenant scope, start timestamp from incident records, impact in plain words, next update trigger, and handoff contact role. Content carries zero credential value, zero secret value, and zero foreign tenant record per SEC-026 and TEN duties.
2. **Tenant scope guard.** A tenant-scoped notice covers the notified tenant scope and zero second tenant scope fact. Platform-scope notices carry a platform grant reference and an audit record per export batch duty in SEC-IR Section 7.
3. **Update cadence.** Update interval values read Unknown pending Operations Lead ruling with Legal Counsel determinations where a breach record exists. Each update writes a timeline entry joining the incident record through trace identifier per SEC-IR Section 7 step 1.
4. **Closure record.** Closure carries return-to-service timestamps, KPI-06 cohort reference where revocation ran, corrective action identifiers with owner roles, and post-incident review reference per SEC-IR Section 7. A closure notice claims zero SLA remedy outcome while Section 7 holds zero SLA at issue. Remedy handling sits in contract records outside this document.

Vendor coordination for customer notices follows SEC-IR Section 6: vendor incident intake enters through contract notice terms with notice periods Unknown per contract. Writers name provider candidates in words in SEC-IR. Writers approve zero provider flow from a notice record.

## 12. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | SLI-01 service boundary, exclusion list, and monitoring source record | Operations Lead with Product Owner approval; Sponsor pending adoption | Availability reporting stays unstarted; SLI-01 target stays unapproved |
| 2 | Named operating owner person for monthly SLO reporting | Sponsor records name and date in the canonical decision log | Role assignments in Section 8 hold at role strength |
| 3 | SLO target approvals for SLI-01 to SLI-10 with workload and percentile values | Sponsor pending; recommending roles per Section 5 | Section 5 candidates hold at Proposed source figure or Unknown |
| 4 | Error budget values and burn shapes for SLI-01 to SLI-10 | Recommending approver roles in Section 5 with Sponsor approval | ALERT-03 in the companion document holds placeholder shape |
| 5 | Workload values PW-01 to PW-22 and percentile decisions for SLI-08 and SLI-10 | Product Owner with A15 and A14; A9 input on data rows per QA-PERF Section 4 | Benchmark and production cohort verdicts wait for values |
| 6 | Expected audit events per actor action for the KPI-10 denominator | A9 with Compliance Officer function | SLI-09 reports counts with zero completeness rate |
| 7 | On-call rota size, shift shape, response times, and named roster | Operations Lead with Sponsor recording per SEC-IR Section 9 item 5 | Section 9 holds shape with zero schedule values |
| 8 | Maintenance window clock times, notice lead times, and freeze durations | Operations Lead with Release Manager under DEC-RACI-10 | Window records hold fields with zero schedule values |
| 9 | Customer notice channels, templates, and update intervals | Operations Lead with A13 input; Legal Counsel determinations on breach records | Section 11 holds content fields with zero channel values |
| 10 | SLA contract records with countersigning parties and remedy terms | Legal Counsel under DEC-RACI-12 with Sponsor signature path per GOV-CONSULT duties cited in SEC-IR Section 6 | Section 7 holds zero SLA claim |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 13. Traceability and status note

Writers trace Section 4 to QA-PERF Section 8 and PW-01 to PW-22 in QA-PERF Section 4. Writers trace Section 5 targets to PERF-01 to PERF-10 in QA-PERF, QAS-01 to QAS-10 in ARCH-QAS, KPI-06 and KPI-14 in KPI-BA, and QG-14 in QA-GATES for the Sponsor pending approval gate. Writers trace Section 6 duties to QA-PERF Section 8 error budget column. Writers trace Section 7 to QA-PERF Section 8 SLA paragraph and DEC-RACI-12 in GOV-RACI. Writers trace Table 1 to CONT-01 to CONT-13 in ARCH-CONT, STK-31 to STK-39 in STK-REG, and DEC-RACI-02, DEC-RACI-03, DEC-RACI-05, DEC-RACI-06, DEC-RACI-07, DEC-RACI-10, and DEC-RACI-11 in GOV-RACI. Writers trace Table 2 to MOD-01 to MOD-15 and Section 7 accountable roles in ARCH-MODRULES with GOV-RACI decision classes. Writers trace Section 9 to SEC-IR Sections 2, 7, and 9 and GOV-RACI Section 4 escalation ladder. Writers trace Section 10 to QAS-09 in ARCH-QAS, EVT-09 and EVT-10 in DATA-TELEMETRY cited in words, and SEC-IR Section 4. Writers trace Section 11 to SEC-IR Sections 5, 6, and 7 and DEC-RACI-12 in GOV-RACI.

Writers mark each rule in this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Product implementation evidence in the tracked repository: none. Writers claim an approved SLO, an approved error budget, and an SLA for zero counts.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A15-performance-sre-engineer | Initial Phase 13 draft (OPS-SLO): SLI-01 to SLI-10 adopted from QA-PERF with boundaries, windows, and error budgets Unknown; SLO candidates at Proposed source figure or Unknown with Sponsor pending approval; zero SLA statement; container and module ownership tables from GOV-RACI classes; Proposed on-call, maintenance window, and customer communication duties with SEC-IR pointers | Pending A16, A14, and A0 review |
