---
id: OPS-CAPACITY
title: LockSys Capacity, Performance, and Cost Model
status: draft
owner: A16-cloud-devsecops-architect
reviewers:
  - A9-data-multitenancy-architect
  - A15-performance-sre-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "d048e97d21b6993376faa212124a3eeaa33abc15"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 42010
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Capacity, Performance, and Cost Model (OPS-CAPACITY)

Owner: A16-cloud-devsecops-architect. Reviewers: A9-data-multitenancy-architect, A15-performance-sre-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim a measured capacity value for zero units in this document. Writers claim a unit price for zero metering units in this document. Measured baseline at issue: none. The tracked repository holds zero product implementation evidence at the baseline commit named in the front matter, and this model records zero production load.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources in words in Section 2 and carry zero archive paths in this document.

Checker note for parallel writers: Phase 13 writers produce sibling operations documents in the same run. Writers reference sibling Phase 13 documents by label in words and link no sibling Phase 13 file from this document until the Phase 13 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration.

## 1. Purpose and scope

A16-cloud-devsecops-architect owns this model for Phase 13 activities 8 and 9: the capacity model across app and API concurrency, database connections and query profiles, broker throughput, cache memory and eviction, telemetry ingestion, external providers, connected devices, active devices, and reconnection bursts; and the cost allocation, tagging, usage metering, and cost governance position. A9-data-multitenancy-architect supplies database, query profile, and data volume inputs. A15-performance-sre-engineer supplies the PERF run record inputs from the performance test plan.

Scope in: the capacity unit register in Section 4; the headroom policy in Section 5; allocation tags, metering sources, the unit cost register, cost governance duties, and the showback stance in Sections 6 to 9. Scope out: benchmark method design, pass verdicts per scenario, SLO operation, deployment placement, and backup duties. The performance test plan owns benchmark method and verdicts. Sibling Phase 13 documents own SLO operation and deployment placement in words at issue. The backup and disaster recovery document (OPS-DR) owns restore duties.

Writers state each current capacity value as Unknown in Section 4. Writers state each scaling lever as Proposed in Section 4. Writers state each unit cost as Unknown in Section 8. Writers invent zero numeric capacity value and zero price in this document. Writers restate source Proposed figures in Section 4 with a source label and a boundary, and writers mark each source figure Proposed.

## 2. Sources in words

Writers take workload parameters PW-01 to PW-22, scenarios PERF-01 to PERF-10, soak shapes SOAK-01 to SOAK-04, SLI candidates SLI-01 to SLI-10, and benchmark record fields from the [performance, load, and soak test plan](../14-quality/performance-load-and-soak-test-plan.md) (QA-PERF). Writers take database host shape, query profile, tenant fixture, and row-level security overhead inputs from QA-PERF Section 6 and parameter PW-22, with A9-data-multitenancy-architect as supplier role. Writers take node duties, scaling units, failure domain placement, and dual-mode operation from the [deployment architecture document](../05-architecture/deployment-architecture.md) (ARCH-DEPLOY) Sections 2, 3, and 6. Writers take provider names and named-only status from ARCH-DEPLOY trust companion references and the resilience plan entry RES-07: Stripe for payment processing, SendGrid for email, and Twilio for SMS, each name carrying zero contract claim. Writers take cache loss inputs from entry RES-04 and register row REC-10 in the [resilience and recovery test plan](../14-quality/resilience-and-recovery-test-plan.md) (QA-RESIL). Writers take evidence status meanings from the [evidence and traceability framework](../00-framework/evidence-and-traceability.md).

## 3. Counting rules

Writers carry three device counts as separate lines in each capacity record, per QA-PERF Section 3:

- Registered device: one device record in registered status.
- Connected device: one device holding a live connection session at a stated instant, or holding a live session across a stated sustained-load window.
- Active device: one registered device with an accepted telemetry record in the reporting window, with accepted command or event traffic counted in a companion line where a scenario drives command traffic.

