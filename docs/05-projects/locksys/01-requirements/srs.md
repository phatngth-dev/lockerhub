# Software Requirements Specification: LockSys Smart Locker Platform

You apply ISO/IEC/IEEE 29148:2018 Requirements engineering. You find the source, URL, and check date in [Standards register](../../../00-framework/standards-register.md).
Business analyst owns this specification ([owner role](../../../01-roles/business-analyst.md)).
Product manager, system architect, QA engineer, sponsor/product owner, and compliance/privacy roles review changes. You find role definitions in the [roles directory](../../../01-roles/).
Business analyst restated the requirement baseline on 2026-12-15 from frozen sources in Section 2. You preserve source IDs and assign no new numbers.

> Provenance: You read this specification standalone. Business analyst restated frozen source archives with IDs, priorities, targets, and acceptance items intact. You find full path traces in [requirement inventory](../10-maintenance/requirement-inventory.md) and [source-freeze manifest](../10-maintenance/source-freeze-manifest.md).

## 1. Purpose and scope

You use this specification to set scope, plan module work, and write and run tests for LockSys. Business analyst restated 90 functional requirements (FR-001 to FR-090) and 39 non-functional rows (NFR-001 to NFR-038, NFR-016 twice) on 2026-12-15 from frozen source archives.

Scope covers the 15 modules in Section 6, the 12 actors in Section 3, and the interfaces in Section 8. Scope excludes the ten items listed under [PRD scope](prd.md), custom hardware firmware, native mobile applications for v1, and on-premise deployment. Authors of a self-hosted design in frozen sources conflict with the on-premise exclusion. You keep the conflict status Contradictory under C-06 in [contradiction log](../10-maintenance/contradiction-log.md) and preserve both positions.

## 2. References and sources

You trace each FR row in Section 6 to a v2 FR plan file. The Section 6 Source column shows the compact label `v2 FR plan`. You find the archive path per FR in [requirement inventory](../10-maintenance/requirement-inventory.md). You trace NFR rows in Section 7 to PRD through the v2 SRS table, and inventory records the path per NFR row.

The [source-freeze manifest](../10-maintenance/source-freeze-manifest.md) records the frozen baseline. You cite older locker-hub code as implementation evidence in module files, and you read code behaviour in plain LockSys terms in Appendix A. Module files record lineage and snapshot date claim by claim. This specification carries no evidence column. You mark each requirement Proposed: each v2 FR page states planning intent: "Verified to exist as planning intent. Not implemented, not tested."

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

V2 SRS authors assign ACT-01 to ACT-12 numbers. BMAD product brief authors name the same 12 actors and assign no ACT numbers.

## 4. Overall description and constraints

Frozen-source authors describe LockSys as a planned multi-tenant SaaS platform for smart locker networks across parcels, IT assets, evidence, keys, rentals, and other verticals. Authors specify a modular monolith with vertical slices, PostgreSQL 16 with row-level security, MQTT 5.0 telemetry, Redis, RabbitMQ, and TimescaleDB. Charter authors set the .NET 8 baseline and flag the Microsoft end of support date 2026-11-10 under contradiction C-13. You keep stack claims Proposed, and you keep design choices in architecture documents. You take requirement statements and test targets from this specification.

## 5. Evidence rules

You apply the evidence vocabulary from [evidence and traceability](../../../00-framework/evidence-and-traceability.md):

| Status | Use in this specification |
|---|---|
| Implemented | Older locker-hub code at a dated snapshot shows behaviour in running code |
| Verified | Supported by an identifiable source, an approved requirement, a configuration, or a reproducible observation |
| Tested | A real test or verification result exists and a record references it |
| Approved | An authorized stakeholder accepted the decision and the approval record exists |
| Proposed | Recommended or designed but not approved or implemented |
| Assumption | Used on a temporary basis and still requires confirmation |
| Unknown | The available evidence does not establish the fact |
| Contradictory | Relevant sources disagree and the conflict stays unresolved |

