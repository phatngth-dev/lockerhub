# LockSys Test Plans

Governing standard: ISO/IEC/IEEE 29119 series, test documentation. Writers structure this plan on the test plan template in `docs/02-templates/test-plan.md` without stating unverified section numbers.
Owner role: QA Engineer (`docs/01-roles/qa-engineer.md`).
Companion strategy: [test-strategy.md](test-strategy.md). Writers record strategy approval as Unknown. No approver or approval date exists in the sources for this restatement.

## 1. Introduction and scope

Writers state the scope in one rule. Writers test every hook below exactly as the module file states the hook. Writers copy each Test hooks section from `docs/05-projects/locksys/modules/<module>.md` without renumbering any TH-FR identifier. Writers mark every hook Not run because no source records an execution. Writers count a result only with command, environment, outcome, date, and artifact path, per the v2 test strategy result rule in [test-strategy.md](test-strategy.md) Section 3.

Writers trace requirements to the SRS in [../01-requirements/srs.md](../01-requirements/srs.md) and to the traceability matrix in [../01-requirements/traceability-matrix.md](../01-requirements/traceability-matrix.md). Writers exclude no module. Writers record excluded scope as the gap rows in Sections 3.11, 3.13, 3.14, and 3.15.

## 2. Entry and exit criteria

Writers apply the entry and exit gates in [test-strategy.md](test-strategy.md) Section 6 to every module section below. Entry requires the deployment decision for C-06, the runtime decision for C-13, compliance applicability assessments, and story acceptance evidence for the release scope. Exit requires five-part run records, measured NFR results or an explicit Unknown label, human review of security-relevant changes, and no open Critical or High severity defect. Writers state severity definitions as Unknown until the QA Engineer records them.

## 3. Module test plans

