---
id: DOM-MODEL
title: LockSys Domain Model
status: draft
owner: A6-domain-module-architect
reviewers:
  - A9-data-multitenancy-architect
  - A10-iot-hardware-architect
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

# LockSys Domain Model (DOM-MODEL)

Owner: A6-domain-module-architect. Reviewers: A9-data-multitenancy-architect, A10-iot-hardware-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

The A6 architect owns this model with A9 review on tenant boundaries and A10 review on device concepts. Readers use this document to name LockSys domain concepts, the physical hierarchy, module ownership per concept, and the tenant scope rule for each aggregate root. Readers open the companion [aggregate catalog](aggregates-entities-value-objects.md) for aggregate roots AGG-01 to AGG-13, entities, and value objects. Sibling Phase 03 documents own the invariant identifier catalogue, the event catalogue, and state transition detail. This document mints no INV identifier and catalogues no event. This document references invariants by descriptive label plus BR refs from the [business rules catalog](../02-business-analysis/business-rules-catalog.md).

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document restates source behaviour in LockSys terms and cites zero archive paths in the body.

Checker note for parallel writers: Phase 03 writers produce sibling documents in the same run. Writers link no sibling Phase 03 file from this document apart from the companion aggregate catalog written in this task, until the Phase 03 gate confirms each sibling path. Link checks on sibling files stay transient during the parallel run.

## 1. Purpose and scope

A domain model gives eight readers one shared vocabulary for software records and physical locker behaviour. Architects place each concept under one owning module. A9 checks tenant scope per aggregate root. A10 checks device concepts against hardware evidence per model. Testers trace PROC-01 to PROC-13 to concepts with completion proof rules.

This document covers:

- the physical hierarchy from tenant to door, lock, and sensor;
- core domain objects per module MOD-01 to MOD-15, stated in words;
- a relationship map with parent, children, cardinality, and ownership;
- the multi-tenancy boundary per aggregate root;
- concepts the domain model adds past the existing [data model](../05-projects/locksys/03-architecture/data-model.md).

This document leaves four topics to siblings: invariant identifiers (`business-invariants.md`), the command and event catalogue (`domain-events-and-commands.md`), state transition tables (state machine documents), and physical plus digital state pairs (`locker-physical-digital-state-model.md`). Sections below name concepts from those topics with descriptive labels. Sibling documents own the formal catalogues.

Evidence status stays Proposed for the full model. The tracked repository holds zero product implementation evidence. The data model records Implemented status for lineage entity classes under hub lineage 2025-06-15 and rental lineage 2024-06-29. This document claims no equivalence between a lineage class and a domain concept or aggregate.

## 2. Process trace

The A6 architect traces each Phase 02 process in the [business process catalog](../02-business-analysis/business-process-catalog.md) to domain concepts. Table 1 gives the trace entry point for reviewers.

| Process | Domain concepts exercised | Completion proof in the process |
|---|---|---|
| PROC-01 Tenant onboarding | Tenant, tenant member, role grant, subscription plan reference | Tenant record creation audit event; no door moves |
| PROC-02 Facility and locker deployment | Facility, zone, locker bank, compartment, size class, security level, charging capability, ADA provision | Site acceptance event by the Site Manager role |
| PROC-03 Device registration and provisioning | Device, controller or gateway role, device binding, provisioning test, capability profile | Test command plus matching hardware confirmation |
| PROC-04 Item deposit | Assignment, door command, hardware observation, parcel custody, key custody, IT asset custody, evidence item | Door closed observation plus occupancy observation on the assigned compartment |
| PROC-05 Recipient pickup | Credential, assignment, door command, hardware observation, parcel custody, survey prompt reference | Door closed observation plus empty occupancy observation |
| PROC-06 Rental and reservation lifecycle | Reservation, rental agreement, assignment mode, metering session, renewal record | Return release or expiry release after a door state report or an inspection record |
| PROC-07 Custody transfer | Evidence item, custody event chain, key custody, IT asset custody, clearance check, battery result | Hardware confirmation match joined to a custody event |
| PROC-08 Return and check-in | Custody records per vertical, condition record, return-to-sender record | Confirmed placement plus door closure observation |
| PROC-09 Credential lifecycle | Credential, holder reference, scope, failure counter, lockout record, guest pass | Platform validation per use; hardware confirmation completes the physical step |
| PROC-10 Maintenance work order | Work order, parts reservation, repair record, maintenance state, return-to-service verification | Hardware test readings verified at return to service |
| PROC-11 Incident and exception handling | Incident record reference, emergency opening record, reconciliation outcome, evidence export record | Reconciliation outcome per affected in-flight step |
| PROC-12 Billing settlement | Billing account, metering record, invoice, payment record, credit or refund record | Provider confirmation settles a charge |
| PROC-13 Tenant offboarding | Tenant status, live custody disposition, evidence export, device decommission record | Verified export plus retention checks before deletion |

