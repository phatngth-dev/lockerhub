
= LockSys Phase Handoff: Phase 04

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: HANDOFF-PHASE-04 - owner: A0-documentation-architect - status: Accepted - baseline commit: eb3634b0407fa0130c44d4e6c085a266e0733d8b_]]

== 1. Executive outcome

- What was completed: Writers turned Phase 02 needs and Phase 03 domain rules into a traceable requirements set. Writers adopted the existing FR-001 to FR-090 baseline and existing NFR set by reference, added twenty-two gap requirements (FR-091 to FR-112), thirty-two stakeholder requirements, fourteen system requirements, measurable candidate NFRs, twenty-two interface and seventeen device requirements, security/privacy/safety/accessibility requirements, forty-one acceptance criteria, a bidirectional traceability matrix, and a seeded change log.
- What was not completed: Writers approved no requirement and set no target as achieved. Every numeric target stays Proposed or Unknown. Sponsor approval stays unrecorded.
- Why: No approval record, test environment, or hardware evidence exists in the tracked tree. Targets such as 200 ms validation, 99.9 percent availability, and sub-5 ms RLS overhead stay source-stated proposals with measurement boundaries defined and evidence methods named.
- Acceptance status and evidence: Accepted under the master orchestrator completion rules. Section 10 maps the acceptance criteria to deliverables. The gate checker passes over the enlarged corpus.

== 2. Repository and environment baseline

- Repository root: `/home/eltowa/Projects/phatngthdev/lockerhub`
- Branch and commit: `main` at `eb3634b0407fa0130c44d4e6c085a266e0733d8b`, origin `github.com/phatngth-dev/lockerhub` (private)
- Git working-tree status: Phase 04 files untracked at handoff writing; coordinator ID-format unification applied (Section 8). The server restarted mid-phase; four specialist sessions reported before or after the restart, and the coordinator verified the remaining landed files directly (Section 3).
- Constitution path/version: frozen planning archive, path recorded in front matter.
- Decision log path/version: canonical append-only log at `docs/05-projects/locksys/00-governance/decision-log.md`; program pointer at `docs/00-governance/decision-log.md`.
- Prompt pack path/version: 1.0.0 at the resolved untracked path. DEC-P00-02 stays open; GAP-08 fallback applies.
- OpenCode version: `opencode v2.5.1`
- MCP servers and connection status: context7 and open-pencil connected; Firecrawl through CLI 1.30.0. Phase 04 reused earlier MCP-verified claims (runtime lifecycle, WCAG 2.2, MQTT 5.0, PostgreSQL RLS) and added no new external claim.
- Design/PDF tools and versions: OpenPencil CLI 0.18.0 headless; Typst 0.15.1; reportlab 4.5.1 and pypdf 7.4.0 under `/tmp/opencode/pdfvenv`.

== 3. Agents actually activated

Writers invoked specialists through general subagents role-assigned to pack definitions. Writers claim no native A-profile invocation.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Agent ID*], [*Invoked?*], [*Output/evidence*], [*Findings incorporated?*]), [A0-documentation-architect], [Yes, coordinator in this session], [ID unification, verification, this handoff, Typst build], [Yes], [A4-requirements-engineer], [Yes, sessions `ses_d86ecd3ddffeg121PM5q4rQEGN` (with A6), `ses_d86ecd3f7ffeDY4dQb35RN92aT` (with A3, A5); plan/trace session files landed, report lost in server restart, coordinator verified from disk], [FR-CAT, SR-CAT, SYS-CAT, REQ-MGMT, REQ-CHGLOG, REQ-TRACE], [Yes], [A15-performance-sre-engineer], [Session files landed (nfr report lost in server restart); coordinator verified counts and checker state from disk], [NFR-CAT], [Yes], [A11-messaging-integration-architect], [Yes, session `ses_d86ecd3c5ffez3Grv868dFZAxs` (with A10)], [IFDEV-CAT], [Yes], [A12-security-architect], [Yes, session `ses_d86ecd3c2ffeN452iVBqD9PXbD` (with A13, A8, A14)], [SEC-CAT, AC-CAT], [Yes], [A14-qa-verification-engineer], [Consulted inside security/acceptance session], [AC-CAT verification methods, hardware-in-loop list], [Yes], [A6, A8, A9, A10, A13, A3, A5], [Consulted inside the sessions above], [Domain, accessibility, data, device, privacy, needs, system inputs], [Yes], [A19-independent-technical-auditor], [No], [Not required in Phase 04], [Not applicable])]]

