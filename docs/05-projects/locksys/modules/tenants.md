# Tenants module

Epic and requirements anchor: Epic 1, FR-001, FR-002, FR-003, FR-004, FR-005, FR-006, FR-007, stories 1.1 to 1.7.

> Provenance: Archivists froze the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and file lists.

## Purpose

You add a tenant here and shape the tenant workspace. Platform Admin creates a tenant with a unique slug, organization details, and a subscription plan. The module provisions a default administrator, sends a welcome email, and applies row-level security. Tenant Admin then sets branding, subscription feature flags, and SLA targets. Suspension blocks API access and preserves tenant data. Export delivers JSON or CSV. Deletion anonymizes personal data and retains financial records in anonymized form.

FR-001 to FR-007 carry Must priority except FR-004 (SLA configuration, Should). Stories 1.1 to 1.7 track the seven requirements. UC-1.1 to UC-1.7 name the matching use cases.


## Actors

| Actor | Role in this module |
|---|---|
| Platform Admin (ACT-01) | Creates tenants, owns platform-level lifecycle actions |
| Tenant Admin (ACT-02) | Sets branding, flags, and SLA parameters for the tenant workspace |
| Sales / Onboarding | Prepares tenant records during signup |
| Compliance Auditor | Reads export and deletion records for GDPR checks |

## Responsibilities

- Tenant creation with unique slug, organization details, subscription plan
- Default administrator provisioning with welcome email
- Row-level security per tenant record
- White-label branding: logo, colors, custom domain with SSL, branded notices
- Feature flags per tenant from subscription, Redis cache
- SLA parameters: uptime targets, response targets, escalation rules
- Suspension with data preservation and reactivation
- Data export in JSON and CSV with expiring link
- Tenant deletion with personal data anonymization

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-001 | System must create tenants with unique slug, organization details, and subscription plan | Must | None recorded | Proposed |
| FR-002 | System must support white-label branding per tenant | Must | 1.2, 12.1 | Proposed |
| FR-003 | System must manage feature flags per tenant based on subscription | Must | 1.3 | Proposed |
| FR-004 | System must configure SLA parameters per tenant | Should | 1.4 | Proposed |
| FR-005 | System must suspend tenants with data preservation | Must | 1.5 | Proposed |
| FR-006 | System must export tenant data in JSON/CSV format | Must | 1.6 | Proposed |
| FR-007 | System must delete tenant with PII anonymization | Must | 1.7 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-1.1 | Create Tenant with RLS and Slug Validation |
| UC-1.2 | White-Label Branding per Tenant |
| UC-1.3 | Feature Flag Management per Subscription |
| UC-1.4 | SLA Configuration per Tenant |
| UC-1.5 | Tenant Suspension and Reactivation |
| UC-1.6 | GDPR Data Export (JSON/CSV) |
| UC-1.7 | Tenant Deletion with PII Anonymization |

## Key flows

1. Platform Admin submits slug, organization details, and subscription plan. You check slug syntax (URL-safe) and uniqueness, provision the default administrator, apply row-level security, send the welcome email, and write an audit event (FR-001, story 1.1).
2. Tenant Admin uploads logo, colors, and custom domain, then checks portal, kiosk, and notices for brand output (FR-002, story 1.2).
3. Tenant Admin toggles a plan feature off. You return 403 on disabled features, refresh the Redis flag cache, and audit the change (FR-003, story 1.3).
4. Tenant Admin sets uptime and response targets plus escalation rules. You store parameters and audit the change (FR-004, story 1.4).
5. Platform Admin suspends a tenant. API access blocks within 1 minute, data stays intact, and reactivation restores login (FR-005, story 1.5).
6. You compile a JSON or CSV export on request, deliver a link within 24 hours, expire the link after 7 days, and meet GDPR Article 20 (FR-006, story 1.6).
7. Tenant Admin confirms deletion. You anonymize personal data within 30 days, retain financial records in anonymized form, log the deletion, and meet GDPR Article 17 (FR-007, story 1.7).

## Data

- Tenant record: slug, organization details, subscription plan, status
- Branding record: logo, color scheme, custom domain, SSL state
- Feature flag set per tenant and plan, cached in Redis
- SLA parameters: uptime target, response time target, escalation rules
- Export job: format (JSON or CSV), link, expiry at 7 days
- Audit events for creation, flag changes, suspension, export, deletion

