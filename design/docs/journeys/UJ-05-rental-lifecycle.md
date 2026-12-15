---
id: UJMAP-05
title: LockSys Journey Map UJ-05 Rental and Reservation Lifecycle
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

# LockSys Journey Map UJ-05 Rental and Reservation Lifecycle (UJMAP-05)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this map with input from the Product and Business Analyst (A3).
The Requirements Engineer (A4) and the Documentation Architect (A0) review this map. Writers restate journey UJ-05 from the
[user journeys catalog](../../../docs/02-business-analysis/user-journeys.md) (UJ-CAT) in map form. Writers contradict no UJ-CAT
content in this map. Screen IDs cite the [screen inventory](../screen-inventory.md) (UX-SCREENS). The
[service blueprints](../../../docs/02-business-analysis/service-blueprints.md) (SB-CAT) own the SB-05 surface sequence behind this map.
Actor IDs ACT-02, ACT-03, ACT-04, and ACT-09 come from the [persona and role catalog](../../../docs/01-product/persona-role-catalog.md).

Checker note for parallel writers: Phase 05 writers produce sibling UX files in the same run. The coordinator reruns
`python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Persona, trigger, and goal

| Item | Content |
|---|---|
| Lead persona | ACT-04 End User (Customer) as renter requests, pays, accesses, extends, and returns |
| Supporting actors | ACT-02 Tenant Admin sets reservation policy for subscribers. ACT-03 Site Manager oversees assignment and manual overrides. ACT-09 Finance Manager reviews rental charges inside PROC-12 settlement |
| Trigger | ACT-04 requests one compartment for a stated term, at walk-up, through the recipient experience, or as a subscription-backed reservation |
| Goal | Hold one compartment for a stated term, access contents during the term, and close the rental with settlement |
| Surfaces | Kiosk, recipient experience, and office web (SCR-KIOSK-004, SCR-REC-002 to SCR-REC-005, SCR-OFF-022, SCR-OFF-020) |
| Completion evidence | Assignment audit event, payment bind record, credential activation record, access event series, metering records, renewal or override records, release record with hardware readings, settlement line records in PROC-12 |

Writers keep tenant subscription screens apart from locker rental screens in names and records on every surface in this map.
Writers apply the door safety split at access and return. Software authorization validates the rental and the credential.
Hardware confirmation proves door actuation on first access and door closure plus occupancy at return.

## 2. Step table

| Step | Surface and screen | User action | System response | Physical confirmation point | Failure exit |
|---|---|---|---|---|---|
| 1 | Kiosk, SCR-KIOSK-004, or recipient experience, SCR-REC-002, or office web for a subscription reservation, SCR-OFF-022 | ACT-04 states size, duration, and charging need | The platform auto-assigns a compartment (FR-012 to FR-016) and records the assignment audit event | None at assignment. Device layer reports compartment readiness and occupancy as assignment input | D1 no match: size, maintenance exclusion, charging need, and security level filter compartments before closest-zone preference (Assumption order in the process catalog). No match returns a no-assignment outcome on SCR-REC-002 or SCR-KIOSK-004 and records the unmet request for ACT-03 capacity review |
| 2 | Kiosk, SCR-KIOSK-004, and recipient experience, SCR-REC-003 then SCR-REC-004 | ACT-04 pays or binds an account subscription (FR-015, FR-050) and activates the QR or PIN credential (FR-018, FR-019) | The platform binds payment or account, starts metering on provider confirmation (FR-051), and delivers the credential to the recipient surface and the kiosk | None at bind. Credential delivery states the compartment identity and expiry in text (SCR-REC-004) | D2 payment failure holds the assignment in pending-payment state for a tenant-configured window. Writers record the window value as Unknown and hard-code no duration on any screen. EX-05 duplicate rental start from kiosk and recipient experience: the platform holds one active assignment per request correlation ID and rejects the duplicate start |
| 3 | Recipient experience to kiosk, SCR-KIOSK-010 with SCR-KIOSK-002 or SCR-KIOSK-003 | ACT-04 presents the credential at the assigned compartment | Software authorization validates the rental. Hardware confirmation proves door actuation on first access. The platform writes the access event and starts rental custody at confirmed access (AC-003) | Hardware confirmation reports the assigned door open on first access. Rental custody starts on that report, never on credential acceptance alone | EX-02 wrong compartment under a rental credential blocks the access record and alerts ACT-03 (SCR-OFF-012). EX-06 credential failure or lost credential applies FR-022 lockout. ACT-12 supports recovery and PROC-09 revocation precedes any replacement issue (FR-024, SCR-REC-010) |
| 4 | Recipient experience, SCR-REC-005 and SCR-REC-009 | ACT-04 accesses contents during the term and extends the rental under FR-015 where the rule allows | The platform meters usage (FR-051), sends term and renewal notices in text, and records access events | Each access during the term completes on door state plus occupancy confirmation at the assigned compartment (SCR-KIOSK-010) | D3 renewal or expiry: subscriber reservations renew under FR-015. Day-use assignments expire and auto-release under FR-016. Manual override by ACT-03 at any point releases the original assignment, creates a new assignment with reason, logs both, and notifies ACT-04 (FR-017, SCR-OFF-022). EX-03 door jam during the term routes ACT-08 repair under PROC-10, holds rental state, and ACT-03 reassigns under FR-017 where repair blocks access |
| 5 | Kiosk, SCR-KIOSK-010 return flow, then office web, SCR-OFF-020 | At return or day-use expiry ACT-04 removes contents and closes the door. ACT-09 reviews charges in PROC-12 settlement | The platform releases the compartment (FR-016) on closure plus occupancy evidence, closes metering, and passes charges to PROC-12. A Reservation opens no door and transfers no custody at any point in this journey | Hardware confirmation reports closure and occupancy empty at return. Release completes on the match plus the return inspection outcome | D4 return inspection: clean closure releases the compartment. Damage records photos and holds the settlement line for ACT-03 disposition under PROC-12. EX-08 expiry with contents remaining notices ACT-04 at configured thresholds and routes contents to PROC-08 at term end. Writers state no grace duration. Tenant policy owns the value |

## 3. Decision points

| ID | Step | Decision | Outcome |
|---|---|---|---|
| D1 | 1 | Assignment match | Size, maintenance exclusion, charging need, and security level filter compartments. No match returns a no-assignment outcome |
| D2 | 2 | Payment bind | Provider confirmation starts metering. Payment failure holds the assignment pending-payment for a tenant-configured window (value Unknown) |
| D3 | 4 | Renewal, expiry, or override | Subscriber reservations renew (FR-015). Day-use assignments expire and auto-release (FR-016). An ACT-03 manual override completes as a pair with a recorded reason and holder notification (FR-017) |
| D4 | 5 | Return inspection | Clean closure releases the compartment. Damage records photos and holds the settlement line for ACT-03 disposition under PROC-12 |

## 4. Accessibility notes

Rental request flows on SCR-REC-002 and SCR-KIOSK-004 offer size and duration choices in text with price and term stated before payment confirmation (Proposed) (A11Y-004, A11Y-006, AC-035). Credential delivery reaches ACT-04 on the recipient surface and at the kiosk, so screen-only access holds no sole copy and no credential value renders before the wallet gate on SCR-REC-004 (A11Y-007). Expiry and release notices on SCR-REC-009 arrive in text form with a second channel per tenant template. FR-011 ADA compartment counts give the renter a reachable compartment option where facility counts apply. Kiosk reach and guidance details stay facility design inputs under the A11Y-009 commissioning record.

## 5. Offline branch

EX-01 device offline at the bank holds new assignments to the offline controller and keeps live rental records server-side. Writers state no offline assignment completion and no offline rental access rule. Credential presentation with no platform reach receives a denial under the fail-closed Proposed default and zero doors open (SCR-KIOSK-011, SEC-009, AC-026). Writers hold the offline branch Unknown until the Security Engineer with the System Architect owns the offline rule. Payment provider outage at step 2 holds the bind in pending-payment state until callback reconciliation. EX-05 duplicate starts deduplicate on the request correlation ID on reconnect (AC-025 class).

## 6. Trace

Writers trace this map to UJ-05 in UJ-CAT and SB-05 in SB-CAT. Writers trace screens to UX-SCREENS Section 3, Section 5, and Section 6. Criteria AC-001, AC-003, AC-005, AC-006, AC-007, AC-018, AC-025, AC-026, AC-031, and AC-035 verify the steps in this map. Access and return criteria carry hardware-in-loop flags in the [acceptance criteria catalogue](../../../docs/04-requirements/acceptance-criteria.md). Execution evidence reads Unknown for every criterion.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the map Proposed and claim journey validation for zero rows.
