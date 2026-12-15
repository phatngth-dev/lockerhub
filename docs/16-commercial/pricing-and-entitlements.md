---
id: COM-PRICE
title: LockSys Pricing and Entitlements (COM-PRICE)
status: draft
owner: A17-commercial-billing-analyst
reviewers:
  - A13-privacy-compliance-specialist
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "63fc369c2c6f3a45f349abeb5e719f0576be693e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Pricing and Entitlements (COM-PRICE)

Owner: A17-commercial-billing-analyst. Reviewers: A13-privacy-compliance-specialist, A12-security-architect, and A0-documentation-architect. A13 carries the billing privacy review for this document. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers hold every pricing position in this document as Proposed. Writers record zero price value in this document.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 14 writers produce sibling commercial documents in the same run. Writers reference the sibling documents COM-METER and COM-PAY by identifier in words and link no sibling Phase 14 file from this document until the Phase 14 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A17-commercial-billing-analyst owns the commercial model in this document for Phase 14 activity 1. The Finance Lead holds pricing and billing rule approval under DEC-RACI-09 in the [decision rights and RACI](../00-governance/decision-rights-and-raci.md). A13 reviews personal data handling in pricing records. A12 reviews security effects in entitlement enforcement points named here.

Scope in: the plan and entitlement model with MOD-15 ownership, the pricing dimensions catalogue as candidates with units and zero values, the trial stance, discount and tax handling, and the sponsor approval record this document waits on. Scope out: metering mechanics and invoicing duties (COM-METER, by identifier in words), the payment provider boundary (COM-PAY, by identifier in words), and provider contract terms.

Writers state one standing rule for the full document: a pricing value, a gate value, and a dimension adoption choice carries Proposed status until the sponsor approval record in Section 7 lands in the canonical decision log. Design frames 08 (rental pricing and settlement) and 15 (billing invoices) show sample breakdown lines, and the frame annotations label sample rates in those frames as Assumptions. Writers carry zero sample value from a frame into this document as a price. A sample value in a frame serves layout and breakdown evidence duties in the metering document (COM-METER).

## 2. Sources in words

Writers take wave placement from the [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) (PROD-STRAT) Section 4: Wave 3 carries MOD-10 Billing, and Wave 4 carries MOD-15 Pricing Plans with MOD-13 and MOD-14. Writers take aggregate ownership from [aggregates, entities, and value objects](../03-domain/aggregates-entities-value-objects.md) (DOM-AGG): AGG-12 BillingAccount under MOD-10 with MOD-15 as a referenced module, and the MOD-15 pricing plan catalogue as a referenced record in DOM-AGG Section 5. Writers take plan change timing from BR-24 in the [business rules catalog](../02-business-analysis/business-rules-catalog.md). Writers take billing calculation duties from PROC-12 in the [business process catalog](../02-business-analysis/business-process-catalog.md). Writers take module numbering MOD-01 to MOD-15 from the [module inventory](../_discovery/module-inventory.md). Writers take approval rights from DEC-RACI-09.

## 3. Plan and entitlement model

### 3.1 Ownership and wave placement

MOD-15 Pricing Plans owns the plan catalogue and the rental tariff as a platform scoped referenced record. AGG-06 RentalAgreement and AGG-12 BillingAccount store a plan reference with version and hold zero navigable record into the catalogue. A tenant aggregate consumes a versioned reference with zero cross-tenant record access under BR-25. ACT-01 Platform Admin holds the plan catalogue at runtime under PROC-12. The Finance Lead approves pricing and billing rules as a delivery decision under DEC-RACI-09. Runtime catalogue administration grants zero delivery approval right.

PROD-STRAT Section 4 places MOD-10 Billing in Wave 3 with an entry criterion that the finance lead records pricing and billing rules. PROD-STRAT places MOD-15 Pricing Plans in Wave 4 with an entry criterion that the finance lead records plan catalogue rules. Writers hold the wave sequence as Proposed.

### 3.2 Entitlement duties (Proposed)

| Duty | Statement (Proposed) | Source |
|---|---|---|
| Rental type gate | The platform checks the tenant plan before a rental starts. PROC-06 states the precondition in words: the plan allows the rental type (day-use, short rental, subscriber reservation). | PROC-06 precondition |
| Plan change timing | A plan upgrade takes effect at once. A plan downgrade takes effect at the next billing cycle. | BR-24 |
| Proration on change | The platform applies a prorated adjustment on a mid-cycle plan change. Writers record the proration formula as Unknown. | PROC-12 step 2 |
| Charge traceability | Every settled charge traces to a plan record or a metering record. | PROC-12 invariant |
| Currency record | AGG-12 carries a currency value on the billing account. Writers record the currency selection rule per tenant and per jurisdiction as Unknown. | DOM-AGG AGG-12 |

