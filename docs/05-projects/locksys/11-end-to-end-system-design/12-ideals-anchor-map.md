# LockSys Ideals Anchor Map: Tracing the Frozen Sample into the End-to-End Design

Governing standards: ISO/IEC/IEEE 29148:2018 for requirements traceability and ISO/IEC/IEEE 15289 for documentation records. Writers cite the register rows in [standards-register.md](../../../00-framework/standards-register.md), including the disclosed 15289 edition mismatch, and claim no clause content from memory.
Owner roles: Business Analyst ([business-analyst.md](../../../01-roles/business-analyst.md)) and Technical Writer ([technical-writer.md](../../../01-roles/technical-writer.md)), acting jointly for this anchor map.
Status: Proposed for every anchor in this map. Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 1. Purpose and rules

The owner directed this phase on 2026-12-15: the frozen locker archive serves as the sample anchor for the end-to-end design in this folder. Writers read the frozen archive directly for this map and edited nothing there. The archive stays frozen provenance, and every anchor in this map points forward to a new document, section, or frame under `docs/`. No anchor in this map upgrades a frozen archive statement to Implemented, Verified, Tested, or Approved status. The archive trees were later removed from this repository; this map and the source freeze manifest carry the permanent record (see the removal note in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md)).

Writers apply five rules to every row in Sections 2 to 6:

1. An anchor names one frozen archive source artifact and the new document section or frame that carries the artifact forward. A reader follows the anchor in one step and finds the carried content, the gap entry, or the planning-only disposition.
2. Writers mark each source Covered or Gap. Covered means a new anchor carries the source content forward at Proposed status. Gap means no new anchor carries the content yet, and Section 7 assigns the gap an ID (AG-01 onward) and a reconciliation owner role who patches the named new document.
3. Writers copy no frozen archive text verbatim beyond short requirement statements that the new set already restates, for example a journey goal or a component state value. Writers paraphrase journey steps, persona goals, and gate conditions in their own words.
4. Writers keep planning material in planning documents. Sprint sequencing, capacity waves, and size estimates anchor to planning documents or carry a planning-only disposition. Writers create no design requirement from a planning estimate.
5. Writers preserve both positions where frozen archive sources disagree with each other or with the new set. Writers record the tension in the owning new document and in [contradiction-log.md](../10-maintenance/contradiction-log.md). This map silently selects no winner.

Writers verify the controller audit facts for this phase before they rely on them. Writers extract story IDs from the 91 filenames in `BMAD story file ` and search the documents under `docs/05-projects/locksys/`. The extraction confirms the audit: all 91 story IDs appear somewhere under `docs/05-projects/locksys/`, and only 38 of the 91 story IDs appear inside this `11-end-to-end-system-design/` folder before this map lands. Section 3 closes the folder-level gap. Section 7 records the closure as AG-03.

Writers trace every anchor in this map to the SRS actor register and requirement groups in [srs.md](../01-requirements/srs.md), the module files in [modules/](../modules/), the architecture description in [sad.md](../03-architecture/sad.md), the design tokens in [design-tokens.md](../../../../design/mockups/design-tokens.json), and the frame records in [docs/mockup/README.md](../../../../design/README.md). Writers trace standards scope to [standards-register.md](../../../00-framework/standards-register.md) and evidence status words to [evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md).

## 2. Source anchor inventory

Writers list each frozen archive source the owner named, the new anchor document or documents that carry it forward, the frames that carry it visually, and the coverage status. Writers mark a source Gap when Section 7 carries an AG entry for the missing content. Writers mark sprint sequencing and size estimates Gap with a planning-only disposition because no design anchor should carry them.

