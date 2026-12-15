---
id: UG-TENANT
title: LockSys Tenant Admin Guide (UG-TENANT)
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A3-product-business-analyst
  - A8-frontend-accessibility-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "63fc369c2c6f3a45f349abeb5e719f0576be693e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 26514:2022
  - ISO/IEC/IEEE 15289
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Tenant Admin Guide (UG-TENANT)

Status: Proposed. No live LockSys system backs the steps in this guide. Writers claim zero implementation evidence, zero test results, and zero approvals from this guide. The A18 Technical Documentation Engineer owns this guide with A3 product analysis input. The A3 Product and Business Analyst, the A8 Frontend and Accessibility Architect, and the A0 Documentation Architect review this guide.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial and support documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Who this guide serves

The Tenant Admin (ACT-02) uses this guide for one-tenant administration: account activation, users and roles, facility hierarchy, subscription and payment setup, billing review, assignment oversight, credential administration, and device acceptance handoffs. The Finance Manager (ACT-09) uses Section 7 for billing and invoice review under the finance grant. The Site Manager (ACT-03) leads zone acceptance in Section 9 and manual override application in Section 8. The Hardware Integrator (ACT-10) leads controller provisioning tests in Sections 5 and 9.

The [role navigation permission matrix](../../design/docs/role-navigation-permission-matrix.md) (UX-RBAC) fixes the grant per role per surface. ACT-02 holds Full grant inside one tenant on office web in IA-02 to IA-07, IA-09, and IA-10 own-tenant settings. ACT-02 holds IA-08 Evidence under an evidence clearance grant. The tenant selector shows the bound tenant and offers zero second tenant entry. Writers record CLI authority past office web parity for ACT-02 as an open discovery question in UX-RBAC Section 8 and state zero CLI task for ACT-02 in this guide.

Prior iteration: writers link the [prior tenant admin guide](../05-projects/locksys/09-user/tenant-admin-guide.md) as the earlier record for Tenant Admin (ACT-02) and Site Manager (ACT-03) tasks on frames M1, M2, and M10. This guide supersedes that prior guide for ACT-02 tasks and restates each step against the 69-ID screen inventory (57 priority plus 12 promoted appendix) with rebuilt frame files. Writers link the [prior user guide](../05-projects/locksys/09-user/user-guide.md) for recipient and courier task records the Tenant Admin (ACT-02) hands to holders at a site.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this guide.

## 2. Before you start

1. The Tenant Admin (ACT-02) holds a tenant admin grant inside the bound tenant before the first sign-in attempt.
2. The Tenant Admin (ACT-02) opens the activation notice link and completes account activation and MFA enrolment (SCR-REC-001) on first access.
3. The Tenant Admin (ACT-02) signs in on the office sign-in screen (SCR-OFF-001) for administration tasks and confirms the bound tenant in the top bar.
4. The Tenant Admin (ACT-02) stops at a tenant mismatch or not found response and reports the record identity to the platform grant path. The platform returns zero protected content on a foreign record identity (SEC-017, SEC-018).
5. The Tenant Admin (ACT-02) signs in again after session expiry and reopens the task inside the facet. The platform submits zero queued mutation after sign-in (SEC-002).

Access duties hold across every task in this guide:

- The Tenant Admin (ACT-02) enrols an MFA method with a non-SMS path where the tenant enables TOTP (FR-077 pattern in UJ-01). Writers hold channel choice as tenant policy.
- The Tenant Admin (ACT-02) assigns roles inside the one-tenant scope and records each grant with actor and timestamp.
- The Tenant Admin (ACT-02) suspends a departed user access through the user administration path and verifies the audit record. Writers state disable timing past the immediate-effect criterion in the screen inventory as Proposed.

Journey basis: [user journeys catalog](../02-business-analysis/user-journeys.md) (UJ-CAT) UJ-01 tenant onboarding carries the Tenant Admin (ACT-02) steps in Sections 3 to 6 and Section 9 of this guide. Screen basis: [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS) holds SCR-OFF rows for every task in this guide.

