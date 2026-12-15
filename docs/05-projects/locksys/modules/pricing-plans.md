# Pricing and Plans (Epic 15)

Requirements FR-085 through FR-090. Stories 15.1 through 15.6. Status: Proposed. SSSS trees hold Package and PackageBase controllers and entities in every scoped lineage. The manifest gives no semantics for Package, so this file treats that presence as adjacent only and keeps every FR Proposed.

## Purpose

The pricing module defines what operators charge. It defines subscription plans, supports flat, usage-based, tiered, and hybrid pricing models, manages discounts, compares plans for customers, provides reusable plan templates, and reports pricing analytics. The module PRD also plans size-based pricing rules, volume discounts, revenue-share models, surcharges, and a real-time pricing calculator. No FR in FR-085 through FR-090 covers revenue share, surcharges, volume tiers, or the calculator as standalone capabilities, so this file records them as open scope in the contradictions section.

## Actors

| Actor | Inventory ID | Role in this module | Source |
|---|---|---|---|
| Tenant Admin | ACT-02 | Configures pricing rules, subscription plans, and discounts | Module PRD persona table |
| Finance Admin | Related to ACT-09 Finance Manager | Reads revenue reporting and pricing analytics, approves discounts | Module PRD persona table |
| Sales / Onboarding | None in inventory | Configures plans for new customers and applies promotional pricing | Module PRD persona table |
| Customer / Member | ACT-04 | Views pricing, understands charges, applies discount codes | Module PRD persona table |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source | Status |
|---|---|---|---|---|---|
| FR-085 | System must define subscription plans | Must | 15.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-085.md` | Proposed |
| FR-086 | System must support pricing models | Must | 15.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-086.md` | Proposed |
| FR-087 | System must manage discounts | Should | 15.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-087.md` | Proposed |
| FR-088 | System must provide plan comparison | Should | 15.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-088.md` | Proposed |
| FR-089 | System must support plan templates | Could | 15.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-089.md` | Proposed |
| FR-090 | System must provide pricing analytics | Could | 15.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-090.md` | Proposed |

## Use cases

| Use case | Title | Story | Ideals source |
|---|---|---|---|
| UC-15.1 | Subscription Plan Definition with CRUD | 15.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.1.md` |
| UC-15.2 | Pricing Model Management | 15.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.2.md` |
| UC-15.3 | Discount Code Management | 15.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.3.md` |
| UC-15.4 | Plan Comparison Feature | 15.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.4.md` |
| UC-15.5 | Plan Template System | 15.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.5.md` |
| UC-15.6 | Pricing Analytics Dashboard | 15.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.6.md` |

## Acceptance criteria

### FR-085 Define subscription plans (story 15.1)

- The system supports plan CRUD.
- The system maps features to plans.
- The system supports monthly and yearly billing intervals.
- The system manages plan status.

### FR-086 Support pricing models (story 15.2)

- The system supports flat-rate pricing.
- The system supports usage-based pricing.
- The system supports tiered pricing.
- The system supports hybrid pricing models.

### FR-087 Manage discounts (story 15.3)

- The system supports percentage and fixed-amount discounts.
- The system enforces discount usage limits.
- The system enforces discount expiration dates.
- The system restricts discounts by plan.

### FR-088 Provide plan comparison (story 15.4)

- The system compares plan features side by side.
- The system compares plan prices.
- The system recommends a plan to the customer.
- The system shows the upgrade path between plans.

### FR-089 Support plan templates (story 15.5)

- The system supports template CRUD.
- The system provides industry-specific templates.
- The system lets admins customise templates.
- The system clones templates into plans.

### FR-090 Provide pricing analytics (story 15.6)

- The system reports conversion rates by plan.
- The system reports plan popularity.
- The system supports revenue optimisation analysis.
- The system supports A/B testing of pricing.

## SSSS evidence

Every scoped lineage holds Package controllers and Package entities. The manifest records no field semantics for Package, no plan entity, no pricing rule entity, and no discount entity. This file therefore claims no pricing behaviour from SSSS presence.

| SSSS path | Lineage date | Status | Supports |
|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PackageController.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-085 (adjacent, semantics unverified) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PackageBaseController.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-085 (adjacent, semantics unverified) |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/PackageController.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-085 (adjacent, semantics unverified) |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/PackageController.cs` | 2024-06-29 | Implemented (presence, adjacent only, historical) | FR-085 (adjacent, semantics unverified) |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PackageController.cs` | 2025-03-24 | Implemented (presence, adjacent only, historical) | FR-085 (adjacent, semantics unverified) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/Package.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-085 (adjacent, semantics unverified) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/PackageBase.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-085 (adjacent, semantics unverified) |

