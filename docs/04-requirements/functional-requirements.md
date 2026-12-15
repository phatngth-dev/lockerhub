---
id: FR-CAT
title: LockSys Functional Requirements Catalog (FR-CAT)
status: draft
owner: A4-requirements-engineer
reviewers:
  - A6-domain-module-architect
  - A14-qa-verification-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "eb3634b0407fa0130c44d4e6c085a266e0733d8b"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Functional Requirements Catalog (FR-CAT)

Status: Proposed. The Requirements Engineer (A4) owns this catalog with Domain Architect (A6) input. The Domain Architect (A6), the QA and Verification Engineer (A14), and the Documentation Architect (A0) review this catalog. Writers claim approval for zero rows. The tracked repository holds zero product implementation evidence. This catalog traces requirements; this catalog proves no implementation.

## 1. Purpose, scope, and reading rules

Writers adopt the 90-row functional baseline in the [software requirements specification](../05-projects/locksys/01-requirements/srs.md) as FR-001 to FR-090 in rows 1 to 90 of Section 2. Writers add gap rows FR-091 to FR-112 in Section 3 for failure and boundary behaviour the baseline states as capability scope and leaves unspecified. Readers trace each row to a Phase 02 process in the [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-01 to PROC-13, EX-01 to EX-10), a Phase 02 rule in the [business rules catalog](../02-business-analysis/business-rules-catalog.md) (BR-01 to BR-26), a Phase 03 invariant in the [business invariants catalog](../03-domain/business-invariants.md) (INV-01 to INV-35), and a Phase 03 machine in the [state machine index](../03-domain/state-machines/index.md) (SM-INDEX) where a machine covers the aggregate. Writers name the module owner from the MOD-01 to MOD-15 module split in the [module boundaries catalog](../03-domain/module-boundaries-and-dependencies.md). Readers find surface scope in the [product surface and channel scope](../01-product/product-surface-and-channel-scope.md) (CHAN-SCOPE, SURF-01 to SURF-06).

Writers carry SRS priorities Must, Should, and Could into baseline rows. Writers propose Must or Should on gap rows. A priority in this catalog states a proposal. An approval record upgrades a proposal; writers hold no approval record for any row.

Every row carries status Proposed. The SRS baseline states Proposed on FR-001 to FR-090 and records no approval. Gap rows carry Proposed from issue on 2026-12-15.

Writers set the acceptance pointer to the family label AC-FR on every row. Writers mint AC identifiers in the sibling acceptance-criteria document in this folder. The sibling document writer mints the identifiers; this catalog links no sibling acceptance document until the phase gate confirms the sibling path. A reader resolves AC-FR to the per-requirement acceptance item for the FR identifier in that sibling document.

Writers set verification from a fixed vocabulary: Test (a named scenario passes or fails the row), Inspection (a reviewer checks a named record set against the row), Demo (a reviewer runs the surface and records the outcome), Analysis (a reviewer compares report, metric, or contract facts against the row). Writers mark door, reader, charging, telemetry, and location rows Test (hardware-in-loop) where a tester needs a device, controller, or sensor report to pass the row. Hardware model capability per model stays Unknown until the device profile record states the capability.

Writers preserve FR-001 to FR-090 identifiers in full. Writers mint gap identifiers FR-091 onward in sequence. Writers renumber no baseline row.

## 2. Baseline adoption: FR-001 to FR-090

Writers take each short title and each priority from the SRS tables in Section 6.1 to Section 6.15 of the [software requirements specification](../05-projects/locksys/01-requirements/srs.md). Writers take status Proposed from the SRS status column. Writers add the source trace, owner module, acceptance pointer, and verification method columns in this catalog.


