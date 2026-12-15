# Rentals module

Epic and requirements anchor: Epic 9, FR-049, FR-050, FR-051, FR-052, FR-053, FR-054, stories 9.1 to 9.6.

> Provenance: Writers recorded the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

You manage tenant subscription plans for locker rentals under FR-049 to FR-054. Plan records carry feature mapping, pricing configuration, and status. Activation takes a plan selection, runs payment, switches features on, and sends confirmation. Usage counters track locker hours, API calls, and storage, with a live usage view. Upgrade takes effect at once with prorated billing. Downgrade waits for the next billing cycle. Cancellation records confirmation, retains data under policy, and keeps a reactivation path. Renewal jobs charge on schedule, send reminders, handle failed payment, and apply grace periods.


## Actors

| Actor | Role in this module |
|---|---|
| Tenant Admin (ACT-02) | Selects plans, activates subscriptions, requests changes |
| Site Manager (ACT-03) | Watches rental usage at the site |
| End User (Customer) (ACT-04) | Holds locker rentals under a subscription |
| Finance Admin | Owns billing links for activation, upgrade, and renewal |

## Responsibilities

- Subscription plan CRUD with feature mapping, pricing configuration, status
- Subscription activation with plan selection, payment, feature enablement, confirmation
- Usage metering: locker hours, API calls, storage, live counters
- Plan upgrade (at once, prorated) and downgrade (next billing cycle)
- Cancellation with confirmation, data retention, reactivation path
- Renewals with auto-charge, reminders, failed payment handling, grace period

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-049 | System must manage subscription plans | Must | 9.1 | Proposed |
| FR-050 | System must activate subscriptions | Must | 9.2 | Proposed |
| FR-051 | System must track usage metrics | Must | 9.3 | Proposed |
| FR-052 | System must handle plan upgrades/downgrades | Must | 9.4 | Proposed |
| FR-053 | System must process cancellations | Should | 9.5 | Proposed |
| FR-054 | System must manage renewals | Should | 9.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-9.1 | Subscription Plan Management CRUD |
| UC-9.2 | Subscription Activation Workflow |
| UC-9.3 | Usage Metering and Tracking |
| UC-9.4 | Plan Upgrade and Downgrade Workflows |
| UC-9.5 | Subscription Cancellation |
| UC-9.6 | Subscription Renewal Management |

## Key flows

1. Tenant Admin creates a plan with feature mapping and pricing configuration, then manages status (FR-049, story 9.1).
2. Tenant Admin selects a plan such as Premium. You run payment, enable features, start billing, and send confirmation inside a 30 second activation budget (FR-050, story 9.2).
3. Lockers, API, and storage emit usage. You aggregate counters hourly into billing views and keep counts exact under load (FR-051, story 9.3).
4. Tenant Admin upgrades from Basic to Premium. You apply features at once and prorate billing. Downgrade schedules for the next billing cycle (FR-052, story 9.4).
5. Tenant Admin cancels. You confirm cancellation, retain data per policy, and keep reactivation open (FR-053, story 9.5).
6. Renewal date arrives. You charge the stored payment method, send reminders, retry failed payment, and apply grace handling (FR-054, story 9.6).

## Data

- Plan record: features, pricing configuration, billing interval, status
- Subscription record: tenant, plan, state, cycle dates, payment link
- Usage counters: locker hours, API calls, storage, hourly aggregates
- Plan change record: upgrade or downgrade, effective date, proration amount
- Renewal attempts: charge result, reminder log, grace state

## Interfaces

- Target LockSys operations: plan CRUD, subscription activation, usage feed, upgrade and downgrade, cancellation, renewal run.
- Old code, relacsys surface: `api/package` accepts package CRUD and status changes. `api/package-base` accepts package base CRUD and status changes.
- Old code, kiosk surface: terminal reads return packages for rental screens. Transaction routes record rental sessions and payment logs.
- Lockerrental lineage (snapshot 2024-06-29, net6.0) holds a portal controller with rental, payment status, locations, packages, and transaction history actions. Portal routes cover renter-facing reads.
- Package records in old code price locker hire: price, duration on the base record, overdue fee, overdue block, free-of-charge minutes, overnight fee, locker size link, currency link, terminal link. FR-049 to FR-054 describe tenant subscription plans. Hire pricing routes prove price records exist. Subscription lifecycle rules stay unproven.

