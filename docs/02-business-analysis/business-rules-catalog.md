---
id: BR-CAT
title: LockSys Business Rules Catalog
status: draft
owner: A4-requirements-engineer
reviewers:
  - A13-privacy-compliance-specialist
  - A0-documentation-architect
source_baseline:
  repository_commit: "9a8e1828fbfc5ea36f1cbb7d43932b490d731dea"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Business Rules Catalog

Status: Proposed. The Requirements Engineer (A4) owns this catalog. The Privacy and Compliance Specialist (A13) and the Documentation Architect (A0) review this catalog. No rule in this catalog carries Approved status. A rule gains Approved status only through a decision record with a named maker and a date in the canonical decision log. This catalog proves no product implementation.

## Purpose and scope

Writers use this catalog to state LockSys business rules in testable form for Phase 02. Each rule names one obligation, one Accountable owner role, one source in words, and the Phase 02 processes the rule affects. Phase 03 turns each rule into domain states and lifecycles. Phase 04 traces each rule to system requirements.

Writers take assignment, custody, credential, and billing substance from the [end-to-end system design discovery](../05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md) domain rules section and from the [software requirements specification](../05-projects/locksys/01-requirements/srs.md), Section 6.3 to Section 6.10 and Section 6.6 for IT assets. Writers take owner roles from the [decision rights and RACI](../00-governance/decision-rights-and-raci.md). Writers take term meanings from the [canonical LockSys glossary](../05-projects/locksys/00-governance/glossary.md) and the [business glossary extension](business-glossary.md). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

## How to read this catalog

**Type.** Invariant states a condition that holds at all times. Policy states a limit or threshold an owner sets. Workflow states obligations across a sequence of steps. State states a condition on a named record or device state.

**Owner.** The owner column names the single Accountable role from the RACI matrix for the decision class. The Accountable role approves changes to the rule. Consulted roles advise the Accountable role and hold no approval right over the rule.

**Status.** Every rule carries status Proposed. Writers keep Unknown values Unknown inside the rule statement. A Proposed rule with an Unknown value does not approve the value.

**Processes.** PROC labels name Phase 02 processes in words:

| Label | Process |
|---|---|
| PROC-ONBOARD | Tenant onboarding |
| PROC-DEPLOY | Locker deployment and provisioning |
| PROC-DEPOSIT | Item deposit |
| PROC-PICKUP | Recipient pickup |
| PROC-RENT | Rental and reservation |
| PROC-CUSTODY | Custody transfer |
| PROC-RETURN | Returns |
| PROC-CRED | Credential lifecycle |
| PROC-MAINT | Maintenance |
| PROC-INCIDENT | Incident and emergency handling |
| PROC-BILL | Billing |
| PROC-OFFBOARD | Tenant offboarding |

Checker note for parallel writers: Phase 02 writers produce sibling documents in the same run. The process catalog writer mints numeric process identifiers. A0 reconciles each PROC label here to the numeric identifier at the phase gate. Writers link no sibling Phase 02 file from this catalog until the gate confirms the sibling path. Link checks on sibling files stay transient during the parallel run.

## 1. Compartment assignment

| ID | Statement (testable form) | Type | Owner (Accountable role) | Source (in words) | Affected processes | Status |
|---|---|---|---|---|---|---|
| BR-01 | The system MUST assign only a compartment that is operational, fits the item size class, and supports the item class for the vertical. | Invariant | Product Owner | SRS assignment requirements FR-012 and FR-013; discovery assignment rules | PROC-DEPOSIT, PROC-RENT, PROC-CUSTODY | Proposed |
| BR-02 | The system MUST exclude compartments in maintenance, with a security-level mismatch, or without a required charging capability before the system ranks remaining compartments by reservation and zone preference. | Policy | Product Owner | SRS assignment requirements FR-013 and FR-014; discovery assignment rules. The total priority order stays an Assumption in discovery. | PROC-DEPOSIT, PROC-RENT | Proposed |
| BR-03 | On manual override the system MUST release the original assignment, create the replacement assignment with a recorded reason, log both assignments, and notify affected holders. | Workflow | Product Owner | SRS assignment requirement FR-017; discovery assignment rules | PROC-DEPOSIT, PROC-RENT, PROC-INCIDENT | Proposed |
| BR-04 | A reservation MUST NOT open a door and MUST NOT transfer custody. A reservation converts to an assignment at its start or lapses at its window end. | State | Product Owner | SRS assignment requirement FR-015; discovery assignment rules | PROC-RENT | Proposed |
| BR-05 | A day-use assignment MUST carry an expiry time. The system MUST release the compartment at expiry and MUST record the usage. | State | Product Owner | SRS assignment requirement FR-016; discovery assignment rules | PROC-RENT, PROC-BILL | Proposed |

