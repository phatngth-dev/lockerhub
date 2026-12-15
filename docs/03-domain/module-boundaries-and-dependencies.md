---
id: DOM-BOUND
title: LockSys Module Boundaries and Dependencies
status: draft
owner: A6-domain-module-architect
reviewers:
  - A9-data-multitenancy-architect
  - A5-enterprise-system-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "67ea03cad0470cc5960532d146cb6bdb1dfede23"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Module Boundaries and Dependencies (DOM-BOUND)

Owner: A6-domain-module-architect. Reviewers: A9-data-multitenancy-architect, A5-enterprise-system-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers record every boundary and ruling here as Proposed. Approval record: none. Approver: Unknown.

Readers use this document to settle module ownership before requirements work traces a capability to a module. Readers open the [module inventory](../_discovery/module-inventory.md) for MOD-01 to MOD-15 identities, the [dependency map](../_discovery/dependency-map.md) for source-cited edges, the [business capability catalog](../01-product/business-capabilities.md) for CAP-01 to CAP-18, and the [vertical catalog](../01-product/vertical-catalog.md) for VERT-01 to VERT-14. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Module design records live under [modules](../05-projects/locksys/modules/).

## Reading rules

Writers write each edge in depends-on form: "consumer depends on provider". The architecture source draws arrows from provider to consumer. Writers normalize direction before they record an edge, and writers cite both source positions where sources disagree (Section 3).

Writers apply four boundary rules to every card in Section 2.

1. A module owns the state named in its Owns cell. A consuming module reads that state through an exposed interface, a query, or a domain event. A consuming module holds no direct write access to provider tables. The A9 reviewer confirms the data store enforcement path in a later phase. Enforcement mechanism: Unknown.
2. A module exposes commands, queries, and events. A module consumes provider interfaces and events. The Exposes and Consumes cells name the contract surface at capability strength. Field-level contracts arrive in requirements work.
3. Cross-cutting edges bind every module: each module depends on MOD-01 Tenants for tenant context and row isolation, and each request handler depends on MOD-13 Identity and Users for authentication and tenant resolution before the handler runs. Writers state the two cross-cutting edges once here and omit them from repeat in each card.
4. Forbidden dependencies name a write or ownership usurpation, a direct table reach across a boundary, or a cycle through a provider the consumer already calls. A forbidden entry bars the reach. A consumer that needs the forbidden fact consumes an event or a query from the provider instead.

Writers mark implementation Unknown for every module. The tracked repository holds zero product implementation evidence. Documentation proves documentation only.

## 1. Dependency matrix (reconciled)

Writers record each module against its documented providers after the rulings in Section 3. Status Proposed for every edge. Implementation Unknown for every edge.

| Consumer | Depends on (providers) | Source basis in words |
|---|---|---|
| MOD-01 Tenants | No module. Foundation module. | Epic source Appendix A; component row in the system architecture description |
| MOD-02 Facilities | MOD-01 | Epic source; architecture source arrow Tenants to Facilities |
| MOD-03 Assignment Engine | MOD-02; MOD-04 (Ruling A) | Epic source lists Facilities and Access; architecture source draws Facilities to Assignment and draws no Access edge |
| MOD-04 Access Credentials | MOD-01 | Epic source; architecture source arrow Tenants to Access Credentials |
| MOD-05 Parcels | MOD-02, MOD-03 | Epic source; component row names assignment and access modules for Parcels |
| MOD-06 IT Assets | MOD-02, MOD-04 | Epic source; component row adds telemetry and integrations |
| MOD-07 Evidence | MOD-02, MOD-04 | Epic source; component row |
| MOD-08 Keys | MOD-02, MOD-04 | Epic source; component row adds telemetry |
| MOD-09 Rentals | MOD-02, MOD-10 | Epic source; architecture source arrow Rentals to Billing; rental flow in the system architecture description |
| MOD-10 Billing | MOD-01; MOD-15 pricing facts (Ruling C) | Epic source lists Tenants; architecture source arrow Billing to Pricing states the reverse direction, settled in Ruling C |
| MOD-11 Maintenance | MOD-02; MOD-06 asset facts (Ruling E) | Epic source; architecture source arrow Facilities to Maintenance |
| MOD-12 Notifications | MOD-01; domain events from MOD-05, MOD-06, MOD-07, MOD-08, MOD-09 | Epic source; architecture source arrows from each domain module to Notifications |
| MOD-13 Identity and Users | MOD-01 | Epic source; architecture source arrow Tenants to Identity |
| MOD-14 Integrations | MOD-01 identity facts; registered endpoint facts per Ruling D (Ruling B) | Epic source lists Tenants; architecture source draws IT Assets and Evidence toward Integrations. Ruling B settles the reading |
| MOD-15 Pricing Plans | MOD-01; no dependency on MOD-10 (Ruling C) | Epic source lists Tenants for the pricing row; architecture source arrow Billing to Pricing states the reverse direction, settled in Ruling C |