## Interfaces

- Target LockSys operations: create tenant with slug validation, set branding, toggle feature flags, configure SLA, suspend and reactivate, export data, delete tenant with anonymization.
- Settings surface in old code: `api/setting` with workflow, system, kiosk-app, and password-policy routes. Tenant Admin reads and updates platform settings there.
- `api/term-and-condition` carries terms records with status changes. `api/kiosk-language` carries kiosk language records. `api/layout-template` carries locker layout templates with preview routes.
- No tenant provisioning route appears in locker-hub lineage (snapshot 2025-06-15) or lockerrental lineage (snapshot 2024-06-29).

## Acceptance criteria

### FR-001

- Slug: URL-safe and unique.
- Provision default admin user.
- Send welcome email.
- Apply RLS policies.
- Record audit event.

### FR-002

- Custom logo upload.
- Custom color scheme.
- Custom domain with SSL.
- Branded notifications.

### FR-003

- Toggle features per plan.
- Disabled features return 403.
- Audit flag changes.
- Cache flags in Redis.

### FR-004

- Uptime targets.
- Response time targets.
- Escalation rules.
- SLA monitoring.

### FR-005

- Suspension within 1 minute.
- Block all API access.
- Preserve tenant data.
- Reactivation restores access.

### FR-006

- Full data export.
- Complete within 24 hours.
- Export link expires after 7 days.
- GDPR Art.20 compliant.

### FR-007

- Anonymize PII within 30 days.
- Financial records retained (anonymized).
- Log deletion.
- GDPR Art.17 compliant.

## Old-code behaviour

Setting services split configuration into workflow, system, kiosk app, and password policy areas. Operators update settings through the settings surface and the surface returns stored values on read.
Terminal records carry payment_platform_fee and sharing_profit_tenant fields. Those fields split platform share and tenant share at terminal level.
No Tenant entity and no tenant controller appear in locker-hub lineage, snapshot 2025-06-15, net8.0. Lockerrental lineage, snapshot 2024-06-29, net6.0, shows the same absence. Tenant provisioning, branding, flags, SLA, export, and deletion rules in FR-001 to FR-007 have no controller counterpart in either snapshot.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Setting controller, TermAndCondition controller, KioskLanguage controller, LayoutTemplate controller | Adjacent configuration surface |
| lockerrental lineage, snapshot 2024-06-29 | Setting controller in relacsys portal set | Adjacent configuration surface |

## Open decisions

- **Story link for FR-001.** Story 1.1 covers tenant creation by title. The v2 trace records no story for FR-001. Owner decision pending: record story 1.1 as the FR-001 owner or accept the gap.
- **Story 1.1 status.** One source marks story 1.1 ready-for-dev. The epic map lists story 1.1 as backlog. Plan order depends on the governing status.
- **Trial expiry and archival.** The module plan requires trial tenant auto-expiry (14 day default, configurable) and an Archived state with cold storage. FR-001 to FR-007 state no trial rule and no archival rule. Owner decision pending: add requirements or assign the behaviours to a later module.
- **Platform story total.** One source claims 95 stories. Story files number 91. This module counts stories 1.1 to 1.7 and takes no position on the platform total.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-001 | FR-001 | Run tenant creation happy path, invalid slug and duplicate slug cases, then assert default admin, welcome email, applied RLS policies and audit event. |
| TH-FR-002 | FR-002 | Upload logo, set colors, configure custom domain and assert branded portal, kiosk and notification output. |
| TH-FR-003 | FR-003 | Toggle a plan feature off, assert a 403 response, then assert cache invalidation within 60 seconds. |
| TH-FR-004 | FR-004 | Configure uptime target, response time target and escalation rules, then assert stored SLA parameters and an audited change. |
| TH-FR-005 | FR-005 | Suspend an active tenant, assert all API access blocks within 1 minute with data preserved, then reactivate and assert restored login. |
| TH-FR-006 | FR-006 | Request a tenant data export, assert JSON/CSV completion within 24 hours and link expiry after 7 days. |
| TH-FR-007 | FR-007 | Confirm tenant deletion, assert PII anonymization within 30 days, retained anonymized financial records and a logged deletion. |
