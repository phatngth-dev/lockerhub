---
id: DOM-INV
title: LockSys Business Invariants
status: draft
owner: A6-domain-module-architect
reviewers:
  - A13-privacy-compliance-specialist
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "67ea03cad0470cc5960532d146cb6bdb1dfede23"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Business Invariants (DOM-INV)

Status: Proposed. The Domain Architect (A6) owns this catalogue with Privacy and Compliance Specialist (A13) input on custody, hold, and retention rows. The A13 specialist, the Security Architect (A12), and the Documentation Architect (A0) review this catalogue. No invariant in this catalogue carries Approved status. An invariant gains Approved status only through a decision record with a named maker and a date in the canonical decision log. This catalogue proves no product implementation.

## 1. Purpose and scope

Writers use this catalogue for Phase 03 activity 8: name each domain invariant, the aggregate that owns the invariant state, the layer that enforces the invariant, and the method that verifies the invariant. Phase 04 traces each invariant to system requirements and test hooks. Phase 06 architecture work picks mechanisms inside the enforcement layer this catalogue names.

Writers convert each Phase 02 business rule to an invariant where the rule carries state. The [business rules catalog](../02-business-analysis/business-rules-catalog.md) (BR-CAT) holds BR-01 to BR-26. The [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-CAT) holds PROC-01 to PROC-13 and exception classes EX-01 to EX-10. Section 6 maps each BR row to the INV rows that carry the state-bearing part of the rule. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers state every invariant as a testable condition with MUST or MUST NOT. Writers keep Unknown values Unknown inside the invariant statement. An Unknown value approves no behaviour: hardware reporting per model, retention periods per vertical, and the offline credential ruling stay Unknown until the named owner records a value.

Writers reference planned Phase 03 sibling documents by title in words: the domain overview, the aggregates catalogue, the state-machine documents, and the domain events and commands catalogue. Aggregate names in this catalogue state Proposed ownership. The Phase 03 integrator reconciles final aggregate boundaries against those sibling documents at the phase gate.

## 2. How to read this catalogue

**Statement.** The statement names one condition that holds at all times, the record or device state the condition governs, and the failure result (reject, block, freeze, or log). A tester can pass or fail each statement against a record, a command log, or a hardware report.

**Aggregate owned.** The aggregate column names the aggregate that owns the invariant state. A consuming aggregate appears in the statement where a second aggregate reads the state.

**Enforcement layer.** Each row names exactly one primary enforcement layer plus supporting layers, from the four layers Phase 03 activity 8 names:

- Domain code: the platform service or aggregate transition enforces the rule at write time.
- Database constraint: a uniqueness rule, a foreign-key rule, a required-field rule, or an append-only privilege enforces the rule in the store.
- Device firmware or vendor controller: the controller or sensor enforces the rule at the door, lock, or meter.
- Operational policy: a named human procedure, schedule, or review enforces the rule, and the system records the human act.

Section 5 counts primary layers. Supporting layers carry no count.

**Verification.** Test means a named scenario in a later test design passes or fails the statement. Inspection means a reviewer checks a named record set (model registry, hold register, export log, work order) against the statement. Monitor means a standing report or alert compares the statement against production records, with KPI-06 in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) (KPI-BA) for revocation latency and KPI-10 for audit completeness.

**Status.** Every row carries Proposed.

Checker note for parallel writers: Phase 03 writers produce sibling domain documents in the same run, and sibling paths stay unconfirmed until the phase gate. Writers link no sibling Phase 03 file from this catalogue, so this catalogue adds no transient broken-link risk of the batch. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 3. Invariant catalogue

### 3.1 Tenant isolation

