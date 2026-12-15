# Integrations module

Epic and requirements anchor: Epic 14, FR-079, FR-080, FR-081, FR-082, FR-083, FR-084, stories 14.1 to 14.6.

> Provenance: Archivists froze the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Platform Admin registers webhook endpoints with event filters. Payloads carry signatures, failed deliveries retry, and delivery history accrues per subscription (FR-079). API keys get generated, rotated, revoked, and rate limited, with usage tracking per key (FR-080). Zapier connector emits trigger events and supports actions, with connector error handling (FR-081). ERP connector syncs data in both directions, with connector error handling (FR-082). Health checks monitor integration uptime, alert on errors, and report performance metrics (FR-083). Rate limiting applies configurable limits per caller, returns HTTP 429 past allowance, sends rate limit headers on responses, and tracks usage against limits (FR-084).


## Actors

| Actor | Role in this module |
|---|---|
| Platform Admin | Owns connectors, API keys, and webhook registrations |
| Tenant Admin | Registers tenant webhooks and API keys |
| IT Admin | Watches integration health and connector errors |
| Finance Admin | Uses ERP sync for billing records |

## Responsibilities

- Webhook CRUD with event filters, payload signing, retry, delivery history
- API key generation, rotation, revocation, usage tracking, per-key rate limits
- Zapier connector with triggers, actions, error handling
- ERP connector with two-way sync and error handling
- Integration health checks with uptime monitoring, error alerts, performance metrics
- API rate limiting with configurable limits, 429 responses, limit headers, usage tracking

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-079 | System must manage webhooks | Must | 14.1 by title match; trace gap recorded | Proposed |
| FR-080 | System must manage API keys | Must | 14.2 by title match; trace gap recorded | Proposed |
| FR-081 | System must integrate with Zapier | Should | 14.3 by title match; trace gap recorded | Proposed |
| FR-082 | System must integrate with ERP systems | Could | 14.4 by title match; trace gap recorded | Proposed |
| FR-083 | System must monitor integration health | Must | 14.5 by title match; trace gap recorded | Proposed |
| FR-084 | System must enforce API rate limiting | Must | 14.6 by title match; trace gap recorded | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-14.1 | Webhook Registration and Management |
| UC-14.2 | API Key Generation and Management |
| UC-14.3 | Zapier Integration |
| UC-14.4 | ERP Integration Connector |
| UC-14.5 | Integration Health Monitoring with OpenTelemetry |
| UC-14.6 | API Rate Limiting via Redis |

## Key flows

1. Tenant Admin registers a webhook endpoint with event filters. You sign payloads, retry failed delivery, and keep history (FR-079, story 14.1 by title).
2. Platform Admin issues an API key. You track usage per key, apply rate limits, rotate on schedule, and revoke on demand (FR-080, story 14.2 by title).
3. Event fires for Zapier. You emit trigger events, accept Zapier actions, and handle connector errors (FR-081, story 14.3 by title).
4. Sync job runs against ERP. You push and pull records in both directions and surface connector errors (FR-082, story 14.4 by title).
5. Health probe runs per integration. You track uptime, alert on errors, and report performance metrics (FR-083, story 14.5 by title).
6. Caller crosses a limit. You return HTTP 429, send rate limit headers, and record usage against the allowance (FR-084, story 14.6 by title).

## Data

- Webhook subscription: endpoint, event filters, signing secret, delivery history
- API key record: key material reference, subject, scope, expiry, rotation state, usage counters
- Connector config: Zapier and ERP credentials, field mappings, error log
- Health state: uptime, last check, error alerts, performance metrics
- Rate limit state: allowance, window, current usage, headers

## Interfaces

- Target LockSys operations: manage webhooks, manage API keys, Zapier connector, ERP connector, health monitoring, rate limiting.
- Lockerrental lineage (snapshot 2024-06-29, net6.0) holds a Webhook controller in the relacsys portal set. Webhook registration routes exist in the rental lineage.
- Hub lineage (snapshot 2025-06-15, net8.0) holds no webhook controller. Cache routes (`api/cache` update) and settings routes sit adjacent to connector config and rate limit storage.
- Header auth in old code reads terminal and user token headers through middleware and the APIAuthenKey filter. Token header checks sit adjacent to API key validation. Zapier, ERP sync, health monitoring, and rate limit middleware have no controller in either snapshot.