| ID | Short title (from SRS, MUST removed) | Source trace (PROC; BR; INV; SM) | Owner (MOD) | Priority (SRS) | Status | Acceptance | Verification |
|---|---|---|---|---|---|---|---|
| FR-001 | Create tenants with unique slug, organization details, and subscription plan | PROC-01; BR-25; INV-01; SM-DEVICE | MOD-01 Tenants | Must | Proposed | AC-FR | Test |
| FR-002 | Support white-label branding per tenant | PROC-01; BR-25; INV-01; SM none in SM-INDEX | MOD-01 Tenants | Must | Proposed | AC-FR | Test |
| FR-003 | Manage feature flags per tenant based on subscription | PROC-01; BR-25; INV-01, INV-04; SM none in SM-INDEX | MOD-01 Tenants | Must | Proposed | AC-FR | Test |
| FR-004 | Configure SLA parameters per tenant | PROC-01; BR-25; INV-01; SM none in SM-INDEX | MOD-01 Tenants | Should | Proposed | AC-FR | Analysis |
| FR-005 | Suspend tenants with data preservation | PROC-01, PROC-13; BR-25, BR-26; INV-01, INV-04; SM none in SM-INDEX | MOD-01 Tenants | Must | Proposed | AC-FR | Test |
| FR-006 | Export tenant data in JSON/CSV format | PROC-13; BR-22, BR-26; INV-04, INV-32; SM none in SM-INDEX | MOD-01 Tenants | Must | Proposed | AC-FR | Inspection |
| FR-007 | Delete tenant with PII anonymization | PROC-13; BR-21, BR-26; INV-31, INV-32; SM none in SM-INDEX | MOD-01 Tenants | Must | Proposed | AC-FR | Inspection |
| FR-008 | Manage hierarchical facilities (Site → Zone → LockerBank → LockerUnit) | PROC-02; BR-01, BR-25; INV-01, INV-06; SM-DEVICE, SM-DOOR | MOD-02 Facilities | Must | Proposed | AC-FR | Test |
| FR-009 | Provide real-time dashboard with WebSocket updates | PROC-03; BR-19; INV-04, INV-28; SM-DOOR, SM-DEVICE | MOD-02 Facilities | Must | Proposed | AC-FR | Demo |
| FR-010 | Ingest MQTT telemetry from hardware controllers | PROC-03; BR-19; INV-24, INV-28; SM-DEVICE, SM-DOOR | MOD-02 Facilities | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-011 | Track ADA compliance per facility | PROC-02; BR-01; INV-06; SM-DOOR | MOD-02 Facilities | Should | Proposed | AC-FR | Test |
| FR-012 | Auto-assign lockers based on parcel size | PROC-04, PROC-06; BR-01, BR-02; INV-05, INV-06; SM-ASSIGN | MOD-03 Assignment Engine | Must | Proposed | AC-FR | Test |
| FR-013 | Assign lockers with charging awareness for IT assets | PROC-04, PROC-07; BR-01, BR-02, BR-18; INV-06, INV-23; SM-ASSIGN, SM-ITASSET | MOD-03 Assignment Engine | Must | Proposed | AC-FR | Test |
| FR-014 | Assign lockers based on security level for evidence | PROC-04, PROC-07; BR-01, BR-02; INV-06, INV-16; SM-ASSIGN, SM-EVIDENCE | MOD-03 Assignment Engine | Must | Proposed | AC-FR | Test |
| FR-015 | Support subscription-based locker assignment | PROC-06; BR-04; INV-05, INV-07; SM-ASSIGN, SM-RENTAL | MOD-03 Assignment Engine | Should | Proposed | AC-FR | Test |
| FR-016 | Support day-use locker assignment | PROC-06; BR-05; INV-08; SM-ASSIGN, SM-RENTAL | MOD-03 Assignment Engine | Should | Proposed | AC-FR | Test |
| FR-017 | Support manual override of automated assignments | PROC-04, PROC-06, PROC-11; BR-03; INV-09; SM-ASSIGN | MOD-03 Assignment Engine | Must | Proposed | AC-FR | Test |
| FR-018 | Validate PIN-based access | PROC-09, PROC-04, PROC-05; BR-13, BR-16; INV-02, INV-18, INV-21; SM-CRED | MOD-04 Access Credentials | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-019 | Validate QR code access | PROC-09, PROC-04, PROC-05; BR-13, BR-16; INV-02, INV-18, INV-21; SM-CRED | MOD-04 Access Credentials | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-020 | Validate RFID access | PROC-09, PROC-04, PROC-05; BR-13, BR-16; INV-02, INV-18, INV-21; SM-CRED | MOD-04 Access Credentials | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-021 | Validate biometric access | PROC-09; BR-13; INV-18; SM-CRED | MOD-04 Access Credentials | Should | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-022 | Enforce brute-force protection | PROC-09 (EX-06); BR-15; INV-20; SM-CRED | MOD-04 Access Credentials | Must | Proposed | AC-FR | Test |
| FR-023 | Support guest access with temporary credentials | PROC-09, PROC-05; BR-17; INV-22; SM-CRED | MOD-04 Access Credentials | Should | Proposed | AC-FR | Test |
| FR-024 | Revoke credentials immediately | PROC-09; BR-14; INV-19; SM-CRED | MOD-04 Access Credentials | Must | Proposed | AC-FR | Test |
| FR-025 | Support parcel pre-registration | PROC-04; BR-07; INV-12; SM-PARCEL | MOD-05 Parcels | Must | Proposed | AC-FR | Test |
| FR-026 | Support courier deposit workflow | PROC-04; BR-07, BR-19, BR-20; INV-12, INV-24, INV-25; SM-PARCEL, SM-DOOR | MOD-05 Parcels | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-027 | Support customer pickup with QR/PIN | PROC-05; BR-07, BR-13; INV-12, INV-18; SM-PARCEL, SM-CRED | MOD-05 Parcels | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-028 | Manage overdue parcels | PROC-05 (EX-08), PROC-08; BR-07; INV-12; SM-PARCEL | MOD-05 Parcels | Must | Proposed | AC-FR | Test |
| FR-029 | Support return-to-sender workflow | PROC-05, PROC-08; BR-07; INV-12; SM-PARCEL | MOD-05 Parcels | Should | Proposed | AC-FR | Test |
| FR-030 | Support damage claims | PROC-11 (EX-10), PROC-08; BR-12; INV-17; SM-PARCEL, SM-MAINT | MOD-05 Parcels | Should | Proposed | AC-FR | Test |
| FR-031 | Register IT assets with metadata | PROC-07; BR-10; INV-15; SM-ITASSET | MOD-06 IT Assets | Must | Proposed | AC-FR | Test |
| FR-032 | Support checkout workflow with charging check | PROC-07; BR-10, BR-18; INV-15, INV-23; SM-ITASSET | MOD-06 IT Assets | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-033 | Support check-in workflow | PROC-08; BR-10; INV-15; SM-ITASSET | MOD-06 IT Assets | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-034 | Monitor charging status in real-time | PROC-07, PROC-03; BR-18; INV-23; SM-ITASSET, SM-DOOR | MOD-06 IT Assets | Should | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-035 | Schedule preventive maintenance | PROC-10; BR-10; INV-29; SM-ITASSET, SM-MAINT | MOD-06 IT Assets | Should | Proposed | AC-FR | Test |
| FR-036 | Integrate with MDM/CMDB systems | PROC-07; BR-10, BR-25; INV-04, INV-15; SM-ITASSET | MOD-06 IT Assets | Could | Proposed | AC-FR | Analysis |
| FR-037 | Register evidence with metadata | PROC-07, PROC-04; BR-11; INV-16; SM-EVIDENCE | MOD-07 Evidence | Must | Proposed | AC-FR | Test |
| FR-038 | Track chain of custody | PROC-07; BR-11; INV-16, INV-34; SM-EVIDENCE | MOD-07 Evidence | Must | Proposed | AC-FR | Test |
| FR-039 | Enforce access control based on role | PROC-07; BR-11, BR-13; INV-16; SM-EVIDENCE, SM-CRED | MOD-07 Evidence | Must | Proposed | AC-FR | Test |
| FR-040 | Export evidence with chain of custody | PROC-11, PROC-13; BR-22; INV-33; SM-EVIDENCE | MOD-07 Evidence | Should | Proposed | AC-FR | Inspection |
| FR-041 | Manage evidence retention (7 years) | PROC-07, PROC-13; BR-21, BR-22; INV-31, INV-32; SM-EVIDENCE | MOD-07 Evidence | Must | Proposed | AC-FR | Inspection |
| FR-042 | Maintain immutable audit trail | PROC-07, PROC-11; BR-11, BR-22; INV-16, INV-34; SM-EVIDENCE | MOD-07 Evidence | Must | Proposed | AC-FR | Inspection |
| FR-043 | Register keys with RFID tags | PROC-07; BR-09; INV-14; SM-KEY | MOD-08 Keys | Must | Proposed | AC-FR | Test |
| FR-044 | Support key checkout | PROC-07; BR-09; INV-10, INV-14; SM-KEY | MOD-08 Keys | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-045 | Support key return | PROC-08; BR-09; INV-14; SM-KEY | MOD-08 Keys | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-046 | Enforce access scheduling | PROC-07, PROC-09; BR-09, BR-13; INV-14, INV-18; SM-KEY, SM-CRED | MOD-08 Keys | Must | Proposed | AC-FR | Test |
| FR-047 | Support bulk key checkout | PROC-07; BR-09; INV-10, INV-14; SM-KEY | MOD-08 Keys | Should | Proposed | AC-FR | Test |
| FR-048 | Track key location in real-time | PROC-07, PROC-03; BR-09; INV-14; SM-KEY, SM-DOOR | MOD-08 Keys | Should | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-049 | Manage subscription plans | PROC-12, PROC-01; BR-24; INV-35; SM-RENTAL | MOD-09 Rentals | Must | Proposed | AC-FR | Test |
| FR-050 | Activate subscriptions | PROC-01, PROC-06, PROC-12; BR-24; INV-35; SM-RENTAL | MOD-09 Rentals | Must | Proposed | AC-FR | Test |
| FR-051 | Track usage metrics | PROC-06, PROC-12; BR-24; INV-35; SM-RENTAL | MOD-09 Rentals | Must | Proposed | AC-FR | Test |
| FR-052 | Handle plan upgrades/downgrades | PROC-12; BR-24; INV-35; SM-RENTAL | MOD-09 Rentals | Must | Proposed | AC-FR | Test |
| FR-053 | Process cancellations | PROC-12, PROC-13; BR-24, BR-26; INV-32, INV-35; SM-RENTAL | MOD-09 Rentals | Should | Proposed | AC-FR | Test |
| FR-054 | Manage renewals | PROC-06, PROC-12; BR-24; INV-35; SM-RENTAL | MOD-09 Rentals | Should | Proposed | AC-FR | Test |
| FR-055 | Manage payment methods | PROC-12; BR-24; INV-04; SM none in SM-INDEX | MOD-10 Billing | Must | Proposed | AC-FR | Test |
| FR-056 | Generate invoices | PROC-12; BR-24; INV-04; SM none in SM-INDEX | MOD-10 Billing | Must | Proposed | AC-FR | Test |
| FR-057 | Process payments via Stripe | PROC-12; BR-24; INV-04; SM none in SM-INDEX | MOD-10 Billing | Must | Proposed | AC-FR | Test |
| FR-058 | Handle subscription billing | PROC-12; BR-24; INV-35; SM-RENTAL | MOD-10 Billing | Must | Proposed | AC-FR | Test |
| FR-059 | Support usage-based billing | PROC-12, PROC-06; BR-24; INV-35; SM-RENTAL | MOD-10 Billing | Should | Proposed | AC-FR | Test |
| FR-060 | Provide revenue reporting | PROC-12; BR-24; INV-04; SM none in SM-INDEX | MOD-10 Billing | Should | Proposed | AC-FR | Demo |
| FR-061 | Create work orders | PROC-10; BR-02; INV-29; SM-MAINT | MOD-11 Maintenance | Must | Proposed | AC-FR | Test |
| FR-062 | Assign technicians | PROC-10; BR-02; INV-29; SM-MAINT | MOD-11 Maintenance | Must | Proposed | AC-FR | Test |
| FR-063 | Schedule maintenance | PROC-10; BR-02; INV-29; SM-MAINT | MOD-11 Maintenance | Must | Proposed | AC-FR | Test |
| FR-064 | Manage parts inventory | PROC-10; BR-02; INV-29; SM-MAINT | MOD-11 Maintenance | Should | Proposed | AC-FR | Test |
| FR-065 | Track maintenance history | PROC-10; BR-02; INV-29; SM-MAINT | MOD-11 Maintenance | Must | Proposed | AC-FR | Inspection |
| FR-066 | Schedule preventive maintenance | PROC-10; BR-02; INV-29; SM-MAINT, SM-ITASSET | MOD-11 Maintenance | Should | Proposed | AC-FR | Test |
| FR-067 | Send email notifications | PROC-11, PROC-04, PROC-05; BR-25; INV-04; SM none in SM-INDEX | MOD-12 Notifications | Must | Proposed | AC-FR | Test |
| FR-068 | Send SMS notifications | PROC-11, PROC-04, PROC-05; BR-25; INV-04; SM none in SM-INDEX | MOD-12 Notifications | Must | Proposed | AC-FR | Test |
| FR-069 | Send push notifications | PROC-11; BR-25; INV-04; SM none in SM-INDEX | MOD-12 Notifications | Should | Proposed | AC-FR | Test |
| FR-070 | Send webhook notifications | PROC-11, PROC-12; BR-25; INV-04; SM none in SM-INDEX | MOD-12 Notifications | Must | Proposed | AC-FR | Test |
| FR-071 | Send in-app notifications | PROC-11; BR-25; INV-04; SM none in SM-INDEX | MOD-12 Notifications | Must | Proposed | AC-FR | Test |
| FR-072 | Manage notification templates | PROC-11; BR-25; INV-04; SM none in SM-INDEX | MOD-12 Notifications | Should | Proposed | AC-FR | Test |
| FR-073 | Register users | PROC-01, PROC-09; BR-13, BR-25; INV-01, INV-18; SM-CRED | MOD-13 Identity and Users | Must | Proposed | AC-FR | Test |
| FR-074 | Authenticate users | PROC-09; BR-13; INV-18; SM-CRED | MOD-13 Identity and Users | Must | Proposed | AC-FR | Test |
| FR-075 | Manage user profiles | PROC-01; BR-25; INV-01; SM none in SM-INDEX | MOD-13 Identity and Users | Must | Proposed | AC-FR | Test |
| FR-076 | Manage roles and permissions | PROC-01, PROC-07; BR-13, BR-25; INV-01, INV-16; SM-CRED, SM-EVIDENCE | MOD-13 Identity and Users | Must | Proposed | AC-FR | Test |
| FR-077 | Support MFA | PROC-01, PROC-09; BR-13; INV-18; SM-CRED | MOD-13 Identity and Users | Must | Proposed | AC-FR | Test |
| FR-078 | Integrate with SSO providers | PROC-01, PROC-09; BR-13; INV-18; SM-CRED | MOD-13 Identity and Users | Should | Proposed | AC-FR | Test |
| FR-079 | Manage webhooks | PROC-11, PROC-12; BR-25; INV-04; SM none in SM-INDEX | MOD-14 Integrations | Must | Proposed | AC-FR | Test |
| FR-080 | Manage API keys | PROC-03, PROC-12; BR-25; INV-02, INV-04; SM none in SM-INDEX | MOD-14 Integrations | Must | Proposed | AC-FR | Test |
| FR-081 | Integrate with Zapier | PROC-12; BR-25; INV-04; SM none in SM-INDEX | MOD-14 Integrations | Should | Proposed | AC-FR | Analysis |
| FR-082 | Integrate with ERP systems | PROC-07, PROC-10; BR-25; INV-04; SM none in SM-INDEX | MOD-14 Integrations | Could | Proposed | AC-FR | Analysis |
| FR-083 | Monitor integration health | PROC-11; BR-25; INV-04; SM none in SM-INDEX | MOD-14 Integrations | Must | Proposed | AC-FR | Analysis |
| FR-084 | Enforce API rate limiting | PROC-11 (EX-05); BR-20, BR-25; INV-04, INV-25; SM-DOOR | MOD-14 Integrations | Must | Proposed | AC-FR | Test |
| FR-085 | Define subscription plans | PROC-12, PROC-01; BR-24; INV-35; SM-RENTAL | MOD-15 Pricing Plans | Must | Proposed | AC-FR | Test |
| FR-086 | Support pricing models | PROC-12; BR-24; INV-35; SM-RENTAL | MOD-15 Pricing Plans | Must | Proposed | AC-FR | Test |
| FR-087 | Manage discounts | PROC-12; BR-24; INV-35; SM-RENTAL | MOD-15 Pricing Plans | Should | Proposed | AC-FR | Test |
| FR-088 | Provide plan comparison | PROC-01; BR-24; INV-35; SM-RENTAL | MOD-15 Pricing Plans | Should | Proposed | AC-FR | Demo |
| FR-089 | Support plan templates | PROC-01; BR-24; INV-35; SM-RENTAL | MOD-15 Pricing Plans | Could | Proposed | AC-FR | Test |
| FR-090 | Provide pricing analytics | PROC-12; BR-24; INV-04; SM none in SM-INDEX | MOD-15 Pricing Plans | Could | Proposed | AC-FR | Demo |

