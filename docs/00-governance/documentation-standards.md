---
id: GOV-DOCSTD
title: Documentation Standards
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A0-documentation-architect
  - A2-standards-regulatory-researcher
source_baseline:
  repository_commit: "d80e65d6ac7bef056799ab0d3c3b725b72fb624f"
  constitution: "unknown"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Documentation Standards (GOV-DOCSTD)

Owner: A18-technical-documentation-engineer. Reviewers: A0-documentation-architect and A2-standards-regulatory-researcher. Status: draft. Evidence status: Proposed. This document sets prose, citation, link, tooling, build, and agent rules for new LockSys documentation. The writer applies [document-control.md](../00-framework/document-control.md) for document structure and [document-management.md](document-management.md) for register, status, and identifier rules. Writers treat the tracked repository as the product surface. Tracked files hold documents, mockup sources, Typst sources, and PDF artifacts and hold zero product implementation evidence.

## 1. Prose rules

Writers apply the stop-slop pass to each new document and record the pass with date and file scope under gate G-PROSE in [verification-gates.md](../04-agents-mcp-skills/verification-gates.md). The pass in this repository means six practices:

1. Writers use active voice and name the actor in each instruction or claim. Writers prefer a named role such as the owner, a reviewer, or a tester over an actor-free passive clause.
2. Writers give specifics such as identifiers, dates, counts, paths, and command results in place of broad praise or broad warning.
3. Writers cut filler words and cut adverb forms that add no testable meaning.
4. Writers state each rule and claim in direct form and skip staged contrast turns that set a weak position against a strong position for effect.
5. Writers keep new prose free of em dash and en dash characters. Writers use commas, colons, full stops, or the word `to` for ranges.
6. Writers leave requirement cells and historical records untouched unless a recorded ruling supersedes the cell or the record.

## 2. Standalone documents and provenance

Writers write each product document for a reader who holds the tracked repository and holds no archive access. A reader must complete the task in the document with tracked files alone. Writers name the frozen planning archive and the legacy code trees in words and cite lineage plus snapshot date in words. Writers keep full archive paths inside the provenance homes: the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md), the requirement inventory, the anchor map, the contradiction log, and the evidence documents in `docs/_discovery/`. Outside the provenance homes, writers use a source label in words plus one provenance pointer to the freeze manifest. Writers restate legacy behaviour in LockSys terms after reading legacy code and cite the lineage and date beside the restated claim.

## 3. Standards register use

Writers cite a standard through the register in [standards-register.md](../00-framework/standards-register.md). The register holds 13 rows that the program verified against publisher pages retrieved on 2026-12-15. Each row gives a publisher URL, a retrieval date, a clause-free scope sentence, and the templates that draw on the standard. Writers cite the publisher URL and retrieval date beside each standards claim and state no clause number from memory. A2 owns register maintenance and edition notes. Writers name the edition a document relies on where the register records an edition mismatch.

Writers keep each standards candidate with no register row at Unknown applicability. Phase 11 owns the applicability assessment for each candidate, including jurisdiction, responsible entity, controls, and evidence needs. Presence in the [tooling and agent readiness](../_discovery/tooling-and-agent-readiness.md) reconciliation or in a constitution candidate list confers no compliance claim. Gate G-STANDARDS in [verification-gates.md](../04-agents-mcp-skills/verification-gates.md) fails a run where a cited standard lacks a register row.

## 4. Links and diagrams

Writers use relative links between tracked documents. The checker gate G-LINK in `python3 docs/tools/check_docs.py` verifies each relative link resolves on disk. Writers run the checker after a batch lands and fix each broken link in the owning file. A writer who links a sibling file in an active phase batch records a transient broken link in the phase report until the sibling file lands, and reruns the checker at integration.

Writers keep diagram content in text, tables, or code blocks pasted from the documentation source. The Phase 00 tooling record shows no Mermaid renderer on PATH in this environment. Writers claim a rendered diagram image after a render command produces the image and a reviewer inspects the output. Writers give each important table a source, status, and owner column or a source line under the table.

## 5. Tool, MCP, and build rules

Writers resolve a library identifier through Context7 before each library query and record the library identifier and the query beside each claim that relies on the result. Writers verify version-sensitive claims at the official publisher or vendor source and record the source URL and retrieval date. Writers use the Firecrawl CLI for web research in this checkout and treat a Firecrawl authentication error or a credit error as a stop condition for that call. Writers use the OpenPencil CLI in headless mode on saved `.fig` files for mockup inspection and rebuilds and claim desktop document work after a desktop session produces the work. Writers invent no tool output, agent invocation, test result, approval, or export.

Writers run the gate checker with `python3 docs/tools/check_docs.py` before each commit claim. Writers run the PDF pack check through the pinned venv interpreter:

```text
/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check
```

The pinned invocation must print PASS with page and image counts. System python lacks reportlab and pypdf in this environment, so a system python run proves a missing dependency and proves no PDF defect. Phase 01 records the pinned invocation as the GAP-27 repair in the [gap analysis](../_discovery/documentation-gap-analysis.md). Writers cite both scopes where counts differ: the framework G-PDF gate counts 12 mockup PNG frames, and the builder check counts 22 embedded frames in the communication pack. Writers rebuild the Phase 00 Typst book from `typst/phase00/convert_phase00.py` and `typst/phase00/main.typ` and treat the compiled PDF as a delivery artifact under [document-management.md](document-management.md) Section 7.

## 6. Agent availability

The prompt pack ships A-profile definitions and the repository root holds no installed pack agents. Writers use role-assigned general subagents for A-profile work and record the session evidence for each invocation. Writers list an agent as invoked after observed execution with output in hand and list no agent from a plan, a prompt, or a staffing table. GAP-08 fallback status stays in force as a permanent rule until DEC-P00-02 lands in the canonical decision log through the pointer at [decision-log.md](decision-log.md) in this folder. A0 owns exception wording for missing specialist coverage under [approval-and-change-control.md](approval-and-change-control.md) Section 6.

## 7. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 01 documentation standards with GAP-08 and GAP-27 rules | Pending A0 review |
