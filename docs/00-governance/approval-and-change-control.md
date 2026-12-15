---
id: GOV-CHG
title: Approval and Change Control
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A0-documentation-architect
  - A2-standards-regulatory-researcher
source_baseline:
  repository_commit: "d80e65d6ac7bef056799ab0d3c3b725b72fb624f"
  constitution: "unknown"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Approval and Change Control (GOV-CHG)

Owner: A18-technical-documentation-engineer. Reviewers: A0-documentation-architect and A2-standards-regulatory-researcher. Status: draft. Evidence status: Proposed. This document sets the change, contradiction, supersession, gate, handoff, and exception rules for LockSys documentation. The writer applies [document-management.md](document-management.md) for ownership, status, identifiers, and canonical paths. The writer applies [documentation-standards.md](documentation-standards.md) for prose, citations, links, tools, and builds. Each major decision class carries an accountable approver under [decision-rights-and-raci.md](decision-rights-and-raci.md).

## 1. Change workflow

A proposer opens a change with a named owner, a named approver, the affected document identifiers, and the evidence for the change. Reviewers return section findings to the owner. The owner dispositions each finding as accepted, deferred with a reason, or recorded as a contradiction under Section 2. The accountable approver accepts or rejects the revised version and the record names the approver, the date, and the scope. Writers record each accepted decision in the canonical [project decision log](../05-projects/locksys/00-governance/decision-log.md). Writers raise each decision request through the program pointer at [decision-log.md](decision-log.md) and append the decided entry to the canonical log after the approver records the outcome.

After the log entry lands, the owner updates each affected register, trace row, and status field, then records the change in the phase handoff. A change with no log entry, no register update, or no handoff row stays open. Editors resubmit a document after a change to scope or structure and record the new version in the change log.

## 2. Contradiction handling

Writers preserve both positions with source labels and evidence paths beside each position. Writers mark the claim Contradictory in the evidence vocabulary in [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md). Writers log the conflict in the canonical contradiction log under a C identifier and name the owner who resolves the conflict plus the evidence that closes the entry. Joint owners record one resolver name per entry. Writers delete no position from the log. A resolver closes an entry through recorded resolution evidence, a resolver name, and a date, and the owning document updates the claim status at that point. Writers cite the C identifier from each affected document until closure.

The freeze rule in [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md) governs new source material. New source material enters through a change request that updates the manifest. Writers name frozen planning archive and legacy code trees in words in product documents and keep full archive paths in the manifest.

## 3. Supersession

Decision logs, contradiction logs, assumption registers, risk registers, and gap rows form append-only records. Writers add a new entry for a superseding decision and reference the superseded entry identifier, date, and decision record in the new entry. Writers mark the old entry superseded with a pointer to the new entry and keep the old text intact. Writers close a risk or a gap through a recorded closure note with the artifact path and recycle no identifier. Writers record the supersession link in the phase handoff decision table with the new identifier and the old identifier.

## 4. Approval evidence

An approval record names the approver, the approval date, the approved version, and the approval scope. The owner records the approval in the document front matter or body record and in the document change log. Stakeholder approval and technical review form separate records. A technical review pass confers no stakeholder approval. A stakeholder approval covers the named version and scope and confers no approval on later versions. A0 blocks an Accepted status claim with a missing approver, a missing date, or a missing scope.

## 5. Phase gate checklist

A0 maps each quality gate section to phase evidence before A0 accepts a phase. A0 records Pass, Fail, Not run, or Not applicable with a reason for each section. A0 converts no Unknown item into a pass. Writers supply the evidence artifact named in the owning row and archive the command output or record path in the handoff.