## Acceptance criteria

### FR-079 Manage webhooks (story 14.1)

- Support webhook CRUD.
- Filter webhook events by type.
- Sign webhook payloads.
- Retry webhook delivery on failure.
- Track webhook delivery history.

### FR-080 Manage API keys (story 14.2)

- Generate API keys.
- Rotate API keys.
- Rate limits API key usage.
- Track API key usage.
- Revoke API keys.

### FR-081 Integrate with Zapier (story 14.3)

- Provide a Zapier connector.
- Emit Zapier trigger events.
- Support Zapier actions.
- Handle Zapier connector errors.

### FR-082 Integrate with ERP systems (story 14.4)

- Provide an ERP connector.
- Synchronise data with ERP systems.
- Sync data in both directions.
- Handle ERP connector errors.

### FR-083 Monitor integration health (story 14.5)

- Run integration health checks.
- Monitor integration uptime.
- Alert on integration errors.
- Report integration performance metrics.

### FR-084 Enforce API rate limiting (story 14.6)

- Apply configurable rate limits.
- Return HTTP 429 when a limit expires.
- Return rate limit headers on API responses.
- Track API usage against limits.

## Old-code behaviour

Webhook routes in lockerrental lineage manage webhook records for portal callers. Portal sets also carry payment, rental, and transaction history actions.
Hub lineage holds cache update routes and settings routes for configuration. Gateway placeholder code holds a sample controller with no integration surface.
API key issuing and rotation, Zapier triggers and actions, ERP two-way sync, health probes with alerts, and HTTP 429 rate limiting under FR-080 to FR-084 have no controller counterpart in locker-hub lineage, snapshot 2025-06-15, or lockerrental lineage, snapshot 2024-06-29. Webhook record management exists in the rental lineage.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| lockerrental lineage, snapshot 2024-06-29 | Webhook controller in relacsys portal set | Implemented for webhook routes, historical snapshot |
| locker-hub lineage, snapshot 2025-06-15 | Cache controller, Setting controller, header-auth helpers | Adjacent config and token checks. No webhook surface |

## Open decisions

- **Story trace.** FR-079 to FR-084 cite no story in the v2 trace. Stories 14.1 to 14.6 and UC-14.1 to UC-14.6 exist with matching titles: webhook management, API keys, Zapier, ERP, health monitoring, rate limiting. This file maps FR-079 to story 14.1 through FR-084 to story 14.6 by title match. Owner decision pending: confirm the mapping in the trace matrix.
- **Connector scope.** The module plan includes ServiceNow, Jamf, Intune, HRIS, payment gateway, and carrier connectors, plus an integration marketplace and data mapping. FR-081 covers Zapier. FR-082 covers ERP. FR-036 assigns MDM and CMDB integration to IT assets. Owner decision pending: name connector owners per system.
- **Webhook ownership.** FR-079 assigns webhook management here. FR-070 assigns webhook notifications to notifications (story 12.4). Owner decision pending: integrations own registration, signing, and retry, and notifications own event emission. Record the decision in both module files.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-079 | FR-079 | #T1400 webhook signing unit tests; #T1410 webhook delivery integration tests; #T1420 complete webhook flow E2E test. |
| TH-FR-080 | FR-080 | #T1402 API key validation unit tests; #T1421 API key lifecycle E2E test. |
| TH-FR-081 | FR-081 | #T1411 Zapier connector integration tests. |
| TH-FR-082 | FR-082 | No dedicated ERP issue. #T1411 covers the connector test pattern. Record the gap. |
| TH-FR-083 | FR-083 | No dedicated health monitoring issue. #T1410 webhook delivery integration tests cover delivery monitoring. Record the gap. |
| TH-FR-084 | FR-084 | #T1401 rate limiting logic unit tests; #T1431 rate limiting load test. |
