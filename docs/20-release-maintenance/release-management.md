---
id: REL-MGMT
title: LockSys Release Management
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

# LockSys Release Management (REL-MGMT)

Owner: A18-technical-documentation-engineer, with A15-performance-sre-engineer input on rollout and rollback duties. Reviewers: A15-performance-sre-engineer, A16-cloud-devsecops-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

The tracked repository holds zero release record and zero executed release at the baseline commit in the front matter. Writers claim zero shipped version from this document. Each release type, duty, and lead time below carries Proposed status at issue unless a row states Unknown.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 14 writers produce sibling documents in `docs/16-commercial/`, `docs/18-support/`, `docs/19-user-guides/`, and `docs/20-release-maintenance/` in the same run. Writers reference sibling Phase 14 documents by title in words and link no sibling Phase 14 file from this document until the Phase 14 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration.

## 1. Purpose and scope

A18 uses this document for Phase 14 activity 6: release notes, communications, and rollout and rollback process. Readers use this document to assemble one release candidate record, write release notes in one template, roll a candidate into tenant scopes in staged cohorts, and close the release with one evidence pack.

Scope in: release types with version duties, the release notes template, staged rollout duties over product waves and tenant cohorts, rollback and roll-forward criteria by pointer to OPS-CICD, communications duties, and the release evidence pack contents. Scope out: pipeline stage mechanics (the [DevSecOps and CI/CD document](../15-platform-operations/devsecops-and-ci-cd.md) (OPS-CICD) owns Stages 1 to 10), gate criteria and waiver rules (the [quality gates and release criteria document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) owns QG-01 to QG-17, SEV-1 to SEV-4, and waivers), versioning and deprecation rules (the versioning, compatibility, and deprecation document (REL-VERSION) in this folder owns those rules), and training and change enablement (the training and change management document (REL-TRAIN) in this folder owns those duties).

Writers take wave order, module groups, and wave entry and exit criteria from [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) (PROD-STRAT) Section 4. Writers take approver roles from the [decision rights and RACI document](../00-governance/decision-rights-and-raci.md) (GOV-RACI), release approval at DEC-RACI-10. Writers take approval evidence rules from [approval and change control](../00-governance/approval-and-change-control.md) (GOV-CHG) Section 4. Writers take migration phase rollback duties from the [data migration and export document](../07-data/data-migration-and-export.md) (DATA-MIGRATION) Section 2.7.

## 2. Release types

Writers classify each release candidate by the highest change class inside the candidate scope. A candidate carries one type. The Release Manager records the type, the version identifier, and the commit identifier in the Stage 10 release record under OPS-CICD. Writers mark each type definition Proposed at issue. Approver for the type definitions: Unknown. Placeholder owner: A16 with A18 input.

| Type (Proposed) | Change class in scope | Version duty (Proposed) | Release notes duty |
|---|---|---|---|
| Major | A breaking change lands in scope: a new path major API version, a field removal or meaning change, an event `schemaVersion` bump, a CLI command or exit code break, or a hardware compatibility break. REL-VERSION defines a break per artifact. | Writers raise the major component of the version identifier and reset the lower components. | The breaking changes section states each break, the affected artifact, and the migration duty per break. A major release with an empty breaking changes section records Fail against this document. |
| Minor | Additive change lands in scope with zero break: new endpoints, optional fields, new event types, a new module slice from a product wave, or a new hardware family with a full compatibility record under DEC-RACI-07. | Writers raise the minor component and reset the patch component. A minor API change stays inside `/api/v1` per GL-13 in the [API guidelines](../08-interfaces/api-guidelines.md) (API-GUIDE). Writers mint zero minor path segment in the API route. | The features section lists each addition with the artifact and version that carries the addition. |
| Patch | A defect fix lands with zero contract change, zero schema change, and zero compatibility change. A configuration value change with a change record under OPS-CICD Section 4 also releases as a patch where the value carries a release record. | Writers raise the patch component. | The fixes section lists each defect identifier closed on a retest record under QA-GATES Section 6. |

Writers propose the three-component version identifier form `MAJOR.MINOR.PATCH` at Proposed status. The identifier format, component width, and pre-release suffix rule read Unknown. Placeholder owner: A16 with A7-dotnet-backend-architect input. A candidate record without a version identifier or a commit identifier supports zero release approval at QG-17, per QA-GATES Section 4.

Writers hold product waves apart from release types. A wave in PROD-STRAT Section 4 names a module group in dependency order. A release type names the change class of one candidate. One wave ships through several releases. One release carries scope from one wave at a gate verdict, per QA-GATES Section 9.

