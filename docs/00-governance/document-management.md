---
id: GOV-DOCMGMT
title: Document Management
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

# Document Management (GOV-DOCMGMT)

Owner: A18-technical-documentation-engineer. Reviewers: A0-documentation-architect and A2-standards-regulatory-researcher. Status: draft. Evidence status: Proposed. This document sets the register, ownership, status, identifier, and storage rules for the LockSys documentation program in Phases 00 to 15. The writer follows [document-control.md](../00-framework/document-control.md) for naming, versioning, review, approval, and change log practice. The writer uses [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for evidence labels and trace rules. Writers record archive provenance through one pointer to the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md) and name frozen planning archive and legacy code trees in words in the body.

## 1. Canonical paths and the document register

Phase 01 separates program governance from project governance. Program files for the prompt pack phases live in `docs/00-governance/`. Project governance files for the LockSys project live in `docs/05-projects/locksys/`. A writer keeps one canonical home per register and links to that home from each other location. A writer creates no second register for the same subject.

| Subject | Canonical home | Program pointer or companion |
|---|---|---|
| Decisions | [project decision log](../05-projects/locksys/00-governance/decision-log.md) | [decision-log.md](decision-log.md) in `docs/00-governance/` holds Phase 00 decision requests and holds zero decision entries of its own |
| Project risks | [project risk register](../05-projects/locksys/02-planning/risk-register.md), identifiers R-001 onward | [risks-register.md](risks-register.md) in `docs/00-governance/` holds program execution risks with R-P00 identifiers and links the project identifier where one exists |
| Program assumptions | [assumptions-register.md](assumptions-register.md) in `docs/00-governance/`, identifiers ASM-P00 onward | Writers link a project assumption to its project source with provenance |
| Contradictions | [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md), C identifiers | Writers cite the C identifier from the owning document and add no rival contradiction list |
| Source freeze | [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md) | Writers cite lineage and snapshot date in words and keep full archive paths in the manifest |
| Phase governance | `docs/00-governance/` files named in the [documentation production plan](../_discovery/documentation-production-plan.md) Phase 01 row | Writers link stakeholder and decision rights content to [stakeholder-governance.md](stakeholder-governance.md) and [decision-rights-and-raci.md](decision-rights-and-raci.md) |

Phase 01 entry records this disposition for GAP-11 and GAP-12 in the [gap analysis](../_discovery/documentation-gap-analysis.md). GAP-11 closes the path question for assumptions and risks through the table in this section. GAP-12 closes the path question for decisions through the pointer rule in this section. A0 records a closure note with the artifact path in each case. A writer appends the closure note to the gap row and removes no row.

## 2. Ownership

One writer owns each document. A0-documentation-architect coordinates writing, review, and phase acceptance across the program. Reviewers comment by section and send findings to the owner. Reviewers edit no shared file in the same run as the owner. The owner resolves each comment, records the disposition, and routes the revised draft back for review. A0 blocks acceptance where two writers edit one file or where a document lacks a named owner.

The production plan lists the lead writer and specialists per phase in [documentation-production-plan.md](../_discovery/documentation-production-plan.md). A0 activates specialists through role-assigned general subagents with session evidence until the installation decision lands. Section 6 of [documentation-standards.md](documentation-standards.md) states the agent rule in full.

## 3. Review cadence and phase gates

Writers review each new or revised document at the gate for the phase that produces the document. A0 runs the gate checks in [approval-and-change-control.md](approval-and-change-control.md) before A0 marks a phase handoff complete. A phase writer stops at the phase gate, writes the handoff, and starts no next phase content in the same goal run. A0 reruns a failed gate after the owner fixes the finding. A fix that touches prose reruns the prose pass. A fix that touches links, identifiers, standards citations, or PDF artifacts reruns each gate that reads the changed files.

## 4. Status model

Writers use two status fields and keep the fields apart. The document status field tracks the document life cycle. The evidence status field tracks the strength of evidence behind claims in the document.

| Document status | Meaning | Writer action |
|---|---|---|
| draft | The owner writes or revises the document and reviewers hold open comments | The owner keeps the version at 0.x and records open findings in the handoff |
| review | The owner sends a complete draft to named reviewers | Reviewers return section findings with an owner for each finding |
| Accepted | An authorised approver accepts the named version and the record names the approver, date, and scope | The owner moves the version to 1.0 and records the acceptance in the change log |

Writers set `evidence_status` from the vocabulary in [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md): Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory. Writers use the narrowest status the evidence supports and name the evidence beside the claim. Writers never collapse two statuses into one label, never upgrade a claim through repetition in a new document, and keep Contradictory claims Contradictory until resolution evidence closes the conflict. Stakeholder approval and technical review stay separate records under Section 5 of [approval-and-change-control.md](approval-and-change-control.md).

## 5. Metadata and front matter

Each substantive document starts with YAML front matter. The writer records `id`, `title`, `status`, `owner`, `reviewers`, `source_baseline` with `repository_commit`, `constitution`, and `decision_log`, plus `evidence_status`, `standards`, `created`, and `last_reviewed`. The writer uses the real current HEAD commit and real dates. The writer writes `unknown` for an unknown baseline value and guesses no path, date, or commit. A writer who revises a document updates `last_reviewed` and adds a change log row. A0 rejects a document with placeholder front matter.

## 6. Identifier scheme

Writers mint identifiers from the scheme in [documentation-production-plan.md](../_discovery/documentation-production-plan.md) Section 3 and keep existing identifiers unchanged across restatements:

| Family | Use | Rule |
|---|---|---|
| DISC | Phase 00 discovery documents | Owners mint a short suffix per document and keep the family prefix |
| GOV | Program governance documents in `docs/00-governance/` | GOV-DOCMGMT, GOV-DOCSTD, and GOV-CHG name the Phase 01 document set |
| MOD | Platform modules MOD-01 to MOD-15 | Writers cite the existing module numbering and renumber no module |
| VS | Vertical slices | Writers mint VS identifiers after Phase 03 defines the counting unit and assigns no VS number to a vertical or a module |
| FR and NFR | Functional and nonfunctional requirements | Writers keep FR-001 to FR-090 and the existing NFR rows unchanged and renumber no requirement |
| GAP | Documentation gaps GAP-01 onward | Writers record the closing artifact path beside the row and recycle no retired GAP identifier |
| DEC | Decisions and decision requests, including DEC-P00 onward | Writers record requests in the program pointer and decisions in the canonical project decision log |
| ASM | Assumptions, including ASM-P00 onward | Writers add the next free identifier and record confirmation evidence beside each status change |
| R-P00 | Program execution risks | Writers add the next free R-P00 identifier, cross-link the project risk identifier where one exists, and recycle no identifier |

A0 maintains the central identifier index from Phase 01 onward. A0 rejects a document that recycles an identifier or mints a rival prefix. Writers preserve counts in the existing corpus, including 90 FR rows and MOD-01 to MOD-15, unless a recorded ruling supersedes a count.

## 7. Storage and format

Markdown in `docs/` forms the source of truth. Writers edit the Markdown source first and rebuild each compiled artifact from that source. Typst books and PDF files form delivery artifacts. The Phase 00 book source sits in `typst/phase00/main.typ` with a compiled PDF beside the source. Writers never edit a PDF as a source document and never cite a PDF page as evidence for a claim that the Markdown source lacks. A builder run records the command, the interpreter, the date, and the result beside any artifact claim. [documentation-standards.md](documentation-standards.md) Section 5 pins the PDF and Typst build commands.

## 8. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 01 document management rules with canonical path disposition for GAP-11 and GAP-12 | Pending A0 review |
