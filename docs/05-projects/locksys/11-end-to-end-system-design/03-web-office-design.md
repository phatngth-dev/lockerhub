# LockSys Web Office Design: Material 3 Adaptive

Governing standards: ISO 9241-210:2019 governs the human-centred design process. WCAG 2.2 governs accessibility checks. Writers target WCAG 2.2 AA checks and claim no compliance from this document. ISO/IEC 26514:2022 governs the admin guide teams later derive from this design, so writers align office labels, task names, and facet names with the terms an admin guide must reuse. Writers cite the standards register rows in `docs/00-framework/standards-register.md` and record no clause content from memory.

Owner roles: Web Architect and UX Consultant, Material Design 3, acting jointly for this document.

Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Overall status: Proposed. Sponsor approval date: Unknown.

## 1. Purpose and scope

Writers specify the LockSys web office as one Material 3 adaptive surface for administration, operations, finance, audit, and support work. Writers consume the Material 3 role and component baseline in [02-design-systems.md](02-design-systems.md) and the screen-by-screen treatment in [design/docs/m3/office-web.md](../../../../design/docs/m3/office-web.md). Writers map current LockSys values through that baseline and invent no new token value in this document. Writers consume current LockSys sizes, spacing, radius, shadow, component values, and contrast pairs from [design-tokens.json](../../../../design/mockups/design-tokens.json).

Writers verified Material 3 adaptive layout and component rules on 2026-12-15 through Context7 `/websites/m3_material_io` and Firecrawl scrapes of `https://m3.material.io/foundations/layout/breakpoints`, `https://m3.material.io/styles/color/roles`, and `https://m3.material.io/components/navigation-rail/overview`. The retrieved context states five breakpoints, pane counts per breakpoint, navigation rail use on medium through extra-large windows with 3 to 7 destinations, and 26 colour roles in six groups. Writers base every component rule in this document on that retrieval and on [02-design-systems.md](02-design-systems.md).

Writers scope the office actors from Section 2 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md):

| Actor ID | Actor | Office need the design serves | Source |
|---|---|---|---|
| ACT-01 | Platform Admin | Creates tenants; sets feature flags and SLA parameters; suspends, exports, and deletes tenants | SRS Section 3; Section 6.1, FR-001 to FR-007 |
| ACT-02 | Tenant Admin | Manages organization settings, users, billing, and branding for one tenant | SRS Section 3; Section 6.1 and 6.9 |
| ACT-03 | Site Manager | Monitors facility operations; handles exceptions; views occupancy and device dashboards | SRS Section 3; Section 6.2, FR-008 to FR-011 |
| ACT-06 | IT Admin | Manages device checkout and check-in, charging lockers, maintenance schedules, and MDM exchange | SRS Section 3; Section 6.6, FR-031 to FR-036 |
| ACT-07 | Law Enforcement Officer | Registers evidence; maintains custody; exports evidence with its custody chain | SRS Section 3; Section 6.7, FR-037 to FR-042 |
| ACT-08 | Maintenance Technician | Acts on work orders; runs preventive maintenance; consumes parts inventory | SRS Section 3; Section 6.11, FR-061 to FR-066 |
| ACT-09 | Finance Manager | Reviews invoices; manages subscriptions and payment methods; views revenue reports | SRS Section 3; Section 6.9 and 6.10, FR-049 to FR-060 |
| ACT-11 | Security Auditor | Reviews compliance logs, access trails, and audit reports; exports audit evidence | SRS Section 3; Section 6.7, FR-042; SRS Section 7, NFR-013 |
| ACT-12 | Support Agent | Handles customer issues; tracks resolutions; manages escalation to Site Manager or Technician | SRS Section 3; Section 6.5, FR-030; Section 6.12 |

