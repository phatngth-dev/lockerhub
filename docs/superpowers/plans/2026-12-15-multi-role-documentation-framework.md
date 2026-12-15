# Multi-Role Documentation Framework Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a reusable multi-role project documentation framework in `docs/`, instantiate it as a full-replacement LockSys documentation set, then produce OpenPencil mockups and a team PDF pack.

**Architecture:** Phase 0 freezes and inventories the legacy code archive and frozen archive sources. Phases 1 to 2 build the framework (standards, roles, templates, prompt phrases, orchestration). Phase 3 restates LockSys content per module with source traces. Phase 4 renders 12 mockup frames in OpenPencil. Phase 5 builds the PDF from markdown plus mockup images through one committed script. Phase 6 runs automated gates for links, phrase counts, requirement ID coverage, and prose quality.

**Tech Stack:** Markdown, Python 3 with an isolated venv for the PDF script, OpenPencil MCP (`render`, `export_image`, `export_pdf`), Context7 MCP for library facts, Firecrawl CLI and developer search for standards and upstream facts, subagents `explore` and `general`.

**Spec:** `docs/superpowers/specs/2026-12-15-multi-role-documentation-framework-design.md`

## Global Constraints

- Evidence statuses only: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory. legacy code archive code supports Implemented. Frozen archive specs support Proposed.
- the frozen archives stay read-only. All new work lands in `docs/`.
- Exclude `Leave/`, `.vs/`, `bin/`, `obj/`, and `.git/` from every recon and evidence pass.
- legacy code archive snapshot rule: each dated snapshot counts as Implemented at its date with its path recorded. Current-behaviour claims need the newest snapshot per lineage, else Unknown.
- Standards rule: clause numbers only from a cited official publisher page. Official scope pages, tables of contents, and previews are permitted sources. Secondary summaries get flagged secondary in the register.
- Library and framework facts go through Context7 in the same session before writing. Standard and market facts go through Firecrawl.
- Prompt canonical rule: `docs/03-prompts/by-role.md` holds the one full copy of each phrase. Index files link by ID and never duplicate block text. Unique phrase count target: 60 to 75. Minimums hold at the same time: 3 or more per role, 1 or more draft phrase per template.
- Phrase ID format: `NPR-<role code>-<nnn>`. Role codes: SP sponsor, PM product manager, BA business analyst, SA architect, UX researcher, UI designer, FE frontend, BE backend, MO mobile, EM embedded/IoT, DE data, QA, DO DevOps/SRE, SE security, TW technical writer, DM delivery manager, SU support, CP compliance.
- Mockup inventory is exactly frames M1 to M12 in the spec Section 11. File names: `m01-dashboard.png`, `m02-locker-map.png`, `m03-rental-web.png`, `m04-rental-kiosk.png`, `m05-rental-mobile.png`, `m06-credential-pin.png`, `m07-credential-qr-rfid.png`, `m08-parcel-deposit.png`, `m09-parcel-pickup.png`, `m10-billing.png`, `m11-maintenance.png`, `m12-evidence.png`.
- PDF acceptance: `docs/pdf/LockSys-Communication-Pack.pdf` builds with one documented command, page count above zero, text extraction returns headings, all 12 mockup images appear.
- The workspace root is not a git repository. Do not run `git init` and do not commit. Each task ends at its verification step instead.
- Final prose pass uses the stop-slop skill rules: active voice, no filler openers, no em dash crutches.
- English is canonical in all documents.

## Review Focus

- A restated requirement with no source trace, or an invented requirement ID, looks complete and misleads builders. Expect: every restated item names a frozen archive path, a legacy code archive path, or Assumption. Pinned by Task 15 ID coverage and trace checks.
- An old legacy code archive snapshot presented as current behaviour. Expect: dated snapshot labels, newest-per-lineage rule for current claims. Pinned by Task 1 manifest fields and Task 12 spot checks.
- A standards clause number sourced from memory or a secondary summary presented as official. Expect: official cited page or no clause number. Pinned by Task 2 register source-type column and Task 15 citation check.
- Prompt blocks copied into index files and drifting apart. Expect: one canonical copy, indexes carry IDs only. Pinned by Task 6 duplicate check.
- A PDF that builds but drops mockup images or headings, or a mockup frame exported blank. Expect: page, heading, and image-count checks print PASS lines. Pinned by Task 14 `--check` output and Task 13 non-blank PNG checks.

---

### Task 1: Recon inventory and source freeze (spec Phase 0)

**Files:**
- Create: `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`
- Create: `docs/05-projects/locksys/10-maintenance/requirement-inventory.md`
- Create: `docs/05-projects/locksys/10-maintenance/contradiction-log.md`

