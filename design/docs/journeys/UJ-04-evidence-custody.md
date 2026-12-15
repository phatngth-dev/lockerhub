---
id: UJMAP-04
title: LockSys Journey Map UJ-04 Evidence Custody
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A3-product-business-analyst
  - A4-requirements-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "fa73ce1d76f67667f62b4e887778d5d1ac8c3d6a"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Journey Map UJ-04 Evidence Custody (UJMAP-04)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this map with input from the Product and Business Analyst (A3).
The Requirements Engineer (A4) and the Documentation Architect (A0) review this map. Writers restate journey UJ-04 from the
[user journeys catalog](../../../docs/02-business-analysis/user-journeys.md) (UJ-CAT) in map form. Writers contradict no UJ-CAT
content in this map. Screen IDs cite the [screen inventory](../screen-inventory.md) (UX-SCREENS). The
[service blueprints](../../../docs/02-business-analysis/service-blueprints.md) (SB-CAT) own the SB-04 surface sequence behind this map.
Actor IDs ACT-03, ACT-07, and ACT-11 come from the [persona and role catalog](../../../docs/01-product/persona-role-catalog.md).

Checker note for parallel writers: Phase 05 writers produce sibling UX files in the same run. The coordinator reruns
`python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Persona, trigger, and goal

| Item | Content |
|---|---|
| Lead persona | ACT-07 Law Enforcement Officer registers, deposits, transfers, and exports evidence |
| Supporting actors | ACT-11 Security Auditor reviews the custody trail and export records. ACT-03 Site Manager covers site faults at the bank |
| Trigger | ACT-07 registers one evidence item with a case number |
| Goal | Hold one evidence item through a tamper-evident custody chain from registration to governed export or release |
| Surfaces | Office web registration, trail, and export (SCR-OFF-015, SCR-OFF-016), kiosk at the evidence bank (SCR-KIOSK-009), clearance-gated access on each event |
| Completion evidence | Registration record, custody start event, clearance validation and denial records, deposit and transfer custody events with signatures, tamper and dispute records, export log, release event, append-only audit trail (corrections as compensating events; FR-042) |

Writers apply the door safety split at every custody door step. Software authorization validates role and clearance and issues
the door command. Hardware confirmation proves door actuation, door state, and occupancy change. SCR-KIOSK-009 writes the
custody event on the confirmation match and states no event complete on software intent. No role holds a clearance bypass.

## 2. Step table

| Step | Surface and screen | User action | System response | Physical confirmation point | Failure exit |
|---|---|---|---|---|---|
| 1 | Office web, SCR-OFF-015 | ACT-07 registers the item with case number and description (FR-037) | Custody starts at registration. The platform assigns a security-level compartment under FR-014 and writes the custody start event | None at registration. Compartment readiness comes from the device layer report | D2 security-level match: a compartment below the required security level exits assignment before any door command |
| 2 | Kiosk, SCR-KIOSK-009 with SCR-KIOSK-003 | ACT-07 presents the custody credential | The platform validates role and clearance (FR-039) and records the access attempt | None at presentation | D1 clearance failure denies access with HTTP 403, sends a security alert to ACT-07 and ACT-11, and writes the denial record. SCR-KIOSK-009 shows no custody content on denial. EX-06 repeated clearance failures lock the credential under FR-022, alert ACT-11, and ACT-07 recovers access through PROC-09 reissue under recorded approval |
| 3 | Device layer to kiosk and office web, SCR-KIOSK-009 and SCR-OFF-015 | ACT-07 deposits the item after the door observed open state and closes the door | Software authorization issues the door command. The platform writes the deposit custody event with signature protection (FR-038, FR-042) on confirmation | Hardware confirmation reports the assigned door open, the custody placement occupancy change, and door closure. The custody event completes on the match | EX-04 occupancy mismatch freezes the custody record, alerts ACT-07, and requires an ACT-07 inspection record before any release step (SCR-OPS-008). EX-03 door jam runs PROC-10 repair under ACT-07 visibility. The compartment stays out of assignment and the custody record carries the fault reference |
| 4 | Office web, SCR-OFF-015, and kiosk, SCR-KIOSK-009 | ACT-07 or a cleared receiver accesses, transfers, or reports storage condition through governed surfaces | The platform appends a custody event per access, transfer, condition note, tamper alert, and release (FR-038) and shows the full trail to ACT-07 and ACT-11 with no edit or delete action | Each transfer completes on its own hardware confirmation at the compartment. Writers state no transfer complete on intent | D3 tamper or condition event: the platform appends the event, alerts ACT-07 and ACT-11, and freezes transfers pending custodian disposition where policy requires. EX-10 disputed custody freezes transfers, preserves condition records from both parties, routes disposition to ACT-07 with ACT-11 visibility, and exports the chain with dispute records intact. EX-09 emergency opening: a named authorizer records reason and actors before the command (SCR-OPS-009), the platform writes the emergency event into the custody chain, and ACT-11 receives the alert |
| 5 | Office web, SCR-OFF-016 | ACT-07 exports the evidence record or releases the item | The platform compiles the export with custody chain and signatures in PDF, CSV, or JSON (FR-040), logs recipient, format, and actor, and appends the release custody event on release | None at export. Release closes the chain on the step 4 confirmation rule | D4 export recipient and format: ACT-11 visibility holds for audit exports. An uncleared actor receives denial with no custody content (SCR-OFF-015 DEN state, AC-022) |

## 3. Decision points

| ID | Step | Decision | Outcome |
|---|---|---|---|
| D1 | 2 | Clearance | Failure denies access with HTTP 403, a security alert to ACT-07 and ACT-11, and a denial record (FR-039). No role holds a bypass |
| D2 | 1 | Security-level match | A compartment below the required security level exits assignment before any door command |
| D3 | 4 | Tamper or condition event | The platform appends the event, alerts ACT-07 and ACT-11, and freezes transfers pending custodian disposition where policy requires |
| D4 | 5 | Export recipient and format | The platform logs recipient, format, and actor. ACT-11 visibility holds for audit exports |

## 4. Accessibility notes

Office web custody trail and export screens (SCR-OFF-015, SCR-OFF-016) carry text equivalents for status icons and full keyboard operation under WCAG 2.2 (Proposed) (A11Y-002, A11Y-004, AC-034). Export formats include CSV and JSON for assistive-technology review alongside PDF (A11Y-010). Kiosk custody steps on SCR-KIOSK-009 state door and clearance outcomes in text sentences (A11Y-007). Writers hold kiosk physical access details (reach ranges, guidance surfaces) as facility design inputs under FR-011 counting and the Section 811 locker rule cited in the process catalog. The commissioning record per unit carries the measured values (A11Y-009, AC-036).

## 5. Offline branch

Registration holds an online posture. An offline registration queue rule stays Unknown. Clearance validation fails closed in the Proposed default: no offline clearance grants door access, and SCR-KIOSK-009 with SCR-KIOSK-011 state the denial in text (SEC-009, AC-026). EX-07 power loss with an evidence door in transit: on restore the platform reconciles from the controller report plus an ACT-07 inspection (SCR-OPS-008). No custody event completes from software intent recorded before the loss (AC-012, AC-033). Export generation holds during a platform outage and resumes from the custody record. The platform logs the export at completion (step 5). Writers claim no offline custody event.

## 6. Trace

Writers trace this map to UJ-04 in UJ-CAT and SB-04 in SB-CAT. Writers trace screens to UX-SCREENS Section 3, Section 4, and Section 6. Criteria AC-004, AC-012, AC-022, AC-026, AC-028, AC-030, AC-031, and AC-033 verify the steps in this map. Emergency opening runs under the Proposed dual control default with the INV-30 against EX-09 contradiction recorded (AC-028). Execution evidence reads Unknown for every criterion in the [acceptance criteria catalogue](../../../docs/04-requirements/acceptance-criteria.md).

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the map Proposed and claim journey validation for zero rows.