Writers exclude ACT-04 End User, ACT-05 Courier, and ACT-10 Hardware Integrator from the office actor set. Writers assign ACT-04 to the mobile customer app and kiosk designs, ACT-05 to the mobile courier app and kiosk designs, and ACT-10 to the CLI and platform API designs. Writers assign ASTAKE-INT-01, the API integrator role marked Assumption in [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 2, no office session and no office screen.

Writers place the office in the runtime context of Sections 4 and 5 of [sad.md](../03-architecture/sad.md). The SAD routes tenant administrators and site operators through the web browser, authenticates and resolves the tenant before any module handler runs, hosts all 15 modules behind that boundary in one modular monolith, stores tenant data in PostgreSQL under row-level security, caches access material in Redis, and carries device telemetry over the MQTT broker. Writers keep the office a client of the platform API. Writers grant the office no direct database, broker, or device access.

Writers state scope out here: customer rental self-service screens, courier deposit screens, kiosk credential screens, CLI screens, and device firmware screens. The customer web rental screen uses the same Material 3 adaptive system at phone breakpoints where the story opens a narrow browser.

## 2. Information architecture

Writers build one left navigation rail for every office screen at Medium and larger breakpoints. Writers fill the rail with `surface-container` and mark the selected facet with the primary pair, a pill indicator, an icon, and a text label, never with colour alone. Writers switch to a navigation bar or modal expanded navigation rail at Compact breakpoints and never show both navigation patterns at once. Writers keep nine facets in a fixed order across roles. Writers hide a facet from an actor who lacks permission for that facet and writers still enforce the same permission in the platform API. Section 4 states the permission per actor.

| Facet | Purpose writers design for the facet | Primary actors | FR trace |
|---|---|---|---|
| Dashboard | Shows occupancy per zone, device health, and active alerts, and receives pushed updates under FR-009 | ACT-01, ACT-02, ACT-03, ACT-06, ACT-08, ACT-09, ACT-11, ACT-12 | FR-008 to FR-011 in `docs/05-projects/locksys/modules/facilities.md`; FR-009 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.2 |
| Facilities and lockers | Manages the Site, Zone, LockerBank, and LockerUnit hierarchy; shows each locker telemetry state; tracks ADA compliance per facility | ACT-01, ACT-02, ACT-03, ACT-06, ACT-08 read state | FR-008, FR-010, FR-011 in `docs/05-projects/locksys/modules/facilities.md` |
| Rentals and assignments | Oversees locker assignments, subscription-backed reservations, day-use expiries, and manual overrides with a recorded reason | ACT-02, ACT-03, ACT-09, ACT-12 | FR-012 to FR-017 in `docs/05-projects/locksys/modules/assignment-engine.md`; FR-049 to FR-054 in `docs/05-projects/locksys/modules/rentals.md` |
| Parcels oversight | Tracks pre-registered, deposited, held, overdue, returned, and damage-claim parcels, and starts return-to-sender handling | ACT-03, ACT-12, ACT-02 read | FR-025 to FR-030 in `docs/05-projects/locksys/modules/parcels.md` |
| Billing and plans | Manages payment methods, monthly invoices with tax figures and PDF download, subscription and usage billing, plan definitions, and revenue reporting | ACT-02, ACT-09, ACT-01 read cross-tenant | FR-055 to FR-060 in `docs/05-projects/locksys/modules/billing.md`; FR-085 to FR-090 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.15 |
| Maintenance | Creates work orders with priority and photos, assigns technicians, schedules visits, tracks parts, records history and cost, and schedules preventive maintenance | ACT-03, ACT-08, ACT-02, ACT-06, ACT-01 cross-tenant | FR-061 to FR-066 in `docs/05-projects/locksys/modules/maintenance.md` |
| Evidence | Registers evidence, shows the custody timeline and immutable audit view, enforces clearance, and exports the record with its custody chain | ACT-07, ACT-11, and cleared admins only under Section 4 | FR-037 to FR-042 in `docs/05-projects/locksys/modules/evidence.md` |
| Identity and access | Registers users, authenticates users, manages profiles, roles, and permissions, enforces MFA, and federates SSO | ACT-02 for one tenant, ACT-01 for tenant provisioning, ACT-11 read audit trails | FR-073 to FR-078 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.13 |
| Settings | Creates and suspends tenants, applies branding, feature flags, and SLA parameters, and manages integration settings | ACT-01, ACT-02 for own tenant settings | FR-001 to FR-007 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.1; FR-079 to FR-084 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.14 |

Writers label the two meanings inside Rentals and assignments in the screen text itself. Writers title the panel "Locker assignments" for FR-012 to FR-017 work and title the panel "Tenant subscriptions" for FR-049 to FR-054 plan work. Writers follow the naming-risk flag in Section 4 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md) and never label a tenant plan screen as a locker booking screen.

## 3. Screen designs

