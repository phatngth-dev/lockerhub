---
id: QA-GATES
title: LockSys Quality Gates and Release Criteria
status: draft
owner: A14-qa-verification-engineer
reviewers:
  - A15-performance-sre-engineer
  - A5-enterprise-system-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "f6bc967e381799a89dca0b179b26346e07c1f682"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29119 series
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Quality Gates and Release Criteria (QA-GATES)

Owner: A14-qa-verification-engineer. Reviewers: A15-performance-sre-engineer, A5-enterprise-system-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. The tracked repository holds zero product implementation evidence at the baseline commit in the front matter. Writers claim zero gate pass, zero test result, and zero measured value in this document. Execution evidence reads Unknown for every gate in Section 4.

## 1. Purpose and scope

A14 uses this document for Phase 12 activity 9: create release quality gates and a defect severity and triage model. The Phase 12 acceptance criteria require release gates with an objective and auditable form. Section 4 gives each gate a countable pass condition or an Unknown-threshold placeholder with a named owner. Section 4 also names an evidence location pattern for each gate. A future run record fills the pattern. This document holds patterns and zero values at issue.

Scope in: gate maturity levels GM0 to GM3 (distinct from test levels L0-L4 in QA-STRATEGY), gates QG-01 to QG-17, the defect severity model SEV-1 to SEV-4, triage duties, the waiver process, the release approval chain, regression duties per release wave, and the Unknown-threshold register. Scope out: test procedure writing, test case catalogues, environment build-out, and target approval. Sibling Phase 12 documents own those areas: the quality management plan, the test strategy, test levels and coverage, test environment and data, the functional and domain test catalogue, hardware integration and HIL testing, tenant isolation and security testing, accessibility and usability testing, the performance, load and soak test plan, and the resilience and recovery test plan. This document names the gates that judge evidence from those siblings. Sibling documents own the evidence content.

Writers take release wave order, module groups, and wave entry and exit criteria from [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) (PROD-STRAT). Writers take acceptance criteria, negative cases, and hardware-in-loop flags from the [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT). Writers take phase gate mapping and approval evidence rules from [approval and change control](../00-governance/approval-and-change-control.md) (GOV-CHG). Writers take approver roles from the [decision rights and RACI](../00-governance/decision-rights-and-raci.md) (GOV-RACI), release approval at DEC-RACI-10. Writers take response measures and target status from the [quality attribute scenarios](../05-architecture/quality-attribute-scenarios.md) (ARCH-QAS). Writers take the tenant negative catalogue TEN-01 to TEN-16 from the [multi-tenancy and row-level security document](../07-data/multi-tenancy-and-rls.md) (DATA-TENANCY) and threat pointers from the [threat model](../12-security/threat-model.md) (SEC-THREAT). Writers take Phase 12 entry constraints from Section 12 of the [Phase 11 handoff](../../_handoffs/PHASE-11-handoff.md). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

## 2. Gate levels and verdicts

Writers assign each gate one level. A release candidate passes a gate at the level the gate table names. A release claim counts a gate record at a lower level as evidence for a higher level gate in zero case.

| Level | Name | Evidence the level accepts |
|---|---|---|
| GM0 | Documentation and governance | Checker output, traceability inspection, decision log entries |
| GM1 | Local build | Unit, component, and contract runs in a local or CI build environment |
| GM2 | Integration system | API, database, broker, cache, job, export, and provider-stub runs with seeded tenant data |
| GM3 | Physical and operational | Attended device lab runs, performance environment runs, timed recovery drills |
| GM4 | Release candidate | Full in scope regression on one named release candidate, plus the release record |

Writers record one verdict per gate per release candidate: Pass, Fail, Blocked, Not run, or Waived. GOV-CHG Section 5 bars A0 from converting an Unknown item into a pass. Writers apply the same bar in this document. A gate with an Unknown threshold records Pass or Fail against this document in zero case. The gate record carries the Unknown label, the placeholder owner named in Section 4, and a verdict of Blocked with the missing threshold as the cause. Section 10 lists each Unknown threshold. A Waived verdict requires a waiver record under Section 7 with an unexpired expiry field. An expired waiver returns the gate verdict to Fail until the owner records a repair or a renewal waiver.

