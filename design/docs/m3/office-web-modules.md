---
id: DS-M3-OFF-MODULES
title: Material 3 Office Web Module Functionality
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A0-documentation-architect
  - A3-product-business-analyst
  - A4-requirements-engineer
source_baseline:
  repository_commit: "93cfea0"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - WCAG 2.2
  - ISO 9241-210:2019
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Material 3 Office Web Module Functionality

Owner: A8-frontend-accessibility-architect. Status: Proposed. This document exhausts office web design by LockSys module. It decomposes every canonical office screen into pages, panes, dialogs, sheets, and state variants, then maps each module function to the pages that carry it. Canonical screen IDs stay unchanged from [screen-inventory.md](../screen-inventory.md). Local codes such as OFF-013.P2 name a page variant inside a canonical screen and mint no new SCR ID. Where a module has no canonical office screen, this document names the parent facet and marks the page package as promotion pending for A8.

Sources: [SRS](../../../docs/05-projects/locksys/01-requirements/srs.md) Sections 6 and 7, the 15 [module files](../../../docs/05-projects/locksys/modules/tenants.md), [office application specification](../../../docs/11-application-engineering/office-web-application-specification.md), [page API permission matrix](../../../docs/11-application-engineering/page-api-permission-matrix.md), [component inventory](../component-inventory.md), and [end-to-end office design](../../../docs/05-projects/locksys/11-end-to-end-system-design/03-web-office-design.md). Writers claim no approval, implementation, or test evidence.

## 1. Office shell and universal page rules

The office shell stays constant after sign-in. The left navigation rail carries facets in fixed order: Dashboard, Facilities and lockers, Rentals and assignments, Parcels oversight, Billing and plans, Maintenance, Evidence, Identity and access, Settings. The top app bar carries tenant and site context, actor identity, session state, and support entry. The main pane carries the task. A detail pane, side sheet, or dialog carries record detail and confirmation without replacing the list context.

| Breakpoint | Navigation | Pane rule | Office task rule |
|---|---|---|---|
| Compact under 600dp | Navigation bar or modal expanded rail | One pane | Stack panels, keep facet name and tenant context visible, scroll tables |
| Medium 600 to 839dp | Navigation rail or navigation bar | One pane recommended | Support review and assigned work order review, full width filters |
| Expanded 840 to 1199dp | Collapsed or modal expanded rail | One or two panes | Map above detail card, two column cards, fitted table columns |
| Large 1200 to 1599dp | Collapsed or expanded rail | Two panes recommended | Map beside detail, summary cards, fitted rows at 1440px |
| Extra-large 1600dp and above | Expanded rail | One to three panes | List, detail, and audit trail may sit together |

Universal office page archetypes:

| Archetype | Pages inside a canonical screen | Required behaviour |
|---|---|---|
| List | Filter chips, search field, sort controls, cursor paging, row actions, bulk bar where safe | Server paging with cursor and limit capped at 500, active sort stated in text, focus preserved across realtime patches |
| Detail | Header summary, tabs or sections, evidence timeline, related records | Platform record and device evidence stay in separate columns with separate timestamps |
| Create and edit | Form card or side sheet, inline validation, save per section where partial save matters | ETag on writes, idempotency key on creates, entered values retained after error |
| Dialog | Confirmation, override, export, revoke, assign, session expired | Focus trap, Escape close, focus return, target record and consequence named |
| Wizard | Step list, one form card per step, review step, success state | Back preserves entered values, failed step reruns without losing completed steps |
| Dashboard widget | Summary card, chart with text summary, drill through link | Chart values also available as table, alerts announced in polite live region |
| Map and detail | Locker map, filter chips, detail card, accessible table equivalent | Status always in text, out of service label repeated in map card and table |
| Timeline and audit | Append only event list, actor, time, correlation identity, hash or signature field where present | No edit or delete action, correction writes a compensating event |
| Calendar and schedule | Week or day grid, conflict chips, assign and reschedule actions | Conflict stated in text beside the control, reminder state visible |
| Report | Metric cards, table, export dialog, print view | Print view hides navigation and actions, keeps totals and identifiers in text |

Universal interaction rules:

- Hide means the actor lacks a grant. Disable means the actor has the area but a record or connectivity state blocks the action, with the reason beside the control. Deny means direct entry or clearance failure returns a problem with zero protected content. The API enforces every decision.
- List mutations send `If-Match` with the current ETag and `Idempotency-Key` on creates and on payment, rental, parcel, credential, and door command actions. A stale ETag returns conflict handling. A reused key with a different body returns idempotency conflict handling.
- Every list states loading, empty, error, stale, denied, expired, and partial states where the screen uses them. Offline office work stays Unknown with a Proposed read only banner. Writers grant zero offline write authority on office web.
- Every physical statement uses the evidence ladder: assignment recorded, command submitted, device acknowledged, door observed, occupancy reported, deposit or pickup or custody recorded only after the joined evidence matches.

## 2. Module coverage index