## 3. Eight concepts with separate meanings

Phase 03 separates eight concepts sources conflate under one assignment word. Table 2 states the proof value of each concept. A record at one row proves the claim in column three under the aggregate in column four. A record proves zero claims from rows below the record row.

| Concept | Meaning in LockSys terms | Claim the concept proves | Owning aggregate |
|---|---|---|---|
| Reservation | A time-bound hold on a compartment before a term or a window starts. The hold converts to an assignment at window start or lapses at window end. | A compartment stands held for a named purpose in a stated window | AGG-03 CompartmentAssignment (BR-04) |
| Assignment | A platform decision linking one holder or item referral to one compartment for one purpose, with eligibility checks recorded | The platform allocated the compartment; zero physical act follows from allocation | AGG-03 CompartmentAssignment (BR-01, BR-02, BR-03, BR-05) |
| Occupancy | A sensor observation of item presence in a compartment, taken at a stated device time and received at a stated platform time | The sensor reported occupied or empty at observation time | AGG-11 Device observation records; custody aggregates consume observations |
| Access authorization | Platform validation of holder, tenant, credential, assignment, expiry, and lockout state for one presentation | The platform authorised an attempt and recorded intent | AGG-04 Credential joined to AGG-03 assignment state |
| Door command | A short-lived instruction with a unique correlation identity and an expiry time, sent to one device for one compartment | The platform issued intent; actuation stays unproven | AGG-11 Device |
| Physical door state | A device observation of door open, door closed, door jam, or door ajar state for the assigned compartment | Hardware reports state; the platform completes a step on a matching observation (BR-19) | AGG-11 Device observation records |
| Item custody | A vertical-specific record chain naming giver, receiver, item, compartment, and time per event, starting at a vertical rule in Section 6 | The vertical record proves chain events in append order | AGG-05, AGG-07, AGG-08, AGG-09 per vertical (BR-06 to BR-12) |
| Pickup completion | A business outcome recorded after door closed plus empty occupancy observations match the assignment | The step completed; credential discharge and compartment release follow as eventual effects | AGG-05 ParcelCustody for parcels; rental and custody aggregates for the vertical step (PROC-05) |

PROC-04 to PROC-08 apply the split at each door step. Software authorization records intent at issue time. Hardware confirmation completes the deposit, pickup, custody event, check-in, or rental handover step. A timeout without confirmation routes the step to PROC-11 incident handling. BR-19 and BR-20 carry the rules into the rules catalog.

## 4. Physical hierarchy

Table 3 defines the hierarchy. Column four records hardware evidence status per level. A10 holds capability per manufacturer model and firmware version as Unknown until a device profile record states support for door reporting, occupancy sensing, tamper sensing, charging state reporting, and actuator behaviour (PROC-03, BR-18, BR-19).

