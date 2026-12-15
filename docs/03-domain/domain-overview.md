---
id: DOM-OVERVIEW
title: LockSys Domain Overview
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

# LockSys Domain Overview (DOM-OVERVIEW)

Status: Proposed. The Domain and Module Architect (A6) owns this overview. The Product and Business Analyst (A3), the Documentation Architect (A0), and the Data and Multitenancy Architect (A9) review this overview. This file proves no product implementation.

## Purpose and scope honesty

A6 writes this overview to give readers one map of the Phase 03 domain set. Readers use the map to place each sibling Phase 03 document, to separate platform concepts from vertical concepts, and to keep eight physical facts apart.

Readers need no archive access to use this document. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). A6 grounds term meanings in the [canonical LockSys glossary](../05-projects/locksys/00-governance/glossary.md) and the [business glossary extension](../02-business-analysis/business-glossary.md). A6 grounds rule statements in the [business rules catalog](../02-business-analysis/business-rules-catalog.md), rows BR-01 to BR-26. A6 grounds vertical names in the [vertical catalog](../01-product/vertical-catalog.md), rows VERT-01 to VERT-14, and capability names in the [business capability catalog](../01-product/business-capabilities.md), rows CAP-01 to CAP-18. A6 grounds module names in the [module inventory](../_discovery/module-inventory.md), rows MOD-01 to MOD-15.

Three scope facts bound every statement in this overview:

- The tracked repository holds docs and no production code. Writers claim zero product implementation evidence for each concept in this set.
- Hardware capability per manufacturer, model, firmware version, and protocol stays Unknown. Phase 02 records the same Unknown status for door state (BR-19), battery state (BR-18), and controller or gateway presence per vertical. Writers mark each hardware-dependent fact Unknown for a model with no vendor record.
- Sponsor approval for each candidate vertical stays unrecorded. Phase 02 records VERT-01 to VERT-05 as v1 candidates and records no approval. Writers mark each vertical Proposed.

The [Phase 02 handoff](../../_handoffs/PHASE-02-handoff.md) carries the open inputs into Phase 03: sponsor vertical approvals, hold and grace timing values, the offline credential ruling, and hardware records per vertical. Business rules BR-16, BR-18, BR-19, BR-21, and BR-24 hold the matching values Unknown. Writers hard-code no Unknown value in a Phase 03 document.

## Domain map: platform kernel and vertical domains

A6 divides the domain into one platform group and five vertical domains. Platform contexts serve each vertical domain and hold concepts with one meaning across verticals. Vertical domains hold lifecycles and custody rules with one meaning inside a single vertical. A concept in the platform group does not carry a vertical lifecycle into another vertical.

| Group | Contexts (module refs) | Concepts the group owns | Rules that bind the group |
|---|---|---|---|
| Platform kernel | Tenancy (MOD-01), Facilities (MOD-02), Assignment Engine (MOD-03), Access Credentials (MOD-04), Identity and Users (MOD-13) | Tenant scope (BR-25), site and bank hierarchy, compartment identity and eligibility facts, assignment and reservation records, credential record and validity status, platform sign-in and roles | BR-01 to BR-05, BR-13 to BR-17, BR-25 |
| Platform support | Maintenance (MOD-11), Notifications (MOD-12), Integrations (MOD-14), Billing (MOD-10), Pricing Plans (MOD-15; tier label differs from ARCH-MODRULES §2 kernel placement, Proposed) | Work order handling, message dispatch, partner record translation, metering and invoice events, price plan terms | BR-18 to BR-24 govern the device, billing, and retention touchpoints |
| Parcel domain | Parcels (MOD-05) | Parcel deposit, recipient pickup, return to sender | BR-07 |
| IT asset domain | IT Assets (MOD-06) | Device checkout, check-in, charging state where hardware reports it | BR-10, BR-18 |
| Evidence domain | Evidence (MOD-07) | Held item registration, append-only custody chain, retention and export | BR-11, BR-21, BR-22 |
| Key domain | Keys (MOD-08) | Key identity, issue, return, tagged slot location | BR-09 |
| Rental domain | Rentals (MOD-09) | Storage term, renewal, expiry release, return release | BR-08, BR-24 |

