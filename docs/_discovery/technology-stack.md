---
id: DISC-TECH
title: LockSys Technology Stack Evidence
status: draft
owner: A1-repository-evidence-analyst
reviewers:
  - A0-documentation-architect
source_baseline:
  repository_commit: 1204dff61e24c121c58a6cc7d8806a7cbd0a57be
  constitution: ideals/ReSys.AnyLock/bmad-output/project-context.md
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: verified
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 42010
created: 2026-12-15
last_reviewed: 2026-12-15
---

# LockSys Technology Stack Evidence

## Purpose

The analyst records what source documents claim about the LockSys stack and what the tracked repository proves. Writers use the evidence vocabulary from [PROJECT_CONTEXT](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/context/PROJECT_CONTEXT.md) Section 9. Writers never collapse Proposed, Assumption, Unknown, and Implemented into one status.

## How to read the status column

The analyst assigns two meanings in one cell where the sources require both meanings. Writers read the first status as the status of the claim as a target and the second status as the status of the claim as implemented product evidence. For example, a layer with the entry Proposed and Unknown states a proposed target with unknown implementation. Host toolchain versions record only tools installed on the machine on 2026-12-15 and prove no project adoption.

## Claimed product stack

| Layer | Claimed in PROJECT_CONTEXT or ideals | Tracked-repo evidence | Host toolchain | Status |
|---|---|---|---|---|
| Runtime | .NET 8 and C# 12 in PROJECT_CONTEXT Section 2 and in the [constitution](../../ideals/ReSys.AnyLock/bmad-output/project-context.md) Core Constraints | None in the tracked set. Old archive trees target net8.0 (hub lineage) and net6.0 (rental lineage); paths live in the freeze manifest | dotnet 11.0.100 | Proposed historical target, baseline expired 2026-11-10 (MCP-verified), Unknown implementation |
| Backend | Modular monolith with vertical slices and CQRS in PROJECT_CONTEXT Section 2 and in the constitution | None as code. Writers record architecture intent in Markdown under `docs/05-projects/locksys/03-architecture/` and `modules/` | dotnet 11.0.100 | Proposed target and Unknown implementation |
| Database | PostgreSQL 16 with Row-Level Security in PROJECT_CONTEXT Section 2 and in the constitution. TimescaleDB appears in the same stack lists | None. No migration, schema file, database config, or connection string appears in the tracked set | None recorded | Proposed target and Unknown implementation |
| Messaging | MQTT 5, MQTT 5.0, and RabbitMQ in PROJECT_CONTEXT Section 2 and in the constitution | None. No broker config, topic definition, client code, or message contract file appears in the tracked set | None recorded | Proposed target and Unknown implementation |
| Cache | Redis 7 in PROJECT_CONTEXT Section 2 and in the constitution | None. No cache config, namespace definition, or client code appears in the tracked set | None recorded | Proposed target and Unknown implementation |
| Frontend | Responsive web interface in PROJECT_CONTEXT Section 2 and in the constitution Non-Goals | None as application code. Writers record mockup PNG and PDF artifacts under `docs/mockup/` | node v26.13.1 | Proposed target and Unknown implementation |
| Mobile | The constitution states no native mobile applications in v1. PROJECT_CONTEXT Section 2 records a conflict with a request for an application | None as native application code. Writers record mobile mockup artifacts such as `docs/mockup/m05-rental-mobile.png` and mobile design Markdown | node v26.13.1 | Contradictory |
| Kiosk and device | External locker hardware integration in PROJECT_CONTEXT Sections 1 and 2. The constitution lists example hardware families and states no custom firmware | None. No device SDK, firmware file, protocol definition, or hardware test record appears in the tracked set | None recorded | Proposed target and Unknown implementation |
| CLI | PROJECT_CONTEXT Section 4 describes a candidate CLI surface with command groups | None as a LockSys CLI product. The tracked Python tools serve documentation tasks only | python3 3.15.2 | Proposed target and Unknown implementation |
| API | PROJECT_CONTEXT Section 4 describes separate management, device, webhook, and event interfaces as surfaces to establish | None as running code. Writers record API contract Markdown under the LockSys project documents | node v26.13.1 and dotnet 11.0.100 record host presence only | Proposed target and Unknown implementation |
| Deployment and CI | Docker, Kubernetes, Helm, and GitHub Actions in PROJECT_CONTEXT Section 2 and in the constitution. AWS and GCP appear as unconfirmed hosting options | None. No Dockerfile, Helm chart, Kubernetes manifest, workflow file, or cloud config appears in the tracked set | None recorded for containers or clusters | Proposed target and Unknown implementation |
| Observability | PROJECT_CONTEXT Section 8 names monitoring concerns for later design. The constitution glossary names SignalR, Hangfire, and the outbox pattern | None. No metrics config, dashboard definition, tracing config, or alert rule appears in the tracked set | None recorded | Assumption target and Unknown implementation |
| External providers | Stripe, SendGrid, and Twilio in PROJECT_CONTEXT Section 2. The constitution states Stripe only for payments and SendGrid and Twilio for email and SMS | None. No provider SDK usage, webhook handler, credential reference, or integration test appears in the tracked set | None recorded | Proposed target and Unknown implementation |

## Notes on specific layers

### Runtime lifecycle tension (MCP-verified 2026-12-15)

