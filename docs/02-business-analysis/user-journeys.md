---
id: UJ-CAT
title: LockSys User Journeys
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

# LockSys User Journeys (UJ-CAT)

Owner: A3-product-business-analyst. Reviewers: A6-domain-module-architect, A10-iot-hardware-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Writers claim approval for zero journeys. Person names stay Unknown.

## 1. Purpose and basis

The A3 analyst restates and extends five journeys, UJ-01 to UJ-05, for Phase 02. The A6 domain architect reviews decision points and custody rules. The A10 IoT and hardware architect reviews surface sequences where doors move and degraded exits. Readers use a journey to walk one actor goal across surfaces, to find decision points and failure exits, and to carry accessibility needs into surface design.

Writers restate discovery journeys A to E in the end-to-end system design discovery in LockSys terms: Journey D becomes UJ-01 tenant onboarding, Journey B becomes UJ-02 parcel deposit and pickup, Journey E becomes UJ-03 IT asset checkout and check-in, the custody steps in Journey C and the evidence rules become UJ-04 evidence custody, and Journey A becomes UJ-05 rental and reservation. Writers extend each journey with decision points, failure exits, and accessibility notes from the project context baseline Section 6 workflow list and from exception codes EX-01 to EX-10 in the [business process catalog](business-process-catalog.md). Writers trace surface bands to [service blueprints](service-blueprints.md). Writers name sources in words, including the BMAD EXPERIENCE set journey frame for asset checkout. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers reuse actor IDs ACT-01 to ACT-12 and ASTAKE-INT-01 (Assumption) from the [persona and role catalog](../01-product/persona-role-catalog.md). Writers add no new actor ID. Writers record two channel facts as Contradictory and Proposed. The charter excludes native mobile applications from v1. Owner direction dated 2026-12-15 mandates mobile customer and courier application design. DEC-P00-01 owns the channel decision. Writers name the operator surface as field application or PWA and the recipient surface as recipient experience, and writers mark native application form Proposed pending DEC-P00-01. Offline behaviour per surface stays Unknown, with a fail-closed Proposed default for door commands.

Each journey states persona, surface sequence with handoffs, decision points, failure exits, accessibility notes, and completion evidence. Writers state the door safety split where a door moves: software authorization validates the actor and assignment; hardware confirmation proves door actuation, door state, and occupancy. The journey completes a physical step on confirmation match.

## 2. Journey index

| Journey | Goal | Lead persona | Processes |
|---|---|---|---|
| UJ-01 Tenant onboarding | Take a tenant from creation to an accepted, billable facility | ACT-01 Platform Admin, then ACT-02 Tenant Admin | PROC-01, PROC-02, PROC-03 |
| UJ-02 Parcel deposit and pickup | Move one parcel from sender registration to recipient retrieval or return | ACT-05 Courier, then ACT-04 End User | PROC-04, PROC-05, PROC-08, PROC-09 |
| UJ-03 IT asset checkout and check-in | Loan one charged asset to an employee and close the loan on condition-checked return | ACT-04 End User (employee), overseen by ACT-06 IT Admin | PROC-07 (assets), PROC-08 |
| UJ-04 Evidence custody | Register evidence, hold custody through transfers, and export the chain | ACT-07 Law Enforcement Officer | PROC-07 (evidence), PROC-08, PROC-11 |
| UJ-05 Rental and reservation | Rent one locker from request to release and settlement | ACT-04 End User (renter) | PROC-06, PROC-09, PROC-12 |

### UJ-01 Tenant onboarding

- Persona: ACT-01 Platform Admin creates and configures the tenant. ACT-02 Tenant Admin receives the tenant, onboards users, builds the facility, and activates billing. ACT-10 Hardware Integrator provisions devices. ACT-03 Site Manager accepts the facility. Goal: open a tenant that holds users, a facility, accepted devices, and an active subscription. Context: office web and CLI work on a connected network; device work at the site.
- Surface sequence:
  1. Office web: ACT-01 creates the tenant with slug, organization, and plan (FR-001). Handoff: office web to platform API.
  2. Office web: ACT-01 applies branding, feature flags, and SLA parameters (FR-002 to FR-004). Handoff: office web to platform API.
  3. CLI: ACT-01 or an operator repeats or verifies provisioning through the CLI against the platform API for a second environment or a partial-setup repair. The CLI writes no tenant record outside the API. Handoff: CLI to platform API.
  4. Platform API to office web: the platform provisions the default tenant admin, applies isolation, and writes the audit event.
  5. Office web: ACT-02 registers users, assigns roles, and enforces MFA (FR-073, FR-076, FR-077). Handoff: office web to identity records in the platform.
  6. Office web: ACT-02 builds Site, Zone, LockerBank, LockerUnit (FR-008). ACT-10 registers controllers and proves telemetry and one test door cycle per PROC-03. Handoff: office web and CLI to device layer registration.
  7. Recipient experience: ACT-02 activates the default tenant admin account and completes MFA enrolment. Handoff: recipient surface to identity records.
  8. Office web: ACT-02 activates subscription and payment (FR-050, FR-055 to FR-058). ACT-03 accepts the facility. Handoff: office web to billing records in the platform.
