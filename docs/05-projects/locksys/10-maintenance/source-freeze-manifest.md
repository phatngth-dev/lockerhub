# Source Freeze Manifest — LockSys (Phase 0 recon)

Frozen: 2026-12-15. Later tasks read this manifest and `requirement-inventory.md` and never re-derive scope. `ideals/` and `SSSS/` stay read-only; every pass excludes `Leave/`, `.vs/`, `bin/`, `obj/`, `.git/`. Lineage dates for SSSS trees come from folder names; the `modified` column records actual file mtimes, which can postdate the folder date.

Status vocabulary: `Frozen` marks a hashed key spec whose sha256 this manifest records. `Verified` marks an ideals file this inventory read and confirmed to exist; it claims nothing about implementation. `Implemented` marks an SSSS code file present in the frozen tree at its lineage date; it claims presence, not verified behaviour.

## 1. Key specs (hashed)

Hash command: `sha256sum ideals/ReSys.AnyLock/specv2.md ideals/ReSys.AnyLock/bmad-output/prd.md ideals/ReSys.AnyLock/bmad-output/architecture.md ideals/ReSys.AnyLock/bmad-output/epics.md`.

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `ideals/ReSys.AnyLock/specv2.md` (sha256) | 46015 | 2026-11-02 | 03a7026316a86ceb72cac06736ce068dafeb7e5a50d3d9686878b1853e835b26 | ideals (key spec) | Frozen |
| `ideals/ReSys.AnyLock/bmad-output/prd.md` (sha256) | 23826 | 2026-08-29 | 9516bae39a74db1166e6e80652339723e84b0699895b1261ebb1bf7adaad35cc | ideals (key spec) | Frozen |
| `ideals/ReSys.AnyLock/bmad-output/architecture.md` (sha256) | 32569 | 2026-08-29 | 750aa3e8c031b81ecf22f27a16a370e72e25ff29e09c741f8651cbf1a2c9d78d | ideals (key spec) | Frozen |
| `ideals/ReSys.AnyLock/bmad-output/epics.md` (sha256) | 23051 | 2026-08-29 | 8235b53c6312c48dd6d19285d19445a68ff9d08d03b332280f4f33319e9504dd | ideals (key spec) | Frozen |

## 2. SSSS trees (summary)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/` — 605 files, 539 .cs, 36 controller files (33 unique class names), 48 entity/data files, 286 model files, 45 migration files, 124 other .cs | 3772911 | 2026-01-20 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/` — 538 files, 457 .cs, 42 controller files (35 unique class names), 44 entity/data files, 221 model files, 17 migration files, 133 other .cs | 6010356 | 2025-08-06 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/` — 518 files, 446 .cs, 42 controller files (35 unique class names), 44 entity/data files, 216 model files, 11 migration files, 133 other .cs | 5635483 | 2024-09-25 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/` — 541 files, 481 .cs, 34 controller files (31 unique class names), 45 entity/data files, 260 model files, 21 migration files, 121 other .cs | 2568660 | 2025-09-05 | — | 2025-03-24 (folder name) | Implemented |

Controller = file name ends `Controller.cs`; class name follows the path. Entity/data = file under an Entity/Entities/Enities (rental trees spell the folder `Enities`) or Data folder, migrations excluded. Model, migration, and other .cs files carry counts in Section 2 and no row-level listing; later module recon lists the files it uses.

## 3. Ideals sources — ways-of-work module plans