A tester reports a registered count, a connected count, and an active count as three separate lines per record. A connected device can hold a live session with zero accepted messages in a window. An active count drives message rate workload. A connected count drives session, broker, and gateway connection workload. Writers map a source connected count to the count boundary in QA-PERF PERF-05 and writers state the boundary in each record. Writers state a reconnect burst multiplier as a ratio with named parts: peak reconnect attempts per second in a stated bucket divided by steady reconnect attempts per second in the same run record. Writers hold the multiplier value as Unknown in Section 4.

Writers count telemetry ingestion on the boundary in QA-PERF PERF-07: gateway receipt timestamp to durable store timestamp per message, with accepted records per second and dropped record count over the run window. Writers count provider dispatch on the boundary in QA-PERF PERF-08: notification record creation timestamp to provider handoff acknowledgement timestamp, with handset and inbox delivery outside the boundary.

## 4. Capacity unit register

Writers state one row per capacity unit. Column three states the current value on the evidence at issue. Column four states the source figure where a source row names a Proposed target, with the boundary in the same cell. Column five names the measurement source for a future value. Column six states a Proposed scaling lever. A14-qa-verification-engineer counts a value as evidence with a complete PERF run record under QA-PERF Section 9. A run record with a missing field supports zero capacity claim in this model.

| Unit ID | Capacity unit | Current value | Source figure (Proposed, with boundary) | Measurement source | Scaling lever (Proposed) |
|---|---|---|---|---|---|
| OPS-CAP-01 | App and API concurrency: validations per second (PW-01), concurrent dashboard viewers (PW-05), assignment requests per second (PW-08), and realtime connections (PW-15) | Unknown | Validation decision p95 under 200 ms, boundary validation request receipt to decision at the validation service per PERF-01. Dashboard p95 under 2 seconds at the 1,000 locker basis, boundary authenticated request receipt to complete payload dispatch per PERF-03. Assignment decision p95 under 500 ms, boundary assignment request receipt to decision dispatch per PERF-04. Each figure Proposed with zero measured baseline | PERF-01, PERF-03, and PERF-04 run records with workload values PW-01 to PW-09 and PW-15, plus SOAK-01 bucket series | A16 proposes a replica count step per tier after a run record shows saturation, per the scaling unit row in ARCH-DEPLOY Section 2. Replica count values read Unknown |
| OPS-CAP-02 | Database connections and query profiles: connection count, concurrent sessions, queries per second, query plan set, and tenant fixture volume (PW-22) | Unknown | Row-level security p95 delta under 5 ms per query, boundary per-query execution time at the data layer in paired active-policy against inactive-baseline runs per QA-PERF Section 6. Figure Proposed with zero benchmark result | PERF-03, PERF-04, PERF-09, and PERF-10 run records plus the Section 6 paired benchmark record, with query plan captures and A9 tenant fixture counts | A16 proposes a connection pool sizing review and a replica placement review after each run record, with A9 input on the query set. Pool sizing values and replica mode values read Unknown |
| OPS-CAP-03 | Broker throughput: device gateway broker sessions and messages, and internal platform message traffic | Unknown | Connected device count target Proposed via PERF-05, boundary in OPS-CAP-07. Broker product for the device leg reads Unknown in ARCH-DEPLOY Section 2 | PERF-05, PERF-06, and PERF-07 run records with accepted messages per second, dropped message count, reconnect count, and broker configuration identifiers per QA-PERF Section 9 | A16 proposes a gateway and broker capacity step after a run record shows drop or queue growth. Node counts and session capacity values read Unknown |
| OPS-CAP-04 | Cache memory and eviction: resident memory, hit and miss counts per tenant namespace, evicted key counts, and re-warm counts | Unknown | Zero source figure. Cache tier selection stands as Proposed in ARCH-DEPLOY Section 2, and tolerance values read Unknown per REC-10 in OPS-DR | RES-04 run record in QA-RESIL with per-namespace hit and miss counts and re-warm timestamps, plus PERF run records for cache-dependent paths in OPS-CAP-01 | A16 proposes a cache memory sizing review and an eviction policy review with A9 and A14 after a RES-04 record. Memory values and eviction policy values read Unknown |
| OPS-CAP-05 | Telemetry ingestion: accepted records per second, payload size per message class (PW-12), stored volume, and retention days in the fixture (PW-20) | Unknown | Ingestion rate target Unknown, since source rows give a device count with zero message rate. Queryable bound Proposed source figure: within 5 minutes from ingestion to query return, percentile rule Unknown per PERF-07 | PERF-07 run record with ingest rate, payload size, stored volume, retention value in the fixture, accepted and dropped counts, and SOAK-02 bucket series | A16 proposes an ingestion gateway capacity step and a store sizing review with A9 after a PERF-07 record. Retention values and replication values read Unknown |
| OPS-CAP-06 | External provider quotas: payment transactions (Stripe, named only), email sends (SendGrid, named only), and SMS sends (Twilio, named only), with notifications per second per channel and fan-out multiplier (PW-16) | Unknown | Dispatch targets Proposed per channel to provider handoff: email within 30 seconds, SMS within 60 seconds, push within 10 seconds, and webhook within 30 seconds per PERF-08. Provider rate limits read Unknown per PW-17 | PERF-08 run records with per-channel counts, failure counts, fan-out multiplier in the fixture, and provider endpoint identity in the run record. Contract records supply quota facts after contract work lands | A16 proposes a quota step through a contract record after a PERF-08 record shows provider limit pressure. Quota values and contract identities read Unknown |
| OPS-CAP-07 | Devices: registered devices, connected devices, and active devices as three separate counts (PW-10) | Unknown | 10,000 or more concurrent connected devices sustained over the run window, count boundary in PERF-05 per QA-PERF Section 3. Figure Proposed with zero measured baseline | PERF-05 run record with registered, connected, and active count lines, plus PERF-06 bucket lines and SOAK-02 bucket series | A16 proposes a gateway session capacity step after a PERF-05 record. Session capacity values read Unknown |
| OPS-CAP-08 | Reconnect burst: reconnect attempts per second per bucket, backoff distribution (PW-13), and burst multiplier as defined in Section 3 | Unknown | Zero source figure for burst rate, burst duration, and storm latency bounds per PERF-06. Multiplier value Unknown | PERF-06 run record with outage step record, per-bucket connected count, active count, accepted count, and reconnect attempts per second | A16 proposes a backoff values review with A15 after a PERF-06 record. Backoff base, cap, and jitter values read Unknown per ARCH-DEPLOY Section 5 |
| OPS-CAP-09 | Background job volume: notification queue depth per channel, audit writes per window (PW-18), and export job concurrency (PW-19) | Unknown | Zero source figure for audit search latency and for export generation duration per PERF-09 and PERF-10 | PERF-08, PERF-09, and PERF-10 run records plus SOAK-03 queue bucket series and SOAK-04 bucket series | A16 proposes a worker capacity step after a soak record shows queue growth. Worker counts and job concurrency values read Unknown |

