# Orchestration: agents, phases, batches, and commits

This document assigns each phase to an agent type. It states the parallel batching rules, the main session integration duties, and the ledger and commit rules. The main session owns standards claims, evidence status calls, shared files, and final gate runs. Subagents draft batches, return path citations, and propose shared-file rows. The main session accepts, returns, or integrates each batch.

## Phase to agent assignment

| Phase | Work | Agent assignment | Main session duties |
|---|---|---|---|
| 0. Recon and source freeze | Catalog legacy locker code trees and frozen sources per module. Record the freeze manifest with paths, sizes, dates, and SHA-256 hashes for key spec files. | `explore` agents run recon over legacy code and frozen sources only. Each explore agent returns path and line citations and keeps bulk reads out of the main context. | The main session scopes recon to locker-relevant trees, excludes `Leave/`, `.vs/`, `bin/`, `obj/`, and `.git/`, writes `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`, and labels each legacy code claim with lineage and snapshot date. |
| 1. Framework core | Write `docs/README.md`, the four `00-framework/` files, the role guides in `01-roles/`, and the templates in `02-templates/`. | `general` agents draft role guide batches and template batches in parallel. | The main session owns the standards register, checks every standards claim against a live official source, integrates shared indexes, and runs link checks after each batch. |
| 2. Prompts and orchestration | Write the phrase library in `03-prompts/` and the four files in this folder. | `general` agents draft prompt groups and section batches in parallel. | The main session owns the canonical phrase file, the index tables, and the gate definitions. It counts unique phrase IDs and rejects duplicated block text in indexes. |
| 3. LockSys full replacement | Restate platform documents in folders `00` to `10` and one full replacement file per module for all 15 modules. Build the traceability matrix and the contradiction log. | `explore` agents gather per-module evidence from frozen sources and legacy code. `general` agents draft module batches and platform document batches in parallel. | The main session makes every evidence status call, preserves both positions for unresolved conflict as Contradictory, owns the traceability matrix and contradiction log, and applies the frozen source precedence rules per topic. |
| 4. Mockups | Build the 12 mandatory frames in OpenPencil and export PNG proof per frame and one vector PDF. | `general` agents draft frame specifications and token notes in batches. The main session runs the OpenPencil sequence. | The main session serializes all rendering in one shared document, runs `list_documents` first, runs `get_authoring_reference` before the first render, exports every frame, and records the document name, document ID, page names, and export dates in `docs/mockup/README.md`. |
| 5. PDF pack | Write the narrative pack sections, pin the PDF toolchain, commit `docs/pdf/build_pdf.py`, and build `docs/pdf/LockSys-Communication-Pack.pdf`. | `general` agents draft pack sections in parallel. | The main session owns the toolchain pin, runs the build in an isolated environment, reads the script check output, and fixes failures before any completion claim. |
| 6. Verification | Run link checks, traceability spot checks, requirement ID coverage, standards citation checks, the stop-slop pass, mockup checks, and PDF checks. | `explore` agents spot-check traceability rows. `general` agents fix returned findings in disjoint batches. | The main session runs every gate in `verification-gates.md`, records output per gate, and blocks the completion claim until every gate that the phase owns passes. |

## Parallel batching rules

- Split parallel work by disjoint directories only. Assign one subagent to one directory slice per batch: one role guide batch, one template group, one module group, one prompt group, or one pack section group.
- Assign exactly one writer per file. No two subagents edit the same file in one batch. No subagent edits a directory that another active subagent edits.
- Keep shared files in the main session only. The main session alone edits the standards register, the phrase indexes, the traceability matrix, the contradiction log, `docs/mockup/README.md`, and the local ledger. Subagents return proposed rows to the main session instead of editing shared files.
- Keep OpenPencil rendering serial. All frames share one document, so the main session renders and exports frames in sequence after subagents return frame specifications.
- Integrate after each batch. The main session checks citations, evidence status, and internal links before it launches a dependent batch.
- Respect phase dependencies. Phase 3 depends on Phase 0. Phase 4 needs architecture and UX decisions from Phase 3. Phase 5 needs Phase 4 images. Phase 6 needs every earlier phase output.
- Return findings, not silence. A subagent that finds a conflict, a missing source, or an unverifiable claim reports the path, the conflicting paths, and the proposed status to the main session.

## Main session integration duties

- The main session reviews every batch return. It confirms each cited path exists, each line citation supports the claim, and each evidence status matches its source: Legacy code supports Implemented at its snapshot date, frozen source specs support Proposed, and unresolved conflict stays Contradictory.
- The main session owns standards claims. It cites only live official publisher pages, official tables of contents, or official previews recorded in `docs/00-framework/standards-register.md`, and it rejects clause numbers that lack an official cited claim.
- The main session owns library and tool facts. It routes .NET, MQTT, and PDF toolchain claims through Context7 and routes standards, market, and upstream issue claims through Firecrawl, per `mcp-map.md`.
- The main session merges shared indexes and logs, deduplicates phrase IDs, and records unresolved contradictions with both positions preserved.
- The main session runs the verification gates, records the output, and returns failed batches to the owning agent type for a fix in the same phase.

## Ledger and commit rules

- The main session updates the local ledger after each phase. The ledger records the phase number, files changed, evidence sources used, gate results, unresolved contradictions, and the phase commit hash once the main session creates it.
- Commit once per completed phase. The main session commits a phase only after it records pass results for the gates that phase owns.
- Stage explicit `docs/` paths only. Run `git status` before each commit and exclude every path outside `docs/`.
- Never commit `.superpowers/`, `.firecrawl/`, or either frozen archive tree. Briefs, reports, and the ledger stay local under `.superpowers/`. Source trees stay read-only inputs. New work lands in `docs/`.
- Fix a failed gate inside its owning phase before the commit. Do not commit a partial batch as done work.
- Name the phase in the commit message and list the gate results or the verification record location in the commit body.