| Module | FR range | Canonical office screens | Kiosk counterpart | Rendered office frames |
|---|---|---|---|---|
| MOD-01 Tenants | FR-001 to FR-007 | SCR-OFF-002, SCR-OFF-003, SCR-OFF-004, SCR-OFF-023 | Branding, language, bank identity on SCR-KIOSK-001 | Frames 12 and 32 patterns |
| MOD-02 Facilities | FR-008 to FR-011 | SCR-OFF-006, SCR-OFF-007, SCR-OFF-008, SCR-OFF-010, SCR-OFF-011, SCR-OFF-024 | Bank identity and available lockers on SCR-KIOSK-001 and SCR-KIOSK-004 | Frames 02, 03, 13 patterns |
| MOD-03 Assignment Engine | FR-012 to FR-017 | SCR-OFF-011, SCR-OFF-013, SCR-OFF-022, SCR-OFF-012 | Assignment result on SCR-KIOSK-004, SCR-KIOSK-005, SCR-KIOSK-007, SCR-KIOSK-009, provisional key pages | Frame 03 pattern |
| MOD-04 Access and Credentials | FR-018 to FR-024 | SCR-OFF-018, SCR-OFF-025, SCR-OFF-021 | SCR-KIOSK-002, SCR-KIOSK-003, SCR-KIOSK-012 | Frame 14 |
| MOD-05 Parcels | FR-025 to FR-030 | SCR-OFF-013 parcel records, SCR-OFF-012, SCR-OFF-021 | SCR-KIOSK-005, SCR-KIOSK-006 | Frame 31 pattern |
| MOD-06 IT Assets | FR-031 to FR-036 | SCR-OFF-014, SCR-OFF-013 asset records, SCR-OFF-017 preventive link | SCR-KIOSK-007, SCR-KIOSK-008 | Frame 31 pattern |
| MOD-07 Evidence | FR-037 to FR-042 | SCR-OFF-015, SCR-OFF-016, SCR-OFF-019, SCR-OFF-013 evidence records | SCR-KIOSK-009 | Frame 09 |
| MOD-08 Keys | FR-043 to FR-048 | SCR-OFF-013 key records, promotion pending key pages | Provisional key checkout and return pages | Frame 31 pattern |
| MOD-09 Rentals and Subscriptions | FR-049 to FR-054 | SCR-OFF-009, SCR-OFF-020 usage, SCR-OFF-022, SCR-OFF-013 rental records | SCR-KIOSK-004, SCR-KIOSK-010 | Frames 15 and 34 patterns |
| MOD-10 Billing and Payments | FR-055 to FR-060 | SCR-OFF-009, SCR-OFF-020, SCR-OFF-026 | Rental payment step inside SCR-KIOSK-004 | Frame 15 |
| MOD-11 Maintenance | FR-061 to FR-066 | SCR-OFF-017, SCR-OFF-027, SCR-OFF-012, SCR-OFF-011 | Fault banner SCR-KIOSK-011 and attendant recovery | Frame 16 |
| MOD-12 Notifications | FR-067 to FR-072 | Promotion pending template and delivery pages, plus SCR-OFF-010 alert widget | Receiptless contact and host notice states | Frame 33 pattern, phone frame 19 pattern |
| MOD-13 Identity and Users | FR-073 to FR-078 | SCR-OFF-001, SCR-OFF-005, SCR-OFF-028 | Staff and attendant authentication only | Frames 17 and 24 |
| MOD-14 Integrations | FR-079 to FR-084 | SCR-OFF-029 | Device gateway status in attendant and fault overlays only | Frame 18 |
| MOD-15 Pricing and Plans | FR-085 to FR-090 | SCR-OFF-020, SCR-OFF-026, SCR-OFF-009, later pricing screens | Published price and duration only inside SCR-KIOSK-004 | Frames 15, 33, 34, and 35 patterns |

## 3. MOD-01 Tenants, FR-001 to FR-007

Purpose: Platform Admin creates and operates the tenant workspace. Tenant Admin shapes branding, flags, and SLA values inside the bound tenant. Actors: ACT-01, ACT-02, ACT-11 for audit reads.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-001 | Create tenant | SCR-OFF-002 list and selector, SCR-OFF-003 form, SCR-OFF-023 wizard step 1 | Slug must be URL safe and unique, organization and plan required, default admin provisioned, welcome notice sent, RLS applied, audit event written. Duplicate slug returns the conflicting record identity. | LDG, EMP, ERR, DEN, STL; TH-FR-001 |
| FR-002 | White label branding | SCR-OFF-004 tenant configuration, branding tab | Logo upload, color scheme, custom domain and SSL state, branded notice preview. Preview shows office, kiosk attract, and notice surfaces before save. | LDG button, ERR field, DEN, PART prior value holds; TH-FR-002 |
| FR-003 | Feature flags | SCR-OFF-004 flags tab | Toggle per setting, save per setting, revert. Disabled feature returns 403 at API, flag change audited, cache refresh stated. | LDG, ERR, DEN, PART; TH-FR-003 |
| FR-004 | SLA parameters | SCR-OFF-004 SLA tab | Uptime target, response target, escalation rules. Values saved per section with review text. Numeric targets stay Proposed until measured. | LDG, ERR, PART; TH-FR-004 |
| FR-005 | Suspend and reactivate | SCR-OFF-002 row actions, SCR-OFF-023 review | Suspend action confirms data preservation. API access blocks inside 1 minute. Reactivate restores login. Audit records actor and tenant segment. | LDG, ERR, DEN, PART; TH-FR-005 |
| FR-006 | Export tenant data | SCR-OFF-004 export page, SCR-OFF-019 pattern | Choose JSON or CSV, request export, show job state, link expiry after 7 days, completion inside 24 hours. Export writes audit log. | LDG job, ERR, EXP link expired, PART; TH-FR-006 |
| FR-007 | Delete tenant and anonymize | SCR-OFF-004 danger zone | Confirmation names scope and consequence, anonymization job state, financial records retained anonymized, deletion log visible to auditor. | LDG, ERR, DEN, PART; TH-FR-007 |

Page decomposition: OFF-002.P1 tenant list and selector, OFF-002.P2 tenant detail header, OFF-003.P1 create form, OFF-004.P1 branding tab, OFF-004.P2 feature flags tab, OFF-004.P3 SLA tab, OFF-004.P4 export job dialog, OFF-004.P5 suspend and delete confirmations, OFF-023.P1 to OFF-023.P4 onboarding wizard steps. Kiosk handoff: tenant brand, language, bank identity, and terms render on SCR-KIOSK-001 from MOD-01 configuration. Open decisions: trial expiry and Archived state sit outside FR-001 to FR-007.

## 4. MOD-02 Facilities, FR-008 to FR-011