15 module folders (access-credentials, assignment-engine, billing, evidence, facilities, identity-users, integrations, it-assets, keys, maintenance, notifications, parcels, pricing-plans, rentals, tenants) plus `arch.md` and `epic.md`. Each module folder holds `prd.md`, `implementation-plan.md`, `project-plan.md`, `test-strategy.md`. No ways-of-work file cites an FR ID (script count: 0).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/implementation-plan.md` | 10097 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/prd.md` | 10028 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/project-plan.md` | 4262 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/access-credentials/test-strategy.md` | 2143 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md` | 17582 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/implementation-plan.md` | 11312 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/prd.md` | 9385 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/project-plan.md` | 4039 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/assignment-engine/test-strategy.md` | 1963 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/billing/implementation-plan.md` | 7401 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/billing/prd.md` | 8707 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/billing/project-plan.md` | 3660 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/billing/test-strategy.md` | 1680 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md` | 40711 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/implementation-plan.md` | 7632 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/prd.md` | 9812 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/project-plan.md` | 3755 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/test-strategy.md` | 1815 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/implementation-plan.md` | 13815 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/prd.md` | 9937 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/project-plan.md` | 5402 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/facilities/test-strategy.md` | 2784 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/identity-users/implementation-plan.md` | 7413 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/identity-users/prd.md` | 8715 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/identity-users/project-plan.md` | 3555 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/identity-users/test-strategy.md` | 1923 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/integrations/implementation-plan.md` | 5779 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/integrations/prd.md` | 7884 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/integrations/project-plan.md` | 3578 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/integrations/test-strategy.md` | 1705 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/implementation-plan.md` | 8157 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/prd.md` | 8458 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/project-plan.md` | 3828 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/it-assets/test-strategy.md` | 1738 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/implementation-plan.md` | 5840 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/prd.md` | 8267 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/project-plan.md` | 3556 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/keys/test-strategy.md` | 1805 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/maintenance/implementation-plan.md` | 7255 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/maintenance/prd.md` | 8481 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/maintenance/project-plan.md` | 3753 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/maintenance/test-strategy.md` | 1692 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/notifications/implementation-plan.md` | 6646 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/notifications/prd.md` | 8773 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/notifications/project-plan.md` | 3601 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/notifications/test-strategy.md` | 1629 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/implementation-plan.md` | 9108 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/prd.md` | 9408 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/project-plan.md` | 3871 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/parcels/test-strategy.md` | 2287 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/pricing-plans/implementation-plan.md` | 8007 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/pricing-plans/prd.md` | 8558 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/pricing-plans/project-plan.md` | 3504 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/pricing-plans/test-strategy.md` | 1530 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/implementation-plan.md` | 6590 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/prd.md` | 8119 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/project-plan.md` | 3639 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/rentals/test-strategy.md` | 1719 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/implementation-plan.md` | 16463 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/prd.md` | 10861 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/project-plan.md` | 10605 | 2026-08-29 | — | ideals/ways-of-work | Verified |
| `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/tenants/test-strategy.md` | 8443 | 2026-08-29 | — | ideals/ways-of-work | Verified |

## 4. Ideals sources — BMAD output

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `ideals/ReSys.AnyLock/bmad-output/DESIGN.md` | 9741 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md` | 11698 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/SPEC.md` | 3320 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/architecture.md` | 32569 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/brainstorming-report.md` | 9125 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/config.yaml` | 1027 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/context/sharding-context.md` | 2655 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/decision-log.md` | 2716 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/dependency-graph.json` | 414277 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/epics.md` | 23051 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/handoff-manifest.json` | 1569 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/parallelization-plan.md` | 17302 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/prd.md` | 23826 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/prfaq.md` | 11865 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/product-brief.md` | 9919 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/project-context.md` | 6447 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/research-report.md` | 9838 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/sprint-status.yaml` | 41807 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/1.1.create-tenant.story.md` | 6779 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/1.2.white-label-branding.story.md` | 8263 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/1.3.feature-flags.story.md` | 8130 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/1.4.sla-config.story.md` | 8100 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/1.5.tenant-suspension.story.md` | 7627 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/1.6.data-export.story.md` | 8121 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/1.7.tenant-deletion.story.md` | 8668 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/10.1.payment-methods.story.md` | 10474 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/10.2.invoice-generation.story.md` | 10772 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/10.3.payment-processing.story.md` | 10460 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/10.4.subscription-billing.story.md` | 11066 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/10.5.usage-billing.story.md` | 10299 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/10.6.revenue-reporting.story.md` | 10077 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/11.1.work-orders.story.md` | 9098 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/11.2.technician-assignment.story.md` | 8754 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/11.3.maintenance-scheduling.story.md` | 8926 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/11.4.parts-inventory.story.md` | 8921 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/11.5.maintenance-history.story.md` | 8759 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/11.6.preventive-maintenance.story.md` | 9710 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/12.1.email-notifications.story.md` | 9748 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/12.2.sms-notifications.story.md` | 9301 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/12.3.push-notifications.story.md` | 9595 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/12.4.webhook-notifications.story.md` | 10021 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/12.5.in-app-notifications.story.md` | 9000 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/12.6.template-management.story.md` | 9852 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/13.1.user-registration.story.md` | 8406 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/13.2.user-authentication.story.md` | 8719 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/13.3.profile-management.story.md` | 8032 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/13.4.role-management.story.md` | 9193 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/13.5.mfa.story.md` | 9917 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/13.6.sso-integration.story.md` | 10006 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/14.1.webhook-management.story.md` | 7999 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/14.2.api-key-management.story.md` | 7822 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/14.3.zapier-integration.story.md` | 7307 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/14.4.erp-integration.story.md` | 8736 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/14.5.health-monitoring.story.md` | 7591 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/14.6.rate-limiting.story.md` | 7682 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/15.1.plan-definition.story.md` | 8133 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/15.2.pricing-models.story.md` | 8186 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/15.3.discount-management.story.md` | 8262 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/15.4.plan-comparison.story.md` | 7489 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/15.5.plan-templates.story.md` | 7925 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/15.6.pricing-analytics.story.md` | 8224 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/2.1.facility-hierarchy.story.md` | 13230 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/2.2.real-time-dashboard.story.md` | 9689 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/2.3.mqtt-telemetry.story.md` | 10081 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/2.4.ada-compliance.story.md` | 9785 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/2.5.device-health.story.md` | 11808 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/3.1.size-based-assign.story.md` | 8239 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/3.2.charging-assign.story.md` | 7320 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/3.3.security-assign.story.md` | 7413 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/3.4.subscription-assign.story.md` | 7943 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/3.5.day-use-assign.story.md` | 7785 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/3.6.manual-override.story.md` | 8249 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/4.1.pin-validation.story.md` | 7294 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/4.2.qr-validation.story.md` | 6741 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/4.3.rfid-validation.story.md` | 7202 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/4.4.biometric-validation.story.md` | 7664 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/4.5.brute-force-protection.story.md` | 7149 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/4.6.guest-access.story.md` | 8522 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/4.7.credential-revocation.story.md` | 8266 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/5.1.parcel-preregister.story.md` | 8749 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/5.2.courier-deposit.story.md` | 7818 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/5.3.customer-pickup.story.md` | 7676 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/5.4.overdue-management.story.md` | 7816 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/5.5.return-to-sender.story.md` | 7722 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/5.6.damage-claims.story.md` | 9224 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/6.1.asset-registration.story.md` | 7938 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/6.2.asset-checkout.story.md` | 6644 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/6.3.asset-checkin.story.md` | 6512 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/6.4.charging-monitor.story.md` | 6747 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/6.5.preventive-maintenance.story.md` | 7637 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/6.6.mdm-integration.story.md` | 8601 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/7.1.evidence-registration.story.md` | 8450 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/7.2.chain-of-custody.story.md` | 8600 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/7.3.evidence-access-control.story.md` | 8423 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/7.4.evidence-export.story.md` | 8691 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/7.5.retention-management.story.md` | 9589 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/7.6.immutable-audit.story.md` | 9016 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/8.1.key-registration.story.md` | 7464 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/8.2.key-checkout.story.md` | 7689 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/8.3.key-return.story.md` | 7288 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/8.4.access-scheduling.story.md` | 8387 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/8.5.bulk-checkout.story.md` | 7939 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/8.6.key-tracking.story.md` | 8300 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/9.1.plan-management.story.md` | 7933 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/9.2.subscription-activation.story.md` | 8347 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/9.3.usage-metering.story.md` | 8168 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/9.4.plan-upgrade-downgrade.story.md` | 8547 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/9.5.cancellation.story.md` | 8129 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/bmad-output/stories/9.6.renewals.story.md` | 8313 | 2026-08-29 | — | ideals/bmad-output | Verified |
| `ideals/ReSys.AnyLock/spe.md` | 42614 | 2026-11-02 | — | ideals/bmad-output | Verified |

## 5. Ideals sources — v2 documentation set

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/README.md` | 2121 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/development-plan.md` | 4366 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/documentation-plan.md` | 8538 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/glossary.md` | 3174 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/project-charter.md` | 4261 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/references.md` | 3518 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/README.md` | 2210 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-001.md` | 1235 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-002.md` | 1629 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-003.md` | 1434 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-004.md` | 1375 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-005.md` | 1414 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-006.md` | 1404 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-007.md` | 1428 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-008.md` | 1169 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-009.md` | 1431 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-010.md` | 1172 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-011.md` | 1370 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-012.md` | 1606 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-013.md` | 1623 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-014.md` | 1391 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-015.md` | 1382 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-016.md` | 1344 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-017.md` | 1411 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-018.md` | 1555 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-019.md` | 1551 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-020.md` | 1336 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-021.md` | 1352 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-022.md` | 1645 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-023.md` | 1392 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-024.md` | 1627 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-025.md` | 1104 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-026.md` | 1389 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-027.md` | 1373 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-028.md` | 1959 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-029.md` | 1347 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-030.md` | 1336 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-031.md` | 1352 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-032.md` | 1413 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-033.md` | 1339 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-034.md` | 1370 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-035.md` | 1395 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-036.md` | 1352 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-037.md` | 1349 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-038.md` | 1357 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-039.md` | 1600 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-040.md` | 1378 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-041.md` | 1379 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-042.md` | 1813 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-043.md` | 1068 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-044.md` | 1316 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-045.md` | 1304 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-046.md` | 1331 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-047.md` | 1330 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-048.md` | 1338 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-049.md` | 1353 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-050.md` | 1357 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-051.md` | 1332 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-052.md` | 1379 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-053.md` | 1338 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-054.md` | 1333 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-055.md` | 1353 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-056.md` | 1331 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-057.md` | 1585 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-058.md` | 1349 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-059.md` | 1333 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-060.md` | 1349 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-061.md` | 1537 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-062.md` | 1357 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-063.md` | 1379 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-064.md` | 1336 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-065.md` | 1355 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-066.md` | 1615 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-067.md` | 1364 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-068.md` | 1351 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-069.md` | 1356 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-070.md` | 1352 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-071.md` | 1371 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-072.md` | 1581 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-073.md` | 1358 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-074.md` | 1363 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-075.md` | 1345 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-076.md` | 1356 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-077.md` | 1306 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-078.md` | 1353 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-079.md` | 1090 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-080.md` | 1077 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-081.md` | 1080 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-082.md` | 1075 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-083.md` | 1088 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-084.md` | 1087 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-085.md` | 1334 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-086.md` | 1303 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-087.md` | 1336 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-088.md` | 1334 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-089.md` | 1311 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-090.md` | 1336 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/README.md` | 9523 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/requirements-traceability.md` | 18830 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | 19819 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/README.md` | 10726 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.1.md` | 5065 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.2.md` | 2059 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.3.md` | 2019 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.4.md` | 2068 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.5.md` | 2054 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.6.md` | 2058 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.7.md` | 2161 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.1.md` | 2449 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.2.md` | 2499 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.3.md` | 2620 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.4.md` | 2577 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.5.md` | 2749 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.6.md` | 2757 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.1.md` | 2203 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.2.md` | 2185 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.3.md` | 2220 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.4.md` | 2132 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.5.md` | 2174 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.6.md` | 2474 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.1.md` | 2343 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.2.md` | 2280 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.3.md` | 2246 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.4.md` | 2276 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.5.md` | 2224 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.6.md` | 2416 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.1.md` | 2088 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.2.md` | 2200 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.3.md` | 2177 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.4.md` | 2136 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.5.md` | 2171 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.6.md` | 2316 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.1.md` | 5459 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.2.md` | 5570 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.3.md` | 5102 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.4.md` | 5859 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.5.md` | 5626 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.6.md` | 5634 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.1.md` | 2349 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.2.md` | 2213 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.3.md` | 2336 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.4.md` | 2323 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.5.md` | 2203 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.6.md` | 2385 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.1.md` | 2676 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.2.md` | 2336 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.3.md` | 2491 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.4.md` | 2478 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.5.md` | 2542 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.1.md` | 2361 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.2.md` | 2298 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.3.md` | 2426 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.4.md` | 2556 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.5.md` | 2442 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.6.md` | 2519 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.1.md` | 2043 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.2.md` | 1924 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.3.md` | 1951 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.4.md` | 2088 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.5.md` | 2194 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.6.md` | 2165 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.7.md` | 2226 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.1.md` | 2511 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.2.md` | 2663 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.3.md` | 2651 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.4.md` | 2560 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.5.md` | 2489 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.6.md` | 2459 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.1.md` | 6155 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.2.md` | 5430 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.3.md` | 5140 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.4.md` | 5325 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.5.md` | 5751 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.6.md` | 6160 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.1.md` | 2309 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.2.md` | 2209 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.3.md` | 2136 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.4.md` | 2142 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.5.md` | 2148 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.6.md` | 2143 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.1.md` | 2147 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.2.md` | 2096 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.3.md` | 2061 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.4.md` | 2204 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.5.md` | 2102 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.6.md` | 2079 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.1.md` | 2363 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.2.md` | 2524 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.3.md` | 2371 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.4.md` | 2498 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.5.md` | 2357 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.6.md` | 2366 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/02-planning/README.md` | 7981 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/02-planning/delivery-roadmap.md` | 4057 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/README.md` | 2259 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/adr-index.md` | 3465 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/architecture-description.md` | 3428 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/04-design/README.md` | 1571 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/04-design/api-design.md` | 3945 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/04-design/api-endpoint-inventory.md` | 27629 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/04-design/data-design.md` | 3588 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/04-design/security-design.md` | 4189 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/04-design/ui-design.md` | 4495 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/05-development/README.md` | 1220 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/README.md` | 1444 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/README.md` | 1335 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-01.md` | 10926 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-02.md` | 11008 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-03.md` | 11376 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-04.md` | 11122 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-05.md` | 12214 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-06.md` | 10441 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-07.md` | 10546 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-08.md` | 11031 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-09.md` | 12252 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-10.md` | 13040 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-11.md` | 10998 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-12.md` | 11327 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-13.md` | 11108 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-14.md` | 9411 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-cases/epic-15.md` | 10926 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/06-verification/test-strategy.md` | 4723 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/07-release/README.md` | 1106 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/08-operations/README.md` | 1535 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/08-operations/runbooks/README.md` | 1844 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/08-operations/runbooks/backup-restore.md` | 1539 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/08-operations/runbooks/deploy-release.md` | 1608 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/08-operations/runbooks/device-offline.md` | 1984 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/08-operations/runbooks/tenant-isolation-incident.md` | 1812 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/08-operations/runbooks/tenant-lifecycle.md` | 1944 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/09-user/README.md` | 1364 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/09-user/guides/README.md` | 1336 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/09-user/guides/courier-and-customer-guide.md` | 1765 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/09-user/guides/evidence-officer-guide.md` | 1378 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/09-user/guides/it-asset-guide.md` | 1271 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/09-user/guides/platform-admin-guide.md` | 2049 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/10-maintenance/README.md` | 1466 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/10-maintenance/documentation-readiness-review.md` | 8186 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |
| `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/README.md` | 11459 | 2026-11-02 | — | ideals/projects/ReSys.AnyLockv2/docs | Verified |

