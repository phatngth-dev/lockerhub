---
id: ADR-021
title: Multi-Tenancy with PostgreSQL Row-Level Security and Application-Level Checks
status: draft
owner: A9-data-multitenancy-architect
reviewers:
  - A5-enterprise-system-architect
  - A12-security-architect
  - A6-domain-module-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# ADR-021: Multi-Tenancy with PostgreSQL Row-Level Security and Application-Level Checks

## 1. Context

Baseline ADR-002 in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md) states PostgreSQL Row-Level Security for Multi-Tenancy at Proposed (source: Accepted): row-level security policies on tenant-scoped tables, tenant identity from the JWT claim, a target of 500 tenants or more, and overhead under 5 ms per query in source. The v2 index records open questions on ADR-002: RLS coverage across caches, jobs, exports, brokers, and backups sits open, and overhead measurement sits pending. No migration, schema file, or policy definition exists in the tracked repository at the baseline commit.

Invariants INV-01 to INV-04 in [business-invariants.md](../../03-domain/business-invariants.md) require exactly one tenant identity on facility, assignment, credential, custody, billing, audit, export, cache, message, log, and backup records. A cross-tenant access must fail and must write a security log entry. Row-level security covers database reads and writes. Caches, jobs, exports, brokers, object storage, and backups sit outside the database policy engine, so writers need a second enforcement layer for those surfaces.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Database enforcement: a policy in PostgreSQL blocks a query that lacks tenant context at the store, per the ADR-002 source rationale.
- Application enforcement: domain code checks tenant identity on every aggregate write and on cache, job, export, broker, and backup paths that sit outside the policy engine.
- Connection pooling: pooled connections must carry tenant context per request, with a stated reset rule, per the ADR-002 source consequence on PgBouncer complexity.
- Overhead honesty: writers hold the under 5 ms figure as a source claim. Writers record no benchmark at baseline.
- Failure logging: INV-01 to INV-04 require a security log entry on each cross-tenant failure.

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A. PostgreSQL row-level security plus application-level tenant checks on every path | The store enforces tenant scope even when application code misses a filter. Application checks cover caches, jobs, exports, brokers, and backups where policies do not reach. Writers keep one database for 500 tenants or more, per the ADR-002 target | Writers carry two enforcement layers and test both. Pooled connection context needs a reset rule with a negative test. Policy updates during schema migrations need care, per the ADR-002 source consequence |
| B. Row-level security alone | One enforcement layer. Database-level blocking covers tenant tables with no application bypass inside the store | Caches, jobs, exports, brokers, and backups fall outside the policy engine. INV-04 scope for those surfaces gets no enforcement. One missed application path leaks across tenants with no second check |
| C. Application-level filtering alone | Writers set tenant filters in domain code per aggregate, with no policy work in the store | One missed filter in any query path bypasses isolation. The ADR-002 source position rejects this option for bypass risk. Store-level defence in depth falls away |
| D. Separate database per tenant | Store separation gives the strongest boundary per tenant | Operational complexity grows per tenant. Cross-tenant reporting and migration tooling multiply. The ADR-002 source position rejects this option at scale |

## 4. Decision

PROPOSED recommendation: writers adopt option A. Writers apply PostgreSQL row-level security policies on tenant-scoped tables with tenant identity carried from the authenticated claim. Writers add application-level tenant checks in domain code on each aggregate write and on cache keys, background jobs, exports, message topics, logs, and backup sets. Writers set pooled connections to reset tenant context per request. Writers treat row-level security alone as insufficient for INV-04.

Writers record this decision as Proposed. Approver: System Architect role (A5-enterprise-system-architect), with A9-data-multitenancy-architect and A12-security-architect input. Approval evidence: Unknown. Approval date: Unknown. This record approves no schema build and no overhead claim.

## 5. Consequences

### Positive consequences

- Writers gain store-level enforcement plus application checks on each non-database surface in INV-04.
- Cross-tenant failures produce the security log entries INV-01 to INV-04 require, at two layers.
- One database shape serves the 500-tenant source target without per-tenant store operations.

### Negative consequences

- Writers carry policy definitions, application checks, and negative tests for both layers as standing work.
- The under 5 ms overhead figure stays a source claim until a paired benchmark lands; writers claim no measured value.
- Connection pooling and privileged support access need stated rules, or support paths bypass both layers.

### Follow-ups

- A9-data-multitenancy-architect records the tenant-scoped table list, policy per table, and pooled-connection reset rule.
- A12-security-architect records the negative test suite: cross-tenant read, write, export, job, cache, broker, backup, and support attempts must return deny with zero cross-tenant data.
- A15-performance-sre-engineer records the paired benchmark design for the overhead claim, with workload values set by the approver role.

## 6. Supersedes and relates

- Supersedes-by-proposal: baseline ADR-002 (PostgreSQL Row-Level Security for Multi-Tenancy, Proposed source: Accepted) in one respect: writers reject a row-level-security-alone reading and add the application-level layer. Writers hold ADR-002 at baseline status until approval and renumber no baseline record.
- Relates: baseline ADR-010 (JWT + MFA Authentication) for the tenant claim source, baseline ADR-011 (RBAC Authorization) for role checks beside tenant checks, and ADR-023 in this set for the target identity transport.
- Relates: invariants INV-01, INV-02, INV-03, INV-04 in [business-invariants.md](../../03-domain/business-invariants.md). Baseline titles and statuses stand in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