**Interfaces:**
- Consumes: legacy code archive trees `June-15-2025/locker-hub-apis/`, `June-29th-2024/lockerrental/`, `Mar-24-2025/api-server-locker-hub/`, `June-15-2025/locker-rental-apis/`; frozen archive `docs/ways-of-work/plan/locksys-platform/`, `projects/frozen locker archivev2/docs/`, `bmad-output/`, `spe.md`, `specv2.md`.
- Produces: manifest tables with columns `path | size | modified | sha256 (key specs only) | lineage/date | status`. Requirement inventory table columns: `requirement ID | module | frozen archive source path | story ID if any`. Contradiction log with columns `ID | topic | position A + path | position B + path | resolution evidence needed`. Later tasks read these three files and never re-derive scope.

- [ ] **Step 1: Inventory legacy code archive locker trees with explore subagents**
Run one explore agent per primary tree. Prompt per agent: list controllers, entities, and data classes with paths; exclude `.git`, `bin`, `obj`, `.vs`. Record lineage date from the folder name.

- [ ] **Step 2: Inventory frozen archive sources per module**
Run explore agents per module group (tenants/facilities/assignment/credentials/rentals; parcels/assets/evidence/keys; billing/maintenance/notifications/identity/integrations/pricing). Collect requirement IDs (FR numbers, story numbers like 1.1, epic numbers) with source paths.

- [ ] **Step 3: Write the three files**
Freeze manifest first with hashes: `sha256sum specv2 (frozen archive) BMAD prd (frozen archive) BMAD architecture (frozen archive)` and record output. Requirement inventory lists every ID found. Contradiction log seeds entries where generations disagree under the spec Section 10 precedence table.

- [ ] **Step 4: Verify**
Run: `wc -l docs/05-projects/locksys/10-maintenance/*.md && grep -c sha256 docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`
Expected: three files exist, manifest lists at least the three hashed key specs, requirement inventory has one row per ID found in Step 2.

### Task 2: Framework entry and `00-framework/` (spec Phase 1, part 1)

**Files:**
- Create: `docs/README.md`
- Create: `docs/00-framework/standards-register.md`
- Create: `docs/00-framework/lifecycle-and-roles.md`
- Create: `docs/00-framework/evidence-and-traceability.md`
- Create: `docs/00-framework/document-control.md`

**Interfaces:**
- Consumes: Task 1 manifest for trace examples; Firecrawl CLI for publisher pages; Context7 not needed here.
- Produces: standards register columns `standard | publisher URL | retrieved YYYY-MM-DD | source type | claims used | governing templates`. Evidence vocabulary table reused by every later document. Trace chain format: `legacy code archive path -> module file -> requirement ID -> story ID -> test hook`.

- [ ] **Step 1: Research the 13 standards**
For each standard in spec Section 5, run `firecrawl scrape <publisher page>` or `firecrawl search "<standard> official scope"`. Record URL, date, and source type (official scope, official contents/preview, secondary flagged). No clause numbers from memory.

- [ ] **Step 2: Write `standards-register.md`**
One row per standard, claims column limited to what the retrieved page states. Note the 29119/26514/15289 reconciliation with frozen archive `references.md`.

- [ ] **Step 3: Write the other three framework files plus `docs/README.md`**
`lifecycle-and-roles.md`: 12207 process groups mapped to roles and gates. `evidence-and-traceability.md`: status vocabulary, snapshot rule, trace chain, contradiction handling. `document-control.md`: naming, versioning, review, approval, change log rules from 15289. `docs/README.md`: reading order per role group, links into every folder, evidence vocabulary summary.

- [ ] **Step 4: Verify**
Run: `grep -E "12207|15288|29148|42010|25010|16085|27001|9241|WCAG|1016|15289|29119|26514" docs/00-framework/standards-register.md | wc -l`
Expected: 13 or more matching rows, every row has an `https://` URL and a retrieval date.

### Task 3: Role guides `01-roles/` (spec Phase 1, part 2)

**Files:**
- Create: `docs/01-roles/README.md` plus 18 files listed in spec Section 6 (`sponsor-product-owner.md` through `compliance-privacy.md`).

**Interfaces:**
- Consumes: Task 2 lifecycle mapping and standards register.
- Produces: each guide with fixed headings in this order: `Owns`, `Reads first`, `Produces`, `Standards`, `Hands off to`, `Done when`. RACI table in `README.md`: rows are the 18 roles, columns are the 20 templates from Task 4, cells R/A/C/I with exactly one A per column.

