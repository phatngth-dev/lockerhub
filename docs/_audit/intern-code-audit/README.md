---
id: AUDIT-INTERN-CODE
title: SSSS Intern Code Audit (AUDIT-INTERN-CODE)
status: draft
owner: A19-independent-technical-auditor
reviewers:
  - A0-documentation-architect
  - A1-repository-evidence-analyst
evidence_status: source-presence-only
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# SSSS Intern Code Audit

Status: draft. Evidence status: source-presence-only. This audit reads the untracked archive under `SSSS/Intern` and compares each discovered source snapshot with the current LockSys business planning, requirements, modules, architecture, and readiness records. It records source presence and comparison findings only. It makes zero Verified, Tested, or Approved product claim. No file in the tracked tree and no build or test run was used as product implementation evidence.

## Scope

The audit covers every product, lab, demo, and placeholder group under `SSSS/Intern` except the exclusions in [01-scope-and-method.md](01-scope-and-method.md). The inventory holds 61 groups: 57 nonempty groups and 4 empty or metadata-only groups. It excludes `Leave/` in full because that folder holds sensitive HR material, and it excludes build output folders and version control metadata.

The comparison baseline is the current LockSys documentation set:

- [SRS](../../05-projects/locksys/01-requirements/srs.md): 90 FR rows, FR-001 to FR-090, all Proposed, and 39 NFR rows with a duplicate NFR-016 identifier.
- [Source freeze manifest](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md): four legacy locker lineages and the frozen planning record.
- [Contradiction log](../../05-projects/locksys/10-maintenance/contradiction-log.md): C-01 to C-71, including C-09, C-13, C-22, and C-36.
- [Known gaps](../../05-projects/locksys/10-maintenance/known-gaps.md): G-01 to G-06.
- 15 module files under `docs/05-projects/locksys/modules/`: access-credentials, assignment-engine, billing, evidence, facilities, identity-users, integrations, it-assets, keys, maintenance, notifications, parcels, pricing-plans, rentals, and tenants.

## Audit files

| File | Scope |
|---|---|
| [01-scope-and-method.md](01-scope-and-method.md) | Archive boundaries, exclusions, status vocabulary, extraction method, and limits |
| [02-source-inventory.md](02-source-inventory.md) | All 61 discovered groups with file, project, controller, entity, migration, test, target framework, and integration counts |
| [03-locker-hub-apis.md](03-locker-hub-apis.md) | locker-hub-apis lineage (June-15-2025) deep dive and active route map |
| [04-locker-rental-lineage.md](04-locker-rental-lineage.md) | locker-rental-apis (June-15-2025), lockerrental (June-29th-2024), Stripe flow, and snapshot diff |
| [05-locker-vs-locksys-matrix.md](05-locker-vs-locksys-matrix.md) | Requirement-by-requirement comparison of locker and adjacent code against FR-001 to FR-090 and the 15 module docs |
| [06-vending-ezybox-parts.md](06-vending-ezybox-parts.md) | EzyBox, SingHealth, vending hardware, and parts vending snapshots |
| [07-doors-facilities-and-dnc.md](07-doors-facilities-and-dnc.md) | Hospital doors, DNC v2, DNC doors, and TTSH snapshots |
| [08-asset-distribution-and-placement.md](08-asset-distribution-and-placement.md) | Asset distribution, CSIT, HTX, and placement v2 snapshots |
| [09-identity-ldap-and-integrations.md](09-identity-ldap-and-integrations.md) | LDAP projects, Active Directory demos, identity patterns, and integration findings |
| [10-other-product-families.md](10-other-product-families.md) | SmartOffice, LTA, CityGym, ThemePark, HWL, IMDA, RP-OSE, basic APIs, KTPH, ASTAR, AH, SHTF, and hardware labs |
| [11-lms-and-frontends.md](11-lms-and-frontends.md) | PCMS Mandai LMS, Mandai LMS, CSIT LMS, and the Publish/CityGym output folder |
| [12-demos-labs-and-placeholders.md](12-demos-labs-and-placeholders.md) | Demo APIs, socket server, labs, request fixtures, blank templates, and empty folders |
| [13-findings-contradictions-and-recommendations.md](13-findings-contradictions-and-recommendations.md) | Consolidated findings, contradiction links, unknowns, and recommended next actions |

## Headline findings

| ID | Finding | Evidence status |
|---|---|---|
| F-01 | The archive is far wider than the four manifest-listed locker lineages: 57 nonempty groups, 308 project files, 53 solutions, and 17,273 C# files. Non-locker projects dominate file count and include vending, doors, asset distribution, LMS, identity, and vertical demos. | Presence |
| F-02 | locker-hub-apis holds active kiosk and admin route families for lockers, terminals, transactions, users, settings, templates, media, currencies, and invoices. Its kiosk Collect, Deposit, and Retrieve controllers and services are commented out, and RatingReportController is fully commented out. | Presence |
| F-03 | locker-rental-apis holds the only Stripe.net references and the only Stripe webhook controller among the locker lineages. The checkout creation and signed webhook handler exist in source. | Presence |
| F-04 | Test projects appear in 30 of the 61 groups, including 2 in locker-hub-apis and 3 each in DNC, hospital, and TTSH trees. No test run, result, coverage report, or CI execution record exists in the archive audit. | Presence, execution Unknown |
| F-05 | Legacy locker trees have no tenant entity, no platform-admin layer, and no multi-tenant schema. They implement single-operator locker management and are predecessor evidence, not a LockSys implementation. | Presence, mapping gap |
| F-06 | Source covers part of facilities, transactions, notifications, payments, users, and templates. Evidence, keys, maintenance work orders, IT asset charging, generic webhooks, API keys, rate limiting, and pricing analytics have little or no direct source presence. | Presence and gap |
| F-07 | LDAP projects exist at Jan-01st-2025 outside the manifest-listed trees, which confirms contradiction C-36. Active Directory demos exist in two other snapshots. | Presence |
| F-08 | Multiple lineage pairs duplicate most C# paths with small diffs: locker-rental-apis against lockerrental shares 446 paths with 414 identical, and locker-hub-apis against api-server-locker-hub shares 480 paths with 386 identical. This confirms C-09 and G-04. | Presence, diff from manifest |

## Provenance

Lineage labels in this audit use folder names and dates from the archive. The permanent freeze record stays in [source-freeze-manifest.md](../../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This audit edits no file in `SSSS/Intern` and adds no application code to the tracked repository.