## 6. SSSS controllers — locker-hub-apis (lineage 2025-06-15)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/gateway/ReverseProxy/Controllers/WeatherForecastController.cs` — `WeatherForecastController` | 1079 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/AuthController.cs` — `AuthController` | 6771 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/CacheController.cs` — `CacheController` | 1629 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/CollectController.cs` — `collectController` | 4833 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/ConsumerController.cs` — `ConsumerController` | 3209 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/DepositController.cs` — `DepositController` | 3695 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/RetrieveController.cs` — `RetrieveController` | 3811 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/SubTransactionController.cs` — `SubTransactionController` | 3832 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/TerminalController.cs` — `TerminalController` | 10177 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/TransactionController.cs` — `TransactionController` | 6318 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/AuthController.cs` — `AuthController` | 3408 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/BasicController.cs` — `BasicController` | 5020 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/CurrencyController.cs` — `CurrencyController` | 2422 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/CustomerInvoiceController.cs` — `CustomerInvoiceController` | 1372 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/DashboardController.cs` — `DashboardController` | 4720 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/ExternalUserController.cs` — `ExternalUserController` | 4800 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/GroupUserController.cs` — `GroupUserController` | 2390 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/InvoiceInformationController.cs` — `InvoiceInformationController` | 1151 | 2025-09-22 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/KioskLanguageController.cs` — `KioskLanguageController` | 2988 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LayoutTemplateController.cs` — `LayoutTemplateController` | 3915 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LockerController.cs` — `LockerController` | 3529 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LockerSizeController.cs` — `LockerSizeController` | 2511 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LogController.cs` — `LogRetriveController` | 3678 | 2025-09-22 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/MediaController.cs` — `MediaController` | 1008 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/NotificationTempleteController.cs` — `NotificationTemplateController` | 4656 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PackageBaseController.cs` — `PackageBaseController` | 2990 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PackageController.cs` — `PackageController` | 2840 | 2025-07-25 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PaymentMethodController.cs` — `PaymentMethodController` | 2811 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/RatingReportController.cs` — `RatingReportController` | 1700 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/SelfController.cs` — `SelfController` | 1730 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/SendMethodController.cs` — `SendMethodController` | 2611 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/SettingController.cs` — `SettingController` | 3992 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/TermAndConditionController.cs` — `TermAndConditionController` | 3594 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/TerminalController.cs` — `TerminalController` | 4947 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/TransactionController.cs` — `TransactionController` | 5655 | 2025-09-10 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/UserController.cs` — `UserController` | 3780 | 2025-09-29 | — | 2025-06-15 (folder name) | Implemented |

