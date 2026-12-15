
= LockSys Incident Intake and Escalation (SUP-INTAKE)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: SUP-INTAKE - owner: A15-performance-sre-engineer - status: draft - evidence status: proposed_]]

Owner: A15-performance-sre-engineer. Reviewers: A17-commercial-billing-analyst, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. The tracked repository holds zero operating service desk at the baseline commit in the front matter. Writers claim zero received case, zero declared incident, and zero measured response time in this document.

Readers find full source paths in the source freeze manifest. This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 14 writers produce sibling support and user guide documents in the same run, covering the support model and service catalog, customer and vendor support boundaries, and the role-based guides including the support agent guide. Writers reference sibling Phase 14 documents by title in words apart from the two linked support companions in this folder. Link checks on sibling Phase 14 files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

== 1. Purpose and scope

A15 writes this document for Phase 14 activity 2: service desk intake, triage, escalation, severity handling, and customer communication. A17 supplies commercial input on provider and billing boundaries. A12 reviews the security handoff duties in Section 6.

Scope in: intake channels and duties in Section 2, case record fields in Section 2, triage by the SEV-1 to SEV-4 model in Section 3, the escalation path in Section 4, customer communication duties per severity in Section 5, and evidence preservation duties in Section 6. Scope out: tier definitions and the service catalog, held in support model and service catalog (SUP-MODEL); customer, vendor, and LockSys responsibility rows, held in customer and vendor support boundaries (SUP-BOUNDARY); incident declaration, problem management, and change management, held in the incident, problem, and change management document (OPS-INCIDENT).

Writers take the severity model from the quality gates and release criteria document (QA-GATES) Section 5 and the triage duties in QA-GATES Section 6. Writers take declaration, command roles, communication log duties, and vendor coordination from OPS-INCIDENT Sections 2, 3, and 7. Writers take security tiers, containment duties, breach workflow structure, and evidence preservation from the incident response and security operations document (SEC-IR). Writers take the ACT-12 base grant and elevation grant duties from frontend security and session model (APP-SECUI) Section 9, carried in full in SUP-BOUNDARY Section 4. Writers take the support stakeholder rows STK-45 and STK-47 to STK-56 from the stakeholder register (STK-REG). Writers mark each rule in this document Proposed. Writers hold response clock values, update cadence values, and roster person names at Unknown in Section 7.

Writers state one model rule at the head of this document. QA-GATES Section 5 owns the severity model for support cases and platform defects. This document applies SEV-1 to SEV-4 at intake and records zero rival severity tier. SEC-IR Section 2 owns the security tier model for security signals. Each incident record carries one SEV assignment and, where a security signal applies, one SEC-IR tier reference, per OPS-INCIDENT Table 1. A SEV assignment changes zero SEC-IR tier and a SEC-IR tier changes zero SEV assignment.

== 2. Intake duties and case record fields

=== 2.1 Channels

Table 1 states each intake channel, the receiving actor, and the first record. Channel addresses read Unknown per SUP-MODEL Table 3. A detection entry from an alert, a site report, a provider notice, or a release record enters the incident process under OPS-INCIDENT Section 2.1 and joins the case record field set in Table 2.

\_Table 1. Intake channels.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Channel*], [*Receiving actor*], [*First record*]), [Support case from web office, kiosk, or field surface], [ACT-12 Support Agent], [Case record per Table 2], [Holder or courier report at site, routed through ACT-03 or ACT-08], [ACT-12 with ACT-03 as site owner], [Case record linked to site, compartment, and alert references where each reference exists], [Site report for tamper, jam, door-left-open, and power-loss outcomes], [ACT-03 Site Manager, copied to ACT-12], [Case record with inspection reference where the physical safety procedure applies], [Fired alert row from the observability sibling in OPS-INCIDENT Section 2.1], [Duty engineer function, copied to ACT-12], [Case record with alert row identifier and firing time], [Provider notice or provider status signal], [Incident Commander with Operations Lead input], [Vendor coordination record per OPS-INCIDENT Section 7, linked to the case record], [Release or change record with a failed gate or post-deploy error surge], [QA Lead function, copied to ACT-12], [Case record with candidate and change record references])]]

=== 2.2 Case record fields

Each case carries the fields in Table 2. Each field carries a value, a record pointer, or an explicit Unknown label with the owning role named. A field with zero value and zero Unknown label leaves the case open.

