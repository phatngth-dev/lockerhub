---
id: AUDIT-EVIDENCE-GAP
title: LockSys Missing Evidence Report (AUDIT-EVIDENCE-GAP)
status: draft
owner: A1-repository-evidence-analyst
reviewers:
  - A19-independent-technical-auditor
  - A0-documentation-architect
source_baseline:
  repository_commit: "c9e5d003cea4b3e12cd278bb30b3757a0a7ac954"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: verified
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Missing Evidence Report (AUDIT-EVIDENCE-GAP)

Owner: A1-repository-evidence-analyst. Reviewers: A19-independent-technical-auditor and A0-documentation-architect. Status: draft. Evidence status: Verified for the register counts in Section 1, measured by script at the baseline commit in the front matter. Approval record: none. Approver: Unknown. Date: 2026-12-15.

A1 measured this report at commit `c9e5d003cea4b3e12cd278bb30b3757a0a7ac954`. The tracked tree at that commit holds zero product implementation artifact, zero executed test record, and zero measured performance record. A1 therefore registers each missing artifact with an owner and a blocking scope. Readers find the companion counts in the [traceability report](traceability-report.md) (AUDIT-TRACE). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive path. Legacy lineage names appear in words: the locker-hub-apis lineage (2025-06-15) and the lockerrental lineage (2024-06-29).

## 1. Purpose, scope, and register rules

A1 wrote this report for Phase 15 activities 1, 6, and 9. Activity 1 inventories deliverables and evidence status. Activity 6 audits target metrics. Activity 9 publishes the missing-evidence report.

**Register rule.** Each EV row states one claim area, one missing artifact, one accountable owner role, and the phases or claims the artifact blocks. A1 assigns each row to one group: product implementation, hardware profiles, test execution, performance baselines, provider contracts, approvals, or lab evidence. A1 counts 34 register rows in Groups A to H. Group E in source order sits between Group D and Group G in each phase gate reading;

**Evidence rule.** A1 reads an artifact as missing where the tracked tree at the baseline commit holds zero file of the artifact class. A1 bases each row on a count or a status field in AUDIT-TRACE: front matter census (Section 5), coverage counts (Section 4), claim register (Section 6), and target register (Section 7). A1 cites the AUDIT-TRACE section beside each group heading.

**Status rule.** Each missing artifact blocks the status value in the blocking column. Document owners produce each artifact after the audit. A19 reviews evidence and edits zero reviewed material. A1 repairs zero document in this phase outside the two audit reports.

**Sources.** A1 reads the [requirements traceability matrix](../04-requirements/requirements-traceability-matrix.md), the [test levels and coverage model](../14-quality/test-levels-and-coverage.md), the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md), the [nonfunctional requirements catalog](../04-requirements/nonfunctional-requirements.md), the [performance, load, and soak test plan](../14-quality/performance-load-and-soak-test-plan.md), the [control and evidence matrix](../13-privacy-compliance/control-and-evidence-matrix.md), the [retention, deletion, and legal hold document](../07-data/retention-deletion-and-legal-hold.md), and the Phase 00, Phase 04, and Phase 14 handoffs.

## 2. Register summary

**Table 1. Missing-evidence rows by group.**

| Group | Rows | AUDIT-TRACE basis |
|---|---|---|
| A. Product implementation | 5 | Section 5 census: zero Implemented front matter value; Section 4: catalog links assert zero execution |
| B. Hardware profiles | 4 | Section 4.2: per-model fields Unknown in QA-LEVELS Table 4 and HW-TESTPLAN gates |
| C. Test execution | 6 | Section 4.1 and 4.2: 40 of 40 TC cases Not run; zero AC Passed record; PROC-13 and FR gap rows |
| D. Performance baselines | 5 | Section 4.3: 13 of 18 candidate NFR named in QA-PERF; Section 7: zero Measured target row |
| E. Provider contracts | 4 | Section 4.4: CTRL rows at Gap; PRI-006 provider terms Unknown in SEC-CAT |
| F. Approvals | 6 | Section 7: 45 Proposed NFR rows, 12 Unknown NFR rows, 5 Contradictory target rows |
| G. Lab evidence | 4 | Section 4.2: zero bench record per HIL row; QA-LEVELS Table 4 lab inventory Unknown |
| Total | 34 |  |

