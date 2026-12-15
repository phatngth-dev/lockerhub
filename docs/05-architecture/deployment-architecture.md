---
id: ARCH-DEPLOY
title: LockSys Deployment Architecture
status: draft
owner: A16-cloud-devsecops-architect
reviewers:
  - A10-iot-hardware-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 42010
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Deployment Architecture (ARCH-DEPLOY)

Owner: A16-cloud-devsecops-architect. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim approval for zero placement values in this document. Person names stay Unknown.

## 1. Purpose, scope, and the open deployment mode

The Cloud and DevSecOps Architect (A16) defines the Proposed deployment topology for LockSys. The IoT and Hardware Architect (A10) supplies edge device and kiosk duties. The Messaging and Integration Architect (A11) supplies message tier duties. The Security Architect (A12) reviews placement rules that touch authentication, secrets, and tenant isolation. Readers use this document to place each node, name each failure domain, and find the duty holder for operations in each environment.

Writers take device duties from the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) rows IFR-018 and DEV-001 to DEV-017, offline and evidence duties from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md), command and event duties from [domain events and commands](../03-domain/domain-events-and-commands.md), and interface headings from the platform API and device layer design document held with the project design set. Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite IFR, DEV, CMD, and EVT labels as trace anchors and claim zero implementation from a citation.

Writers record the deployment conflict C-06 from the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md) with both positions in words:

- Position A excludes on-premise deployment and places the platform on public cloud infrastructure.
- Position B designs multi-tenant SaaS operation with self-hosted options, including a container composition view for self-hosted sites.

Writers treat C-06 as Contradictory and open. Decision DEC-P00-03 owns the ruling. Writers carry both modes side by side in Section 2 and commit to zero cloud provider, zero region, and zero hosting product in this document. Each mode column carries status Proposed. Each count, size, and timing value carries status Unknown.

Writers mark each rule in this document Proposed unless a row states Unknown. A Proposed rule states a placement for build and operations planning. A Proposed rule claims zero inspected infrastructure. The repository holds zero deployment artifacts for either mode at the baseline commit.

Companion document: [integration and trust boundaries](integration-and-trust-boundaries.md) defines trust zones, boundary crossings, authentication per crossing, integration failure behaviour, and tenant isolation checkpoints for the nodes in Section 2.

## 2. Deployment topology for both modes

Writers place the same node set in each mode. The mode changes the operator and the hosting substrate. The mode changes zero node duty, zero tenant scope rule, and zero device authentication rule.

| Node | Duty (Proposed in both modes) |
|---|---|
| Edge kiosk service host | Runs the walk-up surface at the site. The kiosk service authenticates with a device-bound credential and the holder presents a locker credential through the access validation flow (IFR-011, CMD-01). The kiosk holds zero OAuth session for the walk-up holder. |
| Locker controller | Actuates one locker set on validated commands, deduplicates on command ID, and reports door, latch, occupancy, and tamper facts per compartment (DEV-005 to DEV-013). Surveillance of the compartment stays with the controller and sensors. Software authorization proves zero physical completion under Rule PHY-RULE-1 in the state model. |
| Device gateway | Terminates the MQTT device leg. The gateway hosts the broker, the enrolment service for DEV-002, schema validation on ingestion, and retained state handling with Last Will offline marking (DEV-003, DEV-004, DEV-016). Tenant, facility, and locker identifiers in topic names match the enrolment binding. |
| API ingress | Terminates the user and partner REST legs over TLS 1.3. The ingress compares the path tenant identifier with the token tenant claim, enforces scope and role with the app tier, and returns rate limit headers (IFR-003, IFR-004, IFR-009). |
| App tier | Runs the platform modules behind the REST surface. The app tier validates actor, tenant, credential or authorizer state, assignment match, and expiry before each door command issue (CMD-01, CMD-09). The app tier publishes commands to the device gateway and joins acknowledgements with sensor evidence before each confirmation (CMD-03, CMD-04). |
| Background worker tier | Runs asynchronous platform work: webhook delivery (IFR-019, IFR-020), notification dispatch, reconciliation jobs for blocked steps, and tenant export jobs. Workers consume platform events in commit order and deduplicate on event ID before each side effect (IFR-021). |
| PostgreSQL | Holds transactional platform records: tenants, facilities, devices, assignments, credentials, custody records, billing records, and audit records. Tenant scope travels on each record and each query (IFR-003). |
| TimescaleDB | Holds time-series telemetry per the device profile: periodic readings in DEV-014 and door and occupancy report history in EVT-02 and EVT-03. Writers mark the telemetry store assignment Proposed pending the data architecture contract. Storage variant and retention stay Unknown. |
| Redis | Holds cache entries and short-lived coordination records: idempotency response storage (IFR-007), rate limit counters (IFR-009), and tenant-scoped cache entries. Key naming and retention values stay Unknown. The trust companion sets the tenant checkpoint for cache keys. |
| RabbitMQ | Carries internal platform messages between the app tier and the background worker tier: outbound webhook delivery work, notification dispatch work, and reconciliation work. Writers mark the tier split Proposed: the MQTT broker terminates the device leg and RabbitMQ carries internal platform work. Broker product for the device leg stays Unknown pending the Phase 06 contract decision with A11. |
| Observability tier | Collects logs, metrics, and traces from the ingress, app tier, workers, gateways, and data tier. Each log record carries tenant scope and trace identifier per IFR-004 and IFR-005. Alert routing covers device offline, tamper, and reconciliation events (EVT-04, EVT-12). Tooling selection stays Unknown. |

