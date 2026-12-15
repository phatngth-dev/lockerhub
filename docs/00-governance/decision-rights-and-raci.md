---
id: GOV-RACI
title: Decision Rights and RACI
status: draft
owner: A4-requirements-engineer
reviewers:
  - A6-domain-module-architect
  - A13-privacy-compliance-specialist
  - A10-iot-hardware-architect
source_baseline:
  repository_commit: "d80e65d6ac7bef056799ab0d3c3b725b72fb624f"
  constitution: "ideals/ReSys.AnyLock/bmad-output/project-context.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Decision Rights and RACI

Status: Proposed. The Requirements Engineer (A4) owns this document. The Domain Architect (A6), the Privacy and Compliance Specialist (A13), and the IoT and Hardware Architect (A10) review this document. This document assigns decision authority by role for LockSys delivery work. The document names roles. The document records persons as Unknown. A row in this document creates no approval. The canonical decision log records approvals with a named maker and a date. See the [canonical decision log](../05-projects/locksys/00-governance/decision-log.md). The [project charter](../05-projects/locksys/00-governance/project-charter.md) records the source stakeholder table. The [Phase 00 handoff](../../_handoffs/PHASE-00-handoff.md) Sections 6 and 7 record decision requests DEC-P00-01 to DEC-P00-03, contradictions C-06, C-07, and C-13, and risks R-P00-02, R-P00-03, and R-P00-07. Full source paths and freeze details sit in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite contradictions C-06, C-07, and C-13 by ID in words in this document.

This document covers delivery decisions. Delivery decisions include scope, architecture, access policy, data protection, hardware compatibility, release, incident response, standards applicability, and documentation acceptance. Runtime authorization decisions inside the LockSys application form a separate authority set. Section 2 draws the boundary between the two sets.

## 1. Purpose and scope

The Requirements Engineer (A4) wrote this document for Phase 01. The document satisfies the Phase 01 activity for a RACI and decision-rights matrix covering scope, business rules, access policy, data protection, hardware compatibility, emergency access, release approval, and incident response. The Phase 01 prompt also requires governance forums and approval gates. Section 4 defines the escalation ladder and the forums at each level.

The charter stakeholder table assigns scope and priority to the Product Owner, architecture and stack to the System Architect, quality gates and release readiness to the QA Lead, regulatory requirements to the Compliance Officer, and infrastructure to the DevOps Engineer. This document extends the charter table across thirteen decision classes. The Compliance Officer function sits with the Privacy and Compliance Specialist (A13) in this matrix. The charter requires a record with a name and a date for approval. Persons stay Unknown in this matrix. The Sponsor records names in the canonical decision log before any row moves from Proposed to Approved. The [decision log pointer](decision-log.md) in this folder records decision requests DEC-P00-01 to DEC-P00-03 and points to the canonical log as the record of decisions.

## 2. Decision-rights principles

The matrix in Section 3 follows five principles. Each principle states a rule for delivery work.

1. **Exactly one Accountable per decision class.** The Accountable role approves the decision and owns the outcome. Consulted roles advise the Accountable role. Informed roles receive the record after the decision. Two roles share no Accountable cell. The charter assigns each decision class to a single deciding role, and this matrix preserves the assignment.
2. **Responsible does the work.** The Responsible role prepares options, evidence, and drafts. The Responsible role brings the decision pack to the Accountable role. The Responsible role records the outcome in working notes and hands the record to the Accountable role for approval.
3. **Consulted and Informed name roles.** The Accountable role consults each Consulted role before the decision. The Accountable role informs each Informed role after the decision. Role names fill both columns. Personal names stay Unknown until the Sponsor records names in the canonical decision log.
4. **Approval evidence lands in the canonical decision log.** The Accountable role records the decision, the rationale, the maker, the date, and any superseded entry in the canonical decision log. Writers append entries to the canonical log. Writers never rewrite past entries. A chat message, a meeting note, and a draft document create no approval evidence.
5. **Runtime authorization roles never inherit delivery approval rights.** Runtime roles include Tenant Administrator, Site Manager, Operator, Courier, Technician, Security Staff user, Recipient, and Auditor as application users. Runtime roles hold permissions inside the LockSys application per tenant policy. Runtime roles hold zero delivery approval rights in this matrix. The matrix lists runtime roles in Consulted or Informed columns for serviceability input and operational notice. The matrix assigns Accountable and Responsible cells to delivery roles in every row. A tenant policy grant grants no delivery authority. A delivery approval grants no runtime permission.

