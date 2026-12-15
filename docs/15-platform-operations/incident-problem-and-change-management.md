---
id: OPS-INCIDENT
title: LockSys Incident, Problem, and Change Management (OPS-INCIDENT)
status: draft
owner: A16-cloud-devsecops-architect
reviewers:
  - A12-security-architect
  - A14-qa-verification-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "d048e97d21b6993376faa212124a3eeaa33abc15"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC 27001:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Incident, Problem, and Change Management (OPS-INCIDENT)

Owner: A16-cloud-devsecops-architect. Reviewers: A12-security-architect, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. The tracked repository holds zero production service at the baseline commit in the front matter. Writers claim zero handled incident, zero executed change, and zero operated rota in this document.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 13 writers produce sibling documents in the same folder in the same run, covering observability and alerting, deployment and pipeline operation, secrets care, service ownership, backup and recovery, and runbooks RB-01 to RB-06. Writers reference sibling Phase 13 documents by identifier and title in words, with the OPS-READY sibling in this folder as the one linked Phase 13 file from this document. Link checks on sibling Phase 13 files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose, scope, and boundary with SEC-IR

A16 writes this document for Phase 13 activity 6: service ownership duties at incident time, on-call duties, runbook pointers, incident severity, escalation, vendor coordination, maintenance windows, and customer communications. Phase 13 activity 6 gives this document the operational incident process, the problem process, and the change process. Section 2 states detection and declaration. Section 3 assigns the command roles and the communication duties. Section 4 hands security disposition to SEC-IR. Section 5 states problem management. Section 6 states change management. Section 7 states vendor coordination duties. Section 8 fixes the post-incident review record format.

The [incident response and security operations document](../12-security/incident-response-and-security-operations.md) (SEC-IR) owns the security tier model. SEC-IR Section 2 assigns Tier 1 active compromise, Tier 2 single-target compromise, Tier 3 denial surge, and Tier 4 contained anomaly by signal strength. SEC-IR Section 4 states containment per surface. SEC-IR Section 5 states the breach notification workflow as record structure with Legal Counsel as determination owner. SEC-IR Section 6 states vendor and subprocessor oversight duties for incident handling. This document restates zero SEC-IR tier text in place of the SEC-IR rules. Readers apply SEC-IR Sections 2 to 6 for each security signal and apply this document for the operational command record around the signal.

