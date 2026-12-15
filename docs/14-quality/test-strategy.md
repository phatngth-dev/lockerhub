---
id: QA-STRATEGY
title: LockSys Test Strategy (QA-STRATEGY)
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

# LockSys Test Strategy (QA-STRATEGY)

Owner: A14-qa-verification-engineer. Reviewers: A15-performance-sre-engineer, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed, with the verified absence facts in Section 2 marked Verified (absence). Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim zero test execution and zero measured result in this strategy. Execution evidence today: none. The tracked repository at the baseline commit in the front matter holds zero test code, zero continuous integration workflow, and zero run record.

## 1. Purpose and scope

A14 uses this strategy for Phase 12 activities 2 to 5: test levels and responsibility, data and environment pointers, the cross-cutting fault themes, and risk-based test design order. Readers route each claim to the level that proves the claim, block a run at a missing entry gate, and sequence test design by security risk exposure.

Writers take the level ladder L0 to L4, entry gates E-01 to E-08, catalogue rows HIL-01 to HIL-17, simulator fidelity limits, and manufacturer gates M-01 to M-04 from the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md) (HW-TESTPLAN) Sections 3 to 7 and reuse the ladder with zero rival level. Writers take acceptance criteria AC-001 to AC-041, negative cases, and hardware-in-loop flags (Yes, Partial, No) from the [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT) Sections 8 and 9. Writers take security risk exposure scores from the [security risk register](../12-security/security-risk-register.md) (SEC-RISKREG) rows SRISK-01 to SRISK-18. Writers take carried open items F-12 and F-13 from the Phase 11 handoff Section 7. Writers take environment rungs ENV-1 to ENV-6 from the [test environment and data](test-environment-and-data.md) document (QA-ENV). Writers take coverage counting rules from the [test levels and coverage](test-levels-and-coverage.md) document (QA-LEVELS) and gate verdicts from the [quality gates and release criteria](quality-gates-and-release-criteria.md) (QA-GATES). Writers take quality attributes and target status from the [quality management plan](quality-management-plan.md) (QA-MGMT) Section 4, which points at NFR-CAT and ARCH-QAS. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This strategy cites zero archive path in the body.

Scope in: the canonical level table, the test type cross-walk, responsibility per level, the environment pointer, risk-based design order, and strategy inputs F-12 and F-13. Scope out: case steps and seed values (the [functional and domain test catalog](functional-and-domain-test-catalog.md) owns cases TC-01 to TC-40), tenant and security case content (the [tenant isolation and security testing](tenant-isolation-and-security-testing.md) document owns cases), hardware case expansion (the [hardware integration and HIL testing](hardware-integration-and-hil-testing.md) document owns bench detail over HIL-01 to HIL-17), accessibility case content (the [accessibility and usability testing](accessibility-and-usability-testing.md) document owns cases), workload values (the [performance, load and soak test plan](performance-load-and-soak-test-plan.md) owns workloads), and recovery drill steps (the [resilience and recovery test plan](resilience-and-recovery-test-plan.md) owns drills).

## 2. Verified baseline

A14 rechecked the baseline on 2026-12-15 at the commit in the front matter. QA-MGMT Section 2 carries the full count table. The strategy baseline reads: zero tracked `.cs`, `.csproj`, or `.sln` files; zero continuous integration workflow files; test-named tracked files present as documentation and templates (zero execution); the legacy locker-hub-apis lineage (2025-06-15) holds 2 xUnit test projects (xUnit 2.9.2 in `Test_Relacsys_Service`, one starter file in `Test_Kiosk_App_Service`) and 14 test-named C# files with zero run result file found in the recheck. Writers mark the tracked absence facts Verified (absence) and mark every quality conclusion from the counts Unknown. Writers infer zero pass rate, zero coverage value, and zero defect state from file counts.

## 3. Test levels L0 to L4 (canonical)

Table 1 restates the HW-TESTPLAN Section 3 ladder as the canonical Phase 12 level set for all software and hardware claims. QA-LEVELS Section 3 uses the same five slots. Writers route each claim to the first level that proves the claim. A simulator result for a physical claim records Blocked evidence at best.

**Table 1. Canonical test levels.**

