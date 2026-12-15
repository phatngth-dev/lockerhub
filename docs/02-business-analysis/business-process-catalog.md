---
id: PROC-CAT
title: LockSys Business Process Catalog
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

# LockSys Business Process Catalog (PROC-CAT)

Owner: A3-product-business-analyst. Reviewers: A6-domain-module-architect, A10-iot-hardware-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim approval for zero rows in this catalog. Person names stay Unknown.

## 1. Purpose and scope

The A3 analyst catalogs 13 business processes, PROC-01 to PROC-13, for Phase 02. The A6 domain architect reviews domain rules and custody invariants. The A10 IoT and hardware architect reviews device registration, door commands, telemetry, and offline behaviour. Readers use this catalog to trace each lifecycle from trigger to settlement, to name the actor at each step, and to test exception handling before requirements work starts.

Writers restate workflows from the project context baseline Section 6 workflow list, discovery journeys A to E with domain rules FR-001 to FR-090 in the end-to-end system design discovery, and the 91 use cases UC-1.1 to UC-15.6 in the BMAD story set restated for standalone use. Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite requirement IDs FR-001 to FR-090 as trace anchors and claim no implementation from a citation.

Writers reuse actor IDs ACT-01 to ACT-12 and ASTAKE-INT-01 (Assumption) from the [persona and role catalog](../01-product/persona-role-catalog.md). Writers add no new actor ID. The grouped Support/Operations roster spans ACT-03, ACT-06, ACT-08, and ACT-12 and holds no separate ID.

Writers record two channel facts as Contradictory and Proposed. The charter lists native mobile applications as a v1 non-goal. Owner direction dated 2026-12-15 mandates mobile customer and courier application design in the end-to-end effort. DEC-P00-01 owns the channel decision. Writers name surfaces by duty (office web, operator field application or PWA, recipient experience, kiosk, CLI, platform API) and mark native application form Proposed pending DEC-P00-01. The interim default from Phase 01 is responsive web and PWA.

## 2. Reading rules and exception register

Each process entry states actors, trigger, preconditions, normal path, alternate paths, exception paths, business invariants, audit events, notifications, and compensating actions. Each entry states the door safety split in two parts where a door moves:

- Software authorization: the platform validates actor, tenant, credential, assignment, and compartment state, then issues a short-lived door command with a correlation ID and an expiry time. The platform records intent at issue time.
- Hardware confirmation: the controller and sensors confirm actuation, door state (open or closed), occupancy reading, and tamper state. The platform marks the business step complete on hardware confirmation and marks the step pending on software intent alone.

Writers apply one rule across PROC-01 to PROC-13: software intent never completes a deposit, a pickup, a custody event, or a rental handover. Hardware confirmation completes the step. A timeout without confirmation routes the step to PROC-11.

Writers code cross-process exceptions as EX-01 to EX-10. Each process entry names the codes that apply to the process and adds process-specific handling in the entry text.

| Code | Exception | Default platform posture (Proposed) |
|---|---|---|
| EX-01 | Device offline or network partition | The platform refuses new door commands to the offline controller, holds the assignment in a pending state, and alerts the Site Manager (ACT-03). Store-and-forward behaviour stays Unknown until the device profile confirms a store. Writers claim no offline door authority. |
| EX-02 | Wrong compartment | The platform compares the opened compartment ID with the assigned compartment ID. A mismatch blocks the completion record, keeps the item state unchanged, and alerts ACT-03 with both IDs. |
| EX-03 | Door jam or door not closed | Sensors report jam or ajar state. The platform holds the step in a door-fault state, blocks a second command to the same door, and opens a maintenance task under PROC-10. |
| EX-04 | Occupancy mismatch | The occupancy sensor disagrees with the recorded item state. The platform freezes custody and rental state for the compartment, alerts ACT-03 (and ACT-07 for evidence), and requires a physical inspection record before release. |
| EX-05 | Duplicate or stale command | Each door command carries a correlation ID, an issue time, and an expiry time. The platform and the controller reject a duplicate correlation ID and reject an expired command. The sender reconciles to the single recorded outcome; business completion still requires the joined door and occupancy evidence set. Message quality settings provide transport behaviour and provide no single-delivery business guarantee. |
| EX-06 | Credential failure | The platform denies the attempt, increments the failure counter, and applies FR-022 lockout (5 failures lock the credential for 30 minutes; 10 failures revoke the credential). The kiosk directs the holder to the support path in PROC-09. |
| EX-07 | Power or network loss mid-cycle | On restore, the controller reports door state, occupancy, and last command outcome. The platform reconciles each in-flight step against the hardware report and routes every unconfirmed step to PROC-11. |
| EX-08 | Unclaimed item or overdue hold | The platform sends threshold notifications and escalation notices under PROC-05 and PROC-08. Hold and auto-return timing stays Contradictory: the FR set states auto-return after 7 days (FR-028) and the module default states a 72 hour hold with grace. Writers hard-code neither value. The Domain Expert with the Product Manager owns the timing decision. |
| EX-09 | Emergency opening | A named authorizer records a reason, actor, and time before the platform issues an emergency command. A second person witnesses the opening where tenant policy requires dual control; dual-control policy stays Unknown per tenant. The platform logs the event as a custody-grade audit event and alerts ACT-03 and ACT-11. |
| EX-10 | Damaged locker or disputed custody | ACT-03 or ACT-08 records damage with photos. For evidence and keys, ACT-07 or ACT-06 opens a custody dispute record, freezes transfers for the item, and preserves the audit trail for export. |

## 3. Cross-process business invariants

- Tenant isolation: the platform scopes every record, command, export, and CLI call to one tenant. A cross-tenant reference fails validation and writes a security audit event.
- Assignment audit: the platform records an audit event for each auto-assignment (FR-012) and for each manual override pair (FR-017: release record, new assignment with reason, notices to affected users).
- Assignment order (Assumption): writers order checks as exclude unsuitable lockers (size, maintenance state, charging capability, security level), apply reservation and closest-zone preference, apply day-use time limit, apply manual override last under audit. The FR set states checks and states no total priority. The Domain Expert owns the priority decision.
- ADA provision: each facility targets at least 5 percent of lockers, and no fewer than one of each locker type, against ADA Standards section 811 lockers (FR-011) as a Proposed target. Applicability per facility class stays Unknown pending the C-71 record and the Compliance/Privacy owner.
- Custody append-only behaviour for evidence: no actor modifies a logged custody event; cryptographic integrity protects each record (FR-042). Writers state tamper-evident protection and state no deletion right in this catalog.
- Billing separation: writers keep tenant subscription billing (platform plan, FR-049 to FR-060) apart from locker rental charging (FR-012 to FR-017, FR-050 to FR-054) in process names, screens, and records. Discovery records a naming conflict here, carried as open question 7 for the Business Analyst with the Product Manager.
- Offline posture: offline credential presentation, offline deposit confirmation, and device store-and-forward stay Unknown (discovery open questions 1 and 12). Writers state a fail-closed default for offline door commands in this catalog: no cached credential opens a door without a platform-validated, unexpired command. The Security Engineer with the System Architect owns the offline rule.

