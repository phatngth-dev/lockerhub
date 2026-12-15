---
id: DOM-VAR
title: LockSys Vertical-Specific Lifecycle Variations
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

# LockSys Vertical-Specific Lifecycle Variations (DOM-VAR)

Owner: A6-domain-module-architect. Reviewers: A9-data-multitenancy-architect, A5-enterprise-system-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

Readers use this document to model one lifecycle per vertical before requirements work assigns states per object class. Readers open the [vertical catalog](../01-product/vertical-catalog.md) for VERT-01 to VERT-14 with release class and approval status, the [business capability catalog](../01-product/business-capabilities.md) for CAP-01 to CAP-18, and the [module boundaries document](module-boundaries-and-dependencies.md) for MOD-01 to MOD-15 ownership with Rulings A to E. Readers open sibling state-machine files under `state-machines/` for state definitions per object class (Section 3).

## 1. No universal item lifecycle entity

Writers state the governing rule here plainly. LockSys holds no universal item lifecycle entity. Parcels, rental stays, keys, IT assets, and held evidence each carry a distinct lifecycle, a distinct state machine, a distinct retention rule, and a distinct closure condition. Writers reject a single generic item record with a shared status field across verticals. A requirement that needs a shared status field records a defect against this rule.

Writers use the parcel lifecycle (VERT-01) as the descriptive baseline in Section 2. The baseline serves description. The baseline grants no reuse claim to any other vertical. Each variation row names the differences from the baseline per dimension: assignment, custody, return, retention, and closure. A variation row with an empty difference cell means the dimension matches the baseline shape. Writers mark pattern reuse fit as Assumption or Unknown per row where the vertical catalog marks fit in the same way.

Writers separate five concepts in every lifecycle. Reservation reserves a compartment ahead of arrival. Assignment binds a compartment to an item or a stay at operation time. Occupancy records physical presence in the compartment confirmed by hardware. Access authorization grants a credential holder an open attempt. Custody records the accountable holder of the item. Pickup completion records hardware-confirmed removal plus door closure. Writers equate none of these five concepts with another concept. Software intent completes no physical step.

## 2. Lifecycle variation table

Writers record STEP labels from the vertical catalog for step order inside each lifecycle. Lifecycle process IDs PROC-01 to PROC-13 live in the business process catalog. Writers cite PROC labels in words where a row needs the canonical process. Hold timing values stay Contradictory (72 hour hold with grace against 7 day auto-return, C-58 family). Writers hard-code neither value.

