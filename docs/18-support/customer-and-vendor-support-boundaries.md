---
id: SUP-BOUNDARY
title: LockSys Customer and Vendor Support Boundaries (SUP-BOUNDARY)
status: draft
owner: A17-commercial-billing-analyst
reviewers:
  - A15-performance-sre-engineer
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "63fc369c2c6f3a45f349abeb5e719f0576be693e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Customer and Vendor Support Boundaries (SUP-BOUNDARY)

Owner: A17-commercial-billing-analyst. Reviewers: A15-performance-sre-engineer, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. The tracked repository holds zero signed vendor contract and zero operated support service at the baseline commit in the front matter. Writers claim zero vendor case outcome and zero provider performance record in this document.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 14 writers produce sibling commercial documents and the support model and intake documents in the same run. Writers reference sibling Phase 14 commercial documents by title in words apart from the two linked support companions in this folder. Link checks on sibling Phase 14 files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose, terms, and scope

A17 writes this document for Phase 14 activity 2: the vendor support boundary, severity handling at the boundary, and customer communication at the boundary. The [support model and service catalog](support-model-and-service-catalog.md) (SUP-MODEL) owns support tiers, the service catalog, and channel values. The [incident intake and escalation document](incident-intake-and-escalation.md) (SUP-INTAKE) owns intake fields, triage, escalation steps, and communication duties per severity.

Scope in: the responsibility split in Section 2, the vendor evidence bar in Section 3, ACT-12 support access boundaries in Section 4, and the door-opening rule in Section 5. Scope out: contract pricing and terms, held in the Phase 14 commercial sibling documents in words; incident declaration and vendor coordination steps, held in the [incident, problem, and change management document](../15-platform-operations/incident-problem-and-change-management.md) (OPS-INCIDENT) Sections 2 and 7; containment steps, held in the [incident response and security operations document](../12-security/incident-response-and-security-operations.md) (SEC-IR).

Writers use three terms in this document. **Customer** names the tenant customer organisation and the people who act for the tenant: ACT-02 Tenant Admin and ACT-03 Site Manager at STK-47 and STK-48 in the [stakeholder register](../01-product/stakeholder-register.md) (STK-REG), and holders ACT-04 and ACT-05 at STK-50 and STK-53 inside tenant scope. **Vendor** names a locker manufacturer, a controller integrator, or a named provider under a contract pack. STK-16, STK-25, and STK-56 in STK-REG anchor the vendor roles. **LockSys** names the platform operator side: Tier 1 service desk, Tier 2 engineering and incident command in SUP-MODEL Table 1, and the delivery roles each row names.

Writers take the vendor evidence bar and contract pack duties from the [consultant and vendor engagement plan](../00-governance/consultant-and-vendor-engagement-plan.md) (GOV-CONSULT) Sections 1 to 3. Writers take incident-time vendor coordination from OPS-INCIDENT Section 7. Writers take ACT-12 elevation duties from the [frontend security and session model](../11-application-engineering/frontend-security-and-session-model.md) (APP-SECUI) Section 9. Writers take emergency access duties from the [physical safety and emergency access document](../09-hardware/physical-safety-and-emergency-access.md) (HW-SAFETY) Section 2. Writers name Stripe, SendGrid, and Twilio at name level with contract values Unknown, per GOV-CONSULT CONS-11 and CONS-12 and SEC-IR Section 6. Writers mark each rule in this document Proposed.

## 2. Responsibility split

Table 1 assigns each support subject to an owning party. The owner column names the party who owns the outcome record for the subject. Each row names the support duty at the boundary: the record the desk writes, the handoff the desk makes, and the party who answers the customer on substance.

**Table 1. Customer, vendor, and LockSys responsibilities.**

