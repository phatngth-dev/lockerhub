---
id: COM-PAY
title: LockSys Payment Provider Boundary (COM-PAY)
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

# LockSys Payment Provider Boundary (COM-PAY)

Owner: A17-commercial-billing-analyst. Reviewers: A13-privacy-compliance-specialist, A12-security-architect, and A0-documentation-architect. A13 carries the billing privacy review, including CTRL-22, CTRL-23, and CTRL-29 duties. A12 carries the PCI scope assessment duty. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero contract for each provider in this document. Writers claim zero PCI scope outcome in this document.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 14 writers produce sibling commercial documents in the same run. Writers reference the sibling documents COM-PRICE and COM-METER by identifier in words and link no sibling Phase 14 file from this document until the Phase 14 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A17-commercial-billing-analyst owns the commercial boundary with the payment provider in this document for Phase 14 activity 1. A11-messaging-integration-architect owns the adapter mechanics in [external integrations](../08-interfaces/external-integrations.md) (API-EXT). A12-security-architect owns the PCI scope assessment record. A13-privacy-compliance-specialist owns the data flow review and the vendor review cadence for the provider.

Scope in: the provider boundary duties for MOD-10 Billing, the PCI scope note, webhook duties by pointer to API-WEBHOOK, refund and chargeback duties at Unknown status, provider failure behaviour by pointer to API-EXT, and contract evidence needed. Scope out: webhook envelope detail, retry schedules, and timeout values (API-WEBHOOK and API-EXT own each value), and charge calculation duties (COM-METER, by identifier in words).

## 2. Sources in words

Writers take the adapter row INT-01, the inbound webhook row INT-07, the payment scope note, failure behaviour, and contract evidence rows from API-EXT. Writers take settlement and notification confirmation duties from PROC-12 in the [business process catalog](../02-business-analysis/business-process-catalog.md), and account records from AGG-12 in [aggregates, entities, and value objects](../03-domain/aggregates-entities-value-objects.md) (DOM-AGG). Writers take the partner payments choice and the named-provider signal from the [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) (PROD-STRAT) Section 6. Writers take privacy control rows CTRL-17, CTRL-18, CTRL-22, CTRL-23, and CTRL-29 from the [control and evidence matrix](../13-privacy-compliance/control-and-evidence-matrix.md) (CTRL-MATRIX). Writers take engagement row CONS-11 for the payment provider from the [consultant and vendor engagement plan](../00-governance/consultant-and-vendor-engagement-plan.md).

## 3. Provider boundary (Proposed)

Writers name Stripe as a named-only candidate for the MOD-10 payment adapter. A name in this document carries zero capability claim, zero coverage claim, zero pricing claim, and zero contract claim. Writers record the gateway account form as Unknown. Writers record the API version pin as Unknown. Writers record provider selection as a decision with zero ruling at issue.

| Boundary item | LockSys duty (Proposed) | Provider side (contract governs) | Status |
|---|---|---|---|
| Card data handling | LockSys never handles raw card data by design. AGG-12 stores a provider payment reference. Logs, audit records, and error responses hold zero card data. | Raw card data sits with the provider under contract terms. | Proposed design position; hosted page against embedded element choice Unknown |
| Payment method capture | The platform hands payment method input to the provider flow and stores the resulting reference on the billing account. | Provider validates the instrument and returns a reference. | Proposed; form factor Unknown |
| Settlement completion | Settlement completes on provider confirmation. A payment request intent settles zero charge. | Provider confirms settlement through the inbound webhook path. | Proposed; webhook values Unknown |
| Billing logic ownership | MOD-10 holds invoices, credits, revenue reports, and metering settlement records inside LockSys. | Provider holds payment processing and settlement facts. | Proposed per PROD-STRAT Section 6 |
| Response hygiene | The platform returns zero payment card data and zero credential material in response bodies. | Provider contract values govern each response field. | Proposed; field list Unknown |

### 3.1 PCI scope note (A13 review)

Writers hold the PCI scope outcome as Unknown. Use of a payment provider alters the scope assessment inputs. Use of a provider determines zero scope outcome in this document. API-EXT Section 2.1 states the assessment rule in words: a recorded scope assessment under A12 decides the remaining duty set per deployment type, each card data flow path, and the hosted page against embedded element choice.

CTRL-23 in CTRL-MATRIX bars each framework applicability claim at issue: writers hold framework applicability as Unknown until A13 records an assessment per framework covering data, roles, jurisdiction, and evidence. Writers claim zero PCI DSS applicability from CTRL-MATRIX and from this document.

