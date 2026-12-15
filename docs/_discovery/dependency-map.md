---
id: DISC-DEP
title: LockSys Dependency Map
status: draft
owner: A5-enterprise-system-architect
reviewers:
  - A6-domain-module-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "1204dff61e24c121c58a6cc7d8806a7cbd0a57be"
  constitution: "ideals/ReSys.AnyLock/bmad-output/project-context.md"
  decision_log: "ideals/ReSys.AnyLock/bmad-output/decision-log.md"
evidence_status: proposed
standards: []
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Dependency Map (DISC-DEP)

Writers map documented dependencies between the 15 modules, across cross-cutting concerns, to external systems, and to documentation tooling. Writers mark every product dependency Proposed-documented with implementation Unknown. Writers mark documentation tooling dependencies Implemented because tracked builder scripts exercise them. Writers draw every product edge from a named source and cite the source path in the same row. Module identifiers MOD-01 to MOD-15 follow [module-inventory.md](module-inventory.md).

## How to read the direction

Writers write each adjacency row as "module depends on target". Appendix A of [ideals arch.md](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) draws arrows in the opposite reading: an arrow runs from a provider module to a consuming module. For example, the arch.md boundary map draws Tenants toward Facilities, and Appendix A of [ideals epic.md](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md) lists Tenants as the dependency of Facilities. Both statements describe one edge. Writers normalize every edge to the depends-on reading in the tables and cite both sources where both sources state the edge. The Mermaid source block near the end of this file uses the same depends-on reading.

## Module adjacency table

| Module | Depends on (documented) | Evidence path | Status |
|---|---|---|---|
| MOD-01 Tenants | No module. Foundation module. | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); component row in [sad.md Section 5](../05-projects/locksys/03-architecture/sad.md) | Proposed-documented; implementation Unknown |
| MOD-02 Facilities | MOD-01 Tenants | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); arrow Tenants to Facilities in [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | Proposed-documented; implementation Unknown |
| MOD-03 Assignment Engine | MOD-02 Facilities; MOD-04 Access Credentials per epic.md only | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md) lists Facilities and Access; [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) draws Facilities to Assignment Engine and draws no Access edge. Writers record the Access edge as single-source. | Proposed-documented; implementation Unknown |
| MOD-04 Access Credentials | MOD-01 Tenants | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); arrow Tenants to Access & Credentials in [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | Proposed-documented; implementation Unknown |
| MOD-05 Parcels | MOD-02 Facilities; MOD-03 Assignment Engine | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); component row in [sad.md Section 5](../05-projects/locksys/03-architecture/sad.md) names the assignment and access modules for Parcels | Proposed-documented; implementation Unknown |
| MOD-06 IT Assets | MOD-02 Facilities; MOD-04 Access Credentials | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); component row in [sad.md Section 5](../05-projects/locksys/03-architecture/sad.md) adds telemetry and integrations | Proposed-documented; implementation Unknown |
| MOD-07 Evidence | MOD-02 Facilities; MOD-04 Access Credentials | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); component row in [sad.md Section 5](../05-projects/locksys/03-architecture/sad.md) | Proposed-documented; implementation Unknown |
| MOD-08 Keys | MOD-02 Facilities; MOD-04 Access Credentials | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); component row in [sad.md Section 5](../05-projects/locksys/03-architecture/sad.md) adds telemetry | Proposed-documented; implementation Unknown |
| MOD-09 Rentals | MOD-02 Facilities; MOD-10 Billing | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); arrow Rentals to Billing in [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md); rental flow in [sad.md Section 6.5](../05-projects/locksys/03-architecture/sad.md) | Proposed-documented; implementation Unknown |
| MOD-10 Billing | MOD-01 Tenants | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); arrow Billing to Pricing in [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) states the reverse edge for MOD-15, recorded in the MOD-15 row | Proposed-documented; implementation Unknown |
| MOD-11 Maintenance | MOD-02 Facilities | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); arrow Facilities to Maintenance in [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | Proposed-documented; implementation Unknown |
| MOD-12 Notifications | MOD-01 Tenants | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); arrows from Parcels, IT Assets, Evidence, Keys, and Rentals to Notifications in [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | Proposed-documented; implementation Unknown |
| MOD-13 Identity and Users | MOD-01 Tenants | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md); arrow Tenants to Identity in [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | Proposed-documented; implementation Unknown |
| MOD-14 Integrations | MOD-01 Tenants per epic.md; MOD-06 IT Assets and MOD-07 Evidence per arch.md arrows | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md) lists Tenants; [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) draws IT Assets and Evidence toward Integrations. Writers record both source positions. | Proposed-documented; implementation Unknown |
| MOD-15 Pricing Plans | MOD-01 Tenants per epic.md; MOD-10 Billing per arch.md arrow | [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md) lists Tenants for the pricing row; [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) draws Billing to Pricing. Writers record both source positions and note the ownership tension under C-62 and C-63 in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md). | Proposed-documented; implementation Unknown |

## Cross-cutting dependencies