| Subject | Owning party and role | Customer duty | LockSys support duty | Vendor duty |
|---|---|---|---|---|
| Locker hardware fault: door, latch, sensor, controller | ACT-03 Site Manager owns the site outcome; ACT-08 Maintenance Technician executes repair; ACT-10 Hardware Integrator owns device fault facts past technician scope | ACT-03 dispositions live assignments on the compartment and verifies return to service | ACT-12 records the fault case with compartment and device references, routes the work order, and carries status updates per SUP-INTAKE Section 5 | Manufacturer or integrator answers product fault facts per exact model, controller revision, and firmware version under Section 3 |
| Platform defect: assignment, credential platform record, custody record, audit record | LockSys Tier 2 engineering; Incident Commander declares, Operations Lead owns the severity decision per OPS-INCIDENT Table 4 | ACT-02 receives tenant-scoped updates in scope | ACT-12 triages and escalates per SUP-INTAKE Sections 3 and 4; Tier 2 owns the fix record and retest evidence per QA-GATES Section 6 | Zero vendor duty applies to a platform defect with zero vendor product input |
| Tenant configuration: users, branding, tenant settings, compartment policy inside one tenant | ACT-02 Tenant Admin inside one tenant; ACT-03 for site scope | ACT-02 approves and owns each tenant configuration change | ACT-12 guides the requester on the surface path and records the case at reference level. Zero tenant configuration change runs on a support case record | Zero vendor duty applies |
| Holder credential loss and access recovery | Issuer role for the credential; ACT-03 approval where the assignment stays live | Holder reports loss through the desk or site channel; ACT-03 handles site verification | ACT-12 handles the case inside the base grant and routes revocation, lockout, and replacement records per SEC-IR Section 4 | Zero vendor duty applies to platform credential records. A device-side credential method fault routes per the hardware fault row |
| Billing question, refund, and subscription state | Finance owner role: ACT-09 Finance Manager for tenant finance records, with A17-commercial-billing-analyst on commercial terms | ACT-02 or ACT-09 owns the tenant finance request | ACT-12 records the question with invoice or payment references and routes substance to the finance owner. The base grant holds zero refund approval and zero billing change | Payment provider answers provider-side settlement facts at name level under the INT-01 row |
| Audit export and evidence review | ACT-11 Security Auditor owns audit review and export with zero modification rights | ACT-11 or ACT-02 requests the export through the auditor path | ACT-12 guides the requester to the auditor path and records the request reference. Zero custody content enters the case record | Zero vendor duty applies |
| Payment provider outage, INT-01, Stripe named at name level | Provider owns the provider service; LockSys owns the platform fallback and the tenant communication | ACT-02 and ACT-09 receive tenant-scoped updates with the pending settlement state in plain words | Tier 2 runs degrade-to-readonly handling with pending markers per OPS-INCIDENT Section 7 and records provider replies | Stripe answers provider incident facts through the contract notice channel. Contract values read Unknown pending the contract pack |
| Email and SMS delivery outage, INT-02 and INT-03, SendGrid and Twilio named at name level | Provider owns the provider service; LockSys owns the dispatch queue and the tenant communication | ACT-02 receives updates naming the queued notification class | Tier 2 holds queue-and-retry fallback per OPS-INCIDENT Section 7 and records dispatch outcomes at closure | SendGrid and Twilio answer provider delivery facts through the contract notice channel. Contract values read Unknown pending contract packs |
| Hardware vendor service outage, INT-05, enrolment and firmware duties | Vendor owns the vendor service per model; LockSys owns enrolment and firmware job records | ACT-03 receives site updates where enrolment or firmware work pauses | Tier 2 queues enrolment and firmware duties per OPS-INCIDENT Section 7. Steady-state door traffic holds zero dependency on the vendor service where the device profile supports the direct path | Manufacturer or integrator answers per model and firmware under Section 3 |
| Emergency opening at a compartment | Named authorizer and second person under HW-SAFETY Section 2; ACT-03 owns the post-opening inspection; Information Security Lead function owns post-action review | ACT-03 and ACT-07 record inspection and custody entries after the opening | ACT-12 records the case and alerts the site path. Support staff issue zero emergency opening instruction inside the support process per OPS-INCIDENT Table 5 | Zero vendor duty applies at opening time. A mechanical bypass opening enters tamper handling per HW-SAFETY Section 2.2 |

A subject that touches two rows carries both owner records. A hardware fault with a platform defect signal joins the ACT-10 device fault record and the Tier 2 defect record. A provider outage with a custody effect joins the provider row and the SUP-INTAKE custody communication row for the declared SEV value.

## 3. Evidence bar for vendor cases

Writers take the evidence bar from GOV-CONSULT Section 1 and apply the bar to each vendor case. Section 3.1 restates the bar in short form. GOV-CONSULT owns the full text.

### 3.1 Eight fields per vendor claim

Each vendor claim in a case record carries eight fields:

1. Manufacturer legal name and model name.
2. Controller revision.
3. Firmware version and protocol version, plus SDK or API version where the vendor ships an SDK.
4. Document title, version number, and publication date, with the issuing organisation named.
5. Each tested function, listed one row per function.
6. Test record per function: test environment, unit or controller identifier, date, tester name or role, and result.
7. Manufacturer support lifecycle statement: support end date, firmware update policy, and end-of-life notice terms.
8. Evidence path: a repository path or contract file reference a reader can open.

A10-iot-hardware-architect applies the bar to each hardware claim and rules per exact model and firmware version under decision row DEC-RACI-07 in OPS-INCIDENT Table 8. A claim with one missing field stays Unknown and the missing field stands beside the claim in the case record. A pack for one model and firmware version proves zero capability for a sister model or sister version, per SEC-IR Table 4 hardware vendor evidence row.

### 3.2 Weight rules and contract pack

Marketing material carries zero weight in a vendor ruling. Brochures, web copy, sales decks, and verbal assurance stay in the case file as context with zero compatibility or security weight, per GOV-CONSULT Section 1. A10 accepts a function claim from a dated manufacturer document with a version number, or from a LockSys or accredited-lab test record tied to an exact model and firmware version.

Each provider engagement produces a contract pack per GOV-CONSULT Section 3 and SEC-IR Table 4: signed agreement, data processing agreement, subprocessor list with change-notice terms, security attestations with title and version and date, export and return terms, and support lifecycle statements. A17-commercial-billing-analyst owns commercial terms, A13-privacy-compliance-specialist reviews privacy and legal clearance, and A10-iot-hardware-architect owns hardware rulings. A vendor case for a provider with zero contract pack records handling as Proposed with the missing pack fields named beside the claim.

## 4. Support access boundaries for ACT-12

Writers take the ACT-12 boundary from APP-SECUI Section 9 and SEC-IR Table 5. This section restates the boundary for support operations. APP-SECUI owns the screen duties.

### 4.1 Base grant

ACT-12 Support Agent holds rental lookup, parcel oversight, and dashboard read scopes in the base grant. The base grant holds zero approval right over a refund, zero billing change right, and zero evidence custody detail right, per APP-SECUI Section 9 and SEC-IR Table 8 ACT-12 row. A case inside the base grant needs zero elevation record. A case past the base grant stops at the boundary line and enters the elevation path in Section 4.2 or routes to the owning role in Table 1.

### 4.2 Governed elevation

Elevation follows a dated grant record. Table 2 states the duties.

**Table 2. ACT-12 elevation duties (pointer to APP-SECUI Section 9).**

| Element | Duty |
|---|---|
| Request | The support agent names the case, the target record, the requested scope, and a reason in text. The screen shows the zero default rights of ACT-12 beside the request |
| Approval | The approver identity and approval time enter the grant record. The screen blocks self-approval. Approver list values per tenant read Unknown pending the A12 ruling in APP-SECUI Section 12 |
| Scope | The grant carries a narrow scope for one record class inside one tenant. Elevation expands zero tenant scope and expands zero standing role rights past the grant record |
| Time box | Grant start, grant expiry, and a countdown appear in text. Duration values read Unknown. Expiry returns the surface to the base grant at the next gateway check |
| Step-up | The surface completes an MFA step-up for the elevated scope per APP-SECUI Section 2 |
| Audit | Each request, approval, use, and expiry writes an audit record with actor, tenant, endpoint, and trace identifier. Evidence detail stays closed to ACT-12 past an elevation grant request |

A platform grant record names a person, an ACT anchor, a tenant or site scope, an approver, and dates, per the persona and role catalog grant rule in STK-REG Section 3. A delivery role confers zero platform authorization and a platform grant confers zero delivery authority.

## 5. Door-opening rule

Writers state one rule for support operations. Support staff open zero door outside the emergency procedure in HW-SAFETY Section 2. Each support action at a door runs as routing, recording, or status communication. Table 3 states the boundary per actor.

**Table 3. Door actions at the support boundary.**