GOV-CHG Section 5 maps phase gates to evidence sections. Section 8 of that map covers testing and operations quality: test design, test execution, pass or fail evidence, defect closure, and stakeholder acceptance stay separate records. Writers hold the same separation in Section 4. A gate record names the run, the result, the defect links, and the acceptance record as four distinct artifacts or four distinct parts of one run record with separate headings.

## 3. Evidence location patterns

Every gate in Section 4 names an evidence location pattern. A pattern holds place holders. Writers fill place holders from run records at execution time. Patterns in this document contain zero run values at issue.

| Place holder | Meaning |
|---|---|
| `<candidate-id>` | Release candidate identifier with version and commit in the run record header |
| `<run-id>` | Run identifier unique per gate execution |
| `<YYYYMMDD>` | Run date in UTC, eight digits |
| `<wave-id>` | Wave identifier from PROD-STRAT Section 4 |
| `<model>-<firmware>` | Hardware model and firmware version per DEC-RACI-07 |

A run record carries five parts per AC-CAT Section 2: the exact command or procedure identifier, the environment with service and device versions where the run records them, the outcome, the run date in UTC, and the artifact path. A run record with a missing part supports a Blocked verdict at best. A hardware-in-loop flagged criterion with a stub result records Blocked per AC-CAT Section 8. A stub result supports a pass verdict for physical behaviour in zero case.

## 4. Release quality gates

### 4.1 Gate table