| Level | Name and method | Proves | Carries zero weight for | Exit evidence artifact |
|---|---|---|---|---|
| L0 | Evidence and manufacturer review. Verification method: Inspection. A10 reviews one device profile row and one hardware compatibility matrix row per function claim against HW-TESTPLAN Section 7. A14 inspects contracts, schemas, trace links, and run record completeness | A documented claim with an exact model, controller revision, firmware version, and protocol version where a device claim applies, a dated source document, and a recorded gap list | Device behaviour on any unit; runtime behaviour of any service | Review record per claim with source per function, gap list, and outcome; Unknown beside each missing field |
| L1 | Simulator, unit, and component. Verification method: Test. A11 and A14 run payload schema, topic, QoS flag, correlation, timeout conversion, and dedup cases against a simulator endpoint with a recorded simulator version and configuration. A7 and A14 run unit and component cases | Platform and broker logic for message forms, correlation joins, `device_timeout` and `device_offline` conversion, duplicate handling, expiry rejection at the platform validator, and component state guards | Actuation, sensor resolution, reader behaviour, key custody, clock hardware, jam mechanics, and store-and-forward firmware behaviour | Simulator run record with simulator version, configuration identifier, case list, and outcome per case; unit and component run records |
| L2 | Contract and integration. Verification method: Test. A14 runs the platform, broker, and simulator endpoint together, with API contract cases, tenant isolation cases, security and privacy software legs, web accessibility software legs, provider sandbox cases, and end-to-end software journeys against the simulator endpoint | End-to-end software behaviour across the gateway and API surface for enrolment logic, topic binding denial, command correlation, queued intent revalidation logic, retained state handling, Last Will broker behaviour, and cross-tenant denial | Physical door, latch, occupancy, tamper, and reader facts for a named model | Integration run record with broker and service versions, workload record, and outcome per case; contract, isolation, security, privacy, accessibility, and sandbox run records |
| L3 | HIL bench. Verification method: Test and Demonstration in an attended lab. ACT-10 operates a commissioned physical unit. ACT-03 witnesses acceptance legs. A14 records the run | Device behaviour for the exact unit, model, controller revision, and firmware version in the run record, for each row HIL-01 to HIL-17 in HW-TESTPLAN Section 5 | Behaviour of a different model, revision, or firmware version, and behaviour at a live site | Bench run record per HIL row with unit identity, firmware and protocol versions, procedure version, expected and reported values, and witness role |
| L4 | Field pilot and UAT. Verification method: Demonstration and Inspection at a commissioned pilot site. ACT-03 accepts each pilot unit. A14 records site, power, and network conditions with the run | Behaviour on the pilot units under pilot site conditions, plus operator and holder task completion per actor role in UAT journeys | Fleet behaviour, other site conditions, and a model or firmware version outside the pilot record | Pilot acceptance record per unit with site conditions, ACT-03 acceptance, open defect list, and sign-off role; UAT run record per journey |

**Promotion rule.** A14 records evidence at the level that produced the evidence. A simulator PASS records software evidence at L1 or L2 and zero hardware evidence. A Partial hardware-in-loop criterion in AC-CAT closes the software leg at L2 and the physical leg at L3. A Yes flag criterion blocks at L3 until a bench run record exists. A pilot PASS at L4 records behaviour for the pilot configuration and carries zero fleet-wide claim.

**Gate label collision.** QA-GATES Section 2 assigns gate maturity levels GM0 to GM4 with gate-specific names (documentation and governance through release candidate), distinct from test levels L0 to L4 in Table 1 of this document. Gate levels judge evidence maturity for a release candidate. Test levels in Table 1 prove behaviour claims. Writers keep the two axes apart in each record by naming the axis in words beside the label. The coordinator reconciles the label set at phase gate integration. Records in this strategy cite test levels.

**Entry gates.** L3 entry gates E-01 to E-08 in HW-TESTPLAN Section 4 bind each bench cycle: exact unit identity, manufacturer evidence filed, simulator baseline passed, lab safety duties assigned, attended operation staffed, test tenant and data bound, procedure version fixed, and threshold values recorded or Unknown marked. A cycle with a missing gate records Blocked with the gate identifier as the cause.

## 4. Test type cross-walk

