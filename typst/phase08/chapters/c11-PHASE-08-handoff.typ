
= LockSys Phase Handoff: Phase 08

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: HANDOFF-PHASE-08 - owner: A0-documentation-architect - status: Accepted - baseline commit: 6ad365d56057191dd83abdaff8f8406a275ecb5e_]]

== 1. Executive outcome

- What was completed: Writers defined the LockSys data architecture across ten documents. Writers inspected the legacy code trees (94 migration files, zero row-level-security policies, zero Npgsql/Redis/RabbitMQ references), modeled thirteen aggregates logically, proposed a single-schema PostgreSQL physical design with tenant keys and hot-query indexes, wrote a 27-entry data dictionary, specified transaction-scoped RLS with per-path tenant propagation and negative tests, classified eight data classes, modeled retention/deletion/legal-hold with five explicit conflicts, separated telemetry/event storage with a gated TimescaleDB design, graded audit guarantees precisely, and planned expand-contract migration with tenant export.
- What was not completed: Writers created no schema, policy, index, or migration. Every physical value, retention period, and hash algorithm stays Proposed or Unknown. Sponsor approval stays unrecorded.
- Why: No production database exists in the tracked tree. Legacy trees carry no RLS, so every isolation claim is a design proposal until built and tested.
- Acceptance status and evidence: Accepted under the master orchestrator completion rules. Section 10 maps the acceptance criteria. The gate checker passes over the enlarged corpus.

== 2. Repository and environment baseline

- Repository root: `/home/eltowa/Projects/phatngthdev/lockerhub`
- Branch and commit: `feat/mockup-business-logic` at `6ad365d56057191dd83abdaff8f8406a275ecb5e`, pushed to private origin.
- Git working-tree status: Phase 08 files untracked at handoff writing.
- Constitution path/version: frozen planning archive, path recorded in front matter.
- Decision log path/version: canonical append-only log at `docs/05-projects/locksys/00-governance/decision-log.md`; program pointer at `docs/00-governance/decision-log.md`.
- Prompt pack path/version: 1.0.0 at the resolved untracked path. DEC-P00-02 stays open; GAP-08 fallback applies.
- OpenCode version: `opencode v2.5.1`
- MCP servers and connection status: context7 and open-pencil connected; Firecrawl through CLI 1.30.0. Phase 08 reused the Phase 00 Context7-verified PostgreSQL RLS syntax (ENABLE ROW LEVEL SECURITY plus CREATE POLICY USING pattern) and added no new external claim.
- Design/PDF tools and versions: OpenPencil CLI 0.18.0; Typst 0.15.1.

== 3. Agents actually activated

Writers invoked specialists through general subagents role-assigned to pack definitions. Writers claim no native A-profile invocation.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Agent ID*], [*Invoked?*], [*Output/evidence*], [*Findings incorporated?*]), [A0-documentation-architect], [Yes, coordinator in this session], [Independent legacy searches, gate reruns, this handoff, Typst build], [Yes], [A9-data-multitenancy-architect], [Yes, sessions `ses_d86912ba8ffdnV6TTWJuRjjEL3`, `ses_d86912ba7ffentui3GtdTdu6zS` (with A13), `ses_d86912b98ffejl9wnSnV2qfpJm` (with A7); tenancy session file landed, report pending at integration, coordinator verified from disk plus checker], [DATA-ARCH, DATA-LOGICAL, DATA-PHYSICAL, DATA-DICT, DATA-TENANCY, DATA-MIGRATION], [Yes], [A11-messaging-integration-architect], [Yes, session `ses_d86912b99ffeWSj7LHKHGIWzxW` (with A10)], [DATA-TELEMETRY, DATA-AUDIT], [Yes], [A13-privacy-compliance-specialist], [Yes, session `ses_d86912b9affeezO2hwZwaBnhTi`], [DATA-CLASS, DATA-RETENTION], [Yes], [A6, A7, A10, A12, A14], [Consulted inside the sessions above], [Domain, backend, device, security, test inputs], [Yes], [A19-independent-technical-auditor], [No], [Not required in Phase 08], [Not applicable])]]