## 4. Process catalog

### PROC-01 Tenant onboarding

- Actors: ACT-01 Platform Admin (lead); ACT-02 Tenant Admin (receives the tenant); ACT-10 Hardware Integrator (device steps in PROC-03).
- Trigger: ACT-01 creates a tenant record in the office web surface or repeats provisioning through the CLI against the platform API.
- Preconditions: the sponsor role has approved the plan selection; the platform holds a unique tenant slug rule; no tenant record exists for the slug.
- Normal path:
  1. ACT-01 submits slug, organization details, and subscription plan (FR-001). The platform validates slug uniqueness, creates the tenant, applies tenant isolation, provisions the default tenant admin, and writes the creation audit event.
  2. ACT-01 applies white-label branding (FR-002), feature flags per plan (FR-003), and SLA parameters (FR-004). The platform records each change with actor and timestamp.
  3. ACT-01 or an operator repeats or verifies provisioning through the CLI. The CLI writes tenant records through the platform API and writes no record outside the API. Journey D in discovery records this step.
  4. ACT-02 accepts the tenant admin account, registers users, assigns roles, and enforces MFA (FR-073, FR-076, FR-077). The platform records role grants inside the one-tenant scope.
  5. ACT-02 activates the subscription and payment method (FR-050; FR-055 to FR-058). The platform enables plan features and sends confirmation notice (PROC-12).
- Alternate paths: CLI provisioning for a second environment, partial-setup repair, or scripted rollout (discovery Journey D step 3). Tenant suspension and reactivation follow FR-005 through ACT-01 action and a recorded reason.
- Exception paths: duplicate slug rejects creation and returns the conflicting record ID to ACT-01 (EX-05 duplicate handling applies to the creation request correlation ID). Payment failure leaves the tenant in a created, inactive state and returns ACT-02 to step 5 after the payment method update. A partial CLI failure leaves each completed step in place and lists the failed step for rerun; the operator reruns the failed step and never recreates the tenant record.
- Business invariants: one tenant admin scope per tenant at creation; platform audit covers office web and CLI provisioning at one standard; suspension blocks new assignments and preserves existing custody and rental records.
- Audit events: tenant created, branding applied, feature flags changed, SLA changed, tenant admin provisioned, roles granted, subscription activated, tenant suspended, tenant reactivated.
- Notifications: tenant admin receives the provisioning confirmation; ACT-02 receives the subscription confirmation; ACT-11 receives a copy of suspension and deletion events.
- Compensating actions: ACT-01 repairs a partial setup in place, records the repair, and confirms tenant state with ACT-02 before facility steps start in PROC-02.
- Door safety split: no door moves in PROC-01. Software authorization covers tenant and role records. Hardware confirmation is not applicable.

### PROC-02 Facility and locker deployment

- Actors: ACT-02 Tenant Admin (lead for the tenant hierarchy); ACT-03 Site Manager (site acceptance); ACT-10 Hardware Integrator (bank and controller pairing in PROC-03).
- Trigger: ACT-02 builds the facility hierarchy after PROC-01 completes.
- Preconditions: the tenant holds active status; ACT-03 holds site scope in the tenant roster.
- Normal path:
  1. ACT-02 creates the hierarchy Site, Zone, LockerBank, LockerUnit (FR-008). The platform records each level with tenant scope.
  2. ACT-10 registers each locker bank and compartment with size class, charging capability, security level, and ADA compliance flag. The platform records the compliance count against FR-011 per facility.
  3. ACT-03 verifies zone layout, sizes, and ADA counts on the office web surface and marks the facility ready for device provisioning. The platform records the acceptance event with actor and date.
  4. The platform enables assignment for compartments in ready state and excludes compartments in maintenance state (FR-013).
- Alternate paths: staged opening by zone; the platform enables assignment per zone as ACT-03 accepts each zone. A tenant adds a bank to a live facility; the platform applies steps 2 to 4 to the new bank.
- Exception paths: a compartment with a missing size class or missing security level fails registration validation and stays out of assignment. An ADA count below the FR-011 floor flags the facility as below the Proposed target and alerts ACT-03; ACT-03 records a remediation plan before opening the remaining zones. A duplicate compartment identity rejects the second record (EX-05 handling on the registration correlation ID).
- Business invariants: assignment draws compartments from ready, non-maintenance state; evidence compartments carry a security level before any custody assignment (FR-014); the platform excludes a compartment with incomplete attributes from automatic assignment.
- Audit events: site created, zone created, bank registered, compartment registered, ADA count recorded, facility accepted, zone released to assignment.
- Notifications: ACT-03 receives registration completion and ADA remediation alerts; ACT-10 receives controller pairing tasks under PROC-03.
- Compensating actions: ACT-02 corrects compartment attributes in place, and the platform replays the acceptance check. ACT-03 withdraws a zone from assignment; the platform blocks new assignments to the zone and preserves live assignments.
- Door safety split: no door moves during registration. Software authorization governs hierarchy records. Hardware confirmation starts in PROC-03 when ACT-10 proves actuation on a test command.

### PROC-03 Device registration and provisioning

- Actors: ACT-10 Hardware Integrator (lead); ACT-01 Platform Admin (platform scope); ACT-08 Maintenance Technician (acceptance support); ACT-06 IT Admin (charging locker device steps).
- Trigger: ACT-10 pairs a controller, reader, or locker bank with a facility and a tenant.
- Preconditions: PROC-02 records the bank and compartments; the manufacturer, model, controller revision, firmware version, and protocol version are known for the device profile. Writers hold hardware model capability as Unknown per model until a device profile record states supported credential methods, sensors, and actuator behaviour.
- Normal path:
  1. ACT-10 registers device identity (controller ID, bank ID, firmware version, protocol version) through the CLI or platform API. The platform binds the device to one tenant and one facility.
  2. The platform issues device credentials and records the binding audit event. Writers hold the credential mechanism as Unknown per device profile.
  3. ACT-10 runs a provisioning test: a test door command on one compartment, a door state report, an occupancy sensor report, and a telemetry publish to the platform. Software authorization issues the test command with correlation ID and expiry. Hardware confirmation returns door state and occupancy values. The platform marks the device provisioned on matching confirmation.
  4. The platform starts telemetry ingestion and threshold monitoring (FR-009, FR-010). The alert engine checks thresholds and alerts operators on breach (FR-067 to FR-071).
  5. ACT-03 accepts the device into service on the office web surface. The platform enables assignment to compartments behind the accepted controller.
