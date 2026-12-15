# Software Requirements Specification: LockSys Smart Locker Platform

Governing standard: ISO/IEC/IEEE 29148:2018 Requirements engineering. See the standards register entry in `docs/00-framework/standards-register.md`.
Owner role: `docs/01-roles/business-analyst.md`.
Reviewers: product manager, system architect, QA engineer, sponsor/product owner, and compliance/privacy roles in `docs/01-roles/`.
Requirement baseline: restated 2026-12-15 from the frozen sources listed in Section 2. Writers preserve every source ID and never renumber.

## 1. Purpose and scope

This specification states what the LockSys platform shall do. Writers restated all 90 functional requirement IDs (FR-001 to FR-090) and all 39 non-functional requirement rows (NFR-001 to NFR-038, with NFR-016 duplicated in the source) from the frozen ideals baseline. Readers use this document to decide scope, to plan module work, and to write and run tests.

Scope in: the 15 modules in Section 6, the actors in Section 3, and the interfaces in Section 8. Scope out: the ten excluded items in the [PRD scope](prd.md), custom hardware firmware, native mobile applications for v1, and on-premise deployment. The deployment exclusion conflicts with a self-hosted design elsewhere in the sources and stays Contradictory under C-06 in `10-maintenance/contradiction-log.md`.

## 2. References and sources

Writers drew each functional requirement from one v2 file under `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/`. Section 6 names the exact file in the ideals source column. Writers drew the non-functional rows from `ideals/ReSys.AnyLock/bmad-output/prd.md` through the v2 SRS table in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md`.

The freeze manifest in `10-maintenance/source-freeze-manifest.md` records the frozen baseline. SSSS locker code under `SSSS/Intern/` supplies implementation evidence for module files. This specification carries no SSSS evidence column because module files record dated snapshot paths claim by claim. Writers mark every requirement here Proposed because the v2 source files state planning intent only: each v2 FR page states "Verified to exist as planning intent. Not implemented, not tested."

## 3. Stakeholders, actors, and user classes

| Actor ID | Actor | Kind | Goal |
|---|---|---|---|
| ACT-01 | Platform Admin | Primary | Manages tenant onboarding, feature flags, and SLA configuration |
| ACT-02 | Tenant Admin | Primary | Manages organization settings, users, billing, and branding |
| ACT-03 | Site Manager | Primary | Monitors facility operations, handles exceptions, and views dashboards |
| ACT-04 | End User (Customer) | Primary | Picks up parcels, manages credentials, and views history |
| ACT-05 | Courier | Primary | Deposits parcels, scans QR codes, and confirms deliveries |
| ACT-06 | IT Admin | Primary | Manages device checkout and check-in, maintenance scheduling, and MDM integration |
| ACT-07 | Law Enforcement Officer | Primary | Manages evidence chain of custody, access control, and exports |
| ACT-08 | Maintenance Technician | Primary | Handles work orders, preventive maintenance, and parts inventory |
| ACT-09 | Finance Manager | Primary | Reviews invoices, manages subscriptions, and views revenue reports |
| ACT-10 | Hardware Integrator | Secondary | Configures MQTT controllers, RFID readers, and biometric devices |
| ACT-11 | Security Auditor | Secondary | Reviews compliance logs, access trails, and audit reports |
| ACT-12 | Support Agent | Secondary | Handles customer issues, tracks resolutions, and manages escalation |

The v2 SRS adds the ACT numbers for traceability. The BMAD product brief names the same twelve personas without IDs in `ideals/ReSys.AnyLock/bmad-output/product-brief.md`.

## 4. Overall description and constraints

Writers describe LockSys as a planned multi-tenant SaaS platform that manages smart locker networks across parcels, IT assets, evidence, keys, rentals, and other verticals. The sources name a modular monolith with vertical slices, PostgreSQL 16 with row-level security, MQTT 5.0 telemetry, Redis, RabbitMQ, and TimescaleDB. The v2 charter records the .NET 8 baseline and flags its Microsoft end of support date of 2026-11-10 under contradiction C-13. Writers keep the stack statements as Proposed planning claims and keep design choices out of this specification.

## 5. Evidence rules

Writers apply the evidence vocabulary in `docs/00-framework/evidence-and-traceability.md`:

| Status | Use in this specification |
|---|---|

| Implemented | Present in application or infrastructure artifacts, evidenced by SSSS source code at a dated snapshot |
| Verified | Supported by an identifiable source, an approved requirement, a configuration, or a reproducible observation |
| Tested | A real test or verification result exists and a record references it |
| Approved | An authorized stakeholder accepted the decision and the approval record exists |
| Proposed | Recommended or designed but not approved or implemented |
| Assumption | Used provisionally and still requires confirmation |
| Unknown | The available evidence does not establish the fact |
| Contradictory | Relevant sources disagree and the conflict stays unresolved |

Writers mark a requirement Implemented only with SSSS code evidence at a dated snapshot. Writers mark requirements Proposed where ideals planning sources state the requirement and no built evidence exists. Writers mark conflicts Contradictory and preserve both positions in `10-maintenance/contradiction-log.md`. The traceability matrix in [traceability-matrix.md](traceability-matrix.md) links each requirement to its module file, its story ID, and its test hook.

## 6. Functional requirements

Writers restate one FR file per row. The statement follows "System MUST ..." in the source and keeps the source wording. Priority counts across the 90 rows: Must 61, Should 25, Could 4. Status stays Proposed for every row for the reason in Section 2.

### 6.1 Multi-Tenant Provisioning & Management (FR-001 to FR-007)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-001 | System MUST create tenants with unique slug, organization details, and subscription plan | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-001.md` | Proposed |
| FR-002 | System MUST support white-label branding per tenant | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-002.md` | Proposed |
| FR-003 | System MUST manage feature flags per tenant based on subscription | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-003.md` | Proposed |
| FR-004 | System MUST configure SLA parameters per tenant | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-004.md` | Proposed |
| FR-005 | System MUST suspend tenants with data preservation | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-005.md` | Proposed |
| FR-006 | System MUST export tenant data in JSON/CSV format | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-006.md` | Proposed |
| FR-007 | System MUST delete tenant with PII anonymization | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-007.md` | Proposed |

