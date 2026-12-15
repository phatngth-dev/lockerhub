---
id: DISC-PLAN
title: Documentation Production Plan (Phase 00)
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A0-documentation-architect
source_baseline:
  repository_commit: "1204dff"
  constitution: "unknown (see GAP-29 in documentation-gap-analysis.md)"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Documentation Production Plan

Owner: A18-technical-documentation-engineer. Reviewer: A0-documentation-architect. Status: draft. This plan schedules prompt pack Phases 00 to 15 for LockSys. It builds on [existing-documentation-audit.md](existing-documentation-audit.md) (DISC-DOCAUD) and [documentation-gap-analysis.md](documentation-gap-analysis.md) (DISC-GAP). This plan completes the A18 Phase 00 writing set only. It does not start Phase 01, and no later phase in this table counts as started or complete.

## 1. Sequencing rules

1. Run one phase per `/goal` run. Stop at the phase gate and write the handoff before any next phase starts.
2. Read the latest accepted handoff, the canonical decision log, and the contradiction log before writing in each phase.
3. Assign one writer per document. Reviewers file findings and do not edit the same file in the same run.
4. Reuse existing substance by disposition in DISC-DOCAUD. Link to canonical files and never create a second source for the same register.
5. Keep product code, tests, migrations, infrastructure, and production configuration untouched. Documentation and its build scripts stay in scope.
6. Mark every claim with its evidence status. Proposed designs stay Proposed until an approved decision or code evidence raises them.
7. Record unresolved conflicts in the contradiction log with both positions, an owner, and the evidence that closes the entry.
8. Install pack agents before Phase 01 or record sequential fallback per file with `Not performed, agent unavailable` notes (GAP-08).

## 2. Phased plan

Owners name the lead writer from each phase prompt Activate line. Specialists follow the `MASTER_ORCHESTRATOR.md` phase table. A0-documentation-architect coordinates every phase and owns phase acceptance. A19-independent-technical-auditor stays read-only.

