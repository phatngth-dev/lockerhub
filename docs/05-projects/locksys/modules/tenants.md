# Tenants module

Module folder: `tenants`. Epic 1. Functional requirements FR-001 to FR-007. Stories 1.1 to 1.7.

## Purpose

This module provisions a tenant and governs the tenant lifecycle. The system creates a tenant with a unique slug, applies row-level security, provisions a default administrator and sends a welcome email. The system then manages white-label branding, subscription based feature flags and SLA parameters per tenant. The system suspends and reactivates tenants without destroying data. The system exports tenant data on request and deletes a tenant by anonymizing personal data. The module plan states the goal in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md` Section 3.

## Actors

| Actor | Named in |
|---|---|
| Platform Admin (ACT-01) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md` Section 4 |
| Tenant Admin (ACT-02) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md` Section 4 |
| Sales/Onboarding | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md` Section 4 only |
| Compliance Auditor | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md` Section 4 only |

The inventory also names a Security Auditor (ACT-11). No source for this module assigns that actor a tenant task, so this file does not list the Security Auditor as a module actor.

## Restated requirements

| ID | Statement | Priority | Story | Ideals source path | Status |
|---|---|---|---|---|---|
| FR-001 | System must create tenants with unique slug, organization details, and subscription plan | Must | None recorded | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-001.md` | Proposed |
| FR-002 | System must support white-label branding per tenant | Must | 1.2, 12.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-002.md` | Proposed |
| FR-003 | System must manage feature flags per tenant based on subscription | Must | 1.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-003.md` | Proposed |
| FR-004 | System must configure SLA parameters per tenant | Should | 1.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-004.md` | Proposed |
| FR-005 | System must suspend tenants with data preservation | Must | 1.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-005.md` | Proposed |
| FR-006 | System must export tenant data in JSON/CSV format | Must | 1.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-006.md` | Proposed |
| FR-007 | System must delete tenant with PII anonymization | Must | 1.7 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-007.md` | Proposed |

## Use cases

| ID | Title | Source path |
|---|---|---|
| UC-1.1 | Create Tenant with RLS and Slug Validation | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.1.md` |
| UC-1.2 | White-Label Branding per Tenant | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.2.md` |
| UC-1.3 | Feature Flag Management per Subscription | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.3.md` |
| UC-1.4 | SLA Configuration per Tenant | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.4.md` |
| UC-1.5 | Tenant Suspension and Reactivation | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.5.md` |
| UC-1.6 | GDPR Data Export (JSON/CSV) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.6.md` |
| UC-1.7 | Tenant Deletion with PII Anonymization | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.7.md` |

## Acceptance criteria

### FR-001

1. Slug is URL-safe and unique.
2. Default admin user is provisioned.
3. Welcome email is sent.
4. RLS policies are applied.
5. Audit event is recorded.

### FR-002

1. Custom logo upload.
2. Custom color scheme.
3. Custom domain with SSL.
4. Branded notifications.

### FR-003

1. Features toggled per plan.
2. Disabled features return 403.
3. Changes are audited.
4. Flags cached in Redis.

### FR-004

1. Uptime targets.
2. Response time targets.
3. Escalation rules.
4. SLA monitoring.

### FR-005

1. Suspension within 1 minute.
2. All API access blocked.
3. Data preserved.
4. Reactivation restores access.

### FR-006

1. Full data export.
2. Completes within 24 hours.
3. Export link expires after 7 days.
4. GDPR Art.20 compliant.

### FR-007

1. PII anonymized within 30 days.
2. Financial records retained (anonymized).
3. Deletion logged.
4. GDPR Art.17 compliant.

## SSSS evidence

No SSSS evidence in scoped trees. The freeze manifest controller sections 6 to 9 in `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` contain no tenant provisioning controller (no TenantController row). This file therefore keeps every FR-001 to FR-007 status at Proposed. The manifest lists user and authentication controllers in the scoped trees. This task did not read that code, so this file does not claim those controllers as tenant evidence and makes no current behaviour claim from them.

## Ideals sources

- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/project-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/implementation-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/test-strategy.md`
- Story 1.1 Create Tenant with RLS and Slug Validation, status ready-for-dev: `ideals/ReSys.AnyLock/bmad-output/stories/1.1.create-tenant.story.md`
- Story 1.2 White-Label Branding per Tenant, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/1.2.white-label-branding.story.md`
- Story 1.3 Feature Flag Management per Subscription, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/1.3.feature-flags.story.md`
- Story 1.4 SLA Configuration per Tenant, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/1.4.sla-config.story.md`
- Story 1.5 Tenant Suspension and Reactivation, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/1.5.tenant-suspension.story.md`
- Story 1.6 GDPR Data Export (JSON/CSV), status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/1.6.data-export.story.md`
- Story 1.7 Tenant Deletion with PII Anonymization, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/1.7.tenant-deletion.story.md`
- Functional requirements FR-001 to FR-007 and use cases UC-1.1 to UC-1.7 under `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/`.

