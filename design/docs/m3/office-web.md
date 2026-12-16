---
id: DS-M3-OFF
title: Material 3 Office Web Screen Details
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A0-documentation-architect
  - A3-product-business-analyst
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

# Material 3 Office Web Screen Details

Owner: A8-frontend-accessibility-architect. Status: Proposed. The office web surface uses Material 3 adaptive layout. On Expanded, Large, and Extra-large windows it shows a navigation rail with 3 to 7 top-level facets and the tenant and site context in the top app bar. On Compact windows it switches to a navigation bar or modal expanded rail and never shows both at once. Facets stay in fixed order: Dashboard, Facilities and lockers, Rentals and assignments, Parcels oversight, Billing and plans, Maintenance, Evidence, Identity and access, Settings. Permission hides a facet in presentation only; the API enforces every denial.

Shared M3 building blocks: expanded or collapsed navigation rail, top app bar, filled, tonal, outlined, and text buttons, filter chips, outlined text fields with supporting error text, cards on `surface-container-low`, tables or lists on `surface-container-lowest`, dialogs at 28dp radius, side sheets for detail edits, snackbars, and status chips that pair colour with text.

Exhaustive module functionality, page decomposition, later screen detail, and FR mapping live in [office-web-modules.md](office-web-modules.md). Deliverable file packages live in [package-manifest.md](package-manifest.md).