- Alternate paths: a replacement controller inherits the bank binding after ACT-10 re-registers the new controller ID and repeats step 3. A firmware change repeats step 3 as a reprovision test.
- Exception paths: EX-01 device offline blocks step 3 confirmation; the platform holds the device in a provisioning-pending state and alerts ACT-03. EX-05 duplicate registration rejects the second binding for one controller ID. A firmware or protocol mismatch fails step 3 and records both versions in the audit event. EX-07 power loss during the test leaves the compartment state unknown; ACT-10 repeats the test after restore and the platform reconciles on the hardware report.
- Business invariants: one controller binds to one bank at a time; the platform enables custody and rental assignment behind a controller in accepted state; the platform records firmware version with each provisioning event.
- Audit events: device registered, device credentials issued, test command issued, hardware confirmation received, device accepted, telemetry threshold breach, device returned to service.
- Notifications: ACT-03 and ACT-08 receive offline and threshold alerts; ACT-10 receives provisioning task outcomes.
- Compensating actions: ACT-10 deregisters a mis-bound controller, records the removal, and rebinds the correct controller. The platform preserves telemetry history under the device record after decommissioning in PROC-13.
- Door safety split: software authorization issues the test command. Hardware confirmation returns actuated door state and occupancy. The platform accepts the device on confirmation match and never on command issue alone.

### PROC-04 Item deposit

- Actors: ACT-05 Courier (parcel deposit); ACT-04 End User (Customer) as employee or renter (asset and key deposit variants); ACT-07 Law Enforcement Officer (evidence deposit variant); ACT-03 Site Manager (exception handling).
- Trigger: a sender pre-registers a parcel, an employee returns an asset or key, or ACT-07 registers evidence. The platform pre-registration generates an assignment code for parcels (FR-025).
- Preconditions: PROC-01 to PROC-03 complete for the site; the compartment pool holds at least one ready compartment of the required size class; the depositor holds a valid credential or assignment code.
- Normal path:
  1. The depositor presents the assignment code, badge and PIN, or custody credential on the courier surface, kiosk, or office web surface. The platform validates the code and the depositor authorization.
  2. The platform auto-assigns a compartment: size at or above item size, closest zone preference, maintenance exclusion, charging capability for IT assets, security level match for evidence (FR-012, FR-013, FR-014). The platform records the assignment audit event.
  3. Software authorization sends the door command with correlation ID and expiry to the assigned compartment. Hardware confirmation returns door open state for the assigned compartment only.
  4. The depositor places the item, closes the door, and confirms the deposit on the surface. Hardware confirmation returns door closed state and the occupancy sensor reading. The platform matches both readings to the assigned compartment and records the deposit.
  5. The platform starts the hold period, sends the recipient notice, and writes custody or parcel state (FR-026 for parcels; FR-037 and FR-038 for evidence registration and custody start).
- Alternate paths: manual assignment by ACT-03 under FR-017 where automatic assignment fails or the depositor reports a size mismatch at the bank. Kiosk deposit with QR or PIN presentation where the courier surface holds no connected device. Evidence deposit at a security-level compartment with clearance validation on each access (FR-039).
- Exception paths:
  - EX-01 device offline: the platform holds the assignment pending, offers a compartment behind a connected controller where one exists, and alerts ACT-03. No offline door command issues in the Proposed default.
  - EX-02 wrong compartment: the opened compartment differs from the assigned compartment. The platform blocks the deposit record, alerts ACT-03 with both compartment IDs, and directs the depositor to the assigned compartment.
  - EX-03 door jam or not closed: the platform holds the deposit in a door-fault state, blocks a second command to the door, and opens a PROC-10 task. ACT-08 clears the door and confirms closure before the platform records the deposit.
  - EX-04 occupancy mismatch: the sensor reads empty after a confirmed placement, or reads occupied before placement. The platform freezes the compartment state, alerts ACT-03, and requires an inspection record.
  - EX-05 duplicate command: the controller rejects a duplicate correlation ID. The platform reconciles on the single acknowledgment and records one deposit.
  - EX-06 credential failure: the platform denies the attempt and counts the failure under FR-022. After 5 failures the credential locks for 30 minutes.
  - EX-07 power or network loss between open and close: on restore the controller reports door state and occupancy. The platform holds the deposit pending until ACT-03 records an inspection outcome.
  - EX-10 damaged compartment: ACT-05 reports damage with a photo. The platform withdraws the compartment from assignment and opens a PROC-10 task.
- Business invariants: the platform assigns before actuation; the platform completes the deposit on door-closed plus occupancy confirmation; evidence deposit starts the custody chain at registration (FR-037) and logs each access in append-only form (FR-038); the platform never records a recipient notice for an unconfirmed deposit.
- Audit events: assignment created, door command issued, door opened (hardware), deposit confirmed, door closed (hardware), occupancy reading recorded, recipient notified, hold period started, custody event recorded (evidence, keys, assets).
- Notifications: the recipient receives the ready-for-pickup notice after step 4; ACT-03 receives EX-02, EX-03, and EX-04 alerts; ACT-07 receives custody alerts for evidence events.
- Compensating actions: ACT-03 releases a wrong assignment under FR-017, creates a new assignment with a reason, logs both assignments, and notifies affected users. ACT-08 clears a door fault under PROC-10 and the platform reopens the deposit step.
- Door safety split: software authorization validates the depositor and the assignment. Hardware confirmation proves the correct door opened, the door closed, and the occupancy sensor state. Both parts must pass before the platform records the deposit.

### PROC-05 Recipient pickup

- Actors: ACT-04 End User (Customer) (lead); ACT-05 Courier (return-to-sender variant); ACT-03 Site Manager (exceptions); ACT-12 Support Agent (customer issues).
- Trigger: ACT-04 presents a QR code, PIN, RFID credential, or guest pass at the kiosk or recipient surface. The platform delivered the credential under PROC-09 and the pickup notice under PROC-04.
- Preconditions: PROC-04 records a confirmed deposit; the credential holds active state and carries the compartment assignment or the rental assignment; the hold period has not expired, or an extension applies.
- Normal path:
  1. ACT-04 presents the credential. The platform validates credential, assignment, tenant, and expiry (FR-018, FR-019, FR-027).
  2. Software authorization sends the door command with correlation ID and expiry. Hardware confirmation returns door open state for the assigned compartment.
  3. ACT-04 removes the item and closes the door. Hardware confirmation returns door closed state and an empty occupancy reading. The platform matches both readings and records the retrieval.
  4. The platform closes the parcel or custody event, discharges the credential use under PROC-09, triggers the survey prompt (FR-027), and writes the completion audit event.
  5. For a rental-backed pickup, the platform starts or continues usage metering under PROC-06.
