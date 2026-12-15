---
id: DS-JOURNEYS
title: LockSys Journey Maps
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A3-product-business-analyst
  - A0-documentation-architect
source_baseline:
  repository_commit: "93cfea0"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO 9241-210
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Journey Maps

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed. Page 11 of the design pack renders these lanes. Writers restate Phase 02 journeys UJ-01 to UJ-05 and Phase 03 processes PROC-01 to PROC-13 without contradiction. Hold-timing values stay Contradictory placeholders.

| Journey | Persona | Steps as screens draw them | Decision points | Failure exits |
|---|---|---|---|---|
| UJ-01 Tenant onboarding | Platform admin, tenant admin | Tenant record (WEB), facility hierarchy (WEB), device pairing (WEB/OPS), health verification (WEB) | Plan features enable at subscription record | Partial setup repaired in place; tenant state confirmed before facility steps |
| UJ-02 Parcel deposit and pickup | Courier, recipient | Deposit ladder (OPS), notification, pickup ladder (REC/KIOSK) | Assignment checks; credential validity | Door jam to EX-03, expired credential to support path, unclaimed to return path |
| UJ-03 IT asset checkout | Employee, IT admin | Kiosk badge plus PIN, battery rule check, charging locker opens | Battery at 80 percent or higher where hardware reports it; alternative device offered below threshold | No charging locker notifies IT admin; custody logs per SM-ITASSET |
| UJ-04 Evidence custody | Evidence officer, auditor | Register, transfer, access, return, legal hold (WEB) | Clearance per access; hold blocks disposal | Broken chain link reports first bad event; export carries the gap record |
| UJ-05 Rental lifecycle | Renter, site manager, finance | Reserve, bind payment, metered stay, return, settle (REC/WEB) | Metering start tension (PROC-06 against BR-24) | Overdue lines price separately; failed renewal timing stays Unknown |

## Reading rules

- Writers mark the physical confirmation step in every journey. Software steps before it read as intent, sent, or acknowledged.
- Writers route every failure exit to its Phase 02 exception class (EX-01 to EX-10) and its Phase 03 machine.
- Writers keep offline branches visible: queue on device, send no success claim, reconcile on reconnect (SCR-OPS-OFFL).
