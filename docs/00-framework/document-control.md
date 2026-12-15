# Document Control

Governing standard: ISO/IEC/IEEE 15289 for documentation processes and products (document types, naming, review, and approval records). See [standards-register.md](standards-register.md) for the publisher URL, retrieval date, and edition note. Teams claim no clause numbers from memory.

## Naming

Teams name files with lowercase words separated by hyphens and keep folder numbers as prefixes (`00-framework/`, `01-roles/`, and so on). Teams name templates by document type (`srs.md`, `test-plan.md`, `user-guide.md`). Teams keep requirement, story, ADR, and template IDs unchanged across restatements so traces survive. Teams never rename a frozen source file; teams quote the frozen path.

## Versioning

Each document carries a header block with title, status from the evidence vocabulary (see [evidence-and-traceability.md](evidence-and-traceability.md)), owner role, date, and governing standard. Teams start drafts at version 0.1. Teams move a document to 1.0 on first approval. Teams increment the major version for scope or structure changes and the minor version for corrections that keep the approved scope. Teams record every version in the change log.

## Review

One role owns each document. Reviewers advise and comment by section. The owner resolves comments, records unresolved conflicts as Contradictory, and routes the revised draft back to reviewers. Teams keep review records with the `meeting-record.md` template where a meeting produces the review, or in the change log where the owner records the review outcome directly.

## Approval

The sponsor approves. The owner records the approver name, approval date, and approval scope in the header block and the change log. Teams mark a document Approved only with that record. An approval covers the version named in the record; editors re-submit changed documents for approval.

## Change log

Teams append one row per change to a change log table at the end of each controlled document:

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|

Teams route changes to frozen sources through the `change-request.md` template and update `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` as the freeze rule requires (see [evidence-and-traceability.md](evidence-and-traceability.md)). Teams log contradictions in the contradiction log and link the log entry ID from the change row.

## Document types and governing standards

Teams follow one governing standard per document type (see the overlap rules in [standards-register.md](standards-register.md)):

- Requirements documents follow ISO/IEC/IEEE 29148.
- Test documents follow the ISO/IEC/IEEE 29119 series.
- User and admin guides follow ISO/IEC/IEEE 26514.
- Document management itself follows ISO/IEC/IEEE 15289.

## Header regimes (Phase 15 integration)

Writers use two header regimes. Phase deliverable folders carry YAML front matter and pass gate G-FRONTMATTER in `docs/tools/check_docs.py`. Restated project documents, role guides, templates, and framework pages carry body headers (title, status line, owner role in prose) under an exemption register held here: body-header documents name owner and status in the opening lines and editors add YAML headers only on substantive rewrite. The gate counts YAML-regime files and fails on any missing header inside YAML-regime folders.
