# Project Charter: LockSys

Status: Proposed. This charter consolidates the planning sources listed under Authority. It records intent and constraints. It is not owner approval, and nothing described here counts as implemented on the strength of this page.
Authority: `ideals/ReSys.AnyLock/bmad-output/project-context.md` and `ideals/ReSys.AnyLock/bmad-output/SPEC.md` govern problem, scope, constraints, and non-goals. Writers trace disagreements in `10-maintenance/contradiction-log.md`. Restatement source: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/project-charter.md`.

## Purpose

Writers state the purpose as follows. LockSys delivers a SaaS platform for managing smart-locker networks across many business verticals, including parcels, IT assets, evidence, keys, and rentals. The platform provides multi-tenant isolation, hardware-agnostic integration, real-time monitoring, and compliance support.

The SPEC states the problem as fragmented solutions, costly multi-month integration, high compliance cost, and vendor lock-in. The SPEC attributes its market percentages and dollar figures, through the PRFAQ, to interviews with 50 or more organizations. No interview record exists in the repository. Writers therefore mark those figures Unknown until a cited record supports them.

## Scope

- Writers plan 15 modules in four phases: foundation, MVP verticals, enterprise, and monetization. See [roadmap.md](../02-planning/roadmap.md).
- Writers count 90 functional requirement IDs and 38 distinct non-functional requirement IDs across 39 source rows. See the [SRS](../01-requirements/srs.md).
- The sources claim 544 or more vertical slices. No slice catalog exists in the repository. Writers do not repeat the figure as a count and log the topic under contradiction C-10. Writers keep business verticals, platform modules, and vertical slices as three separate catalogs.

## Constraints and non-goals

| Topic | Source position | Status in this charter |
|---|---|---|
| Stack | .NET 8 (C# 12), PostgreSQL 16, MQTT 5.0, Redis 7, RabbitMQ, TimescaleDB stated as locked in `ideals/ReSys.AnyLock/bmad-output/SPEC.md` | Proposed planning baseline. The v2 charter records Microsoft end of support for .NET 8 on 2026-11-10. Writers log the horizon under contradiction C-13 and require an owner decision before implementation |
| Architecture | Modular monolith with vertical slices (CQRS) | Proposed |
| Deployment | SPEC and project context state cloud-only on AWS or GCP. The platform architecture plan designs self-hosted options | Contradictory under C-06. Writers preserve both positions |
| Mobile | Native apps stay a v1 non-goal. Architecture material depicts a future mobile app | Contradictory under C-07 |
| Language | English-only for v1 | Proposed source position |
| Compliance | GDPR, HIPAA, PCI-DSS, FedRAMP, and CJIS stated as mandatory for MVP | Applicability Unknown per framework until an assessment records data, roles, jurisdiction, and evidence |
| Team | SPEC states one team of 5 to 8 engineers. The v2 development plan organizes work for a solo developer with agent support | Proposed. See [development-plan.md](development-plan.md) |
| Timeline | MVP in 6 months, full platform in 12 months | Target only. No schedule evidence exists |
| Excluded | Custom firmware, custom ML/AI, blockchain, video surveillance, custom payment gateway, custom email and SMS providers, white-label mobile apps | Writers preserve the exclusion list from the sources |

## Success measures

Writers restate targets only and claim no results. Source: `ideals/ReSys.AnyLock/bmad-output/SPEC.md` and `ideals/ReSys.AnyLock/bmad-output/product-brief.md`.

| Metric | 3 months | 6 months | 12 months |
|---|---|---|---|
| Customers | 50 | 100 | 200 |
| Monthly recurring revenue | $50K | $100K | $200K |
| Devices connected | 500 | 2,000 | 10,000 |
| Uptime | 99.9% | 99.9% | 99.9% |
| Compliance audit pass rate | 100% | 100% | 100% |
| Deployment time | 2 weeks | 1 week | 3 days |

Project context states different headline targets (500 or more tenants, 100 percent audit pass). Writers preserve both sets and log the tension under contradiction C-12. Each metric needs a defined counting unit, period, and source system before any reader reports it.

## Stakeholders and decision authority

Source: `ideals/ReSys.AnyLock/bmad-output/project-context.md`.

| Role | Decides |
|---|---|
| Product Owner | Scope and priority |
| System Architect | Architecture, stack, and patterns |
| Development team | Implementation approach |
| QA Lead | Quality gates and release readiness |
| Compliance Officer | Regulatory requirements |
| DevOps Engineer | Infrastructure |

One human may hold several roles. Writers record the person behind each decision and never infer approval from a generated document.

## Success criteria for this documentation home

1. A reader traces a business objective to FR and NFR IDs, to epics and stories, and to a verification status through stable IDs.
2. Writers back every claim of implemented, tested, approved, or compliant with evidence, or label the claim Proposed, Assumption, Unknown, or Contradictory.
3. Writers keep open owner decisions visible with a named next action.
4. Writers keep the frozen `ideals/` sources unchanged.

## Traceability and status note

Writers trace purpose and scope to the project context and SPEC, requirement counts to the [SRS](../01-requirements/srs.md), and sequence to the [roadmap](../02-planning/roadmap.md). Writers mark the charter Approved only with a recorded owner approval. Approval record: Unknown in the sources.
