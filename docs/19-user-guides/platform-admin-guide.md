---
id: UG-PLATFORM
title: LockSys Platform Admin Guide (UG-PLATFORM)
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

# LockSys Platform Admin Guide (UG-PLATFORM)

Status: Proposed. No live LockSys system backs the steps in this guide. Writers claim zero implementation evidence, zero test results, and zero approvals from this guide. The A18 Technical Documentation Engineer owns this guide with A3 product analysis input. The A3 Product and Business Analyst, the A8 Frontend and Accessibility Architect, and the A0 Documentation Architect review this guide.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial and support documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Who this guide serves

The Platform Admin (ACT-01) uses this guide for platform scope work: tenant creation and suspension, tenant configuration, plan and entitlement administration, feature flags, device registry oversight, and audit oversight. The Security Auditor (ACT-11) uses Section 9 for audit search and export under an auditor grant. The Finance Manager (ACT-09) joins Section 8 for plan and billing review. The Hardware Integrator (ACT-10) leads device provisioning tests in Section 7 handoffs and holds a separate integrator procedure outside this guide.

The [role navigation permission matrix](../../design/docs/role-navigation-permission-matrix.md) (UX-RBAC) fixes the grant per role per surface. ACT-01 holds Full grant in platform scope on office web and Assigned administration commands on the CLI inside the same platform scope. ACT-01 holds tenant-internal work under a selected tenant context. ACT-01 holds Evidence (IA-08) under an evidence clearance grant. A tenant-internal task without a selected tenant context has no landing area in this guide.

Prior iteration: writers link the [prior tenant admin guide](../05-projects/locksys/09-user/tenant-admin-guide.md) as the record of the earlier tenant-side task set. This guide supersedes the platform portions of that prior guide for ACT-01 tasks and restates each step against the 69-ID screen inventory (57 priority plus 12 promoted appendix). The [prior user guide](../05-projects/locksys/09-user/user-guide.md) covers end user and courier tasks and holds no platform task.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this guide.

## 2. Before you start

1. The Platform Admin (ACT-01) holds a platform admin grant with a named approver and grant dates on record before the first sign-in attempt.
2. The Platform Admin (ACT-01) signs in on the office sign-in screen (SCR-OFF-001) and completes MFA enrolment on first sign-in.
3. The Platform Admin (ACT-01) confirms the tenant context shown in the top bar before the Platform Admin (ACT-01) opens a tenant record. Tenant identity resolves before content loads (SEC-001, SEC-017).
4. The Platform Admin (ACT-01) selects one tenant in the tenant selector before tenant-internal work. The Platform Admin (ACT-01) expects facets, dashboard values, and queries to re-resolve to the selected tenant.
5. The Platform Admin (ACT-01) stops at a permission denied message and requests the grant through the platform grant path. The Platform Admin (ACT-01) expects a denial message to name the denial and the next valid action with zero protected content.

Access duties hold across every task in this guide:

- The Platform Admin (ACT-01) keeps the MFA method current and re-enrols after a device change.
- The Platform Admin (ACT-01) signs in again after session expiry and reopens the task inside the facet. The platform submits zero queued mutation after sign-in (SEC-002).
- The Platform Admin (ACT-01) records a reason on suspension, entitlement, and flag changes. The platform writes an audit record with actor, tenant, endpoint, and trace identity and zero credential values (SEC-025, SEC-026).

Journey basis: [user journeys catalog](../02-business-analysis/user-journeys.md) (UJ-CAT) UJ-01 tenant onboarding carries the Platform Admin steps in Sections 3 to 6 of this guide. Screen basis: [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS) holds SCR-OFF and SCR-CLI rows for every task in this guide.

## 3. Create a tenant

Screens: SCR-OFF-002 (platform tenant list and selector), SCR-OFF-003 (create tenant). Frames: `12-tenants-onboarding.png` in the [mockup screens folder](../../design/mockups/screens/12-tenants-onboarding.png) and `02-web-dashboard.png` in the [mockup screens folder](../../design/mockups/screens/02-web-dashboard.png). Both frames carry Proposed status.

