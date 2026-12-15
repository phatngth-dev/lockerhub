
= LockSys Audit and Custody Data Model (DATA-AUDIT)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: DATA-AUDIT - owner: A9-data-multitenancy-architect - status: draft - evidence status: proposed_]]

Owner: A9-data-multitenancy-architect. Reviewers: A11-messaging-integration-architect, A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. A11 reviews event ordering and replay duties. A10 reviews device timestamp duties. A12 reviews hash-link and clearance duties. Status: draft. Evidence status: Proposed. Writers claim approval for zero rows. Approver: Unknown.

Checker note for parallel writers: Phase 08 writers produce sibling documents in the same run. Writers link sibling Phase 08 files from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns the gate check at integration before any commit claim.

== 1. Purpose and scope

A9 defines record guarantees, the custody event schema, the hash-link design, verification, and export contents for Phase 08. Readers use this document to grade each record class claim, to build the custody append path, and to verify a custody chain from an export bundle.

Writers take custody substance from the evidence custody state machine SM-EVIDENCE and EVT-07 in domain events and commands, signal and clock substance from the locker physical and digital state model, and export screen substance from the evidence custody chain frame 09 in the design screen set. Writers name sources in words. Readers find full source paths in the source freeze manifest.

Writers grade each claim from this set: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory. Writers collapse zero statuses. The tracked repository holds zero product implementation evidence. This document proves document discipline. This document proves zero running custody chain.

Companion document: telemetry and event storage defines the transactional and telemetry split. Custody and audit rows live in the transactional PostgreSQL store under Section 3 of the companion document.

== 2. Guarantee vocabulary

Writers use four terms with fixed meanings. Each term states a testable property. A claim names the term, the record class, and the evidence status.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Term*], [*Definition*]), [Immutable], [No principal can change a committed record. The bar covers application users, operators with database access, and automated jobs. A change requires a new record that references the prior record. Physical media destruction and lawful disposal under retention rules sit outside the term.], [Append-only], [The store accepts inserts through the platform API and blocks updates and deletes on the record class through database constraints, grants, and triggers. Correction takes a compensating record. An operator with direct database credentials faces a constraint block in addition to an application block.], [Tamper-evident], [Each record carries a cryptographic link to the prior record. Alteration, deletion, or reordering of a record in the chain breaks verification in Section 5. Tamper-evident detects change. Tamper-evident prevents zero changes.], [Auditable], [Complete records exist for review. Each record names actor, tenant scope, subject, action, and time. Retention keeps records available for the schedule period. Auditable claims completeness and availability and claims zero alteration resistance.])]]

Writers state one vocabulary rule: a document claims immutable for a record class after evidence shows constraint blocks, grant reviews, and restore tests cover operators and jobs. Writers claim zero immutable rows in this document. Writers grade each LockSys claim in Section 3.

== 3. LockSys claim per record class

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Record class*], [*Claim*], [*Mechanism (Proposed)*], [*Status*]), [Custody chain (custody\_event rows per evidence item, EVT-07)], [Append-only and tamper-evident through a hash-link design], [Inserts through the custody module; UPDATE and DELETE blocked through constraints and grants; prev\_hash and entry\_hash chain per item in Section 4; verification in Section 5], [Proposed. Hash algorithm: Assumption in Section 4 (Unknown pending A12 ruling)], [Audit log (platform security and business audit records: CMD-06, EVT-08, EVT-09, EVT-10, EVT-11, export logs, clearance denials)], [Append-only], [Inserts through platform modules; UPDATE and DELETE blocked through constraints and grants; corrections append new records referencing prior record IDs], [Proposed], [Operational logs (ingestion traces, job traces, diagnostic reads per the evidence module log surface)], [Auditable], [Complete records with actor, scope, and time; retention per schedule; alteration stays possible for operators under stated access control], [Proposed])]]

Writers state three claim notes:

+ Custody rows carry the strongest claim in the set, and custody rows carry zero immutable claim. An operator with superuser rights can alter stored bytes. The hash-link design detects alteration at verification. Detection covers the operator case. Prevention covers application and job cases through constraints and grants.
+ Audit rows carry append-only protection. Hash-link coverage for audit rows stays Unknown. A12 rules on audit hash-link scope with the custody algorithm ruling.
+ Operational logs carry auditable coverage. Operational logs support incident review. Operational logs prove zero custody facts. A custody dispute resolves through custody rows and inspection records, with operational logs as supporting evidence.

== 4. Custody event schema sketch

The custody module appends one custody\_event row per custody fact. Writers sketch fields here. A9 owns the final physical model in the Phase 08 physical data model document. Field types and indexes stay Proposed.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule*]), [custody\_event\_id], [Primary key. One ID per appended event.], [tenant\_id, facility\_id], [Tenant and site scope on each row. Row-level security scopes reads per tenant.], [evidence\_item\_id], [Item subject for the event. The chain orders per item.], [event\_type], [Registration, deposit, access, transfer, redeposit, condition note, tamper, emergency, freeze, disposition, release, disposal, export, or denial. Value set from SM-EVIDENCE transitions.], [actor\_id, giver\_id, receiver\_id], [Named actors per step. Giver and receiver populate on transfer rows.], [compartment\_id], [Assigned compartment where a locker move occurs. Null with a stated reason where zero locker move occurs.], [correlation\_id], [Business attempt identity joining authorization, command, ack, sensor evidence, and completion records per CMD-05 and EVT-07.], [command\_id, evidence\_refs], [Door command identity and joined evidence message IDs (EVT-01 to EVT-04) where hardware confirms the step.], [case\_number\_ref, description\_ref], [Case and description references from registration (FR-037 class).], [device\_time, server\_receipt\_time, committed\_at], [Device timestamp as reported, gateway receipt timestamp, and platform commit timestamp. Ordering follows committed\_at. Section 7 governs trust.], [prev\_hash, entry\_hash], [Hash-link fields from Section 4.1.], [signature\_ref], [Digital signature reference per FR-038 class. Signature scheme: Unknown pending A12 ruling (SM-EVIDENCE Section 7).], [compensates\_event\_id], [Prior event ID for a compensating correction row. Null on first-pass rows.], [legal\_hold\_flag], [Hold state snapshot at append time. Hold placement and release append hold events.])]]

=== 4.1 Hash-link fields

Each custody row carries:

- `prev_hash`: the entry\_hash value of the prior custody row for the same evidence item, in commit order. The first row for an item carries a stated genesis value. Genesis value: Assumption (a fixed zero value per item, pending A12 ruling).
- `entry_hash`: a hash over the canonical row content: item identity, event type, actors, compartment, correlation identity, committed\_at, prev\_hash, and signature reference. Hash algorithm: Assumption (SHA-256 over a canonical encoding, pending A12 ruling). Writers hold the algorithm as Unknown for approval purposes. SM-EVIDENCE states tamper-evident protection with zero algorithm named. Frame 09 renders the same position in words: sample hashes omitted, algorithm Assumption.

A9 states one concurrency rule: the custody module serializes appends per item through a per-item lock or a unique (evidence\_item\_id, chain\_sequence) constraint with chain\_sequence assigned at commit. Chain sequence gaps fail verification.

== 5. Verification procedure

An auditor verifies one item chain from stored rows or from an export bundle:

+ Load rows for one evidence\_item\_id in committed\_at order, and check chain\_sequence values run without gaps from the genesis row.
+ Recompute entry\_hash for each row from canonical content and the stored prev\_hash. Compare the recomputed value with the stored entry\_hash.
+ Check each prev\_hash equals the prior row entry\_hash. Check the genesis row prev\_hash equals the stated genesis value.
+ Check each transfer row names giver, receiver, item, compartment, and time. Check each hardware-confirmed row names joined evidence references.
+ Report pass, or report the first failing row with field and expected value. A failure proves alteration, deletion, reordering, or a chain fork. The procedure detects tamper. The procedure repairs zero rows.

Writers schedule verification as a periodic job per item class and as an export-time check. Verification job cadence and alert routing stay Unknown pending A12 and A13 rulings. ACT-11 holds visibility on verification failures.