The Domain Architect (A6) reviewed the domain model, business rules, and access rows. The Privacy and Compliance Specialist (A13) reviewed the access policy, data protection, emergency access, and standards rows. The IoT and Hardware Architect (A10) reviewed the hardware compatibility, deployment, and runtime rows. Reviewers file findings. Reviewers hold no edit rights over this file in this run, per the one-writer rule.

## 3. RACI matrix

The matrix lists thirteen decision classes. Each row names one Accountable role, one Responsible role, Consulted roles, Informed roles, an evidence artifact, and a status. Every row carries status Proposed. The Sponsor and the Product Owner resolve DEC-P00-01 and DEC-P00-03 through the canonical decision log. Contradictions C-06, C-07, and C-13 stay open until the accountable roles record decisions that close the entries. See the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md) for the preserved positions.

| ID | Decision | Accountable (role) | Responsible (role) | Consulted (roles) | Informed (roles) | Evidence artifact | Status |
|---|---|---|---|---|---|---|---|
| DEC-RACI-01 | Product scope and v1 channel set (DEC-P00-01, contradiction C-07) | Product Owner | Requirements Engineer (A4) | Product Analyst (A3), Domain Architect (A6), Privacy and Compliance Specialist (A13), IoT and Hardware Architect (A10), UX Researcher, Legal Counsel | Executive Sponsor, Steering Committee, System Architect, QA Lead | Canonical decision log entry for DEC-P00-01 | Proposed |
| DEC-RACI-02 | Deployment mode (contradiction C-06, part of DEC-P00-03) | Executive Sponsor | System Architect | Domain Architect (A6), Privacy and Compliance Specialist (A13), IoT and Hardware Architect (A10), Operations Lead, Legal Counsel, QA Lead | Product Owner, Steering Committee, Finance Lead | ADR recorded in canonical decision log | Proposed |
| DEC-RACI-03 | Runtime version and support lifecycle (.NET 8 end of support 2026-11-10, contradiction C-13, part of DEC-P00-03) | System Architect | Enterprise Architect (A5) | Domain Architect (A6), Privacy and Compliance Specialist (A13), IoT and Hardware Architect (A10), QA Lead, Operations Lead | Executive Sponsor, Product Owner, Steering Committee | ADR recorded in canonical decision log | Proposed |
| DEC-RACI-04 | Business rules and domain model | Product Owner | Domain Architect (A6) | Requirements Engineer (A4), Product Analyst (A3), IoT and Hardware Architect (A10), Privacy and Compliance Specialist (A13), QA Lead | System Architect, Steering Committee, Delivery Team Leads | ADR plus domain model record | Proposed |
| DEC-RACI-05 | Access policy and credential rules | Compliance Officer (A13 Privacy and Compliance Specialist) | Security Architect | Domain Architect (A6), IoT and Hardware Architect (A10), Requirements Engineer (A4), Legal Counsel, QA Lead | Product Owner, System Architect, Steering Committee | ADR plus access policy record | Proposed |
| DEC-RACI-06 | Data protection and retention | Privacy and Compliance Specialist (A13) | Requirements Engineer (A4) | Domain Architect (A6), IoT and Hardware Architect (A10), Legal Counsel, Information Security Lead, QA Lead | Product Owner, Executive Sponsor, Steering Committee | Retention schedule recorded in canonical decision log | Proposed |
| DEC-RACI-07 | Hardware compatibility per model and firmware version | IoT and Hardware Architect (A10) | Hardware Integration Engineer | Domain Architect (A6), Requirements Engineer (A4), Privacy and Compliance Specialist (A13), QA Lead, Field Service Technician (runtime role) | Product Owner, System Architect, Operations Lead, Site Manager (runtime role) | Compatibility record per exact model, document, and firmware version | Proposed |
| DEC-RACI-08 | Emergency access and break-glass procedure | Information Security Lead | Operations Lead | Privacy and Compliance Specialist (A13), Domain Architect (A6), IoT and Hardware Architect (A10), Legal Counsel, QA Lead, Service Desk Lead | Product Owner, Executive Sponsor, Steering Committee | Break-glass procedure record in canonical decision log | Proposed |
| DEC-RACI-09 | Pricing and billing rules | Finance Lead | Product Analyst (A3) | Requirements Engineer (A4), Domain Architect (A6), Privacy and Compliance Specialist (A13), Legal Counsel, Customer Success Lead | Product Owner, Executive Sponsor, Steering Committee, Support Lead | Pricing decision recorded in canonical decision log | Proposed |
| DEC-RACI-10 | Release approval | QA Lead | Release Manager | Product Owner, System Architect, Privacy and Compliance Specialist (A13), IoT and Hardware Architect (A10), Operations Lead, Information Security Lead | Executive Sponsor, Steering Committee, Support Lead, Customer Success Lead | Release record with gate evidence | Proposed |
| DEC-RACI-11 | Incident response plan and severity decisions | Operations Lead | Incident Commander | System Architect, Privacy and Compliance Specialist (A13), IoT and Hardware Architect (A10), QA Lead, Support Lead, Legal Counsel | Product Owner, Executive Sponsor, Steering Committee | Incident response plan in canonical decision log | Proposed |
| DEC-RACI-12 | Standards applicability | Legal Counsel | Privacy and Compliance Specialist (A13) | Standards Researcher (A2), Requirements Engineer (A4), Domain Architect (A6), IoT and Hardware Architect (A10), System Architect, QA Lead | Product Owner, Executive Sponsor, Steering Committee | Applicability assessment recorded in canonical decision log | Proposed |
| DEC-RACI-13 | Documentation acceptance per phase | Documentation Architect (A0) | Technical Documentation Engineer (A18) | Document Owner named in each document front matter, Reviewers named in each document front matter, QA Lead | Steering Committee, Product Owner, Executive Sponsor | Gate results plus phase handoff record | Proposed |