| Level | Domain term | Source labels in words | Hardware evidence status |
|---|---|---|---|
| 1 | Tenant (organisation) | Tenant, organisation | Software record; zero hardware claim |
| 2 | Facility (site) | Site, facility | Software record for hierarchy and acceptance; zero hardware claim |
| 3 | Zone | Zone | Software record; staged opening per zone (PROC-02) |
| 4 | Bank (station, cabinet) | Locker bank, station, cabinet, terminal station | Hardware presence per site survey record; bank identity and compartment count carry site record status |
| 5 | Controller or gateway | Controller, gateway, reader where a reader serves presentation | Capability Unknown per model; one controller binds one bank at a time (PROC-03) |
| 6 | Compartment (cell) | Locker unit, locker, cell, compartment | Size class, security level, and charging capability carry registration record status; sensor support Unknown per model |
| 7 | Door | Door per compartment | Door state reporting Unknown per model (BR-19); occupancy sensing Unknown per model |
| 8 | Lock (actuator) | Lock, actuator, latch | Actuation behaviour Unknown per model; test command proof required at provisioning (PROC-03) |
| 9 | Sensors | Occupancy sensor, door position sensor, tamper sensor, charging or battery reporting | Support Unknown per model (BR-18, BR-19); threshold monitoring applies per reported metric (PROC-03) |

### 4.1 Hierarchy diagram

Text form of the hierarchy:

```text
Tenant (organisation)
  Facility (site)
    Zone
      Bank (station / cabinet)
        Controller or gateway        [capability Unknown per model]
        Compartment (cell) x N
          Door                       [state reporting Unknown per model]
          Lock (actuator)            [behaviour Unknown per model]
          Sensors                    [support Unknown per model]
```

Mermaid source follows. The block stays unrendered. The tooling readiness record in [tooling and agent readiness](../_discovery/tooling-and-agent-readiness.md) records `mmdc` absent on 2026-12-15, and a live probe in this task returned no path for `mmdc`. Table 3 and the text block above carry the same hierarchy in readable form.

Unrendered Mermaid source:

```mermaid
graph TD
    T[Tenant organisation] --> F[Facility site]
    F --> Z[Zone]
    Z --> B[Bank station cabinet]
    B --> C[Controller or gateway]
    B --> L[Compartment cell]
    L --> D[Door]
    L --> K[Lock actuator]
    L --> S[Sensors]
```

### 4.2 Terminology rulings

Writers use one domain term per level in domain records and map source labels in Table 3. The data model planned entities use site, zone, locker bank, and locker unit. Phase 02 processes use site, zone, locker bank, and compartment. This domain model adopts facility for site, bank for locker bank, and compartment for locker unit, locker, and cell. A reader maps each source label to the domain term in column two.

Controller and gateway form two device roles under one Device concept. Evidence in PROC-03 proves a controller role per bank. Evidence for a separate gateway device per site stays Unknown. The domain model holds the gateway role inside the device capability profile and requires a site survey record before a project claims gateway hardware.

A reader serves credential presentation at a bank or kiosk position. Reader capability per model stays Unknown. The domain model records reader support inside the capability profile.

## 5. Relationship map

Table 4 states parent, children, cardinality, and ownership per relationship. Ownership names the aggregate root holding the invariant set for the relationship. Tenant scope applies per Section 7.