Writers specify two new office frames in this document. Frame W1 specifies the dashboard. Frame W2 specifies the locker map and rental operations view. Writers keep the existing frames M1, M2, M10, M11, and M12 as content sources. Writers map that existing content into Material 3 components in Section 3.3 and writers do not restyle an M frame into a W frame, following Section 8 of [02-design-systems.md](02-design-systems.md).

### 3.1 Frame W1: Dashboard

Writers build W1 from the M1 tenant admin dashboard content: facilities, locker banks, and alarms for ACT-02 and ACT-03, traced to FR-008 and FR-009 in [screen inventory](../../../../design/docs/screen-inventory.md). Writers add the telemetry alert path from FR-010 and the revenue summary only for ACT-09. Writers structure W1 as follows:

- Writers place the expanded navigation rail on the left and the tenant and site context in the top app bar. Writers read the tenant context from the authenticated JWT claim through the tenant resolver, following Section 4 and Section 5 of [sad.md](../03-architecture/sad.md).
- Writers place one summary card row on `surface-container-low` for occupancy per zone, device health, and active alert count. Each card uses the 16dp large corner shape.
- Writers place a zone data table on `surface-container-lowest` under the summary row. Writers show zone, locker count, occupied count, occupancy percentage, device health text, and active alert count per row. Writers keep row actions as text or tonal buttons with visible labels.
- Writers place an active alert banner in an error container or warning container between the summary row and the table when a threshold breach exists. Writers state the alert in text with the affected zone or locker identity and a filled button that opens the related facility or work order view.

### 3.2 Frame W2: Locker map and rental operations

Writers build W2 from the M2 facility locker map content: the locker map, the locker detail panel, and the out-of-service state for ACT-02 and ACT-03, traced to FR-008, FR-010, and FR-011 in [screen inventory](../../../../design/docs/screen-inventory.md). Writers add assignment oversight from FR-012 to FR-017 because operators resolve assignment exceptions on the same locker record. Writers structure W2 as follows:

- Writers use a two-pane adaptive layout on Large and Extra-large breakpoints: locker map card on the left and detail card on the right. On Expanded and below, writers stack the detail card below the map. Writers show locker identity, parent Site, Zone, and LockerBank, size, charging capability, security level, current assignment, telemetry state text, ADA compliance text, and maintenance state text in the detail card.
- Writers keep the out-of-service text label on the map cell, in the detail card, and in the table equivalent. Writers never encode the out-of-service state with colour alone.
- Writers place filter chips and an outlined search field for zone, locker size, status, charging capability, and security level above the map and the locker table. Writers bind the default outline to `md.sys.color.outline`, and the focus ring to the primary or focus role pair, following Section 3 of [02-design-systems.md](02-design-systems.md).
- Writers place the accessible locker table under the map. Writers use the table as the text equivalent of the map. Section 6 states the table keyboard and text-alternative rules.
- Writers open a Material 3 dialog at 28dp radius for manual override. Writers require a reason field in the dialog, state the original assignment and the new assignment in the dialog body, and name the notify-affected-users outcome in the confirmation text, traced to FR-017.

### 3.3 Mapping existing frames into Material 3 components

Writers apply Section 6 of [02-design-systems.md](02-design-systems.md) to every row. Writers style primary actions with the primary and on-primary pair, fill cards with surface-container roles, place dialogs on the highest tonal container with a scrim, bind input states to outline and error roles, and bind banner intent to error-container, warning, or extended info roles.

| Existing frame | Content writers carry into the office | Material 3 components writers apply | FR trace |
|---|---|---|---|
| M1 dashboard | Facilities, locker banks, alarms; occupancy per zone; device health; active alerts | Navigation rail; summary cards; data table; alert banner; filled and tonal row buttons | FR-008, FR-009 |
| M2 locker map | Locker map; locker detail; out-of-service state; ADA parameters | Two-pane map and detail card; filter chips and search field; locker table; override dialog with reason field | FR-008, FR-010, FR-011; FR-017 for override |
| M2 locker detail, IT asset checkout reuse | IT asset oversight: the web office watches checkout state, charging state, and check-in state for ACT-06 under Journey E in `01-discovery-ba-domain.md` Section 5.5 | Detail card; locker table with checkout and charging status text; status chips paired with text | FR-031 to FR-036 in `docs/05-projects/locksys/modules/it-assets.md`; FR-032, FR-033, FR-034 |
| M10 billing | Plans, invoices, usage charges; payment methods; revenue reporting | Plan cards; invoice and usage tables with state chips; payment-failure banner; plan-change dialog; validated payment field handed to the provider flow | FR-055 to FR-060; FR-085 to FR-090 |
| M11 maintenance | Work orders; technician assignment; scheduling; parts; history | Work-order table with priority chips; assignment dialog; photo input area; scheduling-conflict banner; parts and history cards | FR-061 to FR-066 |
| M12 evidence and audit | Custody timeline; audit view; admin-only marker; export | Admin-only chip in header; custody timeline card; audit table; export confirmation dialog; PDF, CSV, and JSON buttons; no edit or delete button | FR-037 to FR-042 |