Writers record the event edges from MOD-05, MOD-06, MOD-07, MOD-08, and MOD-09 to MOD-12 Notifications as publish edges. The publishing module owns the domain fact. MOD-12 owns delivery rendering and dispatch. Ruling D extends the same split to webhooks.

## 2. Boundary cards MOD-01 to MOD-15

Writers state each card with four cells: Owns, Exposes, Consumes, Forbidden. Capability references CAP-01 to CAP-18 trace to the [business capability catalog](../01-product/business-capabilities.md).

### MOD-01 Tenants

- Owns: tenant records, tenant slug, tenant scope and suspension state, tenant branding and feature flags, tenant export and deletion record (CAP-01).
- Exposes: tenant context and tenant resolution facts; tenant lifecycle commands (create, suspend, export, delete); tenant-scoped isolation keys for every consumer.
- Consumes: no module. Platform data store services supply persistence and row isolation. Mechanism detail: Unknown, held by the A9 reviewer.
- Forbidden: reading or writing any domain module state (parcels, assets, evidence, keys, rentals, billing). MOD-01 supplies tenancy facts. Domain modules own domain facts.

### MOD-02 Facilities

- Owns: site, zone, locker bank, and compartment hierarchy; device and controller registration records; occupancy and device telemetry records; compartment readiness state (CAP-02).
- Exposes: compartment pool queries (size class, zone, readiness, charging capability); occupancy and telemetry events; device health facts for MOD-11.
- Consumes: MOD-01 tenancy facts; hardware controllers through the telemetry feed. Controller protocol and model capability: Unknown per model.
- Forbidden: assigning a compartment to an item or a stay (MOD-03 owns assignment); holding custody state for parcels, assets, evidence, or keys (MOD-05 to MOD-08 own custody); issuing access credentials (MOD-04 owns credentials).

### MOD-03 Assignment Engine

- Owns: assignment decisions and assignment records per item or stay; reservation records ahead of arrival; override record with reason (CAP-03, CAP-04).
- Exposes: assignment commands (assign, reserve, release, override); assignment events for MOD-05 to MOD-09; eligible compartment lists per constraints.
- Consumes: MOD-02 compartment pool and readiness facts; MOD-04 credential facts for holder eligibility (Ruling A).
- Forbidden: writing occupancy state in MOD-02; recording deposit, custody, checkout, or pickup completion (MOD-05 to MOD-09 own those facts); issuing or revoking credentials (MOD-04 owns credential state).

### MOD-04 Access Credentials

- Owns: physical access credentials per holder and compartment scope (PIN, QR, RFID, biometric methods); credential issue, lockout, and revocation state; guest pass scope and window (CAP-05).
- Exposes: credential validation commands; credential lifecycle events (issue, lockout, revoke); door-open authorization facts for the device path.
- Consumes: MOD-01 tenancy facts; MOD-13 sign-in identity facts for holder linkage; MOD-02 device and reader facts.
- Forbidden: holding compartment assignment state (MOD-03 owns assignment); recording custody completion on credential presentation alone; holding platform sign-in identity or role grants (MOD-13 owns sign-in identity, CAP-15).