Entity and data files — locker-hub-apis: 48 files (entity 41, data non-migration 7).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Data/Connection/SqlServerConnect.cs` | 631 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Data/DataAccess/DbApiContext.cs` | 4615 | 2025-09-11 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Data/DataAccess/DbApiContextFactory.cs` | 798 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Data/DataAccess/DbDapper.cs` | 2632 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Data/Repository/GenericRepository.cs` | 8192 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Data/Repository/IUnitOfWork.cs` | 3304 | 2025-09-11 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Data/Repository/UnitOfWork.cs` | 18765 | 2025-09-11 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/BaseEntity.cs` | 545 | 2025-09-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/Block.cs` | 699 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/CommandLog.cs` | 928 | 2025-09-22 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/Currency.cs` | 965 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/ExternalUser.cs` | 1463 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/FaceInfo.cs` | 1183 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/GroupUser.cs` | 1536 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/InvoiceInformation.cs` | 1783 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/InvoiceInformationDetail.cs` | 1452 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/KioskLanguage.cs` | 923 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/Locker.cs` | 1823 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LockerSize.cs` | 1299 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LockerTemplate.cs` | 461 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/AbnormalityLog.cs` | 592 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/ActivityLog.cs` | 443 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/BaseLogEntity.cs` | 543 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/LockerLog.cs` | 720 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/LoginLog.cs` | 665 | 2025-09-04 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/NotificationLog.cs` | 705 | 2025-09-18 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/SmsLog.cs` | 468 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/TransactionLog.cs` | 576 | 2025-09-04 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/NotificationTemplate.cs` | 2095 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/NotificationWaitSend.cs` | 1474 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/Package.cs` | 1184 | 2025-07-22 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/PackageBase.cs` | 1623 | 2025-10-09 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/PaymentLog.cs` | 1750 | 2025-09-30 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/PaymentMethod.cs` | 1445 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/PublicHoliday.cs` | 969 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/SendMethod.cs` | 1139 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/Setting.cs` | 944 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/SettingValue.cs` | 677 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/SubTransaction.cs` | 3043 | 2025-10-09 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/TermAndCondition.cs` | 1093 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/TermAndConditionDetail.cs` | 1169 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/Terminal.cs` | 2921 | 2025-09-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/Transaction.cs` | 1618 | 2025-09-03 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/TransactionImage.cs` | 890 | 2025-09-04 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/User.cs` | 4088 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Relationship/GroupUser_Terminal.cs` | 523 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Relationship/GroupUser_User.cs` | 536 | 2025-10-29 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Relationship/Terminal_PaymentMethod.cs` | 476 | 2025-06-17 | — | 2025-06-15 (folder name) | Implemented |