| Action | Actor at the door | Support role |
|---|---|---|
| Normal holder deposit, pickup, rental, and custody step | ACT-04 holder or ACT-05 courier inside a live assignment and a valid credential | ACT-12 answers guide and case questions. Zero door command issues from a support case record |
| Maintenance test cycle and repair | ACT-08 Maintenance Technician under a personal credential bound to the work order, with ACT-03 return-to-service verification | ACT-12 routes the fault case to the work order path per SUP-MODEL SVC-04 |
| Emergency opening | Named authorizer with a personal credential and a second authorized person under the Proposed dual-control default in HW-SAFETY Section 2, with reason recorded before actuation | ACT-12 records the case, alerts the site path, and carries the inspection reference. Support staff issue zero opening instruction |
| Tamper or forced-open response | ACT-03 owns the site outcome; ACT-10 owns device fault facts | ACT-12 preserves case evidence per SUP-INTAKE Section 6 and receives the inspection record |

Writers record the dual-control status in full. HW-SAFETY Section 2.2 marks dual control Contradictory between the unconditional position and the per-tenant variation position, with the Information Security Lead function as ruling owner. Writers propose the reconciled default from SEC-027 in SEC-CAT terms through HW-SAFETY: dual control applies unless a recorded tenant policy with compensating audit states otherwise. One person completes zero emergency opening alone under the Proposed default. An emergency command carries zero bypass of expiry, deduplication, or evidence duties.

A compartment with a mechanical bypass that opens outside the platform command path enters tamper handling per HW-SAFETY Section 2.2. ACT-03 records the post-opening inspection and the platform record reconciles the opening through sensor reports or the inspection record. Support staff record the case and route the inspection reference. Support staff give zero instruction on mechanical bypass use.

## 6. Commercial and contract boundaries

A17-commercial-billing-analyst owns commercial terms for each vendor engagement: pricing basis, fee schedule, service levels, and billing events per GOV-CONSULT Section 3. Values read Unknown pending contract packs. Pricing, entitlement, metering, and invoicing substance sits in the Phase 14 commercial sibling documents in words: pricing and entitlements, usage metering and billing lifecycle, and the payment provider boundary. Each commercial value holds Proposed status until a sponsor decision record lands, per Phase 14 activity 1.

A support case at the commercial boundary records references at reference level. Invoice substance answers route to the finance owner role in Table 1. Payment provider facts route to the INT-01 row in Table 1. A support agent states zero price, zero fee, and zero refund outcome in a case record. SEC-IR Section 6 states the subprocessor change handling duty: A17 reviews each change notice and A13 re-reviews the data processing agreement delta.

## 7. Open decisions

**Table 4. Open decisions.**

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Provider contract packs, notice channels, and notice periods per provider | A17-commercial-billing-analyst with A13-privacy-compliance-specialist review | Table 1 provider rows hold in shape. Per-contract periods wait for packs. |
| 2 | Hardware evidence packs per model, controller revision, and firmware version | A10-iot-hardware-architect | Section 3 vendor claims hold as Unknown beside missing fields until packs land. |
| 3 | ACT-12 elevation approver list per tenant and grant duration values | A12-security-architect, per APP-SECUI Section 12 | Table 2 duties hold. Duration tests wait for values. |
| 4 | Emergency dual-control ruling and authorized-person list per tenant | Information Security Lead function (A12) | Section 5 Proposed default holds. The ruling record owns the final rule. |
| 5 | Commercial values per plan, meter, and provider contract | Sponsor, with A17-commercial-billing-analyst input | Section 6 boundaries hold. Values wait for decision records and contract packs. |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 8. Evidence and status note

Writers mark each rule in this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Vendor case evidence: none. Product implementation evidence in the tracked repository: none.

Writers trace Section 2 to STK-REG STK-16, STK-25, STK-45, and STK-56, OPS-INCIDENT Sections 2, 3, and 7, SEC-IR Sections 4, 6, and 8, and HW-SAFETY Section 2. Writers trace Section 3 to GOV-CONSULT Sections 1 and 3 and SEC-IR Table 4. Writers trace Section 4 to APP-SECUI Section 9, SEC-IR Table 5, and SEC-015. Writers trace Section 5 to HW-SAFETY Sections 2, 2.1, and 2.2, SEC-027, and OPS-INCIDENT Table 5. Writers trace Section 6 to GOV-CONSULT Section 3 and SEC-IR Section 6.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A17-commercial-billing-analyst | Initial Phase 14 draft (SUP-BOUNDARY): customer, vendor, and LockSys responsibility split with Stripe and mail providers named at name level, GOV-CONSULT eight-field evidence bar per exact model and firmware, ACT-12 base grant and governed elevation by pointer to APP-SECUI, and the rule against door opening outside the HW-SAFETY emergency procedure | Pending A15, A12, and A0 review |
