---
id: VERT-CAT
title: LockSys Vertical Catalog
status: draft
owner: A6-domain-module-architect
reviewers:
  - A3-product-business-analyst
  - A5-enterprise-system-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "9a8e1828fbfc5ea36f1cbb7d43932b490d731dea"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Vertical Catalog (VERT-CAT)

Owner: A6-domain-module-architect. Reviewers: A3-product-business-analyst, A5-enterprise-system-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. The A6 architect catalogs candidate business verticals for Phase 02. Readers use rows VERT-01 to VERT-14 to scope process work, capability trace work, and sponsor prioritization. Readers open the companion [business capability catalog](business-capabilities.md) for abilities CAP-01 to CAP-18 and the [persona and role catalog](persona-role-catalog.md) for ACT-01 to ACT-12.

Writers state the approval position in one sentence. No vertical in this catalog holds sponsor approval, and writers record every row as Proposed. The sponsor role owns vertical approval with a name and date record under the charter approval rule in the [project charter](../05-projects/locksys/00-governance/project-charter.md). Writers claim approval for zero rows.

## Sources and scope

Writers ground candidate names in tracked sources. The charter purpose names parcels, IT assets, evidence, keys, and rentals across many business verticals. The [epic restatement](../05-projects/locksys/02-planning/epics.md) gives Epic 5 (Parcel Delivery and Pickup), Epic 6 (IT Asset Management), Epic 7 (Evidence Management), Epic 8 (Key Management), and Epic 9 (Rentals and Subscriptions) Must priority. The Phase 00 module inventory in [module-inventory.md](../_discovery/module-inventory.md) names parcel delivery, IT asset custody, evidence storage, key management, banking, healthcare, education, government, and retail as candidate markets, and the prompt-pack project context Section 4 names parcel delivery, workplaces, campuses, residential buildings, retail pickup, IT asset custody, key management, evidence storage, and rental and storage cases. Writers record equipment and tools lending from the Phase 02 task sources. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers count 13 named candidate verticals (VERT-01 to VERT-13) and 1 residual row (VERT-14). Writers record the 14 or more verticals figure from the frozen planning sources as an ambition claim. The ambition figure approves no scope, prioritizes no row, and sets no release date. A sponsor decision with a name and date converts a row from candidate to approved scope.

## Definitions: four separate catalogs

> **Vertical.** A market and use-case domain with named users, a value proposition, and in-scope and out-of-scope processes, for example parcel delivery or evidence custody. This catalog counts verticals. Module names and slice names never count as verticals.
>
> **Business capability.** A customer-facing business ability, for example assigning a compartment or handing over custody. The companion capability catalog counts capabilities under CAP IDs. A capability name never counts as a vertical, a module, or a slice.
>
> **Platform module.** A platform capability grouping that owns requirements, boundaries, and dependencies, MOD-01 to MOD-15 in the Phase 00 module inventory. Fifteen modules hold design records in tracked module files and hold zero product implementation evidence in the tracked repository.
>
> **Vertical slice.** One handler-level capability inside one module, with its own request contract and acceptance criteria. Phase 00 records the slice count as Unknown in the [vertical slice inventory](../_discovery/vertical-slice-inventory.md), because no slice catalog exists in the tracked repository. Writers count no slice in this catalog.

Writers keep the four catalogs separate in every table. A count from one catalog proves no count in another catalog. A vertical row traces to supporting modules and capabilities, and the trace creates no equivalence among the catalogs.

## Actor key

Writers reuse ACT IDs from the persona and role catalog. ACT-01 Platform Admin operates tenant lifecycle duties. ACT-02 Tenant Admin administers one tenant. ACT-03 Site Manager runs one site. ACT-04 End User receives, rents, borrows, or retrieves items. ACT-05 Courier deposits and returns parcels. ACT-06 IT Admin runs device custody. ACT-07 Law Enforcement Officer registers and moves evidence. ACT-08 Maintenance Technician repairs devices and lockers. ACT-09 Finance Manager reviews invoices and subscriptions. ACT-10 Hardware Integrator configures devices. ACT-11 Security Auditor reviews access trails and exports audit evidence. ACT-12 Support Agent handles customer issues and escalations. ASTAKE-INT-01 API integrator acts through the platform API with no human interface. Writers record healthcare, education, banking, and government staff under the closest ACT anchor and mark each such mapping as an Assumption in the row.

## Process labels used in rows

The A6 architect proposed step labels for Phase 02 vertical traces. The business process catalog owns the canonical PROC namespace for lifecycle processes (PROC-01 to PROC-13). The Phase 02 integrator therefore renamed the vertical step labels in this document to STEP-01 to STEP-15. Vertical rows cite STEP labels for step order inside a lifecycle process and cite lifecycle processes by name where a row needs the canonical process.