### 3.3 Feature gates per plan (Proposed table, values Unknown)

Writers propose the entitlement dimensions in Table 1. Writers record the plan count as Unknown. Writers record plan names as Unknown. Writers record each gate value as Unknown. A sponsor approval record (Section 7) fills each cell with a value, a maker, and a date before a value leaves Proposed status.

| Entitlement dimension | Plan gate value | Status | Source signal |
|---|---|---|---|
| Rental types allowed: day-use, short rental, subscriber reservation | Unknown per plan | Proposed dimension; value Unknown | PROC-06 precondition |
| Vertical modules in use: MOD-05 Parcels to MOD-09 Rentals | Unknown per plan | Proposed dimension; value Unknown | PROD-STRAT wave table |
| Compartment count allowance | Unknown per plan | Proposed dimension; value Unknown | Pricing dimensions catalogue in Section 4 |
| Device count allowance, counted on registered devices | Unknown per plan | Proposed dimension; value Unknown | DOM-AGG AGG-11 device records |
| Metering dimensions available for tenant charges | Unknown per plan | Proposed dimension; value Unknown | COM-METER event catalogue, by identifier in words |
| API and integrator access under MOD-14 | Unknown per plan | Proposed dimension; value Unknown | PROD-STRAT Wave 4 |
| Notification channels under MOD-12 | Unknown per plan | Proposed dimension; value Unknown | PROC-12 notices; MOD-12 scope |
| Identity depth under MOD-13, including federation use | Unknown per plan | Proposed dimension; value Unknown | PROD-STRAT Wave 4 |
| Support tier attached to the plan | Unknown per plan | Proposed dimension; value Unknown | Phase 14 support documents, sibling work in the same phase |

## 4. Pricing dimensions catalogue (candidates, zero values)

Writers propose nine pricing dimensions in Table 2. Each row names a unit and a candidate counting boundary. Writers record each price value as Unknown. Writers record adoption of each dimension as Unknown pending the Section 7 approval record. PROC-12 step 1 names locker usage hours, API calls, and storage usage as metered consumption with a dashboard view, and writers take those three units from that source row.

| Dimension candidate | Unit | Counting boundary (candidate) | Value |
|---|---|---|---|
| Tenant subscription base fee | One tenant subscription per billing period | One billing account under AGG-12 for one period. Period length value: Unknown. | Unknown |
| Compartment-month | One compartment-month | One compartment in assigned or available state for one period. Fraction, rounding, and assignment-day counting rules: Unknown. | Unknown |
| Rental transaction | One completed rental agreement | One rental from metering start to metering stop under COM-METER rules, by identifier in words. A transaction count holds zero duration measure. | Unknown |
| Rental time | One locker usage hour | Usage hours between confirmed rental start and confirmed stop under BR-24. Minimum charge and rounding rules: Unknown. | Unknown |
| Deposit and pickup transaction | One confirmed deposit or one confirmed pickup | One custody event pair member under BR-07. Adoption as a chargeable dimension: Unknown. Parcel custody itself carries zero price claim in this document. | Unknown |
| Device-month | One registered-device-month | One device record in registered state for one period. Registered count, connected count, and active count stay separate lines per the capacity model counting rules. | Unknown |
| Metered API usage | One API call | One metered call under PROC-12 usage metering. Call grouping and allowance rules: Unknown. | Unknown |
| Storage usage | One storage usage unit | Unit definition: Unknown. PROC-12 names storage usage with zero unit definition in the source row. | Unknown |
| Overage | One unit over a plan allowance | Usage over the gate value in Table 1, with a threshold alert under FR-059 as recorded in PROC-12. Threshold value: Unknown. | Unknown |

Frame 08 shows base, uplift, and overdue breakdown lines with Assumption rates. Writers record base, uplift, and overdue as candidate invoice line types with each tariff value as Unknown. Writers record the uplift basis (time, size class, charging need, or another basis) as Unknown pending a Finance Lead ruling. Writers record the overdue tariff and the overdue start rule as Unknown under the metering tension and grace values in COM-METER.

## 5. Trial and freemium stance

Writers record the trial and freemium stance as Unknown. PROD-STRAT Wave 4 states a strategy intent to sell plans on shift from trial to paid use. That intent sentence records zero trial term, zero feature set for a trial, and zero conversion trigger in this document. Writers adopt zero freemium tier in this document. Writers record each trial element as Unknown: duration, gate values during a trial, metering treatment during a trial, conversion to a paid plan, and lapse handling at trial end. The subscription lifecycle table in COM-METER carries a trial state as a Proposed candidate with zero term value, and the state gains a term value from the Section 7 approval record.

## 6. Discount and tax handling

