---
id: QA-ENV
title: LockSys Test Environment and Data (QA-ENV)
status: draft
owner: A14-qa-verification-engineer
reviewers:
  - A10-iot-hardware-architect
  - A9-data-multitenancy-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "f6bc967e381799a89dca0b179b26346e07c1f682"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29119 series
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Test Environment and Data (QA-ENV)

Status: draft. Evidence status: Proposed. The QA and Verification Engineer (A14) owns this document with hardware input from the IoT and Hardware Architect (A10) and data input from the Data and Multitenancy Architect (A9). The Documentation Architect (A0) reviews this document. Approval record: none. Approver: Unknown. Writers claim zero test execution in this document. The tracked repository holds zero test environments, zero simulator builds, zero synthetic fixtures of record, and zero bench units at the baseline commit in the front matter.

## 1. Purpose and scope

A14 writes this document for Phase 12 activity 3: data fixtures, synthetic test tenants, device simulators, vendor sandbox, test credentials, and safe hardware lab procedures. Readers use this document to assign each test run to one environment rung, to seed a synthetic tenant with a recorded fixture version, and to block a run with a missing environment record.

Writers take the environment levels and the five-part run record from the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md) (HW-TESTPLAN) Sections 2 and 3, the event envelope and simulator leg duties from the [event catalog](../08-interfaces/event-contracts/event-catalog.md) (EVT-CAT), the isolated restore and tenant scope rules from [data migration and export](../07-data/data-migration-and-export.md) (DATA-MIGRATION), and the candidate hardware status from the [hardware catalog](../09-hardware/hardware-catalog.md) (HW-CATALOG). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite EVT, HIL, HW, and DEV labels as trace anchors and claim zero implementation from a citation.

Scope in: the environment ladder in Section 2, synthetic tenant fixtures in Section 3, device simulator duties in Section 4, vendor sandbox status in Section 5, test credential duties in Section 6, and safe hardware lab procedures in Section 7. Scope out: test level definitions and coverage duties, functional test cases, tenant isolation test cases, performance workloads, and release gates. Sibling Phase 12 documents own each scope-out item under the titles in words in this paragraph: the test strategy, the test levels and coverage document, the functional and domain test catalogue, the hardware integration and HIL testing document, the tenant isolation and security testing document, the performance load and soak test plan, and the quality gates and release criteria document.

## 2. Environment ladder

A14 assigns one rung to each run record. A rung PASS records evidence at the rung level and carries zero weight at a higher rung, per the promotion rule in HW-TESTPLAN Section 2. Writers mark each rung rule Proposed.

| Rung | Name and purpose | Data rule | Exit record |
|---|---|---|---|
| ENV-1 | Local developer environment. A developer runs unit and component checks on a workstation. The rung proves code behaviour for one component. | Synthetic fixture data from Section 3 with a deterministic seed. A developer writes zero production record and zero production credential value to a local store. | Local run record with fixture version, code version, and outcome per check |
| ENV-2 | Simulator environment. A11 and A14 run device-leg contract cases against a simulator endpoint. The rung proves platform and broker logic for message forms, correlation joins, and timeout conversion. HW-TESTPLAN level L1 sits on this rung. | Synthetic device identities bound to a synthetic tenant and an enumerated locker set. The simulator carries zero physical door claim. | Simulator run record with simulator version, configuration identifier, synthetic tenant identifier, and outcome per case |
| ENV-3 | Integration environment. A14 runs platform, broker, and simulator endpoint together. HW-TESTPLAN level L2 sits on this rung. The rung proves end-to-end software behaviour across the gateway. | Synthetic tenant sets with a second synthetic tenant for cross-tenant negative cases. The environment holds zero production personal data. | Integration run record with service and broker versions, fixture version, workload line where a case carries one, and outcome per case |
| ENV-4 | HIL bench environment. ACT-10 operates one commissioned physical unit in an attended lab. HW-TESTPLAN level L3 sits on this rung. The rung proves device behaviour for the exact unit in the run record. | A test tenant with a bound facility, locker bank, and compartment set per gate E-06 in HW-TESTPLAN Section 4. The bench holds zero production personal data. | Bench run record per HIL row with unit identity, firmware and protocol versions, procedure version, and witness role |
| ENV-5 | Staging environment. The delivery team runs release-candidate checks in a deployment-shaped environment. The rung proves deployment configuration and upgrade behaviour. | Synthetic tenant fixtures at release scale. A staging load carries zero production data copy and zero production personal record. A staging data load with a production source needs an A9 and A13 record with a named approver; the approver record reads Unknown at issue in this document. | Staging run record with deployment topology identifier, fixture version, service versions, and outcome per check |
| ENV-6 | Field pilot environment. ACT-03 accepts pilot units at a commissioned pilot site. HW-TESTPLAN level L4 sits on this rung. The rung proves behaviour on pilot units under pilot site conditions. | Pilot tenant records for the pilot configuration, and test items for each acceptance leg. The pilot record names site, power, and network conditions. A pilot PASS carries zero fleet-wide claim. | Pilot acceptance record per unit with site conditions, ACT-03 acceptance, and open defect list |

