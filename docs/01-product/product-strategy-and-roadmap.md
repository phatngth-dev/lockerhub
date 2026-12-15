---
id: PROD-STRAT
title: LockSys Product Strategy and Roadmap
status: draft
owner: A3-product-business-analyst
reviewers:
  - A17-commercial-billing-analyst
  - A4-requirements-engineer
source_baseline:
  repository_commit: "9a8e1828fbfc5ea36f1cbb7d43932b490d731dea"
  constitution: "ideals/ReSys.AnyLock/bmad-output/project-context.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Product Strategy and Roadmap (PROD-STRAT)

Status: Proposed. The A3 product and business analyst owns this document. The A17 commercial and billing analyst and the A4 requirements engineer review this document. This document records strategy choices for sponsor decision. This document approves nothing and claims no implementation. The tracked repository holds zero product implementation evidence at the baseline commit. Writers mark design claims Proposed and implementation claims Unknown in this document.

## 1. Purpose and scope

This document gives sponsors, product owners, and delivery leads one strategy record for LockSys. Readers use this document to judge scope requests, sequence work, and test a build, buy, or partner proposal against a recorded choice. Readers find measurement definitions in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md). Readers find channel options in [product surface and channel scope](product-surface-and-channel-scope.md).

Scope in: strategy choices, release waves with entry and exit criteria, source targets with labels, and build, buy, or partner choices for payments, communications, and hardware. Scope out: dates as commitments, vendor selection, contract terms, and approval of any wave. Writers record approver names as Unknown until the sponsor records names in the canonical decision log.

## 2. Sources in words

Writers take phase order and module groupings from the delivery roadmap and release plan in the governing project folders. Writers take purpose, constraints, exclusions, and source targets from the [project charter](../05-projects/locksys/00-governance/project-charter.md). Writers take the 15 module names and identifiers MOD-01 to MOD-15 from the [module inventory](../_discovery/module-inventory.md). Writers take decision rights from the [decision rights and RACI](../00-governance/decision-rights-and-raci.md). Writers take open decision requests from the [decision log pointer](../00-governance/decision-log.md) and the [canonical decision log](../05-projects/locksys/00-governance/decision-log.md). Readers find full source paths and freeze details in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite contradictions C-06, C-07, C-12, and C-13 by ID in this document and preserve both positions for each contradiction in the contradiction log.

## 3. Strategy choices

### 3.1 Platform first, modules second

LockSys builds one multi-tenant platform and sells vertical capability on top of the platform. The platform team builds tenant isolation, facility hierarchy, assignment, and access control before a vertical team builds parcel, asset, evidence, or key workflows on top of the platform. The strategy prevents each vertical team from inventing a separate tenant model, a separate locker assignment rule, or a separate credential rule. Writers hold this choice as Proposed until the sponsor records approval in the canonical decision log.

### 3.2 Modular monolith with vertical slices

The delivery team builds LockSys as one deployable modular monolith. Each module owns a bounded capability set inside the monolith and exposes a narrow interface to sibling modules. The team keeps module boundaries testable and keeps deployment simple for the first release. The team splits a module into a separate service only on recorded evidence of a scaling, isolation, or release-cadence need. Writers record the modular monolith choice as a Proposed planning baseline from the charter stack and architecture rows. System architecture detail belongs in architecture documents. This strategy document sets the product consequence: a tenant buys modules in sequence and the platform team ships one system per wave.

### 3.3 Hardware-agnostic integration

LockSys integrates locker hardware through one platform integration layer. The platform team defines locker capability in platform terms: locker identity, door command, sensor reading, credential reader result, and telemetry event. The team writes one adapter per hardware family behind the integration layer. A new hardware family needs a new adapter and a compatibility record. A new hardware family needs no change to tenant, assignment, billing, or vertical workflow code. The charter names vendor lock-in as part of the problem. The hardware-agnostic choice answers the lock-in problem at the integration seam. The IoT and hardware architect approves each compatibility claim per exact model, document, and firmware version under DEC-RACI-07 in the decision rights matrix.

### 3.4 Vertical sequencing: foundation, MVP verticals, enterprise, monetization

Writers sequence delivery in four waves. The foundation wave builds the platform core. The MVP verticals wave proves business value in four verticals. The enterprise wave adds rentals, billing, maintenance, and notifications. The monetization wave adds identity depth, integrations, and pricing plans. Section 4 lists modules and entry and exit criteria per wave. Section 5 records source targets. Writers mark the sequence Proposed. Writers commit to no calendar date in this document.

## 4. Release waves

Writers count 15 modules, MOD-01 to MOD-15. Writers group the modules into four waves by dependency. Foundation modules carry no dependency on a vertical module. MVP vertical modules depend on foundation modules. Enterprise modules depend on foundation modules and on MVP verticals for live locker traffic. Monetization modules depend on tenant records and on billing data.

