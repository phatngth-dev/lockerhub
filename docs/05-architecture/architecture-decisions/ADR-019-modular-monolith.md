---
id: ADR-019
title: Modular Monolith with CQRS Vertical Slices
status: draft
owner: A5-enterprise-system-architect
reviewers:
  - A6-domain-module-architect
  - A7-dotnet-backend-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# ADR-019: Modular Monolith with CQRS Vertical Slices

## 1. Context

Baseline ADR-003 in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md) states CQRS with Vertical Slices at Proposed (source: Accepted). The source position organises code by feature slice, separates read and write operations, and rejects a traditional N-tier layout and event sourcing for version 1. The architecture description at [sad.md](../../05-projects/locksys/03-architecture/sad.md) Section 11 records prior-code structure in words: controllers delegate to service classes, with per-action permission attributes. Architects mark the mapping from service classes to vertical slices Unknown pending module reviews.

Writers state the version 1 structure question in one place. The 15-module inventory and the module boundaries work in the domain phase name aggregate ownership per module. Business invariants INV-01 to INV-35 in [business-invariants.md](../../03-domain/business-invariants.md) name a primary enforcement layer per invariant, with domain code primary on 24 rows and database constraint primary on 7 rows. Writers need a structure rule that gives each invariant one home module and one transaction boundary.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Aggregate ownership: INV-11 forbids one universal item lifecycle across parcel, rental, key, IT asset, and evidence custody. Each lifecycle needs a home module.
- Transaction boundaries: INV-05 and INV-10 need single-writer checks per compartment and per item that one process can enforce in one transaction.
- Change cost: 15 modules in one deployable unit keep cross-module changes in one release until extraction triggers in ADR-025 fire.
- Read scaling: dashboards and tenant reports need read shapes apart from write models, per the ADR-003 source rationale.
- Prior-code reuse: retained prior code uses controller and service layers. Writers hold the slice mapping Unknown until module reviews land.

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A. Modular monolith with CQRS vertical slices, one deployable unit for version 1 (continues ADR-003) | One transaction boundary serves INV-05, INV-10, and INV-25 checks inside one process. Module boundaries give each aggregate one home. Writers defer network boundaries between modules | Read and write scaling share one deployment until extraction. Writers need module dependency rules with test enforcement, or slices decay into a layered shape. Slice count grows class count per the ADR-003 source consequence |
| B. Layered N-tier monolith (controllers, services, repositories) | Retained prior code matches this shape, so reuse cost drops. Hiring and tooling familiarity favour the shape | Cross-cutting service calls blur module ownership. INV-11 lifecycle separation depends on discipline with no structural guard. The ADR-003 source position rejects this shape for tight coupling |
| C. Microservices from version 1 | Each module scales and deploys apart. Failure isolation improves per module | Writers gain distributed transactions across INV-05, INV-10, and INV-25 checks. Operational cost lands before measured load exists. No module carries a measured extraction trigger at baseline |

## 4. Decision

PROPOSED recommendation: writers adopt option A. Writers build version 1 as one deployable modular monolith. Writers organise each module as vertical slices with CQRS read and write operations. Writers give each aggregate one owning module, one writer, and one transaction boundary. Writers record cross-module calls through stated interfaces and domain events, with no direct table access across modules.

Writers record this decision as Proposed. Approver: System Architect role (A5-enterprise-system-architect). Approval evidence: Unknown. Approval date: Unknown. This record approves no implementation and no module build order.

## 5. Consequences

### Positive consequences

- Writers enforce single-active-assignment and single-open-custody checks in one transaction per invariant.
- Module ownership supports the five distinct custody lifecycles in INV-11 to INV-16.
- ADR-025 extraction triggers gain a stable baseline to measure against.

### Negative consequences

- Writers carry dependency-rule enforcement as standing work: architecture tests must block cross-module table access and layer leakage.
- One deployment unit couples release cadence across all 15 modules until a trigger fires.
- Retained prior code needs a slice-by-slice mapping record; writers hold that mapping Unknown at baseline.

### Follow-ups

- A6-domain-module-architect records module ownership per aggregate with writer and transaction boundary per module.
- A7-dotnet-backend-architect records slice conventions: command and query shapes, validation home, and error mapping per slice.
- A9-data-multitenancy-architect records schema-per-module or shared-schema rules with tenant isolation checks per module.

## 6. Supersedes and relates

- Continues: baseline ADR-003 (CQRS with Vertical Slices, Proposed source: Accepted). Writers supersede no part of ADR-003 and renumber no baseline record.
- Supersedes-by-proposal: none.
- Relates: baseline ADR-001 (REST API with JSON:API Envelope) for slice-facing contracts, baseline ADR-013 (Docker/Kubernetes Deployment) for the single deployable unit, and ADR-025 in this set for extraction triggers. Baseline ADR-001 to ADR-015 keep the titles and statuses in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).
- Relates: invariants INV-01 to INV-35 in [business-invariants.md](../../03-domain/business-invariants.md), with INV-11 as the joint ownership rule.

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
