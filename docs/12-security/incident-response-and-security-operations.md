---
id: SEC-IR
title: LockSys Incident Response and Security Operations
status: draft
owner: A12-security-architect
reviewers:
  - A13-privacy-compliance-specialist
  - A9-data-multitenancy-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "e0de270b65d9bbbd47dae54cee8efbc34e3eb92c"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
  - ISO/IEC 27001:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Incident Response and Security Operations (SEC-IR)

Owner: A12-security-architect. Reviewers: A13-privacy-compliance-specialist, A9-data-multitenancy-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation and claims zero executed incident handling.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

## 1. Purpose and scope

A12 uses this document for Phase 11 activity 9: incident response, breach notification workflow, and vendor and subprocessor oversight with counsel and compliance owner review. Identity, credential, logging, and rate limit duties sit in the [identity, access, and credential security document](identity-access-and-credential-security.md) (SEC-IDENTITY) in this folder.

Writers take denial, revocation, tenant isolation, clearance, device authentication, audit, and no-secret-in-log statements SEC-001, SEC-007, SEC-011, SEC-017, SEC-019, SEC-020, SEC-025, and SEC-026 from the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Writers take tamper handling from SAF-004 in SEC-CAT. Writers take clone suspicion, suspension, certificate revocation, and gateway rejection duties from the [device identity and key management document](../09-hardware/device-identity-and-key-management.md) (HW-IDENTITY). Writers take the vendor evidence bar and contract pack duties from the [consultant and vendor engagement plan](../00-governance/consultant-and-vendor-engagement-plan.md) (GOV-CONSULT). Writers take delivery decision rights for incident response from the [decision rights and RACI document](../00-governance/decision-rights-and-raci.md) (GOV-RACI) row DEC-RACI-11. Writers take framework applicability and breach duties as Unknown from PRI-007 in SEC-CAT.

Writers mark each rule Proposed. Legal Counsel owns breach determinations. This document records workflow structure and holds each legal timeline Unknown until counsel records a determination (Section 5). This document states zero legal deadline as fact and claims zero compliance outcome.

## 2. Incident tiers (Proposed)

Table 1 states four tiers by signal strength. A12 proposes a tier per incident record at detection. ACT-11 reviews tier calls through audit read scope (SEC-015). A tier change writes an audit record with actor, prior tier, new tier, time, and trace identifier with zero secret values.

| Tier | Signal examples | First containment duty |
|---|---|---|
| Tier 1, active compromise | Confirmed controller clone or certificate misuse. Tenant isolation breach evidence across tokens, caches, jobs, exports, message topics, or backups. Mass credential lockout pattern with a single source. | Revoke or suspend affected credentials and controller identities first (Section 4). Preserve audit and security logs before rotation of any record. |
| Tier 2, single-target compromise | One holder credential compromised or lost with misuse attempts. Tamper or forced-open report with zero matching authorized command. One partner or CI credential misuse pattern. | Revoke the credential. Freeze transfers for items in the affected compartment (SAF-004). |
| Tier 3, denial surge | Scope mismatch, tenant mismatch, or clearance failure surge. Command storm with expired commands in bulk. Webhook dead-letter surge for one endpoint. | Hold denial handling at the gateway. Preserve denial records. Rate-limit handling holds per SEC-IDENTITY Section 9. |
| Tier 4, contained anomaly | Single denial cluster, single device offline episode, single tamper report under inspection. | Record the signal. Route inspection to ACT-03 or ACT-10 per signal kind. Return to service on a recorded disposition. |

Writers hold tier thresholds and response time values Unknown. Detection thresholds, surge counts, and elapsed-time targets read Unknown pending operations rulings in Section 9. A tier assignment test passes on record shape and containment order and waits for threshold values on boundary cases.

## 3. Detection inputs

Table 2 states each detection input, the signal a responder watches, and the first record or alert. Each input writes zero secret values into incident records (SEC-026).

