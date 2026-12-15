---
id: OPS-CICD
title: LockSys DevSecOps and CI/CD
status: draft
owner: A16-cloud-devsecops-architect
reviewers:
  - A7-dotnet-backend-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "d048e97d21b6993376faa212124a3eeaa33abc15"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys DevSecOps and CI/CD (OPS-CICD)

Owner: A16-cloud-devsecops-architect, with A7-dotnet-backend-architect input on build and migration duties. Reviewers: A7-dotnet-backend-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 13 writers produce sibling operations documents in the same run. Writers reference sibling Phase 13 documents by title in words and link no sibling Phase 13 file from this document until the Phase 13 gate confirms each sibling path, apart from the secrets and supply chain sibling named in Section 2. The coordinator reruns `python3 docs/tools/check_docs.py` at integration.

## 1. Purpose, scope, and current state

A16 uses this document for Phase 13 activities 3 and 4: the delivery pipeline, migration safety, configuration management, feature flags, and release approvals. Readers use this document to build one pipeline that carries a commit from source intake to a release candidate record with a named gate verdict per stage.

Writers state the current state first. The tracked repository holds zero pipeline definitions at the baseline commit in the front matter. A tracked-file inspection at that commit finds zero workflow files, zero Dockerfiles, zero Helm charts, and zero infrastructure-as-code files. The single tracked YAML file holds the partner API contract document. Writers claim zero implemented pipeline, zero executed build, and zero deployed environment from this document. Every stage, duty, and value below carries Proposed status at issue unless a row states Unknown.

Scope in: the pipeline stage table with entry and exit evidence, rollback and roll-forward duties per stage, migration safety under the expand and contract sequence, per-environment configuration duties, feature flag lifecycle duties, release approval wiring, and pipeline security duties. Scope out: environment topology and network design (the environment and deployment strategy sibling owns those topics), secrets custody and supply chain controls (the [secrets and supply chain security document](secrets-and-supply-chain-security.md) (OPS-SECRETS) owns those topics), observability design, capacity sizing, and incident duties. Sibling Phase 13 documents own those areas.

Writers take gate criteria, verdict rules, and the waiver process from the [quality gates and release criteria document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES). Writers take migration phases, data quality gates, and per-phase rollback duties from the [data migration and export document](../07-data/data-migration-and-export.md) (DATA-MIGRATION). Writers take CI service identity and secret custody rules from the [identity, access, and credential security document](../12-security/identity-access-and-credential-security.md) (SEC-IDENTITY). Writers take the runtime target from [ADR-016](../05-architecture/architecture-decisions/ADR-016-runtime-lifecycle.md). Writers take approval evidence rules and the phase gate map from [approval and change control](../00-governance/approval-and-change-control.md) (GOV-CHG). Writers take the release approver roles from the [decision rights and RACI document](../00-governance/decision-rights-and-raci.md) (GOV-RACI), release approval at DEC-RACI-10.

## 2. Pipeline stage table

Writers run one pipeline per release candidate. A stage exit record names the candidate identifier with version and commit, the run identifier, the stage outcome, and the evidence location. A failed stage stops the pipeline. A16 records the stage failure action in the run record with the rollback or roll-forward duty from Table 1.