| Phase | Objective | Mandatory outputs (summary) | Owner and specialists | Entry criteria | Exit and acceptance gate | Depends on |
|---|---|---|---|---|---|---|
| 00 Repository discovery | Establish the true repository, documentation, toolchain, and evidence baseline; produce the gap analysis and this plan | 10 files in `docs/_discovery/` (repository, technology stack, module, vertical slice, dependency, implementation evidence, documentation audit, tooling readiness, gap analysis, production plan); assumptions and risks registers; decision-log link note; `_handoffs/PHASE-00-handoff.md` | Lead A1-repository-evidence-analyst, coordinated by A0; specialists A1, A2-standards-regulatory-researcher, A5-enterprise-system-architect, A6-domain-module-architect, A18-technical-documentation-engineer | Phase prompt located; baseline commit recorded | All mandatory files exist; app-channel conflict recorded unresolved (GAP-01); frozen locker archive status verified or blocked with provenance (GAP-29); handoff complete. Stop before Phase 01 | None |
| 01 Stakeholders and governance | Establish stakeholder groups, decision rights, RACI, governance forums, and document management rules | `docs/00-governance/document-management.md`, `documentation-standards.md`, `stakeholder-governance.md`, `decision-rights-and-raci.md`, `consultant-and-vendor-engagement-plan.md`, `approval-and-change-control.md`; `docs/01-product/stakeholder-register.md`, `persona-role-catalog.md` | Owner A0 with A3-product-business-analyst as lead specialist; specialists A3, A4-requirements-engineer, A13-privacy-compliance-specialist, A17-commercial-billing-analyst, A18 | Accepted Phase 00 handoff; GAP-08 (agents installed or fallback recorded); GAP-27 environment repair started | Every major decision class has an accountable approver; GAP-01 has a named decision owner; delivery roles stay separate from runtime roles; canonical register paths decided (GAP-11, GAP-12) | 00 |
| 02 Product and business analysis | Define vision, vertical scope, capabilities, personas, journeys, processes, business rules, and KPIs | `docs/01-product/` vision, strategy and roadmap, capabilities, vertical catalog, personas, channel scope; `docs/02-business-analysis/` problem, stakeholder needs, process catalog, blueprints, journeys, rules catalog, glossary, KPI model | Lead A3-product-business-analyst; specialists A3, A4, A6, A17, A18 | Phase 01 stakeholder and persona baseline accepted | Each vertical carries users, value, in/out scope, processes, dependencies, release class; GAP-01 channel options presented with trade-offs; no fabricated KPI targets | 01 |
| 03 Domain modeling | Model bounded contexts, aggregates, invariants, state machines, and physical versus digital locker state per vertical | `docs/03-domain/` overview, ubiquitous language, bounded contexts, domain model, aggregates and invariants, `state-machines/`, events and commands, locker state model, module boundaries, lifecycle variations | Lead A6-domain-module-architect; specialists A3, A6, A10-iot-hardware-architect, A11-messaging-integration-architect, A13 | Phase 02 scope and Phase 00 module and slice inventories accepted | State machines cover normal and failure paths; no flow equates command submission with physical completion; GAP-05 counting unit applied | 02 |
| 04 Requirements and traceability | Turn approved needs into testable, prioritized, traceable requirements and measurable NFRs | `docs/04-requirements/` management plan, stakeholder, system, functional, nonfunctional, interface and device, security-privacy-safety-accessibility requirements, acceptance criteria, traceability matrix, change log | Lead A4-requirements-engineer; specialists A3, A4, A5, A6, A8-frontend-accessibility-architect, A9-data-multitenancy-architect, A10, A11, A12-security-architect, A13, A14-qa-verification-engineer | Phase 03 domain model accepted | Every approved requirement carries ID, source, rationale, owner, priority, status, acceptance criteria, verification method, trace links; GAP-28 recounts closed or carried as Contradictory | 03 |
| 05 UX, design system, and mockups | Produce the multi-surface design package with M3 and Fluent 2 rationale and inspected exports | `docs/10-ux-and-design/` surface map, information architecture, permission matrix, design system, `design-tokens.json`, component and screen inventories, `journeys/`, `mockups/`, `prototypes/`, accessibility review; `docs/17-visual-delivery/` export manifest and PDF/image exports | Lead A8-frontend-accessibility-architect; specialists A3, A4, A8, A10, A12, A14, A18 | Approved v1 channel decision for GAP-01; Phase 04 flows accepted | Priority flows carry screen IDs, roles, requirements, annotated states; exports inspected; OpenPencil claimed only with tool and file evidence; GAP-27 check passes | 04 plus GAP-01 decision |
| 06 System architecture and ADRs | Describe current and target architecture with C4 views, deployment topology, and decision records | `docs/05-architecture/` architecture description, system context, container, component, deployment views, module and dependency rules, trust boundaries, quality attribute scenarios, `architecture-decisions/ADR-*.md` | Lead A5-enterprise-system-architect; specialists A5, A6, A7-dotnet-backend-architect, A8, A9, A10, A11, A12, A16-cloud-devsecops-architect | Phase 00 technology evidence accepted | Views agree and state current, target, or proposed per claim; GAP-02 deployment ADR and GAP-07 runtime ADR recorded with options and consequences | 05 |
| 07 Application engineering | Specify office web, operator application, end-user experience, and kiosk boundary with permission and API mapping | `docs/11-application-engineering/` client architecture, office web specification, operator specification, end-user specification, kiosk boundary, frontend security model, offline and error model, page-API-permission matrix | Lead A8-frontend-accessibility-architect; specialists A7, A8, A9, A12, A14, A18 | Phase 05 design package and Phase 06 client boundaries accepted | Every approved channel carries users, scope, permissions, API dependencies, accessibility, failure behavior; no production code changes | 06 |
| 08 Data and multi-tenancy | Define data architecture, tenant isolation, audit model, retention, and legal hold | `docs/07-data/` data architecture, logical and physical models, data dictionary, multi-tenancy and RLS, classification and flow, audit model, retention and legal hold, telemetry storage, migration and export | Lead A9-data-multitenancy-architect; specialists A6, A9, A10, A11, A12, A13, A14 | Phase 06 data ownership decisions accepted | Tenant context explicit end to end; RLS claims cite policies or stay Proposed (GAP-20); data classes carry owners and lifecycle rules | 06 (parallel-safe after 06 with 07) |
| 09 API, CLI, events, and integrations | Specify supported interfaces with auth, idempotency, versioning, and error rules | `docs/08-interfaces/` API architecture and guidelines, `openapi/`, CLI architecture and command catalog, `event-contracts/`, webhook contracts, external integrations, authentication and idempotency | Lead A7-dotnet-backend-architect; specialists A7, A9, A10, A11, A12, A16, A18 | Phase 07 contracts and Phase 08 data rules accepted | Every interface carries owner, consumer, version, auth and tenant rules, error and retry behavior; unimplemented surface stays labeled Proposed | 07, 08 |
| 10 Hardware, IoT, and offline | Document the physical boundary: catalog, device lifecycle, command protocol, offline behavior, safety | `docs/09-hardware/` catalog, compatibility matrix, device architecture, lifecycle and provisioning, identity and keys, command protocol, MQTT contracts, telemetry, offline behavior, safety and emergency access, test plan | Lead A10-iot-hardware-architect; specialists A6, A10, A11, A12, A14, A15-performance-sre-engineer, vendor SME review where available | Phase 03 device concepts and Phase 09 gateway contracts accepted; vendor evidence source named or GAP-03 carried | Every supported capability ties to manufacturer, model, firmware evidence (GAP-03); no unsupported offline or exactly-once claim | 09 |
| 11 Security, privacy, and compliance | Build the risk-based security and privacy program with framework applicability decisions | `docs/12-security/` architecture, threat model, identity, device security, risk register, incident response; `docs/13-privacy-compliance/` assessment, applicability matrix, standards register, control evidence matrix, data subject rights | Leads A12-security-architect and A13-privacy-compliance-specialist; specialists A2, A9, A10, A11, A16, A19 (review only) | Phase 08 classification and Phase 10 device boundary accepted | Each framework carries applicability rationale and owner (GAP-06); drafts stay separate from effective duties; legal calls escalated to counsel; A19 review recorded | 08, 10 |
| 12 Quality and testing | Define verification across unit, contract, integration, hardware-in-the-loop, security, performance, and UAT | `docs/14-quality/` management plan, test strategy, levels and coverage, environments and data, functional catalog, hardware testing, tenant isolation testing, accessibility testing, performance plan, resilience plan, quality gates | Lead A14-qa-verification-engineer; specialists A7, A9, A10, A14, A15, A19 (review only) | Phase 04 acceptance criteria and Phase 11 controls accepted | Tests map to requirements and risks; targets stay distinct from measured results; GAP-23 evidence rules stated per level | 11 |
| 13 Cloud and operations | Define build-to-run operations: environments, CI/CD, observability, backup, DR, capacity, entry-to-production checks | `docs/15-platform-operations/` infrastructure, deployment strategy, DevSecOps and CI/CD, secrets and supply chain, observability, SLO model, capacity and cost, backup and DR, incident management, `runbooks/`, production readiness | Lead A16-cloud-devsecops-architect; specialists A12, A15, A16, A18 | Phase 06 deployment ADR (GAP-02) accepted; inspected deployment artifacts or explicit target-state labels | Architecture matches inspected artifacts or states target state; SLO and DR targets carry owners and definitions; restore paths stay testable on paper until code exists | 06, 11, 12 |
| 14 Commercial, support, and release | Document pricing, billing lifecycle, support model, role guides, release and training | `docs/16-commercial/` pricing and entitlements, metering and billing, payment boundary; `docs/18-support/` model, intake, boundaries; `docs/19-user-guides/` ten role guides; `docs/20-release-maintenance/` release management, versioning, training | Lead A17-commercial-billing-analyst; specialists A3, A4, A8, A15, A18, A13 for billing and privacy review | Phase 02 commercial scope and Phase 13 operating model accepted | Guides match approved permissions; pricing stays Proposed until approved; release procedure carries approval, rollback, communications, evidence | 13 |
| 15 Independent audit and acceptance | Audit the full set read-only, repair findings through owners, and publish the final indexed package | `docs/_audit/` review, traceability, contradiction, standards applicability, missing evidence, security review, final acceptance, delivery index; `docs/17-visual-delivery/pdf/` documentation and mockup PDFs; `_handoffs/PHASE-15-handoff.md` | Lead A19-independent-technical-auditor (read-only); specialists A1, A2, A18 with A0 coordinating | Phases 00 to 14 accepted or explicitly waived by owners | A19 report issued; critical and high findings fixed or accepted by an authorized owner; PDFs inspected; limitations stated; GAP-26 closed | 00 to 14 |