| Detection input | Signal | First record or alert | Trace |
|---|---|---|---|
| Audit records | Mutation or security denial with holder, tenant, or endpoint outside the recorded grant | Audit record per mutation and per denial with actor, tenant, endpoint, and trace identifier | SEC-025 |
| Gateway denials | Unauthenticated request, scope and role mismatch, token and path tenant mismatch | Security log entry per denial. Cross-tenant attempts name both tenant identities and the actor. | SEC-001, SEC-011, SEC-017 |
| Evidence clearance failures | Evidence facet access with zero clearance grant | HTTP 403 with zero custody content. Security alert to the evidence path. ACT-11 receives the alert through audit read scope. | SEC-019 |
| Credential presentation failures | Failure counter growth toward five or ten. Lockout window entry. | Denial record per attempt with zero credential value. Lockout alert to issuer and ACT-12. ACT-11 receives the alert for evidence scope. | SEC-007; SEC-IDENTITY Section 4.2 |
| Device tamper and forced-open reports | Tamper or forced-open report with zero matching authorized command | Alert to ACT-03 and ACT-11. Freeze transfers for items in the affected compartment. Preserve all reports for incident handling. | SAF-004 |
| Controller identity signals | Duplicate certificate fingerprint or device identity in a second concurrent session. Binding mismatch between topic identifiers and certificate binding. | Clone suspect record. Suspension on confirmed compromise. Gateway rejection per closed session. | HW-IDENTITY Sections 4 and 5 |
| Device gateway rejections | Expired, revoked, suspended, or unknown-fingerprint certificate presentation | mTLS rejection record with reason and zero key value | HW-IDENTITY Section 6 |
| Telemetry and device health | Offline episodes, door fault storms, occupancy mismatch episodes, bulk reconnect uploads | Device fault record to ACT-10 and ACT-03. Storm handling rate-limits per compartment and rejects expired commands in bulk. | DEV rows in the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT) |
| Webhook delivery failures | Exhausted retries surfacing as dead letters for one endpoint | Dead-letter record under the owning tenant scope for manual replay authority review | IFR-020 |

Writers hold detection rule values Unknown. Duplicate-session thresholds, storm counts, and roster names for detection duties read Unknown pending gateway profile records and operations rulings (HW-IDENTITY Section 9, SEC-IR Section 9). A detection test passes on input routing and record shape and waits for threshold values on trigger-scoped cases.

## 4. Containment duties per surface

Table 3 states one containment duty per surface. Containment preserves records first and revokes access in the order rows present. A containment action writes an audit record with actor, tenant, surface, time, and trace identifier with zero secret values.

| Surface | Containment duty (Proposed) | Stop condition | Trace |
|---|---|---|---|
| Holder credentials | Revoke the credential. The platform record invalidates the credential, active sessions terminate, and the revocation logs actor and time. KPI-06 measure runs from revocation record timestamp. | Zero presentation validates after revocation at the platform record. A replacement takes a new identity after ACT-03 approval where the assignment stays live. | SEC-007; SEC-IDENTITY Section 5 |
| Operator, partner, and CI credentials | Revoke the service credential. A service session holds zero elevation path into an interactive operator session during containment. | Call output denies at the gateway for the revoked registration. Restore books a fresh registration record. | SEC-005 |
| Locker controller | Suspend the device identity on suspected compromise. Revoke the certificate on confirmed compromise or decommission. The gateway rejects new controller sessions. Assignment enablement behind the controller stops. | Zero assignment enables behind a suspended, revoked, or decommissioned controller. Return books a fresh enrolment with a new provisioning token. | HW-IDENTITY Sections 3 and 5; SEC-020 |
| Door operations | Fail-closed handling holds. Zero door command issues on a cached credential with zero platform validation. Zero automatic replay of a door command after power or network restore. A human reissue carries a fresh correlation identity. Expired commands reject with zero actuation. | Door steps hold pending platform validation and hardware reports. Custody advances on observed door and occupancy evidence at zero point in the ladder. | SEC-009, SEC-022; SAF-001, SAF-006 |
| Evidence compartments | Freeze transfers for items in the affected compartment on tamper. Custody events stay append-only. Emergency openings follow the Proposed dual-control default until the Information Security Lead ruling lands (tenant-policy variance records per opening and routes to ACT-11 review, SEC-027), with named authorizer, second person, reason, and time before actuation. | Freeze lifts on a recorded custodian disposition with ACT-11 visibility. | SAF-004, SEC-025, SEC-027 |
| Kiosk service | Withdraw the device-bound credential on site compromise. Access validation authority stops at the kiosk. Session data wipes at completion, timeout, and attract return under each state. | Holder tasks reroute to attendant handling or a healthy kiosk enrolment. | SEC-003, SEC-016; PRI-008 in SEC-CAT |
| Records and logs | Preserve audit records, security log entries, device reports, and denial records for review. Legal hold blocks disposal of held records. | Disposal resumes per retention schedule plus hold clearance record. | SEC-025, SEC-026; PRI-003 in SEC-CAT |