- Decision points:
  - D1 at step 1: slug collision. The platform rejects the duplicate and returns the conflicting tenant record to ACT-01.
  - D2 at step 3: CLI path selection. The operator chooses the office web path for a single tenant setup and the CLI path for repeatable rollout or repair. Audit coverage holds equal on both paths.
  - D3 at step 6: facility acceptance. ACT-03 accepts per zone; the platform enables assignment per accepted zone and holds the remainder.
  - D4 at step 8: payment outcome. Provider confirmation activates the subscription; a failure holds the tenant inactive and returns ACT-02 to payment setup.
- Failure exits:
  - EX-05 duplicate provisioning request: the platform holds one tenant per slug and routes ACT-01 to the existing record.
  - Partial CLI failure: the platform lists completed and failed steps; the operator reruns the failed step in place and confirms state with ACT-02.
  - EX-01 device offline at provisioning test: the platform holds the device pending, alerts ACT-03, and blocks assignment behind the controller until PROC-03 confirmation passes.
  - ADA count below the FR-011 floor at step 6: the platform flags the facility, alerts ACT-03, and ACT-03 records a remediation plan before opening remaining zones.
  - Tenant suspension exit (FR-005): ACT-01 suspends the tenant with a recorded reason; new assignments stop and live custody and rental records persist.
- Accessibility notes: office web forms carry labels, error text in text form, and keyboard operation under WCAG 2.2 (Proposed). MFA enrolment offers a non-SMS path where the tenant enables TOTP (FR-077); writers hold channel choice as tenant policy. CLI output states outcomes in plain text lines for screen reader and log capture.
- Completion evidence: tenant created audit event, configuration change records, device acceptance event with hardware confirmation, role grant records, subscription activation record.

### UJ-02 Parcel deposit and pickup

- Persona: ACT-05 Courier deposits and collects returns. ACT-04 End User (Customer) receives and picks up. ACT-03 Site Manager handles site exceptions. ACT-12 Support Agent owns customer cases, including lost credentials and damage claims. Goal (courier): deposit one parcel and confirm the deposit. Goal (recipient): retrieve the parcel with a valid credential and confirm removal. Context: courier work on a field surface or kiosk at the bank; recipient work at the kiosk with a QR code, PIN, RFID credential, or guest pass.
- Surface sequence:
  1. Sender surface to platform API: the sender pre-registers the parcel; the platform generates the assignment code (FR-025) and records recipient identity.
  2. Courier application or kiosk to platform API: ACT-05 scans the assignment code or enters the code. The platform auto-assigns a compartment (FR-012, FR-026). Handoff: courier surface to device layer.
  3. Device layer to courier surface: software authorization issues the door command; hardware confirmation reports the assigned door open. ACT-05 places the parcel, closes the door, and confirms. Handoff: device layer to platform API.
  4. Platform API to recipient experience: the platform records the deposit on door-closed plus occupancy confirmation, starts the hold period, and sends the pickup notice with credential data.
  5. Recipient experience to kiosk: ACT-04 presents the QR code or PIN at the kiosk. The platform validates credential and assignment (FR-018, FR-019, FR-027). Handoff: kiosk to device layer.
  6. Device layer to platform API: hardware confirmation reports door open; ACT-04 removes the parcel and closes the door; hardware confirmation reports empty occupancy. The platform records retrieval and triggers the survey prompt (FR-027).
  7. Overdue branch, platform API to notification channels: the platform sends threshold notices and escalation notices (FR-028). At the governing return point, ACT-03 initiates return-to-sender, ACT-05 collects the parcel, and the platform logs the return (FR-029). Handoff: office web to courier surface to device layer.