### MOD-05 Parcels

- Owns: parcel records per deposit; deposit, pickup, overdue, and return-to-sender lifecycle state; damage claim record (CAP-06).
- Exposes: parcel deposit and pickup commands; parcel lifecycle events to MOD-12 and MOD-14; recipient pickup facts.
- Consumes: MOD-02 compartment facts; MOD-03 assignment and reservation facts; MOD-04 credential validation; MOD-12 delivery for recipient notices.
- Forbidden: defining compartment eligibility rules (MOD-03 owns assignment); owning recipient sign-in identity (MOD-13 owns identity); owning webhook endpoint registration (MOD-14 owns registration per Ruling D).

### MOD-06 IT Assets

- Owns: asset registry records (type, serial, ownership, per-asset status); checkout and check-in custody records; charging state per asset; asset maintenance attributes such as service interval flags and asset lock state during service (CAP-07, Ruling E).
- Exposes: asset checkout and return commands; custody events to MOD-12 and MOD-14; asset status queries for MOD-11 work orders.
- Consumes: MOD-02 compartment and charging facility facts; MOD-04 credential facts; MOD-11 work order completion facts (Ruling E); MOD-14 connector sync facts for MDM and CMDB sources.
- Forbidden: owning work order scheduling and execution (MOD-11 owns work orders per Ruling E); holding sign-in identity (MOD-13 owns identity); registering external endpoints (MOD-14 owns registration per Ruling D).

### MOD-07 Evidence

- Owns: held item records per registration; custody chain records with timestamp, custodian, and signature facts; retention and legal hold state per held item (CAP-08, CAP-17).
- Exposes: custody registration and handover commands; custody export facts for audit review; retention and hold events.
- Consumes: MOD-02 compartment facts; MOD-03 assignment facts; MOD-04 credential and clearance facts; MOD-12 delivery for custody notices.
- Forbidden: altering a sealed custody record after write (custody records stay append-only per the evidence design record); owning platform audit export for other modules (MOD-13 owns CAP-18 export per the capability catalog, with A5 confirmation pending); holding compartment pool state (MOD-02 owns the pool).

### MOD-08 Keys

- Owns: key registry records (tag, type, slot or hook location); key checkout, return, and hold state; key location history (CAP-09).
- Exposes: key checkout and return commands; key availability queries; key movement events.
- Consumes: MOD-02 cabinet and reader facts; MOD-03 assignment facts; MOD-04 credential facts for holder authorization and schedule windows.
- Forbidden: rekeying or key cutting services (out of scope per the vertical catalog); owning employee sign-in identity (MOD-13 owns identity); holding locker compartment assignment for parcels or rentals (MOD-03 owns assignment).

### MOD-09 Rentals

- Owns: rental terms per stay; subscription lifecycle per tenant account (activation, renewal, upgrade, downgrade, cancellation); rental usage counters as consumed facts (CAP-10).
- Exposes: rental booking and release commands; rental lifecycle events; usage facts for MOD-10 metering.
- Consumes: MOD-02 compartment facts; MOD-03 reservation and assignment facts; MOD-15 plan definitions and prices (Ruling C); MOD-10 charge and payment facts.
- Forbidden: defining plan prices and plan feature sets (MOD-15 owns plan definitions per Ruling C); invoicing and collecting payment (MOD-10 owns charges per Ruling C); holding parcel custody state (MOD-05 owns parcels).

### MOD-10 Billing

- Owns: invoices, charges, credits, refunds, receipts, and payment retry state; metering application per price from MOD-15; revenue reporting facts (CAP-12).
- Exposes: invoicing and payment commands; charge events for MOD-09; payment status queries.
- Consumes: MOD-01 tenancy facts; MOD-15 plan definitions, prices, and discount rules (Ruling C); MOD-09 usage facts; payment provider facts. Provider contract evidence: Unknown.
- Forbidden: defining plans, prices, discounts, or templates (MOD-15 owns definitions per Ruling C); holding rental term state (MOD-09 owns terms); holding tender credentials or card data outside the payment provider scope stated in the billing design record.