Writers record a capacity value in this register through a PERF run record change. A16 enters the measured value, the run record identity, the workload values, and the date in the unit row. A9 reviews each database and data volume entry. A15 reviews each device and ingestion entry. A14 confirms record completeness before a value enters the register.

## 5. Headroom policy

Writers propose a headroom review duty in this section. Writers hold each threshold value as Unknown at issue.

| Duty ID | Duty (Proposed) | Named actor | Threshold status |
|---|---|---|---|
| HD-01 | A15 records utilisation per unit from a complete PERF run record and from a production monitoring record after Phase 13 operations records exist | A15-performance-sre-engineer | Utilisation values Unknown at issue |
| HD-02 | A16 reviews headroom per unit after each run record and states headroom as approved capacity minus measured demand, with the run record identity beside the statement | A16-cloud-devsecops-architect | Approved capacity values Unknown at issue |
| HD-03 | A9 reviews headroom statements for OPS-CAP-02 and OPS-CAP-05 with tenant fixture counts and stored volume figures | A9-data-multitenancy-architect | Fixture values Unknown at issue |
| HD-04 | Product Owner with A15 and A14 approves a headroom threshold value per unit before a headroom verdict counts | Product Owner role | Threshold value Unknown |

Writers state a headroom verdict with zero force at issue. A unit with a current value of Unknown in Section 4 claims zero headroom. A run record at an Unknown workload value supports zero headroom verdict per QA-PERF Sections 4 and 9. Approvers in HD-04 set each threshold value in a decision record, and A16 carries each approved value into this section.

