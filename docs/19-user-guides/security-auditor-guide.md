---
id: UG-AUDITOR
title: LockSys Security Auditor Guide (UG-AUDITOR)
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A8-frontend-accessibility-architect
  - A12-security-architect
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

# LockSys Security Auditor Guide (UG-AUDITOR)

Status: Proposed. No live LockSys system backs the steps in this guide. Writers claim zero implementation evidence, zero test results, zero verification runs, and zero approvals from this guide. The A18 Technical Documentation Engineer owns this guide with A8 frontend and accessibility input. The A8 Frontend and Accessibility Architect, the A12 Security Architect, and the A0 Documentation Architect review this guide.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial and support documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite zero archive paths in this guide.

## 1. Read-only scope

The Security Auditor (ACT-11) holds audit read scope and holds zero audit edit right (SEC-015, SEC-ARCH Section 8). Writers grant ACT-11 four read duties:

1. Evidence audit read: custody chain events, clearance records, export log records, and tamper or condition events for evidence items inside grant scope.
2. Identity audit read: sign-in, role, scope, and credential state-change records inside grant scope.
3. Dashboard alert read: alert records for tamper, forced-open, clearance failure, credential lockout, and custody integrity events.
4. Audit evidence export: export of audit and custody records inside grant scope under Section 4.

The evidence clearance gate (SEC-019) names the holders of evidence access: ACT-07, ACT-11, and an ACT-01 or ACT-02 administrator with an evidence grant. A clearance failure returns HTTP 403 with zero custody content and sends a security alert. Presentation hiding carries zero authorization weight. The platform API enforces each read decision (SEC-011).

Your grant names platform scope or tenant scope (UX-RBAC auditor row). Run each search and each export inside grant scope. The platform resolves tenant identity from the token claim at the gateway and compares the claim with the path tenant before a handler runs (API-AUTHIDEM Section 4, BC-10). A foreign tenant identifier returns `not_found` with zero protected content and zero confirmation of existence. A path and token tenant mismatch returns `tenant_mismatch` at HTTP 403. Each cross-tenant failure writes a security log entry naming both tenant identities and the actor (SEC-017).

Writers take scope limits from SEC-015 and SEC-019 in the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT), boundary duties from the [security architecture](../12-security/security-architecture.md) (SEC-ARCH), per-surface authentication and tenant propagation from the [authentication and idempotency standard](../08-interfaces/authentication-and-idempotency.md) (API-AUTHIDEM), custody and bundle substance from the [audit and custody data model](../07-data/audit-and-custody-data-model.md), and hold and disposal gates from the [retention, deletion, and legal hold schedule](../07-data/retention-deletion-and-legal-hold.md) (DATA-RETENTION).

## 2. Sign in and set tenant scope

1. Sign in on the office web surface under a named auditor account. Office web sessions use the Authorization Code flow with PKCE and MFA for office and elevated scopes (SEC-002, BC-01).
2. Confirm tenant scope in the tenant selector before each search. Writers record each tenant switch as an audit event (frame 09 sidebar note: Tenant switch records audit event). Record the tenant identity from the selector in your working notes for the session.
3. Handle an expired session through the sign-in again dialog. The surface submits zero queued mutations after sign-in (SEC-002). Reopen the audit search from the sign-in completion state. Record each query again inside the new session scope.
4. Read each denial in full before you retry. A denial message names the denial and the next valid action. Zero denial message carries custody content past your grant scope. Request a wider grant through the tenant administrator or platform administrator path. Record the request reference in your working notes.

Scope and role check together on each endpoint (SEC-011). A scope narrows a role and expands zero role. Auditor elevation grants zero write path. A need for custody action routes to ACT-07 under custody rules or to a cleared administrator under SEC-019 (UX-RBAC Section 6.2).

## 3. Search audit records

Entry: the audit search surface (SCR-OFF-019 pattern) or the identity audit read facet.

