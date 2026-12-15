---
id: SB-CAT
title: LockSys Service Blueprints
status: draft
owner: A3-product-business-analyst
reviewers:
  - A6-domain-module-architect
  - A10-iot-hardware-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: 9a8e1828fbfc5ea36f1cbb7d43932b490d731dea
  constitution: "LockSys project charter (tracked document)"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15288
  - ISO 9241-210:2019
  - WCAG 2.2
created: 2026-12-15
last_reviewed: 2026-12-15
---

# LockSys Service Blueprints (SB-CAT)

Owner: A3-product-business-analyst. Reviewers: A6-domain-module-architect, A10-iot-hardware-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim approval for zero blueprints. Person names stay Unknown.

## 1. Purpose and reading guide

The A3 analyst draws six service blueprints, SB-01 to SB-06, for Phase 02. The A6 domain architect reviews assignment, custody, rental, and billing rules. The A10 IoT and hardware architect reviews device commands, telemetry, and degraded operation. Readers use a blueprint to trace one journey across surfaces, to name the platform work behind each surface action, and to find the evidence record that proves each step.

Writers restate journeys from discovery journeys A to E in the end-to-end system design discovery, the project context baseline Section 6 workflow list, and the 91 use cases UC-1.1 to UC-15.6 in the BMAD story set restated for standalone use. Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers reuse actor IDs ACT-01 to ACT-12 and ASTAKE-INT-01 (Assumption) from the [persona and role catalog](../01-product/persona-role-catalog.md). Writers trace each blueprint to processes in the [business process catalog](business-process-catalog.md) and to journeys in the [user journeys catalog](user-journeys.md).

Each blueprint table uses six rows:

| Row | Writer definition |
|---|---|
| User actions | The actor goal at each stage, in execution order. |
| Frontstage (surface) | The surface the actor touches: office web, operator field application or PWA, recipient experience, kiosk, CLI, or platform API for ASTAKE-INT-01 (Assumption). |
| Backstage (platform and API) | Platform validation, assignment, credential, custody, rental, billing, and audit work behind the surface. |
| Support processes | Device layer commands and confirmations, notification delivery, provider callbacks, and scheduled jobs. |
| Evidence records | The durable record that proves the stage: audit event, assignment record, custody event, invoice record, or export log. |
| Offline and degraded band | Behaviour under device offline, network partition, power loss, or provider outage. Writers state the Proposed fail-closed default and mark open offline rules Unknown. |

Writers record a channel fact as Contradictory and Proposed. The charter excludes native mobile applications from v1. Owner direction dated 2026-12-15 mandates mobile customer and courier application design. DEC-P00-01 owns the channel decision. Writers name the operator surface as field application or PWA and the recipient surface as recipient experience, and writers mark native application form Proposed pending DEC-P00-01. The interim default from Phase 01 is responsive web and PWA.

Writers apply the door safety split from the process catalog in every blueprint row where a door moves. Software authorization is the platform validation and command issue. Hardware confirmation is the controller actuation report, door state, occupancy reading, and tamper state. The evidence row records completion on hardware confirmation.

## 2. Blueprint index

| Blueprint | Journey | Processes | Lead actors |
|---|---|---|---|
| SB-01 | Tenant onboarding and provisioning | PROC-01, PROC-02, PROC-03 | ACT-01, ACT-02, ACT-10 |
| SB-02 | Parcel deposit and pickup, with overdue return | PROC-04, PROC-05, PROC-08, PROC-09 | ACT-05, ACT-04, ACT-03, ACT-12 |
| SB-03 | IT asset checkout and check-in | PROC-07 (assets), PROC-08, PROC-09 | ACT-04 (employee), ACT-06, ACT-03 |
| SB-04 | Evidence and key custody transfer | PROC-07 (evidence, keys), PROC-11 (export) | ACT-07, ACT-02, ACT-11 |
| SB-05 | Rental and reservation lifecycle | PROC-06, PROC-09, PROC-12 | ACT-04, ACT-02, ACT-09 |
| SB-06 | Alarm, maintenance work order, and incident handling | PROC-10, PROC-11, PROC-03 | ACT-03, ACT-08, ACT-10, ACT-12 |