| Wave (PROD-STRAT Section 4) | Modules | Regression pointer |
|---|---|---|
| Wave 1: Foundation | MOD-01 Tenants, MOD-02 Facilities, MOD-03 Assignment Engine, MOD-04 Access Credentials | QA-GATES Section 9, QG-16 Wave 1 record |
| Wave 2: MVP verticals | MOD-05 Parcels, MOD-06 IT Assets, MOD-07 Evidence, MOD-08 Keys | QA-GATES Section 9, QG-16 Wave 2 record |
| Wave 3: Enterprise | MOD-09 Rentals, MOD-10 Billing, MOD-11 Maintenance, MOD-12 Notifications | QA-GATES Section 9, QG-16 Wave 3 record |
| Wave 4: Monetization | MOD-13 Identity and Users, MOD-15 Pricing Plans, MOD-14 Integrations | QA-GATES Section 9, QG-16 Wave 4 record |

## 3. Release notes template

A18 owns the template in this section. The Release Manager fills one copy per release candidate. A14 supplies defect identifiers, severity counts, and retest links from the triage summary under QA-GATES Section 6. A18 reviews each filled copy for template completeness before the Release Manager attaches the copy to the Stage 10 pack. Writers publish zero release note with an empty mandatory section. A section with zero entries states `None in this release` with the candidate identifier.

```text
LockSys release notes
Candidate: <candidate-id with version and commit>
Release type: Major | Minor | Patch
Product wave: <wave identifier from PROD-STRAT Section 4, or None>
Release date (UTC): <YYYY-MM-DD>
Approver: <name from the decision log entry, or Unknown>
Rollback pointer: OPS-CICD Section 2 stage failure actions; DATA-MIGRATION Section 2.7 phase duties

## Breaking changes
One line per break: artifact, prior version, new version, observed effect, migration duty pointer.
Duty source per break: REL-VERSION artifact row.

## Features
One line per addition: artifact, version, module or endpoint or event identifier.

## Fixes
One line per closed defect: defect identifier, severity, retest record pointer per QA-GATES Section 6.

## Known issues
One line per open known issue: register identifier, affected artifact and version, affected role or tenant scope, severity.
Duty source: the known-issues register under REL-TRAIN Section 5.

## Migration duties
One line per tenant or operator action before or at cutover: actor role, action, owning guide or DATA-MIGRATION section pointer.
Zero lines only where the candidate carries zero migration phase under DATA-MIGRATION Section 2.3.

## Compatibility summary
Artifact versions in scope with a pointer to the changelog record per artifact under REL-VERSION Section 7.
```

Writers hold each template section mandatory. Writers hold the header fields mandatory. A filled copy with a missing header field records Fail at QG-01 scope in QA-GATES terms: the documentation gate verdict supports zero release approval with a defective pack line, and A0 records the defect.

## 4. Rollout duties

Writers roll each approved candidate through staged scopes in the order in Table 1. OPS-CICD Stages 7 to 9 carry the staging deploy, the migration run, and the smoke tests. This section carries the cohort duties past staging. A cohort exit record names the candidate identifier, the cohort scope, the entry date, the exit date, and the exit verdict with the evidence location.

**Table 1. Rollout stages**

| Stage | Scope (Proposed) | Entry duty | Exit record |
|---|---|---|---|
| Staging | Seeded tenant data in the staging environment per OPS-CICD Stage 7 | Signed artifacts and the configuration scope record under OPS-CICD Section 4 | Deploy record, migration gate report, smoke run record per OPS-CICD Stages 7 to 9 |
| Pilot cohort | One pilot tenant scope or one pilot site scope named in the rollout plan record | Release notes, migration duties, and known issues published to the pilot tenant administrator (ACT-02) and the site manager (ACT-03) for site scope. Support rota cover named per shift in the operations rota record. | Pilot exit record with defect counts by severity, rollback events with dates, and a go or hold verdict with the deciding role name |
| Tenant cohorts | Tenant scopes in cohort order | Pilot exit verdict recorded. Tenant notice sent per Section 6. Cohort entry gate per QA-GATES Section 9 holds for the wave. | Cohort exit record per cohort with the same fields as the pilot exit record |
| Full scope | Each remaining tenant scope | Last cohort exit verdict recorded. | Rollout close record joining each cohort exit record to the release evidence pack in Section 7 |

