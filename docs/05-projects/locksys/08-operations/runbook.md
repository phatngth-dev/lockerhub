# LockSys Operations Runbook

Governing standard: ISO/IEC/IEEE 12207:2017 for life cycle operations context and ISO/IEC/IEEE 15289:2019 for documentation practice, following the devops runbook template in `docs/02-templates/devops-runbook.md` without stating unverified section numbers.
Owner role: DevOps and SRE (`docs/01-roles/devops-sre.md`).
Reviewers: Backend Engineer, Security Engineer, QA Engineer, Support and Operations roles.

Status rule: Writers mark planned procedures Draft and Not exercised. Writers restated the five v2 draft runbooks from `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/08-operations/runbooks/`. No source records a drill, a deployment, or a live environment for the planned platform. Writers list SSSS-evidenced operational paths separately in Section 8 with snapshot dates. Writers claim those paths only as dated code evidence from [../03-architecture/sad.md](../03-architecture/sad.md) Section 11 and [../05-development/api-contracts.md](../05-development/api-contracts.md).

## 1. Purpose and scope

Writers state the services in scope from the SAD container view in [../03-architecture/sad.md](../03-architecture/sad.md): the LockSys API modular monolith, PostgreSQL with row-level security, TimescaleDB telemetry store, Redis cache, RabbitMQ broker, MQTT broker, Hangfire job host, object storage, and SignalR tier. Writers mark every container Proposed as a design element. Writers state environments as Unknown because contradiction C-06 leaves the deployment mode undecided. Writers state escalation contacts as Unknown because no source names an on-call person or team.

## 1A. Architecture and dependencies quick map

Writers read the SAD container view in [sad.md](../03-architecture/sad.md) Section 5 for the service map: LockSys API modular monolith, PostgreSQL with row-level security, TimescaleDB telemetry store, Redis cache, RabbitMQ broker, MQTT broker, Hangfire job host, object storage, and SignalR tier, all behind the API gateway and tenant resolver trust boundary. Writers treat the v2 security view statement that tenant isolation checks span caches, jobs, brokers, telemetry, backups, and exports as the dependency rule for every procedure below. Writers mark the whole map Proposed.

## 1B. Build and deployment

Writers state the build and deployment mechanics as Unknown: no CI pipeline, container file, or cluster exists in the sources, and contradiction C-06 leaves deployment mode (cloud-only versus self-hosted) undecided. Writers follow the deploy procedure in Section 2 once an owner selects a pipeline. Writers record the .NET 8 end-of-support date 2026-11-10 from contradiction C-13 as a build risk: an owner ADR must adopt a supported runtime before any production build.

## 1C. Monitoring and alerting

Writers monitor error rate, latency, device heartbeats, tenant isolation denials, and queue depth from the observability stack named in the SAD. Writers state numeric thresholds and alert routes as Unknown because no source states them. Writers source dashboard alarm states from the facilities module (FR-009) and device health rows from the telemetry store. Writers record the first threshold set in this section with its approval date when an owner sets one.

## 2. Incident procedure: deploy a release

Status: Draft, Not exercised. Source basis: ADR-013 and ADR-014 as restated in the SAD deployment view, plus NFR-018 horizontal scaling. No workflow, container file, or cluster exists in the v2 evidence.

| Step | Action | Command or location | Expected result |
|---|---|---|---|
| 1 | Confirm every story in the release scope carries recorded test results in [../06-verification/test-plans.md](../06-verification/test-plans.md). | Release gate record | Writers block the deploy on any missing result. |
| 2 | Review database migrations for row-level security policy changes. | Migration list for the release | Reviewer records approval or rejection. |
| 3 | Build, test, and publish the image through the pipeline an owner selects. | CI pipeline location: Unknown | Green run and a recorded image tag. |
| 4 | Apply backward-compatible migrations first. Plan a maintenance window for incompatible migrations. | Migration runner: Unknown | Migrations apply without error. |
| 5 | Roll out the new image with a rolling deployment. | Deployment tool: Unknown | New version serves traffic. |
| 6 | Watch error rate, latency, and device health for the agreed window. | Observability stack from ADR-015 | Signals stay within the thresholds an owner sets. No source states numeric thresholds. Status: Unknown |
| 7 | Roll back to the previous image tag on a failed check and record the reason. | Previous image tag | Previous version serves traffic again. |

Writers verify a deploy with a health response, one smoke request per critical module, a live dashboard update, and one tenant-scoped query that returns only that tenant's rows. Writers state the health endpoint name as Unknown in the sources.