## 3. Identifier scheme proposal

Phase 00 adopts the scheme proposed in `MASTER_ORCHESTRATOR.md` (Traceability and naming) and snapshots it here so later phases mint no rival prefixes:

- Discovery and planning: `DISC-DOCAUD` (this audit series), `DISC-GAP` (this gap analysis), `DISC-PLAN` (this plan). New Phase 00 discovery files follow the same `DISC-` family with a short suffix each, minted by their owners.
- Gaps: `GAP-01` onward, as used in DISC-GAP. Owners never recycle a retired GAP ID; they append the closing artifact path to the row instead.
- Program IDs from the master orchestrator: `GOAL`, `OUT`, `CAP`, `STK`, `PROC`, `UC`, `BR`, `MOD`, `VS`, `SYS`, `FR`, `NFR`, `IF`, `SEC`, `PRI`, `ADR`, `API`, `CLI`, `EVT`, `DATA`, `HW`, `DEV`, `TEST`, `CTRL`, `EVID`, `RISK`, `DEC`, `DOC`.
- Existing corpus IDs stay unchanged and join the scheme by reference: `FR-001` to `FR-090` and NFR rows in the SRS, `ADR-001` to `ADR-015` in the ADR index, `C-01` to `C-71` in the contradiction log, and NPR phrase IDs in `docs/03-prompts/`.
- `MOD-01` to `MOD-15` name the 15 platform modules from the LockSys README table. The Phase 00 module inventory (owned outside this audit) confirms the numbering before Phase 03 cites it.
- `VS-` IDs name vertical slices only after the Phase 00 slice inventory defines the counting unit (GAP-05). Business verticals take separate IDs in Phase 02. No phase may reuse a `VS` number for a vertical or a module.