## 7. SSSS controllers — locker-rental-apis (lineage 2025-06-15)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/APIBaseController.cs` — `APIBaseController` | 751 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/AdminController.cs` — `AdminController` | 29773 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/AuthController.cs` — `AuthController` | 53323 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/ConsumerController.cs` — `ConsumerController` | 7205 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/EmergencyConsumerOpenController.cs` — `EmergencyConsumerOpenController` | 13278 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/InventoryTransactionController.cs` — `InventoryTransactionController` | 29083 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/ItemController.cs` — `ItemController` | 18662 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/LockerController.cs` — `LockerController` | 15146 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/LogController.cs` — `LogController` | 31025 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/LspController.cs` — `LspController` | 15793 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/MediaInfoController.cs` — `MediaInfoController` | 9052 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/ReturnItemController.cs` — `ReturnItemController` | 14586 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/TerminalController.cs` — `TerminalController` | 25768 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/TransactionController.cs` — `TransactionController` | 56298 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/UploadController.cs` — `UploadController` | 8338 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/X509CertificatesController.cs` — `X509CertificatesController` | 7133 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Interop/Controllers/WeatherForecastController.cs` — `WeatherForecastController` | 1082 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/APIBaseController.cs` — `APIBaseController` | 692 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/AuthController.cs` — `AuthController` | 58558 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/BasicController.cs` — `BasicController` | 40832 | 2025-07-18 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/BlockController.cs` — `BlockController` | 2206 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/CmsController.cs` — `CmsController` | 35511 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/CurrencyController.cs` — `CurrencyController` | 13070 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/DashboardController.cs` — `DashboardController` | 12939 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/FrequentlyAskedQuestionController.cs` — `FrequentlyAskedQuestionController` | 11522 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/GroupPermissionController.cs` — `GroupPermissionController` | 28466 | 2025-08-04 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/LocationController.cs` — `LocationController` | 69960 | 2025-08-06 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/LockerController.cs` — `LockerController` | 66179 | 2025-07-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/LockerSizeController.cs` — `LockerSizeController` | 23811 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/LockerTemplateController.cs` — `LockerTemplateController` | 22669 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/LogController.cs` — `LogController` | 15938 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/MediaInfoController.cs` — `MediaInfoController` | 19688 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/NotificationController.cs` — `NotificationController` | 21559 | 2025-07-04 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/PackageController.cs` — `PackageController` | 45313 | 2025-06-30 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/PaymentMethodController.cs` — `PaymentMethodController` | 13232 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/PortalController.cs` — `PortalController` | 51410 | 2025-08-06 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/SendMethodController.cs` — `SendMethodController` | 20854 | 2025-08-04 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/SettingController.cs` — `SettingController` | 58825 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/TerminalController.cs` — `TerminalController` | 34529 | 2025-07-07 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/TransactionController.cs` — `TransactionController` | 68428 | 2025-08-04 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/UserController.cs` — `UserController` | 51611 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/WebhookController.cs` — `WebhookController` | 11438 | 2025-07-16 | — | 2025-06-15 (folder name) | Implemented |