### 3.1 tenants

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/tenants.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-001 | FR-001 | Run tenant creation happy path, invalid slug and duplicate slug cases, then assert default admin, welcome email, applied RLS policies and audit event (test-strategy Section 5.1). |
| TH-FR-002 | FR-002 | Upload logo, set colors, configure custom domain and assert branded portal, kiosk and notification output (test-strategy Sections 1 and 6, E2E T021). |
| TH-FR-003 | FR-003 | Toggle a plan feature off, assert a 403 response, then assert cache invalidation within 60 seconds (test-strategy Section 5.3). |
| TH-FR-004 | FR-004 | Configure uptime target, response time target and escalation rules, then assert stored SLA parameters and an audited change (test-strategy Section 6, unit T005). |
| TH-FR-005 | FR-005 | Suspend an active tenant, assert all API access blocks within 1 minute with data preserved, then reactivate and assert restored login (test-strategy Section 5.4). |
| TH-FR-006 | FR-006 | Request a tenant data export, assert JSON/CSV completion within 24 hours and link expiry after 7 days (test-strategy Section 5.5). |
| TH-FR-007 | FR-007 | Confirm tenant deletion, assert PII anonymization within 30 days, retained anonymized financial records and a logged deletion (test-strategy Section 5.5). |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.2 facilities

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/facilities.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-008 | FR-008 | Create site, zone, bank and unit records, then assert parent and child links and an audited site creation with a default zone (test-strategy Section 3.1; checklist T100 to T103). |
| TH-FR-009 | FR-009 | Connect a dashboard client over WebSocket, assert occupancy, device health and alert updates, then load 1,000 lockers and assert completion within 2 seconds (test-strategy Section 3.3). |
| TH-FR-010 | FR-010 | Publish controller telemetry over MQTT, assert schema validation, storage with tenant_id, threshold alerting and load handling for 10,000 devices (test-strategy Section 3.2; checklist T110 and T130). |
| TH-FR-011 | FR-011 | Configure zone ADA reach height, force and touchless parameters, then assert stored parameters, hierarchy visibility and a generated compliance report (test-strategy Section 3.1). |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.3 assignment-engine

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/assignment-engine.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-012 | FR-012 | Submit a 30x20x15 cm parcel, assert assignment to a Medium or larger locker within 500ms, then repeat with no suitable locker and assert a no available locker outcome (test-strategy Section 2.1). |
| TH-FR-013 | FR-013 | Request an IT asset checkout below 80% battery and assert rejection, then place a candidate locker in maintenance and assert exclusion (test-strategy Section 2.2). |
| TH-FR-014 | FR-014 | Submit an evidence assignment request through the policy evaluator and assert security level matching, access control enforcement and custody logging (test-strategy Sections 1 and 3, T202). |
| TH-FR-015 | FR-015 | Reserve a locker for a subscriber for a subscription period and assert renewal handling without a conflicting assignment (test-strategy Sections 1 and 3, T202). |
| TH-FR-016 | FR-016 | Create a day-use assignment, advance time past expiry and assert automatic release with usage tracking recorded (test-strategy Sections 1 and 3, T210). |
| TH-FR-017 | FR-017 | Override an automated assignment with a reason, then assert original release, new assignment, dual logging and user notification (test-strategy Section 3, T211). |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.4 access-credentials

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/access-credentials.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-018 | FR-018 | Submit a valid 6-digit PIN and assert grant within 200ms with a logged event, then submit an invalid PIN and assert denial with a recorded failure (test-strategy Section 2.1). |
| TH-FR-019 | FR-019 | Scan a QR credential, assert JWT validation within 200ms and a logged access event, covering rejection of an expired or invalid token (test-strategy Section 3, T301). |
| TH-FR-020 | FR-020 | Present a valid RFID tag and assert validation within 200ms with a logged event, then present an unknown tag and assert denial (test-strategy Sections 1 and 3, T310). |
| TH-FR-021 | FR-021 | Present a biometric credential and assert validation within the 500ms biometric budget with a logged event (test-strategy Section 1). |
| TH-FR-022 | FR-022 | Fail four times, assert lockout at the fifth failure for 30 minutes with an alert, assert permanent revocation at ten cumulative failures and assert counter reset on success (test-strategy Section 2.2). |
| TH-FR-023 | FR-023 | Generate a guest pass with a configured expiry, assert time limited access scoped to one locker and assert host notification plus access logging (test-strategy Section 3, T303; module PRD F-AC-031). |
| TH-FR-024 | FR-024 | Revoke an active credential and assert immediate invalidation, session termination, revocation logging and no reactivation path (test-strategy Section 2.3). |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.5 parcels

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/parcels.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

Each hook traces one FR to the module test strategy in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/test-strategy.md`.

| Hook | FR | Test hook from the test strategy |
|---|---|---|
| TH-FR-025 | FR-025 | Unit tests for the parcel lifecycle (#T500) cover pre-registration; the strategy scope lists parcel pre-registration in Section 1. |
| TH-FR-026 | FR-026 | Section 2.1 tests a successful deposit and rejects an invalid assignment code; integration tests cover the Assignment Engine (#T510). |
| TH-FR-027 | FR-027 | Section 2.2 tests QR pickup and PIN pickup; the end to end test covers multi-factor pickup (#T521). |
| TH-FR-028 | FR-028 | Section 2.3 tests overdue notification and escalation; unit tests cover hold period calculation (#T502) and overdue escalation (#T503). |
| TH-FR-029 | FR-029 | Section 2.3 tests auto return to sender after 7 days; the end to end test covers the RTS flow (#T522). |
| TH-FR-030 | FR-030 | The strategy scope lists damage claims in Section 1; unit tests for the parcel lifecycle (#T500) and the notification pipeline (#T511) carry the claim flow until a dedicated case exists. |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.6 it-assets

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/it-assets.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

Each hook traces one FR to the module test strategy in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/test-strategy.md`.