| Parent | Children | Cardinality | Ownership (aggregate root) |
|---|---|---|---|
| Tenant | Facility | One tenant to zero or more facilities (PROC-02 facility creation after PROC-01) | AGG-01 Tenant for account state; AGG-02 Facility for facility records |
| Tenant | Tenant member and role grant | One tenant to zero or more members; one member to zero or more role grants in tenant scope | AGG-01 Tenant |
| Tenant | Billing account | One tenant to one billing account (subscription account per PROC-12) | AGG-12 BillingAccount |
| Facility | Zone | One facility to zero or more zones | AGG-02 Facility |
| Zone | Bank | One zone to zero or more banks | AGG-02 Facility |
| Bank | Compartment | One bank to zero or more compartments, each with size class, security level, and charging capability | AGG-02 Facility |
| Bank | Device binding | One bank to zero or more bound devices over time; one controller binds one bank at a time (PROC-03) | AGG-11 Device binding record |
| Device | Door command | One device to many door commands over time; one correlation identity per command (BR-20) | AGG-11 Device |
| Device | Hardware observation | One device to many observations: door state, occupancy, tamper, telemetry threshold readings | AGG-11 Device |
| Compartment | Door, lock, sensor support | One compartment to one door record where the device profile supports door reporting; sensor support entries stay Unknown per model where unsupported | AGG-02 Facility for registration; AGG-11 Device for observations |
| Compartment | Active assignment | One compartment to at most one active assignment at a time (PROC-06) | AGG-03 CompartmentAssignment |
| Holder referral | Assignment | One parcel, rental, key checkout, asset checkout, or evidence storage referral to at most one active assignment (PROC-05) | AGG-03 CompartmentAssignment over the stored referral identity |
| Tenant member or external holder | Credential | One holder to zero or more credentials; one credential binds one holder, one tenant, and one scope (BR-13) | AGG-04 Credential |
| Credential | Presentation attempt | One credential to many attempts with failure counter and lockout records (BR-15) | AGG-04 Credential |
| Parcel custody record | Deposit, pickup, return-to-sender records | One parcel custody record to one confirmed deposit, at most one completion path (pickup or return-to-sender) (BR-07) | AGG-05 ParcelCustody |
| Rental agreement | Extension, renewal, metering session records | One agreement to zero or more extensions and renewals within tenant policy values (PROC-06) | AGG-06 RentalAgreement |
| Key custody record | Checkout and return records; bulk group reference | One key to many checkout and return pairs over time; one bulk group to many per-key events (PROC-07) | AGG-07 KeyCustody |
| IT asset custody record | Checkout and check-in records with condition and battery result | One asset to many checkout and check-in pairs over time (BR-10) | AGG-08 ITAssetCustody |
| Evidence item | Custody event chain, legal hold, export record, dispute record | One item to an append-only chain of custody events; zero or more holds and exports over time (BR-11, BR-21, BR-22) | AGG-09 EvidenceItem |
| Work order | Technician assignment, parts reservation, repair record | One work order to one assignment at a time, zero or more parts reservations, one or more repair records before closure (PROC-10) | AGG-10 MaintenanceWorkOrder |
| Billing account | Metering record, invoice, payment record, credit or refund record | One account to many metering, invoice, and payment records over billing periods (BR-24) | AGG-12 BillingAccount |
| Notification dispatch | Delivery attempt | One dispatch to one or more channel attempts until provider confirmation or failure record (PROC-11, PROC-12) | AGG-13 NotificationDispatch |
| Tenant | Notification dispatch, device, assignment, custody record | One tenant to many records in each class; cross-tenant references fail validation (BR-25) | Owning aggregate per root; tenant scope key per Section 7 |

## 6. Domain objects per module

Table 5 states core objects in words per module MOD-01 to MOD-15 from the [module inventory](../_discovery/module-inventory.md). Entity names use domain terms. Value objects carry equality by value and hold zero identity.

| Module | Core entities (in words) | Value objects |
|---|---|---|
| MOD-01 Tenants | Tenant; tenant member; role grant; tenant admin provision record | Tenant slug; tenant status; branding profile; feature flag set; service level parameters; subscription plan reference |
| MOD-02 Facilities | Facility; zone; bank; compartment; door record; sensor support record | Address and geolocation; size class; security level; charging capability; accessibility compliance flag and count; compartment readiness state |
| MOD-03 Assignment Engine | Compartment assignment; reservation; assignment override record | Assignment mode; hold window; zone preference; item size requirement; override reason |
| MOD-04 Access Credentials | Credential; presentation attempt record; lockout record; guest pass scope record | Credential type; holder reference; credential scope; expiry or use limit; failure counter value |
| MOD-05 Parcels | Parcel custody record; deposit record; pickup record; return-to-sender record; overdue record | Assignment code; recipient reference; sender reference; hold window (tenant configured value) |
| MOD-06 IT Assets | IT asset custody record; checkout record with condition and battery result; check-in record with condition validation | Serial identity; asset category; battery result; condition result; charging need |
| MOD-07 Evidence | Evidence item; custody event; legal hold record; export record; custody dispute record | Case number; item description; clearance reference; seal condition; signature and tamper-evidence reference; retention class |
| MOD-08 Keys | Key custody record; checkout record; return record; bulk checkout group reference | Key identity; radio-frequency tag identity; holder reference; return due window |
| MOD-09 Rentals | Rental agreement; extension record; renewal record; metering session record | Rental mode; term window; renewal terms; holder reference |
| MOD-10 Billing | Billing account; metering record; invoice record; payment record; credit or refund record | Plan reference with version; currency; charge amount; billing period; provider payment reference |
| MOD-11 Maintenance | Maintenance work order; technician assignment record; parts reservation record; repair record with test readings; preventive schedule record | Work order priority; schedule window; fault source |
| MOD-12 Notifications | Notification dispatch; delivery attempt record; template reference | Channel; recipient reference; source reference; template key |
| MOD-13 Identity and Users | User account record inside tenant membership; authentication record reference; session termination reference on credential revocation | Role reference; multi-factor enrolment state; single sign-on state |
| MOD-14 Integrations | Integration endpoint record; webhook subscription record; external event mapping record | Endpoint reference; callback reference; external event identity |
| MOD-15 Pricing Plans | Pricing plan catalogue record; plan version record; rental tariff record | Price amount; currency; plan period; upgrade and downgrade timing rule |