You mark a requirement Implemented after dated older locker-hub code confirms the behaviour and the module file records lineage plus snapshot date. You mark Proposed where frozen planning sources state the requirement and no built code confirms the behaviour. You mark conflicts Contradictory and preserve both positions in [contradiction log](../10-maintenance/contradiction-log.md). You follow ID links to module file, story ID, and test hook in [traceability matrix](traceability-matrix.md).

## 6. Functional requirements

You read one row per v2 FR file, 90 rows in total. The Statement column keeps source "System MUST ..." wording. Priority totals across the 90 rows: Must 61, Should 25, Could 4. You keep status Proposed on all 90 rows; Section 2 gives the reason.

### 6.1 Multi-Tenant Provisioning & Management (FR-001 to FR-007)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-001 | System MUST create tenants with unique slug, organization details, and subscription plan | Must | v2 FR plan | Proposed |
| FR-002 | System MUST support white-label branding per tenant | Must | v2 FR plan | Proposed |
| FR-003 | System MUST manage feature flags per tenant based on subscription | Must | v2 FR plan | Proposed |
| FR-004 | System MUST configure SLA parameters per tenant | Should | v2 FR plan | Proposed |
| FR-005 | System MUST suspend tenants with data preservation | Must | v2 FR plan | Proposed |
| FR-006 | System MUST export tenant data in JSON/CSV format | Must | v2 FR plan | Proposed |
| FR-007 | System MUST delete tenant with PII anonymization | Must | v2 FR plan | Proposed |

You test FR-001 to FR-007 against these acceptance items:
- FR-001: Slug is URL-safe and unique; Default admin user is provisioned; Welcome email is sent; RLS policies are applied; Audit event is recorded
- FR-002: Custom logo upload; Custom color scheme; Custom domain with SSL; Branded notifications
- FR-003: Features toggled per plan; Disabled features return 403; Changes are audited; Flags cached in Redis
- FR-004: Uptime targets; Response time targets; Escalation rules; SLA monitoring
- FR-005: Suspension within 1 minute; All API access blocked; Data preserved; Reactivation restores access
- FR-006: Full data export; Completes within 24 hours; Export link expires after 7 days; GDPR Art.20 compliant
- FR-007: PII anonymized within 30 days; Financial records retained (anonymized); Deletion logged; GDPR Art.17 compliant

### 6.2 Facility Management (FR-008 to FR-011)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-008 | System MUST manage hierarchical facilities (Site → Zone → LockerBank → LockerUnit) | Must | v2 FR plan | Proposed |
| FR-009 | System MUST provide real-time dashboard with WebSocket updates | Must | v2 FR plan | Proposed |
| FR-010 | System MUST ingest MQTT telemetry from hardware controllers | Must | v2 FR plan | Proposed |
| FR-011 | System MUST track ADA compliance per facility | Should | v2 FR plan | Proposed |

Acceptance items for FR-008 to FR-011:
- FR-008: CRUD for each level; Parent-child relationships; ADA compliance tracking; Geolocation support
- FR-009: Occupancy percentage per zone; Device health status; Active alerts; Data refreshes every 30 seconds; Loads within 2 seconds
- FR-010: Validates against schema; Stored with tenant_id; Threshold monitoring; Supports 10,000+ devices; Queryable within 5 minutes
- FR-011: ADA parameters configured; Compliance reports generated; Non-compliance alerts

### 6.3 Assignment Engine (FR-012 to FR-017)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-012 | System MUST auto-assign lockers based on parcel size | Must | v2 FR plan | Proposed |
| FR-013 | System MUST assign lockers with charging awareness for IT assets | Must | v2 FR plan | Proposed |
| FR-014 | System MUST assign lockers based on security level for evidence | Must | v2 FR plan | Proposed |
| FR-015 | System MUST support subscription-based locker assignment | Should | v2 FR plan | Proposed |
| FR-016 | System MUST support day-use locker assignment | Should | v2 FR plan | Proposed |
| FR-017 | System MUST support manual override of automated assignments | Must | v2 FR plan | Proposed |

