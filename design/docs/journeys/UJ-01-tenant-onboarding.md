---
id: UJMAP-01
title: LockSys Journey Map UJ-01 Tenant Onboarding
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

# LockSys Journey Map UJ-01 Tenant Onboarding (UJMAP-01)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this map with input from the Product and Business Analyst (A3).
The Requirements Engineer (A4) and the Documentation Architect (A0) review this map. Writers restate journey UJ-01 from the
[user journeys catalog](../../../docs/02-business-analysis/user-journeys.md) (UJ-CAT) in map form. Writers contradict no UJ-CAT
content in this map. Screen IDs cite the [screen inventory](../screen-inventory.md) (UX-SCREENS). The
[service blueprints](../../../docs/02-business-analysis/service-blueprints.md) (SB-CAT) own the SB-01 surface sequence behind this map.
Actor IDs ACT-01, ACT-02, ACT-03, and ACT-10 come from the [persona and role catalog](../../../docs/01-product/persona-role-catalog.md).

Checker note for parallel writers: Phase 05 writers produce sibling UX files in the same run. The coordinator reruns
`python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Persona, trigger, and goal

| Item | Content |
|---|---|
| Lead persona | ACT-01 Platform Admin creates and configures the tenant. ACT-02 Tenant Admin receives the tenant, onboards users, builds the facility, and activates billing |
| Supporting actors | ACT-10 Hardware Integrator provisions devices. ACT-03 Site Manager accepts the facility |
| Trigger | The sponsor approves one new tenant for platform operation |
| Goal | Open one tenant that holds users, one facility, accepted devices, and one active subscription |
| Surfaces | Office web (SCR-OFF), CLI (SCR-CLI), recipient experience for account activation (SCR-REC-001) |
| Completion evidence | Tenant created audit event, configuration change records, device acceptance event with hardware confirmation, role grant records, subscription activation record |

## 2. Step table

| Step | Surface and screen | User action | System response | Physical confirmation point | Failure exit |
|---|---|---|---|---|---|
| 1 | Office web, SCR-OFF-003 | ACT-01 submits slug, organization, and plan (FR-001) | The platform validates slug uniqueness, creates the tenant, applies isolation, and writes the audit event | None. No door moves in this step | D1 slug collision: the platform rejects the duplicate and returns the conflicting tenant record to ACT-01 (EX-05) |
| 2 | Office web, SCR-OFF-004 | ACT-01 applies branding, feature flags, and SLA parameters (FR-002 to FR-004) | The platform stores each setting under the tenant record and writes a change record per setting | None | A save failure holds the prior confirmed value and reports the failure to ACT-01 |
| 3 | CLI, SCR-CLI-002 | ACT-01 or an operator repeats or verifies provisioning through the CLI for a second environment or a partial-setup repair | The CLI writes through the platform API and holds no separate tenant store. Audit coverage matches the office web path | None | Partial CLI failure: the platform lists completed and failed steps. The operator reruns the failed step in place and confirms state with ACT-02 |
| 4 | Platform to office web, SCR-OFF-002 | ACT-01 opens the created tenant | The platform provisions the default tenant admin and lists the tenant as configured | None | Writers state no failure exit at this handoff in UJ-CAT. A missing default admin routes ACT-01 back to SCR-CLI-002 verification |
| 5 | Office web, SCR-OFF-005 | ACT-02 registers users, assigns roles, and enforces MFA (FR-073, FR-076, FR-077) | The platform records role grants and MFA enrolment per user | None | A role assignment outside the ACT-02 grant returns a denial with no protected content (SCR-OFF-005 DEN state) |
| 6 | Office web, SCR-OFF-006 and SCR-OFF-008; CLI, SCR-CLI-003 | ACT-02 builds Site, Zone, LockerBank, and LockerUnit (FR-008). ACT-10 registers controllers and proves telemetry and one test door cycle per PROC-03 | The platform records the hierarchy, binds devices, and records the test result. Assignment enables per accepted zone | Test door cycle: hardware confirmation reports door actuation and state for the test compartment. The journey counts the test complete on that report, never on command issue | EX-01 device offline at the provisioning test: the platform holds the device pending, alerts ACT-03, and blocks assignment behind the controller until the PROC-03 confirmation passes. ADA count below the FR-011 floor flags the facility and ACT-03 records a remediation plan before opening remaining zones |
| 7 | Recipient experience, SCR-REC-001 | ACT-02 activates the default tenant admin account and completes MFA enrolment | The platform records the activation and the MFA enrolment | None | An expired activation link states EXP on SCR-REC-001 and routes ACT-02 to ACT-01 for a fresh link. Writers state no resend rule in UJ-CAT |
| 8 | Office web, SCR-OFF-009 and SCR-OFF-007 | ACT-02 activates subscription and payment (FR-050, FR-055 to FR-058). ACT-03 accepts the facility | The platform stores the payment method and confirms activation on the provider callback. Acceptance enables assignment per accepted zone | None at activation. Device acceptance at step 6 already rests on the test hardware report | D4 payment outcome: provider confirmation activates the subscription. A failure holds the tenant inactive and returns ACT-02 to payment setup |

## 3. Decision points

| ID | Step | Decision | Outcome |
|---|---|---|---|
| D1 | 1 | Slug collision | The platform rejects the duplicate and returns the conflicting tenant record to ACT-01 |
| D2 | 3 | CLI path selection | The operator chooses the office web path for one tenant setup and the CLI path for repeatable rollout or repair. Audit coverage holds equal on both paths |
| D3 | 6 | Facility acceptance | ACT-03 accepts per zone. The platform enables assignment per accepted zone and holds the remainder |
| D4 | 8 | Payment outcome | Provider confirmation activates the subscription. A failure holds the tenant inactive and returns ACT-02 to payment setup |

Tenant suspension exit (FR-005): ACT-01 suspends the tenant with a recorded reason on SCR-OFF-002. New assignments stop.
Live custody and rental records persist.

## 4. Accessibility notes

Writers carry the UJ-CAT accessibility notes into screen requirements. Office web forms on SCR-OFF-003, SCR-OFF-004, and SCR-OFF-005 carry labels, error text in text form beside the field, and full keyboard operation under WCAG 2.2 (Proposed) (A11Y-002, A11Y-004, AC-034). MFA enrolment on SCR-REC-001 offers a non-SMS path where the tenant enables TOTP (FR-077). Tenant policy owns the channel choice. CLI output on SCR-CLI-002 and SCR-CLI-003 states outcomes in plain text lines and keeps progress and errors off standard output (A11Y-010, AC-019). Writers claim no WCAG compliance for any screen in this journey. The governing WCAG version stays Contradictory per C-71 and checks run to the WCAG 2.2 AA candidate with OD-07 open (A11Y-001, AC-037).

## 5. Offline branch

Office web and CLI work holds an online posture in SB-01. Writers state no offline tenant creation, configuration, or role grant rule. A settings save failure holds the prior confirmed value (step 2). A partial CLI failure lists the failed step for rerun in place (step 3). EX-01 at the provisioning test holds the device in provisioning-pending state, and ACT-10 repeats the test after restore (step 6). A provider outage at step 8 holds activation in a pending state until the platform confirms on callback reconciliation. Writers claim no offline completion for any step in this journey.

## 6. Trace

Writers trace this map to UJ-01 in UJ-CAT and SB-01 in SB-CAT. Writers trace screens to UX-SCREENS Section 3 and Section 7. Criteria AC-006, AC-008, AC-016, AC-019, AC-020, AC-021, and AC-034 verify the steps in this map. Execution evidence for every criterion reads Unknown in the [acceptance criteria catalogue](../../../docs/04-requirements/acceptance-criteria.md).

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the map Proposed and claim journey validation for zero rows.
