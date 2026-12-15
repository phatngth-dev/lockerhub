---
id: UX-RBAC
title: LockSys Role Navigation Permission Matrix
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A3-product-business-analyst
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "fa73ce1d76f67667f62b4e887778d5d1ac8c3d6a"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Role Navigation Permission Matrix (UX-RBAC)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this document. The Product and Business Analyst (A3), the Security Architect (A12), and the Documentation Architect (A0) review this document. Writers claim approval for zero grants in this document. Sponsor decision DEC-P00-01 stays pending.

## 1. Purpose and scope

Writers use this document to fix the allowed navigation area per role per surface, the permission-denied behaviour per surface, the session and tenant switching rules, and the elevation rules for support and auditor roles. Writers trace every cell to a SEC statement in the [security, privacy, safety, and accessibility requirements](../../docs/04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Writers reuse SURF IDs from the [product surface map](product-surface-map.md) (UX-SURFACE) and IA IDs from the [information architecture](information-architecture.md) (UX-IA). Writers take ACT IDs and authorization role anchors from the [persona and role catalog](../../docs/01-product/persona-role-catalog.md). Readers find full source paths in the [source freeze manifest](../../docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 05 writers produce sibling documents in the same run, and sibling paths stay unconfirmed until the coordinator reruns the gate checker. Writers link confirmed documents only and name sibling Phase 05 documents in words.

## 2. Reading rules

Writers use five cell codes. A cell with code `--` grants no navigation area on that surface. A grant in one cell expands no cell in another row or column.

| Code | Meaning |
|---|---|
| Full | The role administers the area inside the stated tenant or platform scope. |
| Read | The role views records and exports where SEC-CAT allows export, and performs no mutation in the area. |
| Own | The role reaches the actor's own records and credentials only. |
| Assigned | The role reaches records inside an assignment, shift, roster, or work order grant. |
| -- | No area. The surface hides the entry and the API denies the call. |

Writers state the enforcement rule once for the whole matrix. The gateway checks OAuth scope and RBAC role together on every endpoint. A scope narrows a role and expands no role. Every endpoint resolves tenant identity before a module handler runs (SEC-001). A scope and role mismatch returns HTTP 403 `forbidden` with an audit record where the audit rule applies (SEC-011). Interface hiding counts as presentation. A client passes no permission test on hiding alone (SEC-011).

Writers separate delivery roles from runtime authorization. A delivery role on the build team grants no cell in Section 3. A runtime grant records the person, the ACT anchor, the tenant or site scope, the approver, and the grant dates. The persona and role catalog Section 5 states the separation rule.

## 3. Role by surface by navigation matrix

| Role | SURF-01 office web | SURF-02 operator PWA | SURF-03 recipient web | SURF-04 kiosk | SURF-05 CLI | SURF-06 API and portal |
|---|---|---|---|---|---|---|
| ACT-01 Platform Admin, authorization role Platform admin | Full in IA-10 platform scope: tenant create, suspend, export, delete, branding, feature flags, SLA parameters. Read in IA-02 and IA-06 cross-tenant. Tenant-internal work only under a selected tenant context. IA-08 Evidence only with an evidence clearance grant. (SEC-012, SEC-019) | -- | -- | -- | Assigned administration commands inside the same platform scope as SURF-01, with a selected tenant context where the command targets a tenant (SEC-004) | Full platform scope for tenant and settings administration. Cross-tenant read for billing and maintenance. No bypass of tenant isolation. (SEC-012) |
| ACT-02 Tenant Admin, authorization role Tenant admin | Full inside one tenant in IA-02 to IA-07, IA-09, and IA-10 own-tenant settings. IA-08 Evidence only with an evidence clearance grant. No second tenant. (SEC-012, SEC-019) | -- | -- | -- | -- under the base grant. Writers record CLI authority past web office parity for the tenant admin anchor as an open discovery question in the persona catalog Section 3. | Tenant administration calls inside the one tenant. No evidence custody detail without an evidence grant. (SEC-012) |
| ACT-03 Site Manager, authorization role Operator | Full for facility, assignment, parcel oversight, and maintenance scopes in IA-02, IA-03, IA-04, IA-05, IA-07. No custody edit. No evidence export. (SEC-013) | Assigned on site rounds: assigned site tasks in IA-12 to IA-14 where a roster assignment states the task | -- | Assigned attendant use in IA-22 after a staff role check, inside the assigned site. On-site oversight of IA-20 and IA-21 operations. | Assigned operations commands inside the assigned site scope. Writers mark the command set Proposed pending the CLI command inventory. | Facility, assignment, parcel oversight, and maintenance calls inside the assigned site scope. (SEC-013) |
| ACT-04 End User (Customer) | -- | -- | Own in IA-15 to IA-19: own rentals, own parcel pickup, own wallet actions, own notifications. No administration group. No second customer record. No second tenant. (SEC-016) | Own task in IA-21: rental, pickup, and credential presentation for the holder's own credential. No persistent session. (SEC-003, SEC-016) | -- | Own-record calls under the holder session. Wallet actions follow the wallet gate in A11Y-007. (SEC-016) |
| ACT-05 Courier | -- | Assigned in IA-12 deposit and IA-13 assigned returns and IA-14 own shift history for the signed-in shift. No customer pickup credential validation. No assignment logic. No prior shift history. (SEC-016) | -- | Assigned in IA-21: deposit assist and confirmed return collection for assigned tasks. Customer pickup stays with the customer credential. (SEC-016) | -- | Assigned task calls for the signed-in shift: parcel check, deposit, assigned return. (SEC-016) |
| ACT-06 IT Admin, authorization role Operator | Assigned in IA-02 device health, IA-03 charging state, IA-07 maintenance scheduling. No tenant billing. No user role management. (SEC-013) | Assigned in the field for device and IT asset tasks inside a roster grant | -- | Assigned on-site device work in IA-21 and IA-22 inside a roster grant | Assigned device, charging state, IT asset, and scheduling commands (SEC-004) | Device, charging state, IT asset, and maintenance scheduling calls. No billing calls. No role management calls. (SEC-013) |
| ACT-07 Law Enforcement Officer | Read and write custody in IA-08 Evidence under evidence rules, plus IA-03 evidence assignment read and IA-02 evidence locker region. No custody event modification. No billing. No identity administration. (SEC-014, SEC-019, SEC-025) | -- | Assigned custodian access where a surface rule confirms custodian access to a notice-scoped presentation. Writers mark the custodian entry rule Proposed pending the surface rule record. | Assigned in IA-21 for evidence locker presentation under custody rules. Offline evidence access holds no allowance in the Proposed default. | -- under the base grant. Writers state no CLI evidence command in v1 scope. | Evidence and evidence locker read calls, plus custody registration and export calls under SEC-019 and PRI-005. No custody modification call. (SEC-014) |
| ACT-08 Maintenance Technician, authorization role Operator | Assigned in IA-07 assigned work orders, IA-02 alert read, IA-03 locker state read. No evidence facet. No billing. No assignment of a second technician work order without a Site Manager grant. (SEC-014) | Assigned on site in IA-12 to IA-14 for confirmed tasks and device work inside a roster grant | -- | Assigned on-site device work in IA-21 and IA-22 inside a roster grant | Assigned work order and locker state commands inside the assignment | Assigned work order and locker state read calls. No evidence call. No billing call. (SEC-014) |
| ACT-09 Finance Manager | Full for billing, plan, and subscription scopes in IA-06, plus IA-04 subscription read and IA-02 revenue region. No locker assignment change. No user role change. (SEC-015) | -- | -- | -- | -- under the base grant | Billing, plan, and subscription read calls, plus payment method and plan calls the billing statements allow. No assignment call. No role call. (SEC-015) |
| ACT-10 Hardware Integrator | -- | -- | -- | -- | Assigned in IA-23 configuration commands for controllers, RFID readers, and biometric devices, plus telemetry proof calls | Assigned integrator calls for enrolment, configuration, and telemetry inside the device profile scope. Controller certificates follow SEC-020. |
| ACT-11 Security Auditor, authorization role Auditor | Read in IA-08 evidence audit read, IA-09 identity audit read, IA-02 alert read. Export audit evidence. No audit modification. No custody modification. (SEC-015, SEC-019, SEC-025) | -- | -- | -- | Read audit commands where the CLI design states an audit command group, inside the grant scope. Writers mark the command set Proposed. | Evidence audit read, identity audit read, and dashboard alert read calls, plus audit export. No mutation call. (SEC-015) |
| ACT-12 Support Agent, authorization role Support with elevated access under grant | Base grant: Read in IA-02, Assigned lookup in IA-04 and IA-05 case work. No refund approval. No billing change. No evidence custody detail. Elevated grant per Section 6. (SEC-015) | -- | -- | -- | Base grant: no elevated command. Elevated grant per Section 6 inside the grant scope and dates. | Base grant: rental lookup, parcel oversight, and dashboard read calls. No refund or billing change call. No evidence detail call. (SEC-015) |
| Grouped Support and Operations roster, authorization role Operator | Assigned inside the roster scope across ACT-03, ACT-06, ACT-08, and ACT-12 duties. The roster row grants no area past the anchor rows in this table. | Assigned where a roster assignment states an on-site task for an anchor actor | -- | Assigned on-site work for an anchor actor inside the roster scope | Assigned commands for an anchor actor inside the roster scope | Assigned calls for an anchor actor inside the roster scope |
| Walk-up recipient with no account session | -- | -- | Notice-scoped entry only: the notice link resolves the holder session check, then IA-17 or IA-18 for the noticed record. No account areas. | Own task in IA-21 for the presented credential. No account area. Full session wipe. (SEC-003) | -- | No direct call. Presentation validation runs through the kiosk service credential. (SEC-016) |
| ASTAKE-INT-01 API integrator | -- | -- | -- | -- | -- | Assigned in IA-24 and API calls under client credentials with narrow granted scope, tenant scoped identifiers, signed webhooks, and rate limits. No interactive session elevation. (SEC-005) |
| Kiosk service, machine account | -- | -- | -- | Full for access validation under a device-bound credential. No hierarchy administration. No billing management. No evidence registration. (SEC-016) | -- | Access validation calls under the device-bound credential, bound to one tenant, one facility, and an enumerated locker set for controllers (SEC-020). |

Writers note three parsing rules for the matrix. First, a Read cell in IA-08 for ACT-11 covers audit read and export and covers no custody write. Second, an empty base grant for ACT-10 on SURF-01 grants no office facet and a later office need follows a separate ACT grant. Third, the grouped roster row adds no permission past the anchor rows and exists to carry roster assignments for ACT-03, ACT-06, ACT-08, and ACT-12.

## 4. Session and tenant switching rules

| Rule | Surface | Behaviour writers design | SEC trace |
|---|---|---|---|
| Tenant identity resolves before content | SURF-01, SURF-03, SURF-06 | The signed-in session carries the tenant claim. The surface shows tenant context in the top bar on SURF-01 and resolves the tenant before any record query. An unauthenticated request receives denial with a security log entry. | SEC-001 |
| Every record carries one tenant identity | All surfaces | Tenant, Site, Zone, LockerBank, Compartment, Assignment, Reservation, Access Credential, Door Command, custody, billing, audit, export, cache, message topic, log, and backup records scope to one tenant. A cross-tenant create, read, update, export, or restore fails and writes a security log entry naming both tenant identities and the actor. | SEC-017 |
| Office tenant selector, ACT-01 | SURF-01 IA-01 and IA-10 | ACT-01 holds no tenant-internal landing without a selected tenant context. Selecting a tenant re-resolves facets, dashboard values, and queries to that tenant. Writers propose that a switch clears prior-tenant filter values, open dialogs, and cached detail cards before the new tenant content renders. Audit records name the actor and the selected tenant per session segment. | SEC-012; tenant selector behaviour Proposed |
| Office tenant selector, ACT-02 | SURF-01 IA-01 | ACT-02 holds a one-tenant bound session. The selector shows the bound tenant and offers no second tenant entry. A token tenant claim that mismatches the path tenant returns tenant_mismatch. A foreign resource identifier returns not_found with no protected content. | SEC-012, SEC-018 |
| Session expiry on SURF-01 | SURF-01 | The surface presents a sign-in again dialog at expiry. No queued mutation submits automatically after sign-in. The actor reopens the task inside the facet after a fresh MFA session. | SEC-002 |
| Recipient session check on deep link entry | SURF-03 IA-15 to IA-19, SURF-04 IA-21 | A notice link or push tap opens the owning record only after the holder session check passes. The link carries a record identifier and carries no PIN, QR payload, guest pass secret, or token. | SEC-001, SEC-003, SEC-018, SEC-026; PRI-001 |
| Operator shift sign-in and handover | SURF-02 IA-11 | Sign-in precedes every tab. End shift attempts queue sync, wipes the session token, courier display data, cached parcel lists, and local history, and retains sealed queue entries with no access for the incoming courier. The next courier signs in and opens IA-12. | PRI-008; SEC-016 for shift scope |
| Kiosk short session | SURF-04 IA-20 to IA-22 | No persistent walk-up session exists. Each task binds to one short session. PIN digits, receipt destinations, rental summary, credential presentation state, and the spoken prompt queue wipe at completion, timeout, and return to the attract screen. Attendant sessions wipe on the same rule and require fresh staff credential entry. | SEC-003, PRI-008 |
| CLI profile switch | SURF-05 IA-23 | Profile selection keys token storage by profile, base URL, and subject in the operating system keychain. Switching profile starts a device authorization sign-in with MFA in the browser. No token writes to a config file, environment file, log line, argument, or standard output. Keychain absence fails closed with exit 3 and no plaintext fallback. | SEC-004 |
| Service session boundary | SURF-06 | Client credentials and device certificates hold narrow scope. A service session gains no elevation into an interactive operator session. Webhook secrets return at registration only and stay out of later responses. | SEC-005, SEC-020 |
| Credential lifecycle at presentation | SURF-03, SURF-04 | Issuance binds one tenant scope, one compartment scope or one named compartment set, and a stated expiry time or use count, with an audit event per issuance. Revocation invalidates at once in the platform record, terminates active sessions for the credential, logs actor and time, and allows no reactivation of the same credential. Five failed presentations lock for 30 minutes. Ten failed presentations revoke. Success resets the counter to zero. | SEC-006, SEC-007, SEC-008 |

## 5. Permission-denied behaviour per surface

| Surface | What the actor sees | What the platform returns and records | Recovery path writers show |
|---|---|---|---|
| SURF-01 office web | The facet or action stays hidden as presentation. A direct entry or a clearance failure shows a denial message bar that names the denial. An evidence clearance failure names no custody content. On expiry the actor sees the sign-in again dialog. | HTTP 403 `forbidden` for scope and role mismatch, HTTP 403 and a security alert for evidence clearance failure, tenant_mismatch for a token and path tenant mismatch, not_found with no protected content for a foreign identifier. Audit records where the audit rule applies. | Sign in again after expiry. Request the grant through the tenant administrator or platform administrator path. No queued mutation auto-submits after sign-in (SEC-002). |
| SURF-02 operator PWA | The unassigned tab content and task stay absent. A blocked deposit shows an error card in text beside the scan action, for example an unknown code, a locker mismatch with both identities in text, or no suitable locker with a direction to site operations. | Gateway denial under SEC-011 for out-of-shift or out-of-assignment calls. Rejected assignment codes stop the flow before any locker request. | Rescan, type the code manually, scan the physical locker label, or escalate to site operations. The courier picks no locker in the app. |
| SURF-03 recipient web | A revoked or locked credential leaves the presentable wallet display and the wallet detail shows the platform state in text. An expired credential shows expiry text with the renewal or support path the platform returns. No administration area appears. | Own-record scope denial under SEC-016 for a second customer or second tenant record. Credential state follows SEC-007. | Renew, request a replacement credential through the platform flow, or use the kiosk path with attendant help. |
| SURF-04 kiosk | Denial, lockout, and revocation states show in text beside the entry control. The session stays open for another presentation until lockout or revocation applies. A fault state shows the locker number and a staff help message with personal data suppressed. | Validation against the platform record online in the Proposed default. Failed presentation counters, lockout, and revocation follow SEC-007. Offline denial follows the SEC-009 fail-closed default pending the ruling. | Present again inside the allowed count, use another credential path the unit equips, or request attendant help in IA-22. |
| SURF-05 CLI | Errors print in plain language on standard error. Progress stays off standard output. No token value prints in any stream. | Problem mapping through the stable problem type. Keychain absence exits 3 with no plaintext fallback. Denial responses carry no credential echo. | Sign in through the device authorization flow, select the correct profile, or request the grant. |
| SURF-06 API and portal | Portal examples show record identifiers only. Problem responses carry a human-readable title and detail. | HTTP 403 forbidden, tenant_mismatch, not_found with no protected content, and idempotency_conflict for a repeated key with a different body. Each denial writes an audit or security log record where the rule applies. | Correct scope, tenant context, or idempotency key and retry. A repeated key with an identical body returns the stored first response with no state change. |

Writers state one allowance for every surface. A denial message names the denial and the next valid action. A denial message exposes no record content outside the actor scope, no custody content on an evidence clearance failure, and no submitted credential value in any surface (SEC-026).

## 6. Elevation rules for support and auditor roles

### 6.1 ACT-12 Support Agent base grant and elevation

The base grant holds rental lookup, parcel oversight, and dashboard read scopes, with escalation to ACT-03 Site Manager or ACT-08 Maintenance Technician (SEC-015). The persona and role catalog authorization row adds an elevated access variant for ACT-12 with a platform grant.

Writers design elevation under five rules. Writers mark the rule set Proposed pending A12 review of the grant workflow.

1. A named grantor approves elevation. The grantor is the Platform Admin for platform scope or the Tenant Admin for tenant scope.
2. The grant record names the person, the ACT-12 anchor, the tenant or site scope, the approver, the permitted elevated areas, and the grant start and end dates.
3. The elevated session stays inside the grant scope and dates. Elevation expands no tenant scope and grants no evidence custody detail and no refund approval and no billing change unless a separate SEC statement records the expansion. Writers state no such expansion in this document.
4. The platform writes an audit record per elevated session. The audit trail names actor, tenant, endpoint, and trace identifier with no credential value (SEC-025, SEC-026).
5. At expiry or revocation of the grant, the surface returns to the base grant facets. In-flight elevated actions stop at the next gateway check.

### 6.2 ACT-11 Security Auditor read and export scope

ACT-11 holds evidence audit read, identity audit read, and dashboard alert read scopes, plus audit evidence export (SEC-015). The auditor authorization row in the persona catalog confirms read and export scope under a Platform Admin grant for platform scope or a Tenant Admin grant for tenant scope.

Writers design the auditor surface under four rules.

1. Custody and audit views render no edit or delete action. Custody events stay append-only and corrections write compensating events (SEC-025).
2. Every evidence and audit export writes a log record with actor, time, scope, and format and alters no exported chain (PRI-005, SEC-019).
3. The Evidence facet shows to ACT-11 under the audit read scope. A clearance failure returns HTTP 403 and sends the security alert (SEC-019).
4. Auditor elevation grants no write path. A need for custody action routes to ACT-07 under custody rules or to a cleared administrator under SEC-019.

### 6.3 Adjacent elevation rules matrix users need

| Elevation | Grant | Limit writers design | Trace |
|---|---|---|---|
| Evidence clearance for ACT-01 or ACT-02 | Evidence clearance grant recorded per actor | Shows IA-08 Evidence. Grants no custody edit. Logs every export. Clearance failure returns HTTP 403 with a security alert. | SEC-019 |
| ACT-08 assignment of a second technician work order | Site Manager grant | Grants assignment action inside IA-07 for the named work order scope. Grants no evidence and no billing area. | SEC-014 |
| Emergency opening | Named authorizer plus a second authorized person, a reason, and a time recorded before actuation under the Proposed dual control default | Logs door state before and after, writes a custody-grade audit event, enters post-action review, and requires a post-opening inspection. One person completes no emergency opening alone under the Proposed default. The per-tenant policy variation stays Contradictory pending the A12 ruling. | SEC-027, SAF-008 |
| Attendant override at SURF-04 | Staff credential plus role check at the kiosk | Override actions cover opening after a verified presentation, privacy clear, marking a locker unavailable, and requesting a work order. Each override records a reason and door state before and after. The attendant enters no customer PIN. | Kiosk design Section 6.1; SEC-016 |
| Operator grant and roster assignment | Tenant Admin grant or Site Manager assignment inside tenant scope, with a roster record per assignment | Grants assigned site, zone, or asset scope for the Operator authorization role across ACT-03, ACT-06, ACT-08, and ACT-12 anchors. The roster record bounds the grant dates and scope. | Persona catalog Section 3, Operator row |

## 7. Negative cases testers carry into Phase 12

Writers list the negative cases the matrix implies. The acceptance criteria catalogue owns criterion IDs and evidence artifacts in a sibling Phase 04 document named by title in words.

| Case | Expected result | Trace |
|---|---|---|
| ACT-02 session requests a second tenant record through SURF-01 or SURF-06 | tenant_mismatch or not_found with no protected content, plus a security log entry naming both tenant identities and the actor | SEC-017, SEC-018 |
| ACT-12 requests a refund approval or a billing change under the base grant | HTTP 403 forbidden with an audit record | SEC-011, SEC-015 |
| ACT-11 requests a custody edit or an audit edit | No edit action renders and the API denies mutation. Custody events stay append-only. | SEC-015, SEC-025 |
| ACT-01 without an evidence grant opens IA-08 custody detail | HTTP 403, a security alert, and a denial message with no custody content | SEC-019 |
| ACT-05 presents a customer pickup credential at SURF-02 | Denial. ACT-05 holds no customer pickup validation scope. | SEC-016 |
| ACT-05 opens history from a prior shift | Denial. Prior shift history stays sealed from the incoming courier. | SEC-016; PRI-008 |
| Walk-up holder leaves a kiosk task idle | Session wipe of PIN digits, destinations, rental summary, presentation state, and spoken prompt queue, then attract screen return | SEC-003, PRI-008 |
| CLI runs with no operating system keychain | Exit 3, no plaintext fallback, no token in any output stream | SEC-004 |
| API integrator attempts interactive elevation | Denial. A service session holds no elevation into an interactive operator session. | SEC-005 |
| Cross-tenant cache, job, export, message topic, or backup access | Failure in every negative case. The release gate holds negative cross-tenant evidence across tokens, caches, jobs, exports, message topics, and backups before any release claim. | SEC-018 |

## 8. Open values and contradictions

| Item | Status | Owner | Matrix effect |
|---|---|---|---|
| Emergency dual control variation, INV-30 against EX-09 per-tenant Unknown | Contradictory. Writers propose dual control unless a recorded tenant policy with compensating audit states otherwise. | Information Security Lead function (A12) | Section 6.3 emergency row tests to the Proposed default until the ruling record lands (SEC-027). |
| Offline credential limit, cache validity window, and queued confirmation scope | Unknown. Writers apply the fail-closed Proposed default. The signed QR proposal and the cached window proposal conflict on scope. | Compliance Officer function (A13) with A12 review, sponsor acceptance for the bounded revocation lag | SURF-02 queued entries and SURF-04 cached presentation stay Proposed. Door commands stay online. (SEC-009) |
| CLI authority parity past web office for platform admin, tenant admin, and operator roles | Unknown. Discovery leaves parity open. | System Architect with Security Engineer | ACT-02 CLI remains `--` under the base grant and ACT-03 and ACT-08 CLI cells stay Assigned and Proposed. |
| Actor to evidence grant mapping | Proposed | A12 with the tenant administrator path | IA-08 visibility for ACT-01 and ACT-02 follows the grant record (SEC-019). |
| Token lifetimes, refresh rotation, signing key rotation, password hashing, and key management values | Unknown | Security Engineer function with A12 review | Session durations stay unset in design. Expiry behaviour follows SEC-002 and SEC-010. |

## 9. Evidence and status note

Writers mark every cell, switching rule, denied behaviour, and elevation rule Proposed. Writers trace grant rules to authorization rows in SEC-012 to SEC-020 and mark grant workflow detail Proposed where SEC-CAT states the permission and states no workflow. Test evidence for this document: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace ACT-01 and ACT-02 cells to SEC-012. Writers trace ACT-03 and ACT-06 cells to SEC-013. Writers trace ACT-07 and ACT-08 cells to SEC-014. Writers trace ACT-09, ACT-11, and ACT-12 cells to SEC-015. Writers trace ACT-04, ACT-05, and kiosk service cells to SEC-016. Writers trace tenant switching to SEC-001, SEC-017, and SEC-018. Writers trace session rules to SEC-002 to SEC-010. Writers trace denied behaviour to SEC-011, SEC-018, SEC-019, and SEC-026. Writers trace auditor limits to SEC-015, SEC-019, and SEC-025. Writers trace support limits to SEC-015. Writers trace emergency elevation to SEC-027 and SAF-008. Writers trace audit attribution to SEC-025 with KPI-10 denominator Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 05 role navigation permission matrix with denied behaviour and elevation rules | Pending A3, A12, and A0 review |
