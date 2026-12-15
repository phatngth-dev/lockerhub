---
id: REQ-CHGLOG
title: LockSys Requirements Change Log (REQ-CHGLOG)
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

# LockSys Requirements Change Log (REQ-CHGLOG)

Owner: A4-requirements-engineer. Reviewers: A3-product-business-analyst, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. This log records requirement-affecting rulings and changes for LockSys Phase 04. Writers apply the change procedure in [requirements-management-plan.md](requirements-management-plan.md) (REQ-MGMT) Section 7 and the approval rules in [approval-and-change-control.md](../00-governance/approval-and-change-control.md) (GOV-CHG). Writers keep this log append-only: a superseding change receives a new CHG row that references the superseded row, and writers keep superseded text intact.

Checker note for parallel writers: Phase 04 writers produce sibling requirements documents in the same run. Writers cite sibling Phase 04 rows by identifier label until the phase gate confirms sibling paths. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. How to read this log

| Column | Meaning |
|---|---|
| CHG ID | One sequential identifier, CHG-01 onward. Writers recycle zero identifier. |
| Date | The date of the ruling or the date the A4 engineer seeds the row in this log. Seed rows carry 2026-12-15; the cited handoff or catalog carries the ruling record. |
| Requirement IDs affected | Adopted FR and NFR identifiers, Phase 04 gap families (SR, SYS, IFR, DEV, SEC, PRI, SAF, A11Y, AC), or upstream labels (GOAL, OUT, NEED, PROC, BR, INV, SM) where the ruling moves a trace link and no requirement row yet exists. |
| Change | The ruling in one sentence, with the governing default where writers hold a Proposed default. |
| Rationale | The evidence or conflict that forced the ruling, with a pointer to the owning document or handoff. |
| Owner | The accountable role for the ruling. The owner closes the row with a decision-log record. |
| Status | Open, Recorded, or Closed. Recorded means a handoff or catalog records the ruling and a sponsor decision-log entry still stands absent. Closed needs a decision-log entry with a name and a date. |

Writers mark zero seed row Closed. No sponsor approval record exists for the rulings in this log at seed time, so each row stays Open or Recorded under the GOV-CHG approval rule.

## 2. Seeded change entries