\_Table 2. Case record fields.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field group*], [*Fields*], [*Rule*]), [Header], [Case identifier; received time in UTC; channel value from Table 1; receiving actor role], [ACT-12 books each field at intake], [Reporter], [Reporter role with ACT anchor; reporter organisation type; contact reference at reference level], [Zero credential value enters any field (SEC-026 in SEC-IR Section 7)], [Scope], [Tenant identifier or tenant scope; site and facility identifier; compartment identifiers in scope], [A missing tenant scope records Unknown and names the owner of the scope lookup. Zero foreign tenant record content enters a case for a second tenant], [Operation references], [Command identifier and correlation identity where a door or custody step applies; credential reference at reference level; assignment reference; work order reference], [References join the case to platform, device, and audit records. Each reference carries zero secret value], [Observed outcome], [Observed outcome quoted in plain words from the reporter or the detection entry; affected service from the SUP-MODEL catalog row SVC-01 to SVC-12], [Impact adjectives assign zero severity. The quote carries the outcome fact for triage], [Triage], [Proposed SEV value with criterion line from Table 3; custody-affecting flag with basis; SEC-IR tier reference or a recorded line stating zero security signal at intake], [Section 3 states the triage rule. The Incident Commander declares the incident value per OPS-INCIDENT Section 2.2], [Evidence pointers], [Alert row identifiers; audit record references; security log references; device report references; inspection references; provider reply references], [Section 6 states the preservation duty], [Handling], [Owner role; tier value Tier 0 to Tier 3 per SUP-MODEL Table 1; escalation lines per Section 4; next update trigger], [The next update trigger states a recorded event in place of an invented clock value], [Communication], [Communication log pointer per Section 5; tenant notice references in scope], [Each log line carries zero secret value and zero content from a tenant outside the stated scope])]]

A case with a compartment reference and a tamper, jam, or door-left-open signal carries the inspection and alert references from the physical safety procedure at intake where each record exists. A case with a missing reference records the reference as Unknown with the owning role named.

== 3. Triage by the SEV model

=== 3.1 Severity criteria (pointer to QA-GATES Section 5)

QA-GATES Section 5 owns the full assignment criteria and examples. Table 3 restates the criteria in short form for intake use. The desk records a proposed SEV value. The Incident Commander declares the incident SEV value from observed outcomes per OPS-INCIDENT Section 2.2, and the Operations Lead owns the severity decision as Accountable per OPS-INCIDENT Table 4.

\_Table 3. SEV triage criteria at intake (pointer to QA-GATES Section 5).\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*SEV value*], [*Intake criterion in short form*], [*Handling effect*]), [SEV-1], [Observed safety outcome, tenant-escape outcome, credential secret disclosure, or second physical or business effect for one identity], [Escalation to the Incident Commander at intake per Section 4. Release effect per QA-GATES Section 5: blocking, waiver covers zero SEV-1 defect], [SEV-2], [Core journey, contract, or audit failure with zero safety or tenant-escape outcome, or a required evidence record missing at the candidate gate], [Escalation to the duty engineer at intake per Section 4, with Incident Commander declaration on the same handling record], [SEV-3], [Degraded outcome with a recorded alternate path, a recorded failure state, or a counts-only result on a metric with an Unknown threshold], [Desk handling with an open defect or case record, a named owner role, and a target wave or candidate where QA-GATES applies], [SEV-4], [Wording, layout, or documentation defect with zero task block, zero contract effect, and zero evidence effect], [Desk handling with an owner role and a fix candidate or deferral reason])]]

A safety outcome raises SEV-1 per QA-GATES Section 5. A tenant-escape outcome raises SEV-1. A responder who observes a new outcome records a new assignment line with actor role, time, prior value, new value, and the observed outcome that caused the change. A downgrade from SEV-1 or SEV-2 records the new observed outcome, a retest record link, and the consulted role for the outcome class per QA-GATES Section 5.

=== 3.2 Custody-first queue order

The desk sets a custody-affecting flag on each case at intake. The flag value applies where the observed outcome touches item custody in a compartment, holder access to a deposited item, evidence custody, or a credential that guards a live assignment. Table 4 states the queue order. Writers record each flag basis in the observed outcome quote.

\_Table 4. Queue order at intake.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Order*], [*Case class*], [*Queue rule*]), [1], [Custody-affecting case at any SEV value], [Desk handling starts ahead of cases in order 2 and order 3. A SEV-1 custody case escalates at intake per Section 4], [2], [Platform or journey failure with zero custody effect, SEV-1 or SEV-2 proposed], [Duty engineer handling at intake per Section 4], [3], [Degraded outcome with a recorded alternate path, SEV-3 proposed], [Desk handling with the alternate path stated in the first tenant update per Section 5], [4], [Wording, layout, and documentation cases, SEV-4 proposed], [Desk handling in intake order])]]