Table 2 assigns each Phase 12 test type to a home level, a responsible role, and an evidence artifact. Sibling documents own case content per type. A14 owns routing, run record completeness, and coverage counts for every row.

**Table 2. Cross-walk from test type to level and owner.**

| Test type | Home level | Responsible role (lead) | Supporting roles | Evidence artifact |
|---|---|---|---|---|
| Unit | L1 | A7-dotnet-backend-architect | A14 | Unit run record with assembly, commit, fixture version, and outcome per case |
| Component | L1 | A7-dotnet-backend-architect | A14, A11 for gateway components | Component run record with service versions and outcome per case |
| Device simulator contract | L1, then L2 with broker | A11-messaging-integration-architect | A14, A10 for profile fields | Simulator run record per HW-TESTPLAN Section 6 fidelity limits |
| API contract | L2 | A7-dotnet-backend-architect | A14, A12 for security requirements in contracts | Contract run record with problem shape samples per error code (AC-014) |
| Integration | L2 | A14-qa-verification-engineer | A7, A11, A9 | Integration run record with service and broker versions and outcome per case |
| Tenant isolation | L2 | A9-data-multitenancy-architect | A14, A12 | Negative cross-tenant run record across tokens, caches, jobs, exports, topics, and backups (AC-021) |
| End-to-end (software journey) | L2 against the simulator endpoint; physical legs at L3 | A14-qa-verification-engineer | A7, A11, A10 | Journey run record per step with custody and door state artifacts (AC-011) |
| Hardware-in-loop | L3; pilot legs at L4 | A14-qa-verification-engineer (records runs) | A10 owns profile and capability gates; ACT-10 operates; ACT-03 witnesses | Bench run record per HIL row (HW-TESTPLAN Section 5) |
| Security | L2 software legs; L3 and L4 where a reader, kiosk, or locker unit carries the leg | A12-security-architect | A14, A13 | Security suite run records for authentication, authorization, audit, and log redaction cases (AC-019 to AC-023, AC-027); bench and pilot records with per-unit identity |
| Privacy | L2 software legs; L4 pilot leg for holder-facing disclosure checks | A13-privacy-compliance-specialist | A12, A14 | Export, notification payload, retention, and disposal run records (AC-007, AC-029, AC-030); DPIA rows blocked per F-13 (Section 8) |
| Accessibility | L2 web and PWA frames; L3 kiosk assistive hardware; L4 commissioned units | A8-frontend-accessibility-architect | A14 | Keyboard, scaling, label, audio, and contrast run records per screen and per unit (AC-034 to AC-036) |
| Load | L2 performance environment leg; L4 pilot-scale observation | A15-performance-sre-engineer | A14 | Performance run record with workload, dataset size, duration, percentile method, and sample size per QA-MGMT Section 7 |
| Soak | L2 performance environment leg; L4 pilot-scale observation | A15-performance-sre-engineer | A14 | Soak run record with duration, ingestion rate, and outcome counts per window |
| Failover | L2 performance environment leg; L4 pilot observation | A15-performance-sre-engineer | A14, A9 for data legs | Failover run record with boundary, window, exclusions, and monitoring source per QAS-09 |
| Disaster recovery and restore | L2 timed restore exercise in the resilience environment; L4 pilot restore observation | A15-performance-sre-engineer | A9, A14 | Restore run record with record counts, tenant scope checks, and isolation checks after restore (SRISK-14) |
| UAT | L4 | A14-qa-verification-engineer with ACT-03-acceptance roles | A8 for holder tasks, A10 for device tasks | UAT run record per journey with task outcome per actor role |

## 5. Responsibility per level

**Table 3. Responsibility per level.**