| Stage | Work (Proposed) | Exit evidence | Failure action | Gate pointer |
|---|---|---|---|---|
| 1. Source intake | A contributor pushes a commit to a protected branch under the Section 6 duties. The pipeline records commit identifier, author identity, and change scope. | Intake record with commit identifier and author. | A rejected push records the refusal reason. No build starts. | QG-01 documentation gate on the candidate scope |
| 2. Build | The pipeline builds each service on the .NET 10 LTS target under ADR-016 Option A, status Proposed. A7 records the per-library compatibility list for retained prior code, with net6.0 items apart from net8.0 items. | Build log with target framework, SDK version, and output artifact identifiers. | A failed build stops the pipeline. A16 retains the build log as the failure record. | QG-04 unit and component gate inputs |
| 3. Unit and component tests | The pipeline runs unit and component suites per service. | Run record with executed test counts and the executed coverage figure. Coverage threshold reads Unknown in QA-GATES. | A failing run records Fail at QG-04. Writers fix the defect and rerun from Stage 2. | QG-04 |
| 4. Contract tests | The pipeline validates each response against the published OpenAPI contract and each error against `application/problem+json` per AC-014. | Contract run record with zero failures across published paths. | A contract failure records Fail at QG-03 and raises a defect under the QA-GATES severity model. | QG-03 |
| 5. Isolation and security scans | The pipeline runs tenant isolation negatives (TEN-01 to TEN-16), authorization negatives, credential negatives, and audit checks in a seeded integration scope. The pipeline also runs dependency vulnerability scans under the OPS-SECRETS duties. | Run records per gate with seeded tenant identities named. | A foreign row return, a denied-action content return, or a credential value in a record records Fail and raises a defect at SEV-1 or SEV-2 per QA-GATES Section 5. | QG-05, QG-06, QG-07, QG-08 |
| 6. SBOM generation and artifact signing | The pipeline generates a software bill of materials for the build output and signs each artifact. Format and signing scheme read Unknown. OPS-SECRETS owns both values. | SBOM file reference and signature record per artifact, with zero signature value in any log line. | A missing SBOM or a failed signature stops promotion. Writers regenerate and resign from Stage 2 output. | OPS-SECRETS Sections 5 and 6 |
| 7. Staging deploy | The pipeline deploys signed artifacts to a staging environment with seeded tenant data and records service versions per component. | Deploy record with environment identity, artifact identifiers, and configuration scope reference. | A failed deploy rolls staging back to the prior signed artifact set. Writers record the rollback in the deploy record. | QG-13 performance baseline records where the workload row sits in scope |
| 8. Migration run | The pipeline runs the module migration under Section 3 in the staging scope. | Migration gate report per module with pass or block per data quality gate. | A blocked gate holds cutover. Writers apply the per-phase rollback duty in Section 3. | DATA-MIGRATION gates G-MIG-01 to G-MIG-08 |
| 9. Smoke tests | The pipeline runs credential validation, tenant negative, and audit smoke checks against the staging scope. | Smoke run record with per-check outcomes. | A smoke failure records Fail at the mapped gate (QG-05, QG-07, or QG-08) and blocks release approval. | QG-05, QG-07, QG-08 |
| 10. Release approval | The Release Manager assembles the release record pack. The QA Lead decides under DEC-RACI-10. | Release record with QG-01 to QG-16 verdicts on one candidate, defect counts by severity, and waiver identifiers with expiry dates. | A record with an open SEV-1 defect, an expired waiver, or a missing consulted response records Fail at QG-17. | QG-16, QG-17; QA-GATES Sections 7 and 8 |

Writers hold three stage rules. A stage exit record at a lower maturity level supports zero higher level gate claim, per the gate levels in QA-GATES Section 2. A skipped stage records Not run, and a Not run verdict supports zero release approval at QG-17. A hardware-in-loop flagged check records Blocked on a stub result, per QA-GATES Section 3. The pipeline carries zero hardware check.

A16 records one rollback duty and one roll-forward duty per stage in Table 1. Rollback returns the scope to the prior recorded state. Roll-forward carries a corrected artifact through the full stage sequence from Stage 2. Writers grant zero stage a partial rerun past a failed exit record.

## 3. Migration safety

Writers run each module migration in the staging scope before a production cutover. Writers take the phase sequence, the data quality gates, and the rollback table from DATA-MIGRATION Sections 2.3, 2.5, and 2.7. This section states the pipeline duties that carry those rules into a deploy.

| Phase | Pipeline duty (Proposed) | Exit record |
|---|---|---|
| Expand | The team adds target tables and tenant scope columns beside legacy tables in the staging scope. Legacy tables stay live. The write rule per store (dual-write, change capture, or write freeze for a stated window) reads Unknown until the data architecture record states the rule per store. | Target schema live in staging with a restore test passed under the DATA-MIGRATION Section 4.2 duty. |
| Backfill | A transform reads legacy rows in source order, maps each row under the DATA-MIGRATION entity mapping, and writes target records with a migration batch identity per row. Source timestamps and source identities ride in a source reference field. | Row count reconciliation per class: source count equals target count plus quarantine count plus archive count, with each difference named. |
| Verify | A9 and A7 run gates G-MIG-01 to G-MIG-08 in the staging scope. The team runs tenant isolation negatives on migrated records. | Gate report per module with a pass or block result per gate. |
| Cutover | The team points reads and writes at target records for the module in the staging scope, then repeats the run in the production scope under the release record. | Cutover record with date, module, tenant scope, and rollback expiry time. |
| Contract | After a stated soak window with zero rollback event, the team removes legacy columns and tables from the live schema under a recorded approval. A backup taken before contract stays available. | Contract record after the soak window. |

Backward-compatible windows read Unknown. The soak window duration before contract reads Unknown. The dual-write overlap duration per store reads Unknown. The rollback expiry window per module reads Unknown. Placeholder owners: A9 with A7 for window values per module, recorded in the cutover record at first run. Writers set zero default window value in this document. A contract step with a missing window value records Blocked until the owner records the value.

