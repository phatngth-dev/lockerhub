
= Phase Program Decision Log Pointer

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: GOV-DEC - owner: A0-documentation-architect - status: draft - evidence status: proposed_]]

The canonical LockSys decision log already exists at ../05-projects/locksys/00-governance/decision-log.md. Phase 00 therefore creates no second decision log. This file records decision requests that Phase 00 raises for that canonical log and proposes the exact entries the sponsor or product owner may append there. Writers append entries to the canonical log only; writers never rewrite or delete past entries in either file.

== Decision requests from Phase 00

=== DEC-P00-01: Application channel scope for v1

- Decision needed: Writers record no decision. The constitution and SPEC state web-responsive only with native mobile as a v1 non-goal, while the current request asks for an application beside the office web portal (`PROJECT_CONTEXT.md` Sections 2 and 4; contradiction C-07 in ../05-projects/locksys/10-maintenance/contradiction-log.md).
- Options: (a) responsive web / PWA only, (b) responsive web plus native operator app, (c) responsive web plus native recipient app, (d) responsive web plus native operator and recipient apps, (e) kiosk or device UI counted as the application.
- Recommendation: Option (a) for v1 keeps the constitution position intact until Phase 01 models user groups and Phase 05 compares channels with cost and accessibility evidence. Writers treat every native option as Proposed until the sponsor records otherwise.
- Owner: sponsor / product owner, with A3 product analyst preparing the Phase 01 input.
- Status: Proposed (decision request, not a decision).

=== DEC-P00-02: Prompt pack installation path

- Decision needed: Writers record no decision. The pack currently resolves at `LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/` as an untracked folder, and its README instructs extraction into the repository root under `docs/ai/locksys/` plus `.opencode/agents/`.
- Options: (a) extract into the repository root and commit the pack, (b) keep the untracked folder and cite it by resolved path, (c) move the pack prompts under `docs/05-projects/locksys/` program folders.
- Recommendation: Option (a) before Phase 01 starts, after the owner reviews same-named files, so handoffs cite paths that exist in a clean clone.
- Owner: project owner, with A0 documentation architect and A18 documentation engineer preparing the merge review.
- Status: Proposed (decision request, not a decision).

=== DEC-P00-03: Deployment mode and runtime lifecycle

- Decision needed: Writers record no decision. Deployment mode stays contradictory under C-06, and the documented .NET 8 baseline sits past its recorded end of support under C-13 (../05-projects/locksys/10-maintenance/contradiction-log.md).
- Options: cloud-only on a named primary provider, self-hosted option retained, or a recorded hybrid; separately, adopt a supported runtime version or a funded support extension by ADR.
- Recommendation: Record both decisions as ADRs before Phase 06 architecture work and before any implementation claim uses the stack baseline.
- Owner: sponsor / product owner with system architect.
- Status: Proposed (decision request, not a decision).

== Proposed canonical entries

When the owners decide, writers propose appending these entries to the canonical log in its existing format, replacing the bracketed fields with the recorded outcome, rationale, maker, and date:

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("### YYYY-MM-DD: Application channel scope for v1 (DEC-P00-01)\n- Decision: [recorded channel set]\n- Rationale: [evidence from Phase 01/05]\n- Made by: [owner]\n- Supersedes: [C-07 resolution reference, if any]\n- Status: [Approved once the owner records it]", block: true)]]