| ID | Invariant statement (testable) | Aggregate owned | Primary enforcement layer | Supporting layers | Verification | Source BR / PROC refs | Status |
|---|---|---|---|---|---|---|---|
| INV-01 | Every Tenant, Site, Zone, LockerBank, and Compartment record MUST carry exactly one tenant identity at creation. A record MUST NOT reference a Site, Zone, Bank, or Compartment of a second tenant. A cross-tenant create, read, or update MUST fail and MUST write a security log entry naming both tenant identities and the actor. | Tenant; Facility | Database constraint | Domain code | Test | BR-25; PROC-01, PROC-02 | Proposed |
| INV-02 | Every Assignment, Reservation, Access Credential, and Door Command record MUST carry exactly one tenant identity, equal to the tenant identity of the assigned compartment and device. A credential or command presented for a compartment of a second tenant MUST fail validation and MUST write a security log entry. | Assignment; Reservation; Credential; Door Command | Database constraint | Domain code | Test | BR-25; PROC-04, PROC-06, PROC-09 | Proposed |
| INV-03 | Every Parcel Custody, Rental, Key Custody, IT Asset Custody, and Evidence Custody record MUST carry exactly one tenant identity, equal to the tenant identity of its compartment assignment. A custody event that names a compartment of a second tenant MUST fail and MUST write a security log entry. | Parcel; Rental; Key Custody; IT Asset; Evidence | Database constraint | Domain code | Test | BR-25; PROC-04 to PROC-08 | Proposed |
| INV-04 | Every billing record, audit event, export record, cache entry, message topic publication, log record, and backup set MUST scope to exactly one tenant. A read, write, export, or restore that crosses tenant scope MUST fail and MUST write a security log entry. | Billing; Audit Event Log; Export (cross-aggregate records) | Database constraint | Domain code; Operational policy | Monitor | BR-25; PROC-01, PROC-12, PROC-13 | Proposed |

### 3.2 Assignment and reservation

| ID | Invariant statement (testable) | Aggregate owned | Primary enforcement layer | Supporting layers | Verification | Source BR / PROC refs | Status |
|---|---|---|---|---|---|---|---|
| INV-05 | For one compartment and one time window, the system MUST hold at most one Assignment in an active state. A request that creates a second active Assignment with an overlapping window for the same compartment MUST be rejected and MUST return the compartment identity and the conflicting assignment identity. | Assignment (Facility compartment) | Database constraint | Domain code | Test | BR-01, BR-04; PROC-04, PROC-06 | Proposed |
| INV-06 | The system MUST assign only a compartment in ready, operational state that fits the item size class, supports the item class for the vertical, and meets the security level and charging capability the item class requires. The system MUST exclude a compartment in maintenance state, with a security-level mismatch, or without a required charging capability from selection. | Assignment | Domain code | Database constraint | Test | BR-01, BR-02; PROC-02, PROC-04, PROC-06, PROC-07 | Proposed |
| INV-07 | A Reservation MUST NOT open a door and MUST NOT transfer custody. A Reservation MUST convert to an Assignment at its window start or lapse at its window end, and the conversion or lapse MUST write an audit event. | Reservation | Domain code | Database constraint | Test | BR-04; PROC-06 | Proposed |
| INV-08 | A day-use Assignment MUST carry an expiry time. At expiry the Assignment MUST move to an expired state and the system MUST record the usage. The compartment MUST NOT return to assignable state until a door-closed and occupancy report or an inspection record confirms the compartment empty. | Assignment (Rental for day-use) | Domain code | Operational policy | Test | BR-05; PROC-06 | Proposed |
| INV-09 | A manual override MUST complete as a pair: the system MUST release the original Assignment, MUST create the replacement Assignment with a recorded reason, MUST log both assignments, and MUST notify each affected holder. A replacement Assignment in active state with no linked released original and reason MUST NOT exist. | Assignment | Domain code | Database constraint; Operational policy | Test | BR-03; PROC-04, PROC-06, PROC-11 | Proposed |
| INV-10 | One item identity MUST hold at most one open custody record in its own lifecycle at one time. The system MUST NOT open a second Parcel, Rental, Key, IT Asset, or Evidence custody record for the same item identity while the first record stays open in that lifecycle. A transfer MUST move holder responsibility inside the open record or chain, with a custody event that names giver and receiver. | Parcel; Rental; Key Custody; IT Asset; Evidence | Database constraint | Domain code | Test | BR-06 to BR-11; PROC-04, PROC-05, PROC-07 | Proposed |

