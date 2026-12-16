# Decision Log: LockSys

Writers append entries here and never rewrite or delete past entries. Writers supersede an entry with a new entry that references the old one. Each entry states the decision, the rationale, the maker, and any superseded entry. Writers seed this log with the decisions recorded in design spec Section 16 (`docs/superpowers/specs/2026-12-15-multi-role-documentation-framework-design.md`) and then restate the earlier BMAD decisions as historical context.

## Entry format

### YYYY-MM-DD: Short title
- Decision: what writers decided.
- Rationale: why; writers name alternatives considered.
- Made by: owner, maker role, or workflow.
- Supersedes: link to a prior entry, if any.
- Status: evidence status of the entry.

## 2026-12-15 decisions

### 2026-12-15: Exhaustive office and kiosk module design, 36 frame pack
- Decision: Writers exhaust office web and kiosk design by module. Office design now specifies MOD-01 to MOD-15 functionality, page decomposition, later screens, and FR mapping. Kiosk design now specifies module relevance, session lifecycle, service flows, device signals, failure branches, and vendor evidence. The rendered frame pack grows from 24 to 36 frames with p24 to p35 for sign-in, kiosk attract and credentials, parcel and asset flows, evidence and keys, attendant recovery, and office parcels, tenant configuration, notifications, pricing, rental, revenue, and reports. Canonical SCR IDs and requirement counts stay unchanged.
- Rationale: The owner directed more detailed office and kiosk design with full module screens, pages, and packages after the screen row summaries proved insufficient. One module package per function stops designers from inventing pages during build.
- Made by: project owner direction, recorded by the Technical Writer and UI Designer.
- Supersedes: the superseded count note in the builder check settlements entry for frame inventory only. Requirement, module, and prompt counts stay unchanged.
- Status: Proposed (design package). No sponsor approval, built interface, hardware validation, or accessibility compliance claim follows.

### 2026-12-15: Material 3 across LockSys interactive surfaces
- Decision: Writers use Material Design 3 on every LockSys interactive surface: adaptive on office web and API documentation, large-screen on kiosk, and phone on operator and recipient. CLI output keeps terminal conventions. The design pack, screen details, mockup source modules, and end-to-end design documents follow this single mapping.
- Rationale: The owner directed Material 3 for office web, kiosk, and the remaining interactive surfaces after the rebuilt pack split those surfaces across two dialects. One system gives every surface one token vocabulary, one component set, one shape and elevation rule, and one accessibility floor.
- Made by: project owner direction, recorded by the Technical Writer and UI Designer.
- Supersedes: the earlier mixed-dialect design mapping in design/README.md and the end-to-end design set.
- Status: Proposed (design direction). No sponsor approval or built interface claim follows.

### 2026-12-15: Framework approach A
- Decision: Writers build the reusable documentation framework first and instantiate LockSys second (Approach A). Writers rejected Approach B (one project first) and Approach C (generation system only).
- Rationale: The owner wants a repeatable way to create complete projects from old material, not a one-off LockSys rewrite. Design spec Section 4 records the trade-offs.
- Made by: project owner, recorded in design spec Section 16.
- Supersedes: none.
- Status: Approved (recorded in the design spec).

### 2026-12-15: LockSys full platform as the example project
- Decision: Writers instantiate the framework as the full LockSys smart-locker platform with all 15 modules. Writers rejected a LockerHub-core-only scope and a framework-only scope.
- Rationale: The owner picked the full platform so the example set covers the complete frozen archive catalog. Design spec Sections 1, 2, and 10 state the scope.
- Made by: project owner, recorded in design spec Section 16.
- Supersedes: none.
- Status: Approved (recorded in the design spec).

### 2026-12-15: Full standards alignment with one team PDF pack
- Decision: Writers align documents to the full standards map in design spec Section 5 and ship one team communication PDF. Writers rejected lightweight standards alignment and a two-PDF split.
- Rationale: The owner picked full alignment with a single pack for the team. Design spec Section 5 and Section 11 state the map and the pack contents.
- Made by: project owner, recorded in design spec Section 16.
- Supersedes: none.
- Status: Approved (recorded in the design spec).

