
= LockSys Phase Handoff: Phase 07

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: HANDOFF-PHASE-07 - owner: A0-documentation-architect - status: Accepted - baseline commit: a264d62_]]

== 1. Executive outcome

- What was completed: Writers specified the LockSys client applications without coding production applications. Writers wrote the client architecture, office web specification, operator application specification, end-user experience specification, kiosk/vendor UI boundary, frontend security and session model, offline and error state model, and the page-API-permission matrix mapping all 57 priority screens plus 12 appendix frame screens to endpoints, components, and permissions.
- What was not completed: Writers built no frontend project (none exists in the tracked tree), pinned no framework as approved, and resolved no channel decision. Sponsor approval stays unrecorded.
- Why: DEC-P00-01 (v1 channel set) has no sponsor decision record. Writers target the Phase 02 recommendation (responsive web/PWA) and label native forms Proposed, per ADR-017.
- Acceptance status and evidence: Accepted under the master orchestrator completion rules with the channel caveat recorded. Section 10 maps the acceptance criteria. The gate checker passes over the enlarged corpus.

== 2. Repository and environment baseline

- Repository root: `/home/eltowa/Projects/phatngthdev/lockerhub`
- Branch and commit: `feat/mockup-business-logic` at `a264d62` (short form), pushed to private origin south fork. `main` still sits at Phase 05.
- Git working-tree status: Phase 07 files untracked at handoff writing; two coordinator integration edits applied (Section 8).
- Constitution path/version: frozen planning archive, path recorded in front matter.
- Decision log path/version: canonical append-only log at `docs/05-projects/locksys/00-governance/decision-log.md`; program pointer at `docs/00-governance/decision-log.md`.
- Prompt pack path/version: 1.0.0 at the resolved untracked path. DEC-P00-02 stays open; GAP-08 fallback applies.
- OpenCode version: `opencode v2.5.1`
- MCP servers and connection status: context7 and open-pencil connected; Firecrawl through CLI 1.30.0. Phase 07 reused earlier verified claims and the design-pack frames as inspection evidence.
- Design/PDF tools and versions: OpenPencil CLI 0.18.0; Typst 0.15.1.

== 3. Agents actually activated

Writers invoked specialists through general subagents role-assigned to pack definitions. Writers claim no native A-profile invocation.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Agent ID*], [*Invoked?*], [*Output/evidence*], [*Findings incorporated?*]), [A0-documentation-architect], [Yes, coordinator in this session], [Integration edits, gate reruns, this handoff, Typst build], [Yes], [A8-frontend-accessibility-architect], [Yes, sessions `ses_d869f71a6ffdg3DrmJ0OMCNizs` (with A5), `ses_d869f71a5ffezziOm45Pw6W9w5` (with A7), `ses_d869f719dffebWF630cOWl58Q1` (with A3, A10), `ses_d869f717bffeJcWZlgbn3toT7s` (with A4)], [CLIENT-ARCH, APP-OFFICE, APP-OPERATOR, APP-ENDUSER, APP-MATRIX], [Yes], [A10-iot-hardware-architect], [Yes, session `ses_d869f7185ffeNvJRqd5ZwWVE5S` (with A12)], [APP-KIOSK], [Yes], [A12-security-architect], [Yes, session `ses_d869f7181ffep8BadgdaEQiEVw` (with A9, A14)], [APP-SECUI], [Yes], [A14-qa-verification-engineer], [Yes, inside security/offline session], [APP-OFFLINE], [Yes], [A3, A4, A5, A7, A9], [Consulted inside the sessions above], [Needs, matrix, system, backend, data inputs], [Yes], [A19-independent-technical-auditor], [No], [Not required in Phase 07], [Not applicable])]]

