---
id: CAP-CAT
title: LockSys Business Capability Catalog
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

# LockSys Business Capability Catalog (CAP-CAT)

Owner: A6-domain-module-architect. Reviewers: A3-product-business-analyst, A5-enterprise-system-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. The A6 architect maps customer-facing business abilities to platform modules for Phase 02. Readers use rows CAP-01 to CAP-18 to trace a business ability to its owning module, its supporting modules, and the verticals it serves. Readers open the companion [vertical catalog](vertical-catalog.md) for VERT-01 to VERT-14 and the [persona and role catalog](persona-role-catalog.md) for ACT-01 to ACT-12.

Writers state the approval position in one sentence. No capability in this catalog holds sponsor approval, and writers record every row as Proposed. Approval record: none. Approver: Unknown.

## Non-equivalence note

Capabilities, modules, and vertical slices form three separate catalogs, and verticals form a fourth catalog in the companion document. A capability counts in CAP-CAT. A module counts in the Phase 00 module inventory under MOD-01 to MOD-15. A slice counts in a slice catalog that Phase 00 records as Unknown in the [vertical slice inventory](../_discovery/vertical-slice-inventory.md), because no slice catalog exists in the tracked repository. Writers therefore state the limit plainly: eighteen capabilities imply no module count, no slice count, and no vertical count. A capability may map to one primary module and several supporting modules, and several capabilities may share one primary module. Module files in [modules](../05-projects/locksys/modules/) hold the module design records for MOD-01 to MOD-15, and writers claim zero product implementation evidence from those files.

## Sources and reading rules

Writers ground module names in the Phase 00 [module inventory](../_discovery/module-inventory.md) and in tracked module files under [modules](../05-projects/locksys/modules/). Writers ground epic scope in the [epic restatement](../05-projects/locksys/02-planning/epics.md) and vertical candidates in the [project charter](../05-projects/locksys/00-governance/project-charter.md) and the vertical catalog. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers apply three reading rules per row. First, the primary module owns the capability trace. Requirements work traces the capability to the primary module file first. Second, supporting modules supply inputs, events, or settlement steps and hold no ownership of the capability. Third, the verticals served cell lists candidate verticals from the vertical catalog. A platform capability that serves every tenant lists all vertical rows. A domain capability lists the verticals whose users invoke the ability, with fit marks where reuse stays an Assumption or Unknown.

## Capability map

| ID | Capability (customer-facing ability) | Primary module | Supporting modules | Verticals served (VERT refs) |
|---|---|---|---|---|
| CAP-01 | Onboard a tenant organisation and set tenant scope | MOD-01 [Tenants](../05-projects/locksys/modules/tenants.md) | MOD-13, MOD-15 | All candidate verticals, VERT-01 to VERT-14 at platform scope |
| CAP-02 | Configure facilities, locker banks, and devices | MOD-02 [Facilities](../05-projects/locksys/modules/facilities.md) | MOD-01, MOD-11 | All candidate verticals, VERT-01 to VERT-14 at platform scope |
| CAP-03 | Assign a compartment to an item, asset, or stay | MOD-03 [Assignment Engine](../05-projects/locksys/modules/assignment-engine.md) | MOD-02, MOD-05, MOD-06, MOD-07, MOD-08, MOD-09 | VERT-01 to VERT-13 (deposit, custody, and storage verticals) |
| CAP-04 | Reserve a compartment ahead of arrival | MOD-03 [Assignment Engine](../05-projects/locksys/modules/assignment-engine.md) | MOD-09, MOD-05 | VERT-01, VERT-05, VERT-07, VERT-08 |
| CAP-05 | Issue, present, and revoke a physical access credential | MOD-04 [Access Credentials](../05-projects/locksys/modules/access-credentials.md) | MOD-13, MOD-02 | VERT-01 to VERT-13 |
| CAP-06 | Deposit a parcel and release it to the recipient | MOD-05 [Parcels](../05-projects/locksys/modules/parcels.md) | MOD-03, MOD-04, MOD-12 | VERT-01, VERT-06, VERT-08 |
| CAP-07 | Check out and return an IT asset, with charging state tracked | MOD-06 [IT Assets](../05-projects/locksys/modules/it-assets.md) | MOD-03, MOD-04, MOD-11, MOD-14 | VERT-02; VERT-12 and VERT-13 by checkout pattern reuse (fit Assumption) |
| CAP-08 | Register a held item and maintain its custody chain, evidence pattern | MOD-07 [Evidence](../05-projects/locksys/modules/evidence.md) | MOD-03, MOD-04, MOD-12 | VERT-03; VERT-11 government records custody (fit Unknown) |
| CAP-09 | Check out, return, and locate a key | MOD-08 [Keys](../05-projects/locksys/modules/keys.md) | MOD-03, MOD-04 | VERT-04; VERT-12 laboratory and facility keys (fit Assumption) |
| CAP-10 | Rent storage for a term and manage renewal, extension, and release | MOD-09 [Rentals](../05-projects/locksys/modules/rentals.md) | MOD-15, MOD-10, MOD-03 | VERT-05, VERT-07, VERT-11, VERT-12 |
| CAP-11 | Define a pricing plan and price a stay or subscription | MOD-15 [Pricing Plans](../05-projects/locksys/modules/pricing-plans.md) | MOD-01, MOD-09, MOD-10 | VERT-05 as the primary commercial vertical; platform pricing scope for tenant contracts |
| CAP-12 | Invoice a tenant or renter and collect payment through a provider | MOD-10 [Billing](../05-projects/locksys/modules/billing.md) | MOD-15, MOD-09, MOD-01 | VERT-05; VERT-07 campus term billing (provider scope Unknown) |
| CAP-13 | Notify the right user of deposit, pickup, expiry, return, or fault | MOD-12 [Notifications](../05-projects/locksys/modules/notifications.md) | MOD-01, MOD-13 | VERT-01 to VERT-13 |
| CAP-14 | Raise a work order, repair a locker or device, and return it to service | MOD-11 [Maintenance](../05-projects/locksys/modules/maintenance.md) | MOD-02, MOD-06 | VERT-01 to VERT-13 |
| CAP-15 | Register users, authenticate sign-in, and assign platform roles | MOD-13 [Identity and Users](../05-projects/locksys/modules/identity-users.md) | MOD-01, MOD-04 | All candidate verticals, VERT-01 to VERT-14 at platform scope |
| CAP-16 | Connect a partner or tenant system through API or webhook events | MOD-14 [Integrations](../05-projects/locksys/modules/integrations.md) | MOD-01, MOD-13 | VERT-01, VERT-02, VERT-08 with retail and partner integration emphasis |
| CAP-17 | Hand custody of an item from one custodian to the next, with a timestamped record | MOD-07 [Evidence](../05-projects/locksys/modules/evidence.md) | MOD-05, MOD-06, MOD-08, MOD-04 | VERT-02, VERT-03, VERT-04, VERT-09, VERT-10, VERT-11, VERT-13 |
| CAP-18 | Produce access trails and custody exports for review | MOD-13 [Identity and Users](../05-projects/locksys/modules/identity-users.md) | MOD-07, MOD-05, MOD-06, MOD-08, MOD-01 | VERT-03, VERT-09, VERT-11; platform audit scope for all verticals |

