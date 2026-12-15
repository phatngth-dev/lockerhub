
= LockSys Hardware Compatibility Matrix (HW-MATRIX)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: HW-MATRIX - owner: A10-iot-hardware-architect - status: draft - evidence status: unknown_]]

Owner: A10-iot-hardware-architect. Reviewers: A6-domain-module-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Unknown for matrix claims. Process text in this matrix carries Proposed status. Approval record: none. Approver: Unknown. This document proves no product implementation and zero hardware capability.

Checker note for parallel writers: Phase 10 writers produce sibling documents in `docs/09-hardware/` in the same run. Writers reference sibling Phase 10 documents by label in words and link a sibling file after the Phase 10 gate confirms the sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths and freeze details in the source freeze manifest. Writers name sources in words in the body of this document and cite zero archive paths in the body.

== 1. Purpose and scope

A10 writes this matrix for Phase 10 activity 1. Activity 1 ties each capability to exact manufacturer, model, and firmware evidence, and keeps Unknown items Unknown. The companion hardware catalog (HW-CATALOG) defines candidate families HW-01 to HW-07, the eight-field evidence bar, and the path from candidate to verified capability. Readers trace the evidence bar to Section 1 of the consultant and vendor engagement plan (GOV-CONSULT) and device duties to DEV-001 to DEV-017 in the interface and device requirements catalogue (IFDEV-CAT).

Scope in: capability rows CAP-01 to CAP-14 in Section 3, row rules in Section 4, and the cell update procedure in Section 5. Scope out: candidate family evidence detail (HW-CATALOG), device and controller architecture, command protocol, MQTT contracts, telemetry and health, offline and reconnect behaviour, physical safety and emergency access, and the hardware test and acceptance plan. Sibling Phase 10 documents own each scope-out item under the labels in words in this paragraph.

Writers mint CAP-01 to CAP-14 in this matrix. The Phase 09 handoff Section 7 records per-model protocol evidence Unknown at Phase 10 entry. Each cell in Table 1 carries that entry position until Section 5 completes for the cell.

== 2. Reading rules

Writers apply five reading rules in this matrix:

- \_Title.\_ The matrix title names the record. Writers assert zero compatibility in the title, in a column header, and in a cell.
- \_Cell status.\_ Writers mark each capability cell Unknown. Unknown means evidence unavailable at HEAD on 2026-12-15 under the GOV-CONSULT Section 1 bar. A cell changes status under Section 5 with evidence attached.
- \_Proof source column.\_ Writers hold the proof source column empty by design in Table 1. An empty cell records absence of evidence. Section 5 fills the column with the evidence path in the same change as a filled capability cell.
- \_Offline default.\_ Writers hold offline credential support at Unknown with a fail-closed default in row CAP-10. Section 4.1 states the default.
- \_Biometrics gate.\_ Writers hold row CAP-14 under a separate necessity and privacy gate. Section 4.2 states the gate.

The matrix records device-reported capability per candidate family. Platform completion of a door step needs a sensor evidence set under IFDEV-CAT DEV-005 to DEV-008 and IFR-018. Device state and platform state stay distinct records.

== 3. Capability matrix

A10 scores each capability per candidate family in Table 1. The proof column names the artifact a filled cell needs. HW-01 to HW-07 carry the candidate family meanings from HW-CATALOG Table 1: three locker bank families, one RFID reader family, two controller families, and one secure element family.

\_Table 1. Capability by candidate family\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Capability*], [*Proof needed to fill a cell*], [*HW-01*], [*HW-02*], [*HW-03*], [*HW-04*], [*HW-05*], [*HW-06*], [*HW-07*], [*Proof source*]), [CAP-01 Door actuation], [Test record: command received, door motion observed, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-02 Latch sense], [Test record: latch state reported per door, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-03 Occupancy sense], [Test record: occupancy reported per compartment, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-04 Tamper / forced-open sense], [Test record: tamper or forced-open alert raised and delivered, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-05 Badge credential], [Credential method record: badge types accepted, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-06 PIN credential], [Credential method record: PIN issuance and validation path, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-07 QR/barcode credential], [Credential method record: QR or barcode formats accepted, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-08 RFID credential], [Credential method record: RFID types accepted, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-09 BLE credential], [Credential method record: BLE credential exchange, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-10 Offline credential support], [Offline behaviour record with A12 ruling, per model and firmware], [Unknown (fail-closed)], [Unknown (fail-closed)], [Unknown (fail-closed)], [Unknown (fail-closed)], [Unknown (fail-closed)], [Unknown (fail-closed)], [Unknown (fail-closed)], [], [CAP-11 Temperature / environment sense], [Sensor record: temperature or environment reporting where present, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-12 Firmware update], [Update record: field update and rollback path, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-13 mTLS certificate and key storage], [Key custody record: per-controller certificate generation, storage, and protection, per model and firmware], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [], [CAP-14 Biometric credential], [Separate necessity and privacy gate record under A13, plus per-model method record], [Unknown (separate gate)], [Unknown (separate gate)], [Unknown (separate gate)], [Unknown (separate gate)], [Unknown (separate gate)], [Unknown (separate gate)], [Unknown (separate gate)], [])]]

