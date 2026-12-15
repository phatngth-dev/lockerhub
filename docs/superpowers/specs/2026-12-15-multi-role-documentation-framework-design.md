# Multi-Role Documentation Framework for Software Projects

Status: Proposed, awaiting owner approval
Date: 2026-12-15
Location: `/home/eltowa/Projects/phatngthdev/lockerhub/docs/`
Owner decisions: Approach A, LockSys full platform as the example project, full standards with one team PDF pack, full replacement LockSys documents

## 1. Intent and why

The owner keeps restarting project documentation from scattered material. Real locker
system code sits in `legacy code archive/Intern/`. A large planned platform specification sits in
` (frozen archive)`. Neither source gives a new team a complete, standards-based
documentation set it can build from.

This build creates two things:

1. A reusable documentation framework for any software project. The framework covers
   every common software role, names the international standards each role works under,
   and ships templates plus a prompt phrase library that agents use to draft each document.
2. One complete instantiated project, LockSys, built with that framework. LockSys is the
   full smart-locker platform from the frozen archive material, corrected with evidence from the
   legacy code archive locker code. The new LockSys documents restate the full requirement and design
   content in `docs/`. The frozen archive set becomes a frozen archive source. OpenPencil mockups
   and a PDF pack communicate the result to others.

Success looks like this: a new contributor opens `docs/`, finds their role, follows the
linked prompts, and produces a standards-shaped document whose claims trace back to code,
an approved decision, or a cited standard. A reader of the LockSys set never needs to open
`frozen archive` to get the substance, and can still trace any requirement back to its origin.

## 2. Goals, non-goals, anti-goals

Goals:

- Give every common software role a guide: responsibility, inputs, outputs, standards, handoffs, quality gate.
- Map each document type to an international standard and cite the source for every standards claim.
- Ship fill-in templates for each major deliverable.
- Ship a prompt phrase library. Each phrase names the role, the agent, the MCP tool, the skill, the inputs, the output document, and the verification step.
- Define how multi agents, MCP tools, and skills cooperate, with rules for when each one runs.
- Instantiate the framework as a complete LockSys documentation set covering all 15 modules, with full replacement documents restated in `docs/05-projects/locksys/`, legacy code archive code as evidence, and frozen archive specs as the frozen source baseline.
- Produce OpenPencil mockups in `docs/mockup/` and a team communication PDF in `docs/pdf/`. The PDF builds from the markdown and mockup images through a committed script.

Non-goals:

- Writing application code. This build produces documentation, mockups, and a PDF only.
- Copying frozen archive files verbatim, file for file. Replacement documents restate the content in the new structure. Requirement and story IDs stay unchanged so traces survive.
- Translating the 239-file v2 set into 239 new files. Consolidation is allowed: functional requirements restated in SRS tables and module files, with IDs preserved, count as full replacement.
- Certifying compliance with any standard. The docs align structure and vocabulary to the standards. An accredited assessment stays out of scope.
- Publishing externally. The PDF pack targets the project team.

Anti-goals (failure even if files exist):

- Claims presented as implemented when only a plan exists.
- Standards clause numbers stated from memory without a cited source.
- Replacement text that drifts from its source without a trace. Every restated requirement names its frozen archive origin path, its legacy code archive evidence path, or states Assumption.
- Silent edits to the frozen frozen archive baseline after Phase 0. Changes go through the change-request template and the contradiction log.
- Treating personal files in `legacy code archive/Intern/Leave/` or credentials found in old projects as project evidence. Those files stay out.

## 3. Constraints