== 4. Documents created or revised

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Document ID*], [*Path*], [*Owner*], [*Status*], [*Evidence status*], [*Review status*]), [CLIENT-ARCH], [`docs/11-application-engineering/client-architecture.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [APP-OFFICE], [`docs/11-application-engineering/office-web-application-specification.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [APP-OPERATOR], [`docs/11-application-engineering/operator-application-specification.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [APP-ENDUSER], [`docs/11-application-engineering/end-user-experience-specification.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [APP-KIOSK], [`docs/11-application-engineering/kiosk-and-vendor-ui-boundary.md`], [A10], [draft], [proposed], [A0 review 2026-12-15], [APP-SECUI], [`docs/11-application-engineering/frontend-security-and-session-model.md`], [A12], [draft], [proposed], [A0 review 2026-12-15], [APP-OFFLINE], [`docs/11-application-engineering/offline-and-error-state-model.md`], [A14], [draft], [proposed], [A0 review 2026-12-15], [APP-MATRIX], [`docs/11-application-engineering/page-api-permission-matrix.md`], [A8], [draft], [proposed], [A0 review 2026-12-15], [HANDOFF-PHASE-07], [`_handoffs/PHASE-07-handoff.md`], [A0], [Accepted], [verified], [This file])]]

Coordinator integration edits: dialect remap in `design/docs/component-inventory.md` (office-web rows to Material 3 adaptive, kiosk rows to Fluent 2) and BR-15 text correction plus rebuild of frame 22 in `design/source/build_design.py`.

== 5. Evidence summary

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Claim/finding*], [*Status*], [*Evidence path/URL/symbol/test*], [*Limitation*]), [No frontend project exists in the tracked tree], [Verified], [Manifest searches recorded in CLIENT-ARCH], [Target stack candidates stay Proposed until ADR-017 approval], [Every priority screen maps to endpoints, components, and permissions], [Proposed], [APP-MATRIX 57 screens, 18 IFR ids, 13 DEV ids, 24 CMP ids], [IFR-013/014/019/020 have no priority screen (A11 follow-up)], [Kiosk boundary assigns every capability an owner], [Proposed], [APP-KIOSK responsibility matrix, 8 capabilities], [Vendor rows Unknown pending device profiles], [Unlock and emergency UI patterns carry evidence wording and audit duties], [Proposed], [APP-SECUI; frames 04, 07, 20, 21, 22 inspected], [Dual-control scope Contradictory (INV-30 against EX-09)], [Offline behaviour is specified per surface], [Proposed], [APP-OFFLINE state catalogue; frame 05 queue evidence], [Lifetimes, backoff, and skew values Unknown])]]

== 6. Decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Decision ID*], [*Decision*], [*Status (proposed/approved/rejected)*], [*Decision owner*], [*Evidence*]), [DEC-P00-01], [Application channel scope for v1], [Proposed; package targets responsive web/PWA], [Sponsor / product owner], [ADR-017, CLIENT-ARCH], [Dual control], [Emergency access two-person scope], [Contradictory, carried open], [Information Security Lead (A12)], [APP-SECUI, APP-KIOSK], [Dialect mapping], [M3 web/phone, Fluent kiosk], [Proposed (owner direction 2026-12-15, sponsor record pending)], [Sponsor / product owner], [design/docs/surface-map.md])]]

Phase 07 recorded no approved product decision and changed no canonical log entry.

== 7. Assumptions, unknowns, contradictions, and risks

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Type*], [*Description*], [*Impact*], [*Owner*], [*Next action*], [*Due/trigger*]), [DEC-P00-01], [Unknown], [Channel set lacks a sponsor decision], [Native form factors stay Proposed], [Sponsor], [Decision before Phase 06 client lock (already flagged) and Phase 12 estimates], [Phase 08 entry], [Dual control], [Contradictory], [INV-30 unconditional against EX-09 per-tenant Unknown], [Emergency UI pattern splits by tenant], [A12 with A13], [Ruling before Phase 11], [Phase 11 entry], [Session values], [Unknown], [Token lifetimes, idle expiry, offline limits, backoff], [Security and sync specs carry placeholders], [A12 with A11], [Values land with Phase 09 contracts and Phase 12 evidence], [Phase 09], [Appendix screens], [Assumption], [SCR-OFF-023..030, SCR-OPS-010/011, SCR-REC-012, SCR-KIOSK-012 promoted by frame existence (Section 8)], [Inventory counts include framed screens], [A8 with A4], [Confirm at Phase 12 test mapping], [Phase 12])]]

== 8. Traceability changes and integration rulings