Entity and data files — locker-rental-apis: 44 files (entity 40, data non-migration 4).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Data/Connection/SqlServerConnect.cs` | 641 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Data/DataAccess/DbApiContext.cs` | 4261 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Data/DataAccess/DbApiContextFactory.cs` | 805 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Data/DataAccess/DbDapper.cs` | 2594 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/AlarmLog.cs` | 1068 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Block.cs` | 1662 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Cms.cs` | 1414 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/ConsumerSurvey.cs` | 780 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/ConsumerSurveyDetail.cs` | 1155 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Currency.cs` | 834 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Customer.cs` | 1603 | 2025-08-01 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/EcoLog.cs` | 668 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/EmergencyConsumerOpen.cs` | 1412 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/FrequentlyAskedQuestion.cs` | 791 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/GroupUser.cs` | 1832 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Language.cs` | 872 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Location.cs` | 2494 | 2025-08-06 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/LocationLog.cs` | 636 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Locker.cs` | 3091 | 2025-07-08 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/LockerLog.cs` | 1146 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/LockerSize.cs` | 1836 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/LockerTemplate.cs` | 898 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/LoginLog.cs` | 1432 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/MediaInfo.cs` | 1240 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Notification.cs` | 2310 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/NotificationLog.cs` | 1128 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/NotificationWaitSend.cs` | 1262 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Package.cs` | 1514 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/PaymentInfo.cs` | 1281 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/PaymentMethod.cs` | 845 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/SendMethod.cs` | 1171 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Setting.cs` | 1415 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/SettingValue.cs` | 990 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/SystemLog.cs` | 771 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Terminal.cs` | 5323 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/Transaction.cs` | 2660 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/TransactionImage.cs` | 941 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/TransactionLog.cs` | 943 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/User.cs` | 3399 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/Enities/VersionManage.cs` | 1372 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/EntityRelationship/GroupUser_Location.cs` | 468 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/EntityRelationship/GroupUser_User.cs` | 457 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/EntityRelationship/Terminal_Cms.cs` | 713 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Entity/EntityRelationship/Terminal_User.cs` | 452 | 2025-06-16 | — | 2025-06-15 (folder name) | Implemented |

