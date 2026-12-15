# LockSys Test Strategy

Governing standard: ISO/IEC/IEEE 29119 series, test documentation. Writers structure this strategy on the test strategy template in `docs/02-templates/test-strategy.md` without stating unverified section numbers.
Owner role: QA Engineer (`docs/01-roles/qa-engineer.md`).
Reviewers: System Architect, Business Analyst, Security Engineer, DevOps and SRE, Delivery Manager, Sponsor and Product Owner roles.
Status: Proposed. Writers restated this strategy from the v2 test strategy in the frozen source archive and from the 15 per-module test strategies in the ways-of-work catalog in the frozen source archive. Readers find full source paths in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Writers consolidate the module strategies here and keep the detail in [test-plans.md](test-plans.md).

## 1. Purpose and quality goals

Writers state the quality goal plainly. Writers prove that each restated requirement in the SRS behaves as written, and writers record only executed results as evidence. The v2 sources report no test project, no test configuration, and no CI run in the v2 repository. Writers therefore mark every test outcome in this set Not run. Writers claim no coverage figure as measured. NFR-028 sets a target of more than 80 percent unit test coverage. Writers treat that figure as a target, never as a result.

| Quality characteristic | Source target | Status |
|---|---|---|
| Functional suitability | 100 percent acceptance criterion validation in the tenants module test strategy exit line | Proposed, Not run |
| Performance | NFR-001 to NFR-008 latency, throughput, and scale targets in the SRS | Proposed, Not run |
| Security | NFR-009 to NFR-015 encryption, authentication, authorization, audit, penetration testing, vulnerability scanning | Proposed, Not run |
| Usability | NFR-024 to NFR-027 WCAG, responsiveness, browser support, keyboard navigation | Proposed, Not run |
| Reliability | NFR-019 to NFR-023 uptime, durability, backup, recovery targets | Proposed, Not run |
| Maintainability | NFR-028 to NFR-031 coverage, review, documentation, observability | Proposed, Not run |

## 2. Scope and level strategy

Writers test every module in [test-plans.md](test-plans.md) at the levels the module test strategies name. Writers use the level names the sources use: unit, integration, API, end-to-end, security, performance, and compliance. Writers add system and acceptance naming only as the entry and exit gates in Section 6, because the module strategies do not name separate system-level suites.

| Level or type | Goal | Entry criteria | Exit criteria | Owner role |
|---|---|---|---|---|
| Unit | Prove validators, handlers, domain rules, pricing and invoice calculations, template rendering, and scheduling logic in isolation. Module hooks name unit tests for billing calculations, pricing calculations, discount validation, plan comparison, key CRUD, evidence CRUD, and message template rendering. | Build compiles and the unit test project exists. | All unit hooks pass or carry a recorded waiver. | QA Engineer with Backend Engineer |
| Integration | Prove database behaviour with row-level security, Redis caching, RabbitMQ delivery, SignalR updates, TimescaleDB metering, and external provider connectors for Stripe, SendGrid, Twilio, Zapier, SSO, and MDM. | Integration services run in the test environment. | Integration hooks pass, including tenant isolation negative tests for tenants and facilities. | QA Engineer with Backend Engineer |
| API | Prove status codes, envelope shape, and error format on each endpoint. | API build runs and seed data loads. | API hooks return the expected status and body for happy and denial paths. | QA Engineer |
| End-to-end | Prove complete flows: subscription lifecycle, billing flow, maintenance flow, pricing flow, webhook flow, key lifecycle, parcel multi-factor pickup, and asset lifecycle. | Unit and integration suites pass for the modules in the flow. | Each end-to-end hook passes with a recorded artifact. | QA Engineer |
| Security and compliance | Prove credential lockout and revocation, RBAC denial with HTTP 403, audit logger behaviour, encryption service behaviour, CJIS checks, PCI-DSS checks, and penetration testing hooks. | Security test cases exist for the module in scope. | No security hook fails without a waiver. Penetration test reports exist where NFR-014 applies. | Security Engineer with QA Engineer |
| Performance | Prove latency budgets under NFR-001 to NFR-008 and load hooks such as rate limiting load tests, RFID latency tests, and bulk checkout load tests. | Seeded dataset at the stated size and a load tool choice exist. Both items stay Unknown in the sources. | Measured p95 or load results meet the SRS target, or writers record Unknown with the reason. | QA Engineer with DevOps and SRE |
| Accessibility | Prove keyboard operation, focus visibility, contrast, text scaling, labels, and error identification against WCAG 2.2 checks for frames M1 to M12. | Rendered frames or a built UI exist. | Each WCAG check in the user guide accessibility section carries a recorded result. | QA Engineer with UX Researcher |

Writers automate unit, integration, API, and repeatable end-to-end hooks. Writers keep exploratory testing for kiosk hardware behaviour, RFID reading, biometric capture, and locker door operation, because the sources name hardware behaviour without a hardware test rig. Writers record hardware rig details as Unknown until an owner defines the rig.

## 3. Test design approach

Writers derive each hook from one requirement acceptance criterion. The module files carry one test hook per FR identifier, named TH-FR-nnn, and [test-plans.md](test-plans.md) copies those hooks without renumbering. Writers prioritise hooks by risk. Tenant isolation, credential validation, evidence custody, and payment processing carry the highest risk because a failure exposes another tenant's data, opens a locker for the wrong person, breaks a custody chain, or charges the wrong amount. Writers state fail-first ordering for lockout, denial, and expiry cases because denial paths carry the security risk.

Writers record the five-part result rule from the v2 test strategy. A result counts only with command, environment, outcome, date, and artifact path. Writers use four result statuses: Not run, Passed or Failed, Blocked with a cause, and Waived with a recorded owner decision. Writers never edit a locked story testing section to record a result. Writers record results in this folder.

