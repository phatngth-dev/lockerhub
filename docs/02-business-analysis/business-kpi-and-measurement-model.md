---
id: KPI-BA
title: LockSys Business KPI and Measurement Model
status: draft
owner: A17-commercial-billing-analyst
reviewers:
  - A3-product-business-analyst
  - A4-requirements-engineer
source_baseline:
  repository_commit: "9a8e1828fbfc5ea36f1cbb7d43932b490d731dea"
  constitution: "ideals/ReSys.AnyLock/bmad-output/project-context.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Business KPI and Measurement Model (KPI-BA)

Status: Proposed. The A17 commercial and billing analyst owns this document with A3 product and business analyst input. The A3 analyst and the A4 requirements engineer review this document. This document defines each business KPI with a counting unit, a measurement window, a source system of record, a target field, and an owner role. This document sets a target value for no KPI. This document claims no measured result. The tracked repository holds zero product implementation evidence at the baseline commit. Writers mark each source system of record as a named system to be with status Unknown.

## 1. Purpose and scope

Writers define KPIs so sponsors judge LockSys value from recorded counts. Readers use this document to accept or reject a reported KPI value. A reported value needs a counting unit, a window, a source system, and an owner. A report with a missing element fails review.

Scope in: KPI-01 to KPI-15 covering adoption, locker utilization, deposit and pickup completion, credential revocation latency, device online rate, maintenance resolution, billing accuracy, audit completeness, support resolution, recurring revenue, availability, and deployment time. Scope out: target setting, dashboard tooling, and data retention rules. Readers find strategy and wave context in [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md). Readers find channel scope in [product surface and channel scope](../01-product/product-surface-and-channel-scope.md).

## 2. Sources in words

Writers take charter source targets and the C-12 tension from the [project charter](../05-projects/locksys/00-governance/project-charter.md) success measures table. Writers take billing and pricing decision rights from DEC-RACI-09 in the [decision rights and RACI](../00-governance/decision-rights-and-raci.md). Writers take module identifiers MOD-01 to MOD-15 from the [module inventory](../_discovery/module-inventory.md). Writers take actor identifiers ACT-01 to ACT-12 from the persona and role catalog in the product folder. Readers find full source paths and freeze details in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers link each KPI to a business outcome by final OUT ID label from the sibling [business problem and outcomes](business-problem-and-outcomes.md) document, OUT-01 to OUT-11. Writers record the outcome text in that document as the controlling statement. Writers change no KPI definition at the link.

## 3. Measurement rules

Writers apply five rules to each KPI.

1. Writers count in the unit named in the definition column. A tenant counts as one tenant record. A locker-hour counts as one locker available or occupied for one hour. A credential revocation counts as one revocation record. A device counts as one registered device record.
2. Writers close each measurement window on a calendar period end. Writers report event latencies for the cohort of events opened in the window and closed by the period end, with open events counted in a separate backlog line.
3. Writers name a system to be as the source system of record and mark the status Unknown until a system exists in tracked evidence. Writers report Unknown for a KPI value until the source system produces a count.
4. Writers set a target only by quoting a charter source target with a C-12 flag, or by a sponsor decision recorded in the canonical decision log. Every other target reads Unknown.
5. Writers assign one owner role per KPI. The owner role approves the monthly value and owns correction of a defective count.

## 4. KPI table

