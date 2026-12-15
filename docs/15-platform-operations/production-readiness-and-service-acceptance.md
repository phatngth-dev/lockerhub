---
id: OPS-READY
title: LockSys Production Readiness and Service Acceptance (OPS-READY)
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A16-cloud-devsecops-architect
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

# LockSys Production Readiness and Service Acceptance (OPS-READY)

Owner: A18-technical-documentation-engineer, A16-cloud-devsecops-architect review. Reviewers: A16-cloud-devsecops-architect, A12-security-architect, A14-qa-verification-engineer, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

Zero production exists at issue. The tracked repository holds zero production environment, zero deployed release, and zero production data at the baseline commit in the front matter. Each checklist row in Section 3 carries status Not run or Unknown at issue. Counts at issue: Pass 0, Waived 0. A row moves to Pass on its named evidence artifact. A row moves to Waived on an unexpired sponsor waiver record per Section 5. This checklist proves zero production readiness at issue.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 13 writers produce sibling documents in the same folder in the same run, covering observability and alerting, deployment and pipeline operation, secrets care, service ownership, backup and recovery, and runbooks RB-01 to RB-06. Writers reference sibling Phase 13 documents by identifier and title in words. Link checks on sibling Phase 13 files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A18 writes this document for Phase 13 activity 10: the production readiness and service acceptance checklist. A16 reviews the operational rows. Readers use this checklist to judge entry into production service for one named release candidate in one named production target. Acceptance at this checklist joins the release approval chain in Section 4. Service acceptance confers zero approval on a later candidate, a later version, or a second production target, per GOV-CHG Section 4.