| Level | Accountable for evidence | Performs runs | Entry gate owner |
|---|---|---|---|
| L0 | A10-iot-hardware-architect for device claims; A14-qa-verification-engineer for contract, trace, and record claims | A10, A14, with A7 and A11 review on platform and gateway claims | A10 for manufacturer fields; A14 for record completeness |
| L1 | A11-messaging-integration-architect for simulator and gateway logic; A7-dotnet-backend-architect for unit and component logic | A11, A7, A14 | A11 for simulator version and configuration; A14 for case list fixation |
| L2 | A14-qa-verification-engineer for integration evidence; suite leads per Table 2 for contract, isolation, security, privacy, and accessibility suites; A15-performance-sre-engineer for load, soak, failover, and recovery case design | A14 with A7, A9, A11, A12, A13, A8, and A15 per suite | A14 for broker and service versions, seed binding, and sandbox credential records |
| L3 | A14-qa-verification-engineer records bench evidence; A10-iot-hardware-architect owns profile and capability claims | ACT-10 operates units; ACT-03 witnesses acceptance legs; A14 records runs | A10 for gates E-01 and E-02; A14 for gates E-03, E-06, and E-07; lab lead role (name Unknown) for gates E-04 and E-05 |
| L4 | ACT-03 accepts pilot units; A14-qa-verification-engineer records pilot and UAT evidence; A15-performance-sre-engineer owns pilot-scale load, soak, failover, and recovery observations | Site operators per pilot site procedure; A14 records runs | A14 with ACT-03 for pilot site, power, and network condition records; A10 for pilot model and firmware identity |

Accountability for release approval sits with the QA Lead under DEC-RACI-10 in GOV-RACI. Table 3 assigns evidence accountability per level. QA-MGMT Section 3 carries the organization table and the consulted role set.

## 6. Environment ladder pointer

QA-ENV Section 2 owns the environment ladder ENV-1 to ENV-6. Table 4 points each test level at the rung that hosts runs. A rung PASS carries zero weight at a higher rung, per the promotion rule in Section 3.

**Table 4. Level to environment rung pointer.**

| Test level | Environment rung (QA-ENV Section 2) | Hosted suites |
|---|---|---|
| L0 | Record inspection; zero runtime rung | Manufacturer document review, contract inspection, trace inspection, run record completeness inspection |
| L1 | ENV-1 local developer (unit and component); ENV-2 simulator | Unit, component, and simulator contract cases |
| L2 | ENV-3 integration; ENV-5 staging for release candidate checks | Contract, integration, tenant isolation, security, privacy, web accessibility, sandbox, load, soak, failover, and recovery software legs |
| L3 | ENV-4 HIL bench (attended lab) | HIL-01 to HIL-17 bench runs, fault injection, commissioning measurement legs |
| L4 | ENV-6 field pilot | Pilot acceptance, UAT journeys, pilot-scale observations |

Writers hold the staging topology definition, the performance environment definition, and the lab inventory as Unknown. QA-ENV Sections 8 and 9 carry rung promotion rules and open values.

## 7. Risk-based prioritization

A14 sequences test design by security risk exposure from SEC-RISKREG. Exposure equals probability times impact on the 1 to 5 scales in the project risk register. Writers mark every score Assumption until the first adoption review scores the row with evidence. SEC-RISKREG names exposure 15 or greater as high exposure: SRISK-01, SRISK-02, SRISK-03, SRISK-06, and SRISK-10, with SRISK-02 and SRISK-10 at the highest provisional exposure of 16. Table 5 gives the design order. Design order sequences case writing and fixture work. Design order grants zero pass verdict and zero risk reduction claim.

**Table 5. Test design order by SRISK exposure.**

