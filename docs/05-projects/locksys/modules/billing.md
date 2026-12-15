# Billing and Payments (Epic 10)

Requirements FR-055 through FR-060. Stories 10.1 through 10.6. Status: Proposed. SSSS presence marks file existence at a lineage date only. Operators have not verified behaviour.

## Purpose

The billing module charges tenants and customers for subscriptions, locker use, and parcel services. It manages payment methods, generates invoices, processes payments through a payment gateway, runs recurring subscription charges, meters usage, and reports revenue. The module PRD also plans refunds, corporate cost-centre billing, store credit, and daily reconciliation. Those four capabilities carry no FR in FR-055 through FR-060, so this file records them as open scope in the contradictions section.

## Actors

| Actor | Inventory ID | Role in this module | Source |
|---|---|---|---|
| Tenant Admin | ACT-02 | Adds payment methods, views invoices, tracks billing | Module PRD persona table |
| Finance Admin | Related to ACT-09 Finance Manager | Runs invoice generation, refunds, and reconciliation | Module PRD persona table |
| Corporate Account Manager | None in inventory | Administers cost-centre chargeback and credit limits | Module PRD persona table |
| Customer / Member | ACT-04 | Pays invoices and requests refunds | Module PRD persona table |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source | Status |
|---|---|---|---|---|---|
| FR-055 | System must manage payment methods | Must | 10.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-055.md` | Implemented (presence, behaviour unverified) |
| FR-056 | System must generate invoices | Must | 10.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-056.md` | Implemented (presence, behaviour unverified) |
| FR-057 | System must process payments via Stripe | Must | 10.3, 10.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-057.md` | Proposed |
| FR-058 | System must handle subscription billing | Must | 10.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-058.md` | Proposed |
| FR-059 | System must support usage-based billing | Should | 10.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-059.md` | Proposed |
| FR-060 | System must provide revenue reporting | Should | 10.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-060.md` | Proposed |

## Use cases

| Use case | Title | Story | Ideals source |
|---|---|---|---|
| UC-10.1 | Payment Method Management via Stripe | 10.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.1.md` |
| UC-10.2 | Invoice Generation Workflow | 10.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.2.md` |
| UC-10.3 | Payment Processing via Stripe | 10.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.3.md` |
| UC-10.4 | Subscription Billing Management | 10.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.4.md` |
| UC-10.5 | Usage-Based Billing | 10.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.5.md` |
| UC-10.6 | Revenue Reporting Dashboard | 10.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.6.md` |

## Acceptance criteria

### FR-055 Manage payment methods (story 10.1)

- The system lets an admin add and remove cards.
- The system stores one default payment method.
- The system validates cards before it saves them.
- The system keeps payment data PCI-DSS compliant.

### FR-056 Generate invoices (story 10.2)

- The system generates monthly invoices.
- The system offers PDF download for each invoice.
- The system keeps invoice history for the tenant.
- The system includes tax calculations on invoices.

### FR-057 Process payments via Stripe (stories 10.3, 10.4)

- The system processes payments through Stripe.
- The system generates a receipt for each payment.
- The system handles failed payments and retries them.
- The system processes Stripe webhooks.

### FR-058 Handle subscription billing (story 10.4)

- The system runs recurring subscription charges.
- The system bills usage overages on subscriptions.
- The system applies credits and refunds.
- The system keeps billing history.

### FR-059 Support usage-based billing (story 10.5)

- The system meters usage for billing.
- The system calculates overage charges.
- The system produces usage reports.
- The system alerts tenants at usage thresholds.

### FR-060 Provide revenue reporting (story 10.6)

- The system reports MRR and ARR metrics.
- The system breaks revenue down by tenant and plan.
- The system analyses churn.
- The system exports reports.

## SSSS evidence

The manifest lists payment and invoice controllers in the scoped trees. It lists no Stripe controller and no webhook billing controller, so gateway processing stays Proposed.