Writers state the billing handoff rule explicitly. Writers accept payment method entry only through the validated flow that FR-055 and FR-057 require, with provider-held card data and payment references only (PCI scope outcome UNKNOWN pending the A12 assessment per COM-PAY Section 3.1). Writers show a failed payment as an error-container banner with text instruction to update the payment method, following the payment failure handling in Section 6.6 of [sad.md](../03-architecture/sad.md).

Writers state the evidence restriction explicitly. Writers render no edit or delete action on the M12 custody timeline or audit view because FR-042 forbids modification of a logged event. Writers log every export action under FR-040 and writers show the export confirmation dialog text that states the export enters the audit trail.

### 3.4 Real-time updates on W1 and W2

Writers implement FR-009 as a SignalR push pattern. Writers cite the SignalR real-time tier in Section 5 of [sad.md](../03-architecture/sad.md), which pushes dashboard updates to connected web clients, and the telemetry threshold path in Section 6.2 of the same document, which alerts operators on a threshold breach. Writers apply the pattern as follows:

1. The office opens one SignalR connection per signed-in session after authentication and tenant resolution.
2. The platform pushes occupancy, device health, and alert changes for the resolved tenant. The office patches the affected card values and table rows in place.
3. The office preserves keyboard focus, the active sort, the active filter values, and any open dialog during a patch. Writers never rebuild the focused row under the operator.
4. The office announces alert changes through a polite live region and never moves focus to an alert. Section 6 states the screen-reader rule.
5. The office reconciles pushed values on the 30-second refresh cycle stated in the FR-009 acceptance criteria in `docs/05-projects/locksys/modules/facilities.md`. Writers mark the reconciliation cadence Proposed because the FR set states both WebSocket updates and the 30-second refresh without stating the combined mechanism.
6. The office treats a dropped SignalR connection as stale data. Section 7 states the stale-data banner and reconnect behaviour.

## 4. Role-based views

Writers gate every facet and every mutating action through the identity rules in FR-073 to FR-078: user registration under FR-073, authentication under FR-074, profile management under FR-075, role and permission management with immediate effect under FR-076, MFA under FR-077, and SSO federation under FR-078, each in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.13. Writers trace the platform mechanism to JWT with MFA under ADR-010 and RBAC under ADR-011 in Sections 5, 8, and 10 of [sad.md](../03-architecture/sad.md). Writers take the tenant identity from the JWT claim and scope every office query to that tenant under row-level security.

Writers state one enforcement rule for the whole office. Writers hide facets and actions the signed-in actor lacks, and writers treat hiding as presentation only. The platform API enforces every permission decision and returns HTTP 403 on a clearance failure, following FR-039 for evidence access in `docs/05-projects/locksys/modules/evidence.md`.