Readers find the full context map, with upstream and downstream links per context, in [bounded-contexts.md](bounded-contexts.md) (DOM-CTX). Readers find module ownership and dependency rulings in [module-boundaries-and-dependencies.md](module-boundaries-and-dependencies.md). Readers find aggregate shapes in [aggregates-entities-value-objects.md](aggregates-entities-value-objects.md).

The platform kernel definition carries one limit. Shared kernel candidates in DOM-CTX cover identity and evidence envelopes: tenant scope, compartment identity, credential status words, command correlation identity (BR-20), and the door-state evidence rule (BR-19). The kernel holds no shared custody lifecycle. BR-06 requires writers to keep parcel, rental, key, IT asset, and evidence lifecycles, states, and custody events apart. No writer maps one lifecycle onto another without a recorded rule.

Site variants reuse a vertical domain and create no new domain. VERT-06 residential parcel rooms and VERT-08 retail pickup reuse the parcel domain at a distinct site (VERT-CAT). VERT-07 campus lockers reuse the rental domain pattern. Pattern reuse for VERT-12 education custody and VERT-13 equipment lending holds as an Assumption in VERT-CAT. Pattern fit for VERT-09 banking custody, VERT-10 healthcare transfer, and VERT-11 government records custody stays Unknown. Writers create a new vertical domain after a sponsor decision and a fit record, and writers record no such decision in Phase 03.

## Physical hierarchy in brief

The platform record hierarchy runs: tenant, site, zone, bank, compartment, door with lock and sensor where hardware reports such parts. The [canonical glossary](../05-projects/locksys/00-governance/glossary.md) governs the Site, Zone, LockerBank, and LockerUnit terms. [ubiquitous-language.md](ubiquitous-language.md) (DOM-LANG) rules on the compartment and cell synonym pair, on bank and station and cabinet, and on controller and gateway. [locker-physical-digital-state-model.md](locker-physical-digital-state-model.md) owns the full physical and digital state model, with Unknown flags per hardware fact.

A compartment record names one lockable unit. A bank record groups compartments at one site or zone. A controller record names a device-side unit that drives doors where a model provides one. A gateway record names a communications bridge unit. DOM-LANG gives the exact usage rulings and the forbidden synonyms for each term.

## Guiding distinctions: eight facts, eight records

Writers keep eight facts apart in each vertical. A record that proves one fact proves no later fact in the chain. A sender, a courier, a holder, or a device proves a fact at the step where the actor or device creates the record.

| Fact | One-line definition | Record that proves the fact | Fact the record does not prove |
|---|---|---|---|
| Reservation | A reservation is a time-bounded claim on eligibility for a future assignment (BR-04). | Reservation record with window start, window end, tenant, and compartment criteria | Door opening; custody transfer |
| Assignment | An assignment binds one eligible compartment to one item, asset, or stay for one holder and one purpose (BR-01 to BR-03). | Assignment record with holder, compartment, purpose, and period | Physical occupancy; custody |
| Occupancy | Occupancy is the observed physical fact that a compartment holds an item, or stands empty, at a stated time. | Device occupancy report or a confirmed deposit or retrieval record tied to compartment identity | Assignment validity; holder right to the item |
| Authorization | Authorization is the platform decision that a named holder with a valid credential scoped to the compartment may act now (BR-13). | Authorization decision record with holder, credential, compartment scope, and decision time | Door movement; item movement |
| Unlock command | An unlock command is a platform instruction, with one correlation identity and an expiry, that asks a device to actuate a lock (BR-20). | Command record with correlation identity, target device, issue time, and expiry time | Door state; command execution |
| Door state | Door state is the device-reported position of a door, such as open, closed, or locked, at a stated time (BR-19). | Device door-state report tied to command correlation identity or to a poll record | Item custody; pickup completion |
| Custody | Custody is accountable possession of an item from a vertical start event to a vertical end event (BR-07 to BR-11). | Custody event record with holder, item identity, compartment, and event time | Door state at later times; billable time |
| Pickup completion | Pickup completion is the vertical end event where the receiver holds the item and the platform closes the custody record for that cycle. | Completion record with receiver, item identity, compartment, and confirmed release or return event | Notification delivery; command acknowledgement |