1. Set tenant scope under Section 2. Confirm the tenant identity shown in the surface header from your working notes.
2. Filter the audit list by actor, endpoint, trace identifier, record class, and time window where the surface offers each filter. Each audit record carries actor, tenant identity, endpoint, trace identifier, and outcome (SEC-025).
3. Open one record at a time. Read actor, tenant, endpoint, trace identifier, outcome, and timestamp fields in text. Zero record field relies on colour alone for outcome state (A11Y-004 pattern).
4. Join related records through the trace identifier. One correlation ID names one business attempt and joins the authorization record, the command, the ack, the sensor evidence set, and the completion or divergence record (API-AUTHIDEM Section 7).
5. Record record identifiers, trace identifiers, filters used, and tenant scope in your working notes. Record zero-results with the filter set. A zero result states zero records inside scope and query. Widen the filter set or request a scope decision before you report a gap.
6. Route each security denial record to Section 7. Route each custody-affecting record to Section 4.

Custody events stay append-only (INV-34, SEC-025). A correction writes a compensating event with a reference to the original event identity. Logs and audit records carry zero secret value: zero PIN value, zero full QR payload, zero access token, zero refresh token, zero client secret, and zero `Authorization` value (SEC-026). Report a secret value found in a record to Section 8 as an inspection failure.

## 4. Review a custody chain and export the bundle

Frame 09 renders the evidence custody chain surface (MOD-07, SM-EVIDENCE) in sample form. Sample item EV-1042 shows five events: registration at deposit by ACT-07, custody to vault locker V-03 by ACT-07, access for lab transfer by ACT-07 with ACT-11 review, return to V-03 by ACT-07, and legal hold placed with disposal blocked. Treat EV-1042, V-03, and each sample timestamp as sample values. Record live identifiers from the surface in your review record.

The frame verification strip shows EVT-01 DoorCommandAcked, EVT-02 DoorStateReported, EVT-03 OccupancyReported, EVT-04 TamperAlerted, and EVT-05 per event-catalogue §4 names. Chain controls on the frame state hash-linked chain integrity, an active legal hold with disposal blocked, and a retention period of Unknown with A13 as owner of per-class periods.

Export procedure:

1. Open the evidence item inside grant scope. Confirm tenant identity, item identity, and case reference from the record header.
2. Read the chain controls before export: chain integrity state, legal hold state, retention period per class, and the disposal gate text. Record each value with the item identity.
3. Choose Export custody chain. Read the scope statement in the confirmation text. Writers require each export confirmation to state scope in text, write an audit record with actor, time, scope, and format, and alter zero source record (SEC-019, SEC-025, PRI-005 pattern).
4. Confirm the export. The platform appends an export log row with recipient, format, exporting actor, and export time before bundle release (DATA classification CLASS-04, audit and custody data model Section 6). Export moves zero items and changes zero custody state.
5. Receive the bundle. Frame 09 states: export writes a signed bundle. The bundle signing scheme reads Unknown pending an A12 ruling (audit and custody data model Section 8, item 4). Record the bundle reference, format, recipient, and export time from the export log entry. Record the signing scheme identifier where the bundle carries one. Record Signing scheme Unknown where the bundle carries zero scheme identifier.
6. Verify the bundle under Section 5 before you cite the chain in a finding.

Bundle contents per the frame and the data model: chain records with one row per custody event in commit order plus hash-link fields and signature references, an actor directory resolving actor identities to named roles for giver, receiver, and authorizer roles, hold records with placement and release references, and the export log entry. Format values PDF, CSV, and JSON ride the FR-040 class. PDF contents with embedded photos and signatures carry Contradictory status pending a ruling on FR-040 scope. Record the format value from the export log entry in each finding.

## 5. Verify the evidence bundle

Writers state the verification procedure as Proposed (audit and custody data model Section 5). Run each check on the bundle and record pass or first failure per check:

1. **Sequence check.** Load chain rows for one item in committed order. Confirm chain sequence values run without gaps from the genesis row.
2. **Hash recomputation check.** Recompute the entry hash for each row from canonical content and the stored previous hash. Compare each recomputed value with the stored entry hash. The frame states sample hashes omitted and the algorithm as Assumption. Writers hold the hash algorithm, canonical encoding, and genesis value as Assumption pending an A12 ruling with A13 (data model Section 8, item 1). Record the algorithm identifier used for each recomputation. Record the check as incomplete with value Unknown where the bundle records zero ruled algorithm.
3. **Link check.** Confirm each previous hash equals the prior row entry hash. Confirm the genesis row previous hash equals the stated genesis value.
4. **Transfer completeness check.** Confirm each transfer row names giver, receiver, item, compartment, and time. Confirm each hardware-confirmed row names joined evidence references.
5. **Report.** Report pass per check, or report the first failing row with field name and expected value. A failure proves alteration, deletion, reordering, or a chain fork. The procedure detects tamper. The procedure repairs zero rows.

Run the same checks as an export-time check on each bundle you receive. A periodic verification job per item class runs beside export-time checks. Job cadence and alert routing values stay Unknown pending A12 and A13 rulings. ACT-11 holds visibility on verification failures (data model Section 5).

Separate each proof in your finding text (SEC-ARCH principle 6):

- A holder credential proves holder authorization for a step.
- A controller certificate proves controller identity for a message.
- Sensor evidence and inspection records prove door outcomes.
- Hash-link verification proves chain integrity for the exported rows.

Each proof covers zero part of another proof. A bundle pass covers zero door fact. A credential record covers zero chain integrity fact.

Order custody rows through committed order and chain sequence. Device time serves forensic comparison and serves zero ordering duty. Server receipt time and commit time govern ordering, expiry, and freshness decisions (data model Section 7). Record device time beside platform receipt time where a record carries both values. Route a device clock skew flag to ACT-10 review through Section 8. A skew flag extends zero command lifetime, zero credential lifetime, and zero custody deadline.

## 6. Legal-hold visibility and the disposal gate

Read legal hold state from the hold register and the chain controls panel for each item in scope. ACT-11 holds read visibility on the register for evidence matters (DATA-RETENTION Section 4). The register record fields carry hold identity, tenant identity, data class and record identities in scope, matter reference, placing actor and role, placement time, scope statement per record class, and release record link.

For each item under review:

1. Read hold state in text: Active, Released, or zero hold record. Frame 09 sample state reads: Legal hold Active. Disposal blocked.
2. Read the placing actor, placement time, matter reference, and scope statement from the register record. Record each field in your review notes.
3. Read release records where a hold shows Released. A release needs a placing authority clearance record with matter reference and release time, plus an A13 retention authorization naming class, record identities, and schedule entry, with the ACT-11 disposal record as the audit record of the disposal gate (DATA-RETENTION Sections 4 and 5). Writers state the placing authority list as Unknown pending a compliance decision record and counsel input. A placing actor outside the recorded authority holds zero placement right.
4. Apply the disposal gate in your finding: retention period elapsed per the A13 schedule AND zero legal hold covering the record AND an ACT-11 disposal record appended to the custody chain. Frame 09 states the same three conditions in sample form.
5. Record the retention period value per class from the schedule record. Data model and frame values read Period Unknown with A13 as owner. Writers state zero period value in this guide. RET-04 carries the evidence retention period as Unknown with a 7 year source claim held Contradictory pending ruling (DATA-RETENTION Section 3).

A legal hold blocks disposal and blocks zero export. Custodians keep export rights during a hold under INV-33 (DATA-RETENTION Section 4). Export a held chain under Section 4 and record hold state in the export review notes. A disposal run that finds a hold mark at execution time blocks the delete, writes a security log entry, and alerts A13 and ACT-11 for evidence records (DATA-RETENTION Section 4.2). ACT-07 records a disposal with A13 schedule authority. ACT-11 holds read and audit scope and holds zero modify right on the custody record at each gate step.

