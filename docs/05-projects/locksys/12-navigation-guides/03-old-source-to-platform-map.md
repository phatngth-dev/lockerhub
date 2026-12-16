# Old Source to Platform Map

Status: Proposed working guide. Evidence status: Source presence only for the old archive, with paths and counts verified by the tracked audit on 2026-12-15; all LockSys requirements remain Proposed. Owner role: Repository Evidence Analyst with the Technical Writer. Date: 2026-12-15.

## 1. What the old source is

The local `SSSS/Intern/` archive is an untracked, gitignored collection of predecessor and adjacent application snapshots. The tracked audit covers 61 groups: 57 nonempty and 4 empty or metadata-only. Those groups hold 308 project files, 53 solutions, 17,273 C# files, 30 test projects, and 851 migration scripts. The four locker lineages in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md) form the frozen code evidence set; the remaining product families sit outside that manifest and inform design only.

The archive is single-operator predecessor code. It holds no tenant entity, no platform-admin layer, and no multi-tenant schema. It is not a LockSys implementation. The tracked audit read source text only: it ran no build, test, migration, broker, or endpoint call, copied no secret value, and includes no runtime result.

### Mandatory boundaries

| Rule | Reason |
|---|---|
| Never read, quote, or link any file under `SSSS/Intern/Leave/`. | Sensitive HR material. The audit read zero files from that folder, and agents keep that exclusion. |
| Never edit, rename, delete, build, or run anything under `SSSS/Intern/`. | The archive stays a frozen local input. |
| Cite lineage and snapshot date in words in tracked product documents; keep full paths in the freeze manifest. | The repository writing rules require standalone product documents with provenance labels. |
| Treat source presence as presence only. | No requirement becomes Implemented, Verified, Tested, or Approved without narrow evidence and a recorded result. |
| Do not copy legacy schemas, auth filters, single-tenant assumptions, commented flows, or old target frameworks unchanged. | The old code predates the LockSys multi-tenant design and carries unresolved stack and security divergence. |

## 2. Tracked audit as the navigation layer

Read the [old-source audit README](../../../_audit/intern-code-audit/README.md) first. It indexes all 13 audit files and avoids opening the raw archive for orientation.

| Audit file | What it answers |
|---|---|
| [01-scope-and-method.md](../../../_audit/intern-code-audit/01-scope-and-method.md) | Archive boundary, exclusions, evidence vocabulary, counting method, and limits. |
| [02-source-inventory.md](../../../_audit/intern-code-audit/02-source-inventory.md) | All 61 groups with file, project, controller, entity, migration, test, target framework, and signal counts. |
| [03-locker-hub-apis.md](../../../_audit/intern-code-audit/03-locker-hub-apis.md) | locker-hub-apis lineage (June-15-2025) deep dive and active route map. |
| [04-locker-rental-lineage.md](../../../_audit/intern-code-audit/04-locker-rental-lineage.md) | locker-rental-apis (June-15-2025), lockerrental (June-29th-2024), Stripe flow, and snapshot differences. |
| [05-locker-vs-locksys-matrix.md](../../../_audit/intern-code-audit/05-locker-vs-locksys-matrix.md) | Requirement-by-requirement comparison of locker and adjacent code against FR-001 to FR-090 and the 15 module files. |
| [06-vending-ezybox-parts.md](../../../_audit/intern-code-audit/06-vending-ezybox-parts.md) | EzyBox, SingHealth, vending hardware, and parts vending snapshots. |
| [07-doors-facilities-and-dnc.md](../../../_audit/intern-code-audit/07-doors-facilities-and-dnc.md) | Hospital doors, DNC v2, DNC doors, and TTSH snapshots. |
| [08-asset-distribution-and-placement.md](../../../_audit/intern-code-audit/08-asset-distribution-and-placement.md) | Asset distribution, CSIT, HTX, and placement v2 snapshots. |
| [09-identity-ldap-and-integrations.md](../../../_audit/intern-code-audit/09-identity-ldap-and-integrations.md) | LDAP projects, Active Directory demos, identity patterns, and integration findings. |
| [10-other-product-families.md](../../../_audit/intern-code-audit/10-other-product-families.md) | SmartOffice, LTA, CityGym, ThemePark, HWL, IMDA, RP-OSE, basic APIs, KTPH, ASTAR, AH, SHTF, and hardware labs. |
| [11-lms-and-frontends.md](../../../_audit/intern-code-audit/11-lms-and-frontends.md) | PCMS Mandai LMS, Mandai LMS, CSIT LMS, and the Publish/CityGym output folder. |
| [12-demos-labs-and-placeholders.md](../../../_audit/intern-code-audit/12-demos-labs-and-placeholders.md) | Demo APIs, socket server, labs, request fixtures, blank templates, and empty folders. |
| [13-findings-contradictions-and-recommendations.md](../../../_audit/intern-code-audit/13-findings-contradictions-and-recommendations.md) | Findings F-01 to F-16, contradiction links, gaps, unknowns, and recommended next actions. |