| ID | KPI name | Outcome link (BA-PROB label) | Definition (counting unit) | Measurement window | Source system of record | Target | Owner role |
|---|---|---|---|---|---|---|---|
| KPI-01 | Tenant adoption | OUT-11; OUT-10 | Count of tenant organizations with an active subscription record at period end. Unit: one tenant record. Trial tenants count in a separate line. | Calendar month end snapshot; charter horizons at 3, 6, and 12 months with start point Unknown | Tenancy and subscription record to be in MOD-01 and MOD-15; status Unknown | Charter source target with C-12 flag: 50 customers at 3 months, 100 at 6 months, 200 at 12 months. Charter context states a second headline figure of 500 or more tenants. Writers preserve both figures under C-12. | Product Owner |
| KPI-02 | Devices connected | OUT-11; OUT-09 | Count of device records in registered status with a telemetry record in the window. Unit: one device record. | Calendar month end snapshot | Device registry and telemetry record to be in MOD-02 and MOD-14; status Unknown | Charter source target with C-12 flag: 500 devices at 3 months, 2,000 at 6 months, 10,000 at 12 months | Product Owner |
| KPI-03 | Locker utilization | OUT-02 | Occupied locker-hours divided by available locker-hours. Unit: one locker-hour. Available hours exclude lockers in maintenance status for the full day. | Per facility per calendar day, reported monthly | Assignment and facility record to be in MOD-02 and MOD-03; status Unknown | Unknown | Site Manager (ACT-03) for facility values; Product Owner for portfolio roll-up |
| KPI-04 | Deposit completion rate | OUT-03 | Completed deposits divided by deposit attempts. A completed deposit counts at deposit confirmation. Unit: one deposit attempt record. | Calendar month cohort of deposit attempts opened in the month | Parcel and assignment record to be in MOD-03 and MOD-05; status Unknown | Unknown | Product Owner |
| KPI-05 | Pickup completion rate | OUT-03 | Completed pickups divided by deposits with recipient notification in the cohort. A completed pickup counts at pickup confirmation after door closure. Unit: one deposit record. Overdue and returned deposits count in the denominator and count as incomplete pickups. | Calendar month cohort of deposits notified in the month, reported with overdue lines split out | Parcel and access record to be in MOD-04 and MOD-05; status Unknown | Unknown | Product Owner |
| KPI-06 | Credential revocation latency | OUT-08; OUT-03 | Elapsed time from revocation record timestamp to invalidation effective timestamp per credential. Unit: one revocation record. Writers report median and 95th percentile values with the count of revocations. | Calendar month cohort of revocation records opened in the month | Access and credentials record to be in MOD-04; status Unknown | Unknown | Compliance Officer (A13 function) |
| KPI-07 | Device online rate | OUT-02; OUT-09 | Devices with a telemetry record inside the reporting interval divided by registered devices at snapshot. Unit: one device record. Writers state the reporting interval in the operations runbook before first reporting. | Daily snapshot, reported monthly as a daily series with the month end value | Device telemetry record to be behind MOD-02; status Unknown | Unknown | Operations Lead |
| KPI-08 | Maintenance resolution | OUT-06 | Elapsed time from work order opening to work order closure per work order. Unit: one work order record. Writers report median and 95th percentile values, the count closed in the window, and the count open past the window end. | Calendar month cohort of work orders opened in the month | Maintenance work order record to be in MOD-11; status Unknown | Unknown | Operations Lead |
| KPI-09 | Billing accuracy | OUT-07 | Invoices issued with no correction in the window divided by invoices issued in the window. A correction counts as one credit note, one rebill, or one invoice amendment record linked to the invoice. Unit: one invoice record. | Calendar month cohort of invoices issued in the month, with corrections counted to period end | Billing ledger to be in MOD-10; status Unknown | Unknown | Finance Lead |
| KPI-10 | Audit completeness | OUT-08 | Recorded audit events divided by expected audit events under the audit rule set for the window. Unit: one audit event record. Writers mark the denominator Unknown until the business rules catalog defines expected events per actor action. | Calendar month | Audit log to be in MOD-04 and MOD-10; status Unknown. Expected-event rule set: Unknown. | Unknown | Security Auditor (ACT-11 function) with Compliance Officer |
| KPI-11 | Support resolution | OUT-02 (no dedicated support outcome in BA-PROB) | Elapsed time from support case opening to case closure per case. Unit: one support case record. Writers report median and 95th percentile values, the count closed in the window, and the count open at period end. | Calendar month cohort of support cases opened in the month | Support case record to be; status Unknown | Unknown | Support Lead |
| KPI-12 | Monthly recurring revenue | OUT-11; OUT-07 | Sum of recognized subscription revenue for active tenant subscriptions in the month. Unit: one currency unit per tenant subscription ledger record, reported with the currency code. Usage overages and one-time fees report in separate lines. | Calendar month | Billing ledger to be in MOD-10 and MOD-15; status Unknown | Charter source target with C-12 flag: $50K at 3 months, $100K at 6 months, $200K at 12 months | Finance Lead |
| KPI-13 | Locker deployment time | OUT-11; OUT-09 | Elapsed calendar days from facility deployment request record to in-service record per facility. Unit: one facility deployment record. Writers report median days with the count of deployments. | Calendar month cohort of deployment requests opened in the month | Facility record to be in MOD-02; status Unknown | Charter source target with C-12 flag: 2 weeks at 3 months, 1 week at 6 months, 3 days at 12 months | Product Owner |
| KPI-14 | Service availability | OUT-02 | Available service minutes divided by total service minutes in the window. Unit: one minute of platform service time. Writers state the service boundary in the operations record before first reporting. | Calendar month | Service monitoring record to be; status Unknown | Charter source target with C-12 flag: 99.9 percent at 3, 6, and 12 months | Operations Lead |
| KPI-15 | Compliance audit pass rate | OUT-08 | Audits passed divided by audits completed in the window. Unit: one audit record. Writers name the framework and auditor per audit record. | Per audit event; roll-up per calendar quarter | Audit outcome record to be; status Unknown | Charter source target with C-12 flag: 100 percent at 3, 6, and 12 months. Charter context states the same 100 percent figure. Writers preserve the figure as a source target under C-12. | Compliance Officer (A13 function) |