MOD-13, MOD-14, and MOD-15 objects appear as contained records or referenced records in the companion aggregate catalog. Section 8 states the boundary rule.

## 7. Multi-tenancy boundary

BR-25 scopes each tenant record, credential, door command, export, cache entry, message topic, log line, and backup copy to one tenant. A read or write crossing tenant scope fails and writes a security audit event. PROC-01, PROC-09, PROC-12, and PROC-13 apply the rule at provisioning, presentation, settlement, and offboarding.

The A9 reviewer applies four boundary rules per aggregate root:

1. The aggregate root carries a tenant scope key. Child records inherit scope from the root. A child record holds zero scope value of the parent tenant with a different value.
2. Cross-aggregate references carry the tenant scope key with the referenced identity. A command validates scope match at the receiving aggregate before state change.
3. Platform scope covers two record classes with a stated exception: the tenant slug uniqueness check at creation (PROC-01) and the pricing plan catalogue (MOD-15). Plan records carry platform scope and reach tenant aggregates as a versioned reference (AGG-06, AGG-12).
4. A device staging record before tenant binding carries platform scope and enables zero assignments. Binding to one tenant and one facility moves the device record into tenant scope at acceptance (PROC-03). A9 confirms the staging rule at review.

External holders appear in parcel, rental, and guest pass records. An external holder reference carries the tenant scope of the assignment or credential record. External holder status grants zero cross-tenant traversal rights. Guest pass scope limits access to one compartment for a stated duration (BR-17, PROC-09).

Exports, message topics for notifications and device telemetry, cache entries for credential validation, and backup copies inherit tenant scope from the source record (BR-25). The data model records row-level security for transactional tables as a Proposed storage statement. A9 owns the storage enforcement design in the architecture phase. This domain model states the boundary rule and claims zero storage implementation.

Scope key per aggregate root:

| Aggregate root | Tenant scope key form |
|---|---|
| AGG-01 Tenant | Tenant identity as scope; slug uniqueness check at platform scope |
| AGG-02 Facility | Tenant scope key on the facility root, inherited by zone, bank, compartment, door, and sensor records |
| AGG-03 CompartmentAssignment | Tenant scope key on the assignment root, matched on compartment and holder references |
| AGG-04 Credential | Tenant scope key on the credential root, matched on holder and compartment references |
| AGG-05 ParcelCustody | Tenant scope key on the parcel root, matched on sender, recipient, and compartment references |
| AGG-06 RentalAgreement | Tenant scope key on the agreement root, matched on holder and compartment references |
| AGG-07 KeyCustody | Tenant scope key on the key root, matched on holder and compartment references |
| AGG-08 ITAssetCustody | Tenant scope key on the asset root, matched on holder and compartment references |
| AGG-09 EvidenceItem | Tenant scope key on the item root, matched on custodian and receiver references; exports cross as logged records |
| AGG-10 MaintenanceWorkOrder | Tenant scope key on the work order root, matched on facility and device references |
| AGG-11 Device | Platform scope in pre-binding staging state; tenant scope key from binding forward |
| AGG-12 BillingAccount | Tenant scope key on the account root; plan catalogue entries reach the account as platform-scoped versioned references |
| AGG-13 NotificationDispatch | Tenant scope key on the dispatch root, matched on recipient and source references |