Purpose: Tenant Admin and Site Manager build and operate the locker estate. Actors: ACT-02, ACT-03, ACT-10 under recorded grant, ACT-01 platform scope.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-008 | Facility hierarchy | SCR-OFF-006 builder, SCR-OFF-024 registry, SCR-OFF-011 map | Site, Zone, LockerBank, LockerUnit CRUD with parent links, geolocation on site, locker size records, terminal and block links, hardware and board addresses, position and dimensions. | LDG, EMP, ERR, DEN; TH-FR-008 |
| FR-009 | Realtime dashboard | SCR-OFF-010 dashboard, SCR-OFF-030 state gallery | Occupancy per zone, device health, active alerts, 30 second refresh, load inside 2 seconds for 1,000 lockers. Patch preserves focus, sort, filters, and open dialog. Chart has table equivalent. | LDG, EMP, ERR, STL, OFF, DEN; TH-FR-009 |
| FR-010 | MQTT telemetry | SCR-OFF-008 registry, SCR-OFF-007 acceptance, SCR-OFF-011 detail | Schema validation, tenant scoped storage, threshold breach alerts, query inside 5 minutes at 10,000 devices. Device values show publish time and stale flag. | LDG, EMP, ERR, OFF pending, STL; TH-FR-010 |
| FR-011 | ADA compliance | SCR-OFF-006 count card, SCR-OFF-007 acceptance, SCR-OFF-024 registry | Zone reach, force, and touchless parameters, compliant locker count, compliance report, non-compliance alert. Numeric commissioning values stay Unknown per unit. | LDG, ERR, PART, DEN; TH-FR-011 |

Page decomposition: OFF-006.P1 hierarchy tree, OFF-006.P2 node detail form, OFF-006.P3 locker size manager, OFF-007.P1 acceptance checklist, OFF-007.P2 provisioning test result panel, OFF-008.P1 controller list, OFF-008.P2 controller detail and health timeline, OFF-010.P1 KPI cards, OFF-010.P2 alert widget, OFF-011.P1 locker map, OFF-011.P2 compartment detail, OFF-011.P3 accessible table equivalent. Kiosk handoff: bound bank identity, available compartments, accessible locker choice, and device unavailable text render on kiosk pages. Open decisions: story links for FR-008 and FR-010 and dashboard owner split stay recorded in the module file.

## 5. MOD-03 Assignment Engine, FR-012 to FR-017

Purpose: The engine returns one compartment for a parcel, asset, evidence item, key, subscription, or day use request under stated constraints. Office screens explain, override, and audit the result. Actors: ACT-02, ACT-03, ACT-06, ACT-07 read scopes.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-012 | Size based assignment | SCR-OFF-013 assignment oversight, SCR-OFF-011 candidates | Locker size at or above request size, closest zone preference, answer inside 500 ms, audit event. Candidate list shows selected, rejected, and excluded reasons. | LDG, EMP no candidate, ERR, DEN, STL; TH-FR-012 |
| FR-013 | Charging aware assignment | SCR-OFF-014 asset oversight, SCR-OFF-011 candidates | Battery at 80 percent or higher, maintenance lockers excluded, charging capable locker required. Battery value shows source and time. | LDG, ERR, DEN, PART; TH-FR-013 |
| FR-014 | Security level assignment | SCR-OFF-013 evidence records, SCR-OFF-015 evidence register | Security level match, access control enforced, custody log entry planned. Clearance failure shows denial with zero custody content. | LDG, ERR, DEN, EXP; TH-FR-014 |
| FR-015 | Subscription reservation | SCR-OFF-022 rental oversight, SCR-OFF-013 reservation records | Reserve for subscription period, renewal handling, conflict excluded before confirmation. | LDG, ERR, PART; TH-FR-015 |
| FR-016 | Day use assignment | SCR-OFF-013 day use records, SCR-OFF-022 settlement line | Time limited assignment, expiry auto release, usage tracking. Expiry time shown in text. | LDG, ERR, EXP, PART; TH-FR-016 |
| FR-017 | Manual override | SCR-OFF-022 override dialog, SCR-OFF-013 audit pair | Release original, create replacement with reason, log both, notify affected users. Dialog names both compartments, holder notice state, and settlement line. | LDG, ERR, DEN, PART pair outcome; TH-FR-017 |

Page decomposition: OFF-013.P1 assignment list by lifecycle, OFF-013.P2 assignment detail with candidate explanation, OFF-011.P3 candidate panel, OFF-022.P1 original and replacement pair, OFF-022.P2 override reason dialog, OFF-022.P3 holder notice state. Kiosk handoff: kiosk shows only the assigned compartment and the next physical instruction. Attendant override uses a staff credential and records reason plus door state before and after. Open decisions: modes past the six FR modes, policy optimisation, charging check object, and override limits stay outside the FR set.

## 6. MOD-04 Access and Credentials, FR-018 to FR-024

Purpose: Office staff issue, revoke, replace, and investigate credentials. Holders present credentials at kiosk, operator, and recipient surfaces. Actors: ACT-02, ACT-03, ACT-12, ACT-04, ACT-05, ACT-07, ACT-08 staff presentation.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-018 | PIN validation | SCR-OFF-018 credential register, SCR-KIOSK-002 presentation | Office shows credential type, subject, scope, expiry, status, and failure count with zero PIN value. Kiosk validates inside 200 ms target and logs the event. | LDG, ERR, DEN, EXP locked, OFF denial; TH-FR-018 |
| FR-019 | QR validation | SCR-OFF-018, SCR-KIOSK-003 | JWT bearing code validated inside 200 ms target, event logged. Office issue flow states expiry and compartment scope. | LDG, ERR, DEN, EXP; TH-FR-019 |
| FR-020 | RFID validation | SCR-OFF-018, SCR-KIOSK-003 | Tag validated inside 200 ms target, event logged. Office shows tag reference without secret payload. | LDG, ERR, DEN, EXP; TH-FR-020 |
| FR-021 | Biometric validation | SCR-OFF-018 enrolment status, SCR-KIOSK-003 where reader equipped | Validation inside 500 ms target, event logged. Template storage stays Unknown. Kiosk offers PIN, QR, or RFID after biometric failure where equipped. | LDG, ERR, DEN, OFF; TH-FR-021 |
| FR-022 | Brute force protection | SCR-OFF-018 lockout column, SCR-OFF-021 support case, SCR-KIOSK-012 | 5 failures lock for 30 minutes, 10 failures revoke, alerts sent, success resets counter. Kiosk shows attempts remaining from platform response and zero typed digits. | ERR, EXP locked, DEN revoked; TH-FR-022 |
| FR-023 | Guest access | SCR-OFF-018 guest pass pages, SCR-KIOSK-003 guest presentation | Temporary credential with window, one compartment scope, host notification, access logging. Kiosk accepts and issues no guest pass. | LDG, ERR, DEN, EXP; TH-FR-023 |
| FR-024 | Instant revocation | SCR-OFF-018 revoke dialog, SCR-OFF-025 frame | Confirmation names holder, scope, and consequence. Credential and active sessions end at once, revocation logged, reactivation blocked. Replacement uses a new identity. | LDG, ERR, DEN, PART; TH-FR-024 |