Rollback duties follow the phase at failure in DATA-MIGRATION Section 2.7. An expand failure drops target tables in the test or staging scope. A backfill failure deletes target rows under the migration batch identity and writes a batch record. A verify failure holds cutover and keeps target rows in a non-live schema. A cutover failure before contract points reads and writes back at legacy stores and reconciles post-cutover writes through compensating records. Writers edit zero custody event in a rollback. A failure after contract needs a backup restore plus a re-migration plan, with A13 approval for a restore that reintroduces personal data past a deletion duty.

Data migration gates block cutover per module. Gate G-MIG-01 blocks on one orphan compartment row. Gate G-MIG-02 blocks on one unresolved duplicate holder. Gate G-MIG-03 blocks on one broken custody chain. Gate G-MIG-04 blocks on one cross-tenant reference and writes a security audit record. Gate G-MIG-05 blocks on one deleted row with zero disposition. Gate G-MIG-06 blocks on one secret value in a log or quarantine export until A12 reviews the record. Gate G-MIG-07 blocks on an unnamed count or sum difference. Gate G-MIG-08 blocks on one queued entry in a sending or queued state at cutover. A block record names the gate, the failing row count, the tenant scope, and the remediation owner.

Queued offline entries join the verify phase. A module cutover waits until queued entries for that module reach a recorded outcome or a conflict mark with a disposition, per the offline and error state model. A queued door intent executes zero door action after migration.

## 4. Configuration management

Writers hold configuration values apart from source code. A configuration value enters zero source file, zero commit, and zero build artifact. The pipeline reads each value from the environment scope at deploy time. OPS-SECRETS owns custody duties for secret configuration values. This section owns the non-secret configuration duties and the per-environment scope rule.

| Scope | Duty (Proposed) | Record |
|---|---|---|
| Each environment (development, staging, production) | A16 records one configuration scope per environment with a named owner role. A value change in an environment writes a change record with actor, time, prior value reference, and new value reference. Secret values ride under the OPS-SECRETS custody rules with zero value in the change record. | Configuration change record per environment |
| Staging parity | The staging scope carries the same configuration keys as the production scope. A key present in production and absent in staging blocks the staging deploy at Stage 7. | Key parity check line in the Stage 7 deploy record |
| Rollback | A configuration rollback restores the prior recorded value set per environment and writes a rollback record referencing the prior change record. | Rollback record in the configuration change log |

Environment names carry Proposed status. The environment and deployment strategy sibling owns topology, region, and network values. Deployment mode reads Unknown pending DEC-P00-03 in the canonical decision log, per DATA-MIGRATION Section 4.1. A configuration duty in this section holds in shape under either mode. Writers claim zero environment build-out from this document.

## 5. Feature flags

Writers propose a feature flag duty set. Writers record each duty as Proposed at issue. The flag store product, the flag evaluation location per service, and the per-tenant targeting rule each read Unknown. Placeholder owner: A16 with A7 input for the store and evaluation values, A12 review for the targeting rule.

| Duty | Rule (Proposed) | Status |
|---|---|---|
| Flag creation | A flag record names flag identifier, owner role, purpose, creation date, and target release candidate. A flag with zero owner role blocks enablement. | Proposed |
| Enablement | An operator enables a flag per environment scope and records actor, time, and scope. A tenant-scoped enablement records the tenant identity. | Proposed |
| Kill switch | A named operator role disables a flag in an emergency. Each kill-switch action writes an audit record with actor, time, flag identifier, prior state, and new state. A kill-switch action with zero audit record records Fail at QG-08 scope. | Proposed |
| Retirement | An owner retires a flag after the gated behaviour reaches a recorded default. A retirement record names the default value and the retiring release candidate. Writers remove zero flag while a tenant scope record still references the flag. | Proposed |
| Audit review | A16 reviews flag audit records per release candidate and attaches the review line to the QG-17 release record pack. | Proposed |

A flag state change expands zero tenant scope and zero role rights. A flag evaluation failure follows the service failure rule for the gated behaviour. Writers state zero flag default value per behaviour in this document. Behaviour owners record default values in the owning contract or module document.

## 6. Release approvals and waivers

Writers take the release approval chain from QA-GATES Section 8 and the waiver process from QA-GATES Section 7. This section states the pipeline wiring for both records.

The Release Manager assembles the release record pack at Stage 10: QG-01 to QG-16 verdicts on one candidate, filled evidence locations, defect counts by severity, and the waiver list with expiry dates checked at signing. A14 publishes the triage summary with open defects, severity rationale pointers, retest links, and the waiver expiry check. The consulted roles under DEC-RACI-10 (Product Owner, System Architect, A13, A10, Operations Lead, Information Security Lead) record responses with names and dates in the pack. The QA Lead records the release decision with approver name, date, approved version, and approval scope in the canonical decision log, per GOV-CHG Section 4. The Executive Sponsor signs each waiver in scope.