### Baseline notes writers carry forward

- FR-028 states auto-return after 7 days. The module default in discovery states a 72 hour hold with grace. Writers hold the hold, reminder, grace, and auto-return timing values Contradictory and Unknown; the Domain Expert with the Product Manager owns the timing decision. Test design waits for the ruling before it asserts a duration.
- FR-041 states a 7 year evidence retention period. Phase 02 and Phase 03 records hold retention periods per data class Unknown pending the Privacy and Compliance Specialist (A13) schedule. Writers carry the FR-041 statement as written and flag the value Unknown for test purposes; a tester asserts the hold block and the schedule gate in FR-112, and asserts no period value.
- FR-035 and FR-066 carry the same short title in the SRS (schedule preventive maintenance). FR-035 sits in the IT asset group under MOD-06. FR-066 sits in the maintenance group under MOD-11. Writers keep both rows and keep both owners. Phase 03 module ruling E assigns work order ownership to MOD-11 and asset maintenance attributes to MOD-06.
- FR-049 (manage subscription plans, MOD-09) and FR-085 (define subscription plans, MOD-15) overlap. Phase 03 Ruling C assigns plan definitions to MOD-15, charges to MOD-10, and subscription lifecycle to MOD-09. Writers keep both rows; test design asserts plan definition once and rental subscription lifecycle once.
- FR-070 (send webhook notifications, MOD-12 dispatch) and FR-079 (manage webhooks, MOD-14 registration) split under Phase 03 Ruling D. Writers keep both rows with the owner split stated in Section 3 gap row FR-108.
- FR-057 names Stripe as the payment provider. Writers carry the provider name from the SRS. Provider contract evidence stays Unknown. Gap row FR-109 governs outage behaviour for every named provider.
- The SRS records eleven FR rows with no cited story under open contradiction C-03 in the SRS record. Writers assign a PROC, BR, INV, and SM trace to each baseline row in this catalog from Phase 02 and Phase 03 material. A trace in this catalog states a proposed link for review; a trace upgrades no row status.