- Evidence rule. Every factual claim carries one status from the frozen archive v2 vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory. legacy code archive source code supports Implemented. Frozen archive specs support Proposed. Conflicts stay Contradictory until evidence resolves them.
- Source material stays untouched. `frozen archive` and `legacy code trees` are read-only inputs. New work lands in `docs/`.
- Source freeze. Phase 0 records an inventory of the frozen archive and legacy code archive sources used: path, size, modified date, and a SHA-256 hash for the key specification files. The inventory lives in `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`. Later edits quote the frozen baseline. New source material enters through a change request that updates the manifest.
- legacy code archive is a noisy archive. `find frozen archive legacy code archive -type f` returns about 81,000 files, mostly `.git`, `bin`, and `obj` folders. Recon restricts itself to locker-relevant source trees and excludes `Leave/`, `.vs/`, `bin/`, `obj/`, and `.git/`.
- legacy code archive snapshot rule. Each dated snapshot counts as Implemented at its own date, with its path recorded. A claim about current behaviour needs the newest snapshot for that lineage. Older snapshots support historical statements only, and module files label them dated. Trees outside the locker lineages named in Section 10 stay out of scope and get marked Unknown with a reason where a module needs them.
- Standards texts are paywalled. The framework cites official publisher pages, official tables of contents, and official previews retrieved live. Reputable secondary summaries may shape templates and get flagged as secondary in the register. Clause numbers appear only when retrieved from a cited official page. The framework never invents clause numbers.
- Toolchain gaps. No `pandoc`, `weasyprint`, `wkhtmltopdf`, or `reportlab` exists on this machine. The PDF step installs a pinned tool inside an isolated environment and commits the build script.
- OpenPencil needs a live document. The mockup step calls `list_documents` first and `get_authoring_reference` before any `render` call. Exports use `export_image` for PNG proof and `export_pdf` for the vector pack.
- Prose passes the stop-slop skill at the end: no filler openers, no em dash crutches, active voice, a human subject in each sentence where the language allows it.

## 4. Approaches considered

| Approach | What it builds | Trade-off | Verdict |
|---|---|---|---|
| A. Framework first, example project second | Reusable `docs/` framework (standards, roles, templates, prompts, orchestration), then LockSys instantiated with it, then mockups and PDF | The framework lands before the example project is finished | Picked by the owner |
| B. One project first | Clean LockSys doc set from legacy code archive + frozen archive now, extract the framework later | Faster usable project docs, extraction later repeats work | Rejected |
| C. Generation system only | Agents, MCP wiring, skills, and prompt phrases that generate docs on demand | Automates future doc work, ships nothing concrete to hand to others | Rejected |

Approach A fits the stated purpose: the owner wants a repeatable way to create complete
projects from old material, not a one-off LockSys rewrite.

LockSys depth options, decided after the builder check:

| Depth | What it builds | Trade-off | Verdict |
|---|---|---|---|
| Synthesis plus citations | New platform docs written fresh, module files summarize and cite frozen archive and legacy code archive, full text linked | Smaller, depends on frozen archive staying readable | Offered, not picked |
| Link and index only | New set mostly indexes into frozen archive v2 and BMAD | Fastest, thinnest for outside readers | Offered, not picked |
| Full replacement | Complete SRS, SAD, test, and module documents restated in `docs/`, frozen archive frozen as archive | Largest build, self-contained for readers, drift controlled by freeze plus traces | Picked by the owner |

## 5. Standards map

Each framework document names the standard that governs it. The list reconciles this
design with the standards the frozen archive v2 set already names in its `references.md`
(15289 for documentation, the 29119 series for test documentation, 26514 for user
guides). The register in Phase 1 confirms each entry against a live official source.

| Standard | Governs | Framework docs it shapes |
|---|---|---|
| ISO/IEC/IEEE 12207:2017 | Software life cycle processes | Lifecycle stages, process ownership, role assignments |
| ISO/IEC/IEEE 15288:2023 | System life cycle processes | System context, stakeholder needs, verification and validation split |
| ISO/IEC/IEEE 29148:2018 | Requirements engineering | SRS structure, requirement quality rules, traceability |
| ISO/IEC/IEEE 42010:2022 | Architecture description | Architecture description framework, views, ADRs |
| ISO/IEC 25010:2023 | Product quality model | Quality characteristics used in requirements and test plans |
| ISO/IEC/IEEE 16085:2021 | Risk management | Risk register format and review cadence |
| ISO/IEC 27001:2022 | Information security management | Security plan structure, control ownership |
| ISO 9241-210:2019 | Human-centred design | UX research and usability evaluation steps |
| WCAG 2.2 | Web accessibility | Accessibility requirements and checks for every user interface |
| IEEE 1016-2009 | Software design descriptions | Design document structure where a formal SDD is needed |
| ISO/IEC/IEEE 15289:2019 | Documentation processes and products | Document types, naming, review and approval records |
| ISO/IEC/IEEE 29119 (series) | Test documentation | Test plan and test strategy templates |
| ISO/IEC/IEEE 26514:2022 | User documentation | User guide and admin guide templates |