Writers state one containment limit for disconnected devices. Revocation reaches the platform record at once in source wording and reaches a disconnected device through the offline propagation path with target Unknown (SEC-IDENTITY Section 5). Containment records state platform reach in text and claim zero instant device effect past platform reach.

## 5. Breach notification workflow (structure)

Writers state the workflow as record structure. Legal Counsel owns each determination. A13 prepares facts and routes the record to counsel. Writers hold each timeline value Unknown until counsel records a determination per jurisdiction, data class, and responsible entity.

1. **Record detection.** The responder books detection time, detector input from Table 2, affected tenant scope, and first containment action from Table 3. The record carries zero secret values and zero legal conclusion.
2. **Record facts.** A12 records the security disposition: signals observed, credentials revoked, controllers suspended, compartments frozen, and records preserved. Each fact cites a record reference (audit event, security log entry, device report, or revocation record).
3. **Route to counsel.** A13 sends the fact record to Legal Counsel through the CONS-09 counsel workstream in GOV-CONSULT. The routing record names jurisdiction candidates, data classes in scope, and the tenant or platform role candidates with each value marked for counsel determination.
4. **Counsel determination.** Legal Counsel records applicability per framework, notification duties, recipients, and deadlines in the canonical decision log. A determination with zero jurisdiction record or zero evidence record carries Proposed status at best per GOV-CONSULT Section 1.
5. **Notification execution.** A13 executes notifications per the recorded determination. Each notice writes a log record with actor, time, scope, and format. Notice content carries zero credential values, zero secrets, and zero record content outside the determination scope.
6. **Determination follow-up.** A13 books determination outcomes, notice evidence references, and open legal questions into the post-incident review record (Section 7).

Writers state three timeline rules.

- Timeline duties read Unknown until counsel records deadlines. This document invents zero notification hour counts and zero regulator deadlines.
- PRI-007 holds framework applicability and breach duties Unknown until A13 records an assessment per framework covering data, roles, jurisdiction, and evidence. Zero compliance claim stands from a workflow step in this section.
- A notice executed before a counsel determination records the executing actor, the determination reference used or the Unknown status of the reference, and the scope sent. A reviewer reads the record as Proposed handling with zero approved status.

## 6. Vendor and subprocessor oversight

Writers trace vendor oversight to GOV-CONSULT. A10 applies the Section 1 evidence bar to each vendor claim. A claim with one missing field stays Unknown and the missing field stands beside the claim. Marketing material and verbal assurance carry zero weight in a compatibility or security ruling. A13 records legal and privacy assertions with jurisdiction, source title, and date.

Table 4 states the oversight duties for incident handling.

