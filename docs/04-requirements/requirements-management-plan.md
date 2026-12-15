---
id: REQ-MGMT
title: LockSys Requirements Management Plan (REQ-MGMT)
status: draft
owner: A4-requirements-engineer
reviewers:
  - A3-product-business-analyst
  - A14-qa-verification-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "eb3634b0407fa0130c44d4e6c085a266e0733d8b"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Requirements Management Plan (REQ-MGMT)

Owner: A4-requirements-engineer. Reviewers: A3-product-business-analyst, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim sponsor approval for zero requirements in this plan.

## 1. Purpose and scope

The Requirements Engineer (A4) sets the requirements taxonomy, identifier formats, mandatory attributes, status lifecycle, priority rule, change procedure, and tooling for LockSys Phase 04. Writers apply this plan to the sibling Phase 04 documents: stakeholder requirements, system requirements, functional requirements, nonfunctional requirements, interface and device requirements, security, privacy, safety, and accessibility requirements, and acceptance criteria. Writers apply [approval-and-change-control.md](../00-governance/approval-and-change-control.md) (GOV-CHG) for change, contradiction, and approval rules. Writers apply [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for evidence vocabulary and the trace chain. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 04 writers produce sibling requirements documents in the same run. Writers cite sibling Phase 04 rows by identifier label until the phase gate confirms sibling paths. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim. Link checks on sibling files stay transient during the parallel run.

## 2. Baseline adoption statement

Writers adopt the software requirements specification (SRS) functional set FR-001 to FR-090 and the SRS nonfunctional set as the functional baseline for LockSys. The SRS carries FR-001 to FR-090 in fifteen groups in Sections 6.1 to 6.15 and the NFR set in Section 7. Writers keep each adopted identifier and each adopted statement stable. Phase 04 adds gap requirements only: a new requirement enters a sibling document where a stakeholder need, a business rule, an invariant, a process exception, or a state-machine failure path holds no adopted FR or NFR row. Writers renumber zero adopted row. Writers rewrite zero adopted statement in this phase; a writer who needs a statement change opens a change record under Section 7 and appends a row to [requirements-change-log.md](requirements-change-log.md) (REQ-CHGLOG).

The NFR baseline holds one known defect. The SRS prints identifier NFR-016 on two rows: tenant capacity (500 or more tenants) and device capacity (10,000 or more devices). Writers adopt both rows as printed and cite the pair as NFR-016a and NFR-016b in trace prose where a reader must separate the rows. Writers assign no new identifier inside NFR-001 to NFR-100. Gap NFR rows start at NFR-101 under Section 4. The sponsor or the System Architect corrects the duplicate through a decision record; writers fix zero duplicate silently.

Adopted NFR rows carry source-stated targets with status Proposed (Untested; source status: Not measured) in the SRS. Writers repeat zero adopted target as an Approved target. A writer who states a performance, capacity, availability, or recovery target without an approved definition, a measurement boundary, and evidence records the target as Proposed. Phase 04 activity 9 of the phase prompt governs this rule.

## 3. Requirement taxonomy

Writers classify every LockSys requirement in one family. A requirement that spans two families carries one primary family and one trace link to the secondary family document.

| Family | Prefix | Scope | Sibling Phase 04 home |
|---|---|---|---|
| Business requirement | (goal and outcome labels) | Sponsor goals GOAL-01 to GOAL-08 and stakeholder outcomes OUT-01 to OUT-11; writers mint zero business-requirement identifier in Phase 04 | Trace home: [requirements-traceability-matrix.md](requirements-traceability-matrix.md) (REQ-TRACE) |
| Stakeholder requirement | SR | One testable statement per stakeholder need NEED-01 to NEED-32 in the [stakeholder needs register](../02-business-analysis/stakeholder-needs.md) | Stakeholder requirements document |
| System requirement | SYS | End-to-end operated-service behaviour across office web, approved app surfaces, CLI, public and partner API, device gateway, and the hardware boundary | System requirements document |
| Functional requirement | FR | One observable service function per statement; adopted rows FR-001 to FR-090 plus gap rows FR-091 onward | Functional requirements document |
| Interface requirement | IFR | One contract between two named parties: surface to platform, partner to platform, platform to provider, or platform to device gateway | Interface and device requirements document |
| Device requirement | DEV | One controller, reader, sensor, or actuator behaviour per hardware model class, with capability evidence per model | Interface and device requirements document |
| Security requirement | SEC | Authentication, authorisation, credential, command, and audit controls, with a negative test per control | Security, privacy, safety, and accessibility requirements document |
| Privacy requirement | PRI | Personal-data minimisation, retention, legal hold, export, and disposal per data class | Security, privacy, safety, and accessibility requirements document |
| Safety requirement | SAF | Door actuation guards, emergency access, maintenance lockout, and physical-state mismatch handling | Security, privacy, safety, and accessibility requirements document |
| Accessibility requirement | A11Y | WCAG behaviour per surface, including kiosk reach, focus order, and screen reader labels | Security, privacy, safety, and accessibility requirements document |
| Nonfunctional requirement | NFR | One measurable quality statement with workload, percentile or boundary, environment, evidence method, and target status | Nonfunctional requirements document |
| Acceptance criterion | AC | One pass or fail check bound to one requirement identifier, with a verification method and an evidence record name | Acceptance criteria document |

## 4. Identifier formats

Writers assign each requirement one stable identifier. Writers recycle zero identifier. Writers retire an identifier through a supersession record under GOV-CHG Section 3; the retired text stays in place with a pointer to the replacement row.

| Series | Format | Numbering rule |
|---|---|---|
| Adopted FR | FR-001 to FR-090 | Adopted from the SRS baseline. Writers keep each number and each statement. |
| Gap FR | FR-091 onward | Writers assign FR-091, FR-092, and onward in the functional requirements document. Writers assign zero gap number inside FR-001 to FR-090. |
| Adopted NFR | NFR-001 to NFR-038 | Adopted from the SRS baseline. Identifier NFR-016 names two source rows; writers cite NFR-016a and NFR-016b in trace prose. Numbers NFR-039 to NFR-100 stay unassigned and reserved. |
| Gap NFR | NFR-101 onward | Writers assign NFR-101 onward in the nonfunctional requirements document. |
| SR | SR-001 onward | Writers assign in stakeholder-need order NEED-01 to NEED-32 in the stakeholder requirements document. |
| SYS | SYS-001 onward | Writers assign in process order PROC-01 to PROC-13 in the system requirements document. |
| IFR | IFR-001 onward | Writers assign per named interface in the interface and device requirements document. |
| DEV | DEV-001 onward | Writers assign per device behaviour and model class in the interface and device requirements document. |
| SEC | SEC-001 onward | Writers assign per security control in the security, privacy, safety, and accessibility requirements document. |
| PRI | PRI-001 onward | Writers assign per data class and privacy duty in the same document. |
| SAF | SAF-001 onward | Writers assign per physical-safety guard in the same document. |
| A11Y | A11Y-001 onward | Writers assign per surface and WCAG criterion in the same document. |
| AC | AC-001 onward | Writers assign one acceptance criterion row per check in the acceptance criteria document. Each AC row names the requirement identifier the check verifies. |

Writers cite identifiers with the family prefix, a hyphen, and a three-digit number. Writers cite a range with the word "to", for example FR-012 to FR-017. Writers cite the adopted NFR duplicate as NFR-016a or NFR-016b where the prose must separate the two source rows, and cite NFR-016 where the prose covers both rows.

## 5. Mandatory attributes

Each requirement row in a Phase 04 sibling document carries ten attributes. A row that lacks one attribute fails the GOV-CHG Section 3 requirements-quality gate and stays Proposed with the missing attribute recorded as Unknown.

| Attribute | Rule |
|---|---|
| ID | One identifier from Section 4. The row names zero second identifier as the primary key; secondary family rows carry trace links, not a second primary ID. |
| Statement | One testable statement. The writer uses MUST or MUST NOT for a binding rule and names the actor, the condition, and the failure result. The writer states no second obligation in the same row; a second obligation receives a second row with a trace link. |
| Rationale | The reason the service needs the statement, in one or two sentences tied to a goal, an outcome, a need, a rule, or an invariant identifier. |
| Source | The upstream record in words plus its identifier: a NEED row, a PROC row, a BR row, an INV row, a named state machine, an adopted FR or NFR row, or a decision record. The writer names no archive path in the row. |
| Owner | One accountable role name from the decision-rights matrix. The owner approves changes to the row. Consulted roles hold no approval right over the row. |
| Priority | Unknown until the sponsor prioritizes under Section 6. The SRS Must, Should, and Could label stays a source label in the source column and counts as no sponsor priority. |
| Status | One lifecycle value from Section 6. Writers never collapse two lifecycle values into one cell. |
| Acceptance ref | The AC identifier or identifier range in the acceptance criteria document that verifies the row. A row with no AC ref records "AC assignment pending" and counts as a coverage gap in REQ-TRACE. |
| Verification method | One method from the set test, inspection, analysis, or demonstration, plus the evidence record the method produces. A hardware-bound row names the device profile record or hardware-in-loop evidence the method needs. |
| Trace links | Upstream identifiers (goal, outcome, need, process, rule, invariant, state machine) and downstream identifiers (system, functional, interface, device, security, privacy, safety, accessibility, and nonfunctional rows plus AC rows). Each trace link resolves to a row in the named document or carries an Unknown record with a reason. |

Each NFR row carries three further fields in the nonfunctional requirements document: the workload and percentile or measurement boundary, the environment, and the target approval status (Proposed target, according to Section 2). Each SEC row carries one negative case: a cross-tenant access attempt, a rejected credential, an expired door command, or a denied custody access, with the expected denial result.

## 6. Status lifecycle and priority rule

Writers advance each requirement along one lifecycle: Proposed, then Approved, then Implemented, then Verified, then Tested. Writers never collapse two steps. Evidence for an earlier step counts as no evidence for a later step.

| Status | Entry evidence the writer records | Who records the step |
|---|---|---|
| Proposed | The row, its rationale, its source, and its verification method stand in a Phase 04 sibling document. | Requirement owner (A4 for Phase 04 rows) |
| Approved | A sponsor record in the canonical decision log names the approver, the approval date, the approved version, and the approval scope for the requirement or the requirement set. A technical review pass confers no stakeholder approval. | Sponsor, through the canonical decision log; A4 updates the status field |
| Implemented | A named implementation artifact (code path, configuration key, or device firmware record) carries the statement. Presence of an artifact proves existence; behaviour still needs verification evidence. | Implementing owner |
| Verified | Identifiable evidence supports the statement: a source symbol, a configuration record, an approved requirement record, or a reproducible observation, cited beside the row. | Verification owner (A14) |
| Tested | A verification result stands by command, test name, report, and result. A proposed test strategy counts as no test result. | A14 qa verification engineer |

Approval rule: a requirement reaches Approved through a sponsor record in the canonical decision log and through no other record. Writers mark every Phase 04 requirement Proposed at issue on 2026-12-15. The tracked repository holds zero product implementation evidence, so writers claim Implemented, Verified, and Tested for zero rows in this phase.

Priority rule: writers record priority as Unknown until the sponsor prioritizes. The sponsor records a priority order in the canonical decision log with a name and a date. A4 then updates the priority field per row and appends a CHG row to REQ-CHGLOG. Writers rank no requirement in Phase 04. The Must, Should, and Could labels on adopted SRS rows stay source labels and confer no sponsor priority.

## 7. Change procedure

Writers change a requirement through GOV-CHG. The proposer opens a change with a named owner, a named approver, the affected requirement identifiers, and the evidence for the change. Reviewers return section findings to the owner. The owner dispositions each finding. The accountable approver accepts or rejects the revised version, and the record names the approver, the date, and the scope. Writers record each accepted decision in the canonical decision log at [decision-log.md](../00-governance/decision-log.md).

After the decision-log entry lands, the owner updates each affected requirement row, each trace row in REQ-TRACE, and each status field. The owner appends one row to REQ-CHGLOG per change, with the CHG identifier, the date, the affected requirement identifiers, the change, the rationale, the owner, and the status. REQ-CHGLOG is append-only: writers add a new row for a superseding change, reference the superseded CHG identifier, and keep the old row intact. A change with no decision-log entry, no REQ-CHGLOG row, or no trace update stays open.

Contradictions follow GOV-CHG Section 2. Writers preserve both positions beside their sources, mark the claim Contradictory, and cite the contradiction identifier from each affected requirement row until a resolver closes the entry with evidence, a name, and a date. Writers delete no position from a log.

## 8. Tooling and checker gates

Writers keep requirements in Markdown tables under `docs/04-requirements/`. Writers run the tracked gate checker from the repository root:

```text
python3 docs/tools/check_docs.py
```

The checker must end OVERALL: PASS at the phase gate. Two gates constrain requirements work in this plan:

- G-TRACE samples traceability-matrix rows end to end. Each sampled row needs a resolvable source label, an existing requirement identifier, and an existing test hook. REQ-TRACE rows therefore name only identifiers that stand in a sibling document, in the SRS baseline, or in a Phase 02 or Phase 03 catalog, and name the AC row or record Unknown with a reason.
- G-ID-COVER requires every requirement-inventory identifier to appear in the SRS, a module file, or the contradiction log. Writers keep adopted FR and NFR identifiers unchanged so inventory traces survive restatement in sibling documents.

Writers record gate output and the link count in the phase handoff. G-PROSE stays a manual stop-slop pass. Writers write active sentences with a named actor, state specifics (identifiers, dates, counts) in place of vague praise, and keep requirement cells free of filler adverbs. The coordinator reruns the checker at integration because Phase 04 writers work in parallel; a transient failure on a sibling file during the parallel run counts as no gate result either way.

## 9. Evidence and status note

Writers mark this plan Proposed. Test evidence for this plan: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A4-requirements-engineer | Initial Phase 04 requirements management plan REQ-MGMT | Pending A3, A14, and A0 review |