Rules:

- `docs/00-framework/standards-register.md` lists each standard, its publisher page URL, the retrieval date, the source type (official scope page, official contents or preview, flagged secondary summary), and the claims this project draws from it.
- A claim about a library, framework, or cloud API goes through Context7 in the same session. A claim about a standard or market fact goes through Firecrawl.
- Where standards overlap, the register states which one wins for this project and why. Test documents follow 29119, user guides follow 26514, document management follows 15289, requirements follow 29148.
- Template structures may follow an official table of contents or preview. Text claims need a cited page.

## 6. Target file tree

```text
docs/
  README.md                       Entry point, reading order per role, evidence vocabulary
  00-framework/
    standards-register.md         Section 5 table with sources and retrieval dates
    lifecycle-and-roles.md        12207 processes mapped to roles and gates
    evidence-and-traceability.md  Status vocabulary, trace rules legacy code archive path -> module -> requirement -> story -> test
    document-control.md           Naming, versioning, review, approval, change log
  01-roles/
    README.md                     Role index and RACI summary
    sponsor-product-owner.md
    product-manager.md
    business-analyst.md
    system-architect.md
    ux-researcher.md
    ui-designer.md
    frontend-engineer.md
    backend-engineer.md
    mobile-engineer.md
    embedded-iot-engineer.md
    data-engineer.md
    qa-engineer.md
    devops-sre.md
    security-engineer.md
    technical-writer.md
    delivery-manager.md
    support-operations.md
    compliance-privacy.md
  02-templates/
    srs.md  sad.md  prd.md  adr.md  test-plan.md  test-strategy.md
    security-plan.md  devops-runbook.md  user-guide.md  admin-guide.md
    risk-register.md  traceability-matrix.md  api-contract.md  data-model.md
    ux-research-plan.md  release-notes.md  handover.md  meeting-record.md
    problem-report.md  change-request.md
  03-prompts/
    README.md                     Phrase anatomy, naming, selection guide
    by-role.md                    Canonical phrase blocks grouped by role
    by-document.md                Index from document type to phrase IDs
    by-mcp-skill.md               Index from MCP and skill to phrase IDs
  04-agents-mcp-skills/
    orchestration.md              Agent assignment per phase, parallel work rules
    mcp-map.md                    Context7, Firecrawl, OpenPencil: purpose, triggers, outputs
    skill-map.md                  Installed skills and when each one fires
    verification-gates.md         Checks that must pass before a document counts as done
  05-projects/locksys/
    README.md                     Project entry, status per module, reading order
    00-governance/                Charter, glossary, development plan, documentation plan, references, decision log
    01-requirements/              SRS with restated FR and NFR IDs, PRD, use cases, traceability matrix
    02-planning/                  Roadmap, epics restated, release plan, risk register
    03-architecture/              SAD, ADRs, context and container views, data model
    04-design/                    UX flows, UI screens reference, design tokens
    05-development/               API contracts, module implementation guides, coding standards link
    06-verification/              Test strategy, test plans per module group, entry and exit gates
    07-release/                   Release plan, release notes
    08-operations/                Runbook, monitoring, support process
    09-user/                      End user guide, tenant admin guide
    10-maintenance/               Maintenance plan, source freeze manifest, contradiction log, known gaps
    modules/                      One full replacement file per module, 15 files (Section 10)
  mockup/
    README.md                     Screen index, OpenPencil document name and ID, export notes and dates
    source/                       JSX or code exports of the frames, where the tool supports file export
    *.png                         One export per mandatory frame (Section 11)
    locksys-mockup.pdf            OpenPencil vector export
  pdf/
    README.md                     Build command and toolchain notes
    build_pdf.py                  Committed build script (Section 11)
    LockSys-Communication-Pack.pdf
  superpowers/specs/              This design document and later specs
  superpowers/plans/              Implementation plans from writing-plans
```