== 4. Documents created or revised

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Document ID*], [*Path*], [*Owner*], [*Status*], [*Evidence status*], [*Review status*]), [DATA-ARCH], [`docs/07-data/data-architecture.md`], [A9], [draft], [proposed (search counts verified)], [A0 review 2026-12-15], [DATA-LOGICAL], [`docs/07-data/logical-data-model.md`], [A9], [draft], [proposed], [A0 review 2026-12-15], [DATA-PHYSICAL], [`docs/07-data/physical-data-model.md`], [A9], [draft], [proposed], [A0 review 2026-12-15], [DATA-DICT], [`docs/07-data/data-dictionary.md`], [A9], [draft], [proposed], [A0 review 2026-12-15], [DATA-TENANCY], [`docs/07-data/multi-tenancy-and-rls.md`], [A9], [draft], [proposed], [A0 disk verification (report pending)], [DATA-CLASS], [`docs/07-data/data-classification-and-flow.md`], [A13], [draft], [proposed], [A0 review 2026-12-15], [DATA-AUDIT], [`docs/07-data/audit-and-custody-data-model.md`], [A11], [draft], [proposed], [A0 review 2026-12-15], [DATA-RETENTION], [`docs/07-data/retention-deletion-and-legal-hold.md`], [A13], [draft], [proposed], [A0 review 2026-12-15], [DATA-TELEMETRY], [`docs/07-data/telemetry-and-event-storage.md`], [A11], [draft], [proposed], [A0 review 2026-12-15], [DATA-MIGRATION], [`docs/07-data/data-migration-and-export.md`], [A9], [draft], [proposed], [A0 review 2026-12-15], [HANDOFF-PHASE-08], [`_handoffs/PHASE-08-handoff.md`], [A0], [Accepted], [verified], [This file])]]

Writers revised no pre-existing document.

== 5. Evidence summary

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Claim/finding*], [*Status*], [*Evidence path/URL/symbol/test*], [*Limitation*]), [Legacy trees hold migrations and DbContexts with zero RLS/Npgsql/Redis/RabbitMQ], [Verified], [Searches in DATA-ARCH (45/17/11/21 migrations; zero policy/client hits), cross-checked by coordinator], [Search scope is the four locker lineages], [Tenant context is explicit end-to-end by design], [Proposed], [DATA-TENANCY propagation matrix per surface, job, cache, topic, export, backup, support path], [Zero policies exist today; negative tests are criteria, not results], [Data classes carry owners and lifecycle rules], [Proposed], [CLASS-01..08 in DATA-CLASS; RET-01..08 in DATA-RETENTION], [Every period stays Unknown except labelled source claims], [Audit guarantees are precisely named per record class], [Proposed], [DATA-AUDIT vocabulary grading (custody: append-only plus tamper-evident Proposed; audit log: append-only Proposed; operational logs: auditable only)], [Hash algorithm and signing stay Assumption/Unknown pending A12], [Deletion and retention conflicts are modeled], [Proposed], [CONF-01..05 in DATA-RETENTION], [Counsel confirmation pending for every period])]]

== 6. Decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Decision ID*], [*Decision*], [*Status (proposed/approved/rejected)*], [*Decision owner*], [*Evidence*]), [ADR-021], [Multi-tenancy via single schema plus tenant\_id plus RLS], [Proposed], [A5 with sponsor record pending], [ADR-021, DATA-TENANCY], [TimescaleDB], [Telemetry hypertables only if approved], [Proposed (gated)], [A5 with A9], [DATA-TELEMETRY], [Retention periods], [Per-class values], [Unknown], [A13 with counsel], [DATA-RETENTION])]]

Phase 08 recorded no approved product decision and changed no canonical log entry.

== 7. Assumptions, unknowns, contradictions, and risks

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Type*], [*Description*], [*Impact*], [*Owner*], [*Next action*], [*Due/trigger*]), [FR-041 value], [Contradictory], [7-year evidence retention source claim lacks authority record], [Disposal gates cannot lock a period], [A13 with counsel], [Confirm or replace the value], [Phase 11], [INV-05], [Unknown], [Exclusion-constraint candidate needs A7 ruling plus extension approval], [Single-assignment enforcement layer unsettled], [A7 with A9], [Ruling in Phase 09 contract work], [Phase 09], [Device pre-binding], [Unknown], [Tenant nullability exception for staging devices needs a gate ruling], [Tenant key rule has one open exception], [A9 with A13], [Ruling recorded in DATA-DICT follow-ups], [Phase 09], [RTO/RPO], [Unknown], [Backup and restore objectives carry no values], [Migration waves cannot set recovery duties], [Operations Lead (Phase 13)], [Values with evidence in Phase 13], [Phase 13])]]

== 8. Traceability changes and integration rulings

