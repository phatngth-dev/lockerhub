---
id: APP-OFFICE
title: LockSys Office Web Application Specification
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A7-dotnet-backend-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "a264d624500ceb3e20cc14763104bfcc0e6eef95"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Office Web Application Specification (APP-OFFICE)

Owner: A8-frontend-accessibility-architect. Backend input: A7-dotnet-backend-architect. Reviewers: A7-dotnet-backend-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero implementation evidence and zero test evidence for the office web application in this specification. The tracked repository holds documentation only for this surface.

Checker note for parallel writers: Phase 07 writers produce sibling application specifications in the same run. Writers name companion Phase 07 specifications in words in Section 1 and link confirmed documents only. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

Writers specify the office web application (SURF-01, container CONT-01) for administration and operations staff. The platform API host (CONT-06) holds the system of record. CONT-01 holds presentation state for the signed-in session and owns zero system-of-record tables, per the [container architecture](../05-architecture/container-architecture.md) (ARCH-CONT). Writers set the design system to Material 3 adaptive for office web screens, per the design surface map recorded in ARCH-CONT. Writers record the web framework as Unknown.

Writers cover ten administration areas in this specification: tenants, facilities and devices, lockers and assignment, credentials and revocation, billing, maintenance, identity, integrations, audit, and the exceptions dashboard. Writers trace primary screens to the [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS), Section 3 for SCR-OFF-001 to SCR-OFF-022 and the appendix for SCR-OFF-023 to SCR-OFF-030. Writers cite rebuilt frame files in the design pack at `design/mockups/screens/` by file name in each module section.