| Label | Process |
|---|---|
| STEP-01 | Onboard tenant and site |
| STEP-02 | Deploy lockers and register devices |
| STEP-03 | Register item and manifest |
| STEP-04 | Assign or reserve a compartment |
| STEP-05 | Authorize access and open the compartment |
| STEP-06 | Deposit the item and confirm occupancy |
| STEP-07 | Notify the recipient or custodian |
| STEP-08 | Pick up, check out, or retrieve the item |
| STEP-09 | Hand over custody to the next custodian |
| STEP-10 | Return, renew, or release the item or stay |
| STEP-11 | Handle an exception or incident |
| STEP-12 | Maintain and repair lockers and devices |
| STEP-13 | Meter, bill, and settle charges |
| STEP-14 | Audit, export, and retain records |
| STEP-15 | Offboard the tenant or decommission the device |

## Release classification scale

Writers classify each row with one token. Token v1-candidate means the sources carry a dedicated module and a Must-priority epic for the domain, and the sponsor still owes an approval decision. Token later means writers hold the row as a site or integration variant of a v1-candidate domain, pending sponsor prioritization. Token research means writers hold the row pending domain, assurance, and regulatory research. Token unknown means writers hold insufficient source evidence for a release placement. Token excluded applies to platform features in the charter exclusion list (custom firmware, custom machine learning, blockchain, video surveillance, custom payment gateway, custom email and SMS providers, white-label mobile apps). Writers assign excluded to zero vertical rows, because the sources exclude features and name no excluded market.

## Vertical catalog