Readers apply the table as a chain with a proof gap at each link. A reservation converts to an assignment at the window start or lapses at the window end (BR-04). An assignment supports an authorization check. An authorization decision supports an unlock command. A device acknowledgement supports no door claim (BR-19). A door-state report supports an occupancy check where hardware reports occupancy. A confirmed deposit, issue, or checkout starts custody under the vertical rule in BR-07 to BR-11. A confirmed pickup, release, return, or check-in ends custody under the same vertical rule. BR-12 sends an occupancy mismatch or a disputed custody case to an authorized holder. No context transfers custody in an automatic step from a mismatch.

Vertical end events differ, and writers name each event in vertical words:

- Parcels: confirmed pickup or confirmed return to sender ends parcel custody (BR-07).
- Rentals: return release or expiry release after inspection ends rental custody (BR-08).
- Keys: recorded key return ends key custody (BR-09).
- IT assets: recorded check-in ends IT asset custody (BR-10).
- Evidence: a recorded release under the custody chain ends one evidence holding cycle, and the chain record persists under BR-11 and BR-22.

Writers use pickup completion as the parcel term. Writers use return release, check-in, key return, and evidence release for the matching vertical end events. DOM-LANG records the forbidden cross-vertical synonyms.

## How to read the Phase 03 set

Readers start with this overview for the map and the eight distinctions. Readers then open the sibling document for the question at hand. Each sibling document states the same scope facts and links back to this overview.

| Question | Document |
|---|---|
| Which exact word covers a concept, and which synonyms do writers reject? | [ubiquitous-language.md](ubiquitous-language.md) (DOM-LANG) |
| Which bounded context owns a concept, and which contexts feed it? | [bounded-contexts.md](bounded-contexts.md) (DOM-CTX) |
| Which objects, aggregates, and value objects carry the concepts? | [domain-model.md](domain-model.md) and [aggregates-entities-value-objects.md](aggregates-entities-value-objects.md) |
| Which invariants hold at all times, and which component enforces each invariant? | [business-invariants.md](business-invariants.md) |
| Which commands and domain events cross a context boundary? | [domain-events-and-commands.md](domain-events-and-commands.md) |
| How do physical door, lock, sensor, and occupancy states relate to digital records? | [locker-physical-digital-state-model.md](locker-physical-digital-state-model.md) |
| Which module owns a boundary, and which dependencies hold between modules? | [module-boundaries-and-dependencies.md](module-boundaries-and-dependencies.md) |
| How does a lifecycle change per vertical? | [vertical-specific-lifecycle-variations.md](vertical-specific-lifecycle-variations.md) |
| Which states and failure transitions govern a lifecycle? | [state-machines](state-machines/) |

Readers trace a business rule from BR-CAT into this set as follows. BR-CAT states the rule in business words. [business-invariants.md](business-invariants.md) states the matching domain invariant and names the enforcement point: domain code, database constraint, device firmware or vendor controller, or operational policy. [domain-events-and-commands.md](domain-events-and-commands.md) names the command or event that carries the rule across a boundary. [state-machines](state-machines/) names the states a rule guards. Requirement traces continue in the [product requirements document](../05-projects/locksys/01-requirements/prd.md) and the [software requirements specification](../05-projects/locksys/01-requirements/srs.md), which Phase 03 does not revise.

## Status and open points

Writers mark this overview Proposed. Writers mark hardware capability per model Unknown, vertical approval Unknown, hold and grace timing values Unknown (BR-24 note and BR-CAT open values), guest credential duration Unknown (BR-17), retention periods Unknown (BR-21), and the offline credential limit Unknown (BR-16). Test evidence for this file: none. Product implementation evidence in the tracked repository: none.

A6 carries three open points to reviewers. One, A5 confirms primary module ownership for CAP-17 custody handover and CAP-18 audit export in Phase 03, per the CAP-CAT open point. DOM-CTX records the Proposed ownership and flags the confirmation. Two, A3 confirms verticals served cells for research rows VERT-09 to VERT-11. Three, A10 records manufacturer, model, controller revision, firmware version, and protocol per vertical in the hardware compatibility record before requirements lock a hardware assumption.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A6-domain-module-architect | Initial Phase 03 domain overview, DOM-OVERVIEW | Pending A3, A0, and A9 review |