### MOD-11 Maintenance

- Owns: work orders for lockers, devices, and assets, covering fault-driven and preventive work; work order priority, assignment, schedule, parts, and completion state (CAP-14, Ruling E).
- Exposes: work order commands (raise, assign, schedule, complete); maintenance completion events for MOD-02 and MOD-06; preventive schedule facts per asset class.
- Consumes: MOD-02 facility and device health facts; MOD-06 asset registry and maintenance attribute facts (Ruling E).
- Forbidden: holding asset registry state or asset custody state (MOD-06 owns assets); holding compartment readiness state (MOD-02 owns readiness; MOD-11 reports completion facts, MOD-02 applies readiness).

### MOD-12 Notifications

- Owns: notification templates and per-tenant channel settings; send runs, delivery state, retry state, and read state; webhook dispatch runs per Ruling D (CAP-13).
- Exposes: notification dispatch commands from domain events; delivery status queries; subscription and preference facts.
- Consumes: MOD-01 tenancy facts; domain events from MOD-05, MOD-06, MOD-07, MOD-08, and MOD-09; MOD-14 endpoint registration facts and signing material per Ruling D; provider delivery facts. Provider contract evidence: Unknown.
- Forbidden: registering webhook endpoints, API keys, or partner connectors (MOD-14 owns registration per Ruling D); holding domain lifecycle state for any item class; rendering a domain fact the publishing module omitted.

### MOD-13 Identity and Users

- Owns: user records, sign-in authentication, roles and permissions, federation settings; access trail and audit export facts (CAP-15, CAP-18).
- Exposes: authentication and authorization facts to every handler; role grant commands; audit trail queries and exports.
- Consumes: MOD-01 tenancy facts for tenant-scoped membership.
- Forbidden: issuing compartment access credentials (MOD-04 owns physical credentials, CAP-05); holding custody records (MOD-07 owns custody chains); writing domain state on behalf of a domain module.

### MOD-14 Integrations

- Owns: endpoint registrations (webhook subscriptions, event filters, signing secrets, retry policy per endpoint); API key records; partner connector configuration and health facts (CAP-16, Rulings B and D).
- Exposes: registration commands; signed outbound delivery handoff facts to MOD-12 per Ruling D; connector sync facts; integration health events.
- Consumes: MOD-01 tenant and identity facts; domain events published by MOD-05 to MOD-09 through MOD-12 dispatch; external partner systems. External contract evidence: Unknown.
- Forbidden: holding domain state for parcels, assets, evidence, keys, rentals, billing, or pricing; holding custody chains; deciding lifecycle transitions. MOD-14 operates as an anti-corruption layer per Ruling B: MOD-14 reads identity and domain facts, translates them at the connector edge, and owns no domain state.

### MOD-15 Pricing Plans

- Owns: plan definitions, feature mapping per plan, pricing models (flat, usage-based, tiered, hybrid), discounts, templates, and price facts per compartment class or subscription (CAP-11, Ruling C).
- Exposes: plan and price queries; pricing facts for MOD-09 terms and MOD-10 charges; plan lifecycle events.
- Consumes: MOD-01 tenancy facts.
- Forbidden: metering usage, issuing invoices, or collecting payment (MOD-10 owns charges per Ruling C); holding rental subscription lifecycle state (MOD-09 owns subscriptions); registering partner endpoints (MOD-14 owns registration).

## 3. Coordinator rulings on conflicted edges

Writers record both source positions per ruling. A6-domain-module-architect proposes each ruling. Reviewers A9-data-multitenancy-architect, A5-enterprise-system-architect, and A0-documentation-architect hold review. Approval record: none. Writers claim sponsor approval for zero rulings. A later decision record with a name and date converts a ruling from Proposed to Approved. Writers cross-link contradiction IDs in words to the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md).

### Ruling A: MOD-03 Assignment Engine to MOD-04 Access Credentials edge

