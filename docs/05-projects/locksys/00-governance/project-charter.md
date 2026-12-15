# Project Charter: LockSys

Status: Proposed. This charter consolidates the planning sources listed under Authority. You read the charter as intent and constraints. Owner approval sits outside this page. Nothing in the charter counts as implemented on the strength of the charter text.
Authority: BMAD project context and SPEC govern problem, scope, constraints, and non-goals. Record disagreements in the [contradiction log](../10-maintenance/contradiction-log.md).

Provenance: full source paths and freeze details sit in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md).

## Purpose

LockSys delivers a SaaS platform for managing smart-locker networks across many business verticals: parcels, IT assets, evidence, keys, and rentals. Tenants get multi-tenant isolation, hardware-agnostic integration, real-time monitoring, and compliance support.

SPEC states the problem as fragmented solutions, costly multi-month integration, high compliance cost, and vendor lock-in. SPEC attributes market percentages and dollar figures, through the PRFAQ, to interviews with 50 or more organizations. No interview record exists in the repository. Mark those figures Unknown until a cited record supports the figures.

## Scope

- You plan 15 modules in four phases: foundation, MVP verticals, enterprise, and monetization. See [roadmap.md](../02-planning/roadmap.md).
- Count 90 functional requirement IDs and 38 distinct non-functional requirement IDs across 39 source rows. See the [SRS](../01-requirements/srs.md).
- Sources claim 544 or more vertical slices. No slice catalog exists in the repository. Log the topic under contradiction C-10 and keep the figure out of counts. Keep business verticals, platform modules, and vertical slices as three separate catalogs.

## Constraints and non-goals

| Topic | Source position | Status in this charter |
|---|---|---|
| Stack | .NET 8 (C# 12), PostgreSQL 16, MQTT 5.0, Redis 7, RabbitMQ, TimescaleDB stated as locked in SPEC | Proposed planning baseline. The v2 charter records Microsoft end of support for .NET 8 on 2026-11-10. Log the horizon under contradiction C-13 and get an owner decision before implementation |
| Architecture | Modular monolith with vertical slices (CQRS) | Proposed |
| Deployment | SPEC and project context state cloud-only on AWS or GCP. The platform architecture plan designs self-hosted options | Contradictory under C-06. Preserve both positions |
| Mobile | Native apps stay a v1 non-goal. Architecture material depicts a future mobile app | Contradictory under C-07 |
| Language | English-only for v1 | Proposed source position |
| Compliance | GDPR, HIPAA, PCI-DSS, FedRAMP, and CJIS stated as mandatory for MVP | Applicability Unknown per framework until an assessment records data, roles, jurisdiction, and evidence |
| Team | SPEC states one team of 5 to 8 engineers. The v2 development plan organizes work for a solo developer with agent support | Proposed. See [development-plan.md](development-plan.md) |
| Timeline | MVP in 6 months, full platform in 12 months | Target with no schedule evidence |
| Excluded | Custom firmware, custom ML/AI, blockchain, video surveillance, custom payment gateway, custom email and SMS providers, white-label mobile apps | Preserve the exclusion list from the sources |

## Success measures

You restate targets here. Claim no results from target tables. Source label: SPEC and BMAD product brief.

| Metric | 3 months | 6 months | 12 months |
|---|---|---|---|
| Customers | 50 | 100 | 200 |
| Monthly recurring revenue | $50K | $100K | $200K |
| Devices connected | 500 | 2,000 | 10,000 |
| Uptime | 99.9% | 99.9% | 99.9% |
| Compliance audit pass rate | 100% | 100% | 100% |
| Deployment time | 2 weeks | 1 week | 3 days |

Project context states different headline targets, 500 or more tenants and 100 percent audit pass. Preserve both sets. Contradiction C-12 records the tension. Define a counting unit, period, and source system for each metric before you report a value.

## Stakeholders and decision authority

Source label: BMAD project context.

| Role | Decides |
|---|---|
| Product Owner | Scope and priority |
| System Architect | Architecture, stack, and patterns |
| Development team | Implementation approach |
| QA Lead | Quality gates and release readiness |
| Compliance Officer | Regulatory requirements |
| DevOps Engineer | Infrastructure |

One human may hold several roles. Record the person behind each decision. Treat a generated document as proof of nothing. Approval needs a record with a name and a date.

## Success criteria for this documentation home

1. You trace a business objective to FR and NFR IDs, to epics and stories, and to a verification status through stable IDs.
2. You back each implemented, tested, approved, or compliant claim with evidence. Label a claim Proposed, Assumption, Unknown, or Contradictory where evidence falls short.
3. Keep open owner decisions visible with a named next action.
4. Keep frozen source material unchanged.

## Traceability and status note

Purpose and scope trace to project context and SPEC. Requirement counts trace to the [SRS](../01-requirements/srs.md). Sequence traces to the [roadmap](../02-planning/roadmap.md). Mark the charter Approved with a recorded owner approval. Approval record: Unknown in the sources.
