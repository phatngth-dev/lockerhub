# Rentals module

Module folder: `rentals`. Epic 9. Functional requirements FR-049 to FR-054. Stories 9.1 to 9.6.

## Purpose

This module governs subscription plans for locker rentals in the FR set and Epic 9 story set. The system manages plan definitions, activates subscriptions, tracks usage metrics, applies plan upgrades and downgrades, processes cancellations and manages renewals. The module plan describes a wider locker booking product with booking periods, overdue enforcement, lock rotation, a calendar view and rental analytics in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` Section 3. This file restates FR-049 to FR-054 and keeps the booking scope gap in the contradictions section.

## Actors

| Actor | Named in |
|---|---|
| Tenant Admin (ACT-02) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` Section 4 |
| Site Manager (ACT-03) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` Section 4 |
| End User (Customer) (ACT-04) | `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` actor list; the module PRD names a Customer/Member persona in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` Section 4 |
| Finance Admin | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` Section 4 only; the inventory separately names a Finance Manager (ACT-09) without assigning the module PRD label |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source path | Status |
|---|---|---|---|---|---|
| FR-049 | System must manage subscription plans | Must | 9.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-049.md` | Proposed |
| FR-050 | System must activate subscriptions | Must | 9.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-050.md` | Proposed |
| FR-051 | System must track usage metrics | Must | 9.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-051.md` | Proposed |
| FR-052 | System must handle plan upgrades/downgrades | Must | 9.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-052.md` | Proposed |
| FR-053 | System must process cancellations | Should | 9.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-053.md` | Proposed |
| FR-054 | System must manage renewals | Should | 9.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-054.md` | Proposed |

## Use cases

| ID | Title | Source path |
|---|---|---|
| UC-9.1 | Subscription Plan Management CRUD | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.1.md` |
| UC-9.2 | Subscription Activation Workflow | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.2.md` |
| UC-9.3 | Usage Metering and Tracking | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.3.md` |
| UC-9.4 | Plan Upgrade and Downgrade Workflows | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.4.md` |
| UC-9.5 | Subscription Cancellation | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.5.md` |
| UC-9.6 | Subscription Renewal Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.6.md` |

## Acceptance criteria

### FR-049

1. Plan CRUD.
2. Feature mapping.
3. Pricing configuration.
4. Plan status management.

### FR-050

1. Plan selection.
2. Payment processing.
3. Feature enablement.
4. Confirmation sent.

### FR-051

1. Locker usage hours.
2. API calls.
3. Storage usage.
4. Real-time dashboard.

### FR-052

1. Upgrade immediate.
2. Downgrade at billing cycle.
3. Prorated billing.
4. Feature adjustment.

### FR-053

1. Cancellation request.
2. Confirmation.
3. Data retention.
4. Reactivation option.

### FR-054

1. Auto-renewal.
2. Renewal reminders.
3. Failed renewal handling.
4. Grace period.

## SSSS evidence

The freeze manifest controller sections in `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` list dated package, transaction and locker controllers in the scoped trees. Each row below supports Implemented at its own lineage date only. No row supports a claim about current behaviour.

| SSSS path | Lineage date | Status |
|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PackageController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/TransactionController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/PackageController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/TransactionController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/LockerController.cs` | 2025-06-15 | Implemented (dated 2025-06-15) |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/PackageController.cs` | 2024-06-29 | Implemented (dated 2024-06-29) |

This task did not read the controller code. This file does not assume that a Package in the dated SSSS trees carries the same meaning as a subscription plan in FR-049 to FR-054, so the FR rows stay Proposed and the controllers stay recorded as dated evidence for later code mapping.

## Ideals sources

- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/project-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/implementation-plan.md`
- Module plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/test-strategy.md`
- Story 9.1 Subscription Plan Management CRUD, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/9.1.plan-management.story.md`
- Story 9.2 Subscription Activation Workflow, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/9.2.subscription-activation.story.md`
- Story 9.3 Usage Metering and Tracking, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/9.3.usage-metering.story.md`
- Story 9.4 Plan Upgrade and Downgrade Workflows, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/9.4.plan-upgrade-downgrade.story.md`
- Story 9.5 Subscription Cancellation, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/9.5.cancellation.story.md`
- Story 9.6 Subscription Renewal Management, status backlog: `ideals/ReSys.AnyLock/bmad-output/stories/9.6.renewals.story.md`
- Functional requirements FR-049 to FR-054 and use cases UC-9.1 to UC-9.6 under `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/`.

