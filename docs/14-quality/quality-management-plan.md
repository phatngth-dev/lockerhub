---
id: QA-MGMT
title: LockSys Quality Management Plan (QA-MGMT)
status: draft
owner: A14-qa-verification-engineer
reviewers:
  - A15-performance-sre-engineer
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "f6bc967e381799a89dca0b179b26346e07c1f682"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29119 series
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Quality Management Plan (QA-MGMT)

Owner: A14-qa-verification-engineer. Reviewers: A15-performance-sre-engineer, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed, with the verified absence facts in Section 2 marked Verified (absence). Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim zero test execution, zero measured quality value, and zero product implementation in this plan. The tracked repository at the baseline commit in the front matter holds zero test code, zero continuous integration workflow, and zero test run record (Section 2).

## 1. Purpose and scope

A14 uses this plan for Phase 12 activity 9 and the quality organization half of Phase 12 activity 2: the people who own quality decisions, the coverage policy, the entry and exit evidence per release wave, and the evidence rules every Phase 12 sibling document follows. Readers use this plan to route a quality claim to an accountable role, to count coverage without inventing a denominator, and to block a release claim at a missing record.

Writers take test levels L0 to L4 and catalogue rows HIL-01 to HIL-17 from the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md) (HW-TESTPLAN) and reuse the ladder with zero rival level. Writers take acceptance criteria AC-001 to AC-041 and hardware-in-loop flags from the [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT). Writers take trace denominators from the [requirements traceability matrix](../04-requirements/requirements-traceability-matrix.md) (REQ-TRACE). Writers take decision rights DEC-RACI-01 to DEC-RACI-13 from the [decision rights and RACI](../00-governance/decision-rights-and-raci.md) (GOV-RACI). Writers take quality attribute scenarios QAS-01 to QAS-10 and response measures from the [quality attribute scenarios](../05-architecture/quality-attribute-scenarios.md) (ARCH-QAS) and the [nonfunctional requirements catalog](../04-requirements/nonfunctional-requirements.md) (NFR-CAT). Writers take wave order and wave entry and exit criteria from the [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) (PROD-STRAT) Section 4. Writers take gate verdicts, the severity model SEV-1 to SEV-4, and triage duties detail from the [quality gates and release criteria](quality-gates-and-release-criteria.md) (QA-GATES). Writers take level routing and the coverage counting model detail from [test levels and coverage](test-levels-and-coverage.md) (QA-LEVELS) and [test strategy](test-strategy.md) (QA-STRATEGY). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This plan cites zero archive path in the body and states legacy code facts in words with lineage and date (Section 2).

Scope in: the quality organization, the quality attribute register pointer, the coverage policy, entry and exit evidence per wave, and evidence rules. Scope out: test level definitions (QA-STRATEGY owns the canonical level table), test case content (the [functional and domain test catalog](functional-and-domain-test-catalog.md) owns cases), environment build-out (the [test environment and data](test-environment-and-data.md) document owns rungs ENV-1 to ENV-6), security test cases (the [tenant isolation and security testing](tenant-isolation-and-security-testing.md) document owns cases), performance workloads (the [performance, load and soak test plan](performance-load-and-soak-test-plan.md) owns workload values), and recovery drills (the [resilience and recovery test plan](resilience-and-recovery-test-plan.md) owns scenarios).

## 2. Verified baseline at HEAD

A14 rechecked the baseline on 2026-12-15 at the commit in the front matter with `git ls-files` and a filesystem count over the legacy lineage. Table 1 records the counts and the status of each fact. Writers mark tracked-tree absence facts Verified (absence). Writers mark legacy counts Verified (count) and mark quality conclusions from the counts Unknown.

**Table 1. Test assets at the baseline commit.**