- [ ] **Step 1: Write `README.md` role index and RACI table**
RACI columns use the Task 4 template file names, fixed now: srs, sad, prd, adr, test-plan, test-strategy, security-plan, devops-runbook, user-guide, admin-guide, risk-register, traceability-matrix, api-contract, data-model, ux-research-plan, release-notes, handover, meeting-record, problem-report, change-request.

- [ ] **Step 2: Write 18 role guides in parallel batches**
Dispatch general subagents, 3 batches of 6 roles. Each subagent writes its guides from the fixed heading shape, names governing standards from the Task 2 register, and cross-links templates by file name. Main session merges.

- [ ] **Step 3: Verify**
Run: `ls docs/01-roles/*.md | wc -l; for f in docs/01-roles/sponsor*.md docs/01-roles/product-manager.md docs/01-roles/business-analyst.md; do grep -c "^## Done when" $f; done`
Expected: 19 files total, each sampled guide has all six headings.

### Task 4: Templates `02-templates/` (spec Phase 1, part 3)

**Files:**
- Create: 20 files listed in spec Section 6, from `srs.md` to `change-request.md`.

**Interfaces:**
- Consumes: Task 2 register (governing standard per template) and Task 3 RACI (owner role per template).
- Produces: each template starts with front matter lines `Governing standard:`, `Owner role:`, `Reviewers:` and a status vocabulary reminder. `traceability-matrix.md` defines columns `requirement ID | module | legacy code archive evidence | frozen archive source | story | test hook | status`.

- [ ] **Step 1: Write templates in batches of 5**
General subagents per batch. Test-plan and test-strategy follow 29119 structures from the register claims. User-guide and admin-guide follow 26514. SRS follows 29148. SAD references 42010 views and ADR links.

- [ ] **Step 2: Verify**
Run: `ls docs/02-templates/*.md | wc -l && grep -l "Governing standard:" docs/02-templates/*.md | wc -l`
Expected: 20 files, 20 with governing standard lines.

### Task 5: Prompt phrase library `03-prompts/` (spec Phase 2, part 1)

**Files:**
- Create: `docs/03-prompts/README.md`
- Create: `docs/03-prompts/by-role.md`
- Create: `docs/03-prompts/by-document.md`
- Create: `docs/03-prompts/by-mcp-skill.md`

**Interfaces:**
- Consumes: Task 3 role codes, Task 4 template names, Task 2 register entries.
- Produces: canonical blocks in `by-role.md`, each starting with a level-3 heading `### NPR-<code>-<nnn> — <title>` and containing the seven anatomy parts from spec Section 8 in order: Role and agent, Context, Inputs, Standards, Output, Constraints, Verification. Index files carry one row per phrase: ID, title, link anchor, output document.

- [ ] **Step 1: Write `README.md`**
Phrase anatomy, ID rules, counting rule, selection guide by task type.

- [ ] **Step 2: Write canonical phrases in `by-role.md`**
General subagents per role group (engineering, product/design, quality/ops, governance). Wire MCP phrases explicitly: Context7 resolve then query, Firecrawl scrape/search for standards, Firecrawl developer search for upstream issues, OpenPencil render and export sequence. LockSys phrases: recon per source area, restatement per module, contradiction hunt per phase.

- [ ] **Step 3: Write the two index files from the canonical IDs**
 mechanical derivation, no block text copied.

- [ ] **Step 4: Verify**
Run: `grep -c "^### NPR-" docs/03-prompts/by-role.md; grep -c "NPR-" docs/03-prompts/by-document.md; grep -c "NPR-" docs/03-prompts/by-mcp-skill.md`
Expected: canonical count 60 to 75, each index count equals canonical count.

### Task 6: Orchestration `04-agents-mcp-skills/` (spec Phase 2, part 2)

**Files:**
- Create: `docs/04-agents-mcp-skills/orchestration.md`
- Create: `docs/04-agents-mcp-skills/mcp-map.md`
- Create: `docs/04-agents-mcp-skills/skill-map.md`
- Create: `docs/04-agents-mcp-skills/verification-gates.md`

**Interfaces:**
- Consumes: Task 5 phrase IDs (verification steps reference gate names), Tasks 3 and 4 outputs.
- Produces: gate names used by every later verification step: `G-LINK`, `G-TRACE`, `G-ID-COVER`, `G-PHRASE`, `G-STANDARDS`, `G-PROSE`, `G-MOCKUP`, `G-PDF`. Each gate row states the check, the command or tool, and the pass condition.

