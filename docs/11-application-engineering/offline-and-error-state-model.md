---
id: APP-OFFLINE
title: LockSys Offline and Error State Model
status: draft
owner: A14-qa-verification-engineer
reviewers:
  - A12-security-architect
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

# LockSys Offline and Error State Model (APP-OFFLINE)

Status: Proposed. The QA and Verification Engineer (A14) owns this model with input from the Security Architect (A12) and the Data and Multitenancy Architect (A9). The Documentation Architect (A0) reviews this model. No rule in this model carries Approved status. This model proves no product implementation. Test evidence for this model: none.

## 1. Purpose and scope

Writers use this model for Phase 07 activity 6: offline behaviour, error handling, caching, and screen state rules for every client surface. Readers use this model to build and test the loading, empty, success, validation error, server error, offline, reconnecting, stale, denied, expired, device unavailable, and partial completion state of each screen.

Writers take screen state codes and ladder wording from the [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS) Section 2, requirement statements from the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) rows SEC-009, SEC-017, SEC-021 to SEC-026, and A11Y-003, temporal, dedup, replay, and reconnect rules from [domain events and commands](../03-domain/domain-events-and-commands.md) (DOM-EVENTS) Sections 4 and 5, divergence and reconciliation rules from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) (DOM-PHYSTATE), and trust zone and tenant checkpoint rules from [integration and trust boundaries](../05-architecture/integration-and-trust-boundaries.md) (ARCH-TRUST) Sections 5 and 6. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite SEC, CMD, EVT, DIV, EX, TZ, and BC labels as trace anchors and claim zero implementation from a citation.

Checker note for parallel writers: Phase 07 writers produce sibling documents in the same run, and sibling paths stay unconfirmed until the phase gate. Writers reference sibling Phase 07 documents by title in words and link no sibling Phase 07 file from this document. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. State catalogue

Table 1 states the entry rule, the exit rule, and the display and mutation duty for each state. Writers reuse the UX-SCREENS codes LDG, EMP, ERR, OFF, STL, DEN, EXP, and PART, split ERR into a validation error state and a server error state, and add a success state, a reconnecting state, and a device unavailable state.