## 3. Gap requirements: FR-091 to FR-112

Writers derive gap rows from Phase 02 processes, Phase 02 rules, and Phase 03 invariants where the SRS baseline covers a capability and leaves failure behaviour, negative behaviour, or a boundary rule unstated. Each gap row traces to PROC, BR, INV, and SM labels. Each gap row carries priority Proposed by the A4 requirements engineer pending A6, A14, and A0 review and a named approver decision. Status on every gap row reads Proposed.


| ID | Requirement statement | Source trace (PROC; BR; INV; SM) | Owner (MOD) | Priority (proposed) | Status | Acceptance | Verification |
|---|---|---|---|---|---|---|---|
| FR-091 | Refuse every door command without platform validation when the kiosk or device gateway loses connectivity; hold the assignment pending and alert the Site Manager role (SURF-04, SURF-06) | PROC-04 to PROC-08, PROC-11 (EX-01); BR-16, BR-19; INV-21, INV-24; SM-DOOR, SM-CRED | MOD-04 Access Credentials | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-092 | Queue operator deposit, checkout, return, and check-in confirmations on the PWA surface (SURF-02) without completing custody or rental state offline; reconcile each queued confirmation on reconnect against hardware confirmation | PROC-04, PROC-07, PROC-08; BR-16; INV-21, INV-24; SM-ASSIGN, SM-DOOR | MOD-03 Assignment Engine | Should | Proposed | AC-FR | Test |
| FR-093 | Refuse offline writes on the office web surface (SURF-01) and refuse offline credential acceptance on the recipient surface (SURF-03); cached reads carry no write or door authority | PROC-01 to PROC-03, PROC-09; BR-16, BR-25; INV-04, INV-21; SM-CRED | MOD-13 Identity and Users | Must | Proposed | AC-FR | Test |
| FR-094 | Reject a second actuation for one door-command correlation identity at the platform and at the controller; one identity causes at most one business effect and a duplicate acknowledgement reconciles to the single recorded effect | PROC-04, PROC-11 (EX-05); BR-20; INV-25; SM-DOOR | MOD-02 Facilities | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-095 | Reject an expired door command at the platform and at the controller, including a command delivered after the expiry time; the expiry duration per device profile stays Unknown | PROC-11 (EX-05); BR-20; INV-26; SM-DOOR | MOD-02 Facilities | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-096 | Reject a second business effect from a discharged credential and reject a duplicate rental or assignment start for one request correlation identity; record each rejected attempt | PROC-05, PROC-06, PROC-09 (EX-05); BR-01, BR-13, BR-14; INV-05, INV-18, INV-19; SM-CRED, SM-ASSIGN | MOD-04 Access Credentials | Must | Proposed | AC-FR | Test |
| FR-097 | Block the completion record, keep item state unchanged, freeze the compartment record, and alert the Site Manager role with both identities on a wrong-compartment opening (EX-02) or an occupancy mismatch (EX-04); release requires an inspection record | PROC-04 to PROC-08, PROC-11 (EX-02, EX-04); BR-12, BR-19; INV-17, INV-27; SM-DOOR | MOD-02 Facilities | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-098 | Hold a door step in a door-fault state on jam or not-closed reports, block a second command to the same door, and complete no interrupted step from the pre-loss intent record; reconcile each in-flight step on restore from the hardware restore report plus an inspection record (EX-03, EX-07) | PROC-04, PROC-05, PROC-10, PROC-11 (EX-03, EX-07); BR-19; INV-24, INV-28; SM-DOOR, SM-MAINT | MOD-02 Facilities | Must | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-099 | Require two distinct authorized persons for emergency access; record authorizer, second person, reason, and time before actuation; one person completes no emergency opening alone. Status note: INV-30 unconditional dual control against EX-09 per-tenant variation stays Contradictory (CHG-07); this row tests to the Proposed dual-control default until the Information Security Lead ruling lands | PROC-11 (EX-09); BR-23; INV-30; SM-DOOR | MOD-02 Facilities | Must | Proposed | AC-FR | Inspection |
| FR-100 | Log door state before and after an emergency opening, write a custody-grade audit event (into the evidence chain for evidence compartments), alert the Site Manager and Security Auditor roles, and enter the opening into post-action review by the Information Security Lead | PROC-11 (EX-09); BR-23; INV-30, INV-34; SM-DOOR, SM-EVIDENCE | MOD-02 Facilities | Must | Proposed | AC-FR | Inspection |
| FR-101 | Fail validation and write a security log entry when a credential or door command names a compartment, assignment, or device of a second tenant; denial carries no door effect in either tenant | PROC-04, PROC-06, PROC-09; BR-25; INV-02; SM-CRED | MOD-04 Access Credentials | Must | Proposed | AC-FR | Test |
| FR-102 | Fail every cross-tenant read, write, export, cache access, message publication, log access, and restore, and write a security log entry; a suspended tenant credential opens no door and starts no assignment while custody and rental records persist | PROC-01, PROC-12, PROC-13; BR-14, BR-25, BR-26; INV-01, INV-02, INV-04, INV-19; SM-CRED | MOD-01 Tenants | Must | Proposed | AC-FR | Test |
| FR-103 | Wipe the kiosk session at task completion and at session timeout: clear holder identity, credential values, and assignment details from screen and local store, and record no custody step from session data | PROC-05, PROC-06, PROC-09; BR-13; INV-18; SM-CRED | MOD-04 Access Credentials | Must | Proposed | AC-FR | Test |
| FR-104 | Show a fail-closed outcome and a named support path on the kiosk surface (SURF-04) when platform validation or device confirmation fails; the kiosk issues no door command and records no completion from the failed attempt | PROC-05, PROC-09, PROC-11 (EX-01, EX-06); BR-16; INV-21; SM-CRED, SM-DOOR | MOD-04 Access Credentials | Should | Proposed | AC-FR | Test |
| FR-105 | Scope every CLI call (SURF-05) to one authorized operator role and one tenant, route every write through the platform API, and audit each CLI mutation with actor, tenant, and command identity | PROC-01, PROC-03; BR-25; INV-01, INV-04; SM-DEVICE | MOD-01 Tenants | Must | Proposed | AC-FR | Test |
| FR-106 | Support a CLI dry-run mode for tenant provisioning and device registration that validates inputs and prints the planned writes with zero records created, zero batches bound, and zero audit mutations beyond the dry-run record | PROC-01, PROC-03; BR-25; INV-01, INV-28; SM-DEVICE | MOD-02 Facilities | Should | Proposed | AC-FR | Test |
| FR-107 | Queue a failed email, SMS, push, or in-app notification for retry with backoff, record delivery history per attempt, and raise an operator alert after the retry budget per tenant policy; the domain event stays recorded and custody state does not roll back on a notification failure | PROC-04, PROC-05, PROC-11; BR-25; INV-04; SM none in SM-INDEX | MOD-12 Notifications | Must | Proposed | AC-FR | Test |
| FR-108 | Isolate webhook dispatch per registered endpoint: a failing endpoint retries on the endpoint retry policy and blocks no other endpoint, no domain event publication, and no custody, rental, or billing completion | PROC-11, PROC-12; BR-25; INV-04; SM none in SM-INDEX | MOD-12 Notifications | Should | Proposed | AC-FR | Test |
| FR-109 | Hold partner and payment-dependent steps in a pending state on a partner or payment provider outage (Stripe, MDM, CMDB, Zapier, ERP); settle no charge, sync no record, and mark no step complete from request intent alone; reconcile on provider confirmation | PROC-07, PROC-12; BR-24, BR-25; INV-04, INV-35; SM-RENTAL | MOD-14 Integrations | Must | Proposed | AC-FR | Test |
| FR-110 | Hold new assignments behind an offline controller pending, offer a compartment behind a connected controller where one exists, alert the Site Manager and Hardware Integrator roles, and withdraw compartments from new assignment after the tenant threshold; the threshold value stays Unknown | PROC-03, PROC-04, PROC-11 (EX-01); BR-19; INV-24, INV-28; SM-DEVICE | MOD-02 Facilities | Should | Proposed | AC-FR | Test (hardware-in-loop) |
| FR-111 | Decommission a controller or device record on deregistration: block further commands to the retired identity, confirm telemetry cessation or record on-site removal, preserve device and telemetry history under retention, and require a full provisioning test with firmware record before a replacement controller enables assignment | PROC-03, PROC-13; BR-19, BR-21; INV-28, INV-32; SM-DEVICE | MOD-02 Facilities | Must | Proposed | AC-FR | Inspection |
| FR-112 | Block disposal of any custody, credential, audit, billing, or evidence record under legal hold at disposal execution time, and block disposal for a data class with no retention schedule entry; disposal requires a recorded hold clearance plus a retention authorization and a per-class disposal record | PROC-07, PROC-13; BR-21, BR-22, BR-26; INV-31, INV-32; SM-EVIDENCE | MOD-01 Tenants | Must | Proposed | AC-FR | Inspection |