| Fact | Count and form | Status | Limit |
|---|---|---|---|
| Tracked source files matched by test patterns | Zero `.cs`, `.csproj`, or `.sln` files in `git ls-files` (655 tracked files in total) | Verified (absence) | Docs prove docs only. A count states presence, and presence states zero quality. |
| Tracked continuous integration workflows | Zero files under a workflows directory; the sole tracked YAML file is the partner API OpenAPI document | Verified (absence) | Writers record the future pipeline definition and tool choice as Unknown (Section 9). |
| Tracked test-named files | Documentation and templates: the test plan template, the test strategy template, the verification test plans and test strategy records, and HW-TESTPLAN | Verified (count) | A template states a form. A template proves zero execution. |
| Legacy locker-hub-apis lineage (2025-06-15): test projects | Two xUnit test projects, `Test_Kiosk_App_Service` (one starter test file) and `Test_Relacsys_Service` (xUnit 2.9.2, xUnit runner 2.9.2) | Verified (count) | Project presence states zero pass outcome. |
| Legacy locker-hub-apis lineage (2025-06-15): test-named source files | 14 files with a test name in the file name, among 539 C# files in the lineage | Verified (count) | Writers infer zero coverage, zero pass rate, and zero defect state from the count. |
| Run results in the legacy lineage | Zero `.trx` result files, zero coverage report, and zero run log found in the recheck | Verified (absence), scoped to the recheck over the lineage tree | A missing artifact class in one tree states zero evidence for the LockSys baseline. |

Writers cite the legacy lineage in words with lineage and date, per the writing rules in the repository instructions, and record zero archive path in this plan.

## 3. Quality organization

### 3.1 Owner and reviewer roles

**A14-qa-verification-engineer (owner).** A14 owns this plan, the test strategy, triage execution, run record completeness checks, and coverage counts. A14 opens defect records from run records, assigns initial severity with the consulted role per outcome class, and publishes the per candidate defect count by severity. QA-GATES Sections 5 and 6 carry the severity model and the triage duty table.

**QA Lead (release accountability).** GOV-RACI DEC-RACI-10 assigns release approval accountability to the QA Lead with the Release Manager as Responsible role. A14 executes triage and records decisions. The QA Lead signs the release record. Writers hold the two roles apart in each record, per QA-GATES Section 6.

**A19-independent-technical-auditor (review only).** A19 reviews Phase 12 documents and records findings with a verdict. A19 edits zero file under review. The coordinator dispositions each finding as fixed before acceptance or carried as an owned open item in the phase handoff, following the Phase 11 pattern in the Phase 11 handoff Sections 7 and 8.

**A0-documentation-architect (documentation acceptance).** GOV-RACI DEC-RACI-13 assigns documentation acceptance to A0 with the Technical Documentation Engineer (A18) as Responsible role. A0 maps gate evidence at a phase gate per the approval and change control record and converts no Unknown item into a pass.

**Consulted delivery roles.** Table 2 names the role A14 consults per test area. A consulted role advises the accountable role and holds zero approval right from consultation, per GOV-RACI principle 3.

**Table 2. Consulted roles per test area.**

| Test area | Consulted role | Decision the consultation feeds |
|---|---|---|
| Backend unit, component, and API contract suites | A7-dotnet-backend-architect | Suite scope, fixture versions, and contract test outcomes at L1 and L2 in QA-STRATEGY |
| Data storage, row-level security, and tenant seed shapes | A9-data-multitenancy-architect | Seed tenant design, isolation suite scope, and database evidence at L2 |
| Messaging, broker, and device gateway suites | A11-messaging-integration-architect | Simulator cases, broker-backed integration cases, and F-12 threat row input (Section 7) |
| Security and privacy suites | A12-security-architect with A13-privacy-compliance-specialist | Authentication, authorization, audit, export, and disclosure cases; DEC-RACI-05 and DEC-RACI-06 decisions |
| Hardware profile, bench, and pilot evidence | A10-iot-hardware-architect | L0 manufacturer gates, L3 bench entry gates E-01 to E-08, and DEC-RACI-07 compatibility records |
| Performance, load, soak, failover, and recovery suites | A15-performance-sre-engineer | Workload values, percentile methods, and benchmark records per Section 6 |
| Accessibility and usability suites | A8-frontend-accessibility-architect | Keyboard, scaling, label, audio, and contrast cases at L2 to L4; WCAG version decision input under C-71 |
| Requirements trace and coverage counts | A4-requirements-engineer with A0 review | Trace link rulings in REQ-CHGLOG and coverage denominator changes |
| Incident severity during operations readiness | Operations Lead as Accountable role at DEC-RACI-11 | Production incident severity decisions, apart from release defect triage |

Persons for every role read Unknown at issue. The Sponsor records names in the canonical decision log. GOV-RACI records the rule at principle 3 and Section 6.