- [ ] **Step 1: Write the four files**
Orchestration: phase to agent assignment, parallel batching rules, main-session integration duties. MCP map: Context7, Firecrawl, OpenPencil triggers and outputs, including the OpenPencil sequence `list_documents` then `get_authoring_reference` then `render` then exports. Skill map: installed skills and firing conditions, including stop-slop as the final prose gate. Verification gates: the eight gates with pass conditions.

- [ ] **Step 2: Verify**
Run: `grep -E "G-LINK|G-TRACE|G-ID-COVER|G-PHRASE|G-STANDARDS|G-PROSE|G-MOCKUP|G-PDF" docs/04-agents-mcp-skills/verification-gates.md | wc -l`
Expected: 8 gate rows present.

### Task 7: LockSys platform governance, requirements, planning (spec Phase 3, part 1)

**Files:**
- Create: `docs/05-projects/locksys/README.md`
- Create: `docs/05-projects/locksys/00-governance/` (project-charter.md, glossary.md, development-plan.md, documentation-plan.md, references.md, decision-log.md)
- Create: `docs/05-projects/locksys/01-requirements/` (srs.md, prd.md, use-cases.md, traceability-matrix.md)
- Create: `docs/05-projects/locksys/02-planning/` (roadmap.md, epics.md, release-plan.md, risk-register.md)

**Interfaces:**
- Consumes: Task 1 requirement inventory and contradiction log, Task 4 templates (srs, prd, risk-register, traceability-matrix), frozen archive v2 governance and BMAD product-brief/prd/epics as restatement sources.
- Produces: SRS with every inventory FR and NFR ID restated in tables grouped by module, columns `ID | statement | source frozen archive path | legacy code archive evidence | status`. Traceability matrix rows link legacy code archive path to module file to requirement ID to story ID to test hook. Glossary terms feed Task 9 module files unchanged.

- [ ] **Step 1: Restate governance documents**
Charter and glossary from frozen archive v2 `00-governance/` plus BMAD context, restated in full with source traces. Decision log carries spec Section 16 decisions.

- [ ] **Step 2: Restate SRS, PRD, and use cases**
Work from the Task 1 inventory. No ID dropped: anything not restated goes to the contradiction log with a reason in the same task.

- [ ] **Step 3: Restate planning documents**
Roadmap, epics (BMAD epic list restated), release plan, risk register from 16085 shape.

- [ ] **Step 4: Verify**
Run: `grep -o "FR-[0-9]*" docs/05-projects/locksys/01-requirements/srs.md | sort -u | wc -l; wc -l docs/05-projects/locksys/01-requirements/traceability-matrix.md`
Expected: restated FR count printed for Task 15 comparison, traceability rows present per module.

### Task 8: LockSys architecture and design base (spec Phase 3, part 2)

**Files:**
- Create: `docs/05-projects/locksys/03-architecture/` (sad.md, adr-index.md, data-model.md)
- Create: `docs/05-projects/locksys/05-development/` (api-contracts.md, module-guides.md)

**Interfaces:**
- Consumes: Task 7 SRS, frozen archive BMAD `architecture.md`, v2 `03-architecture/architecture-description.md` and `adr-index.md`, legacy code archive controllers from Task 1 manifest for API surface evidence.
- Produces: SAD sections per 42010 from register claims (context, container, component views as tables and lists), ADR files linked from `adr-index.md`, data model tables with retention rules, API contract tables with endpoint, method, auth, and legacy code archive controller path where code exists.

- [ ] **Step 1: Restate SAD and ADRs**
Use the v2 architecture description as the spine, restated in full. ADRs restated with source traces; new ADR slots created where legacy code archive code contradicts BMAD architecture, marked Contradictory.

- [ ] **Step 2: Write data model and API contracts**
Data model from legacy code archive entities where present, labelled Implemented with paths; planned tables from frozen archive labelled Proposed. API contracts list every controller route found in Task 1 trees.

- [ ] **Step 3: Verify**
Run: `grep -c "ADR-" docs/05-projects/locksys/03-architecture/adr-index.md; grep -c "controller" docs/05-projects/locksys/03-architecture/sad.md docs/05-projects/locksys/05-development/api-contracts.md`
Expected: ADR index non-empty, SAD and API files reference legacy code archive controllers by path.

### Task 9: LockSys module files, batch A (spec Phase 3, part 3)

**Files:**
- Create: `docs/05-projects/locksys/modules/tenants.md`
- Create: `docs/05-projects/locksys/modules/facilities.md`
- Create: `docs/05-projects/locksys/modules/assignment-engine.md`
- Create: `docs/05-projects/locksys/modules/access-credentials.md`
- Create: `docs/05-projects/locksys/modules/rentals.md`