## 8. Concepts the domain model adds past the data model

Readers open the [data model](../05-projects/locksys/03-architecture/data-model.md) for the planned entity set and the lineage entity list. This document links the data model and restates zero of the 77 lineage classes. Table 6 records where domain concepts add structure the planned entity set lacks.

| Domain addition | Gap in the planned entity set | Source process or rule |
|---|---|---|
| Device aggregate with controller and gateway roles, binding record, firmware and protocol versions, capability profile | Planned telemetry carries a device identity column and declares zero foreign key to a device record; zero planned device entity exists | PROC-03; BR-18, BR-19, BR-20 |
| Door, lock, and sensor support records per compartment | Planned compartment record carries size and status fields; door reporting, occupancy sensing, tamper sensing, and actuator behaviour sit outside the planned fields | PROC-02, PROC-03; BR-19 |
| Security level, charging capability, and accessibility count per compartment and facility | Planned zone record carries one accessibility flag; planned compartment record carries zero security level and zero charging capability fields | PROC-02, PROC-04; BR-01, BR-02 |
| Reservation as a separate record from assignment | Planned assignment record carries one mode field and one hold expiry field for reservation, assignment, and occupancy claims | PROC-06; BR-04 |
| Door command record with correlation identity, expiry, acknowledgement state, and observation linkage | Zero planned command record exists; command logs appear in lineage classes | PROC-03 to PROC-11; BR-20 |
| Hardware observation record (door state, occupancy, tamper) with device time and received time | Zero planned observation entity exists; telemetry planned record carries metric type and value with zero door state semantics | PROC-04, PROC-05, PROC-08; BR-19 |
| Per-vertical custody records: parcel, key, IT asset, evidence item with custody event chain | Planned set carries assignments and a generic audit record; zero vertical item records exist in the planned set | PROC-04 to PROC-08; BR-06 to BR-12 |
| Credential scope, holder binding, use limit, failure counter, and lockout record | Planned credential record carries type, value, status, and expiry fields; holder scope, guest single-compartment scope, and counter rules sit outside the planned fields | PROC-09; BR-13 to BR-17 |
| Rental agreement with term, extension, renewal, and metering session records | Zero planned rental agreement entity exists; planned assignment mode covers stay allocation and zero term or renewal semantics | PROC-06; BR-08, BR-24 |
| Billing account, metering record, invoice, payment, credit or refund records, apart from tenant plan text | Planned tenant record carries one subscription plan field; zero billing account, invoice, or payment entities exist in the planned set | PROC-12; BR-24 |
| Maintenance work order with assignment, parts reservation, repair record, and return-to-service verification | Zero planned maintenance entity exists | PROC-10 |
| Notification dispatch with template reference, channel, delivery attempt, and provider confirmation | Zero planned notification entity exists; lineage classes carry notification log concepts | PROC-04, PROC-05, PROC-11, PROC-12 |
| Legal hold record and retention class per custody record, with disposal blocked under hold | Planned audit record carries an immutability comment and zero retention period; legal hold semantics sit outside the planned set | PROC-07, PROC-13; BR-21, BR-22, BR-26 |
| Emergency opening record with authorizer, reason, and before and after door state | Zero planned emergency record exists | PROC-11; BR-23 |

Domain terminology also resolves three source ambiguities. First, terminal, station, and locker bank labels map to the bank level in Table 3. Second, locker, locker unit, cell, and compartment labels map to one compartment level. Third, transaction labels in lineage classes cover deposit, pickup, rental, and custody steps across verticals (BR-06). This domain model replaces the shared transaction word with per-vertical custody and agreement records.