## 3. Activate the tenant admin account

Screens: SCR-REC-001 (account activation and MFA enrolment), SCR-OFF-001 (office sign-in and MFA enrolment). Frame: `17-identity-users.png` in the [mockup screens folder](../../design/mockups/screens/17-identity-users.png) for the identity surface, Proposed. The screen inventory assigns SCR-REC-001 a new frame in the Phase 05 mockup set and lists zero rebuilt frame file under the SCR-REC-001 identity in the appendix at issue.

1. The Tenant Admin (ACT-02) opens the activation notice link from the platform provisioning confirmation.
2. The Tenant Admin (ACT-02) checks account identity and tenant scope in text on the activation screen.
3. The Tenant Admin (ACT-02) enrols the MFA method and continues to office web.
4. The Tenant Admin (ACT-02) signs in on SCR-OFF-001 and confirms the bound tenant before the first administration task.

**Expected response.** The platform activates the default tenant admin account, records the MFA enrolment state, and opens the office web home under the bound tenant. An expired activation link returns an EXP state with a request path for a fresh link. Channel choice records as tenant policy per Section 2.

## 4. Register users, assign roles, and set MFA policy

Screen: SCR-OFF-005 (tenant users, roles, and MFA policy). Frame: `17-identity-users.png` in the [mockup screens folder](../../design/mockups/screens/17-identity-users.png), Proposed. The appendix maps the frame to SCR-OFF-028 in the rebuilt pack and the inventory main table maps SCR-OFF-005 to the same task family.

1. The Tenant Admin (ACT-02) opens tenant users, roles, and MFA policy (SCR-OFF-005) from the tenant administration menu.
2. The Tenant Admin (ACT-02) adds a user and reads user identity, role per user, and MFA enrolment state in the list.
3. The Tenant Admin (ACT-02) assigns one role per user inside the bound tenant scope.
4. The Tenant Admin (ACT-02) sets the MFA policy for the tenant and saves per setting.
5. The Tenant Admin (ACT-02) suspends access for a departed user and verifies the suspension on the user record and in the audit trail (SCR-OFF-019 in the platform admin guide).

**Expected response.** The platform records role grants inside the one-tenant scope with actor and timestamp. A role and scope mismatch returns HTTP 403 `forbidden` with zero protected content (SEC-011, SEC-012). Session expiry returns the sign-in again dialog and holds zero auto-submitted mutation.

## 5. Build the facility hierarchy

Screen: SCR-OFF-006 (facility hierarchy builder). Frames: `13-facilities-devices.png` in the [mockup screens folder](../../design/mockups/screens/13-facilities-devices.png) and `03-web-lockers-assignment.png` in the [mockup screens folder](../../design/mockups/screens/03-web-lockers-assignment.png), Proposed.

1. The Tenant Admin (ACT-02) opens the facility hierarchy builder (SCR-OFF-006) from the facility menu.
2. The Tenant Admin (ACT-02) creates Site, Zone, LockerBank, and LockerUnit records in hierarchy order (FR-008).
3. The Tenant Admin (ACT-02) sets compartment count and size class per LockerUnit record.
4. The Tenant Admin (ACT-02) reads the compliant locker count per facility against the FR-011 floor in text.
5. The Tenant Admin (ACT-02) corrects a missing size class or security level in place and replays the registration check before device steps.

**Expected response.** The platform records each hierarchy level with tenant scope and parent and child links. A compartment with a missing size class or missing security level fails registration validation and holds assignment at zero for the compartment. An ADA count below the FR-011 floor flags the facility in text and alerts the Site Manager (ACT-03). Section 9 states the zone acceptance hold. Writers state the FR-011 floor as at least 5 percent of lockers and no fewer than one of each locker type, with applicability per facility class Unknown pending the compliance owner.

## 6. Activate subscription and payment setup

Screen: SCR-OFF-009 (subscription activation and payment setup). Frame: `15-billing-invoices.png` in the [mockup screens folder](../../design/mockups/screens/15-billing-invoices.png), Proposed.