| ID | Gate | Level | Criterion or Unknown-threshold placeholder | Evidence location pattern | Approver role per GOV-RACI |
|---|---|---|---|---|---|
| QG-01 | Documentation gate | GM0 | Pass requires `python3 docs/tools/check_docs.py` output ending `OVERALL: PASS` on the candidate commit, with zero FAIL lines. A0 records the command, the output path, the date, and the scope per GOV-CHG Section 5. | `docs/14-quality/evidence/QG-01-doc/<candidate-id>-<run-id>.md` | Documentation Architect (A0), DEC-RACI-13 |
| QG-02 | Traceability gate | GM0 | Pass requires zero in scope requirements without a criterion link or a recorded deferral with owner and reason, per AC-009 and AC-010. The count of 90 baseline identifiers FR-001 to FR-090 stands preserved in the count report. | `docs/14-quality/evidence/QG-02-trace/<candidate-id>-<run-id>.md` | Documentation Architect (A0), DEC-RACI-13, with Requirements Engineer (A4) |
| QG-03 | Contract gate | GM1 | Pass requires zero contract failures across published paths: each response validates against the published OpenAPI contract, each error uses `application/problem+json` with matching type URI, status, and error code, and zero credential values appear in problem detail text, per AC-014. | `docs/14-quality/evidence/QG-03-contract/<candidate-id>-<run-id>.md` | System Architect, with A5-enterprise-system-architect review; release effect under DEC-RACI-10 |
| QG-04 | Unit and component gate | GM1 | Threshold: Unknown. Pass condition at issue: the run record reports executed test counts and the executed coverage figure from the run, with the source target of more than 80 percent labelled Proposed target per AC-041. Placeholder owner: A14-qa-verification-engineer. Approver for the threshold value: Sponsor, pending a decision log entry. A run with no executed counts records Blocked. | `docs/14-quality/evidence/QG-04-unit/<candidate-id>-<run-id>.md` | QA Lead for release effect, DEC-RACI-10; threshold approver Sponsor, pending |
| QG-05 | Tenant isolation gate | GM2 | Pass requires the full TEN-01 to TEN-16 negative catalogue run with per-tenant seed data per DATA-TENANCY Section 7 and AC-021: every attempt returns deny (`tenant_mismatch` for a path mismatch, `not_found` for a foreign identifier), foreign rows returned equals zero across tokens, caches, jobs, exports, message topics, telemetry, logs, and backups, and each attempt writes a security log entry naming both tenant identities and the actor. Attacker pass count equals zero. A single foreign row, a single returned foreign record, or a missing security log entry on a foreign attempt records Fail and raises a SEV-1 defect per Section 5. | `docs/14-quality/evidence/QG-05-tenant-isolation/<candidate-id>-<run-id>.md` | Compliance Officer (A13 function), DEC-RACI-05; execution A14, security review A12 |
| QG-06 | Authorization negative gate | GM2 | Pass requires zero protected content returned on denied actions: each denied action returns HTTP 403 at the API with an audit record per AC-020, and zero custody content appears in an uncleared evidence denial per AC-022. The run record lists one visible case and one denied case per actor ACT-01 to ACT-12 in the role matrix scope. | `docs/14-quality/evidence/QG-06-authorization/<candidate-id>-<run-id>.md` | Compliance Officer (A13 function), DEC-RACI-05; execution A14 |
| QG-07 | Credential negative gate, platform slice | GM2 | Pass requires zero doors opened and zero sessions granted for revoked, locked, and expired presentations in the platform slice per AC-023 and AC-024, and a fail-closed denial with a queued denial event for the offline presentation in the platform slice per AC-026 under the Proposed fail-closed default. Lockout counts, revocation session termination, and the bounded lag outcome for a revoked credential presented offline each appear in the run record. The attended device slice of AC-024 and AC-026 runs under QG-10. | `docs/14-quality/evidence/QG-07-credential/<candidate-id>-<run-id>.md` | Compliance Officer (A13 function), DEC-RACI-05; execution A14 |
| QG-08 | Audit and redaction gate | GM2 | Pass requires zero credential values in logs, audit records, error responses, and previews per AC-027, zero successful custody event update or delete attempts under every application role, and a matched and missing count report per ARCH-QAS QAS-10. Completeness rate threshold: Unknown. The expected-event denominator reads Unknown in KPI-10 until the owner in Section 10 records the denominator rule. Placeholder owners: A9 with the Compliance Officer function. A run with matched and missing counts and an Unknown denominator records Blocked on the rate line and Pass or Fail on the zero-secret and zero-update lines. | `docs/14-quality/evidence/QG-08-audit/<candidate-id>-<run-id>.md` | Compliance Officer (A13 function), DEC-RACI-05 and DEC-RACI-06 |
| QG-09 | Duplicate, replay, and idempotency gate | GM2 | Pass requires one actuation and one business effect per correlation identity and zero duplicate business records in run data per AC-025, deduplication on the event identifier for webhook deliveries per AC-017, and zero platform door commands retained per AC-015. A second business record for one correlation identity records Fail and raises a defect at SEV-1 or SEV-2 per Section 5 on the observed effect. | `docs/14-quality/evidence/QG-09-duplicate/<candidate-id>-<run-id>.md` | System Architect, with A5-enterprise-system-architect review; security consulted A12; release effect under DEC-RACI-10 |
| QG-10 | Hardware-in-loop safety gate | GM3 | Pass requires attended lab records per model and firmware version for the physical slice: zero custody steps complete on a wrong-compartment report or an occupancy mismatch per AC-031, zero custody completions and zero second commands on a door jam per AC-033, zero latch energisation on a late command at the controller per AC-024, and zero doors opened on a disconnected presentation per AC-026. Each record names manufacturer, model, controller revision, and firmware. A stub record for a flagged criterion records Blocked per AC-CAT Section 8. | `docs/14-quality/evidence/QG-10-hil-safety/<candidate-id>-<model>-<firmware>-<run-id>.md` | IoT and Hardware Architect (A10), DEC-RACI-07, per exact model, document, and firmware version |
| QG-11 | Hardware-in-loop identity gate | GM3 | Pass requires attended enrolment records per model and firmware version per AC-016: the one-time provisioning token burns at issue, a replayed token fails enrolment, one certificate binds to one tenant, one facility, and an enumerated locker set, a publication outside the bound set rejects, and a decommissioned controller credential fails broker connection. Certificate expiry and rotation values read Unknown in the enrolment record until the device profile record states values. | `docs/14-quality/evidence/QG-11-hil-identity/<candidate-id>-<model>-<firmware>-<run-id>.md` | IoT and Hardware Architect (A10), DEC-RACI-07 |
| QG-12 | Accessibility gate | GM2 (test levels L2, L3 kiosk slice) | Candidate target status: WCAG 2.2 AA stands as candidate pending the C-71 decision record per AC-037 and the Phase 11 handoff Section 6. Pass on the candidate criteria requires per screen keyboard records per AC-034 with each scan violation recorded as a defect, per frame scaling, label, audio, and contrast records per AC-035, and a commissioning record per unit per AC-036 at a count of at least 5 percent compliant lockers and at least one per type. Zero records claim WCAG compliance before the decision record lands. A scan result supports no compliance claim. The governing version threshold reads Unknown until Legal Counsel records the applicability decision under DEC-RACI-12 with the Sponsor and QA. | `docs/14-quality/evidence/QG-12-accessibility/<candidate-id>-<screen-or-unit>-<run-id>.md` | Legal Counsel for standards applicability, DEC-RACI-12; QA Lead for gate verdict, DEC-RACI-10 |
| QG-13 | Performance baseline gate | GM3 | Baseline-first rule: the first executed run per workload row sets the baseline record. Pass requires a complete baseline record per in scope row with workload, percentile, measurement boundary, environment definition, tool, dataset size, duration, warmup, and sample size recorded, or an explicit Unknown label with a reason per AC-038 and AC-039. A baseline record with an Unknown workload supports no evidence claim per ARCH-QAS Section 3. This gate passes on record completeness. This gate gives zero target verdicts. | `docs/14-quality/evidence/QG-13-performance-baseline/<candidate-id>-<workload-row>-<run-id>.md` | A15-performance-sre-engineer with A14 for record completeness; target approver Sponsor, pending |
| QG-14 | Performance target gate | GM4 (test level L4) | Thresholds: Unknown. Source figures in ARCH-QAS stand as Proposed targets with zero approval at issue, including the credential validation p95 target in QAS-01 and the concurrent device count in QAS-03. Pass requires a sponsor decision log entry that approves a target value, workload, percentile, boundary, and window per row, plus a run record measured against the approved row. Placeholder owners: Sponsor as approver, A15 with A14 as record owners. A verdict that cites a Proposed source figure as an approved target records Fail. | `docs/14-quality/evidence/QG-14-performance-target/<candidate-id>-<workload-row>-<run-id>.md` | Executive Sponsor for target approval, pending decision log entry; A15 and A14 record owners |
| QG-15 | Recovery gate | GM3 | Pass requires a timed restore record per release candidate: backup set identity, failure declaration timestamp, restored service available timestamp, elapsed restore time from the two timestamps, data loss interval from the last durable point to the failure point, record count reconciliation against the backup point, and post-restore tenant isolation checks including TEN-11 per ARCH-QAS QAS-08. Proposed targets RTO under 4 hours, RPO under 5 minutes, and daily backup cadence stand as Proposed targets at issue. The gate passes on record existence and completeness. A target verdict requires Operations Lead approval with Product Owner approval per QAS-08, pending. | `docs/14-quality/evidence/QG-15-recovery/<candidate-id>-<drill-id>-<run-id>.md` | Operations Lead, with Product Owner approval for target values; incident authority DEC-RACI-11 |
| QG-16 | Wave regression gate | GM4 (test level L4) | Pass requires a full regression run on one named release candidate covering each in scope acceptance criterion for the wave per PROD-STRAT Section 4, zero open SEV-1 defects, each open SEV-2 defect covered by an unexpired waiver under Section 7 or removed from the candidate scope by a sponsor decision, and a pass record per acceptance criterion. Section 9 lists the regression set per wave. | `docs/14-quality/evidence/QG-16-regression-<wave-id>/<candidate-id>-<run-id>.md` | QA Lead, DEC-RACI-10 |
| QG-17 | Release approval gate | GM4 (test level L4) | Pass requires a release record with gate evidence per DEC-RACI-10: verdicts for QG-01 to QG-16 on the same candidate, defect counts by severity with defect record links, waiver identifiers with expiry dates checked at signing, and zero expired waivers. The record names approver, date, approved version, and approval scope per GOV-CHG Section 4. A chat message, a meeting note, and a draft document satisfy zero part of this gate. | `docs/14-quality/evidence/QG-17-release/<candidate-id>-<YYYYMMDD>.md` plus the decision log entry pointer | QA Lead accountable, Release Manager responsible, DEC-RACI-10 |