### Notes on contested decisions

DEC-RACI-01 assigns the v1 channel set to the Product Owner. DEC-P00-01 requests the channel decision. Contradiction C-07 preserves the v1 native mobile exclusion against the current application request. Risk R-P00-02 records the cost of split channel scope across duplicate UX and requirements work. The Product Owner records the channel set in the canonical decision log. Phase 05 compares channel options with cost and accessibility evidence after the Product Owner records the set.

DEC-RACI-02 assigns deployment mode to the Executive Sponsor. Contradiction C-06 preserves the cloud-only position against the self-hosted design position. Risk R-P00-03 records rework across architecture and operations phases under contradictory hosting models. The Executive Sponsor funds the hosting commitment and records the mode in an ADR in the canonical decision log.

DEC-RACI-03 assigns runtime version to the System Architect. Contradiction C-13 records .NET 8 end of support on 2026-11-10 against the documented .NET 8 baseline. The Enterprise Architect (A5) drafts the runtime ADR. The ADR adopts a supported runtime version or records a funded support extension. Architecture, SRS, and operations documents update stack statements together after the ADR lands.

DEC-RACI-07 requires exact evidence per hardware claim. The Hardware Integration Engineer prepares a compatibility record per exact model, document, and firmware version. The IoT and Hardware Architect (A10) approves the record. Manufacturer documentation and field service input enter the record as consulted evidence. Consulted evidence grants no approval right. The vendor claim rule from Phase 01 forbids acceptance of a vendor claim absent an exact model, document, and version citation.

DEC-RACI-12 assigns standards applicability to Legal Counsel. Risk R-P00-07 records misstated compliance obligations from unverified standards candidates. The Privacy and Compliance Specialist (A13) prepares the applicability assessment with the Standards Researcher (A2). Legal Counsel approves applicability per framework, jurisdiction, data class, and responsible entity before any compliance claim enters a requirement.

## 4. Escalation ladder and deadlock rule

The Responsible role resolves open points with Consulted roles at working level. The Responsible role escalates the point to the specialist forum for the decision class when working level reaches no agreement. The Steering Committee hears the point at forum level when the specialist forum reaches no agreement or when scope, cost, or schedule crosses the forum mandate. The Executive Sponsor decides points that remain open after Steering Committee review. The Accountable role for the decision class records the outcome in the canonical decision log at the point of decision.

| Level | Forum | Actors | Output |
|---|---|---|---|
| 1. Working level | Working session for the decision class | Responsible role with Consulted roles | Options paper or draft ADR with open points named |
| 2. Specialist forum | Product steering working group, architecture review, security and privacy review, hardware and vendor review, or operational readiness review matching the decision class | Accountable role chairs the forum with Consulted roles | Recommendation to the Accountable role or escalation record to Level 3 |
| 3. Steering | Steering Committee review | Steering Committee with the Accountable role and the Responsible role | Recommendation within delegated authority or escalation record to Level 4 |
| 4. Sponsor | Executive Sponsor decision session | Executive Sponsor with the Accountable role | Decision recorded in the canonical decision log or deferral with a named review trigger |

**Deadlock rule.** The Responsible role files a DEC request in the canonical decision log when Level 2 and Level 3 reach no agreement. The Documentation Architect records Contradictory status for the decision class in the contradiction log. The Documentation Architect preserves both positions in full. Work under the contested decision class pauses until the Executive Sponsor records a decision or a deferral with a review trigger. Writers lift no contradiction by preference. Writers close a contradiction with a canonical decision log entry that names the superseded position.