## 2. Custody separation

| ID | Statement (testable form) | Type | Owner (Accountable role) | Source (in words) | Affected processes | Status |
|---|---|---|---|---|---|---|
| BR-06 | The system MUST keep parcel, rental, key, IT asset, and evidence lifecycles, states, and custody events separate. No writer maps one lifecycle onto another without a recorded rule. | Invariant | Product Owner | Project context risk notes on separate vertical workflows; discovery custody rules | PROC-CUSTODY, PROC-DEPOSIT, PROC-PICKUP, PROC-RENT, PROC-RETURN | Proposed |
| BR-07 | Parcel custody starts at confirmed deposit and ends at confirmed pickup or confirmed return to sender. The system MUST record the compartment and the door state at each custody event. | Workflow | Product Owner | SRS parcel requirements FR-025 to FR-029; discovery parcel journey | PROC-DEPOSIT, PROC-PICKUP, PROC-RETURN | Proposed |
| BR-08 | Rental custody starts at confirmed access under an assignment and ends at return release or expiry release after inspection. The system MUST record the holder, the compartment, and the release reason. | Workflow | Product Owner | SRS rental requirements FR-049 to FR-054; discovery rental journey | PROC-RENT, PROC-RETURN | Proposed |
| BR-09 | The system MUST record holder, key identity, issue time, and return time per key. Parcel pickup rules MUST NOT govern key return. | Workflow | Product Owner | SRS key management requirements FR-043 to FR-048; project context risk notes on separate workflows | PROC-CUSTODY, PROC-RETURN | Proposed |
| BR-10 | IT asset custody starts at recorded checkout and ends at recorded check-in. Checkout MUST record holder, asset identity, condition, and battery result. Check-in MUST validate condition, release the compartment, and log the event. | Workflow | Product Owner | SRS IT asset requirements FR-032 and FR-033; discovery IT asset journey | PROC-CUSTODY, PROC-DEPOSIT, PROC-RETURN | Proposed |
| BR-11 | Registration MUST start the evidence custody chain. Every access, transfer, tamper event, and release MUST append a custody record. No role MUST modify a logged custody record. | Invariant | Privacy and Compliance Specialist (A13) | SRS evidence requirements FR-037, FR-038, and FR-042; discovery custody chain rules | PROC-CUSTODY, PROC-DEPOSIT, PROC-PICKUP, PROC-INCIDENT | Proposed |
| BR-12 | On occupancy mismatch or disputed custody the system MUST hold the affected compartment record in exception, MUST NOT transfer custody automatically, and MUST route the case to an authorized holder for resolution. | Workflow | Product Owner | Project context exception list for disputed custody and occupancy mismatch | PROC-CUSTODY, PROC-INCIDENT | Proposed |

## 3. Credentials