1. The Platform Admin (ACT-01) opens the office sign-in screen (SCR-OFF-001) and signs in with MFA.
2. The Platform Admin (ACT-01) opens the tenant list (SCR-OFF-002) and searches the tenant slug before creation.
3. The Platform Admin (ACT-01) opens the create tenant screen (SCR-OFF-003) and enters slug, organization, and plan.
4. The Platform Admin (ACT-01) submits the tenant record and reads the result in text beside the affected field.
5. The Platform Admin (ACT-01) opens the new tenant record from the duplicate response and works from the existing record after a slug collision.

**Expected response.** The platform creates one tenant per slug, applies tenant isolation, provisions the default tenant admin, and writes the tenant created audit event. A duplicate slug returns an error beside the slug field with the conflicting tenant record named. The Tenant Admin (ACT-02) receives the provisioning confirmation on the tenant admin channel.

## 4. Configure a tenant: branding, feature flags, and SLA parameters

Screen: SCR-OFF-004 (tenant configuration). Frame: `12-tenants-onboarding.png` in the [mockup screens folder](../../design/mockups/screens/12-tenants-onboarding.png), Proposed.

1. The Platform Admin (ACT-01) selects the tenant in the tenant selector (SCR-OFF-002) and confirms the tenant context in the top bar.
2. The Platform Admin (ACT-01) opens tenant configuration (SCR-OFF-004).
3. The Platform Admin (ACT-01) sets branding values and saves per setting.
4. The Platform Admin (ACT-01) sets feature flag states per plan and saves per setting.
5. The Platform Admin (ACT-01) sets SLA parameters and saves per setting.
6. The Platform Admin (ACT-01) reopens the configuration screen and reads each saved value back before the Platform Admin (ACT-01) hands the tenant to the Tenant Admin (ACT-02).

**Expected response.** The platform records each change with actor and timestamp. A failed save holds the prior confirmed value and shows the error beside the affected setting (PART state). Flag states carry the plan scope the Platform Admin (ACT-01) set. Writers label plan and entitlement values Proposed in Section 8. Writers claim zero approved pricing from this guide.

## 5. Repeat or verify provisioning from the CLI

Screens: SCR-CLI-001 (CLI sign-in and session status), SCR-CLI-002 (tenant provisioning commands), SCR-CLI-004 (read-back verification and export commands). The screen inventory cites existing frame C1 for the CLI command sets. The rebuilt frame pack holds zero CLI frame file in the `design/mockups/screens/` listing at issue.

1. The Platform Admin (ACT-01) signs in through the CLI device grant (SCR-CLI-001) and selects the profile for the target environment.
2. The Platform Admin (ACT-01) runs the tenant provisioning command set (SCR-CLI-002) for a repeat rollout or a partial-setup investigation.
3. The Platform Admin (ACT-01) reads the step list with completed and failed steps in text on standard error.
4. The Platform Admin (ACT-01) reruns the failed step in place after a partial failure.
5. The Platform Admin (ACT-01) runs read-back verification (SCR-CLI-004) and confirms tenant state with the Tenant Admin (ACT-02).

**Expected response.** The CLI writes tenant records through the platform API and writes zero tenant record outside the API. Audit coverage holds equal on the office web path and the CLI path. A partial failure lists each completed step and each failed step for rerun. Writers state keychain handling as a fail-closed Proposed rule: keychain absence exits with code 3 and zero plaintext fallback (SEC-004). Writers state CLI authority parity past office web parity as Unknown for platform scope in UX-RBAC Section 8.

## 6. Suspend and reactivate a tenant