## 7. Roles catalog

Eighteen roles cover common software projects. Each role guide follows one shape:
owns, reads first, produces, standards, hands off to, done when.

| Role | Owns | Key outputs |
|---|---|---|
| Sponsor / Product Owner | Value, budget, final acceptance | Charter, approval records |
| Product Manager | Roadmap, priorities, release scope | PRD, roadmap, release plan |
| Business Analyst | Problem definition, requirements quality | SRS, use cases, traceability |
| System Architect | System structure, decisions, trade-offs | SAD, ADRs, data model |
| UX Researcher | Evidence about users, usability findings | Research plan, findings, usability results |
| UI Designer | Visual system, screens, tokens | Mockups in OpenPencil, DESIGN.md, tokens |
| Frontend Engineer | Web and kiosk clients | UI implementation notes, component map |
| Backend Engineer | Services, APIs, data, integrations | API contracts, service guides |
| Mobile Engineer | Android and iOS clients, offline behaviour | Mobile guides, sync rules |
| Embedded / IoT Engineer | Lock controllers, telemetry, protocols | Device guides, MQTT topics, hardware notes |
| Data Engineer | Data pipelines, reporting, retention | Data model, pipeline docs, retention rules |
| QA Engineer | Verification strategy and evidence | Test strategy, test plans, defect reports |
| DevOps / SRE | Build, deployment, monitoring, recovery | Runbook, pipeline docs, SLOs |
| Security Engineer | Threats, controls, audit | Security plan, threat model |
| Technical Writer | Documentation quality and consistency | User guides, admin guides, this framework text |
| Delivery Manager | Plan, dependencies, risk, reporting | Project plan, risk register, status reports |
| Support / Operations | Incidents, onboarding, customer success | Support process, handover notes |
| Compliance / Privacy | Personal data, retention, accessibility duties | Privacy notes, WCAG checks, evidence handling |

RACI summary sits in `01-roles/README.md`. One role owns each document. Reviewers advise. The sponsor approves.

## 8. Prompt phrase library

Location: `docs/03-prompts/`. Naming: `NPR-<role code>-<nnn>`, for example `NPR-BE-003`.

Every phrase follows one anatomy:

1. Role and agent: the role it speaks as, and the agent type that runs it (explore for recon, general for drafting).
2. Context: the project, the source files to read, and the evidence status rules.
3. Inputs: exact paths or MCP queries the phrase consumes.
4. Standards: the governing standard and the register entry to cite.
5. Output: the target file path and its template from `02-templates/`.
6. Constraints: stop-slop prose rules, no invented facts, conflicts marked Contradictory.
7. Verification: the gate from `04-agents-mcp-skills/verification-gates.md` the result must pass.

Canonical copy rule: `by-role.md` holds the one full copy of each phrase block.
`by-document.md` and `by-mcp-skill.md` are index tables with phrase IDs and links.
No phrase text gets duplicated across files.

Counting rule: phrases count once each, by unique ID. The set must satisfy all
minimums at the same time: at least 60 unique phrases, at least 3 per role
(18 roles, 54 phrases), at least 1 draft phrase per template (20 templates).
MCP-specific and LockSys restatement phrases count inside the 60. Target size
is 60 to 75 unique phrases.

Coverage:

- Each role gets at least 3 phrases: draft, review, revise.
- Each template gets at least 1 draft phrase.
- MCP-specific phrases: Context7 library lookup, Firecrawl standards and market lookup, OpenPencil screen build and export, Firecrawl developer search for upstream issues.
- Multi-phrase sets for the LockSys instantiation: one recon phrase per source area (frozen archive specs, legacy code archive locker code), one restatement phrase per module, one contradiction hunt phrase per phase.

Phrases live as markdown tables plus copy-ready fenced blocks. A reader can paste a block into a session and get the named document.