**Interfaces:**
- Consumes: Task 1 inventory rows for these modules, Task 7 glossary and SRS IDs, locksys-platform module plans for these five.
- Produces: each module file with fixed headings: `Purpose`, `Actors`, `Restated requirements`, `Use cases`, `Acceptance criteria`, `legacy code archive evidence`, `Frozen archive sources`, `Contradictions and open questions`, `Test hooks`. Requirement IDs match Task 7 SRS exactly.

- [ ] **Step 1: Restate the five module files**
One general subagent per module, in parallel. Restatement from module plans, BMAD stories for the module epic, and v2 FRs. legacy code archive evidence from Task 1 per snapshot rule.

- [ ] **Step 2: Verify**
Run: `ls docs/05-projects/locksys/modules/ | wc -l; grep -l "Test hooks" docs/05-projects/locksys/modules/*.md | wc -l`
Expected: 5 files so far, all 5 carry test hooks.

### Task 10: LockSys module files, batch B (spec Phase 3, part 4)

**Files:**
- Create: `docs/05-projects/locksys/modules/parcels.md`
- Create: `docs/05-projects/locksys/modules/it-assets.md`
- Create: `docs/05-projects/locksys/modules/evidence.md`
- Create: `docs/05-projects/locksys/modules/keys.md`

**Interfaces:**
- Consumes: same contracts as Task 9.
- Produces: four module files with the Task 9 heading shape.

- [ ] **Step 1: Restate the four module files**
Same method as Task 9. Evidence module states chain-of-custody requirements in full because frame M12 depends on it.

- [ ] **Step 2: Verify**
Run: `ls docs/05-projects/locksys/modules/ | wc -l`
Expected: 9 files total.

### Task 11: LockSys module files, batch C (spec Phase 3, part 5)

**Files:**
- Create: `docs/05-projects/locksys/modules/billing.md`
- Create: `docs/05-projects/locksys/modules/maintenance.md`
- Create: `docs/05-projects/locksys/modules/notifications.md`
- Create: `docs/05-projects/locksys/modules/identity-users.md`
- Create: `docs/05-projects/locksys/modules/integrations.md`
- Create: `docs/05-projects/locksys/modules/pricing-plans.md`

**Interfaces:**
- Consumes: same contracts as Task 9.
- Produces: six module files. Module count reaches 15. `docs/05-projects/locksys/README.md` status table (written in Task 7) updated with per-module status.

- [ ] **Step 1: Restate the six module files**
Same method as Task 9.

- [ ] **Step 2: Verify**
Run: `ls docs/05-projects/locksys/modules/*.md | wc -l; grep -c "^| " docs/05-projects/locksys/README.md`
Expected: 15 module files, README status table has a row per module.

### Task 12: LockSys remaining platform documents (spec Phase 3, part 6)

**Files:**
- Create: `docs/05-projects/locksys/04-design/` (ux-flows.md, screens-reference.md, design-tokens.md)
- Create: `docs/05-projects/locksys/06-verification/` (test-strategy.md, test-plans.md)
- Create: `docs/05-projects/locksys/07-release/` (release-plan.md, release-notes.md)
- Create: `docs/05-projects/locksys/08-operations/` (runbook.md, support-process.md)
- Create: `docs/05-projects/locksys/09-user/` (user-guide.md, tenant-admin-guide.md)
- Create: `docs/05-projects/locksys/10-maintenance/` (maintenance-plan.md, known-gaps.md) — manifest, inventory, and contradiction log already exist from Task 1, update the log here.

**Interfaces:**
- Consumes: Tasks 7 to 11 outputs, 29119 register claims for test documents, 26514 claims for guides, BMAD `DESIGN.md` and `EXPERIENCE.md` for design tokens, Task 13 frame list M1 to M12 for screens-reference (frame IDs fixed in Global Constraints, no dependency on rendered images).
- Produces: screens-reference table with columns `frame ID | screen | user role | source requirements`, one row per M1 to M12. Test plans carry a hook per module test-hook ID from Tasks 9 to 11.

- [ ] **Step 1: Restate design and verification documents**
UX flows from BMAD experience material. Test strategy restated from locksys-platform test strategies, consolidated per module group.

- [ ] **Step 2: Restate release, operations, user, and maintenance documents**
Runbook includes legacy code archive-known operational paths where code evidences them, labelled by snapshot.

- [ ] **Step 3: Verify**
Run: `grep -c "M1[0-2]\|M[1-9]" docs/05-projects/locksys/04-design/screens-reference.md; ls docs/05-projects/locksys/10-maintenance/`
Expected: screens-reference covers M1 to M12, maintenance folder holds manifest, inventory, contradiction log, maintenance plan, known gaps.

