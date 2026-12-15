---
id: COM-METER
title: LockSys Usage Metering and Billing Lifecycle (COM-METER)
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

# LockSys Usage Metering and Billing Lifecycle (COM-METER)

Owner: A17-commercial-billing-analyst. Reviewers: A13-privacy-compliance-specialist, A12-security-architect, and A0-documentation-architect. A13 carries the billing privacy review. A12 reviews the suspension safety question in Section 8. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers record zero timing value, zero grace value, and zero price value in this document.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 14 writers produce sibling commercial documents in the same run. Writers reference the sibling documents COM-PRICE and COM-PAY by identifier in words and link no sibling Phase 14 file from this document until the Phase 14 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A17-commercial-billing-analyst owns metering events, the subscription lifecycle, invoicing cycle duties, dunning behaviour, and usage dispute evidence in this document for Phase 14 activity 1. The Finance Lead holds billing rule approval under BR-24 and DEC-RACI-09. ACT-09 Finance Manager holds runtime billing duties under PROC-12. A billing state change completes zero physical step under the PROC-12 door safety split.

Scope in: rental and subscription metering events, the metering-start tension between PROC-06 and BR-24, subscription lifecycle states as a Proposed table, invoicing duties, dunning and suspension behaviour for non-payment, and invoice breakdown evidence. Scope out: plan gate values and price values (COM-PRICE, by identifier in words) and the provider boundary (COM-PAY, by identifier in words).

## 2. Sources in words

Writers take aggregate boundaries from [aggregates, entities, and value objects](../03-domain/aggregates-entities-value-objects.md) (DOM-AGG): AGG-06 RentalAgreement under MOD-09 and AGG-12 BillingAccount under MOD-10, with a metering handover event from AGG-06 to AGG-12. Writers take metering start and stop rules from BR-24 in the [business rules catalog](../02-business-analysis/business-rules-catalog.md). Writers take process steps from PROC-06, PROC-08, PROC-12, and PROC-13 in the [business process catalog](../02-business-analysis/business-process-catalog.md). Writers take wave placement from the [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) (PROD-STRAT) Section 4: MOD-10 Billing in Wave 3 and MOD-15 Pricing Plans in Wave 4. Writers take frame duties from frame 08 and frame 15 in the [frame annotations](../../design/mockups/frame-annotations.md).

## 3. Metering accounts stay separate

AGG-12 carries one billing account root per tenant subscription account. Subscription metering and rental usage metering hold separate record names and separate accounts under PROC-12 and DOM-AGG AGG-12. A rental metering record carries the tenant scope key, the agreement reference, and the metering period evidence. A subscription metering record carries the plan reference with version. A charge line traces to one metering record or to one plan record under the PROC-12 invariant.

## 4. Metering events

| Event | Trigger evidence | Meter effect (Proposed) | Aggregate and source |
|---|---|---|---|
| Rental metering start | Contested trigger. Section 5 restates both positions. | Opens the rental usage metering record. Charge treatment for the contested interval stays Unknown until the Finance Lead ruling lands. | AGG-06 metering session record; BR-24 against PROC-06 step 2 |
| Rental metering stop | Confirmed return or expiry release after inspection, with holder, compartment, and release reason recorded | Closes the metering record and passes charges to PROC-12 settlement | BR-08, BR-24; PROC-06 step 5; AGG-06 |
| Rental extension or renewal | Extension record or renewal record under the agreement term | Adds metered period to the open rental record. Renewal timing values stay Unknown under BR-24. | AGG-06 extension and renewal records |
| Day-use usage record | Day-use expiry with compartment release | Writes the usage record at release | BR-05; PROC-06 alternate path |
| Overdue charge line | Term end with contents remaining in the compartment | Raises an overdue line candidate. Grace value stays tenant configured with zero value in this document. Frame 08 shows an overdue line with an Assumption rate. | PROC-06 EX-08; frame 08 annotation |
| Parcel deposit transaction | Confirmed deposit on door closed plus occupancy | Records a custody event. Charge treatment applies only under an adopted transaction dimension in COM-PRICE. Adoption stays Unknown. | BR-07; PROC-04; AGG-05 |
| Parcel pickup transaction | Confirmed pickup on door closed plus empty occupancy | Records a custody completion event. Charge treatment applies only under an adopted transaction dimension in COM-PRICE. Adoption stays Unknown. | BR-07; PROC-05; AGG-05 |
| Usage threshold crossing | Metered consumption crosses a plan threshold | Raises a threshold alert to ACT-02 and ACT-09. Threshold value stays Unknown. | FR-059 duty in PROC-12 step 1 |
| Damage or dispute hold | Damage record at return inspection, or a disputed condition record | Blocks settlement for the affected item line until disposition by ACT-03, ACT-06, or ACT-07 by vertical | PROC-08 EX-10; PROC-12 alternate paths; AGG-12 |
| Metering gap | Device offline or power and network loss during a metered period | Flags the gap on the invoice record. ACT-09 records an adjustment decision before invoice issue. | PROC-12 exception paths |