Writers compare the two modes on operation duties:

| Aspect | Cloud-managed Kubernetes mode (Proposed) | Self-hosted mode (Proposed) | Status |
|---|---|---|---|
| Hosting substrate | Managed container orchestration operated for the platform | Tenant-operated hosts at the site or in tenant facilities | Proposed for both modes pending DEC-P00-03 |
| Node patching duty | Platform operations role owns cluster and node patching | Tenant operations role owns host patching under platform release guidance | Proposed duty split. Release cadence Unknown |
| Scaling unit | Replica count per tier | Host capacity per site | Counts Unknown in both modes |
| Data residency | Region selection pending DEC-P00-03 | Site premises hold tenant records | Region values Unknown. Residency rules Unknown |
| Edge site | Kiosk hosts and controllers sit at the tenant site in each mode | Kiosk hosts and controllers sit at the tenant site in each mode | Edge placement shared across modes |
| Backup execution | Platform operations role runs backup jobs for the managed data tier | Tenant operations role runs backup jobs on tenant hosts | Proposed duty split. Phase 13 owns targets in Section 7 |
| Failure domain basis | Availability zones supplied through the managed substrate | Site premises and site power and network | Placement rules in Section 3. Counts Unknown |

Writers state one topology invariant: the device leg terminates at the device gateway in each mode. Controllers hold zero direct connection to the app tier, the data tier, or the public REST surface. The partner and user legs terminate at the API ingress in each mode. Partner and user clients hold zero direct connection to the broker, the data tier, or the controllers.

## 3. Availability zone and failure domain placement

Writers state placement rules as Proposed. Writers state each count as Unknown. DEC-P00-03 and Phase 13 capacity evidence fix the counts. Region and operating-mode values stay Unknown pending DEC-P00-03; placement rules bind counts only after the deployment decision lands.

| Tier | Placement rule (Proposed) | Failure domain note |
|---|---|---|
| API ingress and app tier | Writers spread replicas across at least two failure domains where the mode supplies failure domains. Self-hosted sites with one premises supply one domain and the shortfall records as an accepted site risk. | Domain count Unknown per mode and per site |
| Background workers | Writers place workers beside the app tier failure domains. Worker loss pauses webhook delivery, notification dispatch, and reconciliation jobs with zero data loss and job retry on recovery. | Retry timing values Unknown |
| Device gateway | Writers run broker capacity in the platform failure domains. A broker node loss drops controller sessions and triggers reconnect with backoff under Section 5. | Broker node count and session capacity Unknown |
| PostgreSQL | Writers keep the primary record in one failure domain with replica placement across domains where the mode supplies domains. Replica mode and failover behaviour stay Unknown pending Phase 13. | Replication values Unknown |
| TimescaleDB, Redis, RabbitMQ | Writers place each store within the platform failure domains beside the app tier. Each store loss behaviour follows the failure rows in the trust companion for dependent integrations. | Placement counts Unknown |
| Observability tier | Writers collect from each failure domain into the observability tier. Log retention and trace sampling values stay Unknown. | Retention Unknown |
| Edge site (kiosk and controllers) | Writers treat each tenant site as one failure domain in each mode. Site power loss or site network loss takes every controller at the site offline together, and Section 5 governs the edge state. | Site count per tenant Unknown |