| ID | Statement (testable form) | Type | Owner (Accountable role) | Source (in words) | Affected processes | Status |
|---|---|---|---|---|---|---|
| BR-13 | The system MUST issue a credential only to an authenticated holder, scoped to one tenant and one compartment or compartment set, with a stated expiry or use count. The system MUST log issuance. | Policy | Compliance Officer (A13 Privacy and Compliance Specialist) | SRS access and credential requirements FR-018 to FR-024; discovery credential lifecycle | PROC-CRED, PROC-DEPOSIT, PROC-PICKUP, PROC-RENT | Proposed |
| BR-14 | Revocation MUST invalidate the credential in the platform record at once, MUST terminate active sessions for that credential, and MUST log the revocation. The system MUST NOT reactivate the same credential. | State | Compliance Officer (A13 Privacy and Compliance Specialist) | SRS access requirement FR-024; discovery guest and revocation rules | PROC-CRED | Proposed |
| BR-15 | Five failed presentations MUST trigger a 30 minute lockout. Ten failed presentations MUST trigger permanent revocation. A successful presentation MUST reset the failure counter. | Policy | Compliance Officer (A13 Privacy and Compliance Specialist) | SRS access requirement FR-022; discovery credential rules | PROC-CRED | Proposed |
| BR-16 | No offline credential limit is approved in this catalog. Until the Compliance Officer records a limit, the system MUST NOT accept a credential at a device that cannot reach the platform record. | Policy | Compliance Officer (A13 Privacy and Compliance Specialist) | Discovery open question on offline credential presentation; discovery surface inventory marks offline presentation Unknown | PROC-CRED, PROC-DEPOSIT, PROC-PICKUP | Proposed |
| BR-17 | The system MUST scope a guest credential to one compartment, MUST limit access in time, MUST notify the host, and MUST log each use. Writers record the duration value as Unknown until tenant configuration sets it. | Policy | Compliance Officer (A13 Privacy and Compliance Specialist) | SRS access requirement FR-023; discovery guest credential rules | PROC-CRED, PROC-DEPOSIT, PROC-PICKUP | Proposed |

## 4. Physical state and device commands

| ID | Statement (testable form) | Type | Owner (Accountable role) | Source (in words) | Affected processes | Status |
|---|---|---|---|---|---|---|
| BR-18 | Where the assigned device class reports battery state, the system MUST deny IT asset checkout below 80 percent and MUST offer an alternative device at or above 80 percent. Where hardware reports no battery state, writers record the threshold result as Unknown for that model. | Policy | Product Owner | SRS IT asset requirement FR-032 (checkout with battery at or above 80 percent); discovery IT asset journey. Battery reporting per model stays a hardware compatibility record under the IoT and Hardware Architect (A10). | PROC-CUSTODY, PROC-DEPOSIT | Proposed |
| BR-19 | The system MUST record a door operation complete only on observed door state from the device. A sent command and a device acknowledgement MUST NOT count as door opened or door closed. Where hardware reports no door state, writers record the door result as Unknown for that model. | State | IoT and Hardware Architect (A10) | Project context physical concepts and unlock risk notes; discovery kiosk door confirmation steps. Door opening depends on hardware capability per model. | PROC-DEPOSIT, PROC-PICKUP, PROC-RETURN, PROC-MAINT | Proposed |
| BR-20 | Each door command MUST carry a unique correlation identity and an expiry. The system MUST reject an expired command and MUST NOT actuate a door twice for one correlation identity. | Policy | IoT and Hardware Architect (A10) | Project context risk notes on physical unlock commands, stale commands, and duplicate handling | PROC-DEPOSIT, PROC-PICKUP, PROC-INCIDENT, PROC-MAINT | Proposed |

## 5. Retention, emergency access, billing, and tenant isolation