Tenant cohort order reads Unknown. Placeholder owner: Operations Lead with the Product Owner, recorded in the rollout plan record at first rollout. Writers set zero cohort order, zero cohort size, and zero soak duration between cohorts in this document. A rollout plan record with a missing cohort order records Blocked for the tenant cohort stage. A tenant scope enters zero cohort with an open SEV-1 defect on the candidate, per QA-GATES Section 5 release effect for SEV-1.

Writers hold pilot cohort duties in REL-TRAIN Section 3, including pilot feedback into the known-issues register. Writers hold training completion duties for cohort actors in REL-TRAIN Section 2. A cohort actor with zero training record enters the cohort scope with the training gap named in the cohort exit record.

## 5. Rollback and roll-forward criteria

OPS-CICD owns rollback and roll-forward duties per pipeline stage. DATA-MIGRATION Section 2.7 owns rollback duties per migration phase. This section states the release-level criteria that invoke those duties. Writers apply OPS-CICD and DATA-MIGRATION text in full and restate zero stage rule in this document.

| Criterion | Trigger record | Duty pointer |
|---|---|---|
| Staging deploy or smoke failure at OPS-CICD Stage 7 or Stage 9 | Deploy record or smoke run record with a Fail verdict at QG-05, QG-07, or QG-08 | OPS-CICD Section 2: staging rolls back to the prior signed artifact set; release approval blocks |
| Migration gate block at OPS-CICD Stage 8 | Gate report with a block at G-MIG-01 to G-MIG-08 | DATA-MIGRATION Sections 2.5 and 2.7 phase rollback per module; cutover holds for the module in scope |
| Open SEV-1 defect on the candidate at any rollout stage | Defect record under QA-GATES Section 6 with SEV-1 severity | QA-GATES Section 5: release stops. A waiver covers zero SEV-1 defect |
| Expired waiver in the release record pack | Waiver expiry check line in the triage summary | QA-GATES Section 7: the gate verdict returns to Fail until a repair record or a renewal waiver lands |
| Rollback expiry passed for a module after cutover | Cutover record with the rollback expiry time under DATA-MIGRATION Section 2.3 | DATA-MIGRATION Section 2.7: a failure after contract needs a backup restore plus a re-migration plan |

Writers roll forward with a corrected artifact through the full OPS-CICD stage sequence from Stage 2. Writers grant zero stage a partial rerun past a failed exit record, per OPS-CICD Section 2. The Operations Lead records the rollback or roll-forward decision, the deciding role name, and the date in the cohort exit record and the incident record where an incident record exists. The QA Lead holds release accountability under DEC-RACI-10 for the candidate decision. Writers hold rollback expiry windows per module as Unknown, per OPS-CICD Section 3, with A9 and A7 as placeholder owners for window values per module.

## 6. Communications duties

Writers record each release communication with sender role, audience role, candidate identifier, send date in UTC, and the artifact pointer sent. A communication with a missing field records Fail against this document and enters the evidence pack as a defective line.

| Audience | Sender role (Proposed) | Content | Timing |
|---|---|---|---|
| Consulted roles under DEC-RACI-10: Product Owner, System Architect, A13, A10, Operations Lead, Information Security Lead | Release Manager | Release record pack with QG-01 to QG-16 verdicts, defect counts by severity, and waiver list with expiry dates, per QA-GATES Section 8 | At Stage 10 assembly. Lead time before the decision: Unknown. Placeholder owner: QA Lead with the Release Manager |
| Informed roles under DEC-RACI-10: Executive Sponsor, Steering Committee, Support Lead, Customer Success Lead | QA Lead through the Release Manager | Decision log pointer per GOV-CHG Section 4, plus the filled release notes copy | At the release decision record |
| Tenant administrator (ACT-02) per tenant scope in a cohort | Operations Lead | Release notes, migration duties, known issues for the tenant scope, and training delta pointer to REL-TRAIN | Tenant notice lead time: Unknown. Placeholder owner: Product Owner with the Operations Lead. Writers set zero lead time value in this document |
| Site manager (ACT-03) and site actors for site-scope releases | Operations Lead with ACT-03 | Site migration duties, maintenance windows in scope, and known issues affecting site operations | With the tenant notice for the scope. Lead time value: Unknown under the tenant notice row |
| Support roles: Support Lead and support agents (ACT-12) | Operations Lead | Known issues register extract for the candidate, rollback trigger summary from Section 5, and escalation path pointer to the support model sibling | Before pilot cohort entry |
| Tenant administrator and site manager on rollback | Operations Lead | Rollback decision, affected scope, prior artifact version restored, and the roll-forward plan pointer | At the rollback decision record date |