| Assessment field | Record needed | Status |
|---|---|---|
| Assessor role and assessment identifier | Recorded scope assessment under A12, with A13 review | Unknown at issue |
| Card data flow diagram version | Version reference beside the assessment identifier | Unknown at issue |
| Deployment type and form factor per flow path | Hosted page against embedded element choice per path | Unknown at issue |
| Remaining duty set after the assessment | Duty list flowing into MOD-10 build criteria | Unknown until the assessment lands |

## 4. Webhook duties (pointer to API-WEBHOOK)

Writers state webhook duties in summary here. Envelope fields, delivery guarantees, replay order, and dead-letter handling sit in [webhook contracts](../08-interfaces/webhook-contracts.md) (API-WEBHOOK). Adapter failure behaviour sits in API-EXT Sections 3 and 4. This document claims zero envelope detail and zero retry value.

| Duty | Summary (Proposed) | Owning document |
|---|---|---|
| Inbound verification | The platform verifies a provider event per provider scheme before parsing. An unverified event rejects with zero state change. | API-WEBHOOK; API-EXT INT-07 |
| Duplicate handling | The platform deduplicates on the provider event identifier before each side effect. A duplicate payment callback records one settlement. | API-WEBHOOK; PROC-12 |
| Outbound invoice events | The platform delivers `invoice.paid` in the version 1 event set with signature verification at the consumer and deduplication on the event identifier. | API-WEBHOOK; API-EXT INT-06 |
| Replay on recovery | The platform reconciles billing state on provider recovery through replay deduplication. | API-EXT INT-01 and INT-07 rows |

Writers record each scheme value as Unknown: the per-provider signature scheme, the replay window, the retry schedule, and the rate limit values.

## 5. Refund and chargeback duties

Writers record refund duties in part and chargeback duties as Unknown. Writers state zero refund timeline, zero fee value, and zero chargeback evidence rule in this document.

| Item | Position at issue | Status |
|---|---|---|
| Credit and refund records | AGG-12 carries a credit or refund record with an approval record. PROC-12 conserves each credit and refund under an ACT-09 approval record, with the credit referencing the original invoice. | Proposed duty; approval record form Unknown |
| Corrected invoice handling | A correction issues as a new record. The original invoice stays preserved in audit history. | Proposed per PROC-12 compensating actions |
| Credit note state | Frame 15 shows a credit-note invoice state. Issue authority sits with ACT-09 under the PROC-12 approval duty. | Proposed; frame signal |
| Chargeback intake path | Notification path, event class, and intake owner stay Unknown pending provider contract terms and the webhook scheme record. | Unknown |
| Chargeback evidence pack and response duty | Evidence classes, response timeline, and representment authority stay Unknown. | Unknown |
| Refund instrument and reversal rules | Return-to-instrument rule, partial refund treatment, fee treatment, and tax adjustment on refund stay Unknown. Tax adjustment follows the jurisdiction ruling in COM-PRICE Section 6. | Unknown |
| Refund and chargeback fees | Fee values and fee bearer stay Unknown pending contract terms. | Unknown |

Writers record one authority distinction for readers. ACT-09 approves an individual credit or refund record at runtime under PROC-12. The Finance Lead approves pricing and billing rules as a delivery decision under DEC-RACI-09. A runtime approval grants zero delivery approval right, and a delivery approval grants zero runtime authority, per the decision rights principles.

## 6. Provider failure behaviour (pointer to API-EXT)

Writers summarise failure behaviour here and point to API-EXT Section 3 for the owning rows.

| Integration | Behaviour summary (Proposed) | Owning rows |
|---|---|---|
| Payment adapter INT-01 | An outage holds payment attempts in a pending state with zero settlement recorded. Invoice reads, rental reads, and door operations continue from recorded state under a degrade-to-readonly pattern with pending hold. | API-EXT Section 3, INT-01 row |
| Inbound webhooks INT-07 | Unverified events reject with zero state change under a fail-closed pattern for settlement operations. A provider outage delays settlement events, and the platform reconciles billing state on recovery. | API-EXT Section 3, INT-07 row |

Writers record each timeout value, retry count, breaker threshold, and shed limit as Unknown in API-EXT. Writers record zero door actuation, zero custody record, and zero assignment decision waiting on a provider call in the synchronous path, per the API-EXT dependency invariant.

## 7. Contract evidence needed

Writers hold contract evidence status as Unknown for each row in Table 1. Adapter build work waits on evidence closure for the INT-01 row per API-EXT Section 4. A17 records commercial terms. A13 reviews the data processing agreement and legal clearance items. A12 owns the scope assessment record.