Writers record discount handling as Unknown. Writers record tax handling as Unknown with jurisdiction pending. The Finance Lead owns each ruling under DEC-RACI-09, with Legal Counsel in a consulted role.

| Item | Position at issue | Owner role |
|---|---|---|
| Tax calculation on invoices | PROC-12 records a monthly invoice with tax calculation under FR-056. Rate, tax base, inclusive or exclusive treatment, and jurisdiction stay Unknown. | Finance Lead, Legal Counsel consulted |
| Discount types | Candidate types hold zero adoption record: term discount, volume discount, and promotional discount each carry Unknown status. | Finance Lead |
| Discount approval limit per actor | Unknown. No runtime actor holds a discount approval value in this document. | Finance Lead |
| Tax adjustment on a credit or refund | Unknown. The credit duty sits in COM-METER and COM-PAY, by identifier in words. Tax treatment follows the jurisdiction ruling. | Finance Lead, Legal Counsel consulted |
| Currency and jurisdiction per tenant | Unknown. AGG-12 carries a currency value with zero selection rule in this document. | Finance Lead |

## 7. Sponsor approval record needed

Writers hold pricing at Proposed until the sponsor approval record lands. DEC-RACI-09 assigns pricing and billing rule approval to the Finance Lead as the accountable role. The Phase 13 handoff carries the gate in words: pricing stays Proposed until sponsor approval. Writers apply both records together in Table 3. A chat message and a draft document satisfy zero row in Table 3. The canonical decision log holds each approval with a maker, a date, and a rationale under the decision rights principles.

| Approval item | Accountable role | Informed roles | Evidence needed | Status |
|---|---|---|---|---|
| Plan catalogue: plan count, plan names, and Table 1 gate values | Finance Lead under DEC-RACI-09, with sponsor approval recorded | Product Owner, Executive Sponsor, Steering Committee | Canonical decision log entry with maker, date, rationale, and superseded entry reference | Needed; value Unknown |
| Pricing dimensions adoption from Table 2 | Finance Lead under DEC-RACI-09, with sponsor approval recorded | Product Owner, Executive Sponsor, Steering Committee | Canonical decision log entry naming each adopted dimension and each rejected candidate | Needed; adoption Unknown |
| Price values and currency per adopted dimension | Finance Lead under DEC-RACI-09, with sponsor approval recorded | Product Owner, Executive Sponsor, Steering Committee | Canonical decision log entry with value, currency, effective date, and review trigger per dimension | Needed; value Unknown |
| Trial stance and trial terms | Finance Lead under DEC-RACI-09, with sponsor approval recorded | Product Owner, Executive Sponsor | Canonical decision log entry or a recorded decision to offer zero trial | Needed; stance Unknown |
| Discount and tax treatment per jurisdiction | Finance Lead under DEC-RACI-09, Legal Counsel consulted | Product Owner, Executive Sponsor, Steering Committee | Canonical decision log entry per jurisdiction with tax base and discount authority | Needed; treatment Unknown |
| Proration formula for mid-cycle plan change | Finance Lead under DEC-RACI-09 | Product Owner, Executive Sponsor | Canonical decision log entry with formula and worked examples at Assumption status until approval | Needed; formula Unknown |

Approver person names stay Unknown at issue. The sponsor records names in the canonical decision log.

## 8. Open values

| Item | Status | Owner role |
|---|---|---|
| Plan count, plan names, and gate values | Unknown | Finance Lead under DEC-RACI-09 |
| Dimension adoption and price values | Unknown | Finance Lead under DEC-RACI-09 |
| Uplift basis and overdue tariff | Unknown | Finance Lead |
| Period length, fraction, and rounding rules per dimension | Unknown | Finance Lead |
| Trial stance, duration, and conversion trigger | Unknown | Finance Lead, sponsor approval |
| Discount authority and tax jurisdiction treatment | Unknown | Finance Lead, Legal Counsel consulted |
| Proration formula | Unknown | Finance Lead |

## 9. Traceability and status note

Writers trace plan ownership to DOM-AGG AGG-12 and Section 5, and to MOD-15 in the module inventory. Writers trace wave placement and entry criteria to PROD-STRAT Section 4. Writers trace plan change timing to BR-24. Writers trace charge calculation duties to PROC-12. Writers trace sample rate labels to frame 08 and frame 15 in the [frame annotations](../../design/mockups/frame-annotations.md). Writers trace approval rights to DEC-RACI-09. Writers mark this document Proposed. Test evidence for this document: zero. Product implementation evidence in the tracked repository: zero.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A17-commercial-billing-analyst | Initial Phase 14 draft COM-PRICE: plan model, dimension candidates with zero values, trial and tax stance Unknown, sponsor approval record needed | Pending A13, A12, and A0 review |