| State | Entry rule | Exit rule | Display and mutation duty |
|---|---|---|---|
| Loading (LDG) | The surface requests data or starts a command and holds zero fresh result for the screen. | A result arrives, an error arrives, or a timeout converts the state. Timeout values read Unknown per surface. | The surface shows a loading label in text beside the target record. Zero mutation starts from a loading copy past the entry point. A realtime update preserves focus, sort, filter values, and open dialog state (A11Y-003). |
| Empty (EMP) | A query returns zero records inside the caller tenant and role scope. | A filter change, a refresh, or a new record moves the screen to loading and then to a result state. | The surface shows an empty result message naming the query scope in text. Zero placeholder record renders as data. |
| Success | The platform returns a result record or a recorded outcome for the action. | The actor navigates, starts a new action, or a later event replaces the record. | The surface states the strongest observed evidence in text. A door screen shows deposit recorded or pickup recorded after the evidence join (SAF-001). A screen copy completes zero journey step (UX-SCREENS Section 9). |
| Validation error | The platform rejects input inside the tenant scope with a field or record reason, or the surface detects a local input fault before a send. | The actor corrects the input and resubmits, or cancels to the prior record. | The surface places each field error beside the affected input and links the error to the input label (A11Y-004). Zero mutation records past a validation rejection without a corrected resubmit. |
| Server error | The platform returns a 5xx problem, a timeout, or a provider outage outcome for the action. | The actor retries under Section 5, the platform records a recorded outcome, or the step routes to exception handling. | The surface shows a plain language problem title and detail with zero credential echo (SEC-026, A11Y-010). Zero second business record writes on a retry with the same idempotency key (SEC-024). |
| Offline (OFF) | The surface loses platform reach, the device loses the controller session, or the platform refuses a command to an offline controller (EX-01). | Reach returns and the surface enters the reconnecting state. A task timeout or a privacy clear exits the kiosk variant under Section 7. | The surface states the offline posture in text with the held or queued action named (UX-SCREENS OFF code). A door command issues zero times in the Proposed fail-closed default (SEC-009). The surface queues a report or a denial event under Section 3 and opens zero door. |
| Reconnecting | Reach returns after an offline period, or a bulk reconnect starts after a partition (DOM-EVENTS Section 5.4). | Fresh publishes replace stale values, the queue reconciles to recorded outcomes, or the surface returns to offline on a renewed loss. | The surface shows a reconnecting label with the last sync timestamp from Section 4. Retained values carry a stale flag until a fresh publish arrives (EVT-02, EVT-12). |
| Stale (STL) | A disconnect stops fresh publishes, a retained state value arrives on subscribe, or a device report ages past the freshness rule in the device profile, value Unknown. | A fresh publish or a fresh query replaces the value. Zero stale value exits on a timer alone. | The surface shows the disconnect time or the last publish time beside the value (A11Y-003). The surface stops patching values until reconnection succeeds. Zero current fact claims from a stale value (DOM-PHYSTATE Section 6). |
| Denied (DEN) | The platform returns HTTP 403 `forbidden`, a clearance failure, a `tenant_mismatch`, or a credential denial before command issue (SEC-011, SEC-018, SEC-019). | The actor changes scope or tenant context through a governed path, the credential state changes through a recorded action, or the actor exits the task. Zero retry of the same denied request exits the state. | The surface shows the denial reason in text with zero protected content. Facet hiding passes zero test. The API enforces the decision. |
| Expired (EXP) | A session, a locker credential, an assignment, or a door command passes the expiry time (SEC-002, SEC-022, CMD-04). | A sign-in again flow, a fresh credential issue, a new assignment, or a fresh command under a new correlation identity starts a new attempt. The expired record stays in audit history. | The surface shows the expired item, the expiry time, and the next action in text. Zero queued mutation submits from an expired screen copy (SEC-002). Zero door actuates on an expired command (SEC-022). |
| Device unavailable | A controller session stays missing, a device profile reports zero signal for a required step, or a compartment sits behind an offline controller (EX-01, SAF-007). | A fresh device report arrives, an inspection record substitutes for a missing signal for one step, or ACT-03 routes the compartment to maintenance. | The surface names the device or compartment identity and the unavailable signal in text. The surface holds the step pending inspection where the process requires the signal (SAF-001). Zero completion claims from partial evidence. |
| Partial completion (PART) | A multi-step action records a completed step and a failed, held, or pending step in one attempt (UX-SCREENS PART code). | A recorded resolution completes the remaining steps, a compensating record closes the attempt, or ACT-03 disposition routes the item to incident or maintenance handling. | The surface lists completed steps and failed steps in text beside the record reference. Zero step advances on intent (Section 6). |

Table 2 states state applicability per surface. A dash marks a state with zero screen meaning on the surface. The API surface returns problem responses in place of screen states. The CLI surface maps a state to a text line and an exit code.