## 3. Blueprints

### SB-01 Tenant onboarding and provisioning

| Row | Stage 1: create tenant | Stage 2: configure tenant | Stage 3: build facility and devices | Stage 4: onboard users | Stage 5: activate and accept |
|---|---|---|---|---|---|
| User actions | ACT-01 submits slug, organization, and plan. | ACT-01 applies branding, feature flags, and SLA parameters. | ACT-02 builds Site, Zone, LockerBank, LockerUnit. ACT-10 registers controllers and runs provisioning tests. | ACT-02 registers users, assigns roles, enforces MFA. | ACT-02 activates subscription and payment. ACT-03 accepts facility and devices. |
| Frontstage | Office web; CLI repeat path | Office web | Office web; CLI for device tasks; kiosk oversight by ACT-03 | Office web; recipient experience for account activation | Office web |
| Backstage (platform and API) | The platform validates slug uniqueness, creates the tenant, applies isolation, provisions the default tenant admin (FR-001). | The platform stores branding (FR-002), flags (FR-003), and SLA values (FR-004) under the tenant record. | The platform records hierarchy and compartment attributes (FR-008, FR-011), binds devices, and enables assignment on acceptance. | The platform records role grants and MFA enrolment (FR-073, FR-076, FR-077). SSO follows FR-078 where the tenant enables it. | The platform enables plan features, stores the payment method, and confirms activation (FR-050, FR-055). |
| Support processes | CLI writes through the platform API and holds no separate tenant store. | Scheduled flag checks confirm plan-feature match. | Device layer: test door command per PROC-03, telemetry publish, threshold watch (FR-009, FR-010). | Notification delivery sends activation and MFA prompts (FR-067 to FR-071). | Payment provider callback confirms settlement under PROC-12. |
| Evidence records | Tenant created audit event; provisioning audit event for office web and CLI paths. | Change records with actor and timestamp per setting. | Hierarchy records, ADA count record, device registration, test command issue, hardware confirmation, acceptance event. | Role grant records, MFA enrolment records. | Subscription activation record, payment method record, provider confirmation. |
| Offline and degraded band | Office web and CLI hold online posture. A partial CLI failure lists the failed step for rerun; the operator reruns the failed step. | A settings save failure holds the prior confirmed value and reports the failure to ACT-01. | EX-01 offline controller holds the device in provisioning-pending state; ACT-10 repeats the test after restore. | MFA prompts queue to the alternate notification channel in the tenant template set (FR-072). | Provider outage holds activation in a pending state; the platform confirms on callback reconciliation. |

### SB-02 Parcel deposit and pickup, with overdue return

