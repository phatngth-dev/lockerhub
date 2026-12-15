---
id: SUP-MODEL
title: LockSys Support Model and Service Catalog (SUP-MODEL)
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

# LockSys Support Model and Service Catalog (SUP-MODEL)

Owner: A17-commercial-billing-analyst. Reviewers: A15-performance-sre-engineer, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. The tracked repository holds zero operating support service at the baseline commit in the front matter. Writers claim zero handled case, zero staffed rota, and zero measured response time in this document.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 14 writers produce sibling commercial documents and role-based user guides in the same run, covering pricing and entitlements, usage metering and billing lifecycle, the payment provider boundary, and the platform admin, tenant admin, site manager, operator and courier, end user, maintenance technician, hardware integrator, API and CLI developer, security auditor, and support agent guides. Writers reference sibling Phase 14 documents by title in words and link the [incident, problem, and change management document](../15-platform-operations/incident-problem-and-change-management.md) (OPS-INCIDENT) in this folder set as the linked operations companion. Link checks on sibling Phase 14 files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A17 writes this document for Phase 14 activity 2: support tiers, the service catalog, service hours and response duties, and support channels. The [incident intake and escalation document](incident-intake-and-escalation.md) (SUP-INTAKE) owns intake fields, triage, escalation steps, and customer communication duties. The [customer and vendor support boundaries document](customer-and-vendor-support-boundaries.md) (SUP-BOUNDARY) owns the customer, vendor, and LockSys responsibility split, the vendor evidence bar, ACT-12 access boundaries, and the door-opening rule. This document owns the tier model, the catalog rows, and the Unknown values register in Section 5.

Scope in: four support tiers in Section 2, the service catalog SVC-01 to SVC-12 in Section 3, channels in Section 4, and hours and response duties in Section 5. Scope out: ticket field detail beyond the catalog record pointer in Section 3, severity criteria text beyond the tier pointer in Section 2, pricing and entitlement values, contract terms, and runbook steps. SUP-INTAKE owns the intake and escalation record. OPS-INCIDENT owns incident declaration, command roles, problem records, and change records. The commercial sibling documents in words own plan and billing values.

