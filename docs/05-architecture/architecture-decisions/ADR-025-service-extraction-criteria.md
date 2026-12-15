---
id: ADR-025
title: Service Extraction Criteria from the Modular Monolith
status: draft
owner: A5-enterprise-system-architect
reviewers:
  - A6-domain-module-architect
  - A7-dotnet-backend-architect
  - A16-cloud-devsecops-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# ADR-025: Service Extraction Criteria from the Modular Monolith

## 1. Context

ADR-019 in this set proposes a modular monolith with CQRS vertical slices for version 1, continuing baseline ADR-003 in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md). Writers need stated triggers for a later extraction of one module into a separate deployable service. No baseline ADR record sets extraction criteria. The tracked repository holds zero product implementation at the baseline commit, so writers hold zero measured values for load, coupling, or deploy frequency.

Writers set trigger values as Proposed thresholds with named measures. A trigger fires a review by the approver role; a trigger alone extracts no service. Measures use records the platform already plans to keep: cross-module call counts, per-module error budgets, deployment logs, and tenant or device volume reports.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Team coupling: two modules that change together in most releases signal a boundary with weak cohesion, or a missing shared kernel rule.
- Scaling pressure: one module with sustained load growth apart from platform load signals an independent scaling need.
- Deploy frequency and blast radius: a module that needs frequent releases while the monolith releases rarely signals release-train friction.
- Data gravity: a module whose tables dominate storage growth or query load signals a store split candidate.
- Failure isolation: a module whose faults repeatedly degrade door-command or custody paths signals an isolation need, per INV-24 and INV-25 sensitivity in [business-invariants.md](../../03-domain/business-invariants.md).

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A. Measurable triggers with Proposed threshold values; a fired trigger opens an extraction review by the approver role | Writers tie extraction to records, with values the approver role can reset on evidence. Threshold values in Section 4 give operations and QA a stated starting point. No service extracts on taste alone | Writers carry measurement work per module from version 1. Threshold tuning needs release data that does not exist at baseline. A fired trigger still needs a design record per extraction |
| B. Extract on a fixed calendar, one module per release | Writers get a predictable extraction sequence for planning | Calendar order ignores load and coupling evidence. Early extractions spend operational budget on modules with no pressure. Writers hold no capacity record to sequence the calendar |
| C. Keep the monolith with no extraction path | Writers carry one deployment forever. Transaction boundaries from ADR-019 stay intact | Scaling and release friction have no stated remedy. A module under sustained pressure forces an ad hoc split with no pre-agreed evidence bar |

## 4. Decision

PROPOSED recommendation: writers adopt option A. Writers measure each trigger per module over a rolling 90-day window. Writers treat each threshold value in this section as Proposed, pending approver reset on measured evidence:

- Team coupling trigger: cross-module interface changes touch the module in 3 or more of the last 5 releases, with no recorded shared-kernel rule covering the change.
- Scaling pressure trigger: module request volume or message volume grows at 2 times the platform median module growth rate over the window, sustained for 2 consecutive months.
- Deploy frequency trigger: the module needs an out-of-band release 2 or more times in the window, or module changes block 2 or more monolith releases.
- Data gravity trigger: module tables account for 50 percent or more of platform storage growth in the window, or 2 or more slow-query incidents per month trace to module tables.
- Failure isolation trigger: module faults degrade a door-command or custody path in 2 or more incidents in the window, with the module named in each incident record.

Writers record a fired trigger as Unknown until the approver role reviews the measure record. Writers extract no service on a trigger alone; each extraction needs its own ADR with maker and date.

Writers record this decision as Proposed. Approver: System Architect role (A5-enterprise-system-architect). Approval evidence: Unknown. Approval date: Unknown. This record approves no extraction and sets no measured baseline.

## 5. Consequences

### Positive consequences

- Writers give later phases a stated evidence bar for extraction reviews, with values the approver role can reset.
- ADR-019 module boundaries gain a maintenance rule: boundaries change on measured pressure, with a record.
- Operations teams gain per-module measures that double as capacity and incident inputs.

### Negative consequences

- Writers carry measurement instrumentation per module from version 1, ahead of any extraction.
- Threshold values rest on zero measured baselines at issue; writers mark each value Proposed and each current reading Unknown.
- A trigger review can conclude against extraction, adding review cost with no build change.

### Follow-ups

- A16-cloud-devsecops-architect records per-module measures: release counts, out-of-band releases, incident counts, and volume growth per module.
- A6-domain-module-architect records cross-module change counts per release against the coupling trigger.
- A14-qa-verification-engineer records the incident record fields that name an originating module, for the failure isolation trigger.

## 6. Supersedes and relates

- Supersedes-by-proposal: none. No baseline ADR record sets extraction criteria.
- Continues: baseline ADR-003 (CQRS with Vertical Slices, Proposed source: Accepted) through ADR-019 in this set. Writers renumber no baseline record.
- Relates: baseline ADR-013 (Docker/Kubernetes Deployment, Proposed source: Accepted) for the deployable unit an extraction departs from, and ADR-019 in this set for module boundaries. Baseline titles and statuses stand in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