| Vertical | Assignment differs from parcel baseline | Custody differs | Return differs | Retention differs | Closure differs | State machine | Retention and ownership Unknowns |
|---|---|---|---|---|---|---|---|
| VERT-01 Parcel delivery and pickup (baseline) | STEP-04 assigns at deposit time from a ready compartment pool; STEP-03 pre-registration may reserve ahead of arrival | Courier holds custody until hardware-confirmed deposit; recipient holds custody from pickup authorization until removal | Recipient pickup (STEP-08) closes the parcel event; staff return-to-sender path handles unclaimed parcels | Hold window governs storage; timing value Contradictory (C-58 family); parcel record retention period Unknown | Closure on confirmed pickup or confirmed return-to-sender collection; damage claim may stay open past pickup | SM-PARCEL Parcel; SM-DOOR Compartment; SM-CRED Credential; SM-ASSIGN Assignment | Hold and grace timing Unknown pending Domain Expert decision; post-closure record retention Unknown; owner MOD-05 |
| VERT-05 Rental and storage, short-term and long-term | STEP-04 reservation binds at booking time for a term; assignment may renew across term boundaries | Renter holds custody for the full term (hours to months); site manager oversight holds no custody | STEP-10 releases at term end, renewal, or extension; early release closes the stay | Stay record follows billing cycle; data retention on cancellation follows tenant policy per the rentals design record; period Unknown | Closure on term release plus settlement facts from MOD-10; subscription cancellation stands apart from stay release | SM-RENTAL Rental term; SM-ASSIGN Assignment and Reservation; SM-DOOR Compartment | Retention period on cancellation Unknown; owner MOD-09 for terms, MOD-15 for plan definitions (Ruling C in DOM-BOUND), MOD-10 for charges |
| VERT-04 Key management | STEP-04 absent in the vertical catalog row; assignment binds a tagged slot or hook at checkout (STEP-08) | Holder record per key movement (STEP-09); schedule windows gate custody periods | STEP-10 return validates the key and releases the slot assignment | Key location history retention period Unknown | Closure per movement on validated return; missing-key escalation stays open past the movement | SM-KEY Key custody; SM-CRED Credential; SM-ASSIGN Assignment | Retention period Unknown; schedule rule ownership sits with MOD-08 per the keys design record; owner MOD-08 |
| VERT-02 Workplace IT asset custody | STEP-04 assignment adds charging and battery constraints (battery at 80 percent or higher at checkout per the IT assets design record) | Custody transfers per handover (STEP-09) between IT Admin and employee; charging state tracks during custody | STEP-10 check-in validates condition, updates asset status, and releases the compartment | Asset record lives with the fleet registry; retention past disposal Unknown | Closure per checkout cycle on check-in; asset lifecycle continues across cycles | SM-ITASSET IT Asset custody; SM-CRED Credential; SM-ASSIGN Assignment | Retention past disposal Unknown; owner MOD-06 for assets, MOD-11 for service work orders (Ruling E in DOM-BOUND) |
| VERT-03 Evidence and custody storage | STEP-04 assignment matches security level and clearance per held item | Custody chain starts at registration (STEP-03); each access and transfer writes a signed custody event (STEP-09); custodian changes never close the chain | STEP-10 releases custody to the next authorized custodian or to a court-directed disposition; no recipient pickup pattern applies | Retention policy archives records; 7 year policy stated in the evidence design record (FR-041); legal hold overrides disposal | Closure on disposition record plus retention expiry; legal hold keeps closure open | SM-EVIDENCE Evidence custody chain; SM-CRED Credential; SM-ASSIGN Assignment | Certification and retention authority Unknown; owner MOD-07; compliance applicability record Unknown |
| VERT-06 Residential parcel rooms | Matches VERT-01 at a building site; site variant (Assumption fit per the vertical catalog) | Courier-to-resident custody matches the baseline | Recipient pickup matches the baseline | Hold timing inherits the C-58 contradiction; building operator handling duties Unknown | Matches the baseline | SM-PARCEL Parcel; SM-DOOR Compartment; SM-CRED Credential; SM-ASSIGN Assignment | Regulated mail handling applicability Unknown pending counsel; owner MOD-05 |
| VERT-07 Campus lockers | STEP-04 assignment runs on day or term rental patterns (Assumption reuse of MOD-09 per the vertical catalog) | Student or staff holds custody for the day or term period | STEP-10 releases at expiry or pickup; term-end sweep behavior Unknown | Retention follows rental terms; period Unknown | Closure on release plus settlement facts where billing applies (STEP-13) | SM-RENTAL Rental term; SM-ASSIGN Assignment; SM-DOOR Compartment | Sponsor priority Unknown; boundary with VERT-12 Unknown; owner MOD-09 |
| VERT-08 Retail pickup | STEP-03 manifest arrives from the store order system (Assumption mapping for the depositor role); STEP-04 assignment matches the baseline | Store holds custody until shopper pickup authorization | Recipient pickup matches the baseline | Hold timing inherits the C-58 contradiction; order record retention Unknown | Closure on shopper pickup or staff return to store stock; return-to-stock path Unknown | SM-PARCEL Parcel; SM-DOOR Compartment; SM-CRED Credential; SM-ASSIGN Assignment | Integration protocol Unknown; owner MOD-05 for parcels, MOD-14 for registration (Ruling D in DOM-BOUND) |
| VERT-09 Banking valuables custody (research) | STEP-04 assignment requires high-assurance compartments; hardware class Unknown | Dual-record custody per the vertical catalog (STEP-09); auditor-grade trails govern every movement | Return or withdrawal follows branch dual-control procedure; procedure record Unknown | Retention follows banking regulation; jurisdiction and period Unknown | Closure on dual-record withdrawal plus audit export (STEP-14) | SM-EVIDENCE Evidence custody chain, reused as a pattern candidate (fit Unknown); SM-CRED Credential | Regulation applicability, assurance level, and certification Unknown; owner candidate MOD-07 pattern; approval absent |
| VERT-10 Healthcare item transfer (research) | STEP-04 absent in the vertical catalog row; transfer lockers between clinical areas govern placement | Timed custody record per inter-department handover (STEP-03, STEP-09); clinical recipient mapping holds as Assumption | Retrieval at the receiving department closes the movement; exception path STEP-11 governs incidents | Retention follows clinical records duties; applicability Unknown | Closure per movement on confirmed retrieval; specimen handling sits outside LockSys scope | SM-EVIDENCE Evidence custody chain, reused as a pattern candidate (fit Unknown); SM-CRED Credential | Safety duties, refrigeration needs, and regulation applicability Unknown; evidence module fit unproven per the vertical catalog; owner Unknown |
| VERT-11 Government records and custody storage (research) | STEP-03 registration plus STEP-09 custody governance; long-hold assignment spans years | Agency custodian holds custody under retention rules; records officer mapping holds as Assumption | STEP-10 release follows retention schedule disposition; disposition authority Unknown | Retention schedule governs disposal; residency and environment duties Unknown | Closure on scheduled disposition plus exportable audit evidence (STEP-14); tenant offboarding (STEP-15) adds a second closure path | SM-EVIDENCE Evidence custody chain (fit Unknown); SM-RENTAL Rental term for storage spans; SM-CRED Credential | Procurement, residency, and compliance applicability Unknown; owner candidate MOD-07 with MOD-09 spans; approval absent |
| VERT-12 Education custody of devices and materials (unknown class) | Assignment patterns span MOD-06 device charging, MOD-09 term storage, and MOD-08 tagged storage per item class | Student borrower custody per term for devices and materials (STEP-09) | STEP-10 return at term end; STEP-12 maintenance covers device service | Retention follows institution terms; period Unknown | Closure per loan cycle on validated return | SM-ITASSET IT Asset custody and SM-RENTAL Rental term, applied per item class (fit Assumption); SM-KEY Key custody for laboratory keys | Boundary with VERT-07 campus storage Unknown; sponsor intent unrecorded; owner per item class (MOD-06, MOD-09, MOD-08) |
| VERT-13 Equipment and tools lending (unknown class) | Checkout pattern reuse from MOD-06 holds as Assumption per the vertical catalog; sized storage per tool class | Borrower custody against a checkout record (STEP-09) with condition notes | STEP-10 return records condition notes; damage path opens service work (STEP-12) | Loan record retention period Unknown | Closure per loan on validated return; damage investigation may stay open | SM-ITASSET IT Asset custody, reused as a pattern candidate (fit Assumption); SM-KEY Key custody tracking pattern; SM-MAINT Work Order | Dedicated module absent; owner candidate MOD-06 pattern with MOD-11 service; approval absent |
| VERT-14 Residual row (unknown class) | Unknown | Unknown | Unknown | Unknown | Unknown | None assigned | Writers assign a lifecycle after a source names a market with users and processes; owner Unknown |