Count check: Section 2 holds 90 baseline rows. Section 3 holds 22 gap rows.

## 4. Coverage by surface and channel

Writers trace workflows to the six surfaces in CHAN-SCOPE. The channel recommendation in CHAN-SCOPE proposes option (a), responsive web and PWA only, for v1: SURF-01 office web, SURF-02 operator field tasks as PWA, SURF-03 recipient experience as responsive web, SURF-04 kiosk device UI, SURF-05 CLI, and SURF-06 platform APIs and device gateway. Options (b) to (d) deliver SURF-02 or SURF-03 as native applications and stay Proposed later-release candidates. Option (e), a vendor kiosk UI as the application, stays Proposed with a lock-in warning. DEC-P00-01 owns the channel decision; the sponsor and product owner decide before the Phase 05 gate. Writers record channel status as Proposed pending DEC-P00-01. Writers write the surface-form rows in this catalog against option (a). A sponsor decision for options (b) to (d) changes the surface form for SURF-02 or SURF-03 and changes no door, credential, custody, or tenant rule in Sections 2 and 3.

| Surface | Workflows in this catalog | Channel status (Proposed) |
|---|---|---|
| SURF-01 Office web (responsive web) | PROC-01 tenant onboarding and role administration; PROC-02 facility acceptance; PROC-03 device acceptance; PROC-07 custodian oversight; PROC-10 work order oversight; PROC-11 incident triage; PROC-12 billing and revenue review; PROC-13 offboarding | Option (a) in scope for v1. Online surface; FR-093 refuses offline writes. Native form not proposed for SURF-01 in any option. |
| SURF-02 Operator field experience (PWA) | PROC-04 courier deposit; PROC-07 asset and key checkout support; PROC-08 returns; PROC-10 on-site maintenance (ACT-08 surface Unknown in SM-INDEX) | Option (a) delivers SURF-02 as PWA. Options (b) and (d) deliver SURF-02 as a native operator application. FR-092 queues confirmations with reconciliation; door commands stay online. |
| SURF-03 Recipient experience (responsive web) | PROC-05 recipient pickup; PROC-06 rental access; PROC-09 credential activation and history | Option (a) delivers SURF-03 as responsive web. Options (c) and (d) deliver SURF-03 as a native recipient application. FR-093 refuses offline credential acceptance. |
| SURF-04 Kiosk device UI | PROC-04 deposit presentation; PROC-05 pickup; PROC-06 walk-up rental; PROC-07 and PROC-08 credential presentation legs | Present in every option (a) to (e). Option (e) supplies the kiosk UI through a vendor and stays Proposed with a lock-in warning. FR-091 and FR-104 govern fail-closed behaviour; FR-103 governs session wipe. |
| SURF-05 CLI | PROC-01 provisioning repeat and repair; PROC-03 device registration; operator and integrator administration through the platform API | Present in every option. Online against the platform API; no offline CLI authority. FR-105 (authorization) and FR-106 (dry-run) govern CLI behaviour. |
| SURF-06 Platform APIs, events, and device gateway | PROC-03 telemetry ingestion and door commands; PROC-07 custody events; PROC-11 alerts and governed evidence export; PROC-12 payment webhooks; partner integrations FR-079 to FR-084 | Present in every option as the system of record behind every surface. FR-109 and FR-110 govern partner and gateway outage behaviour. Store-and-forward per device model stays Unknown. |