| Actor | Visible facets | Actions writers allow | Actions writers deny or limit |
|---|---|---|---|
| ACT-01 Platform Admin | Dashboard, Facilities and lockers, Billing and plans read, Maintenance cross-tenant, Identity and access for provisioning, Settings | Create, suspend, export, and delete tenants; set branding, feature flags, and SLA parameters under FR-001 to FR-007 | Act inside a tenant only under a selected tenant context; never bypass tenant isolation |
| ACT-02 Tenant Admin | Dashboard, Facilities and lockers, Rentals and assignments, Parcels oversight read, Billing and plans, Maintenance, Identity and access, Settings for own tenant | Manage hierarchy FR-008; manage users and roles FR-073 to FR-078; manage own tenant billing FR-055 to FR-060; set maintenance policies FR-061 to FR-066 | Reach no other tenant data; reach no Evidence custody detail without an evidence grant under FR-039 |
| ACT-03 Site Manager | Dashboard, Facilities and lockers, Rentals and assignments, Parcels oversight, Maintenance | Monitor occupancy and alerts FR-009; create and assign work orders FR-061, FR-062; start return-to-sender FR-029; override assignments with reason FR-017 | Edit no custody record; export no evidence record |
| ACT-06 IT Admin | Dashboard device health, Facilities and lockers charging state, Maintenance scheduling | Manage charging locker state and maintenance schedules under FR-031 to FR-036 and FR-063, FR-066 | Manage no tenant billing and no user roles |
| ACT-07 Law Enforcement Officer | Dashboard evidence lockers, Facilities and lockers evidence assignment read, Evidence | Register evidence FR-037; maintain custody FR-038; export evidence with custody chain FR-040 | Modify no logged custody event under FR-042; reach no billing or identity administration |
| ACT-08 Maintenance Technician | Dashboard alerts, Facilities and lockers locker state read, Maintenance | Act on assigned work orders FR-061 to FR-066; consume parts FR-064; close work with history FR-065 | Assign no other technician work order unless a Site Manager grant allows assignment; reach no evidence or billing facet |
| ACT-09 Finance Manager | Dashboard revenue summary, Rentals and assignments subscription read, Billing and plans | Review invoices FR-056; manage payment methods FR-055; review subscription and usage billing FR-058, FR-059; export revenue reports FR-060; define plans FR-085 to FR-090 | Change no locker assignment and no user role |
| ACT-11 Security Auditor | Dashboard alerts read, Evidence audit read, Identity and access audit read | Review compliance logs and access trails; export audit evidence under FR-042 and NFR-013 | Modify no audit record and no custody record under FR-042 |
| ACT-12 Support Agent | Dashboard read, Rentals and assignments lookup, Parcels oversight | Handle customer issues and damage claims FR-030; track resolutions; escalate to ACT-03 or ACT-08 | Approve no refund or billing change; reach no evidence custody detail |

Writers apply the M12 admin-only rule as a clearance gate, not as a label alone. Writers show the Evidence facet only to ACT-07, ACT-11, and an ACT-01 or ACT-02 administrator who holds an evidence clearance grant under FR-076 and FR-039. Writers render the words "Admin only" in the Evidence facet header and in the M12-derived screen header, following the admin-only marker rule in [screen inventory](../../../../design/docs/screen-inventory.md). Writers deny a clearance failure with HTTP 403, send the security alert FR-039 requires, and show a denial banner that names the denial without naming custody content. Writers record the actor-to-grant mapping as Proposed because the FR set states role-based access and clearance validation under FR-039 and states no named office grant list.

Writers carry one label conflict forward. The billing module names a Finance Admin persona and relates that persona to ACT-09 in `docs/05-projects/locksys/modules/billing.md` Actors. Writers grant the billing actions in the table to ACT-09 only and writers ask the Business Analyst to confirm the single finance role name before the admin guide freezes screen labels.

## 5. Responsive and adaptive behavior

Writers design the office adaptive to the verified Material 3 breakpoints. Writers consume the current LockSys breakpoint tokens from Section 4 of [design-tokens.json](../../../../design/mockups/design-tokens.json): mobile 320px, tablet 768px, desktop 1024px, and desktop-xl 1440px. Writers set the primary mockup canvas at 1440 by 900px in Section 8 and treat 1024px as the smallest full office layout.

| Width band | Material 3 breakpoint | Writers adapt the office as follows |
|---|---|---|
| 1600px and wider | Extra-large | Writers show the expanded navigation rail; a two-pane map and detail layout on W2; up to three panes where a detail and audit trail sit together; table columns fit without horizontal scrolling |
| 1200px to 1599px | Large | Writers show the expanded navigation rail; a two-pane map and detail layout on W2; a multi-column card row; table columns fit at 1440px |
| 840px to 1199px | Expanded | Writers show the collapsed or modal expanded navigation rail; the map above the detail card on W2; a two-column card row; table horizontal scrolling only beyond fitted columns |
| 600px to 839px | Medium | Writers show a navigation rail or navigation bar; stack cards in one column; keep filters full width; keep row actions as labelled buttons; support ACT-03 review and ACT-08 assigned work order review |
| Under 600px | Compact | Writers switch to a navigation bar or modal expanded rail; stack every panel in one column; keep the facet name visible in the top app bar; keep tables scrollable. Writers state no phone-first office task because the office serves desktop-class operator work |

