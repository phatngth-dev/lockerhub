---
id: UX-SURFACE
title: LockSys Product Surface Map
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A3-product-business-analyst
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "fa73ce1d76f67667f62b4e887778d5d1ac8c3d6a"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Product Surface Map (UX-SURFACE)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this document. The Product and Business Analyst (A3), the Security Architect (A12), and the Documentation Architect (A0) review this document. Writers claim approval for zero surface decisions in this document. Sponsor decision DEC-P00-01 stays pending. Writers design every surface in Section 3 under recommendation (a), responsive web and PWA delivery for v1, and writers record each native option as Proposed until the sponsor records a channel set.

## 1. Purpose and scope

Writers use this document to fix the surface inventory, the user group per surface, the permission level per surface, the connectivity assumption per surface, the design system per surface, and the v1 status per surface. Writers then use the same SURF IDs in the information architecture document (UX-IA) and in the role navigation permission matrix (UX-RBAC).

Scope in: SURF-01 to SURF-06, cross-surface handoffs, and the status words each surface may show for a physical door step. Scope out: screen layouts, component values, and mockup frames. Writers record screen and component detail in sibling Phase 05 documents by title: design system, component inventory, and screen inventory.

Writers take the SURF inventory, actor groupings, and option (a) recommendation from the [product surface and channel scope](../01-product/product-surface-and-channel-scope.md) (CHAN-SCOPE). Writers take ACT IDs and authorization roles from the [persona and role catalog](../01-product/persona-role-catalog.md). Writers take authorization statements from the [security, privacy, safety, and accessibility requirements](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Writers take navigation and responsive substance from the [web office design](../05-projects/locksys/11-end-to-end-system-design/03-web-office-design.md), the [mobile customer surface design](../05-projects/locksys/11-end-to-end-system-design/04-mobile-customer-app-design.md), the [mobile courier surface design](../05-projects/locksys/11-end-to-end-system-design/05-mobile-courier-app-design.md), and the [kiosk design](../05-projects/locksys/11-end-to-end-system-design/06-kiosk-design.md). Writers take breakpoint tokens from the [design tokens restatement](../05-projects/locksys/04-design/design-tokens.md). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 05 writers produce sibling documents in the same run, and sibling paths stay unconfirmed until the coordinator reruns the gate checker. Writers link confirmed documents only and name sibling Phase 05 documents in words.

## 2. Decision status

The sponsor and product owner hold DEC-P00-01. CHAN-SCOPE records option (a), responsive web and PWA only, as the recommendation for v1. CHAN-SCOPE records options (b) to (d), native operator or recipient applications, and option (e), a vendor kiosk UI counted as the application, as Proposed. Writers record sponsor decision pending on every surface row in Section 3. A surface row marked "in option (a)" gains v1 status only through the recorded sponsor decision.

Writers apply one wording rule across all surfaces. A screen names the strongest observed evidence for a door step: command submitted, command accepted, device acknowledgement received, door state observed, or item state confirmed. SAF-001 in SEC-CAT forbids a screen from stating door opened on a sent command or on an acknowledgement alone. Section 5 lists the status words per step.

## 3. Surface map

| ID | Surface | Users (ACT refs) | Device and context | Permission level | Connectivity assumption | Design system | v1 status under recommendation (a), sponsor decision pending |
|---|---|---|---|---|---|---|---|
| SURF-01 | Office web: responsive web application for administration and operations | ACT-01 Platform Admin; ACT-02 Tenant Admin; ACT-03 Site Manager; ACT-06 IT Admin; ACT-07 Law Enforcement Officer; ACT-08 Maintenance Technician (oversight); ACT-09 Finance Manager; ACT-11 Security Auditor; ACT-12 Support Agent | Desktop browser in an office; tablet browser for review, assignment oversight, and assigned work order review | Signed-in staff session with MFA. The tenant claim resolves before any handler runs (SEC-001, SEC-002). Role and scope checks run at the gateway (SEC-011). Facet hiding in the interface counts as presentation and the API enforces the same decision. | Online. Writers propose read caching for dashboards and no offline write authority for office tasks. Offline office work stays Unknown. | Fluent 2. The web office design assigns Fluent 2 to dense office data tables, navigation, dialogs, and command surfaces. | In option (a) for v1. Sponsor decision DEC-P00-01 pending. |
| SURF-02 | Operator field experience: responsive web and PWA tasks for couriers and field staff | ACT-05 Courier; ACT-08 Maintenance Technician on site; ACT-06 IT Admin in the field; ACT-03 Site Manager on site rounds | Phone browser or installed PWA in the field. One-hand touch, barcode scan, outdoor light, and intermittent connection shape the operator tasks. | Signed-in shift session. ACT-05 holds assigned task scopes for the signed-in shift and holds no customer pickup validation, no assignment logic, and no prior shift history (SEC-016). | Online for assignment and deposit confirmation. Writers propose PWA offline tolerance: cached assignment reads, queued confirmations, and reconciliation on reconnect. Door commands stay online in the Proposed fail-closed default (SEC-009). Offline queued confirmation rules stay Unknown pending the SEC-009 ruling. | Material Design 3 (M3) mobile and touch patterns applied to the web and PWA delivery. Writers record no native application under option (a). | In option (a) as PWA for v1. Native operator application options (b) and (d) stay Proposed. Sponsor decision pending. |
| SURF-03 | Recipient experience: responsive web links and credential delivery | ACT-04 End User (Customer); walk-up recipients who hold a delivery notice and hold no account session; ACT-07 as evidence custodian where a surface rule confirms custodian access | Phone browser through a notice link or a signed-in web session; desktop browser for account tasks | Own-records scope. ACT-04 holds own rental records, own parcel pickup, own credential wallet actions, and own notification records, and holds no administration group and no second customer record (SEC-016). Walk-up recipients hold a notice-scoped credential and hold no account session. | Online for issuance, revocation, and history. Offline credential presentation stays Unknown. Writers propose QR and PIN delivery through notice channels with kiosk validation online. | M3 mobile and touch patterns applied to responsive web delivery. Writers record no native application under option (a). | In option (a) as responsive web for v1. Native recipient application options (c) and (d) stay Proposed. Sponsor decision pending. |
| SURF-04 | Kiosk device UI at the locker bank. Writers label each kiosk frame LockSys-owned or vendor-owned. Section 4 states the label rule. | ACT-04 End User (Customer); ACT-05 Courier; ACT-07 Law Enforcement Officer; ACT-08 Maintenance Technician for on-site device work; walk-up customers with no account session | Fixed terminal at a locker bank. Reach, seated approach, tactile keypad, audio jack, and tap zone form part of the surface. | No persistent user session for a walk-up holder. Each task runs in one short session with a full wipe at completion, timeout, and return to the attract screen (SEC-003). The kiosk service holds a device-bound credential for access validation and holds no hierarchy administration, no billing management, and no evidence registration (SEC-016). Attendant panel access follows a role check at the kiosk. | Connected to the platform and device layer for validation and door commands. Offline validation and queued door commands stay Unknown. Writers propose fail-closed door behaviour on connectivity loss pending a recorded security decision. The kiosk design carries a cached allowance proposal and SEC-CAT Section 3 records a scope conflict between offline proposals. Writers record the offline scope as Proposed and record no approved offline door authority. | Vendor-owned where a vendor supplies the kiosk UI. LockSys-owned thin client under platform control under option (a) where LockSys builds the screen. LockSys-owned kiosk screens follow M3 role mapping from the kiosk design. Writers mix no vendor screen and LockSys screen without the label in Section 4. | Locker bank surface in option (a) scope. Delivery form stays Proposed: LockSys thin client under option (a), vendor UI under option (e) with a lock-in warning. Sponsor decision pending. |
| SURF-05 | Command-line interface (CLI) for operators and integrators | ACT-01 Platform Admin; ACT-06 IT Admin; ACT-10 Hardware Integrator; grouped Support and Operations duty roster | Terminal on an operator or integrator workstation | Same actor authority as SURF-01 for the same actor. The CLI carries no authority beyond the web office (SEC-CAT Section 4). Sign-in uses the OAuth 2.0 device authorization grant with MFA in the browser and token storage in the operating system keychain (SEC-004). | Online against the platform API. Writers state no offline CLI authority. | Terminal text interface. Status carries text labels with no colour dependence. Progress and errors stay off standard output and API problems map to plain language on standard error (A11Y-010). | In option (a) for v1. Sponsor decision pending. |
| SURF-06 | Platform APIs and events, with the device layer behind the API, plus the developer experience for integrators | All actors through a surface; ASTAKE-INT-01 API integrator through the public API; hardware controllers and readers as machines | Machine to machine integration; developer workstation for the portal, examples, and reference material | Client credentials grant with narrow granted scope for the API integrator and the CI service account (SEC-005). A service session holds no elevation into an interactive operator session. Each controller authenticates with one mutual TLS certificate bound to one tenant, one facility, and an enumerated locker set (SEC-020). | Online system of record. Device actuation follows a validated command. Store-and-forward behaviour on device disconnect stays Unknown. | No graphical design system. The API surface carries human-readable problem titles and detail text and echoes no submitted credential value (A11Y-010, SEC-026). The developer portal follows the M3 or Fluent 2 system of the host page that carries the portal and writers record the host choice as Proposed in UX-IA. | In option (a) for v1. Sponsor decision pending. |

## 4. Kiosk ownership label rule

Writers label every kiosk frame, screenshot, and conformance record with one of two words.

| Label | Meaning | Design owner | Evidence writers require before a tenant commitment |
|---|---|---|---|
| LockSys-owned | LockSys builds and operates the kiosk screen as a thin client under platform control. Option (a) carries this form. | LockSys frontend team under A8 design authority | WCAG 2.2 AA candidate checks per A11Y-001 to A11Y-008, plus commissioning records per A11Y-009 |
| Vendor-owned | A manufacturer supplies the kiosk screen. Option (e) carries this form. | Vendor, under contract terms that stay Unknown | Conformance evidence per vendor UI version, release change control, and accessibility duties per version. CHAN-SCOPE records vendor conformance as Unknown per model. |

Writers record an unlabelled kiosk frame as a defect in the mockup review. Option (e) keeps Proposed status with the lock-in warning from CHAN-SCOPE: a vendor screen sits between LockSys and the recipient, vendor release cadence controls the recipient surface, and procurement terms stay Unknown.

## 5. Cross-surface handoffs

Writers carry record identifiers only in deep links, push payloads, QR payloads that leave the wallet, and notice channels. PRI-001 and SEC-026 forbid PIN values, full QR payloads, guest pass secrets, tokens, and client secrets in push payloads, deep links, logs, and error responses. A deep link opens a record only after a signed-in session check for the owning surface.

| Handoff | From | To | Record carried | Rule |
|---|---|---|---|---|
| Assignment task appears for the courier | SURF-01 parcels oversight or return initiation | SURF-02 task list | Parcel or task identifier, locker identifier after assignment | The API assigns the locker under assignment rules. The operator surface shows the assignment and holds no locker selection for the courier. |
| Deposit or return confirmation completes | SURF-02 or SURF-04 | SURF-06 events, then SURF-03 recipient notice | Confirmation identifier, locker identifier, timestamp | The platform records the deposit, notifies the recipient, and starts the hold period. The recipient surface shows platform-supplied expiry text and computes no expiry from the device clock alone. |
| Notice link opens the recipient record | Notice channel email or SMS | SURF-03 web session, then SURF-04 presentation | Record identifier in the link path | The link carries no PIN and no QR payload. The signed-in session check resolves the holder and tenant before the record opens (SEC-001, SEC-018). |
| Push notification opens the owning record | SURF-06 event | SURF-03 destination: parcel detail, rental detail, or wallet credential | Record identifier | Push text carries no credential value. A revoked or locked credential leaves the presentable wallet display and the destination shows the platform state in text (SEC-007, A11Y-007). |
| Wallet credential presents at the bank | SURF-03 wallet QR, PIN, or RFID credential | SURF-04 validation and SURF-06 record check | Credential presentation, locker identifier | Validation runs against the platform record online in the Proposed default (SEC-003, SEC-009). The kiosk shows the locker number only after a grant. |
| Walk-up rental completes at the bank | SURF-04 rental and payment flow | SURF-03 account confirmation and wallet delivery, or receiptless confirmation | Rental identifier, locker identifier, platform reference | The receiptless confirmation carries a platform reference and carries no PIN and no full QR credential. The account session completes confirmation on SURF-03 where the customer holds an account. |
| Exception or fault enters operations | SURF-04 fault state or SURF-02 failed task | SURF-01 exception queue and maintenance facet | Locker identifier, fault code text, task identifier | The kiosk suppresses personal data on fault entry and ends the customer session. SURF-01 routes the fault to a work order. SAF-005 holds the current step and blocks a second command to the same door. |
| Evidence export leaves the platform | SURF-01 evidence facet or SURF-06 export | External evidence recipient through the recorded export | Export identifier, custody chain | Every export writes a log record with actor, time, scope, and format (PRI-005). The export alters no custody record. |
| Integrator calls and callbacks run | ASTAKE-INT-01 application | SURF-06 APIs and signed webhooks | Client credentials, tenant-scoped identifiers | The platform signs each webhook with HMAC-SHA256 over timestamp and raw body (SEC-005) and returns no signing secret after registration. |

Writers state one handoff limit for every row. A handoff transfers a record reference and a status in text. A handoff transfers no door-open claim. The receiving surface shows the status words from the evidence chain in Section 6.

## 6. Door step status words across surfaces

| Step | Strongest evidence available | Words a surface may show | Words a surface must not show |
|---|---|---|---|
| Command issued | Platform published a door command with a correlation identity (SEC-021) | Command submitted | Opened, unlocked as a fact |
| Controller received the command | Device acknowledgement correlated by the command identity (SEC-023) | Device acknowledgement received | Door open |
| Door moved | Door sensor reports the open state | Door open, observed at time from the device report | Item deposited or item retrieved before the matching item state confirms |
| Door closed and latched | Door sensor reports closed and latch sensor confirms Locked | Door closed and latched | Transaction complete before the platform completes the business step |
| Business step complete | Hardware state agrees with the assigned compartment and the occupancy reading (SAF-002) | Deposit recorded, pickup recorded, or the platform step name | Complete on software intent alone |

A missing acknowledgement converts to a device timeout state and a missing controller session converts to a device offline state (SEC-023). An expired command receives rejection at the platform and at the controller (SEC-022). Writers show the timeout or offline words in text on SURF-01, SURF-02, and SURF-04 and route the step to reconciliation or inspection.

## 7. Risks carried into design

| Risk | Surface effect | Owner |
|---|---|---|
| Sponsor records a native surface under DEC-P00-01 after writers design option (a) | A8 reworks SURF-02 or SURF-03 navigation, offline, and accessibility duties for a native codebase | Sponsor and product owner decide; A3 consults; A8 records the rework |
| Offline scope conflict between the signed QR proposal and the cached window proposal (SEC-009) | SURF-02 and SURF-04 promise an offline tolerance the security ruling forbids | A12 with the Compliance Officer function (A13) |
| Vendor kiosk screen carries no conformance record | Tenants inherit accessibility and lock-in exposure at SURF-04 | A10 IoT and hardware architect for the compatibility record; A8 for screen checks |
| PWA limits on background work and device hardware access vary by browser | SURF-02 scan and queue behaviour varies per browser | A8 with the frontend engineer; writers record per-browser limits as Unknown until a test record exists |

## 8. Evidence and status note

Writers mark every surface row Proposed. Writers mark connectivity assumptions Proposed where CHAN-SCOPE and SEC-CAT record Unknown. Writers mark sponsor decision pending on every row. Test evidence for this document: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace SURF-01 to SURF-06 to CHAN-SCOPE Section 3. Writers trace actor assignments to ACT-01 to ACT-12, the grouped Support and Operations roster, and ASTAKE-INT-01 in the persona and role catalog. Writers trace permission levels to SEC-001 to SEC-027, PRI-001 to PRI-008, SAF-001 to SAF-008, and A11Y-001 to A11Y-010 in SEC-CAT. Writers trace office facets to the nine-facet rail in the web office design. Writers trace recipient destinations to the five-destination navigation bar in the mobile customer surface design. Writers trace operator tabs to the three-tab model in the mobile courier surface design. Writers trace kiosk session and fault behaviour to the kiosk design.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 05 surface map SURF-01 to SURF-06 under DEC-P00-01 recommendation (a) | Pending A3, A12, and A0 review |
