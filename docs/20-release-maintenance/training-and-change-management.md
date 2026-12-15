---
id: REL-TRAIN
title: LockSys Training and Change Management
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A15-performance-sre-engineer
  - A16-cloud-devsecops-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "63fc369c2c6f3a45f349abeb5e719f0576be693e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Training and Change Management (REL-TRAIN)

Owner: A18-technical-documentation-engineer, with A15-performance-sre-engineer input on pilot cohort duties. Reviewers: A15-performance-sre-engineer, A16-cloud-devsecops-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

The tracked repository holds zero training record and zero pilot cohort record at the baseline commit in the front matter. Writers claim zero trained actor and zero completed change enablement cycle from this document. Each material, duty, and cadence below carries Proposed status at issue unless a row states Unknown.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 14 writers produce the role guides in `docs/19-user-guides/` and sibling documents in this folder in the same run. Writers reference the role guides by title in words and link no `docs/19-user-guides/` file from this document until the Phase 14 gate confirms each guide path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration.

## 1. Purpose and scope

A18 uses this document for Phase 14 activities 6 and 7: training materials, migration guide duties, known issues, and documentation ownership with maintenance triggers. Readers use this document to map each runtime actor role to a role guide, to run pilot cohort change enablement, and to route each product, API, hardware, or standards change to the owning document.

Scope in: training materials per ACT role by pointer to the role guides folder, trainer duties, tenant communications and pilot cohort duties for change enablement, the documentation maintenance triggers table, known-issues register duties, and migration guide duties by pointer to DATA-MIGRATION. Scope out: role guide content (the role guides in `docs/19-user-guides/` own task procedures), release classification and rollout stages (the release management document (REL-MGMT) in this folder owns those duties), and defect triage mechanics (the [quality gates document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) owns defect records and closure on retest evidence).

Writers take ACT-01 to ACT-12 and ASTAKE-INT-01 from the [persona and role catalog](../01-product/persona-role-catalog.md) (PRC-CAT) Section 1. Writers take wave order and pilot site readiness from [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) (PROD-STRAT) Section 4. Writers take migration phases, gates, and rollback duties from the [data migration and export document](../07-data/data-migration-and-export.md) (DATA-MIGRATION). Writers take change workflow, supersession, and approval evidence from [approval and change control](../00-governance/approval-and-change-control.md) (GOV-CHG) Sections 1, 3, and 4.

## 2. Training materials per role

A18 owns the accuracy of each role guide at publication. A trainer delivers each session and records attendance. Writers hold the delivery format, session duration, and trainer person names as Unknown at issue. Placeholder owner: A18 with the Operations Lead for trainer assignment per cohort. A guide publication confers zero training completion claim. A training record names the guide title and version, the ACT role of each attendee, the trainer role, and the session date in UTC.

**Table 1. Guide pointer per ACT role**

| Role guide title in `docs/19-user-guides/` (words only at issue) | ACT role | Trainer duty (Proposed) | Training record |
|---|---|---|---|
| Platform administrator guide | ACT-01 Platform Admin | Walk tenant lifecycle, feature flag, and SLA parameter tasks in the guide scope. Record each attendee ACT role and guide version | Attendance line per session with guide version |
| Tenant administrator guide | ACT-02 Tenant Admin | Walk organisation settings, users, billing, and branding tasks inside one tenant scope | Attendance line per session with guide version |
| Site manager guide | ACT-03 Site Manager | Walk occupancy monitoring, exception handling, and facility acceptance tasks | Attendance line per session with guide version |
| Operator and courier guide | ACT-05 Courier; grouped operator scope across ACT-03, ACT-06, ACT-08, and ACT-12 per PRC-CAT Section 1 | Walk deposit, assignment scan, and deposit confirmation tasks. Record the grouped scope limit in the session record | Attendance line per session with guide version and ACT role per attendee |
| End user guide | ACT-04 End User (Customer) | Walk rental, credential presentation, and history tasks for the recipient surface in scope | Attendance or completion line per surface version, where the surface records completion |
| Maintenance technician guide | ACT-08 Maintenance Technician | Walk work order, preventive maintenance, and return-to-service verification tasks | Attendance line per session with guide version |
| Hardware integrator guide | ACT-10 Hardware Integrator | Walk controller configuration and telemetry proof tasks. Name each model and firmware version in scope per REL-VERSION Section 5 | Attendance line per session with model and firmware scope |
| API and CLI developer guide | ASTAKE-INT-01 API integrator; ACT-10 for CLI device tasks | Walk application registration, signed webhook handling, and CLI invocation tasks with exit-code behaviour per the CLI architecture document Section 9 | Attendance line per session with API major version and CLI version |
| Security auditor guide | ACT-11 Security Auditor | Walk audit review and evidence export tasks with zero modification rights stated in the session record | Attendance line per session with guide version |
| Support agent guide | ACT-12 Support Agent | Walk customer issue intake, tracking, and escalation tasks to ACT-03 or ACT-08 | Attendance line per session with guide version |

