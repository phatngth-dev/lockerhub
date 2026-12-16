# 14 Legacy Assessment

Status: Proposed domain index. Evidence status: Verified for paths, counts, and audit observations recorded on 2026-12-15; old-source presence never raises a LockSys requirement status. Owner role: Repository Evidence Analyst with the Technical Writer and System Architect. Date: 2026-12-15.

## 1. Purpose

This folder is the LockSys project home for predecessor source assessment and provenance: the old-source audit, repository and stack discovery, implementation-evidence baseline, module and vertical-slice inventories, dependency map, documentation gaps, source freeze manifest, lineage boundaries, findings F-01 to F-16, and the navigation guide for using legacy evidence. The Phase 99 Typst book compiles this legacy assessment context with the full old-source audit.

## 2. Source boundary and mandatory rules

The local old source archive is `SSSS/Intern/`. It is untracked and gitignored.

| Rule | Reason |
|---|---|
| Never edit, rename, delete, build, or run anything under `SSSS/Intern/`. | The archive stays a frozen local input. |
| Never read, quote, or link any file under `SSSS/Intern/Leave/`. | Sensitive HR material. The audit read zero files from that folder, and agents keep that exclusion. |
| Cite old-source lineage and snapshot date in words in tracked product documents. Keep full paths in the freeze manifest or audit. | Repository writing rules require standalone product documents. |
| Treat source presence as presence only. | No LockSys requirement becomes Implemented, Verified, Tested, or Approved from predecessor code. |
| Do not copy legacy schemas, auth filters, single-tenant assumptions, commented flows, or target frameworks unchanged. | Old code predates the LockSys multi-tenant design and carries stack and security divergence. |
| Treat the ideal folder `ideals/ReSys.AnyLock/` as read-only local input with its own `.git`. | Do not stage it or commit its files. Use the navigation crosswalk before reading it. |

Tracked writer notes cite lineage labels plus snapshot date in words and point to the [source freeze manifest](../10-maintenance/source-freeze-manifest.md) for full paths. The manifest lists four frozen locker lineages: locker-hub-apis dated 2025-06-15, locker-rental-apis dated 2025-06-15, lockerrental dated 2024-06-29, and api-server-locker-hub dated 2025-03-24. Folder dates are labels; file modification times can postdate them.

## 3. Old-source audit documents

| Audit file | What it answers |
|---|---|
| [README.md](../../../_audit/intern-code-audit/README.md) | Audit entry point, file index, headline counts, and findings F-01 to F-16. |
| [01-scope-and-method.md](../../../_audit/intern-code-audit/01-scope-and-method.md) | Archive boundary, exclusions, evidence vocabulary, counting method, and limits. |
| [02-source-inventory.md](../../../_audit/intern-code-audit/02-source-inventory.md) | All 61 groups with file, project, controller, entity, migration, test, target framework, and signal counts. |
| [03-locker-hub-apis.md](../../../_audit/intern-code-audit/03-locker-hub-apis.md) | locker-hub-apis lineage dated 2025-06-15, active route map, and internal structure. |
| [04-locker-rental-lineage.md](../../../_audit/intern-code-audit/04-locker-rental-lineage.md) | locker-rental-apis dated 2025-06-15 and lockerrental dated 2024-06-29, Stripe flow, and snapshot differences. |
| [05-locker-vs-locksys-matrix.md](../../../_audit/intern-code-audit/05-locker-vs-locksys-matrix.md) | Requirement-by-requirement comparison of locker and adjacent code against FR-001 to FR-090 and the 15 module files. |
| [06-vending-ezybox-parts.md](../../../_audit/intern-code-audit/06-vending-ezybox-parts.md) | EzyBox, SingHealth, vending hardware, and parts vending snapshots. |
| [07-doors-facilities-and-dnc.md](../../../_audit/intern-code-audit/07-doors-facilities-and-dnc.md) | Hospital doors, DNC v2, DNC doors, and TTSH snapshots. |
| [08-asset-distribution-and-placement.md](../../../_audit/intern-code-audit/08-asset-distribution-and-placement.md) | Asset distribution, CSIT, HTX, and placement v2 snapshots. |
| [09-identity-ldap-and-integrations.md](../../../_audit/intern-code-audit/09-identity-ldap-and-integrations.md) | LDAP projects, Active Directory demos, identity patterns, and integration findings. |
| [10-other-product-families.md](../../../_audit/intern-code-audit/10-other-product-families.md) | SmartOffice, LTA, CityGym, ThemePark, HWL, IMDA, RP-OSE, basic APIs, KTPH, ASTAR, AH, SHTF, and hardware labs. |
| [11-lms-and-frontends.md](../../../_audit/intern-code-audit/11-lms-and-frontends.md) | PCMS Mandai LMS, Mandai LMS, CSIT LMS, and the Publish and CityGym output folder. |
| [12-demos-labs-and-placeholders.md](../../../_audit/intern-code-audit/12-demos-labs-and-placeholders.md) | Demo APIs, socket server, labs, request fixtures, blank templates, and empty folders. |
| [13-findings-contradictions-and-recommendations.md](../../../_audit/intern-code-audit/13-findings-contradictions-and-recommendations.md) | Findings F-01 to F-16, contradiction links, gaps, unknowns, and recommended next actions. |

