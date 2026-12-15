---
id: GOV-CONSULT
title: LockSys Consultant and Vendor Engagement Plan
status: draft
owner: A17-commercial-billing-analyst
reviewers:
  - A10-iot-hardware-architect
  - A13-privacy-compliance-specialist
source_baseline:
  repository_commit: "d80e65d6ac7bef056799ab0d3c3b725b72fb624f"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Consultant and Vendor Engagement Plan

Status: Proposed. A17 (commercial and billing analyst) owns this plan. A10 (IoT and hardware architect) reviews hardware evidence. A13 (privacy and compliance specialist) reviews privacy, legal, and accessibility evidence. This plan governs vendor and consultant input for LockSys. Writers restate legacy locker behaviour in LockSys terms; the provenance record sits in [source-freeze-manifest.md](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Legacy locker code trees from 2024 to 2026 snapshots supply design input. This plan grants those trees zero vendor status: a code tree proves past integration work and proves no current manufacturer support.

## Current state

A17 records status Unknown for every workstream in Section 2 on 2026-12-15. The tracked tree names hardware families and three provider candidates and holds zero signed vendor contracts, zero consultant reports, and zero model-level hardware evidence. [technology-stack.md](../_discovery/technology-stack.md) records Stripe, SendGrid, and Twilio as proposed provider targets with Unknown implementation. The same file records zero device SDK files, zero firmware files, and zero protocol definitions in the tracked tree. Readers treat every named candidate in this plan as a candidate for evaluation. A contract, a test record, or a dated manufacturer document moves a candidate to a stronger status.

## 1. Vendor and consultant evidence bar

A10 applies this bar to each vendor claim. A claim that lacks one required field stays Unknown. A10 records the missing field beside the claim.

Each vendor claim carries eight fields:

1. Manufacturer legal name and model name.
2. Controller revision.
3. Firmware version and protocol version, plus SDK or API version where the vendor ships an SDK.
4. Document title, version number, and publication date, with the issuing organisation named.
5. Each tested function, listed one row per function (for example occupancy detection, door state reporting, tamper alert, power health reporting, credential method).
6. Test record per function: test environment, unit or controller identifier, date, tester name or role, and result.
7. Manufacturer support lifecycle statement: support end date, firmware update policy, and end-of-life notice terms.
8. Evidence path: a repository path or contract file reference that a reader can open.

Marketing material holds zero value as compatibility evidence. Brochures, web copy, sales decks, and trade-show statements stay in the file as context and carry zero weight in a compatibility ruling. A verbal assurance from a vendor representative also carries zero weight. A10 accepts a function claim from a dated manufacturer document with a version number, or from a LockSys or accredited-lab test record tied to an exact model and firmware version. Interview notes carry Proposed status at best and support requirements work; interview notes confirm zero hardware functions.

Consultants meet the same bar for factual assertions. A consultant report names its sources per assertion: document title and version, test record, interview date and participant role, or measurement data. A13 records legal and privacy assertions with jurisdiction, source title, and date. A consultant who asserts a capability without a named source produces an Assumption row in the assumptions register ([assumptions-register.md](./assumptions-register.md)), and the owner records a confirmation path.

Hardware concepts from the project context Section 5 drive the vendor questions. Integrators answer per model: bank, cabinet, station, site, and zone structure; compartment and door count; lock actuator type; controller and gateway identity; sensor set (occupancy, door state, temperature or environment sensors where present, tamper or forced-open alert); power source and power health reporting; display or kiosk hardware; network interface; compartment dimensions and capacity; supported parcel and asset classes; and network health reporting. Credential methods (QR code or barcode, PIN or OTP, NFC or RFID, BLE, mobile wallet, biometric) enter scope per model with vendor evidence and an approved LockSys use case. Biometric methods trigger a separate necessity, privacy, storage, consent, and legal assessment under A13 before any design work; LockSys stores zero raw biometric data on the strength of a vendor claim.

The device layer design in [08-api-device-design.md](../05-projects/locksys/11-end-to-end-system-design/08-api-device-design.md) Section 7 proposes MQTT over a broker with mutual TLS per controller, one certificate per controller, and telemetry, state, command, and ack topics. A10 asks each integrator to state, per model and firmware version, the protocol the controller speaks today and the gap to that proposal. Offline store-and-forward behaviour, certificate expiry periods, rotation windows, and acknowledgement deadlines stay Unknown in the device design; vendor documents and Phase 10 test records answer those points per model. Duplicate command handling needs an application-level answer per model: MQTT QoS settings alone give LockSys zero end-to-end exactly-once business guarantee.

## 2. Consultation workstreams

A17 owns this table. Each owner delivers the evidence artifact in the named phase and updates the status cell with evidence path and date. Status Unknown means zero engagement record exists at HEAD. A17 lists participant names where a vendor or consultant names a person; a role-only entry records the name as Unknown.

| ID | Workstream | Expertise needed | Questions to answer | Evidence artifact required | Owner role | Timing | Status |
|---|---|---|---|---|---|---|---|
| CONS-01 | Locker manufacturers and controller integrators | Controller hardware, firmware lifecycle, protocol and SDK documentation per model | Which exact manufacturer, model, controller revision, firmware version, and protocol version ship today? Which functions hold test evidence per function? What support end date and firmware update policy apply? How does the controller behave offline? | Evidence pack per Section 1 with eight fields per claim; Phase 10 sample-unit test record | A10 IoT and hardware architect | Phase 02 scoping input; evidence pack Phase 10 | Unknown |
| CONS-02 | Facility operators | Site operations, locker placement, power and network provision, on-site staffing | Who handles a jammed door or a full bank at a live site? What power, network, and space constraints bind each site type? Which staff roles support deposit and pickup? | Operator requirements record from dated interviews, participant roles named | A6 domain architect | Phase 02 verticals | Unknown |
| CONS-03 | Courier and logistics partners | Parcel handoff, manifest identity checks, failed delivery, returns, dispute handling | What volumes and time windows bind deposit runs? How do couriers prove identity at the bank? How do partners handle refused, damaged, or disputed items? | Partner workflow record with dated interview evidence per assertion | A6 domain architect with A3 product analyst | Phase 02 verticals | Unknown |
| CONS-04 | Parcel recipients (research) | Recipient journey research, pickup friction, notification reach | When do recipients collect parcels? Which credential (QR code, PIN, app path) creates friction? Which notification channels reach each recipient group? | UX research report with participant counts, method, and dates | UX research lead with A3 product analyst | Phase 05 UX research | Unknown |
| CONS-05 | Workplace and campus facility representatives | Workplace and campus deployment: staff parcels, IT asset issue, key custody | Which asset classes enter workplace and campus lockers? How do custody rules for IT assets and keys differ from parcel rules? Who authorises each issue and return? | Vertical requirements record per asset class | A3 product analyst with A6 domain architect | Phase 02 verticals | Unknown |
| CONS-06 | Access-control specialists | Credential issuance, activation, expiry, revocation, emergency opening, audit | Which credential methods hold per-model evidence? Who holds emergency-opening authority and what audit record follows each use? How fast does revocation reach an offline controller? | Access-control input record tied to CONS-01 evidence per model | A10 IoT and hardware architect; A13 reviews policy | Policy input Phase 02; hardware evidence Phase 10 | Unknown |
| CONS-07 | Maintenance service firms | Door and actuator faults, controller replacement, safe maintenance mode, field firmware updates | What fault rates and repair times hold evidence from live fleets? What process moves a controller into and out of safe maintenance mode? How do technicians update firmware in the field and roll back a bad update? | Service model record with fleet evidence sources and a commercial proposal | A10 IoT and hardware architect; A17 owns commercial terms | Phase 10 hardware | Unknown |
| CONS-08 | Asset-custody and evidence-chain advisors | Custody guarantees, retention, audit evidence per vertical | Which guarantee does each vertical need: auditable, append-only, tamper-evident, or immutable? What retention period and export format bind each asset class? | Custody requirements record per vertical, guarantee term defined per row | A6 domain architect; A13 reviews retention | Phase 02 verticals; legal check Phase 11 | Unknown |
| CONS-09 | Privacy and legal counsel | Data protection and regulatory applicability per jurisdiction; standards candidate assessment | Which regimes apply to LockSys per deployment market (candidate list: GDPR, Vietnam privacy and data protection law, PCI DSS, HIPAA, SOC 2, FedRAMP, CJIS, UL 294)? Which standards from the candidate register (ISO/IEC 27001, OWASP ASVS, ISO/IEC 25010, WCAG, MQTT 5.0, ISO/IEC/IEEE 29148) bind which components? | Counsel applicability memo: jurisdiction, regime, responsible entity, required evidence, effective date per framework | A13 privacy and compliance specialist | Questions Phase 02; memo Phase 11 legal | Unknown |
| CONS-10 | Accessibility specialists | Digital accessibility (WCAG candidate) and physical accessibility at the bank and kiosk | Can every recipient group reach, read, and operate the kiosk, display, and door hardware? What alternative pickup path serves a recipient who cannot use the standard path? | Accessibility review record covering digital surfaces and physical interaction points | Accessibility specialist; A13 reviews | Phase 05 UX research; physical checks Phase 10 | Unknown |
| CONS-11 | Payment provider (Stripe named candidate) | Payment processing, refunds, settlement, webhook delivery, fee terms | Which personal data flows to the provider? Which subprocessor list and change-notice terms apply? What refund, settlement, and fee terms bind v1? | Contract evidence pack per Section 3 (agreement, DPA, subprocessor list) | A17 commercial and billing analyst owns; A13 reviews DPA | Scope input Phase 02; contract evidence Phase 11 | Unknown |
| CONS-12 | Email and SMS providers (SendGrid and Twilio named candidates) | Transactional email and SMS delivery, template handling, bounce and failure reporting | Which personal data enters each message template? What retention applies to message logs? Which regions send each message class? | Contract evidence pack per Section 3 (agreement, DPA, subprocessor list) | A17 commercial and billing analyst owns; A13 reviews DPA | Scope input Phase 02; contract evidence Phase 11 | Unknown |

Engagement records follow one format. The owner records date, participants (names or roles with name Unknown), questions asked, answers received, evidence artifacts received, and the status granted per assertion. A17 files each record under the workstream ID. A record grants Proposed status to interview findings and grants stronger status with a document or test artifact per Section 1.

## 3. Commercial engagement notes

The procurement and vendor management role owns vendor selection, contract files, and renewal dates. A named individual holds that role at Unknown status on 2026-12-15; the sponsor assigns the name in Phase 01 governance work. A17 owns commercial terms inside each engagement: pricing basis, fee schedule, service levels, and billing events. A10 owns hardware compatibility rulings. A13 owns privacy and legal clearance. A vendor contract needs all three clearances before the sponsor signs.

Each provider engagement produces a contract evidence pack:

- Signed agreement or order form with parties, term, pricing basis, and termination terms.
- Data processing agreement (DPA) covering personal data categories, processing purposes, and retention.
- Subprocessor list with change-notice terms and the provider notice period.
- Security attestations where the provider claims them, each with document title, version, and date (for example a SOC 2 report with its audit period).
- Data export and return terms on termination, with format and timeframe stated.
- Support lifecycle statement for hardware vendors: support end date and end-of-life notice period.

LockSys v1 holds zero custom payment processing. A17 scopes payment work to a named provider candidate (Stripe in CONS-11) and records provider-side handling of card data in the data-flow review. The Phase 11 legal assessment determines PCI DSS applicability and scope through counsel; this plan asserts zero PCI position. Rental and reservation verticals feed payment scope into CONS-11 during Phase 02 so fee and refund terms reach requirements work before contract work.

Hardware sourcing stays Unknown. Zero manufacturer, model, or integrator name holds tracked evidence at HEAD. A17 records hardware budget lines as Unknown until CONS-01 produces a per-model evidence pack and CONS-07 produces a service proposal. Finance planning uses quantity scenarios from Phase 02 verticals and labels each figure an Assumption with its source.

## 4. Risks and mitigations

| ID | Risk | Cause and effect | Mitigation | Owner |
|---|---|---|---|---|
| VR-01 | Vendor lock-in | A proprietary protocol or SDK binds the device layer to one vendor; a price rise, acquisition, or product withdrawal then blocks migration | A10 requires per-model protocol documents at the evidence bar; the device layer keeps one adapter seam per vendor protocol; contracts carry data export and termination terms (Section 3); Phase 10 tests a second source before fleet purchase approval | A10 with A17 |
| VR-02 | Unsupported firmware | A controller ships firmware past its support end date or receives zero security updates; the fleet runs unpatched hardware | Each CONS-01 evidence pack states support end date and update policy; A10 records firmware version at provisioning and rejects models with no dated support statement; contracts carry end-of-life notice terms | A10 |
| VR-03 | Single-source claims | One vendor document asserts fleet-wide compatibility; LockSys buys a bank count on evidence for one model | A10 rules per model and per firmware version; marketing material carries zero weight (Section 1); Phase 10 runs sample-unit tests per claimed function before purchase | A10 |
| VR-04 | Consultant assertion without evidence | An advisor states a capability or a legal position with no named source; downstream phases design on an opinion | Owners record each assertion with a source per Section 1; source-free assertions enter the assumptions register with a confirmation path and stay Assumption status | A17; A13 for legal assertions |
| VR-05 | Provider terms drift | A provider changes subprocessors, fees, or retention terms after signing; LockSys data flows move without review | Contract packs carry subprocessor change-notice terms (Section 3); A17 reviews each notice and records affected data flows; A13 re-reviews the DPA delta | A17 with A13 |

## Approval and change control

A17 owns this plan and revises it per workstream. Reviewers A10 and A13 record hardware and privacy objections in the change log. The sponsor approves the plan and each contract evidence pack signs a separate approval. Approver name: Unknown at HEAD. Approval date: none recorded. Status stays Proposed until the sponsor records an approval with name and date.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A17 commercial and billing analyst | First draft: evidence bar, CONS-01 to CONS-12 workstreams, commercial notes, risks VR-01 to VR-05 | None recorded |