- Ruling 1 (dialect remap): The component inventory carried Phase 05 dialect labels (Fluent office web, Material kiosk in places). The coordinator remapped office-web rows to Material 3 adaptive and kiosk rows to Fluent 2, and updated the OD-08 note to record the owner direction. CLIENT-ARCH Section 3.5 defect is closed by this edit.
- Ruling 2 (BR-15 frame truth): Frame 22 sampled a 3-wrong-PIN lockout. BR-15 and SEC-007 govern 5 failures lock for 30 minutes and 10 revoke. The coordinator corrected the frame text, rebuilt all 24 frames, and re-inspected frame 22. APP-KIOSK records the variance history.
- Ruling 3 (appendix screens promoted): The eight appendix SCR IDs from the rebuilt frames carry inspected frames, so writers promote them into the inventory count. APP-MATRIX maps the 57 priority screens in full rows and tracks appendix screens by frame file.
- New identifiers: none minted in Phase 07. SCR, CMP, IFR, DEV, SEC IDs reused from Phases 04-05.

== 9. Tool and research log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Tool/server/CLI*], [*Version/status*], [*What was used*], [*Result/source*], [*Failure or limitation*]), [OpenCode (role-assigned subagents)], [v2.5.1], [Six Phase 07 specialist sessions], [Eight deliverables written], [Native A-profiles unavailable; sessions recorded], [OpenPencil CLI], [0.18.0], [Frame 22 rebuild inside `build_design.py`; annotation gate], [24 frames at exact sizes; BR-15 text verified on rendered PNG], [Full-pack rebuild ran to correct one frame text], [Gate checker], [Tracked script], [`python3 docs/tools/check_docs.py`], [OVERALL PASS at integration], [G-PROSE manual SKIP stands], [Typst], [0.15.1], [Phase 07 book build in `typst/phase07/`], [PDF compiled (see commit)], [Chapters generated from Markdown sources])]]

== 10. Quality gate results

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Gate*], [*Pass/Fail/Not run*], [*Evidence*], [*Findings and disposition*]), [Acceptance: users, scope, architecture, permissions, API, accessibility, failure per channel], [Pass with channel caveat], [APP-OFFICE, APP-OPERATOR, APP-ENDUSER, APP-KIOSK, APP-SECUI, APP-OFFLINE], [DEC-P00-01 pending keeps native forms Proposed], [Acceptance: native/PWA decision agrees with signed decision], [Not met as signed decision], [ADR-017 Proposed; no sponsor record exists], [Recorded honestly; package targets the recommendation], [Acceptance: no production code changed], [Pass], [Git status shows documentation, frames, and tooling only], [Verified at commit], [Document metadata (Section 1)], [Pass], [Front matter on all eight deliverables], [Baseline commit a264d62 recorded], [Cross-document links (Section 9)], [Pass], [`check_docs.py` OVERALL PASS at integration], [Rulings recorded in Section 8])]]

== 11. Open questions requiring stakeholder input

+ Does the sponsor approve ADR-017 channel scope? Recommended default: responsive web/PWA for v1. Consequence: operator/recipient PWA specs lock; native stays deferred.
+ Does dual control bind every tenant? Recommended default: A12 ruling with recorded tenant variance. Consequence: emergency UI pattern stays split until then.
+ Which IFR endpoints (013/014/019/020) gain priority screens? Recommended default: A11 assigns owners in Phase 09 contract work. Consequence: matrix gaps stay open items.

== 12. Next-phase entry instructions

- Required inputs: this handoff; APP-MATRIX gaps list; APP-OFFLINE Unknown values with owners.
- Required decisions: none blocking entry. DEC-P00-01 and dual-control rulings enter Phase 08/11 as inputs.
- Documents to read: ../docs/11-application-engineering/page-api-permission-matrix.md, ../docs/11-application-engineering/frontend-security-and-session-model.md, ../docs/11-application-engineering/offline-and-error-state-model.md, Phase 08 prompt in the prompt pack.
- Specialist agents to activate: A6, A9, A12, A13, A14 per the master orchestrator table.
- Known constraints: documentation-only scope; one writer per document; tenant isolation claims need negative-test criteria from AC-CAT; retention values stay Unknown until A13 rules.
- Explicit out-of-scope items: Phase 09 contract values, Phase 12 test execution, any code or configuration change.
- Acceptance criteria: Phase 08 prompt file lists its own criteria. Entry additionally requires tenant-context propagation to name every store, queue, cache, and export path.