Page decomposition: OFF-018.P1 credential list, OFF-018.P2 credential detail, OFF-018.P3 issue wizard by type, OFF-018.P4 guest pass form, OFF-018.P5 revoke confirmation, OFF-018.P6 replacement issue, OFF-018.P7 denial and lockout log, OFF-021.P2 lost credential case actions. Open decisions: credential type count past PIN, QR, RFID, and biometric, PIN reuse, factor count, and biometric template storage stay owner decisions.

## 7. MOD-05 Parcels, FR-025 to FR-030

Purpose: Office staff oversee pre-registration, deposit, pickup, overdue, return, and damage records. No dedicated canonical parcel screen exists, so parcel pages sit as variants under SCR-OFF-013 and promotion stays pending. Actors: ACT-03, ACT-12, ACT-02 read, ACT-05 courier handoff, ACT-04 recipient handoff.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-025 | Pre-registration | OFF-013.PAR1 parcel oversight list, OFF-013.PAR2 preregistration detail | Sender and recipient details, parcel size class, assignment code state, recipient notified state. Code value follows credential secrecy rules. | LDG, EMP, ERR, DEN, STL; TH-FR-025 |
| FR-026 | Courier deposit | OFF-013.PAR3 deposit transaction detail, SCR-OFF-012 linked exception | Scan or code entry result, assigned compartment, command and evidence ladder, recipient notified flag, hold start. Deposit recorded only after door closed plus occupied evidence. | LDG, ERR, PART, OFF queued on operator surface; TH-FR-026 |
| FR-027 | Customer pickup | OFF-013.PAR4 pickup transaction detail | Credential type, compartment, door and occupancy evidence, removal confirmation, survey state. Survey never blocks completion evidence. | LDG, ERR, DEN, EXP, PART; TH-FR-027 |
| FR-028 | Overdue parcels | OFF-013.PAR5 overdue queue, SCR-OFF-012 exceptions | Hold expiry in text, notice thresholds, escalation level, auto return state. Hold timing conflict stays visible as warning, never as a hard coded screen value. | LDG, EMP, ERR, STL, PART; TH-FR-028 |
| FR-029 | Return to sender | OFF-013.PAR6 return initiation, SCR-OFF-013.PAR3 detail | Initiate return, courier notified state, return collection evidence, audit event. Kiosk denies pickup for a returned parcel. | LDG, ERR, DEN, PART; TH-FR-029 |
| FR-030 | Damage claims | SCR-OFF-021 support cases, OFF-013.PAR7 claim detail | Claim record, evidence attachments, investigation steps, resolution state. Holder identity check precedes credential action. | LDG, EMP, ERR, DEN, PART; TH-FR-030 |

Page decomposition: OFF-013.PAR1 parcel list, OFF-013.PAR2 preregistration detail, OFF-013.PAR3 deposit transaction detail, OFF-013.PAR4 pickup transaction detail, OFF-013.PAR5 overdue queue, OFF-013.PAR6 return initiation dialog, OFF-013.PAR7 damage claim investigation. Kiosk handoff: SCR-KIOSK-005 deposit and SCR-KIOSK-006 pickup carry the physical steps. Open decisions: 72 hour hold against 7 day auto return, cold chain, click and collect, intake photo, and immutable parcel custody sit outside FR-025 to FR-030.

## 8. MOD-06 IT Assets, FR-031 to FR-036

Purpose: IT Admin registers assets and watches checkout, check-in, charging, preventive triggers, and external sync. Actors: ACT-06 primary, ACT-03 site scope, ACT-04 employee at kiosk.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-031 | Asset registration | SCR-OFF-014 asset register, OFF-014.P2 asset detail | Device type, serial number, ownership, status CRUD. Serial shown as record data. | LDG, EMP, ERR, DEN; TH-FR-031 |
| FR-032 | Checkout with charging check | SCR-OFF-014 loan list, SCR-KIOSK-007 | Authorization validated, battery at 80 percent or higher, charging locker assigned, checkout recorded, confirmation sent. | LDG, ERR, DEN, PART, OFF fail closed; TH-FR-032 |
| FR-033 | Check-in | SCR-OFF-014 loan detail, SCR-KIOSK-008 | Condition validated, status updated, locker released, check-in logged. Condition fault holds the loan. | LDG, ERR, DEN, PART; TH-FR-033 |
| FR-034 | Charging monitoring | SCR-OFF-014 charging board, SCR-OFF-010 device health widget | Battery level, charging state, failure alert, dashboard feed. Battery signal stays Unknown per model where the profile reports none. | LDG, ERR, STL, OFF, DEN; TH-FR-034 |
| FR-035 | Preventive maintenance | SCR-OFF-014 maintenance link, SCR-OFF-017 work orders | Usage based schedule, alert, work order creation, asset lock during maintenance. | LDG, EMP, ERR, PART; TH-FR-035 |
| FR-036 | MDM and CMDB sync | SCR-OFF-014 sync panel, SCR-OFF-029 health pattern | Connector state, discovered assets, reconciliation differences, compliance report. Sync stays Could priority. | LDG, ERR, STL, DEN; TH-FR-036 |

Page decomposition: OFF-014.P1 asset register, OFF-014.P2 asset detail, OFF-014.P3 loan list, OFF-014.P4 checkout oversight, OFF-014.P5 charging board, OFF-014.P6 check-in verification, OFF-014.P7 sync status. Kiosk handoff: SCR-KIOSK-007 checkout and SCR-KIOSK-008 check-in. Frame 31 carries the office pattern. Open decisions: cross module ownership with maintenance for FR-035 and FR-066.

## 9. MOD-07 Evidence, FR-037 to FR-042