A waiver covers one gate or one defect on one release candidate. A waiver record carries waiver identifier, gate identifier, candidate identifier with version and commit, defect identifiers or placeholder identifier, scope, rationale, compensating measures, approver name, signature date, and expiry date, per QA-GATES Section 7. A waiver covers zero SEV-1 defect, converts zero Unknown threshold into an approved target, and converts zero Blocked hardware record into a pass. An expired waiver returns the gate verdict to Fail until a repair record or a renewal waiver lands. Maximum waiver duration reads Unknown in QA-GATES Section 10 (UK-08). Placeholder owner: Sponsor with the QA Lead.

A technical review pass confers zero stakeholder approval. A stakeholder approval covers the named version and scope and confers zero approval on later versions, per GOV-CHG Section 4. A chat message, a meeting note, and a draft document satisfy zero part of QG-17.

## 7. Pipeline security

Writers state five pipeline security duties. Each duty carries Proposed status at issue. Writers hold each mechanism value Unknown where a row states Unknown.

| Duty | Rule (Proposed) | Value status |
|---|---|---|
| Protected branches | Merges to release branches require a review record from a second named role and a passing Stage 3 and Stage 4 run on the merge candidate. Branch protection settings, required reviewer count, and force-push rules read Unknown. | Proposed; settings Unknown. Owner: A16 with A12 review. |
| Signed commits | Writers propose signed commits on release branches. Verification failure blocks source intake at Stage 1. Signing key custody rides under OPS-SECRETS. | Proposed; scheme Unknown. Owner: A12 with A16 input. |
| Signed artifacts | Stage 6 signs each build artifact before promotion. A deploy of an unsigned artifact records Fail at Stage 7. | Proposed; scheme Unknown. Owner: A12 with A16 input. OPS-SECRETS Section 6 owns the duty record. |
| CI service identity | The pipeline authenticates with a CI service account under a client credentials grant. The pipeline holds client identity and secret in the CI secret store. The pipeline reads each value from the environment at run time and holds zero secret value in logs or terminal output, per SEC-IDENTITY Section 2. | Proposed duty; token lifetime Unknown under SEC-010. |
| Pipeline audit | Each stage writes a run record with actor identity, candidate identifier, outcome, and UTC date. A run record with a missing part supports a Blocked verdict at best, per QA-GATES Section 3. | Proposed |

A signing value in this section approves zero build until the scheme owner records the mechanism in a decision record. OPS-SECRETS Section 9 lists each open value with an owner.

## 8. Target state gaps

| Item | Current state at baseline | Target state (Proposed) | Owner |
|---|---|---|---|
| Pipeline definitions | Zero tracked pipeline files | One pipeline per Section 2 with stage exit records | A16 |
| Build target | Zero product code manifests in the tracked repository | .NET 10 LTS target under ADR-016 Option A, status Proposed | A7; sponsor ruling under DEC-P00-03 reads Unknown |
| Migration windows | Zero recorded window values | Per-module soak, overlap, and rollback expiry values in cutover records | A9 with A7 |
| Feature flag store | Zero flag records | Flag lifecycle duties in Section 5 with audit records | A16 with A7; A12 review |
| Branch and signing controls | Zero recorded controls | Protected branches, signed commits, signed artifacts per Section 7 | A16 with A12 |

## 9. Traceability and status note

Writers trace Stage 2 to ADR-016 and DATA-MIGRATION Section 2.7. Writers trace Stage 3 to QG-04 and AC-041 in QA-GATES. Writers trace Stage 4 to QG-03 and AC-014. Writers trace Stage 5 to QG-05 to QG-08, TEN-01 to TEN-16, and AC-020 to AC-027. Writers trace Stage 6 to OPS-SECRETS. Writers trace Stage 8 to DATA-MIGRATION Sections 2.3, 2.5, and 2.7 and gates G-MIG-01 to G-MIG-08. Writers trace Stage 10 to QG-16, QG-17, DEC-RACI-10 in GOV-RACI, QA-GATES Sections 7 and 8, and GOV-CHG Section 4. Writers trace Section 7 to SEC-IDENTITY Section 2, SEC-010, and SEC-026.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark each stage and duty Proposed at issue. Execution evidence for this document: none. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect with A7-dotnet-backend-architect input | Initial Phase 13 draft: zero-pipeline current state, stage table Stages 1 to 10 with rollback and roll-forward duties and QG pointers, expand and contract migration safety with Unknown windows, per-environment configuration duties, Proposed feature flag lifecycle with kill-switch audit, DEC-RACI-10 release approval wiring with QA-GATES waiver pointer, and pipeline security duties | Pending A7, A12, and A0 review |
