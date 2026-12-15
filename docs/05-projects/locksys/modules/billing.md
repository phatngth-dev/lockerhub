# Billing module

Epic and requirements anchor: Epic 10, FR-055, FR-056, FR-057, FR-058, FR-059, FR-060, stories 10.1 to 10.6.

> Provenance: Editors recorded the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Finance Admin manages customer payment methods: add and remove cards, keep one default, validate cards before save, and hold payment data inside PCI-DSS scope (FR-055). Billing generates monthly invoices with tax figures, PDF download per invoice, and tenant invoice history (FR-056). Stripe processes payment, receipts issue per payment, failed payments retry, and Stripe webhooks update state (FR-057). Subscription billing runs recurring charges, bills usage overages, applies credits and refunds, and keeps billing history (FR-058). Usage billing meters consumption, calculates overage charges, reports usage, and alerts tenants at thresholds (FR-059). Revenue reporting covers MRR and ARR, tenant and plan breakdowns, churn analysis, and report export (FR-060).


## Actors

| Actor | Role in this module |
|---|---|
| Tenant Admin | Owns tenant billing profile and payment methods |
| Finance Admin | Runs invoices, charges, credits, and revenue reports |
| Corporate Account Manager | Owns corporate billing terms for large tenants |
| Customer / Member | Pays for locker use and views receipts |

## Responsibilities

- Payment method management with validation, default card, PCI-DSS scope
- Monthly invoice generation with tax figures, PDF download, tenant history
- Payment processing through Stripe with receipts, retries, webhooks
- Subscription billing: recurring charges, usage overage, credits, refunds, history
- Usage-based billing: metering, overage calculation, reports, threshold alerts
- Revenue reporting: MRR, ARR, tenant and plan breakdowns, churn, export

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-055 | System must manage payment methods | Must | 10.1 | Proposed |
| FR-056 | System must generate invoices | Must | 10.2 | Proposed |
| FR-057 | System must process payments via Stripe | Must | 10.3, 10.4 | Proposed |
| FR-058 | System must handle subscription billing | Must | 10.4 | Proposed |
| FR-059 | System must support usage-based billing | Should | 10.5 | Proposed |
| FR-060 | System must provide revenue reporting | Should | 10.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-10.1 | Payment Method Management via Stripe |
| UC-10.2 | Invoice Generation Workflow |
| UC-10.3 | Payment Processing via Stripe |
| UC-10.4 | Subscription Billing Management |
| UC-10.5 | Usage-Based Billing |
| UC-10.6 | Revenue Reporting Dashboard |

## Key flows

1. Customer adds a card. You validate the card, store the token, set the default method, and keep PAN data out of LockSys storage (FR-055, story 10.1).
2. Billing cycle closes. You generate monthly invoices with tax figures, store tenant history, and offer PDF download per invoice (FR-056, story 10.2).
3. Customer pays. You charge through Stripe, issue a receipt, retry failed payments, and process Stripe webhook events into billing state (FR-057, stories 10.3 and 10.4).
4. Subscription renews. You run the recurring charge, bill usage overage on the subscription, apply credits or refunds, and append billing history (FR-058, story 10.4).
5. Usage aggregates land. You calculate overage charges, produce usage reports, and alert tenants at configured thresholds (FR-059, story 10.5).
6. Finance Admin opens revenue reporting. You report MRR and ARR, break revenue down by tenant and plan, analyse churn, and export the report (FR-060, story 10.6).

## Data

- Payment method record: token, brand, last digits, default flag, status
- Invoice record: tenant, period, line items, tax figures, total, PDF link
- Payment attempt: gateway reference, amount, state, receipt, retry count
- Subscription charge record: cycle, base charge, overage, credits, refunds
- Usage aggregate: tenant, period, metered quantity, overage charge
- Revenue report: MRR, ARR, tenant and plan totals, churn inputs

## Interfaces