Writers set comfortable density as the office default and allow compact density only inside table rows for pointer input, following Section 6 of [02-design-systems.md](02-design-systems.md). Writers keep button targets at least 24 CSS pixels for pointer use and at least 48 by 48dp where the surface is touch-capable, following the Material 3 touch target rule.

Writers specify a print invoice view for the Billing and plans facet. Writers print the invoice card and invoice table from M10 content, hide the navigation rail, filters, row action buttons, and the export dialog trigger in print, and keep invoice number, tenant identity, line items, tax figures, total, and payment status in text. Writers trace the print view to FR-056 monthly invoices with PDF download and tax calculations in `docs/05-projects/locksys/modules/billing.md`. Writers reuse the same invoice content for the PDF download and the browser print view so the operator reads one invoice record in both outputs.

## 6. Accessibility design

Writers target WCAG 2.2 AA checks on every office screen and claim no compliance from this document. Writers run the checks per screen type and record results in verification artifacts. Writers restate the contrast pairs from Section 7 of [design-tokens.json](../../../../design/mockups/design-tokens.json) and copy every ratio from that source.

| Element | Foreground | Background | Ratio in source | Requirement in source | Status writers carry |
|---|---|---|---|---|---|
| Body text | Neutral 700 #374151 | White #FFFFFF | 10.4:1 | At least 4.5:1 | Proposed |
| Secondary text | Neutral 500 #6B7280 | White #FFFFFF | 5.9:1 | At least 4.5:1 | Proposed |
| Primary button | White #FFFFFF | Primary #1E40AF | 8.6:1 | At least 4.5:1 | Proposed |
| Error text | Error #DC2626 | White #FFFFFF | 5.6:1 | At least 4.5:1 | Proposed |
| Link text | Primary #1E40AF | White #FFFFFF | 8.6:1 | At least 4.5:1 | Proposed |
| Input border | Neutral 200 #E5E7EB | White #FFFFFF | 1.5:1 | At least 3:1 for UI components, flagged in source as needing the focus state | Proposed, fails the stated requirement, carry OD-07 from [02-design-systems.md](02-design-systems.md) Section 9 |
| Focus indicator | Primary #3B82F6 | White #FFFFFF | 5.0:1 | At least 3:1 | Proposed |

Writers verified Material 3 navigation and role guidance on 2026-12-15 through Context7 `/websites/m3_material_io` and Firecrawl scrapes of `https://m3.material.io/foundations/layout/breakpoints`, `https://m3.material.io/styles/color/roles`, and `https://m3.material.io/components/navigation-rail/overview`. Writers use tables for column-structured records and lists for single-column records, and keep a text equivalent for every map or chart.

| Screen type | Writers apply these checks |
|---|---|
| Dashboard W1, cards and charts | Writers give every chart card a text heading, a one-sentence text summary that states the values the chart draws, and a "View data as table" button that opens the same values in a table. Writers pair every status colour with a text label. Writers announce pushed alert changes in a polite live region and never move focus. |
| Data tables, W2 locker grid, billing, maintenance, evidence audit | Writers keep header text, row text, and separators on on-surface and outline-variant roles. Writers make sort controls buttons inside header cells with a text name for the active sort. Writers support arrow-key movement between cells, Enter activation on the focused row action, and Escape return from an open row menu to the row. Writers keep every row action as a button with a visible label that names the target record. |
| Locker map W2 | Writers treat the locker table as the text equivalent of the map. Writers name each map locker region with locker identity and status text and writers keep the out-of-service text label in the map, the detail card, and the table row. |
| Forms and dialogs, override, assignment, export, settings | Writers trap focus inside every dialog at 28dp radius, close the dialog on Escape, and return focus to the trigger button. Writers place field error text beside the affected input and link the input label to the error text. Writers never remove the visible focus indicator and writers keep the 2px focus outline value from Section 6 of [design-tokens.json](../../../../design/mockups/design-tokens.json) until the generated theme states a focus stroke value. |

Writers apply four cross-screen rules to every office screen:

- Writers keep a visible focus indicator on every interactive element in keyboard order and writers never encode locker status, alarm state, custody state, or payment state with colour alone.
- Writers keep every target at least 24 CSS pixels in each dimension for pointer use, following Section 7 of [02-design-systems.md](02-design-systems.md), and writers use 48 by 48dp where the row is touch-capable.
- Writers give the navigation rail a navigation landmark name, give the main panel one heading level 1 per screen, and give every icon-only control a text alternative. Writers keep row action buttons labelled in text, so no office task depends on an unlabelled icon.
- Writers honour the reduced-motion rule that Section 5 of [design-tokens.json](../../../../design/mockups/design-tokens.json) cites from EXPERIENCE.md and writers disable skeleton shimmer motion under reduced motion.

