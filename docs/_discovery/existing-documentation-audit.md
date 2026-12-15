---
id: DISC-DOCAUD
title: Existing Documentation Audit (Phase 00)
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A0-documentation-architect
source_baseline:
  repository_commit: "1204dff"
  constitution: "unknown (no canonical constitution path confirmed in this audit; see documentation-gap-analysis.md GAP-29)"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: verified
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Existing Documentation Audit

Owner: A18-technical-documentation-engineer. Reviewer: A0-documentation-architect. Status: draft. This audit supports Phase 00 of the LockSys prompt pack only. It does not start Phase 01 and it does not claim that prompt pack Phases 01 to 15 are complete.

## 1. Scope and method

This audit inventories tracked Markdown under `docs/` at branch `main`, commit `1204dff` (2026-12-15), and maps each area to a reuse disposition for the prompt pack program. The auditor counted tracked files with `git ls-files`, read the entry files listed in Section 7, and reran the gate checker in `docs/tools/check_docs.py`. The pack files under `LockSys-OpenCode-Prompt-Pack-v1.0.0/` stay untracked in this repository, so the auditor reports them as a separate incoming area and does not count them in the tracked total.

Disposition vocabulary:

| Disposition | Meaning |
|---|---|
| Adopt | Keep the existing document as the source for the pack topic, with at most a link or metadata wrapper |
| Adapt | Keep the substance and revise structure, IDs, or claims inside the owning later phase |
| Supersede-propose | Propose replacement inside the owning later phase; keep the existing text until a reviewer accepts the replacement |
| Archive-keep | Keep the file unchanged as historical or frozen evidence; cite it and route changes through its change rule |

## 2. Inventory by area

### 2.1 Framework and entry areas

| Path | Tracked `.md` count | Purpose | Status and evidence | Pack disposition |
|---|---:|---|---|---|
| [docs/README.md](../README.md) | 1 | Framework entry point, reading order per role group, evidence vocabulary summary | Proposed header at lines 1 to 5; links resolve under G-LINK at baseline (Section 4) | Adapt: add the pack program and `docs/_discovery/` reading path when Phase 01 settles governance |
| `docs/00-framework/` | 4 | Standards register, lifecycle and roles, evidence and traceability, document control | Standards register states Verified against publisher pages retrieved 2026-12-15; document control cites ISO/IEC/IEEE 15289 | Adopt: these four files govern naming, evidence status, and trace rules until Phase 01 revises them |
| `docs/01-roles/` | 19 | 18 role guides plus README, including sponsor, business analyst, architect, and engineer guides | Role guides feed the reading order in `docs/README.md`; G-PHRASE counts 18 roles with at least 3 phrases each | Adapt: Phase 01 maps delivery roles to pack A-roles and runtime roles without merging the two sets |
| `docs/02-templates/` | 20 | Fill-in templates for SRS, SAD, ADR, test plans, guides, registers, and related deliverables | Templates govern the G-STANDARDS pass (13 register rows) and trace format | Adapt: Phase 01 and later phase owners add pack S1 YAML headers to new documents and keep template IDs stable |
| `docs/03-prompts/` | 4 | Prompt phrase library indexed by role, document, and MCP or skill | G-PHRASE PASS: canonical 68, indexes 68/68, no duplicated blocks | Archive-keep: keep the phrase library; the pack prompts govern phase execution and do not replace phrases silently |
| `docs/04-agents-mcp-skills/` | 4 | Orchestration, MCP map, skill map, and verification gates G-LINK to G-PDF | G-LINK, G-TRACE, G-ID-COVER, G-PHRASE, G-STANDARDS, G-MOCKUP, and G-PDF pass inside `check_docs.py`; G-PROSE stays manual | Adopt: keep these gates for the existing corpus and apply pack quality gates to new pack documents (see the production plan) |
| `docs/tools/check_docs.py` | 0 (1 script) | Gate checker over `docs/` | Prints OVERALL PASS at baseline commit (Section 4) | Adopt: rerun after every phase that touches `docs/`; extend scope only through its owning change |

### 2.2 LockSys project area: `docs/05-projects/locksys/` (65 files)