QA engineer checks FR-012 to FR-017 with these items:
- FR-012: Finds lockers with size >= parcel; Prioritizes closest zone; Returns assignment within 500ms; Records audit event
- FR-013: Checks battery level >=80%; Excludes maintenance lockers; Assigns charging-capable lockers
- FR-014: Matches evidence security requirements; Enforces access controls; Logs chain of custody
- FR-015: Reserves lockers for subscribers; Manages subscription periods; Handles renewals
- FR-016: Time-limited assignments; Auto-release on expiry; Usage tracking
- FR-017: Releases original assignment; Creates new assignment with reason; Logs both assignments; Notifies affected users

### 6.4 Access & Credentials (FR-018 to FR-024)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-018 | System MUST validate PIN-based access | Must | v2 FR plan | Proposed |
| FR-019 | System MUST validate QR code access | Must | v2 FR plan | Proposed |
| FR-020 | System MUST validate RFID access | Must | v2 FR plan | Proposed |
| FR-021 | System MUST validate biometric access | Should | v2 FR plan | Proposed |
| FR-022 | System MUST enforce brute-force protection | Must | v2 FR plan | Proposed |
| FR-023 | System MUST support guest access with temporary credentials | Should | v2 FR plan | Proposed |
| FR-024 | System MUST revoke credentials immediately | Must | v2 FR plan | Proposed |

You verify FR-018 to FR-024 with:
- FR-018: 6-digit PIN validation; Returns within 200ms; Access event logged
- FR-019: JWT token validation; Returns within 200ms; Access event logged
- FR-020: RFID tag validation; Returns within 200ms; Access event logged
- FR-021: Biometric validation; Returns within 500ms; Access event logged
- FR-022: 5 failures → 30-minute lockout; 10 failures → permanent revocation; Lockout alerts sent; Counters reset on success
- FR-023: Guest pass generation; Time-limited access; Host notification; Access logging
- FR-024: Credential invalidated instantly; Active sessions terminated; Revocation logged; Cannot be reactivated

### 6.5 Parcel Delivery & Pickup (FR-025 to FR-030)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-025 | System MUST support parcel pre-registration | Must | v2 FR plan | Proposed |
| FR-026 | System MUST support courier deposit workflow | Must | v2 FR plan | Proposed |
| FR-027 | System MUST support customer pickup with QR/PIN | Must | v2 FR plan | Proposed |
| FR-028 | System MUST manage overdue parcels | Must | v2 FR plan | Proposed |
| FR-029 | System MUST support return-to-sender workflow | Should | v2 FR plan | Proposed |
| FR-030 | System MUST support damage claims | Should | v2 FR plan | Proposed |

FR-025 to FR-030 acceptance items:
- FR-025: Sender pre-registers parcel; Recipient notified; Assignment code generated
- FR-026: Scans QR/enters code; Auto-assigns locker; Courier confirms deposit; Recipient notified; Hold period starts
- FR-027: Validates credential; Opens locker; Confirms removal; Closes locker; Survey triggered
- FR-028: Notifications at thresholds; Escalation levels; Auto-return after 7 days
- FR-029: RTS initiated; Courier notified; Parcel returned; Audit logged
- FR-030: Claim submitted; Evidence attached; Investigation workflow; Resolution tracked

### 6.6 IT Asset Management (FR-031 to FR-036)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-031 | System MUST register IT assets with metadata | Must | v2 FR plan | Proposed |
| FR-032 | System MUST support checkout workflow with charging check | Must | v2 FR plan | Proposed |
| FR-033 | System MUST support check-in workflow | Must | v2 FR plan | Proposed |
| FR-034 | System MUST monitor charging status in real-time | Should | v2 FR plan | Proposed |
| FR-035 | System MUST schedule preventive maintenance | Should | v2 FR plan | Proposed |
| FR-036 | System MUST integrate with MDM/CMDB systems | Could | v2 FR plan | Proposed |