| Hook | FR | Test hook from the test strategy |
|---|---|---|
| TH-FR-031 | FR-031 | Unit tests for asset CRUD (#T600) cover registration; the strategy scope lists asset registration in Section 1. |
| TH-FR-032 | FR-032 | Section 2.1 tests successful checkout and rejects checkout below 80 percent battery; unit tests cover checkout validation (#T601). |
| TH-FR-033 | FR-033 | The end to end test covers the complete asset lifecycle (#T620); the strategy scope lists the check-in workflow in Section 1. |
| TH-FR-034 | FR-034 | Section 2.2 tests real-time charging status updates and failure alerts; unit tests cover battery monitoring (#T602). |
| TH-FR-035 | FR-035 | Section 2.2 tests the maintenance alert at the usage threshold; the end to end test covers maintenance scheduling (#T621). |
| TH-FR-036 | FR-036 | Integration tests cover the MDM connector (#T610); the strategy scope lists MDM/CMDB integration in Section 1. |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.7 evidence

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/evidence.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

Each hook traces one FR to the module test strategy in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/test-strategy.md`.

| Hook | FR | Test hook from the test strategy |
|---|---|---|
| TH-FR-037 | FR-037 | Unit tests for evidence CRUD (#T700) cover registration; the strategy scope lists evidence registration in Section 1. |
| TH-FR-038 | FR-038 | Section 2.1 tests a custody transfer with both signatures and an immutable record; unit tests cover custody tracking (#T701). |
| TH-FR-039 | FR-039 | Section 2.2 tests authorized access and denies access with HTTP 403 plus a security alert; unit tests cover access validation (#T702). |
| TH-FR-040 | FR-040 | Compliance tests cover chain of custody integrity (#T721); the strategy scope lists evidence export in Section 1. |
| TH-FR-041 | FR-041 | Compliance tests cover retention policy enforcement (#T722) against the 7-year minimum in Section 1. |
| TH-FR-042 | FR-042 | Integration tests cover the audit logger (#T711) and the encryption service (#T710); compliance tests verify CJIS (#T720). |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.8 keys

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/keys.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

Each hook traces one FR to the module test strategy in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/test-strategy.md`.

| Hook | FR | Test hook from the test strategy |
|---|---|---|
| TH-FR-043 | FR-043 | Unit tests for key CRUD (#T800) cover registration; the strategy scope lists key registration in Section 1. |
| TH-FR-044 | FR-044 | Section 2.1 tests single key checkout and records the checkout event with the hold period start. |
| TH-FR-045 | FR-045 | The end to end test covers the complete key lifecycle (#T820); the strategy scope lists the checkout and return workflow in Section 1. |
| TH-FR-046 | FR-046 | Section 2.1 tests out-of-schedule denial; unit tests cover schedule validation (#T801) and integration tests cover the schedule engine (#T811). |
| TH-FR-047 | FR-047 | Section 2.2 tests bulk checkout of 10 keys in one transaction; the load test covers 50-key bulk checkout (#T831). |
| TH-FR-048 | FR-048 | Section 2.3 tests RFID detection within 100 ms and real-time location update; performance tests cover RFID latency (#T830). |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.9 rentals

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/rentals.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-049 | FR-049 | Create, read, update and change status of a plan, then assert feature mapping and pricing configuration persist (test-strategy Sections 1 and 3, T900). |
| TH-FR-050 | FR-050 | Activate a Premium plan selection and assert subscription creation, feature enablement, immediate billing start and a confirmation within the 30 second activation budget (test-strategy Section 2.1). |
| TH-FR-051 | FR-051 | Emit usage events for locker hours, API calls and storage, assert hourly aggregation into billing, then feed 1,000 events and assert exact counts with no duplicates (test-strategy Section 2.2). |
| TH-FR-052 | FR-052 | Upgrade a Basic tenant to Premium and assert immediate effect with prorated billing, then schedule a downgrade and assert effect at the next billing cycle (test-strategy Section 2.1). |
| TH-FR-053 | FR-053 | Cancel a subscription and assert confirmation, retained data handling and a reactivation path within the cancellation scope (test-strategy Section 1). |
| TH-FR-054 | FR-054 | Reach a renewal date with a valid payment method and assert auto-renewal, then repeat with a failing payment and assert reminder, retry and grace period handling (test-strategy Section 1). |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.10 billing

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/billing.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-055 | FR-055 | #T1010 Stripe API integration tests; #T1030 PCI-DSS compliance verification | Integration, security | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/billing/test-strategy.md` |
| TH-FR-056 | FR-056 | #T1000 invoice calculation unit tests; #T1001 tax calculation unit tests | Unit | Same test strategy |
| TH-FR-057 | FR-057 | #T1010 Stripe API integration tests; #T1011 webhook processing integration tests | Integration | Same test strategy |
| TH-FR-058 | FR-058 | #T1021 subscription lifecycle E2E test | E2E | Same test strategy |
| TH-FR-059 | FR-059 | #T1002 usage aggregation unit tests | Unit | Same test strategy |
| TH-FR-060 | FR-060 | #T1020 complete billing flow E2E test (reporting assertions) | E2E | Same test strategy; project plan names MRR, revenue by tenant/plan, churn, and export |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.11 maintenance

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/maintenance.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-061 | FR-061 | #T1100 work order validation unit tests; #T1101 priority logic unit tests | Unit | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/maintenance/test-strategy.md` |
| TH-FR-062 | FR-062 | #T1110 notification pipeline integration tests (first #T1110 in source) | Integration | Same test strategy |
| TH-FR-063 | FR-063 | #T1102 scheduling algorithm unit tests | Unit | Same test strategy |
| TH-FR-064 | FR-064 | No dedicated issue. #T1120 complete maintenance flow E2E test covers parts steps. Gap recorded. | E2E (partial) | Same test strategy |
| TH-FR-065 | FR-065 | #T1120 complete maintenance flow E2E test | E2E | Same test strategy |
| TH-FR-066 | FR-066 | #T1121 preventive maintenance cycle E2E test; #T1110 asset locking integration tests (second #T1110 in source) | E2E, integration | Same test strategy |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

Gap rows for this module:

| Gap ID | Requirement | Gap | Status |
|---|---|---|---|
| TH-FR-064 gap | FR-064 | No dedicated parts inventory issue exists in the module test strategy. #T1120 complete maintenance flow E2E test covers parts steps only. Writers record this hook as a partial gap until an owner adds a dedicated parts inventory issue. | Not run, partial coverage only |

### 3.12 notifications

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/notifications.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-067 | FR-067 | #T1210 email service (SendGrid) integration tests | Integration | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/notifications/test-strategy.md` |
| TH-FR-068 | FR-068 | #T1211 SMS service (Twilio) integration tests | Integration | Same test strategy |
| TH-FR-069 | FR-069 | #T1220 multi-channel delivery E2E test | E2E | Same test strategy |
| TH-FR-070 | FR-070 | #T1202 queue processing unit tests; #T1220 multi-channel delivery E2E test | Unit, E2E | Same test strategy |
| TH-FR-071 | FR-071 | #T1220 multi-channel delivery E2E test | E2E | Same test strategy |
| TH-FR-072 | FR-072 | #T1200 template rendering unit tests; #T1201 variable resolution unit tests; #T1221 template management E2E test | Unit, E2E | Same test strategy |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

### 3.13 identity-users

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/identity-users.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-073 | FR-073 | #T1310 auth API integration tests | Integration | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/identity-users/test-strategy.md` |
| TH-FR-074 | FR-074 | #T1301 JWT generation unit tests; #T1310 auth API integration tests | Unit, integration | Same test strategy |
| TH-FR-075 | FR-075 | #T1310 auth API integration tests (profile endpoints) | Integration | Same test strategy |
| TH-FR-076 | FR-076 | #T1302 RBAC validation unit tests; #T1320 auth endpoint penetration testing | Unit, security | Same test strategy |
| TH-FR-077 | FR-077 | No dedicated MFA issue. #T1310 auth API integration tests and #T1322 session management tests cover the challenge path. Gap recorded. | Integration, security (partial) | Same test strategy |
| TH-FR-078 | FR-078 | #T1311 SSO connector integration tests | Integration | Same test strategy |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

Gap rows for this module:

| Gap ID | Requirement | Gap | Status |
|---|---|---|---|
| TH-FR-077 gap | FR-077 | No dedicated MFA issue exists in the module test strategy. #T1310 auth API integration tests and #T1322 session management tests cover the challenge path only. Writers record this hook as a partial gap until an owner adds a dedicated MFA issue. | Not run, partial coverage only |

### 3.14 integrations

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/integrations.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-079 | FR-079 | #T1400 webhook signing unit tests; #T1410 webhook delivery integration tests; #T1420 complete webhook flow E2E test | Unit, integration, E2E | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/integrations/test-strategy.md` |
| TH-FR-080 | FR-080 | #T1402 API key validation unit tests; #T1421 API key lifecycle E2E test | Unit, E2E | Same test strategy |
| TH-FR-081 | FR-081 | #T1411 Zapier connector integration tests | Integration | Same test strategy |
| TH-FR-082 | FR-082 | No dedicated ERP issue. #T1411 covers the connector test pattern only. Gap recorded. | Integration (partial) | Same test strategy |
| TH-FR-083 | FR-083 | No dedicated health monitoring issue. #T1410 webhook delivery integration tests cover delivery monitoring only. Gap recorded. | Integration (partial) | Same test strategy |
| TH-FR-084 | FR-084 | #T1401 rate limiting logic unit tests; #T1431 rate limiting load test | Unit, performance | Same test strategy |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

Gap rows for this module:

| Gap ID | Requirement | Gap | Status |
|---|---|---|---|
| TH-FR-082 gap | FR-082 | No dedicated ERP issue exists in the module test strategy. #T1411 Zapier connector integration tests cover the connector pattern only. Writers record this hook as a partial gap. | Not run, partial coverage only |
| TH-FR-083 gap | FR-083 | No dedicated integration health monitoring issue exists in the module test strategy. #T1410 webhook delivery integration tests cover delivery monitoring only. Writers record this hook as a partial gap. | Not run, partial coverage only |

### 3.15 pricing-plans

Writers copy the Test hooks section from `docs/05-projects/locksys/modules/pricing-plans.md` below. Writers add a Status column value of Not run to every hook in the prose rule: no source records an execution for any hook in this section.

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-085 | FR-085 | #T1510 plan management integration tests | Integration | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/pricing-plans/test-strategy.md` |
| TH-FR-086 | FR-086 | #T1500 pricing calculation unit tests; #T1520 complete pricing flow E2E test | Unit, E2E | Same test strategy |
| TH-FR-087 | FR-087 | #T1501 discount validation unit tests; #T1511 discount system integration tests; #T1521 discount redemption E2E test | Unit, integration, E2E | Same test strategy |
| TH-FR-088 | FR-088 | #T1502 plan comparison unit tests | Unit | Same test strategy |
| TH-FR-089 | FR-089 | No dedicated template issue. #T1510 plan management integration tests cover plan CRUD only. Gap recorded. | Integration (partial) | Same test strategy |
| TH-FR-090 | FR-090 | No dedicated analytics issue. #T1500 pricing calculation unit tests cover calculation only. Gap recorded. | Unit (partial) | Same test strategy |

Status for every hook in this section: Not run. Proposed until a five-part run record exists.

Gap rows for this module:

| Gap ID | Requirement | Gap | Status |
|---|---|---|---|
| TH-FR-089 gap | FR-089 | No dedicated plan template issue exists in the module test strategy. #T1510 plan management integration tests cover plan CRUD only. Writers record this hook as a partial gap. | Not run, partial coverage only |
| TH-FR-090 gap | FR-090 | No dedicated pricing analytics issue exists in the module test strategy. #T1500 pricing calculation unit tests cover calculation only. Writers record this hook as a partial gap. | Not run, partial coverage only |

## 4. Non-functional verification rows

Writers copy each NFR identifier, category, requirement, target, and measurement basis from Section 7 of [../01-requirements/srs.md](../01-requirements/srs.md). Writers preserve both NFR-016 rows because the source carries the identifier twice for tenant capacity and device capacity. Writers mark every row Not run and Proposed because the v2 SRS marks every row Not measured and no execution record exists. Writers never present a target as a measured result.

| ID | Category | Requirement | Target | Measurement basis | Status |
|---|---|---|---|---|---|
| NFR-001 | Performance | Dashboard load time | <2 seconds | p95 for 1,000 lockers | Not run, Proposed |
| NFR-002 | Performance | MQTT ingestion throughput | 10,000+ concurrent devices | Sustained load | Not run, Proposed |
| NFR-003 | Performance | Credential validation | <200ms | p95 | Not run, Proposed |
| NFR-004 | Performance | Biometric validation | <500ms | p95 | Not run, Proposed |
| NFR-005 | Performance | Assignment engine response | <500ms | p95 | Not run, Proposed |
| NFR-006 | Performance | Telemetry query latency | <5 minutes | From ingestion | Not run, Proposed |
| NFR-007 | Performance | WebSocket concurrent users | 500+ per tenant | Simultaneous connections | Not run, Proposed |
| NFR-008 | Performance | RLS overhead | <5ms | Per query | Not run, Proposed |
| NFR-009 | Security | Data encryption at rest | AES-256 | All PII/sensitive data | Not run, Proposed |
| NFR-010 | Security | Data encryption in transit | TLS 1.3 | All API communications | Not run, Proposed |
| NFR-011 | Security | Authentication | JWT + MFA | All user sessions | Not run, Proposed |
| NFR-012 | Security | Authorization | RBAC | All API endpoints | Not run, Proposed |
| NFR-013 | Security | Audit logging | Immutable | All data mutations | Not run, Proposed |
| NFR-014 | Security | Penetration testing | Quarterly | Third-party audits | Not run, Proposed |
| NFR-015 | Security | Vulnerability scanning | Continuous | Automated tools | Not run, Proposed |
| NFR-016 (duplicate ID) | Scalability | Tenant capacity | 500+ tenants | Concurrent tenants | Not run, Proposed |
| NFR-016 (duplicate ID) | Scalability | Device capacity | 10,000+ devices | Concurrent devices | Not run, Proposed |
| NFR-017 | Scalability | Storage scalability | PB-scale | Time-series data | Not run, Proposed |
| NFR-018 | Scalability | Horizontal scaling | Stateless services | Load balancer | Not run, Proposed |
| NFR-019 | Reliability | Platform uptime | 99.9% | Monthly SLA | Not run, Proposed |
| NFR-020 | Reliability | Data durability | 99.999999999% | 11 nines | Not run, Proposed |
| NFR-021 | Reliability | Backup frequency | Daily | Automated backups | Not run, Proposed |
| NFR-022 | Reliability | Disaster recovery | <4 hours RTO | Recovery time objective | Not run, Proposed |
| NFR-023 | Reliability | Failover | <5 minutes RPO | Recovery point objective | Not run, Proposed |
| NFR-024 | Usability | WCAG compliance | 2.1 AA | Accessibility audit | Not run, Proposed |
| NFR-025 | Usability | Mobile responsiveness | 320px+ | Viewport support | Not run, Proposed |
| NFR-026 | Usability | Browser support | Chrome, Firefox, Safari, Edge | Latest 2 versions | Not run, Proposed |
| NFR-027 | Usability | Keyboard navigation | Full | All interactive elements | Not run, Proposed |
| NFR-028 | Maintainability | Code coverage | >80% | Unit tests | Not run, Proposed |
| NFR-029 | Maintainability | Code review | 100% | All PRs | Not run, Proposed |
| NFR-030 | Maintainability | Documentation | Comprehensive | API docs, runbooks | Not run, Proposed |
| NFR-031 | Maintainability | Monitoring | Full observability | Logs, metrics, traces | Not run, Proposed |
| NFR-032 | Compliance | GDPR compliance | Full | Art.17, Art.20, consent | Not run, Proposed |
| NFR-033 | Compliance | HIPAA compliance | Full | PHI protection, audit | Not run, Proposed |
| NFR-034 | Compliance | PCI-DSS compliance | Level 1 | Card data handling | Not run, Proposed |
| NFR-035 | Compliance | FedRAMP compliance | Moderate | Security controls | Not run, Proposed |
| NFR-036 | Compliance | CJIS compliance | Full | Evidence chain of custody | Not run, Proposed |
| NFR-037 | Compliance | SOC 2 Type II | Certified | Annual audit | Not run, Proposed |
| NFR-038 | Compliance | ISO 27001 | Certified | ISMS implementation | Not run, Proposed |

## 5. Environments, data, and resources

Writers state environments as Assumptions where the sources stay silent. Writers assume a local developer environment for unit hooks and an integration environment with PostgreSQL, Redis, RabbitMQ, and TimescaleDB test instances or containers for integration hooks. Writers state the hardware test environment for kiosk, RFID, biometric, and locker controller hooks as Unknown. Writers state tool versions and the performance tool choice as Unknown. Writers state owners per [test-strategy.md](test-strategy.md) Section 5 and dates as Unknown because no source states a calendar for test execution.

## 6. References

Writers govern test documents under the ISO/IEC/IEEE 29119 series as recorded in [standards-register.md](../../../00-framework/standards-register.md). Writers trace requirements to [srs.md](../01-requirements/srs.md), design to [sad.md](../03-architecture/sad.md), and module hooks to the 15 files under [modules/](../modules/).

## 7. Test items

Writers test one item per module in Section 3 plus the non-functional rows in Section 4. Writers name each item by module file and FR range. Writers mark hardware items (lock controllers, RFID readers, biometric readers, kiosk touch) as items with an Unknown test environment.

## 8. Features to test and features not to test

Writers test: every TH-FR hook in Section 3, tenant isolation negative cases once an integration environment exists, and NFR rows in Section 4 by measurement method the row names. Writers do not test in this plan: hardware-in-loop locker behaviour (environment Unknown), load and soak volumes beyond the NFR-001 to NFR-003 thresholds (tool choice Unknown), and any compliance certification audit (external assessment, out of scope).

## 9. Approach

Writers apply the level strategy, test design approach, and entry, suspension, and exit rules in [test-strategy.md](test-strategy.md). Writers run unit hooks in a local developer environment and integration hooks against PostgreSQL, Redis, RabbitMQ, and TimescaleDB test instances where the hook needs them.

## 10. Resources and schedule

Writers assign owners per [test-strategy.md](test-strategy.md) Section 5. Writers state dates, effort, and hardware rig availability as Unknown because no source states a calendar. Writers record the first scheduled run per module in Section 3 when the delivery manager sets one.

## 11. Risks and contingencies

Writers trace test risks to [risk-register.md](../02-planning/risk-register.md): environment absence blocks integration hooks, hardware absence blocks device hooks, and the duplicate NFR-016 identifier (C-04) blocks unambiguous NFR reporting until an owner renumbers it. Contingency for each risk: state the blocked hooks as Not run with the reason, never as passed.

## 12. Deliverables and traceability

Writers deliver one results record per run under this folder: run date, environment, hook IDs executed, pass or fail per hook, defect links, and the five-part record (command, test, report, result, evidence path) the traceability note requires. Writers trace every result row to its FR identifier in [srs.md](../01-requirements/srs.md).

## Traceability and status note

Writers trace each hook to its FR identifier in [../01-requirements/srs.md](../01-requirements/srs.md), to its module file under `docs/05-projects/locksys/modules/`, and to the module test strategy named inside the copied hook text. Writers trace each NFR row to the SRS Section 7 table. Writers mark the whole plan Proposed. Writers record the first executed run in this folder with the five-part record when a run exists.