| Row | Stage 1: pre-register | Stage 2: deposit | Stage 3: notify and hold | Stage 4: pickup | Stage 5: overdue and return |
|---|---|---|---|---|---|
| User actions | Sender pre-registers the parcel (FR-025). | ACT-05 scans the assignment code, places the parcel, closes the door, and confirms. | ACT-04 receives the pickup notice and credential. | ACT-04 presents QR or PIN, removes the parcel, closes the door. | ACT-03 initiates return-to-sender after escalation; ACT-05 collects the parcel. |
| Frontstage | Platform API or sender surface | Courier application or kiosk; operator field application fallback | Recipient experience (notice and credential); kiosk readiness | Kiosk with recipient credential; recipient experience holds credential data | Office web (ACT-03); courier application or kiosk (ACT-05) |
| Backstage (platform and API) | The platform generates the assignment code and records recipient identity. | The platform auto-assigns a compartment (FR-012, FR-026), validates the courier, and records the deposit on confirmation. | The platform starts the hold period and discharges credential use rules under PROC-09. | The platform validates credential and assignment (FR-018, FR-019, FR-027) and records retrieval. | Scheduled jobs apply threshold notices and escalation (FR-028). The platform logs the return (FR-029). |
| Support processes | API integrator surface for ASTAKE-INT-01 (Assumption) where a sender system registers parcels. | Device layer: door command, actuation report, occupancy reading. Notification delivery to ACT-04 after confirmation. | Notification schedulers send hold and expiry notices. Survey prompt triggers after pickup (FR-027). | Device layer confirms retrieval occupancy and door closure. | Device layer supports collection deposit; notification delivery reaches ACT-05 and ACT-04. |
| Evidence records | Pre-registration record, assignment code issue record. | Assignment audit event, door command issue, hardware confirmation, deposit confirmed event, hold start. | Recipient notice record, credential activation record. | Credential validation record, hardware confirmation, pickup completed event, survey trigger record. | Threshold notice records, escalation records, return-to-sender initiation, collection confirmation, audit event. |
| Offline and degraded band | Offline pre-registration behaviour stays Unknown. The platform holds no offline assignment rule in this blueprint. | EX-01 device offline holds the assignment pending and offers a connected compartment. EX-03 door fault opens a PROC-10 task. EX-04 occupancy mismatch freezes the parcel state. EX-02 wrong compartment blocks the deposit record. EX-05 duplicate command rejects on correlation ID and the platform reconciles on one acknowledgment. | Notice delivery failure queues to the alternate channel in the tenant template set and records the queue state. | EX-06 credential failure counts toward FR-022 lockout; ACT-12 offers the PROC-09 reissue path. EX-07 loss mid-pickup reconciles on restore report plus inspection. | EX-08 timing stays Contradictory (72 hour module default against 7 day FR-028). Writers apply no hard-coded hold value. A support case (ACT-12) covers damage claims (FR-030 class). |

### SB-03 IT asset checkout and check-in

| Row | Stage 1: present and authorize | Stage 2: battery and compartment check | Stage 3: checkout handover | Stage 4: in-loan monitoring | Stage 5: return and check-in |
|---|---|---|---|---|---|
| User actions | ACT-04 (employee) presents badge and PIN at the kiosk. | ACT-04 accepts the offered charged device or waits. | ACT-04 retrieves the device and closes the door. | ACT-04 uses the asset outside the locker during the loan. | ACT-04 returns the device to a compartment and closes the door. |
| Frontstage | Kiosk | Kiosk | Kiosk and device layer | Office web oversight by ACT-06; recipient experience holds loan confirmation | Kiosk; office web oversight by ACT-06 |
| Backstage (platform and API) | The platform checks checkout authorization (FR-032) and records denial on failure. | The platform applies the battery check at or above 80 percent (FR-032; FR-013 charging rule) and assigns a charging compartment. | The platform records the checkout and confirms to the employee (FR-032). | The platform watches charging state (FR-034), tracks the asset record (FR-031), and schedules return reminders. | The platform validates condition, updates asset status, releases the compartment, and logs check-in (FR-033). |
| Support processes | Device layer reader validates badge and PIN presentation to the platform. | Notification to ACT-06 where no charging compartment remains; MDM and CMDB exchange follows FR-036 where contracted. | Device layer: door command, actuation report, occupancy change, closure report. | Notification delivery sends reminders; telemetry reports charging state. | Device layer confirms placement occupancy and closure. Condition fault opens PROC-10. |
| Evidence records | Authorization check record; denial record on failure. | Battery reading record, compartment assignment record, ACT-06 notice record. | Door command issue, hardware confirmation, checkout record, employee confirmation. | Charging state records, reminder delivery records. | Check-in record, condition record, asset status update, compartment release. |
| Offline and degraded band | Kiosk validation holds online posture. Offline badge validation stays Unknown; writers state the fail-closed Proposed default. | No charging compartment: the kiosk states the wait in text and the platform records the unmet checkout. | EX-02 wrong compartment and EX-03 door fault block the checkout record and alert ACT-03. | Network loss to the kiosk congests no loan state; the platform loan record holds server-side state. | EX-01 offline compartment holds the open loan record; ACT-06 records on-site verification where the device report fails. |

### SB-04 Evidence and key custody transfer