| Quality gate section | Check at the phase gate | Evidence A0 records |
|---|---|---|
| Section 1 Document metadata | Each substantive document carries S1 front matter with a real HEAD commit, real dates, a named owner, named reviewers, and an unknown value stated as `unknown` | Front matter inspection result per document in the handoff Section 4 table |
| Section 2 Evidence quality | Each technical claim cites a repository path, symbol, configuration key, test name and result, vendor specification, or approved decision, and each benchmark or target claim names scope, workload, and measurement basis | Claim table with evidence path per row in the handoff Section 5 table |
| Section 3 Requirements quality | Each requirement carries a stable identifier, one testable statement, rationale, source stakeholder, owner, priority, status, scope, acceptance criteria, and a verification method | Requirement record or a Not applicable record with the owning phase named |
| Section 4 Architecture and domain quality | Each view names stakeholders, concerns, viewpoint, scope, assumptions, and a legend, and each ADR records context, drivers, options, decision, consequences, status, owner, and date | View or ADR artifact path, or a Not run record with the owning phase named |
| Section 5 Physical locker safety and security quality | Each unlock, access, maintenance, and emergency flow review covers authorisation scope, credential validity, door evidence, offline behaviour, emergency access, and tamper paths | Flow review record, or a Not run record with the owning phase named |
| Section 6 Multi-tenancy quality | Isolation assessment covers data, cache, queue, storage, job, export, telemetry, backup, and support access layers with tenant context propagation named | Isolation assessment artifact, or a Not run record with the owning phase named |
| Section 7 UI/UX and accessibility quality | Each surface names user, task, device context, permission level, connectivity assumptions, states, and error recovery, with WCAG 2.2 AA held as a candidate target pending confirmation | Surface record or mockup inspection record, or a Not run record with the owning phase named |
| Section 8 Testing and operations quality | Test design, test execution, pass or fail evidence, defect closure, and stakeholder acceptance stay separate records, and operations content covers monitoring, runbooks, incident response, backup, recovery, and capacity | Test or operations artifact path, or a Not run record with the owning phase named |
| Section 9 Cross-document quality | Terminology and identifiers stay consistent, each shared rule has one canonical home, links and diagrams verify through the checker, and each register row carries an owner and a next action | `python3 docs/tools/check_docs.py` output with OVERALL PASS and the link count |
| Section 10 Acceptance | The document carries an owner, purpose, scope, provenance, complete applicable content, traceable references, dispositioned review findings, and zero unreported critical contradictions | Acceptance record with approver, date, and scope, or an open contradiction list with C identifiers and owners |

Framework gates in [verification-gates.md](../04-agents-mcp-skills/verification-gates.md) run beside the section mapping for each phase that touches `docs/`. A0 records G-LINK, G-TRACE, G-ID-COVER, G-PHRASE, G-STANDARDS, G-PROSE, G-MOCKUP, and G-PDF results in the handoff gate table with command, output, date, and scope. [documentation-standards.md](documentation-standards.md) Section 5 pins the PDF builder invocation for the G-PDF evidence.

## 6. Handoffs and exceptions

Writers run one prompt pack phase per goal and stop at the phase gate. A0 writes the phase handoff to `_handoffs/PHASE-XX-handoff.md` from the handoff template pattern in the completed [Phase 00 handoff](../../_handoffs/PHASE-00-handoff.md). The handoff records completed work, incomplete work, agent evidence, documents, evidence claims, decisions, assumptions, unknowns, contradictions, risks, traceability changes, tool results, gate results, open questions, and next phase entry instructions. A0 fills the handoff with evidence and records gaps as gaps. A handoff with a failing mandatory gate reports Partially complete or Blocked.

A writer records missing specialist coverage with the exact wording `Not performed - agent unavailable` beside the affected gate, review, or document row. A0 carries the same wording into the handoff agent table and the gate table. A writer who runs work through a role-assigned general subagent records the role, the output, and the session evidence and uses the exception wording for the native-profile gap. The phase table and sequencing rules in [documentation-production-plan.md](../_discovery/documentation-production-plan.md) govern phase order and gate timing.

## 7. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 01 approval and change control rules with Sections 1 to 10 gate mapping | Pending A0 review |