## 3. Manifest locker lineages

The [source freeze manifest](../10-maintenance/source-freeze-manifest.md) records these four locker code lineages with hashes, file counts, and folder dates. Folder dates are labels; file modification times can postdate them.

| Lineage label in words | Folder date | Shape recorded in the manifest | Primary audit route |
|---|---|---|---|
| locker-hub-apis | 2025-06-15 | 605 files, 539 C# files, 36 controller files, 45 migration files | [03-locker-hub-apis.md](../../../_audit/intern-code-audit/03-locker-hub-apis.md) |
| locker-rental-apis | 2025-06-15 | 538 files, 457 C# files, 42 controller files, 17 migration files | [04-locker-rental-lineage.md](../../../_audit/intern-code-audit/04-locker-rental-lineage.md) |
| lockerrental | 2024-06-29 | 518 files, 446 C# files, 42 controller files, 11 migration files | [04-locker-rental-lineage.md](../../../_audit/intern-code-audit/04-locker-rental-lineage.md) |
| api-server-locker-hub | 2025-03-24 | 541 files, 481 C# files, 34 controller files, 21 migration files | [03-locker-hub-apis.md](../../../_audit/intern-code-audit/03-locker-hub-apis.md) and [13-findings-contradictions-and-recommendations.md](../../../_audit/intern-code-audit/13-findings-contradictions-and-recommendations.md) |

The archive is wider than these four lineages. LDAP projects at Jan-01st-2025 sit outside the manifest and confirm contradiction C-36. Non-locker families dominate the file count. The canonical legacy tree stays undecided at C-09 and gap G-04, so writers map no legacy controller to a designed surface behavior with confidence.

## 4. Old source to target platform routing

Use this table to send a predecessor capability to the right LockSys home. The target document owns the design; the old source supplies dated presence evidence or a warning.

| Old source capability or family | Target LockSys home | What the audit warns |
|---|---|---|
| Locker hub terminals, lockers, transactions, users, settings, templates, media, currencies, invoices | [facilities.md](../modules/facilities.md), [assignment-engine.md](../modules/assignment-engine.md), [access-credentials.md](../modules/access-credentials.md), [tenants.md](../modules/tenants.md), and [SRS](../01-requirements/srs.md) FR ranges | Hub has active admin and kiosk route families, but its Collect, Deposit, Retrieve, and RatingReport flows are commented out. Single-operator models lack tenant and platform-admin layers. |
| Rental lineage Stripe checkout and signed webhook handler | [billing.md](../modules/billing.md), [rentals.md](../modules/rentals.md), and [payment-provider-boundary.md](../../../16-commercial/payment-provider-boundary.md) | locker-rental-apis holds the only Stripe.net references and the only Stripe webhook controller. Gateway choice C-22 and webhook ownership C-40 stay open. |
| Parcel collect, deposit, retrieve, OTP, and transaction routes in newer hospital, DNC, TTSH, and related trees | [parcels.md](../modules/parcels.md) and [FR-025 to FR-030](../01-requirements/srs.md) | Newer trees activate parcel-style flows, but they stay single-operator and do not settle cold-chain, hold timing, or custody scope conflicts C-57 to C-61. |
| LDAP and Active Directory projects | [identity-users.md](../modules/identity-users.md) and OIDC target [ADR-023](../../../05-architecture/architecture-decisions/ADR-023-identity-authentication.md) | LDAP paths lie outside the manifest; SAML and OIDC versus LDAP login stays open at C-36. |
| Hardware, doors, vending, and device signals | [docs/09-hardware/](../../../09-hardware/), device security in [docs/12-security/](../../../12-security/), and HIL plan in [docs/14-quality/](../../../14-quality/) | Keyword hits count files, not working integrations. Hardware evidence cells are Unknown and no hardware validation exists. |
| SmartOffice assignment and task references | [assignment-engine.md](../modules/assignment-engine.md) and [maintenance.md](../modules/maintenance.md) | References are shallow. Assignment policy and work-order scope need the tracked design. |
| Adjacent vending, doors, asset distribution, LMS, and vertical demos | Audit files 06 to 12 only | Non-locker groups provide analogy, not LockSys requirement evidence. Keep them out of FR coverage claims. |
| Angular LMS frontends | [client architecture](../../../11-application-engineering/client-architecture.md) and `design/` pack | Three LMS snapshots are predecessor admin UI, not LockSys screens, tokens, or role permissions. Gap G-03 remains open. |
| All four locker lineages as a whole | [05-locker-vs-locksys-matrix.md](../../../_audit/intern-code-audit/05-locker-vs-locksys-matrix.md), 15 [module files](../modules/), and [contradiction log](../10-maintenance/contradiction-log.md) | Legacy code has zero evidence for evidence custody, key registry, work orders, technician scheduling, charging IT assets, and MDM or CMDB. Duplicate snapshots inflate apparent coverage. |

