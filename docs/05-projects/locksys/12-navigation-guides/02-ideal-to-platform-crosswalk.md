# Ideal to Platform Crosswalk

Status: Proposed working guide. Evidence status: Verified for file names, module titles, FR ranges, and ideal structure observed on 2026-12-15; product claims remain Proposed or Unknown. Owner role: Business Analyst with the Technical Writer. Date: 2026-12-15.

## 1. What the ideal is and is not

The local `ideals/ReSys.AnyLock/` folder is the untracked ideal source set for LockSys. It contains a BMAD output set, two governance method documents, raw idea files, and a workflow plan. The folder has its own `.git`; leave it untouched and never stage its files in this repository.

Use the ideal to learn intended scope, module boundaries, story acceptance criteria, and architecture direction. Do not treat ideal statements as approved or built product facts. The tracked LockSys ADR index restates 15 ideal architecture ADRs marked Accepted in source as Proposed (source: Accepted) because no approval record exists. The ideal PRD summary also claims 95 stories while its story files number 91, and the constitution claims 544-plus vertical slices with no catalog. The [contradiction log](../10-maintenance/contradiction-log.md) preserves these conflicts.

Precedence for resolving a conflict follows the [contradiction log](../10-maintenance/contradiction-log.md) opening rule:

1. Ways-of-work module plans govern module boundaries.
2. The v2 set governs lifecycle structure and status vocabulary.
3. BMAD output supplies requirement detail, story text, and IDs.
4. `spe.md` and `specv2.md` stay subordinate and fill gaps only.

## 2. Ideal file routing

| Ideal path under `ideals/ReSys.AnyLock/` | Content | Tracked LockSys destination |
|---|---|---|
| `bmad-output/prd.md` | 15 module product requirements and NFR table | [SRS](../01-requirements/srs.md), [project PRD](../01-requirements/prd.md), 15 [module files](../modules/), and [requirement inventory](../10-maintenance/requirement-inventory.md) |
| `bmad-output/epics.md` | 15 epics with in-scope FRs and stories | [Epics](../02-planning/epics.md), [roadmap](../02-planning/roadmap.md), and the traceability matrix story column |
| `bmad-output/stories/*.story.md` | 91 self-contained story files with locked acceptance criteria, dev notes, and testing sections | Story IDs in [traceability-matrix.md](../01-requirements/traceability-matrix.md), story rows in [roadmap.md](../02-planning/roadmap.md), and module acceptance references |
| `bmad-output/architecture.md` | System architecture and ADR-001 to ADR-015 with Accepted source status | [ADR index](../03-architecture/adr-index.md), [SAD](../03-architecture/sad.md), and [data model](../03-architecture/data-model.md) |
| `bmad-output/DESIGN.md` | Design tokens, components, typography, and WCAG 2.1 AA contract | `design/` docs and tokens, [end-to-end design set](../11-end-to-end-system-design/02-design-systems.md), and the WCAG 2.2 conflict C-71 in the contradiction log |
| `bmad-output/project-context.md` | Goal, users, scope, constraints, personas, glossary | [Project charter](../00-governance/project-charter.md), [glossary](../00-governance/glossary.md), and product and business analysis folders |
| `bmad-output/SPEC.md` | Problem, capabilities, constraints, non-goals, success metrics | [Project charter](../00-governance/project-charter.md), [PRD](../01-requirements/prd.md), and [product roadmap](../02-planning/roadmap.md) |
| `bmad-output/product-brief.md` and `prd` persona sections | Problem, personas, solution, capabilities, differentiators | [Product vision](../../../01-product/product-vision.md), [personas and JTBD](../../../01-product/personas-and-jobs-to-be-done.md), [stakeholder needs](../../../02-business-analysis/stakeholder-needs.md), and [business rules](../../../02-business-analysis/business-rules-catalog.md) |
| `bmad-output/research-report.md`, `brainstorming-report.md`, `prfaq.md`, `decision-log.md` | Market, ideation, FAQ, and planning decisions | Business analysis and product strategy inputs; mark inherited market claims by their current evidence status and do not upgrade them by restating |
| `bmad-output/parallelization-plan.md`, `sprint-status.yaml`, `dependency-graph.json`, `handoff-manifest.json`, `config.yaml` | Story waves, dependency order, statuses, and handoff settings | [Roadmap](../02-planning/roadmap.md) waves and sequencing rationale, [development plan](../00-governance/development-plan.md), and story status notes |
| `bmad-output/EXPERIENCE.md` | Product experience notes | Experience inputs to design and user guides; current surfaces live in `design/docs/` and [docs/11-application-engineering/](../../../11-application-engineering/) |
| `specv2.md` | LockSys-specific multi-agent documentation constitution and verification checklist | Framework philosophy, evidence discipline, and verification risks; subordinate per precedence and not a requirement source |
| `spe.md` | Generic multi-agent software documentation method with no LockSys naming | Framework roles, workflow, and prompt background; subordinate per precedence |
| `plan/feature-bmad-workflow-execution-1.md` | Workflow execution plan for BMAD | Historical workflow context only |
| `idea_files/` | Raw idea text files | Historical origin notes only; no current status claim |

