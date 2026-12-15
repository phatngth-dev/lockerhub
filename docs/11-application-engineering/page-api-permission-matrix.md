---
id: APP-MATRIX
title: LockSys Page, API, and Permission Matrix
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A4-requirements-engineer
  - A7-dotnet-backend-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "a264d624500ceb3e20cc14763104bfcc0e6eef95"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Page, API, and Permission Matrix (APP-MATRIX)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this matrix. The Requirements Engineer (A4) and the Dotnet Backend Architect (A7) review this matrix with the Documentation Architect (A0). Writers mark each row Proposed. Writers claim approval, implementation evidence, and test evidence for zero rows.

Checker note for parallel writers: Phase 07 writers produce sibling application specifications in `docs/11-application-engineering/` in the same run. Writers name sibling specifications in words in Sections 8 and 9 and link confirmed documents only. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and reading rules

Writers produced this matrix for Phase 07 activity 7. The matrix maps each priority screen to primary interface requirements, permission roles, components, and the owner of each failure state. The companion specifications own screen behaviour. This matrix owns the reconciliation across screens, interface requirements, and permissions.

Writers take screen names, roles, entry points, and states from the [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS), component scope from the [component inventory](../../design/docs/component-inventory.md) (UX-COMP), interface and device rows IFR-001 to IFR-022 and DEV-001 to DEV-017 from the [interface and device requirements](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT), and permission rows from the [security, privacy, safety, and accessibility requirements](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) with the [role navigation permission matrix](../../design/docs/role-navigation-permission-matrix.md) (UX-RBAC). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

**Grouping rule.** Writers list all 57 priority screens in full rows. Writers collapse zero rows. Sections 3 to 7 group rows by surface family for reading: office web SCR-OFF-001 to SCR-OFF-022 (22 rows), operator field SCR-OPS-001 to SCR-OPS-009 (9 rows), recipient SCR-REC-001 to SCR-REC-011 (11 rows), kiosk SCR-KIOSK-001 to SCR-KIOSK-011 (11 rows), and CLI SCR-CLI-001 to SCR-CLI-004 (4 rows). Family grouping changes zero row counts.

**Endpoint rule.** Writers cite endpoints by IFR identifier from IFDEV-CAT. Writers invent zero endpoint, path, and method in this matrix. The common REST rules IFR-001 to IFR-009 apply to each REST row in Sections 3 to 7. Each row writes the common range once as `IFR-001..009` and then lists the family and screen-specific rows. Section 2 states the common range in full. Device evidence rows DEV-001 to DEV-017 appear in the primary column in parentheses where a screen shows or awaits device evidence. Writers count a range member as referenced where a row writes the range.

**Permission rule.** The permission column names the ACT anchors from the screen inventory and the SEC rows that govern the grant. A screen serves no actor outside the listed ACT anchors without a grant record in UX-RBAC. The gateway checks OAuth scope and RBAC role together on each endpoint (IFR-004, SEC-011). Interface hiding counts as presentation. Section 9 states the hide, disable, and deny rules.

**Component rule.** The component column lists CMP identifiers from UX-COMP for the screen. Writers cite CMP-01 to CMP-24 with the `CMP-` prefix in the column header and numbers in each cell. Section 8 assigns each CMP identifier to an owning surface specification section and an implementation duty.

**Failure state owner rule.** The failure owner names the role that owns the failure decision a screen renders, not the role that draws the screen. Writers use five short codes:

| Code | Accountable role | Failure kinds the role owns |
|---|---|---|
| A8 | A8-frontend-accessibility-architect | Loading, empty, and error text presentation; stale and disconnect presentation; focus and live-region presentation (A11Y-002 to A11Y-010) |
| A10 | A10-iot-hardware-architect | Device acknowledgement, timeout, offline, door, latch, occupancy, tamper, and telemetry evidence (DEV-005 to DEV-017) |
| A11 | A11-messaging-integration-architect | Problem Details, pagination, ETag and idempotency outcomes, rate-limit outcomes, CLI exit-code mapping (IFR-005 to IFR-009, IFR-015 to IFR-017) |
| A12 | A12-security-architect | Denial at HTTP 403, tenant mismatch, credential lockout and revocation, evidence clearance failure, emergency dual control (SEC-001 to SEC-027) |
| A13 | A13-privacy-compliance-specialist | Privacy wipe, export logging, retention and legal-hold gates, provider review gates (PRI-001 to PRI-008) |

Writers list the owner of the dominant failure kind first for the row. A row with `A12 + A8` renders a denial from A12 and loading or error presentation from A8.

**Door wording rule.** Writers state the strongest observed evidence on each physical step, in line with the screen inventory. A screen states "command submitted" after issue, "device acknowledged" after acknowledgement, "door observed open" after the hardware report, and "deposit recorded" or "pickup recorded" after closure plus occupancy confirmation. Software authorization never equals physical completion (IFR-018, SAF-001).

## 2. Common REST rules for each REST row

Writers apply IFR-001 to IFR-009 to each REST row in Sections 3 to 7, with the device provisioning call in IFR-018 under the same common rules for the one REST exchange at enrolment:

| IFR range | Rule in short form | Matrix effect |
|---|---|---|
| IFR-001 | Path major version `/api/v1`; one OpenAPI 3.1 document per major version | Each row targets version 1 paths and contract tests |
| IFR-002 | Additive change inside one major version; clients ignore unknown fields and unknown `errorCode` values | Screens tolerate added response fields |
| IFR-003 | Tenant in each tenant-scoped path; token and path tenant mismatch returns `tenant_mismatch` at HTTP 403; a foreign identifier returns `not_found` | Tenant selector and deep-link rows inherit the mismatch and foreign-identifier outcomes |
| IFR-004 | Scope and role enforced together; denial returns `forbidden` at HTTP 403; TLS 1.3; zero credential material, card data, or signing secrets in response bodies; audit record per mutation | Permission column states the role half; IFR-004 states the platform half |
| IFR-005 | RFC 9457 Problem Details with `traceId`, `tenantId`, and `errorCode` extensions | Each ERR and DEN state renders title and detail text from the problem, with zero credential echo (SEC-026) |
| IFR-006 | Cursor pagination with `cursor` and `limit`; ceiling at 500; unknown filter, sort, or enum values rejected | List and search rows use cursor traversal and named filters |
| IFR-007 | `ETag` on GET, PUT, and PATCH; `If-Match` on writes; stale ETag returns HTTP 412; `Idempotency-Key` on POST creates and on POST actions that create a payment, rental, parcel, or door command; replay returns the stored response; key reuse with a different body returns HTTP 409 | Writers list IFR-007 in a row where the screen creates a record, payment, rental, parcel, credential, or door command, or saves a mutable record |
| IFR-008 | camelCase fields; lowercase plural paths; UTC ISO 8601 timestamps with `Z` suffix; opaque identifiers | Screens treat identifiers as opaque text |
| IFR-009 | Rate-limit headers on each response; `Retry-After` on HTTP 429; numeric limits Unknown | Screens honour `Retry-After`; writers set zero numeric limit in this matrix |

