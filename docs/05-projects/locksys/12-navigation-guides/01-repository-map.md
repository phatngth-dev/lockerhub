# Repository Map: Three Sources and One Target Platform

Status: Proposed working guide. Evidence status: Verified for paths and counts observed on 2026-12-15. Owner role: Technical Writer. Date: 2026-12-15.

## 1. Top-level working layout

| Path | Tracking | Role for navigation |
|---|---|---|
| `docs/` | Tracked | Documentation framework and the full phase-organised LockSys document set. Entry point: [docs/README.md](../../../README.md). LockSys project entry: [docs/05-projects/locksys/README.md](../README.md). |
| `typst/` | Tracked | Generated Typst books for phases 00 to 15, the design pack, and Phase 99, the legacy assessment and old-source audit context book. Each folder holds Markdown-derived chapter files, a converter script, a `main.typ`, and a compiled PDF. |
| `design/` | Tracked | Current LockSys design pack: surface and screen docs, token data, OpenPencil builder, 36 exported PNG frames, annotations, and the 36-page design PDF. Entry: `design/README.md`. |
| `_handoffs/` | Tracked | One accepted handoff per phase, `PHASE-00-handoff.md` to `PHASE-15-handoff.md`, recording outcome, agents, outputs, evidence, gate results, and next-phase instructions. |
| `docs/_discovery/` | Tracked | Phase 00 discovery outputs: repository inventory, technology stack, implementation evidence, module inventory, vertical-slice inventory, dependency map, gap analysis, and production plan. |
| `docs/_audit/` | Tracked | Phase 15 audit reports, delivery index, final acceptance report, and the old-source audit under `intern-code-audit/`. |
| `ideals/ReSys.AnyLock/` | Untracked and gitignored, with its own `.git` | Ideal source set: BMAD product, architecture, design, epics, story files, SPEC, project context, parallelisation plan, constitution, generic method, and raw idea notes. |
| `SSSS/Intern/` | Untracked and gitignored | Old source archive and adjacent product snapshots. Audit it through the tracked audit documents; never edit it. Exclude `Leave/` in full. |
| `LockSys-OpenCode-Prompt-Pack-v1.0.0/` | Untracked prompt source, absent in the local workspace at guide writing | Earlier phase prompts and specialist agent definitions A0 to A19. Tracked handoffs and Typst books carry the completed phase record without it. |
| `.firecrawl/`, `.superpowers/` | Gitignored local working folders | Local research and session working folders. No product authority. |

## 2. Three source layers and their authority

```text
Ideal (intent)             Old source (predecessor presence)        Tracked platform docs (current LockSys target)
ideals/ReSys.AnyLock/      SSSS/Intern/                             docs/05-projects/locksys/
  |                          |                                       modules/ (15 files)
  |  crosswalk: guide 02     |  audit: docs/_audit/                  SRS 90 FRs and 39 NFR rows
  v                          |  intern-code-audit/                   requirements, architecture, data,
  +--------------------------+------------------------------------->  interfaces, hardware, security,
                                                                    verification, operations, design,
                                                                    support, user, release, audits
                                                                    typst/ phase books and design pack
```

| Rule | Source of truth |
|---|---|
| Current requirement statement and status | [SRS](../01-requirements/srs.md) and [modules/](../modules/) |
| Frozen provenance labels and full archive paths | [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md) |
| Open conflicts and unresolved pairs of positions | [contradiction-log.md](../10-maintenance/contradiction-log.md) |
| Cross-cutting evidence gaps and closing artifacts | [known-gaps.md](../10-maintenance/known-gaps.md) |
| Ideal-to-design anchors | [12-ideals-anchor-map.md](../11-end-to-end-system-design/12-ideals-anchor-map.md) |
| Old source inventory and comparison | [intern-code-audit/README.md](../../../_audit/intern-code-audit/README.md) |
| Document phase status and accepted outputs | Start with [PHASE-15-handoff.md](../../../../_handoffs/PHASE-15-handoff.md) for set-wide acceptance, then read the specific phase handoff under `_handoffs/`. |

## 3. Tracked platform map by phase