Writers route each run to the lowest rung that proves the claim. A hardware claim routes to ENV-4 or ENV-6. A simulator PASS at ENV-2 records software evidence and records zero hardware evidence, per HW-TESTPLAN Section 2.

## 3. Synthetic tenant fixtures

### 3.1 Seed shapes in words

A14 owns a fixture generator that writes one synthetic tenant set per run record. Table 1 states each seed shape in words. A shape names fields and zero example personal value.

**Table 1. Synthetic seed shapes.**

| Shape | Fields in words | Generation rule |
|---|---|---|
| Synthetic tenant | Tenant identifier with a test prefix and a sequence number; tenant display name from a fixed test name list; tenant lifecycle state; plan reference for tests with a billing leg | The generator creates the identifier from the fixture version and the sequence. The generator assigns each synthetic tenant to one synthetic tenant set. |
| Facility and zone | Facility identifier under the tenant identifier; facility display name from a fixed test name list; one or more zone identifiers | The generator creates facility and zone identifiers under the tenant identifier. A test name list holds zero real site name and zero real address. |
| Locker bank and compartment | Bank identifier under the facility identifier; compartment identifiers under the bank identifier; size class value per compartment; door and occupancy seed state per compartment | The generator creates bank and compartment identifiers in sequence. Size class values come from a fixed test list. Door seed state starts ClosedEmpty or ClosedOccupied with an occupancy seed value per compartment. |
| Device and controller record | Device identifier under the facility identifier; locker set binding; firmware version value; protocol version value; `schemaVersion` support list | The generator creates device records for simulator runs. A bench run replaces a simulator device record with the E-01 unit identity line from HW-TESTPLAN Section 4. |
| Credential holder and credential | Holder identifier under the tenant identifier; holder display name from a fixed test name list; credential type; credential scope; credential state; expiry line | The generator creates holders with zero real personal data. The generator records zero secret value in the fixture output. Section 6 governs each secret value. |
| Assignment and custody item | Assignment identifier; compartment identifier; item reference from a fixed test item list; deposit or pickup seed state | The generator creates test items with descriptive test names. The generator records zero real parcel, key, asset, or evidence item identity. |

### 3.2 Generation rules

Writers apply six generation rules to each fixture set:

1. **Synthetic source.** The generator derives each value from code and a recorded fixture version. A transform with a production row as source creates zero fixture record. A9 reviews the generator source with A14 at each fixture version change.
2. **Zero real personal data.** A fixture output holds zero real name, zero real address, zero real email value, zero real phone value, zero card number value, and zero biometric template value. A13 reviews each new field in a seed shape. A field with zero A13 review blocks the fixture version.
3. **Tenant scope per row.** Each tenant, facility, bank, compartment, device, holder, credential, and assignment record carries one synthetic tenant identifier. A record with a foreign tenant identifier fails the fixture check and blocks the run.
4. **Deterministic reset.** A run starts from a recorded fixture version with a recorded seed value. A14 names the fixture version and the seed reference in each run record. The seed value itself lives in the generator configuration under Section 6 duties. The seed value reads Unknown at issue in this document.
5. **Two-tenant sets for negative cases.** An integration or staging run with a cross-tenant case seeds a second synthetic tenant from the same fixture version. DATA-MIGRATION Section 4.2 states the isolated restore duty with production tenant identities out of the test scope. Writers apply the same exclusion rule to each fixture set.
6. **Count reconciliation.** The generator writes a count per shape. The run record reconciles seed count, loaded count, and zero-count query result per shape. A count difference with zero named cause blocks the run.