## 5. Open values carried by this catalog

Writers hold each value in this table Unknown, Contradictory, or Assumption. No row in Sections 2 and 3 asserts a value from this table.

| Value | Status | Owner role | Rows affected |
|---|---|---|---|
| Offline credential limit, cache validity window, queued-confirmation rule | Unknown; fail-closed Proposed default in FR-091 to FR-093 | Compliance Officer (A13 function) with A12 review | FR-018 to FR-021, FR-091, FR-092, FR-093, FR-104 |
| Door command expiry duration per device profile | Unknown | A10 IoT and hardware architect through the device profile record | FR-095 |
| Kiosk session timeout duration | Unknown | Security Engineer function with A12 review | FR-103 |
| Parcel hold, reminder, grace, auto-return timing (72 hours against 7 days) | Contradictory | Domain Expert with Product Manager | FR-028, FR-029 |
| Retention periods per data class and vertical; legal hold ownership | Unknown | Privacy and Compliance Specialist (A13) | FR-006, FR-007, FR-041, FR-111, FR-112 |
| Guest credential duration | Unknown, tenant configuration | Compliance Officer (A13 function) | FR-023 |
| Emergency authorizer list per tenant; dual-control roster | Unknown | Information Security Lead with A12 review | FR-099, FR-100 |
| Tenant threshold for withdrawal of compartments behind an offline controller | Unknown, tenant policy | Product Owner with A10 review | FR-110 |
| Rental grace, renewal windows, failed-renewal timing; pending-payment hold window | Unknown, tenant policy | Finance Lead with Product Owner | FR-016, FR-050 to FR-054 |
| Total assignment priority order across competing checks | Assumption (exclusion order stated; total order unstated) | Domain Expert with Product Manager | FR-012 to FR-017 |
| Notification retry budget per channel | Unknown, tenant policy | Product Owner with A12 review | FR-107, FR-108 |
| Door state, occupancy, battery, and store-and-forward reporting per model and firmware | Unknown per model | A10 IoT and hardware architect through the hardware compatibility record | FR-009, FR-010, FR-013, FR-026, FR-027, FR-032, FR-034, FR-048, FR-094, FR-095, FR-097, FR-098 |

## 6. Traceability and status note

Writers trace FR-001 to FR-090 to the SRS baseline by identifier, short title, and priority, and add PROC, BR, INV, and SM labels from the Phase 02 and Phase 03 catalogs named in Section 1. Writers trace FR-091 to FR-112 to PROC, BR, INV, SM, and EX labels in each row. Writers trace surface coverage to SURF-01 to SURF-06 and channel status to the CHAN-SCOPE recommendation under DEC-P00-01 (pending). Writers trace module owners to MOD-01 to MOD-15 in the module boundaries catalog.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark every row Proposed. Writers claim test evidence for zero rows. Product implementation evidence in the tracked repository: none.

Checker note for parallel writers: Phase 04 writers produce sibling documents in the same run. The acceptance-criteria writer mints AC identifiers in the sibling document. Writers link no sibling Phase 04 file from this catalog until the phase gate confirms the sibling path. Link checks on sibling files stay transient during the parallel run.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A4-requirements-engineer | Initial Phase 04 catalog, FR-001 to FR-112 (90 baseline rows, 22 gap rows) | Pending A6, A14, and A0 review |

