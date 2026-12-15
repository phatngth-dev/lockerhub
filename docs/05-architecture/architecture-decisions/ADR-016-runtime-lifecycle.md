---
id: ADR-016
title: Runtime Lifecycle and .NET Baseline
status: draft
owner: A7-dotnet-backend-architect
reviewers:
  - A5-enterprise-system-architect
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

# ADR-016: Runtime Lifecycle and .NET Baseline

## 1. Context

Writers hold a documented baseline that targets .NET 8 LTS for the LockSys platform. Microsoft ended .NET 8 LTS support on 2026-11-10. Microsoft supports .NET 10 LTS from 2025-11-11 to 2028-11-14. Microsoft ended .NET 6 LTS support on 2024-11-12. The baseline date 2026-12-15 sits past the .NET 8 end date. Contradiction C-13 records the tension and asks the owner to record an ADR before implementation starts.

Prior locker code cuts across the lifecycle dates in words. The hub lineage snapshot dated 2025-06-15 targets net8.0. The rental lineage snapshot dated 2024-06-29 targets net6.0, with a netstandard2.0 model library and a net8.0 interop placeholder. The tracked repository holds zero product code manifests. Writers claim zero product implementation from the lifecycle dates alone.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Support horizon: the platform needs security patches through the first production operating period. The .NET 10 LTS horizon ends 2028-11-14.
- Upgrade cost on the legacy rental tree: the net6.0 code path needs a major-version upgrade before any reuse.
- Library compatibility: the hub tree targets net8.0, so a move to .NET 10 crosses one LTS step for that tree and two LTS steps for the rental tree.
- Decision dependency: DEC-P00-03 in the decision log pointer asks the sponsor to record the runtime choice. Readers find the decision log pointer in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md) trace notes and in the technology stack evidence at [technology-stack.md](../../_discovery/technology-stack.md).

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A. Adopt .NET 10 LTS as the target baseline and budget the rental tree upgrade from net6.0 | Support runs to 2028-11-14. One target framework serves new code. The upgrade cost lands in one recorded programme | The rental tree crosses two LTS steps. Writers need a compatibility pass per reused library. The host SDK version proves no project adoption, so writers record no tested build |
| B. Stay on .NET 8 LTS under a funded support extension | The hub tree needs no framework move. Writers defer the rental tree upgrade | Microsoft ended .NET 8 LTS support on 2026-11-10. Writers hold no funded extension record. The extension cost and terms read Unknown |
| C. Stay on .NET 8 LTS with no extension and no upgrade | Zero framework work for the hub tree | The platform runs past end of support from day one. Security patch access reads Unknown. The rental tree stays on net6.0, past support since 2024-11-12 |

## 4. Decision

PROPOSED recommendation: writers adopt option A. The sponsor records .NET 10 LTS as the target baseline for new LockSys code. Writers budget a major-version upgrade for each retained net6.0 component before reuse. Writers retire the .NET 8 baseline claim as a historical target.

Writers record this decision as Proposed. Approver: Sponsor / Product Owner role under DEC-P00-03. Approval evidence: Unknown. Approval date: Unknown. This record approves no implementation and no framework upgrade start.

## 5. Consequences

### Positive consequences

- The target baseline carries a support horizon to 2028-11-14.
- Writers gain one target framework rule for new code in later phases.
- The rental tree upgrade enters the plan as a named cost with an owner role.

### Negative consequences

- Writers face a compatibility pass on each retained library from the net6.0 and net8.0 trees.
- The .NET 10 target needs a verified build record before any phase claims Tested status. No such record exists at baseline.
- A sponsor ruling for option B reopens cost terms that options A and C leave unsettled.

### Follow-ups

- A7-dotnet-backend-architect records a per-library compatibility list for retained prior code, with net6.0 items listed apart from net8.0 items.
- A16-cloud-devsecops-architect records container base image support dates against the .NET 10 LTS horizon.
- The decision log records the sponsor ruling with maker and date, or writers keep this ADR at Proposed.

## 6. Supersedes and relates

- Supersedes-by-proposal: the .NET 8 baseline statements in the architecture description and stack lists. No baseline ADR record carries the runtime choice, and writers renumber no baseline record.
- Relates: contradiction C-13 (runtime support horizon). Contradiction C-13 asks for this ADR.
- Relates: baseline ADR-013 (Docker/Kubernetes Deployment, Proposed source: Accepted) for base image horizon. Baseline ADR-001 to ADR-015 keep the titles and statuses in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
