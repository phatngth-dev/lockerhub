---
id: UX-IA
title: LockSys Information Architecture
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

# LockSys Information Architecture (UX-IA)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this document. The Product and Business Analyst (A3), the Security Architect (A12), and the Documentation Architect (A0) review this document. Writers claim approval for zero navigation decisions in this document. Sponsor decision DEC-P00-01 stays pending and writers design the native options as Proposed alternatives in Section 8.

## 1. Purpose and scope

Writers use this document to fix the top-level navigation model per surface, the sitemap identifiers per area, the landing task per role, the responsive strategy, and the search and filter pattern for office operations. Writers reuse SURF IDs from the [product surface map](surface-map.md) (UX-SURFACE) and ACT IDs from the [persona and role catalog](../../docs/01-product/persona-role-catalog.md).

Scope in: IA-01 to IA-24, landing rules per role, breakpoints with source labels, and office search and filter behaviour. Scope out: screen layouts, component values, and mockup frames. Writers record screen detail in sibling Phase 05 documents by title: screen inventory, component inventory, and design system.

Writers take the office nine-facet rail and tablet band behaviour from the [web office design](../../docs/05-projects/locksys/11-end-to-end-system-design/03-web-office-design.md). Writers take the five recipient destinations from the [mobile customer surface design](../../docs/05-projects/locksys/11-end-to-end-system-design/04-mobile-customer-app-design.md). Writers take the three operator tabs and the pre-tab shift sign-in flow from the [mobile courier surface design](../../docs/05-projects/locksys/11-end-to-end-system-design/05-mobile-courier-app-design.md). Writers take the attract screen, task paths, and attendant panel from the [kiosk design](../../docs/05-projects/locksys/11-end-to-end-system-design/06-kiosk-design.md). Writers take breakpoint tokens from the [design tokens restatement](../mockups/design-tokens.json). Writers take permission statements from the [security, privacy, safety, and accessibility requirements](../../docs/04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Readers find full source paths in the [source freeze manifest](../../docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Checker note for parallel writers: Phase 05 writers produce sibling documents in the same run, and sibling paths stay unconfirmed until the coordinator reruns the gate checker. Writers link confirmed documents only and name sibling Phase 05 documents in words.

## 2. Navigation models per surface

| Surface | Top-level model | Selection marking | Detail behaviour |
|---|---|---|---|
| SURF-01 office web | One left navigation rail with nine facets in a fixed order across roles. The top bar carries tenant context, site context, and the signed-in actor entry. | Icon plus text label on the selected facet. Colour alone never marks selection. The rail carries a navigation landmark with a main navigation name. The active destination carries an aria-current page value in the design token Navigation row. | Detail opens inside the owning facet. Locker detail sits beside the map at the widest band and stacks below the map at narrower bands. Dialogs carry the decision action and return focus to the trigger. |
| SURF-02 operator PWA | Pre-tab shift sign-in, then three bottom tabs reachable at every step after sign-in. The top app bar shows courier identity, current site, and connectivity state in text. | Icon plus text label on the selected tab. Colour alone never marks selection. | The deposit flow pushes scan, assignment, door, and confirmation steps over the Deposit tab. History lists completed and queued entries with sync state per entry. |
| SURF-03 recipient web | Five destinations in a mobile navigation bar pattern: Home, Rentals, Parcels, Wallet, Account. | Icon plus text label on the selected destination. Badge counts appear only under the badge rules in the mobile customer surface design, and a badge never carries a credential value. | Detail screens push over the destination that owns the record. Returning preserves the selected destination and scroll position. |
| SURF-04 kiosk | Attract screen with three primary actions: Rent a locker, Deposit a parcel, Pick up a parcel. Language entry and accessibility entry hold fixed positions on the attract screen and on task headers. | Large text targets with the selected language and the high-contrast state named in text. | Each task runs inside one short session. Attendant mode opens from the help action after a staff credential role check and sits apart from customer task paths. |
| SURF-05 CLI | Command groups by platform resource, with a help entry per group. Profile selection picks base URL and signed-in subject before commands run. | Status in text. Colour carries no status meaning (A11Y-010). | Command output stays off the navigation path. Errors map through the stable problem type to plain language on standard error. |
| SURF-06 API and developer portal | Portal sections: authentication, resources, events and webhooks, errors, and versioning. Writers mark the portal section list Proposed until the API design owner confirms the portal host. | Headings and text labels. No selection state carries security meaning. | Reference detail opens under the owning resource section. Example calls carry record identifiers and carry no credential value. |

Writers hide a facet, tab, destination, or command group from an actor who lacks permission for that area. Hiding counts as presentation. SEC-011 requires the gateway to deny a scope and role mismatch with HTTP 403 and an audit record where the audit rule applies. A client passes no permission test on hiding alone. UX-RBAC states the allowed area per role and per surface.

## 3. Sitemap

Writers assign one IA ID per area. A screen inventory row traces to one IA ID and one SURF ID.

### 3.1 SURF-01 office web

| IA ID | Area | Contents | Primary actors | Trace |
|---|---|---|---|---|
| IA-01 | Sign-in, MFA, and tenant selection | Sign-in again dialog on session expiry, MFA challenge, tenant selector in the top bar, site context selector | ACT-01 to ACT-03, ACT-06 to ACT-09, ACT-11, ACT-12 | SEC-001, SEC-002; web office design top bar rule |
| IA-02 | Dashboard | Occupancy per zone, device health text, active alert count and alert text, zone grid, revenue summary for ACT-09 only | ACT-01, ACT-02, ACT-03, ACT-06, ACT-08, ACT-09, ACT-11, ACT-12 | FR-008 to FR-011 trace in the web office design |
| IA-03 | Facilities and lockers | Site, Zone, LockerBank, and LockerUnit hierarchy; locker map; locker detail; locker grid as the text equivalent of the map; ADA compliance text per facility | ACT-01, ACT-02, ACT-03, ACT-06, ACT-08 read state | FR-008, FR-010, FR-011 trace in the web office design |
| IA-04 | Rentals and assignments | Locker assignments panel, tenant subscriptions panel, reservation and day-use oversight, manual override dialog with reason | ACT-02, ACT-03, ACT-09 subscription read, ACT-12 lookup | FR-012 to FR-017 and FR-049 to FR-054 trace in the web office design. Writers label the two panels "Locker assignments" and "Tenant subscriptions" in screen text. |
| IA-05 | Parcels oversight | Pre-registered, deposited, held, overdue, returned, and damage claim parcels; return-to-sender initiation | ACT-03, ACT-12, ACT-02 read | FR-025 to FR-030 trace in the web office design |
| IA-06 | Billing and plans | Payment methods through the validated provider flow, monthly invoices with tax figures and PDF download, subscription and usage billing, plan definitions, revenue reporting, print invoice view | ACT-02, ACT-09, ACT-01 read cross-tenant | FR-055 to FR-060 and FR-085 to FR-090 trace in the web office design |
| IA-07 | Maintenance | Work orders with priority and photos, technician assignment, visit scheduling, parts, history and cost, preventive maintenance schedules | ACT-03, ACT-08, ACT-02, ACT-06, ACT-01 cross-tenant | FR-061 to FR-066 trace in the web office design |
| IA-08 | Evidence | Evidence registration, custody timeline, append-only audit view (corrections as compensating events), clearance gate, export with custody chain, no edit or delete action | ACT-07, ACT-11, cleared ACT-01 or ACT-02 administrators | FR-037 to FR-042 trace in the web office design; SEC-019 |
| IA-09 | Identity and access | User registration, profiles, roles and permissions, MFA administration, SSO federation, audit search for identity events | ACT-02 for one tenant, ACT-01 for provisioning, ACT-11 read audit trails | FR-073 to FR-078 trace in the web office design; SEC-012 to SEC-015 |
| IA-10 | Settings | Tenant create, suspend, export, and delete for ACT-01; own-tenant branding, feature flags, and SLA parameters; integration settings | ACT-01, ACT-02 for own tenant settings | FR-001 to FR-007 and FR-079 to FR-084 trace in the web office design |

The rail keeps the nine facet order from the web office design across roles: Dashboard, Facilities and lockers, Rentals and assignments, Parcels oversight, Billing and plans, Maintenance, Evidence, Identity and access, Settings. Writers order IA-02 to IA-10 in rail order after IA-01 sign-in handling.

### 3.2 SURF-02 operator PWA

| IA ID | Area | Contents | Primary actors | Trace |
|---|---|---|---|---|
| IA-11 | Shift sign-in and handover | Staff identity sign-in at shift start, end shift sync attempt, session wipe, sealed queue retention | ACT-05, ACT-08 on site tasks | Mobile courier surface design Sections 2 and 5; PRI-008 |
| IA-12 | Deposit tab | Scan action, manual code entry, pre-registration check result, assignment card, door state in text, deposit confirmation, failed deposit recovery states | ACT-05 | FR-025, FR-026, FR-012 trace in the mobile courier surface design |
| IA-13 | Pickups and Returns tab | Assigned return tasks, overdue return tasks, scanned locker confirmation, returned parcel confirmation | ACT-05, ACT-08 for confirmed return tasks | FR-028, FR-029 trace in the mobile courier surface design |
| IA-14 | History tab | Completed deposits and returns, locker identity, timestamps, API sync state, pending queue entries | ACT-05, ACT-08 for confirmed return tasks | Mobile courier surface design Sections 2 and 4. Writers mark the offline queue IA-14 content Proposed pending the SEC-009 ruling. |

### 3.3 SURF-03 recipient web

| IA ID | Area | Contents | Primary actors | Trace |
|---|---|---|---|---|
| IA-15 | Home | Active rental card, parcel ready card, overdue banner in text, empty state with one rental action | ACT-04 | Mobile customer surface design Section 3.1 |
| IA-16 | Rentals | Rentals list, rental detail, new rental flow steps for size, duration, review and payment, and confirmation; renewal, cancellation, and plan change actions on detail and account surfaces | ACT-04 | Mobile customer surface design Section 3.2 |
| IA-17 | Parcels | Parcels list, parcel detail, pickup credential action, overdue state in text | ACT-04 | Mobile customer surface design Sections 2 and 3.1 |
| IA-18 | Wallet | Rental, pickup, and guest pass credentials; QR presentation with text alternative; PIN reveal with stated reveal state; revoked and locked states in text | ACT-04 | Mobile customer surface design Section 3.3; A11Y-007; SEC-006 to SEC-008 |
| IA-19 | Account | Profile, payment method entry points, notification permission state, settings, privacy notices, support entry | ACT-04 | Mobile customer surface design Section 2 |

### 3.4 SURF-04 kiosk, SURF-05 CLI, and SURF-06 API portal

| IA ID | Area | Contents | Primary actors | Trace |
|---|---|---|---|---|
| IA-20 | Kiosk attract and language selection | Attract screen actions, language selection, accessibility entry, high-contrast toggle on attract and task headers | ACT-04, ACT-05, ACT-07, ACT-08, walk-up customers | Kiosk design Sections 2.1 and 4; A11Y-008 |
| IA-21 | Kiosk task sessions | Walk-up rental, parcel deposit assist, parcel pickup, credential presentation by PIN, QR, RFID, and biometric where the unit equips a reader, guest pass presentation, receiptless confirmation, privacy clear | ACT-04, ACT-05, walk-up customers | Kiosk design Sections 2.2, 2.3, and 3; SEC-003; PRI-008 |
| IA-22 | Kiosk attendant panel | Staff credential entry, role check, locker and fault display with no customer credential data, override actions with reason, work order request, privacy clear on timeout | ACT-08, ACT-03 on site, attendant role under a tenant grant | Kiosk design Section 6.1; SEC-014, SEC-016 |
| IA-23 | CLI command groups | Profile and sign-in commands, resource command groups aligned to API resources, help per group, machine readable output options where the CLI design states the option | ACT-01, ACT-06, ACT-10, grouped Support and Operations roster | SEC-004; A11Y-010. Writers mark group names Proposed until the CLI design owner confirms the command inventory. |
| IA-24 | API developer portal | Authentication section, resource reference, events and webhooks section, error problem reference, versioning notes, examples with record identifiers only | ASTAKE-INT-01, ACT-10, ACT-06 for integration work | SEC-005; SEC-020 for controllers; A11Y-010 and SEC-026 for problem text with no credential echo. Writers mark portal sections Proposed until the API design owner confirms the portal host. |

## 4. Landing and task entry per role

Writers land each signed-in actor on the first task the role performs in a session. A landing rule grants no permission. The gateway enforces the permission for the landing area and for every later area.

| Actor | Surface and landing | First task at landing | Entry points that bypass the landing by design |
|---|---|---|---|
| ACT-01 Platform Admin | SURF-01, IA-10 Settings with tenant list, after tenant selection handling in IA-01 | Create or select a tenant, then administer tenant lifecycle, branding, feature flags, and SLA parameters | IA-02 Dashboard read and IA-06 Billing read cross-tenant; IA-07 Maintenance cross-tenant |
| ACT-02 Tenant Admin | SURF-01, IA-02 Dashboard for the bound tenant | Review occupancy, device health, and alerts inside the one tenant | IA-03 to IA-10 within the tenant grant |
| ACT-03 Site Manager | SURF-01, IA-02 Dashboard for the assigned facility | Review occupancy and alerts, then resolve exceptions in IA-04, IA-05, or IA-07 | IA-04 manual override dialog with reason |
| ACT-04 End User (Customer) | SURF-03, IA-15 Home after session check | Open the active rental card or the parcel ready card | Deep links to IA-17 parcel detail and IA-18 wallet credential detail after the session check |
| ACT-05 Courier | SURF-02, IA-12 Deposit tab after IA-11 shift sign-in | Scan or type an assignment code | IA-13 assigned return tasks; notice and task identifiers carry record references only |
| ACT-06 IT Admin | SURF-01, IA-02 Dashboard device health region; SURF-05 profile for device administration on assignments the CLI design states | Review device health, charging state, and maintenance schedules | IA-03 charging state; IA-07 scheduling |
| ACT-07 Law Enforcement Officer | SURF-01, IA-08 Evidence after the clearance gate | Register evidence and maintain custody in the timeline | SURF-04 evidence pickup presentation under evidence rules; writers state no offline evidence access in the Proposed default |
| ACT-08 Maintenance Technician | SURF-01, IA-07 Maintenance assigned work orders for oversight; SURF-02 or SURF-04 on site per assignment | Open the assigned work order and record parts, history, and completion evidence | IA-03 locker state read; IA-13 confirmed return tasks |
| ACT-09 Finance Manager | SURF-01, IA-06 Billing and plans | Review invoices, payment methods, subscription and usage billing, and revenue reports | IA-02 revenue summary region |
| ACT-10 Hardware Integrator | SURF-05 CLI profile and SURF-06 portal; writers assign no graphical landing | Configure controllers and readers through CLI commands and API calls, then prove telemetry flow | No office facet landing. Any office access follows a separate ACT grant. |
| ACT-11 Security Auditor | SURF-01, IA-08 Evidence audit read or IA-09 Identity and access audit read, per grant scope | Review compliance logs, access trails, and audit reports; export audit evidence | IA-02 alert read region |
| ACT-12 Support Agent | SURF-01, IA-02 Dashboard read, then IA-04 lookup or IA-05 case work | Look up a rental or parcel record, track the resolution, escalate to ACT-03 or ACT-08 | No evidence custody detail and no billing change action under the base grant. Section 6 of UX-RBAC states elevation. |
| Walk-up recipient, no account session | SURF-04, IA-20 attract screen, then IA-21 credential presentation | Present a notice credential or start a walk-up task | Attendant help from IA-22 after a staff role check |
| ASTAKE-INT-01 API integrator | SURF-06, IA-24 portal reference; writers assign no human session landing | Register an application, hold API keys through the registration flow, and call APIs with client credentials | Signed webhooks arrive at the integrator endpoint. No facility, locker, or evidence area opens through an integrator session. |

## 5. Responsive strategy

Writers state every breakpoint value as a Proposed design token with a source label. Writers claim no measured device result from a token value. The design tokens restatement lists breakpoint mobile 320px, tablet 768px, desktop 1024px, and desktop-xl 1440px as Proposed tokens. The web office design consumes the same tokens and sets the primary mockup canvas at 1440 by 900px as a design canvas. Writers record canvas values as design choices and record no device measurement.

| Band (Proposed token, source: design tokens restatement Section 4) | SURF-01 office behaviour (source: web office design Section 5) | SURF-02 and SURF-03 behaviour | SURF-04 kiosk behaviour |
|---|---|---|---|
| 1440px and wider | Expanded navigation rail, multi-column card row, map beside detail card, grid columns fit without horizontal scrolling at primary widths | Writers mark wide layouts for these task surfaces Proposed pending screen inventory confirmation. Task order and text labels stay unchanged from the narrow layout. | Writers state no responsive band for a fixed terminal. Geometry follows unit commissioning records. |
| 1024px to 1439px | Expanded rail, two-column card row, map above detail card, grid scrolls horizontally only past columns that fit the band | Same Proposed rule as the widest band | Same fixed terminal rule |
| 768px to 1023px, tablet band | Rail collapses to icon plus label entries with the selected facet named in text. Cards stack in one column. Filter inputs go full width. Row actions stay labelled text buttons. Writers support ACT-03 review and assignment work and ACT-08 assigned work order review in a tablet browser in this band. | SURF-02 and SURF-03 layouts serve phone and tablet browsers under one responsive rule set. Writers set no separate tablet task set. | Same fixed terminal rule |
| Below 768px | Panels stack in one column. The facet name stays visible in the top bar. Grid content scrolls. Writers state no phone-first office task. | Primary task layouts for SURF-02 and SURF-03. Touch targets hold the floors in A11Y-006: at least 48 by 48dp on phone and PWA surfaces. At 200 percent font scaling, cards grow, labels wrap, actions stack. | Same fixed terminal rule. Kiosk targets hold at least 44 by 44px in the high-contrast theme (A11Y-006). |

Writers apply four cross-band rules. First, document order drives keyboard order in every band (A11Y-002). Second, a realtime update preserves focus, sort, filter values, and any open dialog in every band (A11Y-003). Third, status text travels with the record in the map, the detail view, and the grid row, with no colour-only state (A11Y-004). Fourth, the print invoice view in IA-06 hides the rail, filter inputs, row actions, and the export trigger and keeps invoice number, tenant identity, line items, tax figures, total, and payment status in text.

## 6. Search and filter patterns for office operations

Writers design office search and filter inside IA-03, IA-04, IA-05, IA-07, IA-08, and IA-09. Writers state no global search across tenants. Every query scopes to the tenant resolved from the signed-in session (SEC-001, SEC-017).

| Pattern | Behaviour writers design | Rule source |
|---|---|---|
| Tenant and site context first | The top bar shows tenant context and site context before facet content. A query runs inside the resolved tenant. ACT-01 selects a tenant context before tenant-internal work and holds no tenant-internal landing without selection (SEC-012). | SEC-001, SEC-012, SEC-017; web office design Section 3.1 |
| Filter inputs above map and grid | Zone, locker size, status, charging capability, and security level filters sit above the locker map and the locker grid in IA-03. Each filter carries a visible text label. Each filter states the active value in text. | Web office design Section 3.2; A11Y-004 for text labels |
| Grid as text equivalent | The locker grid carries the same records as the map with status text per row. Keyboard users move cell to cell with arrow keys, activate a row action with Enter, and close a menu or dialog with Escape returning focus to the trigger element. | A11Y-002; web office design Sections 3.2 and 6 |
| Filter state survives realtime patches | Occupancy, health, or alert patches update values in place and preserve focus, active sort, filter values, and any open dialog. An alert change announces through a polite live region and moves focus to no element. | A11Y-003; web office design Section 3.4 |
| Scoped identifier lookup | ACT-12 rental and parcel lookup, ACT-03 exception lookup, and ACT-11 audit search accept a record identifier inside the tenant scope and open the owning record. A foreign tenant identifier returns not_found with no protected content. A token tenant claim that mismatches the path tenant returns tenant_mismatch. | SEC-015, SEC-018 |
| Empty, loading, and stale states | An empty result states the active filter values in text and offers one action to clear filters. Loading holds the rail and the facet heading visible. A dropped realtime connection shows a stale-data message naming the disconnect time with a reconnect action and stops value patching until reconnection succeeds. | A11Y-003; web office design Section 7 |
| Export from a filtered view | Evidence and audit exports state scope in the confirmation dialog text, write an audit record with actor, time, scope, and format, and alter no source record. Billing exports follow the billing facet rules. | SEC-019, SEC-025; PRI-005; web office design Section 3.3 |

Writers mark one item Proposed. A single search box that spans facets inside one tenant remains a design proposal for the screen inventory owner. Writers state no cross-tenant search, no search over credential values, and no search result that exposes a record outside the facet permission for the actor. SEC-026 forbids a problem response from echoing a submitted credential value, and writers apply the same rule to a search echo.

## 7. Empty, loading, error, and denied states in navigation

Each area carries the state set the role needs to recover without leaving the facet. Writers record the full state matrix in the screen inventory sibling document.

| State | Navigation behaviour |
|---|---|
| Loading | The rail, tab bar, destination bar, or attract actions for the surface stay visible. Skeleton blocks or a progress indicator fill the content region. |
| Empty | The area states the empty condition in text and offers the single next action the permission allows, for example start a rental from IA-15 or clear filters in IA-03. |
| Validation and server error | The error sits beside the affected input or task step with a text link to the input label. No state relies on colour alone (A11Y-004). |
| Offline or reconnecting, SURF-02 and SURF-04 | The connectivity state shows in text. Cached reads carry a stale marker. Queued entries show per-entry sync state in IA-14. Door commands follow SEC-009 and writers show the offline words from UX-SURFACE Section 6. |
| Permission denied | The actor receives the denial behaviour for the surface in UX-RBAC Section 5. Navigation hiding alone never counts as the denial. |
| Session expired, SURF-01 | The surface presents a sign-in again dialog. No queued mutation submits automatically after sign-in (SEC-002). |
| Partial success | The area lists each completed step and each pending step in text with the reconciliation action. A door step completes on observed door state only (SAF-001, SAF-002). |

## 8. Native option alternatives, Proposed

Writers record the IA effect of each native option without designing native screens. A sponsor decision for an option triggers an IA amendment under A8 with A12 review.

| Option | IA change if the sponsor records the option | Status |
|---|---|---|
| (b) Native operator application | IA-11 to IA-14 move to a native codebase. Writers retain tab order, task order, text labels, and handover wipe rules and add platform accessibility duties for labels, text scaling, and assistive technology. | Proposed |
| (c) Native recipient application | IA-15 to IA-19 move to a native codebase for account holders. Walk-up recipients retain IA-20 and IA-21 at full strength. | Proposed |
| (d) Native operator and recipient applications | Both IA changes apply. Writers carry three duty sets to assess and test. | Proposed |
| (e) Vendor kiosk UI as the application | IA-20 to IA-22 carry the vendor-owned label per frame. Writers require conformance evidence per vendor UI version before a tenant commitment. IA-01 to IA-10, IA-11 to IA-19, and IA-23 to IA-24 still need LockSys provision outside the vendor UI. | Proposed with lock-in warning |

## 9. Evidence and status note

Writers mark every IA row, landing rule, responsive band, and filter pattern Proposed. Writers record breakpoint values as Proposed tokens from the design tokens restatement and claim no measured screen result. Test evidence for this document: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace IA-01 to IA-10 to the nine office facets and the top bar tenant and site context in the web office design. Writers trace IA-11 to IA-14 to the shift sign-in flow and three tabs in the mobile courier surface design. Writers trace IA-15 to IA-19 to the five destinations in the mobile customer surface design. Writers trace IA-20 to IA-22 to the attract screen, task sessions, and attendant panel in the kiosk design. Writers trace IA-23 to SEC-004 and A11Y-010. Writers trace IA-24 to SEC-005 and SEC-020. Writers trace denied navigation to SEC-011 and SEC-018 and detail the behaviour in the [role navigation permission matrix](role-navigation-permission-matrix.md) (UX-RBAC).

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 05 information architecture IA-01 to IA-24 | Pending A3, A12, and A0 review |