| State | SURF-01 office web | SURF-02 operator field | SURF-03 recipient web | SURF-04 kiosk | SURF-05 CLI | SURF-06 API |
|---|---|---|---|---|---|---|
| Loading | Yes | Yes | Yes | Yes, task step level | Progress text on standard error | Zero screen |
| Empty | Yes | Yes, task list | Yes, history and notices | Zero list screens in v1 | Zero records line in text | Empty result body |
| Success | Yes | Yes | Yes | Yes, transaction complete after the Locked report | Outcome line, exit 0 | Result body |
| Validation error | Yes | Yes | Yes | Yes, field level (SCR-KIOSK-002) | Problem text on standard error, exit 2 per problem mapping | Problem response |
| Server error | Yes | Yes | Yes | Yes, held task with support path | Problem text on standard error, exit 3 on authentication failure | Problem response, 5xx |
| Offline | Yes, read posture with stale banner | Yes, SCR-OPS-006 queue | Yes, held read with sign-in path | Yes, fail-closed denial (Section 7) | Yes, exit 3 with zero payload on stdout in JSON mode (BC-03) | Zero screen, provider outage rows in ARCH-TRUST Section 5 |
| Reconnecting | Yes | Yes | Yes | Yes, session level | Retry line in text | Zero screen |
| Stale | Yes, dashboard, map, and grid (A11Y-003) | Yes, task list STL (SCR-OPS-001) | Yes, rental and notice screens | Yes, last known device state at attract | Yes, device pending line (SCR-CLI-003) | Zero screen, stale flag on retained values |
| Denied | Yes | Yes | Yes | Yes, invalid or revoked credential | Yes, exit per problem mapping | 403 problem response |
| Expired | Yes, session (SCR-OFF-001) | Yes, session and credential | Yes, activation link, credential, loan (SCR-REC-001, SCR-REC-006) | Yes, locked credential and session timeout (SCR-KIOSK-011) | Yes, session (SCR-CLI-004) | Zero screen, expiry rejection record |
| Device unavailable | Yes, device pending (SCR-OFF-008) | Yes, no matching compartment (SCR-OPS-003) | Zero direct device screen, support path in place | Yes, offline denial statement (SCR-KIOSK-001) | Yes, device pending (SCR-CLI-003) | `device_offline` problem outcome |
| Partial completion | Yes, settings save, activation, export, override pair (SCR-OFF-004, SCR-OFF-009, SCR-OFF-016, SCR-OFF-022) | Yes, deposit and collection ladders (SCR-OPS-004, SCR-OPS-005) | Yes, payment pending and report case (SCR-REC-003, SCR-REC-010) | Yes, pending payment and held loan (SCR-KIOSK-004, SCR-KIOSK-008) | Yes, failed step listed for rerun (SCR-CLI-002) | Recorded outcome per step |

## 3. Offline queue model

Writers state the queue rule from SCR-OPS-006: the queue holds action reports and denial events, opens zero door, confirms zero deposit, and completes zero custody step. Writers hold the offline presentation rule Unknown with a fail-closed Proposed default: zero cached credential opens a door with zero platform validated, unexpired command (SEC-009). Table 3 states the queue entry. Writers mark each field Proposed.

| Field | Rule |
|---|---|
| Tenant scope | Each entry carries one tenant identity. Each entry scopes to the tenant of the signed-in actor at enqueue. A cross-tenant enqueue rejects with a security log entry (SEC-017). |
| Actor and role | Each entry names the actor identity and role at enqueue. A shared device entry seals under the enqueueing actor. The incoming courier holds zero access to a sealed prior entry (PRI-008). |
| Compartment and record identity | Each entry names the compartment identity and the target record identity in text. A kiosk entry names the locker identity beside the task reference. |
| Correlation identity | Each entry carries the correlation identity of the attempt (SEC-021). Support staff trace a queued item by the correlation reference. |
| Idempotency key | Each entry carries one idempotency key per business intent, scoped to tenant, authenticated subject, and endpoint (SEC-024). Retries of one intent reuse one key. |
| Enqueue time and device time | Each entry records the platform receipt time at send and the device time at enqueue beside each report (DOM-EVENTS Section 2.1). Custody order follows platform commit order. Device time orders zero custody record. |
| Storage marking | Each entry carries one mark: queued, sending, reconciled, conflict, expired, or discarded with a recorded reason. The surface shows the mark in text on the queue screen (SCR-OPS-006). |
| Payload class | Each entry holds one action report, one denial event, one inspection note, or one queued intent reference. Each entry holds zero PIN value, zero full QR payload, zero token value (SEC-026). |

Writers state six queue rules.