## Coverage checks

Writers record three coverage counts for reviewers. First, each module MOD-01 to MOD-15 holds primary ownership of at least one capability. MOD-03, MOD-07, and MOD-13 each hold two primaries (CAP-03 and CAP-04; CAP-08 and CAP-17; CAP-15 and CAP-18), and the remaining twelve modules hold one primary each, for eighteen capabilities in total. Second, each named vertical VERT-01 to VERT-13 appears in at least one verticals served cell. VERT-10 healthcare transfer appears through CAP-17 custody handover and the platform cells CAP-05 and CAP-13, with fit Unknown. Third, the residual row VERT-14 appears at platform scope in CAP-01, CAP-02, and CAP-15, and holds no dedicated capability. Writers assign a dedicated capability to VERT-14 after the sponsor names a market with users and processes.

Writers record two naming distinctions for trace work. CAP-05 governs physical access credentials for compartments (PIN, QR, RFID, and biometric methods per module record), and CAP-15 governs platform sign-in identity and roles. A trace that merges the two abilities loses the revocation path for compartment access and the role grant path for office work, so requirements work keeps CAP-05 and CAP-15 apart. CAP-03 assigns a compartment at operation time, and CAP-04 reserves a compartment ahead of arrival. Rental booking inside CAP-10 consumes CAP-04 reservations for term storage, and parcel pre-registration inside CAP-06 consumes CAP-04 reservations for expected deposits.

## Open points

Writers carry three open points to reviewers and the Phase 02 integrator. One, the A5 reviewer confirms primary module ownership for CAP-17 and CAP-18, because custody handover spans MOD-05, MOD-06, MOD-07, and MOD-08, and audit export spans every domain module. Two, the A3 reviewer confirms verticals served cells for research rows VERT-09 to VERT-11 and for pattern reuse marks in CAP-07 and CAP-09. Three, requirements work in a later phase assigns slice IDs (VS IDs) per module after the sponsor approves the slice counting unit, and states no slice count before that catalog exists.

## Traceability and status note

Writers trace module IDs and names to the [module inventory](../_discovery/module-inventory.md) and to tracked files under [modules](../05-projects/locksys/modules/). Writers trace epic scope to FR coverage in the [epic restatement](../05-projects/locksys/02-planning/epics.md) and vertical names to the [vertical catalog](vertical-catalog.md) and the [project charter](../05-projects/locksys/00-governance/project-charter.md). Writers trace the slice Unknown status to the [vertical slice inventory](../_discovery/vertical-slice-inventory.md). Writers mark every capability Proposed. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A6-domain-module-architect | Initial Phase 02 capability catalog CAP-01 to CAP-18 | Pending A3, A5, and A0 review |