## Contradictions and open questions

- C-01 implementation existence. Position A: the v2 SRS states that no requirement is evidenced as implemented or tested (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md`), and the readiness review states that no source code exists to review in that set (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/10-maintenance/documentation-readiness-review.md`). Position B: SSSS code exists in four dated trees (`SSSS/Intern/June-15-2025/locker-hub-apis/`, `SSSS/Intern/June-15-2025/locker-rental-apis/`, `SSSS/Intern/June-29th-2024/lockerrental/`, `SSSS/Intern/Mar-24-2025/api-server-locker-hub/`). Both positions stay recorded in `docs/05-projects/locksys/10-maintenance/contradiction-log.md` C-01. This module found no tenant controller row, so FR-001 to FR-007 stay Proposed.
- C-03 trace gap for FR-001. Position A: the v2 planning trace records no story for FR-001 (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-001.md`). Position B: BMAD story 1.1 covers tenant creation by title (`ideals/ReSys.AnyLock/bmad-output/stories/1.1.create-tenant.story.md`) and the module PRD story US-1 covers tenant creation (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md` Section 5). The readiness review records story 1.1 among story files that cite no FR (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/10-maintenance/documentation-readiness-review.md`). Open question: which document gains the explicit FR-001 citation?
- C-11 story status. Position A: story file 1.1 states status ready-for-dev (`ideals/ReSys.AnyLock/bmad-output/stories/1.1.create-tenant.story.md`). Position B: the epic map lists story 1.1 as backlog (`ideals/ReSys.AnyLock/bmad-output/epics.md`). Open question: which status governs story 1.1?
- Module PRD scope beyond the FR set. Position A: the module PRD requires trial tenant auto-expiry after a configurable period with a 14 day default (F-TP-005) and requires an Archived tenant state with cold storage move (F-TP-050 and F-TP-053) in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md` Section 6. Position B: FR-001 to FR-007 and stories 1.1 to 1.7 state no trial expiry rule and no archival requirement. Open question: do trial expiry and archival enter this module scope, or does a later module own them?
- C-02 totals. Position A: the BMAD PRD claims 95 stories (`ideals/ReSys.AnyLock/bmad-output/prd.md`). Position B: story files number 91 (`ideals/ReSys.AnyLock/bmad-output/stories/`). This file counts only stories 1.1 to 1.7 for Epic 1 and takes no position on the platform total.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-001 | FR-001 | Run tenant creation happy path, invalid slug and duplicate slug cases, then assert default admin, welcome email, applied RLS policies and audit event (test-strategy Section 5.1). |
| TH-FR-002 | FR-002 | Upload logo, set colors, configure custom domain and assert branded portal, kiosk and notification output (test-strategy Sections 1 and 6, E2E T021). |
| TH-FR-003 | FR-003 | Toggle a plan feature off, assert a 403 response, then assert cache invalidation within 60 seconds (test-strategy Section 5.3). |
| TH-FR-004 | FR-004 | Configure uptime target, response time target and escalation rules, then assert stored SLA parameters and an audited change (test-strategy Section 6, unit T005). |
| TH-FR-005 | FR-005 | Suspend an active tenant, assert all API access blocks within 1 minute with data preserved, then reactivate and assert restored login (test-strategy Section 5.4). |
| TH-FR-006 | FR-006 | Request a tenant data export, assert JSON/CSV completion within 24 hours and link expiry after 7 days (test-strategy Section 5.5). |
| TH-FR-007 | FR-007 | Confirm tenant deletion, assert PII anonymization within 30 days, retained anonymized financial records and a logged deletion (test-strategy Section 5.5). |