Screen: SCR-OFF-002 (platform tenant list and selector, tenant status column). Frame: `12-tenants-onboarding.png` in the [mockup screens folder](../../design/mockups/screens/12-tenants-onboarding.png), Proposed. The screen inventory lists tenant offboarding and data export as a later inventory-only screen with zero v1 entry point, state set, or frame in Sections 3 to 7. Writers claim zero offboarding sequence in v1 from this guide.

1. The Platform Admin (ACT-01) opens the tenant list (SCR-OFF-002) and filters the tenant by status.
2. The Platform Admin (ACT-01) opens the tenant record and reads plan, organization, and current status in text.
3. The Platform Admin (ACT-01) records the suspension reason and suspends the tenant.
4. The Platform Admin (ACT-01) confirms the status change on the tenant record and on the audit event.
5. The Platform Admin (ACT-01) records the reactivation reason and reactivates the tenant after the suspension cause clears.

**Expected response.** The platform stops new assignments for a suspended tenant and preserves live custody and rental records. The platform writes tenant suspended and tenant reactivated audit events. The Security Auditor (ACT-11) receives a copy of suspension events under the audit grant in Section 9.

## 7. Oversee the device registry

Screens: SCR-OFF-008 (controller and device registry), SCR-CLI-003 (facility and controller provisioning commands). Frames: `13-facilities-devices.png` in the [mockup screens folder](../../design/mockups/screens/13-facilities-devices.png) for the registry view, Proposed. The provisioning test outcome panel carries a new-frame assignment in the screen inventory.

1. The Platform Admin (ACT-01) opens the device registry (SCR-OFF-008) under the selected tenant context.
2. The Platform Admin (ACT-01) reads controller identity, tenant binding, telemetry state, and firmware and protocol fields for the device profile.
3. The Platform Admin (ACT-01) hands the provisioning test task to the Hardware Integrator (ACT-10) and reads the test outcome panel after the Hardware Integrator (ACT-10) reports the result.
4. The Platform Admin (ACT-01) holds assignment enablement at zero behind a controller outside accepted state.

**Expected response.** The platform binds one controller to one bank at a time and enables assignment behind a controller in accepted state. A provisioning test passes on matching confirmation across test command outcome, door state report, occupancy report, and telemetry record. A device offline result holds the device pending and alerts the Site Manager (ACT-03) (EX-01). The Platform Admin (ACT-01) reads a command submitted state on software issue and a door observed open state on hardware report. Section 11 states the evidence wording rule in full.

## 8. Administer plans and entitlements

Screen: SCR-OFF-020 (billing, invoices, and usage charges) for review under platform scope. Frames: `15-billing-invoices.png` in the [mockup screens folder](../../design/mockups/screens/15-billing-invoices.png) and `08-rental-pricing.png` in the [mockup screens folder](../../design/mockups/screens/08-rental-pricing.png), Proposed. The screen inventory lists the pricing plan designer and comparison screen as a later inventory-only screen. Writers state plan editing depth as Proposed pending the pricing scope decision.

**Proposed pricing.** Writers label every price, plan tier, entitlement value, and discount rule in this section Proposed. No price in this guide holds approval. The commercial pricing and entitlements document in Phase 14 (sibling writer, title in words) owns plan and pricing substance. Writers claim zero approved price from a frame.

1. The Platform Admin (ACT-01) opens billing review (SCR-OFF-020) under the selected tenant context.
2. The Platform Admin (ACT-01) reads plan, activation state, invoice list, and usage metering lines with payment references and zero raw card data.
3. The Platform Admin (ACT-01) sets plan and entitlement values for a tenant and records the effective date per change.
4. The Platform Admin (ACT-01) reads the change back on the tenant record and confirms the feature flag states in Section 4 match the plan scope.
5. The Finance Manager (ACT-09) reviews revenue lines in SCR-OFF-020 under the finance grant and joins the Platform Admin (ACT-01) on disputed charges.

