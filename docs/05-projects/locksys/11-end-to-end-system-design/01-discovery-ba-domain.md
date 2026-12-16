# End-to-End System Design Discovery: LockSys Smart Locker Platform

Governing standards: ISO/IEC/IEEE 29148:2018 for stakeholder requirements, ISO/IEC/IEEE 15288 for business and mission analysis, and ISO/IEC/IEEE 12207 for life cycle scope. Writers cite the register rows in `docs/00-framework/standards-register.md`, including the disclosed 15288 edition mismatch. Writers record no clause content from memory.
Owner roles: Business Analyst (`docs/01-roles/business-analyst.md`) and Locker Domain Expert, acting jointly for this discovery document.
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.
Overall status: Proposed. Sponsor approval date: Unknown.

## 1. Purpose and scope

The Business Analyst and the Domain Expert state the shared business and domain baseline for the end-to-end design effort. Surface design teams use this document to start work without reopening stakeholder, lifecycle, or domain-rule decisions at every surface.

This discovery covers seven surfaces, one system, and one device layer:

- Web office for administration, operations, finance, audit, and support work.
- Mobile customer app for customer account, credential, rental, parcel, and history work.
- Mobile courier app for courier deposit, return, and delivery confirmation work.
- Kiosk for walk-up rental, parcel deposit and pickup, and credential presentation at the locker bank.
- Command-line interface (CLI) for operator provisioning, diagnostics, and repeatable administrative tasks.
- Platform API for the system of record and for integrator access.
- Device layer for locker controllers, readers, sensors, and door actuation behind the platform API.

The design effort treats the web office, both mobile apps, the kiosk, the CLI, the platform API, and the device layer as one system. Designers model each lifecycle as a cross-surface lifecycle, not as a set of disconnected screen flows.

This document feeds the surface design documents numbered 03 to 08 in this folder. Each surface document traces its actors, capabilities, offline posture, and handoffs to sections 2 to 6 here. Writers leave screen behaviour, interaction detail, API contracts, and device protocol detail to those later documents and to the architecture description. Every interactive surface uses Material Design 3 per the decision log entry of 2026-12-15: adaptive on office web and API docs, large-screen on kiosk, and phone on operator and recipient. Screen-by-screen Material 3 rules live in the [Material 3 details](../../../../design/docs/m3/README.md), and design system rules live in [02-design-systems.md](02-design-systems.md).

Scope in here: stakeholders ACT-01 to ACT-12 from `docs/05-projects/locksys/01-requirements/srs.md` Section 3, the surface inventory, the six business capabilities in Section 4, four end-to-end journeys, domain rules traced to functional requirements, and carried-forward contradictions. Scope out here: custom hardware firmware design, screen layouts, and any deployment decision. Writers record the deployment conflict as C-06 in Section 7.

Writers draw the runtime context from Sections 4 to 6 of `docs/05-projects/locksys/03-architecture/sad.md`. The SAD places tenant administrators and site operators on the web, end users at kiosks, and hardware controllers, readers, and sensors behind the MQTT broker, with the API gateway and tenant resolver as the trust boundary.

## 2. Stakeholder register

Writers take ACT-01 to ACT-12, kinds, and goals verbatim from `docs/05-projects/locksys/01-requirements/srs.md` Section 3. Writers add surfaces and top needs from the module files named in the last column. Writers define each actor once and reuse the same name in every later document.