== 6. Export bundle contents

Frame 09 (evidence custody chain screen) renders the export contract in sample form. Writers restate the frame content and grade each element Proposed:

- \_Chain records:\_ one row per custody event for the exported item, in commit order, with hash-link fields and signature references. Frame sample rows: registration at deposit, custody to vault locker, access for lab transfer, return to vault locker, and legal hold placed.
- \_Actor directory:\_ actor identities for giver, receiver, and authorizer roles in the chain, sufficient for a court reader to resolve actor IDs to named roles.
- \_Hold records:\_ legal hold placements and releases for the item, with ACT-11 record references. Frame disposal gate: retention expiry AND hold released AND ACT-11 record.
- \_Chain controls:\_ chain integrity stated as hash-linked records, legal hold state with disposal blocked under an active hold, and retention period per class with A13 as owner (period Unknown in Section 8).
- \_Export log entry:\_ recipient, format (PDF, CSV, or JSON per FR-040 class), exporting actor, and export time. The export appends an export log row before bundle release. PDF contents with embedded photos and signatures carry Contradictory status pending a ruling on FR-040 scope (see the evidence module open decisions).

Export writes a signed bundle per the frame. Bundle signing scheme: Unknown pending A12 ruling. Export generation supports web office and CLI paths per FR-040. Export moves zero items and changes zero custody state.

== 7. Clock trust

A10 and A11 state one clock rule, graded Proposed:

- Device timestamps are untrusted. A controller clock can drift, reset after power loss, or carry skew beyond tolerance. Tolerance stays Unknown per device class.
- Server receipt time is authoritative for ordering, expiry, and freshness decisions. The gateway stamps each device report at receipt. The platform stamps each committed row at commit.
- Each custody row stores device\_time beside server\_receipt\_time and committed\_at. Custody order follows committed\_at and chain sequence. Device time serves forensic comparison and serves zero ordering duty.
- A skew flag on a device routes the device to ACT-10 review. A skew flag extends zero command lifetime, zero credential lifetime, and zero custody deadline.

Writers state the evidence consequence: a custody dispute compares device times across reports for sequence plausibility and resolves through committed order, joined evidence, and inspection records. Device time alone resolves zero disputes.

== 8. Open decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*\#*], [*Decision*], [*Owner role*], [*Impact*]), [1], [Hash algorithm, canonical encoding, genesis value, and signature scheme], [A12-security-architect with A13], [Section 4.1 fields stay Assumption; Section 3 custody claim stays Proposed], [2], [Audit log hash-link scope and verification cadence], [A12 with A11 input], [Section 3 audit claim and Section 5 schedule], [3], [Retention period per record class and legal hold placement process], [A13 with ACT-07 custodian role], [Section 6 disposal gate values Unknown], [4], [Export bundle signing scheme and PDF content scope (photos, signature placement)], [A12 with A13 and ACT-07], [Section 6 bundle status; FR-040 scope Contradictory], [5], [Clock skew tolerance per device class and skew flag threshold], [A10 with A11 and A12], [Section 7 tolerance Unknown], [6], [Per-item append serialization mechanism under concurrent transfers], [A9 with A11], [Section 4.1 concurrency rule])]]

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero rows.

== 9. Traceability

Writers trace custody append rules, compensating corrections, and disposal gates to SM-EVIDENCE states and transitions, commands CMD-03 to CMD-05 and CMD-09, and event EVT-07. Writers trace registration, custody tracking, clearance, export, retention, and audit duties to FR-037 to FR-042 classes as cited in SM-EVIDENCE. Writers trace guaranteed vocabulary to Phase 08 Activity 6. Writers trace bundle contents to frame 09 sample rows and controls. Writers claim zero implementation, zero verification run, and zero export generation from a citation.

== 10. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A9-data-multitenancy-architect], [Initial Phase 08 draft: guarantee vocabulary, graded claims, custody schema sketch, hash-link fields, verification procedure, export bundle, clock trust], [])]]