Entry file: [docs/05-projects/locksys/README.md](../05-projects/locksys/README.md). The README states that every module claim stays Proposed until legacy code archive evidence or an approved decision raises it, and it restates 15 modules covering FR-001 to FR-090.

| Subarea | Count | Purpose | Status and evidence | Pack disposition |
|---|---:|---|---|---|
| `00-governance/` | 6 | Project charter, glossary, project plan files, references, and the canonical decision log at [decision-log.md](../05-projects/locksys/00-governance/decision-log.md) | Decision log seeds entries from design spec Section 16 and freezes past entries; entries carry maker and status | Adopt: treat this log as canonical. Phase 00 must not duplicate it at `docs/00-governance/decision-log.md`; the coordinator links to it and proposes updates through its entry format |
| `01-requirements/` | 4 | SRS (90 FRs, 39 NFR rows with NFR-016 duplicated in source), PRD, 91 use cases index, traceability matrix | SRS scope excludes native mobile v1 and on-premise deployment and marks the deployment exclusion Contradictory under C-06 | Adapt: Phase 04 reissues pack requirements from this substance; preserve FR and NFR IDs and keep counts reconciled against C-02 and C-04 |
| `02-planning/` | 4 | Roadmap, epics, release plan, and risk register at [risk-register.md](../05-projects/locksys/02-planning/risk-register.md) | Risk register follows ISO/IEC/IEEE 16085 and records Unknown appetite and review dates | Adapt: keep this register as the working risk source; Phase 01 decides whether the pack governance path links to it or adopts it |
| `03-architecture/` | 4 | SAD, data model, security plan, and ADR index listing ADR-001 to ADR-015 | ADR index marks every ADR Proposed (source: Accepted) and states that no approval record evidences Accepted status | Adapt: Phase 06 converts index entries into per-decision ADR files with options and consequences; preserve ADR-001 to ADR-015 IDs |
| `04-design/` | 3 | Design tokens, screens reference for frames M1 to M12, UX flows | Frames feed the G-MOCKUP gate (12 PNGs m01 to m12) | Adapt: Phase 05 maps these frames and tokens into the pack design system and records the M3 and Fluent 2 decision |
| `05-development/` | 2 | API contracts and module guides | Contract claims stay Proposed while no code baseline exists | Adapt: Phase 07 and Phase 09 verify or replace each contract against repository evidence |
| `06-verification/` | 2 | Test strategy and test plans | Strategy text exists; no executed test result supports Tested status | Adapt: Phase 12 keeps the strategy, adds execution evidence rules, and states results only from cited runs |
| `07-release/` | 2 | Release notes and release plan | Release claims stay Proposed | Adapt: Phase 14 aligns release procedure and rollback rules to approved scope |
| `08-operations/` | 2 | Runbook and support process | Runbook detail supports the Operations gate mapping in `docs/04-agents-mcp-skills/verification-gates.md` and stays Proposed | Adapt: Phase 13 expands runbooks per critical failure and tests restore paths on paper first |
| `09-user/` | 2 | Tenant admin guide and user guide | Guides cover two audiences only | Adapt: Phase 14 extends role guides and labels proposed features clearly |
| `10-maintenance/` | 5 | Contradiction log C-01 to C-71, known gaps, maintenance plan, requirement inventory, source freeze manifest | Contradiction log holds 71 rows; G-ID-COVER passes with 128 inventory IDs covered | Adopt: keep C-01 to C-71 as the contradiction source. Later phases append resolutions with evidence and never delete losing positions |
| `11-end-to-end-system-design/` | 13 | Numbered design set 01 to 12 plus README, covering discovery, web, mobile customer, mobile courier, kiosk, CLI, API and device, end-to-end architecture, security, and verification | Mobile customer and courier design files exist as design substance, while the SRS excludes native mobile v1 (see GAP-01) | Adapt: Phase 05 and Phase 07 reconcile each surface file against the approved v1 channel decision |
| `modules/` | 15 | One file per module, FR-001 to FR-090, each Proposed with dated legacy code archive evidence paths | Module table in the LockSys README lists all 15 modules and their FR ranges | Adapt: Phase 00 module inventory (owned outside this audit) and Phase 03 domain work reuse these files; keep the 15 module names distinct from business verticals and slices |
| `README.md` | 1 | Project reading order and module status table | Proposed module claims throughout | Adopt: keep as the project entry point; add pack phase links only after Phase 01 assigns them |