**Expected response.** The platform records plan changes with actor, tenant, and timestamp. Tenant subscription billing (platform plan) and locker rental charging hold separate names, screens, and records. Writers keep the two billing subjects apart in every step in this guide. A payment failure at tenant activation holds activation pending and returns the Tenant Admin (ACT-02) to payment setup (SCR-OFF-009 in the tenant admin guide).

## 9. Oversee audit records and exports

Screens: SCR-OFF-019 (audit search and export), SCR-CLI-004 (read-back verification and export commands). Frames: `09-evidence-chain.png` in the [mockup screens folder](../../design/mockups/screens/09-evidence-chain.png) for the custody audit view and `23-state-gallery-web.png` in the [mockup screens folder](../../design/mockups/screens/23-state-gallery-web.png) for state patterns, Proposed.

1. The Platform Admin (ACT-01) opens audit search (SCR-OFF-019) and filters by actor, tenant, endpoint, and trace identity.
2. The Security Auditor (ACT-11) opens an audit record under the auditor grant and reads actor, tenant, endpoint, and trace identity in text.
3. The Security Auditor (ACT-11) exports audit evidence in the format the receiving review accepts and reads the export log entry after export.
4. The Platform Admin (ACT-01) stops at an evidence clearance failure and requests the clearance grant through the named grantor path.

**Expected response.** The platform renders audit records with zero edit action. Custody events stay append-only and corrections write compensating events (SEC-025). Every export writes a log record with actor, time, scope, and format. An evidence clearance failure returns HTTP 403 with a security alert and zero custody content (SEC-019). The Platform Admin (ACT-01) holds IA-08 Evidence under an evidence clearance grant and holds zero custody edit under the grant.

## 10. Exception paths

| Code | Exception the Platform Admin (ACT-01) meets | Platform posture (Proposed) | Actor step |
|---|---|---|---|
| EX-05 | Duplicate slug or duplicate provisioning request at tenant creation | One tenant per slug. The platform returns the conflicting record and routes work to the existing record. | The Platform Admin (ACT-01) opens the conflicting record from the response (Section 3). |
| EX-01 | Device offline at the provisioning test | The platform holds the device pending, alerts the Site Manager (ACT-03), and blocks assignment behind the controller. | The Platform Admin (ACT-01) holds enablement at zero and hands the fault to the Hardware Integrator (ACT-10) (Section 7). |
| EX-06 | Credential failure cluster across a tenant credential set | The platform counts failures, locks at five failures, and revokes at ten failures per credential (FR-022 pattern). | The Platform Admin (ACT-01) opens runbook RB-05 for a mass revocation scope (Section 12). |
| EX-07 | Power or network loss during a provisioning test cycle | The platform reconciles in-flight steps from the hardware restore report plus an inspection record. Zero step completes from pre-loss intent. | The Platform Admin (ACT-01) reruns the test after restore and reads fresh hardware confirmation (Section 7). |

Writers take EX-01 to EX-10 definitions from the [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-CAT) Section 2.

## 11. Evidence wording: assignment, command, door, and occupancy

Writers state the strongest observed evidence in each screen and record. The Platform Admin (ACT-01) reads the wording at each stage as follows:

| Wording on screen or record | Evidence behind the wording | Advance the wording supports |
|---|---|---|
| Assignment recorded | Software authorization matched a compartment to one assignment. | Assignment state only. Occupancy holds zero value from an assignment record. |
| Command submitted | The platform issued a door command with correlation identity and expiry. | Intent state only. The door state holds zero value from a command record. |
| Device acknowledged | The controller accepted the command. | Acceptance state only. Actuation holds zero claim from an acknowledgement. |
| Door observed open / door observed closed | The hardware report states door state for the assigned compartment. | Door state for the reported compartment. |
| Occupancy confirmed occupied / empty | The occupancy reading agrees with item state for the compartment. | Occupancy state for the reported compartment. |
| Deposit recorded / pickup recorded / custody event written | Door closed plus occupancy confirmation joins the holder confirmation. | Business step completion for the joined record. |