| ID | Vertical | Primary users (ACT refs) | Value proposition | In-scope processes (PROC labels) | Out-of-scope | Dependencies (MOD and CAP refs) | Hardware assumptions | Release classification | Approval status | Rationale evidence |
|---|---|---|---|---|---|---|---|---|---|---|
| VERT-01 | Parcel delivery and pickup | ACT-05 Courier; ACT-04 End User (recipient); ACT-03 Site Manager; ACT-12 Support Agent; ACT-02 Tenant Admin | Courier deposits and recipient collects around the clock at an unattended bank, with a timestamped record per deposit and pickup | STEP-03, STEP-04, STEP-05, STEP-06, STEP-07, STEP-08, STEP-10, STEP-11 | Courier transport and routing; parcel contents inspection | MOD-05 primary; MOD-01, MOD-02, MOD-03, MOD-04, MOD-12; CAP-06, CAP-03, CAP-05 | Sized compartment bank, controller, scanner or kiosk, occupancy sensing; manufacturer, model, protocol, and firmware Unknown | v1-candidate | Proposed; no sponsor approval recorded | MOD-05 and Epic 5 in the epic restatement (Must); charter purpose lists parcels first |
| VERT-02 | Workplace IT asset custody | ACT-06 IT Admin; ACT-04 End User (employee); ACT-03 Site Manager; ACT-08 Maintenance Technician | Staff issue, return, and charge laptops and devices under a custody record per handover | STEP-03, STEP-04, STEP-05, STEP-08, STEP-09, STEP-10, STEP-12 | Endpoint policy enforcement in the device management tool; bench repair | MOD-06 primary; MOD-03, MOD-04, MOD-11, MOD-14; CAP-07, CAP-17 | Charging compartment per device, power delivery per cell; locker model and metering Unknown | v1-candidate | Proposed; no sponsor approval recorded | MOD-06 and Epic 6 in the epic restatement (Must) |
| VERT-03 | Evidence and custody storage | ACT-07 Law Enforcement Officer; ACT-11 Security Auditor; ACT-03 Site Manager | Custodians deposit held items under restricted access, with a custody chain and retention control for court and audit review | STEP-03, STEP-04, STEP-05, STEP-09, STEP-10, STEP-14 | Forensic analysis; court case management; evidence vault construction | MOD-07 primary; MOD-03, MOD-04, MOD-12; CAP-08, CAP-17, CAP-18 | Access-controlled compartments with tamper sensing as a discovery item; retention period and certification Unknown | v1-candidate | Proposed; no sponsor approval recorded | MOD-07 and Epic 7 in the epic restatement (Must); compliance applicability record Unknown |
| VERT-04 | Key management | ACT-03 Site Manager; ACT-04 End User (key holder); ACT-12 Support Agent; ACT-11 Security Auditor | Sites issue and take back tagged keys on schedule, with a holder record per key movement | STEP-03, STEP-05, STEP-08, STEP-09, STEP-10 | Lock rekeying service; key cutting | MOD-08 primary; MOD-03, MOD-04; CAP-09, CAP-17 | Key cabinet with tagged slots or hooks and a reader; cabinet model and tag type Unknown | v1-candidate | Proposed; no sponsor approval recorded | MOD-08 and Epic 8 in the epic restatement (Must) |
| VERT-05 | Rental and storage, short-term and long-term | ACT-04 End User (renter); ACT-02 Tenant Admin; ACT-09 Finance Manager; ACT-03 Site Manager | Renters hold paid storage from hours to months under plan terms, with metering and renewal | STEP-01, STEP-04, STEP-05, STEP-08, STEP-10, STEP-13 | Item transport and moving service; insurance underwriting | MOD-09 primary; MOD-15, MOD-10, MOD-03; CAP-10, CAP-11, CAP-12 | Varied compartment sizes with occupancy sensing; payment point scope Unknown, custom payment gateway excluded by charter | v1-candidate | Proposed; no sponsor approval recorded | MOD-09 and Epic 9 in the epic restatement (Must); MOD-15 Pricing Plans |
| VERT-06 | Residential parcel rooms | ACT-04 End User (resident); ACT-05 Courier; ACT-03 Site Manager (building operator, Assumption mapping); ACT-02 Tenant Admin | Buildings receive resident parcels at an unattended in-building bank and remove lobby handoff duties | STEP-03, STEP-04, STEP-05, STEP-06, STEP-07, STEP-08, STEP-11 | Building access control master records; regulated mail handling pending counsel review | MOD-05, MOD-02, MOD-03, MOD-04, MOD-12; CAP-06 | In-building compartment bank with site power and network; per-site capacity Unknown | later | Proposed; no sponsor approval recorded | Context Section 4 names residential buildings as a candidate example; writers record VERT-06 as a site variant of VERT-01 with sponsor priority Unknown |
| VERT-07 | Campus lockers | ACT-04 End User (student or staff); ACT-03 Site Manager; ACT-02 Tenant Admin | Students and staff store personal items by the day or term near teaching and library spaces | STEP-04, STEP-05, STEP-08, STEP-10, STEP-13 | Timetabling and class scheduling; examination material custody | MOD-09, MOD-03, MOD-04, MOD-10; CAP-10, CAP-04 | General-purpose compartment banks; sizes, power, and network per campus Unknown | later | Proposed; no sponsor approval recorded | Context Section 4 and the Phase 00 inventory name campuses; rental pattern reuse holds as an Assumption; sponsor priority Unknown |
| VERT-08 | Retail pickup | ACT-04 End User (shopper); ACT-05 Courier (store depositor role, Assumption mapping); ACT-03 Site Manager (store manager); ASTAKE-INT-01 API integrator | Stores hand online orders to shoppers at a pickup bank with lighter counter staffing | STEP-03, STEP-04, STEP-05, STEP-06, STEP-07, STEP-08, STEP-10 | Shop catalogue and checkout; point-of-sale payment | MOD-05, MOD-14, MOD-03, MOD-04, MOD-12; CAP-06, CAP-16 | Store pickup bank plus order system integration; model and integration protocol Unknown | later | Proposed; no sponsor approval recorded | The Phase 00 inventory definitions box names retail as a candidate market; no dedicated module or epic exists |
| VERT-09 | Banking valuables custody | ACT-04 End User (account holder, Assumption mapping); ACT-03 Site Manager (branch custodian, Assumption mapping); ACT-11 Security Auditor | Customers place valuables under dual-record custody at a branch bank, with auditor-grade access trails | STEP-03, STEP-04, STEP-05, STEP-09, STEP-14 | Core banking ledger; valuables insurance | MOD-07 custody pattern, MOD-04, MOD-13; CAP-17, CAP-18, CAP-05 | High-assurance compartments or safes; certification and hardware class Unknown | research | Proposed; no sponsor approval recorded | The Phase 00 inventory names banking; assurance level, regulation, and hardware evidence stay Unknown; no dedicated module exists |
| VERT-10 | Healthcare item transfer | ACT-04 End User (clinical recipient, Assumption mapping); ACT-03 Site Manager (facility operator, Assumption mapping); ACT-11 Security Auditor | Clinical areas hand samples, documents, and equipment between departments under a timed custody record | STEP-03, STEP-05, STEP-09, STEP-11 | Diagnosis and specimen processing; medicine dispensing systems | MOD-07 custody pattern, MOD-04, MOD-12; CAP-17, CAP-08 (reuse fit Unknown) | Transfer lockers between clinical areas; refrigeration and validation needs Unknown | research | Proposed; no sponsor approval recorded | The Phase 00 inventory names healthcare; safety duties and regulation applicability stay Unknown; evidence module fit stays unproven |
| VERT-11 | Government records and custody storage | ACT-02 Tenant Admin (agency administrator, Assumption mapping); ACT-03 Site Manager (records officer, Assumption mapping); ACT-11 Security Auditor | Agencies store records under retention rules with exportable custody and audit evidence | STEP-03, STEP-09, STEP-10, STEP-14, STEP-15 | Records digitization service; citizen case workflow | MOD-07, MOD-09, MOD-01, MOD-13; CAP-08, CAP-18, CAP-10 | Archival compartments; residency, environment, and hardware Unknown | research | Proposed; no sponsor approval recorded | The Phase 00 inventory names government; procurement, residency, and compliance applicability stay Unknown |
| VERT-12 | Education custody of devices and materials | ACT-06 IT Admin (school IT staff, Assumption mapping); ACT-04 End User (student borrower); ACT-03 Site Manager | Institutions issue and take back school devices, laboratory items, and course materials per term | STEP-08, STEP-09, STEP-10, STEP-12 | Curriculum and student records; examination custody with boundary Unknown | MOD-06, MOD-09, MOD-08; CAP-07, CAP-10 | Device charging lockers and tagged storage; fleet sizes Unknown | unknown | Proposed; no sponsor approval recorded | The Phase 00 inventory names education; writers record the boundary with VERT-07 campus storage as Unknown, and sponsor intent as unrecorded |
| VERT-13 | Equipment and tools lending | ACT-04 End User (borrower); ACT-03 Site Manager (depot manager, Assumption mapping); ACT-08 Maintenance Technician | Depots lend tools and equipment against a checkout record with condition notes at return | STEP-08, STEP-09, STEP-10, STEP-12 | Tool manufacture and repair bench work; consumable sales | MOD-06 checkout pattern, MOD-08 tracking pattern, MOD-11; CAP-07, CAP-17 | Sized cabinets or peg storage with tag or scan capture; model Unknown | unknown | Proposed; no sponsor approval recorded | Phase 02 task sources name equipment and tools lending as a candidate; checkout pattern reuse holds as an Assumption; no dedicated module or epic exists |
| VERT-14 | Residual row for additional named candidates | Unknown | Unknown | Unknown | Writers assign no process scope to the residual row | Unknown; platform modules MOD-01 to MOD-15 serve any future row through CAP tracing | Unknown | unknown | Proposed; no sponsor approval recorded | Sources speak of further verticals in general terms under the 14 or more ambition; writers open a named row after a source names a market with users and processes |