- Decision points:
  - D1 at step 2: assignment outcome. A matching compartment assigns; no matching compartment returns a no-assignment outcome and routes ACT-05 to ACT-03 handling.
  - D2 at step 3: hardware match. Door-open confirmation for a different compartment (EX-02) blocks the deposit record and alerts ACT-03.
  - D3 at step 5: credential validation. Success issues the door command; failure counts under FR-022 and offers the ACT-12 support path after lockout thresholds.
  - D4 at step 7: overdue handling. Threshold notices escalate per tenant schedule; return-to-sender starts at the governing hold value. Writers record the timing conflict (72 hour module default against 7 day FR-028) and apply no hard-coded value.
- Failure exits:
  - EX-03 door jam or door not closed at deposit or pickup: the platform holds the step, blocks a second command to the door, and opens a PROC-10 task for ACT-08.
  - EX-04 occupancy mismatch: the platform freezes parcel state, alerts ACT-03, and completes the step only from an inspection record plus fresh hardware confirmation.
  - EX-06 lost credential: ACT-12 verifies the holder on an approved channel, the platform revokes the lost credential (FR-024), and ACT-03 approval supports a one-time replacement credential.
  - EX-01 device offline at the bank: the platform holds the assignment pending, offers a compartment behind a connected controller where one exists, and alerts ACT-03. Writers claim no offline deposit confirmation.
  - EX-07 power or network loss between open and close: on restore, the platform reconciles from the controller report and an ACT-03 inspection record (PROC-11).
  - Damage claim exit: ACT-04 reports damage through the recipient surface or ACT-12 case handling (FR-030 class); the platform preserves deposit and pickup evidence for disposition.
- Accessibility notes: kiosk credential entry offers PIN entry as an alternative to QR scanning, with on-screen text for each state change and a timeout notice before hold expiry at the kiosk (Proposed). Pickup notices carry compartment location in text, not in a map image alone. ADA-compliant compartments per FR-011 (at least 5 percent, no fewer than one of each type) give ACT-04 a reachable bank option where the facility counts apply. Audio cues support door state where the kiosk hardware provides them; writers hold audio provision as Unknown per device profile.
- Completion evidence: assignment audit event, deposit confirmation with hardware readings, recipient notice record, credential validation record, retrieval confirmation, survey trigger record, and (overdue branch) escalation and return-to-sender audit events.

### UJ-03 IT asset checkout and check-in

- Persona: ACT-04 End User (Customer) in the employee role borrows and returns assets. ACT-06 IT Admin oversees asset records, charging lockers, and loan exceptions. ACT-03 Site Manager covers site-level faults. Goal: borrow a charged asset for one loan period and return the asset in recorded condition. Context: kiosk at the charging bank; employee holds a badge and PIN.
- Surface sequence:
  1. Kiosk to platform API: the employee presents badge and PIN. The platform checks checkout authorization (FR-032) and records denial on failure.
  2. Platform API to kiosk: the platform applies the battery check at or above 80 percent and assigns a charging compartment. On a low first device, the platform offers an alternative charged device with the accepted device identity.
  3. Device layer to kiosk: software authorization issues the door command; hardware confirmation reports the assigned door open. The employee retrieves the device and closes the door. Handoff: device layer to platform API.
  4. Platform API to kiosk and employee channel: the platform records the checkout on occupancy-change plus closure confirmation, sends the loan confirmation, and schedules the return reminder (FR-032).
  5. Office web: ACT-06 watches charging state and loan records (FR-031, FR-034). Handoff: platform API to office web.
  6. Check-in, kiosk and device layer to platform API: the employee returns the device; the platform validates condition, updates asset status, releases the compartment, and logs check-in (FR-033). Handoff: platform API to office web oversight.
- Decision points:
  - D1 at step 1: authorization. Denial records the attempt and ends the journey at the kiosk with a support direction to ACT-06.
  - D2 at step 2: battery threshold. At or above 80 percent assigns the requested asset path; below threshold offers an alternative charged device. Writers record the open question on the check subject (requesting asset battery or in-locker device battery) for the Domain Expert with the Embedded/IoT Engineer.
  - D3 at step 2: charging compartment availability. No available charging compartment notifies ACT-06 and states the wait in text at the kiosk.
  - D4 at step 6: condition validation. Clean condition closes the loan; a condition fault holds the borrower record and routes the asset to PROC-10 with ACT-06 disposition.