Acceptance items restated from the same v2 files for Multi-Tenant Provisioning & Management:
- FR-001: Slug is URL-safe and unique; Default admin user is provisioned; Welcome email is sent; RLS policies are applied; Audit event is recorded
- FR-002: Custom logo upload; Custom color scheme; Custom domain with SSL; Branded notifications
- FR-003: Features toggled per plan; Disabled features return 403; Changes are audited; Flags cached in Redis
- FR-004: Uptime targets; Response time targets; Escalation rules; SLA monitoring
- FR-005: Suspension within 1 minute; All API access blocked; Data preserved; Reactivation restores access
- FR-006: Full data export; Completes within 24 hours; Export link expires after 7 days; GDPR Art.20 compliant
- FR-007: PII anonymized within 30 days; Financial records retained (anonymized); Deletion logged; GDPR Art.17 compliant

### 6.2 Facility Management (FR-008 to FR-011)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-008 | System MUST manage hierarchical facilities (Site → Zone → LockerBank → LockerUnit) | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-008.md` | Proposed |
| FR-009 | System MUST provide real-time dashboard with WebSocket updates | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-009.md` | Proposed |
| FR-010 | System MUST ingest MQTT telemetry from hardware controllers | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-010.md` | Proposed |
| FR-011 | System MUST track ADA compliance per facility | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-011.md` | Proposed |

Acceptance items restated from the same v2 files for Facility Management:
- FR-008: CRUD for each level; Parent-child relationships; ADA compliance tracking; Geolocation support
- FR-009: Occupancy percentage per zone; Device health status; Active alerts; Data refreshes every 30 seconds; Loads within 2 seconds
- FR-010: Validates against schema; Stored with tenant_id; Threshold monitoring; Supports 10,000+ devices; Queryable within 5 minutes
- FR-011: ADA parameters configured; Compliance reports generated; Non-compliance alerts

### 6.3 Assignment Engine (FR-012 to FR-017)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-012 | System MUST auto-assign lockers based on parcel size | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-012.md` | Proposed |
| FR-013 | System MUST assign lockers with charging awareness for IT assets | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-013.md` | Proposed |
| FR-014 | System MUST assign lockers based on security level for evidence | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-014.md` | Proposed |
| FR-015 | System MUST support subscription-based locker assignment | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-015.md` | Proposed |
| FR-016 | System MUST support day-use locker assignment | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-016.md` | Proposed |
| FR-017 | System MUST support manual override of automated assignments | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-017.md` | Proposed |

Acceptance items restated from the same v2 files for Assignment Engine:
- FR-012: Finds lockers with size >= parcel; Prioritizes closest zone; Returns assignment within 500ms; Records audit event
- FR-013: Checks battery level >=80%; Excludes maintenance lockers; Assigns charging-capable lockers
- FR-014: Matches evidence security requirements; Enforces access controls; Logs chain of custody
- FR-015: Reserves lockers for subscribers; Manages subscription periods; Handles renewals
- FR-016: Time-limited assignments; Auto-release on expiry; Usage tracking
- FR-017: Releases original assignment; Creates new assignment with reason; Logs both assignments; Notifies affected users

### 6.4 Access & Credentials (FR-018 to FR-024)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-018 | System MUST validate PIN-based access | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-018.md` | Proposed |
| FR-019 | System MUST validate QR code access | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-019.md` | Proposed |
| FR-020 | System MUST validate RFID access | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-020.md` | Proposed |
| FR-021 | System MUST validate biometric access | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-021.md` | Proposed |
| FR-022 | System MUST enforce brute-force protection | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-022.md` | Proposed |
| FR-023 | System MUST support guest access with temporary credentials | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-023.md` | Proposed |
| FR-024 | System MUST revoke credentials immediately | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-024.md` | Proposed |

