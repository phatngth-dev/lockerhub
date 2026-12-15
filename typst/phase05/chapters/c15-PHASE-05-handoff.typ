
= LockSys Phase Handoff: Phase 05

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: HANDOFF-PHASE-05 - owner: A0-documentation-architect - status: Accepted - baseline commit: fa73ce1_]]

== 1. Executive outcome

- What was completed: Writers produced the multi-surface UX package: surface map, information architecture, role navigation and permission matrix, design system rationale, a validated 93-token dictionary, a 24-component inventory, a 57-screen inventory, five journey maps, four new native OpenPencil frames with PNG and PDF exports, a prototype board note, an accessibility review, and the export manifest.
- What was not completed: Writers built no clickable prototype (the installed CLI exposes no frame-navigation tool) and no pickup-completion or exception-detail frame. Writers claimed no WCAG test result; every accessibility row stays Not run. Sponsor approval of the channel set stays pending.
- Why: DEC-P00-01 has no sponsor decision record. The design package therefore targets the Phase 02 recommendation (responsive web/PWA for v1) and labels native forms Proposed.
- Acceptance status and evidence: Accepted under the master orchestrator completion rules. Section 10 maps the acceptance criteria. Visual exports carry OpenPencil command evidence and two rounds of visual inspection.

== 2. Repository and environment baseline

- Repository root: `/home/eltowa/Projects/phatngthdev/lockerhub`
- Branch and commit: `main` at `fa73ce1` (short form; full SHA in commit record), origin `github.com/phatngth-dev/lockerhub` (private)
- Git working-tree status: Phase 05 files untracked at handoff writing.
- Constitution path/version: frozen planning archive, path recorded in front matter.
- Decision log path/version: canonical append-only log at `docs/05-projects/locksys/00-governance/decision-log.md`; program pointer at `docs/00-governance/decision-log.md`.
- Prompt pack path/version: 1.0.0 at the resolved untracked path. DEC-P00-02 stays open; GAP-08 fallback applies.
- OpenCode version: `opencode v2.5.1`
- MCP servers and connection status: context7 and open-pencil connected in `opencode mcp list`; mockup production ran through the OpenPencil CLI 0.18.0 headless pipeline with `get_page_tree` verification.
- Design/PDF tools and versions: OpenPencil CLI 0.18.0; Typst 0.15.1; reportlab 4.5.1 and pypdf 7.4.0 under `/tmp/opencode/pdfvenv`.

== 3. Agents actually activated

Writers invoked specialists through general subagents role-assigned to pack definitions. Writers claim no native A-profile invocation.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Agent ID*], [*Invoked?*], [*Output/evidence*], [*Findings incorporated?*]), [A0-documentation-architect], [Yes, coordinator in this session], [Visual re-inspection, export manifest, this handoff, Typst build], [Yes], [A8-frontend-accessibility-architect], [Yes, sessions `ses_d86e6649effehha7ujQDMHtkfs`, `ses_d86e6649dffe1nUkcegO0hS5nc`, `ses_d86e6649bffdp214BM5vknjMbX`, `ses_d86e66496ffeqqZbj3zNNqR4Cp`, `ses_d86e66495ffe7T2XqYvhROlrda`], [UX-SURFACE, UX-IA, UX-RBAC, UX-DESIGN, UX-COMP, UX-SCREENS, UJMAP-01..05, mockup builder and frames, UX-PROTO, UX-A11YREV], [Yes], [A3-product-business-analyst], [Consulted inside screens session], [Journey and persona alignment], [Yes], [A18-technical-documentation-engineer], [Consulted inside mockup session], [Builder and board-note documentation], [Yes], [A14-qa-verification-engineer], [Consulted inside accessibility session], [Not-run checklist method], [Yes], [A19-independent-technical-auditor], [No], [Not required in Phase 05], [Not applicable])]]