| CHG ID | Date | Requirement IDs affected | Change | Rationale | Owner | Status |
|---|---|---|---|---|---|---|
| CHG-01 | 2026-12-15 | FR-001 to FR-090; NFR-001 to NFR-038; all gap families (scope denominator) | Writers state the vertical-slice count as Unknown and the 544-or-more slice claim as Contradictory under contradiction C-10. Writers base requirement counts on the adopted sets FR-001 to FR-090 and NFR-001 to NFR-038 and count zero slice denominator. | No slice catalog and zero VS identifier exist in tracked sources. Per-module labels sum short of the printed 544 total. The Phase 00 handoff records the count Unknown and the claim Contradictory; the [business glossary](../02-business-analysis/business-glossary.md) carries the same bound. | A6-domain-module-architect | Open. Count stays Unknown until a catalog with a counting unit lands. |
| CHG-02 | 2026-12-15 | NFR-001 to NFR-038; SYS gap series | Writers hold the .NET 8 runtime baseline as Contradictory under contradiction C-13. Writers write zero runtime requirement as Approved against .NET 8; runtime and lifecycle requirements stay Proposed pending a runtime ADR under DEC-P00-03. | Microsoft support for .NET 8 LTS ended 2026-11-10, before the 2026-12-15 freeze date, and .NET 10 LTS runs to 2028-11-14. The Phase 00 handoff records C-13 with the System Architect as owner. | System Architect (A5) with the sponsor | Open. Blocking effect: platform lifecycle and support NFR rows carry no Approved runtime target. |
| CHG-03 | 2026-12-15 | GOAL-01 to GOAL-08; SR gap series; NEED-01 to NEED-32 (trace links) | The product vision document owns the GOAL namespace GOAL-01 to GOAL-08. The [stakeholder needs register](../02-business-analysis/stakeholder-needs.md) cites the same eight labels with matching titles. Writers add zero second goal series. | The Phase 02 handoff ruling 1 records the namespace decision and the coordinator title check. [product-vision.md](../01-product/product-vision.md) Section 5 carries the goal rows. | A3-product-business-analyst; A0 confirms labels at integration | Recorded in the Phase 02 handoff. Sponsor approval stands absent. |
| CHG-04 | 2026-12-15 | OUT-01 to OUT-11; SR and SYS gap series; KPI-11 trace | The [business problem and outcomes](../02-business-analysis/business-problem-and-outcomes.md) document owns the OUT namespace OUT-01 to OUT-11. KPI-11 on support resolution traces to OUT-02 at label strength and holds no dedicated OUT record. | The Phase 02 handoff ruling 2 records the namespace decision and the KPI-11 gap. A sponsor outcome for support enters through an amendment, and writers cite zero invented OUT row. | A3-product-business-analyst | Recorded in the Phase 02 handoff. Gap stays open under REQ-TRACE coverage. |
| CHG-05 | 2026-12-15 | PROC-01 to PROC-13; STEP-01 to STEP-15; SYS and FR trace links | The [business process catalog](../02-business-analysis/business-process-catalog.md) owns PROC-01 to PROC-13 as lifecycle processes. Writers cite vertical step order as STEP-01 to STEP-15 from the vertical catalog and cite zero step label as a PROC row. | The vertical catalog first minted PROC-01 to PROC-15 with step meanings that clash with lifecycle meanings. The Phase 02 handoff ruling 3 records the rename to STEP labels. Phase 03 domain documents cite the numeric PROC identifiers. | A3-product-business-analyst; A0 reconciled labels at the Phase 02 gate | Recorded in the Phase 02 handoff. |
| CHG-06 | 2026-12-15 | SM-DOOR, SM-PARCEL, SM-RENTAL, SM-EVIDENCE, SM-KEY, SM-ITASSET, SM-CRED, SM-ASSIGN, SM-MAINT, SM-DEVICE; DEV and SAF gap series; FR trace links | Named state-machine identifiers control trace links. Writers cite SM-DOOR and the nine sibling named machines from the [state machine index](../03-domain/state-machines/index.md) and cite zero numeric SM-01 to SM-09 label. The door machine names align the digital and physical track vocabularies, and aggregate names AGG-01 to AGG-13 control over command-target names pending consolidation. | Phase 03 drafts first cited numeric machine labels and two track vocabularies. The [Phase 03 handoff](../../_handoffs/PHASE-03-handoff.md) Section 8 rulings 1 to 3 record the rename, the name alignment in the compartment door machine, and the open consolidation of event command targets against aggregate names at Phase 04 trace work. | A6-domain-module-architect | Recorded in the Phase 03 handoff. Command-target consolidation stays open as a Phase 04 trace task. |
| CHG-07 | 2026-12-15 | INV-30; BR-23; EX-09; SEC and SAF gap series; FR-039 (adjacent access control) | Writers hold dual control open. INV-30 states unconditional two-person emergency access with a recorded reason, door-state records before and after, and post-action review. EX-09 in the process catalog states a second witness where tenant policy requires dual control and marks the per-tenant policy Unknown. Writers write the two-person rule as the Proposed default and record tenant variance as an open question for the security ruling. | [business-invariants.md](../03-domain/business-invariants.md) INV-30 and the process catalog EX-09 disagree on whether tenant policy varies the control. The Phase 03 handoff Section 7 and Section 11 record the tension with the Information Security Lead (A12) as ruling owner, due at Phase 04 entry. | A12-security-architect (Information Security Lead) | Open. Blocking effect: SEC and SAF emergency-access rows carry the Proposed default and no tenant variance rule. |
| CHG-08 | 2026-12-15 | FR-026, FR-028, FR-029; BR-07 (custody timing slice); EX-08; SYS and FR gap series | Writers hold parcel hold, reminder, grace, and auto-return timing values Contradictory and hard-code zero value. FR-028 states auto-return after 7 days; a module default states a 72 hour hold with grace. Writers cite the contradiction from each timing-bearing requirement row until the Domain Expert ruling lands. | The process catalog EX-08 and the Phase 03 handoff Section 7 record the 72 hour against 7 day conflict in the C-58 family with the Domain Expert and Product Manager as owners. | Domain Expert with Product Manager (A3 input) | Open. Blocking effect: overdue, reminder, and auto-return rows state the state gate and no duration value. |
| CHG-09 | 2026-12-15 | FR-018 to FR-024; BR-16; INV-21; EX-01 and EX-06 legs; DEV and SEC gap series | Writers hold the offline fail-closed Proposed default: no cached credential opens a door without platform validation, and no offline deposit, pickup, checkout, or check-in confirmation issues from intent alone. Writers record the offline acceptance limit, cache validity window, and revocation-lag bounds as Unknown. | BR-16 in the [business rules catalog](../02-business-analysis/business-rules-catalog.md), INV-21 in the invariants catalogue, and the Phase 03 handoff Sections 6, 7, and 11 record the default with the Compliance Officer (A13 function) and Security Engineer as ruling owners, due before Phase 06 architecture content. | Compliance Officer (A13) with A12 review; Security Engineer owns the ruling record | Recorded as a Proposed default in Phase 02 and Phase 03 catalogs. Ruling stays open. |

## 3. Open items carried forward

| Item | CHG rows | Next action | Owner |
|---|---|---|---|
| Slice catalog with a counting unit | CHG-01 | Build the catalog or retire the 544 claim through a decision record | A6-domain-module-architect |
| Runtime ADR under DEC-P00-03 | CHG-02 | Record a runtime decision (.NET 10 LTS or a funded support extension) before implementation claims | System Architect (A5) with the sponsor |
| Support outcome record | CHG-04 | Add a dedicated OUT row by amendment or accept the OUT-02 label trace in a decision record | A3-product-business-analyst with the sponsor |
| Domain event command-target consolidation against AGG names | CHG-06 | Consolidate command targets at Phase 04 trace work and update REQ-TRACE rows | A6-domain-module-architect with A4 |
| Dual-control ruling (INV-30 against EX-09) | CHG-07 | Record whether tenant policy varies dual control, with compensating audit conditions | A12-security-architect |
| Hold timing ruling | CHG-08 | Name one governing hold, reminder, grace, and auto-return set and state tenant override rights | Domain Expert with Product Manager |
| Offline credential ruling | CHG-09 | Record cache expiry, revocation-lag bounds, and queued-confirmation rules or confirm fail-closed operation | Security Engineer with A12 and A13 |

Writers append each new ruling as a CHG row. Writers mark a row Closed only with a decision-log entry that names the approver, the date, and the scope, per GOV-CHG Section 4.

## 4. Evidence and status note

Writers mark this log Proposed. Seed rows restate rulings from the Phase 00 to Phase 03 handoffs and catalogs named in the rationale column. Test evidence for this log: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A4-requirements-engineer | Initial Phase 04 requirements change log CHG-01 to CHG-09 | Pending A3, A14, and A0 review |