Acceptance items restated from the same v2 files for Access & Credentials:
- FR-018: 6-digit PIN validation; Returns within 200ms; Access event logged
- FR-019: JWT token validation; Returns within 200ms; Access event logged
- FR-020: RFID tag validation; Returns within 200ms; Access event logged
- FR-021: Biometric validation; Returns within 500ms; Access event logged
- FR-022: 5 failures → 30-minute lockout; 10 failures → permanent revocation; Lockout alerts sent; Counters reset on success
- FR-023: Guest pass generation; Time-limited access; Host notification; Access logging
- FR-024: Credential invalidated instantly; Active sessions terminated; Revocation logged; Cannot be reactivated

### 6.5 Parcel Delivery & Pickup (FR-025 to FR-030)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-025 | System MUST support parcel pre-registration | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-025.md` | Proposed |
| FR-026 | System MUST support courier deposit workflow | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-026.md` | Proposed |
| FR-027 | System MUST support customer pickup with QR/PIN | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-027.md` | Proposed |
| FR-028 | System MUST manage overdue parcels | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-028.md` | Proposed |
| FR-029 | System MUST support return-to-sender workflow | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-029.md` | Proposed |
| FR-030 | System MUST support damage claims | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-030.md` | Proposed |

Acceptance items restated from the same v2 files for Parcel Delivery & Pickup:
- FR-025: Sender pre-registers parcel; Recipient notified; Assignment code generated
- FR-026: Scans QR/enters code; Auto-assigns locker; Courier confirms deposit; Recipient notified; Hold period starts
- FR-027: Validates credential; Opens locker; Confirms removal; Closes locker; Survey triggered
- FR-028: Notifications at thresholds; Escalation levels; Auto-return after 7 days
- FR-029: RTS initiated; Courier notified; Parcel returned; Audit logged
- FR-030: Claim submitted; Evidence attached; Investigation workflow; Resolution tracked

### 6.6 IT Asset Management (FR-031 to FR-036)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-031 | System MUST register IT assets with metadata | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-031.md` | Proposed |
| FR-032 | System MUST support checkout workflow with charging check | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-032.md` | Proposed |
| FR-033 | System MUST support check-in workflow | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-033.md` | Proposed |
| FR-034 | System MUST monitor charging status in real-time | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-034.md` | Proposed |
| FR-035 | System MUST schedule preventive maintenance | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-035.md` | Proposed |
| FR-036 | System MUST integrate with MDM/CMDB systems | Could | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-036.md` | Proposed |

Acceptance items restated from the same v2 files for IT Asset Management:
- FR-031: Asset CRUD; Device type; Serial number; Ownership; Status tracking
- FR-032: Validates authorization; Checks battery >=80%; Assigns charging locker; Records checkout; Confirmation sent
- FR-033: Validates device condition; Updates status; Releases locker; Check-in logged
- FR-034: Battery level tracking; Charging status; Alerts on failure; Dashboard integration
- FR-035: Usage-based scheduling; Automated alerts; Work order creation; Asset locked during maintenance
- FR-036: MDM connector; CMDB sync; Asset discovery; Compliance reporting

### 6.7 Evidence Management (FR-037 to FR-042)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-037 | System MUST register evidence with metadata | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-037.md` | Proposed |
| FR-038 | System MUST track chain of custody | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-038.md` | Proposed |
| FR-039 | System MUST enforce access control based on role | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-039.md` | Proposed |
| FR-040 | System MUST export evidence with chain of custody | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-040.md` | Proposed |
| FR-041 | System MUST manage evidence retention (7 years) | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-041.md` | Proposed |
| FR-042 | System MUST maintain immutable audit trail | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-042.md` | Proposed |

Acceptance items restated from the same v2 files for Evidence Management:
- FR-037: Evidence CRUD; Case number; Description; Chain of custody start
- FR-038: Every access logged immutably; Transfers recorded; Digital signatures; Tamper-evident
- FR-039: Role-based access; Clearance validation; Access denied (403); Security alerts
- FR-040: PDF/CSV/JSON export; Includes custody records; Digital signatures; Export logged
- FR-041: Retention policies; Automated archival; Deletion workflows; Compliance reporting
- FR-042: All events logged; Cannot be modified; Cryptographic integrity; CJIS compliant

### 6.8 Key Management (FR-043 to FR-048)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-043 | System MUST register keys with RFID tags | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-043.md` | Proposed |
| FR-044 | System MUST support key checkout | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-044.md` | Proposed |
| FR-045 | System MUST support key return | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-045.md` | Proposed |
| FR-046 | System MUST enforce access scheduling | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-046.md` | Proposed |
| FR-047 | System MUST support bulk key checkout | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-047.md` | Proposed |
| FR-048 | System MUST track key location in real-time | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-048.md` | Proposed |

Acceptance items restated from the same v2 files for Key Management:
- FR-043: Key CRUD; RFID tag association; Key type; Location tracking
- FR-044: Validates authorization; Assigns key; Records checkout; Hold period starts
- FR-045: Validates return; Updates status; Releases assignment; Return logged
- FR-046: Schedule rules; Out-of-schedule denial; Emergency override; Audit logged
- FR-047: Multi-key selection; Single transaction; Individual hold periods; Bulk notifications
- FR-048: RFID detection; Location updates; Dashboard integration; History tracking

### 6.9 Rentals & Subscriptions (FR-049 to FR-054)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-049 | System MUST manage subscription plans | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-049.md` | Proposed |
| FR-050 | System MUST activate subscriptions | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-050.md` | Proposed |
| FR-051 | System MUST track usage metrics | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-051.md` | Proposed |
| FR-052 | System MUST handle plan upgrades/downgrades | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-052.md` | Proposed |
| FR-053 | System MUST process cancellations | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-053.md` | Proposed |
| FR-054 | System MUST manage renewals | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-054.md` | Proposed |

Acceptance items restated from the same v2 files for Rentals & Subscriptions:
- FR-049: Plan CRUD; Feature mapping; Pricing configuration; Plan status management
- FR-050: Plan selection; Payment processing; Feature enablement; Confirmation sent
- FR-051: Locker usage hours; API calls; Storage usage; Real-time dashboard
- FR-052: Upgrade immediate; Downgrade at billing cycle; Prorated billing; Feature adjustment
- FR-053: Cancellation request; Confirmation; Data retention; Reactivation option
- FR-054: Auto-renewal; Renewal reminders; Failed renewal handling; Grace period

### 6.10 Billing & Payments (FR-055 to FR-060)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-055 | System MUST manage payment methods | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-055.md` | Proposed |
| FR-056 | System MUST generate invoices | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-056.md` | Proposed |
| FR-057 | System MUST process payments via Stripe | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-057.md` | Proposed |
| FR-058 | System MUST handle subscription billing | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-058.md` | Proposed |
| FR-059 | System MUST support usage-based billing | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-059.md` | Proposed |
| FR-060 | System MUST provide revenue reporting | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-060.md` | Proposed |

Acceptance items restated from the same v2 files for Billing & Payments:
- FR-055: Add/remove cards; Default payment method; Card validation; PCI-DSS compliant
- FR-056: Monthly invoices; PDF download; Invoice history; Tax calculations
- FR-057: Payment processing; Receipt generation; Failed payment handling; Webhook processing
- FR-058: Recurring charges; Usage overages; Credits/refunds; Billing history
- FR-059: Usage metering; Overage calculation; Usage reports; Threshold alerts
- FR-060: MRR/ARR metrics; Revenue by tenant/plan; Churn analysis; Export capability

### 6.11 Maintenance Management (FR-061 to FR-066)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-061 | System MUST create work orders | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-061.md` | Proposed |
| FR-062 | System MUST assign technicians | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-062.md` | Proposed |
| FR-063 | System MUST schedule maintenance | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-063.md` | Proposed |
| FR-064 | System MUST manage parts inventory | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-064.md` | Proposed |
| FR-065 | System MUST track maintenance history | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-065.md` | Proposed |
| FR-066 | System MUST schedule preventive maintenance | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-066.md` | Proposed |

Acceptance items restated from the same v2 files for Maintenance Management:
- FR-061: Work order CRUD; Priority levels; Photo attachment; Notification to team
- FR-062: Availability check; Skill matching; Workload balancing; Notification sent
- FR-063: Calendar integration; Conflict detection; Reminder notifications; Rescheduling support
- FR-064: Parts CRUD; Stock levels; Reorder alerts; Usage tracking
- FR-065: Complete history; Cost tracking; Downtime reporting; Asset lifecycle
- FR-066: Usage-based scheduling; Automated alerts; Work order creation; Asset locking

### 6.12 Notification Engine (FR-067 to FR-072)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-067 | System MUST send email notifications | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-067.md` | Proposed |
| FR-068 | System MUST send SMS notifications | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-068.md` | Proposed |
| FR-069 | System MUST send push notifications | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-069.md` | Proposed |
| FR-070 | System MUST send webhook notifications | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-070.md` | Proposed |
| FR-071 | System MUST send in-app notifications | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-071.md` | Proposed |
| FR-072 | System MUST manage notification templates | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-072.md` | Proposed |

Acceptance items restated from the same v2 files for Notification Engine:
- FR-067: Within 30 seconds; HTML/text versions; Unsubscribe support; Delivery tracking
- FR-068: Within 60 seconds; Delivery confirmation; Opt-out support; Cost tracking
- FR-069: Within 10 seconds; Platform support (iOS/Android); Badge updates; Delivery tracking
- FR-070: Within 30 seconds; Payload signing; Retry with backoff; Delivery history
- FR-071: Real-time delivery; Read/unread status; Notification center; Preference management
- FR-072: Template CRUD; Variable interpolation; Preview; Version history

### 6.13 Identity & Users (FR-073 to FR-078)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-073 | System MUST register users | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-073.md` | Proposed |
| FR-074 | System MUST authenticate users | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-074.md` | Proposed |
| FR-075 | System MUST manage user profiles | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-075.md` | Proposed |
| FR-076 | System MUST manage roles and permissions | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-076.md` | Proposed |
| FR-077 | System MUST support MFA | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-077.md` | Proposed |
| FR-078 | System MUST integrate with SSO providers | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-078.md` | Proposed |

Acceptance items restated from the same v2 files for Identity & Users:
- FR-073: Email/password registration; Email verification; Profile creation; Audit logged
- FR-074: Email/password login; SSO authentication; MFA challenge; JWT token issued; Login audited
- FR-075: Profile CRUD; Avatar upload; Preference management; Privacy settings
- FR-076: Predefined roles; Custom roles; Permission assignment; Immediate effect
- FR-077: TOTP setup; Backup codes; Recovery workflow; Device management
- FR-078: SAML 2.0; OpenID Connect; Google/Microsoft IdP; Just-in-time provisioning

### 6.14 Integrations Hub (FR-079 to FR-084)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-079 | System MUST manage webhooks | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-079.md` | Proposed |
| FR-080 | System MUST manage API keys | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-080.md` | Proposed |
| FR-081 | System MUST integrate with Zapier | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-081.md` | Proposed |
| FR-082 | System MUST integrate with ERP systems | Could | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-082.md` | Proposed |
| FR-083 | System MUST monitor integration health | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-083.md` | Proposed |
| FR-084 | System MUST enforce API rate limiting | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-084.md` | Proposed |

Acceptance items restated from the same v2 files for Integrations Hub:
- FR-079: Webhook CRUD; Event filtering; Payload signing; Delivery retry; History tracking
- FR-080: Key generation; Rotation; Rate limiting; Usage tracking; Revocation
- FR-081: Zapier connector; Trigger events; Action support; Error handling
- FR-082: ERP connector; Data sync; Bidirectional; Error handling
- FR-083: Health checks; Uptime monitoring; Error alerting; Performance metrics
- FR-084: Configurable limits; 429 response; Rate limit headers; Usage tracking

### 6.15 Pricing & Plans (FR-085 to FR-090)

| ID | Statement | Priority | Ideals source | Status |
|---|---|---|---|---|
| FR-085 | System MUST define subscription plans | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-085.md` | Proposed |
| FR-086 | System MUST support pricing models | Must | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-086.md` | Proposed |
| FR-087 | System MUST manage discounts | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-087.md` | Proposed |
| FR-088 | System MUST provide plan comparison | Should | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-088.md` | Proposed |
| FR-089 | System MUST support plan templates | Could | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-089.md` | Proposed |
| FR-090 | System MUST provide pricing analytics | Could | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-090.md` | Proposed |

Acceptance items restated from the same v2 files for Pricing & Plans:
- FR-085: Plan CRUD; Feature mapping; Billing intervals; Plan status
- FR-086: Flat-rate; Usage-based; Tiered; Hybrid models
- FR-087: Percentage/fixed discounts; Usage limits; Expiration dates; Plan restrictions
- FR-088: Feature comparison; Price comparison; Recommendation engine; Upgrade path
- FR-089: Template CRUD; Industry-specific; Customization; Cloning
- FR-090: Conversion rates; Plan popularity; Revenue optimization; A/B testing

## 7. Non-functional requirements

Writers restate the 39 source rows verbatim in ID, category, requirement, target, and measurement basis. The source carries 38 distinct IDs because NFR-016 names both tenant capacity and device capacity. Writers preserve both rows and flag the duplication under contradiction C-04 in `10-maintenance/contradiction-log.md`. The v2 SRS marks every row "Not measured". Writers therefore state the status of every row as Proposed and Untested, and state that measurement has not run. Writers claim no compliance from listing a framework.

| ID | Category | Requirement | Target | Measurement basis | Status |
|---|---|---|---|---|---|

| NFR-001 | Performance | Dashboard load time | <2 seconds | p95 for 1,000 lockers | Proposed (Untested; source status: Not measured) |
| NFR-002 | Performance | MQTT ingestion throughput | 10,000+ concurrent devices | Sustained load | Proposed (Untested; source status: Not measured) |
| NFR-003 | Performance | Credential validation | <200ms | p95 | Proposed (Untested; source status: Not measured) |
| NFR-004 | Performance | Biometric validation | <500ms | p95 | Proposed (Untested; source status: Not measured) |
| NFR-005 | Performance | Assignment engine response | <500ms | p95 | Proposed (Untested; source status: Not measured) |
| NFR-006 | Performance | Telemetry query latency | <5 minutes | From ingestion | Proposed (Untested; source status: Not measured) |
| NFR-007 | Performance | WebSocket concurrent users | 500+ per tenant | Simultaneous connections | Proposed (Untested; source status: Not measured) |
| NFR-008 | Performance | RLS overhead | <5ms | Per query | Proposed (Untested; source status: Not measured) |
| NFR-009 | Security | Data encryption at rest | AES-256 | All PII/sensitive data | Proposed (Untested; source status: Not measured) |
| NFR-010 | Security | Data encryption in transit | TLS 1.3 | All API communications | Proposed (Untested; source status: Not measured) |
| NFR-011 | Security | Authentication | JWT + MFA | All user sessions | Proposed (Untested; source status: Not measured) |
| NFR-012 | Security | Authorization | RBAC | All API endpoints | Proposed (Untested; source status: Not measured) |
| NFR-013 | Security | Audit logging | Immutable | All data mutations | Proposed (Untested; source status: Not measured) |
| NFR-014 | Security | Penetration testing | Quarterly | Third-party audits | Proposed (Untested; source status: Not measured) |
| NFR-015 | Security | Vulnerability scanning | Continuous | Automated tools | Proposed (Untested; source status: Not measured) |
| NFR-016 **(duplicate ID)** | Scalability | Tenant capacity | 500+ tenants | Concurrent tenants | Proposed (Untested; source status: Not measured) |
| NFR-016 **(duplicate ID)** | Scalability | Device capacity | 10,000+ devices | Concurrent devices | Proposed (Untested; source status: Not measured) |
| NFR-017 | Scalability | Storage scalability | PB-scale | Time-series data | Proposed (Untested; source status: Not measured) |
| NFR-018 | Scalability | Horizontal scaling | Stateless services | Load balancer | Proposed (Untested; source status: Not measured) |
| NFR-019 | Reliability | Platform uptime | 99.9% | Monthly SLA | Proposed (Untested; source status: Not measured) |
| NFR-020 | Reliability | Data durability | 99.999999999% | 11 nines | Proposed (Untested; source status: Not measured) |
| NFR-021 | Reliability | Backup frequency | Daily | Automated backups | Proposed (Untested; source status: Not measured) |
| NFR-022 | Reliability | Disaster recovery | <4 hours RTO | Recovery time objective | Proposed (Untested; source status: Not measured) |
| NFR-023 | Reliability | Failover | <5 minutes RPO | Recovery point objective | Proposed (Untested; source status: Not measured) |
| NFR-024 | Usability | WCAG compliance | 2.1 AA | Accessibility audit | Proposed (Untested; source status: Not measured) |
| NFR-025 | Usability | Mobile responsiveness | 320px+ | Viewport support | Proposed (Untested; source status: Not measured) |
| NFR-026 | Usability | Browser support | Chrome, Firefox, Safari, Edge | Latest 2 versions | Proposed (Untested; source status: Not measured) |
| NFR-027 | Usability | Keyboard navigation | Full | All interactive elements | Proposed (Untested; source status: Not measured) |
| NFR-028 | Maintainability | Code coverage | >80% | Unit tests | Proposed (Untested; source status: Not measured) |
| NFR-029 | Maintainability | Code review | 100% | All PRs | Proposed (Untested; source status: Not measured) |
| NFR-030 | Maintainability | Documentation | Comprehensive | API docs, runbooks | Proposed (Untested; source status: Not measured) |
| NFR-031 | Maintainability | Monitoring | Full observability | Logs, metrics, traces | Proposed (Untested; source status: Not measured) |
| NFR-032 | Compliance | GDPR compliance | Full | Art.17, Art.20, consent | Proposed (Untested; source status: Not measured) |
| NFR-033 | Compliance | HIPAA compliance | Full | PHI protection, audit | Proposed (Untested; source status: Not measured) |
| NFR-034 | Compliance | PCI-DSS compliance | Level 1 | Card data handling | Proposed (Untested; source status: Not measured) |
| NFR-035 | Compliance | FedRAMP compliance | Moderate | Security controls | Proposed (Untested; source status: Not measured) |
| NFR-036 | Compliance | CJIS compliance | Full | Evidence chain of custody | Proposed (Untested; source status: Not measured) |
| NFR-037 | Compliance | SOC 2 Type II | Certified | Annual audit | Proposed (Untested; source status: Not measured) |
| NFR-038 | Compliance | ISO 27001 | Certified | ISMS implementation | Proposed (Untested; source status: Not measured) |

## 8. Interfaces

The sources name these external interfaces: Stripe for payments, SendGrid for email, Twilio for SMS, webhooks, Zapier and ERP connectors, MetroClick, Gantner, and LocknCharge lockers, Zebra FX9600 RFID readers, and STM32F4 and EFR32 controllers over MQTT 5.0. Writers record no interface contracts in this specification. Module files and API contract documents carry contracts where evidence supports them.

## 8A. Data summary

Writers summarise data from [data-model.md](../03-architecture/data-model.md): 87 entity rows, 77 traced to SSSS entity and model code in dated snapshots and 10 planned platform entities. Writers mark SSSS-traced entities Implemented (dated, path in the data model) and planned entities Proposed. Writers state retention per entity in the data model where a source states a period. Writers state retention as Unknown for every entity without a sourced period, including evidence items where the evidence module records a 7-year versus indefinite conflict. Writers classify personal data categories in [security-plan.md](../03-architecture/security-plan.md) Section 6: account identity, contact details, payment references held by the payment provider, credential material, biometrics where FR-020-adjacent story 4.4 applies, and locker telemetry tied to a customer account.

## 9. Acceptance criteria

Writers restate the acceptance items for each functional requirement in Section 6 under each module heading. Writers count 359 acceptance items across the 90 v2 FR files. The BMAD PRD claims 435 and 475 acceptance criteria in different places. Writers preserve that conflict under contradiction C-02 and treat the counted 359 items from the v2 files as the restated baseline.

## 10. Traceability

Writers link each requirement ID to its module file, its story ID, and its test hook in [traceability-matrix.md](traceability-matrix.md). Writers link each requirement to its ideals source in Section 6 and Section 7 of this document. Module files under `modules/` carry the SSSS evidence paths with snapshot dates for Implemented claims.

## 11. Open issues and contradictions

Writers log unresolved points in `10-maintenance/contradiction-log.md` and preserve both positions for Contradictory items. Open topics that touch this specification include C-01 implementation existence, C-02 story and acceptance totals, C-03 eleven FRs without a cited story, C-04 the duplicated NFR-016 ID and the NFR-023 metric mismatch, C-06 deployment mode, and C-13 the .NET 8 support horizon.

## Traceability and status note

Writers confirm that every requirement above traces to a frozen ideals source path. Writers mark unsupported claims Assumption or Unknown and conflicts Contradictory until evidence resolves them. Sponsor approval date: Unknown. No approval record exists in the sources for this restatement.