### 3.3 Custody lifecycles stay distinct

| ID | Invariant statement (testable) | Aggregate owned | Primary enforcement layer | Supporting layers | Verification | Source BR / PROC refs | Status |
|---|---|---|---|---|---|---|---|
| INV-11 | The system MUST keep parcel, rental, key, IT asset, and evidence lifecycles, state sets, and custody events separate. The system MUST NOT implement one universal item lifecycle that governs the five lifecycles, and MUST NOT map a state or custody event of one lifecycle onto a state or event of a second lifecycle without a recorded mapping rule with a named maker and date. | Parcel; Rental; Key Custody; IT Asset; Evidence (joint rule) | Domain code | Database constraint; Operational policy | Inspection | BR-06, BR-09; PROC-05 to PROC-08 | Proposed |
| INV-12 | Parcel custody MUST start at confirmed deposit and MUST end at confirmed pickup or confirmed return to sender. Each parcel custody event MUST record the compartment identity and the hardware-reported door state at the event; a model with no door-state report records Unknown for that model (INV-24). A parcel event MUST NOT start or end on credential presentation or command issue alone. | Parcel | Domain code | Device firmware or vendor controller | Test | BR-07; PROC-04, PROC-05, PROC-08 | Proposed |
| INV-13 | Rental custody MUST start at confirmed access under an Assignment and MUST end at return release or at expiry release after inspection. Each rental custody event MUST record the holder, the compartment, and the release reason. A rental event MUST NOT start or end on reservation creation or command issue alone. | Rental | Domain code | Device firmware or vendor controller; Operational policy | Test | BR-08; PROC-06, PROC-08 | Proposed |
| INV-14 | Each key custody record MUST record the holder, the key identity, the issue time, and the return time. Parcel pickup rules MUST NOT govern key return, and key return MUST NOT close a parcel record. | Key Custody | Domain code | Database constraint | Test | BR-09; PROC-07, PROC-08 | Proposed |
| INV-15 | IT asset custody MUST start at recorded checkout and MUST end at recorded check-in. Checkout MUST record the holder, the asset identity, the condition, and the battery result (INV-23). Check-in MUST validate the condition, MUST release the compartment, and MUST log the event. Parcel or rental end rules MUST NOT close an IT asset custody record. | IT Asset | Domain code | Database constraint; Device firmware or vendor controller | Test | BR-10; PROC-07, PROC-08 | Proposed |
| INV-16 | Evidence registration MUST start the evidence custody chain. Each evidence access, transfer, tamper event, and release MUST append a custody record that names the actor, the item, the compartment, and the time. A clearance failure MUST write a denial record and MUST NOT write an access record. | Evidence | Domain code | Database constraint | Inspection | BR-11; PROC-04, PROC-07 | Proposed |
| INV-17 | On occupancy mismatch or disputed custody, the system MUST hold the affected compartment and item records in exception state, MUST NOT transfer custody through an automated step, and MUST route the case to the authorized custodian role for the item class. Custody transfer MUST stay blocked for the item until the custodian records a resolution. | Parcel; Rental; Key Custody; IT Asset; Evidence (Compartment state) | Domain code | Operational policy | Inspection | BR-12; PROC-07, PROC-11 (EX-04, EX-10) | Proposed |

### 3.4 Credentials