\_Footnote:\_ A cell fills only with model+firmware evidence attached. Writers attach the eight-field evidence pack from HW-CATALOG Section 4 and the per-function test record, and writers write the evidence path in the proof source column in the same change. A cell with zero attached evidence stays Unknown.

== 4. Row rules

=== 4.1 Offline credential support (CAP-10)

Writers hold CAP-10 at Unknown with a fail-closed default for each candidate family. The platform grants zero offline unlock authority absent manufacturer evidence for offline credential handling per model and firmware version, plus an A12 security ruling on credential issuance, activation, expiry, and revocation reach to an offline controller. GOV-CONSULT workstream CONS-06 carries those access-control questions to the CONS-01 evidence pack. The offline and reconnect behaviour sibling document owns the behaviour model past this default.

=== 4.2 Biometric credential (CAP-14)

Writers hold CAP-14 under a separate gate. A13 runs a necessity, privacy, storage, consent, and legal assessment before design work on a biometric method. GOV-CONSULT records zero raw biometric data storage by LockSys on the strength of a vendor claim. A vendor method record fills zero CAP-14 cell absent a gate record with jurisdiction, source, and date per assertion. Status per cell: Unknown.

=== 4.3 Credential methods (CAP-05 to CAP-09)

A10 asks each integrator for a credential method record per method row: accepted credential types, issuance path, validation path, and revocation handling per model and firmware version. A12 reviews each method row with A10. A cohort record for one credential type proves zero capability for a sister credential type. Writers keep platform credential lifecycle rules in the access module records and record zero lifecycle rule in this matrix.

=== 4.4 Firmware update and mTLS storage (CAP-12, CAP-13)

CAP-12 needs a field update record with rollback handling under GOV-CONSULT CONS-07 evidence. A10 records firmware version at provisioning and rejects a model with zero dated support statement under GOV-CONSULT risk VR-02. CAP-13 needs a key custody record per DEV-001 in IFDEV-CAT: one client certificate per controller, with generation, storage, and protection stated per model. HW-07 secure element evidence enters CAP-13 review with A12. Writers hold certificate periods, rotation windows, and acknowledgement deadlines at Unknown per GOV-CONSULT Section 1 until a test record fixes a value per model.

== 5. Update procedure

Writers propose a four-step update procedure in this section. Each step keeps status Proposed until an owner produces the named artifact.

+ A10 receives a CONS-01 evidence pack per HW row and firmware version with the eight fields in HW-CATALOG Section 4.
+ A10 records a sample-unit test result per capability row, with environment, unit identifier, date, tester role, and result. The hardware test and acceptance plan sibling document owns test detail. A6 reviews CAP-01 to CAP-04 rows. A12 reviews CAP-05 to CAP-10 and CAP-13 rows.
+ Writers change the cell status and write the evidence path in the proof source column in the same change. Writers update the matching HW-CATALOG row in the same change.
+ Reviewers A6, A12, and A0 review the change. The coordinator reruns `python3 docs/tools/check_docs.py` before a commit claim.

A partial pack fills zero cell. Writers record each missing field beside the row in Section 6 until step 3 completes.

== 6. Open items

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Item*], [*Status*], [*Owner role*], [*Next action*]), [Capability evidence per CAP row and HW column (door, latch, occupancy, tamper functions)], [Unknown], [A10 with A6 review], [Sample-unit test records per function under the hardware test and acceptance plan], [Credential method evidence per CAP-05 to CAP-09 row], [Unknown], [A10 with A12 review], [CONS-01 credential method records per method, model, and firmware version], [Offline credential position per CAP-10 cell], [Unknown (fail-closed)], [A10 with A12 ruling], [Manufacturer offline record plus A12 ruling; behaviour model in the offline sibling document], [Biometric gate record for CAP-14], [Unknown], [A13 with A10], [Necessity, privacy, storage, consent, and legal assessment per deployment jurisdiction], [Temperature sense presence per CAP-11 cell], [Unknown], [A10], [Sensor set statement per model in each CONS-01 pack], [Firmware update, rollback, support lifecycle, and mTLS key custody per CAP-12 and CAP-13 cells], [Unknown], [A10 with A12 review for CAP-13], [Update record under CONS-07; key custody record per DEV-001])]]

== Approval and change control

A10 owns this matrix and revises Table 1 per evidence pack. Reviewers A6, A12, and A0 record domain, security, and document objections in the change log. The sponsor approves vendor contracts under GOV-CONSULT Section 3. Approver name: Unknown at HEAD. Approval date: none recorded. Status stays draft until the sponsor records an approval with name and date.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A10 iot-hardware-architect], [First draft: CAP-01 to CAP-14 rows, HW-01 to HW-07 columns, fail-closed offline default, biometrics gate], [None recorded])]]