## 3. Ideal module to LockSys module map

All 15 ideal PRD modules, 15 ideal epics, and 15 LockSys module files share one identity set (MOD-01 to MOD-15) with some title differences. Use the LockSys module file as the tracked home; read the ideal module section and epic section for source detail and story acceptance criteria.

| # | LockSys module file | LockSys title | FR range | Ideal epic |
|---|---|---|---|---|
| 1 | [tenants.md](../modules/tenants.md) | Multi-Tenant Provisioning and Management | FR-001 to FR-007 | Epic 1 Tenant Management and Onboarding |
| 2 | [facilities.md](../modules/facilities.md) | Facility Management | FR-008 to FR-011 | Epic 2 Facility and Locker Management |
| 3 | [assignment-engine.md](../modules/assignment-engine.md) | Assignment Engine | FR-012 to FR-017 | Epic 3 Locker Assignment Engine |
| 4 | [access-credentials.md](../modules/access-credentials.md) | Access and Credentials | FR-018 to FR-024 | Epic 4 Access Control and Authentication |
| 5 | [parcels.md](../modules/parcels.md) | Parcel Delivery and Pickup | FR-025 to FR-030 | Epic 5 Parcel Delivery and Pickup |
| 6 | [it-assets.md](../modules/it-assets.md) | IT Asset Management | FR-031 to FR-036 | Epic 6 IT Asset Management |
| 7 | [evidence.md](../modules/evidence.md) | Evidence Management | FR-037 to FR-042 | Epic 7 Evidence Management |
| 8 | [keys.md](../modules/keys.md) | Key Management | FR-043 to FR-048 | Epic 8 Key Management |
| 9 | [rentals.md](../modules/rentals.md) | Rentals and Subscriptions | FR-049 to FR-054 | Epic 9 Rentals and Subscriptions |
| 10 | [billing.md](../modules/billing.md) | Billing and Payments | FR-055 to FR-060 | Epic 10 Billing and Payments |
| 11 | [maintenance.md](../modules/maintenance.md) | Maintenance Management | FR-061 to FR-066 | Epic 11 Maintenance and Work Orders |
| 12 | [notifications.md](../modules/notifications.md) | Notification Engine | FR-067 to FR-072 | Epic 12 Notifications and Messaging |
| 13 | [identity-users.md](../modules/identity-users.md) | Identity and Users | FR-073 to FR-078 | Epic 13 Identity and Access Management |
| 14 | [integrations.md](../modules/integrations.md) | Integrations Hub | FR-079 to FR-084 | Epic 14 Integrations and Webhooks |
| 15 | [pricing-plans.md](../modules/pricing-plans.md) | Pricing and Plans | FR-085 to FR-090 | Epic 15 Pricing and Plans |

The module title in an ideal PRD can differ from the tracked title while the capability and ID set match. Read the module file's own title note and the [contradiction log](../10-maintenance/contradiction-log.md) C-08 mapping context before renaming anything.

