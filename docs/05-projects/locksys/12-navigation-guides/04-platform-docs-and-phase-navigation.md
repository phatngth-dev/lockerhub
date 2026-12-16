# Platform Docs and Phase Navigation

Status: Proposed working guide. Evidence status: Verified for folder and file paths observed on 2026-12-15; every product claim stays Proposed or Unknown. Owner role: Technical Writer. Date: 2026-12-15.

## 1. Two document layers

The tracked platform documentation has two layers that share the repository and cross-link each other.

| Layer | Entry point | What it covers |
|---|---|---|
| Framework and role method | [docs/README.md](../../../README.md) | Standards register, evidence rules, document control, 18 role guides, 20 templates, 68 prompt phrases, agent orchestration, MCP and skill maps, verification gates. |
| LockSys project and phase set | [docs/05-projects/locksys/README.md](../README.md) | Project governance, requirements, modules, planning, architecture, design, security, quality, operations, support, user guides, maintenance, and this guide set. The phase books and handoffs record how the phase outputs were produced. |

Framework companions:

- [docs/00-framework/standards-register.md](../../../00-framework/standards-register.md): standards editions, publisher links, retrieval dates, and claims used. Cite this register instead of stating a standard clause from memory.
- [docs/00-framework/evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md): evidence vocabulary, trace chain, snapshot rule, freeze rule, contradiction handling.
- [docs/00-framework/document-control.md](../../../00-framework/document-control.md): naming, versioning, review, approval, and frontmatter exemptions.
- [docs/01-roles/README.md](../../../01-roles/README.md): 18 roles and the RACI summary across 20 templates.
- [docs/02-templates/](../../../02-templates/): fill-in document templates.
- [docs/03-prompts/README.md](../../../03-prompts/README.md): canonical prompt phrases in `by-role.md`, indexed by document and by MCP or skill.
- [docs/04-agents-mcp-skills/verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md): gate names, commands, and pass conditions.
- [docs/04-agents-mcp-skills/orchestration.md](../../../04-agents-mcp-skills/orchestration.md): agent orchestration model.

## 2. Reading routes by role or question