### 4.2 Reading rules for the gate table

A gate verdict cites the evidence location pattern with place holders filled. A verdict with a pattern and zero filled place holders records Not run. A14 records the verdict summary per candidate in the triage register under Section 6. The Release Manager assembles the release record under Section 8. A0 maps gate evidence to phase gate sections at a phase gate per GOV-CHG Section 5 and records Pass, Fail, Not run, or Not applicable with a reason per section. A0 converts no Unknown item into a pass.

Gate QG-05 carries a zero-tolerance rule. Writers phrase the rule as an attacker pass count of zero: a negative isolation case passes for the attacker when foreign data returns, a foreign write lands, or a denial log entry shows zero entries for the attempt. Each attacker pass raises a SEV-1 defect and fails QG-05. Writers record the TEN case identifier, the surface, the two tenant identities from seed data, and the returned record count in the defect record.

## 5. Defect severity model

Writers assign severity from observed outcomes in run records. Impact adjectives assign zero severity. A triage record quotes the observed outcome, the gate, the criterion, and the evidence location pattern with place holders filled.

| ID | Release effect | Assignment criteria | Examples from AC-CAT and ARCH-QAS |
|---|---|---|---|
| SEV-1 | Blocking. Release stops. A waiver grants no release with an open SEV-1 defect under Section 7. | The run record shows a safety or tenant-escape outcome, a credential secret disclosure, or a second physical or business effect for one identity. | Foreign tenant data returns in any TEN-01 to TEN-16 case. A revoked, expired, or offline credential opens a door in AC-023, AC-024, or AC-026. A wrong-compartment actuation or an occupancy mismatch actuation lands in AC-031. A duplicate command produces a second actuation or a second custody record in AC-025. A PIN, QR payload, token, or client secret appears in a payload, log, audit record, or problem detail in AC-007 or AC-027. One person completes an emergency opening under the Proposed dual control default in AC-028. |
| SEV-2 | Blocking unless an unexpired sponsor waiver covers the defect or a sponsor decision removes the affected claim from the candidate scope. | The run record shows a core journey, contract, or audit failure with zero safety or tenant-escape outcome, or a required evidence record missing at the candidate gate. | A deposit to pickup step completes zero times in AC-011 with no hardware confirmation path recorded. A published path fails contract validation in AC-014. A revocation leaves an active session alive in AC-023. A mutation count exceeds the matched audit count in QAS-10. A hardware-in-loop flagged criterion records Blocked at QG-10 or QG-11 with no attended record. A task critical screen records a keyboard trap in AC-034 under the candidate criteria. |
| SEV-3 | Non-blocking with an open defect record, a named owner role, and a target wave or candidate named in the triage record. QG-16 lists open SEV-3 defects in the regression record. | The run record shows a degraded outcome with a recorded alternate path, a recorded failure state, or a counts-only result on a metric with an Unknown threshold. | A notification delivery failure records the failure state and completes through the alternate channel where the rule states one per AC-007. A replay run reports lost and duplicate counts on QAS-04 with zero loss bound approved. A scan violation stands open as a defect under QG-12 with the screen task still completable through a recorded path. |
| SEV-4 | Non-blocking. The triage record names an owner role and a fix candidate or a deferral reason. | The run record or an inspection record shows a wording, layout, or documentation defect with zero task block, zero contract effect, and zero evidence effect. | A label wording defect with the action still named in text per AC-035. A documentation link or wording defect with a checker record under QG-01. A visual defect outside price, locker identity, and expiry display per AC-035. |