A1 counts zero Measured target row in AUDIT-TRACE Table 12. A1 counts zero Implemented, Tested, or Approved assertion claim for product scope in AUDIT-TRACE Table 11. Each EV row therefore blocks a status advance and blocks zero current document claim, since writers hold each product claim at Proposed in the deliverable set. Each row states the future status the artifact unlocks.

## 3. Missing-evidence register

### A. Product implementation (5 items)

| ID | Claim area | Missing artifact | Owner | Blocking phases and claims |
|---|---|---|---|---|
| EV-01 | LockSys codebase | Tracked code tree with stack manifests, database migrations, and CI workflow files for the LockSys product | Sponsor confirms the canonical code location; A7-dotnet-backend-architect owns the stack record | Blocks each Implemented claim for FR, SEC, DEV, and SYS rows; blocks build-phase evidence for Phases 06 to 11 design claims |
| EV-02 | Requirement approval records | Canonical decision log entries naming approver, date, and scope for the FR, SR, SYS, IFR, DEV, SEC, PRI, SAF, and A11Y sets | Sponsor / Product Owner with A4-requirements-engineer | Blocks Approved status for FR-001 to FR-112 and each sibling requirement family |
| EV-03 | Runtime and deployment decision (DEC-P00-03) | Decision record for deployment mode and a supported runtime version, with .NET 10 LTS adoption or a funded support extension for the .NET 8 baseline past end of support on 2026-11-10 | Sponsor with A5-enterprise-system-architect | Blocks environment freeze records, benchmark environment fields for NFR-101 to NFR-118, and SYS runtime rows |
| EV-04 | Application channel decision (DEC-P00-01) | Decision record for the v1 channel set, with native application scope or a responsive web and PWA only ruling | Sponsor / Product Owner with A3-product-business-analyst and A8-frontend-accessibility-architect | Blocks native surface claims in UX and application documents and channel-scoped AC rows |
| EV-05 | Tenant isolation build artifacts | Database schema artifact, row-level security policy definitions, and tenant context enforcement records per DATA-TENANCY | A9-data-multitenancy-architect with A7 | Blocks Verified status for SEC-017, SEC-018, TEN rows, and the NFR-108 paired benchmark |

### B. Hardware profiles (4 items)

| ID | Claim area | Missing artifact | Owner | Blocking phases and claims |
|---|---|---|---|---|
| EV-06 | Per-model device profile records | Profile record per locker model: manufacturer, model, controller revision, firmware version, protocol version, door and occupancy sensors, latch and tamper signals, credential methods, and power-loss safe state | A10-iot-hardware-architect with each hardware vendor | Blocks DEV-001 to DEV-017 Verified status, INV-23 and INV-24 reporting claims, and HIL entry gates per model |
| EV-07 | Device timing and lifetime values per profile | Recorded values for acknowledgement deadline, command timeout, command lifetime, credential allowance lifetime, dedup retention, offline cache window, heartbeat, and clock skew tolerance per command class, tenant policy, and device profile | A10 with A11-messaging-integration-architect and A12-security-architect | Blocks threshold claims in TC-03, TC-35, TC-36, TC-38, TC-39 and HIL-02, HIL-04, HIL-06 to HIL-08, HIL-11, HIL-13 |
| EV-08 | Lab and simulator configuration record | Attended lab unit inventory with firmware versions per unit, simulator build and version scheme, and simulator configuration control record | Lab Lead role (name Unknown) with A10 and A11 | Blocks L1 simulator entry and each L3 bench cycle under HW-TESTPLAN Section 4 gates |
| EV-09 | Component and controller certification records | Exact part fit record for the secure element class, controller certification evidence per model, and firmware signing record per firmware version | A10 with each component and controller vendor | Blocks hardware claims past class-level facts for the secure element and controller families in SEC-DEVICE and HW catalog rows |

### C. Test execution (6 items)