- Ruling 1 (evidence counts): Coordinator searches reproduced the DATA-ARCH counts exactly (migrations 45/17/11/21 per lineage; zero RLS, Npgsql, Redis, RabbitMQ hits). Writers cite counts with lineage and date in words.
- Ruling 2 (dictionary scope): DATA-DICT covers 27 entries and 32 tables. The 77-entity legacy baseline stays linked for the remainder until Phase 09 contracts force full coverage.
- Ruling 3 (export classes): DATA-MIGRATION export classes map to DATA-CLASS labels at integration. Any label mismatch resolves in favor of DATA-CLASS.
- New identifiers: CLASS-01..08, RET-01..08, CONF-01..05. No requirement IDs minted in Phase 08.

== 9. Tool and research log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Tool/server/CLI*], [*Version/status*], [*What was used*], [*Result/source*], [*Failure or limitation*]), [OpenCode (role-assigned subagents)], [v2.5.1], [Six Phase 08 specialist sessions], [Ten deliverables written], [One report pending at integration; file verified from disk], [Legacy code searches], [Local trees], [DbContext, migration, RLS, client-library greps per lineage], [Zero RLS/client hits; 94 migrations], [Counts depend on grep scope stated in DATA-ARCH], [Gate checker], [Tracked script], [`python3 docs/tools/check_docs.py`], [OVERALL PASS, 2780 links], [G-PROSE manual SKIP stands], [Typst], [0.15.1], [Phase 08 book build in `typst/phase08/`], [PDF compiled (see commit)], [Chapters generated from Markdown sources])]]

== 10. Quality gate results

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Gate*], [*Pass/Fail/Not run*], [*Evidence*], [*Findings and disposition*]), [Acceptance: tenant context explicit end-to-end], [Pass], [DATA-TENANCY propagation matrix], [Policies Proposed; zero exist today, stated plainly], [Acceptance: classes have owners and lifecycle rules], [Pass], [DATA-CLASS owners; DATA-RETENTION RET rows], [Periods Unknown with owners named], [Acceptance: RLS claims cite policies and tests], [Pass as design], [Syntax verified Phase 00 via Context7; negative tests in AC-CAT referenced], [No policy or test execution exists; recorded], [Acceptance: audit guarantees precisely named], [Pass], [DATA-AUDIT grading table], [Hash design stays Assumption pending A12], [Acceptance: deletion/retention conflicts modeled], [Pass], [CONF-01..05 in DATA-RETENTION], [Counsel confirmation pending], [Document metadata (Section 1)], [Pass], [Front matter on all ten deliverables], [Baseline commit 6ad365d recorded], [Cross-document links (Section 9)], [Pass], [`check_docs.py` OVERALL PASS, 2780 links], [Transient sibling failures cleared at integration])]]

== 11. Open questions requiring stakeholder input

+ Which retention periods bind per class? Recommended default: A13 with counsel fills RET rows before Phase 11 legal work. Consequence: disposal gates stay blocked by design until then.
+ Does the INV-05 exclusion constraint enter the physical model? Recommended default: A7 ruling plus extension approval recorded in DATA-PHYSICAL follow-ups. Consequence: single-assignment enforcement layer stays dual-option.
+ Does TimescaleDB enter the approved stack? Recommended default: gate on Phase 12 volume evidence. Consequence: telemetry design stays conditional.

== 12. Next-phase entry instructions

- Required inputs: this handoff; DATA-TENANCY policy templates; DATA-AUDIT guarantee grades; DATA-RETENTION conflict list.
- Required decisions: none blocking entry. ADR-021 approval and retention periods enter Phase 09/11 as inputs.
- Documents to read: ../docs/07-data/multi-tenancy-and-rls.md, ../docs/07-data/audit-and-custody-data-model.md, ../docs/07-data/retention-deletion-and-legal-hold.md, Phase 09 prompt in the prompt pack.
- Specialist agents to activate: A7, A9, A11, A12, A14, A16 per the master orchestrator table.
- Known constraints: documentation-only scope; one writer per document; contract values (token lifetimes, rate limits, backoff) stay Unknown until evidenced; RLS syntax claims cite the verified PostgreSQL pattern only.
- Explicit out-of-scope items: Phase 10 hardware profiles, Phase 12 test execution, any code or configuration change.
- Acceptance criteria: Phase 09 prompt file lists its own criteria. Entry additionally requires every interface to carry tenant scoping, idempotency, and error-contract duties from IFR rows.