Writers count IFR-001 to IFR-009 as the primary common range on 55 rows. SCR-KIOSK-001 names the range for the entry screen the holder chooses next and carries zero primary call on the attract row. Two kiosk rows carry local state with zero primary REST call. Section 10 reconciles the counts.

## 3. Office web screens (SCR-OFF-001 to SCR-OFF-022, 22 rows)

Writers apply IFR-010 (office web, SURF-01) to each row in this section. CMP-01 (button), CMP-16 (banner), and CMP-17 (loading) apply as baseline components on each row. Writers list CMP-01, CMP-16, and CMP-17 in each cell where the baseline applies, so a reviewer reconciles components row by row with zero implied components.

| SCR | Screen | Primary IFR endpoints (DEV where a device leg applies) | Permission role (ACT; SEC) | Components (CMP) | Failure state owner |
|---|---|---|---|---|---|
| SCR-OFF-001 | Office sign-in and MFA enrolment | IFR-001..009, IFR-010 | ACT-01 to ACT-03, ACT-06 to ACT-09, ACT-11, ACT-12; SEC-001, SEC-002, SEC-011 | CMP-01, CMP-02, CMP-07, CMP-08, CMP-16, CMP-17 | A12 + A8 |
| SCR-OFF-002 | Platform tenant list and selector | IFR-001..009, IFR-010 | ACT-01; SEC-012, SEC-017, SEC-018 | CMP-01, CMP-03, CMP-05, CMP-07, CMP-16, CMP-17, CMP-18 | A12 + A8 |
| SCR-OFF-003 | Create tenant | IFR-001..009, IFR-010, IFR-007 | ACT-01; SEC-012, SEC-017 | CMP-01, CMP-07, CMP-08, CMP-16, CMP-17 | A11 + A12 |
| SCR-OFF-004 | Tenant configuration | IFR-001..009, IFR-010, IFR-007 | ACT-01; SEC-012 | CMP-01, CMP-07, CMP-12, CMP-16, CMP-17 | A11 + A8 |
| SCR-OFF-005 | Tenant users, roles, and MFA policy | IFR-001..009, IFR-010, IFR-007 | ACT-02; SEC-012, SEC-011 | CMP-01, CMP-03, CMP-05, CMP-07, CMP-08, CMP-16, CMP-17, CMP-22 | A12 + A8 |
| SCR-OFF-006 | Facility hierarchy builder | IFR-001..009, IFR-010 | ACT-02; SEC-012 | CMP-01, CMP-05, CMP-09, CMP-16, CMP-17, CMP-20, CMP-22 | A8 + A12 |
| SCR-OFF-007 | Facility and device acceptance | IFR-001..009, IFR-010, IFR-018 (DEV-011, DEV-012, DEV-014) | ACT-03, ACT-10; SEC-013, SEC-020; SAF-007 | CMP-01, CMP-05, CMP-09, CMP-16, CMP-17, CMP-18, CMP-20 | A10 + A12 |
| SCR-OFF-008 | Controller and device registry | IFR-001..009, IFR-010, IFR-018 (DEV-001, DEV-002, DEV-010, DEV-014, DEV-016) | ACT-10, ACT-01, ACT-03; SEC-012, SEC-013, SEC-020 | CMP-01, CMP-05, CMP-07, CMP-08, CMP-09, CMP-16, CMP-17, CMP-18, CMP-22 | A10 + A12 |
| SCR-OFF-009 | Subscription activation and payment setup | IFR-001..009, IFR-010, IFR-007 | ACT-02; SEC-012; PRI-006 | CMP-01, CMP-06, CMP-07, CMP-08, CMP-16, CMP-17 | A11 + A13 |
| SCR-OFF-010 | Operations dashboard | IFR-001..009, IFR-010, IFR-006 | ACT-02, ACT-03, ACT-06; SEC-012, SEC-013 | CMP-02, CMP-03, CMP-05, CMP-06, CMP-09, CMP-16, CMP-17, CMP-18, CMP-19, CMP-20 | A8 + A11 |
| SCR-OFF-011 | Locker map and compartment detail | IFR-001..009, IFR-010 (DEV-011, DEV-012, DEV-014, DEV-016) | ACT-02, ACT-03; SEC-012, SEC-013; SAF-003 | CMP-01, CMP-06, CMP-08, CMP-09, CMP-16, CMP-17, CMP-18, CMP-20 | A10 + A8 |
| SCR-OFF-012 | Exception queue and incident triage | IFR-001..009, IFR-010, IFR-018 (DEV-011, DEV-012, DEV-013) | ACT-03, ACT-08, ACT-12; SEC-013, SEC-014, SEC-015; SAF-001, SAF-002, SAF-004, SAF-005, SAF-006 | CMP-01, CMP-05, CMP-08, CMP-09, CMP-16, CMP-17, CMP-18, CMP-20, CMP-22 | A10 + A12 |
| SCR-OFF-013 | Assignment and custody oversight | IFR-001..009, IFR-010, IFR-006 | ACT-03, ACT-06, ACT-07; SEC-013, SEC-014, SEC-019 | CMP-01, CMP-05, CMP-06, CMP-09, CMP-16, CMP-17, CMP-18, CMP-22 | A12 + A8 |
| SCR-OFF-014 | IT asset and charging oversight | IFR-001..009, IFR-010 (DEV-014) | ACT-06; SEC-013 | CMP-01, CMP-05, CMP-06, CMP-09, CMP-16, CMP-17, CMP-18 | A10 + A8 |
| SCR-OFF-015 | Evidence register and custody trail | IFR-001..009, IFR-010, IFR-007 | ACT-07, ACT-11; SEC-014, SEC-015, SEC-019, SEC-025 | CMP-01, CMP-05, CMP-07, CMP-16, CMP-17, CMP-21, CMP-22 | A12 + A8 |
| SCR-OFF-016 | Evidence export and release | IFR-001..009, IFR-010 | ACT-07; SEC-014, SEC-019, SEC-025; PRI-005 | CMP-01, CMP-08, CMP-16, CMP-17, CMP-21 | A13 + A12 |
| SCR-OFF-017 | Maintenance work orders | IFR-001..009, IFR-010, IFR-007 | ACT-03, ACT-08, ACT-02; SEC-012, SEC-013, SEC-014; SAF-003 | CMP-01, CMP-05, CMP-08, CMP-09, CMP-16, CMP-17, CMP-22 | A12 + A8 |
| SCR-OFF-018 | Credential administration and revocation | IFR-001..009, IFR-010, IFR-007 | ACT-02, ACT-03, ACT-12; SEC-012, SEC-013, SEC-015, SEC-006, SEC-007 | CMP-01, CMP-05, CMP-06, CMP-08, CMP-16, CMP-17, CMP-22 | A12 + A8 |
| SCR-OFF-019 | Audit search and export | IFR-001..009, IFR-010, IFR-006 | ACT-11, ACT-01; SEC-012, SEC-015, SEC-025, SEC-026 | CMP-01, CMP-05, CMP-07, CMP-16, CMP-17, CMP-21, CMP-22 | A12 + A8 |
| SCR-OFF-020 | Billing, invoices, and usage charges | IFR-001..009, IFR-010, IFR-007, IFR-006 | ACT-02, ACT-09; SEC-012, SEC-015; PRI-006 | CMP-01, CMP-05, CMP-06, CMP-07, CMP-16, CMP-17, CMP-22 | A11 + A12 |
| SCR-OFF-021 | Support cases | IFR-001..009, IFR-010, IFR-007 | ACT-12, ACT-03; SEC-013, SEC-015, SEC-006, SEC-007 | CMP-01, CMP-05, CMP-08, CMP-16, CMP-17, CMP-22 | A12 + A8 |
| SCR-OFF-022 | Rental oversight and manual override | IFR-001..009, IFR-010, IFR-007 | ACT-03, ACT-02, ACT-09; SEC-012, SEC-013, SEC-015 | CMP-01, CMP-05, CMP-06, CMP-08, CMP-16, CMP-17, CMP-22 | A11 + A12 |