## 9. Agents, MCP, and skills orchestration

Location: `docs/04-agents-mcp-skills/`.

Agents:

- `explore` subagent: fast recon over legacy code archive and frozen archive. Returns path and line citations, keeps bulk reads out of the main context. Used in Phase 0 and for module evidence checks.
- `general` subagent: parallel drafting. One subagent per role guide batch, per module file batch, and per prompt group. The main session integrates and verifies.
- Main session: owns standards claims, evidence status calls, and final gates.

MCP tools:

| MCP | Used for | Trigger examples |
|---|---|---|
| Context7 | Current library, framework, and CLI documentation | .NET API guidance, MQTT client docs, PDF toolchain docs |
| Firecrawl (CLI and developer search) | Standards publisher pages, market facts, upstream issues | ISO standard scope checks, GitHub issue checks for library bugs |
| OpenPencil | Mockup screens, design tokens, PNG and PDF export | LockSys screens in Section 11 |

Skills that fire during the build:

- `brainstorming`: this design, already run.
- `writing-plans`: next step after approval. Produces the phase plan.
- `domain-modeling`: glossary and module boundaries for LockSys.
- `codebase-design`: SAD structure and module seams.
- `research` and `firecrawl-*`: standards register and market context with citations.
- `context7-mcp` and `find-docs`: any library fact in the docs.
- `stop-slop`: final prose pass on every framework and project document.
- `verification-before-completion`: gate evidence before anyone claims done.

## 10. LockSys example project

Location: `docs/05-projects/locksys/`. LockSys is the full platform from frozen archive: a
multi-tenant smart-locker system. The 15 modules come from
`platform plan: `:

tenants, facilities, assignment-engine, access-credentials, parcels, it-assets,
evidence, keys, rentals, billing, maintenance, notifications, identity-users,
integrations, pricing-plans.

Depth: full replacement. The new set restates complete requirement, design, and test
content in `docs/`. Readers get the substance without opening `frozen archive`. Each restated
item keeps its original ID (FR numbers, story numbers, module names) and a source trace.

Frozen archive precedence, per topic:

- Module boundaries and the 15-module catalog: `locksys-platform/` module plans win.
- Lifecycle structure and document status vocabulary: the v2 set
  (`projects/frozen locker archivev2/docs/`) wins.
- Requirement detail and story text: BMAD output (`prd.md`, `stories/`, `epics.md`) fills gaps and supplies IDs. v2 functional requirements FR-001 onward carry their IDs into the SRS.
- `spe.md` and `specv2.md`: oldest generation, subordinate. Used only where newer sources stay silent, and labelled as such.
- `DESIGN.md` and `EXPERIENCE.md` in BMAD output: baseline for mockup tokens and flows.
- Overlap rule: a source counts as superseded only when a newer source states that it supersedes it, or the v2 set references it as replaced. All other disagreements enter the contradiction log with both positions preserved.

SSS evidence scope, Phase 0 recon:

- Primary trees: `June-15-2025/locker-hub-apis/`, `June-29th-2024/lockerrental/`, `Mar-24-2025/api-server-locker-hub/`, plus `June-15-2025/locker-rental-apis/` where it exists in the archive.
- Secondary trees, on demand per module: placement, parcel, and vending APIs under dated folders, listed in the freeze manifest when used.
- Each snapshot supports Implemented at its date. The newest snapshot per lineage supports current behaviour claims. Module files record lineage and date next to every evidence path.

Merge method per module:

1. Recon frozen archive sources under the precedence table: module PRD, project plan, implementation plan, test strategy, BMAD stories, v2 functional requirements for that module.
2. Recon legacy code archive evidence: controllers, entities, and data code for that module. Record paths, lineage dates, and status per claim.
3. Write one module file in `05-projects/locksys/modules/` with full restated content: purpose, actors, restated requirements with IDs and source traces, use cases, acceptance criteria, legacy code archive evidence, contradictions, open questions, test hooks.
4. Write platform documents in the 00 to 10 folders with full restated content: charter and glossary, SRS carrying every restated FR and NFR ID in tables, PRD restated, SAD and ADRs, API contracts, test strategy and plans, security plan, runbook, user and tenant admin guides, maintenance plan.
5. Record the source freeze manifest and contradiction log in `10-maintenance/`. The traceability matrix links legacy code archive path to module file to requirement ID to story ID to test hook.