Question for recon: does SSSS Package model a subscription plan, a locker rental package, or a parcel package? Until a builder reads the entity fields, FR-085 through FR-090 stay Proposed.

## Ideals sources

- Module plans: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/pricing-plans/prd.md`, `project-plan.md`, `implementation-plan.md`, `test-strategy.md` (Verified in the freeze manifest).
- Functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-085.md` through `FR-090.md`.
- Stories: `ideals/ReSys.AnyLock/bmad-output/stories/15.1.plan-definition.story.md` (15.1 Subscription Plan Definition with CRUD), `15.2.pricing-models.story.md` (15.2 Pricing Model Management), `15.3.discount-management.story.md` (15.3 Discount Code Management), `15.4.plan-comparison.story.md` (15.4 Plan Comparison Feature), `15.5.plan-templates.story.md` (15.5 Plan Template System), `15.6.pricing-analytics.story.md` (15.6 Pricing Analytics Dashboard). Each story file states Status: backlog.
- Epic: `ideals/ReSys.AnyLock/bmad-output/epics.md`, Epic 15 Pricing and Plans.
- Use cases: UC-15.1 through UC-15.6 in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/`.
- FR statements, priorities, and acceptance criteria come from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`, Pricing and Plans section.

## Contradictions and open questions

- Plan ownership split: FR-049 assigns subscription plan management to rentals (story 9.1). FR-085 assigns plan definition here (story 15.1). Both claim plan CRUD, feature mapping, and pricing configuration. Question: does pricing-plans own plan definitions while rentals owns subscription lifecycle, or do the modules duplicate plan CRUD? Status: Open.
- Usage pricing overlap: FR-059 assigns usage-based billing to billing (story 10.5). FR-086 assigns usage-based pricing models here (story 15.2). Question: does this module define usage prices while billing meters and charges them? Status: Open. Record the decision in both module files when the owner settles it.
- A/B testing split: FR-090 includes A/B testing of pricing as an acceptance criterion. The module PRD lists A/B testing pricing as out of scope. Question: does launch scope include pricing experiments? Status: Contradictory.
- Untraced PRD scope: the PRD plans revenue-share models (F-PP-030 through F-PP-033), volume discount tiers (F-PP-022), surcharges (F-PP-023), and a pricing calculator valid for 15 minutes (F-PP-040 through F-PP-043). No FR in FR-085 through FR-090 covers revenue share, surcharges, or the calculator. FR-087 covers discount codes only. Question: which FRs own partner payouts and price previews? Status: Unknown.
- Plan admin actor split: the project plan assigns plan definition to a Platform Admin. The PRD persona table names Tenant Admin, Finance Admin, Sales/Onboarding, and Customer/Member only. This file follows the PRD persona table and inventory per the task source rule. Question: can a tenant admin define plans, or does only the platform define plans? Status: Open.
- Implementation existence: ideals sources state that no verified implementation exists in the v2 set, while SSSS trees hold Package code with unverified semantics (see C-01). This file claims adjacent presence only. Status: Contradictory until the owner declares a baseline and recon reads the Package entities.

## Test hooks

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-085 | FR-085 | #T1510 plan management integration tests | Integration | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/pricing-plans/test-strategy.md` |
| TH-FR-086 | FR-086 | #T1500 pricing calculation unit tests; #T1520 complete pricing flow E2E test | Unit, E2E | Same test strategy |
| TH-FR-087 | FR-087 | #T1501 discount validation unit tests; #T1511 discount system integration tests; #T1521 discount redemption E2E test | Unit, integration, E2E | Same test strategy |
| TH-FR-088 | FR-088 | #T1502 plan comparison unit tests | Unit | Same test strategy |
| TH-FR-089 | FR-089 | No dedicated template issue. #T1510 plan management integration tests cover plan CRUD only. Gap recorded. | Integration (partial) | Same test strategy |
| TH-FR-090 | FR-090 | No dedicated analytics issue. #T1500 pricing calculation unit tests cover calculation only. Gap recorded. | Unit (partial) | Same test strategy |