1. **Oldest first.** The surface sends queued entries in enqueue order per tenant and per actor. A later entry for one compartment sends after each earlier entry for the same compartment reaches a recorded outcome or a conflict mark.
2. **Dedup by idempotency key.** A repeated key with an identical body returns the stored first response with zero state change. A repeated key with a different body returns HTTP 409 `idempotency_conflict` with zero state change (SEC-024). The surface marks the conflict entry and routes the item to ACT-03.
3. **Expired command rejection.** A queued intent records an idempotency reference, a timestamp, a locker identity, and a credential event reference, and executes zero door action on reconnect past the freshness window or after assignment or locker state changes (DOM-EVENTS Section 5.1). The platform revalidates assignment and credential status, including revocation, and issues a fresh command for each still-valid intent through human action where the step stays valid. The freshness window value reads Unknown. Writers carry the 2 minute proposal from the kiosk design as Proposed with the governing value Unknown.
4. **Clock skew.** Clock skew tolerance stays Unknown (DOM-EVENTS Section 5.5). The platform clock governs each expiry, freshness, and allowance decision (Proposed). A skew flag extends zero command lifetime, zero credential lifetime, and zero queued intent freshness. Each consumer records platform receipt time and device time for incident review.
5. **Retry and backoff.** Writers propose increasing delay with jitter for reconnect and queued upload retries, with base, cap, jitter range, and retry ceilings Unknown pending device profiles, broker capacity evidence, and A11 review (DOM-EVENTS Section 5.4). Writers state zero numeric retry schedule in this model. A surface shows the retry state and the next attempt state in text on the queue screen.
6. **Reconciliation discrepancies to ACT-03.** On reconnect the platform reconciles each queued item from the hardware restore report plus an inspection record and deduplicates on the correlation identity (UX-SCREENS SCR-OPS-006 rule, DOM-PHYSTATE Section 5). A mismatch between a queued report and fresh device evidence holds the step in DIG-BLOCKED, freezes custody and rental state for the compartment, and routes the discrepancy record to ACT-03 (and ACT-07 for evidence). Writers edit zero queued entry and zero sensor report. A resolution writes a new reconciliation record.

Writers state one storage rule for the shared operator device. The device wipes the session token, courier display data, cached parcel lists, and local history at shift handover and retains sealed queue entries with zero access for the incoming courier (PRI-008). Session storage detail and queue retention limits read Unknown.

## 4. Stale-data banners and last-sync display

Writers state the banner rule from A11Y-003. A disconnect presents a stale-data message naming the disconnect time with a reconnect action and stops patching values until reconnection succeeds. Table 4 states the display duties.

| Surface | Banner content | Clear rule |
|---|---|---|
| SURF-01 dashboard, map, and grids | Disconnect time in text, last sync timestamp per panel, reconnect action. Each status carries a text label beside the value (A11Y-004). | A fresh publish per panel clears the stale flag for the panel. A realtime update preserves focus, sort, filter values, and open dialog state (A11Y-003). |
| SURF-02 task list and ladders | Queue count in text, oldest queued entry time, last sync timestamp. The queue screen shows the mark per entry (Section 3). | A reconciled outcome per entry clears the entry mark. A conflict mark stays until ACT-03 disposition. |
| SURF-03 rental, notice, and credential screens | Last sync timestamp beside term dates, expiry notices, and credential status. A stale credential state shows the platform validation time beside the expiry time. | A fresh query clears the stale flag. Zero credential value renders from a stale copy past the wallet gate. |
| SURF-04 kiosk attract screen | Device unavailable statement with the last contact time where the platform reports a time. Zero task starts from a stale device state in the fail-closed default. | A fresh device report clears the statement. |
| SURF-05 CLI | Last sync line in text with zero token value. A device pending line names the compartment and the pending signal. | A fresh status query clears the pending line. |

Writers state one retained value rule. A retained state topic value delivers last known state on subscribe with a stale flag. A fresh publish replaces the stale value (EVT-02). Dashboards display last known state with last publish time during a bulk reconnect flood (DOM-EVENTS Section 5.4). Each compartment with zero fresh report after reconnect enters PHY-UNKNOWN (EVT-12).

## 5. Error taxonomy

Table 5 maps each EX class to the screens that carry the state, the surface behaviour, and the resolving actor. Writers take EX-01 to EX-10 from the business process catalog Section 2. Table 6 maps platform problem outcomes to surface states.