Within one order row, writers queue cases by received time in UTC. A new observed outcome that raises a case into order 1 moves the case record line and the queue position on the same timestamp.

=== 3.3 Consulted roles at triage

The desk names a consulted role per outcome class on the triage line: A12-security-architect for security and tenant outcomes, A10-iot-hardware-architect for hardware outcomes, A13-privacy-compliance-specialist for privacy and credential outcomes, and the QA Lead with A14-qa-verification-engineer for gate outcomes, per QA-GATES Section 5 and OPS-INCIDENT Table 4. A consulted role receives the case record reference and responds on the incident or defect record. A chat message carries zero triage evidence.

== 4. Escalation path

Table 5 states the escalation path desk to duty engineer to Incident Commander to vendor, with the parallel site, security, and privacy handoffs from OPS-INCIDENT Tables 4 and 5.

\_Table 5. Escalation path.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Step*], [*From and to*], [*Trigger*], [*Record written*]), [1], [Tier 1 service desk to duty engineer function], [SEV-2 proposal, a platform defect signal, a repeat pattern on one alert row or service, or a custody outcome past desk scope], [Escalation line in the case record with actor role, time, trigger, and handoff fields], [2], [Duty engineer to Incident Commander], [SEV-1 proposal, SEV-2 declaration need per OPS-INCIDENT Section 2.2, or a failed containment step], [Incident declaration record fields per OPS-INCIDENT Section 2.2, linked to the case], [3], [Incident Commander to Operations Lead], [Each SEV-1 and SEV-2 declaration and each re-assignment to SEV-1 or SEV-2, per OPS-INCIDENT Section 2.3], [Decision log pointer for the severity decision; chat carries zero approval evidence], [4], [Operations Lead per the GOV-RACI escalation ladder in OPS-INCIDENT Section 2.3], [A severity decision, a contract escalation, or a resource conflict past working level], [Decision log entry by the Accountable role with maker, date, and scope], [5], [Incident Commander to provider or manufacturer], [A provider outage signal, a product fault per exact model and firmware, or a contract notice duty], [Vendor coordination record per OPS-INCIDENT Section 7 with provider reference and reply fields])]]

Parallel handoffs run beside the path in Table 5. A security signal hands the case to A12-security-architect per Section 6. A site outcome hands the case to ACT-03. A device fault past technician scope hands device fault facts to ACT-10. A personal data scope signal routes facts to A13-privacy-compliance-specialist for Legal Counsel determination per SEC-IR Section 5. Each handoff writes a line in the case record with the receiving role and time. The desk retains case ownership for tenant communication until the Incident Commander accepts the incident record.

== 5. Customer communication duties per severity

The Incident Commander keeps one communication log per incident per OPS-INCIDENT Section 3.2. The Support Lead sends tenant-scoped updates from Incident Commander drafts. Each update names the affected service and observed outcome, the alternate path where a recorded path exists, and the next update trigger. Each update sends zero content about a second tenant and zero security conclusion before the A12 security disposition lands. Update cadence values read Unknown pending an Operations Lead decision. Writers state each duty in Table 6 as an event duty in place of a clock duty.

\_Table 6. Communication duties per severity.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*SEV value*], [*First customer communication*], [*Update duties*], [*Custody note*]), [SEV-1], [Affected tenants and sites receive a tenant-scoped update from the Incident Commander draft at declaration. A custody-affecting SEV-1 case sends the holder-facing site update through ACT-03 ahead of the general tenant update], [Each SEV change, containment completion, provider restore, and return-to-service decision posts a log line and a tenant update in scope], [Custody-affecting cases receive the first update in the incident. The update states the compartment scope in reference terms and the inspection or alternate path in force], [SEV-2], [Affected tenants receive a tenant-scoped update at declaration with the core journey or audit effect in plain words], [Updates follow recorded events per OPS-INCIDENT Section 3.2: containment completion, alternate path change, restore], [A custody effect discovered after declaration re-triages the case per Section 3.1 and moves custody communication to the SEV-1 row], [SEV-3], [The tenant update states the degraded outcome, the recorded alternate path, and the recorded failure state], [Updates follow the defect fix candidate or the alternate path change], [An alternate path that touches custody carries the compartment reference in the update], [SEV-4], [Grouped notice with the fix candidate or deferral reason, sent through the desk channel record], [Zero urgent tenant notice duty applies while the task effect stays at zero], [A task block discovered after intake re-triages the case out of SEV-4 per QA-GATES Section 5])]]