| Reader or task | Read in this order |
|---|---|
| New reader who needs the LockSys story | [../README.md](../README.md), [project charter](../00-governance/project-charter.md), [glossary](../00-governance/glossary.md), [SRS](../01-requirements/srs.md), [PRD](../01-requirements/prd.md), [use cases](../01-requirements/use-cases.md), [traceability matrix](../01-requirements/traceability-matrix.md), [roadmap](../02-planning/roadmap.md), [epics](../02-planning/epics.md), then module files for the scope. |
| Sponsor or Product Owner | [project charter](../00-governance/project-charter.md), [development plan](../00-governance/development-plan.md), [roadmap](../02-planning/roadmap.md), [known gaps](../10-maintenance/known-gaps.md), [decision log](../00-governance/decision-log.md), and the [Phase 15 final acceptance report](../../../_audit/final-acceptance-report.md) with its documentation-only limit. |
| Business Analyst or requirements worker | [srs.md](../01-requirements/srs.md), [use-cases.md](../01-requirements/use-cases.md), [traceability-matrix.md](../01-requirements/traceability-matrix.md), [requirement-inventory.md](../10-maintenance/requirement-inventory.md), [contradiction log](../10-maintenance/contradiction-log.md), [docs/04-requirements/](../../../04-requirements/), [docs/03-domain/](../../../03-domain/), and the affected [module files](../modules/). |
| System Architect | [SAD](../03-architecture/sad.md), [ADR index](../03-architecture/adr-index.md), [data model](../03-architecture/data-model.md), [security plan](../03-architecture/security-plan.md), [docs/05-architecture/](../../../05-architecture/) including `architecture-decisions/` for ADR-016 to ADR-025, and the [end-to-end design set](../11-end-to-end-system-design/09-e2e-architecture.md). |
| Backend Engineer | Assigned FR rows in [srs.md](../01-requirements/srs.md) and [module file](../modules/), [docs/03-domain/](../../../03-domain/) `state-machines/`, [docs/05-architecture/](../../../05-architecture/), [docs/07-data/](../../../07-data/), [docs/08-interfaces/](../../../08-interfaces/), [API contracts](../05-development/api-contracts.md), and [event contracts](../../../08-interfaces/event-contracts/event-catalog.md). |
| Frontend, Mobile, or CLI Engineer | [docs/11-application-engineering/](../../../11-application-engineering/) specifications, [client architecture](../../../11-application-engineering/client-architecture.md), [page, API, and permission matrix](../../../11-application-engineering/page-api-permission-matrix.md), [frontend security and session model](../../../11-application-engineering/frontend-security-and-session-model.md), [offline and error state model](../../../11-application-engineering/offline-and-error-state-model.md), `design/` docs and surface frames, and the [end-to-end design set](../11-end-to-end-system-design/README.md) surface documents. |
| UX Researcher, UI Designer, or design reviewer | [design/README.md](../../../../design/README.md), `design/docs/surface-map.md`, `design/docs/design-system.md`, `design/docs/screen-inventory.md`, `design/docs/component-inventory.md`, `design/docs/journeys.md`, `design/docs/accessibility-review.md`, `design/docs/information-architecture.md`, `design/docs/role-navigation-permission-matrix.md`, `design/docs/business-logic-patterns.md`, the [end-to-end design index](../11-end-to-end-system-design/README.md), and [annotations](../../../../design/mockups/frame-annotations.md). Read the design hazard in guide 07 before choosing a design-system dialect. |
| Embedded or IoT Engineer | [docs/09-hardware/](../../../09-hardware/) all 11 documents, [device state machine](../../../03-domain/state-machines/device-lifecycle.md), [compartment door state machine](../../../03-domain/state-machines/compartment-door.md), [device and hardware security](../../../12-security/device-and-hardware-security.md), [hardware integration and HIL testing](../../../14-quality/hardware-integration-and-hil-testing.md), and the kiosk design document [06-kiosk-design.md](../11-end-to-end-system-design/06-kiosk-design.md). |
| Data Engineer | [docs/07-data/](../../../07-data/) all 10 documents, ADR-002 and ADR-021, [multi-tenancy and RLS](../../../07-data/multi-tenancy-and-rls.md), [data retention and legal hold](../../../07-data/retention-deletion-and-legal-hold.md), [tenant isolation and security testing](../../../14-quality/tenant-isolation-and-security-testing.md), and the related module files. |
| Security Engineer or Compliance Privacy | [docs/12-security/](../../../12-security/), [docs/13-privacy-compliance/](../../../13-privacy-compliance/), [docs/00-framework/standards-register.md](../../../00-framework/standards-register.md), [threat model](../../../12-security/threat-model.md), [control and evidence matrix](../../../13-privacy-compliance/control-and-evidence-matrix.md), and the [WCAG conflict C-71](../10-maintenance/contradiction-log.md). |
| QA Engineer | [test strategy](../06-verification/test-strategy.md), [test plans](../06-verification/test-plans.md), [docs/14-quality/](../../../14-quality/) all 11 documents, [quality gates and release criteria](../../../14-quality/quality-gates-and-release-criteria.md), [functional and domain test catalog](../../../14-quality/functional-and-domain-test-catalog.md), [test environment and data](../../../14-quality/test-environment-and-data.md), and [verification design](../11-end-to-end-system-design/11-verification-design.md). |
| DevOps SRE or Support Operations | [docs/15-platform-operations/](../../../15-platform-operations/), [infrastructure architecture](../../../15-platform-operations/infrastructure-architecture.md), [environment and deployment strategy](../../../15-platform-operations/environment-and-deployment-strategy.md), [DevSecOps and CI/CD](../../../15-platform-operations/devsecops-and-ci-cd.md), [production readiness](../../../15-platform-operations/production-readiness-and-service-acceptance.md), `runbooks/`, [docs/18-support/](../../../18-support/), and the release documents under [docs/20-release-maintenance/](../../../20-release-maintenance/). |
| Commercial or release reader | [docs/16-commercial/](../../../16-commercial/), [docs/18-support/](../../../18-support/), [docs/19-user-guides/](../../../19-user-guides/), [docs/20-release-maintenance/](../../../20-release-maintenance/), and the [release plan](../02-planning/release-plan.md). |
| Old source researcher | Guide [03-old-source-to-platform-map.md](03-old-source-to-platform-map.md) and the [old-source audit](../../../_audit/intern-code-audit/README.md). |
| Phase or gate reviewer | [guide 05](05-build-and-implementation-playbook.md), [guide 06](06-agent-and-role-routing.md), [verification gates](../../../04-agents-mcp-skills/verification-gates.md), and the relevant [_handoffs/PHASE-XX-handoff.md](../../../../_handoffs/PHASE-15-handoff.md). |

