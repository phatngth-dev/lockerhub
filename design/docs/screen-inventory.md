---
id: UX-SCREENS
title: LockSys Screen Inventory
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A3-product-business-analyst
  - A4-requirements-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "fa73ce1d76f67667f62b4e887778d5d1ac8c3d6a"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Screen Inventory (UX-SCREENS)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this inventory with input from the Product and Business Analyst (A3). The Requirements Engineer (A4) and the Documentation Architect (A0) review this inventory. No screen in this inventory carries Approved status. Writers claim no implementation evidence and no test result in this inventory.


> Combined edition (2026-12-15, fork branch): this inventory merges the Phase 05 screen inventory (57 screens, SCR-OFF/OPS/REC/KIOSK/CLI families) into the rebuilt design pack. Every interactive surface now uses Material Design 3 per the recorded owner direction: adaptive on office web, large-screen on kiosk, and phone on operator and recipient surfaces. Screen-by-screen Material 3 details live in the [m3 detail folder](m3/README.md). The appendix maps every rebuilt frame file to inventory IDs.

## 1. Purpose and basis

Writers inventory every screen the five v1 journeys need, plus the exception screens the journeys force. Journey maps in the `journeys/` folder next to this inventory restate the Phase 02 journeys UJ-01 to UJ-05 in step form and cite screen IDs from this inventory. The [user journeys catalog](../../docs/02-business-analysis/user-journeys.md) (UJ-CAT) owns journey content. The [service blueprints](../../docs/02-business-analysis/service-blueprints.md) (SB-CAT) own surface sequences and evidence records. The [acceptance criteria catalogue](../../docs/04-requirements/acceptance-criteria.md) (AC-CAT) owns testable pass conditions, including the hardware-in-loop flags on door steps. The [security, privacy, safety, and accessibility requirements catalogue](../../docs/04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) mints the SEC, SAF, and A11Y identifiers this inventory cites. The [persona and role catalog](../../docs/01-product/persona-role-catalog.md) (PRC-CAT) owns ACT-01 to ACT-12 and ASTAKE-INT-01. Readers find full source paths in the [source freeze manifest](../../docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers reuse the frame specifications M1 to M12 in the [screens reference](screen-inventory.md) and the rendered frames in the [mockup README](../README.md). Writers reference existing frames in the frame column and draw no frame in this inventory. Frame files exist in `design/mockups/screens/` for the appendix-mapped frames; inventory text drawn at Phase 05 predates the rebuild. The Phase 05 mockup builder draws each screen this inventory marks "new frame in Phase 05 mockups". Writers mark four screens as mandatory new frames: operator deposit confirmation (SCR-OPS-004), recipient pickup ladder (SCR-REC-007), office exception queue (SCR-OFF-012), and offline queue (SCR-OPS-006).

Checker note for parallel writers: Phase 05 writers produce sibling UX files in the same run. Writers link no sibling Phase 05 file from this inventory except the journey maps named in Section 2. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. How to read this inventory

**Screen ID.** Writers mint one SCR ID per screen per surface. Prefixes name the surface: OFF office web, OPS operator field application or PWA, REC recipient experience, KIOSK kiosk or device UI, CLI command line. Numbering runs per prefix in table order.

**Role.** The role column names the ACT anchor from PRC-CAT. A screen serves no actor outside its role column without a grant record.

**States.** Writers use short codes in the states column. LDG loading. EMP empty result set. ERR validation or server error with text beside the field or record. OFF offline posture with queued or held action stated in text. STL stale data with the disconnect time stated. DEN permission denied with no protected content. EXP session, credential, or command expired. PART partial completion with completed and failed steps listed. Physical ladder states appear in full words on SCR-OPS-004 and SCR-REC-007.

**Frame column.** "Existing" cites a rendered frame in the mockup README by its M, W, A, C, or S1 label. Writers keep every existing frame Proposed until a UI reviewer checks the frame against its source requirements. "New frame in Phase 05 mockups" assigns the draw to the Phase 05 mockup builder.

**Priority.** Section 3 to Section 7 hold priority v1 journey screens with full rows. Section 8 holds later screens as inventory only rows with no entry point, state set, or frame assignment. Writers design no later screen in Phase 05.

**Door wording rule.** Writers state the strongest observed evidence on every physical step. A screen states "command submitted" after issue, "device acknowledged" after acknowledgement, "door observed open" after the hardware report, and "deposit recorded" or "pickup recorded" after closure plus occupancy confirmation. No screen states "opened" or "completed" on software intent (AC-002, AC-011, AC-015, AC-031).

## 3. Office web screens (SCR-OFF)

| Screen ID | Screen name | Role | Task and entry point | Data shown | Actions | States | Linked requirements | Existing frame |
|---|---|---|---|---|---|---|---|---|
| SCR-OFF-001 | Office sign-in and MFA enrolment | ACT-01 to ACT-03, ACT-06 to ACT-09, ACT-11, ACT-12 | Sign in to the office web. Entry: direct address, expired session redirect | Identity fields, MFA method, tenant scope after sign-in | Sign in, enrol MFA, continue | LDG, ERR, DEN, EXP, OFF | FR-073, FR-076, FR-077; SEC-001 to SEC-005; A11Y-002, A11Y-004, A11Y-005; AC-019 | New frame in Phase 05 mockups |
| SCR-OFF-002 | Platform tenant list and selector | ACT-01 | Find or open one tenant. Entry: SCR-OFF-001 sign-in | Tenant slug, organization, plan, status | Search, filter, open tenant, create tenant | LDG, EMP, ERR, DEN, STL | FR-001, FR-005; SEC-017, SEC-018; A11Y-002 to A11Y-004; AC-008, AC-021 | New frame in Phase 05 mockups |
| SCR-OFF-003 | Create tenant | ACT-01 | Create one tenant. Entry: SCR-OFF-002 | Slug, organization, plan | Submit, cancel | LDG, ERR (duplicate slug returns the conflicting record), DEN | FR-001; SEC-017; A11Y-004; AC-008 | New frame in Phase 05 mockups |
| SCR-OFF-004 | Tenant configuration | ACT-01 | Set branding, feature flags, SLA parameters. Entry: SCR-OFF-002 tenant detail | Brand values, flag states, SLA values | Save per setting, revert | LDG, ERR, PART (prior confirmed value holds) | FR-002 to FR-004; A11Y-002, A11Y-004; AC-008 | New frame in Phase 05 mockups |
| SCR-OFF-005 | Tenant users, roles, and MFA policy | ACT-02 | Register users and assign roles. Entry: tenant administration menu | User list, role per user, MFA enrolment state | Add user, assign role, suspend access | LDG, EMP, ERR, DEN, EXP | FR-073, FR-076, FR-077; SEC-011 to SEC-016; A11Y-004; AC-020 | New frame in Phase 05 mockups |
| SCR-OFF-006 | Facility hierarchy builder | ACT-02 | Build Site, Zone, LockerBank, LockerUnit. Entry: facility menu | Hierarchy tree, compartment counts, compliant locker count | Add and edit hierarchy nodes | LDG, EMP, ERR, DEN; ADA count below the FR-011 floor flags the facility | FR-008, FR-011; A11Y-004, A11Y-009; AC-008, AC-036 | Existing M2, W2 |
| SCR-OFF-007 | Facility and device acceptance | ACT-03, ACT-10 | Accept one zone or device into service. Entry: SCR-OFF-006 or SCR-OFF-008 | Zone list, device test result, telemetry state | Accept per zone, hold zone, record remediation plan | LDG, ERR, PART (accepted zones enable, held zones stay closed), OFF | FR-008 to FR-011; DEV family; A11Y-009; AC-008, AC-016, AC-032, AC-036 | Existing M2, W2 for the map; new frame in Phase 05 mockups for the acceptance checklist |
| SCR-OFF-008 | Controller and device registry | ACT-10, ACT-01, ACT-03 | Register controllers and read device health. Entry: device menu | Controller identity, tenant binding, telemetry, firmware and protocol fields the device profile supports | Register, run provisioning test, view health | LDG, EMP, ERR, OFF (device pending), STL | FR-009, FR-010; DEV family; SEC-020; A11Y-003, A11Y-004; AC-016 | Existing W2; provisioning test outcome panel is a new frame in Phase 05 mockups |
| SCR-OFF-009 | Subscription activation and payment setup | ACT-02 | Activate plan and payment method. Entry: billing menu at onboarding | Plan, payment method reference, activation state | Activate, update payment method | LDG, ERR, PART (payment failure holds activation pending) | FR-050, FR-055 to FR-058; PRI-006; A11Y-004; AC-006 | Existing M10 |
| SCR-OFF-010 | Operations dashboard | ACT-02, ACT-03, ACT-06 | Watch occupancy, device health, and active alerts. Entry: SCR-OFF-001 home | Occupancy per zone, device health, alert list with text labels | Filter, sort, open alert, open locker detail | LDG, EMP, ERR, STL, OFF, DEN | FR-009, FR-010; SEC-011 to SEC-016; A11Y-002 to A11Y-005; AC-008, AC-034, AC-035 | Existing M1, W1 |
| SCR-OFF-011 | Locker map and compartment detail | ACT-02, ACT-03 | Inspect one compartment and its state. Entry: SCR-OFF-010 or SCR-OFF-006 | Locker state in text, occupancy reading, maintenance state, compliant locker flag | Open compartment record, place in maintenance, return to service | LDG, ERR, STL, DEN; out-of-service state in text | FR-008, FR-010, FR-011; SAF-003; A11Y-004, A11Y-009; AC-008, AC-032, AC-036 | Existing M2, W2 |
| SCR-OFF-012 | Exception queue and incident triage | ACT-03, ACT-08, ACT-12 | Triage door faults, occupancy mismatches, offline devices, and credential failures. Entry: SCR-OFF-010 alert or exception menu | Exception list per store code EX-01 to EX-10, compartment and assignment identities, linked work order | Open work order, assign technician, freeze or release a record, escalate | LDG, EMP, ERR, STL, PART | FR-061, FR-067 to FR-072; SAF-001, SAF-002, SAF-004 to SAF-006; A11Y-002 to A11Y-004; AC-031, AC-033 | New frame in Phase 05 mockups (office exception queue) |
| SCR-OFF-013 | Assignment and custody oversight | ACT-03, ACT-06, ACT-07 | Watch assignments and custody records across verticals. Entry: operations menu | Assignment list, parcel, rental, asset, and evidence records kept apart by lifecycle | Filter by lifecycle, open record, apply manual override entry | LDG, EMP, ERR, DEN, STL | FR-012 to FR-017, FR-025 to FR-048; SEC-019; A11Y-004; AC-001 to AC-005 | Existing M1, M2 list patterns |
| SCR-OFF-014 | IT asset and charging oversight | ACT-06 | Watch charging state, loans, and overdue returns. Entry: asset menu | Asset list, battery reading where the device reports it, loan state, reminder state | Open loan, record on-site check-in verification, follow up borrower | LDG, EMP, ERR, STL, DEN | FR-031 to FR-034; A11Y-004; AC-004 | New frame in Phase 05 mockups |
| SCR-OFF-015 | Evidence register and custody trail | ACT-07, ACT-11 | Register evidence and read the custody trail. Entry: evidence menu | Case number, item record, append-only custody events with giver, receiver, compartment | Register item, append event, open trail | LDG, EMP, ERR, DEN (uncleared actor sees no custody content), EXP | FR-037 to FR-040, FR-042; SEC-019, SEC-025; A11Y-002, A11Y-004, A11Y-010; AC-004, AC-022 | Existing M12 |
| SCR-OFF-016 | Evidence export and release | ACT-07 | Export the custody chain or close the chain on release. Entry: SCR-OFF-015 | Recipient, format (PDF, CSV, JSON), release reason field | Export, release, view export log | LDG, ERR, DEN, PART (export resumes from the custody record) | FR-038, FR-040; SEC-025; PRI-001, PRI-005; A11Y-010; AC-022, AC-030 | Existing M12 |
| SCR-OFF-017 | Maintenance work orders | ACT-03, ACT-08, ACT-02 | Create, assign, and close work orders. Entry: SCR-OFF-012 or maintenance menu | Work order list, priority, assigned technician, parts, history | Create, assign, schedule, close on verification | LDG, EMP, ERR, PART | FR-061 to FR-066; SAF-007; A11Y-002, A11Y-004; AC-032 | Existing M11 |
| SCR-OFF-018 | Credential administration and revocation | ACT-02, ACT-03, ACT-12 | Issue, revoke, and replace access credentials. Entry: credential menu | Credential list, holder, scope, lockout and revocation state, no credential value | Revoke, issue one-time replacement after revocation, view denial log | LDG, EMP, ERR, DEN | FR-018 to FR-024; SEC-006 to SEC-008; A11Y-004, A11Y-007; AC-023 | New frame in Phase 05 mockups |
| SCR-OFF-019 | Audit search and export | ACT-11, ACT-01 | Search audit records and export audit evidence. Entry: audit menu | Audit list with actor, tenant, endpoint, trace identity | Filter, open record, export | LDG, EMP, ERR, DEN | FR-042; SEC-025, SEC-026; A11Y-002, A11Y-004; AC-027 | Existing M12 for the custody audit view; new frame in Phase 05 mockups for general audit search |
| SCR-OFF-020 | Billing, invoices, and usage charges | ACT-02, ACT-09 | Review plans, invoices, and usage charges. Entry: billing menu | Plan, invoice list, metering lines, payment references with no raw card data | Open invoice, manage payment method, review revenue report | LDG, EMP, ERR, STL, DEN | FR-055 to FR-060, FR-085 to FR-090; PRI-006; A11Y-004; AC-006 | Existing M10 |
| SCR-OFF-021 | Support cases | ACT-12, ACT-03 | Handle lost credential, damage, and customer cases. Entry: support queue | Case list, holder identity check state, linked parcel or rental record | Verify holder, revoke credential, escalate to ACT-03 or ACT-08 | LDG, EMP, ERR, DEN | FR-022, FR-024, FR-027 to FR-030; SEC-006 to SEC-008; A11Y-004; AC-023 | New frame in Phase 05 mockups |
| SCR-OFF-022 | Rental oversight and manual override | ACT-03, ACT-02, ACT-09 | Oversee rentals and apply a manual override pair. Entry: SCR-OFF-013 rental record | Original assignment, replacement assignment, recorded reason, affected holder notice state | Release original, create replacement, notify holder, view settlement line | LDG, ERR, DEN, PART (pair completes or the replacement fails) | FR-012 to FR-017, FR-049 to FR-054; A11Y-004; AC-003, AC-005 | New frame in Phase 05 mockups |

## 4. Operator field screens (SCR-OPS)

Writers name the operator surface as field application or PWA. The native form stays Proposed pending the sponsor channel decision (DEC-P00-01). Writers design no native-only behaviour in this inventory.

| Screen ID | Screen name | Role | Task and entry point | Data shown | Actions | States | Linked requirements | Existing frame |
|---|---|---|---|---|---|---|---|---|
| SCR-OPS-001 | Task list and assigned site | ACT-05, ACT-08 | Start the shift task list. Entry: operator sign-in | Assigned site, pending deposits, collections, work orders | Open task, refresh list | LDG, EMP, ERR, OFF, STL | FR-026, FR-061; A11Y-003, A11Y-006; AC-011 | New frame in Phase 05 mockups |
| SCR-OPS-002 | Scan or enter assignment code | ACT-05 | Identify one parcel deposit. Entry: SCR-OPS-001 deposit task | Assignment code entry field, scanner state, parcel reference | Scan code, type code, continue | LDG, ERR, DEN, OFF | FR-025, FR-026; A11Y-006, A11Y-007; AC-002, AC-011 | Existing M8, A4 |
| SCR-OPS-003 | Assignment result and door-open instruction | ACT-05 | Confirm the assigned compartment before the door command. Entry: SCR-OPS-002 | Compartment identity in text, size class, instruction to place parcel after door observed open | Confirm assignment, reject to exception path | LDG, ERR, DEN (no matching compartment), OFF | FR-012, FR-026; SAF-001; A11Y-004, A11Y-007; AC-001, AC-031 | Existing M8, A4 |
| SCR-OPS-004 | Deposit confirmation ladder | ACT-05 | Deposit one parcel and confirm the deposit on hardware evidence. Entry: SCR-OPS-003 | Ladder steps in text: command submitted, device acknowledged, door observed open, parcel placed and door closed by operator, occupancy confirmed, deposit recorded | Confirm placement, report fault, cancel before command issue | LDG, ERR, OFF, PART; wrong compartment, jam, timeout, and mismatch states hold the step | FR-026; SEC-021, SEC-023; SAF-001, SAF-002, SAF-004; A11Y-007; AC-002, AC-011, AC-015, AC-025, AC-031 | New frame in Phase 05 mockups (operator deposit confirmation) |
| SCR-OPS-005 | Return-to-sender collection | ACT-05 | Collect one overdue parcel for return. Entry: SCR-OPS-001 collection task from SCR-OFF-012 or the overdue schedule | Parcel reference, compartment identity, return instruction | Scan code, confirm collection on door-closed plus occupancy evidence | LDG, ERR, OFF, PART | FR-028, FR-029; SAF-001; A11Y-007; AC-002, AC-011 | New frame in Phase 05 mockups |
| SCR-OPS-006 | Offline queue | ACT-05, ACT-08 | Review queued action reports and denial events with no platform reach. Entry: connectivity banner on any operator screen | Queued items with correlation identity, queue time, send state, reconciliation result | Retry send, view conflict, discard with recorded reason | OFF, LDG, ERR, PART (reconciliation required) | SEC-009, SEC-021; A11Y-003, A11Y-010; AC-012, AC-026 | New frame in Phase 05 mockups (offline queue) |
| SCR-OPS-007 | Work order execution and repair checklist | ACT-08 | Repair one compartment on site. Entry: SCR-OPS-001 work order | Work order steps, test readings, parts fields | Record test result, record parts use, submit for verification | LDG, ERR, OFF, PART | FR-061 to FR-065; SAF-003; A11Y-006, A11Y-010; AC-032, AC-033 | Existing M11 pattern; field checklist is a new frame in Phase 05 mockups |
| SCR-OPS-008 | Inspection record capture | ACT-03, ACT-06, ACT-07, ACT-08 | Record the on-site inspection a held step waits for. Entry: SCR-OFF-012 exception or SCR-OPS-007 | Compartment identity, occupancy reading, note field, photo attachment only where the tenant approves | Save inspection record, attach photo where approved | LDG, ERR, OFF, PART | SAF-001, SAF-002; A11Y-004, A11Y-006; AC-012, AC-031 | New frame in Phase 05 mockups |
| SCR-OPS-009 | Emergency opening request | ACT-03, ACT-07 with a named second person | Request an emergency opening with recorded justification. Entry: SCR-OFF-012 incident | Authorizer, second person, reason, time, door state before and after | Submit request, second person confirms, report completion | LDG, ERR, DEN, PART | SEC-027; SAF-008; A11Y-004, A11Y-007; AC-028 | New frame in Phase 05 mockups |

Writers state the offline rule for SCR-OPS-006 in full. The queue holds action reports and denial events. The queue opens no door, confirms no deposit, and completes no custody step. Writers hold the offline presentation rule Unknown with a fail-closed Proposed default: no cached credential opens a door without a platform-validated, unexpired command (SEC-009, AC-026). On reconnect the platform reconciles each queued item from the hardware restore report plus an inspection record and deduplicates on the correlation identity (AC-012, AC-025).

## 5. Recipient experience screens (SCR-REC)

| Screen ID | Screen name | Role | Task and entry point | Data shown | Actions | States | Linked requirements | Existing frame |
|---|---|---|---|---|---|---|---|---|
| SCR-REC-001 | Account activation and MFA enrolment | ACT-02 (tenant admin activation), ACT-04 | Activate the account and enrol MFA. Entry: activation notice link | Account identity, MFA method choice including TOTP where the tenant enables it | Activate, enrol, continue to office web | LDG, ERR, EXP (link expired), DEN | FR-077; SEC-001 to SEC-005; A11Y-004, A11Y-010; AC-019 | New frame in Phase 05 mockups |
| SCR-REC-002 | Rental request | ACT-04 | Request one locker by size, duration, and charging need. Entry: recipient home or SCR-KIOSK-004 handoff | Size choices, duration choices, charging need, price and term stated before payment | Choose options, submit request | LDG, ERR, DEN (no matching compartment), OFF | FR-012 to FR-016; A11Y-004, A11Y-006, A11Y-010; AC-001, AC-003 | Existing M3, M5, A2 |
| SCR-REC-003 | Rental payment and subscription bind | ACT-04 | Pay or bind an account subscription. Entry: SCR-REC-002 | Price, term, payment redirect state, pending-payment state | Pay, bind subscription, retry | LDG, ERR, PART (assignment holds pending payment), EXP | FR-015, FR-050; PRI-006; A11Y-004; AC-003, AC-006 | Existing M3, M5 |
| SCR-REC-004 | Rental confirmation and credential wallet | ACT-04 | Receive the rental credential. Entry: provider confirmation callback | Compartment identity, QR image with text label, PIN behind the wallet gate, expiry | Reveal or hide PIN, download or print credential where the tenant allows | LDG, ERR, EXP | FR-018, FR-019; A11Y-007; AC-007, AC-018, AC-035 | Existing M5, A3 |
| SCR-REC-005 | Active rental, notices, and extension | ACT-04 | Manage one active rental. Entry: recipient home | Term dates, metering summary, renewal and expiry notices in text | Extend rental, view notices, open credential | LDG, ERR, EXP, STL | FR-015, FR-051; A11Y-004, A11Y-006; AC-003 | Existing M5, A1, A2 |
| SCR-REC-006 | Parcel pickup notice and credential | ACT-04 | Read the pickup notice. Entry: notice message or recipient home | Site and compartment location in text, QR or PIN credential, hold expiry stated in text | Open credential, get directions in text, report a problem | LDG, ERR, EXP (credential expired), DEN | FR-025 to FR-028; SEC-006 to SEC-008; A11Y-007, A11Y-010; AC-007 | Existing M9, A3 |
| SCR-REC-007 | Pickup status ladder | ACT-04 | Follow one pickup from credential acceptance to recorded retrieval. Entry: SCR-REC-006 or SCR-KIOSK-006 | Ladder steps in text: credential accepted, command submitted, device acknowledged, door observed open, parcel removed and door closed by recipient, empty occupancy confirmed, pickup recorded | Continue, report fault, open support path | LDG, ERR, DEN (invalid or revoked credential), EXP, PART | FR-018, FR-019, FR-027; SEC-021, SEC-023; SAF-001, SAF-002; A11Y-007; AC-002, AC-011, AC-018, AC-031 | New frame in Phase 05 mockups (recipient pickup ladder); M9 covers notice entry |
| SCR-REC-008 | IT asset loan confirmation | ACT-04 (employee) | Confirm one asset loan on a second channel. Entry: checkout completion notice | Asset identity, loan period, return instruction in text | Acknowledge loan, view return reminder | LDG, ERR, EXP (loan overdue) | FR-031 to FR-034; A11Y-010; AC-004 | New frame in Phase 05 mockups |
| SCR-REC-009 | Return, expiry, and overdue notices | ACT-04 | Act on return and expiry notices. Entry: notice message | Notice type in text (renewal, expiry, overdue, return-to-sender), deadline, next action | Open rental or pickup record, extend where the rule allows, contact support | LDG, ERR, EXP | FR-015, FR-016, FR-028; A11Y-004, A11Y-010; AC-003, AC-007 | Existing M9 overdue banner, A1 |
| SCR-REC-010 | Report damage and lost credential | ACT-04 | Report damage or a lost credential. Entry: SCR-REC-006, SCR-REC-007, or recipient home | Report type, linked parcel or rental record, case identity after submit | Submit report, request credential revocation | LDG, ERR, PART (case opens, disposition stays with ACT-12 and ACT-03) | FR-022, FR-024, FR-030; SEC-007, SEC-008; A11Y-004, A11Y-010; AC-023 | New frame in Phase 05 mockups |
| SCR-REC-011 | History and receipts | ACT-04 | Review past rentals, pickups, and loans. Entry: recipient home | Record list per lifecycle with compartment, dates, and outcome in text | Filter by lifecycle, open record | LDG, EMP, ERR, DEN | FR-027, FR-049 to FR-054; A11Y-004; AC-003, AC-004 | Existing A1 |

## 6. Kiosk screens (SCR-KIOSK)

Writers design the LockSys kiosk screens in this section. A vendor-supplied device interface outside these screens stays vendor scope and carries no SCR ID in this inventory.

| Screen ID | Screen name | Role | Task and entry point | Data shown | Actions | States | Linked requirements | Existing frame |
|---|---|---|---|---|---|---|---|---|
| SCR-KIOSK-001 | Attract, service choice, and accessibility entry | ACT-04, ACT-05, ACT-07, guest | Choose one service. Entry: idle attract screen | Service choices in text, high-contrast toggle, audio activation instruction | Choose service, toggle high-contrast theme, start audio | LDG, ERR, OFF (device unavailable statement) | A11Y-005, A11Y-008; AC-035 | New frame in Phase 05 mockups |
| SCR-KIOSK-002 | PIN credential entry | ACT-04, ACT-05, ACT-07, guest | Present a PIN credential. Entry: SCR-KIOSK-001 or a service entry | PIN field with reveal state, tactile keypad path, attempt count state in text without the PIN value | Enter PIN, reveal or hide, clear, submit | LDG, ERR, DEN (invalid PIN), EXP (locked credential), OFF (offline denial) | FR-018, FR-022; SEC-006, SEC-007; A11Y-007, A11Y-008; AC-018, AC-023, AC-026, AC-035 | Existing M6 |
| SCR-KIOSK-003 | QR, RFID, and guest credential entry | ACT-04, ACT-05, guest | Present a QR, RFID, or guest credential. Entry: SCR-KIOSK-001 | Reader instruction in text, guest scope statement (one compartment), host notified state | Scan QR, tap RFID, present guest pass | LDG, ERR, DEN, EXP | FR-019, FR-020, FR-023; SEC-006 to SEC-008; A11Y-007, A11Y-008; AC-018, AC-023 | Existing M7 |
| SCR-KIOSK-004 | Rental locker choice and payment | ACT-04 | Rent one locker at walk-up. Entry: SCR-KIOSK-001 rental choice | Size and duration choices, compartment identity, price and term before payment confirmation | Choose locker, pay, receive credential | LDG, ERR, DEN (no matching compartment), PART (pending payment), OFF | FR-012 to FR-016, FR-049 to FR-054; A11Y-004, A11Y-006, A11Y-008; AC-003, AC-006 | Existing M4 |
| SCR-KIOSK-005 | Parcel deposit at kiosk | ACT-05 | Deposit one parcel at the bank. Entry: SCR-KIOSK-002 or SCR-KIOSK-003 courier entry | Assignment result, compartment identity, door instruction in text | Confirm placement, report fault | LDG, ERR, OFF, PART; ladder states follow SCR-OPS-004 wording | FR-025, FR-026; SAF-001, SAF-004; A11Y-007, A11Y-008; AC-002, AC-011, AC-031 | Existing M8 deposit pattern |
| SCR-KIOSK-006 | Parcel pickup at kiosk | ACT-04, guest | Pick up one parcel at the bank. Entry: SCR-KIOSK-002 or SCR-KIOSK-003 | Compartment identity, door-open instruction after grant, ladder progress in text | Remove parcel, close door, report fault, open support path | LDG, ERR, DEN, EXP, OFF (offline denial), PART | FR-018, FR-019, FR-027; SEC-009; SAF-001, SAF-002, SAF-004; A11Y-007, A11Y-008; AC-002, AC-018, AC-026, AC-031 | Existing M9 entry pattern; ladder wording follows SCR-REC-007 |
| SCR-KIOSK-007 | IT asset checkout | ACT-04 (employee) | Borrow one charged asset. Entry: badge and PIN at SCR-KIOSK-002 | Authorization result, battery outcome in text, offered device identity, wait statement where no charging compartment remains | Accept offered device, wait, cancel | LDG, ERR, DEN, OFF (fail-closed denial), PART | FR-031 to FR-034; SEC-009; A11Y-007, A11Y-008; AC-004, AC-026 | New frame in Phase 05 mockups; M6 covers PIN entry |
| SCR-KIOSK-008 | IT asset check-in and condition | ACT-04 (employee) | Return one asset and record condition. Entry: kiosk check-in choice | Compartment instruction, condition result in text, loan closure state | Place device, close door, confirm return, report fault | LDG, ERR, DEN (condition fault holds the loan), OFF, PART | FR-032, FR-033; SAF-002; A11Y-007, A11Y-008; AC-004, AC-031 | New frame in Phase 05 mockups |
| SCR-KIOSK-009 | Evidence deposit and access at kiosk | ACT-07 | Deposit or access one evidence item under clearance. Entry: SCR-KIOSK-003 custodian credential | Clearance result in text, compartment identity, custody event state after hardware confirmation | Confirm placement, report tamper or condition note | LDG, ERR, DEN (HTTP 403 with no custody content), OFF (fail-closed denial), PART | FR-014, FR-038, FR-039, FR-042; SEC-019; SAF-005; A11Y-007, A11Y-008; AC-022, AC-026, AC-031 | New frame in Phase 05 mockups; M12 holds the office trail view |
| SCR-KIOSK-010 | Rental access during term | ACT-04 | Open the rented compartment during the term. Entry: SCR-KIOSK-002 or SCR-KIOSK-003 | Compartment identity, access result, term state | Open compartment, close door, report fault | LDG, ERR, DEN, EXP (expired rental), OFF | FR-015 to FR-019; SAF-001; A11Y-007, A11Y-008; AC-003, AC-018, AC-031 | Existing M6, M7 |
| SCR-KIOSK-011 | Timeout, privacy clear, and offline denial | ACT-04, ACT-05, ACT-07, guest | Close the session with no credential value on screen. Entry: inactivity timer on any kiosk task | Countdown warning, More time action, privacy clear statement, offline denial statement | Extend time, end session, start over | EXP (session timeout), OFF, DEN | SEC-009; PRI-008; A11Y-008; AC-026, AC-035 | New frame in Phase 05 mockups (state overlay on M4, M6, M7 patterns) |

Writers state the kiosk accessibility floor for every SCR-KIOSK row. Targets measure at least 48 by 48dp in the high-contrast theme, following Material 3 touch target guidance retrieved on 2026-12-15. The tactile keypad mirrors every PIN action. Audio prompts mirror screen text, speak zero PIN digits, and stop at the privacy clear. The high-contrast toggle sits on SCR-KIOSK-001 and on every task screen header and resets at the privacy clear (A11Y-006, A11Y-008, AC-035). Device audio provision stays Unknown per device profile.

## 7. CLI screens (SCR-CLI)

Writers treat each CLI command set as one screen for inventory purposes. Output states outcomes in plain text lines for screen reader and log capture, keeps progress and errors off standard output, and maps API problems through the stable problem type (A11Y-010, AC-014, AC-019, AC-027).

| Screen ID | Screen name | Role | Task and entry point | Data shown | Actions | States | Linked requirements | Existing frame |
|---|---|---|---|---|---|---|---|---|
| SCR-CLI-001 | CLI sign-in and session status | ACT-01, ACT-10, ACT-06 | Sign in through the device grant. Entry: terminal | Session identity, token store state with no token value | Sign in, sign out, show status | ERR (exit 3 with zero plaintext fallback), DEN | SEC-001 to SEC-005; A11Y-010; AC-019 | Existing C1 |
| SCR-CLI-002 | Tenant provisioning commands | ACT-01 | Repeat or verify tenant provisioning, or repair a partial setup. Entry: SCR-CLI-001 session | Step list with completed and failed steps, tenant identity | Run step, rerun failed step, show state | ERR, PART (failed step listed for rerun), DEN | FR-001 to FR-005; SEC-025; A11Y-010; AC-019, AC-027 | Existing C1 |
| SCR-CLI-003 | Facility and controller provisioning commands | ACT-10, ACT-01 | Register hierarchy and controllers, run provisioning tests. Entry: SCR-CLI-001 session | Registration result per node, test command issue, hardware confirmation result | Register, test, show device state | ERR, PART, OFF (device pending) | FR-008 to FR-011; DEV family; SEC-020; A11Y-010; AC-016 | Existing C1 |
| SCR-CLI-004 | Read-back verification and export commands | ACT-01, ACT-11 | Verify state and export audit or custody records. Entry: SCR-CLI-001 session | Record identity, export path and format, zero credential values in output | Show record, export, verify hash or signature field where the record carries one | ERR, DEN, EXP | FR-040, FR-042; SEC-025, SEC-026; A11Y-010; AC-027, AC-030 | Existing C1 |

## 8. Later screens (inventory only)

Writers list later screens with owners and requirement labels. Writers assign no entry point, state set, or frame to a later screen in Phase 05.

| Later screen | Surface | Role | Linked requirements | Note |
|---|---|---|---|---|
| Pricing plan designer and comparison | Office web | ACT-01, ACT-09 | FR-085 to FR-090 | M10 draws plan display. Plan editing waits for the pricing scope decision |
| Revenue and usage reports | Office web | ACT-09, ACT-02 | FR-060, FR-085 to FR-090 | SCR-OFF-020 covers invoice review in v1 |
| Notification template administration | Office web | ACT-01, ACT-02 | FR-067 to FR-072 | Writers state notice content per journey. Template editing waits for a template owner decision |
| Preventive maintenance schedule | Office web | ACT-03, ACT-08 | FR-066 | M11 draws work orders. Scheduling depth waits for the maintenance scope decision |
| Parts inventory management | Office web | ACT-03, ACT-08 | FR-064 | SCR-OPS-007 records parts use in v1 |
| Integrator and API developer portal | API surface (SURF-06) | ASTAKE-INT-01 (Assumption) | IFR family; SEC-005, SEC-024 | The integrator holds no human session in v1. Contract and webhook behaviour carry AC-014 and AC-017 with no screen |
| Tenant offboarding and data export | Office web, CLI | ACT-01, ACT-02, ACT-11 | PRI-002 to PRI-004 | SCR-OFF-019 covers audit export in v1. Offboarding sequence waits for the retention schedule |
| Localization and language administration | Office web | ACT-01, ACT-02 | A11Y-010 | Writers state plain language rules per screen in v1. Administration screens wait for the localization scope decision |

## 9. Cross-screen rules

Writers apply six rules to every priority screen in Section 3 to Section 7.

1. Writers state every status in text. No screen relies on colour alone for occupancy, alert, expiry, or denial state (A11Y-004, AC-034).
2. Writers preserve focus, sort, filter values, and open dialog state across realtime updates on grid screens. A disconnect states the disconnect time and stops value patching until reconnection (A11Y-003, AC-034).
3. Writers place every field error beside the affected input and link the error to the input label. Writers name the target record in every action label (A11Y-004, AC-034).
4. Writers state price, compartment identity, and expiry in text on every payment, credential, and notice screen, visible at 200 percent font scaling with zero truncation (A11Y-006, AC-035).
5. Writers render no credential value before the wallet gate on recipient screens and speak no PIN digits on kiosk audio (A11Y-007, AC-035).
6. Writers treat a screen as a view of the durable platform record. A screen-local copy completes no journey step in UJ-01 to UJ-05.

Writers record four open items that touch this inventory. The native application form stays Proposed pending DEC-P00-01, so OPS and REC screens state responsive web and PWA behaviour and treat M5 and A-frame mobile patterns as Proposed patterns. The governing WCAG version stays Contradictory per C-71, so writers test screens to the WCAG 2.2 AA candidate with no compliance claim and carry OD-07 as an open defect (A11Y-001, AC-037). The ACT-08 on-site surface form stays Unknown, so SCR-OPS-007 and SCR-OPS-008 state duties with the form open. Offline presentation rules stay Unknown with the fail-closed Proposed default in SCR-OPS-006 and SCR-KIOSK-011 (SEC-009, AC-026).

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark the inventory Proposed and claim screen validation for zero rows.

## Appendix: rebuilt frame files (design pack, 36 frames)

| Frame file | Inventory IDs covered | Surface / system |
|---|---|---|
| 00-cover.png | Pack index (no SCR id) | Board |
| 01-design-system.png | SCR-DS board (all families) | Material 3 tokens, roles, components, and states |
| 02-web-dashboard.png | SCR-OFF-001 to SCR-OFF-003 area (dashboard, KPI cards, exception queue) | Office web, Material 3 adaptive |
| 03-web-lockers-assignment.png | SCR-OFF locker and assignment screens | Office web, Material 3 adaptive |
| 04-operator-deposit.png | SCR-OPS-004 deposit confirmation | Operator, Material 3 phone |
| 05-operator-offline-sync.png | SCR-OPS-006 offline queue | Operator, Material 3 phone |
| 06-recipient-pickup.png | SCR-REC-007 pickup and expired credential | Recipient, Material 3 phone |
| 07-kiosk-self-service.png | SCR-KIOSK-001..004 flow area | Kiosk, Material 3 large-screen |
| 08-rental-pricing.png | SCR-REC rental pricing screens | Recipient, Material 3 phone |
| 09-evidence-chain.png | SCR-OFF evidence screens | Office web, Material 3 adaptive |
| 10-system-design.png | Board (SYS traces) | Board |
| 11-journeys.png | Board (UJ traces) | Board |
| 12-tenants-onboarding.png | SCR-OFF-023 (new) | Office web, Material 3 adaptive |
| 13-facilities-devices.png | SCR-OFF-024 (new) | Office web, Material 3 adaptive |
| 14-credentials-revocation.png | SCR-OFF-025 (new) | Office web, Material 3 adaptive |
| 15-billing-invoices.png | SCR-OFF-026 (new) | Office web, Material 3 adaptive |
| 16-maintenance-workorders.png | SCR-OFF-027 (new) | Office web, Material 3 adaptive |
| 17-identity-users.png | SCR-OFF-028 (new) | Office web, Material 3 adaptive |
| 18-integrations-webhooks.png | SCR-OFF-029 (new) | Office web, Material 3 adaptive |
| 19-notifications.png | SCR-OPS-010 (new) | Operator/recipient, Material 3 phone |
| 20-deposit-jammed.png | SCR-OPS-011 (new) | Operator, Material 3 phone |
| 21-pickup-door-failed.png | SCR-REC-012 (new) | Recipient, Material 3 phone |
| 22-kiosk-pin-lockout.png | SCR-KIOSK-012 (new) | Kiosk, Material 3 large-screen |
| 23-state-gallery-web.png | SCR-OFF-030 (new) | Office web, Material 3 adaptive |
| 24-office-signin-mfa.png | SCR-OFF-001 sign-in and MFA | Office web, Material 3 adaptive |
| 25-kiosk-attract-access.png | SCR-KIOSK-001 attract and accessibility | Kiosk, Material 3 large-screen |
| 26-kiosk-credential-methods.png | SCR-KIOSK-003 QR, RFID, guest, biometric methods | Kiosk, Material 3 large-screen |
| 27-kiosk-parcel-flows.png | SCR-KIOSK-005 deposit and SCR-KIOSK-006 pickup | Kiosk, Material 3 large-screen |
| 28-kiosk-asset-flows.png | SCR-KIOSK-007 checkout and SCR-KIOSK-008 check-in | Kiosk, Material 3 large-screen |
| 29-kiosk-evidence-keys.png | SCR-KIOSK-009 evidence and provisional key pages | Kiosk, Material 3 large-screen |
| 30-kiosk-attendant-recovery.png | SCR-KIOSK-011 attendant, timeout, offline, fault overlays | Kiosk, Material 3 large-screen |
| 31-office-parcels-assets-keys.png | SCR-OFF-013 parcel, asset, key variants and SCR-OFF-014 | Office web, Material 3 adaptive |
| 32-office-tenant-config.png | SCR-OFF-004 tenant configuration | Office web, Material 3 adaptive |
| 33-office-notifications-pricing.png | Notification template pages and pricing plan pages | Office web, Material 3 adaptive |
| 34-office-rental-revenue.png | SCR-OFF-009, SCR-OFF-020 subscription and revenue pages | Office web, Material 3 adaptive |
| 35-office-reports-admin.png | Later revenue, localization, and offboarding screens | Office web, Material 3 adaptive |

Promoted appendix screens (Phase 15 integration, frame-existence promotion; A8 owns, A4 reviews):

| Screen ID | Screen | Role | Task and entry | States | Frame file | Traces |
|---|---|---|---|---|---|---|

| SCR-OFF-023 | Tenants onboarding wizard (frame 12) | Tenant admin, platform admin | Enter tenant, facilities, devices, review | Loading, validation error, success | 12-tenants-onboarding.png | PROC-01..03 |
| SCR-OFF-024 | Facilities and device registry (frame 13) | Site manager, integrator | Inspect hierarchy and device health | Empty tree, offline device stale state | 13-facilities-devices.png | SM-DEVICE |
| SCR-OFF-025 | Credentials and revocation (frame 14) | Tenant admin, security | Issue and revoke credentials | Revoked confirm, expired state | 14-credentials-revocation.png | FR-024, KPI-06 |
| SCR-OFF-026 | Billing invoices (frame 15) | Finance manager | Review invoice and breakdown | Issued, paid, credit note states | 15-billing-invoices.png | MOD-10, MOD-15 |
| SCR-OFF-027 | Maintenance work orders (frame 16) | Site manager, technician | Dispatch and execute work orders | Scheduled, in-progress, awaiting parts | 16-maintenance-workorders.png | SM-MAINT |
| SCR-OFF-028 | Identity, users, and roles (frame 17) | Tenant admin | Manage users, roles, MFA state | Pending MFA, read-only scope | 17-identity-users.png | SEC rows |
| SCR-OFF-029 | Integrations and webhooks (frame 18) | Integrator, tenant admin | Register endpoints, inspect delivery log | Failing endpoint, retry states | 18-integrations-webhooks.png | C-40 split |
| SCR-OPS-010 | Notifications centre (frame 19) | Operator, recipient | Read and act on notices | Unread, action-required states | 19-notifications.png | MOD-12 |
| SCR-OPS-011 | Deposit jammed-door variant (frame 20) | Courier | Recover a halted deposit safely | Jammed, unconfirmed custody | 20-deposit-jammed.png | EX-03, SM-DOOR |
| SCR-REC-012 | Pickup door-failed variant (frame 21) | Recipient | Recover a failed pickup | Door failed, credential still valid | 21-pickup-door-failed.png | EX-03, EX-06 |
| SCR-KIOSK-012 | Kiosk PIN lockout (frame 22) | Walk-up customer | Authenticate under lockout rule | Wrong PIN, locked, wipe on timeout | 22-kiosk-pin-lockout.png | BR-15, SM-CRED |
| SCR-OFF-030 | State gallery web (frame 23) | Designer, engineer | Ship loading/empty/error/offline/denied/expired specimens | Six state specimens | 23-state-gallery-web.png | A11Y rows |