Battery readings on SCR-OFF-014 state the device profile value where the profile reports a battery signal. Writers hold battery reporting per model Unknown under DEV-014. Writers hold the compliant-locker count on SCR-OFF-006 and SCR-OFF-011 under A11Y-009 with numeric commissioning values Unknown per unit.

## 4. Operator field screens (SCR-OPS-001 to SCR-OPS-009, 9 rows)

Writers apply IFR-011 (mobile customer and courier clients, SURF-02 and SURF-03) and IFR-012 (operator offline queue) to rows in this section. Writers state the operator surface as field application or PWA. The native form stays Proposed pending the sponsor channel decision, per the screen inventory. Writers hold offline door authority under the SEC-009 fail-closed Proposed default: the queue holds action reports and denial events, opens zero doors, and confirms zero deposits.

| SCR | Screen | Primary IFR endpoints (DEV where a device leg applies) | Permission role (ACT; SEC) | Components (CMP) | Failure state owner |
|---|---|---|---|---|---|
| SCR-OPS-001 | Task list and assigned site | IFR-001..009, IFR-011, IFR-012 | ACT-05, ACT-08; SEC-016, SEC-014 | CMP-04, CMP-06, CMP-09, CMP-16, CMP-17, CMP-18 | A11 + A8 |
| SCR-OPS-002 | Scan or enter assignment code | IFR-001..009, IFR-011, IFR-012 | ACT-05; SEC-016 | CMP-01, CMP-07, CMP-13, CMP-15, CMP-16, CMP-17, CMP-18 | A11 + A8 |
| SCR-OPS-003 | Assignment result and door-open instruction | IFR-001..009, IFR-011, IFR-018 | ACT-05; SEC-016, SEC-021; SAF-001 | CMP-01, CMP-06, CMP-13, CMP-16, CMP-17, CMP-18 | A12 + A10 |
| SCR-OPS-004 | Deposit confirmation ladder | IFR-001..009, IFR-011, IFR-012, IFR-018, IFR-021, IFR-022 (DEV-005, DEV-006, DEV-007, DEV-008, DEV-011, DEV-012) | ACT-05; SEC-016, SEC-021, SEC-022, SEC-023; SAF-001, SAF-002, SAF-004 | CMP-01, CMP-06, CMP-13, CMP-15, CMP-16, CMP-17, CMP-18, CMP-19 | A10 + A12 |
| SCR-OPS-005 | Return-to-sender collection | IFR-001..009, IFR-011, IFR-012, IFR-018, IFR-021 (DEV-005, DEV-006, DEV-007, DEV-008, DEV-011, DEV-012) | ACT-05; SEC-016; SAF-001 | CMP-01, CMP-06, CMP-15, CMP-16, CMP-17, CMP-18 | A10 + A12 |
| SCR-OPS-006 | Offline queue | IFR-001..009, IFR-011, IFR-012, IFR-021, IFR-022 (DEV-009) | ACT-05, ACT-08; SEC-009, SEC-021 | CMP-01, CMP-06, CMP-16, CMP-17, CMP-18, CMP-19 | A12 + A11 |
| SCR-OPS-007 | Work order execution and repair checklist | IFR-001..009, IFR-011, IFR-012 (DEV-011, DEV-012) | ACT-08; SEC-014; SAF-003 | CMP-01, CMP-06, CMP-07, CMP-16, CMP-17, CMP-18 | A10 + A8 |
| SCR-OPS-008 | Inspection record capture | IFR-001..009, IFR-011, IFR-012 (DEV-011, DEV-012) | ACT-03, ACT-06, ACT-07, ACT-08; SEC-013, SEC-014; SAF-001, SAF-002 | CMP-01, CMP-06, CMP-07, CMP-16, CMP-17, CMP-18 | A10 + A8 |
| SCR-OPS-009 | Emergency opening request | IFR-001..009, IFR-011, IFR-018 (DEV-005, DEV-006) | ACT-03, ACT-07 with a named second person; SEC-027; SAF-008 | CMP-01, CMP-07, CMP-08, CMP-16, CMP-17 | A12 |