Fixture refresh cadence, generator tool choice, and fixture storage location read Unknown. A14 records each value with the delivery team before the first run counts as evidence.

## 4. Device simulator duties

A11 owns the simulator build with A14. A10 reviews simulator fidelity limits per simulator release. Table 2 states each simulator duty and the limit on the duty. Each limit restates HW-TESTPLAN Section 6 in run terms.

**Table 2. Simulator duties and limits.**

| Duty | Simulator behaviour | Limit |
|---|---|---|
| Door and latch legs | The simulator emits door state and latch reports in the shared envelope per EVT-02 in EVT-CAT, joined through `correlationId` and compartment identity. | The simulator actuates zero physical latch. A door cycle PASS at ENV-2 records software evidence for the cycle logic and zero hardware evidence for actuation. |
| Occupancy leg | The simulator emits occupancy reports per EVT-03 with device time in `occurredAt` and receipt time in `recordedAt`. | The simulator measures zero physical occupancy. Sensor resolution, sensor technology, and mismatch behaviour per model read Unknown. |
| Tamper leg | The simulator emits a tamper alert episode per EVT-04 for a fault case with zero matching authorized command. | The simulator detects zero physical tamper. A model with zero tamper signal records zero tamper detection for the model at ENV-4. |
| Firmware and version leg | The simulator reports a configured firmware version, controller revision, and `schemaVersion` support list at enrolment and first connect. | The simulator proves zero firmware behaviour for a model. Firmware mismatch refusal at a physical unit needs an ENV-4 run per HIL-10 in HW-TESTPLAN Section 5. |
| Command and ack leg | The simulator receives commands, returns acknowledgements per EVT-01, and suppresses or delays an acknowledgement for a timeout case. | The simulator proves platform timeout conversion to `device_timeout` and `device_offline`. Ack deadline values read Unknown, per HW-TESTPLAN Section 9. |
| Duplicate and replay leg | The simulator delivers one command identity twice and replays queued reports with original `eventId` values. | The simulator proves platform dedup on `eventId` and `commandId`. Controller dedup retention per model reads Unknown. |
| Offline and reconnect leg | The simulator disconnects, queues reports, and reconnects with retained state and a Last Will offline publish per EVT-12. | The simulator proves revalidation logic and fresh command issue. Store-and-forward firmware behaviour, replay ordering on a controller, and fail-open or fail-closed behaviour per model read Unknown. |
| Credential presentation leg | The simulator presents a synthetic credential reference and records a grant or a denial with zero credential value. | The simulator proves validation logic. Reader behaviour per method and per model reads Unknown. |
| Telemetry leg | The simulator publishes periodic telemetry in a configured payload shape for ingestion and threshold alert logic. | Telemetry payload fields and threshold values per model read Unknown. |

Writers state the promotion rule for each duty in one sentence: a simulator PASS promotes a software claim at ENV-2 or ENV-3 and promotes zero hardware claim at ENV-4 or ENV-6.

A14 records simulator version and configuration identifier in each ENV-2 and ENV-3 run record. A configuration change with zero version change invalidates comparison with a prior run record. A14 records each affected prior run as superseded in the run index, per HW-TESTPLAN Section 6.

## 5. Vendor sandbox status

Writers hold vendor sandbox status as Unknown. Table 3 states each sandbox item and the status at the baseline commit.

**Table 3. Vendor sandbox status.**

| Item | Status | Owner role | Unblock record |
|---|---|---|---|
| Sandbox endpoint per candidate family HW-01 to HW-07 in HW-CATALOG | Unknown | A10 | Vendor record with endpoint address, version, and terms |
| Sandbox credential issuance per vendor | Unknown | A10 with A12 review | Credential issuance record under Section 6 duties |
| Sandbox data terms, data location, and retention per vendor | Unknown | A13 with A10 | Vendor data terms record with a dated source document |
| Simulator or sandbox claim for a named model and firmware version | Unknown | A10 | Evidence pack per the eight-field bar in HW-CATALOG Section 4 |
| Sandbox run record in the tracked repository | Zero records | A14 | Run record with vendor, model, firmware version, and outcome per case |

