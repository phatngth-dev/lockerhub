---
id: DOM-CTX
title: LockSys Bounded Contexts
status: draft
owner: A6-domain-module-architect
reviewers:
  - A3-product-business-analyst
  - A0-documentation-architect
  - A9-data-multitenancy-architect
source_baseline:
  repository_commit: "67ea03cad0470cc5960532d146cb6bdb1dfede23"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Bounded Contexts (DOM-CTX)

Status: Proposed. The Domain and Module Architect (A6) owns this context map. The Product and Business Analyst (A3), the Documentation Architect (A0), and the Data and Multitenancy Architect (A9) review this map. This file proves no product implementation.

## Purpose and reading rules

A6 maps each bounded context to one owning module in the [module inventory](../_discovery/module-inventory.md), rows MOD-01 to MOD-15. Context numbers BC-01 to BC-15 align with module numbers MOD-01 to MOD-15 for trace work. A context owns a vocabulary, a set of aggregates, and a lifecycle set. A module record in the tracked repository holds the module design record for the matching MOD row. Writers claim zero product implementation evidence from a module record.

Readers apply four reading rules to the tables in this file:

- **Upstream** names a context that supplies records, decisions, or events to the row context.
- **Downstream** names a context that consumes records, decisions, or events from the row context.
- **Shared kernel candidate** names a concept, record envelope, or rule with one meaning across contexts. A candidate proposes shared meaning and holds Proposed status until reviewers accept the candidate in [module-boundaries-and-dependencies.md](module-boundaries-and-dependencies.md).
- **Translation point** names the record or event boundary where a context converts incoming words into the row context vocabulary, per the rulings in [ubiquitous-language.md](ubiquitous-language.md) (DOM-LANG).

Readers open [domain-overview.md](domain-overview.md) (DOM-OVERVIEW) for the platform and vertical grouping and for the eight guiding distinctions. Readers find rule statements in the [business rules catalog](../02-business-analysis/business-rules-catalog.md), BR-01 to BR-26. Readers find capability traces in the [business capability catalog](../01-product/business-capabilities.md), CAP-01 to CAP-18. Readers find vertical scope in the [vertical catalog](../01-product/vertical-catalog.md), VERT-01 to VERT-14. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

## Context map: platform contexts

| ID | Bounded context (owning module) | Upstream contexts | Downstream contexts | Shared kernel candidates | Translation points |
|---|---|---|---|---|---|
| BC-01 | Tenancy (MOD-01) | None in this set; a tenant administrator acts through BC-13 | BC-02, BC-03, BC-04, BC-10, BC-13, BC-14, BC-15, and each vertical context BC-05 to BC-09 | Tenant identity and tenant scope rule: each record, credential, command, export, cache entry, message topic, log, and backup scopes to one tenant (BR-25) | Tenant organisation record to scope key on each record; a cross-scope read or write fails and raises a security log entry (BR-25) |
| BC-02 | Facilities and Device Registry (MOD-02) | BC-01; BC-14 for integrator-supplied device records | BC-03, BC-04, BC-11, and BC-05 to BC-09 | Compartment identity, size class, operational state, and capability support facts; device identity for bank, controller, and gateway records | Vendor words station, cell, cabinet, controller, and gateway to bank, compartment, and device records per DOM-LANG rulings; a hardware fact with no vendor record maps to Unknown |
| BC-03 | Compartment Assignment (MOD-03) | BC-01, BC-02, and BC-05 to BC-09 for item or stay requests | BC-04 and BC-05 to BC-09; BC-09 for term demand | Assignment record and reservation record envelopes; eligibility rule for operational state, size fit, item class support, maintenance exclusion, security level, and charging capability (BR-01, BR-02) | Item or stay request to assignment criteria; a reservation converts at window start or lapses at window end (BR-04); a manual override records reason and both bindings (BR-03) |
| BC-04 | Access Credentials (MOD-04) | BC-01, BC-02, BC-03, BC-13 for holder identity records, and BC-05 to BC-09 for access need | BC-05 to BC-09 for authorization decisions; BC-11 for device fault context; BC-12 for host notification on guest use (BR-17) | Credential status words issued, active, revoked, expired, and locked; scope rule to one tenant and one compartment or compartment set (BR-13); revocation rule (BR-14) | Presentation method (PIN, QR, RFID, biometric, mobile) to validity check and authorization decision; an assignment code alone gives no access; offline presentation holds Unknown status with a fail-closed Proposed default (BR-16) |
| BC-13 | Identity, Roles, and Audit Export (MOD-13) | BC-01 for tenant membership; BC-05 to BC-09 and BC-04 for audit feed records | BC-01 to BC-12 and BC-14 for sign-in and role grants; BC-04 for holder identity records; auditors through export records (CAP-18) | Audit record envelope; role grant vocabulary for platform sign-in (CAP-15), kept apart from compartment credentials (CAP-05) | Sign-in identity to role grant for office work; a custody or access audit record to an export record with the full chain per BR-22 |

