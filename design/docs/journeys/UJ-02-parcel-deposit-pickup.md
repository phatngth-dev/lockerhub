---
id: UJMAP-02
title: LockSys Journey Map UJ-02 Parcel Deposit and Pickup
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

# LockSys Journey Map UJ-02 Parcel Deposit and Pickup (UJMAP-02)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this map with input from the Product and Business Analyst (A3).
The Requirements Engineer (A4) and the Documentation Architect (A0) review this map. Writers restate journey UJ-02 from the
[user journeys catalog](../../../docs/02-business-analysis/user-journeys.md) (UJ-CAT) in map form. Writers contradict no UJ-CAT
content in this map. Screen IDs cite the [screen inventory](../screen-inventory.md) (UX-SCREENS). The
[service blueprints](../../../docs/02-business-analysis/service-blueprints.md) (SB-CAT) own the SB-02 surface sequence behind this map.
Actor IDs ACT-03, ACT-04, ACT-05, and ACT-12 come from the [persona and role catalog](../../../docs/01-product/persona-role-catalog.md).

Checker note for parallel writers: Phase 05 writers produce sibling UX files in the same run. The coordinator reruns
`python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Persona, trigger, and goal

| Item | Content |
|---|---|
| Lead persona | ACT-05 Courier deposits and collects returns. ACT-04 End User (Customer) receives and picks up |
| Supporting actors | ACT-03 Site Manager handles site exceptions. ACT-12 Support Agent owns customer cases, including lost credentials and damage claims |
| Trigger | A sender pre-registers one parcel for pickup at one bank |
| Goal (courier) | Deposit one parcel and confirm the deposit on hardware evidence |
| Goal (recipient) | Retrieve the parcel with a valid credential and confirm removal on hardware evidence |
| Surfaces | Operator field application or PWA and kiosk for the courier (SCR-OPS, SCR-KIOSK), recipient experience and kiosk for pickup (SCR-REC, SCR-KIOSK) |
| Completion evidence | Assignment audit event, deposit confirmation with hardware readings, recipient notice record, credential validation record, retrieval confirmation, survey trigger record, and on the overdue branch escalation and return-to-sender audit events |

Writers apply the door safety split at every door step. Software authorization validates the actor and assignment and issues the
door command. Hardware confirmation proves door actuation, door state, and occupancy. A step completes on a confirmation match.
Writers state ladder wording on SCR-OPS-004 and SCR-REC-007 in the strongest observed evidence terms. No screen states the door
opened on command issue alone.

## 2. Step table

| Step | Surface and screen | User action | System response | Physical confirmation point | Failure exit |
|---|---|---|---|---|---|
| 1 | Sender surface to platform API (no human screen in UX-SCREENS) | The sender pre-registers the parcel | The platform generates the assignment code (FR-025) and records recipient identity | None | Offline pre-registration behaviour stays Unknown. Writers state no offline assignment rule for this step |
| 2 | Operator application or kiosk, SCR-OPS-002 and SCR-OPS-003 (kiosk variant SCR-KIOSK-005) | ACT-05 scans the assignment code or enters the code | The platform validates the courier and auto-assigns a compartment (FR-012, FR-026) | None at assignment. The assigned compartment identity appears in text on SCR-OPS-003 before any command | D1 no matching compartment: the platform returns a no-assignment outcome and routes ACT-05 to ACT-03 handling on SCR-OFF-012 |
| 3 | Device layer to operator screens, SCR-OPS-004 (kiosk variant SCR-KIOSK-005) | ACT-05 places the parcel after the door observed open state, closes the door, and confirms placement | Software authorization issues the door command. The platform records the deposit on door-closed plus occupancy confirmation and starts the hold period | Hardware confirmation reports the assigned door open, then door closed, then occupancy occupied. The deposit record completes on the match of all three readings | EX-02 wrong compartment opened blocks the deposit record and alerts ACT-03 with both identities. EX-03 door jam or door not closed holds the step, blocks a second command, and opens a PROC-10 task for ACT-08. EX-04 occupancy mismatch freezes parcel state for an inspection record plus fresh hardware confirmation (SCR-OPS-008) |
| 4 | Platform to recipient experience, SCR-REC-006 | ACT-04 reads the pickup notice | The platform sends the pickup notice with credential data and records the notice delivery | None | A notice delivery failure queues to the alternate channel in the tenant template set and records the queue state (FR-072 class) |
| 5 | Recipient experience to kiosk, SCR-KIOSK-002 and SCR-KIOSK-003, then SCR-KIOSK-006 | ACT-04 presents the QR code or PIN at the kiosk | The platform validates credential and assignment (FR-018, FR-019, FR-027) and issues the door command on success | None at presentation. Validation alone opens no door in the UI wording. SCR-REC-007 states "credential accepted" for this step | D3 credential failure counts under FR-022. Repeated failure locks the credential and the kiosk states the support path to ACT-12 (SCR-REC-010). EX-06 lost credential: ACT-12 verifies the holder on an approved channel, the platform revokes the lost credential (FR-024), and ACT-03 approval supports a one-time replacement |
| 6 | Device layer to platform and recipient screens, SCR-KIOSK-006 and SCR-REC-007 | ACT-04 removes the parcel and closes the door | The platform records retrieval on empty occupancy confirmation and triggers the survey prompt (FR-027) | Hardware confirmation reports door open for the assigned compartment, then door closed, then occupancy empty. Pickup completes on the match | EX-03 door not closed after removal holds the pickup incomplete for ACT-08 clearance followed by confirmed closure. EX-04 occupancy mismatch freezes parcel state (SCR-OFF-012) |
| 7 | Office web, SCR-OFF-012, to operator screens, SCR-OPS-005 | ACT-03 initiates return-to-sender at the governing return point. ACT-05 collects the parcel | The platform sends threshold and escalation notices (FR-028) and logs the return on collection confirmation (FR-029) | Collection completes on door-closed plus occupancy confirmation at the assigned compartment, with the same ladder wording as step 3 | EX-08 timing stays Contradictory (72 hour module default against 7 day FR-028). Writers apply no hard-coded hold value on any screen. A damage claim (FR-030 class) routes ACT-04 to SCR-REC-010 and ACT-12 case handling with deposit and pickup evidence preserved |

## 3. Decision points

| ID | Step | Decision | Outcome |
|---|---|---|---|
| D1 | 2 | Assignment outcome | A matching compartment assigns. No matching compartment routes ACT-05 to ACT-03 handling |
| D2 | 3 | Hardware match | Door-open confirmation for a different compartment (EX-02) blocks the deposit record and alerts ACT-03 |
| D3 | 5 | Credential validation | Success issues the door command. Failure counts under FR-022 and offers the ACT-12 support path after lockout thresholds |
| D4 | 7 | Overdue handling | Threshold notices escalate per tenant schedule. Return-to-sender starts at the governing hold value, which writers record as Contradictory with no hard-coded value |

## 4. Accessibility notes

Kiosk credential entry on SCR-KIOSK-002 and SCR-KIOSK-003 offers PIN entry as an alternative to QR scanning (Proposed). Screens state each state change in text and show a timeout notice before hold expiry at the kiosk. Pickup notices on SCR-REC-006 carry compartment location in text, never in a map image alone. ADA-compliant compartments per FR-011 (at least 5 percent, no fewer than one of each type) give ACT-04 a reachable bank option where the facility counts apply (A11Y-009, AC-036). Kiosk targets, the tactile keypad, and audio prompts follow A11Y-006 to A11Y-008. Audio cues support door state where the kiosk hardware provides them. Writers hold audio provision as Unknown per device profile. Screen reader labels on SCR-REC-007 state the ladder step, the locker identity, and the PIN alternative (A11Y-007, AC-035).

## 5. Offline branch

Writers state offline behaviour as Unknown for credential presentation, deposit confirmation, and store-and-forward. The Proposed default fails closed: no cached credential opens a door without a platform-validated, unexpired command. Step by step: EX-01 device offline at the bank holds the assignment pending, offers a compartment behind a connected controller where one exists, and alerts ACT-03. Writers claim no offline deposit confirmation. The operator queue on SCR-OPS-006 holds action reports and denial events and completes no custody step. EX-07 power or network loss between open and close reconciles on restore from the controller report plus an ACT-03 inspection record (SCR-OPS-008, PROC-11). Zero steps complete from pre-loss intent (AC-012, AC-026, AC-033).

## 6. Trace

Writers trace this map to UJ-02 in UJ-CAT and SB-02 in SB-CAT. Writers trace screens to UX-SCREENS Section 4, Section 5, and Section 6. Criteria AC-001, AC-002, AC-007, AC-011, AC-012, AC-015, AC-018, AC-023, AC-025, AC-026, AC-031, and AC-033 verify the steps in this map. Door and occupancy criteria carry hardware-in-loop flags in the [acceptance criteria catalogue](../../../docs/04-requirements/acceptance-criteria.md). Execution evidence reads Unknown for every criterion.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the map Proposed and claim journey validation for zero rows.