## Acceptance criteria

### FR-049

- Plan CRUD.
- Feature mapping.
- Pricing configuration.
- Plan status management.

### FR-050

- Plan selection.
- Payment processing.
- Feature enablement.
- Confirmation sent.

### FR-051

- Locker usage hours.
- API calls.
- Storage usage.
- Real-time dashboard.

### FR-052

- Upgrade immediate.
- Downgrade at billing cycle.
- Prorated billing.
- Feature adjustment.

### FR-053

- Cancellation request.
- Confirmation.
- Data retention.
- Reactivation option.

### FR-054

- Auto-renewal.
- Renewal reminders.
- Failed renewal handling.
- Grace period.

## Old-code behaviour

PackageBase records carry name, duration, price, overdue fee, free-of-charge minutes, overnight fee, locker size link, and currency link. Package records carry price, overdue fields, status, order, terminal link, and package base link.
Relacsys routes create, update, read, and delete packages and package bases, with status changes on both. Kiosk terminal screens read packages with settings, lockers, sizes, and payment methods.
Portal routes in lockerrental lineage, snapshot 2024-06-29, serve rental reads, payment status, locations, packages, and transaction history. Net6.0 portal code covers renter screens in the rental lineage.
Hub lineage, snapshot 2025-06-15, net8.0, holds package and transaction routes with the same hire-pricing shape. Subscription activation, metering, proration, cancellation, and renewal rules in FR-049 to FR-054 have no controller counterpart under subscription names in either snapshot.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Package controller, PackageBase controller, Transaction controllers | Implemented for hire-pricing routes. Subscription semantics unproven |
| lockerrental lineage, snapshot 2024-06-29 | Package controller, portal controller, Transaction controllers | Implemented for routes, historical snapshot |

## Open decisions

- **Booking scope.** The module plan requires locker booking for daily, weekly, monthly, and annual periods with conflict prevention, per-booking credentials, and billing linkage, plus overdue fees with lockout, lock rotation, and a calendar view. FR-049 to FR-054 state plan management, activation, metering, upgrade and downgrade, cancellation, and renewal. Owner decision pending: own period booking here or assign booking to a later module.
- **Subscription subject.** The module plan books a locker for a customer for a period and marks the locker Booked. The FR set describes a tenant selecting a platform plan such as Premium, with feature enablement and billing at activation. Owner decision pending: name the subscription subject (customer rental, tenant plan, or two concepts with separate names).
- **Plan ownership.** FR-049 assigns plan CRUD with pricing configuration here. The module plan puts dynamic pricing in the pricing-plans module. FR-085 assigns subscription plan definition to pricing-plans. Owner decision pending: split plan definition and subscription lifecycle, or merge plan CRUD in one owner.
- **Renewal timing.** The module plan requires reminders at 7 days, 3 days, and 1 day before renewal, payment retry in 3 attempts over 7 days, and cancellation until 24 hours before renewal. FR-054 states auto-renewal, reminders, failed renewal handling, and grace period with no timing values. Owner decision pending: govern timing values for acceptance tests.
- **Lineage choice.** Rental trees share large path sets across snapshots (446 shared relative paths in one pair, 480 in another pair, per the freeze manifest counts). Owner decision pending: name the canonical predecessor tree and date for rental mapping.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-049 | FR-049 | Create, read, update and change status of a plan, then assert feature mapping and pricing configuration persist. |
| TH-FR-050 | FR-050 | Activate a Premium plan selection and assert subscription creation, feature enablement, immediate billing start and a confirmation within the 30 second activation budget. |
| TH-FR-051 | FR-051 | Emit usage events for locker hours, API calls and storage, assert hourly aggregation into billing, then feed 1,000 events and assert exact counts with no duplicates. |
| TH-FR-052 | FR-052 | Upgrade a Basic tenant to Premium and assert immediate effect with prorated billing, then schedule a downgrade and assert effect at the next billing cycle. |
| TH-FR-053 | FR-053 | Cancel a subscription and assert confirmation, retained data handling and a reactivation path within the cancellation scope. |
| TH-FR-054 | FR-054 | Reach a renewal date with a valid payment method and assert auto-renewal, then repeat with a failing payment and assert reminder, retry and grace period handling. |