Business analyst restates FR-031 to FR-036 acceptance items:
- FR-031: Asset CRUD; Device type; Serial number; Ownership; Status tracking
- FR-032: Validates authorization; Checks battery >=80%; Assigns charging locker; Records checkout; Confirmation sent
- FR-033: Validates device condition; Updates status; Releases locker; Check-in logged
- FR-034: Battery level tracking; Charging status; Alerts on failure; Dashboard integration
- FR-035: Usage-based scheduling; Automated alerts; Work order creation; Asset locked during maintenance
- FR-036: MDM connector; CMDB sync; Asset discovery; Compliance reporting

### 6.7 Evidence Management (FR-037 to FR-042)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-037 | System MUST register evidence with metadata | Must | v2 FR plan | Proposed |
| FR-038 | System MUST track chain of custody | Must | v2 FR plan | Proposed |
| FR-039 | System MUST enforce access control based on role | Must | v2 FR plan | Proposed |
| FR-040 | System MUST export evidence with chain of custody | Should | v2 FR plan | Proposed |
| FR-041 | System MUST manage evidence retention (7 years) | Must | v2 FR plan | Proposed |
| FR-042 | System MUST maintain immutable audit trail | Must | v2 FR plan | Proposed |

You test FR-037 to FR-042 against:
- FR-037: Evidence CRUD; Case number; Description; Chain of custody start
- FR-038: Every access logged immutably; Transfers recorded; Digital signatures; Tamper-evident
- FR-039: Role-based access; Clearance validation; Access denied (403); Security alerts
- FR-040: PDF/CSV/JSON export; Includes custody records; Digital signatures; Export logged
- FR-041: Retention policies; Automated archival; Deletion workflows; Compliance reporting
- FR-042: All events logged; Cannot be modified; Cryptographic integrity; CJIS compliant

### 6.8 Key Management (FR-043 to FR-048)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-043 | System MUST register keys with RFID tags | Must | v2 FR plan | Proposed |
| FR-044 | System MUST support key checkout | Must | v2 FR plan | Proposed |
| FR-045 | System MUST support key return | Must | v2 FR plan | Proposed |
| FR-046 | System MUST enforce access scheduling | Must | v2 FR plan | Proposed |
| FR-047 | System MUST support bulk key checkout | Should | v2 FR plan | Proposed |
| FR-048 | System MUST track key location in real-time | Should | v2 FR plan | Proposed |

Acceptance for FR-043 to FR-048:
- FR-043: Key CRUD; RFID tag association; Key type; Location tracking
- FR-044: Validates authorization; Assigns key; Records checkout; Hold period starts
- FR-045: Validates return; Updates status; Releases assignment; Return logged
- FR-046: Schedule rules; Out-of-schedule denial; Emergency override; Audit logged
- FR-047: Multi-key selection; Single transaction; Individual hold periods; Bulk notifications
- FR-048: RFID detection; Location updates; Dashboard integration; History tracking

### 6.9 Rentals & Subscriptions (FR-049 to FR-054)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-049 | System MUST manage subscription plans | Must | v2 FR plan | Proposed |
| FR-050 | System MUST activate subscriptions | Must | v2 FR plan | Proposed |
| FR-051 | System MUST track usage metrics | Must | v2 FR plan | Proposed |
| FR-052 | System MUST handle plan upgrades/downgrades | Must | v2 FR plan | Proposed |
| FR-053 | System MUST process cancellations | Should | v2 FR plan | Proposed |
| FR-054 | System MUST manage renewals | Should | v2 FR plan | Proposed |