- Failure exits:
  - EX-06 credential failure: the platform counts failures under FR-022; lockout directs the employee to ACT-06 for credential recovery under PROC-09.
  - EX-02 wrong compartment opened: the platform blocks the checkout record and alerts ACT-03 with both compartment IDs.
  - EX-03 door not closed after retrieval: the platform holds the checkout incomplete, alerts ACT-03, and completes the record on confirmed closure after ACT-08 clearance.
  - EX-04 occupancy mismatch at return: the platform freezes the loan record and requires an ACT-06 inspection record.
  - EX-01 device offline at return: the open loan record persists server-side; ACT-06 records on-site check-in verification where the device report fails, and the platform marks the evidence source in the record.
  - Overdue loan: return reminders escalate per tenant schedule; ACT-06 owns borrower follow-up. Writers state no overdue duration; tenant policy owns the value.
- Accessibility notes: kiosk badge and PIN entry runs in text with a non-color error state (Proposed). Battery and wait outcomes appear as text sentences at the kiosk, covering the no-charging-locker branch in discovery Journey E. Loan confirmation reaches the employee on a second channel (recipient experience or email per tenant template) so the kiosk screen alone holds no sole copy.
- Completion evidence: authorization record, battery reading, assignment record, door command issue, hardware confirmation, checkout record, reminder records, check-in record with condition outcome, asset status update.

### UJ-04 Evidence custody

- Persona: ACT-07 Law Enforcement Officer registers, deposits, transfers, and exports evidence. ACT-11 Security Auditor reviews the custody trail and export records. ACT-03 Site Manager covers site faults at the bank. Goal: hold one evidence item through a tamper-evident custody chain from registration to governed export or release. Context: office web registration and export; kiosk and device layer at the evidence bank; clearance-gated access on each event.
- Surface sequence:
  1. Office web to platform API: ACT-07 registers the item with case number and description; custody starts at registration (FR-037). The platform assigns a security-level compartment under FR-014.
  2. Kiosk to platform API: ACT-07 presents the custody credential. The platform validates role and clearance (FR-039) and records the access attempt.
  3. Device layer to platform API: software authorization issues the door command; hardware confirmation reports the assigned door open, the custody placement occupancy change, and door closure. The platform writes the deposit custody event with signature protection (FR-038, FR-042).
  4. Office web and kiosk: each later access, transfer, storage-condition note, tamper alert, and release appends a custody event (FR-038). The platform shows the full access and transfer trail to ACT-07 and ACT-11.
  5. Office web to authorized recipient: ACT-07 exports the evidence record with custody chain and signatures in PDF, CSV, or JSON (FR-040). The platform logs the export. Release closes the chain with a release custody event.
- Decision points:
  - D1 at step 2: clearance. Failure denies access with HTTP 403, sends a security alert to ACT-07 and ACT-11, and writes the denial record (FR-039). No role holds a bypass.
  - D2 at step 3: security-level match. A compartment below the required security level exits assignment before any door command.
  - D3 at step 4: tamper or condition event. The platform appends the event, alerts ACT-07 and ACT-11, and freezes transfers pending custodian disposition where policy requires.
  - D4 at step 5: export recipient and format. The platform logs recipient, format, and actor; ACT-11 visibility holds for audit exports.
- Failure exits:
  - EX-04 occupancy mismatch on an evidence compartment: the platform freezes the custody record, alerts ACT-07, and requires an ACT-07 inspection record before any release step.
  - EX-03 door jam on an evidence bank: PROC-10 repair runs under ACT-07 visibility; the compartment stays out of assignment and the custody record carries the fault reference.
  - EX-07 power loss with an evidence door in transit: on restore, the platform reconciles from the controller report plus an ACT-07 inspection; no custody event completes from software intent recorded before the loss.
  - EX-09 emergency opening: a named authorizer records reason and actors before the command; the platform writes the emergency event into the custody chain and alerts ACT-11.
  - EX-10 disputed custody: the platform freezes transfers, preserves condition records from both parties, and routes disposition to ACT-07 with ACT-11 visibility. The chain exports with the dispute records intact.
  - EX-06 credential lockout (FR-022): repeated clearance failures lock the credential and alert ACT-11; ACT-07 recovers access through PROC-09 reissue under recorded approval.
- Accessibility notes: office web custody trail and export screens carry text equivalents for status icons and keyboard operation under WCAG 2.2 (Proposed). Export formats include CSV and JSON for assistive-technology review alongside PDF. Kiosk custody steps state door and clearance outcomes in text sentences. Writers hold kiosk physical access details (reach ranges, guidance surfaces) as facility design inputs under FR-011 counting and the Section 811 locker rule cited in the process catalog.
- Completion evidence: registration record, custody start event, clearance validation and denial records, deposit and transfer custody events with signatures, tamper and dispute records, export log, release event, immutable audit trail (FR-042).

### UJ-05 Rental and reservation