## 3. Incident procedure: device offline or telemetry gap

Status: Draft, Not exercised. Source basis: FR-009 dashboard, FR-010 MQTT telemetry, and the UC-2.5 thresholds the v2 runbook cites. No device, broker, or alerting exists for the planned platform.

Triggers: no telemetry for more than 5 minutes, battery below 20 percent, telemetry gap over 5 minutes, or more than 10 errors per hour. The same alert does not resend inside a 30 minute cooldown.

| Step | Action | Command or location | Expected result |
|---|---|---|---|
| 1 | Identify the device and site from the alert and filter health by site, zone, bank, and status. | Facilities dashboard, frame M1 in [../04-design/screens-reference.md](../04-design/screens-reference.md) | Writers identify one device or one silent bank. |
| 2 | Check whether the whole bank, site, or broker stays silent. Writers treat many silent devices at once as a broker or network fault. | Telemetry last-seen times | Writers classify the fault scope. |
| 3 | Check last-seen time, battery, and recent error count from the health history. | Device health table | Writers record the values on the incident ticket. |
| 4 | Try the remote restart action for a single device where the built product offers the action. | Dashboard device row | Device returns online or stays offline. The EXPERIENCE mock shows the action without a story. Status: Unknown |
| 5 | Create a maintenance work order for a device that stays offline. | [../04-design/ux-flows.md](../04-design/ux-flows.md) Section 5 | Work order exists with the device reference. |
| 6 | Mark affected lockers unavailable so the assignment engine avoids them. | Locker map, frame M2 | Assignment excludes the lockers. |
| 7 | Close the alert once telemetry resumes and confirm the device returns online. | Health dashboard | Latest telemetry is under 5 minutes old. |

Writers verify recovery with fresh telemetry, one test credential acceptance, and an audit record of the alert and resolution. Writers state the MQTT broker failure procedure, the device authentication scheme, and out-of-hours handling as Unknown.

## 4. Incident procedure: tenant data isolation incident

Status: Draft, Not exercised. Source basis: ADR-002 row-level security with tenant identifier from the JWT claim, and FR-005 suspension.

| Step | Action | Command or location | Expected result |
|---|---|---|---|
| 1 | Contain the incident. Suspend the affected tenant or disable the affected endpoint. | Tenant lifecycle action in Section 5 | API access for the tenant blocks. Suspension targets effect within 1 minute. |
| 2 | Preserve logs, the audit trail, and a database snapshot without modification. | Log store and snapshot tool: Unknown | Evidence stays intact for review. |
| 3 | Scope the fault to a table, query, or endpoint. Check for a missing tenant identifier, a missing policy, a pooled-connection context fault, or a bypass role. | Query and policy review | Writers name the fault path. |
| 4 | Fix the policy or context in a migration and prove a second tenant receives zero rows. | Migration plus isolation test in [../06-verification/test-plans.md](../06-verification/test-plans.md) | Cross-tenant test passes. |
| 5 | Decide notification duties with the owner and counsel. Record who receives notice and when. | Decision record | Writers record the decision and the notices sent. |
| 6 | Add a regression test and update the security record. | Test plans and security plan | Regression hook exists and passes. |

Writers state breach notification duties by jurisdiction as Unknown. Writers state the accountable person beyond the owner role as Unknown.

## 5. Incident procedure: suspend, export, or delete a tenant

Status: Draft, Not exercised. Source basis: FR-005, FR-006, and FR-007 acceptance criteria.

Suspend: the Platform Admin records the reason and requester, issues the suspension, and verifies blocked API access within 1 minute with data preserved. Reactivation restores access. Writers verify the state through the tenant record.

Export: the Platform Admin confirms the requester holds authority for the tenant, requests the JSON or CSV export, and delivers the expiring link only to the verified tenant admin. The target completion time is 24 hours and the link expires after 7 days under FR-006.

Delete: the Platform Admin requires explicit recorded confirmation, considers an export first, runs deletion so personal data anonymizes within 30 days while anonymized financial records remain, and verifies the logged deletion under FR-007.

Writers state the authorisation rule for each action, backup retention after deletion, and any GDPR compliance claim as Unknown until owners record assessments.

## 6. Backup and recovery

Status: Draft, Not exercised. Source basis: NFR-020 to NFR-023 targets only. No database, backup job, or storage exists for the planned platform. Writers state the real recovery point objective as Unknown because NFR-023 names failover with an RPO metric that conflicts under contradiction C-04.