| Actor ID | Actor | Surfaces used | Top needs | Source SRS section |
|---|---|---|---|---|
| ACT-01 | Platform Admin | Web office, CLI, platform API | Creates tenants; sets feature flags and SLA parameters; suspends, exports, and deletes tenants | SRS Section 3; Section 6.1, FR-001 to FR-007 |
| ACT-02 | Tenant Admin | Web office | Manages organization settings, users, billing, and branding for one tenant | SRS Section 3; Section 6.1 and 6.9 |
| ACT-03 | Site Manager | Web office, kiosk oversight | Monitors facility operations; handles exceptions; views occupancy and device dashboards | SRS Section 3; Section 6.2, FR-008 to FR-011 |
| ACT-04 | End User (Customer) | Mobile customer app, kiosk | Rents lockers; picks up parcels with QR or PIN; manages credentials; views history | SRS Section 3; Section 6.3 to 6.5 |
| ACT-05 | Courier | Mobile courier app, kiosk | Deposits parcels; scans assignment codes; confirms deposits and returns | SRS Section 3; Section 6.5, FR-025 to FR-029 |
| ACT-06 | IT Admin | Web office, CLI | Manages device checkout and check-in, charging lockers, maintenance schedules, and MDM exchange | SRS Section 3; Section 6.6, FR-031 to FR-036 |
| ACT-07 | Law Enforcement Officer | Web office, kiosk, device layer | Registers evidence; maintains custody; exports evidence with its custody chain | SRS Section 3; Section 6.7, FR-037 to FR-042 |
| ACT-08 | Maintenance Technician | Web office, kiosk for on-site device work | Acts on work orders; runs preventive maintenance; consumes parts inventory | SRS Section 3; Section 6.11, FR-061 to FR-066 |
| ACT-09 | Finance Manager | Web office | Reviews invoices; manages subscriptions and payment methods; views revenue reports | SRS Section 3; Section 6.9 and 6.10, FR-049 to FR-060 |
| ACT-10 | Hardware Integrator | CLI, platform API, device layer | Configures MQTT controllers, RFID readers, and biometric devices; proves telemetry flow | SRS Section 3; Section 6.2, FR-010; Section 8 |
| ACT-11 | Security Auditor | Web office, platform API | Reviews compliance logs, access trails, and audit reports; exports audit evidence | SRS Section 3; Section 6.7, FR-042; SRS Section 7, NFR-013 |
| ACT-12 | Support Agent | Web office, platform API | Handles customer issues; tracks resolutions; manages escalation to Site Manager or Technician | SRS Section 3; Section 6.5, FR-030; Section 6.12 |
| (grouped, no new ID) | Support/Operations | Web office, CLI | Operates facilities, devices, and customer support as one duty roster across ACT-03, ACT-06, ACT-08, and ACT-12 | SRS Section 3, grouped from ACT-03, ACT-06, ACT-08, ACT-12 |
| ASTAKE-INT-01 (Assumption) | API integrator | Platform API | Registers applications; holds API keys; sends and receives signed webhooks; stays inside rate limits | Assumption. SRS Section 6.14, FR-079 to FR-084, supplies the need; no SRS Section 3 actor names this role |

Writers mark ASTAKE-INT-01 Assumption. The integrator acts through the platform API only and holds no office, mobile, kiosk, or CLI session. Surface designers must not grant this actor a human user interface.

Writers record ACT-09 Finance Manager once. Rentals module text also names a Finance Admin label in `docs/05-projects/locksys/modules/rentals.md` Actors. Writers treat that label as the same ACT-09 actor until an owner records a separate finance role.

Writers map each source persona label in Section 3 of the epic document in the ways-of-work catalog in the frozen source archive to the register in this section. Readers find the full source path in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Writers mark each judgment mapping Assumption.

| Source persona label (epic.md Section 3) | ACT ID or grouped entry | Rationale | Basis |
|---|---|---|---|
| Platform Admin | ACT-01 | The source label matches the register name exactly. | Exact label |
| Tenant Admin | ACT-02 | The source label matches the register name exactly. | Exact label |
| Site Manager | ACT-03 | The source label matches the register name exactly. | Exact label |
| Staff Operator | Grouped Support/Operations, across ACT-03, ACT-06, ACT-08, and ACT-12 | The source assigns daily locker operations to front line staff across site, IT asset, maintenance, and support duties. | Assumption (judgment mapping) |
| Customer / Member | ACT-04 End User (Customer) | The source assigns parcel pickup and locker use to the end user actor the register names ACT-04. | Assumption (judgment mapping) |
| Courier / Delivery | ACT-05 Courier | The source assigns parcel deposit to the courier actor the register names ACT-05. | Assumption (judgment mapping) |
| Technician | ACT-08 Maintenance Technician | The source assigns hardware maintenance to the technician actor the register names ACT-08. | Assumption (judgment mapping) |
| Evidence Officer | ACT-07 Law Enforcement Officer | The source defines the role as a law enforcement evidence custodian, and the register assigns custody duties to ACT-07. | Assumption (judgment mapping) |
| IT Admin | ACT-06 | The source label matches the register name exactly. | Exact label |
| Corporate Account Manager | ACT-09 Finance Manager | The source assigns invoice and cost allocation duties to a billing administrator, and the register assigns invoice duties to ACT-09. | Assumption (judgment mapping) |
| Finance Admin | ACT-09 Finance Manager | The source assigns revenue and reconciliation duties to a finance actor, and writers already treat the Finance Admin label as ACT-09 in the paragraph before this table. | Assumption (judgment mapping) |
| Compliance Auditor | ACT-11 Security Auditor | The source assigns audit log export and compliance verification to an auditor actor, and the register assigns compliance log review to ACT-11. | Assumption (judgment mapping) |

## 3. Surface inventory

Writers assign each surface one governing later document in this folder, numbered 03 to 08. Writers combine the platform API and the device layer in one governing document because the API issues commands to the device layer and no discovery source separates their contracts.