A safety outcome raises SEV-1. A tenant-escape outcome raises SEV-1. Triage preference downgrades zero severity. A14 records a downgrade from SEV-1 or SEV-2 with the new observed outcome, the retest record link, and the consulted role name. A12 consults on security and tenant outcomes. A10 consults on hardware outcomes. A13 consults on privacy and credential outcomes.

## 6. Triage duties

A14-qa-verification-engineer owns triage. The QA Lead holds release accountability under DEC-RACI-10. A14 records triage decisions and the QA Lead signs the release record. Writers hold the two roles apart in each record. Accountability for release stays with the QA Lead. Execution of triage sits with A14.

Daily triage cadence: Proposed. Writers record the cadence as a proposal at issue. The cadence value carries zero approval until the Sponsor records a cadence decision in the canonical decision log. Response clocks for each severity tier read Unknown until the same decision lands. Placeholder owners: QA Lead with A14 for clock values, Sponsor as approver.

| Duty | Owner role | Record |
|---|---|---|
| Open a defect record from a run record, an inspection record, or a scan result, with gate ID, criterion ID, evidence location, and observed outcome quoted | A14 | Defect record at `docs/14-quality/evidence/triage/defects/<defect-id>.md` |
| Assign an initial severity under Section 5 and name the consulted role for safety, security, tenant, and hardware outcomes | A14, with A12, A10, or A13 as consulted per outcome class | Severity and rationale lines in the defect record |
| Assign a fix owner role and a target candidate or wave | A14 records; fix owner role accepts in the defect record | Owner and target lines in the defect record |
| Link the defect to requirement, criterion, TEN case, QAS row, or gate rows touched | A14 | Link lines in the defect record |
| State the gate effect: gate blocked, waiver required, or gate pass with open defect listed | A14; A0 records gate effect at a phase gate | Gate effect line in the defect record and verdict summary per candidate |
| Escalate a SEV-1 defect to the QA Lead and the consulted role before the next gate verdict on the affected gate | A14 | Escalation line with date in the defect record |
| Close a defect on a linked retest record on a named candidate with the same criterion, or record a scope-removal decision with sponsor signature | A14 owns closure; QA Lead confirms at QG-17 | Retest evidence location in the defect record |
| Publish the per candidate defect count by severity and the waiver list with expiry dates for QG-16 and QG-17 | A14 with the Release Manager | Triage summary at `docs/14-quality/evidence/triage/<candidate-id>-<YYYYMMDD>.md` |