**Proposed pricing.** Writers label plan, price, and payment terms in this section Proposed. The commercial pricing and entitlements document and the usage metering and billing lifecycle document in Phase 14 (sibling writers, titles in words) own plan substance. Writers claim zero approved price from a frame.

1. The Tenant Admin (ACT-02) opens the billing menu at onboarding and opens subscription activation and payment setup (SCR-OFF-009).
2. The Tenant Admin (ACT-02) reads plan, payment method reference, and activation state in text with zero raw card data on screen.
3. The Tenant Admin (ACT-02) activates the plan and payment method.
4. The Tenant Admin (ACT-02) reads the activation confirmation and the plan feature scope on the tenant record.

**Expected response.** Provider confirmation activates the subscription and enables plan features under FR-050 and FR-055 to FR-058. A payment failure returns a PART state with activation pending and holds the assignment step at zero until payment setup completes (UJ-01 decision D4). Writers keep tenant subscription billing apart from locker rental charging in names and records across this guide.

## 7. Review billing, invoices, and usage charges

Screen: SCR-OFF-020 (billing, invoices, and usage charges). Frame: `15-billing-invoices.png` in the [mockup screens folder](../../design/mockups/screens/15-billing-invoices.png), Proposed.

1. The Tenant Admin (ACT-02) opens billing, invoices, and usage charges (SCR-OFF-020) from the billing menu.
2. The Tenant Admin (ACT-02) reads plan, invoice list, metering lines, and payment references in text.
3. The Finance Manager (ACT-09) joins the review under the finance grant and opens each invoice for charge detail.
4. The Finance Manager (ACT-09) compares usage metering lines under FR-059 against invoice totals under FR-056 and records the reconciliation result with the Tenant Admin (ACT-02).
5. The Tenant Admin (ACT-02) manages the payment method through the billing path and reads the updated reference back on screen.

**Expected response.** The platform shows plan, invoices, and usage charges scoped to the bound tenant with zero raw card data. Writers state revenue report depth past SCR-OFF-020 invoice review as a later inventory-only screen in the screen inventory Section 8. A stale billing view states the disconnect time in text and stops value patching until reconnection (STL state).

## 8. Oversee assignments and manual override pairs

Screens: SCR-OFF-013 (assignment and custody oversight), SCR-OFF-022 (rental oversight and manual override). Frame: `03-web-lockers-assignment.png` in the [mockup screens folder](../../design/mockups/screens/03-web-lockers-assignment.png), Proposed.

1. The Tenant Admin (ACT-02) opens assignment and custody oversight (SCR-OFF-013) and filters records by lifecycle.
2. The Tenant Admin (ACT-02) opens one assignment record and reads parcel, rental, asset, and evidence records apart by lifecycle.
3. The Site Manager (ACT-03) applies a manual override pair on the rental record (SCR-OFF-022): the Site Manager (ACT-03) releases the original assignment, creates the replacement assignment with a recorded reason, and confirms the affected holder notice state.
4. The Tenant Admin (ACT-02) reads the override pair, the recorded reason, and the settlement line after the Site Manager (ACT-03) completes the pair.

**Expected response.** The platform records the release record, the replacement assignment, and the holder notice as one pair. A partial outcome holds the pair open with completed and failed steps listed (PART state, SCR-OFF-022). An assignment record states compartment match on software authorization. Occupancy evidence states compartment contents on hardware readings. Section 11 states the evidence wording rule in full.

## 9. Accept devices and zones into service

Screens: SCR-OFF-007 (facility and device acceptance), SCR-OFF-008 (controller and device registry). Frame: `13-facilities-devices.png` in the [mockup screens folder](../../design/mockups/screens/13-facilities-devices.png), Proposed. The acceptance checklist carries a new-frame assignment in the screen inventory.

1. The Tenant Admin (ACT-02) opens facility and device acceptance (SCR-OFF-007) from the hierarchy builder or the device registry (SCR-OFF-008).
2. The Hardware Integrator (ACT-10) registers each controller and runs the provisioning test: one test door command, a door state report, an occupancy report, and a telemetry publish.
3. The Site Manager (ACT-03) accepts each zone on the acceptance screen and holds each zone with a remediation plan on record.
4. The Tenant Admin (ACT-02) reads accepted zones in enabled state and held zones in closed state after the Site Manager (ACT-03) records the acceptance decision.

