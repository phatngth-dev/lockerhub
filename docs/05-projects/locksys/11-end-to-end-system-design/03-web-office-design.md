# LockSys Web Office Design: Fluent 2

Governing standards: ISO 9241-210:2019 governs the human-centred design process. WCAG 2.2 governs accessibility checks. Writers target WCAG 2.2 AA checks and claim no compliance from this document. ISO/IEC 26514:2022 governs the admin guide teams later derive from this design, so writers align office labels, task names, and facet names with the terms an admin guide must reuse. Writers cite the standards register rows in `docs/00-framework/standards-register.md` and record no clause content from memory.

Owner roles: Web Architect and UX Consultant, Microsoft Fluent 2, acting jointly for this document.

Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Overall status: Proposed. Sponsor approval date: Unknown.

## 1. Purpose and scope

Writers specify the LockSys web office as one desktop-first Fluent 2 surface for administration, operations, finance, audit, and support work. Writers consume the Fluent 2 token and component baseline in Section 2 of [02-design-systems.md](02-design-systems.md). Writers map current LockSys values through that baseline and invent no new token value in this document. Writers consume current LockSys sizes, spacing, radius, shadow, component values, and contrast pairs from [design-tokens.md](../../../../design/mockups/design-tokens.json).

Writers retrieved the Fluent 2 get-started design page on 2026-12-15 (https://fluent2.microsoft.design/get-started/design). The page states that the Fluent 2 UI kits contain design assets that map to the code libraries and that the Fluent 2 design language file houses global and alias styling variables for colour, stroke width, corner radius, spacing, and size tokens for web and mobile. Writers use that statement only to justify the design-to-code handoff posture in Section 8. Writers base every token name and component rule in this document on Section 2 of [02-design-systems.md](02-design-systems.md) and on [design-tokens.md](../../../../design/mockups/design-tokens.json).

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

Writers state scope out here: customer rental self-service screens, courier deposit screens, kiosk credential screens, CLI screens, and device firmware screens. Writers state the customer web rental frame M3 tension from Section 1 of [02-design-systems.md](02-design-systems.md) as an open decision for the UI Designer and do not design the customer-facing treatment of M3 in this document.

## 2. Information architecture

Writers build one left Navigation rail for every office screen. Writers fill the rail with neutral background and brand foreground aliases and mark the selected facet with icon plus text label, never with colour alone, following Section 2.3 of [02-design-systems.md](02-design-systems.md). Writers keep nine facets in a fixed order across roles. Writers hide a facet from an actor who lacks permission for that facet and writers still enforce the same permission in the platform API. Section 4 states the permission per actor.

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

Writers specify two new office frames in this document. Frame W1 specifies the dashboard. Frame W2 specifies the locker map and rental operations view. Writers keep the existing frames M1, M2, M10, M11, and M12 as content sources. Writers map that existing content into Fluent components in the table in Section 3.3 and writers do not restyle an M frame into a W frame, following Section 6 of [02-design-systems.md](02-design-systems.md).

### 3.1 Frame W1: Dashboard

Writers build W1 from the M1 tenant admin dashboard content: facilities, locker banks, and alarms for ACT-02 and ACT-03, traced to FR-008 and FR-009 in [screens-reference.md](../../../../design/docs/screen-inventory.md). Writers add the telemetry alert path from FR-010 and the revenue summary only for ACT-09. Writers structure W1 as follows:

- Writers place the Navigation rail on the left and the tenant and site context in the top bar. Writers read the tenant context from the authenticated JWT claim through the tenant resolver, following Section 4 and Section 5 of [sad.md](../03-architecture/sad.md).
- Writers place one summary Card row for occupancy per zone, device health, and active alert count. Writers bind each Card to the neutral background alias group and neutral stroke token from Section 2.3 of [02-design-systems.md](02-design-systems.md).
- Writers place a zone DataGrid under the summary row. Writers show zone, locker count, occupied count, occupancy percentage, device health text, and active alert count per row. Writers keep row actions as text buttons with visible labels.
- Writers place an active alerts MessageBar region between the summary row and the DataGrid when a threshold breach exists. Writers state the alert in text with the affected zone or locker identity and a Button that opens the related facility or work order view.

### 3.2 Frame W2: Locker map and rental operations

Writers build W2 from the M2 facility locker map content: the locker map, the locker detail panel, and the out-of-service state for ACT-02 and ACT-03, traced to FR-008, FR-010, and FR-011 in [screens-reference.md](../../../../design/docs/screen-inventory.md). Writers add assignment oversight from FR-012 to FR-017 because operators resolve assignment exceptions on the same locker record. Writers structure W2 as follows:

- Writers place the locker map in the main panel and the locker detail Card beside the map. Writers show locker identity, parent Site, Zone, and LockerBank, size, charging capability, security level, current assignment, telemetry state text, ADA compliance text, and maintenance state text in the detail Card.
- Writers keep the out-of-service text label on the map and in the detail Card. Writers never encode the out-of-service state with colour alone.
- Writers place filter Inputs for zone, locker size, status, charging capability, and security level above the map and the locker DataGrid. Writers bind the default Input border to a neutral stroke token, the hover border to a stronger neutral stroke token, and the focus and error states to brand and error palette aliases, following Section 2.3 of [02-design-systems.md](02-design-systems.md).
- Writers place the accessible locker DataGrid under the map. Writers use the grid as the text equivalent of the map. Section 6 states the grid keyboard and text-alternative rules.
- Writers open a Dialog for manual override. Writers require a reason Input in the Dialog, state the original assignment and the new assignment in the Dialog body, and name the notify-affected-users outcome in the confirmation text, traced to FR-017.

### 3.3 Mapping existing frames into Fluent components

Writers apply the component rules in Section 2.3 of [02-design-systems.md](02-design-systems.md) to every row. Writers style primary actions with the brand background alias group, fill Cards with the neutral background alias group, place Dialogs on the overlay alias group with focus trap and Escape close, and bind every Input state to the alias groups named in Section 3.2. Writers bind MessageBar intent styling to the error banner tokens in Section 6 of [design-tokens.md](../../../../design/mockups/design-tokens.json) until the generated Fluent theme states component values.

| Existing frame | Content writers carry into the office | Fluent components writers apply | FR trace |
|---|---|---|---|
| M1 dashboard | Facilities, locker banks, alarms; occupancy per zone; device health; active alerts | Card summary row; zone DataGrid; alert MessageBar; text Button row actions | FR-008, FR-009 |
| M2 locker map | Locker map; locker detail; out-of-service state; ADA parameters | Map panel; detail Card; filter Inputs; locker DataGrid; override Dialog with reason Input | FR-008, FR-010, FR-011; FR-017 for override |
| M2 locker detail, IT asset checkout reuse | IT asset oversight: the web office watches checkout state, charging state, and check-in state for ACT-06 under Journey E in `01-discovery-ba-domain.md` Section 5.5 | Detail Card; locker DataGrid with checkout and charging status text | FR-031 to FR-036 in `docs/05-projects/locksys/modules/it-assets.md`; FR-032, FR-033, FR-034 for checkout, check-in, and charging state |
| M10 billing | Plans, invoices, usage charges; payment methods; revenue reporting | Plan and invoice DataGrid; usage and revenue Cards; payment-failure MessageBar; plan-change confirmation Dialog; validated payment method Input handed to the payment provider flow | FR-055 to FR-060; FR-085 to FR-090 |
| M11 maintenance | Work orders; technician assignment; scheduling; parts; history | Work order DataGrid; assignment Dialog; priority and photo Inputs; scheduling-conflict MessageBar; parts and history Cards | FR-061 to FR-066 |
| M12 evidence and audit | Custody timeline; audit view; admin-only marker; export | Custody timeline DataGrid; audit DataGrid; admin-only MessageBar; export confirmation Dialog; PDF, CSV, and JSON export Buttons; no edit or delete Button | FR-037 to FR-042 |

Writers state the billing handoff rule explicitly. Writers accept payment method entry only through the validated flow that FR-055 and FR-057 require, with provider-held card data and payment references only (PCI scope outcome UNKNOWN pending the A12 assessment per COM-PAY §3.1). Writers show a failed payment as a MessageBar with text instruction to update the payment method, following the payment failure handling in Section 6.6 of [sad.md](../03-architecture/sad.md).

Writers state the evidence restriction explicitly. Writers render no edit or delete action on the M12 custody timeline or audit view because FR-042 forbids modification of a logged event. Writers log every export action under FR-040 and writers show the export confirmation Dialog text that states the export enters the audit trail.

### 3.4 Real-time updates on W1 and W2

Writers implement FR-009 as a SignalR push pattern. Writers cite the SignalR real-time tier in Section 5 of [sad.md](../03-architecture/sad.md), which pushes dashboard updates to connected web clients, and the telemetry threshold path in Section 6.2 of the same document, which alerts operators on a threshold breach. Writers apply the pattern as follows:

1. The office opens one SignalR connection per signed-in session after authentication and tenant resolution.
2. The platform pushes occupancy, device health, and alert changes for the resolved tenant. The office patches the affected Card values and DataGrid rows in place.
3. The office preserves keyboard focus, the active sort, the active filter Input values, and any open Dialog during a patch. Writers never rebuild the focused row under the operator.
4. The office announces alert changes through a polite live region and never moves focus to an alert. Section 6 states the screen-reader rule.
5. The office reconciles pushed values on the 30-second refresh cycle stated in the FR-009 acceptance criteria in `docs/05-projects/locksys/modules/facilities.md`. Writers mark the reconciliation cadence Proposed because the FR set states both WebSocket updates and the 30-second refresh without stating the combined mechanism.
6. The office treats a dropped SignalR connection as stale data. Section 7 states the stale-data MessageBar and reconnect behaviour.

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

Writers apply the M12 admin-only rule as a clearance gate, not as a label alone. Writers show the Evidence facet only to ACT-07, ACT-11, and an ACT-01 or ACT-02 administrator who holds an evidence clearance grant under FR-076 and FR-039. Writers render the words "Admin only" in the Evidence facet header and in the M12-derived screen header, following the admin-only marker rule in [screens-reference.md](../../../../design/docs/screen-inventory.md). Writers deny a clearance failure with HTTP 403, send the security alert FR-039 requires, and show a denial MessageBar that names the denial without naming custody content. Writers record the actor-to-grant mapping as Proposed because the FR set states role-based access and clearance validation under FR-039 and states no named office grant list.

Writers carry one label conflict forward. The billing module names a Finance Admin persona and relates that persona to ACT-09 in `docs/05-projects/locksys/modules/billing.md` Actors. Writers grant the billing actions in the table to ACT-09 only and writers ask the Business Analyst to confirm the single finance role name before the admin guide freezes screen labels.

## 5. Responsive and adaptive behavior

Writers design the office desktop-first. Writers consume the breakpoint tokens from Section 4 of [design-tokens.md](../../../../design/mockups/design-tokens.json): mobile 320px, tablet 768px, desktop 1024px, and desktop-xl 1440px. Writers set the primary mockup canvas at 1440 by 900px in Section 8 and treat 1024px as the smallest full office layout.

| Viewport band from design-tokens.md | Writers adapt the office as follows |
|---|---|
| 1440px and wider | Writers show the expanded Navigation rail, a multi-column Card row, the map beside the detail Card on W2, and DataGrid columns without horizontal scrolling at the primary widths |
| 1024px to 1439px | Writers show the expanded Navigation rail, a two-column Card row, the map above the detail Card on W2, and DataGrid horizontal scrolling only beyond the columns that fit the band |
| 768px to 1023px, tablet office use | Writers collapse the Navigation rail to icon plus label entries with the selected facet named in text, stack Cards in one column, keep filter Inputs full width, and keep every row action as a labelled text Button. Writers support ACT-03 review and assignment work and ACT-08 assigned work order review on a tablet browser in this band. Writers state no resolution of the open question in Section 8 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md) about which surface serves ACT-08 on site |
| Below 768px | Writers stack every panel in one column, keep the facet name visible in the top bar, and keep DataGrid content scrollable. Writers state no phone-first office task because the office serves desktop-class operator work in this design |