| Surface | Primary actors | Capabilities | Offline/online posture | Governing later doc in this folder |
|---|---|---|---|---|
| Web office | ACT-01, ACT-02, ACT-03, ACT-06, ACT-07, ACT-08, ACT-09, ACT-11, ACT-12 | Tenant and facility administration; dashboards; assignment oversight and override; billing and revenue; maintenance dispatch; evidence registration and export; support handling | Online. The dashboard pushes updates over WebSocket, FR-009 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.2. Offline office work: Unknown | 03, web office |
| Mobile customer app | ACT-04, ACT-07 as evidence custodian where the surface design confirms it | Account and profile; rental and parcel history; credential receipt and presentation data; notifications; damage claim submission | Online for issuance, revocation, and history. Offline credential presentation: Unknown. `docs/05-projects/locksys/03-architecture/sad.md` Section 6.4 states no offline credential rule | 04, mobile customer app |
| Mobile courier app | ACT-05, ACT-08 for return and collection tasks the surface design confirms | Assignment code scan; deposit confirmation; return confirmation; delivery notifications | Online for assignment and deposit confirmation. Offline deposit behaviour: Unknown | 05, mobile courier app |
| Kiosk | ACT-04, ACT-05, ACT-07, walk-up customers with no account session | Walk-up rental; parcel deposit; QR, PIN, RFID, and biometric presentation; door open and close confirmation; survey trigger after pickup | Connected to the platform and device layer for validation and door commands. Offline validation and queued door commands: Unknown | 06, kiosk |
| CLI | ACT-01, ACT-06, ACT-10, Support/Operations | Repeatable tenant provisioning; device and locker diagnostics; feature flag and SLA checks; export and audit queries | Online operator tool against the platform API. Writers state no offline CLI authority | 07, CLI |
| Platform API with device layer | All actors through their surfaces; the ASTAKE-INT-01 integrator through the public API; hardware controllers and readers as machines | Tenant isolation; assignment; credential validation; billing; event publication; MQTT telemetry ingestion; threshold alerts; door commands | Online system of record. Device actuation follows a validated command. Store-and-forward on device disconnect: Unknown | 08, platform API and device layer |

Writers trace the container boundary to `docs/05-projects/locksys/03-architecture/sad.md` Section 5: the modular monolith hosts all 15 modules behind authentication and tenant resolution, PostgreSQL holds tenant data under row-level security, Redis holds cached access material, and the MQTT broker carries device telemetry.

## 4. Business capabilities per surface

Writers state, for each capability, which surface starts the lifecycle, which surfaces continue it, and which surface completes it. Handoff means the next surface receives a durable platform record, not a screen-local copy.

| Capability | Starts on | Continues on | Completes on | Trace |
|---|---|---|---|---|
| Rental lifecycle | Kiosk for walk-up rental; mobile customer app for account-based rental; web office for subscription-backed reservation | Platform API assigns the locker; mobile app delivers the credential; web office meters usage and handles renewal | Kiosk or device layer releases the locker at return or expiry; web office closes billing for the period | FR-012 to FR-017 in `docs/05-projects/locksys/modules/assignment-engine.md`; FR-049 to FR-054 in `docs/05-projects/locksys/modules/rentals.md`; SAD Section 6.5 |
| Parcel lifecycle | Sender pre-registration through platform API or mobile surface; courier starts deposit on courier app or kiosk | Platform API assigns a locker; kiosk and device layer open and close the door; notifications reach the recipient | Customer pickup at kiosk completes pickup; courier return completes a return-to-sender | FR-025 to FR-030 in `docs/05-projects/locksys/modules/parcels.md`; SAD Section 6.3 |
| Credential lifecycle | Web office or platform API issues PIN, QR, RFID, biometric enrolment, or guest pass; mobile app registers the customer | Kiosk, readers, and device layer present and validate credentials; access module enforces lockout | Access module completes validation; issuer completes revocation | FR-018 to FR-024 in `docs/05-projects/locksys/modules/access-credentials.md`; SAD Section 6.4 |
| Billing lifecycle | Web office or mobile app captures plan selection and payment method | Platform API meters usage, generates invoices, and processes renewal and upgrade events | Web office issues the invoice and revenue view; payment provider confirms settlement | FR-049 to FR-060 in `docs/05-projects/locksys/modules/rentals.md` and `docs/05-projects/locksys/01-requirements/srs.md` Sections 6.9 and 6.10; SAD Section 6.6 |
| Maintenance | Platform API raises a preventive or threshold-origin work order; web office raises a manual work order | Web office assigns and schedules the technician; kiosk and device layer expose device state on site | Technician closes the work order on web office; platform records history and releases the asset from maintenance | FR-061 to FR-066 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.11; SAD Section 6.2 |
| Evidence custody | Web office registers the item and starts custody; device layer records deposit at the locker | Kiosk and device layer gate every access; platform records transfers, tamper events, and releases immutably | Web office exports the record with its custody chain for court or audit use | FR-037 to FR-042 in `docs/05-projects/locksys/modules/evidence.md` |