## 9. Temporal and failure concepts

Table 7 names temporal and failure concepts this model carries. Sibling documents own transition rules, event payloads, and retry policy detail. The table states the concept each sibling document owns.

| Concept | Domain meaning | Owning sibling topic |
|---|---|---|
| Correlation identity | Unique identity per door command, dispatch request, provider callback, and cross-aggregate command; receivers reject duplicates (BR-20, EX-05) | Events and commands catalog |
| Command expiry | Issue time plus expiry time on each door command; expired commands receive rejection at platform and at controller where the device profile supports expiry checks | Events and commands catalog; A10 device profile |
| Device clock skew | Difference between device time and platform received time on observations; bound value Unknown per model; sequencing uses correlation identity and received order | Physical and digital state model; A10 |
| Duplicate delivery | Repeated event or callback delivery with a known correlation identity; receivers record one state change per identity | Events and commands catalog |
| Stale credential presentation | Presentation after expiry, revocation, discharge, or lockout; validation rejects the attempt and records the rejection (BR-14, BR-15) | State machine documents |
| Delayed confirmation | Hardware observation arriving after assignment release, expiry, or incident declaration; the platform routes the step to inspection record handling (PROC-11) | State machine documents |
| Retry and reissue | Acknowledgement reconciliation for a sent command; a fresh correlation identity per human reissue after power or network loss; zero automatic door command replay (PROC-11) | Events and commands catalog |
| Compensation record | A new append record reversing a business effect with a reference to the source record: override pair, custody reversal, corrected invoice, credit or refund (PROC-12) | Invariants document |
| Emergency opening (break-glass) | Recorded authorizer and reason before actuation, door state before and after, post-opening inspection (BR-23, EX-09) | State machine documents; security review |
| Maintenance mode | Compartment or device state withdrawn from assignment at work order start, with return after verified test readings (PROC-10) | State machine documents |
| Tamper observation | Sensor or inspection signal of seal or door interference; evidence assets freeze custody steps on tamper (PROC-07) | Physical and digital state model |
| Disputed custody freeze | Custody transfer block per item under dispute disposition by the custodian role with auditor visibility (BR-12, EX-10) | Invariants document |
| Legal hold | Retention block per record class or item; deletion and disposal wait for hold release plus schedule permission (BR-21, BR-26) | Invariants document; A13 schedule |

## 10. Invariant index in descriptive labels

Table 8 indexes invariants this model references. The sibling invariants document (`business-invariants.md`) mints INV identifiers and owns enforcement locus per invariant. This document invents zero INV identifiers.

| Descriptive label | BR refs | Aggregate roots affected |
|---|---|---|
| One active assignment per compartment | BR-01, BR-05 | AGG-02, AGG-03 |
| Eligibility excludes maintenance, security mismatch, and missing charging capability | BR-01, BR-02 | AGG-02, AGG-03 |
| Reservation opens zero doors and transfers zero custody | BR-04 | AGG-03 |
| Day-use assignment carries expiry and releases at expiry | BR-05 | AGG-03, AGG-06 |
| Override releases the source assignment, records a reason, and logs the pair | BR-03 | AGG-03 |
| Vertical lifecycles stay separate | BR-06 | AGG-05, AGG-06, AGG-07, AGG-08, AGG-09 |
| Parcel custody starts at confirmed deposit and ends at confirmed pickup or return | BR-07 | AGG-05 |
| Rental custody starts at confirmed access and ends at return or expiry release after inspection | BR-08 | AGG-06 |
| Key checkout and return record holder, key identity, issue time, and return time | BR-09 | AGG-07 |
| IT asset checkout records condition and battery result; check-in validates condition | BR-10, BR-18 | AGG-08 |
| Evidence registration starts the chain; logged events receive zero edits | BR-11 | AGG-09 |
| Occupancy mismatch and disputed custody freeze automatic transfer | BR-12 | AGG-05, AGG-07, AGG-08, AGG-09 |
| Credential binds one holder, one tenant, one scope, and a stated limit | BR-13, BR-17 | AGG-04 |
| Revocation blocks reactivation | BR-14 | AGG-04 |
| Failure counter drives lockout at five and revocation at ten | BR-15 | AGG-04 |
| Offline presentation waits for a recorded limit under a fail-closed default | BR-16 | AGG-04, AGG-11 |
| Door completion requires observed door state | BR-19 | AGG-11 |
| Door command carries unique correlation identity and expiry | BR-20 | AGG-11 |
| One controller binds one bank at a time | PROC-03 | AGG-11, AGG-02 |
| Retention and legal hold block deletion | BR-21, BR-22, BR-26 | AGG-09, AGG-01, AGG-12 |
| Emergency opening records authorizer and reason before actuation | BR-23 | AGG-11, AGG-09 |
| Metering covers confirmed start to confirmed end; plan change timing follows BR-24 | BR-24 | AGG-06, AGG-12 |
| Each record carries one tenant scope | BR-25 | AGG-01 to AGG-13 |