A defect closes on a retest record. A fix claim, a commit reference, and a code review record each close zero defect. A retest record that reproduces the observed outcome keeps the severity and reopens the gate effect line with a new date.

## 7. Waiver process

A waiver covers one gate or one defect on one release candidate. A sponsor-signed waiver record in the canonical decision log authorizes the release effect stated in the waiver. Writers record each waiver as an append-only entry per GOV-CHG Section 3. A renewal waiver supersedes the prior waiver with a pointer to the prior identifier. Writers keep the prior text intact.

| Step | Actor | Action and record |
|---|---|---|
| 1. Request | A14, with the gate approver role from Section 4 | File a waiver request naming gate ID, defect IDs or Unknown threshold placeholder, candidate identifier, scope, rationale, compensating measures, and a proposed expiry date |
| 2. Review | QA Lead, gate approver role, and consulted roles for the outcome class | Record agreement or refusal with names and dates in the request record |
| 3. Sign | Executive Sponsor | Sign the waiver in the canonical decision log with approver name, signature date, approved scope, and expiry date |
| 4. Record | A14 | Enter waiver identifier, gate effect, and expiry date in the triage register and the QG-17 release record |
| 5. Monitor | A14 | Check the expiry date at each gate verdict. At expiry the gate returns to Fail until a repair record or a renewal waiver lands |
| 6. Close | A14 with QA Lead confirmation | Close the waiver on a repair and retest record, a scope-removal decision, or a superseding waiver, each with a decision log pointer |

Mandatory waiver fields: waiver identifier in the pattern `WVR-QG-<number>-<candidate-id>`, gate ID, candidate identifier with version and commit, defect identifiers or placeholder identifier from Section 10, scope in or out, rationale, compensating measures, approver name, signature date, and expiry date. A waiver with a missing field grants zero gate effect.

Expiry rule: the expiry date field carries a value on each signed waiver. The maximum waiver duration reads Unknown at issue. Placeholder owner: Sponsor with the QA Lead. Writers set zero default duration in this document. An expiry trigger alternative carries a named candidate identifier or a named decision log entry in place of a date, with the Sponsor signature covering the trigger text.

Waiver limits: a waiver covers zero SEV-1 defect, converts zero Unknown threshold into an approved target, claims zero WCAG compliance under QG-12, and converts zero Blocked hardware record into a pass. A sponsor scope decision removes a claim from the candidate scope. A scope decision records the removed claim, the affected gates, and the candidate identifier. A removed claim receives zero pass verdict.

## 8. Release approval chain

DEC-RACI-10 assigns release approval in GOV-RACI: Accountable QA Lead, Responsible Release Manager, Consulted Product Owner, System Architect, Privacy and Compliance Specialist (A13), IoT and Hardware Architect (A10), Operations Lead, and Information Security Lead. Informed roles: Executive Sponsor, Steering Committee, Support Lead, and Customer Success Lead. Evidence artifact: release record with gate evidence. Forum: release and change approval.

