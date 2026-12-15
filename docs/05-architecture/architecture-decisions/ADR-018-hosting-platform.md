---
id: ADR-018
title: Hosting Platform and Deployment Mode
status: draft
owner: A16-cloud-devsecops-architect
reviewers:
  - A5-enterprise-system-architect
  - A7-dotnet-backend-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# ADR-018: Hosting Platform and Deployment Mode

## 1. Context

Writers record two source positions on deployment mode. One position states cloud hosting on AWS or GCP, with Docker containers on Kubernetes at 500 tenants or more. A second position designs multi-tenant SaaS with self-hosted options and a Docker Compose self-hosted view. Contradiction C-06 records the conflict. The technology stack evidence at [technology-stack.md](../../_discovery/technology-stack.md) assigns Unknown status to any single hosting claim. No container file, cluster manifest, or cloud configuration exists in the tracked repository at the baseline commit.

Baseline ADR-013 in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md) states Docker/Kubernetes Deployment at Proposed (source: Accepted). The v2 index records the conflict with self-hosted options as an open question. Issue DEC-P00-03 asks the sponsor to settle the deployment mode before implementation planning locks the platform choice.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Tenant scale target: source claims name 500 tenants or more for the Kubernetes position. Writers hold no measured load record.
- Site operation: locker sites need a stated behaviour for platform disconnect per deployment mode.
- Operational ownership: cloud hosting shifts cluster operation to a provider account. Self-hosting shifts installation, upgrade, and backup duties to the tenant or installer.
- Data residency and procurement terms read Unknown per tenant and per jurisdiction.
- One container image rule: writers want one build artefact rule across both modes until the sponsor rules.

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A. Cloud Kubernetes only (baseline ADR-013 position) | One operating model for every tenant. Horizontal scaling and rolling deployment come from the platform. Writers hold one runbook shape | Tenant procurement that bars cloud hosting gets no path. Kubernetes operation needs skilled ownership. C-06 closes against the self-hosted position with no tenant evidence |
| B. Self-hosted Docker Compose only | Tenants hold the installation inside a stated boundary. Site operation survives a wide-area network loss more easily | Upgrade, backup, and restore duties land on each site. Scaling past one host needs extra design. Writers hold no Compose file or install record |
| C. Dual-mode: cloud Kubernetes plus a self-hosted container profile, held open until DEC-P00-03 | Writers keep both source positions alive with one container image rule. Procurement evidence can settle the mode per tenant segment later | Writers carry two deployment profiles and two test paths. Runbook and support duties double until the sponsor rules. Dual-mode ends only on a recorded DEC-P00-03 ruling |

## 4. Decision

PROPOSED recommendation: writers adopt option C, dual-mode, until the sponsor records DEC-P00-03. Writers design container images, configuration, and health endpoints for portability across a Kubernetes profile and a self-hosted profile. Writers record deployment mode as Contradictory under C-06 until that ruling lands. Writers approve neither AWS nor GCP, and writers approve no Kubernetes distribution.

Writers record this decision as Proposed. Approver: Sponsor / Product Owner role under DEC-P00-03. Approval evidence: Unknown. Approval date: Unknown. This record approves no deployment and no cloud account action.

## 5. Consequences

### Positive consequences

- Writers preserve both source positions in one record with named drivers.
- Later operations phases gain a portability rule for images and configuration.
- Tenant procurement evidence has a stated path into the final ruling.

### Negative consequences

- Writers carry two deployment profiles through planning, with doubled test and runbook scope.
- Capacity and cost claims for either mode stay Unknown until a ruling and a measured workload exist.
- A late ruling for one mode strands design work spent on the other profile.

### Follow-ups

- The sponsor records DEC-P00-03 with maker and date, naming the mode or the tenant segments each mode serves.
- A16-cloud-devsecops-architect records per-profile resource sizing as Unknown values with named owners, pending the ruling.
- A12-security-architect records trust-boundary differences per profile for tenant data, backups, and support access.

## 6. Supersedes and relates

- Supersedes-by-proposal: baseline ADR-013 (Docker/Kubernetes Deployment, Proposed source: Accepted) as a single-mode claim. Writers hold ADR-013 at its baseline status until the sponsor rules; this record proposes the dual-mode hold and renumbers no baseline record.
- Relates: contradiction C-06 (deployment mode). Contradiction C-06 stays Contradictory under this record.
- Relates: baseline ADR-014 (GitHub Actions CI/CD, Proposed source: Accepted) for pipeline shape per profile, and baseline ADR-015 (OpenTelemetry for Observability, Proposed source: Accepted) for per-profile instrumentation. Baseline ADR-001 to ADR-015 keep the titles and statuses in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