The v2 README states the planning baseline truth for that folder: no verified application
implementation there. legacy code archive supplies implementation evidence from real trees. The new set
states both facts with statuses instead of blending them.

## 11. Mockups and PDF pack

Mockups (`docs/mockup/`), built in OpenPencil. Mandatory frame inventory, 12 frames:

| # | Frame | Surface |
|---|---|---|
| M1 | Tenant admin dashboard: facilities, locker banks, alarms | Web |
| M2 | Facility locker map with locker detail and out-of-service state | Web |
| M3 | Rental flow: size, duration, payment, credential issued | Web |
| M4 | Rental flow: choose locker and pay | Kiosk |
| M5 | Rental confirmation, credential, and pickup prompt | Mobile |
| M6 | Credential entry with PIN | Kiosk and web pattern |
| M7 | Credential methods: QR scan and RFID tap, guest access grant shown as a panel | Mobile and kiosk pattern |
| M8 | Parcel courier deposit | Staff app pattern |
| M9 | Parcel customer pickup, with overdue return shown as a status banner | Mobile and kiosk pattern |
| M10 | Billing: plans, invoices, usage charges | Web |
| M11 | Maintenance: work orders and technician assignment | Web |
| M12 | Evidence: chain of custody timeline and audit view | Web, admin only |

Variants beyond this list are representative only. Acceptance requires these 12 frames.

Process: `list_documents` to find or confirm the target document, `get_authoring_reference`
before the first render, render each screen as a top-level frame, export PNG proof per screen
with `export_image`, export the vector pack with `export_pdf` in frames mode. The source design
stays in the OpenPencil document. `docs/mockup/README.md` records the document name and ID,
page names, and export dates. Where the tool supports file export, JSX or code exports land in
`docs/mockup/source/`. Where file export is unavailable, the committed PNG and PDF exports are
the canonical copy and the README says so. Design tokens follow frozen archive `bmad-output/DESIGN.md`
where it exists. The UI designer role guide owns token decisions.

PDF pack (`docs/pdf/LockSys-Communication-Pack.pdf`):

- Contents: cover, table of contents, framework summary, roles and standards summary, LockSys overview, module map, architecture summary, the 12 mockup pages, delivery roadmap, evidence and gap notes.
- Build: a committed script at `docs/pdf/build_pdf.py` reads the markdown sources and mockup PNGs and writes the PDF. The builder picks the toolchain (isolated venv with reportlab or weasyprint, or an npm markdown-to-PDF tool), pins versions, and documents the command in `docs/pdf/README.md`.
- Verification: page count greater than zero, text extraction returns headings, all 12 mockup images appear, file size sane. The script prints these checks.

## 12. Execution phases

The writing-plans step turns this section into a task plan. Expected phases:

- Phase 0: Recon inventory and source freeze. Explore agents catalog legacy code archive locker trees and frozen archive sources per module under the Section 10 scope and precedence rules. Output: evidence inventory and freeze manifest with hashes for key spec files.
- Phase 1: Framework core. `docs/README.md`, `00-framework/` (4 files), `01-roles/` (19 files), `02-templates/` (20 files).
- Phase 2: Prompts and orchestration. `03-prompts/` (4 files, 60 to 75 unique phrases under the Section 8 counting rule), `04-agents-mcp-skills/` (4 files).
- Phase 3: LockSys full replacement. Platform documents in the 00 to 10 folders with restated content, 15 module files with restated requirements, traceability matrix, contradiction log. This is the largest phase. The plan splits it per module batch.
- Phase 4: Mockups. OpenPencil 12 frames M1 to M12, PNG exports, vector PDF.
- Phase 5: PDF pack. Build script, generated PDF, checks.
- Phase 6: Verification. Link check over `docs/`, standards citations present, evidence status on claims, requirement ID coverage against the freeze inventory, stop-slop pass, traceability spot checks legacy code archive path to module file to requirement.