| ID | Statement (testable form) | Type | Owner (Accountable role) | Source (in words) | Affected processes | Status |
|---|---|---|---|---|---|---|
| BR-21 | The system MUST NOT delete a custody, credential, or audit record before the retention schedule for its data class permits deletion and no legal hold covers the record. Retention periods stay Unknown until the Privacy and Compliance Specialist (A13) records the schedule. | Policy | Privacy and Compliance Specialist (A13) | RACI row for data protection and retention; discovery open question on evidence retention periods | PROC-OFFBOARD, PROC-CUSTODY | Proposed |
| BR-22 | Evidence custody records MUST remain available for export with the full custody chain until the retention schedule authorizes disposal. The system MUST log each export. | Policy | Privacy and Compliance Specialist (A13) | SRS evidence requirements FR-040 and FR-042; discovery custody chain rules | PROC-CUSTODY, PROC-OFFBOARD | Proposed |
| BR-23 | Emergency access MUST require two distinct authorized persons. The system MUST record a reason before actuation, MUST log door state before and after, and MUST enter the action into post-action review by the Information Security Lead. | Policy | Information Security Lead | RACI row for emergency access and break-glass procedure; project context exception list for emergency opening | PROC-INCIDENT, PROC-CUSTODY, PROC-MAINT | Proposed |
| BR-24 | Metering MUST start at the confirmed rental start and MUST stop at confirmed return or expiry release. The system MUST raise invoice generation at the billing period close, MUST apply a plan upgrade at once, and MUST defer a downgrade to the next billing cycle. Auto-renewal, reminders, failed renewal handling, and a grace period apply under the rental requirements; writers record the timing values as Unknown. | Workflow | Finance Lead | SRS rental requirements FR-050 to FR-054 and billing requirements FR-055 to FR-060; discovery billing cycle rules | PROC-RENT, PROC-BILL, PROC-RETURN | Proposed |
| BR-25 | Every tenant record, credential, door command, export, cache entry, message topic, log, and backup MUST scope to one tenant. A read or write that crosses tenant scope MUST fail and MUST create a security log entry. | Invariant | Compliance Officer (A13 Privacy and Compliance Specialist) | Project context multi-tenancy risk notes; canonical glossary tenant entry | PROC-ONBOARD, PROC-CRED, PROC-BILL, PROC-OFFBOARD | Proposed |
| BR-26 | Before tenant offboarding deletion, the system MUST complete the tenant export, MUST confirm legal hold status, and MUST record disposal per record class against the retention schedule. | Workflow | Privacy and Compliance Specialist (A13) | RACI row for data protection and retention; project context workflow list for tenant offboarding and data retention | PROC-OFFBOARD | Proposed |

## Open values and rulings

Writers hold these values Unknown. No Phase 02 document invents a value for an entry in this list.

- Offline credential acceptance limit (BR-16). Owner: Compliance Officer (A13). Pending a security ruling.
- Battery state reporting per hardware model and firmware version (BR-18). Owner: IoT and Hardware Architect (A10), through the hardware compatibility record.
- Door state reporting per hardware model and firmware version (BR-19). Owner: IoT and Hardware Architect (A10).
- Retention periods per data class, including evidence (BR-21 and BR-22). Owner: Privacy and Compliance Specialist (A13).
- Guest credential duration (BR-17) and renewal and grace timing values (BR-24). Owners: Compliance Officer (A13) and Finance Lead.
- Total assignment priority order across competing modes (BR-02 note). Discovery records the order as an Assumption pending an owner decision.
- Parcel hold, reminder, grace, and auto-return timing values. Discovery records a timing conflict and holds both positions open. Writers hard-code no timing value from either position.

## Traceability and status note

Writers trace BR-01 to BR-05 to SRS assignment requirements FR-012 to FR-017. Writers trace BR-07 and BR-09 to FR-025 to FR-029 and FR-043 to FR-048. Writers trace BR-10 and BR-18 to FR-031 to FR-036, Section 6.6 of the SRS. Writers trace BR-11 and BR-22 to FR-037 to FR-042. Writers trace BR-13 to BR-17 to FR-018 to FR-024. Writers trace BR-24 to FR-049 to FR-060. Writers trace every owner role to one Accountable cell in the [decision rights and RACI](../00-governance/decision-rights-and-raci.md): Product Owner for business rules, Compliance Officer (A13) for access policy, Privacy and Compliance Specialist (A13) for retention, IoT and Hardware Architect (A10) for hardware compatibility, Information Security Lead for emergency access, and Finance Lead for pricing and billing.

Writers mark every rule Proposed. Writers mark the offline limit, the retention periods, the guest duration, the renewal timings, and the per-model hardware reporting values Unknown. Writers mark the assignment priority order Assumption. Test evidence for this catalog: none. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A4-requirements-engineer | Initial Phase 02 catalog, BR-01 to BR-26 | Pending A13 and A0 review |