Writers set comfortable density as the office default and allow compact density only inside DataGrid rows for pointer input, following Section 2.4 of [02-design-systems.md](02-design-systems.md). Writers keep text Button targets at the medium 40px button height from Section 6 of [design-tokens.md](../../../../design/mockups/design-tokens.json) on tablet touch use and never shrink a touch target below the density rule in Section 2.4 of [02-design-systems.md](02-design-systems.md).

Writers specify a print invoice view for the Billing and plans facet. Writers print the invoice Card and invoice table from M10 content, hide the Navigation rail, filter Inputs, row action Buttons, and the export Dialog trigger in print, and keep invoice number, tenant identity, line items, tax figures, total, and payment status in text. Writers trace the print view to FR-056 monthly invoices with PDF download and tax calculations in `docs/05-projects/locksys/modules/billing.md`. Writers reuse the same invoice content for the PDF download and the browser print view so the operator reads one invoice record in both outputs.

## 6. Accessibility design

Writers target WCAG 2.2 AA checks on every office screen and claim no compliance from this document. Writers run the checks per screen type and record results in verification artifacts. Writers restate the contrast pairs from Section 7 of [design-tokens.md](../../../../design/mockups/design-tokens.json) and copy every ratio from that source.

| Element | Foreground | Background | Ratio in source | Requirement in source | Status writers carry |
|---|---|---|---|---|---|
| Body text | Neutral 700 #374151 | White #FFFFFF | 10.4:1 | At least 4.5:1 | Proposed |
| Secondary text | Neutral 500 #6B7280 | White #FFFFFF | 5.9:1 | At least 4.5:1 | Proposed |
| Primary button | White #FFFFFF | Primary #1E40AF | 8.6:1 | At least 4.5:1 | Proposed |
| Error text | Error #DC2626 | White #FFFFFF | 5.6:1 | At least 4.5:1 | Proposed |
| Link text | Primary #1E40AF | White #FFFFFF | 8.6:1 | At least 4.5:1 | Proposed |
| Input border | Neutral 200 #E5E7EB | White #FFFFFF | 1.5:1 | At least 3:1 for UI components, flagged in source as needing the focus state | Proposed, fails the stated requirement, carry OD-07 from [02-design-systems.md](02-design-systems.md) Section 7 |
| Focus indicator | Primary #3B82F6 | White #FFFFFF | 5.0:1 | At least 3:1 | Proposed |