| Order | SRISK row | Exposure | Test design consequence |
|---|---|---|---|
| 1 | SRISK-02 replayed credential or door command opens a compartment | 16 | Expired, revoked, duplicate, and replay cases first: AC-023 to AC-026, HIL-06, HIL-07, HIL-12 |
| 1 | SRISK-10 credential value in logs, errors, or previews | 16 | Log and payload inspection cases first: AC-027, AC-007, AC-030 |
| 2 | SRISK-01 cross-tenant disclosure or alteration | 15 | Negative cross-tenant suite across every data path: AC-021; QAS-05 suite scope approval with A9 |
| 2 | SRISK-03 session theft from Unknown token parameters | 15 | Authentication suite gated on SEC-010 parameter values: AC-019; parameter record listed as an open value in QA-MGMT Table 6 |
| 2 | SRISK-06 command injection, replay, or duplication at a device | 15 | Correlation, expiry, and single-effect cases: AC-015, AC-024, AC-025, HIL-02 to HIL-07 |
| 3 | SRISK-04 secret in a file, argument, environment record, or log | 12 | CLI and integrator secret handling cases: AC-019 keychain leg, AC-023 |
| 3 | SRISK-07 excessive support or administrator scope | 12 | Role matrix cases per actor: AC-020 |
| 3 | SRISK-11 personal data past minimization in exports, push, or provider flows | 12 | Export and payload minimization cases: AC-007, AC-030 |
| 3 | SRISK-15 provider failure or withdrawal halts dependent flows | 12 | Provider outage cases per QAS-07 and sandbox failure legs at L2 |
| 3 | SRISK-16 offline acceptance of a revoked or expired credential | 12 | Offline deny and bounded lag cases: AC-026, HIL-08; fail-closed Proposed default carries the design until the ruling lands |
| 3 | SRISK-17 door, occupancy, or tamper state diverges from physical state | 12 | Mismatch, jam, and tamper cases: AC-031, AC-033, HIL-03, HIL-05, HIL-09 |
| 4 | SRISK-05 spoofed controller session | 10 | Enrolment binding and topic denial cases: AC-016, HIL-01, HIL-10, HIL-14 |
| 4 | SRISK-08 emergency access with weakened control | 10 | Dual-control bench cases: AC-028, HIL-17; Contradictory ruling recorded in each run record |
| 4 | SRISK-13 compromised or unsupported component | 10 | Firmware version recording and runtime support cases: HIL-01, HIL-10; runtime decision under DEC-RACI-03 |
| 4 | SRISK-14 ransomware or destructive fault reaches data and backups | 10 | Timed restore exercises with tenant scope and isolation counts: QAS-08; restore-poisoning leg blocked per F-12 (Section 8) |
| 5 | SRISK-12 prior-holder data retained at a kiosk or shared device | 9 | Session wipe checks at L3 and L4: AC-035 audio and privacy clear legs |
| 5 | SRISK-18 disposal of a held record or retention past schedule | 9 | Disposal block and hold check cases: AC-029 |
| 6 | SRISK-09 custody or audit record altered or removed | 8 | Append-only and compensating correction cases: AC-022, AC-027 |

Writers design cases for order 1 and 2 rows before order 3 rows when fixture capacity forces a sequence. A test design slot for a Blocked row in Section 8 stays empty until the blocking record lands. Design order revisits at each wave gate with rescored exposure from the risk owner.

## 8. Strategy inputs F-12 and F-13

The Phase 11 handoff Section 7 carries two open items into Phase 12 with a due trigger at Phase 12 entry, before test scope locks. Table 6 records each item as a strategy input with the scope consequence.

**Table 6. F-12 and F-13 strategy inputs.**

| ID | Gap | Owner | Scope consequence in this strategy |
|---|---|---|---|
| F-12 | Tenant connector (INT-08) and ransomware/restore-poisoning threat rows landed at Phase 12 integration as THR-34 to THR-37 in the threat model addendum, with design cases SECTEST-CONN-01/02 and SECTEST-RESTORE-01/02 in QA-SECTEST. Controls read Gap; execution evidence Unknown; pass verdicts Blocked until build and test records land | A12-security-architect with A11-messaging-integration-architect | Tenant connector integration cases and restore-poisoning recovery cases stay Blocked. The resilience sibling carries the block on QAS-08 restore drill scope. A14 records design cases at the named SECTEST identifiers with zero executed verdict until build and test records land |
| F-13 | Privacy-harm threat rows for inference (DPIA-03), template leakage (DPIA-04), and biometric handling (DPIA-08) landed at Phase 12 integration as THR-38 to THR-40 in the threat model addendum, tied to SECTEST-PRIV-06/07/08. Controls read Gap; execution evidence Unknown; pass verdicts Blocked until build and test records land | A12-security-architect with A13-privacy-compliance-specialist | Privacy cases for the three DPIA rows stay Blocked until THR rows tie each row to CTRL-17, CTRL-22, and the biometric gate. Biometric presentation cases at L3 (HIL-12 biometric leg) stay gated on the A13 assessment record in HW-TESTPLAN Section 5 |

Phase 11 entry also requires every CTRL Gap row in the control and evidence matrix to carry a test-design pointer before test scope locks. The tenant isolation and security testing sibling owns the pointer per CTRL row. A14 records a missing pointer as a coverage defect at the phase gate and blocks the affected suite verdict at L2.

## 9. Cross-cutting fault themes