Purpose: Authorized officers register evidence and maintain an append only custody chain. Actors: ACT-07 primary, ACT-11 read and export, ACT-01 and ACT-02 only under evidence clearance grant.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-037 | Evidence registration | SCR-OFF-015 register | Case number and description required, chain starts at creation, retention class shown. | LDG, EMP, ERR, DEN no custody content; TH-FR-037 |
| FR-038 | Chain of custody | SCR-OFF-015 timeline, SCR-KIOSK-009 confirmation | Every access and transfer appends a signed event. Past events stay uneditable. Custody moves only after hardware evidence where a locker step applies. | LDG, ERR, DEN, PART confirmation pending; TH-FR-038 |
| FR-039 | Role based access | SCR-OFF-015 clearance gate, SCR-OFF-019 audit reads | Role and clearance checked, denial returns 403 with security alert and zero custody content, denial logged. | DEN, EXP; TH-FR-039 |
| FR-040 | Evidence export | SCR-OFF-016 export dialog | PDF, CSV, or JSON bundle with custody records and signatures, recipient and reason fields, export log written. | LDG, ERR, DEN, PART resume; TH-FR-040 |
| FR-041 | Retention | SCR-OFF-015 retention panel, SCR-OFF-016 release | Archive state, deletion workflow step, compliance report. Retention duration conflict stays visible. | LDG, ERR, DEN, PART; TH-FR-041 |
| FR-042 | Immutable audit trail | SCR-OFF-019 audit search, SCR-OFF-015 timeline | All events logged, zero modification, cryptographic integrity field where present, auditor export. Correction writes a compensating event. | LDG, EMP, ERR, DEN read only; TH-FR-042 |

Page decomposition: OFF-015.P1 evidence register list, OFF-015.P2 item detail, OFF-015.P3 custody timeline, OFF-015.P4 append access or transfer dialog, OFF-015.P5 clearance denial state, OFF-016.P1 export dialog, OFF-016.P2 release dialog, OFF-016.P3 export log, OFF-019.P3 evidence audit filter. Kiosk handoff: SCR-KIOSK-009 deposit or access under clearance, offline fail closed. Open decisions: 7 year retention against indefinite retention, legal hold ownership, hardware bindings, and CJIS applicability.

## 10. MOD-08 Keys, FR-043 to FR-048

Purpose: Facilities staff register physical keys, control checkout and return, enforce schedules, and track RFID location. No canonical office or kiosk screen exists today. Office pages sit under the custody oversight family and kiosk pages stay provisional until A8 promotes screen IDs. Actors: ACT-03 facility scope, ACT-02 tenant scope, ACT-08 technician tasks, employees as holders.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-043 | Key registration | OFF-013.KEY1 key register, OFF-013.KEY2 key detail | RFID tag association, key type, location, status CRUD. Location tracking starts at registration. | LDG, EMP, ERR, DEN; TH-FR-043 |
| FR-044 | Key checkout | OFF-013.KEY3 checkout record, provisional kiosk key pages | Authorization validated, key assigned, checkout recorded, hold starts. Holder and compartment or cell identity named. | LDG, ERR, DEN, PART; TH-FR-044 |
| FR-045 | Key return | OFF-013.KEY4 return record | Return validated, status updated, assignment released, return logged. | LDG, ERR, DEN, PART; TH-FR-045 |
| FR-046 | Access scheduling | OFF-013.KEY5 schedule windows, OFF-013.KEY6 override audit | Schedule rules per key group, out of schedule denial, emergency override with reason and audit entry. | LDG, ERR, DEN, EXP window; TH-FR-046 |
| FR-047 | Bulk checkout | OFF-013.KEY7 bulk checkout sheet | Multi key selection, one transaction, per key holds, bulk notices. Partial failure lists completed and failed keys. | LDG, EMP, ERR, PART; TH-FR-047 |
| FR-048 | Location tracking | OFF-013.KEY8 location map and history | RFID detection, reader and timestamp, dashboard feed, history list. Reader value Unknown per site profile. | LDG, EMP, ERR, STL; TH-FR-048 |

Page decomposition: OFF-013.KEY1 key register, OFF-013.KEY2 key detail and location history, OFF-013.KEY3 single checkout, OFF-013.KEY4 return, OFF-013.KEY5 schedule windows, OFF-013.KEY6 emergency override dialog, OFF-013.KEY7 bulk checkout, OFF-013.KEY8 location dashboard. Kiosk handoff: provisional pages KIOSK-MOD08.P1 single checkout, P2 bulk checkout, P3 return, P4 schedule denial, P5 override request. Open decisions: security levels, dual officer rule, missing key escalation, and RFID latency sit outside FR-043 to FR-048.

## 11. MOD-09 Rentals and Subscriptions, FR-049 to FR-054

Purpose: Tenant subscription lifecycle plus rental oversight. The FR set describes tenant plans. Walk-up locker hire at kiosk follows the rental screens and hire packages and stays marked where the subscription subject conflicts. Actors: ACT-02, ACT-03, ACT-09, ACT-04 renter.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-049 | Subscription plans | SCR-OFF-009 plan and payment setup, SCR-OFF-020 plan summary | Plan CRUD, feature mapping, pricing configuration, status. Plan definition overlap with MOD-15 stays visible. | LDG, EMP, ERR, DEN; TH-FR-049 |
| FR-050 | Activate subscriptions | SCR-OFF-009 activation, SCR-KIOSK-004 payment step for hire | Plan selection, payment processing, feature enablement, confirmation inside 30 second activation budget. | LDG, ERR, PART activation pending; TH-FR-050 |
| FR-051 | Usage metrics | SCR-OFF-020 usage charges, SCR-OFF-010 dashboard widgets | Locker hours, API calls, storage usage, hourly aggregates, live counters. | LDG, EMP, ERR, STL; TH-FR-051 |
| FR-052 | Upgrade and downgrade | SCR-OFF-020 subscription page, OFF-020.P5 plan change dialog | Upgrade immediate with proration, downgrade at next billing cycle, feature adjustment stated before confirm. | LDG, ERR, PART effective date pending; TH-FR-052 |
| FR-053 | Cancellation | SCR-OFF-020 subscription page, OFF-020.P6 cancellation dialog | Cancellation request, confirmation, data retention note, reactivation path. | LDG, ERR, DEN, PART; TH-FR-053 |
| FR-054 | Renewals | SCR-OFF-020 renewal panel, SCR-OFF-009 payment setup | Auto renewal, reminders, failed renewal handling, grace period. Reminder timing values stay tenant policy where unstated. | LDG, ERR, EXP grace, PART; TH-FR-054 |