## 5. Headline findings to keep in view

| Finding | Navigation consequence |
|---|---|
| F-01 Archive breadth exceeds the freeze scope | Do not treat 61 groups as LockSys scope. Use the four manifest lineages plus the audit index. |
| F-02 Hub parcel flows are commented out | Do not present hub Collect, Deposit, Retrieve, or RatingReport as active endpoints. |
| F-03 Stripe appears only in the rental lineage | Map payment evidence to billing and rentals, and preserve open gateway and webhook decisions. |
| F-04 and F-07 Test projects exist, but no test result exists | 30 test projects across the archive, including 2 in locker-hub-apis, execute zero claimed results. Gap G-01 stays open. |
| F-05 Legacy schemas are single-tenant | New tenant, RLS, and platform-admin design is required. Schema reuse is unsafe. |
| F-06 Duplicate snapshots inflate coverage | Locker pairs share 446 and 480 C# paths. De-duplicate before quoting coverage. |
| F-08 CI configuration is absent | No automated build, test, or security gate evidence exists in the archive. |
| F-09 LDAP sits outside the manifest | Confirm C-36 before citing LDAP evidence. |
| F-10 Webhook evidence is payment-only | Integrations and notifications webhook contracts remain target design, with C-40 open. |
| F-11 No direct evidence for evidence, keys, maintenance, or charging IT assets | Treat those modules as design-only with no legacy implementation credit. |
| F-12 Mobile push is absent | Notification push requirements stay Proposed and mobile scope C-07 stays open. |
| F-13 Runtime baseline diverges | Archive targets span net8.0, net6.0, netcoreapp3.1, netstandard, .NET Framework v4.7.2, and net9.0 labs. C-13 and G-02 require a .NET 10 or funded extension decision before new implementation. |
| F-14 Frontend evidence is predecessor admin UI | No LockSys UI implementation claim. |
| F-15 Assignment and maintenance references are shallow | Treat adjacent SmartOffice and ThemePark findings as context only. |
| F-16 Secrets and HR data were excluded | Keep key names only; never copy values or read `Leave/`. |

## 6. How to use old source in a new task

1. Start from the target requirement ID or module file, not from a raw archive folder.
2. Open the [requirement-to-LockSys matrix](../../../_audit/intern-code-audit/05-locker-vs-locksys-matrix.md) and find the match label: Direct presence, Partial presence, Adjacent presence, No presence, or Contradictory or Unknown.
3. If you need a code symbol, record the lineage and snapshot date in words in the module evidence section or task note. Keep the full archive path in the freeze manifest or audit record.
4. Restate behavior in LockSys terms. Do not paste legacy table, entity, or controller assumptions into a new design or test.
5. Check [known-gaps.md](../10-maintenance/known-gaps.md) and the [contradiction log](../10-maintenance/contradiction-log.md) for an open blocker before relying on that behavior.
6. If an archive file changes, treat the change as new source material and route it through a change request that updates the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Do not silently edit a snapshot.