Phase 12 activity 4 names twelve fault themes for test design. Table 7 maps each theme to the owning criterion or HIL row and the home level. Writers design each theme at the software leg first (L1 or L2) and at the physical leg where AC-CAT flags Yes or Partial.

**Table 7. Fault theme map.**

| Theme | Owning rows | Home level |
|---|---|---|
| Duplicate command or acknowledgement | AC-025; HIL-06; DEV-005, DEV-008 | L1 simulator dedup, L2 broker, L3 single actuation |
| Replay (token, credential, command) | AC-016, AC-023, AC-024; HIL-01, HIL-07 | L2 platform, L3 controller leg |
| Stale or revoked credential | AC-023, AC-026; HIL-08, HIL-12, HIL-14 | L2 validation path, L3 presentation and reconnect |
| Offline mid-operation | AC-012, AC-026; HIL-08, HIL-11 | L2 queue logic, L3 disconnected unit |
| Reconnect and reconciliation | AC-012; HIL-08, HIL-11, HIL-15 | L2 replay logic, L3 restore reports plus inspection |
| Reconciliation (standalone) | TC-11, TC-36 in QA-FUNCATALOG Section 3; AC-012 | L2 logic, L3 restore reports plus inspection |
| Door jam or ajar | AC-033; HIL-03 | L3 fault injection |
| Occupancy mismatch or wrong compartment | AC-031; HIL-05 | L3 dual-identity records |
| Power loss or network loss | AC-012, AC-033; HIL-11 | L3 loss and restore cycle |
| Wrong tenant | AC-021; HIL-01 topic binding leg | L2 negative suite; L3 enrolment binding |
| Revoked device certificate | AC-016; HIL-14 | L2 broker denial, L3 failed reconnect |
| Event reorder and stale reports | AC-012; HIL-13, HIL-15 | L1 and L2 flag logic, L3 skew and staleness legs |
| Expired command | AC-024; HIL-07 | L1 platform validator, L3 zero-actuation leg |

## 10. Open values that block thresholds

Writers hold every threshold-dependent verdict as Blocked or counts-only until the owning record states the value. HW-TESTPLAN Section 9 carries the hardware open values (acknowledgement deadlines, command lifetimes, dedup retention, offline thresholds, clock skew tolerance, sensor presence per model, firmware reporting, telemetry fields, certificate periods, workload values, lab inventory, and the dual-control contradiction). ARCH-QAS Section 6 carries the scenario open values (runtime support under C-13, deployment mode under C-06, backup cadence against the RPO figure, workload values, availability boundary, audit denominator, offline ruling, expiry durations, and retention periods). QA-MGMT Table 6 carries the organization open values. A run against an Unknown threshold records the measured value and records Blocked for the threshold claim, per HW-TESTPLAN Section 2.

## 11. Traceability and status note

Writers mark this strategy Proposed at issue on 2026-12-15. Test evidence under this strategy: none. Run records produced under this strategy: zero. Approval record: none. Approver: Unknown.

Writers trace levels L0 to L4, entry gates E-01 to E-08, and HIL-01 to HIL-17 to HW-TESTPLAN Sections 3, 4, and 5. Writers trace the cross-walk rows to AC-CAT criteria AC-001 to AC-041 and hardware-in-loop flags in AC-CAT Section 8, to negative cases in AC-CAT Section 9, and to case identifiers TC-01 to TC-40 in the functional catalog sibling. Writers trace design order to SEC-RISKREG rows SRISK-01 to SRISK-18 with exposure scores marked Assumption. Writers trace F-12 and F-13 to the Phase 11 handoff Section 7 and to DPIA-03, DPIA-04, and DPIA-08 rows in the privacy assessment through the handoff wording. Writers trace environment rungs to QA-ENV Section 2, coverage counting to QA-LEVELS Section 4, gate verdicts to QA-GATES Sections 2 to 4, and evidence elements to QA-MGMT Section 7. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A14-qa-verification-engineer | Initial Phase 12 strategy QA-STRATEGY: canonical levels L0 to L4 reused from HW-TESTPLAN, test type cross-walk with responsible roles, responsibility per level, environment rung pointer, SRISK exposure design order, F-12/F-13 scope blocks, and fault theme map | Pending A15, A12, and A0 review |