- Source position 1 (epic source): the epic Appendix A lists Facilities and Access as dependencies of the Assignment Engine. The edge reads MOD-03 depends on MOD-04.
- Source position 2 (architecture source): Appendix A draws Facilities to Assignment Engine and draws no Access edge.
- Ruling (Proposed, owner A6-domain-module-architect): MOD-03 depends on MOD-04 for holder eligibility and credential-state facts at assignment time. MOD-03 holds no write access to credential state. A credential denial blocks assignment completion. The edge stays single-source in the source record and gains a second support line from the CAP-03 and CAP-05 trace in the capability catalog, where assignment consumes credential facts.
- Status: Proposed. Contradiction cross-link: the dependency map open point on the MOD-03 Access edge (single-source). No contradiction ID stands assigned to the edge in the contradiction log at this writing.

### Ruling B: MOD-14 Integrations edges

- Source position 1 (epic source): the epic Appendix A lists Tenants as the dependency of Integrations. The edge reads MOD-14 depends on MOD-01.
- Source position 2 (architecture source): Appendix A draws IT Assets and Evidence toward Integrations, reading in provider-to-consumer form. Normalized to depends-on form, the arrows state MOD-14 consumes IT Assets and Evidence facts.
- Ruling (Proposed, owner A6-domain-module-architect): MOD-14 depends on MOD-01 for tenant scope, API key ownership, and endpoint registration scoping. MOD-14 also consumes domain events and identity facts published by MOD-05 to MOD-09 through the MOD-12 dispatch path. MOD-14 owns no domain state. MOD-14 acts as an anti-corruption layer at each connector edge: MOD-14 translates external payloads into platform events and translates platform events into external payloads. Domain modules never read partner payload shapes. The IT Assets and Evidence arrows in the architecture source therefore record event consumption, and the Tenants listing in the epic source records scoping ownership. Both source positions hold in the ruling, each at a distinct read.
- Status: Proposed. Contradiction cross-link: connector scope entries C-39 and C-43 in the contradiction log record the split in connector scope. Writers keep provider contracts Unknown until contract evidence lands.

### Ruling C: MOD-15 Pricing Plans and MOD-10 Billing direction

- Source position 1 (epic source): the epic Appendix A lists Tenants for the pricing row and Tenants for the billing row. The epic source draws no edge between MOD-15 and MOD-10.
- Source position 2 (architecture source): Appendix A draws Billing to Pricing in provider-to-consumer form. Normalized to depends-on form, the arrow states Pricing depends on Billing.
- Tension in the design records: the rentals design record assigns subscription plan management with pricing configuration to rentals, and the pricing design record assigns plan definition to Pricing Plans (contradiction C-62 in words: plan definition ownership). The pricing design record assigns usage-based pricing models to Pricing Plans, and the billing design record assigns usage-based billing to Billing (contradiction C-63 in words: usage pricing ownership).
- Ruling (Proposed, owner A6-domain-module-architect): MOD-15 owns plan definitions, feature mapping, pricing models, discounts, and templates. MOD-10 owns charges: metering application, invoice generation, credits, refunds, retries, and receipts. The dependency edge runs MOD-10 depends on MOD-15 for price facts. MOD-15 holds no dependency on MOD-10. MOD-09 Rentals owns subscription lifecycle per tenant account and consumes plan definitions from MOD-15 and charge facts from MOD-10. The architecture source arrow reads in reverse under this ruling: the arrow marks the price-fact flow from Pricing to Billing. Writers record the reversal plainly and keep both source positions visible.
- Status: Proposed. Contradiction cross-links: C-62 (plan definition ownership) and C-63 (usage pricing ownership) in the contradiction log. CAP-11 traces plan definition to MOD-15 and CAP-12 traces invoicing to MOD-10 in the capability catalog, which supports the split.

### Ruling D: webhook ownership (C-40)