**Expected response.** The platform enables assignment per accepted zone and holds the remainder (PART state). A provisioning test passes on matching confirmation across command outcome, door state, occupancy, and telemetry. A device offline result holds the device pending, alerts the Site Manager (ACT-03), and blocks assignment behind the controller until the test passes (EX-01). An ADA count below the FR-011 floor holds remaining zone opening behind a remediation plan recorded by the Site Manager (ACT-03). Writers state the full ADA commissioning check sequence in the hardware integrator guide (Phase 14 sibling, title in words) and in the site manager guide pointer.

## 10. Administer credentials and revocation oversight

Screen: SCR-OFF-018 (credential administration and revocation). Frame: `14-credentials-revocation.png` in the [mockup screens folder](../../design/mockups/screens/14-credentials-revocation.png), Proposed.

1. The Tenant Admin (ACT-02) opens credential administration and revocation (SCR-OFF-018) from the credential menu.
2. The Tenant Admin (ACT-02) reads credential list, holder, scope, and lockout and revocation state with zero credential value on screen.
3. The Tenant Admin (ACT-02) revokes a credential after holder verification through the support case path (SCR-OFF-021 in the support agent grant).
4. The Tenant Admin (ACT-02) issues a one-time replacement credential after revocation records complete and reads the denial log for the revoked credential.

**Expected response.** Revocation invalidates the credential in the platform record at once, terminates active sessions for the credential, and logs actor and time with zero reactivation path for the same credential (SEC-006 to SEC-008 pattern). Five failed presentations lock a credential and ten failures revoke the credential. The platform shows lockout and revocation state in text beside the credential record.

## 11. Exception paths

| Code | Exception the Tenant Admin (ACT-02) meets | Platform posture (Proposed) | Actor step |
|---|---|---|---|
| EX-05 | Duplicate hierarchy or compartment identity at registration | The platform rejects the duplicate record on the registration correlation identity and holds assignment at zero for the rejected record. | The Tenant Admin (ACT-02) corrects the duplicate identity in place and replays the registration check (Section 5). |
| EX-01 | Device offline at the provisioning test | The platform holds the device pending and blocks assignment behind the controller. | The Tenant Admin (ACT-02) holds zone acceptance open and hands the fault to the Hardware Integrator (ACT-10) and Site Manager (ACT-03) (Section 9). |
| EX-06 | Credential failure or lost credential report | The platform counts failures, locks at five, revokes at ten, and routes recovery through holder verification and revocation before replacement. | The Tenant Admin (ACT-02) opens credential administration (SCR-OFF-018) after the support case records holder verification (Section 10). |
| EX-08 | Rental expiry or overdue hold at tenant sites | The platform sends threshold notices per tenant schedule. Writers state hold timing values as Contradictory and hard-code zero value in this guide. | The Tenant Admin (ACT-02) hands the case to the Site Manager (ACT-03) for return handling under the site manager guide. |

Writers take EX-01 to EX-10 definitions from the [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-CAT) Section 2. Writers take payment failure handling from SCR-OFF-009 PART state in Section 6.

## 12. Evidence wording: assignment, command, door, and occupancy

Writers state the strongest observed evidence in each screen and record. The Tenant Admin (ACT-02) reads the wording at each stage as follows:

| Wording on screen or record | Evidence behind the wording | Advance the wording supports |
|---|---|---|
| Assignment recorded / assignment pending payment | Software authorization matched a compartment to one assignment, with payment state apart on subscription setup. | Assignment state only. Occupancy holds zero value from an assignment record. |
| Command submitted | The platform issued a door command with correlation identity and expiry. | Intent state only. |
| Device acknowledged | The controller accepted the command. | Acceptance state only. |
| Door observed open / door observed closed | The hardware report states door state for the assigned compartment. | Door state for the reported compartment. |
| Occupancy confirmed occupied / empty | The occupancy reading agrees with item state for the compartment. | Occupancy state for the reported compartment. |
| Deposit recorded / pickup recorded / rental released | Door closed plus occupancy confirmation joined the holder confirmation. | Business step completion for the joined record. |