| ID | Invariant statement (testable) | Aggregate owned | Primary enforcement layer | Supporting layers | Verification | Source BR / PROC refs | Status |
|---|---|---|---|---|---|---|---|
| INV-18 | The system MUST issue an Access Credential only to an authenticated holder. Each credential MUST scope to one tenant and to one compartment or one named compartment set, and MUST carry a stated expiry time or a stated use count. Each issuance MUST write an audit event with issuer, holder, scope, and expiry rule. | Credential | Domain code | Database constraint | Test | BR-13; PROC-09 | Proposed |
| INV-19 | Revocation MUST invalidate the credential in the platform record at once, MUST terminate active sessions for that credential, and MUST log the revocation with actor and time. The system MUST NOT reactivate the same credential; a replacement credential carries a new identity. Source target, worded: the source requirement FR-024 states revocation effect as "at once" (carried in BR-14); writers keep that wording and set no numeric target in this catalogue. The measurable definition sits in KPI-06 in KPI-BA: elapsed time from revocation record timestamp to invalidation effective timestamp per credential, reported as median and 95th percentile over the monthly revocation cohort. The KPI-06 target value reads Unknown. Propagation of revocation to a device cache stays Unknown until the security ruling in INV-21 records a rule. | Credential | Domain code | Database constraint; Device firmware or vendor controller | Monitor | BR-14 (FR-024); PROC-09; KPI-06 in KPI-BA | Proposed |
| INV-20 | Five failed credential presentations MUST lock the credential for 30 minutes. Ten failed presentations MUST revoke the credential (INV-19). A successful presentation MUST reset the failure counter to zero before the next presentation counts. | Credential | Domain code | Database constraint | Test | BR-15 (FR-022); PROC-09 (EX-06) | Proposed |
| INV-21 | The system MUST NOT accept a credential at a device that cannot reach the platform record until the Compliance Officer (A13 function, with A12 review) records an offline limit. The offline acceptance limit, any cache validity window, and any queued-confirmation rule read Unknown. A door command MUST NOT issue on a cached credential with no platform validation in the Proposed default. | Credential; Door Command | Domain code | Device firmware or vendor controller | Test | BR-16; PROC-09 (EX-01, EX-06) | Proposed |
| INV-22 | A guest credential MUST scope to one compartment, MUST carry a time limit, MUST notify the host at issuance, and MUST log each use with holder and compartment identity. The guest duration value reads Unknown until tenant configuration sets the value. | Credential | Domain code | Database constraint | Test | BR-17 (FR-023); PROC-09 | Proposed |

### 3.5 Doors, devices, and physical confirmation

| ID | Invariant statement (testable) | Aggregate owned | Primary enforcement layer | Supporting layers | Verification | Source BR / PROC refs | Status |
|---|---|---|---|---|---|---|---|
| INV-23 | Where the assigned device class for a model and firmware version reports battery state, the system MUST deny IT asset checkout (INV-15) below 80 percent and MUST offer an alternative device at or above 80 percent where an alternative exists in inventory. Where hardware reports no battery state, the recorded battery result MUST read Unknown for that model and MUST NOT present Unknown as a pass. Battery reporting per model reads Unknown until the hardware compatibility record states the report capability; the battery check subject (requested asset or locker device) also reads Unknown pending the recorded decision. | IT Asset (checkout) | Domain code | Device firmware or vendor controller | Inspection | BR-18 (FR-032); PROC-07 | Proposed |
| INV-24 | The system MUST record a door operation complete only on observed door state from the device. A sent command and a device acknowledgement MUST NOT count as door opened or door closed. Deposit, pickup, rental handover, custody transfer, and check-in MUST NOT advance on software intent or acknowledgement alone. A door fault or jam MUST hold the step and MUST block a second command to the same door. After power or network restore, the system MUST reconcile each in-flight step from the hardware restore report plus an inspection record and MUST NOT complete a step from the pre-loss intent record alone. Where hardware reports no door state, the door result MUST record Unknown for that model and the step MUST route to an inspection record before any custody advance. | Door Command (Facility compartment door state) | Device firmware or vendor controller | Domain code | Monitor | BR-19; PROC-04 to PROC-08, PROC-10, PROC-11 (EX-03, EX-07) | Proposed |
| INV-25 | Each door command MUST carry a unique correlation identity and an expiry time. The system and the controller MUST reject a second actuation for one correlation identity. One correlation identity MUST cause at most one door actuation and at most one business effect (one deposit, pickup, custody, rental, or check-in record). A duplicate acknowledgment MUST reconcile to the single recorded effect. | Door Command | Domain code | Database constraint; Device firmware or vendor controller | Test | BR-20; PROC-04, PROC-11 (EX-05) | Proposed |
| INV-26 | The system MUST reject an expired door command and the controller MUST NOT actuate a door on an expired command, including a command delivered after its expiry time. The command expiry duration reads Unknown per device profile until the profile records the value. | Door Command | Device firmware or vendor controller | Domain code | Test | BR-20; PROC-11 (EX-05) | Proposed |
| INV-27 | A door step MUST complete only where the hardware-reported opened compartment identity equals the assigned compartment identity and the occupancy reading agrees with the recorded item state. A mismatch MUST block the completion record, MUST keep the item state unchanged, MUST freeze the compartment record, and MUST alert the Site Manager role with both compartment identities or both readings. | Assignment (Facility compartment occupancy) | Domain code | Device firmware or vendor controller; Operational policy | Monitor | BR-12; PROC-04 to PROC-08 (EX-02, EX-04) | Proposed |
| INV-28 | One controller MUST bind to one locker bank at a time. The system MUST NOT enable assignment to compartments behind a controller outside accepted state. Provisioning MUST complete only on a matching test result (test command outcome, door state report, occupancy report, telemetry record) for that firmware and protocol version, and each provisioning event MUST record the firmware version. The credential mechanism and sensor set per model read Unknown until the device profile records the values. | Device (Controller Binding; Facility bank) | Domain code | Database constraint; Device firmware or vendor controller; Operational policy | Inspection | PROC-03 (EX-01, EX-05, EX-07); BR-19 | Proposed |
| INV-29 | A compartment in maintenance state MUST NOT receive a new Assignment. The compartment MUST return to assignable state only on a Site Manager verification record plus post-repair hardware test readings; repair completion alone MUST NOT return the compartment to service. A live Assignment on a compartment withdrawn for maintenance follows INV-09 (override pair) or the return path in PROC-08. | Facility (Compartment); Maintenance Work Order | Domain code | Operational policy | Inspection | BR-02; PROC-02, PROC-10 | Proposed |