SCR-OPS-006 reconciles each queued item on reconnect from the hardware restore report plus an inspection record and deduplicates on the correlation identity (IFR-012, IFR-021, IFR-022, SAF-006). Writers hold the offline presentation rule Unknown with the fail-closed Proposed default from SEC-009.

## 5. Recipient screens (SCR-REC-001 to SCR-REC-011, 11 rows)

Writers apply IFR-011 to each row in this section, with the recipient session scoped to the owning tenant and the ACT-04 record. Walk-up recipients hold zero OAuth session and use the kiosk rows in Section 6.

| SCR | Screen | Primary IFR endpoints (DEV where a device leg applies) | Permission role (ACT; SEC) | Components (CMP) | Failure state owner |
|---|---|---|---|---|---|
| SCR-REC-001 | Account activation and MFA enrolment | IFR-001..009, IFR-011 | ACT-02 for tenant admin activation, ACT-04; SEC-001, SEC-003, SEC-011 | CMP-01, CMP-07, CMP-16, CMP-17 | A12 + A8 |
| SCR-REC-002 | Rental request | IFR-001..009, IFR-011, IFR-007 | ACT-04; SEC-016 | CMP-01, CMP-06, CMP-07, CMP-10, CMP-11, CMP-16, CMP-17 | A11 + A8 |
| SCR-REC-003 | Rental payment and subscription bind | IFR-001..009, IFR-011, IFR-007 | ACT-04; SEC-016; PRI-006 | CMP-01, CMP-06, CMP-08, CMP-16, CMP-17 | A11 + A13 |
| SCR-REC-004 | Rental confirmation and credential wallet | IFR-001..009, IFR-011 | ACT-04; SEC-016, SEC-006 | CMP-01, CMP-06, CMP-15, CMP-16, CMP-17 | A12 + A8 |
| SCR-REC-005 | Active rental, notices, and extension | IFR-001..009, IFR-011, IFR-007 | ACT-04; SEC-016 | CMP-01, CMP-06, CMP-09, CMP-16, CMP-17, CMP-18 | A11 + A8 |
| SCR-REC-006 | Parcel pickup notice and credential | IFR-001..009, IFR-011 | ACT-04; SEC-016, SEC-006, SEC-007 | CMP-01, CMP-06, CMP-15, CMP-16, CMP-17 | A12 + A8 |
| SCR-REC-007 | Pickup status ladder | IFR-001..009, IFR-011, IFR-018, IFR-021, IFR-022 (DEV-005, DEV-006, DEV-007, DEV-008, DEV-011, DEV-012) | ACT-04; SEC-016, SEC-021, SEC-022, SEC-023; SAF-001, SAF-002 | CMP-01, CMP-06, CMP-15, CMP-16, CMP-17, CMP-18, CMP-19 | A10 + A12 |
| SCR-REC-008 | IT asset loan confirmation | IFR-001..009, IFR-011 | ACT-04 employee; SEC-016 | CMP-01, CMP-06, CMP-16, CMP-17 | A11 + A8 |
| SCR-REC-009 | Return, expiry, and overdue notices | IFR-001..009, IFR-011, IFR-007 | ACT-04; SEC-016 | CMP-01, CMP-06, CMP-16, CMP-17 | A8 + A11 |
| SCR-REC-010 | Report damage and lost credential | IFR-001..009, IFR-011, IFR-007 | ACT-04; SEC-016, SEC-007, SEC-008 | CMP-01, CMP-07, CMP-08, CMP-16, CMP-17 | A12 + A8 |
| SCR-REC-011 | History and receipts | IFR-001..009, IFR-011, IFR-006 | ACT-04; SEC-016 | CMP-06, CMP-09, CMP-10, CMP-16, CMP-17 | A12 + A8 |

No credential value renders before the wallet gate on SCR-REC-004 and SCR-REC-006 (A11Y-007, CMP-15). A notice link resolves the holder session check before the record opens and carries zero PIN, QR payload, guest pass secret, or token (SEC-026, PRI-001).

## 6. Kiosk screens (SCR-KIOSK-001 to SCR-KIOSK-011, 11 rows)

Writers apply the kiosk service credential rule from IFR-011 to validation rows in this section: the kiosk service authenticates with a device-bound credential, and the presenting holder validates through the access validation flow in IFR-018 (CMD-01). A walk-up holder holds zero persistent session (SEC-003). Writers hold each validation row online under the SEC-009 fail-closed Proposed default.

Two rows carry zero primary REST call. SCR-KIOSK-001 presents service choice and accessibility entry before a holder presents a credential. SCR-KIOSK-011 presents timeout, privacy clear, and offline denial as local session state; the offline denial outcome derives from a failed IFR-018 validation. Writers count both rows as mapped rows with a stated local-only primary.