| Duty | Rule (Proposed) | Owner role | Trace |
|---|---|---|---|
| Contract pack per provider | Signed agreement, data processing agreement, subprocessor list with change-notice terms, security attestations with title and version and date, export and return terms, and support lifecycle statements per provider. | A17 owns commercial terms. A13 reviews privacy and legal clearance. A10 owns hardware rulings. Sponsor signature follows all three clearances. | GOV-CONSULT Section 3 |
| Provider data flows | Data flow review per named provider before integration work. Naming a provider approves zero data flow. Contract status, data processing terms, subprocessor list, sending region, and provider log retention read Unknown per provider at issue. | A13-privacy-compliance-specialist | PRI-006 in SEC-CAT |
| Subprocessor change handling | A17 reviews each change notice, records affected data flows, and routes the delta to A13 for DPA re-review. | A17-commercial-billing-analyst with A13 | GOV-CONSULT risk VR-05 |
| Vendor incident intake | Vendor notice enters the incident record through contract notice terms. Notice periods read Unknown per contract until a pack records each period. | A13 with A17 | GOV-CONSULT Section 3 |
| Hardware vendor evidence | Per-model evidence packs with eight fields per claim. A pack for one model and firmware version proves zero capability for a sister model or sister version. | A10-iot-hardware-architect | GOV-CONSULT Sections 1 and 2 (CONS-01) |

Writers name Stripe, SendGrid, and Twilio as provider candidates from source records. Terms for each candidate read Unknown at issue. A vendor incident record for a candidate with zero contract pack records handling as Proposed with the missing pack fields named beside the claim.

## 7. Post-incident review and decision-log recording

Writers state five review duties. Each review record joins the incident record through trace identifier.

1. **Timeline record.** The reviewer books detection time, first containment time, revocation times, freeze times, and return-to-service times from record timestamps. KPI-06 values join the review where revocation ran, with median and 95th percentile reporting per monthly cohort in [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md).
2. **Disposition record.** A12 records the security disposition per credential, controller, compartment, and surface in scope. ACT-11 reviews the audit trail and tier calls with zero modification rights (SEC-015).
3. **Privacy follow-up.** A13 records counsel determination references, notice evidence, and retention or legal hold effects. Held records stay blocked from disposal under PRI-003 until hold clearance plus retention authorization lands.
4. **Corrective actions.** Each corrective action names an owner role, a due trigger, and a verification method (Test, Inspection, Analysis, Demonstration, or Monitor in SEC-CAT terms). An action with zero owner or zero method stays open in the review record.
5. **Decision-log recording.** The Accountable role for the decision class appends the outcome, rationale, maker, and date to the [canonical decision log](../05-projects/locksys/00-governance/decision-log.md). Past entries stay unrewritten. A chat message, a meeting note, and a draft document create zero approval evidence (GOV-RACI Section 2).

Writers state one review record rule. Zero secret values, zero token values, and zero key values enter a review record, a notice log, or a vendor intake note (SEC-026). Records carry references to audit events, revocation records, device reports, and determination entries.

## 8. Roles and RACI pointer

Table 5 assigns incident duties to named parties. Delivery decision rights sit in GOV-RACI. Runtime authorization roles hold zero delivery approval rights (GOV-RACI principle 5). A tenant policy grant grants zero delivery authority. A delivery approval grants zero runtime permission.

| Party | Incident duty | Trace |
|---|---|---|
| ACT-11 Security Auditor | Reviews audit trails, tier calls, and revocation records. Exports audit evidence. Holds zero modification rights over audit or custody records. | SEC-015, SEC-019 |
| ACT-12 Support Agent | Handles holder cases, loss reports, and recovery paths inside the base grant. Elevation follows a dated grant record with scope, approver, and expiry. Zero refund approval, zero billing change, and zero evidence custody detail ride the base grant. | SEC-015; SEC-IDENTITY Section 3 |
| A12-security-architect | Records security disposition, clone calls, suspension calls, and tier proposals. Reviews containment scope per surface. | SEC-020; HW-IDENTITY Section 8 |
| A13-privacy-compliance-specialist | Routes facts to counsel, executes notices per recorded determinations, owns KPI-06 target values, and records privacy follow-ups. | PRI-007; Section 5 |
| Legal Counsel | Records applicability, notification duties, and deadlines per framework and jurisdiction. Holds Accountable rights for standards applicability in GOV-RACI. | GOV-RACI DEC-RACI-12; GOV-CONSULT CONS-09 |
| Operations Lead (Accountable) with Incident Commander (Responsible) | Owns the incident response plan and severity decisions for delivery work. | GOV-RACI DEC-RACI-11 |
| ACT-03 Site Manager | Owns site outcomes for tamper, faults, and compartment freezes. Records post-opening inspections. | SAF-004, SAF-008 |
| ACT-10 Hardware Integrator | Owns device fault facts for controller, firmware, and sensor signals. | HW-IDENTITY Section 8 |