## 7. Offline and error states

Writers state the online office posture from Section 3 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md): the web office runs online, the dashboard pushes updates over WebSocket under FR-009, and offline office work carries status Unknown. Writers design no offline editing, no offline queue, and no cached tenant data for disconnected work in this document. Writers mark any later offline office claim Unknown until a source states the behaviour.

Writers bind every office error presentation to Material 3 error, warning, and extended info containers with paired text heading and left icon. Writers render errors on `error-container` with `on-error-container`, warnings on the warning pair, success on the success pair, and information on the info pair. Writers map those intents onto banners and snackbars in Section 3.

| State | Writers present the state as follows |
|---|---|
| Loading | Writers show Neutral 200 skeleton blocks with shimmer and a progress indicator for the dashboard region, following Section 6 of [design-tokens.json](../../../../design/mockups/design-tokens.json). Writers keep the navigation rail and facet heading visible during load and writers hold the FR-009 target of a dashboard load within 2 seconds for 1,000 lockers as a Proposed acceptance measure. Writers remove shimmer under reduced motion. |
| Stale data after a SignalR drop | Writers show an information banner that names the disconnect time, states that values no longer update, and offers a Reconnect button. Writers stop patching cards and table rows until reconnection succeeds and writers refresh every visible value on reconnect. |
| Field validation error | Writers show error text beside the affected input, move the summary banner to the top of the form region, and keep every entered value in the input controls. Writers name the failed field in the summary text. |
| Permission denial | Writers show a denial banner without protected content. Writers apply the FR-039 pattern for evidence denial: the platform returns HTTP 403 and sends a security alert, and the office shows no custody data in the denial state. |
| Payment failure | Writers show the FR-057 failed payment state with text instruction to update the payment method, following Section 6.6 of [sad.md](../03-architecture/sad.md). Writers keep the invoice record readable in the failure state. |
| Empty result | Writers show an empty-state card that names the active filters and offers a button that clears the filters. Writers state the zero result in text and writers never render a blank table body without explanation. |

Writers specify the session expiry re-authentication pattern as follows. Writers state no session duration value because no source states one and writers mark the duration Unknown.

1. The office detects an authentication failure on any API response or on SignalR reconnection.
2. The office stops SignalR patching, keeps the current screen values visible, and opens a re-authentication dialog at 28dp radius. Writers place the dialog on the highest surface container with a scrim and trap focus inside the dialog.
3. The dialog states that the session expired, names the tenant context, and offers a Sign in again button. The dialog submits no mutating action automatically.
4. The operator completes authentication under FR-074, including the MFA challenge under FR-077 where the tenant requires MFA.
5. The office returns focus to the control that held focus before the dialog opened, restores the route, and refreshes the visible facet data. The operator reviews any pending form values and submits by an explicit button press.

## 8. Mockup frame plan

Writers specify content only in this section. Writers draw no frame in this document. The mockup phase draws W1 and W2 from these specifications at 1440 by 900px. Writers take the 1440px width from the large desktop breakpoint band and from Section 4 of [design-tokens.json](../../../../design/mockups/design-tokens.json) and writers propose the 900px height as the office frame height for the mockup phase.

| Frame | Canvas | Material 3 sections writers draw, in layout order | Content writers place in each section | Source FRs and actors |
|---|---|---|---|---|
| W1 Dashboard | 1440 by 900px | Navigation rail; top app bar with tenant and site context; summary card row; alert banner region; zone and locker-bank table; chart card with text summary and table button | Occupancy per zone; device health text; active alert count and alert text with affected zone or locker; zone rows with locker count, occupied count, occupancy percentage, health text, and alert count; one threshold alert example drawn from the FR-010 path | FR-008, FR-009, FR-010; ACT-02, ACT-03 primary, ACT-01, ACT-06, ACT-08, ACT-11, ACT-12 role variants |
| W2 Locker map and rental operations | 1440 by 900px | Navigation rail; top app bar with tenant and site context; filter chip and search row; locker map pane; locker detail card; locker table; manual override dialog drawn in open state beside the detail card | Zone, size, status, charging, and security filters; map lockers with status text labels including one out-of-service locker; detail fields for parent hierarchy, size, charging, security level, assignment, telemetry state, ADA text, and maintenance state; table rows matching the map lockers; override dialog with original assignment, new assignment, reason field, and notify confirmation text | FR-008, FR-010, FR-011, FR-012 to FR-017; ACT-02, ACT-03 primary, ACT-06 charging state, ACT-08 locker state read |