Writers record one evidence rule for stop events: confirmed return and expiry release rest on hardware confirmation of door state and occupancy, or on an inspection record where the device report fails, per the PROC-06 door safety split. A sent command and a device acknowledgement complete zero metering stop under BR-19.

## 5. Metering-start tension: PROC-06 against BR-24

Writers record a tension between two source positions. Writers preserve both positions in full. Writers label the tension Contradictory at issue.

| Position | Statement in words | Source |
|---|---|---|
| Position A | Metering starts at the confirmed rental start. Metering stops at confirmed return or expiry release after inspection. | BR-24; BR-08 starts rental custody at confirmed access under an assignment |
| Position B | ACT-04 pays or binds the rental to an account. The platform starts usage metering and delivers or activates the access credential. Hardware confirmation on first use follows credential delivery. | PROC-06 steps 2 and 3 |

The contested interval spans payment bind to confirmed first access. Position A charges zero time in that interval. Position B starts the metering record at payment bind, before first-access confirmation. Frame 08 records the same tension in the annotation words: the tension flags charging until the Finance Lead rules. Frame 15 flags affected invoice lines with the tension marker.

| Ruling item | Owner role | Status |
|---|---|---|
| Charge treatment for the interval from payment bind to confirmed first access | Finance Lead, accountable under BR-24 and DEC-RACI-09 | Unknown; ruling needed before a build task relies on either position |
| Flag duty for affected invoice lines until the ruling lands | ACT-09 Finance Manager at runtime; A17 in this document | Proposed duty in Section 9 |

Writers state zero charge rule for the contested interval in this document. An implementer reads the interval as an open ruling item.

## 6. Subscription lifecycle states (Proposed)

Writers propose five subscription states in Table 1. Writers hold each state definition as Proposed. Writers record each duration, grace, and retry value as Unknown.

| State | Entry trigger (Proposed) | Platform behaviour in state (Proposed) | Exit trigger (Proposed) |
|---|---|---|---|
| trial | Tenant selects a plan in a trial posture | Metering records accrue under the trial gate values. COM-PRICE records the trial stance as Unknown with zero term value. | Conversion to active on a paid plan record, or lapse under a Finance Lead ruling. Conversion trigger value: Unknown. |
| active | Subscription activation with a payment method record where the model requires payment | Plan features enable with a confirmation notice. Renewal applies auto-renewal and reminders under FR-054 duties as recorded in PROC-12. | Failed payment moves the account to past_due. Cancellation request moves the account toward cancelled. |
| past_due | Failed payment or failed renewal | Notices go to ACT-02 and ACT-09. A grace period applies under tenant policy with zero duration value in this document. Settlement retries run under billing rules with retry count and schedule as Unknown. | Payment confirmation returns the account to active. Grace expiry with zero payment moves the account to suspended under Section 8. |
| suspended | Grace expiry on an unpaid account, or a recorded feature restriction under tenant billing policy | Feature restriction applies where tenant policy states a restriction. Section 8 holds the effect on live rentals as a safety question with status Unknown. | Payment confirmation or a recorded reinstatement returns the account to active. |
| cancelled | Cancellation request with confirmation recorded | Final settlement completes for live records under PROC-13 before feature restriction applies. Data retention follows the retention schedule with periods as Unknown. A reactivation option stands recorded under FR-053. | Reactivation under a recorded tenant decision, or offboarding completion under PROC-13. |

Writers record two distinctions for readers. First, a payment-pending rental assignment under PROC-06 holds zero subscription state: the rental holds a pending-payment state for a tenant configured window and then releases the compartment. Second, tenant suspension under AGG-01 holds zero subscription state: AGG-01 carries tenant status apart from the billing account lifecycle in Table 1. A designer maps tenant suspension effects onto billing states through a recorded rule with Finance Lead input.

## 7. Invoicing cycle duties

| Duty | Actor | Trigger and evidence | Source |
|---|---|---|---|
| Raise invoice generation at billing period close | Platform | Billing period close event on AGG-12 | BR-24 |
| Calculate recurring fee, usage overages, and proration | Platform | Plan record plus metering records for the period. Upgrade applies at once; downgrade applies at the next cycle. | PROC-12 step 2; BR-24 |
| Generate the monthly invoice with PDF download | Platform | Invoice record with period, plan reference with version, and charge lines | FR-056 duty in PROC-12 step 3 |
| Record tax figures on the invoice | Platform | Tax treatment per jurisdiction stays Unknown under COM-PRICE Section 6 | FR-056 duty; COM-PRICE by identifier |
| Settle payment on provider confirmation | Platform, with ACT-02 payment method upkeep | Provider confirmation under COM-PAY duties, by identifier in words. Request intent settles zero charge. | PROC-12 step 3; DOM-AGG AGG-12 |
| Issue the receipt per payment | Platform | Settlement record with provider payment reference | PROC-12 step 3 |
| Notify invoice, payment, failure, and renewal outcomes | Platform to ACT-02 and ACT-09; to ACT-04 for rental charges where the rental model charges the end user | Notice records under MOD-12 dispatch duties | PROC-12 notifications |
| Export revenue reports: MRR and ARR, revenue by tenant and plan, churn analysis | ACT-09 reviews; platform records report exports | Revenue report record with plan references | FR-060 duty in PROC-12 step 5 |