### 3.2 Defect triage organization

Writers route defects through the model in QA-GATES Sections 5 to 8. Table 3 restates the accountable roles, sourced from GOV-RACI. The severity definitions SEV-1 to SEV-4 live in QA-GATES Section 5 and carry Proposed status, with response clock values Unknown pending a Sponsor cadence decision recorded in QA-GATES Section 6.

**Table 3. Triage and release roles per GOV-RACI.**

| Decision class | Accountable role | Responsible role | QA duty |
|---|---|---|---|
| Release approval (DEC-RACI-10) | QA Lead | Release Manager | A14 assembles per candidate gate evidence and the defect count by severity; the QA Lead signs the release record |
| Hardware compatibility defects (DEC-RACI-07) | A10-iot-hardware-architect | Hardware Integration Engineer | A14 records the HIL row, unit identity, firmware and protocol versions, and expected and reported values per HW-TESTPLAN Section 8 |
| Access policy defects (DEC-RACI-05) | Compliance Officer function (A13) | Security Architect | A14 consults A12 on severity for authentication, authorization, and credential outcomes |
| Data protection defects (DEC-RACI-06) | A13-privacy-compliance-specialist | A4-requirements-engineer | A14 consults A13 on severity for export, disclosure, retention, and disposal outcomes |
| Incident response severity in operations (DEC-RACI-11) | Operations Lead | Incident Commander | A14 hands production incident records to the incident role set with zero severity conversion from a release record |

Writers hold release defect triage and production incident severity as separate record sets. A release record states gate verdicts per candidate. An incident record states operational severity and response. Neither record converts into the other.

## 4. Quality attribute register pointer

This plan registers pointers and mints zero new target. NFR-CAT carries the measurable rows NFR-101 to NFR-118, the target register TR-01 to TR-34, and contradiction flags C-04 and C-13. ARCH-QAS carries scenarios QAS-01 to QAS-10 in six-part form and trade-off records TRADE-01 to TRADE-05. Table 4 points each quality attribute to the home record and the target status at issue.

**Table 4. Quality attribute register pointer.**

| Scenario | Attribute | Home record | Target status at issue | Approver needed before a pass verdict |
|---|---|---|---|---|
| QAS-01 credential validation latency | Performance | NFR-101, TR-03 in NFR-CAT | Proposed target; workload Unknown | A15 with A14 |
| QAS-02 credential revocation propagation | Security outcome, reliability | NFR-109, TR-29; KPI-06 counting rule | Unknown; device leg definition-incomplete | A12 with A13 input |
| QAS-03 device connection surge, reconnect storm | Capacity, performance | NFR-105, NFR-107, TR-02, TR-13 | Proposed target count; workload and latency bound Unknown | A15 with A10 and A11 |
| QAS-04 offline queue replay | Reliability | NFR-111, TR-30 | Unknown; loss, retention, and duplicate bounds open | A15 with A9 and A10 |
| QAS-05 tenant isolation breach attempt | Security outcome, data | NFR-115, TR-33 | Proposed target: 100 percent deny in an approved suite; suite scope approval open | A9 with A14 |
| QAS-06 door command timeout and late delivery | Reliability, performance | INV-24 to INV-26 in DOM-INV | Unknown; expiry duration open per device profile | A10 through the device profile record, with A15 and A14 |
| QAS-07 notification provider outage | Performance, reliability | NFR-112, TR-31 | Proposed targets per channel; outage bounds Unknown | A15 with A14 |
| QAS-08 backup restore | Reliability | NFR-114, TR-17 to TR-19 | Proposed targets; recovery mechanism decision open | Operations Lead with A15 |
| QAS-09 deployment-mode failure (availability zone loss) | Reliability | NFR-110, TR-15; KPI-14 counting rule | Proposed target: 99.9 percent available service minutes per calendar month; service boundary and exclusions Unknown | Operations Lead with Product Owner approval |
| QAS-10 audit write durability | Data, reliability | NFR-113, TR-32; KPI-10 denominator | Unknown; expected-event denominator open | A9 with Compliance Officer approval |

A target row with status Unknown or Proposed supports zero pass verdict. A15 records a measured value with the benchmark elements in Section 6. The Sponsor and the accountable role per Table 4 convert a target to Approved through a canonical decision log entry. Uptime and availability targets stay unapproved until the measurement model and the operating owner exist, per QAS-09.