A tenant update that touches personal data scope passes A13 review per OPS-INCIDENT Section 3.2. Legal Counsel determinations govern notice content where SEC-IR Section 5 applies. A provider fact enters a tenant update after the Incident Commander verifies scope and outcome per OPS-INCIDENT Table 5.

== 6. Evidence preservation and security handoff

Writers take evidence preservation duties from SEC-IR and restate zero containment step in this document. SEC-IR Section 4 owns containment actions per surface. SEC-IR Section 7 owns the post-incident review record. This section states the intake-side preservation and handoff duties.

+ \_Preserve records at intake.\_ The desk preserves audit records, security log entries, device reports, denial records, and inspection records in scope for the case. Preservation precedes rotation of any record in scope per SEC-IR Table 1 Tier 1 first containment duty.
+ \_Hold legal hold.\_ A13 records retention and legal hold effects per SEC-IR Section 7 item 3. Held records stay blocked from disposal until hold clearance plus retention authorization lands.
+ \_Write zero secret values.\_ Each case field, escalation line, and communication log line carries zero credential value, zero token value, and zero key value per SEC-026 in SEC-IR Section 7. Records carry references to source records in place of copied record content.
+ \_Hand off security signals.\_ The desk hands the case to A12-security-architect when a detection entry or a containment step touches a credential, a controller identity, an evidence compartment, a kiosk, audit records, or security logs, per OPS-INCIDENT Section 4. The handoff record carries the case identifier, the SEV assignment history, the SEC-IR tier proposal request, and pointers to records in scope.
+ \_Hold custody freezes.\_ A tamper or forced-open report with zero matching authorized command freezes transfers for items in the affected compartment per SEC-IR Table 3 evidence compartment row and SAF-004 in SEC-CAT terms. The desk records the freeze reference and routes site handling to ACT-03.
+ \_Hold return to service.\_ A security-affected surface returns to service on two records per OPS-INCIDENT Section 4: the A12 security disposition and ACT-11 review of the audit trail with zero modification rights. A case with a completed operational fix and a missing disposition stays open with the missing record named as the cause.

== 7. Open decisions

\_Table 7. Open decisions.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*\#*], [*Decision*], [*Owner role*], [*Impact*]), [1], [Response clock values per SEV tier and the declaration cadence (QA-GATES UK-07)], [QA Lead with A14-qa-verification-engineer; Sponsor approves], [Table 3 assignment criteria hold. Elapsed-time verdicts wait for clock values.], [2], [Communication update cadence values and tenant notice lead times], [Operations Lead], [Table 6 event duties hold. Next-update triggers carry recorded events in place of clock values.], [3], [Duty engineer and Incident Commander roster person names per tenant scope], [Operations Lead; Sponsor records names in the canonical decision log], [Table 5 role duties hold. Person-scoped drills wait for names.], [4], [Alert threshold values and routing per signal in OPS-INCIDENT Section 2.1], [A15-performance-sre-engineer with A16-cloud-devsecops-architect input], [Table 1 alert channel holds in shape. Threshold verdicts wait for ops values.], [5], [Provider notice channels, notice periods, and escalation contacts per contract], [A17-commercial-billing-analyst with A13-privacy-compliance-specialist review], [Table 5 step 5 holds in shape. Per-contract periods wait for contract packs.])]]

Approval record: none. Approver: Unknown. Date: 2026-12-15.

== 8. Evidence and status note

Writers mark each rule in this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Drill evidence: none. Case handling evidence: none. Product implementation evidence in the tracked repository: none.

Writers trace Section 2 to OPS-INCIDENT Section 2.1, SUP-MODEL Table 3, and STK-REG STK-45. Writers trace Section 3 to QA-GATES Sections 5 and 6 and OPS-INCIDENT Section 2.2 and Table 4. Writers trace Section 4 to OPS-INCIDENT Sections 2.3 and 7 and Table 4. Writers trace Section 5 to OPS-INCIDENT Section 3.2 and Table 5 and SEC-IR Section 5. Writers trace Section 6 to SEC-IR Sections 4 and 7, OPS-INCIDENT Section 4, and SEC-026.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A15-performance-sre-engineer], [Initial Phase 14 draft (SUP-INTAKE): intake channels and case record fields with tenant, compartment, and command references, triage by the QA-GATES SEV-1 to SEV-4 model with a custody-first queue, escalation desk to duty engineer to Incident Commander to vendor, communication duties per severity, and evidence preservation by pointer to SEC-IR], [Pending A17, A12, and A0 review])]]