## 8. SSSS controllers — lockerrental (lineage 2024-06-29)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/APIBaseController.cs` — `APIBaseController` | 751 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/AdminController.cs` — `AdminController` | 29773 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/AuthController.cs` — `AuthController` | 53323 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/ConsumerController.cs` — `ConsumerController` | 7205 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/EmergencyConsumerOpenController.cs` — `EmergencyConsumerOpenController` | 13278 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/InventoryTransactionController.cs` — `InventoryTransactionController` | 29083 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/ItemController.cs` — `ItemController` | 18662 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/LockerController.cs` — `LockerController` | 15146 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/LogController.cs` — `LogController` | 31025 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/LspController.cs` — `LspController` | 15793 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/MediaInfoController.cs` — `MediaInfoController` | 9052 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/ReturnItemController.cs` — `ReturnItemController` | 14586 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/TerminalController.cs` — `TerminalController` | 25768 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/TransactionController.cs` — `TransactionController` | 56298 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/UploadController.cs` — `UploadController` | 8338 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Controller/Controller/X509CertificatesController.cs` — `X509CertificatesController` | 7133 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Interop/Controllers/WeatherForecastController.cs` — `WeatherForecastController` | 1082 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/APIBaseController.cs` — `APIBaseController` | 692 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/AuthController.cs` — `AuthController` | 53034 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/BasicController.cs` — `BasicController` | 40832 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/BlockController.cs` — `BlockController` | 2206 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/CmsController.cs` — `CmsController` | 35511 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/CurrencyController.cs` — `CurrencyController` | 13070 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/DashboardController.cs` — `DashboardController` | 12939 | 2024-08-23 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/FrequentlyAskedQuestionController.cs` — `FrequentlyAskedQuestionController` | 11522 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/GroupPermissionController.cs` — `GroupPermissionController` | 28303 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/LocationController.cs` — `LocationController` | 53937 | 2024-08-22 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/LockerController.cs` — `LockerController` | 63706 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/LockerSizeController.cs` — `LockerSizeController` | 23811 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/LockerTemplateController.cs` — `LockerTemplateController` | 22669 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/LogController.cs` — `LogController` | 15938 | 2024-08-22 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/MediaInfoController.cs` — `MediaInfoController` | 19688 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/NotificationController.cs` — `NotificationController` | 21559 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/PackageController.cs` — `PackageController` | 44172 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/PaymentMethodController.cs` — `PaymentMethodController` | 13232 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/PortalController.cs` — `PortalController` | 36636 | 2024-08-21 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/SendMethodController.cs` — `SendMethodController` | 20844 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/SettingController.cs` — `SettingController` | 58825 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/TerminalController.cs` — `TerminalController` | 34525 | 2024-08-22 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/TransactionController.cs` — `TransactionController` | 66112 | 2024-08-22 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/UserController.cs` — `UserController` | 51611 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/WebhookController.cs` — `WebhookController` | 8823 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |

Entity and data files — lockerrental: 44 files (entity 40, data non-migration 4).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Data/Connection/SqlServerConnect.cs` | 641 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Data/DataAccess/DbApiContext.cs` | 4261 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Data/DataAccess/DbApiContextFactory.cs` | 805 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Data/DataAccess/DbDapper.cs` | 2594 | 2024-08-01 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/AlarmLog.cs` | 1068 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Block.cs` | 1662 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Cms.cs` | 1414 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/ConsumerSurvey.cs` | 780 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/ConsumerSurveyDetail.cs` | 1155 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Currency.cs` | 834 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Customer.cs` | 1437 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/EcoLog.cs` | 668 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/EmergencyConsumerOpen.cs` | 1412 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/FrequentlyAskedQuestion.cs` | 791 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/GroupUser.cs` | 1832 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Language.cs` | 872 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Location.cs` | 2095 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/LocationLog.cs` | 636 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Locker.cs` | 3040 | 2024-08-01 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/LockerLog.cs` | 1146 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/LockerSize.cs` | 1836 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/LockerTemplate.cs` | 898 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/LoginLog.cs` | 1432 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/MediaInfo.cs` | 1240 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Notification.cs` | 2310 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/NotificationLog.cs` | 1128 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/NotificationWaitSend.cs` | 1262 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Package.cs` | 1457 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/PaymentInfo.cs` | 1281 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/PaymentMethod.cs` | 845 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/SendMethod.cs` | 1171 | 2024-07-29 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Setting.cs` | 1415 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/SettingValue.cs` | 990 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/SystemLog.cs` | 771 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Terminal.cs` | 5323 | 2024-08-22 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/Transaction.cs` | 2660 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/TransactionImage.cs` | 941 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/TransactionLog.cs` | 943 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/User.cs` | 3399 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/Enities/VersionManage.cs` | 1372 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/EntityRelationship/GroupUser_Location.cs` | 468 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/EntityRelationship/GroupUser_User.cs` | 457 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/EntityRelationship/Terminal_Cms.cs` | 713 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs.Entity/EntityRelationship/Terminal_User.cs` | 452 | 2024-08-19 | — | 2024-06-29 (folder name) | Implemented |