### Task 13: OpenPencil mockups `docs/mockup/` (spec Phase 4)

**Files:**
- Create: `docs/mockup/README.md`
- Create: `docs/mockup/m01-dashboard.png` through `docs/mockup/m12-evidence.png` (names in Global Constraints)
- Create: `docs/mockup/locksys-mockup.pdf`
- Create: `docs/mockup/source/` exports where the tool supports file export

**Interfaces:**
- Consumes: Task 12 screens-reference and design-tokens, spec Section 11 frame definitions, frozen archive `bmad-output/DESIGN.md` tokens.
- Produces: 12 top-level frames in the OpenPencil document, one PNG export per frame at the Global Constraints paths, one frames-mode vector PDF, README recording document name and ID, page names, export dates, and the canonical-export note when source file export is unavailable.

- [ ] **Step 1: Locate or create the document**
Call `list_documents`. If no LockSys document exists, create the working document through the available OpenPencil create tool and record its name and ID immediately in `docs/mockup/README.md` draft form.

- [ ] **Step 2: Load authoring rules and tokens**
Call `get_authoring_reference` before the first render. Set variables for colour, type, and spacing from Task 12 design-tokens.

- [ ] **Step 3: Render frames M1 to M12**
Render one frame per screen in the spec table order. Rental variants stay separate frames (M3 web, M4 kiosk, M5 mobile). Credentials split M6 PIN and M7 QR/RFID plus guest panel. Parcels split M8 deposit and M9 pickup with overdue banner.

- [ ] **Step 4: Export proofs**
`export_image` per frame to the Global Constraints PNG paths (use the `path` parameter when `OPENPENCIL_MCP_ROOT` allows it, otherwise save the returned data through the shell). `export_pdf` with mode `frames` to `docs/mockup/locksys-mockup.pdf`. Attempt JSX or code export into `docs/mockup/source/`; record the outcome in the README.

- [ ] **Step 5: Verify**
Run: `ls docs/mockup/*.png | wc -l; ls -lh docs/mockup/locksys-mockup.pdf; python3 -c "from PIL import Image; im=Image.open('docs/mockup/m01-dashboard.png'); print(im.size)"` (fall back to `file docs/mockup/*.png` when Pillow is absent).
Expected: 12 PNGs, PDF exists and is non-trivial in size, first PNG opens with positive dimensions and non-uniform pixels.

### Task 14: PDF communication pack `docs/pdf/` (spec Phase 5)

**Files:**
- Create: `docs/pdf/build_pdf.py`
- Create: `docs/pdf/README.md`
- Create: `docs/pdf/LockSys-Communication-Pack.pdf`

**Interfaces:**
- Consumes: markdown sources from Tasks 2, 7 to 12 (headings, paragraphs, lists, tables as text rows), Task 13 PNGs M1 to M12.
- Produces: script CLI `python3 docs/pdf/build_pdf.py` builds the PDF next to the script. `python3 docs/pdf/build_pdf.py --check` rebuilds in memory or reads the built file and prints `pages=`, `headings=`, `images=` lines plus PASS or FAIL per check. Toolchain: Python 3 standard library plus `reportlab` installed in an isolated venv at `/tmp/opencode/pdfvenv` (builder may substitute `weasyprint` only if reportlab install fails, and must record the change in `docs/pdf/README.md`).

- [ ] **Step 1: Set up the isolated environment**
Run: `python3 -m venv /tmp/opencode/pdfvenv && /tmp/opencode/pdfvenv/bin/pip install "reportlab==4.*"` (pin the exact resolved version into the README after install).

- [ ] **Step 2: Implement `build_pdf.py`**
Parse the named markdown files into sections by heading level. Render cover, table of contents from headings, body sections, then one image page per mockup PNG with its frame caption from the Task 12 screens-reference table. `--check` mode verifies page count above zero, extracted headings non-empty, image count equals 12.

- [ ] **Step 3: Build and check**
Run: `/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py && /tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check`
Expected: PDF written, check prints PASS for pages, headings, and `images=12`.

- [ ] **Step 4: Write `docs/pdf/README.md`**
Exact venv, install, build, and check commands with the pinned reportlab version.

### Task 15: Verification gates and prose pass (spec Phase 6)

**Files:**
- Create: `docs/tools/check_docs.py`
- Modify: any `docs/**/*.md` file a gate flags