## 5. Coverage policy

A14 counts coverage from trace links in REQ-TRACE and AC-CAT and from five-part run records (Section 6). QA-LEVELS Sections 4 and 5 carry the counting model detail, the state-transition model, and the negative-case duty. This section states the policy rules.

**Requirement coverage = traced AC ratio.** Numerator: identifiers in the named family with at least one AC link in AC-CAT or at least one criterion link recorded in REQ-TRACE. Denominator: the family total recorded in REQ-TRACE Section 6 (90 adopted FR rows FR-001 to FR-090; 38 unique adopted NFR identifiers, 39 rows with NFR-016a and NFR-016b; 41 acceptance criteria AC-001 to AC-041). Writers report the numerator and the denominator beside every ratio. A ratio with a missing denominator reads Unknown. Trace coverage measures documentation linkage. Trace coverage states zero execution.

**AC execution coverage.** Numerator: AC rows with at least one five-part run record with outcome Passed at the owning level per QA-STRATEGY Section 4. Denominator: 41. Writers report Passed, Failed, Blocked, Waived, and Not run as separate subtotals and sum no outcome into Passed.

**Statement and code coverage (Proposed measures).** Writers define two measures and claim zero value for each at issue. Statement coverage: executed statements over instrumentable statements in a named assembly, module version, and commit, with generated code and excluded paths named in the report. Branch coverage: executed branches over instrumentable branches on the same basis. Tool choice reads Unknown. The instrumented build identifier, the exclusion list, and the commit enter each coverage report. AC-CAT criterion AC-041 carries a source target of more than 80 percent unit coverage from the NFR-028 source row. Writers carry the figure as a Proposed source target with the source row named, per QA-LEVELS Section 5. Writers forecast zero executed value from the target.

**Targets.** Coverage and threshold targets read Unknown until the Sponsor sets thresholds with the QA Lead under DEC-RACI-10. Writers report counts with named denominators at each wave gate (Section 6 of this plan) and record zero composite quality score.

**Evidence completeness.** Count of run records with all five parts present over total run records produced under a level. An incomplete record counts as zero evidence for every coverage numerator, per QA-LEVELS Section 4.4.

## 6. Entry and exit criteria per wave

Writers take wave order, module groups, and wave criteria from PROD-STRAT Section 4 and restate the QA evidence each wave needs. Table 5 adds the standing gates E1, E2, X1, and X2 from PROD-STRAT Section 4 to each wave. Every gate keeps Proposed status. The release approver identity reads Unknown at issue.

**Table 5. QA entry and exit evidence per wave.**

| Wave | Modules (MOD-01 to MOD-15 set) | QA entry evidence | QA exit evidence |
|---|---|---|---|
| Wave 1: Foundation | MOD-01 Tenants, MOD-02 Facilities, MOD-03 Assignment Engine, MOD-04 Access Credentials | Gate E1: canonical decision log entries for deployment mode (DEC-RACI-02), runtime version (DEC-RACI-03), and compliance applicability (DEC-RACI-12) stand recorded. Gate E2: story acceptance evidence stands recorded for each story in wave scope. L0 review records exist for tenant isolation and credential claims | Tenant isolation negative tests record results at L2 per AC-021. Credential validation run records carry measured values with benchmark elements (Section 7) against NFR-CAT targets, or record Blocked with the missing workload value as cause. Gate X1: run records carry command, environment, and result per run. Gate X2: the QA Lead records security review and the release approver records release approval |
| Wave 2: MVP verticals | MOD-05 Parcels, MOD-06 IT Assets, MOD-07 Evidence, MOD-08 Keys | Wave 1 exit evidence stands recorded. L1 and L2 run records exist for vertical journey cases at the simulator endpoint. L3 bench records exist per pilot model and firmware version before a pilot leg counts | A pass record per acceptance criterion per story at the owning level (AC-011 to AC-018 legs). Pilot readiness records for deposit, pickup, custody, and return flows at pilot sites with ACT-03 acceptance at L4. Gates X1 and X2 stand recorded |
| Wave 3: Enterprise | MOD-09 Rentals, MOD-10 Billing, MOD-11 Maintenance, MOD-12 Notifications | Wave 2 exit evidence stands recorded. Payment and notification provider sandbox records exist with zero production personal data. Pricing and billing rules stand recorded under DEC-RACI-09 | Acceptance pass records per story. Billing owner records payment processing evidence per payment story at the sandbox or provider record level. Operations lead records work order flow evidence from request to closure, with HIL-16 maintenance return legs at L3. Gates X1 and X2 stand recorded |
| Wave 4: Monetization | MOD-13 Identity and Users, MOD-15 Pricing Plans, MOD-14 Integrations | Wave 3 exit evidence stands recorded. Plan catalogue rules stand recorded. Identity and API access policy stand recorded through security review under DEC-RACI-05 | Acceptance pass records per story. Identity checks record SSO behaviour and rate limiting behaviour where a story claims the behaviour, at L2 with provider or identity sandbox records named. Gates X1 and X2 stand recorded |