Writers anchor each tenant notice to one candidate identifier. A tenant notice for a prior candidate confers zero notice for a later candidate, in the same pattern GOV-CHG Section 4 sets for approval scope. Writers send zero tenant notice with a secret value in any artifact. Secret handling duties ride under OPS-CICD Section 7 and the secrets sibling in `docs/15-platform-operations/`.

## 7. Release evidence pack

The Release Manager assembles one evidence pack per candidate at OPS-CICD Stage 10. The pack holds each item in Table 2 or a recorded Unknown label with the cause named. A pack with an open SEV-1 defect, an expired waiver, a missing consulted response, or a gate verdict at a lower level than QA-GATES Section 4 requires records Fail at QG-17.

**Table 2. Evidence pack contents**

| Item | Source duty | Record location pattern |
|---|---|---|
| Gate verdicts QG-01 to QG-16 on the candidate, with filled evidence locations | QA-GATES Section 4 and Section 8 | Patterns in QA-GATES Section 3 and Section 4 |
| Defect counts by severity with defect record links and waiver expiry check at signing date | QA-GATES Sections 5, 6, and 8 | Triage summary pattern in QA-GATES Section 6 |
| Waiver records in scope with expiry dates checked at signing | QA-GATES Section 7 | Waiver identifiers in the pattern `WVR-QG-<number>-<candidate-id>` |
| Consulted responses with names and dates under DEC-RACI-10 | GOV-RACI; QA-GATES Section 8 step 3 | Release record pack |
| Release decision with approver name, date, approved version, and approval scope | GOV-CHG Section 4 | Canonical decision log entry; pointer in the pack |
| Filled release notes copy in the Section 3 template | This document Section 3 | Attached to the pack; publication record per Section 6 |
| Changelog entries per artifact in scope | REL-VERSION Section 7 | Per artifact changelog record |
| Migration gate report per module in scope, where DATA-MIGRATION applies | DATA-MIGRATION Section 2.5; OPS-CICD Stage 8 | Gate report per module |
| Rollout plan record and cohort exit records | This document Section 4 | Rollout plan record; cohort exit record per cohort |
| Communications records per audience in Section 6 | This document Section 6 | Communication line per send with artifact pointer |
| Pipeline stage exit records for the candidate | OPS-CICD Section 2 | Run record per stage with candidate identifier |

A chat message, a meeting note, and a draft document satisfy zero item in Table 2, per QA-GATES Section 8 and GOV-CHG Section 4. A stakeholder approval covers the named version and scope and confers zero approval on later versions, per GOV-CHG Section 4. Writers keep each pack item as a distinct artifact or a distinct part of one record with separate headings, per the separation rule in QA-GATES Section 2.

## 8. Open decisions

| # | Value or decision | Status | Placeholder owner |
|---|---|---|---|
| 1 | Version identifier format and pre-release suffix rule | Unknown | A16 with A7 input |
| 2 | Tenant cohort order, cohort size, soak duration between cohorts | Unknown | Operations Lead with the Product Owner |
| 3 | Tenant notice lead time | Unknown | Product Owner with the Operations Lead |
| 4 | Internal consulted-response lead time before the release decision | Unknown | QA Lead with the Release Manager |
| 5 | Rollback expiry window and contract soak window per module | Unknown | A9 with A7, per OPS-CICD Section 3 |
| 6 | Approver and sender person names | Unknown | Sponsor records names in the canonical decision log |

## 9. Traceability and status note

Writers trace release types and the evidence pack to QA-GATES Sections 4 to 8 and OPS-CICD Sections 2 and 6. Writers trace rollout stages past staging to OPS-CICD Stages 7 to 9 and DATA-MIGRATION Section 2.3. Writers trace rollback criteria to OPS-CICD Section 2, DATA-MIGRATION Section 2.7, and QA-GATES Section 5. Writers trace wave rows to PROD-STRAT Section 4 and QA-GATES Section 9. Writers trace the decision record to GOV-CHG Section 4 and DEC-RACI-10 in GOV-RACI. Writers claim zero executed release, zero rollout, and zero tenant notice from a citation.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark each type and duty Proposed at issue. Execution evidence for this document: none. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer with A15-performance-sre-engineer input | Initial Phase 14 draft: major, minor, and patch types Proposed, release notes template with breaking, features, fixes, known issues, and migration duties sections, staged rollout over waves and tenant cohorts with cohort order Unknown, rollback and roll-forward criteria by pointer to OPS-CICD, communications duties with tenant notice lead times Unknown, and the release evidence pack with QG verdicts and the GOV-CHG decision log entry | Pending A15, A16, and A0 review |