Writers trace the wording rule to SCR-OPS-004 and SCR-REC-007 ladder states in the [screen inventory](../../design/docs/screen-inventory.md) and to AC-002, AC-011, AC-015, and AC-031 in the screen inventory linked requirements. A wrong-compartment report (EX-02) and an occupancy mismatch (EX-04) block the completion record and alert the Site Manager (ACT-03) with both identities or both readings. The Platform Admin (ACT-01) reads the same block on cross-tenant oversight screens (SCR-OFF-010, SCR-OFF-013) and routes the case to site scope.

## 12. Escalation and related procedures

Escalation pointer: the Phase 14 support model and service catalog document (sibling writer, title in words) owns support tiers, service desk intake, and the escalation ladder for tenant and platform cases. The [incident response and security operations document](../12-security/incident-response-and-security-operations.md) (SEC-IR) owns incident tiers Tier 1 to Tier 4 and containment order. The Platform Admin (ACT-01) raises a security disposition to the Security Architect function and a severity call to the Incident Commander under SEC-IR. Writers state support tier thresholds and response clocks as Unknown pending the support model record. This guide mints zero rival tier ladder.

Related runbooks from the [runbook index](../15-platform-operations/runbooks/index.md):

| Runbook | Use in this guide |
|---|---|
| [RB-01 Fleet offline](../15-platform-operations/runbooks/rb-01-device-fleet-offline.md) | Device fleet offline surge across tenants or sites (EX-01 at platform scale). |
| [RB-02 Controller compromise](../15-platform-operations/runbooks/rb-02-controller-compromise.md) | Duplicate controller certificate or second concurrent session for one controller identity. |
| [RB-03 Database restore](../15-platform-operations/runbooks/rb-03-database-restore.md) | Restore declaration affecting tenant or audit records. The Platform Admin (ACT-01) holds zero restore approval in this guide. |
| [RB-04 Broker outage](../15-platform-operations/runbooks/rb-04-broker-outage.md) | Queue depth growth on device or internal legs affecting command delivery. |
| [RB-05 Mass credential revocation](../15-platform-operations/runbooks/rb-05-mass-credential-revocation.md) | Mass lockout pattern or compromised credential set in one tenant scope. |
| [RB-06 Door jam surge](../15-platform-operations/runbooks/rb-06-door-jam-surge.md) | Door fault surge at one site. The Platform Admin (ACT-01) hands site execution to the Site Manager (ACT-03). |

## 13. Traceability and status note

Writers trace tenant tasks to FR-001 to FR-005, configuration tasks to FR-002 to FR-004, device oversight to the DEV family in the screen inventory, audit tasks to FR-042 and SEC-025 to SEC-026, and escalation shape to SEC-IR Sections 2 to 6. Writers trace screens to SCR-OFF-001 to SCR-OFF-004, SCR-OFF-008, SCR-OFF-019, SCR-OFF-020, and SCR-CLI-001 to SCR-CLI-004 in the [screen inventory](../../design/docs/screen-inventory.md), with rebuilt frame coverage in the screen inventory appendix for frames `02-web-dashboard.png`, `09-evidence-chain.png`, `12-tenants-onboarding.png`, `13-facilities-devices.png`, `15-billing-invoices.png`, and `23-state-gallery-web.png`. Writers trace journeys to UJ-01 in the [user journeys catalog](../02-business-analysis/user-journeys.md). Writers trace grants to SEC-001, SEC-002, SEC-004, SEC-011, SEC-012, SEC-017 to SEC-019, and SEC-025 to SEC-026 in UX-RBAC.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this guide Proposed and claim zero implementation evidence, zero test evidence, and zero approval from this guide.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 14 draft (UG-PLATFORM): tenant lifecycle, configuration and feature flags, CLI provisioning, plan and entitlement administration, device registry oversight, and audit oversight with SCR and frame ties, EX paths, and RB pointers | Pending A3, A8, and A0 review |