Writers retrieved the Fluent 2 list usage page through Firecrawl search on 2026-12-15 (https://fluent2.microsoft.design/components/web/react/core/list/usage). The retrieved result states that teams use DataGrid when columns organise additional content and it states that list, listbox, and grid roles carry different accessibility semantics. Writers cite that retrieval for one rule only: writers render tabular office data in a grid pattern and reserve list patterns for single-column lists with no column structure.

| Screen type | Writers apply these checks |
|---|---|
| Dashboard W1, Cards and charts | Writers give every chart Card a text heading, a one-sentence text summary that states the values the chart draws, and a "View data as table" Button that opens the same values in a DataGrid. Writers pair every status colour with a text label. Writers announce pushed alert changes in a polite live region and never move focus. |
| DataGrid screens, W2 locker grid, billing, maintenance, evidence audit | Writers keep header text, row text, and separators on neutral foreground and stroke aliases. Writers make sort controls Buttons inside header cells with a text name for the active sort. Writers support arrow-key movement between cells, Enter activation on the focused row action, and Escape return from an open row menu to the row. Writers keep every row action as a text Button with a visible label that names the target record. |
| Locker map W2 | Writers treat the locker DataGrid as the text equivalent of the map. Writers name each map locker region with locker identity and status text and writers keep the out-of-service text label in the map, the detail Card, and the grid row. |
| Forms and Dialogs, override, assignment, export, settings | Writers trap focus inside every Dialog, close the Dialog on Escape, and return focus to the trigger Button, following the modal rule in Section 6 of [design-tokens.md](../../../../design/mockups/design-tokens.json). Writers place field error text beside the affected Input and link the Input label to the error text. Writers never remove the visible focus indicator and writers keep the 2px focus outline value from Section 6 of [design-tokens.md](../../../../design/mockups/design-tokens.json) until the generated theme states a focus stroke value. |

Writers apply four cross-screen rules to every office screen:

- Writers keep a visible focus indicator on every interactive element in keyboard order and writers never encode locker status, alarm state, custody state, or payment state with colour alone.
- Writers keep every target at least 24 CSS pixels in each dimension for pointer use, following Section 5.2 of [02-design-systems.md](02-design-systems.md), and writers prefer the 32px, 40px, and 48px button heights from Section 6 of [design-tokens.md](../../../../design/mockups/design-tokens.json).
- Writers give the Navigation rail a navigation landmark name, give the main panel one heading level 1 per screen, and give every icon-only control a text alternative. Writers keep row action Buttons labelled in text, so no office task depends on an unlabelled icon.
- Writers honour the reduced-motion rule that Section 5 of [design-tokens.md](../../../../design/mockups/design-tokens.json) cites from EXPERIENCE.md and writers disable skeleton shimmer motion under reduced motion.

## 7. Offline and error states

Writers state the online office posture from Section 3 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md): the web office runs online, the dashboard pushes updates over WebSocket under FR-009, and offline office work carries status Unknown. Writers design no offline editing, no offline queue, and no cached tenant data for disconnected work in this document. Writers mark any later offline office claim Unknown until a source states the behaviour.