The phase program ran 00 to 15. Phase 05 design outputs live in the rebuilt `design/` pack and the `typst/phase05/` book. Phase 06 architecture also created ADR-016 to ADR-025 under `docs/05-architecture/architecture-decisions/`, continuing the ADR-001 to ADR-015 namespace in the LockSys ADR index.

| Phase and book | Main tracked document home | Phase handoff |
|---|---|---|
| 00 repository discovery | [docs/_discovery/](../../../_discovery/) | [PHASE-00](../../../../_handoffs/PHASE-00-handoff.md) |
| 01 stakeholders and governance | [docs/00-governance/](../../../00-governance/) | [PHASE-01](../../../../_handoffs/PHASE-01-handoff.md) |
| 02 product and business analysis | [docs/01-product/](../../../01-product/) and [docs/02-business-analysis/](../../../02-business-analysis/) | [PHASE-02](../../../../_handoffs/PHASE-02-handoff.md) |
| 03 domain modeling and lifecycles | [docs/03-domain/](../../../03-domain/) including `state-machines/` | [PHASE-03](../../../../_handoffs/PHASE-03-handoff.md) |
| 04 requirements and traceability | [docs/04-requirements/](../../../04-requirements/) and the LockSys project requirements at [docs/05-projects/locksys/01-requirements/](../01-requirements/) | [PHASE-04](../../../../_handoffs/PHASE-04-handoff.md) |
| 05 UX, design system, and mockups | `design/`, `typst/phase05/`, and the owner-directed [end-to-end design set](../11-end-to-end-system-design/README.md) | [PHASE-05](../../../../_handoffs/PHASE-05-handoff.md), kept as an acceptance record with a superseded pointer |
| 06 system architecture and ADRs | [docs/05-architecture/](../../../05-architecture/), `architecture-decisions/`, and the project [ADR index](../03-architecture/adr-index.md) | [PHASE-06](../../../../_handoffs/PHASE-06-handoff.md) |
| 07 application engineering | [docs/11-application-engineering/](../../../11-application-engineering/) | [PHASE-07](../../../../_handoffs/PHASE-07-handoff.md) |
| 08 data and multi-tenancy | [docs/07-data/](../../../07-data/) | [PHASE-08](../../../../_handoffs/PHASE-08-handoff.md) |
| 09 API, CLI, events, and integrations | [docs/08-interfaces/](../../../08-interfaces/) | [PHASE-09](../../../../_handoffs/PHASE-09-handoff.md) |
| 10 locker hardware, IoT, and offline | [docs/09-hardware/](../../../09-hardware/) | [PHASE-10](../../../../_handoffs/PHASE-10-handoff.md) |
| 11 security, privacy, and compliance | [docs/12-security/](../../../12-security/) and [docs/13-privacy-compliance/](../../../13-privacy-compliance/) | [PHASE-11](../../../../_handoffs/PHASE-11-handoff.md) |
| 12 quality, testing, performance, resilience | [docs/14-quality/](../../../14-quality/) | [PHASE-12](../../../../_handoffs/PHASE-12-handoff.md) |
| 13 cloud, operations, DevSecOps | [docs/15-platform-operations/](../../../15-platform-operations/) including `runbooks/` | [PHASE-13](../../../../_handoffs/PHASE-13-handoff.md) |
| 14 commercial, support, user docs, release | [docs/16-commercial/](../../../16-commercial/), [docs/18-support/](../../../18-support/), [docs/19-user-guides/](../../../19-user-guides/), [docs/20-release-maintenance/](../../../20-release-maintenance/) | [PHASE-14](../../../../_handoffs/PHASE-14-handoff.md) |
| 15 independent audit and acceptance | [docs/_audit/](../../../_audit/) and [docs/17-visual-delivery/](../../../17-visual-delivery/) PDFs | [PHASE-15](../../../../_handoffs/PHASE-15-handoff.md) |

## 4. Project document map inside `docs/05-projects/locksys/`