## 11. Open values and unknowns

Writers hold the following values open. No domain record hard-codes a value from the list.

| Item | Status | Owner for the decision |
|---|---|---|
| Parcel hold, reminder, grace, and auto-return timing (72 hour module default against 7 day FR-028 position, carried as Contradictory in PROC-05 and PROC-08) | Contradictory | Domain Expert with Product Manager |
| Offline credential acceptance limit and offline deposit behaviour | Unknown (BR-16 fail-closed default) | Compliance Officer (A13) with Security Engineer |
| Door state reporting, occupancy sensing, tamper sensing, and battery reporting per model and firmware version | Unknown per model (BR-18, BR-19) | A10-iot-hardware-architect through device profile records |
| Separate gateway device per site and reader placement per bank | Unknown | A10 with site survey records |
| Biometric template storage location | Unknown (PROC-09) | Compliance Officer (A13) |
| Retention periods per data class, including evidence | Unknown (BR-21, BR-22) | Privacy and Compliance Specialist (A13) |
| Guest credential duration and renewal, grace, and failed-payment timing values | Unknown, tenant configuration (BR-17, BR-24) | Compliance Officer (A13) and Finance Lead |
| Total assignment priority order across competing modes | Assumption (BR-02 note; PROC-02 and PROC-04 order) | Product Owner with Domain Expert |
| Accessibility provision applicability per facility class at 5 percent and one per type (FR-011) | Unknown applicability per facility class (PROC-02) | Compliance and Privacy owner |
| Emergency dual control: BR-23 states two distinct authorized persons; PROC-11 states a witness where tenant policy requires dual control | Contradictory | Information Security Lead with Security Engineer |
| Device clock skew bound and controller expiry enforcement per model | Unknown | A10-iot-hardware-architect |
| Battery check subject for the 80 percent rule (requesting asset battery against in-locker device battery) | Unknown (PROC-07) | Domain Expert with Embedded and IoT Engineer |

## 12. Traceability and status note

Writers trace physical levels to PROC-02 and PROC-03, assignment concepts to PROC-04 and PROC-06, custody concepts to PROC-05, PROC-07, and PROC-08, credential concepts to PROC-09, maintenance concepts to PROC-10, incident concepts to PROC-11, billing concepts to PROC-12, and offboarding concepts to PROC-13 in the [business process catalog](../02-business-analysis/business-process-catalog.md). Writers trace rules BR-01 to BR-26 in the [business rules catalog](../02-business-analysis/business-rules-catalog.md). Writers trace module names MOD-01 to MOD-15 to the [module inventory](../_discovery/module-inventory.md). Writers trace the planned entity set and lineage classes to the [data model](../05-projects/locksys/03-architecture/data-model.md). Writers trace diagram tooling status to [tooling and agent readiness](../_discovery/tooling-and-agent-readiness.md).

Writers mark the model Proposed. Test evidence for this model: zero. Product implementation evidence in the tracked repository: zero.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A6-domain-module-architect | Initial Phase 03 domain model DOM-MODEL | Pending A9, A10, and A0 review |