### Defect severity

Writers state defect severity only as far as the sources state it. The tenants module test strategy exit line names critical and high severity defects and requires none open at exit. Writers adopt the labels Critical and High from that source. Writers state Medium and Low as Unknown in the sources because no inspected module strategy defines them. Writers state severity definitions as Unknown. The QA Engineer defines severity criteria with the delivery team before the first real run and records the definitions in this section through a change request. Writers invent no definition here. Superseded labels note: QA-GATES §5 SEV-1 to SEV-4 governs new records. Critical and High in this legacy strategy map by observed outcome only (`docs/14-quality/quality-gates-and-release-criteria.md` §5) and carry no standalone gate effect.

## 4. Environments and data strategy

The sources name no environment URL, no staging address, and no device farm. Writers state environment names as Assumptions:

| Environment | Purpose | Status |
|---|---|---|
| Local developer environment | Unit tests and early integration runs on one machine | Assumption. The v2 test strategy names a solo-developer local loop. No source names a host. |
| Integration environment | PostgreSQL, Redis, TimescaleDB, and RabbitMQ test instances or containers for integration hooks | Assumption. The v2 test strategy names test instances or containers without naming a provider or address. |
| Hardware test environment | Kiosk panels, RFID readers, biometric readers, and locker controllers for credential and telemetry hooks | Unknown. No source defines the rig, firmware versions, or device inventory. |
| Performance environment | Seeded dataset at stated sizes for latency and load hooks | Assumption. Dataset size follows each NFR target. Tool choice: Unknown. |

Writers ban production personal data from test environments. Writers generate seed data per tenant so isolation tests can prove that one tenant sees zero rows belonging to another tenant. Writers refresh seed data before each recorded run and record the refresh command in the run artifact. Writers state the test project paths from the v2 sources as planned paths only: `tests/LockSys.UnitTests/` and `tests/LockSys.IntegrationTests/`. The directories do not exist in the v2 repository.

## 5. Roles and responsibilities

| Activity | Responsible role | Consulted roles | Approver |
|---|---|---|---|
| Strategy maintenance | QA Engineer | System Architect, Business Analyst, Security Engineer | Sponsor and Product Owner |
| Module test plans | QA Engineer | Backend Engineer, Frontend Engineer, Mobile Engineer, Embedded and IoT Engineer | QA Engineer |
| Test execution and recording | QA Engineer | Module engineers | QA Engineer |
| Security and compliance tests | Security Engineer | QA Engineer, Compliance and Privacy role | Sponsor and Product Owner |
| Accessibility checks | UX Researcher with QA Engineer | Frontend Engineer, Compliance and Privacy role | QA Engineer |
| Environment operation | DevOps and SRE role | Backend Engineer | Delivery Manager |

## 6. Entry, exit, and suspension rules

Writers define release entry gates from the planning release plan in [../02-planning/release-plan.md](../02-planning/release-plan.md):

1. Writers record a deployment decision that resolves contradiction C-06.
2. Writers record a runtime decision that resolves contradiction C-13 on the .NET 8 support horizon.
3. Writers complete framework-by-framework compliance applicability assessments for every regime the PRD names.
4. Writers hold story acceptance evidence for every story in the release scope, recorded against the hooks in [test-plans.md](test-plans.md).

Writers define release exit gates from the same planning release plan and the tenants module test strategy exit line:

1. Writers hold test run records with command, environment, outcome, date, and artifact for the release scope.
2. Writers hold measured results for every NFR in scope, or an explicit Unknown label with the reason. Writers never present a source target as a measured result.
3. Writers hold no open Critical or High severity defect. Severity definitions stay Unknown until the QA Engineer records them per Section 3.
4. Writers complete human review of security-relevant changes.
5. Writers draft release notes from the release notes template before any release statement.

Writers suspend a test cycle when the build fails to compile, when the integration environment lacks the named services, or when seed data fails to load. Writers restart the cycle only after a recorded fix run passes the failed entry check. Writers state suspension and restart thresholds beyond this rule as Unknown in the sources.

## 7. Tools and automation policy

The v2 sources name xUnit for unit and integration tests. Writers state tool versions as Unknown because no source pins a version and no test configuration exists in the v2 repository. Writers state the performance tool choice as Unknown. Writers state the accessibility checker tool choice as Unknown. Writers assign automation maintenance to the QA Engineer and require a review of flaky hooks at each release gate. Writers invent no tool name beyond the sources.

## 8. Risks and metrics

| Risk | Mitigation in sources | Status |
|---|---|---|
| No test execution evidence exists anywhere in the set | Writers mark every hook and NFR row Not run and require the five-part record before any Passed claim | Proposed |
| Simulated scale for 10,000 devices exceeds a small team budget | Writers record the load plan and budget as Unknown before performance hooks run | Unknown |
| Duplicate test issue #T1110 in the maintenance test strategy splits two hooks across one identifier | Writers log the numbering conflict in the contradiction log and track both hooks by FR identifier | Contradictory |
| Missing dedicated hooks for parts inventory, MFA, ERP, integration health, and plan templates | Writers carry explicit gap rows in [test-plans.md](test-plans.md) until owners add dedicated issues | Proposed |

Writers report coverage, pass rate, and defect counts only from executed runs. Writers review those metrics at each release gate. Writers mark forecasts Proposed.

## Traceability and status note

Writers trace quality goals to the SRS in [../01-requirements/srs.md](../01-requirements/srs.md), hooks to the module files in `docs/05-projects/locksys/modules/`, and gates to [../02-planning/release-plan.md](../02-planning/release-plan.md). Writers mark the strategy Proposed. Writers record approval as Unknown. No approver or approval date exists in the sources for this restatement.