Writers record three coverage gaps in Table 1. ACT-06 IT Admin, ACT-07 Law Enforcement Officer, and ACT-09 Finance Manager carry zero dedicated guide title in the Phase 14 output list. Writers route ACT-06 tasks through the operator and courier guide grouped scope and the owning module document, ACT-07 tasks through the end user guide custody scope and the evidence module record, and ACT-09 tasks through the tenant administrator guide billing scope. Guide coverage for the three roles reads Unknown. Placeholder owner: A3-product-business-analyst with A18, recorded at the Phase 14 gate. Writers mint zero new guide title in this document.

Trainer duties hold for each row in Table 1: the trainer states the guide version at session start, records attendance with ACT role per attendee, raises each guide defect found in session as a document defect under GOV-CHG Section 1, and enters zero completion claim for an absent attendee. A behaviour change in a release enters the training delta note for the affected guide under REL-VERSION Section 7 before the cohort entry date in the rollout plan record under REL-MGMT Section 4.

## 3. Change enablement

Writers run change enablement per release candidate and per pilot cohort. The Operations Lead owns cohort communications. A18 owns guide and release notes accuracy for each cohort communication. The Product Owner owns pilot scope decisions. Writers record each decision in the canonical decision log per GOV-CHG Section 4.

| Duty (Proposed) | Owner role | Record |
|---|---|---|
| Tenant change pack assembly: filled release notes per REL-MGMT Section 3, known issues extract, migration duties, training delta per guide in Table 1 | Release Manager with A18 | Change pack pointer in the cohort communication record |
| Tenant administrator notice per tenant scope in the cohort | Operations Lead | Communication record per REL-MGMT Section 6, with candidate identifier and send date |
| Pilot cohort selection | Product Owner with the Operations Lead | Pilot selection record naming the tenant or site scope. Selection criteria and cohort order read Unknown; placeholder owners hold the values at first pilot |
| Pilot entry gate | Operations Lead | Entry record joining the change pack, the training records for pilot scope actors, and the support rota cover line |
| Pilot operation monitoring | Operations Lead with A15 input | Defect counts by severity from QA-GATES triage records, rollback events with dates, known-issue entries raised from pilot outcomes |
| Pilot exit decision | Product Owner with the QA Lead for gate effect | Go or hold verdict with deciding role name and date in the decision log, joined to the cohort exit record under REL-MGMT Section 4 |
| Feedback into known issues | A14 with the Operations Lead | Known-issues register entries per Section 5, each with a defect record pointer where a defect record exists |

Writers hold pilot site readiness from PROD-STRAT Wave 2 exit criteria apart from pilot cohort exit in this section: site readiness records deposit, pickup, custody, and return flow readiness at pilot sites, and a pilot exit record joins the site readiness pointer where the candidate scope covers a Wave 2 site. A pilot cohort with an open SEV-1 defect holds at pilot scope; QA-GATES Section 5 release effect for SEV-1 applies, and REL-MGMT Section 5 rollback criteria invoke OPS-CICD duties.

## 4. Documentation maintenance triggers

Writers route each change to the owning document at change landing. The owning role updates each affected register, trace row, and status field, then records the change in the change log, per GOV-CHG Section 1. Cadence holds two values in this table: at change landing for the affected row, and at each wave gate for the full set review. PROD-STRAT Section 9 assigns wave gate review of the strategy document to A3; writers extend the wave gate review line to each owning document in Table 2 at Proposed status. A0 reviews each revised document under GOV-CHG Section 1; a reviewer pass confers zero stakeholder approval, per GOV-CHG Section 4.

