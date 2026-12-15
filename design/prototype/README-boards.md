---
id: DS-PROTO
title: LockSys Prototype Boards
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A18-technical-documentation-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "93cfea0"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Prototype Boards

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed. The installed OpenPencil CLI (0.18.0) exposes no frame-navigation or prototype-linking tool, so writers ship step-order boards instead of clicks. Product code owns click behaviour. Writers claim no clickable prototype.

## Board orders

| Flow | Step order (frames) | Entry | Exit evidence |
|---|---|---|---|
| Deposit | 05 operator offline queue (when offline) → 04 operator deposit steps 1-5 | Courier credential accepted | Door-closed plus occupied reports for the assigned locker |
| Pickup (recipient) | 06 recipient pickup support path → pickup ladder on reissue | Expired credential banner | Door-closed plus empty compartment reports |
| Kiosk pickup | 07 kiosk steps 1-4 | Welcome panel Begin pickup | Closed plus empty reports; timeout keeps session unconfirmed |
| Assignment | 03 web lockers checks → confirm → 04 deposit ladder | Parcel manifest registered | Binding created, then SM-ASSIGN lifecycle owns the compartment |
| Sync replay | 05 offline queue → reconnect sequence (board 10 rules) | Controller reconnects | Fresh reports reconcile; discrepancies open for ACT-03 |

## Developer handoff notes per board

- 02 web dashboard: KPI cards count sample rows only. Review actions open the exception detail (no frame yet; Phase 06 builds it).
- 03 web assignment: confirm writes the binding; override (FR-017) records actor, reason, and replaced candidate.
- 04 deposit: stepper text follows the wording ladder on page 01. Jammed-door variant keeps compartment context.
- 05 offline: Queued means device storage. Retry timing values stay tenant policy until device evidence lands.
- 07 kiosk: session wipe timer is a sample value. Vendor-owned areas need labelling in the vendor UI contract before build.
- 08 pricing: every rate stays a labelled Assumption. Metering-start ruling gates the pay action.
- 09 evidence: export writes the signed bundle. Disposal needs three gates in order.