The coordinator maintains the central ID index from Phase 01 onward and rejects any document that recycles an ID or mints a competing prefix.

## 4. Quality gate application per phase

Every phase applies the pack gates in `DOCUMENTATION_QUALITY_GATES.md` that fit its outputs, plus the existing framework gates in `docs/04-agents-mcp-skills/verification-gates.md` whenever the run touches the tracked corpus:

| Gate family | Applies in | Check |
|---|---|---|
| S1 metadata | Every phase, every substantive new or revised document | YAML front matter with `id`, `title`, `status`, A-role `owner`, `reviewers`, `source_baseline`, `evidence_status`, `standards`, `created`, `last_reviewed`. Unknown values state `unknown` |
| Evidence quality (Section 2) | Every phase | Claims cite paths, symbols, configs, tests, vendor specs, or decisions. No support, compliance, availability, or exactly-once claim without scope and evidence |
| Requirements quality (Section 3) | 04 primarily; 02, 03 inputs | Stable ID, one testable statement, acceptance criteria, verification method, trace links, classification |
| Architecture and domain quality (Section 4) | 03, 06, 08, 10 | Viewpoints and legends, ADR context/options/decision/consequences, physical versus digital state separation |
| Physical safety and security (Section 5) | 03, 10, 11, 12 | Auth scopes, command lifetime, door evidence, emergency access, offline and tamper paths per flow |
| Multi-tenancy (Section 6) | 08, 11, 12 | Isolation assessed per layer with negative cross-tenant tests named |
| UI/UX quality (Section 7) | 05, 07, 14 | Per-surface user, task, permission, connectivity, states, WCAG 2.2 AA as candidate target pending confirmation |
| Testing and operations (Section 8) | 12, 13, 14 | Test design separated from execution evidence; RTO/RPO and SLO/SLI/SLA defined before targets count |
| Cross-document quality (Section 9) | Every phase | Terminology and IDs consistent, one source per rule, links and diagrams verified, registers carry owners and next actions |
| Acceptance (Section 10) | Every phase exit | Owner, purpose, scope, provenance, traceable references, dispositioned reviews, no unreported critical contradiction. Stakeholder approval stays separate from technical review |
| G-LINK, G-TRACE, G-ID-COVER, G-STANDARDS, G-MOCKUP, G-PDF | Any run that touches `docs/` | `python3 docs/tools/check_docs.py` passes; standalone `build_pdf.py --check` passes once GAP-27 closes |
| G-PROSE | Every phase, manual | Active-voice prose pass recorded with date and file scope; no em dash crutches |
| Phase 15 full audit | 15 only | A19 rereads the full set against all pack sections and all framework gates |

