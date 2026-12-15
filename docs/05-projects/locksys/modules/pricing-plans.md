# Pricing and Plans module

Epic and requirements anchor: Epic 15, FR-085, FR-086, FR-087, FR-088, FR-089, FR-090, stories 15.1 to 15.6.

> Provenance: Writers froze the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Finance Admin defines subscription plans with feature mapping, monthly and yearly billing intervals, and plan status (FR-085). Pricing models cover flat rate, usage-based, tiered, and hybrid rules (FR-086). Discounts take percentage or fixed amount values, with usage limits, expiration dates, and plan restrictions (FR-087). Plan comparison puts features and prices side by side, recommends a plan, and shows the upgrade path (FR-088). Templates support CRUD, industry starter sets, admin customization, and cloning into plans (FR-089). Pricing analytics report conversion by plan, plan popularity, revenue optimisation analysis, and A/B testing of pricing (FR-090).


## Actors

| Actor | Role in this module |
|---|---|
| Tenant Admin | Selects and compares plans for the tenant |
| Finance Admin | Defines plans, pricing models, and discounts |
| Sales / Onboarding | Uses templates and comparison views with customers |
| Customer / Member | Compares plans and prices before purchase |

## Responsibilities

- Subscription plan definition: CRUD, feature mapping, monthly and yearly intervals, status
- Pricing models: flat rate, usage-based, tiered, hybrid
- Discount management: percentage and fixed amount, usage limits, expiration, plan restrictions
- Plan comparison: feature and price tables, recommendation, upgrade path
- Plan templates: CRUD, industry templates, customization, clone into plans
- Pricing analytics: conversion, popularity, revenue optimisation, A/B testing

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-085 | System must define subscription plans | Must | 15.1 | Proposed |
| FR-086 | System must support pricing models | Must | 15.2 | Proposed |
| FR-087 | System must manage discounts | Should | 15.3 | Proposed |
| FR-088 | System must provide plan comparison | Should | 15.4 | Proposed |
| FR-089 | System must support plan templates | Could | 15.5 | Proposed |
| FR-090 | System must provide pricing analytics | Could | 15.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-15.1 | Subscription Plan Definition with CRUD |
| UC-15.2 | Pricing Model Management |
| UC-15.3 | Discount Code Management |
| UC-15.4 | Plan Comparison Feature |
| UC-15.5 | Plan Template System |
| UC-15.6 | Pricing Analytics Dashboard |

## Key flows

1. Finance Admin creates a plan with features and a monthly or yearly interval, then manages status (FR-085, story 15.1).
2. Finance Admin sets a pricing model: flat rate, usage-based, tiered, or hybrid (FR-086, story 15.2).
3. Finance Admin creates a discount code with value, usage limit, expiry, and plan scope, then enforces limits at checkout (FR-087, story 15.3).
4. Customer compares plans. You show features and prices side by side, recommend a plan, and display the upgrade path (FR-088, story 15.4).
5. Admin clones a template into a plan. Industry templates provide starter sets, and customization happens before clone (FR-089, story 15.5).
6. Finance Admin reviews analytics. You report conversion by plan, popularity, and revenue effects, and you run price A/B tests (FR-090, story 15.6).

## Data

- Plan record: features, billing interval (monthly or yearly), status
- Pricing model rule: flat, usage-based, tiered, or hybrid parameters
- Discount record: value type and amount, usage limit, expiry, plan scope
- Template record: industry set, parameters, clone source
- Comparison inputs: feature matrix, prices, upgrade path
- Analytics aggregates: conversion, popularity, revenue per plan

## Interfaces

- Target LockSys operations: define plans, set pricing models, manage discounts, compare plans, manage templates, report pricing analytics.
- Old code, relacsys surface: `api/package` and `api/package-base` accept price record CRUD and status changes. `api/locker-size` and `api/currency` maintain size and currency records behind price tables.
- `api/dashboard` serves revenue reports by locker size, package, date and date range, and terminal. Revenue reads support pricing review.
- No discount controller, plan comparison route, template route, or pricing analytics route appears in locker-hub lineage, snapshot 2025-06-15, net8.0. Package records price locker hire by duration and size (see rentals module). Plan definition semantics under FR-085 stay unproven from package routes.