| Folder | Content |
|---|---|
| [00-governance/](../00-governance/) | Project charter, glossary, decision log, documentation plan, development plan, references, assumptions, risks. |
| [01-requirements/](../01-requirements/) | Project PRD, 90-FR SRS, 91 use cases, 90-row traceability matrix. |
| [02-planning/](../02-planning/) | Roadmap with 26 waves, epics, release plans, risk register. |
| [03-architecture/](../03-architecture/) | SAD, ADR-001 to ADR-015 index, data model, security plan. |
| [04-design/](../04-design/) | Earlier design set folder; current design output lives in `design/` and the [end-to-end design set](../11-end-to-end-system-design/README.md). |
| [05-development/](../05-development/) | API contracts and module guides. |
| [06-verification/](../06-verification/) | Project test plans and test strategy. |
| [07-release/](../07-release/) | Project release plans and notes; phase release outputs also live in `docs/20-release-maintenance/`. |
| [08-operations/](../08-operations/) | Project runbook and support process; phase operations outputs live in `docs/15-platform-operations/`. |
| [09-user/](../09-user/) | Earlier user and tenant-admin guides; Phase 14 handoff marks `09-user/` guides as historical records and current role guides live in `docs/19-user-guides/`. |
| [10-maintenance/](../10-maintenance/) | Requirement inventory, source freeze manifest, contradiction log, known gaps, maintenance plan. |
| [11-end-to-end-system-design/](../11-end-to-end-system-design/README.md) | Owner-directed end-to-end design set across web office, customer app, courier app, kiosk, CLI, platform API, and device layer. |
| [12-navigation-guides/](README.md) | This guide set. |
| [13-delivery/](../13-delivery/README.md) | Delivery and commercial readiness: roadmap, epics, release records, pricing, support, user guides, training, versioning, and audit limits. |
| [14-legacy-assessment/](../14-legacy-assessment/README.md) | Old-source audit home, discovery records, source freeze manifest, findings F-01 to F-16, navigation routes, and the [legacy delivery subfolder](../14-legacy-assessment/13-delivery/README.md). |
| [modules/](../modules/) | 15 full module files mapping FR ranges, stories, and dated legacy labels in words. |

## 5. Typst books and design pack

Each Typst phase folder contains a compiled PDF named after the phase, for example [Phase00-Repository-Discovery.pdf](../../../../typst/phase00/Phase00-Repository-Discovery.pdf) and [Phase15-Independent-Audit.pdf](../../../../typst/phase15/Phase15-Independent-Audit.pdf). The design book is [LockSys-Design-Pack.pdf](../../../../typst/phase05/LockSys-Design-Pack.pdf), and the legacy context book is [Phase99-Legacy-Assessment-and-Audit-Guide.pdf](../../../../typst/phase99/Phase99-Legacy-Assessment-and-Audit-Guide.pdf). The chapter `.typ` files come from the phase Markdown deliverables through each folder's converter script. Read the PDF for a linear book view; edit the owning Markdown document, then regenerate the book and PDF.

The `design/` pack holds surface map, Material 3 design system, screen-by-screen details under `design/docs/m3/`, screen inventory, component inventory, journey maps, accessibility review, role navigation matrix, patterns, information architecture, export manifest, annotations, modular page builders under `design/source/pages/`, `.fig` frames, PNGs, and the vector design pack PDF. `design/README.md` states the rebuild commands and the rule against hand-editing generated `.fig` files.

## 6. Counts useful for orientation

| Body | Measured shape |
|---|---|
| LockSys requirements and plan | 90 FRs, 39 NFR rows under 38 unique IDs, 15 module files, 91 use cases, 91 stories in 15 epics, 26 roadmap waves, 6 known gaps, 71 contradictions. |
| Ideal | One BMAD output set with 15 epics, 91 story files, 15 architecture ADRs, design and product documents, plus `specv2.md`, `spe.md`, `plan/`, and `idea_files/`. |
| Old source archive | 61 groups, 57 nonempty, 308 project files, 53 solutions, 17,273 C# files, 30 test projects, 851 migration scripts. Only four locker lineages enter the freeze manifest. |
| Design pack | 36 exported PNG frames in `design/mockups/screens/` and a 36-page vector PDF. |
| Prompt library | 68 canonical phrase blocks across 18 roles in `docs/03-prompts/by-role.md`, with matching document and MCP/skill indexes. |

Counts in tables that the gate checks stay fixed unless an owner changes the source record and regenerates every dependent table. See [07-traceability-status-and-gaps.md](07-traceability-status-and-gaps.md).