Writers record a wave entry gate with missing evidence as Blocked, with the gate identifier as the cause. Writers record zero wave exit claim from a document state. A wave moves on release records under QA-GATES Section 8.

## 7. Evidence rules

**Five-part run record.** A run counts as evidence with five parts in one record: a procedure or test case identifier, an environment record with service versions and, for bench and pilot runs, device manufacturer, model, controller revision, firmware version, and protocol version, an outcome from the set Not run, Passed, Failed, Blocked with a cause, or Waived with a recorded owner decision, a run date in UTC, and an artifact path. Source: AC-CAT Section 2 and HW-TESTPLAN Section 2. A record with a missing part counts as incomplete evidence.

**Measured, target, and desired stay apart.** Every quality statement names one of three states. *Measured*: a value from an executed run record with the benchmark elements in the next rule. *Target*: a Proposed or Approved threshold from NFR-CAT, ARCH-QAS, or a canonical decision log entry, with the approver role named. *Desired*: a source-stated figure with zero approval record, carried with the source row named. Writers label each figure with one state word. Writers place a desired figure and a measured figure in separate columns or separate sentences. Writers convert no desired figure into a target and no target into a measured result.

**Benchmark evidence elements.** A benchmark record carries nine parts: hardware, environment, workload, data volume, concurrency, duration, warmup, percentiles, sample size, and the result artifact path. A performance target statement carries the timing boundary, the percentile (p50, p95, or p99), the workload, the load profile, and the inclusion or exclusion of network and device latency. An availability statement carries the service boundary, the measurement window, the excluded maintenance and dependency failures, and the monitoring source. A hardware compatibility statement carries manufacturer, exact model, controller revision, firmware, protocol, SDK or API version, tested functions, and evidence, per HW-TESTPLAN Section 7. Source for every element list: the documentation quality gates Sections 2 and 8 in the prompt pack, applied in ARCH-QAS Section 3.

**Claim discipline.** Writers use the words supports, compliant, secure, highly available, exactly once, and production ready with zero bare form. Each use names the scope, the level in QA-STRATEGY, and the supporting run record or decision entry. A claim with a missing scope or a missing record reads Unknown.

**Vocabulary.** Writers use Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, and Contradictory as separate statuses and collapse no status into a neighbour. The tracked repository holds zero product implementation evidence. Documents in this set prove document content and zero runtime behaviour.

**Design, execution, verdict, closure, and acceptance stay separate.** Test design records procedure and expected values. Execution records the run. A pass or fail verdict records the outcome against the criterion. Defect closure records the fix and the rerun. Stakeholder acceptance records the accountable role sign-off. Writers record the five as separate artifacts or separate headed parts of one record, per QA-GATES Section 2 and quality gates Section 8.

## 8. Open values and owners

**Table 6. Open values that block quality claims.**

