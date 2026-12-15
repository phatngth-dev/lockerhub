---
id: GOV-ASSUMP
title: LockSys Phase Program Assumptions Register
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
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Phase Program Assumptions Register

Status: Proposed. This register scopes assumptions to the prompt-pack documentation program (Phases 00 to 15). It does not replace project governance in [../05-projects/locksys/00-governance/project-charter.md](../05-projects/locksys/00-governance/project-charter.md). Writers record each assumption with an owner, an impact if false, and a confirmation path. Writers never promote an assumption to fact without evidence.

## Register

| ID | Assumption | Source | Status | Impact if false | Owner | Confirmation |
|---|---|---|---|---|---|---|
| ASM-P00-01 | The intended stack baseline is .NET 8 / C# 12, PostgreSQL 16 with RLS, MQTT 5, Redis 7, RabbitMQ, TimescaleDB | `PROJECT_CONTEXT.md` Section 2; constitution Core Constraints | Assumption | Architecture, data, and hiring plans target an unsupported or unchosen stack | A5 enterprise architect | ADR on runtime and data stack before Phase 06 |
| ASM-P00-02 | The 15 module names in `PROJECT_CONTEXT.md` Section 3 form the intended catalog | `PROJECT_CONTEXT.md` Section 3; 15 files in `docs/05-projects/locksys/modules/` | Assumption | Module boundaries and traceability shift mid-program | A6 domain architect | Phase 03 domain confirmation |
| ASM-P00-03 | External locker hardware integrates through vendor APIs, SDKs, or MQTT; LockSys does not develop custom firmware in v1 | `PROJECT_CONTEXT.md` Section 2; constitution Non-Goals | Assumption | Hardware scope, cost, and certification work expand without bound | A10 IoT architect | Phase 10 vendor evidence per model and firmware |
| ASM-P00-04 | Primary hosting is AWS and/or GCP | `PROJECT_CONTEXT.md` Section 2 | Unknown | Deployment, compliance, and cost designs target the wrong platform; see contradiction C-06 | A16 cloud architect | Sponsor ADR on deployment mode |
| ASM-P00-05 | Stripe, SendGrid, and Twilio are the named external providers | `PROJECT_CONTEXT.md` Section 2 | Unknown | Integration contracts and data-flow reviews describe the wrong providers | A11 integration architect | Phase 09/11 provider confirmation |
| ASM-P00-06 | You can satisfy the current application request with responsive web, PWA, operator app, recipient app, kiosk UI, or native app | `PROJECT_CONTEXT.md` Section 4 | Contradictory | Teams build or specify the wrong channel set; see decision request DEC-P00-01 | A3 product analyst | Stakeholder decision recorded in the canonical decision log |
| ASM-P00-07 | Candidate standards in `PROJECT_CONTEXT.md` Section 7 apply to LockSys | `PROJECT_CONTEXT.md` Section 7 | Unknown | Compliance effort targets inapplicable regimes or misses applicable ones | A2 standards researcher | Phase 11 applicability assessment with qualified counsel |
| ASM-P00-08 | The prompt pack resolves at `LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/` in this repository checkout | Phase 00 path resolution in [tooling-and-agent-readiness.md](../_discovery/tooling-and-agent-readiness.md) | Verified for this checkout | Handoffs cite paths that do not exist | A0 documentation architect | Confirm target install path at Phase 01 entry |
| ASM-P00-09 | The `/tmp/opencode/pdfvenv` Python environment persists for PDF rebuilds in this session | `docs/pdf/README.md` | Assumption | PDF rebuilds fail until you recreate the environment from pinned versions | A18 documentation engineer | Recreate venv from `docs/pdf/README.md` before any rebuild |
| ASM-P00-10 | No application code exists in the tracked repository at commit `1204dff61e24c121c58a6cc7d8806a7cbd0a57be` | Phase 00 searches in [repository-inventory.md](../_discovery/repository-inventory.md) | Verified for this commit | Implementation-evidence claims change; later phases gain code evidence | A1 evidence analyst | Re-run manifest searches at each phase entry |

## Rules

- Writers add rows with the next free `ASM-P00` identifier. Writers never reuse an identifier.
- Writers record the confirmation evidence path beside any status change to Verified or Approved.
- Writers link project-level assumptions to their source in the existing LockSys set instead of restating them without provenance.