## 6. Allocation tags

Writers propose three mandatory allocation tags on each cloud resource record. Writers hold each tag value source as Unknown at issue, since a cloud account record and a resource inventory record do not exist in tracked evidence at issue.

| Tag key (Proposed) | Duty | Value source | Status |
|---|---|---|---|
| `tenant` | A16 applies the tenant tag to each resource record holding tenant data or serving one tenant. A9 confirms each tenant tag value against the tenant scope key on the records in scope | Tenant register record to be, status Unknown. Resource inventory record to be, status Unknown | Proposed tag; value source Unknown |
| `service` | A16 applies the service tag per tier in ARCH-DEPLOY Section 2, such as the app tier, device gateway, PostgreSQL, or observability tier | Service inventory record to be, status Unknown | Proposed tag; value source Unknown |
| `env` | A16 applies the environment tag per rung in the environment ladder in ARCH-DEPLOY Section 6, with production records tagged apart from staging and test records | Environment record to be, status Unknown | Proposed tag; value source Unknown |

A resource record with a missing mandatory tag blocks cost statement issue for the tag set in scope until A16 records the tag value or records an exclusion with a reason. A16 applies the same three tags in cloud-managed and self-hosted modes per ARCH-DEPLOY dual-mode operation, with the holder role per mode in OPS-DR Section 6.

## 7. Metering sources

Writers meter cost from three sources. Writers hold each source record as Unknown at issue.

| Metering source | Unit | Source record | Owner role |
|---|---|---|---|
| Cloud bill per tag | Bill amount per `tenant` and `service` and `env` tag combination in a stated billing period | Cloud bill record to be, status Unknown. A16 allocates each bill line to a tag combination or records the line as untagged with a reason | A16-cloud-devsecops-architect |
| Device-month | One registered device for one calendar month, counted per the registered status rule in Section 3 | Device registry record to be, status Unknown. A9 supplies the monthly registered count per tenant from the registry record | A9-data-multitenancy-architect with A16 |
| Message volume | Accepted messages per message class per calendar month, counted on the PERF-07 ingestion boundary. Companion line: dispatched notifications per channel per month on the PERF-08 boundary | Gateway accepted message record to be, status Unknown. Dispatch log record to be, status Unknown | A15-performance-sre-engineer with A9 input |

Writers count a device-month from the registered count line and writers count message volume from accepted counts. Writers add dropped messages to zero metering unit. Writers state each monthly count with the counting instant or window in the metering record.

## 8. Unit cost register

Writers state each unit cost as Unknown. Writers invent zero price, zero fee, and zero discount in this register.

| Unit ID | Metering unit | Unit cost | Source for a future value | Owner role |
|---|---|---|---|---|
| OPS-COST-01 | Cloud bill amount per tag combination per billing period (OPS-CAP-01 to OPS-CAP-09 resource lines) | Unknown | Cloud bill record to be, allocated per Section 6 tags | A16-cloud-devsecops-architect |
| OPS-COST-02 | Device-month per registered device | Unknown | Contract record to be, status Unknown | Product Owner role with A16 input |
| OPS-COST-03 | Accepted telemetry or event message per message class | Unknown | Contract record to be or internal metering record to be, status Unknown | A16 with A9 input |
| OPS-COST-04 | Provider transaction: Stripe payment transaction, SendGrid email send, or Twilio SMS send, named only per row | Unknown | Provider contract record to be per provider, status Unknown. Writers name each provider and claim zero price from a name | Product Owner role with A16 input |

A16 enters a unit cost in this register through a contract record or a cloud bill record with a date and a period. A cost statement in Section 9 cites the register row and the metering record identity for each line.

## 9. Cost governance and showback stance

Writers propose cost governance duties in this section. Writers hold each budget value and each alert threshold value as Unknown at issue.