## Acceptance criteria

### FR-085 Define subscription plans (story 15.1)

- Support plan CRUD.
- Map features to plans.
- Support monthly and yearly billing intervals.
- Manage plan status.

### FR-086 Support pricing models (story 15.2)

- Support flat-rate pricing.
- Support usage-based pricing.
- Support tiered pricing.
- Support hybrid pricing models.

### FR-087 Manage discounts (story 15.3)

- Support percentage and fixed-amount discounts.
- Enforce discount usage limits.
- Enforce discount expiration dates.
- Restrict discounts by plan.

### FR-088 Provide plan comparison (story 15.4)

- Compare plan features side by side.
- Compare plan prices.
- Recommend a plan to the customer.
- Show the upgrade path between plans.

### FR-089 Support plan templates (story 15.5)

- Support template CRUD.
- Provide industry-specific templates.
- Let admins customise templates.
- Clone templates into plans.

### FR-090 Provide pricing analytics (story 15.6)

- Report conversion rates by plan.
- Report plan popularity.
- Support revenue optimisation analysis.
- Support A/B testing of pricing.

## Old-code behaviour

Package and PackageBase routes manage hire price records with status changes. Dashboard routes aggregate revenue by size, package, terminal, and date.
Currency routes maintain currency records for price display. Locker size routes maintain the size dimension behind package pricing.
Pricing models, discount codes, plan comparison, plan templates, and pricing analytics under FR-086 to FR-090 have no controller counterpart in hub lineage, snapshot 2025-06-15, or lockerrental lineage, snapshot 2024-06-29, net6.0. Hire price CRUD proves price record management exists. Plan semantics need service inspection.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Package controller, PackageBase controller, LockerSize controller, Currency controller, Dashboard controller | Implemented for hire-price routes. Plan semantics unproven |
| lockerrental lineage, snapshot 2024-06-29 | Package controller in portal set | Implemented for routes, historical snapshot |

## Open decisions

- **Plan ownership.** FR-049 assigns subscription plan management to rentals (story 9.1). FR-085 assigns plan definition here (story 15.1). Both claim plan CRUD, feature mapping, and pricing configuration. Owner decision pending: pricing-plans owns plan definitions and rentals owns subscription lifecycle, or one module owns plan CRUD.
- **Usage pricing overlap.** FR-059 assigns usage-based billing to billing (story 10.5). FR-086 assigns usage-based pricing models here (story 15.2). Owner decision pending: pricing-plans defines usage prices, billing meters and charges usage. Record the decision in both module files.
- **A/B testing.** FR-090 includes A/B testing of pricing as an acceptance criterion. The module plan lists A/B testing of pricing as out of scope. Owner decision pending: include pricing experiments at launch or defer.
- **Plan scope past the FR set.** The module plan adds revenue-share models, volume discount tiers, surcharges, size-based pricing rules, and a pricing calculator with 15 minute quote validity. FR-085 to FR-090 state no revenue-share, surcharge, volume tier, or calculator rule. FR-087 covers discount codes.
- **Plan admin actor.** The project plan assigns plan definition to Platform Admin. The persona table names Tenant Admin, Finance Admin, Sales / Onboarding, and Customer / Member. Owner decision pending: name the plan definition actor in requirements.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-085 | FR-085 | #T1510 plan management integration tests. |
| TH-FR-086 | FR-086 | #T1500 pricing calculation unit tests; #T1520 complete pricing flow E2E test. |
| TH-FR-087 | FR-087 | #T1501 discount validation unit tests; #T1511 discount system integration tests; #T1521 discount redemption E2E test. |
| TH-FR-088 | FR-088 | #T1502 plan comparison unit tests. |
| TH-FR-089 | FR-089 | No dedicated template issue. #T1510 plan management integration tests cover plan CRUD. Record the gap. |
| TH-FR-090 | FR-090 | No dedicated analytics issue. #T1500 pricing calculation unit tests cover calculation. Record the gap. |
