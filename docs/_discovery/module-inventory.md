---
id: DISC-MOD
title: LockSys Module Inventory
status: draft
owner: A5-enterprise-system-architect
reviewers:
  - A6-domain-module-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "1204dff61e24c121c58a6cc7d8806a7cbd0a57be"
  constitution: "BMAD project context.md" (frozen archive)
  decision_log: "BMAD decision log.md" (frozen archive)
evidence_status: proposed
standards: []
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Module Inventory (DISC-MOD)

Writers inventory the 15 platform modules for Phase 00. Writers assign identifiers MOD-01 to MOD-15 in the order [PROJECT_CONTEXT.md Section 3](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/context/PROJECT_CONTEXT.md) lists the names. Writers record each module as Proposed as a design element and Unknown as an implementation element. Writers ground every row in a tracked module file, a frozen archive source directory, and the epic and story anchor map. Writers claim no implementation from this inventory.

## Source agreement and counts

Three sources name the same 15 capabilities:

1. [PROJECT_CONTEXT.md Section 3](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/context/PROJECT_CONTEXT.md) lists 15 intended module names and states that the list forms a platform module catalog.
2. The Scope table in BMAD project context (frozen archive) groups the same 15 names into Foundation, MVP Verticals, Enterprise, and Monetization phases.
3. The frozen archive platform plan holds 15 module directories under `platform plan: `, each directory holding a PRD, a project plan, an implementation plan, and a test strategy. The same folder holds `arch.md` and `epic.md` beside the 15 directories.

Writers verify the tracked side by listing tracked files: `git ls-files docs/05-projects/locksys/modules/` returns exactly 15 files at commit `1204dff61e24c121c58a6cc7d8806a7cbd0a57be`. The anchor map in [12-ideals-anchor-map.md Section 2](../05-projects/locksys/11-end-to-end-system-design/12-ideals-anchor-map.md) confirms that the 15 tracked files carry one synthesis per frozen archive folder. Section 3 of the same anchor map anchors all 91 story identifiers to the 15 module files. Writers therefore treat the 15 module names as corroborated design catalog entries and treat implementation status separately in every row.

Writers preserve two naming aliases. The SAD and the platform architecture plan write "Access and Credentials" where PROJECT_CONTEXT.md writes "Access Credentials". The SAD writes "Identity and Users" and the frozen archive scope table writes "Identity & Users" for MOD-13. Writers keep the PROJECT_CONTEXT.md names in the Module column and keep MOD identifiers stable across aliases.

## Definitions: three separate catalogs

> **Module catalog.** Fifteen platform capability groupings that own requirements, boundaries, and dependencies. This inventory lists the catalog. A module name also names a business use case in several rows, for example Parcels and Keys. That overlap does not merge the catalogs.
>
> **Business vertical catalog.** Candidate markets and use-case domains, for example parcel delivery, IT asset custody, evidence storage, key management, banking, healthcare, education, government, and retail. The constitution in BMAD project context (frozen archive) names 14 or more business verticals as an ambition. PROJECT_CONTEXT.md Section 4 instructs writers to treat that figure as an ambition until a catalog, a prioritization, and a release plan prove approved scope. Example markets therefore stay candidate markets, not approved scope.
>
> **Vertical slice catalog.** Implementable capability slices inside modules. [vertical-slice-inventory.md](vertical-slice-inventory.md) defines the counting unit, records the missing slice catalog, and reconciles the 544 or more claim. Writers count no slice in this file.

Writers keep the three catalogs separate in every table. A count from one catalog never proves a count in another catalog.

## Module inventory

Writers cite documented dependencies from Appendix A of platform plan epic and from the component view in [sad.md Section 5](../05-projects/locksys/03-architecture/sad.md). Writers state implementation evidence row by row against the tracked tree at the baseline commit.