### 2.3 Visual, PDF, planning, and pack areas

| Path | Tracked content | Purpose | Status and evidence | Pack disposition |
|---|---|---|---|---|
| `docs/mockup/` | 1 README/guide plus 22 PNG frames on disk, Figma-style sources under `source/`, two builder scripts, and two PDFs in the tracked tree | Screen exports m01 to m12 plus surface frames a1 to a4, c1, s1 (connected, offline, overdue), and w1 to w2 | `check_docs.py` G-MOCKUP PASS counts the 12 m-frames and the vector PDF; the wider 22-frame set exceeds that gate count | Adapt: Phase 05 adopts the editable source frames, reconciles the 12-frame gate against the 22-frame set, and records OpenPencil provenance per frame |
| `docs/pdf/` | 1 README, `build_pdf.py`, and `LockSys-Communication-Pack.pdf` (tracked) | Team PDF pack build and check | `check_docs.py` G-PDF PASS reports `images=12` at baseline; the standalone `build_pdf.py --check` run in this audit does not reproduce a PASS (Section 4) | Adapt: Phase 05 and Phase 15 fix the check environment, then adopt the pack build as the PDF evidence path |
| `docs/superpowers/` | 2 (`specs/` design spec and `plans/` framework plan, both 2026-12-15) | Records framework approach decisions and the build plan | Decision log cites design spec Section 16 as the decision source | Archive-keep: keep as decision provenance; route new decisions into the canonical decision log |
| `LockSys-OpenCode-Prompt-Pack-v1.0.0/` | Untracked prompt pack: `docs/ai/locksys/context/`, `prompts/PHASE-00` to `PHASE-15`, guide prompts, and `.opencode/agents/` a00 to a19 plus a `locksys-phase` command | Governs the new phase program; defines phases, specialists, quality gates, and handoff rules | The repository root holds no `.opencode/` directory, so pack agents are not installed in this working tree (see GAP-08) | Adapt: install through the pack README steps before Phase 01, or record sequential fallback with `Not performed` marks per the master orchestrator |
| `docs/_discovery/` | Absent before Phase 00 | Phase 00 evidence outputs land here | This audit creates the directory with this file | Adopt: Phase 00 owns these files; later phases cite them and never overwrite their evidence inline |
| `docs/00-governance/` and `_handoffs/` | Absent before Phase 00 | Pack governance registers and phase handoffs land here | Phase 00 prompt assigns assumptions and risks registers here and the handoff under `_handoffs/` | Supersede-propose: Phase 01 proposes the canonical mapping to existing LockSys governance files so the program keeps one source per register |

Untracked evidence trees `frozen archive` and `legacy code trees` exist in the working tree and carry zero tracked files. The existing framework treats `frozen archive` as the frozen source baseline and legacy code archive snapshots as dated implementation evidence. This audit records their presence only; the Phase 00 repository and implementation evidence inventories (owned outside this audit) must classify every legacy code archive claim before any later phase raises a status.

## 3. Registers the program must not duplicate

| Register | Canonical path | Rule for pack phases |
|---|---|---|
| Decision log | `docs/05-projects/locksys/00-governance/decision-log.md` | Link to this log. Append entries in its format. Do not create `docs/00-governance/decision-log.md` |
| Risk register | `docs/05-projects/locksys/02-planning/risk-register.md` | Adopt or link. Phase 01 records the decision that settles the pack path expectation |
| Contradiction log | `docs/05-projects/locksys/10-maintenance/contradiction-log.md` (C-01 to C-71) | Append resolutions with evidence. Keep both positions until a resolver records the outcome |
| Standards register | `docs/00-framework/standards-register.md` (13 rows) | Extend only with publisher-verified rows; see GAP-06 for unregistered pack candidates |

## 4. Link and gate health evidence

The auditor reran both commands at commit `1204dff` on 2026-12-15.

`python3 docs/tools/check_docs.py` printed:

```text
G-LINK: PASS (1350 links checked)
G-PHRASE: PASS (canonical=68 indexes=68/68 roles=18 roles>=3=18 dup_blocks=False)
G-ID-COVER: PASS (128 IDs in inventory, missing=[])
G-STANDARDS: PASS (13 register rows with URL+date)
G-TRACE: PASS (90 rows sampled all, fails=[])
G-PROSE: SKIP (manual stop-slop pass, recorded in plan Verification record)
G-MOCKUP: PASS (pngs=12 vector_pdf=yes)
G-PDF: PASS (size=1970153 images=12)
OVERALL: PASS (G-PROSE manual)
```

The auditor ran `python3 docs/pdf/build_pdf.py --check` in the same environment and that run failed before printing page or image counts because the `pypdf` module is absent. The auditor therefore treats the earlier controller-reported result (80 pages, `images=22`) as not reproduced in this session and opens GAP-27. The `check_docs.py` G-PDF line passes on file presence and the 12-image mockup count; it does not replace the standalone pack check.

Scope note for G-LINK: `check_docs.py` scans every Markdown file under `docs/` recursively, so files in `docs/_discovery/` enter the scan on the next run. The 1350-link count above predates this file. The auditor reruns the checker after writing the three Phase 00 files and reports the new count in the return message; the rerun result, not the baseline count, governs acceptance.

## 5. Metadata and front-matter observation

Existing tracked documents predate the pack S1 YAML format in `DOCUMENTATION_QUALITY_GATES.md` Section 1. They open with a heading and carry status, governing standard, owner role, and reviewer lines in prose, per `docs/00-framework/document-control.md` (title, status, owner role, date, governing standard, plus a change-log table).

Examples the auditor verified:

- `docs/05-projects/locksys/01-requirements/srs.md` opens with governing standard, owner role, reviewers, and requirement baseline lines.
- `docs/00-framework/standards-register.md` opens with status and citation rule lines.
- `docs/05-projects/locksys/02-planning/risk-register.md` opens with governing standard, owner role, and reviewers lines.

No sampled existing document carries YAML front matter with `id`, `owner` A-role, and `source_baseline` fields. Phase 00 follows S1 for new pack documents only. This audit does not rewrite existing documents to add YAML headers; later phase owners add headers when they revise their files, one writer per file.

## 6. Subarea counts check

The auditor confirms the tracked total of 121 Markdown files: `docs/00-framework` 4, `docs/01-roles` 19, `docs/02-templates` 20, `docs/03-prompts` 4, `docs/04-agents-mcp-skills` 4, `docs/05-projects/locksys` 65, `docs/mockup` 1, `docs/pdf` 1, `docs/superpowers` 2, and `docs/README.md` 1. The LockSys subcounts sum to 65: governance 6, requirements 4, planning 4, architecture 4, design 3, development 2, verification 2, release 2, operations 2, user 2, maintenance 5, end-to-end design 13, modules 15, and README 1.

## 7. Sources read for this audit

- [Phase 00 prompt](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/prompts/PHASE-00-REPOSITORY-DISCOVERY.md)
- [Master orchestrator](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/prompts/MASTER_ORCHESTRATOR.md)
- [Pack README](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/README.md), phase sequence in Section 4
- [Quality gates](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/prompts/DOCUMENTATION_QUALITY_GATES.md), S1 metadata in Section 1
- [docs/README.md](../README.md)
- [LockSys project README](../05-projects/locksys/README.md)
- [Document control](../00-framework/document-control.md) headings Naming, Versioning, Review, Approval, Change log
- [Evidence and traceability](../00-framework/evidence-and-traceability.md) headings Evidence vocabulary, Trace chain, Snapshot rule, Freeze rule, Contradiction handling
- [Verification gates](../04-agents-mcp-skills/verification-gates.md) gates G-LINK to G-PDF
- [Decision log](../05-projects/locksys/00-governance/decision-log.md) and [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md) rows C-06, C-07, C-10, C-13

## 8. Limits of this audit

This audit covers documentation inventory, reuse disposition, and gate evidence. It does not verify code, hardware, vendor, or runtime claims, and it does not assign Implemented, Tested, or Approved status to any product claim. Companion files record the gaps ([documentation-gap-analysis.md](documentation-gap-analysis.md)) and the phased closure plan ([documentation-production-plan.md](documentation-production-plan.md)).

Change log:

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 00 audit at commit 1204dff | Pending A0 review |