| SCR | Screen | Primary IFR endpoints (DEV where a device leg applies) | Permission role (ACT; SEC) | Components (CMP) | Failure state owner |
|---|---|---|---|---|---|
| SCR-KIOSK-001 | Attract, service choice, and accessibility entry | None primary (local choice; IFR-001..009 and IFR-011 govern the entry screen the holder chooses next) | ACT-04, ACT-05, ACT-07, guest; SEC-003 | CMP-01, CMP-10, CMP-18, CMP-24 | A8 + A10 |
| SCR-KIOSK-002 | PIN credential entry | IFR-001..009, IFR-011, IFR-018 | ACT-04, ACT-05, ACT-07, guest; SEC-003, SEC-007, SEC-009 | CMP-01, CMP-07, CMP-14, CMP-16, CMP-17, CMP-18 | A12 + A8 |
| SCR-KIOSK-003 | QR, RFID, and guest credential entry | IFR-001..009, IFR-011, IFR-018 | ACT-04, ACT-05, guest; SEC-003, SEC-006, SEC-007, SEC-008, SEC-009 | CMP-01, CMP-15, CMP-16, CMP-17, CMP-18 | A12 + A8 |
| SCR-KIOSK-004 | Rental locker choice and payment | IFR-001..009, IFR-011, IFR-007 | ACT-04; SEC-016 | CMP-01, CMP-06, CMP-10, CMP-11, CMP-16, CMP-17, CMP-24 | A11 + A8 |
| SCR-KIOSK-005 | Parcel deposit at kiosk | IFR-001..009, IFR-011, IFR-018, IFR-021 (DEV-005, DEV-006, DEV-007, DEV-008, DEV-011, DEV-012) | ACT-05; SEC-016, SEC-021, SEC-022, SEC-023; SAF-001, SAF-004 | CMP-01, CMP-06, CMP-15, CMP-16, CMP-17, CMP-18, CMP-24 | A10 + A12 |
| SCR-KIOSK-006 | Parcel pickup at kiosk | IFR-001..009, IFR-011, IFR-018, IFR-021 (DEV-005, DEV-006, DEV-007, DEV-008, DEV-011, DEV-012) | ACT-04, guest; SEC-003, SEC-009, SEC-021, SEC-022, SEC-023; SAF-001, SAF-002, SAF-004 | CMP-01, CMP-06, CMP-15, CMP-16, CMP-17, CMP-18, CMP-24 | A10 + A12 |
| SCR-KIOSK-007 | IT asset checkout | IFR-001..009, IFR-011, IFR-018 (DEV-005, DEV-006, DEV-007, DEV-008, DEV-011, DEV-012, DEV-014) | ACT-04 employee; SEC-009, SEC-016 | CMP-01, CMP-06, CMP-09, CMP-14, CMP-16, CMP-17, CMP-18, CMP-24 | A12 + A10 |
| SCR-KIOSK-008 | IT asset check-in and condition | IFR-001..009, IFR-011, IFR-018, IFR-021 (DEV-011, DEV-012) | ACT-04 employee; SEC-016; SAF-002 | CMP-01, CMP-06, CMP-09, CMP-16, CMP-17, CMP-18, CMP-24 | A10 + A12 |
| SCR-KIOSK-009 | Evidence deposit and access at kiosk | IFR-001..009, IFR-011, IFR-018 | ACT-07; SEC-014, SEC-019; SAF-004, SAF-005 | CMP-01, CMP-06, CMP-15, CMP-16, CMP-17, CMP-18, CMP-24 | A12 + A10 |
| SCR-KIOSK-010 | Rental access during term | IFR-001..009, IFR-011, IFR-018, IFR-021 (DEV-005, DEV-006, DEV-007, DEV-008, DEV-011, DEV-012) | ACT-04; SEC-016, SEC-021, SEC-022 | CMP-01, CMP-06, CMP-14, CMP-15, CMP-16, CMP-17, CMP-18, CMP-24 | A10 + A12 |
| SCR-KIOSK-011 | Timeout, privacy clear, and offline denial | None primary for timeout and wipe (local state); IFR-018 for the offline denial outcome | ACT-04, ACT-05, ACT-07, guest; SEC-003, SEC-009; PRI-008 | CMP-01, CMP-16, CMP-18, CMP-24 | A13 + A12 |

Writers state the kiosk accessibility floor for each row in this section: targets at the kiosk floor in A11Y-006, a tactile keypad mirror for each PIN action, audio prompts that mirror screen text and speak zero PIN digits, and a high-contrast toggle on SCR-KIOSK-001 and on each task screen header with a reset at the privacy clear (A11Y-008, CMP-24). Device audio provision stays Unknown per device profile.

## 7. CLI screens (SCR-CLI-001 to SCR-CLI-004, 4 rows)

Writers treat each CLI command set as one screen. Writers apply IFR-015 (CLI session, exit codes, and problem mapping), IFR-016 (dry-run previews for mutating leaves), and IFR-017 (idempotency keys and pagination mapping) from IFDEV-CAT. The CLI publishes zero direct MQTT messages (IFR-015). CLI authority carries zero authority past the web authority for the same actor (SEC-004, UX-RBAC Section 3).

| SCR | Screen | Primary IFR endpoints (DEV where a device leg applies) | Permission role (ACT; SEC) | Components (CMP) | Failure state owner |
|---|---|---|---|---|---|
| SCR-CLI-001 | CLI sign-in and session status | IFR-001..009, IFR-015 | ACT-01, ACT-10, ACT-06; SEC-004 | CMP-23 | A12 + A11 |
| SCR-CLI-002 | Tenant provisioning commands | IFR-001..009, IFR-015, IFR-016, IFR-017 | ACT-01; SEC-004, SEC-012 | CMP-23 | A11 + A12 |
| SCR-CLI-003 | Facility and controller provisioning commands | IFR-001..009, IFR-015, IFR-016, IFR-017, IFR-018 (DEV-002, DEV-010) | ACT-10, ACT-01; SEC-004, SEC-020 | CMP-23 | A10 + A11 |
| SCR-CLI-004 | Read-back verification and export commands | IFR-001..009, IFR-015, IFR-017 | ACT-01, ACT-11; SEC-004, SEC-015, SEC-025, SEC-026; PRI-005 | CMP-23 | A12 + A11 |

SCR-CLI-001 carries zero mutating leaf, so IFR-016 and IFR-017 carry zero primary role in that row. SCR-CLI-004 reads and exports records, so IFR-016 dry-run previews carry zero primary role in that row. Each CLI row maps a problem through the stable problem type and prints `traceId` and `errorCode` in machine-readable output (IFR-005, IFR-015, CMP-23). Keychain absence exits 3 with zero plaintext fallback (SEC-004).