== 4. Documents created or revised

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Document ID*], [*Path*], [*Owner*], [*Status*], [*Evidence status*], [*Review status*]), [UX-SURFACE], [`docs/10-ux-and-design/product-surface-map.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [UX-IA], [`docs/10-ux-and-design/information-architecture.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [UX-RBAC], [`docs/10-ux-and-design/role-navigation-permission-matrix.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [UX-DESIGN], [`docs/10-ux-and-design/design-system.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [UX-DESIGN-TOKENS], [`docs/10-ux-and-design/design-tokens.json`], [A8], [draft], [proposed], [JSON validated by coordinator], [UX-COMP], [`docs/10-ux-and-design/component-inventory.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [UX-SCREENS], [`docs/10-ux-and-design/screen-inventory.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [UJMAP-01..05], [`docs/10-ux-and-design/journeys/` (5 files)], [A8], [draft], [proposed], [A0 review 2026-12-15], [UX-PROTO], [`docs/10-ux-and-design/prototypes/README-boards.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [UX-A11YREV], [`docs/10-ux-and-design/accessibility-review.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [VIS-MANIFEST], [`docs/17-visual-delivery/export-manifest.md`], [A18], [draft], [verified], [A0 author], [HANDOFF-PHASE-05], [`_handoffs/PHASE-05-handoff.md`], [A0], [Accepted], [verified], [This file])]]

Visual artifacts: four `.fig` sources under `docs/10-ux-and-design/mockups/source/`, four PNGs and five PDFs under `docs/17-visual-delivery/`, builder at `docs/10-ux-and-design/mockups/build_phase05_mockups.py`.

== 5. Evidence summary

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Claim/finding*], [*Status*], [*Evidence path/URL/symbol/test*], [*Limitation*]), [Priority screens carry IDs, roles, requirements, and states], [Proposed], [UX-SCREENS 57 priority screens; UJMAP journey maps], [Pickup completion and exception detail screens carry no frame yet], [Unlock wording follows the evidence ladder], [Proposed], [UX-DESIGN wording rules; deposit and pickup frames], [Door ladder depends on per-model device proof (AC hardware-in-loop rows)], [Design system rationale is documented], [Proposed], [UX-DESIGN; UX-DESIGN-TOKENS (93 tokens, JSON-validated)], [Generated theme values stay Assumptions (OD-02, OD-03)], [Visual exports were inspected], [Verified], [Builder round verdicts plus coordinator re-inspection; VIS-MANIFEST Section 3], [Coordinator viewed deposit, exceptions, and offline frames as rendered PNGs], [OpenPencil claims carry command evidence], [Verified], [VIS-MANIFEST Sections 1-3 (versions, commands, frame sizes, get\_page\_tree)], [No clickable prototype tool exists in CLI 0.18.0])]]

== 6. Decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Decision ID*], [*Decision*], [*Status (proposed/approved/rejected)*], [*Decision owner*], [*Evidence*]), [DEC-P00-01], [Application channel scope for v1], [Proposed; package targets recommendation (a) web/PWA], [Sponsor / product owner], [CHAN-SCOPE; UX-SURFACE], [Focus token value], [2px \#3B82F6 token against 3px \#1E3A8A frame stroke], [Proposed; developers follow token value], [A8 with A0 ruling at Phase 06], [VIS-MANIFEST Section 5], [Screen ID naming], [Inventory numbered IDs against frame-rendered descriptive IDs], [Proposed alias map in force], [A8 at Phase 06 consolidation], [VIS-MANIFEST Section 4])]]

Phase 05 recorded no approved product decision and changed no canonical log entry.

== 7. Assumptions, unknowns, contradictions, and risks

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Type*], [*Description*], [*Impact*], [*Owner*], [*Next action*], [*Due/trigger*]), [DEC-P00-01], [Unknown], [Channel set lacks a sponsor decision], [Native mockup investment stays unapproved], [Sponsor], [Decision before Phase 06 client boundaries lock], [Phase 06 entry], [OD-07 / C-71], [Unknown], [WCAG 2.2 AA candidate target pending confirmation; input-border contrast defect open], [Accessibility checks scope unsettled], [Sponsor with legal], [Confirm target edition], [Before Phase 12 accessibility tests], [OD-02 / OD-03], [Assumption], [Seed blue stands in for generated M3 and Fluent themes], [Frame colours carry no theme-file source], [A8], [Generate theme files or record stand-in ruling in Phase 06], [Phase 06], [Device proof], [Unknown], [Door ladder steps need per-model sensor evidence], [Some frames show states a commissioned unit may not prove], [A10], [Hardware-in-loop evidence per AC rows in Phase 12], [Phase 12])]]

== 8. Traceability changes and integration rulings