QA engineer verifies FR-049 to FR-054 with:
- FR-049: Plan CRUD; Feature mapping; Pricing configuration; Plan status management
- FR-050: Plan selection; Payment processing; Feature enablement; Confirmation sent
- FR-051: Locker usage hours; API calls; Storage usage; Real-time dashboard
- FR-052: Upgrade immediate; Downgrade at billing cycle; Prorated billing; Feature adjustment
- FR-053: Cancellation request; Confirmation; Data retention; Reactivation option
- FR-054: Auto-renewal; Renewal reminders; Failed renewal handling; Grace period

### 6.10 Billing & Payments (FR-055 to FR-060)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-055 | System MUST manage payment methods | Must | v2 FR plan | Proposed |
| FR-056 | System MUST generate invoices | Must | v2 FR plan | Proposed |
| FR-057 | System MUST process payments via Stripe | Must | v2 FR plan | Proposed |
| FR-058 | System MUST handle subscription billing | Must | v2 FR plan | Proposed |
| FR-059 | System MUST support usage-based billing | Should | v2 FR plan | Proposed |
| FR-060 | System MUST provide revenue reporting | Should | v2 FR plan | Proposed |

You check FR-055 to FR-060 against:
- FR-055: Add/remove cards; Default payment method; Card validation; PCI-DSS compliant
- FR-056: Monthly invoices; PDF download; Invoice history; Tax calculations
- FR-057: Payment processing; Receipt generation; Failed payment handling; Webhook processing
- FR-058: Recurring charges; Usage overages; Credits/refunds; Billing history
- FR-059: Usage metering; Overage calculation; Usage reports; Threshold alerts
- FR-060: MRR/ARR metrics; Revenue by tenant/plan; Churn analysis; Export capability

### 6.11 Maintenance Management (FR-061 to FR-066)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-061 | System MUST create work orders | Must | v2 FR plan | Proposed |
| FR-062 | System MUST assign technicians | Must | v2 FR plan | Proposed |
| FR-063 | System MUST schedule maintenance | Must | v2 FR plan | Proposed |
| FR-064 | System MUST manage parts inventory | Should | v2 FR plan | Proposed |
| FR-065 | System MUST track maintenance history | Must | v2 FR plan | Proposed |
| FR-066 | System MUST schedule preventive maintenance | Should | v2 FR plan | Proposed |

FR-061 to FR-066 acceptance items:
- FR-061: Work order CRUD; Priority levels; Photo attachment; Notification to team
- FR-062: Availability check; Skill matching; Workload balancing; Notification sent
- FR-063: Calendar integration; Conflict detection; Reminder notifications; Rescheduling support
- FR-064: Parts CRUD; Stock levels; Reorder alerts; Usage tracking
- FR-065: Complete history; Cost tracking; Downtime reporting; Asset lifecycle
- FR-066: Usage-based scheduling; Automated alerts; Work order creation; Asset locking

### 6.12 Notification Engine (FR-067 to FR-072)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-067 | System MUST send email notifications | Must | v2 FR plan | Proposed |
| FR-068 | System MUST send SMS notifications | Must | v2 FR plan | Proposed |
| FR-069 | System MUST send push notifications | Should | v2 FR plan | Proposed |
| FR-070 | System MUST send webhook notifications | Must | v2 FR plan | Proposed |
| FR-071 | System MUST send in-app notifications | Must | v2 FR plan | Proposed |
| FR-072 | System MUST manage notification templates | Should | v2 FR plan | Proposed |

You test FR-067 to FR-072 against:
- FR-067: Within 30 seconds; HTML/text versions; Unsubscribe support; Delivery tracking
- FR-068: Within 60 seconds; Delivery confirmation; Opt-out support; Cost tracking
- FR-069: Within 10 seconds; Platform support (iOS/Android); Badge updates; Delivery tracking
- FR-070: Within 30 seconds; Payload signing; Retry with backoff; Delivery history
- FR-071: Real-time delivery; Read/unread status; Notification center; Preference management
- FR-072: Template CRUD; Variable interpolation; Preview; Version history