- Alternate paths: guest pass pickup scoped to one locker under host authorization (FR-023, PROC-09). Assisted pickup: ACT-12 opens a support case, ACT-03 verifies identity on an approved channel, and the platform issues a one-time pickup credential under PROC-09. Return-to-sender: staff initiate the return, the platform notifies ACT-05, ACT-05 collects the parcel in a PROC-04 deposit variant with return labels, and the platform logs the audit event (FR-029).
- Exception paths:
  - EX-06 credential failure, lost credential, or lockout: the platform denies the door command, counts the failure (FR-022), and offers the PROC-09 reissue path through ACT-12 or ACT-03. A lost credential triggers revocation under FR-024 before any reissue.
  - EX-02 wrong compartment: hardware confirmation names a compartment different from the assignment. The platform blocks the retrieval record and alerts ACT-03.
  - EX-03 door jam or not closed after removal: the platform holds the pickup incomplete, alerts ACT-03, and opens a PROC-10 task. ACT-08 confirms door state and occupancy before the platform closes the event.
  - EX-04 occupancy mismatch: the sensor still reads occupied after ACT-04 reports removal. The platform freezes the parcel state and requires an ACT-03 inspection.
  - EX-05 duplicate pickup attempt with one credential: the platform discharges use on the first confirmed retrieval and rejects the second attempt as a discharged credential.
  - EX-07 power or network loss between open and close: the platform reconciles on the restore report (PROC-11) and completes or reopens the pickup from hardware evidence plus an ACT-03 inspection record.
  - EX-08 unclaimed item: the platform sends threshold notifications and escalation notices, then follows the PROC-08 return path at the governing hold value. Writers record the timing conflict in Section 2 (EX-08) and apply no hard-coded value.
  - EX-09 emergency opening to retrieve a claimed item: PROC-11 governs. The platform records the emergency event in the custody trail where the item class requires custody records.
- Business invariants: the platform discharges credential use on hardware-confirmed retrieval, not on credential presentation; the platform keeps one active assignment per parcel; evidence retrieval writes a custody event with clearance validation (FR-038, FR-039).
- Audit events: credential presented, credential validated, door command issued, door opened (hardware), item removed confirmed, door closed (hardware), occupancy empty confirmed, pickup completed, survey triggered, return-to-sender initiated and completed.
- Notifications: ACT-04 receives the pickup confirmation; ACT-05 receives overdue escalation and return-to-sender notices; ACT-03 receives EX-02, EX-03, and EX-04 alerts; ACT-12 receives support case creation on assisted pickup.
- Compensating actions: ACT-12 supports credential reissue under PROC-09. ACT-03 records an inspection outcome for EX-04 and the platform reopens or closes the pickup from the inspection record. ACT-08 clears a door fault and the platform completes the step on fresh hardware confirmation.
- Door safety split: software authorization validates the credential and assignment. Hardware confirmation proves the correct door opened, the item removal occupancy change, and door closure. The platform completes pickup on confirmation match.

### PROC-06 Rental and reservation lifecycle

- Actors: ACT-04 End User (Customer) (renter, lead); ACT-02 Tenant Admin (subscriber reservation policy); ACT-03 Site Manager (assignment oversight and overrides); ACT-09 Finance Manager (rental charges in PROC-12).
- Trigger: ACT-04 requests a locker rental at the kiosk, through the recipient surface, or through a subscription-backed reservation in the office web surface.
- Preconditions: PROC-02 marks compartments ready; the plan allows the rental type (day-use, short rental, subscriber reservation); payment binds under PROC-12 or an account subscription covers the rental (FR-015, FR-050).
- Normal path:
  1. ACT-04 states need (size, duration, charging need). The platform auto-assigns a compartment under FR-012 to FR-016 rules and records the assignment.
  2. ACT-04 pays or binds the rental to an account. The platform starts usage metering (FR-051) and delivers or activates the access credential under PROC-09. Discovery Journey A records this sequence.
  3. Software authorization issues the access credential for the assigned compartment. Hardware confirmation on first use proves door actuation and occupancy behaviour for the assignment.
  4. During the rental, the platform tracks usage hours and renews or extends the assignment under FR-015. The platform sends expiry and renewal notices to ACT-04.
  5. At return or day-use expiry, the platform releases the compartment (FR-016), discharges the rental credential, closes metering, and passes charges to PROC-12 on the Locked door report or an inspection record; zero discharge or metering close on command acknowledgement alone.
- Alternate paths: subscriber reservation holds a compartment for the subscription period with renewal handling (FR-015). Walk-up day-use rental issues a time-limited assignment with automatic release on expiry (FR-016). Office web reservation by ACT-02 for a tenant subscriber group.
- Exception paths:
  - No compartment matches size or charging need: the platform returns a no-assignment outcome, offers the next closest zone where one exists, and records the unmet request count for ACT-03 capacity review.
  - EX-02 wrong compartment opened under a rental credential: the platform blocks the access record and alerts ACT-03.
  - EX-03 door jam or not closed during rental access: PROC-05 handling applies to retrieval steps; the platform holds rental state until ACT-08 confirms door repair.
  - EX-05 duplicate rental start requests from two surfaces: the platform holds one active assignment per rental request correlation ID and rejects the duplicate.
  - EX-08 rental expiry with item remaining: the platform notifies ACT-04 at configured thresholds, applies any grace rule the tenant policy states, and routes the item to PROC-08. Writers state no grace duration; tenant policy owns the value.
  - Payment failure at step 2: the platform holds the assignment in a pending-payment state for a tenant-configured window, then releases the compartment. Writers hold the window value as tenant configuration.
  - EX-10 damage found at return inspection: ACT-03 records damage and photos, and PROC-12 applies any damage charge the tenant policy states. Writers state no damage tariff in this catalog.
- Business invariants: one active assignment per compartment; day-use assignments expire and auto-release (FR-016); subscriber reservations take precedence under the Assumption order in Section 3; manual override releases the original assignment, creates the new assignment with a reason, logs both, and notifies affected users (FR-017).
- Audit events: rental requested, compartment assigned, payment bound, credential activated, usage metering started, renewal offered and accepted, rental extended, compartment released, metering closed.
- Notifications: ACT-04 receives assignment, credential, expiry, renewal, and release notices; ACT-03 receives no-assignment and override notices; ACT-09 receives charge records for settlement.
- Compensating actions: ACT-03 applies a manual override under FR-017. The platform releases an unpaid pending assignment and offers the compartment to new requests. ACT-04 extends the rental under PROC-12 charge rules or returns the item under PROC-08.
- Door safety split: software authorization validates the rental and credential. Hardware confirmation proves door actuation on first access and door closure at release inspection. The platform releases the compartment on expiry only after a door-state and occupancy report, or after an ACT-03 inspection record where the device report fails.

### PROC-07 Custody transfer for evidence, keys, and IT assets

- Actors: ACT-07 Law Enforcement Officer (evidence custodian, lead for evidence); ACT-06 IT Admin (asset custodian); ACT-02 Tenant Admin or ACT-03 Site Manager (key custodian, lead for keys); ACT-04 End User (borrower for assets and keys); ACT-11 Security Auditor (review).
- Trigger: a custodian registers an item (evidence FR-037, asset FR-031, key FR-044 by module record), a borrower checks out an item, or a custodian transfers an item to a named receiver.
- Preconditions: the item record exists with category, owner, and (for assets) serial identity; the receiving compartment meets security level (evidence, FR-014) or charging need (assets, FR-013); the receiving actor holds clearance or asset authorization (FR-039 for evidence).
- Normal path:
  1. The custodian registers the item and starts the custody record. For evidence, registration records case number and description and starts custody at registration (FR-037). For keys, the record binds the key identity to its RFID tag (module record, UC-8.1 class). For assets, the record binds metadata and serial identity (FR-031).
  2. Software authorization validates the receiver authorization and the compartment assignment under PROC-04 rules (FR-012 to FR-014). For asset checkout, the platform applies the battery check at or above 80 percent (FR-032) and offers an alternative charged device where the first device falls below threshold.
  3. Software authorization issues the door command. Hardware confirmation proves door open, item placement or retrieval occupancy change, and door close for the named compartment.
  4. The platform writes the custody event (deposit, retrieval, transfer, storage condition, tamper, release per FR-038) with actor, receiver, timestamp, and compartment. For evidence, the platform applies the digital signature and tamper-evident protection (FR-038, FR-042).
  5. The custodian confirms the transfer to the receiver on the surface. The platform notifies the receiver and schedules the return reminder for assets and keys (FR-032 reminder behaviour; FR-044, FR-045 key checkout and return records).