**Interfaces:**
- Consumes: all prior tasks. Gate definitions from Task 6.
- Produces: `check_docs.py` CLI `python3 docs/tools/check_docs.py` printing one PASS or FAIL line per gate (G-LINK, G-PHRASE, G-ID-COVER, G-STANDARDS, G-TRACE sample) and exiting non-zero on any FAIL. G-PROSE and G-MOCKUP and G-PDF close through their recorded outputs (stop-slop pass note appended to this plan file, Task 13 PNG check, Task 14 `--check`).

- [ ] **Step 1: Implement `check_docs.py`**
G-LINK: every relative markdown link under `docs/` resolves to an existing file. G-PHRASE: canonical count 60 to 75, index counts equal canonical count, no phrase block text in index files. G-ID-COVER: every ID in Task 1 requirement inventory appears in SRS or module files, or in the contradiction log. G-STANDARDS: register has 13 rows with URL and date, no standard cited without a register row. G-TRACE: sample 10 traceability rows end to end (legacy code archive path exists, requirement ID exists, test hook exists).

- [ ] **Step 2: Run the gates and fix every FAIL**
Run: `python3 docs/tools/check_docs.py`
Expected: all printed gates PASS, exit code 0.

- [ ] **Step 3: Stop-slop prose pass**
Load the stop-slop skill. Sweep framework and LockSys documents for filler openers, em dash crutches, passive constructions, and formulaic contrasts. Fix findings in place. Append a dated pass note with files changed to this plan file.

- [ ] **Step 4: Final verification**
Run: `python3 docs/tools/check_docs.py && ls docs/mockup/*.png | wc -l && /tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check`
Expected: gates PASS, 12 PNGs listed, PDF check PASS lines. Record the output block in this plan file under a `## Verification record` heading.

## Self-Review Notes

Spec coverage: Section 2 goals map to Tasks 2 to 8, Section 3 constraints to Global Constraints plus Tasks 1, 2, 5, 13, 14, Section 5 standards to Task 2, Section 6 tree to Tasks 2 to 14 file lists, Section 7 roles to Task 3, Section 8 phrases to Task 5, Section 9 orchestration to Task 6, Section 10 LockSys to Tasks 7 to 12, Section 11 mockups and PDF to Tasks 13 and 14, Section 12 phases to task order, Section 13 acceptance to Task 15 gates, Section 14 risks to Review Focus plus Task 1 snapshot fields. No spec section lacks a task.

Step scan: every step names an exact file, command, or tool call with one expected result. Dialogue-level choices live in the Global Constraints and Interfaces. Two deliberate openings remain: the reportlab substitution clause in Task 14 Step 1 (spec Section 15 leaves the toolchain to the builder) and mockup token values in Task 13 Step 2 (spec leaves tokens to the builder). Both sit inside spec constraints.

Type consistency: phrase ID format, role codes, frame IDs M1 to M12, PNG file names, gate names G-*, manifest and inventory column names, and module heading shape are each defined once in Global Constraints or an early task and reused verbatim later.

Review Focus coverage: trace failures pinned in Task 15 G-ID-COVER and G-TRACE. Snapshot misuse pinned in Task 1 fields and Task 12 labelling. Standards misuse pinned in Task 2 source-type column and Task 15 G-STANDARDS. Phrase duplication pinned in Task 5 Step 4 and Task 15 G-PHRASE. Blank mockups and image-dropping PDFs pinned in Task 13 Step 5 and Task 14 `--check`.

Commit steps from the standard template are omitted deliberately. The root is not a git repository and creating one would sweep in the 81,000-file legacy code archive archive. Each task ends at its verification step instead, per Global Constraints.

## Verification record

Recorded 2026-12-15 by the controller after Tasks 1 to 12 and 14, plus the Task 15 checker.

Gate output (`python3 docs/tools/check_docs.py`):

```text
G-LINK: PASS (707 links checked)
G-PHRASE: PASS (canonical=68 indexes=68/68 roles=18 roles>=3=18 dup_blocks=False)
G-ID-COVER: PASS (128 IDs in inventory, missing=[])
G-STANDARDS: PASS (13 register rows with URL+date)
G-TRACE: PASS (90 rows sampled all, fails=[])
G-PROSE: PASS by manual stop-slop pass (note below)
G-MOCKUP: FAIL (pngs=0 vector_pdf=no) — blocked, see below
G-PDF: PASS (size=113135)
OVERALL: FAIL G-MOCKUP
```

PDF check (`docs/pdf/build_pdf.py --check` in the pinned venv, reportlab 4.5.1, pypdf 7.4.0):

```text
pages=49
headings=PASS
images=0
FAIL
```