| Evidence item | Why the item is needed | Owner role | Status |
|---|---|---|---|
| Signed terms and data handling terms, including a data processing agreement (DPA) where counsel records applicability | Contract basis for processing, retention, and support duties | A17 with A13 review | Unknown |
| Standard contractual clauses (SCCs) where Legal Counsel records applicability for each transfer | Transfer mechanism record per jurisdiction and data class | A13 with Legal Counsel | Unknown; applicability Unknown |
| Subprocessor list with change-notice terms | Vendor review duties under CTRL-29 and engagement questions under CONS-11 | A13 | Unknown |
| PCI scope assessment record with card data flow diagram version | Section 3.1 duty set for MOD-10 build criteria | A12, A13 review | Unknown |
| Pinned API version with changelog watch duty | Adapter stability and upgrade handling | A11 with A17 | Unknown |
| Webhook signature scheme with test events and a per-provider event catalogue | Section 4 intake duties | A11 with A12 | Unknown |
| Sandbox environment with test payment instruments | Settlement, refund, and duplicate-callback test evidence | A11 with A17 | Unknown |
| Retry, rate limit, and timeout values from provider documentation | API-EXT Section 3 behaviour values | A11 | Unknown |
| Refund, chargeback, settlement, and fee terms | Section 5 duties | A17, Finance Lead consulted | Unknown |
| Status page, support terms, sending region, and provider log retention | CTRL-29 review fields per provider | A13 with A17 | Unknown |
| Data flow review record naming data classes, recipients, and purpose | CTRL-22 gate before integration work starts. Naming a provider counts as zero approval of a data flow. | A13 | Unknown |

## 8. Privacy review notes (A13)

| Control | Duty for the payment flow | Status |
|---|---|---|
| CTRL-17 | Payment references sit in the platform. Raw card data sits with the provider. Each surface collects personal data inside the surface minimization rule. | Gap in CTRL-MATRIX; design target in this document |
| CTRL-18 | Zero card data, zero secret value, and zero credential value reach logs, audit records, error responses, or dry-run previews. | Gap in CTRL-MATRIX |
| CTRL-22 | A data flow review per provider precedes integration work and names data classes, recipients, purpose, and template content. | Gap in CTRL-MATRIX; record Unknown |
| CTRL-23 | Zero framework applicability claim holds until an A13 assessment per framework lands. | Gap in CTRL-MATRIX |
| CTRL-29 | A recorded review cadence covers contract terms, data processing terms, the subprocessor list, sending region, and log retention per provider. | Gap in CTRL-MATRIX; cadence value Unknown |

Writers record personal data classes flowing to the provider as Unknown pending the CTRL-22 data flow review. Writers name zero confirmed data class to the provider in this document. A13 closes each class with the review record, and A17 carries each open term into the contract evidence table in Section 7.

## 9. Open decisions

| # | Decision | Owner role | Effect at issue |
|---|---|---|---|
| 1 | Provider selection beyond a named candidate, with account form and API version pin | Finance Lead with A17 and A11 | Table in Section 3 stays Proposed |
| 2 | PCI scope assessment per deployment type and card data flow path | A12, A13 review | Section 3.1 duty set stays Unknown |
| 3 | Data flow review record and DPA plus SCA applicability per transfer | A13 with Legal Counsel | Section 7 evidence rows stay Unknown |
| 4 | Webhook signature scheme, event catalogue, replay window, and retry values | A11 with A12 | Section 4 values stay Unknown |
| 5 | Refund and chargeback terms, evidence duties, and fees | A17 with Finance Lead | Section 5 duties stay Unknown |

## 10. Traceability and status note

Writers trace INT-01 and INT-07 rows, the payment scope note, failure behaviour, and contract evidence duties to API-EXT. Writers trace webhook envelope and delivery duties to API-WEBHOOK. Writers trace settlement completion and duplicate callback duties to PROC-12, and account records to DOM-AGG AGG-12. Writers trace privacy rows to CTRL-MATRIX CTRL-17, CTRL-18, CTRL-22, CTRL-23, and CTRL-29, and engagement row CONS-11 to the consultant and vendor engagement plan. Writers mark this document Proposed. Test evidence for this document: zero. Product implementation evidence in the tracked repository: zero. Contract evidence for zero provider: zero records at issue.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A17-commercial-billing-analyst | Initial Phase 14 draft COM-PAY: provider boundary, PCI scope note Unknown, webhook and failure pointers, refund and chargeback Unknown, contract evidence list | Pending A13, A12, and A0 review |