Writers bind every office error presentation to the error banner tokens in Section 6 of [design-tokens.md](../../../../design/mockups/design-tokens.json). Writers render errors on Error Light with an Error left border, warnings on Warning Light with a Warning left border, success on Neutral 100 with a Secondary left border, and information on Info Light with an Info left border. Writers map those banner intents onto the MessageBar regions in Section 3.

| State | Writers present the state as follows |
|---|---|
| Loading | Writers show Neutral 200 skeleton blocks with shimmer and a spinner for the dashboard region, following Section 6 of [design-tokens.md](../../../../design/mockups/design-tokens.json). Writers keep the Navigation rail and facet heading visible during load and writers hold the FR-009 target of a dashboard load within 2 seconds for 1,000 lockers as a Proposed acceptance measure |
| Stale data after a SignalR drop | Writers show an information MessageBar that names the disconnect time, states that values no longer update, and offers a Reconnect Button. Writers stop patching Cards and DataGrid rows until reconnection succeeds and writers refresh every visible value on reconnect |
| Field validation error | Writers show error text beside the affected Input, move the summary MessageBar to the top of the form region, and keep every entered value in the Input controls. Writers name the failed field in the summary text |
| Permission denial | Writers show a denial MessageBar without protected content. Writers apply the FR-039 pattern for evidence denial: the platform returns HTTP 403 and sends a security alert, and the office shows no custody data in the denial state |
| Payment failure | Writers show the FR-057 failed payment state with text instruction to update the payment method, following Section 6.6 of [sad.md](../03-architecture/sad.md). Writers keep the invoice record readable in the failure state |
| Empty result | Writers show an empty-state Card that names the active filters and offers a Button that clears the filters. Writers state the zero result in text and writers never render a blank DataGrid body without explanation |