### 2026-12-15: Full replacement LockSys documents
- Decision: Writers restate complete requirement, design, and test content in `docs/05-projects/locksys/` and freeze `frozen archive` as the archive source. Writers rejected synthesis plus citations and link-and-index only.
- Rationale: The owner picked full replacement so readers get the substance without opening `frozen archive`, with drift controlled by the freeze manifest, per-item source traces, and the contradiction log. Design spec Sections 2, 3, 10, 13, and 14 record the decision and the drift risk.
- Made by: project owner, recorded in design spec Section 16.
- Supersedes: none.
- Status: Approved (recorded in the design spec).

### 2026-12-15: Builder check settlements
- Decision: The builder check settled seven calls and wrote them into design spec Sections 3, 5, 8, 10, and 11: the legacy code archive snapshot rule, the frozen archive precedence table, the standards source rules, canonical prompt copy and counting, the 12-frame mockup inventory, reconciliation of the standards list with the frozen archive references file, and OpenPencil source handling. Superseded count note: the mockup inventory now carries 24 frames; update this settlement count at the next decision-log append without rewriting this entry.
- Rationale: The builder recorded each call in the design so later tasks apply one rule set. Design spec Section 16 lists the seven settlements.
- Made by: builder check, recorded in design spec Section 16.
- Supersedes: none.
- Status: Approved (recorded in the design spec).

### 2026-12-15: Standards editions and citation discipline
- Decision: Writers cite official publisher pages, official tables of contents, and official previews retrieved live for every standards claim. Writers state clause numbers only where a cited official page states them. Writers re-verify edition and currency claims against the publisher and record retrieval dates in the standards register.
- Rationale: Standards texts stay paywalled, and memory-based clause numbers would misstate the governing texts. Design spec Sections 3 and 5 state the source rules, and the v2 references file requires edition re-verification before any assertion. Writers treat secondary summaries as flagged secondary sources.
- Made by: builder check settlement recorded in design spec Section 16, applied through the standards source rules in design spec Sections 3 and 5.
- Supersedes: none.
- Status: Approved (recorded in the design spec).

### 2026-12-15: Firecrawl CLI and stop-slop tooling in the build
- Decision: Writers installed and verified Firecrawl CLI 1.30.0 and the stop-slop skill in the same session. Firecrawl supports standards research. Stop-slop supports the final prose pass.
- Rationale: Design spec Section 9 assigns Firecrawl to standards and market lookup and stop-slop to the final prose pass.
- Made by: builder, recorded in design spec Section 16.
- Supersedes: none.
- Status: Approved (recorded in the design spec).

## Restated BMAD decisions (historical context)

Writers restate the entries below from `BMAD decision log (frozen archive)` so readers trace the earlier planning choices. Writers mark each entry Proposed as a planning record. The entries approve no implementation.

### 2026-08-29: Track selected, enterprise
- Decision: The project initialized on the enterprise track.
- Rationale: The source cites 544 or more vertical slices across 15 modules, multiple compliance regimes, and cross-team coordination. Writers log the slice figure under contradiction C-10 because no catalog supports the count.
- Made by: bmad-init, per the source decision log.
- Supersedes: none.
- Status: Proposed (restated planning record).

### 2026-08-29: BMAD workflow complete
- Decision: The BMAD workflow completed all eight phases and produced the planning corpus: project context, decision log, brainstorming report, research report, PRFAQ, product brief, SPEC, PRD, architecture with 15 ADRs, DESIGN, EXPERIENCE, epics, story files, sprint status, parallelization plan, and handoff manifest.
- Rationale: The source log states that full planning artifacts support the later build steps. The source log states 87 story files. File catalogs count 91 story files. Writers log the count conflict under contradiction C-02.
- Made by: bmad workflow skills, per the source decision log.
- Supersedes: none.
- Status: Proposed (restated planning record).

## Traceability and status note

Writers trace the 2026-12-15 entries to design spec Section 16 and the BMAD entries to `BMAD decision log (frozen archive)`. Writers append new entries at the top of the dated list in each change.