| ID | Module | Frozen archive source dir | Tracked new-doc file | Epic and story anchor | Documented dependencies (cite) | Implementation evidence in tracked repo | Status |
|---|---|---|---|---|---|---|---|
| MOD-01 | Tenants | tenants/ | [tenants.md](../05-projects/locksys/modules/tenants.md) | Epic 1, stories 1.1 to 1.7 (7 stories), anchor map Section 3 | None, foundation module (epic.md App. A); PostgreSQL row-level security and Redis feature flags, ADR-002 and ADR-005 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None. `git ls-files '*.cs'` returns 0 files at the baseline commit. | Proposed as design; Unknown as implementation |
| MOD-02 | Facilities | facilities/ | [facilities.md](../05-projects/locksys/modules/facilities.md) | Epic 2, stories 2.1 to 2.5 (5 stories), anchor map Section 3 | Tenants (epic.md App. A); PostgreSQL and MQTT telemetry feed, ADR-002 and ADR-004 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-03 | Assignment Engine | assignment-engine/ | [assignment-engine.md](../05-projects/locksys/modules/assignment-engine.md) | Epic 3, stories 3.1 to 3.6 (6 stories), anchor map Section 3 | Facilities and Access (epic.md App. A); ADR-003 only ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-04 | Access Credentials | access-credentials/ | [access-credentials.md](../05-projects/locksys/modules/access-credentials.md) | Epic 4, stories 4.1 to 4.7 (7 stories), anchor map Section 3 | Tenants (epic.md App. A); Redis, JWT, and hardware readers, ADR-005 and ADR-010 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-05 | Parcels | parcels/ | [parcels.md](../05-projects/locksys/modules/parcels.md) | Epic 5, stories 5.1 to 5.6 (6 stories), anchor map Section 3 | Facilities and Assignment (epic.md App. A); assignment and access modules, ADR-001, ADR-003, and ADR-010 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-06 | IT Assets | it-assets/ | [it-assets.md](../05-projects/locksys/modules/it-assets.md) | Epic 6, stories 6.1 to 6.6 (6 stories), anchor map Section 3 | Facilities and Access (epic.md App. A); access, telemetry, and integrations, ADR-004 and ADR-010 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-07 | Evidence | evidence/ | [evidence.md](../05-projects/locksys/modules/evidence.md) | Epic 7, stories 7.1 to 7.6 (6 stories), anchor map Section 3 | Facilities and Access (epic.md App. A); PostgreSQL audit storage, ADR-002 and ADR-011 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-08 | Keys | keys/ | [keys.md](../05-projects/locksys/modules/keys.md) | Epic 8, stories 8.1 to 8.6 (6 stories), anchor map Section 3 | Facilities and Access (epic.md App. A); access and telemetry, ADR-004 and ADR-010 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-09 | Rentals | rentals/ | [rentals.md](../05-projects/locksys/modules/rentals.md) | Epic 9, stories 9.1 to 9.6 (6 stories), anchor map Section 3 | Facilities and Billing (epic.md App. A); billing and TimescaleDB metering, ADR-008 and ADR-012 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-10 | Billing | billing/ | [billing.md](../05-projects/locksys/modules/billing.md) | Epic 10, stories 10.1 to 10.6 (6 stories), anchor map Section 3 | Tenants (epic.md App. A); Stripe, ADR-001 and ADR-012 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-11 | Maintenance | maintenance/ | [maintenance.md](../05-projects/locksys/modules/maintenance.md) | Epic 11, stories 11.1 to 11.6 (6 stories), anchor map Section 3 | Facilities (epic.md App. A); Hangfire scheduling, ADR-008 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-12 | Notifications | notifications/ | [notifications.md](../05-projects/locksys/modules/notifications.md) | Epic 12, stories 12.1 to 12.6 (6 stories), anchor map Section 3 | Tenants (epic.md App. A); SendGrid, Twilio, RabbitMQ, and SignalR, ADR-006 and ADR-007 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-13 | Identity and Users | identity-users/ | [identity-users.md](../05-projects/locksys/modules/identity-users.md) | Epic 13, stories 13.1 to 13.6 (6 stories), anchor map Section 3 | Tenants (epic.md App. A); JWT and RBAC, ADR-010 and ADR-011 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-14 | Integrations | integrations/ | [integrations.md](../05-projects/locksys/modules/integrations.md) | Epic 14, stories 14.1 to 14.6 (6 stories), anchor map Section 3 | Tenants (epic.md App. A); OpenTelemetry and Redis, ADR-001, ADR-005, and ADR-015 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |
| MOD-15 | Pricing Plans | pricing-plans/ | [pricing-plans.md](../05-projects/locksys/modules/pricing-plans.md) | Epic 15, stories 15.1 to 15.6 (6 stories), anchor map Section 3 | Tenants (epic.md App. A, where the source labels the row "Pricing & Rental Plans"); ADR-001 ([sad.md Section 5](../05-projects/locksys/03-architecture/sad.md)) | None in tracked repo (same `*.cs` count as MOD-01). | Proposed as design; Unknown as implementation |

## Reading the implementation evidence column

Writers count implementation evidence only in the tracked tree. The tracked tree at the baseline commit holds documentation, mockup images and PDFs, and Python documentation builders. Writers find zero tracked C# files and zero tracked slice catalog files. Writers therefore record implementation evidence as None in every row.

Writers note one boundary fact so reviewers do not misread the column. [sad.md Section 11](../05-projects/locksys/03-architecture/sad.md) records controller presence in dated legacy code archive snapshot trees and maps those controllers to modules at presence level only. The legacy code archive trees sit outside the tracked tree at this commit, and the SAD marks the module behaviour behind those controllers Unknown. Writers keep the legacy code archive presence record in the SAD and keep this inventory row-wise on tracked evidence, exactly as the column heading states.

## Findings and open points

Writers corroborate the 15 names, the 15 frozen archive directories, the 15 tracked module files, and the 91 story anchors (7 plus 5 plus 7 plus twelve groups of 6). Writers mark the design catalog Proposed and the implementation state Unknown for every module.

Writers carry three open points forward without resolving them in Phase 00:

1. Writers record dependency direction differences between epic.md Appendix A and Appendix A of platform plan arch in [dependency-map.md](dependency-map.md).
2. Writers record the missing slice catalog and the 544 or more claim as Contradictory and Unverified in [vertical-slice-inventory.md](vertical-slice-inventory.md), under contradiction C-10 in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md).
3. Writers record the 14 or more verticals figure as candidate-market ambition, not approved scope, per [PROJECT_CONTEXT.md Section 4](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/context/PROJECT_CONTEXT.md) and the definitions box in this file.

## Traceability and status note

Writers trace MOD-01 to MOD-15 to [PROJECT_CONTEXT.md Section 3](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/context/PROJECT_CONTEXT.md), to the Scope table in BMAD project context, to the 15 directories in the frozen archive platform plan, to the 15 tracked files in `docs/05-projects/locksys/modules/`, to the epic and story rows in Section 3 of [12-ideals-anchor-map.md](../05-projects/locksys/11-end-to-end-system-design/12-ideals-anchor-map.md), and to the component rows in [sad.md Section 5](../05-projects/locksys/03-architecture/sad.md). Writers apply the evidence vocabulary in [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md). Writers mark this inventory Proposed as a design record. Writers mark implementation Unknown for every module. Approval record: none.