Writers specify the session expiry re-authentication pattern as follows. Writers state no session duration value because no source states one and writers mark the duration Unknown.

1. The office detects an authentication failure on any API response or on SignalR reconnection.
2. The office stops SignalR patching, keeps the current screen values visible, and opens a re-authentication Dialog. Writers place the Dialog on the overlay alias group and trap focus inside the Dialog.
3. The Dialog states that the session expired, names the tenant context, and offers a Sign in again Button. The Dialog submits no mutating action automatically.
4. The operator completes authentication under FR-074, including the MFA challenge under FR-077 where the tenant requires MFA.
5. The office returns focus to the control that held focus before the Dialog opened, restores the route, and refreshes the visible facet data. The operator reviews any pending form values and submits by an explicit Button press.

## 8. Mockup frame plan

Writers specify content only in this section. Writers draw no frame in this document. The mockup phase draws W1 and W2 from these specifications at 1440 by 900px. Writers take the 1440px width from the desktop-xl breakpoint token in Section 4 of [design-tokens.md](../../../../design/mockups/design-tokens.json) and writers propose the 900px height as the office frame height for the mockup phase.

| Frame | Canvas | Fluent sections writers draw, in layout order | Content writers place in each section | Source FRs and actors |
|---|---|---|---|---|
| W1 Dashboard | 1440 by 900px | Left Navigation rail; top bar with tenant and site context; summary Card row; alert MessageBar region; zone and locker-bank DataGrid; chart Card with text summary and table Button | Occupancy per zone; device health text; active alert count and alert text with affected zone or locker; zone rows with locker count, occupied count, occupancy percentage, health text, and alert count; one threshold alert example drawn from the FR-010 path | FR-008, FR-009, FR-010; ACT-02, ACT-03 primary, ACT-01, ACT-06, ACT-08, ACT-11, ACT-12 role variants |
| W2 Locker map and rental operations | 1440 by 900px | Left Navigation rail; top bar with tenant and site context; filter Input row; locker map panel; locker detail Card; locker DataGrid; manual override Dialog drawn in open state beside the detail Card | Zone, size, status, charging, and security filters; map lockers with status text labels including one out-of-service locker; detail fields for parent hierarchy, size, charging, security level, assignment, telemetry state, ADA text, and maintenance state; grid rows matching the map lockers; override Dialog with original assignment, new assignment, reason Input, and notify confirmation text | FR-008, FR-010, FR-011, FR-012 to FR-017; ACT-02, ACT-03 primary, ACT-06 charging state, ACT-08 locker state read |