Writers flag one naming risk for surface designers. The rentals module gaps booking-period rental against tenant subscription management in its Contradictions section in `docs/05-projects/locksys/modules/rentals.md`. Designers must state which meaning each rental screen uses and must not label a tenant plan screen as a locker booking screen.

## 5. End-to-end journeys

Writers write each step in execution order. Writers mark each surface change as a handoff point.

### 5.1 Journey A: walk-up rental, mobile credential, pickup

1. The customer starts at the kiosk, selects a locker need, and requests a rental. Handoff: kiosk to platform API.
2. The platform returns an assignment under the domain rules in Section 6.1 for FR-012 to FR-017 in `docs/05-projects/locksys/modules/assignment-engine.md`. Handoff: platform API to kiosk, with the locker identity and duration.
3. The customer pays or binds the rental to an account and subscription under FR-050 in `docs/05-projects/locksys/modules/rentals.md`. Handoff: kiosk to mobile customer app for account and credential delivery.
4. The customer opens the mobile customer app, confirms identity, and receives the QR or PIN credential under FR-018 and FR-019 in `docs/05-projects/locksys/modules/access-credentials.md`. Handoff: mobile app to kiosk, where the customer presents the credential.
5. The access module validates the credential, the device layer opens the locker, and the customer stores or retrieves the item. Handoff: kiosk to device layer for door actuation.
6. The customer confirms closure, and the platform starts usage metering under FR-051 in `docs/05-projects/locksys/modules/rentals.md`. Handoff: device layer to platform API.
7. At return or at day-use expiry, the platform releases the locker under FR-016 in `docs/05-projects/locksys/modules/assignment-engine.md` and notifies the customer. Handoff: platform API to mobile customer app.

### 5.2 Journey B: courier deposit, customer pickup, overdue branch

1. The sender pre-registers the parcel, the platform notifies the recipient, and the platform generates an assignment code under FR-025 in `docs/05-projects/locksys/modules/parcels.md`. Handoff: sender surface to platform API.
2. The courier scans the assignment QR code or enters the code on the courier app or kiosk, and the platform auto-assigns a locker under FR-026 in `docs/05-projects/locksys/modules/parcels.md` and FR-012 in `docs/05-projects/locksys/modules/assignment-engine.md`. Handoff: courier surface to device layer.
3. The door opens, the courier places the parcel, confirms the deposit, and the platform notifies the recipient and starts the hold period under FR-026 in `docs/05-projects/locksys/modules/parcels.md`. Handoff: device layer to platform API to recipient notification.
4. The customer presents the QR code or PIN at the kiosk. The platform validates the credential under FR-027 in `docs/05-projects/locksys/modules/parcels.md`, FR-018 in `docs/05-projects/locksys/modules/access-credentials.md`, and FR-019 in `docs/05-projects/locksys/modules/access-credentials.md`. Handoff: mobile credential to kiosk to device layer.
5. The door opens, the customer confirms removal, the door closes, and the platform triggers a survey under FR-027 in `docs/05-projects/locksys/modules/parcels.md`. Handoff: device layer to platform API.
6. Overdue branch: the customer takes no pickup action, the platform sends notifications at configured thresholds and applies escalation levels under FR-028 in `docs/05-projects/locksys/modules/parcels.md`. Handoff: platform API, including scheduled jobs, to customer notification channels.
7. Overdue branch continued: the platform auto-returns the parcel at the platform-supplied hold expiry under FR-028 (7-day FR value against the 72-hour module PRD default stays Contradictory under C-58; no surface hard-codes either value) in `docs/05-projects/locksys/modules/parcels.md`, notifies the courier, staff return the parcel, and the platform logs the audit event under FR-029 in `docs/05-projects/locksys/modules/parcels.md`. Handoff: web office to courier app or kiosk to device layer.

### 5.3 Journey C: office operations, alarm to work order to evidence export