| EX class | Screens | Surface behaviour in the state | Resolving actor |
|---|---|---|---|
| EX-01 device offline or network partition | SCR-OFF-008, SCR-OFF-012, SCR-OPS-001, SCR-OPS-006, SCR-KIOSK-001, SCR-KIOSK-011, SCR-CLI-003 | Offline state with a pending assignment hold. The platform refuses a new door command to the offline controller and alerts ACT-03. The surface offers a compartment behind a connected controller where one exists. | ACT-03 holds the assignment. ACT-10 attends site under maintenance handling on a prolonged outage. |
| EX-02 wrong compartment | SCR-OPS-003, SCR-OPS-004, SCR-REC-007, SCR-KIOSK-006, SCR-OFF-012 | Partial completion state. The surface blocks the completion record, keeps the item state unchanged, and shows both compartment identities in text. | ACT-03 directs the holder to the assigned compartment and records the outcome. |
| EX-03 door jam or door not closed | SCR-OPS-004, SCR-REC-007, SCR-KIOSK-005, SCR-KIOSK-006, SCR-OFF-012, SCR-OFF-017 | Partial completion state with the held step named. The surface blocks a second command to the same door and shows the fault state in text. | ACT-08 clears the fault under a work order. ACT-03 verifies return to service (SAF-003). |
| EX-04 occupancy mismatch | SCR-OPS-004, SCR-REC-007, SCR-OFF-012, SCR-OFF-013 | Partial completion state. The surface freezes custody and rental state for the compartment and shows the sensor reading beside the recorded item state. | ACT-03 or ACT-08 records an inspection. ACT-07 owns the outcome for evidence. |
| EX-05 duplicate or stale command | SCR-OPS-004, SCR-REC-007, SCR-OFF-012, SCR-CLI-002, SCR-OFF-003 | Expired or duplicate state with the correlation reference shown. The surface reconciles on the recorded outcome joined with sensor evidence under the reconciliation procedure and records one business outcome. | The sender reconciles on the recorded outcome joined with sensor evidence (acknowledgement alone completes zero step). ACT-10 reviews command storm patterns. |
| EX-06 credential failure | SCR-KIOSK-002, SCR-KIOSK-003, SCR-REC-006, SCR-REC-007, SCR-OFF-018, SCR-OFF-021 | Denied state with the failure count in text and zero credential value. Five failures lock for 30 minutes. Ten failures revoke. | ACT-12 or ACT-03 runs the reissue path after revocation of a lost credential (PROC-09). |
| EX-07 power or network loss mid-cycle | SCR-OFF-012, SCR-OPS-004, SCR-OPS-006, SCR-REC-007, SCR-KIOSK-011 | Offline state, then reconnecting state. Zero steps complete from pre-loss intent. Each in-flight step shows pending reconciliation. | ACT-03 owns the site outcome. ACT-10 owns device faults. Reconciliation follows DOM-PHYSTATE Section 5. |
| EX-08 unclaimed item or overdue hold | SCR-REC-005, SCR-REC-009, SCR-OFF-012, SCR-OPS-005 | Expired state for the hold with deadline and next action in text. Hold and auto-return timing stays Contradictory. Writers hard-code zero value. | ACT-03 and ACT-05 run the return path at the governing hold value. |
| EX-09 emergency opening | SCR-OPS-009, SCR-OFF-012 | Partial completion state until the post-opening inspection closes the entry. The surface shows authorizer, second person, reason, and door state before and after. | ACT-03 records the inspection. ACT-07 appends the evidence custody entry. ACT-11 holds audit visibility. |
| EX-10 damaged locker or disputed custody | SCR-OFF-012, SCR-OFF-013, SCR-OPS-007, SCR-REC-010 | Partial completion state with transfers and billing settlement frozen for the item (billing freeze per the process catalog). Condition records from each party stay preserved. | ACT-03 or the custodian role (ACT-07 for evidence, ACT-06 for assets) records disposition. ACT-12 owns the customer communication record. |