Writers state one placement rule for tenant scope: failure domain placement crosses zero tenant boundary. A replica, a cache entry, a queued message, and a backup artifact each carry tenant scope through placement, replication, and restore. The trust companion sets the checkpoints.

## 4. Latency boundaries and the command path

Writers divide the paths into a synchronous user leg and an asynchronous device leg. Writers state each numeric bound as Unknown. Writers invent zero latency, throughput, or scale figures in this document.

| Leg | Path | Behaviour (Proposed) | Bound status |
|---|---|---|---|
| User leg | Office web, mobile, operator, and CLI clients to the API ingress and app tier | Synchronous request and response per IFR-001 to IFR-017. The platform returns Problem Details on each error (IFR-005) and rate limit headers on each response (IFR-009). | Numeric rate limits Unknown. Response time targets Unknown pending Phase 13 |
| Access validation leg | Kiosk service to the app tier access validation flow | The platform validates holder credential, assignment, and tenant scope before command issue (CMD-01). Walk-up holders hold zero OAuth session (IFR-011). | Validation deadline Unknown |
| Command leg | App tier to device gateway to controller | Asynchronous publish on the command topic with zero retain flag (DEV-004). The platform returns `device_offline` at HTTP 503 for a missing controller session and `device_timeout` at HTTP 503 for a missing acknowledgement (IFR-018). | Acknowledgement deadline Unknown. Command lifetime Unknown per command class, tenant policy, and device profile |
| Evidence leg | Controller to device gateway to app tier | Sensor reports (EVT-02, EVT-03, EVT-04) travel on telemetry and state topics. Retained state values carry a stale flag after disconnect (DEV-016). | Report cadence Unknown per device profile |
| Confirmation leg | App tier join to surface and notification consumers | The platform completes each step on joined digital and physical evidence under Rule PHY-RULE-1 (CMD-03, CMD-04). Recipient notice issues after deposit confirmation and zero notices issue for an unconfirmed deposit. | Join timeout values Unknown |

Writers state the intermittent device leg as a design fact of the topology. Site network loss, controller power loss, and broker node loss each interrupt the command and evidence legs while the user leg stays reachable. A command attempt in flight during an interruption lands in the offline rules in Section 5. A user leg response time proves zero device leg reachability. A controller acknowledgement proves controller acceptance of one command ID and proves zero door facts (DEV-007).

Writers state one command path rule: the platform issues each door command from a validated credential and assignment flow inside the app tier (IFR-018). Zero surfaces publish MQTT messages direct to controllers. The CLI publishes zero direct MQTT messages (IFR-015).

## 5. Offline edge behaviour

Writers carry the fail-closed default as Proposed pending the recorded security ruling. Writers claim zero offline door authority for any controller model. Queue support, secure clock support, and key storage stay Unknown per manufacturer, model, controller revision, and firmware version (DEV-009, DEV-015).