| Duty ID | Duty (Proposed) | Named actor | Value status |
|---|---|---|---|
| CG-01 | A16 proposes a budget record per tag combination in Section 6, with period, budget value, and owner role per record | A16-cloud-devsecops-architect | Budget value Unknown |
| CG-02 | A16 proposes an alert duty on budget consumption per tag combination, with the alert recipient role named in the budget record | A16-cloud-devsecops-architect | Alert threshold value Unknown |
| CG-03 | A9 reviews tenant tag completeness in each metering record and blocks a cost statement with an untagged tenant line | A9-data-multitenancy-architect | Tag values Unknown at issue |
| CG-04 | A15 reviews volume drivers per metering record against PERF run records and states each volume change with a run record identity | A15-performance-sre-engineer | Volume values Unknown at issue |
| CG-05 | Product Owner approves each budget value and each alert threshold value in a decision record before a budget verdict counts | Product Owner role | Approval evidence Unknown |

**Showback stance (Proposed).** Writers propose showback as the opening stance. A16 publishes a cost statement per tag combination to the tenant and service owners named in the statement, with metering record identities and unit cost register rows cited per line. A showback statement carries zero invoice effect. Writers propose chargeback only after a decision record with maker and date, a contract record covering the charge, and a unit cost value in Section 8 per charged unit. Writers hold the chargeback decision as Unknown at issue. A chargeback claim with zero decision record blocks at the Phase 13 gate review by A0-documentation-architect.

## 10. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Workload values PW-01 to PW-22 with duration, warmup, and sample size per run | Product Owner with A15 and A14; A9 for data rows | Section 4 current values stay Unknown until approvers set values and a run record lands |
| 2 | Headroom threshold value per unit in HD-04 | Product Owner with A15 and A14 | Section 5 verdicts carry zero force at issue |
| 3 | Database host shape, pool sizing values, and replica mode values for OPS-CAP-02 | A16 with A9 input | Scaling lever values stay Unknown |
| 4 | Broker product for the device leg and broker node counts for OPS-CAP-03 | A16 with A11 input per ARCH-DEPLOY Section 9 | Throughput values stay Unknown |
| 5 | Cache topology, memory values, and eviction policy values for OPS-CAP-04 | A9 with A15 and A14 per REC-10 | Eviction bound values stay Unknown |
| 6 | Provider contract identities, quotas, and unit costs for Stripe, SendGrid, and Twilio in OPS-CAP-06 and OPS-COST-04 | Product Owner with A16; contract record owner supplies facts | Quota values and prices stay Unknown |
| 7 | Reconnect backoff values and burst multiplier value for OPS-CAP-08 | A15 with A14; A11 with ACT-10 Hardware Integrator evidence per ARCH-DEPLOY Section 9 | Burst capacity values stay Unknown |
| 8 | Budget values, alert thresholds, and chargeback decision in CG-01 to CG-05 | Product Owner role | Cost governance verdicts carry zero force at issue |
| 9 | Deployment mode ruling and region values affecting cloud bill records in OPS-COST-01 | Sponsor role under the deployment decision record; A16 records values after the ruling | Bill source records stay Unknown |

## 11. Traceability and status note

Writers trace OPS-CAP-01 to PERF-01, PERF-03, and PERF-04 and parameters PW-01 to PW-09 and PW-15 in QA-PERF. Writers trace OPS-CAP-02 to PW-22 and QA-PERF Section 6. Writers trace OPS-CAP-03, OPS-CAP-05, and OPS-CAP-07 to PERF-05, PERF-06, and PERF-07 and parameters PW-10 to PW-14 and PW-20. Writers trace OPS-CAP-04 to RES-04 and REC-10 in QA-RESIL. Writers trace OPS-CAP-06 and OPS-CAP-09 to PERF-08, PERF-09, and PERF-10 and parameters PW-16 to PW-19. Writers trace scaling units and environment rungs to ARCH-DEPLOY Sections 2, 3, and 6. Writers trace tag, metering, and governance duties to Phase 13 activity 9 in the prompt pack, restated in words in Section 1.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark each current capacity value Unknown, each scaling lever Proposed, each unit cost Unknown, and each budget value Unknown. Writers claim an approved or achieved value for zero targets and zero prices.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 13 draft: OPS-CAP-01 to OPS-CAP-09 capacity unit register with Unknown current values and Proposed scaling levers, headroom policy HD-01 to HD-04, allocation tags, metering sources, OPS-COST-01 to OPS-COST-04 unit cost register, cost governance duties CG-01 to CG-05, and showback stance | Pending A9, A15, and A0 review |