Frame 09 renders a Place legal hold action on the evidence surface for sample actor ACT-11. Writers model placement authority as a separate placing-authority duty with the authority list Unknown (step 3). Work from the audit read grant in this guide: read hold state, read placement and release records, verify the disposal gate, and record findings for Section 8. Route a placement need to A13 and the recorded placing authority through Section 8.

## 7. What auditors never do

**Table 1: Prohibited auditor acts and routes**

| Act | Rule | Route instead |
|---|---|---|
| Write, append, edit, or delete a custody event | ACT-11 holds zero custody write. Custody events stay append-only with compensating corrections (SEC-015, SEC-025, INV-34) | ACT-07 appends each custody event. The custodian or platform appends a compensating correction referencing the original event |
| Edit or delete an audit record | ACT-11 holds zero audit modification right (SEC-015) | The platform appends a correction record referencing the prior record identity |
| Issue, reissue, or revoke a credential | Auditor scope holds zero credential administration duty | The credential issuer role under SEC-006 to SEC-008 records each issue and revocation |
| Operate a door or issue a door command | Auditor grant holds zero door path. Software intent, a sent command, and a controller acknowledgement prove zero door outcome (SEC-ARCH principle 3, INV-24) | A credential holder acts at the locker. ACT-03 and ACT-08 handle maintenance and fault outcomes. Named authorizers handle emergency access under dual-control duties with post-action review |
| Change an assignment, rental, billing record, role, or tenant setting | Auditor scope covers evidence audit read, identity audit read, dashboard alert read, and audit export (SEC-015) | The owning role records each change: ACT-03 site records, ACT-09 billing records, ACT-01 or ACT-02 administration records |
| Place, release, or clear a legal hold from the audit read grant | Placing authority list reads Unknown pending A13 and counsel. Release needs a clearance record plus an A13 retention authorization (Section 6) | A13 and the recorded placing authority record each placement and release. ACT-11 reads each record |
| Run or approve disposal of a held or retained record | Disposal needs retention elapsed, zero hold, A13 schedule authority, and an ACT-11 disposal record as audit evidence (DATA-RETENTION Section 4) | ACT-07 records disposal with A13 authority. A13 schedule authority confirms eligibility |
| Fix a failing chain row, recompute a stored hash into the record, or reorder rows | Verification detects tamper and repairs zero rows (Section 5 step 5) | Record the first failing row with field and expected value. Escalate under Section 8 |
| Record a secret value in notes, findings, or exports | Logs, audit records, and exports carry zero PIN value, zero full QR payload, and zero token value (SEC-026) | Record record identifiers, trace identifiers, hashes, and roles. Route a found secret value to Section 8 as an inspection failure |
| Search or export past grant scope or past clearance | Each read runs under caller scope and role. A clearance failure returns HTTP 403 with zero custody content (SEC-019) | Request the grant through the tenant administrator or platform administrator path. Record the denial record reference |

## 8. Escalate findings to ACT-11 records and A13

Record each finding as an ACT-11 review record with tenant identity, record identifiers, trace identifiers, expected value, observed value, actor role, and date. Route the finding to the owner role in Table 2. The owner role acts. ACT-11 holds read and audit scope at each step and records the outcome evidence after the owner acts.

**Table 2: Escalation routes**