Writers record four cross-cutting dependencies that no single module row captures. Each row names the consuming side, the target, the evidence path, and the status.

| Consumer | Depends on | Evidence path | Status |
|---|---|---|---|
| Every module handler | MOD-13 Identity and Users for authentication, and the tenant resolver for tenant context. The request lifecycle routes each request through JWT validation and tenant resolution before any module handler runs. | Request lifecycle sequence in [arch.md Section 2](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) and restated steps in [sad.md Section 6.1](../05-projects/locksys/03-architecture/sad.md); ADR-010 and ADR-011 in [adr-index.md](../05-projects/locksys/03-architecture/adr-index.md) | Proposed-documented; implementation Unknown |
| Every module | MOD-01 Tenants for tenancy: PostgreSQL row-level security with `tenant_id` from the JWT claim, tenant-scoped Redis keys, and tenant headers on RabbitMQ events. | Driver row in [sad.md Section 3](../05-projects/locksys/03-architecture/sad.md); data isolation table in [arch.md Appendix B](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md); ADR-002 in [adr-index.md](../05-projects/locksys/03-architecture/adr-index.md) | Proposed-documented; implementation Unknown |
| MOD-05 Parcels, MOD-06 IT Assets, MOD-07 Evidence, MOD-08 Keys, MOD-09 Rentals | MOD-03 Assignment Engine for locker allocation, and MOD-12 Notifications for event messages. The telemetry flow also triggers the notification service on threshold breaches. | Boundary arrows in [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md); telemetry flow in [sad.md Section 6.2](../05-projects/locksys/03-architecture/sad.md); rental flow in [sad.md Section 6.5](../05-projects/locksys/03-architecture/sad.md) | Proposed-documented; implementation Unknown |
| All modules | Immutable audit logging. The architecture plan lists the audit trail against all modules, and the SAD restates immutable audit logging as a cross-cutting security concern. | Feature table in [arch.md Section 3](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md); cross-cutting concerns in [sad.md Section 8](../05-projects/locksys/03-architecture/sad.md) | Proposed-documented; implementation Unknown |

Writers flag one unresolved ownership edge inside the cross-cutting set. Entry C-40 in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md) records webhook ownership split between MOD-12 Notifications (FR-070) and MOD-14 Integrations (FR-079). Writers keep both edges visible in the tables and assign the settlement to the module owners. Writers also flag entry C-44, which records preventive maintenance ownership split between MOD-06 IT Assets and MOD-11 Maintenance. Neither flag changes a status in this map.

## External dependencies (named only)

Writers list external systems that sources name. Writers mark each external dependency Unknown because the tracked repository holds no contract, credential, configuration key, or test evidence for any named provider. Writers treat a name in a diagram as a naming claim only.