| Problem outcome | Source | Surface state | Screen duty |
|---|---|---|---|
| `forbidden` (HTTP 403) | SEC-011, BC-01 | Denied | Show the denied message with zero protected content. Write an audit record where the audit rule applies. |
| `tenant_mismatch` (HTTP 403) | SEC-018, BC-10 | Denied | Show a tenant scope message and return the actor to the tenant selector. Log both tenant identities and the actor (SEC-017). |
| `not_found` for a foreign identifier | SEC-018, BC-10 | Empty or denied, per screen | Show a zero result message with zero existence signal for the foreign record. |
| `idempotency_conflict` (HTTP 409) | SEC-024 | Server error with conflict mark | Show the conflict on the record. Route the item to ACT-03. Zero state change records. |
| `device_offline` | SEC-023, BC-08 | Device unavailable | Show the device identity, the offline state in text, and the pending hold. Alert ACT-03 through the platform record. |
| `device_timeout` | SEC-023, BC-08 | Partial completion | Show the held ladder step and the correlation reference. Offer a fresh attempt through human action where the step stays valid. |
| Validation problem with field detail | A11Y-004, A11Y-010 | Validation error | Place each error beside the affected input. Link the error to the input label. Echo zero credential value. |
| Rate limit with `Retry-After` | BC-04, ARCH-TRUST INT-06 | Server error, delayed | Show the retry time in text where the platform sends a value. Zero retry starts before the stated time. |

Writers state one taxonomy rule for provider outages. A provider outage at TZ-08 degrades the named capability per ARCH-TRUST Section 5 and holds zero dependency for a door actuation, a custody record, or an assignment decision in the synchronous path. A payment outage holds payment attempts pending with zero invoice settlement. A notification outage queues dispatch work in TZ-06. An identity federation outage blocks new sign-ins through the affected provider. Existing sessions run to token expiry, lifetimes Unknown.

## 6. Partial-success handling

Writers state the partial completion rule for multi-step custody and multi-step setup work. A partial state lists completed steps and failed steps in text beside the record reference (UX-SCREENS PART code, SCR-CLI-002). Table 7 states the handling per case.

| Case | Completed steps hold | Failed or pending steps | Resolution |
|---|---|---|---|
| Deposit or pickup ladder (SCR-OPS-004, SCR-REC-007) | Each ladder step with evidence on record stays on record. Writers edit zero completed step. | Each step past the divergence holds in DIG-BLOCKED (DIV-01 to DIV-08). Zero recipient notice issues for an unconfirmed deposit (CMD-03). | Reconciliation under DOM-PHYSTATE Section 5 completes, reopens, or routes each step. A human reissue carries a fresh correlation identity. |
| Custody transfer (CMD-05) | Each custody event on record stays append-only. | A disputed or mismatched transfer freezes further transfers for the item. | A compensating custody event references the original event identity. Writers edit zero original custody event (SEC-025). |
| Manual override pair (SCR-OFF-022) | The original assignment release holds on record. | The replacement assignment fails or holds pending payment. | The pair completes or fails as one recorded outcome beside the settlement line (PART state on SCR-OFF-022). |
| Tenant and facility provisioning (SCR-CLI-002, SCR-CLI-003) | Each completed provisioning step stays in place. | Each failed step lists for rerun. | The operator reruns the failed step and recreates zero completed record. |
| Payment bind (SCR-REC-003, SCR-OFF-009) | The assignment holds pending payment. | Invoice settlement holds pending for a provider outage. | Billing rules govern retry. Retry count and schedule stay Unknown (ARCH-TRUST INT-01). |
| Evidence export (SCR-OFF-016) | Each exported custody record holds on record. | An export interruption holds the job at the last recorded record. | The export resumes from the custody record (PART state on SCR-OFF-016). Each export writes a log record with actor, time, scope, and format (PRI-005). |
| Return with condition fault (SCR-KIOSK-008) | The return placement holds on record. | Loan closure holds pending ACT-06 disposition. | ACT-06 records disposition. Zero loan closure claims from placement alone. |