## 3. Phase book and handoff index

Each Typst PDF is a linear compilation of the phase Markdown deliverables. Use the PDF for reading and the owning Markdown file for editing and links. The Phase 05 design folder was replaced by the `design/` pack and `typst/phase05/`.

| Phase | Typst book | Main output folders |
|---|---|---|
| 00 | [Phase00-Repository-Discovery.pdf](../../../../typst/phase00/Phase00-Repository-Discovery.pdf) | `docs/_discovery/` |
| 01 | [Phase01-Stakeholders-Governance.pdf](../../../../typst/phase01/Phase01-Stakeholders-Governance.pdf) | `docs/00-governance/` |
| 02 | [Phase02-Product-Business-Analysis.pdf](../../../../typst/phase02/Phase02-Product-Business-Analysis.pdf) | `docs/01-product/`, `docs/02-business-analysis/` |
| 03 | [Phase03-Domain-Modeling.pdf](../../../../typst/phase03/Phase03-Domain-Modeling.pdf) | `docs/03-domain/` |
| 04 | [Phase04-Requirements-Traceability.pdf](../../../../typst/phase04/Phase04-Requirements-Traceability.pdf) | `docs/04-requirements/` |
| 05 | [LockSys-Design-Pack.pdf](../../../../typst/phase05/LockSys-Design-Pack.pdf) | `design/` and `typst/phase05/` |
| 06 | [Phase06-Architecture-ADRs.pdf](../../../../typst/phase06/Phase06-Architecture-ADRs.pdf) | `docs/05-architecture/` |
| 07 | [Phase07-Application-Engineering.pdf](../../../../typst/phase07/Phase07-Application-Engineering.pdf) | `docs/11-application-engineering/` |
| 08 | [Phase08-Data-Multitenancy.pdf](../../../../typst/phase08/Phase08-Data-Multitenancy.pdf) | `docs/07-data/` |
| 09 | [Phase09-API-CLI-Events.pdf](../../../../typst/phase09/Phase09-API-CLI-Events.pdf) | `docs/08-interfaces/` |
| 10 | [Phase10-Hardware-IoT-Offline.pdf](../../../../typst/phase10/Phase10-Hardware-IoT-Offline.pdf) | `docs/09-hardware/` |
| 11 | [Phase11-Security-Privacy-Compliance.pdf](../../../../typst/phase11/Phase11-Security-Privacy-Compliance.pdf) | `docs/12-security/`, `docs/13-privacy-compliance/` |
| 12 | [Phase12-Quality-Testing-Performance.pdf](../../../../typst/phase12/Phase12-Quality-Testing-Performance.pdf) | `docs/14-quality/` |
| 13 | [Phase13-Cloud-Operations-DevSecOps.pdf](../../../../typst/phase13/Phase13-Cloud-Operations-DevSecOps.pdf) | `docs/15-platform-operations/` |
| 14 | [Phase14-Commercial-Support-Release.pdf](../../../../typst/phase14/Phase14-Commercial-Support-Release.pdf) | `docs/16-commercial/`, `docs/18-support/`, `docs/19-user-guides/`, `docs/20-release-maintenance/` |
| 15 | [Phase15-Independent-Audit.pdf](../../../../typst/phase15/Phase15-Independent-Audit.pdf) | `docs/_audit/`, `docs/17-visual-delivery/` PDFs |

The [Phase 99 Legacy Assessment and Old-Source Audit Guide](../../../../typst/phase99/Phase99-Legacy-Assessment-and-Audit-Guide.pdf) compiles the project [14-legacy-assessment/](../14-legacy-assessment/README.md) index, its [legacy delivery subfolder](../14-legacy-assessment/13-delivery/README.md), the old-source audit files, and the old-source navigation guide as one context book. It records legacy context and does not change any status.

Each phase handoff in `_handoffs/` records what was completed, what was not, agents, outputs, evidence, decisions, assumptions, risks, traceability changes, tool logs, gate results, and next-phase instructions. Start with [PHASE-15-handoff.md](../../../../_handoffs/PHASE-15-handoff.md) to confirm set-wide acceptance and its documentation-only limit, then open the handoff for the phase that owns your question.

## 4. Owner-directed end-to-end design set