- Alternate paths: bulk key checkout records one custody event per key with a parent bulk reference (FR-047 class). Transfer between custodians without a locker move records a custody transfer event with both signatures where the tenant policy requires signatures. Evidence transfer to a court or audit recipient completes through a governed export under PROC-11 step for evidence export (FR-040).
- Exception paths:
  - Clearance or authorization failure (evidence FR-039): the platform denies the event, returns HTTP 403 to the surface, sends a security alert to ACT-07 and ACT-11, and writes the denial audit event. No credential or role grants a bypass in this catalog.
  - Battery below 80 percent (assets): the platform holds the checkout, offers an alternative charged device, and records the offer outcome. Writers record an open question on the battery check subject (requesting asset battery or in-locker device battery) for the Domain Expert with the Embedded/IoT Engineer.
  - No charging-capable compartment available: the platform notifies ACT-06, states the wait in text at the kiosk, and records the unmet checkout.
  - EX-02 wrong compartment, EX-03 door fault, EX-04 occupancy mismatch: PROC-04 handling applies. For evidence, the platform also freezes the custody record and alerts ACT-07.
  - EX-06 credential failure: FR-022 lockout applies. The platform denies repeated attempts and alerts the custodian.
  - EX-10 disputed custody: receiver and custodian disagree on item identity or condition. The platform freezes further transfers for the item, preserves all custody events, and routes the dispute to the custodian role (ACT-07 for evidence, ACT-06 for assets) with ACT-11 visibility.
  - EX-09 emergency opening of a custody compartment: PROC-11 governs. The platform writes the emergency event into the custody chain.
- Business invariants: evidence custody events are append-only and tamper-evident; no actor edits a logged custody event (FR-042); each custody event names giver, receiver, item, compartment, and time; key and asset custody records track real-time location as module records state (FR-048 key location class; FR-034 charging state for assets).
- Audit events: item registered, custody started, checkout authorized, battery check recorded, door command issued, hardware confirmation received, custody event written, transfer confirmed, return reminder scheduled, denial recorded, dispute opened.
- Notifications: the receiver receives the transfer confirmation; the custodian receives transfer completion; ACT-11 receives denial, tamper, and dispute alerts for evidence; ACT-06 receives no-charging-locker and overdue asset notices.
- Compensating actions: the custodian reverses a mistaken transfer with a compensating custody event that references the original event; the platform never edits the original event. ACT-06 reassigns a charged asset after a battery hold. ACT-03 inspects the compartment after EX-04 and the platform resumes custody steps from the inspection record.
- Door safety split: software authorization validates clearance, assignment, and battery state. Hardware confirmation proves door actuation, occupancy change, and closure. The platform writes the custody event on confirmation match and writes a denial or fault record on mismatch.

### PROC-08 Return and check-in

- Actors: ACT-04 End User (Customer) (returner); ACT-05 Courier (parcel return collection); ACT-06 IT Admin (asset check-in lead); ACT-03 Site Manager (parcel return initiation and inspections); ACT-07 Law Enforcement Officer (evidence release).
- Trigger: a borrower returns an asset or key, a renter ends a rental, a recipient or courier returns a parcel, or a custodian releases evidence.
- Preconditions: an open custody, rental, or parcel record exists; the returner holds the item and a return credential or assignment; a return compartment is available or the original compartment is free.
- Normal path:
  1. The returner presents the return credential or assignment code. The platform validates the open record and the item identity where the surface supports identity capture (serial scan, RFID, assignment code).
  2. The platform assigns a return compartment under PROC-04 assignment rules, or reopens the original compartment where policy allows.
  3. Software authorization issues the door command. Hardware confirmation proves door open for the return compartment.
  4. The returner places the item and closes the door. Hardware confirmation proves door closed state and occupancy. For assets, the platform validates device condition and updates asset status (FR-033). For keys, the platform records the return (FR-045). For parcels, staff-initiated return-to-sender completes on courier collection (FR-029).
  5. The platform releases the original assignment or rental, discharges the return credential, closes the custody or parcel record, and writes the check-in audit event. For evidence release, the platform writes the release custody event (FR-038) and preserves the chain for export.
- Alternate paths: overdue parcel return after EX-08 escalation (FR-028, FR-029). Asset check-in with a condition fault routes the asset to PROC-10 and holds the borrower record open pending ACT-06 disposition. Rental return with damage records damage under PROC-06.
- Exception paths:
  - EX-04 occupancy mismatch at placement: the platform freezes the return record and requires an ACT-03 or ACT-06 inspection.
  - EX-03 door not closed: PROC-04 handling applies; the platform completes check-in on confirmed closure after ACT-08 clearance.
  - EX-02 wrong return compartment: the platform blocks the check-in record and alerts ACT-03.
  - EX-01 device offline at return: the platform offers a connected compartment and holds the open record; no offline check-in confirmation issues in the Proposed default.
  - Condition fault (asset damage, evidence seal mismatch, key damage): the platform records condition evidence (photo where the surface supports capture), opens a PROC-10 task, and holds the borrower or custodian record for ACT-06 or ACT-07 disposition.
  - EX-08 unclaimed parcel at the return deadline: staff initiate return-to-sender, the platform notifies ACT-05, ACT-05 collects the parcel, and the platform logs the return (FR-028, FR-029). Timing follows the EX-08 decision in Section 2.
  - EX-10 disputed condition at check-in: the platform preserves both condition records, freezes billing settlement for the item under PROC-12, and routes the dispute to ACT-06 or ACT-03.
- Business invariants: check-in completes on hardware-confirmed placement and closure; asset status updates on check-in (FR-033); evidence release appends a custody event and preserves the full chain (FR-038, FR-042); the platform releases the compartment after confirmed check-in or after an inspection record.
- Audit events: return presented, compartment assigned, door command issued, hardware confirmation received, condition recorded, check-in completed, compartment released, credential discharged, return-to-sender completed.
- Notifications: the returner receives the check-in confirmation; the custodian receives custody closure notice; ACT-03 receives EX-02, EX-03, and EX-04 alerts; ACT-05 receives return-to-sender collection notices.
- Compensating actions: ACT-06 or ACT-03 records an inspection outcome and the platform completes or reopens check-in from the inspection record. The platform reverses a check-in with a compensating custody event where the item returns to the borrower under a recorded reason.
- Door safety split: software authorization validates the open record. Hardware confirmation proves door actuation, item placement occupancy, and closure. The platform completes check-in on confirmation match and updates asset or custody state at that point.