1. A controller publishes telemetry to the MQTT broker, the validator stores the record, and the alert engine checks thresholds under FR-010 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.2 and SAD Section 6.2 in `docs/05-projects/locksys/03-architecture/sad.md`. Handoff: device layer to platform API.
2. On a threshold breach, the notification service alerts operators by email, SMS, or push under FR-067 to FR-071 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.12. Handoff: platform API to web office.
3. The Site Manager reviews the real-time dashboard under FR-009 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.2, creates a work order with priority and photos under FR-061 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.11, and assigns a technician under FR-062 in the same section. Handoff: web office to technician task on web office and kiosk.
4. The technician completes the on-site repair, the device layer reports restored state, and the platform records maintenance history under FR-065 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.11. Handoff: kiosk and device layer to web office.
5. For an evidence locker alarm, the custodian reviews custody in the web office. The platform shows every access and transfer under FR-038 in `docs/05-projects/locksys/modules/evidence.md` and the immutable audit trail under FR-042 in the same file. Handoff: device layer and platform API to web office.
6. The Law Enforcement Officer exports the evidence record with its custody chain and signatures under FR-040 in `docs/05-projects/locksys/modules/evidence.md`. The platform logs the export. Handoff: web office to the authorized recipient, with the export record retained in the platform.

### 5.4 Journey D: tenant onboarding, office web to CLI provisioning

1. The Platform Admin creates the tenant on the web office with a unique slug, organization details, and a subscription plan under FR-001 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.1. Handoff: web office to platform API.
2. The Platform Admin applies white-label branding under FR-002, feature flags under FR-003, and SLA parameters under FR-004 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.1. Handoff: web office to platform API.
3. An operator repeats or verifies the same provisioning through the CLI against the platform API, for example to provision a second environment, repair a partial setup, or run a scripted rollout. The CLI writes no tenant record outside the platform API. Handoff: CLI to platform API.
4. The platform provisions the default tenant admin, applies tenant isolation, and records the audit event under the FR-001 acceptance items in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.1. Handoff: platform API to web office.
5. The Tenant Admin registers users, assigns roles, and enforces MFA under FR-073, FR-076, and FR-077 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.13. Handoff: web office to identity service inside the platform.
6. The Tenant Admin builds the facility hierarchy Site, Zone, LockerBank, and LockerUnit under FR-008 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.2. Handoff: web office to device layer registration.
7. The Tenant Admin activates the subscription and payment under FR-050 in `docs/05-projects/locksys/modules/rentals.md` and FR-055 to FR-058 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.10. Handoff: web office to billing inside the platform.

### 5.5 Journey E: IT asset checkout and check-in

Writers trace this journey to Journey 3 in EXPERIENCE.md in the BMAD planning set and to FR-031 to FR-036 in `docs/05-projects/locksys/modules/it-assets.md`. Writers state the frame posture plainly: frames today reuse M2 locker detail and A4-style staff patterns, and writers land no new frame in this patch.

1. The employee presents a badge and enters a PIN at the kiosk. Handoff: kiosk to platform API.
2. The platform checks authorization for the checkout under FR-032 in `docs/05-projects/locksys/modules/it-assets.md`. The platform denies the checkout on an authorization failure and records the denial. Handoff: platform API to kiosk.
3. The platform checks the device battery at or above 80 percent under FR-032 in `docs/05-projects/locksys/modules/it-assets.md`. Battery branch: the platform offers an alternative fully charged device when the first device sits below 80 percent. Handoff: platform API to kiosk, with the accepted device identity.
4. The platform assigns a charging locker under FR-032 in `docs/05-projects/locksys/modules/it-assets.md`, and the web office watches the charging state under FR-034 in the same module file. No-charging-locker branch: the platform notifies ACT-06 IT Admin when no charging locker remains available, and the kiosk states the wait in text. Handoff: platform API to device layer and to web office.
5. The device layer opens the assigned locker, and the employee retrieves the device and closes the door. Handoff: device layer to kiosk.
6. The platform records the checkout and sends a confirmation under FR-032 in `docs/05-projects/locksys/modules/it-assets.md`. Handoff: platform API to kiosk and to the employee confirmation channel.
7. The platform schedules a return reminder and starts return tracking under FR-032 in `docs/05-projects/locksys/modules/it-assets.md`. Handoff: platform API to notification delivery.
8. Check-in: the employee returns the device, the platform validates the device condition, updates the asset status, releases the locker, and logs the check-in under FR-033 in `docs/05-projects/locksys/modules/it-assets.md`. Handoff: kiosk and device layer to platform API, and platform API to web office oversight under FR-031 to FR-036 in the same module file.

## 6. Domain rules

Writers state each rule once. Each rule cites its FR ID and its module file path. Writers mark synthesis order Assumption where the FR set states checks but states no total priority order.

### 6.1 Assignment rules, FR-012 to FR-017

Source module: `docs/05-projects/locksys/modules/assignment-engine.md`, Restated requirements and Acceptance criteria.