## 8. Component responsibility index (CMP-01 to CMP-24, 24 rows)

Writers assign each CMP identifier from UX-COMP to an owning Phase 07 surface specification section and an implementation duty. Writers name the Phase 07 sibling specifications in words because parallel writers produce those files in the same run: the office web application specification, the operator application specification, the end-user experience specification, the kiosk and vendor UI boundary, and the frontend security and session model. The coordinator confirms sibling paths at integration.

Each row consumes tokens from the shared token layer in the [design system](../../design/docs/design-system.md) and the token values in the [design tokens file](../../design/mockups/design-tokens.json): semantic colour roles with text labels, the type scale, the 8px rhythm, visible focus treatment, and surface target floors (48dp on phone and PWA surfaces, 44px on kiosk surfaces, 32px to 48px button heights on office web pointer surfaces per UX-COMP Section 1). Writers render one design system per screen and mix zero dialects on one screen, per the design system.

| CMP | Owning surface specification section | Implementation duty |
|---|---|---|
| CMP-01 | Office web, operator, recipient, and kiosk specifications (button duty in each surface section) | Writers render primary, secondary, and text actions with a label that names the target record, focus-visible treatment, disabled treatment, and loading text with the stated loading opacity. Touch variants meet the 48dp floor and kiosk variants meet the 44px floor. |
| CMP-02 | Office web specification (top bar and account actions) | Writers render menu, account, and utility icon buttons with a screen-reader text label and a visible tooltip or adjacent label where space allows. Writers pair each icon with text where the action targets a record. |
| CMP-03 | Office web specification (navigation section) | Writers render the rail, top bar, and destination list with `aria-current="page"` on the active destination. Writers mark a destination the role cannot open as disabled with a stated reason in the destination list and hide the facet as presentation. The API enforces the denial (SEC-011). |
| CMP-04 | Operator application specification and end-user experience specification (mobile navigation section) | Writers render the M3 navigation bar and hamburger entry with `aria-expanded` and `aria-controls` on the trigger and a text label on each destination. |
| CMP-05 | Office web specification (search, filter, and table pattern section) | Writers render the data grid with sort and filter controls, arrow-key cell movement, Enter activation, and text names for the active sort. Writers preserve focus, sort, filter values, and open dialog state across realtime updates. |
| CMP-06 | Office web, operator, recipient, and kiosk specifications (card section in each surface) | Writers render locker, rental, parcel, credential, and summary cards in document order. Cards grow vertically at 200 percent font scaling and show locker identity, price, and expiry with zero truncation. |
| CMP-07 | Office web, operator, and recipient specifications (form section in each surface) | Writers render each field with a label and error text beside the input, linked to the input label. Writers echo zero submitted credential value in error text (SEC-026). |
| CMP-08 | Frontend security and session model, with dialog duty in the office web, recipient, and kiosk specifications | Writers render confirm, assign, and session-expired dialogs with focus trap, Escape close, and focus return to the trigger. The session-expired variant submits zero queued mutation after sign-in (SEC-002). |
| CMP-09 | Office web, operator, recipient, and kiosk specifications (status presentation in each surface) | Writers pair each badge or chip form with a text label in the map, the detail view, and the grid row. Writers state locker, payment, and alarm status in words and encode zero status with colour alone (A11Y-004). |
| CMP-10 | Operator, recipient, and kiosk specifications (filter and size choice sections) | Writers render filter chips and locker-size chips with text labels and a stated selected state for screen-reader users. Touch chips meet the 48dp floor. |
| CMP-11 | Recipient specification and kiosk rental section (duration and price section) | Writers render the segmented duration picker with one selected segment, text labels, and the current locker size and price beside the control. |
| CMP-12 | Office web specification (tenant configuration section) and recipient specification (notification settings section) | Writers reserve the switch for binary rental and notification settings, pair each switch with a text label, and state the on or off state in text. UX-COMP records zero drawn frame for CMP-12. |
| CMP-13 | Operator application specification (deposit task section) | Writers reserve the floating action button for one primary creation action per screen, such as starting a deposit, with a text label. Writers place zero second primary action in FAB form on the same screen. |
| CMP-14 | Kiosk and vendor UI boundary (PIN entry section), with the recipient web variant in the end-user experience specification | Writers mirror each on-screen PIN action through tactile numeric, enter, and clear keys, speak zero entered PIN digits, and wipe PIN digits at completion, timeout, and return to the attract screen. UX-COMP records the web PIN variant split as an open screen-phase duty. |
| CMP-15 | Recipient specification and kiosk sections (credential presentation section), with scan entry in the operator specification | Writers render the QR image with a label that states purpose, locker identity, expiry, and the PIN text alternative. Writers render zero credential value before the wallet gate passes. Writers place zero PIN value, QR payload, or guest pass secret in a push payload or deep link (PRI-001). |
| CMP-16 | Office web, operator, recipient, and kiosk specifications (banner duty in each surface) | Writers pair each banner with a text heading, state the next action in text, and move focus to zero banner. Overdue banners state the overdue condition and the next action (SAF-002, SAF-005). |
| CMP-17 | Office web, operator, recipient, and kiosk specifications (loading duty in each surface) | Writers pair each spinner, skeleton, and progress indicator with text status and honour reduced motion. UX-COMP records zero drawn loading frame; screen specifications draw each loading state before build starts on a screen. |
| CMP-18 | Operator specification (offline queue section), office web specification (stale data section), and kiosk specification (offline denial section) | Writers state the disconnect time in text, stop value patching while disconnected, offer a reconnect action, and state an offline door denial in text where SEC-009 applies. UX-COMP records zero drawn frame for CMP-18. |
| CMP-19 | Office web specification (dashboard section) and operator and recipient specifications (ladder sections) | Writers announce alert and ladder changes through a polite live region, move focus to zero element, and persist toast text long enough for a screen-reader user. Writers place zero required action in toast text as the sole copy. UX-COMP records zero drawn frame for CMP-19. |
| CMP-20 | Office web specification (locker map section) | Writers pair each map status with a text label, state the out-of-service condition in words, and name the compartment in each action label. |
| CMP-21 | Office web specification (evidence and audit section) | Writers render custody timelines and audit lists as read-only views with zero edit or delete action, state the admin-only marker, and log each evidence export (SEC-019, SEC-025, PRI-005). |
| CMP-22 | Office web specification (toolbar section) and operator specification (app bar actions) | Writers render toolbar and row actions with visible text labels. Writers disable an action with a stated reason and hide a facet as presentation. The API enforces the denial (SEC-011). |
| CMP-23 | Frontend-to-API contract section in the frontend security and session model, with CLI output duty in the client architecture specification | Writers render help text, status words, error text, and exit codes in text with zero colour dependence. Writers keep progress and errors off standard output and echo zero credential value in output (A11Y-010, SEC-026). |
| CMP-24 | Kiosk and vendor UI boundary (attract and session section) | Writers render the attract prompt, the inactivity warning with countdown and More time action, and the high-contrast toggle on the attract screen and on each task screen header. Writers reset the toggle to the standard theme at the privacy clear. UX-COMP records zero drawn attract frame. |