Writers direct the mockup phase to draw five states for each frame: the default state with data, the active alert state, the empty filter result state, the loading skeleton state, and the wide desktop state at the full 1440px canvas. Writers direct the mockup phase to draw the W2 override Dialog open in the primary W2 frame and writers direct the mockup phase to record every icon choice as an Assumption, following Section 6 of [design-tokens.md](../../../../design/mockups/design-tokens.json).

Writers keep M12 content out of W1 and W2. Writers draw the evidence custody and audit screens in the mockup phase from the M12 mapping in Section 3.3 under the admin-only marker and the clearance gate in Section 4.

## Traceability and status note

Writers trace office actors ACT-01, ACT-02, ACT-03, ACT-06, ACT-07, ACT-08, ACT-09, ACT-11, and ACT-12 to Section 2 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md) and to `docs/05-projects/locksys/01-requirements/srs.md` Section 3. Writers trace the surface posture and the online statement to Section 3 of [01-discovery-ba-domain.md](01-discovery-ba-domain.md). Writers trace every Fluent 2 token name and component rule to Section 2 of [02-design-systems.md](02-design-systems.md). Writers trace every current LockSys token value, component value, breakpoint, and contrast ratio to Sections 1 to 7 of [design-tokens.md](../../../../design/mockups/design-tokens.json). Writers trace frame content to M1, M2, M10, M11, and M12 rows in [screens-reference.md](../../../../design/docs/screen-inventory.md). Writers trace the context, container, SignalR, authentication, RBAC, and payment-failure patterns to Sections 4, 5, 6, 8, and 10 of [sad.md](../03-architecture/sad.md).

Writers trace the facet FR ranges as follows: Dashboard and Facilities and lockers to FR-008 to FR-011 in `docs/05-projects/locksys/modules/facilities.md`; Rentals and assignments to FR-012 to FR-017 in `docs/05-projects/locksys/modules/assignment-engine.md` and FR-049 to FR-054 in `docs/05-projects/locksys/modules/rentals.md`; Parcels oversight to FR-025 to FR-030 in `docs/05-projects/locksys/modules/parcels.md`; Billing and plans to FR-055 to FR-060 in `docs/05-projects/locksys/modules/billing.md` and FR-085 to FR-090 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.15; Maintenance to FR-061 to FR-066 in `docs/05-projects/locksys/modules/maintenance.md`; Evidence to FR-037 to FR-042 in `docs/05-projects/locksys/modules/evidence.md`; Identity and access to FR-073 to FR-078 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.13; Settings to FR-001 to FR-007 in `docs/05-projects/locksys/01-requirements/srs.md` Section 6.1 and FR-079 to FR-084 in Section 6.14 of the same file.

Writers trace every external Fluent 2 fact to a Firecrawl retrieval on 2026-12-15 and writers cite no other external fact:

- https://fluent2.microsoft.design/get-started/design: Fluent 2 UI kits contain design assets that map to the code libraries; the Fluent 2 design language file houses global and alias styling variables for colour, stroke width, corner radius, spacing, and size tokens for web and mobile.
- https://fluent2.microsoft.design/components/web/react/core/list/usage: teams use DataGrid when columns organise additional content; list, listbox, and grid roles carry different accessibility semantics. Writers retrieved this result through Firecrawl search on 2026-12-15.

Writers mark every screen rule, role mapping, responsive rule, and mockup specification in this document Proposed. Writers mark the session duration Unknown, offline office work Unknown, and the actor-to-evidence-grant mapping Proposed. Writers carry the input border contrast failure forward as OD-07 from [02-design-systems.md](02-design-systems.md) Section 7 and writers claim no WCAG 2.2 compliance from this document. Writers drew no mockup frame for this document and writers dispatched no subagents for this document.