1. The system must auto-assign a locker with size at or above parcel size, prioritize the closest zone, return the assignment within 500 ms, and record an audit event. FR-012, `docs/05-projects/locksys/modules/assignment-engine.md`.
2. The system must exclude lockers in maintenance and must assign charging-capable lockers for IT assets, subject to the battery check at or above 80 percent. FR-013, `docs/05-projects/locksys/modules/assignment-engine.md`.
3. The system must match the evidence security level, enforce access controls, and log chain of custody on evidence assignment. FR-014, `docs/05-projects/locksys/modules/assignment-engine.md`.
4. The system must reserve lockers for subscribers, manage subscription periods, and handle renewals. FR-015, `docs/05-projects/locksys/modules/assignment-engine.md`.
5. The system must make day-use assignments time-limited, must auto-release the locker on expiry, and must track usage. FR-016, `docs/05-projects/locksys/modules/assignment-engine.md`.
6. On manual override, the system must release the original assignment, create the new assignment with a reason, log both assignments, and notify affected users. FR-017, `docs/05-projects/locksys/modules/assignment-engine.md`.

Writers order the checks for surface design as follows, and mark the cross-mode priority Assumption: exclude unsuitable lockers first (size, maintenance, charging, and security mismatch), then apply reservation and closest-zone preference, then apply the day-use time limit, then apply manual override as the last audited step. Writers record the unresolved policy question in Section 8, question 3. The module Contradictions section in `docs/05-projects/locksys/modules/assignment-engine.md` states that FR-012 to FR-017 state no policy priority rule.

### 6.2 Custody chain rules, FR-037 to FR-042

Source module: `docs/05-projects/locksys/modules/evidence.md`, Restated requirements and Acceptance criteria.

1. Registration starts the chain. The system records the case number and description and starts custody at registration. FR-037, `docs/05-projects/locksys/modules/evidence.md`.
2. The system logs every access immutably, records transfers, applies digital signatures, and keeps the custody record tamper-evident. FR-038, `docs/05-projects/locksys/modules/evidence.md`.
3. Custody events comprise deposit, retrieval, transfer, storage condition, tamper, and release. FR-038, `docs/05-projects/locksys/modules/evidence.md`, citing module PRD events F-EM-010 and F-EM-011 as recorded in that file.
4. Role-based access and clearance validation gate every custody event. The system denies access with HTTP 403 on clearance failure and sends a security alert. FR-039, `docs/05-projects/locksys/modules/evidence.md`.
5. The system exports evidence in PDF, CSV, and JSON with custody records and digital signatures, and logs every export. FR-040, `docs/05-projects/locksys/modules/evidence.md`.
6. No user can modify a logged event, cryptographic integrity protects every record, and the audit trail complies with CJIS. FR-042, `docs/05-projects/locksys/modules/evidence.md`.

### 6.3 Overdue and return rules, FR-028 and FR-029

Source module: `docs/05-projects/locksys/modules/parcels.md`, Acceptance criteria for FR-028 and FR-029.

1. The system sends notifications at configured thresholds, applies escalation levels, and auto-returns the parcel after 7 days. FR-028, `docs/05-projects/locksys/modules/parcels.md`.
2. Staff initiate return-to-sender, the system notifies the courier, the courier returns the parcel, and the system logs the audit event. FR-029, `docs/05-projects/locksys/modules/parcels.md`.

Writers carry the timing conflict forward. The Contradictions section in `docs/05-projects/locksys/modules/parcels.md` records a module PRD default 72 hour hold with reminders before expiry and a grace period, against the FR-028 auto-return after 7 days. Recorded as C-58 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Surface designers must not hard-code either timing set until an owner decides.

### 6.4 ADA locker provision rule and FR-011

Rule: Where lockers are provided, at least 5 percent, but no fewer than one of each type, shall comply with 811. Source: U.S. Access Board, ADA Standards, section 225.2.1 Lockers, https://www.access-board.gov/ada/, retrieved 2026-12-15. Section 811 states the storage technical requirements at https://www.access-board.gov/ada/, retrieved 2026-12-15.

The platform must track ADA compliance per facility. FR-011, `docs/05-projects/locksys/modules/facilities.md`, and `docs/05-projects/locksys/01-requirements/srs.md` Section 6.2. Facility designers apply the 5 percent and one-of-each-type count per locker type in each facility and record compliant locker identities against FR-011. Writers ask the compliance owner to confirm applicability per facility class in Section 8, question 9, because the Access Board text sits in the storage facilities provisions.

### 6.5 Billing cycle rules, FR-050 to FR-060