- Source position 1 (notifications design record): FR-070 assigns webhook notifications to the Notifications module, with signed payloads, retry with backoff, and delivery history.
- Source position 2 (integrations design record): FR-079 assigns webhook management to the Integrations module, with endpoint registration, event filters, payload signing, retry, and delivery history.
- Ruling (Proposed split, owner A6-domain-module-architect): MOD-14 owns endpoint registration, event filters, signing secrets, and per-endpoint retry policy. MOD-12 owns dispatch: payload rendering from domain events, signing at send time with MOD-14 secrets, delivery runs, and delivery history. A domain module publishes an event once. MOD-12 routes the event to each registered endpoint in MOD-14. Registration changes take effect on the next dispatch run.
- Status: Proposed. Contradiction cross-link: C-40 (webhook ownership) in the contradiction log. The contradiction entry records a decision stating integrations owns registration, signing and retry while notifications owns event emission, or the reverse. This ruling adopts the first form with signing secret ownership in MOD-14 and signing execution in MOD-12.

### Ruling E: preventive maintenance ownership (C-44)

- Source position 1 (IT assets design record): FR-035 schedules preventive maintenance from usage, sends alerts, creates work orders, and locks the asset during maintenance. FR-061 also traces to a story in the IT assets epic.
- Source position 2 (maintenance design record): FR-061 to FR-066 assign work orders and preventive maintenance to the Maintenance module, covering fault reports, assignment, scheduling, parts, history, and preventive schedules from usage.
- Ruling (Proposed split, owner A6-domain-module-architect): MOD-11 owns all work orders, covering fault-driven and preventive work, including scheduling, assignment, parts, and completion. MOD-06 owns asset maintenance attributes: per-asset service interval flags, usage counters that feed preventive triggers, and asset lock state during service. MOD-06 raises a preventive request fact. MOD-11 converts the fact into a scheduled work order. MOD-11 reports completion. MOD-06 clears the asset lock and updates the interval flag on completion.
- Status: Proposed. Contradiction cross-link: C-44 (preventive maintenance and work order ownership) in the contradiction log. The contradiction entry asks whether IT Assets raises requests or owns scheduling, and which module owns check-in triggered work orders. This ruling answers: MOD-06 raises requests and owns attributes. MOD-11 owns scheduling and every work order, covering check-in triggered orders as well.

## 4. Open points

Writers carry four open points to reviewers and the sponsor.

1. CAP-17 custody handover and CAP-18 audit export primary ownership needs A5 confirmation. The capability catalog traces CAP-17 to MOD-07 and CAP-18 to MOD-13, with supporting modules across MOD-05, MOD-06, and MOD-08. Writers keep the trace Proposed until the A5 reviewer confirms. The Phase 02 handoff records the same open point.
2. Hold timing for parcels carries a Contradictory source split: a 72 hour hold with grace in one module line and a 7 day auto-return in another line (C-58 family in the contradiction log). Writers hard-code neither value in any boundary. The Domain Expert with the Product Manager owns the timing decision.
3. Provider contracts for payment, email, SMS, push, ITSM, and MDM systems stay Unknown (named sources in the dependency map). Writers upgrade no edge status until contract, configuration, or test evidence lands.
4. Enforcement mechanics per boundary (interface style, event transport, store separation) stay Unknown. The A9 reviewer owns the data architecture answer in a later phase. Writers claim no enforcement evidence in this document.

## Traceability and status note

Writers trace module identities MOD-01 to MOD-15 to the [module inventory](../_discovery/module-inventory.md), documented edges and both source positions to the [dependency map](../_discovery/dependency-map.md), capability traces CAP-01 to CAP-18 to the [business capability catalog](../01-product/business-capabilities.md), vertical candidates VERT-01 to VERT-14 to the [vertical catalog](../01-product/vertical-catalog.md), module design records to tracked files under [modules](../05-projects/locksys/modules/), and contradiction IDs C-39, C-40, C-43, C-44, C-58, C-62, and C-63 in words to the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md). Writers trace full source paths to the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers mark every boundary and ruling Proposed. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A6-domain-module-architect | Initial Phase 03 module boundaries MOD-01 to MOD-15 with Rulings A to E | Pending A9, A5, and A0 review |
