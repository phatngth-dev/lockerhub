---
id: GOV-RISK
title: LockSys Phase Program Risks Register
status: draft
owner: A0-documentation-architect
reviewers:
  - A1-repository-evidence-analyst
  - A18-technical-documentation-engineer
source_baseline:
  repository_commit: "1204dff61e24c121c58a6cc7d8806a7cbd0a57be"
  constitution: "ideals/ReSys.AnyLock/bmad-output/project-context.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: assumption
standards:
  - ISO/IEC/IEEE 16085
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Phase Program Risks Register

Status: Proposed. This register scopes risks to the prompt-pack documentation program. The canonical project risk register remains [../05-projects/locksys/02-planning/risk-register.md](../05-projects/locksys/02-planning/risk-register.md) with identifiers R-001 onward. Writers use `R-P00` identifiers here only for program-execution risks that the project register does not carry, and cross-link by writing the project risk identifier where one exists. Writers score probability and impact on the same 1 to 5 scales as the project register until the sponsor adopts different scales.

## Register

| ID | Risk (cause, event, effect) | Project link | P | I | Exposure | Owner | Response | Trigger |
|---|---|---|---|---|---|---|---|---|
| R-P00-01 | Because the tracked repository holds no application code, later phases specify a system with no implementation baseline, which produces design documents that float free of any buildable starting point | R-007 | 5 | 4 | 20 | A0 documentation architect | Mitigate: label every product claim Proposed or Unknown until code evidence exists; record the missing baseline as a Phase 01 entry blocker for sponsor input | Any phase draft states implemented behavior without a repository path |
| R-P00-02 | Because the constitution excludes native mobile in v1 while the current request asks for an application, phase teams split scope across channels, which duplicates UX and requirements work | R-012, C-07 | 4 | 4 | 16 | A3 product analyst | Mitigate: carry decision request DEC-P00-01 with no silent resolution; Phase 05 compares channel options only after stakeholder input | Any v1 deliverable assumes a native channel without citing a decision |
| R-P00-03 | Because deployment mode stays contradictory (C-06), architecture and operations phases target opposite hosting models, which forces rework | R-011, C-06 | 4 | 4 | 16 | A5 enterprise architect | Mitigate: require the deployment ADR before Phase 06 and Phase 13 content work | Any draft assumes cloud-only or self-hosted hosting without an ADR citation |
| R-P00-04 | Because the 544+ vertical-slice figure has no catalog (C-10), planners scope estimates against a phantom count, which distorts coverage claims | R-015, C-10 | 4 | 3 | 12 | A6 domain architect | Mitigate: define the counting unit and build the slice catalog in Phase 03/04; report 91 stories as the counted proxy until then | Any plan repeats a slice count without naming its catalog |
| R-P00-05 | Because named A-profiles are not installed at the repository root, reviewers may read role-assigned general subagents as native agent invocations, which overstates review independence | New | 3 | 3 | 9 | A0 documentation architect | Mitigate: record invocation truthfully in every handoff (role-assigned general subagent, pack definition path, session identifier) | Any handoff lists an A agent without session evidence |
| R-P00-06 | Because the prompt pack lives in an untracked folder outside `docs/ai/locksys/`, a clean clone lacks the phase prompts, which breaks handoff path citations | New | 4 | 3 | 12 | A18 documentation engineer | Mitigate: propose pack installation at a recorded path as a Phase 01 entry decision; until then cite the resolved untracked path with its git status | Any handoff cites `@docs/ai/locksys/...` paths that do not exist in the checkout |
| R-P00-07 | Because standards candidates beyond the 13-row register stay unverified, teams may claim compliance scope from the candidate list, which misstates obligations | R-004 | 3 | 4 | 12 | A2 standards researcher | Mitigate: keep candidates at Unknown applicability until Phase 11 verifies edition, jurisdiction, and responsible entity per framework | Any draft claims GDPR, HIPAA, PCI DSS, FedRAMP, or CJIS applicability without assessment evidence |
| R-P00-08 | Because the mockup and PDF builders depend on a home-directory CLI and a `/tmp` venv, a machine change breaks visual rebuilds, which stalls Phase 05 and pack updates | R-005, R-006 | 3 | 2 | 6 | A18 documentation engineer | Mitigate: pin versions in the readiness record; recreate the venv from `docs/pdf/README.md` and re-run builders before relying on exports | Builder command fails or produces zero frames or pages |
| R-P00-09 | Because goals, targets, and market figures in the constitution carry no measurement definitions (C-12 and charter Unknowns), success reporting passes and fails at once, which confuses sponsor decisions | R-017 | 5 | 3 | 15 | A3 product analyst | Mitigate: require unit, period, and source system per metric in Phase 02 before any target becomes a requirement | Any target appears without its measurement definition |

## Rules

- Writers add rows with the next free `R-P00` identifier. Writers never reuse an identifier.
- Writers set a review date at the first adoption review, per the project register rule.
- Writers move a closed risk out of this program register only by recording the closure evidence, never by deleting the row.
