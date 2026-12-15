# Integrations Hub (Epic 14)

Requirements FR-079 through FR-084. Stories 14.1 through 14.6. Status: Proposed. Scoped SSSS trees hold a webhook controller and adjacent configuration controllers. The manifest lists no API key, Zapier, ERP, health monitoring, or rate limiting controller, so only FR-079 claims presence.

## Purpose

The integrations hub connects LockSys to external systems. It registers webhooks, issues and rotates API keys, connects automation and ERP platforms, monitors integration health, and enforces API rate limits. The module PRD also plans pre-built ServiceNow, Jamf, Intune, HRIS, payment gateway, and carrier connectors, plus an integration marketplace and data mapping. No FR in FR-079 through FR-084 covers those named connectors or the marketplace, so this file records them as open scope in the contradictions section.

## Actors

| Actor | Inventory ID | Role in this module | Source |
|---|---|---|---|
| Platform Admin | ACT-01 | Configures integrations, monitors sync health, manages API keys | Module PRD persona table |
| Tenant Admin | ACT-02 | Activates integrations, maps data fields, views sync status | Module PRD persona table |
| IT Admin | ACT-06 | Runs ServiceNow, Jamf, and Intune integration and data sync | Module PRD persona table |
| Finance Admin | Related to ACT-09 Finance Manager | Runs payment gateway integration and revenue sync | Module PRD persona table |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source | Status |
|---|---|---|---|---|---|
| FR-079 | System must manage webhooks | Must | None in v2 trace (see stories 14.1) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-079.md` | Implemented (presence, behaviour unverified) |
| FR-080 | System must manage API keys | Must | None in v2 trace (see stories 14.2) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-080.md` | Proposed |
| FR-081 | System must integrate with Zapier | Should | None in v2 trace (see stories 14.3) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-081.md` | Proposed |
| FR-082 | System must integrate with ERP systems | Could | None in v2 trace (see stories 14.4) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-082.md` | Proposed |
| FR-083 | System must monitor integration health | Must | None in v2 trace (see stories 14.5) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-083.md` | Proposed |
| FR-084 | System must enforce API rate limiting | Must | None in v2 trace (see stories 14.6) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-084.md` | Proposed |

## Use cases

| Use case | Title | Story | Ideals source |
|---|---|---|---|
| UC-14.1 | Webhook Registration and Management | 14.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.1.md` |
| UC-14.2 | API Key Generation and Management | 14.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.2.md` |
| UC-14.3 | Zapier Integration | 14.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.3.md` |
| UC-14.4 | ERP Integration Connector | 14.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.4.md` |
| UC-14.5 | Integration Health Monitoring with OpenTelemetry | 14.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.5.md` |
| UC-14.6 | API Rate Limiting via Redis | 14.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.6.md` |

## Acceptance criteria

### FR-079 Manage webhooks (story 14.1)

- The system supports webhook CRUD.
- The system filters webhook events by type.
- The system signs webhook payloads.
- The system retries webhook delivery on failure.
- The system tracks webhook delivery history.

### FR-080 Manage API keys (story 14.2)

- The system generates API keys.
- The system rotates API keys.
- The system rate limits API key usage.
- The system tracks API key usage.
- The system revokes API keys.

### FR-081 Integrate with Zapier (story 14.3)

- The system provides a Zapier connector.
- The system emits Zapier trigger events.
- The system supports Zapier actions.
- The system handles Zapier connector errors.

### FR-082 Integrate with ERP systems (story 14.4)

- The system provides an ERP connector.
- The system synchronises data with ERP systems.
- The system syncs data in both directions.
- The system handles ERP connector errors.

### FR-083 Monitor integration health (story 14.5)

- The system runs integration health checks.
- The system monitors integration uptime.
- The system alerts on integration errors.
- The system reports integration performance metrics.

### FR-084 Enforce API rate limiting (story 14.6)

- The system applies configurable rate limits.
- The system returns HTTP 429 when a limit expires.
- The system returns rate limit headers on API responses.
- The system tracks API usage against limits.

## SSSS evidence

