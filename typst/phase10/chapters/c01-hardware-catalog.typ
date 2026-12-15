
= LockSys Hardware Catalog (HW-CATALOG)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: HW-CATALOG - owner: A10-iot-hardware-architect - status: draft - evidence status: unknown_]]

Owner: A10-iot-hardware-architect. Reviewers: A6-domain-module-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Unknown for catalog claims. Process text in this catalog carries Proposed status. Approval record: none. Approver: Unknown. This document proves no product implementation and zero hardware capability.

Checker note for parallel writers: Phase 10 writers produce sibling documents in `docs/09-hardware/` in the same run. Writers reference sibling Phase 10 documents by label in words and link a sibling file after the Phase 10 gate confirms the sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths and freeze details in the source freeze manifest. Writers name sources in words in the body of this document and cite zero archive paths in the body.

== 1. Purpose and scope

A10 writes this catalog for Phase 10 activity 1. Activity 1 builds the hardware catalog with manufacturer, model, controller revision, firmware, protocol, SDK or API, certifications, and proof source per item, and keeps Unknown items Unknown. The companion hardware compatibility matrix (HW-MATRIX) records capability per candidate family. Readers trace the evidence bar to Section 1 of the consultant and vendor engagement plan (GOV-CONSULT), device duties to DEV-001 to DEV-017 in the interface and device requirements catalogue (IFDEV-CAT), the device layer proposal to Section 7 of the platform API and device layer design, and the context placement to the system context (ARCH-CTX).

Scope in: candidate hardware families in Section 3, the eight-field evidence bar in Section 4, physical concepts per model in Section 5, and the path from candidate to verified capability in Section 6. Scope out: device and controller architecture, device lifecycle and provisioning, device identity and key management, command protocol, MQTT topic and payload contracts, telemetry and health, offline and reconnect behaviour, physical safety and emergency access, and the hardware test and acceptance plan. Sibling Phase 10 documents own each scope-out item under the labels in words in this paragraph.

A10 records the Phase 09 handoff Section 7 hardware position as an entry input: per-model protocol evidence stays Unknown, and each device capability claim needs manufacturer, model, firmware, and protocol evidence or stays Unknown. This catalog applies that entry rule per row.

== 2. Reading rules

Writers apply four reading rules in this catalog:

- \_Status split.\_ Writers mark each catalog claim Unknown. Writers mark process text in Sections 4 to 6 Proposed. A Proposed process rule states a target for evidence work and claims zero implementation evidence and zero hardware evidence.
- \_Candidate names.\_ Writers record candidate names as source claims from the constitution and the platform plan materials in words. A candidate name creates zero procurement decision, zero integration commitment, and zero capability claim. Readers treat each HW row as a candidate for evaluation under GOV-CONSULT.
- \_Unknown meaning.\_ Writers use Unknown for evidence unavailable at HEAD on 2026-12-15. A10 records the missing evidence field beside each claim per GOV-CONSULT Section 1.
- \_Upgrade rule.\_ Writers fill a catalog field at the evidence bar in Section 4 with a proof source a reader can open. A field without that evidence stays Unknown.

== 3. Candidate hardware families

A10 records seven candidate families in Table 1. Writers take the candidate names from source records in words: locker families MetroClick, Gantner, and LocknCharge; the Zebra FX9600 RFID reader; STM32F4 and EFR32 controller families; and the ATECC608B secure element. The candidate name cell records a source claim. Writers hold each remaining evidence cell at Unknown. Sources record two spellings for one locker vendor, LocknCharge and LocknChg. Writers preserve both spellings in Table 1 and hold the vendor spelling at Unknown.

\_Table 1. Candidate hardware families\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*HW ID*], [*Family*], [*Item type*], [*Candidate name (source claim)*], [*Manufacturer*], [*Exact model*], [*Controller revision*], [*Firmware*], [*Protocol*], [*SDK/API*], [*Certifications*], [*Proof source*], [*Support lifecycle*]), [HW-01], [Locker bank family], [Locker bank], [MetroClick (source claim; platform plan materials also name a MetroClick tablet at the kiosk)], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [HW-02], [Locker bank family], [Locker bank], [Gantner (source claim)], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [HW-03], [Locker bank and charging locker family], [Locker bank], [LocknCharge (source claim; sources also record spelling LocknChg; spelling Unknown)], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [HW-04], [RFID reader family], [Reader], [Zebra FX9600 (source claim)], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [HW-05], [Controller family], [Controller], [STM32F4 (source claim)], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [HW-06], [Controller family], [Controller], [EFR32 (source claim)], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [HW-07], [Secure element family], [Secure element], [ATECC608B (source claim)], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown], [Unknown])]]

Writers record three family notes for reviewers:

+ HW-05 and HW-06 name controller component families from source records. A component family name proves zero board product, zero controller revision, and zero firmware. A10 needs an integrator or manufacturer record with an exact controller product per HW row.
+ HW-07 names a secure element component from source records. A component name proves zero key storage design, zero certificate custody design, and zero controller integration. A12 reviews secure element evidence with A10 before HW-MATRIX milestone CAP-13 carries a filled cell.
+ HW-01 to HW-03 name locker families with zero model names in tracked records. A family name creates zero bank, cabinet, compartment, or door count. Section 5 lists the per-model questions behind each count.

== 4. Evidence bar

GOV-CONSULT Section 1 sets the vendor evidence bar. A10 applies the bar to each vendor claim. A claim with a missing field stays Unknown, and A10 records the missing field beside the claim. Each vendor claim carries eight fields:

+ Manufacturer legal name and model name.
+ Controller revision.
+ Firmware version and protocol version, plus SDK or API version where the vendor ships an SDK.
+ Document title, version number, and publication date, with the issuing organisation named.
+ Each tested function, listed one row per function (for example occupancy detection, door state reporting, tamper alert, power health reporting, credential method).
+ Test record per function: test environment, unit or controller identifier, date, tester name or role, and result.
+ Manufacturer support lifecycle statement: support end date, firmware update policy, and end-of-life notice terms.
+ Evidence path: a repository path or contract file reference that a reader can open.

Writers restate two GOV-CONSULT rulings in this catalog. Marketing material carries zero weight as compatibility evidence, and a verbal assurance from a vendor representative carries zero weight. A10 accepts a function claim from a dated manufacturer document with a version number, or from a LockSys or accredited-lab test record tied to an exact model and firmware version. Interview notes carry Proposed status at best, support requirements work, and confirm zero hardware functions.

GOV-CONSULT assigns the hardware evidence pack to CONS-01 with A10 as owner role and a Phase 10 sample-unit test record as the artifact. CONS-07 covers maintenance service firms and field firmware update process with A10 and the commercial owner role. A10 files each CONS-01 pack per HW row and per firmware version. A pack for one model and firmware version proves zero capability for a sister model or a sister firmware version.

== 5. Physical concepts per model

Project context Section 5 lists physical concepts for investigation. GOV-CONSULT Section 1 turns each concept into a per-model vendor question. Writers assume zero concept for a candidate family. Table 2 states each concept group, the vendor question, and the status at HEAD.

\_Table 2. Physical concepts and vendor questions\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Concept group*], [*Vendor question per model and firmware version*], [*Status*]), [Structure], [Bank, cabinet, station, site, and zone structure; compartment and door count; compartment dimensions and capacity; parcel and asset classes per compartment], [Unknown per model], [Actuation and sensing], [Lock actuator type; sensor set for occupancy, door state, temperature or environment where present, and tamper or forced-open alert], [Unknown per model], [Control and network], [Controller and gateway identity; display or kiosk hardware; network interface; network health reporting], [Unknown per model], [Power], [Power source per bank; power health reporting to the platform], [Unknown per model], [Identity and lifecycle], [Manufacturer, model, controller revision, firmware version, protocol version, SDK or API, support lifecycle, and certification evidence], [Unknown per model], [Credentials], [Credential methods per model from badge, PIN, QR code or barcode, NFC or RFID, BLE, and mobile wallet, each with an approved LockSys use case], [Unknown per model])]]

Biometric credential methods sit under a separate gate in Table 2. A10 raises biometrics with a vendor and A13 runs a necessity, privacy, storage, consent, and legal assessment before design work. GOV-CONSULT records zero raw biometric data storage by LockSys on the strength of a vendor claim. HW-MATRIX milestone CAP-14 carries the gate per candidate family.

== 6. From candidate to verified capability

Writers propose a five-step path in this section. Each step keeps status Proposed until an owner produces the named artifact.

+ A10 requests a CONS-01 evidence pack per HW row with the eight fields in Section 4. The pack names an exact manufacturer, model, controller revision, firmware version, and protocol version.
+ A10 runs or commissions sample-unit tests per claimed function and records one test record per function with environment, unit identifier, date, tester role, and result. The hardware test and acceptance plan sibling document owns test detail.
+ A10 records a per-model and per-firmware ruling. A6 reviews door, latch, and occupancy semantics. A12 reviews credential, offline, and certificate storage rulings.
+ Writers update the HW row in Table 1 and the HW-MATRIX cell in the same change, with the evidence path in the proof source field. A12 and A0 review the change, and the coordinator reruns the gate checker.
+ A17 and the sponsor handle contract and procurement terms under GOV-CONSULT Section 3. A contract pack records parties, term, pricing basis, data processing terms, and support lifecycle terms per vendor.

Until step 4 completes for a field, writers keep the field at Unknown and name the missing evidence beside the row in Section 7 or in a vendor engagement record under the CONS-01 workstream.

== 7. Open items

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Item*], [*Status*], [*Owner role*], [*Next action*]), [Exact manufacturer, model, controller revision, firmware, protocol, and SDK/API per HW-01 to HW-07], [Unknown], [A10], [CONS-01 evidence pack per row, then sample-unit test records per function], [Certification record per model, each with document title, version, date, and issuing organisation], [Unknown], [A10 with A13 review], [Manufacturer certification pack per model at the Section 4 bar], [Support lifecycle per model: support end date, firmware update policy, end-of-life notice terms], [Unknown], [A10; A17 owns commercial terms], [Lifecycle statement in each CONS-01 pack; field update process under CONS-07], [Vendor spelling for HW-03 (LocknCharge against LocknChg)], [Unknown], [A10], [Vendor legal name record in the CONS-01 pack], [Per-model protocol evidence carried from Phase 09 handoff Section 7], [Unknown], [A10 with A11], [Protocol statement per model and firmware version in each CONS-01 pack])]]

== Approval and change control

A10 owns this catalog and revises Table 1 per evidence pack. Reviewers A6, A12, and A0 record domain, security, and document objections in the change log. The sponsor approves vendor contracts under GOV-CONSULT Section 3. Approver name: Unknown at HEAD. Approval date: none recorded. Status stays draft until the sponsor records an approval with name and date.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A10 iot-hardware-architect], [First draft: HW-01 to HW-07 candidate families, eight-field evidence bar, physical concepts, candidate-to-verified path], [None recorded])]]