Page decomposition: OFF-009.P1 plan selection, OFF-009.P2 payment setup, OFF-020.P1 usage summary, OFF-020.P2 subscription detail, OFF-020.P3 upgrade or downgrade dialog, OFF-020.P4 cancellation dialog, OFF-020.P5 renewal and grace panel, OFF-022.P1 rental oversight, OFF-022.P2 override settlement line. Kiosk handoff: SCR-KIOSK-004 walk-up rental choice and payment, SCR-KIOSK-010 access during term. Open decisions: booking scope, subscription subject, plan ownership with MOD-15, renewal timing, and canonical rental lineage.

## 12. MOD-10 Billing and Payments, FR-055 to FR-060

Purpose: Finance and tenant admins manage payment methods, invoices, charges, credits, usage billing, and revenue reports. Actors: ACT-02, ACT-09, ACT-04 payer at kiosk and recipient surfaces.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-055 | Payment methods | SCR-OFF-009 payment setup, SCR-OFF-020 payment methods page | Add and remove cards, one default, validation before save, provider token only, zero raw card data in LockSys screens. | LDG, ERR field, DEN, PART; TH-FR-055 |
| FR-056 | Invoices | SCR-OFF-026 billing invoices, SCR-OFF-020 invoice history | Monthly invoice, tax figures, PDF download, tenant history. Print view keeps invoice identity, lines, tax, total, and status. | LDG, EMP, ERR, STL, DEN; TH-FR-056 |
| FR-057 | Payment processing | SCR-OFF-009 activation, SCR-KIOSK-004 payment step | Stripe processing per FR set, receipt, failed payment retry state, webhook outcome. Gateway count conflict stays visible in admin notes. | LDG, ERR, PART pending, EXP session; TH-FR-057 |
| FR-058 | Subscription billing | SCR-OFF-020 subscription charges | Recurring charges, usage overage, credits and refunds, billing history. | LDG, EMP, ERR, PART; TH-FR-058 |
| FR-059 | Usage billing | SCR-OFF-020 usage charges | Metering, overage calculation, usage reports, threshold alerts. Metering start tension flags affected lines. | LDG, EMP, ERR, STL; TH-FR-059 |
| FR-060 | Revenue reporting | SCR-OFF-020 revenue page, later revenue and usage reports screen | MRR and ARR, revenue by tenant and plan, churn analysis, export. Denominators stay Unknown where unstated. | LDG, EMP, ERR, DEN; TH-FR-060 |

Page decomposition: OFF-009.P3 payment method form, OFF-020.P6 payment methods list, OFF-020.P7 invoice list, OFF-020.P8 invoice detail and print view, OFF-020.P9 payment attempts and retries, OFF-020.P10 credits and refunds, OFF-020.P11 usage report, OFF-020.P12 revenue report and export dialog. Kiosk handoff: SCR-KIOSK-004 shows price, term, compartment, payment pending, payment failed, and receiptless confirmation with zero card data entry in LockSys storage. Open decisions: Stripe against Stripe and Adyen, tax owner, corporate billing scope, and payment time bound.

## 13. MOD-11 Maintenance, FR-061 to FR-066

Purpose: Site Manager and technicians create, assign, schedule, execute, verify, and learn from work orders. Actors: ACT-03, ACT-08, ACT-02, ACT-06 for asset preventive links.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-061 | Create work orders | SCR-OFF-017 work order list, SCR-OFF-012 exception link | Work order CRUD, priority, photo attachment, team notification. Fault source and compartment named. | LDG, EMP, ERR, PART; TH-FR-061 |
| FR-062 | Assign technicians | SCR-OFF-017 assignment dialog | Availability check, skill match, workload balance, assignee notice. Grant rule applies before second technician assignment. | LDG, ERR, DEN, PART; TH-FR-062 |
| FR-063 | Schedule maintenance | SCR-OFF-017 schedule page, OFF-017.P4 calendar | Calendar integration, conflict detection, reminders, rescheduling. Conflict stated beside the slot. | LDG, EMP, ERR, PART; TH-FR-063 |
| FR-064 | Parts inventory | OFF-017.P5 parts page, SCR-OPS-007 field consumption | Parts CRUD, stock levels, usage tracking, reorder alerts. Stock decrement tied to work order. | LDG, EMP, ERR, STL; TH-FR-064 |
| FR-065 | Maintenance history | SCR-OFF-017 history tab, SCR-OFF-011 compartment detail | Complete history, cost tracking, downtime reporting, asset lifecycle. | LDG, EMP, ERR, DEN read only; TH-FR-065 |
| FR-066 | Preventive maintenance | SCR-OFF-014 asset link, SCR-OFF-017 preventive queue | Usage based scheduling, automated alerts, work order creation, asset lock during maintenance. | LDG, ERR, PART asset locked; TH-FR-066 |

Page decomposition: OFF-017.P1 work order queue, OFF-017.P2 work order detail, OFF-017.P3 create form, OFF-017.P4 assignment dialog, OFF-017.P5 calendar and schedule, OFF-017.P6 parts inventory, OFF-017.P7 history and cost, OFF-017.P8 preventive triggers, OFF-017.P9 close and verification dialog. Close stays disabled with reason until Site Manager verification plus post repair readings exist. Kiosk handoff: SCR-KIOSK-011 fault and timeout states, attendant panel, maintenance mode test commands only under work order control. Open decisions: inspection checklists, warranty and vendor tracking, scheduling tool, and preventive thresholds.

## 14. MOD-12 Notifications, FR-067 to FR-072