Writers take defect severity and triage duties from the [quality gates and release criteria document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Sections 5 to 7. Writers take approval evidence, supersession, and phase gate duties from [approval and change control](../00-governance/approval-and-change-control.md) (GOV-CHG) Sections 1 to 5. Writers take accountable and responsible roles from the [decision rights and RACI document](../00-governance/decision-rights-and-raci.md) (GOV-RACI) rows DEC-RACI-10 and DEC-RACI-11 and the escalation ladder in GOV-RACI Section 4. Writers take emergency access, maintenance return, tamper handling, and power-loss duties from [physical safety and emergency access](../09-hardware/physical-safety-and-emergency-access.md) (HW-SAFETY). Writers take provider outage behaviour per integration from the [external integrations document](../08-interfaces/external-integrations.md) (API-EXT) Section 3. Writers mark each rule in this document Proposed. Writers hold response clock values, alert thresholds, maintenance window hours, freeze period dates, and roster person names at Unknown in Section 9.

Table 1 fixes the boundary between the two incident authorities. Each incident record carries one SEV assignment and, where a security signal applies, one SEC-IR tier reference. Each assignment answers a distinct question.

**Table 1. Authority boundary between this document and SEC-IR.**

| Question | Owning record | Owning roles |
|---|---|---|
| Operational severity and release effect given the observed outcome | SEV-1 to SEV-4 assignment per QA-GATES Section 5, recorded at declaration in Section 2 | Incident Commander declares as Responsible. Operations Lead owns the severity decision as Accountable per DEC-RACI-11 |
| Security signal class and containment order per surface | Tier 1 to Tier 4 reference per SEC-IR Section 2, with containment actions per SEC-IR Section 4 | A12-security-architect proposes the tier and records the security disposition. ACT-11 reviews audit trails and tier calls per SEC-015 |
| Breach determination, recipients, and deadlines | Counsel determination record per SEC-IR Section 5 | Legal Counsel determines. A13-privacy-compliance-specialist prepares facts and executes notices under the recorded determination |
| Physical safety outcome at a compartment | Inspection and reconciliation records per HW-SAFETY Sections 2 to 6 | ACT-03 Site Manager owns the site outcome. ACT-10 Hardware Integrator owns device fault facts. Information Security Lead function reviews emergency access per HW-SAFETY Section 2.1 |

A SEV assignment changes zero SEC-IR tier. A SEC-IR tier changes zero SEV assignment. A responder who observes a new outcome records a new assignment line in the incident record with actor, time, prior value, new value, and the observed outcome that caused the change. QA-GATES Section 5 governs a severity downgrade: the record quotes the new observed outcome, links a retest record, and names the consulted role for the outcome class.

## 2. Detection and declaration

### 2.1 Detection inputs

Detection enters the operational process through an alert row in the observability and alerting sibling document (OPS-OBS, Phase 13 parallel work, title in words). Each ALERT row in OPS-OBS names a signal, a threshold value or an Unknown label, and a routed role. This document consumes the ALERT row identifier as the detection reference and restates zero threshold value.

Table 2 states each detection entry and the first incident record fields. Each entry writes zero secret values into the incident record (SEC-026 in SEC-IR Section 7).

**Table 2. Detection entries and first record fields.**

| Detection entry | First record fields | Trace |
|---|---|---|
| Fired ALERT row from OPS-OBS | ALERT row identifier, firing time in UTC, monitored service, tenant scope where the signal carries tenant context, trace identifier | OPS-OBS sibling by title in words |
| Support case or holder report routed by ACT-12 Support Agent | Reporter role, site or service named, observed outcome in plain words, case reference | SEC-IR Table 5, ACT-12 row |
| Site report from ACT-03 or ACT-07, including tamper, jam, door-left-open, and power-loss cases | Site identifier, compartment scope where known, observed physical state, inspection reference where HW-SAFETY applies | HW-SAFETY Sections 4 to 6 |
| Provider notice or provider status signal for an INT row | Provider name at name level, INT row identifier, provider incident reference where the provider issues one, notice time | API-EXT Section 2 and Section 3; Section 7 of this document |
| Release or change record showing a failed gate, a failed rollback, or a post-deploy error surge | Candidate identifier, change record reference, gate identifier where QA-GATES applies | QA-GATES Sections 4 and 6; Section 6 of this document |

A detection entry with a missing tenant scope records the scope as Unknown and names the role who owns the scope lookup. A scope lookup uses recorded tenant identifiers from seed or operations data. A responder writes zero foreign tenant record content into a record for a second tenant.

### 2.2 Declaration by SEV tier

The Incident Commander declares the incident and assigns the initial SEV value from observed outcomes per QA-GATES Section 5. Table 3 restates the assignment criteria in short form. QA-GATES Section 5 owns the full criteria text and the examples.

**Table 3. SEV declaration criteria (pointer to QA-GATES Section 5).**

| SEV value | Declaration criteria in short form | Release and operations effect |
|---|---|---|
| SEV-1 | Observed safety outcome, tenant-escape outcome, credential secret disclosure, or second physical or business effect for one identity | Blocking. Release stops. A waiver covers zero SEV-1 defect per QA-GATES Section 7 |
| SEV-2 | Core journey, contract, or audit failure with zero safety or tenant-escape outcome, or a required evidence record missing at the candidate gate | Blocking unless an unexpired sponsor waiver covers the defect or a sponsor decision removes the claim from candidate scope |
| SEV-3 | Degraded outcome with a recorded alternate path, a recorded failure state, or a counts-only result on a metric with an Unknown threshold | Non-blocking with an open defect record, a named owner role, and a target wave or candidate |
| SEV-4 | Wording, layout, or documentation defect with zero task block, zero contract effect, and zero evidence effect | Non-blocking with an owner role and a fix candidate or deferral reason |

Impact adjectives assign zero severity. The declaration record quotes the observed outcome, the affected service and tenant scope, the detection entry from Table 2, and the SEV value with the criterion line from Table 3.

The declaration record carries these fields: incident identifier; detection time and entry reference; declaration time in UTC; Incident Commander role; Operations Lead role as Accountable reviewer of the severity decision; SEV value and criterion; SEC-IR tier reference or a recorded line stating zero security signal at declaration; affected tenants, sites, services, and compartments in scope; first containment step taken or the recorded reason for zero containment step; communication log pointer per Section 3.2.

Severity re-assignment follows new observed outcomes. The Incident Commander records each change. The Operations Lead owns the severity decision per DEC-RACI-11. A12-security-architect, A10-iot-hardware-architect, A13-privacy-compliance-specialist, and the QA Lead consult per outcome class per QA-GATES Section 5 and SEC-IR Table 5. Response clock values per SEV tier read Unknown pending the decision recorded under QA-GATES UK-07. Section 9 records the placeholder owners.

### 2.3 Escalation during declaration

The Incident Commander escalates to the Operations Lead at declaration for each SEV-1 and SEV-2 incident and at re-assignment to SEV-1 or SEV-2. The Operations Lead escalates per the GOV-RACI Section 4 ladder: specialist forum at Level 2, Steering Committee at Level 3, Executive Sponsor at Level 4. The Accountable role records the outcome in the canonical decision log. A chat message and a meeting note carry zero approval evidence per GOV-CHG Section 4 and GOV-RACI principle 4.

## 3. Command roles and communications

### 3.1 Roles (Proposed)

GOV-RACI DEC-RACI-11 assigns the incident response plan and severity decisions with Operations Lead as Accountable and Incident Commander as Responsible. SEC-IR Table 5 carries the same assignment. Table 4 states the duties each role performs inside an incident under this document.

**Table 4. Incident roles and duties.**

| Role | Duty in this process | Trace |
|---|---|---|
| Operations Lead (Accountable) | Owns severity decisions, escalation past working level, problem record acceptance, and emergency change approval per Section 6 | GOV-RACI DEC-RACI-11; SEC-IR Table 5 |
| Incident Commander (Responsible) | Declares incidents, assigns initial SEV values, runs the command log, opens problem records, drafts post-incident reviews | GOV-RACI DEC-RACI-11 |
| A12-security-architect | Proposes SEC-IR tiers, records security disposition, reviews containment scope per surface | SEC-IR Sections 2, 4, and 8 |
| ACT-11 Security Auditor | Reviews audit trails, tier calls, and revocation records with zero modification rights | SEC-015; SEC-IR Table 5 |
| A13-privacy-compliance-specialist | Routes facts to Legal Counsel, executes notices under recorded determinations, records privacy follow-up | SEC-IR Sections 5 and 7 |
| A10-iot-hardware-architect with ACT-10 Hardware Integrator | Owns device fault facts for controller, firmware, and sensor signals | HW-SAFETY Table 6; SEC-IR Table 5 |
| ACT-03 Site Manager | Owns site outcomes for tamper, faults, compartment freezes, inspections, and maintenance return verification | HW-SAFETY Sections 3.3, 4, and 7 |
| ACT-12 Support Agent with Support Lead | Handles holder cases inside the base grant and routes tenant-facing incident updates per Section 3.2 | SEC-IR Table 5 |
| QA Lead with A14-qa-verification-engineer | Records defect links per QA-GATES Section 6 and confirms gate effects for release-affecting incidents and changes | QA-GATES Sections 6 and 8; DEC-RACI-10 |
| Release Manager | Assembles release-affecting change and rollback records per Section 6 | GOV-RACI DEC-RACI-10 |

Persons for each role read Unknown at issue. The Sponsor records names in the canonical decision log per GOV-RACI Section 6 and SEC-IR Section 9 item 5. A role duty in Table 4 holds before a person record lands. A drill that needs a named person records Blocked with the missing name record as the cause.

### 3.2 Communication duties

The Incident Commander keeps one communication log per incident. Each log line carries time in UTC, actor role, audience, tenant or provider scope, message reference, and the next update trigger. Each log line carries zero secret values and zero record content from a tenant outside the stated scope. Update cadence values read Unknown pending an Operations Lead decision in the canonical decision log. The next update trigger states a recorded event such as a provider restore, a containment completion, or a new SEV assignment, in place of an invented clock value.

**Table 5. Communication duties per audience.**

| Audience | Duty | Record |
|---|---|---|
| Internal command | The Incident Commander posts declaration, SEV changes, containment steps, and return-to-service decisions to the command log. The Operations Lead receives each SEV-1 and SEV-2 line at posting | Command log lines with actor role and time |
| Affected tenants | The Support Lead sends tenant-scoped updates from Incident Commander drafts. Each update names the affected service and observed outcome, the alternate path where a recorded path exists, and the next update trigger. Each update sends zero content about a second tenant | Tenant notice references in the communication log |
| Sites and holders at a physical compartment | ACT-03 receives tamper, jam, door-left-open, and power-loss lines per HW-SAFETY. Holder-facing prompts follow the kiosk and holder flows in the owning documents. Incident staff issue zero emergency opening instruction inside this process; emergency access runs under HW-SAFETY Section 2 with its Contradictory dual-control status intact | Inspection references and alert records per HW-SAFETY Table 1 |
| Providers | The vendor coordination duty in Section 7 sends provider notices and records provider replies. Provider content enters tenant updates after the Incident Commander verifies scope and outcome | Provider ticket references in the communication log |
| Executive Sponsor, Steering Committee, Product Owner | The Operations Lead informs each role per DEC-RACI-11 Informed cells after declaration and after the post-incident review acceptance in Section 8 | Decision log pointers |

A tenant update sent before the security disposition lands carries the operational facts from the incident record. The update states zero security conclusion. A13 reviews each tenant update that touches personal data scope, and Legal Counsel determinations govern notice content where SEC-IR Section 5 applies.

## 4. Security disposition handoff to SEC-IR

The Incident Commander hands the incident to A12-security-architect when a detection entry or a containment step touches a credential, a controller identity, an evidence compartment, a kiosk, audit records, or security logs. The handoff record carries the incident identifier, the SEV assignment history, the SEC-IR tier proposal request, the affected surfaces from SEC-IR Table 3, and pointers to audit records, security log entries, device reports, and revocation records in scope. The handoff carries zero secret values.

SEC-IR Section 4 governs containment actions on each surface, in the order SEC-IR states. This document records the containment action references in the incident record and restates zero containment step as an operational instruction. A containment action that also changes a deployed release runs as a change under Section 6.5. A containment action inside the platform record with zero release change runs under the SEC-IR record alone.

Return to service for a security-affected surface needs two records: the A12 security disposition per credential, controller, compartment, and surface in scope per SEC-IR Section 7, and ACT-11 review of the audit trail with zero modification rights per SEC-015. The Incident Commander records both references before the route in Table 4 closes the incident. A surface with a completed operational fix and a missing security disposition stays open with the missing record named as the cause.

Breach workflow duties run under SEC-IR Section 5. A13 routes the fact record to Legal Counsel. Legal Counsel records applicability, notification duties, recipients, and deadlines. Timeline values read Unknown until counsel records a determination. This document sets zero notification clock.

## 5. Problem management

Problem management tracks repeat patterns across incidents. A problem record groups linked incident records, states the root cause finding, and tracks corrective actions to verification. A defect record per QA-GATES Section 6 tracks a single fix and its retest. A repeat pattern carries both record types where a fix exists: the defect record closes on retest evidence, and the problem record closes when the repeat pattern stops under the verification method in the problem record.

### 5.1 Problem opening triggers (Proposed)

The Incident Commander or the Operations Lead opens a problem record at any trigger in Table 6. Count values and window durations for trigger 1 read Unknown pending an Operations Lead decision in the canonical decision log.

**Table 6. Problem opening triggers.**

| # | Trigger | Opening actor |
|---|---|---|
| 1 | A repeat incident joins a prior incident on the same ALERT row, service, signal kind, or INT row within a recorded count and window | Incident Commander |
| 2 | A post-incident review under Section 8 records an open corrective action past the review cadence the Operations Lead records | Operations Lead |
| 3 | A SEV-1 or SEV-2 incident closes with a corrective action that needs a fix in a later release or change | Incident Commander |

### 5.2 Problem record and root-cause recording

Each problem record carries: problem identifier; linked incident identifiers; linked ALERT rows, defect records, and change records; observed outcomes quoted from incident records; evidence references covering audit records, device reports, provider replies, and run records; contributing factors in plain words; root cause statement; corrective actions with owner role, due trigger, and verification method (Test, Inspection, Analysis, Demonstration, or Monitor per SEC-IR Section 7); status Open, Verifying, or Closed with the closure evidence reference.

The Operations Lead accepts the root cause statement as Accountable. The Incident Commander prepares the record as Responsible. Writers append the accepted outcome, rationale, maker, and date to the canonical decision log per GOV-CHG Section 1 and GOV-RACI principle 4. Past log entries stay unrewritten per GOV-CHG Section 3. A root cause accepted in a chat message, a meeting note, or a draft document carries zero approval evidence. The problem record carries the decision log entry identifier as the root-cause pointer. A problem record with zero decision log pointer records root cause status Proposed.

A problem involving a security signal joins the A12 security disposition and ACT-11 review from Section 4. A problem involving a device family joins ACT-10 device fault facts and, where a model or firmware claim applies, the A10 compatibility record per DEC-RACI-07. A problem involving a provider joins the vendor record in Section 7.

## 6. Change management

### 6.1 Change classes

Writers state three classes. Each class uses the common change record in Section 6.3. Each class differs in approval timing and approval evidence.

**Table 7. Change classes.**

| Class | Entry rule | Approval evidence before execution |
|---|---|---|
| Standard | The change repeats a recorded pattern with recorded steps, recorded scope, and a rollback or roll-forward step. The pattern approval names the pattern identifier, the accountable role, the scope limits, and the expiry trigger or date | Decision log entry approving the pattern. Each execution records a change record citing the pattern identifier and the approval entry |
| Normal | The change carries a change record opened before execution work starts. The record names impact scope, affected tenants and services, verification steps, and the rollback or roll-forward path | Decision log entry by the Accountable role for the change class in Table 8, recorded before execution |
| Emergency | The change executes during an open incident to contain impact or restore service. The Incident Commander proposes the change. The Operations Lead approves at execution time | Decision log entry with maker, date, and scope, recorded at approval. A release-affecting emergency change joins the DEC-RACI-10 release record at the next release gate with the emergency record cited |

Emergency class changes approval timing. Emergency class removes zero approval record. A chat approval with zero decision log entry records the change as Proposed handling with the missing entry named as the cause, in the wording pattern SEC-IR Section 5 states for pre-determination notices.

### 6.2 Approval mapping per GOV-RACI

GOV-RACI names no standalone change row. The release and change approval forum in GOV-RACI Section 4 serves DEC-RACI-10. Table 8 maps each change kind to the accountable row. A change touching two kinds carries both accountable records.

**Table 8. Approval mapping.**

| Change kind | Accountable role and row | Responsible role |
|---|---|---|
| Release-affecting application, configuration, or migration change | QA Lead, DEC-RACI-10 | Release Manager |
| Incident response plan change or severity decision change | Operations Lead, DEC-RACI-11 | Incident Commander |
| Access policy or credential rule change | Compliance Officer function (A13), DEC-RACI-05 | Security Architect function with A12 review |
| Data protection or retention change | Privacy and Compliance Specialist (A13), DEC-RACI-06 | Requirements Engineer function (A4) |
| Hardware compatibility, enrolment, or firmware change per model | IoT and Hardware Architect (A10), DEC-RACI-07 | Hardware Integration Engineer function |
| Emergency access or break-glass procedure change | Information Security Lead, DEC-RACI-08 | Operations Lead |
| Standards applicability change | Legal Counsel, DEC-RACI-12 | A13-privacy-compliance-specialist |

Consulted and Informed roles follow the GOV-RACI row for the class. A runtime role holds zero delivery approval right per GOV-RACI principle 5. A tenant policy grant grants zero change approval right.

### 6.3 Change record fields

Each change record carries: change identifier and class; proposer role; accountable role and decision log entry identifier; scope with affected services, tenants, sites, and device models in exact values where the change touches devices; hardware model, controller revision, and firmware version for device changes; start and end times in UTC; maintenance window reference per Section 6.4; freeze check result per Section 6.4; verification steps and expected evidence; rollback or roll-forward path with the rehearsal record reference where OPS-READY requires one; communication references per Section 3.2; outcome line with observed result and evidence pointers; incident or problem references where the change runs inside an incident.

A change record with a missing accountable entry, a missing rollback path, or a missing verification step stays open. QA-GATES Section 2 gives the verdict vocabulary for gate-linked changes: Pass, Fail, Blocked, Not run, or Waived with an unexpired waiver record.

### 6.4 Maintenance windows and freeze periods

The change owner books each normal change into a maintenance window. The window record carries start and end times in UTC, affected tenant and service scope, the abort authority role, tenant communication references, and the rollback decision trigger. Window cadence values, standard window hours, and notice lead times read Unknown pending an Operations Lead decision in the canonical decision log. Writers set zero window hour in this document.

Freeze periods read Unknown at issue. Zero freeze calendar exists in the tracked repository at the baseline commit. The Operations Lead records freeze windows with the accountable roles from Table 8 in the canonical decision log. Each change record carries a freeze check line: inside a recorded freeze, outside a recorded freeze, or Unknown where zero freeze record applies to the scope. A release approval under DEC-RACI-10 weighs an Unknown freeze line as a stated risk in the release record. Writers convert an Unknown freeze line into zero pass.

### 6.5 Changes inside incidents and rollback duties

A containment change under SEC-IR Section 4 that alters a deployed artifact, a configuration value in production, or a device record runs as a change record linked to the incident. The Incident Commander proposes, the Operations Lead approves under the emergency class, and the Accountable role for the change kind in Table 8 joins the record where Table 8 names a second accountable role. Rollback and roll-forward mechanisms, pipeline steps, and migration safety duties live in the deployment and pipeline sibling document (Phase 13 parallel work, title in words). This document owns the approval record, the window record, and the outcome record for the change. Rollback rehearsal evidence for production acceptance lives in the [production readiness and service acceptance document](production-readiness-and-service-acceptance.md) (OPS-READY) row PR-10.

## 7. Vendor coordination duties

Writers take provider behaviour per integration from API-EXT Section 3: INT-01 payment, INT-02 email, INT-03 SMS, INT-04 identity federation, INT-05 hardware vendor services, INT-06 outbound webhooks, INT-07 inbound provider webhooks, and INT-08 tenant connectors. API-EXT names Stripe, SendGrid, and Twilio at name level with contract values Unknown. SEC-IR Section 6 states the contract pack duties and the oversight roles: A17-commercial-billing-analyst owns commercial terms, A13 reviews privacy and legal clearance, A10 owns hardware rulings. This section states the incident-time coordination duties inside that oversight frame.

**Table 9. Vendor coordination duties during an incident.**

| Duty | Rule (Proposed) | Owner role |
|---|---|---|
| Open the vendor record | The Incident Commander opens a vendor coordination record linked to the incident, naming the INT row, the provider name at name level, the observed outage signal, and the platform fallback in force per API-EXT Section 3 | Incident Commander |
| Send the provider notice | Operations sends the notice through the contract notice channel for the provider. Channel values and notice periods read Unknown per contract pending the contract pack in SEC-IR Section 6 | Operations Lead with A17 for commercial terms |
| Record provider replies | Each provider reply enters the incident record with provider incident reference, stated scope, stated next update trigger, and receipt time. A reply with a missing field records Unknown beside the missing field | Incident Commander |
| Hold platform fallback | Operations runs the API-EXT fallback for the INT row during the outage: queue-and-retry, degrade-to-readonly with pending markers, or fail-closed for credential operations. Fallback behaviour changes need a change record per Section 6 | Operations Lead |
| Communicate to tenants | Tenant updates under Section 3.2 state provider facts after verification. The update names the affected INT-row capability in plain words, for example payment settlement pending or email delivery queued | Support Lead from Incident Commander drafts |
| Close and reconcile | Closure needs a provider restore signal plus reconciliation counts in platform records: payment references for INT-01, dispatch outcomes for INT-02 and INT-03, dead-letter counts for INT-06, and enrolment or firmware job outcomes for INT-05, in the record shapes API-EXT states | Incident Commander with A14 for gate-linked counts |

Escalation past the contract channel follows the GOV-RACI Section 4 ladder through the Operations Lead. Contract escalation contacts and periods read Unknown per provider at issue. A vendor record for a provider with zero contract pack records handling as Proposed with the missing pack fields named beside the claim, per SEC-IR Section 6. Subprocessor change notices route to A17 with A13 DPA re-review per SEC-IR Table 4. Hardware vendor escalation per model runs through A10 with the DEC-RACI-07 record for the exact model, controller revision, and firmware version.

## 8. Post-incident review record format

The Incident Commander drafts the post-incident review record. The Operations Lead accepts the record as Accountable. A12 joins the security disposition where Section 4 applies. ACT-11 reviews the audit trail. Table 10 fixes the record format. Each field carries a value, a record pointer, or an explicit Unknown label with the owning role named. A field with zero value and zero Unknown label leaves the review open.

**Table 10. Post-incident review record.**

| Field group | Fields |
|---|---|
| Header | Incident identifier; SEV assignment history with times and actors; SEC-IR tier references or the zero-security-signal line; declaring Incident Commander role; Operations Lead acceptance line with date |
| Timeline | Detection time and entry reference; declaration time; containment action references and times; communication log reference; provider notice and reply times where Section 7 applies; restore time; return-to-service time per surface |
| Impact | Affected tenants, sites, services, and compartments; observed outcomes quoted from incident and run records; alternate paths used where SEV-3 applies; physical inspection references where HW-SAFETY applies |
| Evidence pointers | ALERT row identifiers; audit event references; security log references; device report references; change record references; provider record references; defect record references per QA-GATES Section 6 |
| Disposition | Security disposition pointer to the A12 record per SEC-IR Section 7, or a recorded line stating zero security surface in scope; privacy follow-up pointer to the A13 record with counsel determination references where SEC-IR Section 5 applies; ACT-11 review line |
| Corrective actions | Each action with owner role, due trigger, verification method (Test, Inspection, Analysis, Demonstration, or Monitor), and verification evidence pointer at closure |
| Rulings and links | Decision log entry identifiers for the severity decisions, the root cause acceptance, and each corrective action ruling; problem record identifier where Section 5 applies; superseded entry pointers per GOV-CHG Section 3 |

Zero secret values, zero token values, and zero key values enter a review record. Records carry references to source records in place of copied record content. A corrective action with zero owner role or zero verification method stays open in the review record, per SEC-IR Section 7 item 4. The accepted review feeds the problem opening triggers in Table 6 and the informed roles in Table 5.

## 9. Open decisions

**Table 11. Open decisions.**

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Response clock values per SEV tier and the declaration cadence (QA-GATES UK-07) | QA Lead with A14-qa-verification-engineer; Sponsor approves | Section 2.2 assignment criteria hold. Elapsed-time verdicts wait for clock values |
| 2 | ALERT threshold values and routing per signal in OPS-OBS | A15-performance-sre-engineer with A16-cloud-devsecops-architect input | Section 2.1 detection entries hold in shape. Threshold verdicts wait for OPS-OBS values |
| 3 | Communication update cadence values and tenant notice lead times | Operations Lead | Section 3.2 log duties hold. Next-update triggers carry recorded events in place of clock values |
| 4 | Maintenance window calendar, standard window hours, and freeze periods with dates | Operations Lead with Table 8 accountable roles | Section 6.4 records carry Unknown freeze lines until the decision log entry lands |
| 5 | Emergency change retrospective entry window | Operations Lead with QA Lead for release-affecting emergency changes | Section 6.1 emergency class holds with the decision log entry at approval |
| 6 | Problem trigger 1 count and window values | Operations Lead | Section 5.1 trigger shape holds. Repeat-pattern verdicts wait for values |
| 7 | On-call roster person names per role and per tenant scope | Operations Lead; Sponsor records names in the canonical decision log | Table 4 role duties hold. Person-scoped drills wait for names |
| 8 | Provider notice channels, notice periods, and escalation contacts per contract | A17-commercial-billing-analyst with A13 review | Section 7 duties hold in shape. Per-contract periods wait for contract packs |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 10. Evidence and status note

Writers mark each rule in this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Drill evidence: none. Incident handling evidence: none. Product implementation evidence in the tracked repository: none.

Writers trace Section 2 to QA-GATES Section 5, SEC-IR Sections 2 and 3, and HW-SAFETY Sections 4 to 6. Writers trace Section 3 to GOV-RACI DEC-RACI-11, SEC-IR Table 5, and HW-SAFETY Table 6. Writers trace Section 4 to SEC-IR Sections 4, 5, and 7 and SEC-015. Writers trace Section 5 to SEC-IR Section 7, QA-GATES Section 6, and GOV-CHG Sections 1 and 3. Writers trace Section 6 to GOV-RACI DEC-RACI-05 to DEC-RACI-12, GOV-CHG Sections 1 to 4, and QA-GATES Section 8. Writers trace Section 7 to API-EXT Sections 2 and 3 and SEC-IR Section 6. Writers trace Section 8 to SEC-IR Section 7 and GOV-CHG Section 5.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 13 draft (OPS-INCIDENT): SEV declaration process aligned to SEC-IR tiers with a handoff in place of restated containment, command roles and communication duties, problem management with a decision log root-cause pointer, standard and normal and emergency change classes with GOV-RACI approval mapping, maintenance window and freeze duties with freeze periods Unknown, vendor coordination duties per API-EXT INT rows, and the post-incident review record format | Pending A12, A14, and A0 review |