Scoped trees hold a webhook controller in the rental lineages. The manifest lists no API key, Zapier, ERP, OpenTelemetry health, or rate limiting controller. Presence proves file existence at each lineage date only.

| SSSS path | Lineage date | Status | Supports |
|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/WebhookController.cs` | 2025-06-15 | Implemented (presence) | FR-079; see also notifications FR-070 |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/WebhookController.cs` | 2024-06-29 | Implemented (presence, historical) | FR-079 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/CacheController.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-084 (rate limit store adjacent) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/SettingController.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-083 (configuration adjacent) |

No scoped tree lists a controller the manifest names for API keys, Zapier, ERP sync, health monitoring, or rate limiting middleware. FR-080 through FR-084 stay Proposed.

## Ideals sources

- Module plans: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/integrations/prd.md`, `project-plan.md`, `implementation-plan.md`, `test-strategy.md` (Verified in the freeze manifest).
- Functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-079.md` through `FR-084.md`.
- Stories: `ideals/ReSys.AnyLock/bmad-output/stories/14.1.webhook-management.story.md` (14.1 Webhook Registration and Management), `14.2.api-key-management.story.md` (14.2 API Key Generation and Management), `14.3.zapier-integration.story.md` (14.3 Zapier Integration), `14.4.erp-integration.story.md` (14.4 ERP Integration Connector), `14.5.health-monitoring.story.md` (14.5 Integration Health Monitoring with OpenTelemetry), `14.6.rate-limiting.story.md` (14.6 API Rate Limiting via Redis). Each story file states Status: backlog.
- Epic: `ideals/ReSys.AnyLock/bmad-output/epics.md`, Epic 14 Integrations and Webhooks.
- Use cases: UC-14.1 through UC-14.6 in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/`.
- FR statements, priorities, and acceptance criteria come from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`, Integrations Hub section.

## Contradictions and open questions

- Missing story trace: all six FRs cite no story in their v2 planning trace, while BMAD stories 14.1 through 14.6 and UC-14.1 through UC-14.6 exist with matching titles. The readiness review DR-008 and contradiction C-03 record the same gap. Question: which story owns each FR? This file maps FR-079 to 14.1 through FR-084 to 14.6 by title match and flags the trace as unconfirmed. Status: Contradictory.
- Connector scope split: the PRD plans ServiceNow, Jamf, Intune, HRIS, payment gateway, and carrier connectors plus a marketplace. FR-081 covers Zapier only and FR-082 covers ERP only. No FR covers ServiceNow, MDM, HRIS, or the marketplace. FR-036 assigns MDM/CMDB integration to IT assets. Question: does this hub own MDM connectors or does IT assets? Status: Open.
- Webhook ownership split: FR-079 assigns webhook management here. FR-070 assigns webhook notifications to the notification engine (story 12.4). SSSS holds one webhook controller per rental tree. Question: does this hub own registration, signing, and retry while notifications own event emission? Status: Open. Record the decision in both module files when the owner settles it.
- Implementation existence: ideals sources state that no verified implementation exists in the v2 set, while SSSS rental trees hold a webhook controller (see C-01). This file claims presence only for FR-079. Status: Contradictory until the owner declares a baseline.

## Test hooks

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-079 | FR-079 | #T1400 webhook signing unit tests; #T1410 webhook delivery integration tests; #T1420 complete webhook flow E2E test | Unit, integration, E2E | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/integrations/test-strategy.md` |
| TH-FR-080 | FR-080 | #T1402 API key validation unit tests; #T1421 API key lifecycle E2E test | Unit, E2E | Same test strategy |
| TH-FR-081 | FR-081 | #T1411 Zapier connector integration tests | Integration | Same test strategy |
| TH-FR-082 | FR-082 | No dedicated ERP issue. #T1411 covers the connector test pattern only. Gap recorded. | Integration (partial) | Same test strategy |
| TH-FR-083 | FR-083 | No dedicated health monitoring issue. #T1410 webhook delivery integration tests cover delivery monitoring only. Gap recorded. | Integration (partial) | Same test strategy |
| TH-FR-084 | FR-084 | #T1401 rate limiting logic unit tests; #T1431 rate limiting load test | Unit, performance | Same test strategy |