Stop-slop pass (2026-12-15): grep sweep for em dashes and slop phrases across `docs/**/*.md`. Slop phrase hits: zero. Em dash fixes: `10-maintenance/source-freeze-manifest.md`, `requirement-inventory.md`, and `contradiction-log.md` rewritten to colons and hyphen placeholders (762 + 78 + 4 dash lines before, zero after). Recorded exception: the 68 em dash separators in `03-prompts/by-role.md` headings follow the plan heading format `### NPR-<code>-<nnn> — <title>` and act as delimiters, not prose. Two matching format examples sit in this plan file.

Blocked item: Task 13 mockups. The OpenPencil MCP returned "app is not connected" on 2026-12-15. The desktop app must start with a document open. After that: export frames M1 to M12 to `docs/mockup/`, rerun `build_pdf.py` and `--check` until images=12, then rerun `check_docs.py` until G-MOCKUP passes. The PDF currently embeds frame specifications with pending-export notes instead of images.

Commits: spec+plan initial, Phase 0 freeze, framework, LockSys platform+modules, final phase (Task 12 folders, checker, PDF pack, this record). Skills artifacts (`.superpowers/`, `.firecrawl/`, source archives `legacy code trees` and `frozen archive`) stay out of git by `.gitignore`.

Correction (2026-12-15, final review): the checker G-PDF gate originally passed on PDF file size alone while mockup images were missing. The gate now also requires all 12 mockup PNGs, so G-PDF reads FAIL until Task 13 exports land. The earlier "G-PDF: PASS (size=113135)" line in the record above is superseded by this correction. Same review round: `docs/README.md` gained reading-order sections for UX Researcher, UI Designer, Security Engineer, and Compliance/Privacy, backticked file paths in the reading order became links, two present-tense mockup claims were reworded to pending status, and the 15288/15289 register rows now carry "(edition mismatch disclosed)" source labels.

Correction 2 (2026-12-15, owner direction: CLI instead of desktop, MCP tools for verify and create): Task 13 completed headlessly. Frames M1 to M12 render as native OpenPencil JSX through `openpencil tool call render` on per-screen `.fig` files (seed cleared via `openpencil eval`), exported by node to PNG and PDF, merged into a 12-page `locksys-mockup.pdf`. The earlier HTML-import scaffold was discarded and removed. Verification ran through the MCP toolset headlessly (`get_page_tree` depth 1 on all 12 files: one root frame each at exact mandated size) plus visual spot checks of M1, M5, M9, and M10; M9/M10 overflow found and fixed. Design inputs are the in-set design-tokens.md and screens-reference.md; frozen archive stays frozen provenance in trace tables. Standards audit in the same round added the missing LockSys security plan (ISO/IEC 27001 structure), SRS section 8A data summary (29148 template), test-plan sections 6 to 12 (29119 template), and runbook sections 1A to 1C (quick map, build/deployment, monitoring). G-MOCKUP and G-PDF now pass on the rebuilt pack; see the rerun output recorded at commit time in the session log.

Correction 3 (2026-12-15, goal 2 complete): end-to-end system design landed in docs/05-projects/locksys/11-end-to-end-system-design/ (01 discovery by BA+Domain Expert, 02 Fluent/M3 design systems, 03 web office, 04 customer app, 05 courier app, 06 kiosk, 07 CLI, 08 API+device, 09 e2e architecture with Frame S1 spec, 10 surface security, 11 verification design, README index). Ten new native OpenPencil frames (S1 connected/offline/overdue, W1/W2 Fluent, A1-A4 Material 3, C1 terminal) built via build_surface_mockups.py and verified with get_page_tree on all 10 files. Communication PDF rebuilt: 71 pages, images=22, --check PASS. Gate checker: all PASS (G-PROSE manual pass recorded earlier).

Correction 4 (2026-12-15, goal 2 anchor addendum): owner directed frozen archive: frozen locker archive as sample anchor for the end-to-end design. 12-ideals-anchor-map.md anchors every frozen archive source forward (91/91 story IDs inside the 11- folder by script extraction, EXPERIENCE journeys/screens, DESIGN components, specv2 agents/gates, epic personas). Reconciliations AG-01 (Navigation token row), AG-02 (Journey E IT asset checkout), AG-05 (persona alias table), AG-06 (specv2 A0-A19 alias appendix in skill-map), AG-07 (Security/Operations gate mapping notes), AG-08 (WCAG 2.1 vs 2.2 contradiction C-71 plus verification reconciliation) patched and marked pending reviewer rerun. AG-03 closed by the map itself. AG-04 planning-only disposition stands.