Writers trace delivery authority to GOV-RACI row DEC-RACI-11 for the incident response plan and severity decisions and to row DEC-RACI-05 for access policy and credential rules. Readers find the full matrix, escalation ladder, and deadlock rule in the [decision rights and RACI document](../00-governance/decision-rights-and-raci.md). Persons for each delivery role read Unknown in GOV-RACI at issue. The Sponsor records names in the canonical decision log.

## 9. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Tier thresholds, surge counts, and response time values (Table 1) | A12-security-architect with operations input | Tier boundary tests wait for threshold values. Record shape and containment order hold. |
| 2 | Detection thresholds for duplicate sessions, storm handling, and telemetry anomalies | A12-security-architect with A10-iot-hardware-architect and A11-messaging-integration-architect input | Section 3 trigger-scoped cases wait for gateway and broker evidence. |
| 3 | Breach notification timelines, recipients, and framework duties per jurisdiction | Legal Counsel with A13-privacy-compliance-specialist preparation | Section 5 workflow holds as structure. Each deadline reads Unknown until counsel records a determination. |
| 4 | Vendor notice periods, DPA terms, and subprocessor lists per provider | A17-commercial-billing-analyst with A13 review | Section 6 intake duties hold in shape. Per-contract periods wait for packs. |
| 5 | On-call roster names and responder assignments per tenant | Operations Lead with Sponsor recording in the canonical decision log | Role duties in Table 5 hold. Person-scoped drills wait for names. |
| 6 | Revocation propagation targets for disconnected devices | Compliance Officer function (A13) with A12 review | Section 4 containment records state platform reach. Device-side elapsed targets wait for values. |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 10. Evidence and status note

Writers mark each rule in this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Drill evidence: none. Product implementation evidence in the tracked repository: none.

Writers trace Section 2 to SEC-001, SEC-007, SEC-017, SEC-019, SAF-004, and HW-IDENTITY Section 5. Writers trace Section 3 to SEC-001, SEC-011, SEC-017, SEC-019, SEC-025, SAF-004, and HW-IDENTITY Sections 4 to 6. Writers trace Section 4 to SEC-003, SEC-005, SEC-007, SEC-009, SEC-020, SEC-022, SEC-025, SEC-026, and SEC-027. Writers trace Section 5 to PRI-007, GOV-CONSULT CONS-09, and GOV-RACI DEC-RACI-12. Writers trace Section 6 to GOV-CONSULT Sections 1 to 3 and PRI-006. Writers trace Section 7 to SEC-015, SEC-026, KPI-06, and GOV-RACI Section 2. Writers trace Section 8 to SEC-015, SEC-019, SEC-020, SAF-004, SAF-008, and GOV-RACI DEC-RACI-05 and DEC-RACI-11.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A12-security-architect | Initial Phase 11 draft (SEC-IR): Proposed incident tiers, detection inputs from audit and telemetry and tamper signals, per-surface containment duties with fail-closed door handling, counsel-owned breach notification structure with Unknown timelines, GOV-CONSULT vendor oversight pointer, post-incident review and decision-log recording, and ACT-11 and ACT-12 with A12 and A13 role duties under GOV-RACI | Pending A13, A9, and A0 review |