| Value | Status | Owner role | Plan section affected |
|---|---|---|---|
| Coverage and threshold values per family | Unknown pending Sponsor thresholds with the QA Lead (DEC-RACI-10) | Sponsor with QA Lead | Section 5 |
| Continuous integration pipeline definition, test runner, and coverage tool choice | Unknown; zero workflow file exists at baseline (Table 1) | A14 with A7 and A15 | Sections 2 and 5 |
| Simulator application build, version scheme, and configuration control | Unknown | A11 with A14 | QA-STRATEGY levels L1 and L2 |
| Performance environment definition, workload values, percentile methods, and tool choice | Unknown per QAS row in Table 4 | A15 with A14 | Sections 4 and 7 |
| Attended lab inventory, commissioned unit list, firmware versions, and lab lead name | Unknown | Lab lead role (name Unknown) with A10 | QA-STRATEGY level L3 gates |
| Threat rows F-12 (tenant connector, ransomware, restore poisoning) and F-13 (DPIA-03, DPIA-04, DPIA-08 privacy harm) | Open; owners and due trigger in Table 7 | A12 with A11 and A13 | Section 9 entry constraint |
| Severity response clock values and triage cadence | Unknown pending Sponsor decision per QA-GATES Section 6 | QA Lead with A14; Sponsor approves | Section 3.2 |
| WCAG governing version for new accessibility checks (C-71) | Contradictory: source row at 2.1 AA, candidate target at 2.2 AA | Sponsor with A14 review and A8 input | Accessibility legs at L2 to L4 |
| Approved parameters for token lifetimes, signing, and hashing (SEC-010 family) | Unknown | A12 with A13 input | Security suites at L2 |

## 9. Phase 12 entry constraint from Phase 11

The Phase 11 handoff Section 7 carries two open items into Phase 12 with a due trigger at Phase 12 entry. Table 7 restates the constraint for quality planning. QA-STRATEGY Section 8 carries the test scope consequence.

**Table 7. Carried open items that constrain test scope.**

| ID | Gap | Owner | Consequence for this plan |
|---|---|---|---|
| F-12 | Tenant connector (INT-08) and ransomware/restore-poisoning threat rows landed at Phase 12 integration as THR-34 to THR-37 in the threat model addendum, with design cases SECTEST-CONN-01/02 and SECTEST-RESTORE-01/02 in QA-SECTEST. Controls read Gap; execution evidence Unknown; pass verdicts Blocked until build and test records land | A12-security-architect with A11-messaging-integration-architect | Tenant connector and restore-poisoning test scope stays Blocked until THR rows land; recovery drill scope in the resilience plan carries the same block |
| F-13 | Privacy-harm threat rows for inference (DPIA-03), template leakage (DPIA-04), and biometric handling (DPIA-08) landed at Phase 12 integration as THR-38 to THR-40 in the threat model addendum, tied to SECTEST-PRIV-06/07/08. Controls read Gap; execution evidence Unknown; pass verdicts Blocked until build and test records land | A12-security-architect with A13-privacy-compliance-specialist | Privacy test scope for the three DPIA rows stays Blocked until THR rows tie each row to CTRL-17, CTRL-22, and the biometric gate |

Phase 11 entry also requires every CTRL Gap row in the control and evidence matrix to carry a test-design pointer before Phase 12 test scope locks. The tenant isolation and security testing sibling owns the pointer column. A14 records a missing pointer as a coverage defect at the phase gate.

## 10. Traceability and status note

Writers mark this plan Proposed at issue on 2026-12-15. Test evidence under this plan: none. Run records produced under this plan: zero. Approval record: none. Approver: Unknown.

Writers trace the baseline counts in Section 2 to the recheck at the front matter commit on 2026-12-15. Writers trace roles and decision rights to GOV-RACI DEC-RACI-05, DEC-RACI-06, DEC-RACI-07, DEC-RACI-10, DEC-RACI-11, and DEC-RACI-13. Writers trace the quality attribute pointer to NFR-CAT rows NFR-101 to NFR-118 and TR-01 to TR-34 and to ARCH-QAS scenarios QAS-01 to QAS-10. Writers trace coverage denominators to REQ-TRACE Section 6 and AC-CAT Section 2. Writers trace wave criteria to PROD-STRAT Section 4. Writers trace evidence elements to AC-CAT Section 2, HW-TESTPLAN Sections 2 and 7, and ARCH-QAS Section 3. Writers trace F-12 and F-13 to the Phase 11 handoff Section 7. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A14-qa-verification-engineer | Initial Phase 12 plan QA-MGMT: verified baseline, quality organization with GOV-RACI triage roles, quality attribute register pointer, coverage policy with traced AC ratio and Proposed code coverage measures, wave entry and exit evidence, evidence rules, and F-12/F-13 entry constraint | Pending A15, A12, and A0 review |