| Row | Stage 1: register item | Stage 2: authorize and assign | Stage 3: deposit or transfer | Stage 4: access and transfer events | Stage 5: export and release |
|---|---|---|---|---|---|
| User actions | ACT-07 registers evidence with case number and description (FR-037). ACT-02 or ACT-03 registers keys with RFID identity. | Custodian verifies receiver clearance or role. | Custodian deposits the item or transfers custody to the named receiver. | Receiver accesses, transfers, or reports storage condition through governed surfaces. | ACT-07 exports the evidence record with the custody chain (FR-040) or releases the item (FR-038). |
| Frontstage | Office web | Office web; kiosk for on-site deposit | Kiosk and device layer; office web confirmation | Office web; kiosk with clearance-gated credential | Office web |
| Backstage (platform and API) | The platform starts the custody record at registration and binds compartment security level (FR-014). Key records bind key identity to RFID tag. | The platform validates role and clearance on each event (FR-039) and assigns the security-level compartment. | The platform writes the custody event on hardware confirmation (FR-038) and applies signature and tamper-evident protection (FR-042). | The platform logs access, transfer, storage condition, tamper, and release events in append-only form (FR-038). Denial returns HTTP 403 with a security alert (FR-039). | The platform compiles PDF, CSV, or JSON export with custody records and signatures (FR-040) and appends the release event. |
| Support processes | Device layer reports compartment readiness. | Credential validation under PROC-09. | Device layer: door command, actuation report, occupancy change, tamper watch. | Notification delivery alerts ACT-07 and ACT-11 on tamper, denial, and dispute. | Export generation and retention hold under PROC-13 rules. |
| Evidence records | Item registration record, custody start event, compartment assignment audit event. | Clearance validation record; denial audit event with alert record. | Custody event (deposit or transfer) with giver, receiver, compartment, and signatures. | Append-only custody event series; tamper alert record; dispute record. | Export log with format and recipient; release custody event; retained export copy record. |
| Offline and degraded band | Registration holds online posture; an offline registration queue rule stays Unknown. | Clearance validation fails closed in the Proposed default: no offline clearance grants door access. | EX-04 occupancy mismatch freezes the custody record and alerts ACT-07 for inspection. EX-09 emergency opening writes into the custody chain under PROC-11. | EX-07 power loss holds custody state pending; reconcile on restore report plus ACT-07 inspection. EX-10 dispute freezes transfers and preserves the chain. | Export generation holds during platform outage and resumes from the custody record; the platform logs the export at completion. Retention period stays Unknown pending the Compliance/Privacy owner. |

### SB-05 Rental and reservation lifecycle

| Row | Stage 1: request and assign | Stage 2: bind and credential | Stage 3: use and renew | Stage 4: extend or expire | Stage 5: release and settle |
|---|---|---|---|---|---|
| User actions | ACT-04 requests size, duration, and charging need. | ACT-04 pays or binds an account and activates the credential. | ACT-04 accesses the compartment during the rental term. | ACT-04 extends the rental or ACT-04 returns the contents at expiry. | ACT-04 completes return inspection; ACT-09 reviews charges. |
| Frontstage | Kiosk for walk-up rental; recipient experience for account rental; office web for subscription reservation | Kiosk and recipient experience | Kiosk and device layer; recipient experience for term notices | Recipient experience; kiosk | Kiosk; office web for billing views by ACT-02 and ACT-09 |
| Backstage (platform and API) | The platform auto-assigns under FR-012 to FR-016 and records the assignment. Reservation precedence follows the Assumption order in the process catalog. | The platform binds payment or account (FR-050), starts metering (FR-051), and issues the credential under PROC-09. | The platform tracks usage hours and writes access events. | The platform applies renewal or day-use expiry, auto-release, and extension rules (FR-015, FR-016). | The platform closes metering, passes charges to PROC-12, and releases the compartment after inspection evidence. |
| Support processes | Device layer reports compartment readiness and occupancy. | Payment provider callback confirms the bind under PROC-12. Notification delivery sends credential data. | Telemetry and access events feed metering. | Scheduled jobs send expiry and renewal notices. | Device layer confirms final door state and occupancy at release. |
| Evidence records | Rental request record, assignment audit event. | Payment or account bind record, credential activation record, metering start record. | Access event series, usage records. | Renewal or extension record; expiry notice record; override pair records under FR-017 where ACT-03 intervenes. | Release record, metering close record, invoice line records. |
| Offline and degraded band | No-assignment outcome records the unmet request for ACT-03 capacity review. EX-01 holds assignment to connected controllers. | Payment failure holds the assignment in pending-payment state for a tenant-configured window (value Unknown). | EX-03 door fault during rental access routes to PROC-10 and holds rental state. | EX-08 expiry with contents remaining notices ACT-04 and routes contents to PROC-08. Grace value stays tenant policy. | EX-10 damage at return inspection records photos and holds the settlement line for ACT-03 disposition. |