### 6.13 Identity & Users (FR-073 to FR-078)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-073 | System MUST register users | Must | v2 FR plan | Proposed |
| FR-074 | System MUST authenticate users | Must | v2 FR plan | Proposed |
| FR-075 | System MUST manage user profiles | Must | v2 FR plan | Proposed |
| FR-076 | System MUST manage roles and permissions | Must | v2 FR plan | Proposed |
| FR-077 | System MUST support MFA | Must | v2 FR plan | Proposed |
| FR-078 | System MUST integrate with SSO providers | Should | v2 FR plan | Proposed |

QA engineer checks FR-073 to FR-078 with:
- FR-073: Email/password registration; Email verification; Profile creation; Audit logged
- FR-074: Email/password login; SSO authentication; MFA challenge; JWT token issued; Login audited
- FR-075: Profile CRUD; Avatar upload; Preference management; Privacy settings
- FR-076: Predefined roles; Custom roles; Permission assignment; Immediate effect
- FR-077: TOTP setup; Backup codes; Recovery workflow; Device management
- FR-078: SAML 2.0; OpenID Connect; Google/Microsoft IdP; Just-in-time provisioning

### 6.14 Integrations Hub (FR-079 to FR-084)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-079 | System MUST manage webhooks | Must | v2 FR plan | Proposed |
| FR-080 | System MUST manage API keys | Must | v2 FR plan | Proposed |
| FR-081 | System MUST integrate with Zapier | Should | v2 FR plan | Proposed |
| FR-082 | System MUST integrate with ERP systems | Could | v2 FR plan | Proposed |
| FR-083 | System MUST monitor integration health | Must | v2 FR plan | Proposed |
| FR-084 | System MUST enforce API rate limiting | Must | v2 FR plan | Proposed |

Business analyst restates FR-079 to FR-084 acceptance items:
- FR-079: Webhook CRUD; Event filtering; Payload signing; Delivery retry; History tracking
- FR-080: Key generation; Rotation; Rate limiting; Usage tracking; Revocation
- FR-081: Zapier connector; Trigger events; Action support; Error handling
- FR-082: ERP connector; Data sync; Bidirectional; Error handling
- FR-083: Health checks; Uptime monitoring; Error alerting; Performance metrics
- FR-084: Configurable limits; 429 response; Rate limit headers; Usage tracking

### 6.15 Pricing & Plans (FR-085 to FR-090)

| ID | Statement | Priority | Source | Status |
|---|---|---|---|---|
| FR-085 | System MUST define subscription plans | Must | v2 FR plan | Proposed |
| FR-086 | System MUST support pricing models | Must | v2 FR plan | Proposed |
| FR-087 | System MUST manage discounts | Should | v2 FR plan | Proposed |
| FR-088 | System MUST provide plan comparison | Should | v2 FR plan | Proposed |
| FR-089 | System MUST support plan templates | Could | v2 FR plan | Proposed |
| FR-090 | System MUST provide pricing analytics | Could | v2 FR plan | Proposed |

You verify FR-085 to FR-090 with:
- FR-085: Plan CRUD; Feature mapping; Billing intervals; Plan status
- FR-086: Flat-rate; Usage-based; Tiered; Hybrid models
- FR-087: Percentage/fixed discounts; Usage limits; Expiration dates; Plan restrictions
- FR-088: Feature comparison; Price comparison; Recommendation engine; Upgrade path
- FR-089: Template CRUD; Industry-specific; Customization; Cloning
- FR-090: Conversion rates; Plan popularity; Revenue optimization; A/B testing

## 7. Non-functional requirements