Purpose: Office admins manage templates, channel settings, preferences, delivery logs, and test sends. No canonical office screen exists today. Pages sit under Settings and Integrations facets and stay promotion pending. Actors: ACT-02 template owner, ACT-01 platform scope, ACT-12 support lookup.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-067 | Email | OFF-NOT.P1 channel settings, OFF-NOT.P4 delivery log | HTML and text versions, unsubscribe handling, delivery tracking, 30 second target. Preview shows subject, body, variables, and fallback text. | LDG, ERR, DEN, PART; TH-FR-067 |
| FR-068 | SMS | OFF-NOT.P1 channel settings, OFF-NOT.P4 delivery log | Delivery confirmation, opt out handling, cost tracking, 60 second target. Cost value stays provider record. | LDG, ERR, DEN, PART; TH-FR-068 |
| FR-069 | Push | OFF-NOT.P1 channel settings, OFF-NOT.P5 preferences | iOS and Android delivery, badge updates, delivery tracking, 10 second target. Mobile scope conflict stays visible. | LDG, ERR, DEN, PART; TH-FR-069 |
| FR-070 | Webhook notifications | SCR-OFF-029 endpoint pages, OFF-NOT.P4 delivery log | Signed payload, retry with backoff, delivery history, 30 second target. Ownership split with MOD-14 stays stated. | LDG, ERR, STL, DEN; TH-FR-070 |
| FR-071 | In-app notifications | SCR-OFF-010 alert widget, OFF-NOT.P6 notification centre admin view | Real time delivery, read and unread state, notification centre, preference management. Alert copy never moves focus. | LDG, EMP, ERR, DEN; TH-FR-071 |
| FR-072 | Templates | OFF-NOT.P2 template list, OFF-NOT.P3 template editor and preview | Template CRUD, variable interpolation, preview in each channel, version history. Test send requires a named test recipient. | LDG, EMP, ERR, DEN, PART; TH-FR-072 |

Page decomposition: OFF-NOT.P1 channel connection settings, OFF-NOT.P2 template list, OFF-NOT.P3 template editor with variable picker and channel preview, OFF-NOT.P4 delivery log and retry detail, OFF-NOT.P5 user preference and opt out view, OFF-NOT.P6 test send dialog, OFF-NOT.P7 version history. Kiosk handoff: receiptless contact capture on SCR-KIOSK-004 to SCR-KIOSK-010 completion panes and host notice for guest access. Open decisions: webhook ownership, WhatsApp and Slack channels, and mobile scope under FR-069.

## 15. MOD-13 Identity and Users, FR-073 to FR-078

Purpose: Office sign-in, user administration, profiles, roles, MFA, and SSO federation. Actors: ACT-01 platform identity, ACT-02 tenant identity, all office actors at SCR-OFF-001.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-073 | Register users | SCR-OFF-005 user list, SCR-OFF-028 identity frame | Email and password registration, email verification, profile creation, audit log. | LDG, EMP, ERR, DEN; TH-FR-073 |
| FR-074 | Authenticate users | SCR-OFF-001 sign-in | Password sign in, SSO path, MFA challenge where policy applies, JWT issued by API, login audited. Browser uses Authorization Code with PKCE. | LDG, ERR, DEN, EXP; TH-FR-074 |
| FR-075 | Manage profiles | SCR-OFF-005 profile tab, OFF-005.P4 self service profile | Profile CRUD, avatar upload, preferences, privacy settings. Avatar failure keeps form values. | LDG, ERR, PART; TH-FR-075 |
| FR-076 | Roles and permissions | SCR-OFF-005 roles tab, OFF-005.P5 role editor | Predefined roles, custom roles, permission assignment, effect on next request. Scope narrows role and expands zero role. | LDG, EMP, ERR, DEN; TH-FR-076 |
| FR-077 | MFA | SCR-OFF-001 enrolment, SCR-OFF-005 MFA policy page | TOTP setup, backup codes shown once, recovery workflow, trusted devices, step up for elevated scopes. | LDG, ERR field, DEN, EXP; TH-FR-077 |
| FR-078 | SSO federation | SCR-OFF-001 provider choices, OFF-005.P6 SSO settings | SAML 2.0 and OpenID Connect, Google and Microsoft providers, just in time provisioning. Provider failure returns to sign in with zero session mutation. | LDG, ERR, DEN, PART provisioning; TH-FR-078 |

Page decomposition: OFF-001.P1 sign in, OFF-001.P2 MFA challenge, OFF-001.P3 MFA enrolment, OFF-001.P4 SSO redirect return, OFF-005.P1 user list, OFF-005.P2 user detail, OFF-005.P3 add user sheet, OFF-005.P4 profile and preferences, OFF-005.P5 role editor, OFF-005.P6 SSO and MFA policy, OFF-005.P7 trusted devices and backup codes. Kiosk handoff: holder presentation uses MOD-04 credentials. Staff and attendant sign in uses a personal staff credential at kiosk and records override reason. Open decisions: passkeys, LDAP standing, visitor owner, token lifetimes and key rotation values.

## 16. MOD-14 Integrations, FR-079 to FR-084

Purpose: Tenant admins register endpoints and API keys. Operations staff review health, delivery, dead letters, connectors, and rate limits. Actors: ACT-02, ACT-01 platform scope, ASTAKE-INT-01 with zero human session.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-079 | Webhooks | SCR-OFF-029 integrations and webhooks | Webhook CRUD, event filters, payload signing, retry, delivery history. Signing secret shows once at registration and never in lists or logs. | LDG, EMP, ERR, DEN, STL; TH-FR-079 |
| FR-080 | API keys | OFF-029.P3 API keys page | Generate, rotate, revoke, per key usage and rate limit state. Key material shows once at creation. | LDG, EMP, ERR, DEN, EXP; TH-FR-080 |
| FR-081 | Zapier | OFF-029.P4 connector page | Trigger events, action support, connector error handling, health state. | LDG, ERR, STL, DEN; TH-FR-081 |
| FR-082 | ERP | OFF-029.P5 ERP sync page | Bidirectional sync, field mapping, discovered records, error log, retry state. | LDG, ERR, PART, STL; TH-FR-082 |
| FR-083 | Health monitoring | SCR-OFF-029 health summary, OFF-029.P6 delivery log | Uptime checks, error alerts, performance metrics, dead letter review and manual replay under tenant scope. | LDG, EMP, ERR, DEN; TH-FR-083 |
| FR-084 | Rate limiting | OFF-029.P7 rate limits page | Configurable limits, HTTP 429 state, Retry-After text, limit headers summary, usage tracking. Numeric limits stay Unknown. | LDG, ERR, DEN, PART; TH-FR-084 |

Page decomposition: OFF-029.P1 endpoint list, OFF-029.P2 endpoint detail and event filters, OFF-029.P3 API keys, OFF-029.P4 Zapier connector, OFF-029.P5 ERP sync and mapping, OFF-029.P6 delivery log and dead letter detail, OFF-029.P7 rate limits, OFF-029.P8 registration secret confirmation. Kiosk handoff: none for administration. Kiosk attendant and fault panes show device gateway state read only. Open decisions: webhook ownership with MOD-12, partner limits, connector credentials, and replay authority.