The forums at Level 2 match the Phase 01 governance forums: product steering, architecture review, security and privacy review, hardware and vendor review, operational readiness, and release and change approval. DEC-RACI-10 uses the release and change approval forum for release records. DEC-RACI-11 uses the operational readiness review for the incident response plan. DEC-RACI-07 uses the hardware and vendor review for compatibility records. DEC-RACI-05, DEC-RACI-06, and DEC-RACI-08 use the security and privacy review. DEC-RACI-02, DEC-RACI-03, and DEC-RACI-04 use the architecture review. DEC-RACI-01 and DEC-RACI-09 use product steering.

## 5. Acceptance mapping

Phase 01 acceptance criteria require an accountable approver for major decisions, an engagement method for important stakeholder groups, explicit vendor and consultant expertise, separation of delivery roles from runtime roles, and a decision owner for the application scope conflict. The table maps each criterion to matrix rows and principles.

| Phase 01 acceptance criterion | Satisfying rows and principles |
|---|---|
| All major decisions have an accountable approver | DEC-RACI-01 to DEC-RACI-13 each name one Accountable role. Principle 1 requires one Accountable per decision class. DEC-RACI-01 covers scope. DEC-RACI-02 and DEC-RACI-03 cover deployment and runtime. DEC-RACI-04 covers business rules. DEC-RACI-05 covers access policy. DEC-RACI-06 covers data protection. DEC-RACI-07 covers hardware compatibility. DEC-RACI-08 covers emergency access. DEC-RACI-09 covers pricing. DEC-RACI-10 covers release. DEC-RACI-11 covers incident response. DEC-RACI-12 covers standards applicability. DEC-RACI-13 covers documentation acceptance. |
| All important stakeholder groups have an engagement method | Consulted roles give input before the Accountable role decides. Informed roles receive the canonical decision log entry after the decision. Sections 3 and 4 name the engagement method per row. Section 4 names the forum per decision class at Level 2. The [risks register](risks-register.md) tracks engagement risks R-P00-02, R-P00-03, and R-P00-07 during execution. |
| Vendor and consultant expertise is explicitly represented | DEC-RACI-07 names the Hardware Integration Engineer as Responsible and manufacturer documentation plus field service input as consulted evidence, with the IoT and Hardware Architect (A10) as Accountable. DEC-RACI-02, DEC-RACI-03, DEC-RACI-05, and DEC-RACI-08 consult the IoT and Hardware Architect (A10) for deployment, runtime, credential, and emergency decisions. DEC-RACI-04 consults domain expertise through the Domain Architect (A6) and the Product Analyst (A3). The Section 4 hardware and vendor review forum receives vendor evidence packs per exact model, document, and version. |
| Delivery roles are not confused with runtime application roles | Principle 5 separates delivery approval from runtime authorization. Accountable and Responsible cells in DEC-RACI-01 to DEC-RACI-13 hold delivery roles. DEC-RACI-07 lists Field Service Technician and Site Manager in Consulted and Informed cells as runtime roles with input and notice duties. No runtime role holds an Accountable or Responsible cell. |
| Application scope conflict is assigned to a decision owner | DEC-RACI-01 assigns the v1 channel set and DEC-P00-01 to the Product Owner as Accountable, with the Requirements Engineer (A4) as Responsible. Contradiction C-07 stays Contradictory in the contradiction log until the Product Owner records the channel set in the canonical decision log. |

## 6. Evidence and maintenance

The canonical decision log remains the record of approvals. This document remains the record of decision-rights assignments. The Documentation Architect (A0) updates this matrix when the Sponsor records a role change, a forum change, or a new decision class. The Accountable role for each row updates the evidence artifact pointer in the canonical decision log after approval. The Technical Documentation Engineer (A18) reruns the documentation gates after each matrix change and records gate results in the phase handoff.

Writers propose matrix changes as DEC requests until the Accountable roles approve the changes. Writers append approved entries to the canonical decision log. Writers never rewrite past entries. The [assumptions register](assumptions-register.md) ASM-P00-04 and ASM-P00-07 track deployment hosting and standards applicability assumptions behind DEC-RACI-02 and DEC-RACI-12. The assumptions register ASM-P00-06 tracks the channel set assumption behind DEC-RACI-01. The Sponsor confirms each assumption with an ADR or an applicability assessment before the owning row moves from Proposed.

Persons stay Unknown in this matrix at issue on 2026-12-15. The Sponsor records accountable persons by name and date in the canonical decision log. Role assignments in this matrix gain force at sponsorship adoption. Adoption evidence lands as a canonical decision log entry that references GOV-RACI and DEC-RACI-01 to DEC-RACI-13.
