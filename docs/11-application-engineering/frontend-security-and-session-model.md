---
id: APP-SECUI
title: LockSys Frontend Security and Session Model
status: draft
owner: A12-security-architect
reviewers:
  - A14-qa-verification-engineer
  - A9-data-multitenancy-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "a264d624500ceb3e20cc14763104bfcc0e6eef95"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Frontend Security and Session Model (APP-SECUI)

Status: Proposed. The Security Architect (A12) owns this model with input from the QA and Verification Engineer (A14) and the Data and Multitenancy Architect (A9). The Documentation Architect (A0) reviews this model. No rule in this model carries Approved status. This model proves no product implementation. Test evidence for this model: none.

## 1. Purpose and scope

Writers use this model for Phase 07 activities 6 and 8: frontend to API contracts, session and credential lifecycle, and security-sensitive user interface patterns for unlock, emergency access, credential issue and revoke, and tenant switch. Readers use this model to build and test every security screen on the office web surface (SURF-01), the operator field surface (SURF-02), the recipient web surface (SURF-03), the kiosk surface (SURF-04), the CLI surface (SURF-05), and the API and events surface (SURF-06).

Writers take the requirement statements from the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) rows SEC-001 to SEC-027, temporal and revocation rules from [domain events and commands](../03-domain/domain-events-and-commands.md) (DOM-EVENTS) CMD-01 to CMD-09 and EVT-01 to EVT-12, physical evidence rules from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) (DOM-PHYSTATE), trust zones TZ-01 to TZ-08 and boundary crossings BC-01 to BC-13 from [integration and trust boundaries](../05-architecture/integration-and-trust-boundaries.md) (ARCH-TRUST), and screen state codes and ladder wording from the [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite SEC, CMD, EVT, TZ, and BC labels as trace anchors and claim zero implementation from a citation.

Checker note for parallel writers: Phase 07 writers produce sibling documents in the same run, and sibling paths stay unconfirmed until the phase gate. Writers reference sibling Phase 07 documents by title in words and link no sibling Phase 07 file from this document. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Session lifecycle per surface

The platform resolves tenant identity before a module handler runs and authenticates each API request (SEC-001). A scope narrows a role. A scope expands zero rights (SEC-011, TZ-02). Table 1 states the session rule per surface. Writers hold each lifetime value Unknown under SEC-010. A surface shows the session expiry and the credential expiry in text on the screens in Section 6. A surface invents zero local lifetime.

| Surface | Issue | Refresh | Idle and expiry | Revoke propagation |
|---|---|---|---|---|
| SURF-01 office web, TZ-02 and TZ-03, BC-01 | The platform runs Authorization Code with PKCE and requires MFA for each office session and each elevated scope (SEC-002). The session binds one actor, one role set, and one tenant scope. ACT-01 holds platform scope and selects a tenant context under Section 4. | The surface refreshes the token inside the rule in Section 3. A refresh failure moves the surface to the expired state in Section 9. | Idle timeout and token lifetimes read Unknown (SEC-010). The Security Engineer function approves each value with A12 review. | Revocation terminates the session for the credential (SEC-007). The surface discards a screen copy of the prior tenant data under Section 4. |
| SURF-02 operator field web, TZ-02, BC-02 | The surface validates credentials against the platform record online (SEC-003). The v1 default in SEC-CAT Section 1 covers responsive web and PWA delivery. A native form applies when the sponsor records a native surface in scope. | The surface follows the same refresh rule as SURF-01. A refresh failure blocks a new door command and holds a queued report under the companion offline and error state model. | Idle and expiry values read Unknown (SEC-010). Shared device handover wipes the session token and local history (PRI-008). | Revocation and lockout reach the surface at the next platform validation (CMD-06, EVT-08). The surface enforces a queued state event on reconnect. |
| SURF-03 recipient web, TZ-02, BC-02 | The surface validates credentials against the platform record online (SEC-003). The platform issues a locker Access Credential under SEC-006 with one tenant scope, one compartment scope or one named compartment set, and a stated expiry time or a stated use count. | The surface refreshes the account session under Section 3. The locker credential lifecycle stays separate from the account session refresh. | Account idle and credential expiry values read Unknown. The surface shows the credential expiry in text before the wallet gate opens (A11Y-007). | Revocation terminates sessions for the credential (SEC-007). A discharged credential rejects each later presentation (CMD-04, EVT-06). |
| SURF-04 kiosk, TZ-02 and TZ-04, BC-05 | The kiosk holds zero persistent user session for a walk-up holder. The kiosk binds each task to one short session (SEC-003). The kiosk service authenticates with a device bound credential (Proposed, BC-05). The holder proves access through a presented locker credential. | The surface runs zero user token refresh. The kiosk service refreshes a device credential under the device profile rule, value Unknown. | The kiosk shows an inactivity warning with a countdown and a More time action (A11Y-008). Idle start and countdown values read Proposed in the kiosk design. Timeout enters the expired and privacy clear state. | The surface wipes PIN digits, receipt destinations, rental summary, credential presentation state, and the spoken prompt queue at completion, at timeout, and at return to the attract screen (SEC-003, PRI-008). |
| SURF-05 CLI, TZ-03, BC-03 | The CLI runs the OAuth 2.0 device authorization grant for operator sign-in and completes MFA in the browser (SEC-004). | The CLI stores access and refresh tokens in the operating system keychain keyed by profile, base URL, and subject. Refresh rotation values read Unknown (SEC-010). | Idle and expiry values read Unknown. The CLI shows no token value in a status line. | The CLI loses zero authority from a keychain failure. The CLI fails closed with exit 3 and offers zero plaintext file fallback (SEC-004). A revoked session rejects at the next CLI call. |
| SURF-06 API and events, TZ-01 and TZ-08, BC-04 and BC-12 | The platform runs the client credentials grant with a narrow granted scope for the API integrator and the CI service account (SEC-005). Key format, rotation, and session issuance values stay Unknown (BC-04). | The service refreshes a service session inside the granted scope. Each refresh preserves zero scope expansion. | Expiry values read Unknown. | The platform revokes a service credential under the credential rule in Section 7. A service session escalates into zero interactive operator session (SEC-005). |

Writers state one session rule for queued work. On session expiry the office surface presents a sign-in again dialog and submits zero queued mutation after sign-in (SEC-002). A signed-in surface revalidates a queued item against the live assignment, credential state, and record version before a send.

## 3. Refresh and token duties

Table 2 states the refresh duties. Writers mark each mechanism Proposed. A11 and A12 own the token values under SEC-010.

| Duty | Rule (Proposed) | Trace |
|---|---|---|
| Approved values first | The platform records access and refresh token lifetimes per client class, refresh rotation and reuse detection, signing key rotation for access tokens and QR credentials, password hashing parameters, and key management design before a client ships. Each value reads Unknown at issue. | SEC-010, BC-01, BC-11 |
| Silent refresh scope | A surface refreshes a token inside the granted scope and tenant claim. A surface requests zero wider scope at refresh. | SEC-005, SEC-011, BC-10 |
| Refresh failure | The surface stops mutation, preserves field input in the screen copy, and moves to the expired state in Section 9. The surface signs the actor in again and revalidates the pending intent. | SEC-002, A11Y-003 |
| Reuse detection | Writers hold refresh rotation and reuse detection as Unknown. A surface maps a reuse rejection to the expired state and writes a security log entry through the platform denial record. | SEC-001, SEC-010 |
| Elevated scope | The surface completes an MFA step-up for an elevated scope and for the tenant switch in Section 4 (SEC-002, BC-01). | SEC-002, BC-01 |
| Sign-out | The surface ends the session, clears screen copies of tenant data, and returns the actor to the sign-in screen. The kiosk clears the task session under PRI-008. | SEC-003, PRI-008 |

## 4. Credential storage duties

Writers state one storage rule: a browser surface holds zero secret beyond a short-lived access token, and writers mark the storage mechanism Proposed pending the SEC-010 values. Table 3 states the duty per surface.

| Surface | Stores | Stores zero | Trace |
|---|---|---|---|
| SURF-01, SURF-02, SURF-03 browser | A short-lived access token inside the Proposed in-session store. The surface keeps an access credential reference beside the token for the wallet and pickup screens. | A PIN value, a refresh token value in script readable storage, a client secret, a webhook signing secret, a full QR payload in a log or a crash report | SEC-005, SEC-026, PRI-001 |
| SURF-04 kiosk | Session data for one task in session storage. The surface holds a device bound credential reference for the kiosk service. | A persistent walk-up user session, PIN digits past the privacy clear, a receipt destination past the privacy clear | SEC-003, PRI-008, SEC-009 |
| SURF-05 CLI | Access and refresh tokens in the operating system keychain keyed by profile, base URL, and subject | A token in a config file, an environment file, a log line, an argument, or standard output. Zero plaintext file fallback holds when the keychain stays unavailable. | SEC-004 |
| SURF-06 API integrator | A client credential value at the integrator side under the integrator custody rule, value Unknown | A returned webhook signing secret after registration. The platform returns zero signing secret value to a caller after registration. | SEC-005, BC-12 |
| Shared operator device | Sealed queue entries with zero access for the incoming courier (PRI-008) | A prior courier session token, courier display data, cached parcel lists, and local history past shift handover | PRI-008 |

Writers state three display duties. A recipient surface renders zero credential value before the wallet gate passes (A11Y-007). A problem response echoes zero submitted credential value in the detail field (SEC-026). A push payload and a deep link carry record identifiers with zero PIN, QR payload, or guest pass secret (PRI-001).

## 5. Tenant switch protocol

The platform admin holds platform scope for tenant administration and Acts only inside a selected tenant context for tenant internal work (SEC-012). A tenant admin holds one tenant (SEC-012). Table 4 states the switch protocol. Writers mark the protocol Proposed.

| Step | Surface duty | Platform duty |
|---|---|---|
| 1. Select | The actor opens the tenant selector (SCR-OFF-002) and names the target tenant in text. The surface shows the current tenant beside the selector. | The platform checks platform scope for cross-tenant selection and tenant scope for tenant administration. |
| 2. Step up | The surface requires a fresh sign-in or an MFA step-up before the switch completes. | The platform validates the step-up under BC-01 and BC-11. A failed assertion issues zero session (BC-11). |
| 3. Invalidate | The surface clears cached lists, open dialogs, filters, and queued screen copies from the prior tenant. The surface closes zero prior tenant record in a background tab. | The platform scopes each cache key, job, export, and message topic to one tenant (SEC-017, ARCH-TRUST Section 6). |
| 4. Reissue | The surface binds the new session to the target tenant claim. | The gateway compares the path tenant identifier with the token tenant claim before a module handler runs (BC-10). A mismatch returns `tenant_mismatch`. |
| 5. Audit | The surface shows the new tenant name and scope in the header on each screen. | The platform writes an audit record naming actor, prior tenant, target tenant, time, and trace identifier. A defensive record follows SEC-017 for a cross-tenant attempt. |

Writers state one switch rule for failure. A failed step-up or a `tenant_mismatch` response keeps the prior tenant context closed, shows the denied state in Section 9, and writes a security log entry naming both tenant identities and the actor (SEC-017). A foreign resource identifier returns `not_found` with zero protected content (SEC-018, BC-10).

## 6. Unlock UI pattern

Writers apply the evidence ladder on each door screen (SCR-OPS-003, SCR-OPS-004, SCR-REC-007, SCR-KIOSK-005, SCR-KIOSK-006). Rule PHY-RULE-1 in DOM-PHYSTATE states the wording rule: command submission and acknowledgement prove zero physical completion, and sensor evidence proves completion in a join with the digital record.

| Ladder step | Screen wording | Evidence shown | Forbidden wording |
|---|---|---|---|
| Credential accepted | Credential accepted for compartment {id} | Compartment identity in text, holder role, credential expiry where the holder owns a credential screen | Opened |
| Command submitted | Command submitted | Correlation reference, issue time, expiry time in text | Door open |
| Device acknowledged | Device acknowledged | Command reference beside the compartment identity | Door open, completed |
| Door observed open | Door observed open for compartment {id} | Door state report reference and device time beside platform receipt time | Completed |
| Item placed or removed, door closed | Parcel placed and door closed by the holder, latch state shown where the model reports a latch signal | Holder confirmation, door and latch reports | Deposit recorded, pickup recorded |
| Occupancy confirmed | Occupancy confirmed | Occupancy report reference with the value in text, OCCUPIED-SENSED or EMPTY-SENSED | Completed on door evidence alone where the process requires occupancy evidence |
| Step recorded | Deposit recorded, pickup recorded, custody event written, per lifecycle | Completion record reference joining compartment identity and correlation identity | Zero shorthand on a partial set |

Writers state five unlock duties.

1. **Compartment named.** Each step names the assigned compartment identity in the visible label and in the screen reader label (A11Y-004, A11Y-007). A wrong compartment report blocks the completion record, keeps the item state unchanged, freezes the compartment record, and alerts ACT-03 with both compartment identities (SAF-002, EX-02).
2. **Correlation display.** Each attempt shows one correlation reference. The reference joins the authorization record, the command, the ack, the sensor evidence set, and the completion or divergence record (SEC-021, CMD-01). Support staff quote the reference to trace a step. The reference carries zero credential value.
3. **Anti-replay display.** Each command carries a unique correlation identity and an expiry time. One correlation identity causes at most one door actuation and at most one business effect (SEC-021). The surface shows the expiry state and disables a retry of the same correlation after the first recorded outcome. A duplicate acknowledgement reconciles to the single recorded effect.
4. **Expired command.** The surface shows the expired state for a command past expiry. The platform and the controller reject an expired command with zero actuation (SEC-022, EVT-11). The surface offers a fresh attempt under a new correlation identity through human action where the step stays valid. The surface replays zero expired command.
5. **Timeout.** A missing acknowledgement converts to `device_timeout` and a missing controller session converts to `device_offline` (SEC-023). The surface holds the step, alerts ACT-03 through the platform record, and shows the blocked state. The surface completes zero step on software intent, zero step on acknowledgement (SAF-001).

## 7. Emergency access UI

Writers model the emergency screen on SCR-OPS-009. Table 5 states the screen duties.

| Element | Screen duty | Record written |
|---|---|---|
| Reason | The authorizer enters a reason in text before actuation. Zero opening starts with an empty reason. | Reason record joined to the correlation identity (CMD-09) |
| Authorizer | The screen names one authorizer with a personal credential. | Authorizer identity, role, and time |
| Second person | The screen requires a second authorized person under the Proposed dual control default. Each person confirms with a personal credential. | Witness identity beside authorizer identity |
| Tenant-policy path | Where a recorded tenant policy varies the second-person duty, the screen records the policy reference and a compensating audit field, and routes the opening to ACT-11 review. The policy reference stays visible on the record. | Policy reference beside authorizer identity; compensating audit route to ACT-11 |
| Door state | The screen shows door state before the opening and door state after the opening from device reports. | Before and after door state values on the emergency record |
| Post-opening inspection | The screen routes ACT-03 to record contents, occupancy, door and latch state, and reseal state where the model applies (SAF-008). Evidence custody stays frozen pending the inspection. | Inspection record joined to the emergency record |
| Audit and review | The screen shows the custody-grade audit event reference and the post-action review state. | Audit event, alert record to ACT-03 and ACT-11, review entry for the Information Security Lead function |

Writers record the dual control conflict in full. INV-30 states dual control with zero tenant variation. The EX-09 row in the business process catalog states a witnessing second person where tenant policy requires dual control and holds the per-tenant policy Unknown. SEC-027 marks the row Contradictory. Writers propose the reconciled default from SEC-027: dual control applies unless a recorded tenant policy with compensating audit states otherwise. The authorized-person list per tenant reads Unknown. The Information Security Lead function (A12) owns the ruling. One person completes zero emergency opening alone under the Proposed default. An emergency command carries zero bypass of expiry, dedup, or evidence duties (CMD-09).

## 8. Credential issue and revoke UI duties

Writers place issue and revoke actions on the credential administration screen (SCR-OFF-018), the tenant users screen (SCR-OFF-005), and the support case screen (SCR-OFF-021). Table 6 states the duties.

| Action | Screen shows | Screen writes | Trace |
|---|---|---|---|
| Issue | Holder identity, one tenant scope, one compartment scope or one named compartment set, expiry time or use count, issuer identity | Audit event naming issuer, holder, scope, and expiry rule. Zero credential value in a list, a log, or a preview. | SEC-006, INV-18 |
| Guest issue | One compartment scope, time limit in text, host notified state | Host notice record and a use log entry per presentation with holder and compartment identity. Guest duration reads Unknown, tenant configuration owns the value. | SEC-008 |
| Revoke | Credential reference and holder name in the confirmation label, loss report or issuer instruction reference, session termination count where the platform reports a count | Revocation record with actor and time, session termination records, holder notice where a channel exists | SEC-007, CMD-06 |
| Replace | Message that the revoked credential carries zero reactivation path and the replacement carries a new identity | New issuance record joined to the revocation record through the correlation identity. ACT-03 approval applies where the assignment stays live (CMD-06). | SEC-007, FR-024 |
| Lockout state | Failure count state in text with zero credential value, lock expiry time, revocation state at ten failures. Five failures lock a credential for 30 minutes and ten failures revoke a credential. A success resets the counter. | Denial record per failed presentation and lock or revoke record at threshold | SEC-007, EX-06 |
| Denial log | Attempt time, compartment identity, actor reference, tenant identity, trace identifier, reason code | Zero PIN value, zero QR payload, zero token value in the log record | SEC-026, EVT-11 |

Writers state the revocation measure. Revocation invalidates the credential in the platform record at once in the worded source target and terminates active sessions (SEC-007). The numeric target reads Unknown. KPI-06 in the business KPI model carries the measurable definition: elapsed time from revocation record timestamp to invalidation effective timestamp per credential, reported as median and 95th percentile with the revocation count over the calendar month cohort opened in the month. Propagation to a disconnected device reports as a separate measure with target Unknown (NFR-109 trace in SEC-CAT). CMD-06 bounds offline propagation through the cached allowance window expiry, lag value Unknown. The surface shows the platform revocation time, the propagation state per surface where the platform reports a state, and zero claim of instant device effect past platform reach.

## 9. Support elevation UI

Writers govern support elevation as a time-boxed grant. ACT-12 holds rental lookup, parcel oversight, and dashboard read scopes, and zero approval right over a refund, a billing change, or evidence custody detail (SEC-015). Table 7 states the elevation screen duties. Writers mark each numeric value Unknown.

| Element | Screen duty |
|---|---|
| Request | The support agent names the case, the target record, the requested scope, and a reason in text. The screen shows the zero default rights of ACT-12 beside the request. |
| Approval | The screen names the approver identity and the approval time. The approver list per tenant reads Unknown pending the A12 ruling. The screen blocks a self-approval. |
| Scope | The grant carries a narrow scope for one record class. A scope narrows zero role rights in reverse: an elevation expands zero standing role rights past the grant record. |
| Time box | The screen shows grant start, grant expiry, and a countdown in text. Duration value reads Unknown. Expiry returns the surface to the denied state for the elevated facet. |
| Step-up | The surface completes an MFA step-up for the elevated scope (SEC-002). |
| Audit | Each request, approval, use, and expiry writes an audit record with actor, tenant, endpoint, and trace identifier (SEC-025). Evidence detail stays closed to ACT-12 past an elevation grant request. |

## 10. Negative UI states

Table 8 states the negative states. A screen renders zero protected content in a denied state. Facet hiding in the interface passes zero test. The platform API enforces each decision (SEC-011).

| State | Trigger | Screen behaviour | Telemetry and audit |
|---|---|---|---|
| Denied, scope or role mismatch | HTTP 403 `forbidden` from the gateway (SEC-011, BC-01) | The surface shows a denied message naming the action and the record reference in text. The surface renders zero protected content and zero edit action. | Audit record where the audit rule applies. Security log entry for an unauthenticated denial (SEC-001). |
| Denied, evidence clearance failure | ACT-07, ACT-11, or an administrator with an evidence grant holds the Evidence facet. A clearance failure returns HTTP 403 (SEC-019). | The surface shows zero custody content, zero edit or delete action, and a support path reference. | Security alert per clearance failure and an audit record per export (SEC-019, PRI-005). |
| Denied, tenant mismatch | Token tenant claim mismatches the path tenant. The gateway returns `tenant_mismatch` (SEC-018, BC-10). | The surface shows a tenant scope message with zero foreign tenant data. The surface returns the actor to the tenant selector. | Security log entry naming both tenant identities and the actor (SEC-017). |
| Denied, foreign identifier | A resource identifier from a second tenant under the caller scope. The platform returns `not_found` (SEC-018). | The surface shows a record zero result message. The surface leaks zero existence signal for the foreign record. | Security log entry per cross-tenant attempt (SEC-017). Negative cross-tenant tests cover tokens, caches, jobs, exports, message topics, and backups at the release gate (SEC-018). |
| Expired, session | Token expiry or refresh failure (SEC-002, SEC-010) | The surface shows the sign-in again dialog, preserves screen input, and revalidates the pending intent after sign-in. Zero queued mutation submits from the expired screen copy. | Authentication failure record. Assertion replay rejects on nonce and timestamp checks where the protocol provides each check (BC-11). |
| Expired, credential | Credential expiry passes before presentation (SEC-006, CMD-04) | The surface shows the credential expiry in text and routes the holder to the reissue path (PROC-09 through support). | Denial record with reason. EVT-11 reason stale credential where a door command rejects. |
| Expired, command | Command expiry passes before issue validation or at controller receipt (SEC-022) | The surface shows the command reference, the expiry time, and the fresh attempt path under a new correlation identity. | EVT-11 reason expired. Zero actuation record. |
| Locked or revoked credential | Five failures lock, ten failures revoke; revocation invalidates the credential (SEC-007) | The surface shows the lock or revoke state in text, the lock expiry time where locked, and the support path. The surface shows zero credential value. | Denial records, lock and revoke records, alert to the issuer and ACT-12 at lockout (PROC-09). |
| Device bound denial | Revoked, expired, locked, or discharged credential rejects before command issue at the kiosk (BC-05) | The surface shows the denial reason in text, the compartment identity where a compartment binds to the task, and the support path. Zero door command issues. | Denial record per attempt. Failure counts under FR-022 thresholds. |

## 11. Accessibility duties for security screens

Writers apply the A11Y rows in SEC-CAT to each screen in this model. Each interactive element operates by keyboard with a visible focus indicator. Enter activates the focused row action. Escape closes a menu or a dialog and returns focus (A11Y-002). Each action names the target record in the visible label. Each field error sits beside the affected input and links to the input label. Zero state relies on colour alone (A11Y-004). The QR image label states purpose, locker identity, expiry, and the PIN text alternative. The PIN reveal action states the current reveal or hide state (A11Y-007). The kiosk shows the locker number and a pull-open prompt naming the pull action, only after grant (A11Y-007). Writers test to the WCAG 2.2 AA candidate with zero compliance claim pending the C-71 ruling (A11Y-001). The input border contrast defect OD-07 stays open against A11Y-005.

## 12. Open values and contradictions

| Item | Status | Ruling owner | Blocking effect |
|---|---|---|---|
| Access and refresh token lifetimes, refresh rotation and reuse detection, signing key rotation, password hashing, key management (SEC-010) | Unknown | Security Engineer function approves with A12 review | Client builds wait for approved values. Table 3 storage duties stay Proposed. |
| Idle timeout per surface | Unknown | Security Engineer function with A12 review | Expiry display rules hold. Numeric idle tests wait for values. |
| Offline credential limit, cache validity window, queued confirmation, offline scope (SEC-009) | Unknown, fail-closed Proposed default. QR-only against PIN, QR, and RFID scope positions stay Contradictory in the design inputs. | Compliance Officer function (A13) with A12 review, sponsor acceptance for the bounded revocation lag | Offline door authority stays denied in the Proposed default. |
| Emergency dual control variation (SEC-027) | Contradictory: INV-30 unconditional dual control against EX-09 per-tenant Unknown | Information Security Lead function (A12) | Table 5 tests to the Proposed default until the ruling record lands. |
| Emergency authorizer list per tenant, support elevation approver list | Unknown | Security Engineer function with A12 review | Roster tests wait for the lists. |
| Revocation numeric target; device propagation lag | Unknown target. KPI-06 carries the measurable definition. Lag bound Unknown under CMD-06. | Compliance Officer (A13 function) | Revocation verifies through KPI-06 reporting with zero numeric pass line. |
| Guest credential duration (SEC-008) | Unknown, tenant configuration owns the value | Compliance Officer function (A13) | Scope and logging rules hold. Duration tests wait for tenant values. |
| Command expiry duration per device profile and payload signing (SEC-022, SEC-023) | Unknown | IoT and Hardware Architect (A10) with A12 review | Expiry and correlation rules hold. Duration and signing values stay unset. |
| Partner API key format, rotation, session issuance (BC-04) | Unknown | A12 with A11 | SURF-06 session values stay unset. |
| Elevation grant duration and scope catalogue | Unknown | A12 with A14 review | Time-box display rules hold. Duration tests wait for values. |

## 13. Evidence and status note

Writers mark each rule Proposed at issue on 2026-12-15. Test evidence for this model: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace Section 2 to SEC-001 to SEC-010, TZ-02, TZ-03, BC-01 to BC-05, BC-10, and BC-11. Writers trace Section 4 to SEC-012, SEC-017, and SEC-018. Writers trace Section 6 to SEC-021 to SEC-023, CMD-01, EVT-01, EVT-02, EVT-03, and EVT-11. Writers trace Section 7 to SEC-027, CMD-09, SAF-008, and EX-09. Writers trace Section 8 to SEC-006 to SEC-008, SEC-026, CMD-06, and EVT-08. Writers trace Section 10 to SEC-001, SEC-011, SEC-017 to SEC-019, and SEC-022.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A12-security-architect | Initial Phase 07 draft: session lifecycle per surface, credential storage duties, tenant switch protocol, unlock ladder, emergency access, credential issue and revoke, support elevation, negative states | Pending A14, A9, and A0 review |