| Step | Action | Command or location | Expected result |
|---|---|---|---|
| 1 | Record the drill or incident start time and the wanted recovery point. | Incident ticket | Writers record both values. |
| 2 | Locate the most recent PostgreSQL backup with policies and TimescaleDB data, plus any object storage backup for exports. | Backup store: Unknown | Writers name the backup artifact and its time. |
| 3 | Restore into an isolated environment. Never restore over production first. | Isolated environment: Unknown | Restore completes without touching production. |
| 4 | Apply later migrations, then run smoke checks: row counts, one isolation check, one sign-in, one telemetry query. | Smoke checklist | Every check passes or writers record the failure. |
| 5 | Switch traffic only after smoke checks pass. Record achieved recovery time and data loss window. | Traffic switch tool: Unknown | Writers record both figures. |
| 6 | Record command, environment, outcome, date, and artifact in the drill log. | Drill log in this folder's future record series | Writers hold a complete record. |

Writers state backup tool, retention period, encryption key recovery, cross-region copies, and Redis or RabbitMQ state recovery as Unknown. Writers record the last tested restore date as: none. No drill has run.

## 7. Monitoring and routine maintenance

Writers restate the observability stack from ADR-015 in the SAD: OpenTelemetry traces, Prometheus metrics, Loki logs, plus Serilog structured logs and Grafana dashboards from the platform plan. Writers state alert thresholds as Unknown beyond the device health thresholds in Section 3. Writers state service objectives from NFR-019 to NFR-023 as targets only and claim no measured uptime.

| Task | Cadence | Owner role | Evidence record |
|---|---|---|---|
| Review device health alerts and offline lockers | Daily operation proposed by the v2 runbook pattern. Exact cadence: Assumption | Support and Operations with Site Manager | Alert and work order records |
| Run a backup restore drill | Before the first production release, then on a cadence an owner sets. Exact cadence: Assumption | DevOps and SRE | Drill log with five-part record |
| Review integration health signals | No source states a cadence. Status: Unknown | Support and Operations | Health check record, once FR-083 has a dedicated hook |

## 8. SSSS-evidenced operational paths (dated snapshots)

Writers list only paths that [../05-development/api-contracts.md](../05-development/api-contracts.md) evidences in SSSS controller code and that [../03-architecture/sad.md](../03-architecture/sad.md) Section 11 maps to a dated snapshot. Writers state each path as Implemented at its snapshot date for controller and route existence only. Writers state service behaviour behind each controller as Unknown until module reviews inspect the services. Operators verify every path against the running build before acting, because contradiction C-09 leaves the canonical SSSS tree undecided.

| Operational path | Method | Snapshot | Evidence |
|---|---|---|---|
| `/api/terminal/disable-locker` | PUT | 2025-06-15 locker hub APIs | DisableLocker action, TerminalController, `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/TerminalController.cs` |
| `/api/terminal/get-sync` | POST | 2025-06-15 locker hub APIs | GetDataSync action, TerminalController in the same file |
| `/api/auth/terminal-login` | POST | 2025-06-15 locker hub APIs and 2024-06-29 lockerrental | TerminalLogin action, AuthController in each tree per api-contracts.md Table 1 |
| `/api/auth/admin-login` | POST | 2025-06-15 locker hub APIs | AdminLogin action, `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/AuthController.cs` |
| `/api/dashboard/recents` | GET | 2025-06-15 locker hub APIs | GetTransactions action, `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/DashboardController.cs` |
| `/api/transaction/{transaction_id}/payment-log` | GET | 2025-06-15 locker hub APIs | GetPaymentLog action, TransactionController in the kiosk app service |

Writers state authentication for these paths exactly as api-contracts.md records the attributes in code, including `[APIAuthenKey]` header attributes. Writers state token format and permission semantics as Unknown, matching api-contracts.md and SAD Section 11. Writers invent no command, host, credential, or port for any path in this section.

## Traceability and status note

Writers trace planned procedures to the v2 runbooks, to FR and NFR identifiers in [../01-requirements/srs.md](../01-requirements/srs.md), and to ADR-002, ADR-013, ADR-014, and ADR-015 in [../03-architecture/sad.md](../03-architecture/sad.md). Writers trace Section 8 paths to [../05-development/api-contracts.md](../05-development/api-contracts.md) Table 1 and SAD Section 11 snapshot dates. Writers mark Sections 2 to 7 Draft and Not exercised. Writers record the last review date as 2026-12-15 for this restatement and the next review as due when an owner first exercises any procedure.