A sandbox PASS records contract evidence at ENV-3 for the sandbox configuration in the run record. A sandbox PASS carries zero hardware claim, zero procurement commitment, and zero capability claim for a model or firmware version outside the sandbox record. Marketing material and verbal vendor assurance carry zero weight in a sandbox review, per HW-CATALOG Section 4.

## 6. Test credential duties

A12 reviews test credential duties with A14. Table 4 states each credential class. A run record names a vault reference for each credential in scope and records zero credential value in the repository, in a fixture output, in a run record, and in a log artifact.

**Table 4. Test credential classes.**

| Class | Scope | Lifetime | Storage reference in repo | Revocation duty |
|---|---|---|---|---|
| Developer local credential | One developer workstation and one synthetic tenant | Short-lived per local policy; value Unknown | Reference name for the local secret store | The developer revokes the credential at fixture reset |
| Simulator client credential | One simulator endpoint and one synthetic locker set | Short-lived; value Unknown | Vault reference name | A14 revokes the credential at simulator version change |
| Broker device credential for a synthetic device | One tenant, one facility, and an enumerated locker set | Short-lived or certificate-bound per device profile; value Unknown | Vault reference name and certificate identifier | A14 revokes the binding at fixture reset and records the revocation |
| Bench unit credential | One commissioned unit at ENV-4 and the bound test tenant | Bound to the bench cycle; value Unknown | Vault reference name and E-01 unit identity line | ACT-10 revokes the credential at decommission per HIL-14 in HW-TESTPLAN Section 5 |
| Staging test user credential | One staging deployment and a synthetic tenant set | Short-lived; value Unknown | Vault reference name | The staging operator rotates the credential per deployment policy; value Unknown |
| Vendor sandbox credential | One vendor sandbox and one synthetic tenant | Per vendor terms; value Unknown | Vault reference name | A10 revokes the credential at vendor engagement end |

Writers apply five duties to each class:

1. **Short-lived issue.** Each credential carries an expiry line. Writers hold expiry values as Unknown per class at issue in this document. A14 records each value with A12 before the first run counts as evidence.
2. **Scoped binding.** Each credential binds one synthetic tenant. A device credential binds one facility and an enumerated locker set. A credential with a scope wider than the run record scope blocks the run.
3. **Vault reference in repo.** A document, a fixture output, and a run record carry a reference name in words or a vault path name. A reference name identifies the vault entry and carries zero secret value.
4. **Zero value in repo.** Writers record zero password value, zero PIN value, zero token value, zero private key value, and zero signing secret value in the repository. A secret value in a fixture output or a log artifact blocks the run and routes to A12 for review.
5. **Revocation record.** A revocation writes a record with credential reference, revoking role, UTC date, and reason in words. A revoked credential presentation at ENV-4 runs per HIL-12 and HIL-14 in HW-TESTPLAN Section 5.

Gate E-06 in HW-TESTPLAN Section 4 names seed credentials with known-good values for a bench cycle. This document proposes a narrowing of gate E-06 for repository artifacts: the run artifact carries the vault reference and the known-good presentation outcome, and the vault carries the value. HW-TESTPLAN E-06 text governs bench intake until A10 with A12 record a ruling in the canonical decision log with maker and date. The ruling carries open with owners A10-iot-hardware-architect and A12-security-architect.

## 7. Safe hardware lab procedures (Proposed)

Writers mark each procedure in this section Proposed. The lab holds zero commissioned unit and zero lab record at the baseline commit. A procedure in this section carries zero validation evidence. The lab lead role owns lab safety duties per HW-TESTPLAN Section 4, and the name of the person in the lab lead role reads Unknown.

**Table 5. Safe hardware lab procedures.**