Writers take the runtime actor anchors ACT-01 to ACT-12 from the [stakeholder register](../01-product/stakeholder-register.md) (STK-REG) support rows STK-45 and STK-47 to STK-56, with ACT-12 Support Agent and the Support and Service Desk Lead at STK-45 as the intake owners. Writers take incident roles, severity declaration, communication duties, and vendor coordination duties from OPS-INCIDENT Sections 2, 3, and 7. Writers take defect severity criteria from the [quality gates and release criteria document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Section 5. Writers take security tiers, containment duties, and evidence preservation from the [incident response and security operations document](../12-security/incident-response-and-security-operations.md) (SEC-IR). Writers take provider names and contract values from the [consultant and vendor engagement plan](../00-governance/consultant-and-vendor-engagement-plan.md) (GOV-CONSULT) Sections 1 and 3, carried in full in SUP-BOUNDARY. Writers mark each rule in this document Proposed. Writers hold each clock, hour, cadence, channel address, and roster person name at Unknown in Section 5.

## 2. Support tiers

Table 1 states the four tiers. A case enters at Tier 0 or Tier 1 and moves up a tier on a recorded trigger. A tier move writes a case record line with actor role, time in UTC, prior tier, new tier, and the observed outcome or missing capability that caused the move. A tier move grants zero new platform permission to an actor. Permission change runs under a grant record per SUP-BOUNDARY Section 4.

**Table 1. Support tiers and scope per tier.**

| Tier | Entry point and actors | Scope in this tier | Scope out of this tier | Exit trigger to the next tier |
|---|---|---|---|---|
| Tier 0, self-service | Role-based user guides in the Phase 14 user guide set, in words: platform admin guide, tenant admin guide, site manager guide, operator and courier guide, end user guide, maintenance technician guide, hardware integrator guide, API and CLI developer guide, security auditor guide, support agent guide. In-product state text on each surface. Actors ACT-01 to ACT-12 and ASTAKE-INT-01 inside the surface grant each actor holds. | Task answers with zero case record: locker use steps, credential presentation steps, site routine steps, configuration screens inside the actor grant, fault state meaning in product wording. | Tenant data change, credential recovery action, billing change, door command, and audit export action. Each action needs a Tier 1 case or the owning actor grant on the surface. | The guide path fails, the observed outcome falls outside the guide scope, or the actor asks a person. The actor opens a Tier 1 case under SUP-INTAKE. |
| Tier 1, service desk | ACT-12 Support Agent with the Support Lead function. The desk receives cases on the channels in Section 4. STK-45 names incident intake and escalation to site and technician roles as the desk lead duty. | Case intake and recording, custody-first triage proposal per SUP-INTAKE, holder case handling inside the ACT-12 base grant, routing to ACT-03, ACT-08, ACT-10, and Tier 2, tenant-scoped status updates from Incident Commander drafts per OPS-INCIDENT Section 3.2, and catalog services SVC-01 to SVC-12 at desk scope. | Refund approval, billing change, evidence custody detail, and door opening sit outside the base grant. SEC-IR Table 5 and SUP-BOUNDARY Section 4 state the boundary. | A platform defect signal, a SEV-1 or SEV-2 proposal, a security signal, a device fault past site repair scope, or a provider outage signal. The desk escalates per SUP-INTAKE Section 4. |
| Tier 2, engineering and incident command | Duty engineer function, Incident Commander as Responsible, Operations Lead as Accountable per decision row DEC-RACI-11 in OPS-INCIDENT Table 4. Consulted roles per outcome class: A12-security-architect, A10-iot-hardware-architect, A13-privacy-compliance-specialist, QA Lead with A14-qa-verification-engineer. | Incident declaration with a SEV-1 to SEV-4 assignment per QA-GATES Section 5, containment coordination with the SEC-IR security disposition, problem records, emergency and normal change records per OPS-INCIDENT Section 6, and platform defect fixes with retest evidence. | Vendor product repair and provider service operation. Tier 2 owns the platform record and the vendor case record and transfers vendor-side work per SUP-BOUNDARY. | A vendor product fault, a provider outage, or a contract notice duty. The Incident Commander opens the vendor coordination record per OPS-INCIDENT Section 7. |
| Tier 3, vendor and manufacturer | Named providers at name level and locker manufacturers and controller integrators per exact model, controller revision, and firmware version under a contract pack. A17-commercial-billing-analyst owns commercial terms, A13-privacy-compliance-specialist reviews privacy and legal clearance, and A10-iot-hardware-architect owns hardware rulings per SEC-IR Section 6. | Provider-side service operation, manufacturer product faults, firmware and enrolment duties per INT-05, and provider incident handling under the contract notice channel. | Platform records, tenant configuration, and custody decisions. Each vendor reply enters the LockSys case record with provider reference, stated scope, and receipt time per OPS-INCIDENT Section 7. | A vendor reply with a platform reconciliation duty, a repeat pattern, or a missing evidence field. Tier 2 returns the case to the incident or problem record with the missing field named. |

Writers state three tier rules.

1. **Custody outcomes move first.** A case with a custody-affecting observed outcome, such as an item in a compartment with a tamper, jam, or lost credential signal, enters the Tier 1 queue ahead of cases with a wording, billing question, or guide outcome at the same proposed severity. SUP-INTAKE Section 3 states the queue rule.
2. **Tier names assign zero severity.** Tier 0 to Tier 3 name the handling team. SEV-1 to SEV-4 name the observed outcome class per QA-GATES Section 5. Writers record each value in the case record in the field SUP-INTAKE specifies.
3. **A guide pointer closes zero case.** A Tier 1 case closes on a recorded resolution, a routed work order, an incident record link, or a vendor record link. A pointer to a Tier 0 guide sits beside the closure line as the resolution source.

## 3. Service catalog

Table 2 states the catalog. Each row names the requester, the entry tier, the owner role at desk scope, the record the service creates, and the boundary pointer. A request outside the twelve rows enters as SVC-01 intake and the desk records the service as Unknown with a catalog amendment proposal to A17. SUP-INTAKE Section 2 states the intake fields each row uses.

**Table 2. Service catalog SVC-01 to SVC-12.**

| ID | Service | Requester | Owner role at entry | Record created | Boundary pointer |
|---|---|---|---|---|---|
| SVC-01 | Intake and case recording | ACT-01 to ACT-12, ASTAKE-INT-01, site staff, providers | ACT-12 Support Agent | Case record per SUP-INTAKE Table 1 | SUP-INTAKE Section 2 |
| SVC-02 | Access recovery guidance | ACT-04 holder, ACT-05 courier, ACT-02 tenant admin | ACT-12 within the base grant; ACT-03 approves replacement where the assignment stays live | Case record with credential reference and zero credential value; revocation or issue record reference where an action runs | SUP-BOUNDARY Section 4; SEC-IR Section 4 holder credential row |
| SVC-03 | Billing question | ACT-02 tenant admin, ACT-09 finance manager, ACT-04 holder | ACT-12 records and routes; finance owner role answers the billing substance | Case record with invoice or payment reference at reference level | SUP-BOUNDARY Table 1 billing row; ACT-12 holds zero refund approval and zero billing change in the base grant |
| SVC-04 | Device fault report | ACT-03 site manager, ACT-05 courier, ACT-12 | ACT-03 owns the site outcome; ACT-08 executes repair; ACT-10 owns device fault facts past technician scope | Case record linked to a work order and device reports | SUP-BOUNDARY Table 1 hardware row |
| SVC-05 | Audit export help | ACT-11 security auditor, ACT-02 tenant admin, ACT-07 custodian role | ACT-11 owns audit review and export; ACT-12 guides the requester to the auditor path | Case record with export request reference; zero custody content in the case record | SUP-BOUNDARY Table 1 audit row; SEC-IR Section 8 ACT-11 row |
| SVC-06 | Tenant configuration question | ACT-02 tenant admin, ACT-03 site manager | ACT-02 owns tenant settings inside one tenant; ACT-12 guides and records | Case record with tenant scope and configuration reference at reference level | SUP-BOUNDARY Table 1 tenant configuration row |
| SVC-07 | Site exception routing | ACT-03, ACT-08, security staff at site, holder | ACT-03 owns the site outcome for tamper, jam, door-left-open, and power-loss cases | Case record linked to inspection and alert records | OPS-INCIDENT Section 2.1 site report row; SUP-INTAKE Section 2 |
| SVC-08 | Notification delivery question | ACT-02, ACT-04, ACT-05 | ACT-12 records dispatch outcome references; the platform queue runs the fallback | Case record with dispatch record reference per INT-02 and INT-03 at name level | SUP-BOUNDARY Table 1 provider row; OPS-INCIDENT Section 7 |
| SVC-09 | Payment settlement question | ACT-02, ACT-09, ACT-04 | ACT-12 records the payment reference; the finance owner role answers settlement substance | Case record with payment reference at reference level and provider event reference where one exists | SUP-BOUNDARY Table 1 provider and billing rows; INT-01 named at name level |
| SVC-10 | Incident status communication | Affected tenant, site, holder | Support Lead sends tenant-scoped updates from Incident Commander drafts | Communication log lines per OPS-INCIDENT Section 3.2 | SUP-INTAKE Section 5 |
| SVC-11 | Vendor case preparation | Tier 2 duty engineer, ACT-10, ACT-03 | Incident Commander opens the vendor record; A10 owns hardware evidence per exact model and firmware | Vendor coordination record with evidence pack references | SUP-BOUNDARY Section 3; GOV-CONSULT Section 1 |
| SVC-12 | Emergency access routing | ACT-03, ACT-07, ACT-12, holder at site | ACT-03 and the named authorizer under the emergency procedure; ACT-12 records and routes | Case record linked to the emergency record and inspection record | SUP-BOUNDARY Section 5; OPS-INCIDENT Table 5 site row |

Writers state two catalog rules. First, a catalog row grants zero platform permission. Each service runs inside the actor grant the requester and the owner role hold on the surface, plus an ACT-12 elevation grant where SUP-BOUNDARY Section 4 applies. Second, each catalog row carries a Proposed status at issue. A sponsor decision in the canonical decision log moves a row to a stronger status with the decision entry identifier recorded beside the row.

## 4. Channels

Table 3 states the intake channels. Channel addresses, phone numbers, and mailbox names read Unknown pending the sponsor decision in Section 5. Writers invent zero address in this document.

**Table 3. Support channels.**

| Channel | Entry tier | Record created at entry | Address or contact value |
|---|---|---|---|
| Self-service guides and in-product help text | Tier 0 | Zero case record for a guide answer; a case record where the reader opens a case from the guide | Guide set location reads Unknown pending the Phase 14 user guide publication record |
| Support case in the web office | Tier 1 | Case record per SUP-INTAKE Table 1 with channel value web office | Surface reference per SUP-INTAKE Section 2; contact address Unknown |
| Holder and courier report at kiosk or field surface | Tier 1 | Case record with site, compartment, and command references where the surface holds each reference | Surface reference per SUP-INTAKE Section 2; contact address Unknown |
| Site report from ACT-03 or ACT-08 | Tier 1 | Case record linked to inspection, alert, or work order records | Roster contact values Unknown pending Section 5 item 5 |
| Provider notice through the contract notice channel | Tier 3 entry, Tier 2 record | Vendor coordination record per OPS-INCIDENT Section 7 | Channel and notice period Unknown per contract pending contract packs |
| Internal escalation from Tier 1 to Tier 2 | Tier 2 | Escalation line in the case record and an incident record at declaration | Duty roster values Unknown pending Section 5 item 5 |

A desk agent records the channel value on each case. A case with a missing channel value records the value as Unknown and names the role who owns the channel lookup. A responder writes zero foreign tenant record content into a case record for a second tenant, per OPS-INCIDENT Section 2.1.

## 5. Hours and response duties

Table 4 states each hours and response value as Unknown. Writers set zero hour, zero clock, and zero cadence in this document. OPS-INCIDENT Section 9 items 1, 3, and 7 and QA-GATES UK-07 carry the same Unknown values with placeholder owners. A sponsor decision log entry replaces an Unknown row with values and keeps the Unknown row text in the change history of this document.

**Table 4. Hours and response duties register.**

| # | Duty or value | Value at issue | Owner role for the decision | Record source for the value |
|---|---|---|---|---|
| 1 | Tier 1 service desk hours per tenant scope | Unknown | Sponsor, with the Operations Lead and Support Lead function input | Canonical decision log entry |
| 2 | Tier 2 duty engineer coverage hours and rota person names | Unknown | Operations Lead; Sponsor records names in the canonical decision log | Roster record per OPS-INCIDENT Table 4 |
| 3 | Response clock values per SEV-1 to SEV-4 tier | Unknown, QA-GATES UK-07 | QA Lead with A14-qa-verification-engineer; Sponsor approves | Canonical decision log entry |
| 4 | Tenant update cadence values and notice lead times | Unknown | Operations Lead | Communication log next-update triggers per OPS-INCIDENT Section 3.2 |
| 5 | Channel addresses, phone numbers, mailbox names, and roster contact values | Unknown | Sponsor, with A17-commercial-billing-analyst input on contract channels | Published channel register record |
| 6 | Tier 3 vendor notice channels, notice periods, and escalation contacts per provider | Unknown per contract | A17-commercial-billing-analyst with A13-privacy-compliance-specialist review | Contract pack per GOV-CONSULT Section 3 and SEC-IR Section 6 |
| 7 | Maintenance window hours that affect support coverage announcements | Unknown | Operations Lead with OPS-INCIDENT Table 8 accountable roles | Window record per OPS-INCIDENT Section 6.4 |

Until a value lands, each case record carries elapsed time from record timestamps and zero verdict on elapsed time. A weekly service report may count cases by tier, catalog row, and SEV value from case records. A count report carries Unknown beside each clock-based measure.

## 6. Staffing and training pointers

STK-45 names the Support and Service Desk Lead as the owner of incident intake and escalation to site and technician roles. STK-46 names the Training and Change Management Lead as the owner of operator, courier, and administrator training packs. Writers record person names for each role as Unknown at issue. The Sponsor records names in the canonical decision log. Role-based guide content for each tier sits in the Phase 14 user guide set in words, with the support agent guide as the Tier 1 desk guide. Training material development sits in the Phase 14 training sibling work in words. Each guide and training pack carries a Proposed status until a review record lands.

## 7. Open decisions

**Table 5. Open decisions.**

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Service desk hours, Tier 2 coverage hours, and roster person names | Sponsor with Operations Lead input | Table 4 items 1, 2, and 5 hold as Unknown. Case handling duties hold in shape. |
| 2 | Response clock values per SEV tier (QA-GATES UK-07) | QA Lead with A14-qa-verification-engineer; Sponsor approves | Section 2 tier duties hold. Elapsed-time verdicts wait for clock values. |
| 3 | Channel addresses and the published channel register | Sponsor with A17-commercial-billing-analyst input | Table 3 channel duties hold. Contact values wait for the register record. |
| 4 | Catalog row status per SVC row and catalog amendment process | A17-commercial-billing-analyst; Sponsor approves | Table 2 rows hold as Proposed. Amendment proposals wait for a decision record. |
| 5 | Provider notice channels and periods per contract | A17-commercial-billing-analyst with A13-privacy-compliance-specialist review | Tier 3 entry holds in shape. Per-contract periods wait for contract packs. |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 8. Evidence and status note

Writers mark each rule in this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Case handling evidence: none. Product implementation evidence in the tracked repository: none.

Writers trace Section 2 to STK-REG STK-45, OPS-INCIDENT Table 4, and SEC-IR Table 5. Writers trace Section 3 to SUP-INTAKE Table 1, OPS-INCIDENT Sections 2.1 and 7, SEC-IR Sections 4, 6, and 8, and SUP-BOUNDARY Table 1. Writers trace Section 4 to OPS-INCIDENT Sections 2.1, 3.2, and 7. Writers trace Section 5 to QA-GATES UK-07, OPS-INCIDENT Section 9 items 1, 3, and 7, and GOV-CONSULT Section 3. Writers trace Section 6 to STK-REG STK-45 and STK-46.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A17-commercial-billing-analyst | Initial Phase 14 draft (SUP-MODEL): four support tiers with scope per tier and a Tier 0 guide pointer, service catalog SVC-01 to SVC-12, support channels with address values Unknown, and hours and response duties held at Unknown pending sponsor decisions | Pending A15, A12, and A0 review |