| Condition | Edge behaviour (Proposed) | Record written |
|---|---|---|
| Controller offline or site partition (EX-01) | The platform refuses new door commands to the offline controller, holds each assignment pending, and alerts the Site Manager. Compartments behind an offline controller stay out of automatic assignment. | Offline hold record per assignment. Alert record |
| Power or network loss mid-cycle (EX-07) | The physical track enters PHY-UNKNOWN for each affected compartment. Zero steps complete from pre-loss intent. Reconciliation joins fresh evidence on restore. | In-flight step list at loss. Reconciliation record per step |
| Queued unlock intent on reconnect | The controller executes zero queued intents past the freshness window or after assignment or locker state changes. The platform revalidates assignment and credential status, including revocation, and issues a fresh command for each still-valid intent. | Revalidation record per intent. Fresh command record |
| Expired command on reconnect or replay | The platform and the controller reject the command with reason expired. Zero actuation occurs. The platform replays zero expired commands. | Command-rejected record (EVT-11) |
| Duplicate command or event delivery | The controller actuates at most once per command ID. Consumers deduplicate on command ID, idempotency key, and event ID before each side effect. | Duplicate-suppressed record per repeat delivery |
| Revoked credential at an offline surface | Connected surfaces enforce revocation at once. Offline acceptance stays UNKNOWN under the fail-closed Proposed default; if a future SEC-009 ruling permits cached allowances, revocation applies at next connection or window expiry, and each offline acceptance inside the window records bounded lag for security audit review. | Revocation record. Lag record per acceptance |
| Evidence compartment offline | Writers propose zero offline allowances for evidence compartments. Each evidence access runs online custody and clearance checks. | Denial or hold record per attempt |
| Sensor absent for a required signal | The platform holds the step pending an inspection record and completes zero steps on partial evidence. | Missing-signal flag. Inspection record on resolution |

Writers state the queue and replay rule in full: each queued unlock intent records an idempotency reference, a timestamp, a locker identity, and a credential event reference. Bulk uploads after reconnect carry original event and command identifiers for bulk deduplication (DEV-009). Reconnect retries use increasing delay with jitter as a Proposed practice. Backoff base, cap, jitter range, retry ceilings, per-compartment rate limits, and broker capacity values stay Unknown pending device profiles and capacity evidence.

Writers state one operator surface rule: the operator field surface queues deposit and return confirmations with idempotency references under IFR-012 and reconciles each queued item on reconnect. Door commands stay online pending the recorded security rule. Offline credential presentation stays Unknown.

## 6. Environment ladder

Writers propose a four-environment ladder with a hardware test bench beside the test environment. Writers mark each promotion rule Proposed. Environment counts, host sizes, and data volumes stay Unknown.

| Environment | Purpose (Proposed) | Data rule (Proposed) | Promotion rule (Proposed) |
|---|---|---|---|
| Development | Developer build and unit test loops | Synthetic tenant records. Zero production tenant records | Writers promote artifacts from development to test on a clean build |
| Test | Contract tests, broker-backed integration tests, negative tenant isolation tests, and CLI exit code sweeps per the interface catalogue | Synthetic tenant records and recorded problem responses. Zero production tenant records | Writers promote artifacts from test to staging on a green contract and isolation sweep |
| Hardware test bench | Hardware-in-loop checks per controller model beside the test environment | Bench devices hold zero production tenant assignment | Writers record per-model evidence into the device profile before build or test work relies on a signal |
| Staging | Release rehearsal with production-like topology in the selected mode | Writers load zero production tenant records. Tenant records in staging carry a staging scope marker | Writers promote from staging to production on release approval by role |
| Production | Live tenant operation | Production tenant records. Tenant scope enforced per IFR-003 on each tier | Writers deploy from staging artifacts. Warm rollback criteria stay Unknown pending Phase 13 |

Writers state three ladder invariants:

1. Each environment holds separate secret material under separate logical names per Section 7. Zero secrets cross environments.
2. Each environment holds separate data tier instances. Zero environments share a PostgreSQL, TimescaleDB, Redis, or RabbitMQ instance.
3. The hardware test bench connects zero bench controllers to the production device gateway.

## 7. Secrets management rule

Writers state one rule for each secret in each document, ticket, log, and report: writers record the logical name of each secret and record zero secret values. Section 7 lists logical names at class level. Environment-specific variable names stay Unknown pending Phase 13 secret store selection.

| Secret class | Logical name carried in documents | Proposed holder |
|---|---|---|
| PostgreSQL credential | `locksys-postgres-credential` | Platform operations role (cloud-managed mode). Tenant operations role (self-hosted mode) |
| TimescaleDB credential | `locksys-timescale-credential` | Platform operations role or tenant operations role per mode |
| Redis credential | `locksys-redis-credential` | Platform operations role or tenant operations role per mode |
| RabbitMQ credential | `locksys-rabbitmq-credential` | Platform operations role or tenant operations role per mode |
| Broker enrolment signing material | `locksys-broker-enrolment-signing-key` | Device gateway operations role |
| Controller client certificate private key reference | `locksys-controller-client-key` (one reference per controller) | Controller vendor boundary. Key custody support Unknown per model (DEV-001) |
| Webhook endpoint signing secret | `locksys-webhook-endpoint-secret` (one secret per tenant endpoint) | App tier integrations duty. The platform returns zero secrets after registration (IFR-019) |
| Identity provider client secret | `locksys-idp-client-secret` | App tier identity duty |
| External provider API keys | `locksys-provider-<integration>-api-key` (one name per integration in the trust companion) | App tier integration duty per integration |
| Backup encryption key | `locksys-backup-encryption-key` | Operations role per mode under Phase 13 duties |
| Observability ingest credential | `locksys-observability-ingest-credential` | Platform operations role or tenant operations role per mode |