Writers state one partial rule for notices. A surface sends zero recipient notice for a step in a partial state. The platform holds each notice for the step until a completion record or an ACT-03 disposition closes the step (CMD-03, EVT-05).

## 7. Kiosk offline variant

Writers state the kiosk variant in this section and carry the full kiosk duty in the sibling Phase 07 kiosk and vendor UI boundary document, referenced by title in words. Writers link zero sibling file from this model at issue (Section 1 checker note).

The kiosk variant applies the fail-closed Proposed default: zero cached credential opens a door with zero platform validated, unexpired command (SEC-009, BC-05). The kiosk screen SCR-KIOSK-011 carries the timeout, privacy clear, and offline denial states in one overlay. Table 8 states the variant duties.

| Duty | Rule |
|---|---|
| Offline denial statement | The surface shows an offline denial statement in text on the attract screen and on each task screen (SCR-KIOSK-001, SCR-KIOSK-006, SCR-KIOSK-007, SCR-KIOSK-009). Zero task advances past credential presentation in the offline state. |
| Queued intent | A queued unlock intent holds an idempotency reference, a timestamp, a locker identity, and a credential event reference (DOM-EVENTS Section 5.1). Zero queued intent executes on reconnect past the freshness window, value Unknown. |
| Denial events | Each offline denial queues as a denial event under Section 3 with zero credential value. The platform counts failures on reconnect under FR-022 thresholds. |
| Privacy clear | At completion, at timeout, and at return to the attract screen, the surface wipes PIN digits, receipt destinations, rental summary, credential presentation state, and the spoken prompt queue (SEC-003, PRI-008). The surface queues zero personal data past the clear. |
| Evidence exclusion | Writers carry the Proposed fail-closed offline rule for evidence compartments from DOM-EVENTS Section 5.3: zero offline allowances build for evidence compartments, and each evidence access runs online custody and clearance checks. Writers mark the rule Proposed pending the Security Engineer ruling. |
| Accessibility floor | Targets measure at least 44 by 44px in the high-contrast theme. The tactile keypad mirrors each PIN action. Audio prompts mirror screen text, speak zero PIN digits, and stop at the privacy clear (A11Y-006, A11Y-008). |

## 8. Reconnect storm duties

Writers state the storm duties from DOM-EVENTS Section 5.4. Each controller and kiosk retries connection and queued uploads with increasing delay and jitter (Proposed). The platform rate-limits commands per compartment and rejects expired commands in bulk under EX-05 storm handling, with alerts to ACT-10. Rate values stay Unknown. Each bulk upload carries original event IDs and command IDs. Consumers dedup in bulk on event ID and command ID and process each compartment queue in platform receipt order. Retained state floods mark each value stale until fresh publishes arrive. A surface shows the reconnecting state until each affected compartment holds a fresh report or an inspection record (Section 4).

## 9. Tenant isolation in queues and caches

Writers take the data input from A9. Each queue entry, cache entry, message topic publication, log record, export record, job, and backup artifact scopes to one tenant (SEC-017, ARCH-TRUST Section 6). Each cache key carries a tenant prefix derived from the resolved tenant scope. Idempotency storage scopes each key to tenant, authenticated subject, and endpoint (SEC-024, ARCH-TRUST Section 6). A cross-tenant queue entry, cache hit, job, export, or restore fails and writes a security log entry naming both tenant identities and the actor (SEC-017). Negative tests assert tenant scoped queue entries, cache keys, and dead letter handling with zero cross-tenant hits (SEC-018). A webhook delivery and a dead letter replay run under the owning tenant scope (ARCH-TRUST Section 6).

## 10. Verification duties

Writers state the test duty per state. Test proves behaviour in a named scenario. Inspection proves a named record set against the statement. Analysis proves a computed figure from recorded data. Demonstration proves behaviour in an attended run. Monitor proves a standing report against production records.