Writers take gate pass conditions, evidence location patterns, waiver duties, and the release approval chain from the [quality gates and release criteria document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Sections 2 to 8. Writers take hardware entry gates E-01 to E-08 and manufacturer gates M-01 to M-04 as pointers from the [hardware integration and HIL testing document](../14-quality/hardware-integration-and-hil-testing.md) (QA-HIL) Sections 2 and 5. Writers take tenant isolation cases TEN-01 to TEN-16 from the [multi-tenancy and row-level security document](../07-data/multi-tenancy-and-rls.md) (DATA-TENANCY) through QA-GATES QG-05. Writers take approval evidence rules from [approval and change control](../00-governance/approval-and-change-control.md) (GOV-CHG) Sections 4 and 5 and accountable roles from the [decision rights and RACI document](../00-governance/decision-rights-and-raci.md) (GOV-RACI) row DEC-RACI-10. Writers take incident command roles from the [incident, problem, and change management document](incident-problem-and-change-management.md) (OPS-INCIDENT) in this folder. Writers mark each rule Proposed.

Scope in: checklist rows PR-01 to PR-16 in Section 3, each with criterion, evidence artifact, owner role, and status at issue; the acceptance sign-off chain in Section 4; and the waiver pointer in Section 5. Scope out: gate pass condition text (QA-GATES Section 4 owns the text), HIL scenario text and entry pass conditions (QA-HIL and the hardware test and acceptance plan own the text), alert threshold values and dashboard shapes (the observability sibling document owns the values), runbook step text (RB-01 to RB-06 own the steps), secrets mechanism design (the secrets sibling document owns the mechanism), and backup tooling selection (the backup and recovery sibling document owns the tooling). Each out-of-scope item enters this checklist as an evidence artifact duty.

## 2. How to use the checklist

The Release Manager assembles one checklist record per candidate per production target. Each row verdict uses the QA-GATES Section 2 vocabulary: Pass, Fail, Blocked, Not run, or Waived. A Waived verdict needs an unexpired waiver record per Section 5. A row with an Unknown threshold value records Blocked with the threshold identifier as the cause, per QA-GATES Section 2. A0 converts zero Unknown item into a pass per GOV-CHG Section 5.

Evidence artifacts use filled place holders from QA-GATES Section 3: `<candidate-id>` with version and commit, `<run-id>`, `<YYYYMMDD>` in UTC, `<wave-id>`, and `<model>-<firmware>`. Each artifact record carries the command or procedure identifier, the environment with service and device versions where the run records the versions, the outcome, the run date in UTC, and the artifact path, per QA-GATES Section 3. A stub result for a hardware-in-loop flagged criterion records Blocked. A chat message, a meeting note, and a draft document satisfy zero row.

Status values at issue hold a fixed meaning in Section 3. Not run means an execution or rehearsal duty exists and zero execution record exists. Unknown means a governing value, a person record, or a sibling artifact reads Unknown at issue. A row can leave Not run or Unknown status on the evidence artifact in the row. No row carries Pass status at issue.

## 3. Production readiness checklist

### 3.1 Group A: production target and evidence gates

**Table 1. Group A rows PR-01 to PR-04.**

| ID | Criterion | Evidence artifact | Owner role | Status at issue |
|---|---|---|---|---|
| PR-01 | Production target approved and recorded for the candidate. The record names the deployment mode decision, the production environment identity, and the accountable roles for operation. Deployment mode reads Unknown pending the DEC-RACI-02 decision (contradiction C-06 in GOV-RACI) | Decision log entry for DEC-RACI-02 plus production target record naming environment identity and operating roles | Executive Sponsor accountable per DEC-RACI-02; Operations Lead prepares the operating role lines | Unknown |
| PR-02 | Release gates QG-01 to QG-17 carry a verdict on the same candidate, at the level QA-GATES Section 4 names per gate. Zero verdict cites evidence from a second candidate | Release record pack per QA-GATES QG-17 with filled evidence locations for QG-01 to QG-16 and verdict lines per gate | Release Manager assembles; QA Lead accountable per DEC-RACI-10 | Not run |
| PR-03 | Wave regression complete for the candidate wave per QA-GATES QG-16 and Section 9: full in scope regression on one named candidate, zero open SEV-1 defects, and each open SEV-2 defect covered by an unexpired waiver or removed from candidate scope by sponsor decision | QG-16 regression record per wave plus triage summary with defect counts by severity per QA-GATES Section 6 | A14-qa-verification-engineer records; QA Lead confirms at QG-17 | Not run |
| PR-04 | Waiver register reconciled at signing date: each waived gate or defect carries waiver identifier, expiry date checked at signing, and zero expired waiver in the pack, per QA-GATES QG-17 | Waiver list lines in the release record with expiry dates and decision log pointers per Section 5 | A14 records; Executive Sponsor signs waivers in the canonical decision log | Not run |

### 3.2 Group B: hardware and HIL entry

**Table 2. Group B rows PR-05 to PR-06.**

| ID | Criterion | Evidence artifact | Owner role | Status at issue |
|---|---|---|---|---|
| PR-05 | HIL entry gates E-01 to E-08 pass for each model and firmware version in candidate scope, per the pointer in QA-HIL Section 2. Each gate record names manufacturer, model, controller revision, firmware version, and unit identifier where E-01 applies | Entry gate record per model and firmware version with one pass line per gate E-01 to E-08, filed before bench execution records cite the gates | A10-iot-hardware-architect with A14-qa-verification-engineer | Unknown. Zero bench unit and zero lab record exist at issue per QA-HIL Section 8 |
| PR-06 | Manufacturer gates M-01 to M-04 pass per exact model, document, and firmware version, per the pointer in QA-HIL Section 5. A missing evidence field records Unknown beside the claim and blocks bench reliance on the function | Manufacturer evidence record per model with M-01 to M-04 lines and dated source documents per claimed function | A10-iot-hardware-architect | Unknown |

Attended physical evidence under QA-GATES QG-10 and QG-11 rides in the PR-02 gate pack with per model and firmware run records. A pilot PASS for one model and firmware version carries zero claim for a second model or version, per QA-HIL M-04.

### 3.3 Group C: tenant isolation and security evidence

**Table 3. Group C rows PR-07 to PR-08.**

| ID | Criterion | Evidence artifact | Owner role | Status at issue |
|---|---|---|---|---|
| PR-07 | Tenant isolation pass records complete: the full TEN-01 to TEN-16 negative catalogue runs with per-tenant seed data per QA-GATES QG-05. Attacker pass count equals zero. Foreign rows returned equals zero across tokens, caches, jobs, exports, message topics, telemetry, logs, and backups. Each foreign attempt writes a security log entry naming both tenant identities and the actor | QG-05 run record per candidate with one result line per TEN case, returned foreign record counts per surface, and security log references | A14-qa-verification-engineer executes; Compliance Officer function (A13) approves per DEC-RACI-05; A12-security-architect reviews | Not run |
| PR-08 | Authorization, credential, and audit negative gates pass on the candidate: QG-06 zero protected content on denied actions with an audit record per actor in scope, QG-07 zero doors opened and zero sessions granted for revoked, locked, and expired presentations in the platform slice, and QG-08 zero credential values in logs, audit records, error responses, and previews with matched and missing audit counts reported | QG-06, QG-07, and QG-08 run records per candidate with per case result lines and count reports | A14 executes; Compliance Officer function (A13) approves per DEC-RACI-05 and DEC-RACI-06 | Not run. The QG-08 completeness rate line reads Blocked until the UK-03 denominator rule lands per QA-GATES Section 10 |

### 3.4 Group D: recovery and change safety

**Table 4. Group D rows PR-09 to PR-10.**

| ID | Criterion | Evidence artifact | Owner role | Status at issue |
|---|---|---|---|---|
| PR-09 | Restore drill record complete for the candidate: timed restore with backup set identity, failure declaration timestamp, restored service available timestamp, elapsed restore time from the two timestamps, data loss interval from the last durable point, record count reconciliation against the backup point, and post-restore tenant isolation checks including TEN-11, per QA-GATES QG-15. Governing RTO and RPO values read Unknown pending UK-05; the gate passes on record completeness | QG-15 timed restore record with drill identifier, timestamps, loss interval, reconciliation counts, and TEN-11 result lines | Operations Lead; Product Owner approval joins target values per QAS-08 in QA-GATES QG-15 | Not run |
| PR-10 | Rollback rehearsal record complete: a rehearsed rollback or roll-forward path runs on the named candidate in a production-like environment, with the decision trigger, executed steps, elapsed time, data reconciliation outcome, and tenant isolation recheck recorded. The rehearsal names the change record and the accountable role per OPS-INCIDENT Section 6 | Rollback rehearsal record citing candidate identifier, change record, trigger line, step log, elapsed times, and reconciliation counts | Release Manager with Operations Lead; QA Lead confirms release effect per DEC-RACI-10 | Not run |

### 3.5 Group E: observability and runbooks

**Table 5. Group E rows PR-11 to PR-12.**

| ID | Criterion | Evidence artifact | Owner role | Status at issue |
|---|---|---|---|---|
| PR-11 | Observability alerts armed: each ALERT row in the observability and alerting sibling document (OPS-OBS, Phase 13 parallel work, title in words) carries an enabled rule in the production monitoring configuration, a test firing record, and a routed role per OPS-INCIDENT Table 4. Threshold values with Unknown labels in OPS-OBS arm as record duties and carry zero pass claim on the threshold | Alert arming register with one line per ALERT row: rule identifier, configuration reference, test firing record, routed role, and threshold status | A15-performance-sre-engineer with A16-cloud-devsecops-architect | Unknown. Zero monitoring configuration exists in the tracked repository at issue |
| PR-12 | Runbooks RB-01 to RB-06 present: an index record maps each runbook identifier RB-01 to RB-06 to a document title, an owner role, a review date, the ALERT rows and incident steps the runbook covers, and a rehearsal or tabletop record per runbook. Runbook step text lives in the RB documents (Phase 13 parallel work, titles in words) | Runbook index record with six identifier lines plus one rehearsal record reference per runbook | Operations Lead with A16-cloud-devsecops-architect | Documents present (RB-01 to RB-06). Rehearsal or tabletop record per runbook: Unknown |

### 3.6 Group F: secrets, rota, and process operation

**Table 6. Group F rows PR-13 to PR-15.**

| ID | Criterion | Evidence artifact | Owner role | Status at issue |
|---|---|---|---|---|
| PR-13 | Secrets rotation rehearsed: a rotation rehearsal runs per secret class in a production-like environment. The record names the secret class, the rotation steps, the denial result for the old credential, the acceptance result for the new credential, and zero secret values. Mechanism design lives in the secrets and supply chain sibling document (Phase 13 parallel work, title in words) | Rotation rehearsal record per secret class with step log and denial and acceptance lines | A12-security-architect with A16-cloud-devsecops-architect | Not run |
| PR-14 | Support rota staffed by role for the first operating period: the rota record names role coverage per shift for Incident Commander, Operations Lead cover, Support Agent and Support Lead cover, ACT-03 site contact, ACT-10 device contact, and A12 security contact. Person names read Unknown until the Sponsor records names in the canonical decision log per GOV-RACI Section 6. Contact value per role (channel or alias at reference level, zero secret value): Unknown pending the roster record, owner Operations Lead. Each uncovered shift records a named gap with an owner role | Rota record per operating period with role lines, shift coverage lines, gap lines, and decision log pointer for person names | Operations Lead; Sponsor records person names | Unknown |
| PR-15 | Incident, problem, and change process armed in tooling: the incident system holds the declaration record fields, the SEV and SEC-IR tier lines, the communication log, the problem record, and the change record from OPS-INCIDENT Sections 2, 3, 5, and 6, with the canonical decision log as the approval record store | Tooling configuration record with field lists per record type and one test incident record walked from detection to post-incident review | Incident Commander role prepares; Operations Lead accountable per DEC-RACI-11 | Unknown. Zero production tooling record exists at issue |

### 3.7 Group G: service acceptance

**Table 7. Group G row PR-16.**

| ID | Criterion | Evidence artifact | Owner role | Status at issue |
|---|---|---|---|---|
| PR-16 | Service acceptance sign-off chain complete per Section 4: consulted responses recorded, waiver signatures in the decision log for each waived row, QA Lead release decision recorded, and informed roles notified with the decision log pointer | Release record per QA-GATES QG-17 plus decision log entry pointer, with PR-01 to PR-15 verdict lines attached | QA Lead accountable and Release Manager responsible per DEC-RACI-10 | Not run |

## 4. Acceptance sign-off chain

DEC-RACI-10 assigns release approval in GOV-RACI: Accountable QA Lead; Responsible Release Manager; Consulted Product Owner, System Architect, A13-privacy-compliance-specialist, A10-iot-hardware-architect, Operations Lead, and Information Security Lead; Informed Executive Sponsor, Steering Committee, Support Lead, and Customer Success Lead. Evidence artifact: release record with gate evidence. Forum: release and change approval. Table 8 states the chain steps for service acceptance. QA-GATES Section 8 owns the same chain for release approval; this section binds the chain to the PR rows.

**Table 8. Sign-off chain steps.**

| Step | Actor role | Action and record |
|---|---|---|
| 1. Assemble | Release Manager | Checklist record with PR-01 to PR-15 verdict lines, linked evidence artifacts, defect counts by severity, and waiver list |
| 2. Summarise | A14-qa-verification-engineer | Triage summary per QA-GATES Section 6 with open defects, severity rationale pointers, retest links, and waiver expiry check at signing date |
| 3. Consult | Product Owner, System Architect, A13, A10, Operations Lead, Information Security Lead | Consulted responses recorded in the release record with role names and dates |
| 4. Sign waivers in scope | Executive Sponsor | Waiver signatures in the canonical decision log per Section 5 for each waived gate, defect, or PR row |
| 5. Decide | QA Lead | Service acceptance decision with approver name, date, approved candidate version, production target, and approval scope in the canonical decision log per GOV-CHG Section 4 |
| 6. Inform | QA Lead through the Release Manager | Decision log pointer sent to Executive Sponsor, Steering Committee, Support Lead, and Customer Success Lead |

A technical review pass confers zero stakeholder approval. A stakeholder approval covers the named candidate and production target and confers zero approval on later versions, per GOV-CHG Section 4. A chain record with an open SEV-1 defect, an expired waiver, a missing consulted response, or a PR row at Not run, Unknown, Blocked, or Fail without a waiver record under Section 5 records Fail for PR-16. A row at Waived carries the waiver identifier and expiry date beside the verdict.

## 5. Waiver pointer

Waiver rules live in QA-GATES Section 7. Writers restate zero waiver rule in place of the QA-GATES text. A waiver record in the canonical decision log carries waiver identifier in the pattern `WVR-QG-<number>-<candidate-id>`, gate or PR row identifier, candidate identifier with version and commit, defect identifiers or Unknown placeholder identifier, scope, rationale, compensating measures, approver name, signature date, and expiry date. A waiver with a missing field grants zero gate effect.

Waiver limits per QA-GATES Section 7: a waiver covers zero SEV-1 defect, converts zero Unknown threshold into an approved target, claims zero WCAG compliance under QG-12, and converts zero Blocked hardware record into a pass. Maximum waiver duration reads Unknown pending UK-08 in QA-GATES Section 10. An expired waiver returns the row verdict to Fail until a repair record or a renewal waiver lands. A sponsor scope decision removes a claim from candidate scope and records the removed claim, the affected gates and PR rows, and the candidate identifier; a removed claim receives zero pass verdict.

## 6. Open decisions

**Table 9. Open decisions.**

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Deployment mode and production target approval (DEC-RACI-02, contradiction C-06) | Executive Sponsor | PR-01 reads Unknown until the decision log entry lands |
| 2 | Governing RTO and RPO values and recovery mechanism (QA-GATES UK-05, REC-01 to REC-03) | Operations Lead with Product Owner approval | PR-09 passes on record completeness. Target verdicts wait for values |
| 3 | Maximum waiver duration (QA-GATES UK-08) | Sponsor with the QA Lead | Section 5 expiry checks use the expiry date on each signed waiver |
| 4 | Audit completeness denominator rule (QA-GATES UK-03) | A9-data-multitenancy-architect with the Compliance Officer function | PR-08 rate line reads Blocked until the rule lands |
| 5 | Rota person names and first operating period dates | Operations Lead; Sponsor records names in the canonical decision log | PR-14 reads Unknown on person lines until names land |
| 6 | ALERT threshold values in OPS-OBS and RB-01 to RB-06 titles and step content | A15-performance-sre-engineer for alerts; Operations Lead for runbooks | PR-11 and PR-12 carry record duties in shape. Values and titles wait for sibling records |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 7. Evidence and status note

Writers mark each rule in this document Proposed at issue on 2026-12-15. Execution evidence for PR-01 to PR-16: Not run or Unknown per row in Section 3. Production evidence in the tracked repository: none. Writers claim zero gate pass, zero drill completion, zero rehearsal completion, and zero acceptance decision in this document.

Writers trace Group A to QA-GATES Sections 4, 6, 7, and 8 and GOV-RACI DEC-RACI-02 and DEC-RACI-10. Writers trace Group B to QA-HIL Sections 2, 5, and 8 and QA-GATES QG-10 and QG-11. Writers trace Group C to QA-GATES QG-05, QG-06, QG-07, and QG-08, DATA-TENANCY TEN-01 to TEN-16, and GOV-RACI DEC-RACI-05 and DEC-RACI-06. Writers trace Group D to QA-GATES QG-15, OPS-INCIDENT Section 6, and GOV-RACI DEC-RACI-10 and DEC-RACI-11. Writers trace Group E to OPS-INCIDENT Sections 2 and 3 and the OPS-OBS sibling by title in words. Writers trace Group F to SEC-IR custody duties, GOV-RACI Section 6, and OPS-INCIDENT Sections 2, 5, and 6. Writers trace Group G and Section 4 to GOV-RACI DEC-RACI-10, QA-GATES Section 8, and GOV-CHG Section 4. Writers trace Section 5 to QA-GATES Section 7.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 13 draft (OPS-READY): production readiness checklist PR-01 to PR-16 in seven groups with criterion, evidence artifact, owner role, and Not run or Unknown status at issue, zero-production statement, DEC-RACI-10 acceptance sign-off chain, and QA-GATES waiver pointer | Pending A16, A12, A14, and A0 review |