## 3. State machine index (sibling files)

Writers index state machines by ID for cross-reference from this table. Sibling writers define each machine in files under `state-machines/` in this folder during the same phase. Writers record the IDs here as Proposed cross-references. A sibling file that mints a different ID supersedes the index entry at integration. Writers claim no sibling file content in this document.

| ID | State machine | Governs |
|---|---|---|
| SM-DOOR | Compartment physical and digital state | MOD-02 compartments: ready, assigned, occupied, fault, withdrawn; hardware confirmation separates physical state from software intent |
| SM-PARCEL | Parcel lifecycle | MOD-05 parcels: pre-registered, deposited, held, picked up, returned, claimed |
| SM-ITASSET | IT asset custody lifecycle | MOD-06 assets: registered, available, checked out, charging, in service, retired |
| SM-EVIDENCE | Evidence custody chain lifecycle | MOD-07 held items: registered, in custody, transferred, on hold, dispositioned, archived |
| SM-KEY | Key custody lifecycle | MOD-08 keys: registered, available, checked out, returned, missing, retired |
| SM-RENTAL | Rental term lifecycle | MOD-09 stays and subscriptions: reserved, active, renewed, released, cancelled |
| SM-CRED | Access credential lifecycle | MOD-04 credentials: issued, active, locked, revoked, expired; guest pass variant inside the same machine |
| SM-ASSIGN | Assignment and reservation lifecycle | MOD-03 assignments: reserved, assigned, overridden, released, expired |
| SM-MAINT | Work order lifecycle | MOD-11 orders: raised, assigned, scheduled, in progress, completed, verified (Ruling E in DOM-BOUND) |