| Wave | Modules | Strategy intent | Entry criteria | Exit criteria |
|---|---|---|---|---|
| Wave 1: Foundation | MOD-01 Tenants; MOD-02 Facilities; MOD-03 Assignment Engine; MOD-04 Access Credentials | Prove tenant isolation, facility hierarchy, assignment, and credential validation on one platform core | Sponsor records deployment mode under DEC-P00-03 and contradiction C-06; architect records runtime version under contradiction C-13; compliance owner records framework applicability assessments for regimes in scope | Team records source and migrations for tenant isolation; testers record tenant-isolation negative tests with results; testers record credential validation results with measured p95 values against the non-functional targets in the governing requirements set |
| Wave 2: MVP verticals | MOD-05 Parcels; MOD-06 IT Assets; MOD-07 Evidence; MOD-08 Keys | Prove recipient, operator, and custodian value in four verticals on the foundation core | Wave 1 exit evidence stands recorded; product owner records v1 channel set under DEC-P00-01 before Phase 05 channel comparison closes; each vertical carries named users, value, scope status, and key processes | Testers record acceptance results per story with a pass record per acceptance criterion; operations lead records readiness for deposit, pickup, custody, and return flows at pilot sites |
| Wave 3: Enterprise | MOD-09 Rentals; MOD-10 Billing; MOD-11 Maintenance; MOD-12 Notifications | Charge for use, run maintenance as a managed process, and notify actors on events that need action | Wave 2 exit evidence stands recorded; finance lead records pricing and billing rules under DEC-RACI-09; partner contracts for payment and notification providers stand as Unknown until a signed record exists | Testers record acceptance results per story; billing owner records payment processing evidence for payment stories; operations lead records work order flow evidence from request to closure |
| Wave 4: Monetization | MOD-13 Identity and Users; MOD-15 Pricing Plans; MOD-14 Integrations | Sell plans on shift from trial to paid use, deepen identity, and open controlled partner access through APIs | Wave 3 exit evidence stands recorded; finance lead records plan catalogue rules; security reviewer records identity and API access policy | Testers record acceptance results per story; testers record SSO checks and rate limiting checks where stories claim the behaviour |

Writers apply two standing entry gates to each wave. Gate E1: the accountable role records deployment mode, runtime version, and compliance applicability before a release candidate counts as releasable. Gate E2: the requirements engineer records story acceptance evidence for each story in wave scope. Writers apply two standing exit gates to each wave. Gate X1: testers record command, environment, and result for each test run in wave scope. Gate X2: the QA lead records human review of security-relevant changes and the release approver records release approval. Release approver identity stands Unknown at issue.

Writers state the canonical decision log as the record for each gate decision. A chat message and a draft document satisfy no gate in this table.

## 5. Source targets and dates

Sources state an MVP target of 6 months and a full platform target of 12 months. Writers label both figures source targets. Writers treat both figures as planning targets with no start date, no capacity record, and no schedule evidence. Writers commit to no date in this document.

The charter success measures table restates source targets for customers, monthly recurring revenue, devices connected, uptime, compliance audit pass rate, and deployment time at 3 months, 6 months, and 12 months. The charter preserves a second headline target set from its source context. Writers log the tension under contradiction C-12. Writers assign no target value in this document. Readers find counting units, windows, and source systems of record in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md). Writers report a target as a target only with the C-12 flag and a named source.

## 6. Build, buy, or partner choices

| Capability | Choice | Strategy rationale | Source position and status |
|---|---|---|---|
| Platform core: tenancy, facilities, assignment, access, and vertical workflows | Build in the modular monolith | The platform core carries the product differentiation and the tenant isolation promise. The team controls module boundaries and change pace. | Proposed planning baseline in the charter. Implementation Unknown. |
| Payments | Partner with a payment processor; build billing logic in MOD-09 and MOD-10 | The charter excludes a custom payment gateway. A processor carries card handling and settlement duties outside the platform team. Billing rules, invoices, and revenue reporting stay in LockSys. | Source module material names Stripe for MOD-10. Contract, pricing, and jurisdiction terms stand Unknown. PCI applicability stands Unknown until an assessment records data, roles, and jurisdiction. |
| Communications: email, SMS, and push notifications | Buy notification delivery from providers; build templates, triggers, and delivery records in MOD-12 | The charter excludes custom email and SMS providers. Providers carry deliverability at scale. LockSys owns trigger rules, template content, opt-out handling, and the delivery audit record. | Source module material names email and SMS providers for MOD-12. Provider selection and contract stand Unknown. |
| Locker hardware and device adapters | Partner with hardware vendors and integrators; build the integration layer and one adapter per hardware family | The charter excludes custom firmware. Vendors carry controller and reader manufacture. LockSys owns platform capability definitions, adapter contracts, and compatibility evidence per model and firmware version. | Compatibility authority sits with the IoT and hardware architect under DEC-RACI-07. Engaged vendor identity stands Unknown. No vendor claim passes without an exact model, document, and version citation. |
| Identity and sign-on | Build tenancy identity in MOD-13; partner for external identity federation where a tenant contract requires federation | Tenant isolation and role grants stay in the platform core. Federation lets a tenant keep corporate sign-on for staff users. | Proposed. SSO scope per wave stands in Section 4. Federation partner identity stands Unknown. |
| Infrastructure components: database, cache, broker, and observability tooling | Buy commodity components as managed or packaged services per the deployment decision; build configuration and operations runbooks | Commodity components carry no product differentiation. The team spends build effort on tenancy, assignment, and hardware integration. | Deployment mode stands Contradictory under C-06. Component selection follows the recorded deployment ADR. |