BC-13 carries CAP-15 and CAP-18 as Proposed primaries in the [business capability catalog](../01-product/business-capabilities.md). The CAP-CAT open point asks A5 to confirm primary ownership for CAP-17 and CAP-18 in Phase 03. A6 records MOD-13 as the Proposed owner for CAP-18 and as the owner for CAP-15. [module-boundaries-and-dependencies.md](module-boundaries-and-dependencies.md) owns the confirmation record.

## Context map: vertical contexts

A6 holds five vertical contexts apart. Each vertical context owns a lifecycle set and custody events in vertical words. No vertical context imports a lifecycle from a sibling vertical context.

| ID | Bounded context (owning module) | Upstream contexts | Downstream contexts | Shared kernel candidates | Translation points |
|---|---|---|---|---|---|
| BC-05 | Parcels (MOD-05) | BC-01, BC-02, BC-03, BC-04, and BC-14 for courier manifest and retail order records | BC-12 for recipient notice; BC-13 for audit feed; BC-11 for occupancy mismatch and exception cases (BR-12) | Custody event envelope: tenant, parcel identity, compartment, holder, event time, and correlation identity. The envelope carries no parcel lifecycle into a sibling context | Assignment, authorization, door state, and occupancy records to parcel custody events (BR-07); a door-open record never translates to pickup completion |
| BC-06 | IT Assets (MOD-06) | BC-01, BC-02 for charging compartments, BC-03, BC-04, and BC-13 for employee holder records | BC-12 for holder notice; BC-13 for audit feed; BC-11 for faulty device cases | Custody event envelope with asset identity, condition, and battery result where hardware reports battery state (BR-10, BR-18) | Checkout and check-in records to IT asset custody events; battery state with no device report stays Unknown for that model (BR-18) |
| BC-07 | Evidence (MOD-07) | BC-01, BC-02, BC-03, BC-04, and BC-13 for custodian role records | BC-13 for custody chain export; BC-11 for tamper and exception cases; BC-01 for retention and offboarding disposal (BR-21, BR-22, BR-26) | Custody event envelope with item identity and append-only chain rule (BR-11); retention and legal hold flags per record class (BR-21) | Registration to chain start; each access, transfer, tamper event, and release appends a custody record; no role modifies a logged custody record (BR-11) |
| BC-08 | Keys (MOD-08) | BC-01, BC-02 for cabinet and tagged slot records, BC-03 for storage location demand, BC-04, and BC-13 for key holder records | BC-12 for holder notice; BC-13 for audit feed; BC-11 for reader and cabinet fault cases | Custody event envelope with holder, key identity, issue time, and return time (BR-09) | Tag or slot record to key issue or key return record; parcel pickup words hold no place in BC-08 records (BR-09) |
| BC-09 | Rentals (MOD-09) | BC-01, BC-02, BC-03 for reservation and assignment records, BC-04, BC-13 for renter records, and BC-15 for plan terms | BC-10 for metering events; BC-12 for renewal and expiry notice; BC-03 for compartment release at term end | Custody event envelope with holder, compartment, release reason, and confirmed start and end times (BR-08, BR-24) | Rental booking to reservation, reservation to assignment (BR-04); confirmed access to rental custody start; return release or expiry release after inspection to custody end (BR-08) |

## Context map: support contexts