You read 39 rows in the table below. The source assigns 38 distinct IDs. NFR-016 covers tenant capacity at 500+ tenants and device capacity at 10,000+ devices. You keep both NFR-016 rows. You flag the duplicate under C-04 in [contradiction log](../10-maintenance/contradiction-log.md). V2 SRS authors mark each row "Not measured". You list status Proposed (Untested) on each row and state: measurement has not run. You claim no compliance from a target column naming a framework.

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
| NFR-013 | Security | Audit logging | Append-only custody with compensating corrections (see NFR-113) | All data mutations | Proposed (Untested; source status: Not measured) |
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

Frozen-source authors name Stripe for payments, SendGrid for email, Twilio for SMS, webhooks, Zapier and ERP connectors, MetroClick, Gantner, and LocknCharge lockers, Zebra FX9600 RFID readers, and STM32F4 and EFR32 controllers over MQTT 5.0. You find interface contracts in module files and API contract documents where evidence supports a contract. You record no interface contracts in this specification.

## 8A. Data summary

You count 87 entity rows in [data-model.md](../03-architecture/data-model.md). Authors traced 77 rows to older locker-hub entity and model code in dated snapshots. You mark those 77 Implemented and cite lineage plus snapshot date from the data model. You mark the remaining 10 planned platform entities Proposed.

Older locker-hub code layers controllers over services. Controllers carry auth attributes tied to header keys. Snapshot code contains commented-out actions. You treat commented-out code as planning intent and demand running code at a dated snapshot before you mark behaviour Implemented. You find the full rule in Appendix A.

You record a retention period per entity in the data model where a frozen source states a period. You mark retention Unknown where a source states no period. Evidence items carry a conflict: the evidence module records 7-year retention and indefinite retention, so you keep Unknown there. You classify personal data from [security-plan.md](../03-architecture/security-plan.md) Section 6: account identity; contact details; payment references held by the payment provider; credential material; biometrics where FR-020-adjacent story 4.4 applies; locker telemetry tied to a customer account.

## 9. Acceptance criteria

Business analyst restates acceptance items in Section 6 under each module heading. You count 359 acceptance items across the 90 v2 FR files. BMAD PRD authors state 435 acceptance criteria in one place and 475 in another place. You preserve the conflict as C-02 in [contradiction log](../10-maintenance/contradiction-log.md). You test against the counted 359 items.

## 10. Traceability

You follow links from ID to module file, story ID, and test hook in [traceability-matrix.md](traceability-matrix.md). You trace Section 6 and Section 7 rows to frozen sources through [requirement inventory](../10-maintenance/requirement-inventory.md); compact Source labels in Section 6 point you to inventory. Module files in [modules](../modules/) record older locker-hub lineage and snapshot dates for Implemented claims. You read lineage and date rules in Appendix A.

## 11. Open issues and contradictions

You log unresolved points in [contradiction log](../10-maintenance/contradiction-log.md) and preserve both positions on Contradictory items. Six open contradictions touch this specification: C-01 implementation existence; C-02 story and acceptance totals; C-03 eleven FRs without a cited story; C-04 duplicate NFR-016 ID and NFR-023 metric mismatch; C-06 deployment mode; C-13 .NET 8 support horizon.

## Appendix A. Evidence in plain LockSys terms: older locker-hub code

You use this appendix to judge Implemented claims. You cite lineage and snapshot date in words, and you keep archive paths in module files and [data-model.md](../03-architecture/data-model.md).

- Layered controllers: older locker-hub code layers controllers over services.
- Header-key auth: controllers carry auth attributes tied to header keys.
- Commented-out actions: snapshot code contains commented-out actions. You treat commented-out code as planning intent. You demand running code at a dated snapshot before you mark behaviour Implemented.
- Lineage and date: module files and the data model record source lineage and snapshot date per claim. You repeat lineage and date in words in this specification.

## Traceability and status note

You trace 90 FR rows and 39 NFR rows to frozen source archives through [requirement inventory](../10-maintenance/requirement-inventory.md). You mark unsupported claims Assumption or Unknown. You keep conflicts Contradictory until evidence resolves each conflict. No frozen source records a sponsor approval date. You list sponsor approval date as Unknown.