Writers record a dialect conflict for A8 to reconcile before build. UX-COMP lists office web components under Fluent 2. The screen inventory combined edition and the design system place office web under Material 3 adaptive and kiosk screens under Fluent 2. Writers assign component duties in this matrix from UX-COMP state and accessibility rows and assign the dialect from the design system. A8 reconciles the UX-COMP surface and system column at the design gate. Writers record the conflict as GAP-06 in Section 10.

## 9. Permission affordance rules (pointer to UX-RBAC)

Writers summarize the affordance rules from UX-RBAC Sections 2, 3, and 5 in this section. UX-RBAC owns the role by surface grants, tenant switching rules, and elevation rules. This matrix owns zero grant. A grant in one UX-RBAC cell expands zero cell in a row or column.

| Affordance | Surface behaviour writers design | Platform truth | Trace |
|---|---|---|---|
| Hide | Writers hide a facet, destination, tab, or action the role cannot open. CMP-03 and CMP-022 carry the hidden presentation on office web. Unassigned operator tabs and tasks stay absent on SURF-02. | Presentation only. The gateway returns HTTP 403 `forbidden` on a scope and role mismatch, `tenant_mismatch` on a token and path tenant mismatch, and `not_found` with zero protected content on a foreign identifier. A client passes zero permission test on hiding alone. | SEC-011, SEC-017, SEC-018; IFR-003, IFR-004 |
| Disable | Writers disable an action in context with a stated reason in text, such as a role limitation, a maintenance state, or a missing selection. Row actions carry visible text labels (CMP-22). Field and button disabled states carry text (CMP-01, CMP-07). | Presentation only. A disabled control grants zero authority. A direct API call for the same action returns the denial in the hide row. | SEC-011; A11Y-004; UX-RBAC Section 2 |
| Deny with problem text | Writers show a denial message that names the denial and the next valid action. An evidence clearance failure names zero custody content. A revoked or locked credential leaves the presentable wallet display and shows the platform state in text. Kiosk denial, lockout, and revocation states show in text beside the entry control. CLI errors print in plain language on standard error with zero token value in any stream. | HTTP 403 `forbidden` for scope and role mismatch; HTTP 403 with a security alert on evidence clearance failure; audit or security log records where the audit rule applies. Problem bodies carry zero submitted credential value. | SEC-011, SEC-019, SEC-026; IFR-004, IFR-005; UX-RBAC Section 5 |
| Read-only render | Writers render custody and audit views with zero edit or delete action (CMP-21). ACT-11 holds audit read and export with zero custody or audit modification. ACT-03 holds zero custody edit and zero evidence export. | Custody events stay append-only. A correction writes a compensating event. The API denies mutation on a read scope. | SEC-013, SEC-015, SEC-019, SEC-025 |
| Session expiry and re-authentication | Writers present the sign-in again dialog at office session expiry (CMP-08). Writers submit zero queued mutation after sign-in. Writers return the actor to the task inside the facet after a fresh MFA session (SEC-002). Recipient deep links resolve the holder session check before the record opens. | The platform authenticates each request and resolves tenant identity before a module handler runs. An unauthenticated request receives denial with a security log entry. | SEC-001, SEC-002, SEC-003; IFR-004, IFR-010, IFR-011 |
| Elevation gate | Writers show an elevated area where a grant record states the person, ACT anchor, tenant or site scope, approver, permitted areas, and grant dates. Evidence clearance shows IA-08 Evidence to ACT-01 or ACT-02 and grants zero custody edit. ACT-08 assignment of a second technician work order requires a Site Manager grant. Emergency opening requires a named authorizer, a second authorized person, a reason, and a time before actuation under the Proposed dual control default. Attendant override at the kiosk requires a staff credential and role check, records a reason and door state before and after, and enters zero customer PIN. | The gateway enforces scope and role together inside the grant scope and dates. Elevation expands zero tenant scope. The platform writes an audit record per elevated session with zero credential value. | SEC-012 to SEC-016, SEC-019, SEC-027; SAF-008; UX-RBAC Section 6 |

## 10. Counts, reconciliation, and gaps

Writers state counts in this section so a reviewer reconciles the matrix with zero recount from prose. Writers count a screen as mapped where a row in Sections 3 to 7 names a primary IFR family or states a local-only primary with the reason.