| SSSS path | Lineage date | Status | Supports |
|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PaymentMethodController.cs` | 2025-06-15 | Implemented (presence) | FR-055 |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/PaymentMethodController.cs` | 2025-06-15 | Implemented (presence) | FR-055 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/CustomerInvoiceController.cs` | 2025-06-15 | Implemented (presence) | FR-056 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/InvoiceInformationController.cs` | 2025-06-15 | Implemented (presence) | FR-056 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/InvoiceInformation.cs` | 2025-06-15 | Implemented (presence) | FR-056 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/InvoiceInformationDetail.cs` | 2025-06-15 | Implemented (presence) | FR-056 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/PaymentMethod.cs` | 2025-06-15 | Implemented (presence) | FR-055, FR-057 (adjacent) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/PaymentLog.cs` | 2025-06-15 | Implemented (presence) | FR-057 (adjacent) |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/PaymentMethodController.cs` | 2024-06-29 | Implemented (presence, historical) | FR-055 |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PaymentMethodController.cs` | 2025-03-24 | Implemented (presence, historical) | FR-055 |

The June 2025 hub tree alone holds the two invoice controllers. The manifest records 59 paths only in the June 2025 tree, including both invoice controllers (see C-09 in the contradiction log). No scoped tree holds a controller that the manifest names for Stripe processing, subscription billing runs, usage metering, or revenue reporting. Those FRs stay Proposed.

## Ideals sources

- Module plans: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/billing/prd.md`, `project-plan.md`, `implementation-plan.md`, `test-strategy.md` (Verified in the freeze manifest).
- Functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-055.md` through `FR-060.md`.
- Stories: `ideals/ReSys.AnyLock/bmad-output/stories/10.1.payment-methods.story.md` (10.1 Payment Method Management via Stripe), `10.2.invoice-generation.story.md` (10.2 Invoice Generation Workflow), `10.3.payment-processing.story.md` (10.3 Payment Processing via Stripe), `10.4.subscription-billing.story.md` (10.4 Subscription Billing Management), `10.5.usage-billing.story.md` (10.5 Usage-Based Billing), `10.6.revenue-reporting.story.md` (10.6 Revenue Reporting Dashboard). Each story file states Status: backlog.
- Epic: `ideals/ReSys.AnyLock/bmad-output/epics.md`, Epic 10 Billing and Payments.
- Use cases: UC-10.1 through UC-10.6 in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/`.
- FR statements, priorities, and acceptance criteria come from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`, Billing and Payments section.

## Contradictions and open questions

- Gateway scope split: FR-057 and the project plan name Stripe only. The module PRD (F-BI-010) and the implementation plan name Stripe and Adyen. Ownership question: does the platform integrate one gateway or two at launch? Status: Contradictory.
- Tax ownership split: FR-056 requires tax calculations on invoices. The module PRD lists tax calculation as out of scope and assigns it to an external tax service. Question: does billing calculate tax or consume tax figures from another service? Status: Contradictory.
- Untraced PRD scope: the PRD plans refund management (F-BI-020 through F-BI-023), corporate billing (F-BI-030 through F-BI-033), store credit (F-BI-040 through F-BI-043), and daily reconciliation (F-BI-050 through F-BI-053). No FR in FR-055 through FR-060 covers those capabilities. Question: do later FRs own them, or does the rentals module own refund and credit handling? Status: Unknown.
- Payment timing split: the project plan targets payment processing under 5 seconds. The implementation plan allows 10 seconds (NFR-BI-002). The test strategy repeats the 5 second target. Question: which bound governs acceptance tests? Status: Open.
- Implementation existence: ideals sources state that no verified implementation exists in the v2 set, while SSSS trees hold payment method and invoice code (see C-01). This file records both facts with statuses and claims presence only. Status: Contradictory until the owner declares a baseline.

## Test hooks

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-055 | FR-055 | #T1010 Stripe API integration tests; #T1030 PCI-DSS compliance verification | Integration, security | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/billing/test-strategy.md` |
| TH-FR-056 | FR-056 | #T1000 invoice calculation unit tests; #T1001 tax calculation unit tests | Unit | Same test strategy |
| TH-FR-057 | FR-057 | #T1010 Stripe API integration tests; #T1011 webhook processing integration tests | Integration | Same test strategy |
| TH-FR-058 | FR-058 | #T1021 subscription lifecycle E2E test | E2E | Same test strategy |
| TH-FR-059 | FR-059 | #T1002 usage aggregation unit tests | Unit | Same test strategy |
| TH-FR-060 | FR-060 | #T1020 complete billing flow E2E test (reporting assertions) | E2E | Same test strategy; project plan names MRR, revenue by tenant/plan, churn, and export |