Writers record the period close day as Unknown. Writers record manual invoice generation on request as a PROC-12 trigger with the requesting actor as Unknown pending a Finance Lead ruling.

## 8. Dunning and suspension for non-payment

Writers propose three dunning duties in Table 2. Writers record each value as Unknown.

| Duty ID | Duty (Proposed) | Actor | Value status |
|---|---|---|---|
| DUN-01 | Send a failed-payment notice to ACT-02 and ACT-09 with the failed invoice reference and the grace terms under tenant policy | Platform under MOD-12 dispatch | Notice timing value: Unknown |
| DUN-02 | Retry settlement under billing rules, with each retry recorded against the original invoice reference | Platform under AGG-12 | Retry count and schedule: Unknown; provider duties sit in COM-PAY by identifier |
| DUN-03 | Apply feature restriction after grace expiry where tenant billing policy states a restriction | Platform with ACT-09 oversight | Restriction scope per feature: Unknown |

**Safety question (status Unknown).** Writers flag the effect of feature restriction and suspension on a live rental for A12-security-architect and A13-privacy-compliance-specialist review. A restriction that denies credential validation during a live rental affects holder retrieval of contents, and affects evidence custody under AGG-09 for compartments in evidence use. Writers state zero door denial rule for a live rental in this document. Writers state zero retrieval guarantee rule in this document. A ruling record with Finance Lead billing ownership and A12 safety review and A13 privacy review decides the restriction effect on live rentals, on new assignments, and on holder retrieval paths before a build task relies on a suspension behaviour. PROC-12 records one ordering duty for cancellation: the platform completes settlement for live records under PROC-13 rules before feature restriction applies. Writers hold the same ordering question open for a past_due suspension.

## 9. Usage dispute evidence and invoice breakdown

Frame 15 shows an invoice list with issued, paid, and credit-note states and a detail panel with breakdown rows. Frame 08 shows base, uplift, and overdue lines with Assumption rates. Writers take seven evidence duties from those frames and from PROC-12.

| Duty ID | Evidence duty (Proposed) | Source |
|---|---|---|
| DSP-01 | Each invoice line traces to a metering record or a plan record, with the plan reference and version beside the line | PROC-12 invariant; DOM-AGG AGG-12 |
| DSP-02 | Each usage line shows the dimension, the quantity, and the metering period start and stop evidence type | Frame 15 breakdown rows; BR-24 start and stop rules |
| DSP-03 | Each line inside the metering-start contested interval carries the tension flag from Section 5 until the Finance Lead ruling lands | Frame 08 and frame 15 annotations |
| DSP-04 | A metering gap flag stands on the invoice record, with the ACT-09 adjustment decision recorded before issue | PROC-12 exception paths |
| DSP-05 | A damage or dispute hold blocks settlement for the affected line and preserves both condition records for disposition | PROC-08 EX-10; PROC-12 alternate paths |
| DSP-06 | A correction issues as a new invoice record referencing the original. The original invoice stays preserved in audit history. | PROC-12 compensating actions |
| DSP-07 | A credit or refund record references the original invoice and carries an ACT-09 approval record | PROC-12 step 2 and invariant; DOM-AGG AGG-12 |

Writers record retention periods for metering records, invoice records, and credit records as Unknown under the A13 retention schedule duties in BR-21. Writers record dispute intake channels and response times as Unknown pending the Phase 14 support documents in the same phase.

## 10. Open values and decisions

| Item | Status | Owner role |
|---|---|---|
| Metering-start ruling for the contested interval | Contradictory positions; ruling Unknown | Finance Lead |
| Grace duration, dunning notice timing, and retry values | Unknown, tenant policy | Finance Lead |
| Restriction effect on live rentals and retrieval paths | Unknown; safety question for A12 and A13 review | Finance Lead with A12 and A13 |
| Billing period close day and period length | Unknown | Finance Lead |
| Trial duration and conversion trigger | Unknown | Finance Lead, sponsor approval under COM-PRICE Section 7 |
| Retention periods for billing records | Unknown | A13-privacy-compliance-specialist |

## 11. Traceability and status note

Writers trace metering boundaries to DOM-AGG AGG-06 and AGG-12 and to BR-24 and BR-08. Writers trace process steps to PROC-06, PROC-08, PROC-12, and PROC-13. Writers trace wave placement to PROD-STRAT Section 4. Writers trace breakdown and flag duties to frame 08 and frame 15 in the [frame annotations](../../design/mockups/frame-annotations.md). Writers trace approval rights to BR-24 owner Finance Lead and DEC-RACI-09. Writers mark this document Proposed. Test evidence for this document: zero. Product implementation evidence in the tracked repository: zero.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A17-commercial-billing-analyst | Initial Phase 14 draft COM-METER: metering events, PROC-06 against BR-24 tension, five-state lifecycle proposal, invoicing duties, dunning safety question, dispute evidence duties | Pending A13, A12, and A0 review |