Phases 1 and 2 can run in parallel batches through general subagents. Phase 3 depends on
Phase 0. Phase 4 needs the architecture and UX decisions from Phase 3. Phase 5 needs Phase 4 images.

## 13. Acceptance criteria

- `docs/README.md` routes each role to its guide, templates, and phrases in two clicks or fewer.
- All 18 role guides exist and follow the common shape.
- Standards register cites a live source for each of the 13 standards, with retrieval date and source type. No clause numbers appear without a cited official claim.
- Prompt library holds 60 to 75 unique phrases in the canonical file. Each phrase names role, agent, MCP or skill, inputs, output path, and verification gate. Indexes link, never duplicate.
- LockSys set covers all 15 modules with full replacement content. Every functional requirement ID in the freeze inventory appears restated in the SRS or a module file, or sits in the contradiction log with a reason. Each restated item carries a source trace and an evidence status.
- `docs/mockup/` holds the 12 mandatory PNG frames M1 to M12 and one vector PDF exported from OpenPencil in this build. `README.md` names the source document, or states that exports are canonical.
- `docs/pdf/LockSys-Communication-Pack.pdf` builds from the committed script with one documented command and passes the Section 11 checks, including all 12 mockup images.
- Link check over `docs/` returns no broken internal links. Stop-slop pass recorded in the plan file.

## 14. Risks

- legacy code archive volume: 81,000 files with vendored and generated content. Mitigation: Phase 0 scope rules in Sections 3 and 10, explore agents with path restrictions, per-lineage snapshot labelling.
- Frozen archive contradictions: multiple spec generations (`spe.md`, `specv2.md`, v2 set, BMAD output) disagree. Mitigation: precedence table in Section 10, Contradictory status, dedicated log. Replacement documents preserve both positions where unresolved.
- Replacement drift: restated text diverges from frozen sources over time. Mitigation: freeze manifest with hashes, source trace per item, change requests as the only edit path into restated content, Phase 6 ID coverage check.
- Paywalled standards: full texts unavailable. Mitigation: official scope, contents, and preview pages only, secondary sources flagged, limits stated in the register.
- Missing PDF toolchain: no markdown-to-PDF tool installed. Mitigation: isolated environment install in Phase 5, pinned, with the OpenPencil vector export as the visual fallback.
- OpenPencil state: no document may exist yet, and file export may be unavailable in this setup. Mitigation: Phase 4 starts with `list_documents`, records the document identity in the README, and treats committed exports as canonical when source export fails.

## 15. Left to the builder

- Exact PDF toolchain and versions, inside the Section 11 constraints.
- Visual token values for mockups, taken from frozen archive `DESIGN.md` and recorded in `docs/mockup/README.md`.
- Phrase counts inside the 60 to 75 target and the split of `by-role.md` if it grows large.
- Diagram tooling for architecture views, if the builder adds diagrams beyond tables and mockup frames.
- Vietnamese glosses for prompt phrases, only if the owner asks. English is canonical.

## 16. Decision log

- 2026-12-15: Owner picked Approach A over B and C.
- 2026-12-15: Owner picked the LockSys full platform as the example project over LockerHub core only and framework-only.
- 2026-12-15: Owner picked full standards alignment with one team PDF over lightweight standards and a two-PDF split.
- 2026-12-15: Builder check ran on this design. Seven questions settled as builder calls and written into Sections 3, 5, 8, 10, and 11: legacy code archive snapshot rule, frozen archive precedence table, standards source rules, canonical prompt copy and counting, the 12-frame mockup inventory, reconciliation of the standards list with frozen archive `references.md`, and OpenPencil source handling.
- 2026-12-15: Owner picked full replacement LockSys documents over synthesis plus citations and link/index only. The design records the drift risk and its mitigations in Sections 2, 3, 10, 13, and 14.
- 2026-12-15: Firecrawl CLI 1.30.0 and the stop-slop skill were installed and verified in the same session. Both take part in the build: Firecrawl for standards research, stop-slop for the final prose pass.