**Table 2. Maintenance triggers**

| Trigger | Owning document (role) | Reviewer | Cadence |
|---|---|---|---|
| Product scope, wave order, or module scope change | [Product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) (PROD-STRAT), owner A3-product-business-analyst, plus each affected requirement and module document owner | A0-documentation-architect, with A4-requirements-engineer for requirement rows | At change landing; full review at each wave gate per PROD-STRAT Section 9 |
| API contract change: endpoint, field, `errorCode`, or path major version | [API guidelines](../08-interfaces/api-guidelines.md) (API-GUIDE) and each affected interface contract document, owner A7-dotnet-backend-architect | A0, with A12-security-architect for scope and credential rows | At candidate assembly per release, with the contract record at QG-03 |
| CLI command, flag, or exit code change | [CLI architecture document](../08-interfaces/cli-architecture.md), owner A7-dotnet-backend-architect | A0, with A16-cloud-devsecops-architect for pipeline invocation rows | At candidate assembly per release, with the exit-code sweep record |
| Event schema or catalog change | [Event catalog](../08-interfaces/event-contracts/event-catalog.md) (EVT-CAT), owner A11-messaging-integration-architect | A0, with A10-iot-hardware-architect for device-leg rows and A12 for replay rows | At `schemaVersion` bump or EVT minting, with the catalog row revision |
| Hardware model, controller revision, or firmware change | Device profile and compatibility records, owner A10-iot-hardware-architect; each affected hardware document owner | A0, with A10 for compatibility rows and A14 for QG-10 and QG-11 evidence rows | At compatibility record landing, per exact model and firmware version under REL-VERSION Section 5 |
| Standards change: new edition, withdrawal, or applicability decision | [Standards register](../00-framework/standards-register.md) owner role, plus each affected document owner | A0, with A2-standards-regulatory-researcher for applicability rows | At the decision log entry recording the applicability decision, per GOV-CHG Section 4 |
| Defect or known-issue state change | Known-issues register in Section 5 of this document, owner A18 with A14 | A0, with the QA Lead for severity effect lines | At each triage record change under QA-GATES Section 6 |
| Release, versioning, or deprecation rule change | REL-MGMT and REL-VERSION in this folder, owner A18-technical-documentation-engineer | A0, with A15-performance-sre-engineer and A16-cloud-devsecops-architect | At candidate assembly for the release that carries the change |

Writers resubmit a document after a change to scope or structure and record the new version in the change log, per GOV-CHG Section 1. Writers update the freeze manifest through a change request where new source material enters, per GOV-CHG Section 2 freeze rule. A trigger row with a missing reviewer record carries the document as open at the wave gate.

## 5. Known-issues register duties

A18 owns the register shape. A14 owns defect records under QA-GATES Section 6 and supplies severity, observed outcome, and retest pointers. The Operations Lead supplies pilot and rollout outcomes from cohort exit records. Writers publish each release known issue in the release notes known issues section under REL-MGMT Section 3 with a register identifier.

| Register field | Rule |
|---|---|
| Register identifier | One identifier per known issue. Writers recycle zero identifier after closure |
| Artifact and version | Artifact name with version or candidate identifier in scope |
| Affected scope | ACT role, tenant scope, site scope, model and firmware version, or consumer class, each where the defect record states scope |
| Observed outcome | Quoted from the defect record or cohort exit record with a pointer. Writers state zero outcome from memory |
| Severity | SEV-1 to SEV-4 per QA-GATES Section 5, with the triage rationale pointer |
| Workaround | Stated only where a record states a workaround. Zero workaround field reads `None recorded` with the owner role named |
| Owner and target | Fix owner role and target candidate or wave from the defect record |
| Status | Open, in fix, closed on a retest record, or removed from scope on a sponsor decision with a decision log pointer |