The audit read source text only. It ran no build, test, migration, broker, or endpoint call, copied no secret value, and records no runtime result.

## 4. Discovery and freeze records

| Record | Path | What it establishes |
|---|---|---|
| Source freeze manifest | [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md) | Frozen lineages, labels, dates, counts, and provenance rules for removed or local archives. |
| Repository inventory | [repository-inventory.md](../../../_discovery/repository-inventory.md) | Phase 00 repository baseline. |
| Technology stack | [technology-stack.md](../../../_discovery/technology-stack.md) | Detected stack, versions, and support observations. |
| Implementation evidence | [implementation-evidence.md](../../../_discovery/implementation-evidence.md) | Baseline evidence status and the documentation-only limit. |
| Module inventory | [module-inventory.md](../../../_discovery/module-inventory.md) | Module discovery from the frozen source baseline. |
| Vertical-slice inventory | [vertical-slice-inventory.md](../../../_discovery/vertical-slice-inventory.md) | Counted vertical slices against the 90 FR baseline. |
| Dependency map | [dependency-map.md](../../../_discovery/dependency-map.md) | Source and project dependency observations. |
| Documentation gap analysis | [documentation-gap-analysis.md](../../../_discovery/documentation-gap-analysis.md) | Documentation gaps identified in Phase 00. |
| Existing documentation audit | [existing-documentation-audit.md](../../../_discovery/existing-documentation-audit.md) | Audit of pre-existing documentation inputs. |
| Production plan | [documentation-production-plan.md](../../../_discovery/documentation-production-plan.md) | Documentation production plan and phase sequencing. |
| Tooling and agent readiness | [tooling-and-agent-readiness.md](../../../_discovery/tooling-and-agent-readiness.md) | Tooling and agent baseline observations. |
| Contradiction log | [contradiction-log.md](../10-maintenance/contradiction-log.md) | All 71 contradictions, including legacy scope and lineage entries. |
| Known gaps | [known-gaps.md](../10-maintenance/known-gaps.md) | Gaps G-01 to G-06 including G-04 canonical legacy tree. |
| Maintenance plan | [maintenance-plan.md](../10-maintenance/maintenance-plan.md) | Review and update duties for the project set. |
| Old-source navigation route | [03-old-source-to-platform-map.md](../12-navigation-guides/03-old-source-to-platform-map.md) | Guide that routes old-source families to LockSys modules and warnings. |
| Ideal-to-platform crosswalk | [02-ideal-to-platform-crosswalk.md](../12-navigation-guides/02-ideal-to-platform-crosswalk.md) | Guide that connects the ideal source set to tracked LockSys documents. |

## 5. Measured archive shape

| Measure | Value |
|---|---|
| Groups | 61 total, 57 nonempty, 4 empty or metadata-only |
| Project files | 308 |
| Solutions | 53 |
| C# files | 17,273 |
| Test projects | 30, including 2 in locker-hub-apis |
| Migration scripts | 851 |
| Frozen manifest locker lineages | 4 |
| Test execution evidence | Zero |
| LockSys implementation credit | Zero |