Writers trace the wording rule to SCR-OPS-004 and SCR-REC-007 ladder states in the [screen inventory](../../design/docs/screen-inventory.md). A wrong-compartment report (EX-02) and an occupancy mismatch (EX-04) block the completion record, freeze the compartment, and alert the Site Manager (ACT-03) with both identities or both readings. The Tenant Admin (ACT-02) reads the block on oversight screens (SCR-OFF-010, SCR-OFF-013) and routes execution to site scope.

## 13. Escalation and related procedures

Escalation pointer: the Phase 14 support model and service catalog document (sibling writer, title in words) owns support tiers, service desk intake, and the escalation ladder for tenant cases. The [incident response and security operations document](../12-security/incident-response-and-security-operations.md) (SEC-IR) owns incident tiers Tier 1 to Tier 4 and containment order. The Tenant Admin (ACT-02) raises a support case to the Support Agent (ACT-12) base grant for lookup and case work and escalates site execution to the Site Manager (ACT-03) or the Maintenance Technician (ACT-08) under SEC-015. Writers state support tier thresholds and response clocks as Unknown pending the support model record.

Related runbooks from the [runbook index](../15-platform-operations/runbooks/index.md):

| Runbook | Use in this guide |
|---|---|
| [RB-01 Fleet offline](../15-platform-operations/runbooks/rb-01-device-fleet-offline.md) | Device fleet offline reports across tenant sites during acceptance or live operation (EX-01 at fleet scale). |
| [RB-02 Controller compromise](../15-platform-operations/runbooks/rb-02-controller-compromise.md) | Duplicate controller certificate or topic binding mismatch for one tenant controller. |
| [RB-04 Broker outage](../15-platform-operations/runbooks/rb-04-broker-outage.md) | Queue depth growth affecting tenant device reports or notifications. |
| [RB-05 Mass credential revocation](../15-platform-operations/runbooks/rb-05-mass-credential-revocation.md) | Mass lockout pattern or compromised credential set inside the bound tenant. |
| [RB-06 Door jam surge](../15-platform-operations/runbooks/rb-06-door-jam-surge.md) | Door fault surge at one tenant site. The Tenant Admin (ACT-02) hands execution to the Site Manager (ACT-03). |

## 14. Traceability and status note

Writers trace user tasks to FR-073, FR-076, and FR-077, facility tasks to FR-008 and FR-011, subscription tasks to FR-050 and FR-055 to FR-058, billing review to FR-055 to FR-060 and FR-085 to FR-090, assignment oversight to FR-012 to FR-017, and credential tasks to FR-018 to FR-024 in the screen inventory linked requirements. Writers trace screens to SCR-OFF-005 to SCR-OFF-009, SCR-OFF-013, SCR-OFF-018, SCR-OFF-020, SCR-OFF-022, and SCR-REC-001 in the [screen inventory](../../design/docs/screen-inventory.md), with rebuilt frame coverage in the screen inventory appendix for frames `03-web-lockers-assignment.png`, `13-facilities-devices.png`, `14-credentials-revocation.png`, `15-billing-invoices.png`, and `17-identity-users.png`. Writers trace journeys to UJ-01 and UJ-05 in the [user journeys catalog](../02-business-analysis/user-journeys.md). Writers trace grants to SEC-001, SEC-002, SEC-011, SEC-012, and SEC-017 to SEC-019 in UX-RBAC.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this guide Proposed and claim zero implementation evidence, zero test evidence, and zero approval from this guide.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 14 draft (UG-TENANT): account activation, users and roles, facility hierarchy, subscription activation, billing review, assignment oversight, device acceptance handoff, and credential oversight with SCR and frame ties, EX paths, and RB pointers | Pending A3, A8, and A0 review |
