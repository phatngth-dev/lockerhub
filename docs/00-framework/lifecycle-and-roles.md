# Lifecycle and Roles

Governing standards: ISO/IEC/IEEE 12207:2017 for software life cycle processes and ISO/IEC/IEEE 15288 for system life cycle processes. See [standards-register.md](standards-register.md) for publisher URLs and retrieval dates. Teams claim no clause numbers from memory.

## How teams use the life cycle

Teams run four 12207 process groups on every project: agreement, organizational project-enabling, technical management, and technical. Each group names an owner role, the documents the owner produces, and the gate evidence an approver checks before work moves on. One role owns each document. Reviewers advise. The sponsor approves.

## Process groups mapped to roles and gates

| 12207 process group | Accountable roles | Produces | Gate and gate evidence |
|---|---|---|---|
| Agreement | Sponsor / Product Owner accountable; Product Manager and Delivery Manager support | Project charter, product requirements document (PRD), release scope, supplier or customer agreement where one applies | Initiation gate: the sponsor approves the charter and records the approval; teams confirm value, budget, and final acceptance authority |
| Organizational project-enabling | Delivery Manager accountable; Compliance / Privacy and Security Engineer support | Development plan, documentation plan, risk register, infrastructure and tooling decisions | Planning gate: the sponsor approves the plan set; teams fix the life cycle model, review cadence, and risk review dates before drafting detailed documents |
| Technical management | System Architect and Product Manager accountable; Business Analyst, QA Engineer, and DevOps / SRE support | Project plan, technical management plan inputs, configuration and information management records, measurement records | Control gate: owners baseline scope, schedule, and risk entries; teams record every baseline change in the change log (see [document-control.md](document-control.md)) |
| Technical | Business Analyst, System Architect, and QA Engineer accountable for their parts; engineers, UX Researcher, UI Designer, Data Engineer, Security Engineer, Technical Writer, and Support / Operations contribute | SRS, SAD and ADRs, design and implementation guides, test strategy and test plans, user and admin guides, operation and support guides | Requirements baseline gate, architecture baseline gate, verification entry and exit gates, and release gate: each gate checks the evidence named in the next section before the next stage starts |

## Technical processes in sequence

Teams execute the technical group in this order and keep the 15288 split between verification and validation visible at every step:

1. Stakeholder needs and requirements: the Business Analyst owns problem definition and requirement quality; the Product Manager owns priority and release scope.
2. Architecture and design: the System Architect owns system structure, decisions, and trade-offs; the UI Designer and UX Researcher own user-facing design evidence.
3. Implementation: frontend, backend, mobile, embedded / IoT, and data engineers own their service, client, device, and pipeline guides.
4. Verification: the QA Engineer owns the test strategy and test plans; verification asks whether teams built the product to the documented specification.
5. Validation: the Sponsor / Product Owner and Product Manager confirm the product meets stakeholder needs; validation asks whether teams built the right product.
6. Transition and operation: DevOps / SRE owns deployment, monitoring, and recovery documents; Support / Operations owns handover and incident process documents.
7. Maintenance: the Delivery Manager owns the maintenance plan and change intake; teams route every change through the change-request and contradiction records.

## Gate evidence

| Gate | Evidence an approver checks | Approver |
|---|---|---|
| Initiation | Approved charter, named owner per document, evidence vocabulary in use (see [evidence-and-traceability.md](evidence-and-traceability.md)) | Sponsor / Product Owner |
| Requirements baseline | SRS with requirement IDs, traceability matrix, quality characteristics named per requirement, open contradictions logged | Sponsor / Product Owner |
| Architecture baseline | SAD, ADRs, data model, security plan inputs, accessibility requirements for every user interface | System Architect with sponsor approval |
| Verification entry | Test strategy approved, test plans name the requirement and story IDs they cover, entry criteria recorded | QA Engineer with Product Manager |
| Verification exit | Test results cited by command, test, report, and result; defects logged; waivers recorded with approver names | QA Engineer with Sponsor / Product Owner |
| Release | Release plan, release notes, user and admin guides, runbook, rollback steps | Sponsor / Product Owner |
| Transition | Handover record, support process, monitoring and recovery duties accepted by Support / Operations | Delivery Manager with Sponsor / Product Owner |

## Role ownership rule

Teams assign one accountable owner per document from the roles catalog in `01-roles/`. Reviewers comment and the sponsor approves. Teams never assign joint ownership of a document; joint contributors record their input as reviewers.