### 3.6 Emergency access, legal hold, retention, and audit

| ID | Invariant statement (testable) | Aggregate owned | Primary enforcement layer | Supporting layers | Verification | Source BR / PROC refs | Status |
|---|---|---|---|---|---|---|---|
| INV-30 | Emergency access MUST require two distinct authorized persons. The system MUST record a named authorizer, a second authorized person, a reason, and a time before actuation; MUST log door state before and after the opening; MUST write a custody-grade audit event; and MUST enter the action into post-action review by the Information Security Lead. One person MUST NOT complete an emergency opening alone. Status note: INV-30 unconditional dual control against EX-09 per-tenant variation stays Contradictory (CHG-07); this invariant tests to the Proposed dual-control default until the Information Security Lead ruling lands. The authorized-person list per tenant reads Unknown pending the recorded security decision. | Door Command (emergency type) | Operational policy | Domain code; Device firmware or vendor controller | Inspection | BR-23; PROC-11 (EX-09) | Proposed |
| INV-31 | The system MUST NOT delete or dispose of a custody, credential, audit, or evidence record that a legal hold covers, even where the retention period has elapsed or tenant offboarding has started. A disposal job MUST check the hold register at execution time. Disposal of a held record MUST require a recorded hold clearance plus a retention authorization (INV-32). Legal hold ownership and placement authority read Unknown pending the recorded compliance decision. | Evidence (Retention and Legal Hold record, cross-aggregate) | Domain code | Database constraint; Operational policy | Inspection | BR-21, BR-22, BR-26; PROC-07, PROC-13 | Proposed |
| INV-32 | The system MUST NOT delete a record before the retention schedule for the record data class and vertical permits deletion. Retention periods per vertical and data class (parcel, rental, key, IT asset, evidence, credential, audit, billing, telemetry) read Unknown until the Privacy and Compliance Specialist (A13) records the schedule. A disposal run with no schedule entry for its data class MUST block deletion for that class. Tenant offboarding deletion MUST follow the export, hold check, and per-class disposal record in BR-26. | Retention and Legal Hold record (cross-aggregate) | Operational policy | Domain code; Database constraint | Monitor | BR-21, BR-26; PROC-13 | Proposed |
| INV-33 | Evidence custody records MUST stay available for export with the full custody chain (registration, access, transfer, tamper, release) until the retention schedule authorizes disposal under INV-31 and INV-32. Each export MUST write a log record with actor, time, scope, and format. An export MUST NOT alter the exported chain. | Evidence | Domain code | Operational policy; Database constraint | Inspection | BR-22 (FR-040, FR-042); PROC-07, PROC-11, PROC-13 | Proposed |
| INV-34 | Custody events for parcel, rental, key, IT asset, and evidence records MUST be append-only. No application role MUST hold update or delete privilege on a logged custody event. A correction MUST write a compensating event that references the original event identity; the original event MUST stay unchanged. Evidence custody events MUST carry tamper-evident integrity protection, and an integrity check failure MUST raise a security alert. Audit completeness reporting follows KPI-10 in KPI-BA; the expected-event denominator reads Unknown in KPI-BA. | Audit Event Log (Custody Event Log) | Database constraint | Domain code; Operational policy | Monitor | BR-11; PROC-07, PROC-11 (FR-038, FR-042) | Proposed |
| INV-35 | Rental metering MUST start at the confirmed rental start and MUST stop at confirmed return or expiry release (INV-08, INV-13). Metering MUST NOT start on reservation creation, credential presentation, or command issue, and MUST NOT stop on command issue alone. Plan change timing, renewal timing, grace values, and failed-payment handling stay Policy values in BR-24 and carry no invariant value in this catalogue. | Rental (Metering record) | Domain code | Database constraint | Test | BR-24 (state-bearing slice); PROC-06, PROC-12 | Proposed |