Writers assign SM-DOOR to every vertical row: each vertical allocates physical compartments or slots before any item lifecycle runs. Writers assign SM-CRED wherever a holder presents a physical credential. Writers assign SM-ASSIGN wherever MOD-03 binds an item or a stay to a compartment. Tenant lifecycle (MOD-01) and billing charge lifecycle (MOD-10) run as platform machines in sibling files and govern no single vertical row.

## 4. Retention and ownership Unknowns

Writers list the load-bearing Unknowns per dimension. A named owner holds each Unknown. A requirement that assumes a value for any row records an Assumption with the owner role.

1. Hold timing (parcels, residential rooms, retail pickup): Contradictory between a 72 hour hold with grace and a 7 day auto-return (C-58 family). Owner: Domain Expert with the Product Manager. Affected state machines: SM-PARCEL exit conditions.
2. Evidence retention authority (VERT-03, VERT-09, VERT-11): the 7 year policy line sits in the evidence design record. Jurisdiction, certifying authority, and legal hold release authority record Unknown. Owner: counsel with MOD-07 domain review.
3. Healthcare transfer duties (VERT-10): timed custody needs, refrigeration, and validation duties record Unknown. Owner: domain research before any requirements lock.
4. Rental retention on cancellation (VERT-05, VERT-07): the rentals design record states data retention under policy on cancellation. The period and the anonymization rule record Unknown. Owner: A13 privacy review with MOD-09.
5. IT asset retention past disposal (VERT-02, VERT-12, VERT-13): fleet registry retention after asset retirement records Unknown. Owner: MOD-06 with tenant policy input.
6. Key history retention (VERT-04): location history retention period records Unknown. Owner: MOD-08 with site policy input.
7. Vertical approvals (VERT-01 to VERT-14): sponsor approval record absent for every row. Owners and lifecycle shapes stand Proposed until the sponsor records a name and date decision per row.

## Traceability and status note

Writers trace vertical rows VERT-01 to VERT-14, STEP-01 to STEP-15 step labels, release classes, and fit marks to the [vertical catalog](../01-product/vertical-catalog.md); capability traces CAP-01 to CAP-18 to the [business capability catalog](../01-product/business-capabilities.md); module ownership and Rulings A to E to the [module boundaries document](module-boundaries-and-dependencies.md); module identities MOD-01 to MOD-15 to the [module inventory](../_discovery/module-inventory.md); documented edges to the [dependency map](../_discovery/dependency-map.md); and contradiction IDs C-58 and C-39, C-40, C-43, C-44, C-62, and C-63 in words to the [contradiction log](../05-projects/locksys/10-maintenance/contradiction-log.md). Writers trace full source paths to the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers mark every variation row Proposed. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A6-domain-module-architect | Initial Phase 03 lifecycle variations VERT-01 to VERT-14 with SM-DOOR to SM-MAINT index | Pending A9, A5, and A0 review |