| ID | Claim area | Missing artifact | Owner | Blocking phases and claims |
|---|---|---|---|---|
| EV-10 | Functional case run records | Five-part run record per case TC-01 to TC-40: case ID, environment and version record, outcome, run date in UTC, and artifact path | A14-qa-verification-engineer | Blocks Tested status for 40 of 40 cases and each QG verdict resting on catalog cases |
| EV-11 | Acceptance execution records | Run record with outcome Passed per criterion AC-001 to AC-041, with Failed, Blocked, Waived, and Not run subtotals reported apart | A14 with A12-security-architect, A13-privacy-compliance-specialist, and A8 for family rows | Blocks acceptance claims for 41 of 41 criteria and AC execution coverage in QA-LEVELS Section 4.1 |
| EV-12 | Tenant isolation suite execution records | Run records for TEN-01 to TEN-16 and SECTEST rows with per-tenant seed counts, deny outcomes, and foreign data counts per surface | A14 with A9 and A12 | Blocks QG-05 verdict, SEC-017 and SEC-018 evidence, and the NFR-115 suite target |
| EV-13 | Accessibility audit records | Audit record per frame and criterion under the ruled WCAG edition, with tool selection record and defect list | A8-frontend-accessibility-architect with A14; sponsor or legal confirms the edition | Blocks A11Y-001 to A11Y-010 Verified status and the QG-12 verdict |
| EV-14 | Offboarding case and FR gap test rows | Dedicated PROC-13 case in QA-FUNCATALOG and AC rows or recorded deferrals for FR-091 to FR-112, with TC or AC links for FR-103, FR-105, FR-106, FR-107, FR-108, FR-109, and FR-112 | A14 with A4-requirements-engineer | Blocks PROC section coverage at 13 of 13 and FR AC-or-TC union coverage at 112 of 112 |
| EV-15 | Field pilot and UAT records | Pilot acceptance record per unit with site conditions and open defect list, and UAT record per journey with task outcome per actor role | A14 with ACT-03 Site Manager for pilot acceptance | Blocks L4 claims for pilot configurations and operator task completion claims |

### D. Performance baselines (5 items)

| ID | Claim area | Missing artifact | Owner | Blocking phases and claims |
|---|---|---|---|---|
| EV-16 | Benchmark records for latency and capacity targets | Benchmark record per workload with workload values, warmup, duration, sample size, environment versions, and p95 results for TM-01 to TM-07, TM-09, and TM-15 rows in AUDIT-TRACE Section 7 | A15-performance-sre-engineer with A14 | Blocks Measured status for each latency, throughput, and connection target in NFR-101 to NFR-110, NFR-112, and NFR-118 |
| EV-17 | Performance rows or deferrals for five candidate requirements | QA-PERF row or recorded deferral with a pointer per identifier for NFR-111, NFR-114, NFR-115, NFR-116, and NFR-117 | A15 with A9 (NFR-111, NFR-116), A12 and A14 (NFR-115), Operations Lead (NFR-114) | Blocks a QA-PERF coverage claim at 18 of 18 candidate requirements |
| EV-18 | Availability measurement model and uptime records | Service boundary, exclusion list, and monitoring source record for KPI-14 and SLI-01, with monthly available-minute counts from the monitoring record | Operations Lead with A15 | Blocks a Measured or Approved reading of the 99.9 percent availability target (TM-10) |
| EV-19 | Restore drill records and recovery mechanism | Timed restore drill record per exercise with backup identifier, restore timestamps, loss interval, and isolation validation counts, plus a mechanism record (log shipping or replication) for the RPO figure or a revised figure by decision record | Operations Lead with A9 and A15; Product Owner approval | Blocks Measured status for RTO under 4 hours and RPO under 5 minutes (TM-13, TM-14; REC-01, REC-02) |
| EV-20 | Durability counting unit and loss records | Counting unit record (record-years, object-years, or byte-years) with loss event counts and window length per NFR-116 | A9 with Product Owner approval | Blocks a reproducible reading of the 11 nines durability figure (TM-11) |

### E. Provider contracts (4 items)