- Persona: ACT-04 End User (Customer) as renter requests, pays, accesses, extends, and returns. ACT-02 Tenant Admin sets reservation policy for subscribers. ACT-03 Site Manager oversees assignment and manual overrides. ACT-09 Finance Manager reviews rental charges inside PROC-12 settlement. Goal: hold one compartment for a stated term, access contents during the term, and close the rental with settlement. Context: walk-up kiosk rental, account rental through the recipient experience, or subscription-backed reservation through the office web surface.
- Surface sequence:
  1. Kiosk, recipient experience, or office web to platform API: ACT-04 states size, duration, and charging need. The platform auto-assigns a compartment (FR-012 to FR-016) and records the assignment.
  2. Kiosk to recipient experience: ACT-04 pays or binds an account subscription (FR-015, FR-050). Handoff: payment bind to credential delivery.
  3. Recipient experience to kiosk: ACT-04 activates the QR or PIN credential (FR-018, FR-019) and presents the credential at the assigned compartment. Software authorization validates the rental; hardware confirmation proves door actuation on first access.
  4. Platform API to recipient experience: the platform meters usage (FR-051), sends term and renewal notices, and supports extension under FR-015.
  5. Kiosk and device layer to platform API: at return or day-use expiry, ACT-04 removes contents and closes the door; hardware confirmation reports closure and occupancy. The platform releases the compartment (FR-016), closes metering, and passes charges to PROC-12. Handoff: platform API to office web billing views.
- Decision points:
  - D1 at step 1: assignment match. Size, maintenance exclusion, charging need, and security level filter compartments before closest-zone preference (Assumption order in the process catalog). No match returns a no-assignment outcome.
  - D2 at step 2: payment bind. Provider confirmation starts metering; payment failure holds the assignment pending-payment for a tenant-configured window (value Unknown).
  - D3 at step 4: renewal or expiry. Subscriber reservations renew under FR-015; day-use assignments expire and auto-release under FR-016. Manual override by ACT-03 at any point releases the original assignment, creates a new assignment with reason, logs both, and notifies ACT-04 (FR-017).
  - D4 at step 5: return inspection. Clean closure releases the compartment; damage records photos and holds the settlement line for ACT-03 disposition under PROC-12.
- Failure exits:
  - EX-08 expiry with contents remaining: the platform notices ACT-04 at configured thresholds and routes contents to PROC-08 at term end. Writers state no grace duration; tenant policy owns the value.
  - EX-06 credential failure or lost credential: FR-022 lockout applies; ACT-12 supports recovery and PROC-09 revocation precedes any replacement issue (FR-024).
  - EX-02 wrong compartment under a rental credential: the platform blocks the access record and alerts ACT-03.
  - EX-03 door jam during the term: ACT-08 repair under PROC-10 holds rental state; ACT-03 reassigns under FR-017 where repair blocks access.
  - EX-01 device offline at the bank: the platform holds new assignments to the offline controller and keeps live rental records server-side; access steps follow the EX-01 hold in PROC-06.
  - EX-05 duplicate rental start from kiosk and recipient experience: the platform holds one active assignment per request correlation ID and rejects the duplicate start.
- Accessibility notes: rental request flows offer size and duration choices in text with price and term stated before payment confirmation (Proposed). Credential delivery reaches ACT-04 on the recipient surface and at the kiosk, so screen-only access holds no sole copy. Expiry and release notices arrive in text form with a second channel per tenant template. FR-011 ADA compartment counts give the renter a reachable compartment option where facility counts apply; kiosk reach and guidance details stay facility design inputs.
- Completion evidence: assignment audit event, payment bind record, credential activation record, access event series, metering records, renewal or override records, release record with hardware readings, settlement line records in PROC-12.

## 3. Cross-journey rules

- Writers trace handoffs to durable platform records. A surface shows the record; the record proves the stage.
- Writers state offline behaviour as Unknown for credential presentation, deposit confirmation, and store-and-forward. The Proposed default fails closed: no cached credential opens a door without a platform-validated, unexpired command. The Security Engineer with the System Architect owns the offline rule.
- Writers keep tenant subscription screens apart from locker rental screens in names and records. Discovery records the naming conflict behind this rule as an open question for the Business Analyst with the Product Manager.
- The ACT-08 on-site surface question (office web on tablet, field application, or kiosk mode) stays open in SB-06 and touches UJ-02, UJ-03, and UJ-04 failure exits. The Business Analyst with the Domain Expert owns the surface decision.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the journeys Proposed and claim journey validation for zero rows.