A phase that ends with a failing gate reports `Partially complete` or `Blocked`, per the completion semantics in `MASTER_ORCHESTRATOR.md`. No phase reports success on assertion alone.

## 5. Risks to this plan

| Risk | Effect on the plan | Mitigation in this plan |
|---|---|---|
| Single-writer rule collides with parallel specialist drafts | Phases stall or files collect conflicting edits | One named writer per output; specialists deliver findings as reports; reviewers comment by section |
| No code baseline exists in the tracked repository | Phases 06 to 14 can only state target designs; implemented and tested claims stay empty | Every later phase labels current versus target versus proposed, and GAP-04 tracks legacy code archive predecessor evidence without promoting it to baseline |
| GAP-01, GAP-02, and GAP-07 decisions stay open | UX, deployment, and runtime chapters fork or stall | Each gap names a decision owner phase (01 assigns, 05/06 decide) and downstream phases cite the open ID instead of choosing silently |
| Pack paths duplicate existing canonical files | Two risk registers, two decision logs, drifting traces | DISC-DOCAUD dispositions govern reuse; Phase 01 records canonical-path decisions before writers create governance files |
| Agent installation slips (GAP-08) | Specialist review claims turn false | Master orchestrator fallback applies: work runs sequentially and each file records `Not performed, agent unavailable` where relevant |
| PDF and mockup checks drift (GAP-27, 12-frame gate versus 22-frame set) | Visual evidence claims outrun the checker | Phase 05 reconciles frame counts in its export manifest and repairs the `pypdf` environment before Phase 15 relies on inspection |
| Scope creep across phases | A run absorbs the next phase and breaks acceptance evidence | One phase per run, stop at the gate, handoff before continuation (Section 1) |

## 6. Immediate next step

The coordinator reviews DISC-DOCAUD, DISC-GAP, and DISC-PLAN, completes the remaining Phase 00 outputs owned by A1, A2, A5, and A6, and writes the handoff under `_handoffs/`. Phase 01 entry then checks GAP-08 and GAP-27. This plan does not start Phase 01.

Sources: [Phase 00 prompt](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/prompts/PHASE-00-REPOSITORY-DISCOVERY.md), [master orchestrator](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/prompts/MASTER_ORCHESTRATOR.md), [pack README phase sequence](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/README.md), and phase prompts `PHASE-01` to `PHASE-15` in the same prompts directory.

Change log:

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 00 production plan for Phases 00 to 15 | Pending A0 review |