| ID | Claim area | Missing artifact | Owner | Blocking phases and claims |
|---|---|---|---|---|
| EV-21 | Payment provider contract and PCI scope assessment | Provider agreement record with contract terms, service regions, subprocessor list, webhook verification scheme per provider, and PCI scope assessment per COM-PAY | A17-commercial-billing-analyst with A13 for PCI and data terms | Blocks provider legs of FR-055 to FR-060, IFR payment rows, and PCI compliance claims past assessment scope |
| EV-22 | Messaging and hosting provider terms | Email, SMS, push, and webhook provider terms with regions and subprocessor lists, plus MQTT broker and hosting provider terms with SLA and region records | A11 with A15 and A13; sponsor office for hosting terms | Blocks IFR provider rows, PRI-006 flow reviews, and notification clock claims past Proposed status |
| EV-23 | Partner credential form and connector contracts | Ruling record for client credentials against API key presentation (SEC-005 against BC-04), plus per-connector contract records for INT-08 tenant connectors with scope, field mapping, and rotation values | A12-security-architect with A11; tenant system operators per connector | Blocks UG-DEVAPI examples, THR-34 and THR-35 control evidence, and connector sync claims |
| EV-24 | Hardware vendor delivery terms | Vendor agreement records per controller and locker model with certification terms, firmware support periods, and delivery conditions | Sponsor office with A10 and A17 | Blocks procurement and fleet deployment claims and per-model support period statements |

### F. Approvals (6 items)

| ID | Claim area | Missing artifact | Owner | Blocking phases and claims |
|---|---|---|---|---|
| EV-25 | Numeric target approval register | Decision log entries with approver and date per target row: 45 Proposed NFR rows, 10 coverage targets in QA-LEVELS Table 3, and SEC-010 parameter values (token lifetimes, rotation, reuse detection, signing key rotation, password hashing, key management) | Sponsor / Product Owner with A15, A14, and A12 per row | Blocks Approved status for each Proposed target, each coverage target value, and each security parameter value |
| EV-26 | Retention schedule and legal hold authority | Retention period per data class and vertical with legal hold authority record, disposal ownership, and a ruling on the FR-041 7 year evidence period against rival retention positions | A13 with counsel; A12 for hold mechanics | Blocks RET row periods, PRI disposal rows, and tenant offboarding deletion steps per class |
| EV-27 | Emergency access ruling (dual control) | Decision record stating the dual control scope: unconditional two-person rule per INV-30 against per-tenant policy per EX-09, with the authorized person list rule | Information Security Lead function (A12-security-architect) | Blocks SAF-008 and SEC-027 emergency rows past the Proposed default and HIL-17 witness duties |
| EV-28 | Parcel and rental timing values | Decision record stating one timing set for hold, reminder, grace, auto-return, rental renewal, and pending-payment windows, retiring the 72 hour against 7 day pair | Domain Expert with Product Manager; Finance Lead for rental windows | Blocks duration assertions in TC-19 to TC-21 and FR-026, FR-028, FR-029 timing rows |
| EV-29 | Offline acceptance bounds | Decision record with offline limit, cache window, and revocation lag bounds, or a recorded fail-closed confirmation with bounds | Security Engineer function with A12 and A13 | Blocks DEV and SEC offline rows past the fail-closed Proposed default and TC-35 and TC-36 threshold claims |
| EV-30 | Commercial values and support service values | Sponsor approval records for plan values and dimension rates, metering start trigger (PROC-06 payment bind against BR-24 confirmed start), suspension effect on live rentals, support hours, response clocks per SEV tier, rosters, and channel addresses | Sponsor with Finance Lead (A17 function); A12 and A13 for the suspension safety ruling | Blocks COM-PRICE values, first invoice design, COM-METER suspension rows, and SUP-MODEL clock and hours rows |

### G. Lab evidence (4 items)

| ID | Claim area | Missing artifact | Owner | Blocking phases and claims |
|---|---|---|---|---|
| EV-31 | Lab commissioning gate record | Gate record per HW-TESTPLAN Section 4 entry gate E-01 to E-08 for one bench cycle, with unit identity, firmware and protocol versions, and witness role per row | Lab Lead role with A10; ACT-10 operates bench units | Blocks L3 entry for each HIL row and bench run records under EV-10 hardware legs |
| EV-32 | HIL bench run records | Bench run record per HIL-01 to HIL-17 row with unit identity, procedure version, expected and reported values, fault injection steps, and defect handling per HW-TESTPLAN Section 8 | A14 records runs; A10 owns capability gates; ACT-03 witnesses acceptance legs | Blocks physical evidence for door, credential, occupancy, jam, tamper, power loss, and maintenance return claims |
| EV-33 | Pilot site commissioning records | Site record per pilot unit with power and network conditions, commissioned unit list, and firmware version per unit | ACT-03 Site Manager with A10 | Blocks L4 pilot observations past pilot configuration scope and pilot load, soak, failover, and recovery readings |
| EV-34 | Emergency opening drill record | Drill record for CMD-09 emergency opening with two authorized persons, reason, door state before and after, and post-action review signature | A12 with A10; ACT-03 site witness per site | Blocks SAF-008 physical leg evidence past the Proposed control record |