### PROC-09 Credential lifecycle: issue, activate, use, revoke

- Actors: ACT-01 Platform Admin (platform credentials and lockout administration); ACT-02 Tenant Admin (tenant users); ACT-04 End User (Customer) (holder); ACT-05 Courier (holder); ACT-07 Law Enforcement Officer (evidence access holder); ACT-12 Support Agent (lost credential support); ACT-03 Site Manager (assisted reissue approval).
- Trigger: tenant user registration, a parcel or rental assignment, host guest-pass request (FR-023), or a lost credential report.
- Preconditions: the identity record exists (FR-073 registration; FR-074 authentication; FR-076 role grant); the tenant policy allows the credential type (PIN FR-018, QR/JWT FR-019, RFID FR-020, biometric FR-021, guest pass FR-023).
- Normal path:
  1. Issue: the issuer creates the credential bound to one actor, one tenant, and one assignment or scope. The platform records issuer, type, scope, and expiry rule. Guest pass issuance notifies the host and logs access scope to one locker (FR-023).
  2. Activate: the holder confirms identity on the recipient surface or kiosk and activates the credential. The platform records activation time and holder confirmation. MFA applies to office web accounts under FR-077 (TOTP) and SSO under FR-078 where the tenant enables it.
  3. Use: the holder presents the credential at the kiosk, reader, or recipient surface. The platform validates type-specific proof, assignment match, expiry, and lockout state. Success resets the failure counter (FR-022). Each use writes an access audit event. Hardware confirmation of door actuation completes the physical step under PROC-04, PROC-05, PROC-06, PROC-07, or PROC-08.
  4. Expire or revoke: expiry closes the credential at the recorded time. Revocation invalidates the credential at once, terminates active sessions, logs the revocation, and allows no reactivation (FR-024). The issuer or ACT-01 executes revocation.
- Alternate paths: guest pass with host-defined duration inside tenant policy (FR-023; writers state no duration value, tenant configuration owns the value). RFID badge presentation for employees (discovery Journey E step 1: badge plus PIN). Biometric presentation where a device profile supports it (FR-021); writers hold template storage location as Unknown pending the Security Engineer decision.
- Exception paths:
  - EX-06 credential failure: the platform counts failures per credential. Five failures lock the credential for 30 minutes; ten failures revoke the credential (FR-022). The platform sends lockout alerts to the issuer and ACT-12.
  - Lost credential: ACT-12 or the holder reports the loss. The platform revokes the lost credential under FR-024 first, then issues a replacement under ACT-03 approval where the assignment stays live.
  - EX-05 duplicate presentation after discharge: the platform rejects a discharged credential and records the attempt.
  - Offline presentation: the platform holds no validated offline rule. Writers state the fail-closed Proposed default from Section 3: no door command issues on a cached credential without platform validation. The Security Engineer owns the decision.
  - Holder identity mismatch at activation: the platform blocks activation, records the mismatch, and routes the holder to ACT-12 support.
- Business invariants: a credential binds to one holder and one tenant; guest passes scope to one locker; revocation is instant and holds no reactivation path (FR-024); lockout counters reset on success (FR-022); biometric processing follows a separate necessity and privacy assessment and writers assume no raw biometric storage by the platform.
- Audit events: credential issued, credential activated, authentication success, authentication failure, lockout applied, lockout alert sent, guest pass issued, host notified, credential revoked, sessions terminated, replacement issued.
- Notifications: the holder receives issuance and activation confirmations; the host receives the guest pass notice (FR-023); the issuer and ACT-12 receive lockout and revocation alerts; ACT-11 receives revocation records for evidence scope.
- Compensating actions: ACT-12 supports holder recovery, ACT-03 approves replacement issue, and the platform preserves the revoked credential record in audit history. ACT-01 administers platform lockout resets under recorded reason where policy allows a reset.
- Door safety split: software authorization validates the credential. Hardware confirmation (reader result plus door actuation plus occupancy) completes the physical access. A valid credential without hardware confirmation records an access attempt and completes no custody or rental step.

### PROC-10 Maintenance work order

- Actors: ACT-03 Site Manager (creates and assigns); ACT-08 Maintenance Technician (executes); ACT-06 IT Admin (asset preventive maintenance); ACT-10 Hardware Integrator (device faults); ACT-12 Support Agent (customer-reported faults).
- Trigger: a threshold alert (FR-010), a door or occupancy fault (EX-03, EX-04), a damage report (EX-10), a scheduled preventive task (FR-063, FR-066), or a manual request by ACT-03.
- Preconditions: the fault or schedule record names site, bank, and compartment or device; the asset or compartment holds a maintenance-capable state in the platform.
- Normal path:
  1. ACT-03 creates the work order with priority and photos where the surface supports capture (FR-061). The platform records creator, priority, and linked fault or schedule.
  2. ACT-03 assigns a technician and a schedule window (FR-062). The platform notifies ACT-08 and reserves parts from inventory where the task needs parts (FR-064).
  3. ACT-08 accepts the task, places the compartment or device in a maintenance state, and performs repair. Software authorization marks the compartment out of assignment at task start. Hardware confirmation returns door state, sensor readings, and device health after repair.
  4. ACT-08 records work performed, parts consumed, and test results. The platform writes maintenance history (FR-065) and returns the compartment to assignment-ready state on ACT-03 verification.
  5. ACT-03 closes the work order and releases the asset or compartment to service. The platform records closure with actor and date.
- Alternate paths: preventive maintenance scheduling by calendar or usage counters (FR-063, FR-066), including IT asset preventive schedules (FR-035). Threshold-origin automatic work order creation where the tenant enables it; writers hold the enable rule as tenant policy.
- Exception paths:
  - EX-03 door jam persists after repair: ACT-08 escalates to ACT-10, keeps the compartment out of assignment, and records blocked state in the work order.
  - EX-01 device offline during repair: ACT-08 records on-site findings, and the platform holds the work order open until telemetry confirms restored state or ACT-03 accepts an on-site verification record.
  - Parts unavailable: the platform holds the work order, alerts ACT-03, and records the parts shortage against inventory (FR-064).
  - EX-09 emergency opening during maintenance: PROC-11 governs the opening; the work order records the emergency event reference.
  - Repair test failure: the platform keeps the compartment in maintenance state and returns the task to ACT-08 with the failed test readings.
- Business invariants: the platform excludes maintenance compartments from assignment (FR-013); the platform records history for each completed repair (FR-065); return to service requires verification, not repair completion alone.
- Audit events: work order created, technician assigned, parts reserved, maintenance state entered, repair recorded, hardware test readings recorded, compartment returned to service, work order closed.
- Notifications: ACT-08 receives assignment and schedule notices; ACT-03 receives threshold, parts, and escalation alerts; affected holders receive service interruption notices where a live assignment uses the compartment.
- Compensating actions: ACT-03 reassigns a live compartment under FR-017 where maintenance blocks a rental or custody step, with notices to affected users. ACT-08 records a parts return and the platform restores inventory counts.
- Door safety split: software authorization places the compartment in maintenance state and authorizes technician test commands. Hardware confirmation returns post-repair door state, sensor readings, and telemetry. The platform returns the compartment to service on verification of hardware readings.