## Contradictions and open questions

- C-08 naming. Position A: the ways-of-work folder is `rentals` and the module PRD titles itself Rentals and Subscription Management (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` Section 1). Position B: the BMAD epic titles the capability Rentals and Subscriptions (`ideals/ReSys.AnyLock/bmad-output/epics.md`). Both positions stay recorded in `docs/05-projects/locksys/10-maintenance/contradiction-log.md` C-08. Open question: which title governs reader facing module naming?
- Booking scope. Position A: the module PRD requires locker booking for daily, weekly, monthly and annual periods with conflict prevention, credentials per booking and billing linkage (F-RN-001 to F-RN-005), overdue enforcement with late fees and lockout (F-RN-020 to F-RN-024), lock rotation (F-RN-030 to F-RN-033) and a calendar view (F-RN-040 to F-RN-043) in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` Section 6. Position B: FR-049 to FR-054 state plan management, activation, usage metering, upgrade and downgrade, cancellation and renewal with no booking period, overdue fee, rotation or calendar requirement, and stories 9.1 to 9.6 track the FR set by title. Open question: does this module own locker period booking, or does the FR set describe tenant SaaS subscription management under a rentals name?
- Subject of subscription. Position A: the module PRD story US-1 books a locker for a customer for a specific period and marks the locker Booked (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` Section 5). Position B: FR-049 to FR-054 and the test strategy describe a tenant selecting a plan such as Premium, with feature enablement and billing start on activation (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/test-strategy.md` Section 2.1). Open question: does subscription name a customer locker rental, a tenant platform plan, or two different concepts in one module?
- Plan ownership overlap. Position A: FR-049 requires plan CRUD with pricing configuration (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-049.md`), and the module PRD puts dynamic pricing in the Pricing and Plans module (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` Section 8). Position B: the pricing-plans module also defines subscription plans at FR-085 (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-085.md`). Open question: which module owns plan definition and pricing configuration?
- Renewal timing. Position A: the module PRD requires renewal reminders at 7 days, 3 days and 1 day before renewal, payment retry in 3 attempts over 7 days and cancellation allowed until 24 hours before renewal (F-RN-012 to F-RN-014). Position B: FR-054 requires auto-renewal, reminders, failed renewal handling and a grace period with no timing values. Open question: do the module PRD timings govern FR-054 acceptance tests?
- C-09 duplicate SSSS lineages. Position A: `locker-rental-apis` at lineage 2025-06-15 shares 446 relative paths with `lockerrental` at lineage 2024-06-29 (`SSSS/Intern/June-15-2025/locker-rental-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`). Position B: `locker-hub-apis` at lineage 2025-06-15 shares 480 relative paths with `api-server-locker-hub` at lineage 2025-03-24 (`SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/Mar-24-2025/api-server-locker-hub/`). Both positions stay recorded in `docs/05-projects/locksys/10-maintenance/contradiction-log.md` C-09. Open question: which tree and date form the canonical predecessor for rental transaction mapping?
- C-01 implementation existence. Position A: the v2 SRS states that no requirement is evidenced as implemented or tested (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md`). Position B: dated package and transaction controllers exist in SSSS trees as listed in the SSSS evidence section. This file keeps FR-049 to FR-054 at Proposed until code mapping proves each subscription rule.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-049 | FR-049 | Create, read, update and change status of a plan, then assert feature mapping and pricing configuration persist (test-strategy Sections 1 and 3, T900). |
| TH-FR-050 | FR-050 | Activate a Premium plan selection and assert subscription creation, feature enablement, immediate billing start and a confirmation within the 30 second activation budget (test-strategy Section 2.1). |
| TH-FR-051 | FR-051 | Emit usage events for locker hours, API calls and storage, assert hourly aggregation into billing, then feed 1,000 events and assert exact counts with no duplicates (test-strategy Section 2.2). |
| TH-FR-052 | FR-052 | Upgrade a Basic tenant to Premium and assert immediate effect with prorated billing, then schedule a downgrade and assert effect at the next billing cycle (test-strategy Section 2.1). |
| TH-FR-053 | FR-053 | Cancel a subscription and assert confirmation, retained data handling and a reactivation path within the cancellation scope (test-strategy Section 1). |
| TH-FR-054 | FR-054 | Reach a renewal date with a valid payment method and assert auto-renewal, then repeat with a failing payment and assert reminder, retry and grace period handling (test-strategy Section 1). |