Source modules: `docs/05-projects/locksys/modules/rentals.md` for FR-050 to FR-054, and `docs/05-projects/locksys/01-requirements/srs.md` Sections 6.9 and 6.10 for FR-049 to FR-060, with billing module detail in `docs/05-projects/locksys/modules/billing.md` as logged in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`.

1. Activation takes plan selection and payment processing, enables features, and sends confirmation. FR-050, `docs/05-projects/locksys/modules/rentals.md`.
2. Usage tracking covers locker usage hours, API calls, and storage usage, with a real-time dashboard. FR-051, `docs/05-projects/locksys/modules/rentals.md`.
3. Upgrade takes immediate effect. Downgrade takes effect at the next billing cycle. The system applies prorated billing and adjusts features. FR-052, `docs/05-projects/locksys/modules/rentals.md`.
4. Cancellation records the request and confirmation, retains data under policy, and keeps a reactivation option. FR-053, `docs/05-projects/locksys/modules/rentals.md`.
5. Renewal applies auto-renewal, renewal reminders, failed renewal handling, and a grace period. FR-054, `docs/05-projects/locksys/modules/rentals.md`. The FR set states no timing values. Writers record the module PRD timing values only as an open question in Section 8.
6. The system stores payment methods, generates monthly invoices with PDF download and tax calculations, and processes payments with receipts, failed payment handling, and webhooks. FR-055, FR-056, and FR-057, `docs/05-projects/locksys/01-requirements/srs.md` Section 6.10.
7. The system bills subscriptions on a recurring cycle, charges usage overages, and applies credits and refunds. FR-058, `docs/05-projects/locksys/01-requirements/srs.md` Section 6.10.
8. Usage-based billing meters usage, calculates overages, reports usage, and alerts at thresholds. FR-059, `docs/05-projects/locksys/01-requirements/srs.md` Section 6.10.
9. Revenue reporting covers MRR and ARR, revenue by tenant and plan, churn analysis, and export capability. FR-060, `docs/05-projects/locksys/01-requirements/srs.md` Section 6.10.

### 6.6 Guest credential rules, FR-023, with FR-022 and FR-024 limits

Source module: `docs/05-projects/locksys/modules/access-credentials.md`, Acceptance criteria for FR-022, FR-023, and FR-024.

1. The system generates a guest pass, limits access in time, notifies the host, and logs access. FR-023, `docs/05-projects/locksys/modules/access-credentials.md`.
2. The guest pass test hook in the same module scopes access to one locker. FR-023, `docs/05-projects/locksys/modules/access-credentials.md`, test hook TH-FR-023. Writers state no guest duration value, because no FR states one. Duration stays a tenant or host configuration decision for surface design.
3. Five failures trigger a 30-minute lockout. Ten failures trigger permanent revocation. The system sends lockout alerts and resets counters on success. FR-022, `docs/05-projects/locksys/modules/access-credentials.md`.
4. Revocation invalidates the credential instantly, terminates active sessions, logs the revocation, and allows no reactivation. FR-024, `docs/05-projects/locksys/modules/access-credentials.md`.

## 7. Contradictions carried forward

Writers preserve both positions from `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Writers add no compliance claim from listing a standard.

C-06 Deployment mode. Status for design selection: Unknown.
- Position A: cloud only on AWS or GCP, with Docker and Kubernetes.
- Position B: self-hosted options with Docker Compose alongside the SaaS topology.
- Writers record the conflict in SAD Section 7 in `docs/05-projects/locksys/03-architecture/sad.md` and in C-06 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. No surface document in this effort may assume a deployment mode. The System Architect owns the decision.