## 17. MOD-15 Pricing and Plans, FR-085 to FR-090

Purpose: Finance admins define plans and pricing models. Tenant admins and customers compare and select. Actors: ACT-09, ACT-02, ACT-01 platform scope, ACT-04 customer comparison on recipient and kiosk summary panes.

| FR | Capability | Office pages | Actions, rules, and evidence | States and test hook |
|---|---|---|---|---|
| FR-085 | Define plans | SCR-OFF-020 plan pages, later pricing plan designer screen | Plan CRUD, feature mapping, monthly and yearly intervals, status. Draft, active, archived states shown in text. | LDG, EMP, ERR, DEN; TH-FR-085 |
| FR-086 | Pricing models | OFF-015.PRICING.P2 model editor | Flat rate, usage based, tiered, and hybrid rules. Each model shows inputs, example calculation, and effective dates. | LDG, ERR field, PART draft; TH-FR-086 |
| FR-087 | Discounts | OFF-015.PRICING.P3 discounts page | Percentage and fixed amount, usage limits, expiration, plan restrictions. Redemption state shows consumed and remaining counts as recorded. | LDG, EMP, ERR, EXP expired code; TH-FR-087 |
| FR-088 | Plan comparison | SCR-OFF-009 comparison step, later pricing screens | Feature and price side by side, recommendation basis, upgrade path. Recommendation text states reason and never hides price. | LDG, EMP, ERR, DEN; TH-FR-088 |
| FR-089 | Plan templates | OFF-015.PRICING.P4 templates page | Template CRUD, industry templates, customization, clone into plan. Clone preview lists copied features and prices. | LDG, EMP, ERR, PART; TH-FR-089 |
| FR-090 | Pricing analytics | Later revenue and usage reports screen, SCR-OFF-020 revenue page | Conversion by plan, popularity, revenue optimisation, A/B testing. Experiment state stays Unknown where no experiment exists. | LDG, EMP, ERR, STL; TH-FR-090 |

Page decomposition: OFF-015.PRICING.P1 plan list and detail, OFF-015.PRICING.P2 pricing model editor, OFF-015.PRICING.P3 discount manager, OFF-015.PRICING.P4 template library and clone dialog, OFF-015.PRICING.P5 comparison page, OFF-015.PRICING.P6 analytics dashboard and experiment view. Kiosk handoff: kiosk shows only published duration, size, price, tax or fee lines where stated, term, and payment state. Sample rates carry Assumption labels. Open decisions: plan ownership with MOD-09, usage pricing ownership with MOD-10, A/B testing scope, revenue share and surcharge scope, and plan admin actor.

## 18. Later office screens, full detail

The screens below stay later scope in [screen-inventory.md](../screen-inventory.md) Section 8. Writers now specify their pages so module design stays exhaustible by screen when an owner promotes them.

| Later screen | Office pages | Layout and actions | States and rules |
|---|---|---|---|
| Pricing plan designer and comparison | Plan list, plan detail, model editor, discount manager, comparison, template clone | Two pane designer with plan navigation and editor card, preview pane for customer comparison | LDG, EMP, ERR, DEN, PART draft save; MOD-15 |
| Revenue and usage reports | Revenue summary, plan breakdown, usage report, churn table, export dialog | Metric cards, tables, date range chips, PDF and CSV export actions | LDG, EMP, ERR, STL, DEN; MOD-10 and MOD-15 |
| Notification template administration | OFF-NOT.P2 list, OFF-NOT.P3 editor, OFF-NOT.P6 test send | Template table, channel preview tabs, variable picker, version history pane | LDG, EMP, ERR, DEN, PART; MOD-12 |
| Preventive maintenance schedule | OFF-017.P8 triggers, OFF-017.P5 calendar | Trigger rule table, calendar grid, lock asset action | LDG, ERR, PART; MOD-11 |
| Parts inventory management | OFF-017.P6 parts list and detail | Stock table, reorder chip, usage history tab | LDG, EMP, ERR, STL; MOD-11 |
| Integrator and API developer portal | OFF-029.P1 to OFF-029.P8 plus developer docs entry | Endpoint and key administration stay in office. Public docs surface sits in API docs | LDG, EMP, ERR, DEN; MOD-14 |
| Tenant offboarding and data export | SCR-OFF-004 export and danger zone, SCR-OFF-019 audit export | Export job page, retention and deletion checklist, confirmation dialogs | LDG, ERR, DEN, PART, EXP; MOD-01 |
| Localization administration | Settings language page, kiosk language preview | Language list, translation status table, preview panes for office, kiosk, notices | LDG, EMP, ERR, DEN; MOD-01 and MOD-12 |

## 19. Cross module office rules

- Tenant context resolves before every module handler. A mismatch returns `tenant_mismatch`. A foreign identifier returns `not_found` with zero protected content.
- Evidence and audit views render zero edit and zero delete actions. Correction writes a compensating event.
- Payment screens render provider references only and zero raw card data. Webhook and API key secrets render once at creation or registration and never in lists, logs, or problem bodies.
- Credential screens render zero credential values. Holder, scope, expiry, lockout, and revocation state stay visible in text.
- Maintenance close stays disabled with reason until verification evidence exists. Assignment override stays blocked until reason, replacement, holder notice, and settlement state exist.
- Every screen keeps LDG, EMP, ERR, OFF or equivalent stale banner, DEN, EXP, and PART presentations where the screen inventory states them. Frame 23 is the visual state reference.

## Traceability and status note

Writers trace FR statements and acceptance items to [SRS](../../../docs/05-projects/locksys/01-requirements/srs.md) Section 6, module responsibilities and open decisions to the linked [module files](../../../docs/05-projects/locksys/modules/tenants.md), screen IDs and states to [screen-inventory.md](../screen-inventory.md), endpoints and components to the [page API permission matrix](../../../docs/11-application-engineering/page-api-permission-matrix.md), and Material 3 rules to [design-system.md](../design-system.md). Writers mark every row Proposed. Approval record: none. Approver: Unknown. Test evidence: none. Date: 2026-12-15.