Writers state four handling rules (Proposed):

- Writers store each secret in a secret store per environment. Secret store product selection stays Unknown.
- Writers grant secret access per tier duty and per environment. Each grant carries an audit record.
- Writers rotate each secret on a schedule with values Unknown. Certificate expiry periods and rotation windows stay Unknown (DEV-001, DEV-017).
- Writers revoke each controller credential at decommissioning and the broker denies publish and subscribe access under the revoked binding (DEV-017).

## 8. Backup and disaster recovery duties

Writers point backup and disaster recovery targets at Phase 13 operations documents. Writers state each target value as Unknown in this document.

| Duty | Cloud-managed Kubernetes mode (Proposed) | Self-hosted mode (Proposed) | Target status |
|---|---|---|---|
| Backup scheduling | Platform operations role owns schedule definition and execution | Tenant operations role owns schedule definition and execution under platform release guidance | Frequency Unknown. Phase 13 owns the value |
| Backup retention | Platform operations role owns retention execution | Tenant operations role owns retention execution | Retention period Unknown. Phase 13 owns the value |
| Restore rehearsal | Platform operations role runs restore tests and records outcomes | Tenant operations role runs restore tests with platform guidance | Cadence Unknown. Phase 13 owns the value |
| Recovery time objective (RTO) | Platform operations role owns the rehearsal result | Tenant operations role owns the rehearsal result | RTO Unknown. Phase 13 owns the value |
| Recovery point objective (RPO) | Platform operations role owns the rehearsal result | Tenant operations role owns the rehearsal result | RPO Unknown. Phase 13 owns the value |
| Edge state recovery | Controllers report fresh state on reconnect and the platform reconciles each in-flight step under Section 5 | Same duty at the tenant site | Reconciliation duty Proposed. Restore timing Unknown |

Writers state one backup tenant rule: each backup artifact carries tenant scope labels for every tenant record inside the artifact, and each restore lands records under the owning tenant scope. The trust companion sets the backup checkpoint in the tenant isolation table.

## 9. Open decisions carried by this document

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Deployment mode ruling DEC-P00-03 between cloud-managed operation and self-hosted operation | Decision owner Unknown pending sponsor record | Sections 2, 3, and 8 duty holders and substrate |
| 2 | Failure domain counts, region values, and per-tier replica counts per mode | A16 with Phase 13 capacity evidence | Section 3 placement counts |
| 3 | Latency targets per leg, acknowledgement deadline, command lifetimes, and rate limits | A16 with A10 and A11 | Section 4 bounds |
| 4 | Offline store-and-forward ruling, queue retention, replay ordering, and fail-closed enforcement per model | Security Engineer role with A10 and A12 | Section 5 defaults |
| 5 | Reconnect backoff values, per-compartment rate limits, and broker capacity | A11 with ACT-10 Hardware Integrator evidence | Section 5 storm practice |
| 6 | Secret store selection and per-class rotation schedules | A16 with A12 | Section 7 names stay logical until selection |
| 7 | RTO, RPO, backup frequency, retention, and restore cadence | Phase 13 operations documents | Section 8 duties carry zero values |
| 8 | Device gateway broker product and RabbitMQ duty split contract | A16 with A11 | Section 2 message tier rows |
| 9 | Environment host sizing and staging topology parity per mode | A16 | Section 6 ladder |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero placement values.

## 10. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 06 draft: dual-mode topology, failure domain placement, latency boundaries, offline edge behaviour, environment ladder, secrets rule, and Phase 13 backup duties | |