| Procedure | Proposed rule | Record |
|---|---|---|
| Single-unit bench rule | ACT-10 energises one unit under test at a time on the bench. A second unit stays de-energised with power isolated until ACT-10 records a new E-01 identity line for the second unit. | Unit identity line per cycle and power state line per unit |
| Power isolation | ACT-10 isolates power to a unit before a jam clear, a door ajar clear, and a sensor inspection. ACT-10 records a restoration step after each power-loss case, per the duty table in HW-TESTPLAN Section 4. | Isolation step and restoration step in the procedure version |
| Pinch and actuator safety | ACT-10 keeps hands clear of the door path during command issue. A second person attends fault injection for jam, tamper, and power-loss cases, per gate E-05 in HW-TESTPLAN Section 4. | Clearance rule in the procedure and attendance record |
| Battery handling | ACT-10 records battery state per battery backed unit in the E-01 identity line. A damaged battery routes to the lab lead for removal. | Battery state line per unit |
| Emergency opening | Two authorized persons attend an emergency opening case. The run record names authorizer and second person before actuation, per HIL-17 in HW-TESTPLAN Section 5. | Authorization line in the HIL-17 run record |
| Stop rule | The lab lead stops a cycle for a safety incident, smoke, heat, uncontrolled actuator motion, or a damaged unit. The lab lead records a restart condition before a new cycle starts. | Stop rule in the procedure and incident record after a stop |
| Incident escalation | ACT-10 escalates a bench incident to A14 and A10 on the same UTC date as the incident. | Defect record per HW-TESTPLAN Section 8 |

A bench cycle with a missing duty assignment record or a missing attendance record records Blocked with the gate identifier as the cause, per HW-TESTPLAN Section 4. Power supply ratings, fault equipment inventory, and lab room record read Unknown. A10 with the lab lead role records each value before the first bench cycle.

## 8. Environment records and rung promotion

A14 counts a run as evidence with the five parts in HW-TESTPLAN Section 2: a procedure or test case identifier, an environment record, an outcome, a UTC run date, and an artifact path. Table 6 states the environment record fields per rung.

| Rung | Environment record fields |
|---|---|
| ENV-1 | Fixture version, seed reference, code version |
| ENV-2 | Simulator version, configuration identifier, synthetic tenant identifier, broker version |
| ENV-3 | Service versions, broker version, fixture version, synthetic tenant identifiers |
| ENV-4 | E-01 unit identity line, firmware and protocol versions, procedure version, duty assignment record, attendance record |
| ENV-5 | Deployment topology identifier, service versions, fixture version |
| ENV-6 | Site identifier, power and network conditions, unit identity per pilot unit, ACT-03 acceptance line |

A rung promotion needs the exit record from the prior rung for the same claim. A bench run at ENV-4 needs an ENV-2 and ENV-3 baseline for the same payload and correlation cases, per gate E-03 in HW-TESTPLAN Section 4. A pilot acceptance at ENV-6 needs a bench run record per HIL row in scope.

## 9. Open values

| Value | Status | Owner role |
|---|---|---|
| Fixture generator tool, seed value, and fixture storage location | Unknown | A14 with A9 review |
| Vault product and vault reference naming scheme | Unknown | A12 with A14 |
| Credential lifetime per class in Table 4 | Unknown | A12 with A14 |
| Vendor sandbox endpoint, terms, and credentials per HW-01 to HW-07 | Unknown | A10 |
| Staging topology identifier and deployment policy values | Unknown | A15 with A14 |
| Lab room, commissioned unit list, fault equipment, power ratings, and lab lead name | Unknown | Lab lead role, name Unknown, with A10 |
| Simulator build and configuration control record | Unknown; zero simulator builds in the tracked repository | A11 with A14 |
| Production-sourced staging data approver record | Unknown | A9 and A13 |

## 10. Traceability and status note

Writers trace the rung ladder and the promotion rule to HW-TESTPLAN Sections 2 and 3. Writers trace simulator duties and limits to EVT-01, EVT-02, EVT-03, EVT-04, and EVT-12 in EVT-CAT and to HW-TESTPLAN Section 6. Writers trace synthetic tenant scope and isolated test scope rules to DATA-MIGRATION Sections 2.5, 3.4, and 4.2. Writers trace vendor sandbox status and candidate families HW-01 to HW-07 to HW-CATALOG Sections 3 and 4. Writers trace lab duties to HW-TESTPLAN Section 4 and HIL-01 to HIL-17 in HW-TESTPLAN Section 5. Writers claim zero test execution, zero simulator operation, and zero bench operation from a citation.

Writers mark this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A14-qa-verification-engineer | Initial Phase 12 draft QA-ENV: environment ladder ENV-1 to ENV-6, synthetic tenant seed shapes and generation rules, simulator duties and limits, vendor sandbox Unknown status, test credential duties, and Proposed safe lab procedures | Pending A10, A9, and A0 review |