### PROC-11 Incident and exception handling

- Actors: ACT-03 Site Manager (incident lead at site); ACT-12 Support Agent (customer cases); ACT-08 Maintenance Technician (physical repair); ACT-10 Hardware Integrator (device faults); ACT-11 Security Auditor (security incidents); ACT-01 Platform Admin (platform incidents).
- Trigger: any EX-01 to EX-10 event, a threshold alert (FR-010), a tamper alert, a denied evidence access (FR-039), or a customer dispute (FR-030 damage claim class).
- Preconditions: the platform holds the source event record (telemetry, command log, credential log, or support case) with tenant, site, and compartment identity.
- Normal path:
  1. The platform raises an incident record from the source event and alerts the role the exception register names (ACT-03 for site faults, ACT-11 for security and custody events, ACT-01 for platform faults). Alert channels follow FR-067 to FR-071 (email, SMS, push, webhook, in-app): the tenant template set governs channel choice (FR-072).
  2. ACT-03 or ACT-12 triages the incident, links affected assignments, credentials, and compartments, and records the triage decision (continue, hold, release, escalate).
  3. The assigned actor executes the recovery step for the exception class: PROC-10 for physical faults, PROC-09 for credential faults, PROC-04 to PROC-08 inspection records for occupancy and custody faults.
  4. The platform reconciles in-flight steps against hardware reports and records the reconciliation outcome per step (completed, reopened, compensated).
  5. The incident owner closes the incident with a summary, linked work orders or cases, and a customer notice where a customer assignment was affected. The platform retains the incident record in audit history.
- Alternate paths: emergency opening (EX-09): the authorizer records reason and actors, the platform issues the emergency command, hardware confirmation reports door state, and ACT-03 records post-opening inspection (contents, occupancy, reseal where applicable). For evidence, ACT-07 records the emergency event in the custody chain. Evidence export for court or audit use runs as a governed step: ACT-07 exports PDF, CSV, or JSON with custody records and signatures, and the platform logs the export (FR-040).
- Exception paths:
  - EX-07 power or network loss: the platform lists every in-flight step at loss time, holds each step pending, and reconciles from controller restore reports plus inspection records. No step completes on software intent during the outage.
  - EX-01 prolonged device offline: ACT-10 attends site under PROC-10; the platform withdraws compartments behind the controller from new assignment after a tenant-configured threshold (value Unknown, tenant policy owns the value).
  - EX-05 duplicate or stale command storm: the platform rate-limits commands per compartment, rejects expired commands, and alerts ACT-10.
  - EX-10 disputed custody or damage claim: the platform freezes transfers and billing settlement for the item, preserves condition records, and routes disposition to ACT-07 (evidence), ACT-06 (assets), or ACT-03 (facility damage). ACT-12 owns the customer communication record (FR-030 class).
  - Incident recurrence on one compartment: ACT-03 withdraws the compartment from assignment and opens a PROC-10 review task.
- Business invariants: the platform preserves source telemetry, command, and credential records through incident handling; custody records stay append-only through disputes (FR-042); every emergency opening carries a named authorizer and reason; incident closure requires a recorded outcome for each affected in-flight step.
- Audit events: incident raised, alert sent, triage recorded, recovery step recorded, reconciliation outcome per step, emergency command issued, emergency opening confirmed, evidence export logged, incident closed.
- Notifications: role alerts per FR-067 to FR-071; affected holders receive delay or recovery notices; ACT-11 receives security, tamper, emergency, and export notices.
- Compensating actions: ACT-03 releases and reassigns affected assignments under FR-017. ACT-08 completes PROC-10 recovery. ACT-12 closes customer cases with a recorded resolution. The platform replays no door command on its own after EX-07; a human authorizer reissues a fresh command with a new correlation ID where the step stays valid.
- Door safety split: software authorization governs incident triage and any reissued command. Hardware confirmation (restore reports, door state, occupancy) drives reconciliation. The platform never completes an interrupted step from the pre-loss intent record alone.

### PROC-12 Billing settlement

- Actors: ACT-09 Finance Manager (tenant finance lead); ACT-02 Tenant Admin (payment methods and invoices); ACT-01 Platform Admin (plan catalog); ACT-04 End User (Customer) (rental charges where the rental model charges the end user).
- Trigger: subscription activation (FR-050), a billing cycle boundary, a usage threshold (FR-059), a rental completion under PROC-06, or a manual invoice request.
- Preconditions: PROC-01 records the tenant plan (FR-049 plan definition; FR-085 to FR-090 plan and pricing records); the payment method record exists where the model requires payment (FR-055).
- Normal path:
  1. The platform meters usage: locker usage hours, API calls, and storage usage, with a real-time dashboard view (FR-051). Writers keep rental usage metering apart from tenant subscription metering in record names.
  2. The platform calculates charges: recurring subscription fee, usage overages, prorated adjustments on upgrade (immediate effect) or downgrade (next cycle effect) (FR-052, FR-058, FR-059). The platform applies credits and refunds under ACT-09 approval.
  3. The platform generates the monthly invoice with PDF download and tax calculation (FR-056), processes payment, and issues the receipt (FR-057). Webhook notices confirm payment outcomes to the tenant and to ASTAKE-INT-01 (Assumption) where a webhook registration exists (FR-070 class).
  4. On failed payment, the platform applies failed-payment handling: notice to ACT-02 and ACT-09, a grace period under tenant policy, and feature restriction where policy states. Writers state no grace duration; the FR set states renewal grace handling (FR-054) and states no timing values.
  5. ACT-09 reviews revenue reports: MRR and ARR, revenue by tenant and plan, churn analysis, and export (FR-060). The platform records report exports.
- Alternate paths: subscription cancellation records request and confirmation, retains data under policy, and keeps a reactivation option (FR-053). Renewal applies auto-renewal, reminders, failed renewal handling, and grace (FR-054). Plan change mid-cycle applies FR-052 timing. Damage or dispute holds under PROC-08 (EX-10) block settlement for the affected item line until disposition.
- Exception paths:
  - Payment provider failure or webhook loss: the platform holds the invoice in a pending state, reconciles on provider confirmation, and never marks a charge settled from request intent alone.
  - Duplicate payment callback: the platform deduplicates on the provider payment reference and records one settlement (EX-05 handling on financial callbacks).
  - Usage record gap during EX-01 or EX-07: the platform flags the metering gap on the invoice record and ACT-09 records the adjustment decision before issue.
  - Cancellation with live rentals or custody: the platform completes settlement for live records under PROC-13 rules before feature restriction applies.