| Screen ID and name | Frame | M3 layout and components | States and rules |
|---|---|---|---|
| SCR-OFF-001 Office sign-in and MFA enrolment | Frame 24 | Centered compact card on `surface`; filled text fields; filled Sign in button; tonal MFA method chips; text link for recovery | LDG spinner inside button; ERR inline field error; DEN banner; EXP re-auth dialog; OFF stale banner |
| SCR-OFF-002 Platform tenant list and selector | Board 12 pattern; no dedicated frame | Top app bar with search field; elevated cards or list rows; filter chips; filled Open tenant action; FAB or filled Create tenant button | LDG skeleton list; EMP explanatory card; ERR banner; DEN; STL banner naming disconnect time |
| SCR-OFF-003 Create tenant | Board 12 wizard step 1 | Dialog or dedicated form card at 28dp radius; outlined fields; filled Submit and text Cancel | LDG button progress; ERR duplicate slug field error and banner; DEN |
| SCR-OFF-004 Tenant configuration | Frame 32 pattern | Split pane: category rail and form cards; switches, chips, and outlined fields; tonal Save per section | LDG; ERR field error; PART card states prior confirmed value holds |
| SCR-OFF-005 Tenant users, roles, and MFA policy | Board 17 identity pattern | Table with user, role, and MFA status chips; top app bar action; side sheet for add or edit; dialog for suspend | LDG; EMP; ERR; DEN; EXP session dialog |
| SCR-OFF-006 Facility hierarchy builder | Board 13 facility hierarchy pattern | Tree list on left pane and selected node card on right; tonal Add node button; outlined rename field; dialog for delete | LDG; EMP; ERR; DEN; ADA count warning card when below FR-011 floor |
| SCR-OFF-007 Facility and device acceptance | Board 13 device registry pattern | Two-pane adaptive layout: zone and device list with status chips; detail card with acceptance checklist; filled Accept and tonal Hold actions | LDG; ERR; PART accepted zones enable while held zones stay closed; OFF device pending banner |
| SCR-OFF-008 Controller and device registry | Board 13 device registry | Data table with controller, tenant binding, telemetry chip, firmware, and protocol columns; detail card; filled Register and tonal Run test buttons | LDG; EMP; ERR; OFF pending chip; STL card; provisioning outcome panel |
| SCR-OFF-009 Subscription activation and payment setup | Board 15 billing pattern | Plan card with price summary; outlined payment fields handled by provider boundary; filled Activate button; tonal update method button | LDG; ERR; PART activation wait card when payment fails |
| SCR-OFF-010 Operations dashboard | Frame 02 | Navigation rail; top app bar; four summary cards on `surface-container-low`; exception queue card with severity chips and filled Review buttons; table or list for live state | LDG skeleton cards; EMP queue clear card; ERR banner; STL banner; OFF banner; DEN hides restricted facets |
| SCR-OFF-011 Locker map and compartment detail | Frame 03 | Map grid of rounded locker cells on surface container; detail card beside map on Large and Extra-large, below map on Expanded; filter chips; tonal Maintenance action | LDG map skeleton; ERR; STL; DEN; out-of-service chip with text label on map, card, and list equivalent |
| SCR-OFF-012 Exception queue and incident triage | Frame 02 | Queue list with severity chips, owner, age, and linked work order; side sheet with incident detail; filled Open work order and tonal Escalate | LDG; EMP clear queue; ERR; STL; PART completed and failed triage steps |
| SCR-OFF-013 Assignment and custody oversight | Frame 03 list pattern | Lifecycle filter chips; table with lifecycle, holder, compartment, and state chip; detail sheet; tonal override entry | LDG; EMP; ERR; DEN; STL; lifecycle records stay separated by filter |
| SCR-OFF-014 IT asset and charging oversight | Frame 31 pattern | Table with asset, battery reading, loan state, and reminder chip; detail card; filled Follow up action | LDG; EMP; ERR; STL; DEN; battery reading shown as text where device reports it |
| SCR-OFF-015 Evidence register and custody trail | Frame 09 | Admin-only top app bar chip; append-only custody timeline card; evidence register table; detail panel with signed export action; no edit or delete control | LDG; EMP; ERR; DEN clearance banner without custody content; EXP session dialog |
| SCR-OFF-016 Evidence export and release | Frame 09 | Export dialog at 28dp radius: format chips PDF, CSV, JSON; reason outlined field; filled Export button; tonal Release action; export log card | LDG; ERR; DEN; PART resumes from custody record |
| SCR-OFF-017 Maintenance work orders | Frame 16 | Work order table with priority and state chips; detail panel; filled Create work order button; dialog for assignment; tonal Schedule | LDG; EMP; ERR; PART completed and pending repair steps |
| SCR-OFF-018 Credential administration and revocation | Frame 14 | Credential table with holder, scope, lockout, and revocation chips; no credential value in table; filled Revoke action opens confirmation dialog; tonal Issue replacement | LDG; EMP; ERR; DEN; dialog returns focus to trigger |
| SCR-OFF-019 Audit search and export | Frame 09 audit pattern; no general search frame | Search field and filter chips in top app bar; audit table with actor, tenant, endpoint, trace ID; export dialog at 28dp radius | LDG; EMP; ERR; DEN; export writes audit event |
| SCR-OFF-020 Billing, invoices, and usage charges | Frame 15 | Plan cards; invoice table with issued, paid, and credit note chips; detail panel with breakdown rows; payment method action through provider boundary; print view hides rail and actions | LDG; EMP; ERR; STL; DEN; print layout keeps invoice text and totals |
| SCR-OFF-021 Support cases | No rendered frame; spec | Case list with holder verification chip; detail sheet; filled Verify holder, tonal Revoke credential, outlined Escalate | LDG; EMP; ERR; DEN; disposition stays with ACT-03 or ACT-12 |
| SCR-OFF-022 Rental oversight and manual override | No rendered frame; spec | Rental record card; override dialog at 28dp radius with original assignment, replacement assignment, reason field, and notify outcome; filled Release and tonal Create replacement | LDG; ERR; DEN; PART pair completes or replacement fails and both states stay visible |
| SCR-OFF-023 Tenants onboarding wizard | Frame 12 | Four-step wizard card stack; step list with current indicator; form card with outlined fields; filled Continue and text Back; review card on step 4 | LDG; ERR validation beside field; success state; deployment mode stays an open warning card |
| SCR-OFF-024 Facilities and device registry | Frame 13 | Hierarchy tree card and device table card; status chips; firmware and capability Unknown warnings in warning container | LDG; EMP empty tree; ERR; offline stale chip with text; Unknown capability notice |
| SCR-OFF-025 Credentials and revocation | Frame 14 | Credential table with active, revoked, and expiring chips; revoke confirmation dialog; tonal replacement action | LDG; EMP; ERR; revoked state removes reactivation path; KPI-06 measurement note stays in text |
| SCR-OFF-026 Billing invoices | Frame 15 | Invoice list card and detail card; breakdown rows; state chips issued, paid, credit note; warning card for metering tension | LDG; EMP; ERR; STL; payment failure banner with update method action |
| SCR-OFF-027 Maintenance work orders | Frame 16 | Work order queue card and detail card; state chips in progress, awaiting parts, scheduled; return-to-service checklist card | LDG; EMP; ERR; Unknown preventive thresholds stay warning text |
| SCR-OFF-028 Identity, users, and roles | Frame 17 | User table with role and MFA chips; scope card; governed elevation note; filled invite action | LDG; EMP; ERR; DEN; MFA pending chip pairs colour with text |
| SCR-OFF-029 Integrations and webhooks | Frame 18 | Endpoint list with active and failing chips; delivery log card; filled Register endpoint and tonal Retry actions | LDG; EMP; ERR; failing retry state keeps Unknown backoff as text; duplicate idempotency note |
| SCR-OFF-030 State gallery web | Frame 23 | Six state cards on adaptive grid: loading, empty, error, offline, denied, session expired; each uses M3 tonal container and text action | Serves as visual reference for all office states; phone surfaces reuse the same six state meanings |

## Traceability

Screen IDs, state codes, requirements, and frame assignments match [screen-inventory.md](../screen-inventory.md). Component rules match [component-inventory.md](../component-inventory.md). Material 3 sources and retrieval dates match [design-system.md](../design-system.md). Writers mark every row Proposed and claim no approval or built interface.