| External dependency | Named in | Consuming module | Status |
|---|---|---|---|
| Locker hardware and controllers (MetroClick, Gantner, LocknCharge; STM32F4 and EFR32 controllers; Zebra FX9600 RFID readers) | Context view in [sad.md Section 4](../05-projects/locksys/03-architecture/sad.md); edge layer in [arch.md Section 2](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | MOD-02 Facilities, MOD-04 Access Credentials | Unknown (named only). The SAD records the vendor spelling LocknCharge against LocknChg as Unknown and records hardware interoperability as an open ADR-004 question in [adr-index.md](../05-projects/locksys/03-architecture/adr-index.md). |
| MQTT 5.0 broker (EMQX or HiveMQ in arch.md; Eclipse Mosquitto or AWS IoT Core in the BMAD source) | Container row in [sad.md Section 5](../05-projects/locksys/03-architecture/sad.md); ADR-004 in [adr-index.md](../05-projects/locksys/03-architecture/adr-index.md) | MOD-02 Facilities telemetry ingestion | Unknown (named only, two source positions preserved) |
| Stripe payment processing (Adyen appears in arch.md and in the MOD-10 module PRD) | Context view in [sad.md Section 4](../05-projects/locksys/03-architecture/sad.md); external integrations in [arch.md Section 2](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | MOD-10 Billing | Unknown (named only). Entry C-22 in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md) records the one-gateway against two-gateway split. |
| SendGrid email delivery | Context view in [sad.md Section 4](../05-projects/locksys/03-architecture/sad.md); external integrations in [arch.md Section 2](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | MOD-12 Notifications | Unknown (named only) |
| Twilio SMS delivery | Context view in [sad.md Section 4](../05-projects/locksys/03-architecture/sad.md); external integrations in [arch.md Section 2](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | MOD-12 Notifications | Unknown (named only) |
| FCM and APNs push delivery | Context view in [sad.md Section 4](../05-projects/locksys/03-architecture/sad.md) | MOD-12 Notifications | Unknown (named only). Entry C-07 in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md) records the mobile scope tension behind push channels. |
| ServiceNow, Jamf, and Intune ITSM and MDM systems | Context view in [sad.md Section 4](../05-projects/locksys/03-architecture/sad.md); external integrations in [arch.md Section 2](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | MOD-14 Integrations, MOD-06 IT Assets | Unknown (named only). Entries C-39 and C-43 in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md) record connector scope splits. |

PROJECT_CONTEXT.md Section 2 names Stripe, SendGrid, and Twilio as intended providers and requires writers to verify actual integration scope and data flows. Writers record that instruction as open: naming satisfies no verification step in this map.

## Documentation tooling dependencies (Implemented)

Writers record tooling dependencies separately because tracked scripts prove them. Each builder depends on an external tool on PATH or in a virtual environment, and each builder writes tracked output files.

| Builder (tracked script) | Depends on | Output evidence | Status |
|---|---|---|---|
| [build_mockups.py](../../design/source/mockup_kit.py) and [build_surface_mockups.py](../../design/source/build_design.py) | The `openpencil` CLI on PATH for eval, render, and export calls, plus `pypdf` inside the builder virtual environment for merges. The script header in each file states both requirements. | Tracked PNG and PDF frames under `docs/mockup/`, including [locksys-mockup.pdf](../../design/mockups/locksys-design-pack.pdf) and [locksys-system-design.pdf](../../design/mockups/locksys-design-pack.pdf). | Implemented |
| [build_pdf.py](../pdf/build_pdf.py) | `reportlab` for PDF generation and `pypdf` for the `--check` verification path, inside an isolated virtual environment per the script header. | Tracked pack at [LockSys-Communication-Pack.pdf](../pdf/LockSys-Communication-Pack.pdf). | Implemented |

Writers verify one absence for diagram tooling: the host carries no `mmdc` binary (`which mmdc` returns no path in the Phase 00 sampling shell). Writers therefore treat every Mermaid block in the tracked documentation as source only until a later phase renders the block with a verified renderer. The block below follows that rule.

## Mermaid source (unrendered)

Writers include the following Mermaid source for reviewer convenience. Writers label the block unrendered source. No renderer produced an image from this block in Phase 00, and writers claim no rendered evidence from the block.

```mermaid
graph TD
    MOD02[MOD-02 Facilities] --> MOD01[MOD-01 Tenants]
    MOD03[MOD-03 Assignment Engine] --> MOD02
    MOD04[MOD-04 Access Credentials] --> MOD01
    MOD05[MOD-05 Parcels] --> MOD02
    MOD05 --> MOD03
    MOD06[MOD-06 IT Assets] --> MOD02
    MOD06 --> MOD04
    MOD07[MOD-07 Evidence] --> MOD02
    MOD07 --> MOD04
    MOD08[MOD-08 Keys] --> MOD02
    MOD08 --> MOD04
    MOD09[MOD-09 Rentals] --> MOD02
    MOD09 --> MOD10[MOD-10 Billing]
    MOD10 --> MOD01
    MOD11[MOD-11 Maintenance] --> MOD02
    MOD12[MOD-12 Notifications] --> MOD01
    MOD13[MOD-13 Identity and Users] --> MOD01
    MOD14[MOD-14 Integrations] --> MOD01
    MOD15[MOD-15 Pricing Plans] --> MOD01
    MOD15 --> MOD10
    MOD05 --> MOD12
    MOD06 --> MOD12
    MOD07 --> MOD12
    MOD08 --> MOD12
    MOD09 --> MOD12
    INFRA[PostgreSQL RLS, Redis, RabbitMQ, MQTT broker]:::ext
    MOD01 --> INFRA
    MOD02 --> Hardware[Hardware controllers and RFID readers]:::ext
```

## Open points

Writers carry four open points forward without resolving them in Phase 00:

1. Writers record three direction or presence differences between [epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md) and [arch.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md): the MOD-03 Access edge, the MOD-14 Tenants against IT Assets and Evidence edges, and the MOD-15 Tenants against Billing edges. Phase 03 domain modeling must confirm one direction per edge.
2. Writers record webhook ownership (C-40), preventive maintenance ownership (C-44), plan definition ownership (C-62), and usage pricing ownership (C-63) as unresolved in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md).
3. Writers record deployment mode (C-06) and the .NET 8 support horizon (C-13) as constraints behind every infrastructure edge, because the SAD marks deployment Contradictory in [sad.md Section 7](../05-projects/locksys/03-architecture/sad.md).
4. Writers record every external provider as named only. A later phase must evidence each provider with a contract, a configuration key, or a test before any writer upgrades a status.

## Traceability and status note

Writers trace module edges to Appendix A of [ideals epic.md](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md) and Appendix A of [ideals arch.md](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md), component rows and flows to [sad.md Sections 3 to 6 and Section 8](../05-projects/locksys/03-architecture/sad.md), decisions to [adr-index.md](../05-projects/locksys/03-architecture/adr-index.md), module identities to [module-inventory.md](module-inventory.md), and open splits to [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md). Writers trace tooling edges to the tracked builder scripts under `docs/mockup/source/` and `docs/pdf/`. Writers apply the evidence vocabulary in [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md). Writers mark every product dependency Proposed-documented with implementation Unknown, every external dependency Unknown (named only), and the two builder tooling dependencies Implemented. Approval record: none.