- Business invariants: upgrade takes effect at once and downgrade at the next cycle (FR-052); every settled charge traces to a metering or plan record; refunds and credits carry ACT-09 approval records; settlement completes on provider confirmation.
- Audit events: plan selected, payment method stored, usage metered, threshold alert sent, invoice generated, payment processed, receipt issued, payment failed, credit or refund applied, subscription cancelled, subscription renewed, revenue report exported.
- Notifications: ACT-02 and ACT-09 receive invoice, payment, failure, and renewal notices; ACT-04 receives rental charge notices where the model applies; ASTAKE-INT-01 (Assumption) receives webhook notices.
- Compensating actions: ACT-09 issues a credit or refund record referencing the original invoice. The platform reissues a corrected invoice as a new record and preserves the original in audit history. ACT-02 updates the payment method and the platform retries settlement under the failed-payment record.
- Door safety split: no door moves in PROC-12. Software authorization governs financial records. Hardware confirmation is not applicable. Settlement completion follows provider confirmation, an external confirmation pattern parallel to hardware confirmation for physical steps.

### PROC-13 Tenant offboarding and decommissioning

- Actors: ACT-01 Platform Admin (platform lead); ACT-02 Tenant Admin (tenant confirmations); ACT-09 Finance Manager (final settlement); ACT-03 Site Manager (site closure); ACT-10 Hardware Integrator (device removal); ACT-11 Security Auditor (export verification).
- Trigger: tenant cancellation (FR-053 records request and confirmation), contract end, tenant deletion request (FR-007), or a device or site retirement decision by ACT-03 or ACT-10.
- Preconditions: open custody, rental, and parcel records hold recorded dispositions or transfer plans; the final settlement position is known or scheduled under PROC-12.
- Normal path:
  1. ACT-01 records the offboarding decision, reason, and effective date. The platform blocks new tenant onboarding intake for the tenant and notifies ACT-02 and ACT-09.
  2. ACT-03 and custodians close or transfer live records: parcels return under PROC-08, evidence transfers or exports under PROC-07 and PROC-11 (FR-040), assets return under PROC-08, rentals end under PROC-06.
  3. ACT-09 completes final settlement under PROC-12, issuing the final invoice and recording credits or refunds.
  4. ACT-10 deregisters controllers and readers, records device removal, and confirms telemetry cessation. The platform preserves device and telemetry history under retention policy.
  5. ACT-01 exports tenant data (FR-006 class: GDPR data export in JSON and CSV) where the tenant requests export, verifies the export record with ACT-11, and executes deletion with PII anonymization under FR-007 only after the export and retention checks pass. Writers hold retention periods as Unknown pending the Compliance/Privacy owner.
- Alternate paths: site closure inside a continuing tenant: ACT-03 withdraws the site from assignment, completes PROC-08 returns for live records at the site, ACT-10 decommissions site devices, and the platform retains the site record as closed. Device replacement follows PROC-03 alternate path without tenant offboarding steps 1 to 5.
- Exception paths:
  - Live custody record without disposition at the effective date: the platform holds deletion, alerts ACT-01 and the custodian role, and keeps the compartment in a secured state until disposition or a governed transfer completes.
  - EX-01 or EX-07 device unreachable at removal: ACT-10 records on-site removal verification; the platform closes the device record on the on-site record and flags telemetry history as truncated at last contact.
  - Export failure: ACT-01 holds deletion and reruns the export; the platform preserves the tenant record until a verified export exists.
  - Settlement dispute: ACT-09 holds final invoice issue, records the dispute, and ACT-01 holds deletion until settlement or a written waiver exists. Writers hold waiver authority as Unknown pending sponsor confirmation.
- Business invariants: deletion follows verified export and retention checks (FR-006, FR-007); custody chains export with evidence records before tenant deletion (FR-040); the platform preserves audit history under retention policy after tenant closure; suspension (FR-005) differs from deletion and keeps reactivation open.
- Audit events: offboarding initiated, live record dispositions recorded, final settlement issued, device deregistered, telemetry ceased, data export produced, export verified, tenant deleted, PII anonymization recorded, site closed.
- Notifications: ACT-02, ACT-09, ACT-03, and custodians receive offboarding milestone notices; ACT-11 receives export and deletion verification notices; affected holders receive return or transfer instructions.
- Compensating actions: ACT-01 reverses a suspension under FR-005 where offboarding halts before deletion. The platform reopens a closed site record under ACT-03 authority where closure was recorded in error, with a compensating audit event.
- Door safety split: software authorization governs offboarding records and final door commands for last returns under PROC-08. Hardware confirmation proves final compartment state (closed, empty, or secured) before ACT-10 removes a controller. The platform records site closure on the hardware state report or on an ACT-08 on-site verification record.

## 5. Measurement hooks

Writers derive process measures from audit events in Section 4 and state no target values in this catalog. The metric owner in the KPI model sets targets after a baseline period.

| Measure | Source events | Owner role (Proposed) |
|---|---|---|
| Assignment latency and no-assignment count | PROC-04 and PROC-06 assignment created and unmet request records | A3 analyst with A6 reviewer |
| Deposit-to-notice completion rate and door-fault rate | PROC-04 confirmation and EX-03 records; PROC-10 work orders | ACT-03 Site Manager role |
| Pickup success and credential lockout counts | PROC-05 completion records; PROC-09 failure and lockout records | ACT-12 Support Agent role |
| Overdue and unclaimed counts | PROC-05 EX-08 records; PROC-08 return-to-sender completion | ACT-03 Site Manager role |
| Custody denial and dispute counts | PROC-07 denial and dispute records | ACT-11 Security Auditor role |
| Billing settlement failure rate | PROC-12 payment failed and reconciled records | ACT-09 Finance Manager role |

## 6. Open decisions carried by this catalog

| # | Decision | Owner role | Catalog impact |
|---|---|---|---|
| 1 | Offline credential presentation and offline deposit behaviour (fail closed, cached validation, or queued confirmation) | Security Engineer with System Architect | EX-01, EX-06, PROC-05, PROC-08 |
| 2 | Hold, reminder, grace, and auto-return timing for overdue parcels (72 hour module default against 7 day FR-028) | Domain Expert with Product Manager | EX-08, PROC-05, PROC-08 |
| 3 | Total assignment priority order and manual override limits on security-level assignments | Domain Expert with Product Manager | Section 3 order (Assumption), PROC-04, PROC-06, PROC-07 |
| 4 | Battery check subject for the 80 percent rule (FR-013, FR-032) | Domain Expert with Embedded/IoT Engineer | PROC-07 asset checkout |
| 5 | Hold and grace durations for renewals, failed payments, and rental expiry | Tenant policy owner with A3 analyst | PROC-06, PROC-12 |
| 6 | Dual-control requirement and authorizer list for emergency opening (EX-09) | Security Engineer with ACT-11 reviewer | PROC-11 |
| 7 | Retention periods and legal hold ownership for custody, audit, and offboarding records | Compliance/Privacy with Domain Expert | PROC-07, PROC-13 |
| 8 | On-site surface for ACT-08 Maintenance Technician (office web on tablet, field application, or kiosk mode) | Business Analyst with Domain Expert | PROC-10, PROC-11 |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the catalog Proposed and claim process validation for zero rows.