### SB-06 Alarm, maintenance work order, and incident handling

| Row | Stage 1: detect | Stage 2: alert and triage | Stage 3: assign and repair | Stage 4: verify and return | Stage 5: incident close and export |
|---|---|---|---|---|---|
| User actions | Controller publishes telemetry. | ACT-03 reviews the dashboard, triages the alert, and opens a work order. | ACT-08 repairs on site; ACT-03 assigns priority and technician (FR-061, FR-062). | ACT-08 records test results; ACT-03 verifies restored state. | ACT-03 closes the work order and incident. ACT-07 exports evidence records where the alarm touches custody. |
| Frontstage | Device layer and platform API | Office web dashboard; operator field application or PWA for ACT-08 task view (surface form Proposed) | Office web assignment; kiosk or field surface for on-site work (ACT-08 surface stays Unknown) | Kiosk or field surface; office web verification | Office web |
| Backstage (platform and API) | The platform ingests telemetry, stores records, and checks thresholds (FR-010). | The platform raises alerts (FR-067 to FR-071), creates the incident record under PROC-11, and links affected assignments. | The platform places the compartment in maintenance state, reserves parts (FR-064), and excludes the compartment from assignment (FR-013). | The platform records hardware test readings, writes maintenance history (FR-065), and returns the compartment on ACT-03 verification. | The platform reconciles in-flight steps, retains history, and logs evidence exports (FR-040). |
| Support processes | MQTT telemetry ingestion and threshold engine. | Notification delivery by email, SMS, push, webhook, and in-app channels per tenant templates (FR-072). | Parts inventory records; device layer test commands during repair. | Device layer confirms door state, sensor readings, and health telemetry. | ACT-11 receives security incident records; ACT-12 owns customer case records. |
| Evidence records | Telemetry record, threshold breach record. | Alert delivery records, incident record, work order with priority and photos. | Assignment record, parts consumption record, repair notes. | Hardware readings, verification record, return-to-service event, work order closure. | Incident summary, reconciliation outcomes, export log, audit trail retention record. |
| Offline and degraded band | EX-01 controller offline raises a device-offline alert and withdraws assignment behind the controller after the tenant threshold (value Unknown). | Alert delivery failure queues to the alternate channel and records delivery state. | EX-07 power loss at site: ACT-08 records on-site findings; the work order holds open until restore reports or ACT-03 accepts the on-site record. | Return to service holds where hardware readings fail; the platform keeps maintenance state and returns the task to ACT-08. | EX-09 emergency opening during repair records authorizer, reason, and hardware confirmation in the incident file. Repeated faults on one compartment withdraw the compartment under PROC-11. |

## 4. Cross-blueprint rules

- The platform writes evidence records at backstage completion. Writers treat a frontstage confirmation screen as a view of the evidence record and treat the record as the proof.
- Handoff between surfaces passes a durable platform record. A screen-local copy completes no stage in SB-01 to SB-06.
- ASTAKE-INT-01 (Assumption) acts through the platform API row in SB-02. Writers grant the integrator no office, kiosk, CLI, or field surface session.
- CLI rows in SB-01 and SB-06 write through the platform API. Writers state no offline CLI authority and no CLI bypass around platform authorization. CLI audit parity with office web provisioning stays an open decision for the System Architect with the Security Engineer.
- The ACT-08 on-site surface (office web on tablet, field application, or kiosk mode) stays Unknown. SB-06 names the surface duty and marks the form open.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the blueprints Proposed and claim service validation for zero rows.