The archive is single-operator predecessor material. It holds no tenant entity, no platform-admin layer, and no multi-tenant schema. Adjacent product families sit outside the freeze manifest and provide analogy or context only, not LockSys requirement evidence.

## 6. Headline findings and assessment rules

| Finding | Navigation consequence |
|---|---|
| F-01 Archive breadth exceeds freeze scope | Treat 61 groups as source inventory, not LockSys scope. Use the four manifest lineages plus the audit index. |
| F-02 Hub parcel flows are commented out | Do not present hub Collect, Deposit, Retrieve, or RatingReport as active endpoints. |
| F-03 Stripe appears only in the rental lineage | Map payment evidence to billing and rentals and preserve open gateway and webhook decisions C-22 and C-40. |
| F-04 and F-07 Test projects exist without results | 30 test projects execute zero claimed results. Gap G-01 stays open. |
| F-05 Legacy schemas are single-tenant | Tenant, RLS, and platform-admin design is required. Schema reuse is unsafe. |
| F-06 Duplicate snapshots inflate coverage | Locker pairs share 446 and 480 C# paths. De-duplicate before quoting coverage. |
| F-08 CI configuration is absent | No automated build, test, or security gate evidence exists in the archive. |
| F-09 LDAP sits outside the manifest | Confirm C-36 before citing LDAP evidence. |
| F-10 Webhook evidence is payment-only | Integration and notification webhook contracts remain target design. |
| F-11 No direct evidence for evidence, keys, maintenance, or charging IT assets | Treat those modules as design-only with no legacy implementation credit. |
| F-12 Mobile push is absent | Notification push requirements remain Proposed and mobile scope C-07 stays open. |
| F-13 Runtime baseline diverges | Archive targets span net8.0, net6.0, netcoreapp3.1, netstandard, .NET Framework v4.7.2, and net9.0 labs. C-13 and G-02 require a .NET 10 or funded extension decision before new implementation. |
| F-14 Frontend evidence is predecessor admin UI | No LockSys UI implementation claim follows from LMS snapshots. |
| F-15 Assignment and maintenance references are shallow | Adjacent SmartOffice and ThemePark findings stay context only. |
| F-16 Secrets and HR data were excluded | Keep key names only; never copy values or read `Leave/`. |

## 7. How to use legacy evidence in a task

1. Start from the target requirement ID or module file, not from a raw archive folder.
2. Open the [requirement comparison matrix](../../../_audit/intern-code-audit/05-locker-vs-locksys-matrix.md) and use its match labels: Direct presence, Partial presence, Adjacent presence, No presence, or Contradictory or Unknown.
3. Record the locker lineage and snapshot date in words in the module evidence section or task note. Keep full archive paths in the freeze manifest or audit record.
4. Restate behavior in LockSys terms. Do not paste legacy tables, entities, or controller assumptions into a design or test.
5. Check [known-gaps.md](../10-maintenance/known-gaps.md) and [contradiction-log.md](../10-maintenance/contradiction-log.md) for open blockers, especially C-09 and G-04 on the canonical legacy tree.
6. If an archive file changes, treat the change as new source material and route it through a change request that updates the freeze manifest. Do not silently edit a snapshot.
7. Use the [legacy delivery assessment](13-delivery/README.md) for predecessor build, CI, packaging, and deployment evidence before claiming any delivery or automation practice.

## 8. Related routes

- Old source navigation guide: [03-old-source-to-platform-map.md](../12-navigation-guides/03-old-source-to-platform-map.md).
- Traceability, status, and gaps: [07-traceability-status-and-gaps.md](../12-navigation-guides/07-traceability-status-and-gaps.md).
- Requirements and module mapping: [modules/](../modules/).
- Project delivery domain: [13-delivery/README.md](../13-delivery/README.md).
- Legacy delivery assessment subfolder: [13-delivery/README.md](13-delivery/README.md).
- LockSys project entry: [docs/05-projects/locksys/README.md](../README.md).
- Legacy audit and guide book: [Phase99-Legacy-Assessment-and-Audit-Guide.pdf](../../../../typst/phase99/Phase99-Legacy-Assessment-and-Audit-Guide.pdf).