- Target LockSys operations: manage payment methods, generate invoices, process payments, handle webhooks, run subscription billing, meter usage, report revenue.
- Old code, relacsys surface: `api/payment-method` accepts payment method CRUD and status changes. `api/currency` accepts currency CRUD.
- `api/customer_invoice` serves invoice information by transaction and accepts customer invoice updates. `api/invoice-information` serves invoice information reads.
- Transaction routes serve payment log reads and updates. Terminal routes assign payment methods to terminals. A fee calculation helper service computes charges in old code.
- No Stripe controller appears in locker-hub lineage, snapshot 2025-06-15, net8.0. Lockerrental lineage, snapshot 2024-06-29, net6.0, holds a Stripe webhook surface in the portal set (see SAD Section 11). Gateway processing under FR-057 stays target behaviour in hub lineage.

## Acceptance criteria

### FR-055 Manage payment methods (story 10.1)

- Let an admin add and remove cards.
- Store one default payment method.
- Validate cards before it saves them.
- Keep payment data PCI-DSS compliant.

### FR-056 Generate invoices (story 10.2)

- Generate monthly invoices.
- Offer PDF download for each invoice.
- Keep invoice history for the tenant.
- Include tax calculations on invoices.

### FR-057 Process payments via Stripe (stories 10.3, 10.4)

- Process payments through Stripe.
- Generate a receipt for each payment.
- Handle failed payments and retries them.
- Process Stripe webhooks.

### FR-058 Handle subscription billing (story 10.4)

- Run recurring subscription charges.
- Bill usage overages on subscriptions.
- Apply credits and refunds.
- Keep billing history.

### FR-059 Support usage-based billing (story 10.5)

- Meter usage for billing.
- Calculate overage charges.
- Produce usage reports.
- Alert tenants at usage thresholds.

### FR-060 Provide revenue reporting (story 10.6)

- Report MRR and ARR metrics.
- Break revenue down by tenant and plan.
- Analyse churn.
- Export reports.

## Old-code behaviour

PaymentMethod records carry key, name, display name, image link, status, and currency link. Terminal-payment link records attach methods to terminals.
InvoiceInformation records and detail records hold invoice capture data from transactions. Customer invoice routes read invoice data by transaction.
Fee calculation helpers price locker sessions in old code. Payment logs record attempts beside transactions.
Stripe processing, recurring subscription charges, tax calculation, and revenue reports under FR-056 to FR-060 have no controller counterpart in hub lineage, snapshot 2025-06-15. Payment method and invoice routes prove record management exists.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | PaymentMethod controller, CustomerInvoice controller, InvoiceInformation controller, Currency controller | Implemented for record routes. Gateway processing unproven |
| lockerrental lineage, snapshot 2024-06-29 | PaymentMethod controller, Stripe webhook surface in portal set | Implemented for routes, historical snapshot |

## Open decisions

- **Gateway count.** FR-057 and the project plan name Stripe. The module plan and implementation plan name Stripe and Adyen. Owner decision pending: integrate one gateway or two at launch.
- **Tax owner.** FR-056 requires tax figures on invoices. The module plan puts tax calculation out of scope and assigns tax to an external tax service. Owner decision pending: calculate tax here or consume tax figures from a tax service.
- **Plan scope past the FR set.** The module plan adds refund management, corporate cost-centre billing, store credit, and daily reconciliation. FR-055 to FR-060 cover refunds inside subscription billing (FR-058) and state no corporate billing, store credit, or reconciliation rule. Owner decision pending: add requirements or assign scope to rentals and finance operations.
- **Payment bound.** Project plan and test strategy target payment processing under 5 seconds. The implementation plan allows 10 seconds. Owner decision pending: govern the bound for acceptance tests.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-055 | FR-055 | #T1010 Stripe API integration tests; #T1030 PCI-DSS compliance verification. |
| TH-FR-056 | FR-056 | #T1000 invoice calculation unit tests; #T1001 tax calculation unit tests. |
| TH-FR-057 | FR-057 | #T1010 Stripe API integration tests; #T1011 webhook processing integration tests. |
| TH-FR-058 | FR-058 | #T1021 subscription lifecycle E2E test. |
| TH-FR-059 | FR-059 | #T1002 usage aggregation unit tests. |
| TH-FR-060 | FR-060 | #T1020 complete billing flow E2E test (reporting assertions). |