| Step | Actor role | Record |
|---|---|---|
| 1. Assemble | Release Manager | Release record pack with QG-01 to QG-16 verdicts on one candidate, filled evidence locations, defect counts by severity, and waiver list |
| 2. Summarise | A14 | Triage summary with open defects, severity rationale pointers, retest links, and waiver expiry check at signing date |
| 3. Consult | Product Owner, System Architect, A13, A10, Operations Lead, Information Security Lead | Consulted responses recorded in the release record pack with names and dates |
| 4. Decide | QA Lead | Release decision with approver name, date, approved version, and approval scope in the canonical decision log per GOV-CHG Section 4 |
| 5. Sign waivers in scope | Executive Sponsor | Waiver signatures under Section 7 for each waived gate or defect in the pack |
| 6. Inform | QA Lead through the Release Manager | Decision log pointer sent to Executive Sponsor, Steering Committee, Support Lead, and Customer Success Lead |

A technical review pass confers zero stakeholder approval. A stakeholder approval covers the named version and scope and confers zero approval on later versions, per GOV-CHG Section 4. A release record with an open SEV-1 defect, an expired waiver, a missing consulted response, or a gate verdict at a lower level than Section 4 requires records Fail at QG-17.

## 9. Regression duties per wave

Writers take wave modules and wave exit criteria from PROD-STRAT Section 4. Each wave reruns each gate that touches a changed surface from a prior wave. QG-05 runs the full TEN-01 to TEN-16 catalogue at each wave release candidate. A14 owns the regression record. The Release Manager assembles the record into the QG-16 pack.

| Wave | Modules | Regression duties | Exit evidence pointer |
|---|---|---|---|
| Wave 1: Foundation | MOD-01 Tenants, MOD-02 Facilities, MOD-03 Assignment Engine, MOD-04 Access Credentials | QG-01 to QG-09 and QG-12 on the web slice; QG-10 and QG-11 for each device family in candidate scope; QG-13 baseline records per workload row in scope. Tenant isolation negatives and credential validation results carry measured records per PROD-STRAT Wave 1 exit criteria. | Wave 1 exit record at `docs/14-quality/evidence/QG-16-regression-W1/<candidate-id>-<run-id>.md` |
| Wave 2: MVP verticals | MOD-05 Parcels, MOD-06 IT Assets, MOD-07 Evidence, MOD-08 Keys | Wave 1 regression set with zero removals; AC-002, AC-003, AC-004, and AC-005 journey and custody records per vertical; QG-10 door confirmation records per vertical flow and unit. A pass record stands per acceptance criterion in scope. | Wave 2 exit record at `docs/14-quality/evidence/QG-16-regression-W2/<candidate-id>-<run-id>.md` |
| Wave 3: Enterprise | MOD-09 Rentals, MOD-10 Billing, MOD-11 Maintenance, MOD-12 Notifications | Wave 2 regression set; AC-006 billing records with payment provider sandbox evidence; AC-007 notification payload records; QG-15 timed restore record on the candidate. Billing owner payment evidence and operations work order evidence stand in the pack per PROD-STRAT Wave 3 exit criteria. | Wave 3 exit record at `docs/14-quality/evidence/QG-16-regression-W3/<candidate-id>-<run-id>.md` |
| Wave 4: Monetization | MOD-13 Identity and Users, MOD-15 Pricing Plans, MOD-14 Integrations | Wave 3 regression set; SSO checks and rate limiting checks where stories claim the behaviour per PROD-STRAT Wave 4 exit criteria; AC-017 integrator scope and webhook records; QG-14 target verdicts for each row with a sponsor approved target. | Wave 4 exit record at `docs/14-quality/evidence/QG-16-regression-W4/<candidate-id>-<run-id>.md` |

Standing wave gates from PROD-STRAT Section 4 apply at each wave: Gate E2 records story acceptance evidence per story in scope, Gate X1 records command, environment, and result per test run, and Gate X2 records QA lead human review of security-relevant changes plus the release approver record under DEC-RACI-10. A chat message and a draft document satisfy zero gate in this table.

## 10. Unknown-threshold register