## 9. SSSS controllers — api-server-locker-hub (lineage 2025-03-24)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/gateway/ReverseProxy/Controllers/WeatherForecastController.cs` — `WeatherForecastController` | 1079 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/AuthController.cs` — `AuthController` | 5690 | 2025-05-29 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/CacheController.cs` — `CacheController` | 1629 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/CollectController.cs` — `collectController` | 4833 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/ConsumerController.cs` — `ConsumerController` | 3209 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/DepositController.cs` — `DepositController` | 3695 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/RetrieveController.cs` — `RetrieveController` | 3811 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/SubTransactionController.cs` — `SubTransactionController` | 3449 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/TerminalController.cs` — `TerminalController` | 7531 | 2025-05-16 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/TransactionController.cs` — `TransactionController` | 5566 | 2025-05-08 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/AuthController.cs` — `AuthController` | 3408 | 2025-05-09 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/BasicController.cs` — `BasicController` | 5020 | 2025-06-03 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/CurrencyController.cs` — `CurrencyController` | 2422 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/DashboardController.cs` — `DashboardController` | 2213 | 2025-05-22 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/ExternalUserController.cs` — `ExternalUserController` | 4800 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/GroupUserController.cs` — `GroupUserController` | 2390 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/KioskLanguageController.cs` — `KioskLanguageController` | 2988 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LayoutTemplateController.cs` — `LayoutTemplateController` | 3915 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LockerController.cs` — `LockerController` | 3116 | 2025-04-22 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LockerSizeController.cs` — `LockerSizeController` | 2511 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/LogController.cs` — `LogRetriveController` | 3238 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/MediaController.cs` — `MediaController` | 1008 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/NotificationTempleteController.cs` — `NotificationTemplateController` | 4656 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PackageBaseController.cs` — `PackageBaseController` | 2990 | 2025-09-03 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PackageController.cs` — `PackageController` | 2840 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/PaymentMethodController.cs` — `PaymentMethodController` | 2811 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/RatingReportController.cs` — `RatingReportController` | 1700 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/SelfController.cs` — `SelfController` | 1730 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/SendMethodController.cs` — `SendMethodController` | 2611 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/SettingController.cs` — `SettingController` | 3992 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/TermAndConditionController.cs` — `TermAndConditionController` | 3594 | 2025-06-13 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/TerminalController.cs` — `TerminalController` | 3715 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/TransactionController.cs` — `TransactionController` | 4784 | 2025-06-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/UserController.cs` — `UserController` | 3788 | 2025-05-12 | — | 2025-03-24 (folder name) | Implemented |

Entity and data files — api-server-locker-hub: 45 files (entity 38, data non-migration 7).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Data/Connection/SqlServerConnect.cs` | 631 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Data/DataAccess/DbApiContext.cs` | 4345 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Data/DataAccess/DbApiContextFactory.cs` | 798 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Data/DataAccess/DbDapper.cs` | 2632 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Data/Repository/GenericRepository.cs` | 8192 | 2025-04-14 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Data/Repository/IUnitOfWork.cs` | 3053 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Data/Repository/UnitOfWork.cs` | 17294 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/BaseEntity.cs` | 545 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/Block.cs` | 699 | 2025-04-17 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/Currency.cs` | 965 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/ExternalUser.cs` | 1463 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/FaceInfo.cs` | 1183 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/GroupUser.cs` | 1536 | 2025-06-12 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/KioskLanguage.cs` | 923 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/Locker.cs` | 1823 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LockerSize.cs` | 1299 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LockerTemplate.cs` | 461 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/AbnormalityLog.cs` | 592 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/ActivityLog.cs` | 443 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/BaseLogEntity.cs` | 543 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/LockerLog.cs` | 720 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/LoginLog.cs` | 665 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/NotificationLog.cs` | 705 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/SmsLog.cs` | 468 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/TransactionLog.cs` | 576 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/NotificationTemplate.cs` | 2095 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/NotificationWaitSend.cs` | 1474 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/Package.cs` | 1091 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/PackageBase.cs` | 1580 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/PaymentLog.cs` | 1430 | 2025-05-22 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/PaymentMethod.cs` | 1445 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/PublicHoliday.cs` | 969 | 2025-04-21 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/SendMethod.cs` | 1139 | 2025-05-19 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/Setting.cs` | 944 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/SettingValue.cs` | 677 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/SubTransaction.cs` | 2626 | 2025-06-09 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/TermAndCondition.cs` | 1093 | 2025-05-16 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/TermAndConditionDetail.cs` | 1169 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/Terminal.cs` | 2426 | 2025-05-08 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/Transaction.cs` | 1618 | 2025-05-20 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/TransactionImage.cs` | 1009 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Entities/User.cs` | 4088 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Relationship/GroupUser_Terminal.cs` | 523 | 2025-04-28 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Relationship/GroupUser_User.cs` | 536 | 2025-03-24 | — | 2025-03-24 (folder name) | Implemented |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/library/Entity/Relationship/Terminal_PaymentMethod.cs` | 476 | 2025-05-16 | — | 2025-03-24 (folder name) | Implemented |

## 10. Freeze notes

- `locker-rental-apis` (2025-06-15) and `lockerrental` (2024-06-29) hold the same relative .cs paths: 446 common, 414 byte-identical, 32 differing, 11 only in the 2025 tree. No supersession record exists in either tree; see `contradiction-log.md` C-09.

- `locker-hub-apis` (2025-06-15) and `api-server-locker-hub` (2025-03-24) hold the same relative .cs paths: 480 common, 386 byte-identical, 94 differing, 59 only in the June 2025 tree (including `CustomerInvoiceController` and `InvoiceInformationController`), 1 only in the March 2025 tree. See C-09.

- `locker-rental-apis/` exists in the archive and stays in scope per the design spec Section 10.