== 4. Documents created or revised

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Document ID*], [*Path*], [*Owner*], [*Status*], [*Evidence status*], [*Review status*]), [REQ-MGMT], [`docs/04-requirements/requirements-management-plan.md`], [A4], [draft], [proposed], [A0 disk verification post-restart], [SR-CAT], [`docs/04-requirements/stakeholder-requirements.md`], [A4], [draft], [proposed], [A0 review 2026-12-15], [SYS-CAT], [`docs/04-requirements/system-requirements.md`], [A4], [draft], [proposed], [A0 review 2026-12-15], [FR-CAT], [`docs/04-requirements/functional-requirements.md`], [A4], [draft], [proposed], [A0 review 2026-12-15], [NFR-CAT], [`docs/04-requirements/nonfunctional-requirements.md`], [A15], [draft], [proposed], [A0 disk verification post-restart], [IFDEV-CAT], [`docs/04-requirements/interface-and-device-requirements.md`], [A11], [draft], [proposed], [A0 review 2026-12-15], [SEC-CAT], [`docs/04-requirements/security-privacy-safety-accessibility-requirements.md`], [A12], [draft], [proposed], [A0 review 2026-12-15], [AC-CAT], [`docs/04-requirements/acceptance-criteria.md`], [A14], [draft], [proposed], [A0 review 2026-12-15], [REQ-TRACE], [`docs/04-requirements/requirements-traceability-matrix.md`], [A4], [draft], [proposed], [A0 disk verification post-restart], [REQ-CHGLOG], [`docs/04-requirements/requirements-change-log.md`], [A4], [draft], [proposed], [A0 disk verification post-restart], [HANDOFF-PHASE-04], [`_handoffs/PHASE-04-handoff.md`], [A0], [Accepted], [verified], [This file])]]

Writers revised no pre-existing document. The SRS baseline file stays byte-identical.

== 5. Evidence summary

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Claim/finding*], [*Status*], [*Evidence path/URL/symbol/test*], [*Limitation*]), [Baseline FR-001 to FR-090 adopted with traces], [Proposed], [FR-CAT baseline table; SRS untouched; checker G-TRACE PASS], [Approval record none; priorities carry sponsor-Unknown], [Twenty-two gap requirements cover offline, duplicate, emergency, and isolation behaviour], [Proposed], [FR-091 to FR-112 in FR-CAT], [AC pointers use family labels until Phase 12 expands row-level tests], [NFR targets carry boundaries and stay unapproved], [Proposed], [NFR-CAT target register; KPI-06 and KPI-14 definitions reused], [Benchmark environments and results Unknown], [Negative cross-tenant behaviour is required and testable], [Proposed], [SEC-CAT authorization matrix rows; AC-CAT negative-case index], [No test execution evidence exists], [Hardware-dependent criteria are flagged], [Proposed], [DEV rows and AC-CAT hardware-in-loop list], [Manufacturer evidence Unknown per model])]]

== 6. Decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Decision ID*], [*Decision*], [*Status (proposed/approved/rejected)*], [*Decision owner*], [*Evidence*]), [DEC-P00-01], [Application channel scope for v1], [Proposed; requirements written surface-neutral where pending], [Sponsor / product owner], [CHAN-SCOPE], [DEC-P00-03], [Deployment mode and runtime lifecycle], [Proposed; SYS-CAT flags mode-dependent rows], [Sponsor / product owner], [SYS-CAT FLAG rows], [Dual control], [Emergency access two-person rule scope], [Contradictory (INV-30 against EX-09)], [Information Security Lead (A12)], [SEC-CAT SAF rows])]]

Phase 04 recorded no approved requirement and changed no canonical log entry.

== 7. Assumptions, unknowns, contradictions, and risks

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Type*], [*Description*], [*Impact*], [*Owner*], [*Next action*], [*Due/trigger*]), [Timing values], [Contradictory], [Hold timing 72 hours against 7 days flows into FR-028], [Acceptance criteria carry no hard-coded value], [Domain Expert with Product Manager], [Ruling before test design locks timings], [Phase 12 entry], [Dual control], [Contradictory], [INV-30 unconditional against EX-09 per-tenant Unknown], [SAF requirements split by tenant policy], [A12], [Ruling recorded in SEC-CAT as open], [Phase 05 entry], [WCAG target], [Unknown], [WCAG 2.1 AA source contract against WCAG 2.2 AA candidate target (C-71)], [Accessibility checks scope differs], [Sponsor with legal confirmation], [Confirm target edition before Phase 05 checks], [Phase 05 entry], [Targets unapproved], [Unknown], [200 ms, 99.9 percent, 10k devices, sub-5 ms RLS stay source proposals], [Test planning cannot pass or fail products yet], [Product Owner], [Approve targets with boundaries in NFR-CAT register], [Phase 12 entry])]]

== 8. Traceability changes and integration rulings