You must treat the .NET 8 baseline as expired. Microsoft ended .NET 8 LTS support on 2026-11-10 and ends .NET 10 LTS support on 2028-11-14. The lifecycle table lists .NET 8 (LTS) from 2023-11-14 to 2026-11-10, .NET 10 from 2025-11-11 to 2028-11-14, and .NET 6.0 (LTS) ending 2024-11-12. Sources: Microsoft Learn lifecycle page for .NET and .NET Core, retrieved 2026-12-15 through Firecrawl scrape of `learn.microsoft.com/en-us/lifecycle/products/microsoft-net-and-net-core`; Context7 records for `/websites/learn_microsoft_en-us_dotnet` confirm LTS releases receive three years of patches and list .NET 10.0 (LTS) support ending 2028-11-14. The [project charter](../05-projects/locksys/00-governance/project-charter.md) logs the same horizon under contradiction C-13 and requires an owner decision before implementation.

Writers keep the .NET 8 claim as a historical target only. The sponsor records an ADR that adopts .NET 10 LTS or a funded support extension (DEC-P00-03) before any phase specifies target frameworks. The old rental-apis tree targets net6.0, a runtime Microsoft stopped supporting on 2024-11-12, so you must budget a major-version upgrade for that code path. Host dotnet 11.0.100 proves the machine carries a newer SDK. You gain no evidence about a project target framework from the host SDK.

### Deployment direction tension

PROJECT_CONTEXT Section 2 states that AWS and GCP hosting direction remains unconfirmed. The charter records cloud-only statements in the SPEC and project context and self-hosted options in the platform architecture plan under contradiction C-06. Writers preserve both positions and assign Unknown status to any single hosting claim.

### Mobile direction tension

The constitution Non-Goals section states web based responsive UI only with no iOS or Android native applications. PROJECT_CONTEXT Section 2 records a conflict between that position and a current request for an application. The charter logs the topic under contradiction C-07. Writers assign Contradictory status and record the open decision without resolving the conflict in Phase 00.

### Messaging and tenancy caution

PROJECT_CONTEXT Section 2 states that named technologies require discovery of actual responsibilities and usage. Writers therefore treat MQTT 5, Redis 7, RabbitMQ, and TimescaleDB as named candidates only. No tracked config assigns responsibilities to any named technology.

## Documentation tooling stack

The analyst finds implemented documentation tooling in the tracked repository and on the host. Writers assign Implemented status to the tracked builders and checker and Tested status only where a recorded run proves the result.

| Tooling layer | Tracked or host evidence | Version or location | Status |
|---|---|---|---|
| Gate checker | `docs/tools/check_docs.py` at 133 lines. Writers run the checker and record OVERALL PASS on 2026-12-15 | python3 3.15.2 on the host | Implemented and Tested for documentation checks |
| PDF builder | `docs/pdf/build_pdf.py` at 188 lines. The builder imports reportlab and states an isolated venv toolchain in `docs/pdf/README.md` | reportlab 4.5.1 and pypdf 7.4.0 in `/tmp/opencode/pdfvenv`. The venv sits outside the repository and outside the tracked set | Implemented. Tested only through the venv invocation recorded in the implementation evidence file |
| Mockup builders | `docs/mockup/source/build_mockups.py` at 424 lines and `docs/mockup/source/build_surface_mockups.py` at 355 lines | python3 3.15.2 on the host | Implemented |
| Design and mockup artifacts | 23 `.fig` files under `docs/mockup/source/`, 22 `.png` files under `docs/mockup/`, and 25 `.pdf` files in the tracked set | OpenPencil source handling appears in the decision log settlement record. Artifact formats prove stored outputs only | Implemented as stored artifacts |
| PDF checker | `docs/pdf/build_pdf.py --check` run through `/tmp/opencode/pdfvenv/bin/python` | pages 80, headings PASS, images 22, PASS | Tested for the communication pack PDF |
| Typst host tool | Host command reports typst 0.15.1 | Installed on the host. No tracked builder script in the inspected set invokes typst | Unknown project use |
| Diagram and conversion tools | Host PATH search finds no `mmdc`, no `pandoc`, and no `wkhtmltopdf` | Absent on 2026-12-15 | Unknown availability for later phases. Writers do not claim the tools |

The analyst notes one reproducibility limit. A direct run of `python3 docs/pdf/build_pdf.py` on the host fails with `ModuleNotFoundError` for reportlab because the system python3 carries no reportlab package. The venv at `/tmp/opencode/pdfvenv` supplies reportlab and pypdf. Writers record the venv as host state outside the repository and never treat the venv as tracked project evidence.

## Summary

Writers claim every product stack layer as a proposed or assumed target and record Unknown implementation status for each layer. No tracked manifest, code file, migration, container file, workflow file, or provider integration corroborates a product layer. Writers claim Implemented status only for the documentation tooling named in this file. Readers continue with [repository inventory](./repository-inventory.md) and [implementation evidence](./implementation-evidence.md).

## Appendix: MCP verification log (2026-12-15 correction pass)

| Tool | Query | Result used |
|---|---|---|
| Context7 (`resolve-library-id` + `query-docs`, library `/websites/learn_microsoft_en-us_dotnet`) | .NET 8 LTS and .NET 10 LTS support end dates | LTS releases receive three years of free support and patches. The current supported list ends .NET 10.0 (LTS) on 2028-11-14 |
| Firecrawl search + scrape | Microsoft .NET lifecycle end-of-support table | .NET 8 (LTS): 2023-11-14 to 2026-11-10. .NET 10: 2025-11-11 to 2028-11-14. .NET 6.0 (LTS) ended 2024-11-12. Publisher page: `learn.microsoft.com/en-us/lifecycle/products/microsoft-net-and-net-core` |

Writers recorded no other external claim in this correction pass. Library-specific API guidance for later phases goes through Context7 at the exact version a manifest declares, per the MCP policy.