| Condition | Escalate to | Record to carry |
|---|---|---|
| Chain integrity failure: sequence gap, hash mismatch, link break, or fork (INV-34, SEC-025) | A13-privacy-compliance-specialist record plus ACT-11 review record. The platform raises a security alert on a custody chain integrity failure | First failing row, field name, expected value, observed value, bundle reference, export log reference |
| Tamper or forced-open report with zero matching authorized command (SAF-004) | ACT-03 and ACT-11 alert path. Custody transfers freeze for the affected compartment through custodian and platform action | Alert report, command records for the compartment, freeze record reference |
| Evidence clearance failure (SEC-019) | Security alert path with ACT-11 visibility. Record the denial for grant review | Denial record with actor, tenant, endpoint, and trace identifier. Zero custody content in the finding text |
| Cross-tenant access attempt (SEC-017, SEC-018) | A13 review record. The platform log names both tenant identities and the actor | Both tenant identities, actor identity, endpoint (`tenant_mismatch`, `forbidden`, or `not_found` outcome), trace identifier |
| Legal hold blocks a due disposal, or a disposal run meets a hold mark (CONF-03) | A13. The hold blocks disposal past the schedule date. The chain stays available for export with signatures and export logs | Hold register reference, schedule entry reference, disposal run record, security log entry reference |
| Retention period missing or Contradictory for a record class | A13 schedule owner | Record class, schedule entry state (Unknown or Contradictory), records affected per class |
| Secret value found in a log, audit record, error response, or export (SEC-026) | A12 security disposition with A13 record. Writers hold the inspection as failed for the record set | Record identifier, field name, record class. Zero secret value copied into the escalation record |
| Device clock skew flag on a custody-affecting report | ACT-10 review through the site record. A13 receives the custody impact note where a dispute cites device time | Device identity, device time beside platform receipt time, affected record identifiers |
| Emergency opening record needing post-action review (INV-30, SEC-027, SAF-008) | Information Security Lead function review path with ACT-11 visibility on the custody-grade audit event | Emergency event reference, authorizer records, reason record, post-opening inspection outcome |

Writers trace escalation duties to SEC-017, SEC-019, SEC-025, SEC-026, SAF-004, INV-30, INV-31, INV-33, and INV-34. A13 owns retention periods, hold schedule authority, and privacy follow-up records. A12 owns security disposition for secret-value and integrity findings. ACT-03 owns site outcomes for tamper and compartment freezes.

## 9. Open values

| Item | Status | Owner |
|---|---|---|
| Hash algorithm, canonical encoding, genesis value, and export bundle signing scheme | Assumption in the data model. Unknown pending ruling | A12-security-architect with A13 |
| Audit log hash-link scope and verification job cadence | Unknown | A12 with A11 input |
| Retention period per record class, evidence class RET-04 period | Unknown. FR-041 7 year source claim Contradictory | A13-privacy-compliance-specialist |
| Legal hold placing authority list and placement process | Unknown pending a compliance decision record and counsel input | A13 with counsel input |
| PDF export contents scope (photos, signature placement) under FR-040 | Contradictory | A12 with A13 and ACT-07 |
| Monitoring thresholds, alert rules, and review cadence | Unknown | A12-security-architect with operations input |
| Clock skew tolerance per device class | Unknown | A10 with A11 and A12 |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

Writers trace Section 1 to SEC-015, SEC-019, API-AUTHIDEM Sections 4 and 5, and SEC-ARCH Sections 5.2 and 8. Writers trace Section 2 to SEC-002, BC-01, and BC-10. Writers trace Section 3 to SEC-017, SEC-025, SEC-026, INV-34, SCR-OFF-019, and API-AUTHIDEM Section 7. Writers trace Section 4 to frame 09, SM-EVIDENCE, CLASS-04, PRI-005, and audit and custody data model Section 6. Writers trace Section 5 to audit and custody data model Sections 4, 5, and 7, and SEC-ARCH principle 6. Writers trace Section 6 to DATA-RETENTION Sections 3 and 4, INV-31, INV-33, CONF-03, and frame 09 disposal gate. Writers trace Section 7 to SEC-015, SEC-025, SEC-026, INV-24, and INV-34. Writers trace Section 8 to SEC-017, SEC-019, SEC-025, SEC-026, SAF-004, SAF-008, and DATA-RETENTION CONF-03. Writers claim zero implementation, zero verification run, and zero export generation from a citation.

## 10. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer with A8-frontend-accessibility-architect input | Initial Phase 14 draft: ACT-11 read-only scope under SEC-015 and SEC-019, tenant-scoped audit search procedure, frame 09 custody review and export procedure, bundle verification duties with Assumption algorithm held open, legal-hold visibility and three-condition disposal gate, prohibited acts table, and ACT-11 and A13 escalation routes | Pending A8, A12, and A0 review |