Writers direct the mockup phase to draw five states for each frame: the default state with data, the active alert state, the empty filter result state, the loading skeleton state, and the wide desktop state at the full 1440px canvas. Writers direct the mockup phase to draw the W2 override dialog open in the primary W2 frame and writers direct the mockup phase to record every icon choice as an Assumption, following Section 6 of [design-tokens.json](../../../../design/mockups/design-tokens.json).

Writers keep M12 content out of W1 and W2. Writers draw the evidence custody and audit screens in the mockup phase from the M12 mapping in Section 3.3 under the admin-only marker and the clearance gate in Section 4.

## Traceability and status note

Writers trace office actors ACT-01, ACT-02, ACT-03, ACT-06, ACT-07, ACT-08, ACT-09, ACT-11, and ACT-12 to Section 2 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md) and to `docs/05-projects/locksys/01-requirements/srs.md` Section 3. Writers trace the surface posture and the online statement to Section 3 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md). Writers trace every Material 3 role and component rule to [02-design-systems.md](02-design-systems.md) and the [office screen details](../../../../design/docs/m3/office-web.md). Writers trace current LockSys token values, component values, breakpoints, and contrast ratios to Sections 1 to 7 of [design-tokens.json](../../../../design/mockups/design-tokens.json). Writers trace frame content to M1, M2, M10, M11, and M12 rows in [screen inventory](../../../../design/docs/screen-inventory.md). Writers trace the context, container, SignalR, authentication, RBAC, and payment-failure patterns to Sections 4, 5, 6, 8, and 10 of [sad.md](../03-architecture/sad.md).

Writers trace the facet FR ranges as follows: Dashboard and Facilities and lockers to FR-008 to FR-011 in `docs/05-projects/locksys/modules/facilities.md`; Rentals and assignments to FR-012 to FR-017 in `docs/05-projects/locksys/modules/assignment-engine.md` and FR-049 to FR-054 in `docs/05-projects/locksys/modules/rentals.md`; Parcels oversight to FR-025 to FR-030 in `docs/05-projects/locksys/modules/parcels.md`; Billing and plans to FR-055 to FR-060 in `docs/05-projects/locksys/modules/billing.md` and FR-085 to FR-090 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.15; Maintenance to FR-061 to FR-066 in `docs/05-projects/locksys/modules/maintenance.md`; Evidence to FR-037 to FR-042 in `docs/05-projects/locksys/modules/evidence.md`; Identity and access to FR-073 to FR-078 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.13; Settings to FR-001 to FR-007 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.1 and FR-079 to FR-084 in Section 6.14 of the same file.

Writers trace every external Material 3 fact to Context7 `/websites/m3_material_io` and Firecrawl retrievals on 2026-12-15:

- Context7 `/websites/m3_material_io`: token classes, colour role groups, type scale sets, shape corners 4/8/12/16/28dp, tonal surface container roles, and navigation rail use with 3 to 7 destinations.
- https://m3.material.io/foundations/layout/breakpoints: Compact under 600dp, Medium 600 to 839dp, Expanded 840 to 1199dp, Large 1200 to 1599dp, Extra-large 1600dp and above; pane counts and navigation component choice.
- https://m3.material.io/styles/color/roles: 26 standard roles in six groups, paired `on` roles, and container use.
- https://m3.material.io/components/navigation-rail/overview: navigation rail for medium through extra-large windows with 3 to 7 destinations and optional FAB.

Writers mark every screen rule, role mapping, responsive rule, and mockup specification in this document Proposed. Writers mark the session duration Unknown, offline office work Unknown, and the actor-to-evidence-grant mapping Proposed. Writers carry the input border contrast failure forward as OD-07 from [02-design-systems.md](02-design-systems.md) Section 9 and writers claim no WCAG 2.2 compliance from this document. Writers drew no mockup frame for this document. Approval record: none. Approver: Unknown. Date: 2026-12-15.