- Ruling 1 (ID format): Writers used mixed two-digit and three-digit series. The management plan defines three-digit series (SR-001, SYS-001, IFR-001, DEV-001, SEC-001, PRI-001, SAF-001, A11Y-001, AC-001). The coordinator renamed 556 tokens across five files to the three-digit forms. FR and NFR series keep their SRS formats.
- Ruling 2 (baseline adoption): FR-001 to FR-090 and the existing NFR set stay owned by the SRS baseline. Phase 04 FR-CAT and NFR-CAT carry trace rows, not rival statements. Gap IDs continue the same series.
- Ruling 3 (AC pointers): FR-CAT gap rows reference the AC-FR family. AC-CAT owns AC-001 to AC-041 with requirement links per criterion. Row-level FR-to-AC expansion belongs to Phase 12 test design.
- New identifiers: SR-001 to SR-032, SYS-001 to SYS-014, FR-091 to FR-112, NFR-101 onward candidate set, IFR-001 to IFR-022, DEV-001 to DEV-017, SEC-001 to SEC-027, PRI-001 to PRI-008, SAF-001 to SAF-008, A11Y-001 to A11Y-010, AC-001 to AC-041, CHG entries in REQ-CHGLOG.

== 9. Tool and research log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Tool/server/CLI*], [*Version/status*], [*What was used*], [*Result/source*], [*Failure or limitation*]), [OpenCode (role-assigned subagents)], [v2.5.1], [Six Phase 04 specialist sessions], [Ten deliverables written], [Server restart interrupted two reports; coordinator verified files from disk], [Gate checker], [Tracked script], [`python3 docs/tools/check_docs.py`], [OVERALL PASS, 2439 links], [G-PROSE manual SKIP stands], [Typst], [0.15.1], [Phase 04 book build in `typst/phase04/`], [PDF compiled (see commit)], [Chapters generated from Markdown sources])]]

== 10. Quality gate results

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Gate*], [*Pass/Fail/Not run*], [*Evidence*], [*Findings and disposition*]), [Acceptance: stable IDs, source, rationale, owner, priority, status, AC, verification, traces], [Pass], [FR-CAT, SR-CAT, SYS-CAT, IFDEV-CAT, SEC-CAT attribute tables], [Approval record none; priority Unknown until sponsor acts], [Acceptance: NFRs measurable or explicitly proposed/unknown], [Pass], [NFR-CAT boundary definitions and target register], [Numeric targets stay Proposed], [Failure and recovery requirements], [Pass], [FR gap rows, DEV rows, SEC-CAT negative cases], [Offline values Unknown under fail-closed default], [Authorization matrix and negative cross-tenant tests], [Pass], [SEC-CAT matrix rows; AC-CAT negative index], [Execution evidence Unknown], [Document metadata (Section 1)], [Pass], [Front matter on all ten deliverables], [Baseline commit eb3634b recorded], [Cross-document links (Section 9)], [Pass], [`check_docs.py` OVERALL PASS, 2439 links], [ID unification recorded in Section 8])]]

== 11. Open questions requiring stakeholder input

+ Which numeric targets does the sponsor approve, with the boundaries in NFR-CAT? Recommended default: approve measurement boundaries now and target values at Phase 12 harness readiness. Consequence: test planning carries Proposed targets until then.
+ Does dual control bind every tenant or vary by tenant policy? Recommended default: A12 ruling in SEC-CAT SAF rows before Phase 05 designs emergency flows.
+ Does WCAG 2.2 AA govern new checks? Recommended default: yes for new frame checks, with C-71 ratios as provenance. Sponsor or legal confirmation closes OD-07.

== 12. Next-phase entry instructions

- Required inputs: this handoff; REQ-TRACE coverage gaps; NFR target register; AC hardware-in-loop list.
- Required decisions: none blocking entry. DEC-P00-01 channel decision gates Phase 05 surface work and must land before mockup production for native options.
- Documents to read: ../docs/04-requirements/functional-requirements.md, ../docs/04-requirements/acceptance-criteria.md, ../docs/04-requirements/requirements-traceability-matrix.md, Phase 05 prompt in the prompt pack.
- Specialist agents to activate: A3, A4, A8, A10, A18 per the master orchestrator table, with A5 and A6 consulted on architecture inputs.
- Known constraints: documentation-only scope; one writer per document; no requirement claims approval without a sponsor record; hardware criteria need manufacturer evidence.
- Explicit out-of-scope items: Phase 06 architecture ADRs, test execution, any code or configuration change.
- Acceptance criteria: Phase 05 prompt file lists its own criteria. Entry additionally requires each mockup frame to trace to FR, SEC, and A11Y rows from this phase.