| Frozen archive source | New anchor docs | Frames | Status |
|---|---|---|---|
| BMAD prd.md: functional requirements by module, non-functional requirements, traceability matrix | [prd.md](../01-requirements/prd.md) and [srs.md](../01-requirements/srs.md) carry the restated requirements; [traceability-matrix.md](../01-requirements/traceability-matrix.md) carries the trace form; [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Sections 4 to 6 carries capability and domain-rule statements into surface design | None direct. Surface frames cite the requirement IDs the PRD states, per [screens-reference.md](../../../../design/docs/screen-inventory.md) | Covered |
| BMAD SPEC.md: problem, capabilities, constraints, non-goals, success metrics | [project-charter.md](../00-governance/project-charter.md) carries problem and metrics scope; [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 1 carries scope boundaries; [contradiction-log.md](../10-maintenance/contradiction-log.md) preserves the SPEC constraint tensions, for example the native-mobile non-goal against direction C-07 and the cloud-only constraint against open item C-06 in [README.md](README.md) Section 6 | None direct | Covered, with tensions preserved in the contradiction log |
| BMAD architecture.md: ADR-001 to ADR-015, components, data model, API sample, coverage matrices | [sad.md](../03-architecture/sad.md) carries the architecture views; [adr-index.md](../03-architecture/adr-index.md) carries the decision list; [data-model.md](../03-architecture/data-model.md) carries entities; [08-api-device-design.md](08-api-device-design.md) and [09-e2e-architecture.md](09-e2e-architecture.md) carry API, device, and cross-surface decisions into this set | S1 system frames in [09-e2e-architecture.md](09-e2e-architecture.md) Section 7 | Covered |
| BMAD DESIGN.md Sections 1 to 3 and component specs | [design-tokens.md](../../../../design/mockups/design-tokens.json) Sections 1 to 4 and Section 6 carry tokens and component states; [02-design-systems.md](02-design-systems.md) carries the Material Design 3 assignment; Section 5 of this map anchors each component | M1 to M12, W1, W2, A1 to A4, C1 | Covered, except the Navigation component token row (AG-01) |
| BMAD EXPERIENCE.md: Journeys 1 to 4, screen and state inventory, decision flows, responsive bands | [ux-flows.md](../../../../design/docs/journeys.md) and [screens-reference.md](../../../../design/docs/screen-inventory.md) carry flows and screens at module level; [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 5 and surface documents 03 to 06 carry the flows per surface; Section 4 of this map anchors each journey, screen, flow, and band | M1 to M12 and W, A, C surface frames per Section 4 | Covered, except the IT Asset Checkout journey (AG-02) |
| BMAD epics.md: 15 epic titles with goals, cited requirements, and ordered stories | [epics.md](../02-planning/epics.md) carries the epic plan; Section 3 of this map carries the epic-to-surface and epic-to-module anchor for every story in this folder | None direct. Surface frames trace to the epic module files | Covered |
| BMAD `stories/` folder: 91 story files in `{epic}.{story}.{slug}.story.md` form | The 15 files in [modules/](../modules/) carry the story-linked acceptance criteria; [traceability-matrix.md](../01-requirements/traceability-matrix.md) carries requirement-to-story traces; Section 3 of this map anchors every story ID to a surface document in this folder | None direct. Frames cite FR IDs, and module files cite the story IDs beside each FR | Covered after this map. Before this map the folder carried only 38 of 91 IDs (AG-03, closed by Section 3) |
| BMAD sprint-status.yaml: epic sequencing, story waves, backlog states | [roadmap.md](../02-planning/roadmap.md) is the only new planning anchor writers allow for sequencing content. Writers carry no wave, capacity, or backlog state into any design document in this set | None | Gap, planning-only disposition. Writers treat backlog states in the source as sequencing provenance, never as evidence of implementation or approval |
| LockSys platform arch.md Sections 1 to 3: principles, system diagram, request and telemetry flows, features and enablers | [sad.md](../03-architecture/sad.md) carries principles and views; [09-e2e-architecture.md](09-e2e-architecture.md) Sections 2 and 6 carry the end-to-end context and deployment view; [08-api-device-design.md](08-api-device-design.md) Section 7 carries the device layer. Writers carry no t-shirt estimate from Section 6 of the source (AG-04) | S1 system frames | Covered for Sections 1 to 3. Section 6 size estimates carry a planning-only disposition (AG-04) |
| LockSys platform epic.md: 9 primary personas, 3 secondary personas, 8 high-level journeys, business requirements, success metrics | [srs.md](../01-requirements/srs.md) Section 3 carries the ACT-01 to ACT-12 register; [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 2 carries the same register into this set with surfaces and top needs. Persona labels differ between the source and the register (AG-05). The source journeys 5 to 8, school equipment, rental booking, key checkout, and maintenance, anchor through the module files and surface documents, not through Section 5 of document 01 | None direct for personas. Journey frames anchor per Section 4 | Covered, except persona label aliases (AG-05) |
| LockSys platform 15 module folders: `tenants`, `facilities`, `assignment-engine`, `access-credentials`, `parcels`, `it-assets`, `evidence`, `keys`, `rentals`, `billing`, `maintenance`, `notifications`, `identity-users`, `integrations`, `pricing-plans`, each with a PRD, project plan, implementation plan, and test strategy | The 15 files in [modules/](../modules/) carry one synthesis per folder, named `tenants.md`, `facilities.md`, `assignment-engine.md`, `access-credentials.md`, `parcels.md`, `it-assets.md`, `evidence.md`, `keys.md`, `rentals.md`, `billing.md`, `maintenance.md`, `notifications.md`, `identity-users.md`, `integrations.md`, and `pricing-plans.md`. [test-plans.md](../06-verification/test-plans.md) and [11-verification-design.md](11-verification-design.md) carry the test-strategy content per surface | M1 to M12 map to dashboard, locker map, rental, credential, parcel, billing, maintenance, and evidence content; W, A, and C frames carry the same content per surface | Covered as synthesis. Writers keep folder-level plan detail as provenance inside each module file `Frozen archive sources` trace, where the module file states one |
| v2 set folders 00 to 10 under `v2 set: docs/`: governance, requirements, planning, architecture, design, development, verification, release, operations, user, maintenance, plus the set README.md with status and evidence vocabulary | The new LockSys folders mirror the set one to one: [00-governance/](../00-governance/project-charter.md), [01-requirements/](../01-requirements/srs.md), [02-planning/](../02-planning/epics.md), [03-architecture/](../03-architecture/sad.md), [04-design/](../../../../design/mockups/design-tokens.json), [05-development/](../05-development/api-contracts.md), [06-verification/](../06-verification/test-strategy.md), [07-release/](../07-release/release-plan.md), [08-operations/](../08-operations/runbook.md), [09-user/](../09-user/user-guide.md), and [10-maintenance/](../10-maintenance/known-gaps.md). This folder, 11-end-to-end-system-design, extends the set with per-surface design. [evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md) carries the v2 evidence vocabulary forward word for word in status meaning | None direct | Covered |
| specv2.md: specialist-agent team in Section 3, traceability model in Section 5, quality gates in Section 8 | Section 6 of this map anchors each part: [skill-map.md](../../../04-agents-mcp-skills/skill-map.md) and the role guides in [docs/01-roles/](../../../01-roles/README.md) carry the agent team; [verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md) carries the gates; [evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md) carries the traceability model | None | Covered, except agent ID aliases (AG-06) and two gates with no direct G row (AG-07) |
| spe.md: generic multi-agent documentation system, mandatory agent rules, inspection protocol, quality standard | [document-control.md](../../../00-framework/document-control.md), [lifecycle-and-roles.md](../../../00-framework/lifecycle-and-roles.md), [standards-register.md](../../../00-framework/standards-register.md), and [evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md) in `docs/00-framework/` carry the generic system into framework rules. Section 6.4 of this map anchors the mapping | None | Covered |

## 3. Story coverage appendix

Writers list every one of the 91 story IDs from the `BMAD story file ` filenames, grouped by epic 1 to 15 with the epic titles from epics.md. Each row names the epic, every story ID in the epic, the surface anchor document or documents in this folder that carry the story behaviour forward, and the module file that owns the story acceptance criteria.

Writers assign surface anchors by behaviour, not by epic ownership alone. Document 09 sequences every epic across surfaces, and document 11 verifies every epic per surface. Writers therefore read documents 09 and 11 as cross-cutting anchors for all 15 rows and name them once here instead of repeating them in every row. Writers name document 10 only where the epic behaviour turns on a security decision.

| Epic | Story IDs | Surface anchor doc in this folder | Module file |
|---|---|---|---|
| Epic 1: Tenant Management and Onboarding | 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7 | [03-web-office-design.md](03-web-office-design.md) for tenant administration, plus [07-cli-design.md](07-cli-design.md) for repeatable provisioning and export operations | [tenants.md](../modules/tenants.md) |
| Epic 2: Facility and Locker Management | 2.1, 2.2, 2.3, 2.4, 2.5 | [03-web-office-design.md](03-web-office-design.md) for hierarchy, dashboard, telemetry oversight, ADA state, and device health | [facilities.md](../modules/facilities.md) |
| Epic 3: Locker Assignment Engine | 3.1, 3.2, 3.3, 3.4, 3.5, 3.6 | [08-api-device-design.md](08-api-device-design.md) for assignment decisions at the platform API, plus [03-web-office-design.md](03-web-office-design.md) for operator oversight and manual override | [assignment-engine.md](../modules/assignment-engine.md) |
| Epic 4: Access Control and Authentication | 4.1, 4.2, 4.3, 4.4, 4.5, 4.6, 4.7 | [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) for customer credential presentation, plus [06-kiosk-design.md](06-kiosk-design.md) for PIN, QR, RFID, and biometric presentation at the locker bank | [access-credentials.md](../modules/access-credentials.md) |
| Epic 5: Parcel Delivery and Pickup | 5.1, 5.2, 5.3, 5.4, 5.5, 5.6 | [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) for deposit and return, plus [06-kiosk-design.md](06-kiosk-design.md) for deposit assist and customer pickup | [parcels.md](../modules/parcels.md) |
| Epic 6: IT Asset Management | 6.1, 6.2, 6.3, 6.4, 6.5, 6.6 | [03-web-office-design.md](03-web-office-design.md) for asset registration, checkout oversight, charging state, and MDM exchange. Writers note the courier-adjacent behaviour: staff actors perform checkout and check-in at the locker bank, so the kiosk pattern in [06-kiosk-design.md](06-kiosk-design.md) applies to the physical handoff even though the governing surface stays the web office | [it-assets.md](../modules/it-assets.md) |
| Epic 7: Evidence Management | 7.1, 7.2, 7.3, 7.4, 7.5, 7.6 | [03-web-office-design.md](03-web-office-design.md) for registration, custody chain, access control, export, retention, and audit views | [evidence.md](../modules/evidence.md) |
| Epic 8: Key Management | 8.1, 8.2, 8.3, 8.4, 8.5, 8.6 | [03-web-office-design.md](03-web-office-design.md) for key registration, checkout administration, scheduling, and tracking oversight | [keys.md](../modules/keys.md) |
| Epic 9: Rentals and Subscriptions | 9.1, 9.2, 9.3, 9.4, 9.5, 9.6 | [03-web-office-design.md](03-web-office-design.md) for plan and subscription administration, plus [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) for customer rental, plus [06-kiosk-design.md](06-kiosk-design.md) for walk-up rental | [rentals.md](../modules/rentals.md) |
| Epic 10: Billing and Payments | 10.1, 10.2, 10.3, 10.4, 10.5, 10.6 | [03-web-office-design.md](03-web-office-design.md) for payment methods, invoices, subscription and usage billing, and revenue reporting | [billing.md](../modules/billing.md) |
| Epic 11: Maintenance and Work Orders | 11.1, 11.2, 11.3, 11.4, 11.5, 11.6 | [03-web-office-design.md](03-web-office-design.md) for work orders, technician assignment, scheduling, parts, history, and preventive maintenance | [maintenance.md](../modules/maintenance.md) |
| Epic 12: Notifications and Messaging | 12.1, 12.2, 12.3, 12.4, 12.5, 12.6 | [08-api-device-design.md](08-api-device-design.md) for channel dispatch, templates, and webhook delivery at the platform API, plus [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) for push delivery and deep links to the customer | [notifications.md](../modules/notifications.md) |
| Epic 13: Identity and Access Management | 13.1, 13.2, 13.3, 13.4, 13.5, 13.6 | [03-web-office-design.md](03-web-office-design.md) for registration, authentication, profile, role, MFA, and SSO administration, plus [10-security-design.md](10-security-design.md) for token, session, and authorization decisions | [identity-users.md](../modules/identity-users.md) |
| Epic 14: Integrations and Webhooks | 14.1, 14.2, 14.3, 14.4, 14.5, 14.6 | [07-cli-design.md](07-cli-design.md) for operator-managed API keys and health checks, plus [08-api-device-design.md](08-api-device-design.md) for webhook management, third-party connectors, and rate limiting at the platform API | [integrations.md](../modules/integrations.md) |
| Epic 15: Pricing and Plans | 15.1, 15.2, 15.3, 15.4, 15.5, 15.6 | [03-web-office-design.md](03-web-office-design.md) for plan definition, pricing models, discounts, comparison, templates, and analytics | [pricing-plans.md](../modules/pricing-plans.md) |

Writers record two boundary notes for reviewers. First, the Epic 6 preventive maintenance story and the Epic 11 preventive maintenance story both address preventive maintenance scheduling. Writers anchor the Epic 6 story to the IT asset owner in [it-assets.md](../modules/it-assets.md) and the Epic 11 story to the maintenance owner in [maintenance.md](../modules/maintenance.md), and reviewers keep both anchors until the module owners record a single scheduling rule. Second, writers verify this appendix by extracting the 91 IDs from the story filenames and confirming that each ID appears in the Story IDs column of exactly one row in this section.

## 4. EXPERIENCE journey and screen anchoring

Writers anchor each EXPERIENCE.md journey, screen, flow, and responsive band to the new document section and frame IDs that carry it forward. Frame IDs refer to [docs/mockup/README.md](../../../../design/README.md): M1 to M12 for the generic frames, W1 and W2 for the web office, A1 to A4 for the mobile apps, C1 for the CLI, and S1 variants for the system view. Writers assign no new frame in this map.

### 4.1 Journeys

| EXPERIENCE.md journey | New doc section | Frame IDs | Status |
|---|---|---|---|
| Journey 1: Tenant Onboarding. The Platform Admin creates and configures a tenant organization, selects a plan, applies branding, sets up the admin user, and triggers the welcome flow | [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 5.4 (Journey D: tenant onboarding, office web to CLI provisioning), with actors ACT-01 and ACT-02 in Section 2; [03-web-office-design.md](03-web-office-design.md) Section 4 for the Platform Admin tenant actions; [07-cli-design.md](07-cli-design.md) Section 2.1 command tree for scripted provisioning | W1 as the signed-in office landing surface, and C1 for the CLI provisioning checks. Writers draw no dedicated tenant-creation frame in this set, and reviewers accept the W1 entry point as the anchor until a surface phase draws one | Covered |
| Journey 2: Parcel Deposit and Pickup. The courier deposits a parcel into an assigned locker and the notified customer picks the parcel up with a QR code or PIN | [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 5.2 (Journey B: courier deposit, customer pickup, overdue branch) and Section 6.3 for overdue and return rules; [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) Section 3 for the A4 deposit flow; [06-kiosk-design.md](06-kiosk-design.md) Section 3.3 for deposit assist and pickup on the M9 pattern; [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) Section 3.3 for the credential the customer presents; [09-e2e-architecture.md](09-e2e-architecture.md) Section 4.2 for the cross-surface sequence | A4 courier deposit, M8 parcel deposit, M9 parcel pickup, A3 credential wallet, and S1 overdue variant | Covered |
| Journey 3: IT Asset Checkout. The employee authenticates, the system checks authorization and device charge, assigns a charging locker, and records the checkout with a return reminder | No explicit journey in [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 5, which carries Journeys A to D for rental, parcel, office operations with evidence export, and tenant onboarding. Partial anchors exist: ACT-06 IT Admin in Section 2, the charging state duties in [03-web-office-design.md](03-web-office-design.md) Section 4, and the requirement set FR-031 to FR-036 in [it-assets.md](../modules/it-assets.md). Writers record the missing journey as AG-02 | No dedicated frame. M2 locker map shows charging state, and M11 maintenance shows adjacent asset handling. Writers claim no checkout frame anchor | Gap (AG-02) |
| Journey 4: Evidence Chain of Custody. The officer authenticates, selects a case, reviews custody history, acts under signature, and receives an audit-logged confirmation | [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 5.3 (Journey C, steps 5 and 6: custody review and signed export) and Section 6.2 for custody chain rules; [03-web-office-design.md](03-web-office-design.md) Section 3.3 for the M12 custody timeline, audit view, and export components mapped into Material 3 components; [09-e2e-architecture.md](09-e2e-architecture.md) Section 4.5 for the custody sequence; [06-kiosk-design.md](06-kiosk-design.md) Section 3.2 for credential presentation at the locker bank | M12 evidence and audit, W1 for the office entry point, and M6 and M7 for the presentation patterns | Covered |

### 4.2 Screens, flows, motion, and responsive bands

| EXPERIENCE.md item | New doc section | Frame IDs | Status |
|---|---|---|---|
| Dashboard screen with summary cards, occupancy map, alert feed, and device health table, plus loading, empty, error, success, and partial states | [03-web-office-design.md](03-web-office-design.md) Section 3.1 (Frame W1) and Section 3.4 for real-time updates; [11-verification-design.md](11-verification-design.md) Section 2.4 for SignalR update tests on FR-009 | W1 Material 3 dashboard and M1 dashboard | Covered |
| Locker Grid screen with site, zone, status, and size filters, status-coloured locker cells, and pagination | [03-web-office-design.md](03-web-office-design.md) Section 3.2 (Frame W2 locker map and rental operations) with filter Inputs and the accessible locker DataGrid as the text equivalent of the map | W2 Material 3 lockers and M2 locker map | Covered |
| Locker Detail Panel with status, size, location path, current assignment, history, and assign, lock, maintenance, and history actions | [03-web-office-design.md](03-web-office-design.md) Section 3.2 places the locker detail Card beside the map in W2 and carries assignment, maintenance state, and ADA text in that Card; Section 3.3 maps the M2 detail panel content into Material 3 components | W2 detail Card and M2 locker detail content | Covered |
| Authentication flow: invalid PIN retries, account lock, MFA challenge, and session expiry | [10-security-design.md](10-security-design.md) Section 2 for authentication per surface and token lifetimes; [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) Sections 3.3 and 4 for wallet credentials and the offline QR decision; [06-kiosk-design.md](06-kiosk-design.md) Section 3.2 for PIN and QR or RFID presentation | A3 credential wallet, M6 credential PIN, M7 credential QR and RFID | Covered |
| Assignment flow: no locker available, locker occupied, maintenance mode, and assignment conflict recoveries | [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 6.1 for assignment rules FR-012 to FR-017; [08-api-device-design.md](08-api-device-design.md) Section 5 for the assignment resources; [09-e2e-architecture.md](09-e2e-architecture.md) Sections 4.1 and 4.2 for the rental and parcel assignment sequences; [03-web-office-design.md](03-web-office-design.md) Section 3.2 for the override Dialog with a required reason | W2 override Dialog, A2 rental flow, M4 rental kiosk, M5 rental mobile | Covered |
| Payment flow: card declined, insufficient funds, expired subscription, and webhook failure recoveries | [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 6.5 for billing cycle rules; [03-web-office-design.md](03-web-office-design.md) Section 3.3 for the M10 billing content mapped into Material 3 components, including the payment-failure MessageBar; [08-api-device-design.md](08-api-device-design.md) Sections 5 and 6 for billing resources and webhook delivery; [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) Section 3.2 for customer payment confirmation in the rental flow | M10 billing and A2 rental flow | Covered |
| Interaction and motion notes: page and modal transitions, skeleton shimmer, reduced-motion handling, and the meaningful-versus-decorative distinction | [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 5 carries the motion tokens traced to EXPERIENCE.md Section 4; [02-design-systems.md](02-design-systems.md) Section 5.3 carries the mobile reduced-motion rule | No dedicated motion frame. Writers apply the tokens inside W, A, and M frames | Covered |
| Responsive band, mobile 320px to 767px: single column, hamburger navigation, bottom actions, and at least 48 by 48dp touch targets | [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) Sections 6 and 7; [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) Section 6; [02-design-systems.md](02-design-systems.md) Section 5.3 for Material Design 3 touch targets | A1 home, A2 rental, A3 wallet at 390 by 844px, and A4 courier deposit at 430 by 900px | Covered |
| Responsive band, tablet 768px to 1023px: two columns, collapsible sidebar, locker grid layout, and touch plus mouse support | [03-web-office-design.md](03-web-office-design.md) Section 5 states the tablet office adaptations, including the collapsed navigation rail and stacked Cards; [06-kiosk-design.md](06-kiosk-design.md) Section 4 carries assistive operation at kiosk geometry. Writers draw no separate tablet frame in this set; the kiosk frames record the tablet-geometry pattern | M4, M6, M7, and M9 kiosk-geometry frames serve as the tablet pattern record. W1 and W2 state the tablet office layout in text | Covered |
| Responsive band, desktop 1024px and wider: multi-column layout, fixed sidebar, full grids, hover states, and keyboard navigation | [03-web-office-design.md](03-web-office-design.md) Section 5 states the desktop bands from 1024px to 1439px and at 1440px and wider; [02-design-systems.md](02-design-systems.md) Sections 2 and 5.2 carry the Material Design 3 density, focus, and contrast rules | W1 and W2 at 1440 by 900px, plus M1, M2, M3, M10, M11, and M12 desktop frames | Covered |

## 5. DESIGN component anchoring

Writers anchor each DESIGN.md Section 2 component spec to the component token row in [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6, where writers restate the load-bearing state values for the mockup task. Writers mark every row Proposed because DESIGN.md is a design source and no built interface evidences the values. The Navigation spec states a desktop bar with five destinations and a mobile hamburger pattern, with `navigation` role, `aria-expanded` and `aria-controls` on the hamburger button, and `aria-current="page"` on the active destination. Writers record that content here as a short restated requirement statement and anchor the gap in AG-01.

| DESIGN.md component | New anchor | Status |
|---|---|---|
| Button: primary, secondary, destructive, and ghost variants; small, medium, and large heights at 32px, 40px, and 48px; hover, focus, active, disabled, and loading states; 48dp minimum touch target on mobile | [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6, Button row; [02-design-systems.md](02-design-systems.md) Section 6 for the Material Design 3 component set | Covered |
| Text Input: default, hover, focus, error, and disabled states with label, `aria-invalid`, and `aria-describedby` behaviour | [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6, Text input row; [03-web-office-design.md](03-web-office-design.md) Section 3.2 binds the W2 filter Inputs and the override reason Input to the input states | Covered |
| Card: default, hover, and interactive states with optional header and footer and `article` role for standalone cards | [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6, Card row; [03-web-office-design.md](03-web-office-design.md) Sections 3.1 and 3.2 place summary Cards on W1 and the detail Card on W2 | Covered |
| Modal: open and closing states, 50 percent overlay, dialog role, focus trap, Escape close, and focus return to the trigger | [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6, Modal row; [03-web-office-design.md](03-web-office-design.md) Section 3.3 applies the Dialog pattern with focus trap and Escape close to the override, assignment, and export confirmations | Covered |
| Navigation: desktop bar and mobile hamburger with the accessibility attributes restated in the paragraph before this table | No Navigation row exists in [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6. Partial anchors exist in prose: [02-design-systems.md](02-design-systems.md) Section 2.3 builds the office navigation rail and top bar from alias groups, and [03-web-office-design.md](03-web-office-design.md) Section 3.1 places the navigation rail on W1. Writers record the missing token row as AG-01 | Gap (AG-01) |
| Loading and Skeleton: neutral skeleton background with shimmer, spinner rotation, `aria-busy`, and `role="status"` behaviour | [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6, Loading and skeleton row; [03-web-office-design.md](03-web-office-design.md) Section 7 carries the office loading and error states | Covered |
| Error Banner: error, warning, success, and info states with light backgrounds, left borders, icons, and assertive or polite live regions | [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6, Error banner row; [03-web-office-design.md](03-web-office-design.md) Section 3.3 binds MessageBar intent styling to the error banner tokens until the generated Material Design 3 theme states component values | Covered |

Writers record one version tension for the accessibility contract. DESIGN.md Section 3 states a WCAG 2.1 AA contract, with contrast tables, keyboard, touch target, and screen reader checklists carried as unchecked boxes in the source. The framework register in [standards-register.md](../../../00-framework/standards-register.md) governs new interface work at WCAG 2.2, and documents 02 to 06 in this folder target WCAG 2.2 AA checks while claiming no compliance. Writers therefore carry DESIGN.md Section 3 forward as provenance for contrast ratios and checklist intent, and writers test new frames against the WCAG 2.2 target. Writers note that [11-verification-design.md](11-verification-design.md) Section 2.3 already flags the same tension where NFR-024 still states WCAG 2.1 AA. Writers treat every unchecked source checklist item as Not run until a test record exists, and writers carry the source contrast defect forward unchanged: the input border pair states 1.5 to 1 against a stated 3 to 1 requirement in [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 7. Section 7 records the version reconciliation as AG-08.

## 6. specv2 and spe anchoring

### 6.1 Specialist-agent team to skill map and role guides

The specv2.md Section 3 team names one lead orchestrator, A0, and 19 specialist agents, A1 to A19, each with a distinct responsibility and document ownership, plus activation rules that select specialists per work package and a six-step discover, assess, model, produce, audit, finalize workflow. Writers anchor the team forward in two new locations. [skill-map.md](../../../04-agents-mcp-skills/skill-map.md) carries the activation logic: each installed skill states its firing condition, its inputs, its output, and the verification gate it feeds, and the sequencing rules state the run order. The role guides in [docs/01-roles/](../../../01-roles/README.md) carry ownership: 18 role guides state what each role owns, reads first, produces, hands off, and proves at the gate. Document 01 in this folder names the Business Analyst and Locker Domain Expert guides for discovery work, and documents 02 to 11 name their owning consultants and engineers in the same pattern.

Writers record the translation honestly. The new set collapses 19 specv2 specialists into 18 role guides plus the skill map, and the A0 to A19 identifiers do not survive the translation. No new document maps an old A identifier to a role guide or skill. Writers record the missing alias table as AG-06.

### 6.2 Quality gates to verification gates

The specv2.md Section 8 gates name 12 acceptance conditions: repository evidence, scope, standards, requirements, architecture, domain, security, compliance, testing, operations, consistency, and maintainability. Writers anchor the gates to [verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md), which defines eight G gates for this documentation framework: G-LINK, G-TRACE, G-ID-COVER, G-PHRASE, G-STANDARDS, G-PROSE, G-MOCKUP, and G-PDF. Writers map the two sets as follows and claim no one-to-one correspondence.

| specv2.md Section 8 gate | New G gate or anchor | Status |
|---|---|---|
| Repository evidence | G-TRACE, which fails a sampled trace row when the named source path, requirement ID, or test hook lacks evidence | Covered |
| Scope | G-ID-COVER for requirement scope, plus [document-control.md](../../../00-framework/document-control.md) for document scope and naming | Covered |
| Standards | G-STANDARDS, which checks the register for publisher URL and retrieval date on every cited standard | Covered |
| Requirements | G-ID-COVER and G-TRACE together: every inventory ID appears in the SRS, a module file, or the contradiction log, and sampled rows trace end to end | Covered |
| Architecture | G-TRACE sampled rows, plus the architecture description checks in [11-verification-design.md](11-verification-design.md) Sections 7 and 8 | Covered |
| Domain | G-ID-COVER over the module files, which carry the domain rules per module | Covered |
| Security | No standalone G gate. Security acceptance routes to [10-security-design.md](10-security-design.md) decisions and the per-surface security tests in [11-verification-design.md](11-verification-design.md) | Gap (AG-07) |
| Compliance | G-STANDARDS for standards claims, with the framework rule that no document asserts certification or legal compliance without evidence, stated in [evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md) | Covered |
| Testing | G-TRACE test-hook segment, plus the per-surface test architecture in [11-verification-design.md](11-verification-design.md). Writers mark every test hook Proposed and Untested until a test record exists | Covered as design, Not run as evidence |
| Operations | No standalone G gate. Operations acceptance routes to the gate dashboard fields in [11-verification-design.md](11-verification-design.md) Section 9.2 and the runbook in [runbook.md](../08-operations/runbook.md) | Gap (AG-07) |
| Consistency | G-LINK for cross-references, G-PHRASE for prompt index integrity, and G-PROSE for prose consistency | Covered |
| Maintainability | G-LINK plus the owner, status, and review rules in [document-control.md](../../../00-framework/document-control.md). Writers state owner and status at the head of documents in this folder | Covered |

### 6.3 Traceability model

The specv2.md Section 5 model traces a business objective through outcomes and capabilities, modules and vertical slices, requirements, architecture contracts, stories and implementation evidence, and verification and compliance evidence, with stable IDs at every level and an evidence status table. Writers anchor the model to [evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md), which carries the same evidence vocabulary as the v2 set README and states the operational trace chain for this repository: source path, module file, requirement ID, story ID, test hook. Writers use the shorter chain in every trace row in the new set and keep the specv2 longer chain as the provenance model that explains why each segment exists. Writers adopt no GOAL, CAP, MOD, VS, EVT, DATA, CTRL, or EVID prefixes in this set. Requirement, story, ADR, and test identifiers carry the trace instead. Writers mark the prefix non-adoption as a deliberate translation, not as missing content, and reviewers raise an AG entry only if a later phase needs the longer chain.

### 6.4 spe.md generic system to the framework folder

The spe.md document states a generic multi-agent documentation system: an organizational structure with a lead architect and specialists, mandatory agent rules covering evidence before documentation, no invented facts, separation of implemented from proposed capability, traceability, single source of truth, consistent terminology, and independent verification, a repository inspection protocol, and a document quality standard. Writers anchor the generic system to `docs/00-framework/`: [document-control.md](../../../00-framework/document-control.md) carries naming, versioning, review, and approval records under ISO/IEC/IEEE 15289; [lifecycle-and-roles.md](../../../00-framework/lifecycle-and-roles.md) carries life cycle stages, process ownership, and role assignments; [standards-register.md](../../../00-framework/standards-register.md) carries edition-aware standard selection; and [evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md) carries the evidence rules, including the freeze rule that keeps `frozen archive` read-only during documentation work. Writers carry the mandatory agent rules forward as framework practice and as the firing conditions in [skill-map.md](../../../04-agents-mcp-skills/skill-map.md), not as LockSys product content. Writers mark spe.md Covered.

## 7. Gaps and reconciliations

Writers assign each gap an AG identifier, name the frozen archive source, name the new document patch that closes the gap, and name the owner role who reconciles the gap. Writers close a gap only when the patch lands and a reviewer records the closure. AG-03 records a closure that this map itself performs.

| ID | Gap | Frozen archive source | New doc patch needed | Owner role | Disposition |
|---|---|---|---|---|---|
| AG-01 | The Navigation component has no token row. DESIGN.md specifies desktop and mobile navigation states and attributes, surface documents build navigation rails and bars from prose, and design-tokens Section 6 carries no Navigation row for mockup writers to consume | DESIGN.md Section 2, Navigation subsection | Add a Navigation row to [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6 stating the desktop bar, mobile hamburger, active-item, and attribute values the mockup task consumes. Writers of [02-design-systems.md](02-design-systems.md) and [03-web-office-design.md](03-web-office-design.md) then cite the row instead of prose | UI Designer | Patched 2026-12-15, pending reviewer rerun |
| AG-02 | The IT Asset Checkout journey has no explicit end-to-end journey in the new set. Document 01 Section 5 carries rental, parcel, office operations with evidence export, and tenant onboarding, and carries IT asset content only as actor duties, charging state, and FR-031 to FR-036 in the module file. No frame draws the checkout handoff | EXPERIENCE.md Journey 3; epic.md Journey 3 | Add a Journey E for IT asset checkout and check-in to [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 5 with surface handoffs, and add the checkout and check-in screens to the frame plans in [03-web-office-design.md](03-web-office-design.md) and [06-kiosk-design.md](06-kiosk-design.md) | Business Analyst, with the Locker Domain Expert for IT assets | Patched 2026-12-15, pending reviewer rerun |
| AG-03 | Only 38 of 91 story IDs appear inside the 11-end-to-end-system-design folder before this map. Writers verified the audit by filename extraction: 91 of 91 IDs appear under `docs/05-projects/locksys/` overall, so the gap is folder-local, not set-wide | `stories/` folder, 91 story files | Section 3 of this map lists all 91 IDs grouped by epic with surface and module anchors. Reviewers rerun the filename extraction against Section 3 to confirm the closure | Business Analyst, with the Technical Writer as index keeper for this folder | Closed by this map, pending reviewer rerun of the ID extraction |
| AG-04 | The arch.md t-shirt size estimates and recommended phasing in Section 6 carry no design anchor in the new set | arch.md Section 6 | No patch to any design document. Writers route estimates to [roadmap.md](../02-planning/roadmap.md) only if the sponsor requests a planning estimate, and writers mark any routed estimate as planning provenance at Proposed status | Delivery Manager | Planning-only disposition. Writers close this entry as decided, with no design patch |
| AG-05 | Persona labels in the platform epic file differ from the ACT register names. The source names a Staff Operator, an Evidence Officer, a Finance Admin, a Corporate Account Manager, and a Compliance Auditor. The register names ACT-01 to ACT-12, groups staff duties under Support and Operations, and names a Law Enforcement Officer, a Finance Manager, and a Security Auditor. Readers who search by the source labels find no match | epic.md Section 3 | Add a label alias table to [srs.md](../01-requirements/srs.md) Section 3 or to [01-discovery-ba-domain.md](01-discovery-ba-domain.md) Section 2 mapping each source persona label to its ACT ID or grouped entry, and record the Staff Operator grouping explicitly | Business Analyst | Patched 2026-12-15, pending reviewer rerun |
| AG-06 | The specv2 specialist identifiers A0 to A19 survive nowhere in the new set. The skill map carries firing conditions and the role guides carry ownership, but no table maps an old A identifier to its new role guide or skill, so a reader cannot trace a specv2 assignment forward | specv2.md Section 3 | Add an alias appendix to [skill-map.md](../../../04-agents-mcp-skills/skill-map.md) mapping each A identifier to the role guide in `docs/01-roles/` and the skill that fires for that work, or record a decision that the identifiers retire without aliases | Technical Writer | Patched 2026-12-15, pending reviewer rerun |
| AG-07 | Two specv2 Section 8 gates, Security and Operations, have no standalone G gate in the framework gate table. Writers route both gates to design documents, but a gate runner who reads only verification-gates.md finds no pass condition for either gate | specv2.md Section 8 | Add mapping notes to [verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md) naming the owning sections in [10-security-design.md](10-security-design.md) and [11-verification-design.md](11-verification-design.md) Section 9.2, or add G-SEC and G-OPS rows with pass conditions | QA Engineer | Patched 2026-12-15, pending reviewer rerun |
| AG-08 | The accessibility contract version differs between sources. DESIGN.md states WCAG 2.1 AA with unchecked checklists, NFR-024 still states WCAG 2.1 AA, and the framework register plus documents 02 to 06 target WCAG 2.2 AA. Writers test to 2.2 and flag the NFR row, but no document records the reconciliation decision in one place | DESIGN.md Section 3; NFR-024 in [test-plans.md](../06-verification/test-plans.md) | Record the reconciliation in the contradiction log and in [11-verification-design.md](11-verification-design.md) Section 2.3: WCAG 2.2 AA governs new frame checks, DESIGN.md Section 3 ratios carry forward as provenance, the 1.5 to 1 input border defect stays open until a token patch lands, and every source checklist item stays Not run until a test record exists | QA Engineer, with the UI Designer for the token defect | Patched 2026-12-15, pending reviewer rerun |

## Traceability and status note

Writers trace every anchor in this map to a frozen archive source read directly for this phase (labelled in the row), and to the new anchor document named in the same row. Writers trace story coverage in Section 3 to the BMAD story filenames recorded in Section 3 of this map, to the acceptance criteria beside each story-linked requirement in [modules/](../modules/), and to the FR traces in [srs.md](../01-requirements/srs.md) and [traceability-matrix.md](../01-requirements/traceability-matrix.md). Writers trace journey, screen, and frame anchors to [01-discovery-ba-domain.md](01-discovery-ba-domain.md), surface documents 03 to 08, [09-e2e-architecture.md](09-e2e-architecture.md), and the frame inventory in [docs/mockup/README.md](../../../../design/README.md). Writers trace component anchors to [design-tokens.md](../../../../design/mockups/design-tokens.json) Section 6 and the accessibility reconciliation to [standards-register.md](../../../00-framework/standards-register.md) and [11-verification-design.md](11-verification-design.md) Section 2.3. Writers trace agent, gate, and framework anchors to [skill-map.md](../../../04-agents-mcp-skills/skill-map.md), [verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md), [evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md), and the role guides in `docs/01-roles/`.

Writers verify Section 3 by extracting story IDs from the story filenames and confirming each ID in exactly one epic row. Writers verify every internal link in this map resolves to a file on disk before they claim the map complete. Writers mark this map and every anchor in it Proposed. Writers claim no implemented, verified, tested, or approved behaviour from the frozen archive sources, and writers record token approval as Unknown. Approval record: none. Approver: Unknown. Date: 2026-12-15.

## Appendix: BMAD story titles (copied trait)

Writers copied story titles verbatim from the BMAD story files on 2026-12-15, before archive removal. Section 3 groups the same IDs by epic for surface anchoring. Restated story content lives in the use-case catalog and module documents.

| Story ID | BMAD story title |
|---|---|
| 1.1 | 1.1: Create Tenant with RLS and Slug Validation |
| 1.2 | 1.2: White-Label Branding per Tenant |
| 1.3 | 1.3: Feature Flag Management per Subscription |
| 1.4 | 1.4: SLA Configuration per Tenant |
| 1.5 | 1.5: Tenant Suspension and Reactivation |
| 1.6 | 1.6: GDPR Data Export (JSON/CSV) |
| 1.7 | 1.7: Tenant Deletion with PII Anonymization |
| 10.1 | 10.1: Payment Method Management via Stripe |
| 10.2 | 10.2: Invoice Generation Workflow |
| 10.3 | 10.3: Payment Processing via Stripe |
| 10.4 | 10.4: Subscription Billing Management |
| 10.5 | 10.5: Usage-Based Billing |
| 10.6 | 10.6: Revenue Reporting Dashboard |
| 11.1 | 11.1: Work Order CRUD |
| 11.2 | 11.2: Technician Assignment Workflow |
| 11.3 | 11.3: Maintenance Scheduling with Hangfire |
| 11.4 | 11.4: Parts Inventory Management |
| 11.5 | 11.5: Maintenance History Tracking |
| 11.6 | 11.6: Preventive Maintenance Scheduling |
| 12.1 | 12.1: Email Notifications via SendGrid |
| 12.2 | 12.2: SMS Notifications via Twilio |
| 12.3 | 12.3: Push Notifications |
| 12.4 | 12.4: Webhook Notifications |
| 12.5 | 12.5: In-App Notifications via SignalR |
| 12.6 | 12.6: Notification Template Management |
| 13.1 | 13.1: Implement User Registration Workflow |
| 13.2 | 13.2: Build JWT Authentication |
| 13.3 | 13.3: Add User Profile Management |
| 13.4 | 13.4: Implement RBAC Role Management |
| 13.5 | 13.5: Add TOTP-Based MFA |
| 13.6 | 13.6: Integrate SAML/OIDC SSO |
| 14.1 | 14.1: Webhook Registration and Management |
| 14.2 | 14.2: API Key Generation and Management |
| 14.3 | 14.3: Zapier Integration |
| 14.4 | 14.4: ERP Integration Connector |
| 14.5 | 14.5: Integration Health Monitoring with OpenTelemetry |
| 14.6 | 14.6: API Rate Limiting via Redis |
| 15.1 | 15.1: Subscription Plan Definition with CRUD |
| 15.2 | 15.2: Pricing Model Management |
| 15.3 | 15.3: Discount Code Management |
| 15.4 | 15.4: Plan Comparison Feature |
| 15.5 | 15.5: Plan Template System |
| 15.6 | 15.6: Pricing Analytics Dashboard |
| 2.1 | 2.1: Facility Hierarchy — Site/Zone/Bank/Unit CRUD |
| 2.2 | 2.2: Real-Time Dashboard with WebSocket Occupancy/Health |
| 2.3 | 2.3: MQTT Telemetry Ingestion and Storage |
| 2.4 | 2.4: ADA Compliance Tracking and Reporting |
| 2.5 | 2.5: Device Health Monitoring and Alerts |
| 3.1 | 3.1: Size-Based Locker Assignment |
| 3.2 | 3.2: Charging-Aware Assignment for IT Assets |
| 3.3 | 3.3: Security-Level Assignment for Evidence |
| 3.4 | 3.4: Subscription-Based Locker Reservation |
| 3.5 | 3.5: Day-Use Time-Limited Assignment |
| 3.6 | 3.6: Manual Override with Audit Logging |
| 4.1 | 4.1: Implement 6-Digit PIN Validation |
| 4.2 | 4.2: Implement QR/JWT Token Validation |
| 4.3 | 4.3: Implement RFID Tag Validation |
| 4.4 | 4.4: Add Biometric Validation Support |
| 4.5 | 4.5: Implement Lockout After Failed Authentication Attempts |
| 4.6 | 4.6: Build Guest Pass Generation and Management |
| 4.7 | 4.7: Implement Instant Credential Invalidation |
| 5.1 | 5.1: Parcel Pre-Registration |
| 5.2 | 5.2: Courier Deposit Workflow |
| 5.3 | 5.3: Customer Pickup with QR/PIN |
| 5.4 | 5.4: Overdue Management |
| 5.5 | 5.5: Return-to-Sender Workflow |
| 5.6 | 5.6: Damage Claims |
| 6.1 | 6.1: IT Asset Registration with Metadata |
| 6.2 | 6.2: IT Asset Checkout Workflow with Charging Check |
| 6.3 | 6.3: IT Asset Check-In Workflow |
| 6.4 | 6.4: Real-Time Charging Status Monitoring |
| 6.5 | 6.5: Preventive Maintenance Scheduling for IT Assets |
| 6.6 | 6.6: MDM/CMDB Integration for IT Asset Discovery |
| 7.1 | 7.1: Evidence Registration with Metadata |
| 7.2 | 7.2: Immutable Chain of Custody Tracking |
| 7.3 | 7.3: Role-Based Access Control for Evidence |
| 7.4 | 7.4: Evidence Export with Chain of Custody Records |
| 7.5 | 7.5: Evidence Retention Management (7-Year Policy) |
| 7.6 | 7.6: Immutable Audit Trail with Cryptographic Integrity |
| 8.1 | 8.1: Key Registration with RFID Association |
| 8.2 | 8.2: Key Checkout Workflow |
| 8.3 | 8.3: Key Return Workflow |
| 8.4 | 8.4: Time-Based Access Scheduling |
| 8.5 | 8.5: Bulk Key Checkout |
| 8.6 | 8.6: Real-Time Key Location Tracking |
| 9.1 | 9.1: Subscription Plan Management CRUD |
| 9.2 | 9.2: Subscription Activation Workflow |
| 9.3 | 9.3: Usage Metering and Tracking |
| 9.4 | 9.4: Plan Upgrade and Downgrade Workflows |
| 9.5 | 9.5: Subscription Cancellation |
| 9.6 | 9.6: Subscription Renewal Management |