## 4. Coverage checks

Writers record coverage for the mandatory Phase 03 topics and for the BR and PROC sets. Each topic traces to the INV rows named in the row text.

| Topic | INV rows | Source trace |
|---|---|---|
| Tenant isolation per aggregate | INV-01 platform and facility; INV-02 assignment, reservation, credential, command; INV-03 five custody lifecycles; INV-04 billing, audit, export, cache, message, log, backup | BR-25; PROC-01 to PROC-13 |
| One active assignment per compartment per window | INV-05; one open custody record per item in INV-10 | BR-01, BR-04; PROC-04, PROC-06 |
| Custody distinctness, no universal item lifecycle | INV-11 joint rule; INV-12 parcel; INV-13 rental; INV-14 key; INV-15 IT asset; INV-16 evidence | BR-06 to BR-11; PROC-04 to PROC-08 |
| Credential revocation effect and timing | INV-19 (FR-024 worded source target "at once", KPI-06 measurable pointer); INV-20 lockout; INV-21 offline Unknown | BR-14, BR-15, BR-16; PROC-09 |
| Battery threshold only where hardware reports | INV-23 (80 percent where reported, Unknown per model where not reported, check subject Unknown) | BR-18; PROC-07 |
| Door physical confirmation before custody advances | INV-24; mismatch gate in INV-27; per-lifecycle gates in INV-12, INV-13, INV-15 | BR-19; PROC-04 to PROC-08 |
| Duplicate command, no double effect | INV-25 | BR-20; EX-05 |
| Expired command rejection | INV-26 (duration Unknown per device profile) | BR-20; EX-05 |
| Emergency access dual control plus audit | INV-30 | BR-23; PROC-11, EX-09 |
| Legal hold blocks disposal (evidence) | INV-31; export-until-disposal in INV-33 | BR-21, BR-22, BR-26; PROC-13 |
| Retention and deletion per vertical, values Unknown | INV-32 (missing schedule entry blocks deletion) | BR-21, BR-26; PROC-13 |
| Audit append-only for custody events | INV-34; evidence chain in INV-16 | BR-11; PROC-07, PROC-11 |