| ID | Bounded context (owning module) | Upstream contexts | Downstream contexts | Shared kernel candidates | Translation points |
|---|---|---|---|---|---|
| BC-10 | Billing (MOD-10) | BC-01 for tenant contract records, BC-15 for plan prices, and BC-09 for confirmed rental start, return, and expiry release events | BC-12 for invoice notice; BC-14 for payment provider records where a provider scope exists | Metering interval rule: metering starts at confirmed rental start and stops at confirmed return or expiry release (BR-24). Contested interval from payment bind to confirmed first access carries the COM-METER §5 tension flag; charge treatment UNKNOWN pending the Finance Lead ruling. | Confirmed rental events to billable intervals and invoice records; an unlock command and a door-open record give no billable interval |
| BC-11 | Maintenance (MOD-11) | BC-02 for device registry and telemetry records, BC-04 for presentation device faults, and BC-05 to BC-09 for fault and exception records | BC-02 for return-to-service and maintenance exclusion records; BC-12 for fault notice; BC-13 for audit feed | Work order record per the [canonical glossary](../05-projects/locksys/00-governance/glossary.md); maintenance exclusion fact for assignment eligibility (BR-02) | Telemetry and fault records to work order records; a returned-to-service record restores eligibility facts in BC-02 |
| BC-12 | Notifications (MOD-12) | BC-01 for tenant contact records, BC-05 to BC-09 for domain events, BC-10 for invoice events, and BC-11 for fault events | End users and administrators through BC-14 delivery providers; BC-13 for dispatch audit records | Event envelope apart from message record: domain event identity, tenant, recipient, and dispatch time | Domain event to user message per vertical words; dispatch proves message sending and proves no custody, pickup, or door fact |
| BC-14 | Integrations (MOD-14) | BC-01 for partner tenant records and external partner or tenant systems | BC-05 to BC-09 for manifest, order, and partner records; BC-10 and BC-12 for provider delivery records | Partner record envelope with external identity and tenant scope (BR-25) | Partner status words to platform requests; a partner delivered or collected status gives no custody fact until the owning vertical context confirms the event |
| BC-15 | Pricing Plans (MOD-15) | BC-01 for tenant contract records | BC-09 for plan terms at rental start; BC-10 for charge calculation inputs | Plan price and plan term records; upgrade at once and downgrade at next billing cycle rule (BR-24) | Plan record to rental term record; renewal, reminder, grace, and auto-return timing values stay Unknown (BR-24) |

## Non-merger statement for vertical contexts

Writers keep BC-05 Parcels, BC-06 IT Assets, BC-07 Evidence, BC-08 Keys, and BC-09 Rentals as separate bounded contexts. Each context holds apart aggregates, apart states, apart custody events, and apart end events. BR-06 states the rule as an invariant, and no writer maps one lifecycle onto another without a recorded rule in [business-invariants.md](business-invariants.md) and a decision record in the canonical decision log.

The shared kernel candidates in the tables carry record envelopes and evidence rules. The candidates carry no lifecycle. Writers reject records with the following translations at review:

| Forbidden translation | Reason |
|---|---|
| Parcel pickup completion to key return | BR-09 records holder, key identity, issue time, and return time per key, and parcel pickup rules govern no key return |
| Rental expiry release to parcel pickup | BR-08 ends rental custody at return release or expiry release after inspection, with holder, compartment, and release reason recorded |
| IT asset checkout to evidence registration | BR-10 starts IT asset custody at recorded checkout, and BR-11 starts an evidence chain at registration with an append-only rule |
| Evidence transfer to IT asset check-in | BR-11 appends a custody record per transfer, and BR-10 ends IT asset custody at recorded check-in with condition validation |
| Key issue to parcel deposit | BR-07 starts parcel custody at confirmed deposit, and BR-09 starts key custody at key issue with a tagged slot location |

Site variants and pattern reuse create no merger and no new context in Phase 03:

- VERT-06 residential parcel rooms and VERT-08 retail pickup run in BC-05 at a distinct site. A retail order record enters BC-05 through the BC-14 translation point, and BC-05 confirms deposit and pickup events.
- VERT-07 campus lockers run the BC-09 rental pattern for day and term storage. Writers record sponsor priority for the variant row as Unknown in VERT-CAT.
- VERT-12 education custody and VERT-13 equipment lending reuse BC-06 checkout records and BC-08 tracking records by Assumption in the [vertical catalog](../01-product/vertical-catalog.md). Writers create no education or lending context without a sponsor decision and a domain fit record.
- VERT-09 banking valuables custody, VERT-10 healthcare transfer, and VERT-11 government records custody reuse the BC-07 custody pattern with fit Unknown. Writers record no assurance, regulation, or hardware claim for a research row in Phase 03.
- VERT-14 residual row holds no context. Writers open a row after a source names a market with users and processes.