Writers close a known issue on a linked retest record on a named candidate with the same criterion, per QA-GATES Section 6. A fix claim, a commit reference, and a code review record each close zero known issue. Writers list each open SEV-3 defect in the wave regression record per QA-GATES QG-16, and each open known issue with SEV-1 or SEV-2 severity blocks the release effect in QA-GATES Section 5. The register location pattern reads Proposed at issue: `docs/20-release-maintenance/known-issues/<register-id>.md`. Writers create zero register file from this document.

## 6. Migration guide duties

DATA-MIGRATION owns migration phases, entity mapping, data quality gates G-MIG-01 to G-MIG-08, and rollback duties per phase. This section states the guide duties that carry DATA-MIGRATION to tenant actors. Writers apply DATA-MIGRATION in full and restate zero migration rule as a rival source.

| Guide duty (Proposed) | Owner role | Source pointer |
|---|---|---|
| Per-module migration guide with inventory record, entity mapping, and tenant assignment rule before transform work | A9-data-multitenancy-architect for substance; A18 for guide prose | DATA-MIGRATION Sections 2.1 and 2.2 |
| Expand, backfill, verify, cutover, and contract steps written as actor tasks per ACT role | A18 with A9 input | DATA-MIGRATION Section 2.3 |
| Gate block handling per G-MIG-01 to G-MIG-08 with remediation owner per block | A9 with A7-dotnet-backend-architect | DATA-MIGRATION Section 2.5; OPS-CICD Stage 8 |
| Rollback expiry and soak window values per module, or Unknown labels with placeholder owners | A9 with A7 | DATA-MIGRATION Sections 2.3 and 2.7; OPS-CICD Section 3 |
| Tenant actor tasks: tenant assignment approval, quarantine review, pilot feedback | ACT-02 and ACT-03 in scope; trainer duty under Section 2 | DATA-MIGRATION Sections 2.1 and 2.5 |
| Export and offboarding bundle steps at tenant exit | A9 with A13-privacy-compliance-specialist review | DATA-MIGRATION Section 3 |

A migration guide with an Unknown tenant assignment rule, an Unknown rollback expiry value, or a blocked G-MIG gate states the Unknown or block in the guide header and in the tenant change pack. Writers start zero tenant migration on a guide with a missing tenant assignment rule; a row with zero tenant assignment stops at quarantine per DATA-MIGRATION Section 2.1.

## 7. Open decisions

| # | Value or decision | Status | Placeholder owner |
|---|---|---|---|
| 1 | Guide coverage for ACT-06, ACT-07, and ACT-09 | Unknown | A3 with A18, recorded at the Phase 14 gate |
| 2 | Training delivery format and session duration per guide | Unknown | A18 with the Operations Lead |
| 3 | Trainer person names and assignment per cohort | Unknown | Operations Lead; sponsor records names in the canonical decision log |
| 4 | Pilot cohort selection criteria and tenant cohort order | Unknown | Product Owner with the Operations Lead |
| 5 | Tenant notice lead time for change packs | Unknown | Product Owner with the Operations Lead, per REL-MGMT Section 8 |
| 6 | Known-issues register location pattern approval | Unknown | A18 with A0 review |

## 8. Traceability and status note

Writers trace Table 1 ACT rows to PRC-CAT Section 1 and guide titles to the Phase 14 output list. Writers trace pilot duties to PROD-STRAT Section 4 Wave 2 exit criteria, QA-GATES Sections 5 and 6, and REL-MGMT Sections 4 and 6. Writers trace Table 2 to GOV-CHG Sections 1, 2, and 4 and PROD-STRAT Section 9. Writers trace Section 5 to QA-GATES Sections 5, 6, and 9. Writers trace Section 6 to DATA-MIGRATION Sections 2 and 3 and OPS-CICD Stage 8. Writers claim zero training delivery, zero pilot operation, and zero guide publication from a citation.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark each duty Proposed at issue. Execution evidence for this document: none. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer with A15-performance-sre-engineer input | Initial Phase 14 draft: training materials per ACT role by pointer to the role guides with trainer duties and three coverage gaps recorded, change enablement with pilot cohort duties, documentation maintenance triggers table per product, API, hardware, and standards change, known-issues register duties with closure on retest evidence, and migration guide duties by pointer to DATA-MIGRATION | Pending A15, A16, and A0 review |