- Ruling 1 (screen IDs): The inventory owns SCR numbering. Frames render descriptive IDs from the builder brief. VIS-MANIFEST Section 4 maps SCR-OPS-004, SCR-OPS-006, SCR-REC-007, and SCR-OFF-012 to the four frames. Phase 06 consolidates naming.
- Ruling 2 (checker scope): G-MOCKUP counts the legacy mockup folder only. Phase 05 exports live in `docs/17-visual-delivery/` and carry inspection evidence in VIS-MANIFEST instead.
- New identifiers: SURF, IA, CMP, SCR families; UJMAP-01 to UJMAP-05. No requirement IDs minted in Phase 05.

== 9. Tool and research log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Tool/server/CLI*], [*Version/status*], [*What was used*], [*Result/source*], [*Failure or limitation*]), [OpenPencil CLI], [0.18.0], [eval clear, tool render, export PNG/PDF, get\_page\_tree via builder], [Four frames at exact sizes; merged 4-page PDF], [No prototype/navigation tool; round-1 overflow defects fixed and re-inspected], [Gate checker], [Tracked script], [`python3 docs/tools/check_docs.py`], [OVERALL PASS at integration (see commit)], [G-PROSE manual SKIP; G-MOCKUP legacy scope noted], [Typst], [0.15.1], [Phase 05 book build in `typst/phase05/`], [PDF compiled (see commit)], [design-tokens.json travels as artifact, not a chapter])]]

== 10. Quality gate results

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Gate*], [*Pass/Fail/Not run*], [*Evidence*], [*Findings and disposition*]), [Acceptance: screen IDs, roles, requirements, annotated states, handoff notes], [Pass], [UX-SCREENS; UJMAP files; UX-PROTO board notes], [Two gap screens flagged in VIS-MANIFEST], [Acceptance: design system rationale documented], [Pass], [UX-DESIGN; UX-DESIGN-TOKENS], [Theme stand-in Assumptions recorded], [Acceptance: visual exports inspected], [Pass], [Builder verdicts; coordinator re-inspection of three frames], [Round-1 defects fixed and re-verified], [Acceptance: OpenPencil claims with tool evidence], [Pass], [VIS-MANIFEST Sections 1-3], [No clickable prototype claim made], [Accessibility review (quality gates Section 7)], [Pass as design review], [UX-A11YREV checklists, all rows Not run], [No certification or test claim], [Cross-document links (Section 9)], [Pass], [`check_docs.py` OVERALL PASS at integration], [Alias map recorded in Section 8])]]

== 11. Open questions requiring stakeholder input

+ Does the sponsor approve channel option (a), or add native operator/recipient apps? Recommended default: approve (a) for v1 and revisit native after device proof exists. Consequence: OPS/REC screens stay responsive-web specifications until then.
+ Does WCAG 2.2 AA govern new checks (OD-07)? Recommended default: yes for new frames, with C-71 source ratios as provenance. Consequence: A11Y checks in Phase 12 scope to 2.2 AA.
+ Which focus outline value governs, token 2px \#3B82F6 or frame 3px \#1E3A8A? Recommended default: token value wins at implementation. Consequence: frames need a polish pass if the ruling flips.

== 12. Next-phase entry instructions

- Required inputs: this handoff; VIS-MANIFEST alias map; UX-DESIGN-TOKENS; offline and evidence-ladder wording rules.
- Required decisions: none blocking entry. DEC-P00-01 gates client-boundary lock in Phase 06 and 07.
- Documents to read: ../docs/10-ux-and-design/design-system.md, ../docs/10-ux-and-design/screen-inventory.md, ../docs/17-visual-delivery/export-manifest.md, Phase 06 prompt in the prompt pack.
- Specialist agents to activate: A5, A6, A7, A9, A10, A11, A12, A16 per the master orchestrator table.
- Known constraints: documentation-only scope; one writer per document; frames prove content and states, never product behaviour; per-model hardware proof stays Unknown.
- Explicit out-of-scope items: Phase 06 architecture ADRs, prototype click behaviour in product code, any code or configuration change.
- Acceptance criteria: Phase 06 prompt file lists its own criteria. Entry additionally requires architecture views to carry stakeholder concerns from Phase 01 and quality scenarios from NFR-CAT.