CAP-17 custody handover spans BC-05, BC-06, BC-07, and BC-08 in the capability catalog, with MOD-07 as Proposed primary. A6 records the handover as a custody event envelope with a transfer record in the owning vertical context. The handover record starts custody for the receiving holder under the owning vertical rule and carries no sibling lifecycle rule. Readers find the handover event shape in [domain-events-and-commands.md](domain-events-and-commands.md) and state guards in [state-machines](state-machines/).

## Cross-context translation points in brief

Readers trace each cross-context record through one translation point. DOM-LANG rules on the words at each point. [domain-model.md](domain-model.md) owns aggregate boundaries, and [aggregates-entities-value-objects.md](aggregates-entities-value-objects.md) owns entity and value object shapes.

- **Vendor to platform (BC-02):** BC-02 translates station, cell, cabinet, controller, and gateway records into bank, compartment, and device records. BC-02 records each hardware fact Unknown with no vendor record.
- **Demand to assignment (BC-03):** BC-03 translates a parcel expected deposit, a rental booking, a key storage demand, an IT asset checkout demand, and an evidence registration demand into reservation or assignment criteria. BC-03 returns apart records per context, and a returned assignment proves no custody fact.
- **Presentation to authorization (BC-04):** BC-04 translates a presentation method and a credential record into a validity result and an authorization decision scoped to tenant and compartment (BR-13). BC-04 records failed presentation counts per BR-15.
- **Device report to door evidence (BC-02 feed, all vertical contexts):** A door-state report with command correlation identity supports a door claim in the owning context (BR-19, BR-20). [locker-physical-digital-state-model.md](locker-physical-digital-state-model.md) owns the physical and digital state relation, with Unknown flags per model.
- **Platform event to custody event (BC-05 to BC-09):** Each vertical context translates assignment, authorization, door state, and occupancy records into custody events under BR-07 to BR-11. BR-12 holds an occupancy mismatch or disputed custody case in exception and routes the case to an authorized holder.
- **Custody and billing events (BC-09 to BC-10, BC-15):** BC-09 supplies confirmed start, return, and expiry release events. BC-10 starts metering at confirmed rental start and stops metering at confirmed return or expiry release (BR-24). BC-15 supplies plan terms, and timing values stay Unknown.
- **Domain event to message (BC-12):** BC-12 translates a domain event into a recipient message. BC-14 carries the message to a delivery provider. A dispatch record proves sending and proves no pickup, return, or door fact.
- **Partner record to platform request (BC-14):** BC-14 translates manifest, order, and provider records into requests for BC-05 to BC-09, BC-10, and BC-12. The owning context confirms each operational fact.

Emergency access crosses BC-04, BC-02, BC-11, and BC-13. BR-23 requires two distinct authorized persons, a recorded reason before actuation, door state records before and after, and post-action review by the Information Security Lead. [business-invariants.md](business-invariants.md) owns the invariant and the enforcement point per component.

## Status and open points

Writers mark the map Proposed. Writers mark CAP-17 and CAP-18 primary ownership Proposed pending A5 confirmation. Writers mark hardware facts per model Unknown, retention periods Unknown (BR-21), guest credential duration Unknown (BR-17), the offline credential limit Unknown (BR-16), and rental timing values Unknown (BR-24). Test evidence for this file: none. Product implementation evidence in the tracked repository: none.

A6 carries three open points to reviewers. One, A9 reviews tenant scope translation points in BC-01, BC-04, BC-10, and BC-14 against BR-25, with attention to cache entries, message topics, logs, and backups. Two, A5 confirms CAP-17 and CAP-18 primary ownership. Three, A3 confirms research-row pattern fit marks for VERT-09 to VERT-11 and reuse marks for VERT-12 and VERT-13.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A6-domain-module-architect | Initial Phase 03 bounded context map, BC-01 to BC-15 to MOD-01 to MOD-15, DOM-CTX | Pending A3, A0, and A9 review |