Exception classes EX-01 to EX-10 trace as follows. EX-01 (offline device) traces to INV-21, INV-24, INV-28. EX-02 (wrong compartment) and EX-04 (occupancy mismatch) trace to INV-27 and freeze handling in INV-17. EX-03 (door jam) traces to INV-24. EX-05 (duplicate or stale command) traces to INV-25 and INV-26. EX-06 (credential failure) traces to INV-20. EX-07 (power or network loss) traces to INV-24 and INV-28. EX-08 (unclaimed item) carries no timing invariant: hold, reminder, grace, and auto-return values stay Contradictory and Unknown in PROC-CAT, and INV-08 governs release state with no hard-coded duration. EX-09 (emergency opening) traces to INV-30. EX-10 (damaged locker or disputed custody) traces to INV-17.

## 5. Enforcement-layer summary

Counts cover primary layers only. A row with a supporting device or operational layer counts in the primary layer cell.

| Primary enforcement layer | Primary count | INV IDs |
|---|---|---|
| Domain code | 24 | INV-06, INV-07, INV-08, INV-09, INV-11, INV-12, INV-13, INV-14, INV-15, INV-16, INV-17, INV-18, INV-19, INV-20, INV-21, INV-22, INV-23, INV-25, INV-27, INV-28, INV-29, INV-31, INV-33, INV-35 |
| Database constraint | 7 | INV-01, INV-02, INV-03, INV-04, INV-05, INV-10, INV-34 |
| Device firmware or vendor controller | 2 | INV-24, INV-26 |
| Operational policy | 2 | INV-30, INV-32 |
| Total | 35 | INV-01 to INV-35 |

Writers assign the device layer as primary at the two points where the controller holds the only enforcement moment: observed door state (INV-24) and late-delivered expired command rejection (INV-26). Writers assign operational policy as primary where a human procedure or a human-owned schedule governs the control: dual-person emergency access (INV-30) and the retention schedule (INV-32). Each catalogue row lists at least one supporting layer, and supporting layers carry no count in the table above.

## 6. BR conversion trace

| BR row | INV rows | Disposition |
|---|---|---|
| BR-01 | INV-05, INV-06 | Converts. Eligibility and single-active-assignment state carry the invariant. |
| BR-02 | INV-06, INV-29 | State-bearing slice converts (exclusion from selection and from maintenance state). Ranking order across remaining compartments stays Policy, Assumption grade in BR-CAT. |
| BR-03 | INV-09 | Workflow converts to pair-completeness state: no active replacement with no linked release and reason. |
| BR-04 | INV-07, INV-05 | Converts. Reservation state carries no door or custody effect. |
| BR-05 | INV-08 | Converts. Expiry state and compartment return gate carry the invariant. |
| BR-06 | INV-10, INV-11 | Converts. Lifecycle separation and single open record carry the invariant. |
| BR-07 | INV-12 | Converts. Parcel start and end events carry the invariant. |
| BR-08 | INV-13 | Converts. Rental start and end events carry the invariant. |
| BR-09 | INV-14 | Converts. Per-key record fields and rule separation carry the invariant. |
| BR-10 | INV-15 | Converts. Checkout and check-in events carry the invariant. |
| BR-11 | INV-16, INV-34 | Converts. Chain start, append duty, and append-only store carry the invariant. |
| BR-12 | INV-17, INV-27 | Converts. Exception freeze and mismatch gate carry the invariant. |
| BR-13 | INV-18 | Converts. Issuance scope, expiry, and log record carry the invariant. |
| BR-14 | INV-19 | Converts. Revocation state, session effect, and no-reactivation carry the invariant. |
| BR-15 | INV-20 | Converts. Counter, lockout, and revocation states carry the invariant. |
| BR-16 | INV-21 | Converts as a fail-closed Proposed default. The offline limit value stays Unknown. |
| BR-17 | INV-22 | Converts. Scope, host notice, and use log carry the invariant; duration value stays Unknown. |
| BR-18 | INV-23 | Converts where hardware reports battery state. Per-model reporting stays Unknown. |
| BR-19 | INV-24, INV-28 | Converts. Observed door state and provisioning match carry the invariant; per-model reporting stays Unknown. |
| BR-20 | INV-25, INV-26 | Converts. Correlation identity, single effect, and expiry carry the invariant. |
| BR-21 | INV-31, INV-32 | State-bearing slice converts (hold block and schedule gate). Period values stay Unknown. |
| BR-22 | INV-31, INV-33 | Converts. Export availability until disposal and export log carry the invariant. |
| BR-23 | INV-30 | Converts. Dual-person record, door-state log, and review entry carry the invariant. |
| BR-24 | INV-35 | State-bearing slice converts (metering start and stop at confirmed boundaries). Billing cycle, plan timing, renewal, and grace values stay Policy and Unknown. |
| BR-25 | INV-01, INV-02, INV-03, INV-04 | Converts. Per-aggregate tenant scope carries the invariant. |
| BR-26 | INV-31, INV-32 | Workflow converts to deletion preconditions: verified export, hold check, per-class disposal record. Period values stay Unknown. |