C-07 Mobile scope. Status for this design effort: resolved-by-direction.
- Position A: native mobile apps stay out of v1 scope, and the architecture plan draws a future mobile app epic. SRS Section 1 in `docs/05-projects/locksys/01-requirements/srs.md` records the v1 exclusion, and C-07 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md` records the tension.
- Position B: owner direction on 2026-12-15 mandates mobile customer app and mobile courier app design in this end-to-end effort.
- Writers record the source tension in full and design both mobile surfaces under documents 04 and 05. Writers change no v1 requirement status from this direction alone.

C-09 Canonical legacy code tree. Status: Unknown.
- Position A: `locker-rental-apis` at lineage 2025-06-15 shares 446 relative paths with `lockerrental` at lineage 2024-06-29.
- Position B: `locker-hub-apis` at lineage 2025-06-15 shares 480 relative paths with `api-server-locker-hub` at lineage 2025-03-24.
- Writers cite both positions from C-09 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. No source declares supersession. Writers map no legacy code controller to a surface behaviour until an owner declares the canonical tree and date per codebase.

## 8. Open questions for surface design phases

Writers number each question and name the owner role that must answer it before the owning surface design closes.

1. Does offline credential presentation at the kiosk validate against a cached credential, queue the attempt for later confirmation, or fail closed? Owner: Security Engineer, with the System Architect. Trace: FR-018 to FR-024 in `docs/05-projects/locksys/modules/access-credentials.md`; SAD Section 6.4 in `docs/05-projects/locksys/03-architecture/sad.md` states no offline rule.
2. Which mobile surface serves the Maintenance Technician on site, web office on a tablet, the courier app, or a technician mode inside the kiosk surface? Owner: Business Analyst, with the Domain Expert. Trace: ACT-08 in `docs/05-projects/locksys/01-requirements/srs.md` Section 3.
3. What total priority order governs competing assignment modes, and may a manual override break a security-level assignment? Owner: Domain Expert, with the Product Manager. Trace: FR-012 to FR-017 in `docs/05-projects/locksys/modules/assignment-engine.md`; C-18, C-19, and C-21 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`.
4. Does the 80 percent battery check in FR-013 test the requesting asset battery or the battery of a device already in a candidate locker? Owner: Domain Expert, with the Embedded/IoT Engineer. Trace: C-20 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`.
5. Does successful PIN use consume the PIN, and does evidence access require a second factor? Owner: Security Engineer. Trace: FR-018 and FR-021 in `docs/05-projects/locksys/modules/access-credentials.md`; C-15 and C-16 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`.
6. Do biometric templates stay on hardware readers, or does the platform store templates? Owner: Security Engineer, with Compliance/Privacy. Trace: FR-021 in `docs/05-projects/locksys/modules/access-credentials.md`; C-17 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`.
7. Does subscription name a customer locker rental, a tenant platform plan, or both under separate names? Owner: Business Analyst, with the Product Manager. Trace: FR-049 to FR-054 in `docs/05-projects/locksys/modules/rentals.md`; C-67 and C-68 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`.
8. Which hold, reminder, grace, and auto-return values govern overdue parcels, and may a tenant override them? Owner: Domain Expert, with the Product Manager. Trace: FR-028 in `docs/05-projects/locksys/modules/parcels.md`; C-58 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`.
9. Which LockSys facility classes does the Access Board locker rule at https://www.access-board.gov/ada/, retrieved 2026-12-15, govern, and how does each facility count locker types for the 5 percent and one-of-each-type rule? Owner: Compliance/Privacy, with the Domain Expert. Trace: FR-011 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.2.
10. Does evidence retention delete after 7 years, retain indefinitely, or archive without deletion, and who owns legal hold? Owner: Compliance/Privacy, with the Domain Expert. Trace: FR-038 to FR-042 in `docs/05-projects/locksys/modules/evidence.md`; C-26 and C-27 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`.
11. Which deployment mode governs, cloud Kubernetes, self-hosted, or both under one operator model? Owner: System Architect, with the Sponsor/Product Owner. Trace: C-06 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`; SAD Section 7 in `docs/05-projects/locksys/03-architecture/sad.md`.
12. What authority does the CLI hold beyond the web office, and how does the platform audit CLI provisioning to the same standard as web provisioning? Owner: System Architect, with the Security Engineer. Trace: FR-001 to FR-007 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.1; ASTAKE-INT-01 in Section 2 here.
13. Which canonical legacy code tree and date govern predecessor mapping for each surface? Owner: System Architect. Trace: C-09 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`.

## Traceability and status note

Writers trace ACT-01 to ACT-12 to `docs/05-projects/locksys/01-requirements/srs.md` Section 3. Writers trace context, containers, and runtime flows Journey A to D inputs to Sections 4 to 6 of `docs/05-projects/locksys/03-architecture/sad.md`. Writers trace assignment rules to FR-012 to FR-017 in `docs/05-projects/locksys/modules/assignment-engine.md`, credential and guest rules to FR-018 to FR-024 in `docs/05-projects/locksys/modules/access-credentials.md`, parcel and overdue rules to FR-025 to FR-030 in `docs/05-projects/locksys/modules/parcels.md`, custody rules to FR-037 to FR-042 in `docs/05-projects/locksys/modules/evidence.md`, and rental and billing rules to FR-049 to FR-060 in `docs/05-projects/locksys/modules/rentals.md` and `docs/05-projects/locksys/01-requirements/srs.md` Sections 6.9 and 6.10. Writers trace carried contradictions to C-06, C-07, and C-09 in `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Writers trace the ADA locker rule to https://www.access-board.gov/ada/, retrieved 2026-12-15.

Writers mark every requirement and journey in this document Proposed. Writers mark ASTAKE-INT-01 Assumption. Writers mark C-06 deployment selection Unknown, C-07 mobile app design resolved-by-direction for this design effort with the source tension preserved, and C-09 canonical legacy code tree Unknown. Writers verified the ADA locker provision text against the Access Board page on 2026-12-15 and claim no other external fact in this document. Approval record: none. Approver: Unknown. Date: 2026-12-15.