## 5. Charter source targets preserved

Writers restate the charter measure set for traceability. Each row quotes a source target. Writers claim no result from a source target. Writers record the horizon start point as Unknown. Writers report a KPI value only through the counting unit and source system in Section 4.

| Charter measure | 3 months | 6 months | 12 months | KPI link | Flag |
|---|---|---|---|---|---|
| Customers | 50 | 100 | 200 | KPI-01 | C-12 |
| Monthly recurring revenue | $50K | $100K | $200K | KPI-12 | C-12 |
| Devices connected | 500 | 2,000 | 10,000 | KPI-02 | C-12 |
| Uptime | 99.9% | 99.9% | 99.9% | KPI-14 | C-12 |
| Compliance audit pass rate | 100% | 100% | 100% | KPI-15 | C-12 |
| Deployment time | 2 weeks | 1 week | 3 days | KPI-13 | C-12 |

Writers note the second charter headline set: 500 or more tenants and a 100 percent audit pass figure in charter context text. Writers preserve the second set under C-12 beside the table set. Writers set no reconciled target from the two sets.

## 6. Commercial notes for billing KPIs

The A17 analyst records three commercial cautions. First, KPI-09 counts invoice records. Writers report monetary correction value in the billing ledger pack beside the count rate. Second, KPI-12 counts recognized subscription revenue. Writers define recognition rules in pricing and billing rules under DEC-RACI-09 before first reporting. Third, usage overage revenue reports apart from subscription revenue. Writers state overage charges in the billing rules record for MOD-10. Tax treatment, refund handling, and processor settlement reconciliation stand Unknown until the finance lead records rules and the payment partner contract exists.

## 7. Risks and open definitions

| Item | Effect | Owner | Next action |
|---|---|---|---|
| R-P00-09 in the program risks register: goals and targets carry no measurement definitions under C-12 | Sponsor decisions rest on target tables with conflicting figures | A3 product analyst | This document supplies units, windows, and sources; sponsors set targets by recorded decision |
| Expected audit event set stands Unknown for KPI-10 | Audit completeness lacks a denominator | Compliance Officer with A4 requirements engineer | Business rules catalog defines expected events per actor action |
| Service boundary and device reporting interval stand Unknown for KPI-07 and KPI-14 | Online rate and availability counts lack a fixed numerator rule | Operations Lead | Operations record states interval and boundary before first reporting |
| KPI-11 support outcome has no dedicated OUT record in BA-PROB | Support value traces to the OUT-02 exception record at label strength | A3 product analyst | Sponsor or product owner confirms the OUT-02 link or adds a support outcome in BA-PROB by amendment |

## 8. Evidence and maintenance

Writers mark each KPI definition Proposed at issue on 2026-12-15. Writers mark each source system Unknown. Writers set no target value in this document apart from quoted charter source targets flagged C-12. The A17 analyst reviews this document at each wave gate in [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md). The A17 analyst changes a definition only with a recorded reason and a back-count note for prior windows. Writers report Unknown for a KPI value until the named system to be produces a count from a recorded source.

## 9. Traceability and status note

Writers trace KPI-01, KPI-02, KPI-12, KPI-13, KPI-14, and KPI-15 targets to the charter success measures table with contradiction C-12. Writers trace billing ownership to DEC-RACI-09. Writers trace module identifiers to MOD-01 to MOD-15 in the module inventory. Writers trace outcome links to final OUT-01 to OUT-11 labels in the sibling [business problem and outcomes](business-problem-and-outcomes.md) document. Approval record: none. Approver: Unknown. Date: 2026-12-15.