## 7. Open values and rulings

Writers hold these values Unknown or Contradictory. No invariant in this catalogue invents a value for an entry in this list.

| Item | Status | Owner role | Blocking effect |
|---|---|---|---|
| Offline credential limit, cache validity, queued confirmation (INV-21) | Unknown, fail-closed Proposed default | Compliance Officer (A13 function) with A12 review; ruling due before Phase 06 architecture content | Offline door authority stays denied in the Proposed default |
| Credential revocation numeric target (INV-19) | Unknown target; FR-024 worded source target "at once" kept; KPI-06 carries the measurable definition | Compliance Officer (A13 function) | INV-19 verifies through KPI-06 reporting with no numeric pass line |
| Battery reporting per model and firmware version; battery check subject (INV-23) | Unknown | IoT and Hardware Architect (A10) through the hardware compatibility record; Domain Expert with Embedded/IoT Engineer for the check subject | Checkout threshold registers Unknown for models with no battery report |
| Door state reporting per model and firmware version (INV-24) | Unknown | IoT and Hardware Architect (A10) | Custody advance for such models needs an inspection record |
| Door command expiry duration per device profile (INV-26) | Unknown | IoT and Hardware Architect (A10) through the device profile record | Expiry rejection rules hold; duration values stay unset |
| Retention periods per vertical and data class; legal hold ownership (INV-31, INV-32) | Unknown | Privacy and Compliance Specialist (A13) | Disposal for a class with no schedule entry stays blocked |
| Guest credential duration (INV-22) | Unknown, tenant configuration owns the value | Compliance Officer (A13 function) | Scope and logging invariants hold; duration tests wait for tenant values |
| Emergency authorizer list per tenant (INV-30) | Unknown | Security Engineer function with A12 review | Dual-person and audit invariants hold; roster tests wait for the list |
| Parcel hold, reminder, grace, auto-return timing (EX-08; no timing INV) | Contradictory source positions, values Unknown | Domain Expert with Product Manager | INV-08 and INV-12 carry state gates with no duration value |
| Total assignment priority order (BR-02 note) | Assumption | Domain Expert with Product Manager | INV-06 governs exclusion and eligibility; ranking order traces to Phase 04 requirements |

## 8. Evidence and status note

Writers mark each invariant Proposed at issue on 2026-12-15. Writers mark each source system, hardware capability per model, retention period, and numeric target Unknown where Section 7 records Unknown. Test evidence for this catalogue: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace INV-01 to INV-04 to BR-25. Writers trace INV-05 to INV-10 and INV-29 to BR-01 to BR-05 with the assignment slice of BR-02. Writers trace INV-11 to INV-17 to BR-06 to BR-12. Writers trace INV-18 to INV-22 to BR-13 to BR-17. Writers trace INV-23 to INV-27 to BR-18, BR-19, and BR-20, with PROC-03 support for INV-28. Writers trace INV-30 to BR-23, INV-31 to INV-33 to BR-21, BR-22, and BR-26, INV-34 to BR-11, and INV-35 to the state-bearing slice of BR-24. Writers trace process and exception references to PROC-01 to PROC-13 and EX-01 to EX-10 in PROC-CAT, and the KPI-06 and KPI-10 pointers to KPI-BA.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A6-domain-module-architect | Initial Phase 03 invariant catalogue INV-01 to INV-35 | Pending A13, A12, and A0 review |
