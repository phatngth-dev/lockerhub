---
id: UJMAP-03
title: LockSys Journey Map UJ-03 IT Asset Checkout and Check-in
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

# LockSys Journey Map UJ-03 IT Asset Checkout and Check-in (UJMAP-03)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this map with input from the Product and Business Analyst (A3).
The Requirements Engineer (A4) and the Documentation Architect (A0) review this map. Writers restate journey UJ-03 from the
[user journeys catalog](../../../docs/02-business-analysis/user-journeys.md) (UJ-CAT) in map form. Writers contradict no UJ-CAT
content in this map. Screen IDs cite the [screen inventory](../screen-inventory.md) (UX-SCREENS). The
[service blueprints](../../../docs/02-business-analysis/service-blueprints.md) (SB-CAT) own the SB-03 surface sequence behind this map.
Actor IDs ACT-03, ACT-04, and ACT-06 come from the [persona and role catalog](../../../docs/01-product/persona-role-catalog.md).

Checker note for parallel writers: Phase 05 writers produce sibling UX files in the same run. The coordinator reruns
`python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Persona, trigger, and goal

| Item | Content |
|---|---|
| Lead persona | ACT-04 End User (Customer) in the employee role borrows and returns assets |
| Supporting actors | ACT-06 IT Admin oversees asset records, charging lockers, and loan exceptions. ACT-03 Site Manager covers site-level faults |
| Trigger | The employee presents badge and PIN at the charging bank to borrow one asset |
| Goal | Borrow one charged asset for one loan period and return the asset in recorded condition |
| Surfaces | Kiosk at the charging bank (SCR-KIOSK-007, SCR-KIOSK-008), office web oversight (SCR-OFF-014), recipient experience loan confirmation (SCR-REC-008) |
| Completion evidence | Authorization record, battery reading, assignment record, door command issue, hardware confirmation, checkout record, reminder records, check-in record with condition outcome, asset status update |

Writers apply the door safety split at checkout and check-in. Software authorization validates the employee and the loan rule.
Hardware confirmation proves door actuation, door state, and occupancy change. SCR-KIOSK-007 states ladder steps in the strongest
observed evidence terms and states no step complete on command issue.

## 2. Step table

| Step | Surface and screen | User action | System response | Physical confirmation point | Failure exit |
|---|---|---|---|---|---|
| 1 | Kiosk, SCR-KIOSK-002 then SCR-KIOSK-007 | The employee presents badge and PIN | The platform checks checkout authorization (FR-032) and records a denial on failure. The kiosk states the denial in text with a non-colour error state (Proposed) | None at presentation | D1 authorization denial records the attempt, ends the journey at the kiosk, and directs the employee to ACT-06. EX-06 credential failure counts under FR-022. Lockout directs the employee to ACT-06 for credential recovery under PROC-09 |
| 2 | Kiosk, SCR-KIOSK-007 | The employee accepts the offered charged device or waits | The platform applies the battery check at or above 80 percent and assigns a charging compartment. On a low first device the platform offers an alternative charged device with the accepted device identity stated in text | None at assignment | D3 no available charging compartment: the platform notifies ACT-06 and states the wait in text on SCR-KIOSK-007. The platform records the unmet checkout |
| 3 | Device layer to kiosk, SCR-KIOSK-007 | The employee retrieves the device after the door observed open state and closes the door | Software authorization issues the door command. The platform holds the checkout record open until closure plus occupancy confirmation | Hardware confirmation reports the assigned door open, then occupancy change, then door closed. Checkout completes on the match | EX-02 wrong compartment opened blocks the checkout record and alerts ACT-03 with both compartment IDs (SCR-OFF-012). EX-03 door not closed after retrieval holds the checkout incomplete, alerts ACT-03, and completes the record on confirmed closure after ACT-08 clearance |
| 4 | Platform to kiosk and recipient experience, SCR-REC-008 | The employee reads the loan confirmation | The platform records the checkout, sends the loan confirmation on a second channel, and schedules the return reminder (FR-032) | None | Writers state no failure exit at this handoff in UJ-CAT. A confirmation delivery failure queues to the alternate channel in the tenant template set |
| 5 | Office web, SCR-OFF-014 | ACT-06 watches charging state and loan records (FR-031, FR-034) | The platform presents charging state, asset records, and reminder state with stale data marked in text | None | Overdue loan: reminders escalate per tenant schedule and ACT-06 owns borrower follow-up. Writers state no overdue duration. Tenant policy owns the value |
| 6 | Kiosk and device layer, SCR-KIOSK-008, then office web, SCR-OFF-014 | The employee returns the device to a compartment and closes the door | The platform validates condition, updates asset status, releases the compartment, and logs check-in (FR-033) | Hardware confirmation reports placement occupancy and door closure. Check-in completes on the match plus the condition outcome | D4 condition fault holds the borrower record and routes the asset to PROC-10 with ACT-06 disposition. EX-04 occupancy mismatch at return freezes the loan record and requires an ACT-06 inspection record (SCR-OPS-008) |

## 3. Decision points

| ID | Step | Decision | Outcome |
|---|---|---|---|
| D1 | 1 | Authorization | Denial records the attempt and ends the journey at the kiosk with a support direction to ACT-06 |
| D2 | 2 | Battery threshold | At or above 80 percent assigns the requested asset path. Below threshold offers an alternative charged device. Writers record the open question on the check subject (requesting asset battery or in-locker device battery) for the Domain Expert with the Embedded/IoT Engineer. SCR-KIOSK-007 states the battery outcome and the offered device identity in text either way |
| D3 | 2 | Charging compartment availability | No available charging compartment notifies ACT-06 and states the wait in text at the kiosk |
| D4 | 6 | Condition validation | Clean condition closes the loan. A condition fault holds the borrower record and routes the asset to PROC-10 with ACT-06 disposition |

## 4. Accessibility notes

Kiosk badge and PIN entry on SCR-KIOSK-002 runs in text with a non-colour error state (Proposed). Battery and wait outcomes appear as text sentences on SCR-KIOSK-007, covering the no-charging-locker branch. Loan confirmation on SCR-REC-008 reaches the employee on a second channel (recipient experience or email per tenant template) so the kiosk screen alone holds no sole copy. Screen reader labels state the compartment identity and the door instruction after a grant (A11Y-007, AC-035). Kiosk targets measure at least 44 by 44px in the high-contrast theme, the tactile keypad mirrors every PIN action, and audio prompts mirror screen text with zero PIN digits spoken (A11Y-006, A11Y-008).

## 5. Offline branch

Kiosk validation holds an online posture. Offline badge validation stays Unknown. Writers state the fail-closed Proposed default: a credential presented with no platform reach receives a denial, zero doors open, and the denial queues as an event (SCR-KIOSK-011, AC-026). Step 5 holds no loan state at the kiosk: network loss congests no loan state and the platform loan record holds server-side state. EX-01 device offline at return (step 6): the open loan record persists server-side, ACT-06 records on-site check-in verification where the device report fails (SCR-OFF-014, SCR-OPS-008), and the platform marks the evidence source in the record. Writers claim no offline checkout or check-in completion.

## 6. Trace

Writers trace this map to UJ-03 in UJ-CAT and SB-03 in SB-CAT. Writers trace screens to UX-SCREENS Section 4, Section 5, and Section 6. Criteria AC-004, AC-011, AC-018, AC-023, AC-026, AC-031, and AC-035 verify the steps in this map. Battery and door criteria carry hardware-in-loop flags in the [acceptance criteria catalogue](../../../docs/04-requirements/acceptance-criteria.md). Execution evidence reads Unknown for every criterion.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the map Proposed and claim journey validation for zero rows.