## 4. Ideal architecture and design material to tracked records

| Ideal record or topic | Tracked anchor | Status rule |
|---|---|---|
| Architecture section and ADR-001 to ADR-015 (BMAD Section 2) | [adr-index.md](../03-architecture/adr-index.md) restates all 15 with positive and negative consequences, source open questions, and source status Accepted. | Tracked status is Proposed (source: Accepted). No approval and no implementation claim. |
| Architecture requirements, stack, quality, constraints | [SAD](../03-architecture/sad.md), [architecture description](../../../05-architecture/architecture-description.md), and ADR-016 to ADR-025 under `docs/05-architecture/architecture-decisions/` | Phase 06 ADRs continue the namespace and carry Proposed status. |
| PostgreSQL RLS, logical and physical data, retention, telemetry | [docs/07-data/](../../../07-data/) and [module data needs](../modules/) | Physical design and RLS policy text state Proposed design; no migration or policy exists in tracked code. |
| API envelope, auth, events, MQTT, CLI, integrations | [docs/08-interfaces/](../../../08-interfaces/), [API contracts](../05-development/api-contracts.md), [event catalog](../../../08-interfaces/event-contracts/event-catalog.md), [OpenAPI bundle](../../../08-interfaces/openapi/README.md) | Baseline proposals only; legacy header auth conflicts with OIDC target in ADR-023. |
| Design tokens, screens, WCAG checks, channels | `design/docs/design-system.md`, `design/docs/screen-inventory.md`, `design/mockups/design-tokens.json`, [end-to-end design index](../11-end-to-end-system-design/README.md) | Frames and tokens are design artifacts. No UI reviewer approval exists (gap G-03), and WCAG 2.1 versus 2.2 conflict stays open at C-71. |
| Parallelisation waves and story status | [roadmap.md](../02-planning/roadmap.md), [epics.md](../02-planning/epics.md), [development-plan.md](../00-governance/development-plan.md) | 91 stories catalogued in 26 waves. Story 1.1 is ready-for-dev in its story file while epic and sprint records list backlog, conflict C-11. No story is done. |
| Epics and story acceptance criteria | [module files](../modules/), [traceability matrix](../01-requirements/traceability-matrix.md), and local ideal `stories/` files | Story files remain the acceptance contract until a planning change records an update. External development fills only the dev agent record. |
| LockSys-specific verification checklist and unverified facts | [implementation-evidence.md](../../../_discovery/implementation-evidence.md), [documentation-gap-analysis.md](../../../_discovery/documentation-gap-analysis.md), and [known gaps](../10-maintenance/known-gaps.md) | Ideal figures need evidence. Phase 15 acceptance covers documents only. |

## 5. Reading an ideal document safely

1. Start from the tracked LockSys destination row in Section 2, not from the ideal file alone.
2. Compare ideal scope with the owning module and SRS requirement IDs. If the ideal adds capability with no FR, check the contradiction log for an entry such as C-14, C-18, C-39, C-52, C-65, C-67, or C-70 before treating it as planned work.
3. Keep ideal source status distinct from tracked status. Accepted in source does not equal Approved. Target figures and claims do not become Tested without a result record.
4. For a story, read the story file's Story, Acceptance Criteria, Dev Notes, and Testing sections. Those sections are locked. The external development agent fills only the Dev Agent Record. A planning workflow changes locked content through an explicit update and a decision-log entry.
5. Record any conflict as Contradictory in the [contradiction log](../10-maintenance/contradiction-log.md) with both positions and the evidence that would close it. Do not delete the losing position.

## 6. Anchor map for deeper tracing

The [ideals anchor map](../11-end-to-end-system-design/12-ideals-anchor-map.md) connects frozen source provenance, ideal and v2 records, surface documents, frames, and module files. Use it when you need a row-level link from a surface document or frame back to the ideal folder or archived source. It maps all 91 story IDs to surface documents and records no status upgrade.