| Count item | Count | Reconciliation |
|---|---|---|
| Priority screens mapped | 57 screens: SCR-OFF 22, SCR-OPS 9, SCR-REC 11, SCR-KIOSK 11, SCR-CLI 4 | 22 + 9 + 11 + 11 + 4 = 57 |
| Rows with a primary REST family | 55 rows | 57 rows minus SCR-KIOSK-001 and SCR-KIOSK-011 local-only primaries |
| Rows with local-only primary | 2 rows: SCR-KIOSK-001, SCR-KIOSK-011 | Each row states the next entry screen or the IFR-018 offline denial outcome |
| Distinct IFR identifiers referenced on priority screens | 18 identifiers: IFR-001, IFR-002, IFR-003, IFR-004, IFR-005, IFR-006, IFR-007, IFR-008, IFR-009, IFR-010, IFR-011, IFR-012, IFR-015, IFR-016, IFR-017, IFR-018, IFR-021, IFR-022 | Writers count IFR-001 to IFR-009 from the common range in Section 2 and each family or screen-specific identifier in Sections 3 to 7 |
| Distinct DEV identifiers referenced on priority screens | 13 identifiers: DEV-001, DEV-002, DEV-005, DEV-006, DEV-007, DEV-008, DEV-009, DEV-010, DEV-011, DEV-012, DEV-013, DEV-014, DEV-016 | Writers list DEV identifiers in parentheses in the primary column in Sections 3 to 7 |
| Distinct CMP identifiers referenced | 24 identifiers: CMP-01 to CMP-24 | Each CMP identifier appears in at least one row in Sections 3 to 7 and in the index in Section 8 |
| Frame appendix files | 24 frame files in the screen inventory appendix | Writers account for the 24 files in GAP-03 and GAPM-04 in this section |

Writers list each unmapped item as a gap with an owner. Writers invent zero endpoint for a gap item in this matrix.

| Gap | Item | Count | Owner role | Effect on this matrix |
|---|---|---|---|---|
| GAP-01 | IFR-013 and IFR-014 (partner and public API) carry zero priority screen. The integrator holds zero human session in v1 and zero CLI session. | 2 IFR identifiers | A11-messaging-integration-architect, with A4-requirements-engineer review | Writers map zero screen row to IFR-013 or IFR-014. The later integrator portal screen in the screen inventory Section 8 owns the mapping after a scope decision. |
| GAP-02 | IFR-019 and IFR-020 (outbound webhooks) carry zero priority screen. | 2 IFR identifiers | A11-messaging-integration-architect, with A12-security-architect review on signing and secret handling | Writers map zero screen row to IFR-019 or IFR-020. Frame 18 in the appendix draws an integrations area under a new frame identifier in GAPM-04. |
| GAP-03 | DEV-003 and DEV-004 (broker topic binding and QoS settings), DEV-015 (platform clock), and DEV-017 (controller decommission) carry zero screen-primary role. | 4 DEV identifiers | A10-iot-hardware-architect, with A11-messaging-integration-architect review | Writers reference 13 of 17 DEV identifiers on screens. 13 + 4 = 17 DEV identifiers accounted for. Broker, clock, and decommission duties sit behind SCR-OFF-007, SCR-OFF-008, and SCR-OFF-012 with zero primary endpoint on a screen row. |
| GAPM-04 | Frame appendix new identifiers SCR-OFF-023 to SCR-OFF-030 (8 identifiers), SCR-OPS-010 and SCR-OPS-011 (2 identifiers), SCR-REC-012 (1 identifier), and SCR-KIOSK-012 (1 identifier) carry zero row in the 57 priority screens. Frame files 00, 01, 10, and 11 in the appendix are board files with zero SCR identifier. | 12 new SCR identifiers; 4 board files; 8 frame files (02 to 09) cover priority ranges; 24 frame files accounted for | A8-frontend-accessibility-architect owns the screen inventory reconciliation, with A4-requirements-engineer review | Writers map zero new identifier in Sections 3 to 7 and invent zero endpoint for a new identifier. A8 promotes each new identifier into the screen inventory with entry point, states, and frame assignment, or retires the identifier, before a build task cites the frame. Promotion state: UNKNOWN until A8 records each identifier in `design/docs/screen-inventory.md` or retires it. |
| GAP-05 | Later screens in the screen inventory Section 8 carry zero entry point, state set, or frame assignment in v1: pricing plan designer, revenue and usage reports, notification template administration, preventive maintenance schedule, parts inventory management, integrator and API developer portal, tenant offboarding and data export, and localization administration. | 8 later screens | A3-product-business-analyst for scope decisions, with A8-frontend-accessibility-architect for screen design after a scope decision | Writers map zero later screen in Sections 3 to 7. SCR-OFF-020 covers invoice review in v1 and SCR-OFF-019 covers audit export in v1, per the screen inventory. |
| GAP-06 | UX-COMP office web dialect (Fluent 2) conflicts with the Material 3 adaptive office web placement in the screen inventory combined edition and the design system. CMP-12, CMP-17, CMP-18, CMP-19, and the CMP-24 attract presentation carry zero drawn frame in UX-COMP. | 1 dialect conflict; 5 component presentation gaps | A8-frontend-accessibility-architect | Writers assign duties from UX-COMP and dialects from the design system in Section 8. Screen specifications draw each missing state before build starts on a screen. |
| GAP-07 | Offline credential scope (SEC-009), emergency dual control variation (SEC-027), and token and key values (SEC-010) stay Unknown or Contradictory. | 3 ruling items | A13-privacy-compliance-specialist with A12-security-architect review for SEC-009; A12-security-architect for SEC-027 and SEC-010 | Writers test rows to the Proposed defaults in SEC-CAT Section 9: fail-closed offline denial, dual control unless a recorded tenant policy with compensating audit states otherwise, and zero approved token lifetime value. Writers set zero numeric value in this matrix for a ruling item. |

Sections 3 to 7 account for each IFR identifier as follows: IFR-001 to IFR-012 referenced, IFR-013 and IFR-014 in GAP-01, IFR-015 to IFR-018 referenced, IFR-019 and IFR-020 in GAP-02, and IFR-021 and IFR-022 referenced. Writers account for 18 referenced identifiers plus 4 gap identifiers = 22 IFR identifiers.

## 11. Evidence and status note

Writers mark each row and each rule in this matrix Proposed. Approval record: none. Approver: Unknown. Test evidence: none. Product implementation evidence in the tracked repository: none.

Writers trace screen rows to the screen inventory Sections 3 to 7 and the frame appendix. Writers trace primary endpoints to IFDEV-CAT Sections 3 and 4. Writers trace permission roles to SEC-CAT Sections 3 to 5 and to UX-RBAC Sections 2, 3, 5, and 6. Writers trace components to UX-COMP Section 2 and component duties to the design system shared token layer.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 07 page, API, and permission matrix (APP-MATRIX), 57 priority screens mapped | Pending A4, A7, and A0 review |