| State group | Method | Pass evidence |
|---|---|---|
| Loading, empty, success, validation error | Test | Screen recording or DOM assertion per state with the target record named in the visible label (A11Y-004) |
| Server error, expired, denied | Test | Problem response capture beside the screen state, with zero credential echo and zero protected content in denial states |
| Offline, reconnecting, stale | Test, Demonstration | Disconnect scenario with the banner timestamp capture (A11Y-003), queue mark capture per entry (SCR-OPS-006), and fresh publish clear capture |
| Device unavailable, partial completion | Demonstration, Test | Hardware-in-loop run or inspection record substitution per SAF-001, with the completed and failed step list captured |
| Cross-tenant queue and cache cases | Test, Monitor | Negative isolation run per SEC-018 across tokens, caches, jobs, exports, message topics, and backups |

Writers claim zero measured result in this model. Each row awaits a Phase 12 test run record.

## 11. Open values and contradictions

| Item | Status | Ruling owner | Blocking effect |
|---|---|---|---|
| Offline credential limit, cache validity window, queued confirmation, offline scope (SEC-009) | Unknown, fail-closed Proposed default. QR-only against PIN, QR, and RFID scope positions stay Contradictory in the design inputs. | Compliance Officer function (A13) with A12 review, sponsor acceptance for the bounded revocation lag | Offline door authority stays denied. Queue rules hold for reports and denial events. |
| Queued intent freshness window (DOM-EVENTS Section 5.1) | Proposed 2 minute value from the kiosk design, governing value Unknown | A10 with A11, A12, and ACT-10 evidence | Revalidation rule holds. Freshness tests wait for the governing value. |
| Clock skew tolerance per device class (DOM-EVENTS Section 5.5) | Unknown | A10 with A11 and A12 | Dual timestamp recording holds. Skew flag thresholds stay unset. |
| Retry base, cap, jitter range, retry ceilings, per-compartment rate limits | Unknown | A11 with ACT-10 evidence, A10 with A12 | Increasing delay practice holds. Numeric schedules stay unset. |
| Loading and evidence timeout values per surface and step | Unknown | A10 with ACT-10 feeder evidence, A14 review | State entry and exit rules hold. Timeout tests wait for values. |
| Hold, grace, and auto-return timing for EX-08 | Contradictory: 7 day FR position against 72 hour module default | Domain Expert with Product Manager | Writers hard-code zero value. EXP deadlines display the tenant policy value where a policy records a value. |
| Per-model store-and-forward queue, sequence numbers, key storage, secure clock (DOM-EVENTS Section 7 item 3) | Unknown per manufacturer, model, controller revision, and firmware version | A10 with ACT-10 Hardware Integrator | Queue duties state the platform record rule. Device queue claims wait for device profile records. |
| Session storage detail and queue retention limits (PRI-008) | Unknown | A12 with A13 review | Wipe and sealed entry rules hold. Retention tests wait for values. |

## 12. Evidence and status note

Writers mark each rule Proposed at issue on 2026-12-15. Test evidence for this model: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace Section 2 to UX-SCREENS Section 2 state codes and A11Y-003 and A11Y-004. Writers trace Section 3 to SEC-009, SEC-017, SEC-021, SEC-024, SEC-026, PRI-008, DOM-EVENTS Section 5.1, Section 5.2, Section 5.4, and Section 5.5. Writers trace Section 5 to EX-01 to EX-10, SEC-011, SEC-018, SEC-022, SEC-023, and SEC-024. Writers trace Section 6 to CMD-03, CMD-05, SEC-025, PRI-005, and DOM-PHYSTATE Section 5. Writers trace Section 7 to SEC-009, BC-05, PRI-008, and DOM-EVENTS Section 5.3. Writers trace Section 9 to SEC-017, SEC-018, and ARCH-TRUST Section 6.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A14-qa-verification-engineer | Initial Phase 07 draft: twelve-state catalogue per surface, offline queue model, stale banners, EX error taxonomy, partial-success handling, kiosk offline variant, reconnect storm and tenant isolation duties | Pending A12, A9, and A0 review |