Each row carries a missing element, a placeholder owner, and the gate or gates the row blocks from a target verdict. Writers replace an Unknown row with values on a decision log entry by the approver role named in the row. Writers keep the Unknown row text in the change history of the owning document.

| ID | Threshold or value | Missing element | Placeholder owner | Gates affected |
|---|---|---|---|---|
| UK-01 | Performance target values per workload row, including QAS-01, QAS-03, and QAS-07 source figures | Approved value, workload, percentile, boundary, and window per row | Sponsor as approver; A15 with A14 as record owners | QG-13, QG-14 |
| UK-02 | Unit and component coverage pass threshold, source target more than 80 percent | Approved threshold value | Sponsor as approver; A14 as record owner | QG-04 |
| UK-03 | Audit completeness denominator and expected-event rule per KPI-10 | Denominator rule and expected events per actor action | A9 with the Compliance Officer function | QG-08 |
| UK-04 | Governing WCAG version for new checks, contradiction C-71 | Decision record naming the governing version | Legal Counsel under DEC-RACI-12, with Sponsor and QA | QG-12 |
| UK-05 | RTO and RPO approved values and the recovery mechanism per QAS-08 | Approved values and a mechanism that supports the values | Operations Lead with Product Owner approval | QG-15 |
| UK-06 | Door command expiry duration, acknowledgement window, and jam-hold duration per model and firmware | Profile values per device | A10 through the device profile record, DEC-RACI-07 | QG-10, QG-11 |
| UK-07 | Triage response clocks per severity tier and the daily cadence approval | Approved clock values and cadence decision | QA Lead with A14; Sponsor as approver | Section 6 |
| UK-08 | Maximum waiver duration | Approved duration value | Sponsor with the QA Lead | Section 7, QG-16, QG-17 |

## 11. Phase 12 entry constraints

Section 12 of the Phase 11 handoff sets entry constraints for Phase 12. F-12 and F-13 threat rows landed at Phase 12 integration as THR-34 to THR-40 (A12 owner, A11 and A13 contributors), with design cases in QA-SECTEST. Controls read Gap and pass verdicts stay Blocked until build and test records land. Each CTRL Gap row carries a test-design pointer into a Phase 12 sibling document. Counsel determinations and adoption gates run parallel to Phase 12 with zero block on entry. Writers record a gate that depends on a missing F-12 or F-13 row or a missing CTRL pointer as Blocked with the cause named. Writers scope-lock zero gate table row on a threat row with open status.

A19 reviewed Phase 11 with five carried open items F-12, F-13, F-15, F-16, and F-19 recorded in the Phase 11 handoff Section 7. This document carries F-12 and F-13 as entry constraints. F-15 candidate labelling, F-16 rights workflow edges, and F-19 editorial items stay with the Phase 11 owners named in the handoff.

## 12. Traceability and status note

Writers trace QG-01 and QG-02 to GOV-CHG Sections 4 and 5. Writers trace QG-03 to AC-014, QG-04 to AC-041, QG-05 to AC-021, TEN-01 to TEN-16, and ARCH-QAS QAS-05, QG-06 to AC-020 and AC-022, QG-07 to AC-023, AC-024, and AC-026, QG-08 to AC-027 and ARCH-QAS QAS-10, and QG-09 to AC-015, AC-017, and AC-025. Writers trace QG-10 to AC-002, AC-024, AC-026, AC-031, and AC-033, QG-11 to AC-016, QG-12 to AC-034, AC-035, AC-036, and AC-037, QG-13 to AC-038 and AC-039, QG-14 to ARCH-QAS QAS-01, QAS-03, and QAS-07, QG-15 to ARCH-QAS QAS-08, QG-16 to PROD-STRAT Section 4, and QG-17 to DEC-RACI-10 in GOV-RACI. Writers trace severity outcomes to AC-CAT negative cases in Section 9 of AC-CAT. Writers trace wave regression duties to PROD-STRAT Section 4 and Gates E1, E2, X1, and X2.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark each gate Proposed at issue. Writers mark execution evidence Unknown for every gate. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A14-qa-verification-engineer | Initial Phase 12 release quality gates QG-01 to QG-17, severity model SEV-1 to SEV-4, triage duties, waiver process, release approval chain, wave regression duties, and Unknown-threshold register UK-01 to UK-08 | Pending A15, A5, and A0 review |