## Reading notes and open points

Writers record three boundary facts for reviewers. First, VERT-07 campus lockers and VERT-12 education custody overlap on student storage and school devices. Writers keep separate rows because the sources name campuses and education separately, and writers record the boundary as Unknown pending sponsor input. Second, VERT-06 residential parcel rooms, VERT-07 campus lockers, and VERT-08 retail pickup reuse VERT-01 and VERT-05 workflows at distinct sites. Site reuse creates no release approval for the variant row. Third, VERT-09 to VERT-13 reuse custody and checkout patterns from MOD-06, MOD-07, and MOD-08. Writers mark pattern fit as Assumption or Unknown per row and claim no validated fit.

Writers carry four open points to the sponsor and the Phase 02 integrator. One, the sponsor records an approval decision per v1-candidate row (VERT-01 to VERT-05) with a name and date, or records a deferral. Two, the integrator completed the STEP renaming described above; Phase 03 confirms the step-to-lifecycle mapping per vertical. Three, hardware discovery records manufacturer, model, controller revision, firmware version, and protocol per vertical before requirements lock hardware assumptions. Four, counsel records regulation applicability per research row (VERT-09 to VERT-11) with jurisdiction and evidence needs.

## Traceability and status note

Writers trace vertical names to the charter purpose and scope in the [project charter](../05-projects/locksys/00-governance/project-charter.md), to Epic 5 to Epic 9 priority in the [epic restatement](../05-projects/locksys/02-planning/epics.md), to MOD-01 to MOD-15 in the [module inventory](../_discovery/module-inventory.md), to the slice definition and Unknown count in the [vertical slice inventory](../_discovery/vertical-slice-inventory.md), and to ACT-01 to ACT-12 in the [persona and role catalog](persona-role-catalog.md). Writers trace capability references to CAP-01 to CAP-18 in the [business capability catalog](business-capabilities.md). Writers mark every row Proposed. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A6-domain-module-architect | Initial Phase 02 vertical catalog VERT-01 to VERT-14 | Pending A3, A5, and A0 review |