## 4. Group notes

**Group A (product implementation).** Writers hold each architecture, data, interface, and application document at Proposed evidence status. EV-01 to EV-05 collect the build artifacts each document family waits on. A sponsor record naming the canonical code location closes the first uncertainty in EV-01. Each later row closes with artifacts in the tracked tree, since a decision log entry alone proves zero build behaviour.

**Group B (hardware profiles).** Writers record per-model capability as Unknown in HW catalog rows, INV-23, and INV-24. EV-06 collects profile records. EV-07 collects the timing and lifetime values each profile carries. EV-08 and EV-09 collect configuration and certification records. Each bench cycle at L3 waits on EV-06 and EV-08 for the model under test.

**Group C (test execution).** QA-FUNCATALOG marks each case Not run. QA-LEVELS Section 4 defines each coverage measure with a denominator and records zero executed coverage at issue. EV-10 to EV-15 collect the run records each measure counts. EV-14 closes the two trace breaks in AUDIT-TRACE BT-02 and BT-03 at case design level, and EV-10 closes the execution level for the same rows.

**Group D (performance baselines).** NFR-CAT records 45 Proposed target rows and 12 Unknown target rows over 57 rows, with zero Measured row. QA-PERF names 13 of 18 candidate identifiers. EV-16 collects benchmark records for the 13 named identifiers and the adopted latency rows. EV-17 closes the five absent identifiers in AUDIT-TRACE BT-05. EV-18 to EV-20 collect the measurement model, drill, and counting unit records each non-latency figure waits on.

**Group E (provider contracts).** CTRL-MATRIX records Gap status on 40 of 40 rows. PRI-006 holds provider terms Unknown per flow. EV-21 to EV-24 collect contract and ruling records per provider class. Each row names the A-role owner in the source document for the flow.

**Group F (approvals).** Each Proposed target in AUDIT-TRACE Table 12 names an approver role. EV-25 collects the approval register. EV-26 to EV-30 collect the schedule, safety, timing, offline, and commercial ruling records. Each ruling record retires one rival value pair in AUDIT-TRACE Table 12 (TM-08, TM-14, TM-18, TM-19, TM-24) or sets one Unknown value (TM-16, TM-17, TM-21).

**Group G (lab evidence).** QA-LEVELS Table 4 records lab inventory, unit list, firmware versions, and lab lead name as Unknown. HW-TESTPLAN Section 4 gates each bench cycle on commissioning records. EV-31 to EV-34 collect commissioning, bench, pilot site, and drill records. EV-32 records the bench run artifacts and EV-31 records the entry gate artifacts for the same cycles. A reader traces each HIL row to EV-31 for entry and EV-32 for execution.

## 5. Checker note and reproducibility

A1 ran each count from the tracked tree at the baseline commit in the front matter with Python parsers and `git ls-files`. A reader reproduces each register count from AUDIT-TRACE Sections 4 to 7 and the source documents named in Section 1. A1 ran the gate checker after adding this report and the sibling traceability report:

`python3 docs/tools/check_docs.py` prints `OVERALL: PASS (G-PROSE manual)`. Gate lines read: G-LINK PASS (3479 links checked); G-PHRASE PASS (canonical=68, indexes=68/68, roles=18, roles>=3=18); G-ID-COVER PASS (128 IDs, missing=[]); G-STANDARDS PASS (13 register rows); G-TRACE PASS (90 rows, fails=[]); G-MOCKUP PASS (pngs=24, vector_pdf=yes); G-PDF PASS (size=2698702, images=24).

G-PROSE reads SKIP in the checker output. A1 recorded a manual stop-slop pass over this report: active voice with a named actor, zero em dash or en dash character, and zero archive path. The checker proves document gates and proves zero product behaviour claim.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A1-repository-evidence-analyst | Initial Phase 15 audit report AUDIT-EVIDENCE-GAP: missing-evidence register EV-01 to EV-34 in seven groups at HEAD c9e5d003 | Pending A19-independent-technical-auditor and A0-documentation-architect review |