Writers treat a partner name in source module material as a planning signal. Writers treat a partner name as no contract, no procurement, and no approval. The commercial analyst records cost, tax, refund, and reconciliation duties in commercial documents. The finance lead approves pricing and billing rules under DEC-RACI-09.

## 7. Risks to strategy

Writers point each strategy risk at the governance risk register that owns the risk. Readers find program risks in the [risks register](../00-governance/risks-register.md) and project risks in the [project risk register](../05-projects/locksys/02-planning/risk-register.md). The A0 documentation architect owns the program register. The project register carries risk identifiers R-001 onward.

| Risk | Strategy effect | Register pointer | Mitigation owner |
|---|---|---|---|
| Channel scope splits across web and native surfaces before a recorded decision | Duplicate UX and requirements work; wave 2 scope loses a stable surface set | R-P00-02 in the program register; contradiction C-07; DEC-P00-01 | A3 product analyst prepares options; sponsor and product owner decide |
| Deployment mode stays contradictory between cloud-only and self-hosted positions | Wave architecture and operations work target opposite hosting models; rework follows | R-P00-03 in the program register; contradiction C-06; DEC-P00-03 | Enterprise architect drafts the ADR; executive sponsor decides |
| Runtime baseline passes end of support without a funded extension or a version move | Platform teams build on an unsupported runtime; security patching lacks a path | Contradiction C-13; DEC-P00-03 | System architect decides; enterprise architect drafts the ADR |
| No measured baseline exists for adoption, utilization, or billing accuracy | Sponsors judge wave value from target tables; C-12 tension passes and fails at once | R-P00-09 in the program register; contradiction C-12 | A3 product analyst owns measurement definitions; finance lead owns billing rules |
| Hardware compatibility claims rest on vendor statements without model evidence | Adapter work starts on a device family the platform cannot drive; pilot sites stall | DEC-RACI-07 in the decision rights matrix; hardware and vendor review forum | IoT and hardware architect approves per model and firmware version |
| Compliance regimes carry Unknown applicability for MVP | Teams design controls for the wrong regime set; audit evidence misses the required scope | R-P00-07 in the program register; framework applicability assessments | Privacy and compliance specialist prepares assessments; legal counsel approves applicability |

## 8. Decisions requested

Writers request three decisions from recorded owners. Each decision lands in the canonical decision log with a maker, a date, and a rationale.

1. Sponsor and product owner decide the v1 channel set under DEC-P00-01 before Phase 05 channel comparison closes. Readers find the option analysis in [product surface and channel scope](product-surface-and-channel-scope.md).
2. Executive sponsor decides deployment mode under DEC-P00-03 and contradiction C-06 before Wave 1 entry gate E1 passes.
3. System architect decides runtime version or funded support extension under contradiction C-13 before Wave 1 entry gate E1 passes.

## 9. Evidence and maintenance

Writers mark each strategy choice Proposed at issue on 2026-12-15. Writers move a choice to Approved only on a canonical decision log entry by the accountable role. The A3 analyst reviews this document at each wave gate. The A3 analyst records wave entry and exit evidence by pointer to test records, compatibility records, and decision log entries. Writers change wave order only on a recorded sponsor decision with a dependency rationale.

## 10. Traceability and status note

Writers trace wave order to the governing roadmap and release plan. Writers trace the 15 modules to MOD-01 to MOD-15 in the module inventory. Writers trace source targets to the charter success measures table and to contradiction C-12. Writers trace decision rights to DEC-RACI-01, DEC-RACI-02, DEC-RACI-03, DEC-RACI-07, and DEC-RACI-09 in the decision rights matrix. Approval record: none. Approver: Unknown. Date: 2026-12-15.