Writers take role grants from the [role navigation permission matrix](../../design/docs/role-navigation-permission-matrix.md) (UX-RBAC), interface duties from the [interface and device requirements](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT), and security, privacy, safety, and accessibility duties from the [security, privacy, safety, and accessibility requirements](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Companion Phase 07 specifications cover the operator application, the end-user experience, the kiosk and vendor user-interface boundary, the frontend security and session model, the offline and error state model, and the page, API, and permission matrix. Writers state office-web duties in full in this specification and point to companion specifications for cross-surface rules.

## 2. Reading rules

**Status.** Writers mark each screen, pattern, and rule Proposed. A Proposed statement guides build and test planning and claims zero product evidence.

**Screen states.** Writers use the state codes from UX-SCREENS in office screens. LDG means loading. EMP means an empty result set. ERR means a validation or server error beside the affected field or record. OFF means an offline posture with the held action stated in text. STL means stale data with the disconnect time stated. DEN means permission denied with zero protected content. EXP means a session, credential, or command expired. PART means partial completion with completed and failed steps listed.

**Evidence wording.** Writers state the strongest observed evidence on each screen. Section 11 fixes the wording duties for assignment, occupancy, door, and completion states.

**Role anchors.** Writers use ACT anchors from the persona and role catalog through UX-RBAC. ACT-01 Platform Admin administers platform scope. ACT-02 Tenant Admin administers one tenant. ACT-03 Site Manager holds facility, assignment, parcel oversight, and maintenance scopes. ACT-06 IT Admin holds device, charging state, IT asset, and maintenance scheduling scopes. ACT-07 Law Enforcement Officer holds evidence custody scopes. ACT-08 Maintenance Technician holds assigned work order scopes. ACT-09 Finance Manager holds billing scopes. ACT-11 Security Auditor holds audit read and export scopes. ACT-12 Support Agent holds lookup scopes under a base grant and elevated scopes under a dated grant.

## 3. Portal shell, sign-in, and tenant context

Writers render a persistent shell on office web screens. The shell carries the tenant context in the top bar (SEC-001, SEC-012), the primary navigation for granted areas, the signed-in actor identity, and a session state region for EXP and OFF messages. The gateway resolves tenant identity from the session token claim before a module handler runs (IFR-003, SEC-001). Writers render page content only after tenant resolution returns a tenant context.

Writers route the signed-in actor to the operations dashboard (SCR-OFF-010) as the home screen. Writers route an expired session to SCR-OFF-001 with the sign-in again dialog. After sign-in the actor reopens the task inside the facet. The surface submits zero queued mutations automatically after sign-in (SEC-002).

Writers give ACT-01 a tenant selector in the platform administration area. Selecting a tenant re-resolves facets, dashboard values, and queries to the selected tenant. Writers propose that a tenant switch clears prior-tenant filter values, open dialogs, and cached detail cards before new tenant content renders. Audit records name the actor and the selected tenant per session segment (UX-RBAC, Section 4).

Writers bound ACT-02 to one tenant. The selector shows the bound tenant and offers zero second tenant entries. A token tenant claim that mismatches the path tenant returns `tenant_mismatch` (IFR-003, SEC-018). A foreign resource identifier returns `not_found` with zero protected content.

## 4. Search, filter, and table pattern

Writers apply one list pattern to tenant, facility, device, locker, assignment, credential, work order, billing, audit, and exception lists.

**Server-side paging.** Writers send `cursor` and `limit` parameters to list endpoints and follow the `paging` envelope (`nextCursor`, `hasMore`, `limit`) until `hasMore` equals false (IFR-006). Writers cap the page size control at 500 entries. The platform rejects a larger `limit` value with `validation_failed`. Writers keep a cursor trail for back navigation inside one list session and restore the trail on return to the list screen (Proposed presentation detail).

**Filters.** Writers send named filter parameters and render each active filter as a removable chip. Each chip states the field label and the value label in text and carries a keyboard-reachable remove control. Removing a chip re-queries the server list. Writers reject unknown filter fields, unknown sort fields, and unknown enum values through the platform `validation_failed` problem (IFR-006) and show the problem text beside the affected control.

**Sort.** Writers send the `sort` parameter with a `-` prefix for descending order (IFR-006). Each sort control states the active sort field and direction in text for a screen reader user (A11Y-004). Writers preserve sort values, filter chips, focus, and open dialog state across realtime updates (A11Y-003).

**Grid operation.** Writers move DataGrid cell focus by arrow keys, activate the focused row action by Enter, and close a menu or dialog by Escape with focus return to the invoking element (A11Y-002). Writers name the target record in each visible action label (A11Y-004). Example label pattern: `Revoke credential for {holderName}`.

**Saved views (Proposed).** Writers propose named saved views that store filter values and sort state per signed-in actor inside one tenant scope. A saved view carries the owner, the tenant scope, the module, and the saved filter and sort values. Writers mark the saved view store and the sharing rule Unknown pending a backend storage decision from A7. Writers offer saved views under the current actor scope only in the Proposed design.

**Mutation safety.** Writers send `If-Match` with the current ETag on each PUT and PATCH and send an `Idempotency-Key` header on each POST create and each POST action that creates a payment, a rental, a parcel, or a door command (IFR-007). Writers reuse one idempotency key across transport retries inside one submit intent and issue a fresh key for a fresh intent. The platform replays the stored first response for a repeated key with an identical body and returns HTTP 409 `idempotency_conflict` for a repeated key with a different body.

**Empty and error lists.** Writers render EMP text naming the active filters and a clear-filters action for a zero-row result. Writers render ERR text beside the list region for a failed query and keep the active filter chips visible for correction.

## 5. Dashboard and exception widgets

Writers build the home dashboard (SCR-OFF-010, frame [02-web-dashboard.png](../../design/mockups/screens/02-web-dashboard.png)) from widgets with a shared realtime rule. The platform pushes dashboard updates from CONT-06 to CONT-01. Writers record the realtime transport as Proposed. A widget patch preserves keyboard focus, active sort, filter values, and open dialog state. An alert change announces through a polite live region and moves focus to no element (A11Y-003). A disconnect presents the STL state with the disconnect time and a reconnect action and stops value patching until reconnection succeeds.

| Widget | Content | Text duty | Drill-through |
|---|---|---|---|
| Occupancy per zone | Occupied, empty, and out-of-service compartment counts per zone | Each count carries a text label and a zone name. Zero counts rely on colour alone. | SCR-OFF-011 locker map for the zone |
| Device health | Controller connectivity, telemetry recency, and firmware fields the device profile supports | Each device row states the health value and the last report time in text | SCR-OFF-008 controller registry |
| Alert list | Active alerts with severity in text, compartment identity, and age | Writers state severity in words on each row | SCR-OFF-012 exception queue for the alert |
| Exception summary | Open exception counts per store code EX-01 to EX-10 | Each count names the exception type in text | SCR-OFF-012 filtered to the code |
| KPI cards | Frame 02 dashboard KPI cards for operational counts | Each card states the metric name, the value, and the measurement time. Writers record KPI denominators as Unknown where SEC-CAT records KPI-10 denominator Unknown. | Owning module list |

Writers render the state gallery (SCR-OFF-030, frame [23-state-gallery-web.png](../../design/mockups/screens/23-state-gallery-web.png)) as the reference screen for LDG, EMP, ERR, OFF, STL, DEN, EXP, and PART presentations across office modules.

## 6. Module specifications

### 6.1 Tenants

**Purpose.** ACT-01 finds, opens, creates, and configures tenants. ACT-02 administers settings inside the bound tenant.

**Primary screens and frames.** SCR-OFF-002 Platform tenant list and selector. SCR-OFF-003 Create tenant. SCR-OFF-004 Tenant configuration for branding, feature flags, and SLA parameters. SCR-OFF-023 tenants onboarding in frame [12-tenants-onboarding.png](../../design/mockups/screens/12-tenants-onboarding.png).

**Navigation entry.** Writers place the tenant list in the platform administration area after SCR-OFF-001 sign-in. Writers place own-tenant settings in the tenant administration menu for ACT-02.

**Actions and duties.** The operator searches, filters, opens a tenant, and creates a tenant from SCR-OFF-002. SCR-OFF-003 returns the conflicting record identifier in text for a duplicate slug ERR state. SCR-OFF-004 saves per setting and reverts a setting. A PART state in SCR-OFF-004 lists the settings saved in the current attempt and holds each prior confirmed value in place.

**API dependencies.** IFR-003 platform tenant administration carries the managed tenant as the resource under platform scope. IFR-004, IFR-005, IFR-006, IFR-007, and IFR-010 govern access, problems, paging, mutation safety, and the office session.

**Role affordances.** ACT-01 holds Full platform scope for tenant create, suspend, export, delete, branding, feature flags, and SLA parameters (UX-RBAC). ACT-02 holds Full scope inside the bound tenant. Other office roles hold Read cross-tenant access in billing and maintenance regions only under the UX-RBAC matrix.

### 6.2 Facilities and devices

**Purpose.** ACT-02 builds the Site, Zone, LockerBank, and LockerUnit hierarchy. ACT-03 and ACT-10 accept zones and devices into service. Staff register controllers and read device health.

**Primary screens and frames.** SCR-OFF-006 Facility hierarchy builder with hierarchy tree, compartment counts, and compliant locker count. SCR-OFF-007 Facility and device acceptance with zone list, device test result, and telemetry state. SCR-OFF-008 Controller and device registry with controller identity, tenant binding, telemetry, and firmware and protocol fields. SCR-OFF-024 facilities and devices in frame [13-facilities-devices.png](../../design/mockups/screens/13-facilities-devices.png).

**Navigation entry.** Writers place the hierarchy builder under the facility menu and the registry under the device menu. Writers open acceptance from the hierarchy screen or the registry screen.

**Actions and duties.** The operator adds and edits hierarchy nodes in SCR-OFF-006. Writers flag a facility in text where the compliant locker count falls below the FR-011 floor for the facility class (A11Y-009). SCR-OFF-007 accepts a zone, holds a zone, and records a remediation plan per zone. A PART state in SCR-OFF-007 enables accepted zones and holds held zones closed. SCR-OFF-008 registers a controller, runs a provisioning test, and views health. Writers render the provisioning test result with the test command outcome, the door state report, the occupancy report, and the telemetry record where the device profile supports each signal (SAF-007).

**API dependencies.** IFR-010 governs the office session. IFR-018 governs the single REST provisioning call at enrolment. Steady-state device traffic runs through the device gateway (CONT-07) outside the browser. IFR-005 problem bodies carry `device_offline` and `device_timeout` conversions for device states in the registry and acceptance screens.

**Role affordances.** ACT-02 holds the hierarchy builder in tenant scope. ACT-03 holds facility scope in the assigned site scope (SEC-013). UX-SCREENS assigns ACT-10 to SCR-OFF-007 and SCR-OFF-008. UX-RBAC grants ACT-10 zero base office-web area and requires a separate recorded grant for office access. Writers render acceptance and registry entries for ACT-10 only under a recorded grant naming person, scope, approver, and dates.

### 6.3 Lockers and assignment

**Purpose.** ACT-02 and ACT-03 inspect compartments, compartment state, and assignments across parcel, rental, asset, and evidence verticals. Staff oversee custody records with lifecycle separation and apply manual override entries under named rules.

**Primary screens and frames.** SCR-OFF-011 Locker map and compartment detail. SCR-OFF-013 Assignment and custody oversight. SCR-OFF-014 IT asset and charging oversight. SCR-OFF-022 Rental oversight and manual override. SCR-OFF-006 hierarchy counts feed the locker views. Frame [03-web-lockers-assignment.png](../../design/mockups/screens/03-web-lockers-assignment.png) covers the office locker and assignment screens in the design pack appendix.

**Navigation entry.** Writers place assignment oversight under the operations menu. Writers open compartment detail from SCR-OFF-010, SCR-OFF-006, or an exception record. Writers open rental override from a rental record in SCR-OFF-013.

**Actions and duties.** SCR-OFF-011 shows locker state in text, the occupancy reading with report time, maintenance state, and the compliant locker flag. Actions open the compartment record, place the compartment in maintenance, and return the compartment to service. SCR-OFF-013 filters assignments by lifecycle and opens parcel, rental, asset, and evidence records as separate record types. SCR-OFF-014 shows the asset list, the battery reading where the device reports the field, loan state, and reminder state, with actions to open a loan, record an on-site check-in verification, and follow up the borrower. SCR-OFF-022 releases the original assignment, creates a replacement assignment, records the reason, states the holder notice state, and shows the settlement line. A PART state in SCR-OFF-022 lists the pair outcome where the replacement fails.

**API dependencies.** IFR-006 governs filtered assignment and locker lists. IFR-007 governs ETag-guarded updates and idempotency keys on rental, parcel, and payment creates. IFR-010 governs office role scopes including `site.manager`. IFR-018 governs `device_offline` and `device_timeout` problem states on compartment timelines.

**Role affordances.** ACT-03 holds Full facility, assignment, parcel oversight, and maintenance scopes in IA-02 to IA-05 and IA-07 and holds zero custody edit right and zero evidence export right (SEC-013). ACT-06 reaches assignment-adjacent asset oversight inside the assigned device and charging scope. ACT-07 reaches evidence assignment read and the evidence locker region (SEC-014). Writers hide custody edit actions and evidence export actions from ACT-03 and deny the matching API calls under SEC-011.

### 6.4 Credentials and revocation

**Purpose.** ACT-02, ACT-03, and ACT-12 issue, revoke, and replace access credentials and handle lost-credential support cases.

**Primary screens and frames.** SCR-OFF-018 Credential administration and revocation. SCR-OFF-021 Support cases for lost credential, damage, and customer cases. SCR-OFF-025 credentials and revocation in frame [14-credentials-revocation.png](../../design/mockups/screens/14-credentials-revocation.png).

**Navigation entry.** Writers place credential administration under the credential menu. Writers place support cases in the support queue and open a case from a delivery or rental record.

**Actions and duties.** SCR-OFF-018 lists the credential holder, scope, lockout state, and revocation state in text. Writers render zero credential values in the list, the detail view, logs, and problem responses (SEC-026). Actions revoke a credential, issue a one-time replacement after revocation, and view the denial log by credential event reference. Writers require a confirmation dialog naming the holder, the compartment scope, and the consequence before a revocation submits. Revocation invalidates the credential in the platform record, terminates active sessions for the credential, logs actor and time, and allows zero reactivation of the same credential. A replacement carries a new credential identity. Five failed presentations lock the credential for 30 minutes. Ten failed presentations revoke the credential. A successful presentation resets the failure counter to zero (SEC-007). SCR-OFF-021 verifies holder identity, revokes a credential, and escalates the case to ACT-03 or ACT-08.

**API dependencies.** IFR-004 requires scope and role enforcement together and an audit record per mutation. IFR-007 governs idempotency keys on issue actions. IFR-010 requires an MFA step-up for elevated scopes. SEC-006 governs issuance scope and expiry. SEC-008 governs guest credential scope, time limit, host notice, and per-use logging, with the guest duration value Unknown under tenant configuration.

**Role affordances.** ACT-12 holds the base grant of rental lookup, parcel oversight, and dashboard read under SEC-015 and reaches revocation actions in assigned case work. Writers hide billing change and refund approval actions from ACT-12 under the base grant and deny the matching calls with HTTP 403 `forbidden` (SEC-011, SEC-015).

### 6.5 Billing

**Purpose.** ACT-02 activates plans and payment methods. ACT-02 and ACT-09 review plans, invoices, metering lines, and usage charges.

**Primary screens and frames.** SCR-OFF-009 Subscription activation and payment setup. SCR-OFF-020 Billing, invoices, and usage charges. SCR-OFF-026 billing and invoices in frame [15-billing-invoices.png](../../design/mockups/screens/15-billing-invoices.png). SCR-OFF-022 shows the settlement line for a rental override (Section 6.3).

**Navigation entry.** Writers place subscription activation under the billing menu at onboarding. Writers place invoices and usage charges under the billing menu in steady state.

**Actions and duties.** SCR-OFF-009 activates a plan and updates a payment method. A payment failure holds activation in a pending state (PART) with the failure reason in text. SCR-OFF-020 opens an invoice, manages a payment method, and reviews a revenue report. Writers render payment references only and render zero raw card data in office screens (PRI-001, PRI-006, IFR-004). Writers state plan, price, and term in text on activation and invoice screens (A11Y-004).

**API dependencies.** IFR-007 requires idempotency keys on payment creates. IFR-004 returns zero payment card data in response bodies. IFR-009 governs rate limit headers on billing calls. IFR-010 governs the `finance.manager` office scope.

**Role affordances.** ACT-09 holds Full billing, plan, and subscription scopes and holds zero locker assignment change right and zero user role change right (SEC-015). ACT-06 holds zero tenant billing area (SEC-013). Writers hide billing entries from ACT-06 and ACT-08 and deny billing calls for those anchors.

### 6.6 Maintenance

**Purpose.** ACT-03 creates, assigns, schedules, and closes maintenance work orders. ACT-08 executes assigned work orders. ACT-02 administers maintenance settings inside the tenant.

**Primary screens and frames.** SCR-OFF-017 Maintenance work orders. SCR-OFF-012 exception queue opens linked work orders. SCR-OFF-011 compartment detail places a compartment in maintenance and returns a compartment to service. SCR-OFF-027 maintenance and work orders in frame [16-maintenance-workorders.png](../../design/mockups/screens/16-maintenance-workorders.png).

**Navigation entry.** Writers place work orders under the maintenance menu. Writers open a work order from an exception record or from compartment detail.

**Actions and duties.** SCR-OFF-017 lists priority, assigned technician, parts, and history per work order. Actions create, assign, schedule, and close a work order on verification. Writers require a Site Manager verification record plus post-repair hardware test readings before a compartment returns to assignable state (SAF-003). Writers state the verification requirement in the close action label and in the disabled reason text while verification evidence remains missing (Section 8). A PART state lists completed and failed work order steps.

**API dependencies.** IFR-006 governs work order list paging, filters, and sort. IFR-007 governs ETag-guarded assignment and closure updates and idempotency keys on work order creates. IFR-018 governs device problem states on linked compartment evidence.

**Role affordances.** ACT-08 reaches assigned work orders and locker state read in IA-07, IA-02, and IA-03. ACT-08 assigns a work order to a second technician only under a Site Manager grant (SEC-014). Writers hide evidence and billing areas from ACT-08.

### 6.7 Identity

**Purpose.** Office actors sign in with MFA. ACT-02 registers tenant users, assigns roles, and suspends access. ACT-11 reads identity audit records (Section 6.9).

**Primary screens and frames.** SCR-OFF-001 Office sign-in and MFA enrolment. SCR-OFF-005 Tenant users, roles, and MFA policy. SCR-OFF-028 identity and users in frame [17-identity-users.png](../../design/mockups/screens/17-identity-users.png).

**Navigation entry.** Writers route direct address entry and expired session redirects to SCR-OFF-001. Writers place user administration under the tenant administration menu.

**Actions and duties.** SCR-OFF-001 collects identity fields and the MFA method and states tenant scope after sign-in. SCR-OFF-005 lists each user, the role per user, and the MFA enrolment state. Actions add a user, assign a role, and suspend access. Writers present the sign-in again dialog at session expiry and hold zero queued mutation for automatic submission after sign-in (SEC-002).

**API dependencies.** IFR-010 requires Authorization Code flow with PKCE in the browser and an MFA step-up for elevated scopes, with role scopes per office role. IFR-004 enforces scope and role together and writes an audit record per office mutation. SEC-010 records token lifetimes, refresh rotation, signing key rotation, password hashing parameters, and key management values as Unknown.

**Role affordances.** ACT-01 administers platform identity scope. ACT-02 administers users inside the bound tenant. ACT-06 holds zero user role management area (SEC-013). Writers hide user administration entries from ACT-06 and deny role assignment calls for ACT-06.

### 6.8 Integrations

**Purpose.** ACT-02 registers integrator endpoints and grants integrator scopes inside the bound tenant. Operations staff review delivery health and exhausted deliveries.

**Primary screens and frames.** SCR-OFF-029 integrations and webhooks in frame [18-integrations-webhooks.png](../../design/mockups/screens/18-integrations-webhooks.png). Writers record the integrator and API developer portal as a later screen with zero human session in v1 (UX-SCREENS, Section 8). Writers give the v1 integrations area endpoint registration, granted scope display, delivery status, and dead letter review duties.

**Navigation entry.** Writers place integrations under a tenant settings area for ACT-02. Writers record the navigation label as Proposed pending confirmation in the page and permission mapping.

**Actions and duties.** Registration returns the webhook signing secret once at registration. Writers render the secret value in the registration confirmation only and render zero secret values in later responses, lists, and logs (IFR-004, IFR-019, SEC-005, SEC-026). Actions rotate a secret through the integrations API, grant or withdraw `integrator.read` and `integrator.write` resource scopes at application registration, and replay a dead letter delivery manually. Writers state the at-least-once delivery rule and the dedup duty on the consumer in the endpoint detail text (IFR-020).

**API dependencies.** IFR-013 governs the client credentials grant and integrator scopes. IFR-014 governs partner rate limit headers. IFR-019 governs the HTTPS envelope, HMAC-SHA256 signing headers, and secret handling. IFR-020 governs retry triggers, permanent 4xx stops, and dead letter surfacing. IFR-009 governs `Retry-After` handling on HTTP 429 responses, with numeric partner limits Unknown.

**Role affordances.** The integrator actor (ASTAKE-INT-01) holds zero human office session and zero interactive elevation (SEC-005). ACT-02 grants integrator scopes inside the bound tenant. Writers hide secret values from every role after registration and deny secret read calls through the API.

### 6.9 Audit and evidence

**Purpose.** ACT-11 searches audit records and exports audit evidence. ACT-07 registers evidence items and appends custody events. ACT-01 and ACT-02 reach evidence views only under an evidence clearance grant.

**Primary screens and frames.** SCR-OFF-019 Audit search and export. SCR-OFF-015 Evidence register and custody trail. SCR-OFF-016 Evidence export and release. SCR-OFF-030 state gallery in frame [23-state-gallery-web.png](../../design/mockups/screens/23-state-gallery-web.png). Frame [09-evidence-chain.png](../../design/mockups/screens/09-evidence-chain.png) covers the office evidence screens in the design pack appendix.

**Navigation entry.** Writers place audit search under the audit menu and the evidence register under the evidence menu. Writers open export from the custody trail.

**Audit view duties.** Writers render audit and custody views as append-only read views. Writers render zero edit and zero delete actions on custody and audit records (SEC-019, SEC-025). A correction writes a compensating event that references the original event identity. SCR-OFF-019 lists actor, tenant, endpoint, and trace identifier per record and filters by the same fields. SCR-OFF-015 lists case number, item record, and custody events with giver, receiver, and compartment. Actions register an item and append an event. SCR-OFF-016 exports the custody chain in PDF, CSV, or JSON format, closes the chain on release with a recorded release reason, and shows the export log. Each export writes a log record with actor, time, scope, and format and alters zero exported chain content (PRI-005). A PART state in SCR-OFF-016 resumes the export from the custody record.

**API dependencies.** IFR-004 requires an audit record per mutation keyed by actor, tenant, endpoint, and trace identifier. IFR-006 governs cursor paging and named filters on audit search. SEC-025 governs append-only custody events and tamper-evident integrity protection for evidence events. SEC-026 governs credential value absence in audit records and problem responses.

**Role affordances.** ACT-11 holds evidence audit read, identity audit read, and dashboard alert read scopes plus audit evidence export, with zero audit modification right and zero custody modification right (SEC-015). ACT-07 holds custody registration, append, and export rights under evidence rules and holds zero custody event modification right (SEC-014). ACT-01 and ACT-02 reach IA-08 Evidence only under an evidence clearance grant. A clearance failure returns HTTP 403, sends a security alert, and shows a denial message with zero custody content (SEC-019). Writers hide the evidence facet from actors with zero clearance and deny evidence calls through the API.

### 6.10 Exceptions dashboard

**Purpose.** ACT-03, ACT-08, and ACT-12 triage door faults, occupancy mismatches, offline devices, credential failures, and incident records from one queue.

**Primary screens and frames.** SCR-OFF-012 Exception queue and incident triage. SCR-OFF-010 Operations dashboard alert list and exception summary widgets (Section 5). Frame [02-web-dashboard.png](../../design/mockups/screens/02-web-dashboard.png) covers the dashboard, KPI cards, and exception queue area in the design pack appendix.

**Navigation entry.** Writers place the exception queue under the exception menu, on the dashboard alert list, and on compartment detail. Home navigation lands on SCR-OFF-010 with the exception summary widget visible.

**Actions and duties.** SCR-OFF-012 lists exceptions per store code EX-01 to EX-10 with compartment identity, assignment identity, and linked work order identity. Actions open a work order, assign a technician, freeze or release a record, and escalate the incident. Writers state the freeze target and the affected compartment in the action label. A freeze on a compartment under SAF-002 blocks the completion record, freezes the compartment record, holds item state unchanged, and alerts ACT-03 with both compartment identities or both readings. A tamper or forced-open report freezes transfers for items in the affected compartment and alerts ACT-03 and ACT-11 (SAF-004). A door fault or jam holds the current step, blocks a second command to the same door, and routes handling to a maintenance work order (SAF-005). Writers list completed and failed triage steps in a PART state.

**API dependencies.** IFR-006 governs exception list paging and filters by store code, compartment, and assignment. IFR-018 governs `device_offline` and `device_timeout` states on device-related exceptions. IFR-021 and IFR-022 govern event correlation identities and dedup duties behind exception records.

**Role affordances.** ACT-03 holds incident triage in facility scope. ACT-08 reaches exceptions linked to assigned work orders. ACT-12 reaches assigned case work under the base grant and escalates to ACT-03 or ACT-08. Writers render exception records inside the actor scope only and return `not_found` with zero protected content for foreign identifiers (SEC-018).

## 7. Role-based affordances: hide, disable, and deny

Writers apply three presentation semantics with one enforcement rule. Hiding and disabling count as presentation. The platform API enforces each decision (SEC-011). The gateway checks OAuth scope and RBAC role together on every endpoint. A scope narrows a role and expands no role (IFR-004). A scope and role mismatch returns HTTP 403 `forbidden` with an audit record where the audit rule applies.

| Semantic | Presentation rule | API rule | Example |
|---|---|---|---|
| Hide | Writers render zero navigation entry and zero in-page action for an area outside the grant (UX-RBAC code `--`). Writers render zero mutation actions in a Read area. | The API denies the matching call under SEC-011. | Writers hide billing entries from ACT-06 and evidence facets from actors with zero evidence clearance. |
| Disable | Writers render a state-gated action inside a granted area in a disabled state with the blocking reason in adjacent text. Writers reach the disabled control by keyboard and state the reason for a screen reader user. | The API denies the call with a problem response naming the blocking state. | SCR-OFF-017 closure stays disabled while the verification record remains missing, with the reason text beside the control. |
| Deny | Writers show a denial message bar naming the denial and the next valid action on direct entry or clearance failure. Writers render zero protected content in the denial. | The API returns HTTP 403 `forbidden`, HTTP 403 with a security alert for evidence clearance failure, `tenant_mismatch` for a token and path tenant mismatch, or `not_found` with zero protected content for a foreign identifier. | ACT-01 with zero evidence grant opens custody detail and receives HTTP 403 with a security alert and zero custody content (SEC-019). |

Writers reserve Disable for record state and connectivity state inside a granted area. Writers reserve Hide for grant boundaries. Writers reserve Deny for direct entry, forged identifiers, and clearance failures.

| Actor | Office basis | Hide duty | Deny duty |
|---|---|---|---|
| ACT-01 Platform Admin | Full platform tenant and settings scope, cross-tenant read in billing and maintenance, tenant-internal work under a selected tenant context (SEC-012) | Writers hide tenant-internal mutation actions under zero selected tenant context. | The API returns `tenant_mismatch` or `not_found` for out-of-context identifiers. |
| ACT-02 Tenant Admin | Full scope inside one bound tenant, evidence only under clearance (SEC-012) | Writers hide second tenant entries and evidence facets under zero clearance. | The API denies second tenant records under SEC-017 and SEC-018. |
| ACT-03 Site Manager | Facility, assignment, parcel oversight, and maintenance scopes (SEC-013) | Writers hide custody edit, evidence export, billing change, and user role actions. | The API denies custody edits and evidence exports. |
| ACT-06 IT Admin | Device, charging state, IT asset, and scheduling scopes (SEC-013) | Writers hide tenant billing and user role management entries. | The API denies billing and role calls. |
| ACT-07 Law Enforcement Officer | Evidence custody read, append, and export under evidence rules (SEC-014, SEC-019) | Writers hide billing and identity administration entries and render zero custody edit actions. | The API denies custody modification calls. |
| ACT-08 Maintenance Technician | Assigned work orders and locker state read (SEC-014) | Writers hide evidence, billing, and unassigned work order entries. | The API denies unassigned work order action calls. |
| ACT-09 Finance Manager | Billing, plan, and subscription scopes (SEC-015) | Writers hide locker assignment change and user role change actions. | The API denies assignment and role calls. |
| ACT-11 Security Auditor | Audit read and export, alert read (SEC-015) | Writers render zero edit and zero delete actions on audit and custody views. | The API denies audit and custody mutation calls. |
| ACT-12 Support Agent | Base grant: rental lookup, parcel oversight, dashboard read, assigned case work (SEC-015). Elevated grant under Section 8 rules in UX-RBAC, Section 6.1. | Writers hide refund approval, billing change, and evidence custody detail under the base grant. | The API denies refund and billing change calls with HTTP 403 `forbidden` under the base grant. |

**Support elevation.** Writers design ACT-12 elevation under a named grantor, a grant record naming person, anchor, scope, approver, permitted areas, and start and end dates, an audited elevated session, and a return to base facets at grant expiry. Elevation expands zero tenant scope. Writers state zero evidence custody detail, zero refund approval, and zero billing change in the elevated grant unless a separate SEC statement records the expansion (UX-RBAC, Section 6.1).

## 8. API dependencies

CONT-01 calls CONT-06 over HTTPS with REST. Writers record the JSON envelope and the realtime dashboard push as Proposed (ARCH-CONT). Writers treat the push channel as a patch source for server-queried records. Writers re-query the server record after a patch gap.

| Dependency | Contract | Office use |
|---|---|---|
| Common REST rules | IFR-001 to IFR-009 | Versioned paths and one OpenAPI 3.1 document per major version (IFR-001), additive changes inside a major version (IFR-002), tenant in path with token claim comparison (IFR-003), scope and role enforcement with audit per mutation (IFR-004), RFC 9457 problem bodies with `traceId`, `tenantId`, and `errorCode` (IFR-005), cursor paging capped at 500 (IFR-006), ETag and idempotency handling (IFR-007), camelCase fields and UTC ISO 8601 timestamps (IFR-008), rate limit headers and `Retry-After` (IFR-009) |
| Office web session | IFR-010 | Authorization Code flow with PKCE in the browser, MFA step-up for elevated scopes, role scopes per office role, audit per office mutation. Office offline work stays out of scope under IFR-010 with zero offline write authority. |
| Tenant scope | IFR-003, SEC-001, SEC-017, SEC-018 | Tenant resolution before module handlers, `tenant_mismatch` on token and path mismatch, `not_found` for foreign identifiers, security log entries naming both tenant identities and the actor on cross-tenant attempts |
| Device provisioning and alerts | IFR-018, SEC-020, SAF-007 | One REST provisioning call at enrolment, `device_offline` and `device_timeout` HTTP 503 problem conversions, certificate binding per controller |
| Integrations | IFR-013, IFR-014, IFR-019, IFR-020 | Client credentials grants, integrator scopes, HMAC-signed webhook envelopes, at-least-once delivery, dead letter surfacing |
| Events behind lists and queues | IFR-021, IFR-022 | `eventId`, `commandId`, `idempotencyKey`, and `correlationId` envelope fields, dedup before side effects, delayed evidence joins on `correlationId` |

Writers consume the published OpenAPI 3.1 document for paths, schemas, and security requirements (IFR-001). Writers read problem `type`, `title`, `detail`, and extension members from each error response and render `title` and `detail` in text with the `traceId` available for support reference (IFR-005). Writers render zero credential values, zero payment card data, and zero webhook signing secrets from response bodies beyond the registration confirmation in Section 6.8 (IFR-004, SEC-026).

## 9. Failure behaviour and error states

Writers present each failure state in text with the next valid action. Writers apply the state codes from Section 2 on every office screen.

| State | Presentation duty | Platform duty |
|---|---|---|
| LDG | Writers hold list and detail layout regions in place and state the loading purpose in text. | The API returns the requested record on completion. |
| EMP | Writers state the zero result, name the active filters, and offer a clear-filters action. | The API returns an empty `data` array with `hasMore` equals false. |
| ERR (field) | Writers place the error text beside the affected input and link the error to the input label (A11Y-004). | The API returns a `validation_failed` problem for unknown filters, sorts, and enum values (IFR-006). |
| ERR (server) | Writers show the problem title and detail, name the target record, and show the trace identifier for support reference. | The API returns RFC 9457 problem bodies (IFR-005) and writes audit or security log records where the rule applies. |
| DEN | Writers show the denial bar with the denial reason in words and the next valid action, for example sign in again or request the grant. Writers render zero protected content. | The API returns HTTP 403 `forbidden`, `tenant_mismatch`, or `not_found` under SEC-011 and SEC-018. |
| EXP | Writers present the sign-in again dialog at session expiry. Writers hold zero queued mutation for automatic submission and route the actor back to the facet after sign-in (SEC-002). | The API denies writes under the expired session. |
| STL | Writers state the disconnect time, offer a reconnect action, and stop patching values until reconnection succeeds (A11Y-003). | The API resumes dashboard patches after reconnection. |
| OFF (Proposed banner) | Writers propose a persistent read-only banner naming the unreachable platform state and the last successful sync time. Writers state-gate mutation actions to the disabled semantic with the reason `platform unreachable` in text (Proposed). IFR-010 records office offline posture as Unknown with zero offline write authority. Writers carry the banner as Proposed pending an A12 ruling recorded with A8 input. | The API grants zero offline write authority to office tasks. Writers revalidate each held intent against the platform record after reconnection and issue a fresh command for each still-valid intent under IFR-012 rules for field surfaces. |
| PART | Writers list completed steps, failed steps, and the held record state in text. | Module handlers record each completed step durably and hold each failed step for correction or rerun. |
| Rate limit | Writers state the retry time from the `Retry-After` value beside the affected action. | The API returns HTTP 429 with a `rate_limited` problem and rate limit headers (IFR-009). |
| Conflict | Writers state the conflicting record identity and reload the current record values for review. | The API returns HTTP 412 `precondition_failed` for a stale ETag and HTTP 409 `idempotency_conflict` for a reused key with a different body (IFR-007). |
| Device | Writers state `device_offline` or `device_timeout` in text on the device row and the compartment timeline with the last report time. | The API converts a missing controller session and a missing acknowledgement into the two HTTP 503 problem states (IFR-018). |

## 10. Security-sensitive UI patterns

Writers confirm each sensitive action with a dialog naming the target record, the scope, and the consequence. Writers require a fresh MFA step-up for elevated scopes under IFR-010 and SEC-002.

**Credential issue and revoke.** Writers show holder, compartment scope, expiry rule, and use count before issuance (SEC-006). Writers show the lockout and revocation consequence text before revocation (SEC-007). Writers render zero credential values in confirmation dialogs, lists, and logs.

**Tenant switch.** Writers state the current tenant and the selected tenant in the confirmation surface for ACT-01. Writers clear prior-tenant presentation state on switch (Proposed, UX-RBAC Section 4).

**Emergency opening.** Writers route emergency opening requests from SCR-OFF-012 with the named authorizer, second person, reason, and time recorded before actuation under the Proposed dual control default (SEC-027, SAF-008). Writers show door state before and after the opening in the incident record. Writers require the post-opening inspection covering contents, occupancy, door and latch state, and reseal state where the model applies. The per-tenant dual control variation reads Contradictory pending an A12 ruling.

**Unlock actions.** Writers state unlock-adjacent actions in office screens as record actions with evidence wording from Section 11. Writers ground each office unlock action in a validated assignment and credential record through CONT-06 and CONT-07 (IFR-018).

## 11. State and evidence wording duties

Writers keep the platform record and the device evidence record as separate columns, separate badges, and separate timestamps on locker, assignment, dashboard, and exception screens. Software authorization records an attempt. Sensor and inspection evidence records an outcome (IFDEV-CAT, Section 5).

| Wording | Evidence required | Screen duty |
|---|---|---|
| Assignment recorded | A validated assignment record in the platform record for one compartment and one holder scope | Writers label the column or badge with the assignment state, holder scope, and assignment time. Writers derive zero occupancy fact from the assignment record. |
| Occupancy reading reported | A device occupancy report (EVT-03) for the compartment with device timestamp and platform receipt time | Writers label the reading with the value in words (occupied or empty), the device timestamp, and a stale flag after a disconnect until a fresh report arrives (DEV-011, DEV-012, DEV-016). Writers derive zero item identity, zero item count, zero owner, and zero custody state from the reading. |
| Command submitted | Command issue recorded with `commandId` and `correlationId` (DEV-005) | Writers state the submission step in text on the compartment timeline. |
| Device acknowledged | Controller acknowledgement correlated to the `commandId` (DEV-007) | Writers state controller acceptance only. Writers derive zero door fact from the acknowledgement. |
| Door observed open / door observed closed | Hardware door state report for the compartment (DEV-011) | Writers state the observed value with the device timestamp. Where the model reports zero door state, writers record Unknown for the model and route the step to an inspection record (SAF-001). |
| Occupancy confirmed | Occupancy reading joined to the same compartment and the same `correlationId` (SAF-002) | Writers join the reading to the step through the correlation identity. |
| Deposit recorded / pickup recorded / custody transfer recorded | Valid digital record joined with matching physical evidence for the same compartment and the same `correlationId` (CMD-03, CMD-04, EVT-05, EVT-06) | Writers state the recorded outcome only after the join completes. Holder confirmation alone completes zero steps. |
| Mismatch held | Hardware-reported compartment identity or occupancy reading disagrees with the assignment record (SAF-002) | Writers hold the step, freeze the compartment record, keep item state unchanged, and alert ACT-03 with both identities or both readings in text. |

Writers render assignment state and occupancy reading in separate list columns on SCR-OFF-011 and SCR-OFF-013. An active assignment beside an empty occupancy reading presents a divergence for exception triage. An occupied reading beside zero active assignment presents a divergence for exception triage. Writers route each divergence to SCR-OFF-012 with both values and both timestamps in text.

Writers mark retained device state as stale after a disconnect. A retained value proves last published state with publish time and proves zero current facts after a disconnect (DEV-016). Writers show the stale flag and the publish time on every retained value presentation.

## 12. Accessibility duties

Writers test office screens to the WCAG 2.2 AA candidate target with zero compliance claim until the sponsor records the governing version under C-71 (A11Y-001). Writers carry OD-07, the input border contrast defect, as an open defect against A11Y-005.

Writers operate every interactive element by keyboard with visible focus, arrow-key grid movement, Enter activation on the focused row, and Escape closure with focus return (A11Y-002). Writers show a visible focus indicator on every interactive element (A11Y-003). Writers state each status in text in the map, the detail view, and the grid row and rely on colour for zero state (A11Y-004). Writers keep locker identity, price, and expiry visible at 200 percent font scaling with zero truncation and grow each card vertically in place of a target size reduction (A11Y-006). Writers present problem title and detail text in plain language on office screens (A11Y-010). Writers record compliant locker counts and commissioning duties for facility screens under A11Y-009, with numeric reach, force, and clearance values Unknown pending hardware owner records.

## 13. Open values and Proposed items

| Item | Status | Owner role | Effect on this specification |
|---|---|---|---|
| Office web framework for CONT-01 | Unknown | A8 with A7 input | Writers specify behaviour and contracts with zero framework claim. |
| Token lifetimes, refresh rotation, signing key rotation, password hashing, key management | Unknown (SEC-010) | Security Engineer function with A12 review | Session durations stay unset. Expiry behaviour follows SEC-002. |
| Office offline posture and read-only banner | Unknown under IFR-010, banner Proposed in Section 9 | A12 with A8 input | Writers grant zero offline write authority and carry the banner as Proposed. |
| Saved views store, scope, and sharing rule | Proposed in Section 4 | A7 with A8 input | Writers specify filter and sort capture with the storage rule open. |
| Governing WCAG version under C-71 and OD-07 contrast defect | Contradictory version, open defect (A11Y-001) | Sponsor with A14 decision record | Writers test to the WCAG 2.2 AA candidate with zero compliance claim. |
| Numeric rate limits per client class | Unknown (IFR-009, IFR-014) | A11 with operations evidence | Writers honour `Retry-After` values with zero numeric limit claim. |
| Idempotency key retention window | Unknown (IFR-007) | A11 with A7 input | Writers reuse keys inside one submit intent with zero retention claim. |
| Acknowledgement deadline and door command lifetimes | Unknown per device profile (IFR-018, DEV-006, DEV-007) | A10 with A11 and A12 review | Writers render `device_timeout` states with zero deadline value claim. |
| Emergency dual control variation and authorizer list per tenant | Contradictory default, list Unknown (SEC-027) | Information Security Lead function (A12) | Writers test office emergency actions to the Proposed dual control default. |
| Guest credential duration | Unknown, tenant configuration owns the value (SEC-008) | Compliance Officer function (A13) | Writers render the tenant-configured duration with zero invented value. |
| Realtime dashboard transport product | Proposed, product selection open (ARCH-CONT) | A5 with A7 review | Writers specify patch behaviour with zero product claim. |
| Runtime version for CONT-06 | Proposed pending an ADR (ARCH-CONT) | A7 with A5 review | Writers pin zero framework version in office contracts. |

## 14. Traceability and status note

Writers trace SCR-OFF-001 to SCR-OFF-022 to UX-SCREENS Section 3 and SCR-OFF-023 to SCR-OFF-030 to the UX-SCREENS appendix frame table. Writers trace frame files to the design pack listing `design/mockups/screens/` verified at writing: 02-web-dashboard.png, 03-web-lockers-assignment.png, 09-evidence-chain.png, 12-tenants-onboarding.png, 13-facilities-devices.png, 14-credentials-revocation.png, 15-billing-invoices.png, 16-maintenance-workorders.png, 17-identity-users.png, 18-integrations-webhooks.png, and 23-state-gallery-web.png. Writers trace role grants, hide duties, deny behaviour, tenant switching, session expiry, and support elevation to UX-RBAC Sections 3 to 6 and SEC-011 to SEC-020. Writers trace common REST duties to IFR-001 to IFR-009, the office session to IFR-010, integrations to IFR-013, IFR-014, IFR-019, and IFR-020, device provisioning to IFR-018, and event correlation duties to IFR-021 and IFR-022. Writers trace credential lifecycle duties to SEC-006 to SEC-009, audit duties to SEC-025 and SEC-026, emergency duties to SEC-027 and SAF-008, evidence wording duties to SAF-001 to SAF-007 and DEV-005 to DEV-016, privacy duties to PRI-001, PRI-005, and PRI-006, and accessibility duties to A11Y-001 to A11Y-010. Writers trace container CONT-01 and CONT-06 duties, Material 3 adaptive assignment, and Proposed technology flags to ARCH-CONT Sections 3 to 5.

Writers mark this specification Proposed. Test evidence for this specification: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect with A7-dotnet-backend-architect input | Initial Phase 07 office web specification APP-OFFICE covering ten modules, dashboard and exception widgets, hide, disable, and deny semantics, API dependencies, failure states, and evidence wording duties | Pending A7, A12, and A0 review |