[docs/05-projects/locksys/11-end-to-end-system-design/README.md](../11-end-to-end-system-design/README.md) indexes an owner-directed design set that spans six surfaces plus the device layer:

| Document | Scope |
|---|---|
| [01-discovery-ba-domain.md](../11-end-to-end-system-design/01-discovery-ba-domain.md) | Actors ACT-01 to ACT-12, surface inventory, capabilities, journeys, domain rules. |
| [02-design-systems.md](../11-end-to-end-system-design/02-design-systems.md) | Design-system assignment per surface, token mapping, and open design decisions. |
| [03-web-office-design.md](../11-end-to-end-system-design/03-web-office-design.md) | Web office frames W1 and W2. |
| [04-mobile-customer-app-design.md](../11-end-to-end-system-design/04-mobile-customer-app-design.md) | Customer app frames A1, A2, and A3. |
| [05-mobile-courier-app-design.md](../11-end-to-end-system-design/05-mobile-courier-app-design.md) | Courier app frame A4 and states A4-1 to A4-5. |
| [06-kiosk-design.md](../11-end-to-end-system-design/06-kiosk-design.md) | Kiosk variants on existing M frames. |
| [07-cli-design.md](../11-end-to-end-system-design/07-cli-design.md) | CLI frame C1. |
| [08-api-device-design.md](../11-end-to-end-system-design/08-api-device-design.md) | Platform API and device layer boundaries. |
| [09-e2e-architecture.md](../11-end-to-end-system-design/09-e2e-architecture.md) | Cross-surface architecture. |
| [10-security-design.md](../11-end-to-end-system-design/10-security-design.md) | Security design across surfaces. |
| [11-verification-design.md](../11-end-to-end-system-design/11-verification-design.md) | Verification design across surfaces. |
| [12-ideals-anchor-map.md](../11-end-to-end-system-design/12-ideals-anchor-map.md) | Frozen source anchors to surfaces, frames, and modules, plus the 91 story IDs. |

The set states Proposed status throughout and records no interface build, accessibility compliance, or sponsor approval. Its README carries its own reading-order table by audience.

## 5. Design assets map

| Path | Content |
|---|---|
| `design/README.md` | Structure, rebuild commands, rules, and current owner direction for design-system mapping. |
| `design/docs/` | Surface map, Material 3 design system, screen inventory, component inventory, journeys, accessibility review, role navigation matrix, patterns, information architecture, and export manifest. |
| `design/docs/m3/` | Screen-by-screen Material 3 details for office web, kiosk, operator, recipient, API docs, and CLI. |
| `design/source/` | Modular builder: helpers and kit, `pages/p00_*.py` to `pages/p23_*.py`, `main.py`, shell wrappers, and generated `.fig` frames. Do not hand-edit generated frames. |
| `design/mockups/` | 36 PNG screens, page strips, annotations, annotation generator, and the design pack PDF. |
| `design/presentations/` | Audience decks for business, design, and engineering. |
| `typst/phase05/` | Typst book and chapters compiled from the design outputs. |
| `docs/mockup/` | Legacy mockup area retained for the PDF communication pack and checker gate. |

## 6. Audit and review reports

The audit folder has no single README; start with the [documentation delivery index](../../../_audit/documentation-delivery-index.md) and [final acceptance report](../../../_audit/final-acceptance-report.md). The audit folder holds documentation review, traceability report, contradiction report, standards applicability report, missing-evidence report, security and physical access review, delivery index, final acceptance report, and the [old-source audit index](../../../_audit/intern-code-audit/README.md). These records prove the documentation set and its limits. They do not prove product behavior, test execution, hardware validation, compliance, or approval.

## 7. Updating Typst books and design outputs

The phase chapter files are generated from tracked Markdown by each phase converter script. Change the owning Markdown document, then rerun its converter and compile the book. The repository commands are:

```bash
python3 typst/phase00/convert_phase00.py && typst compile typst/phase00/main.typ typst/phase00/Phase00-Repository-Discovery.pdf
python3 docs/tools/check_docs.py
/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check
/tmp/opencode/pdfvenv/bin/python docs/mockup/source/build_mockups.py
/tmp/opencode/pdfvenv/bin/python docs/mockup/source/build_surface_mockups.py
```

Run only the rebuild whose source changed. Design rebuilds use `bash design/source/build.sh` and `python3 design/mockups/gen_annotations.py --check`. The repository `AGENTS.md` carries the full command list and environment notes.
