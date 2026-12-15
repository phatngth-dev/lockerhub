# Source Freeze Manifest: LockSys (Phase 0 recon)

Frozen: 2026-12-15. Later tasks read this manifest and `requirement-inventory.md` and never re-derive scope.

Archive removal note (2026-12-15): the owner removed the frozen planning archive and the legacy code trees from this repository. This manifest is the permanent record of both archives. Writers copied trait data (hashes, sizes, lineage dates, controller and entity class names, file counts) into the rows below before removal and replaced filesystem paths with stable lineage labels (tree name plus folder date for code lineages, document labels for planning sources). No row in this manifest needs an archive file to stay verifiable: the hashes below pin the key specs by content. Every pass excludes `Leave/`, `.vs/`, `bin/`, `obj/`, `.git/`. Lineage dates for legacy code trees come from folder names; the `modified` column records actual file mtimes, which can postdate the folder date.

Status vocabulary: `Frozen` marks a hashed key spec whose sha256 this manifest records. `Verified` marks a frozen archive file this inventory read and confirmed to exist at freeze time; it claims nothing about implementation. `Implemented` marks a legacy code file present in a frozen tree at its lineage date; it claims presence, not verified behaviour.

## 1. Key specs (hashed)

Hash command: `sha256sum specv2 (frozen archive) BMAD prd (frozen archive) BMAD architecture (frozen archive) BMAD epics (frozen archive)`.

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `specv2 (frozen archive)` (sha256) | 46015 | 2026-11-02 | 03a7026316a86ceb72cac06736ce068dafeb7e5a50d3d9686878b1853e835b26 | frozen archive (key spec) | Frozen |
| `BMAD prd (frozen archive)` (sha256) | 23826 | 2026-08-29 | 9516bae39a74db1166e6e80652339723e84b0699895b1261ebb1bf7adaad35cc | frozen archive (key spec) | Frozen |
| `BMAD architecture (frozen archive)` (sha256) | 32569 | 2026-08-29 | 750aa3e8c031b81ecf22f27a16a370e72e25ff29e09c741f8651cbf1a2c9d78d | frozen archive (key spec) | Frozen |
| `BMAD epics (frozen archive)` (sha256) | 23051 | 2026-08-29 | 8235b53c6312c48dd6d19285d19445a68ff9d08d03b332280f4f33319e9504dd | frozen archive (key spec) | Frozen |

## 2. legacy code archive trees (summary)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `locker-hub-apis lineage (June-15-2025)`: 605 files, 539 .cs, 36 controller files (33 unique class names), 48 entity/data files, 286 model files, 45 migration files, 124 other .cs | 3772911 | 2026-01-20 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025)`: 538 files, 457 .cs, 42 controller files (35 unique class names), 44 entity/data files, 221 model files, 17 migration files, 133 other .cs | 6010356 | 2025-08-06 | - | 2025-06-15 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024)`: 518 files, 446 .cs, 42 controller files (35 unique class names), 44 entity/data files, 216 model files, 11 migration files, 133 other .cs | 5635483 | 2024-09-25 | - | 2024-06-29 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025)`: 541 files, 481 .cs, 34 controller files (31 unique class names), 45 entity/data files, 260 model files, 21 migration files, 121 other .cs | 2568660 | 2025-09-05 | - | 2025-03-24 (folder name) | Implemented |

Controller = file name ends `Controller.cs`; class name follows the path. Entity/data = file under an Entity/Entities/Enities (rental trees spell the folder `Enities`) or Data folder, migrations excluded. Model, migration, and other .cs files carry counts in Section 2 and no row-level listing; later module recon lists the files it uses.

## 3. Frozen archive sources: ways-of-work module plans

15 module folders (access-credentials, assignment-engine, billing, evidence, facilities, identity-users, integrations, it-assets, keys, maintenance, notifications, parcels, pricing-plans, rentals, tenants) plus `arch.md` and `epic.md`. Each module folder holds `prd.md`, `implementation-plan.md`, `project-plan.md`, `test-strategy.md`. No ways-of-work file cites an FR ID (script count: 0).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `platform plan: access-credentials/implementation-plan` | 10097 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: access-credentials/prd` | 10028 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: access-credentials/project-plan` | 4262 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: access-credentials/test-strategy` | 2143 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: arch` | 17582 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: assignment-engine/implementation-plan` | 11312 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: assignment-engine/prd` | 9385 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: assignment-engine/project-plan` | 4039 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: assignment-engine/test-strategy` | 1963 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: billing/implementation-plan` | 7401 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: billing/prd` | 8707 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: billing/project-plan` | 3660 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: billing/test-strategy` | 1680 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: epic` | 40711 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: evidence/implementation-plan` | 7632 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: evidence/prd` | 9812 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: evidence/project-plan` | 3755 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: evidence/test-strategy` | 1815 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: facilities/implementation-plan` | 13815 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: facilities/prd` | 9937 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: facilities/project-plan` | 5402 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: facilities/test-strategy` | 2784 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: identity-users/implementation-plan` | 7413 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: identity-users/prd` | 8715 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: identity-users/project-plan` | 3555 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: identity-users/test-strategy` | 1923 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: integrations/implementation-plan` | 5779 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: integrations/prd` | 7884 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: integrations/project-plan` | 3578 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: integrations/test-strategy` | 1705 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: it-assets/implementation-plan` | 8157 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: it-assets/prd` | 8458 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: it-assets/project-plan` | 3828 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: it-assets/test-strategy` | 1738 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: keys/implementation-plan` | 5840 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: keys/prd` | 8267 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: keys/project-plan` | 3556 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: keys/test-strategy` | 1805 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: maintenance/implementation-plan` | 7255 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: maintenance/prd` | 8481 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: maintenance/project-plan` | 3753 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: maintenance/test-strategy` | 1692 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: notifications/implementation-plan` | 6646 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: notifications/prd` | 8773 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: notifications/project-plan` | 3601 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: notifications/test-strategy` | 1629 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: parcels/implementation-plan` | 9108 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: parcels/prd` | 9408 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: parcels/project-plan` | 3871 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: parcels/test-strategy` | 2287 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: pricing-plans/implementation-plan` | 8007 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: pricing-plans/prd` | 8558 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: pricing-plans/project-plan` | 3504 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: pricing-plans/test-strategy` | 1530 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: rentals/implementation-plan` | 6590 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: rentals/prd` | 8119 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: rentals/project-plan` | 3639 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: rentals/test-strategy` | 1719 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: tenants/implementation-plan` | 16463 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: tenants/prd` | 10861 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: tenants/project-plan` | 10605 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |
| `platform plan: tenants/test-strategy` | 8443 | 2026-08-29 | - | frozen archive: ways-of-work | Verified |

## 4. Frozen archive sources: BMAD output

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `BMAD DESIGN (frozen archive)` | 9741 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD EXPERIENCE (frozen archive)` | 11698 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD SPEC (frozen archive)` | 3320 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD architecture (frozen archive)` | 32569 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD brainstorming report (frozen archive)` | 9125 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD config.yaml (frozen archive)` | 1027 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD sharding context (frozen archive)` | 2655 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD decision log (frozen archive)` | 2716 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD dependency graph.json (frozen archive)` | 414277 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD epics (frozen archive)` | 23051 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD handoff manifest.json (frozen archive)` | 1569 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD parallelization plan (frozen archive)` | 17302 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD prd (frozen archive)` | 23826 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD prfaq (frozen archive)` | 11865 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD product brief (frozen archive)` | 9919 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD project context (frozen archive)` | 6447 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD research report (frozen archive)` | 9838 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD sprint status.yaml (frozen archive)` | 41807 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 1.1.create-tenant.story` | 6779 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 1.2.white-label-branding.story` | 8263 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 1.3.feature-flags.story` | 8130 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 1.4.sla-config.story` | 8100 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 1.5.tenant-suspension.story` | 7627 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 1.6.data-export.story` | 8121 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 1.7.tenant-deletion.story` | 8668 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 10.1.payment-methods.story` | 10474 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 10.2.invoice-generation.story` | 10772 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 10.3.payment-processing.story` | 10460 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 10.4.subscription-billing.story` | 11066 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 10.5.usage-billing.story` | 10299 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 10.6.revenue-reporting.story` | 10077 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 11.1.work-orders.story` | 9098 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 11.2.technician-assignment.story` | 8754 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 11.3.maintenance-scheduling.story` | 8926 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 11.4.parts-inventory.story` | 8921 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 11.5.maintenance-history.story` | 8759 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 11.6.preventive-maintenance.story` | 9710 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 12.1.email-notifications.story` | 9748 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 12.2.sms-notifications.story` | 9301 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 12.3.push-notifications.story` | 9595 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 12.4.webhook-notifications.story` | 10021 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 12.5.in-app-notifications.story` | 9000 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 12.6.template-management.story` | 9852 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 13.1.user-registration.story` | 8406 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 13.2.user-authentication.story` | 8719 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 13.3.profile-management.story` | 8032 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 13.4.role-management.story` | 9193 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 13.5.mfa.story` | 9917 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 13.6.sso-integration.story` | 10006 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 14.1.webhook-management.story` | 7999 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 14.2.api-key-management.story` | 7822 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 14.3.zapier-integration.story` | 7307 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 14.4.erp-integration.story` | 8736 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 14.5.health-monitoring.story` | 7591 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 14.6.rate-limiting.story` | 7682 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 15.1.plan-definition.story` | 8133 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 15.2.pricing-models.story` | 8186 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 15.3.discount-management.story` | 8262 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 15.4.plan-comparison.story` | 7489 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 15.5.plan-templates.story` | 7925 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 15.6.pricing-analytics.story` | 8224 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 2.1.facility-hierarchy.story` | 13230 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 2.2.real-time-dashboard.story` | 9689 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 2.3.mqtt-telemetry.story` | 10081 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 2.4.ada-compliance.story` | 9785 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 2.5.device-health.story` | 11808 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 3.1.size-based-assign.story` | 8239 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 3.2.charging-assign.story` | 7320 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 3.3.security-assign.story` | 7413 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 3.4.subscription-assign.story` | 7943 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 3.5.day-use-assign.story` | 7785 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 3.6.manual-override.story` | 8249 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 4.1.pin-validation.story` | 7294 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 4.2.qr-validation.story` | 6741 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 4.3.rfid-validation.story` | 7202 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 4.4.biometric-validation.story` | 7664 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 4.5.brute-force-protection.story` | 7149 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 4.6.guest-access.story` | 8522 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 4.7.credential-revocation.story` | 8266 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 5.1.parcel-preregister.story` | 8749 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 5.2.courier-deposit.story` | 7818 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 5.3.customer-pickup.story` | 7676 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 5.4.overdue-management.story` | 7816 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 5.5.return-to-sender.story` | 7722 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 5.6.damage-claims.story` | 9224 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 6.1.asset-registration.story` | 7938 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 6.2.asset-checkout.story` | 6644 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 6.3.asset-checkin.story` | 6512 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 6.4.charging-monitor.story` | 6747 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 6.5.preventive-maintenance.story` | 7637 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 6.6.mdm-integration.story` | 8601 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 7.1.evidence-registration.story` | 8450 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 7.2.chain-of-custody.story` | 8600 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 7.3.evidence-access-control.story` | 8423 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 7.4.evidence-export.story` | 8691 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 7.5.retention-management.story` | 9589 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 7.6.immutable-audit.story` | 9016 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 8.1.key-registration.story` | 7464 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 8.2.key-checkout.story` | 7689 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 8.3.key-return.story` | 7288 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 8.4.access-scheduling.story` | 8387 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 8.5.bulk-checkout.story` | 7939 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 8.6.key-tracking.story` | 8300 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 9.1.plan-management.story` | 7933 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 9.2.subscription-activation.story` | 8347 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 9.3.usage-metering.story` | 8168 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 9.4.plan-upgrade-downgrade.story` | 8547 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 9.5.cancellation.story` | 8129 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `BMAD story file 9.6.renewals.story` | 8313 | 2026-08-29 | - | frozen archive: bmad-output | Verified |
| `spe (frozen archive)` | 42614 | 2026-11-02 | - | frozen archive: bmad-output | Verified |

## 5. Frozen archive sources: v2 documentation set

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `v2 set: docs/00-governance/README` | 2121 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/00-governance/development-plan` | 4366 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/00-governance/documentation-plan` | 8538 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/00-governance/glossary` | 3174 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/00-governance/project-charter` | 4261 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/00-governance/references` | 3518 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/README` | 2210 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-001` | 1235 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-002` | 1629 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-003` | 1434 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-004` | 1375 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-005` | 1414 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-006` | 1404 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-007` | 1428 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-008` | 1169 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-009` | 1431 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-010` | 1172 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-011` | 1370 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-012` | 1606 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-013` | 1623 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-014` | 1391 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-015` | 1382 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-016` | 1344 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-017` | 1411 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-018` | 1555 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-019` | 1551 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-020` | 1336 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-021` | 1352 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-022` | 1645 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-023` | 1392 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-024` | 1627 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-025` | 1104 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-026` | 1389 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-027` | 1373 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-028` | 1959 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-029` | 1347 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-030` | 1336 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-031` | 1352 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-032` | 1413 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-033` | 1339 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-034` | 1370 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-035` | 1395 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-036` | 1352 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-037` | 1349 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-038` | 1357 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-039` | 1600 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-040` | 1378 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-041` | 1379 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-042` | 1813 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-043` | 1068 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-044` | 1316 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-045` | 1304 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-046` | 1331 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-047` | 1330 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-048` | 1338 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-049` | 1353 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-050` | 1357 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-051` | 1332 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-052` | 1379 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-053` | 1338 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-054` | 1333 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-055` | 1353 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-056` | 1331 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-057` | 1585 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-058` | 1349 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-059` | 1333 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-060` | 1349 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-061` | 1537 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-062` | 1357 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-063` | 1379 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-064` | 1336 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-065` | 1355 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-066` | 1615 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-067` | 1364 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-068` | 1351 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-069` | 1356 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-070` | 1352 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-071` | 1371 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-072` | 1581 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-073` | 1358 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-074` | 1363 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-075` | 1345 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-076` | 1356 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-077` | 1306 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-078` | 1353 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-079` | 1090 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-080` | 1077 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-081` | 1080 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-082` | 1075 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-083` | 1088 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-084` | 1087 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-085` | 1334 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-086` | 1303 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-087` | 1336 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-088` | 1334 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-089` | 1311 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/FR-090` | 1336 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/functional/README` | 9523 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/requirements-traceability` | 18830 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/srs` | 19819 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/README` | 10726 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-1.1` | 5065 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-1.2` | 2059 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-1.3` | 2019 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-1.4` | 2068 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-1.5` | 2054 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-1.6` | 2058 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-1.7` | 2161 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-10.1` | 2449 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-10.2` | 2499 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-10.3` | 2620 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-10.4` | 2577 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-10.5` | 2749 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-10.6` | 2757 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-11.1` | 2203 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-11.2` | 2185 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-11.3` | 2220 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-11.4` | 2132 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-11.5` | 2174 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-11.6` | 2474 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-12.1` | 2343 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-12.2` | 2280 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-12.3` | 2246 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-12.4` | 2276 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-12.5` | 2224 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-12.6` | 2416 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-13.1` | 2088 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-13.2` | 2200 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-13.3` | 2177 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-13.4` | 2136 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-13.5` | 2171 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-13.6` | 2316 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-14.1` | 5459 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-14.2` | 5570 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-14.3` | 5102 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-14.4` | 5859 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-14.5` | 5626 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-14.6` | 5634 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-15.1` | 2349 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-15.2` | 2213 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-15.3` | 2336 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-15.4` | 2323 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-15.5` | 2203 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-15.6` | 2385 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-2.1` | 2676 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-2.2` | 2336 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-2.3` | 2491 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-2.4` | 2478 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-2.5` | 2542 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-3.1` | 2361 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-3.2` | 2298 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-3.3` | 2426 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-3.4` | 2556 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-3.5` | 2442 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-3.6` | 2519 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-4.1` | 2043 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-4.2` | 1924 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-4.3` | 1951 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-4.4` | 2088 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-4.5` | 2194 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-4.6` | 2165 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-4.7` | 2226 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-5.1` | 2511 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-5.2` | 2663 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-5.3` | 2651 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-5.4` | 2560 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-5.5` | 2489 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-5.6` | 2459 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-6.1` | 6155 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-6.2` | 5430 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-6.3` | 5140 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-6.4` | 5325 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-6.5` | 5751 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-6.6` | 6160 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-7.1` | 2309 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-7.2` | 2209 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-7.3` | 2136 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-7.4` | 2142 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-7.5` | 2148 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-7.6` | 2143 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-8.1` | 2147 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-8.2` | 2096 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-8.3` | 2061 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-8.4` | 2204 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-8.5` | 2102 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-8.6` | 2079 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-9.1` | 2363 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-9.2` | 2524 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-9.3` | 2371 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-9.4` | 2498 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-9.5` | 2357 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/01-requirements/use-cases/UC-9.6` | 2366 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/02-planning/README` | 7981 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/02-planning/delivery-roadmap` | 4057 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/03-architecture/README` | 2259 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/03-architecture/adr-index` | 3465 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/03-architecture/architecture-description` | 3428 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/04-design/README` | 1571 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/04-design/api-design` | 3945 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/04-design/api-endpoint-inventory` | 27629 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/04-design/data-design` | 3588 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/04-design/security-design` | 4189 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/04-design/ui-design` | 4495 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/05-development/README` | 1220 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/README` | 1444 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/README` | 1335 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-01` | 10926 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-02` | 11008 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-03` | 11376 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-04` | 11122 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-05` | 12214 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-06` | 10441 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-07` | 10546 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-08` | 11031 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-09` | 12252 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-10` | 13040 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-11` | 10998 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-12` | 11327 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-13` | 11108 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-14` | 9411 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-cases/epic-15` | 10926 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/06-verification/test-strategy` | 4723 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/07-release/README` | 1106 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/08-operations/README` | 1535 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/08-operations/runbooks/README` | 1844 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/08-operations/runbooks/backup-restore` | 1539 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/08-operations/runbooks/deploy-release` | 1608 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/08-operations/runbooks/device-offline` | 1984 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/08-operations/runbooks/tenant-isolation-incident` | 1812 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/08-operations/runbooks/tenant-lifecycle` | 1944 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/09-user/README` | 1364 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/09-user/guides/README` | 1336 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/09-user/guides/courier-and-customer-guide` | 1765 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/09-user/guides/evidence-officer-guide` | 1378 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/09-user/guides/it-asset-guide` | 1271 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/09-user/guides/platform-admin-guide` | 2049 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/10-maintenance/README` | 1466 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/10-maintenance/documentation-readiness-review` | 8186 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |
| `v2 set: docs/README` | 11459 | 2026-11-02 | - | v2 set: projects/frozen locker archivev2/docs | Verified |

## 6. legacy code archive controllers: locker-hub-apis (lineage 2025-06-15)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `locker-hub-apis lineage (June-15-2025), WeatherForecastController.cs`: `WeatherForecastController` | 1079 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), AuthController.cs`: `AuthController` | 6771 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), CacheController.cs`: `CacheController` | 1629 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), CollectController.cs`: `collectController` | 4833 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), ConsumerController.cs`: `ConsumerController` | 3209 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), DepositController.cs`: `DepositController` | 3695 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), RetrieveController.cs`: `RetrieveController` | 3811 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), SubTransactionController.cs`: `SubTransactionController` | 3832 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), TerminalController.cs`: `TerminalController` | 10177 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), TransactionController.cs`: `TransactionController` | 6318 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), AuthController.cs`: `AuthController` | 3408 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), BasicController.cs`: `BasicController` | 5020 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), CurrencyController.cs`: `CurrencyController` | 2422 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), CustomerInvoiceController.cs`: `CustomerInvoiceController` | 1372 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), DashboardController.cs`: `DashboardController` | 4720 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), ExternalUserController.cs`: `ExternalUserController` | 4800 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), GroupUserController.cs`: `GroupUserController` | 2390 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), InvoiceInformationController.cs`: `InvoiceInformationController` | 1151 | 2025-09-22 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), KioskLanguageController.cs`: `KioskLanguageController` | 2988 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), LayoutTemplateController.cs`: `LayoutTemplateController` | 3915 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), LockerController.cs`: `LockerController` | 3529 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), LockerSizeController.cs`: `LockerSizeController` | 2511 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), LogController.cs`: `LogRetriveController` | 3678 | 2025-09-22 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), MediaController.cs`: `MediaController` | 1008 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), NotificationTempleteController.cs`: `NotificationTemplateController` | 4656 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), PackageBaseController.cs`: `PackageBaseController` | 2990 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), PackageController.cs`: `PackageController` | 2840 | 2025-07-25 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), PaymentMethodController.cs`: `PaymentMethodController` | 2811 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), RatingReportController.cs`: `RatingReportController` | 1700 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), SelfController.cs`: `SelfController` | 1730 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), SendMethodController.cs`: `SendMethodController` | 2611 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), SettingController.cs`: `SettingController` | 3992 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), TermAndConditionController.cs`: `TermAndConditionController` | 3594 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), TerminalController.cs`: `TerminalController` | 4947 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), TransactionController.cs`: `TransactionController` | 5655 | 2025-09-10 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), UserController.cs`: `UserController` | 3780 | 2025-09-29 | - | 2025-06-15 (folder name) | Implemented |

Entity and data files: locker-hub-apis: 48 files (entity 41, data non-migration 7).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `locker-hub-apis lineage (June-15-2025), SqlServerConnect.cs` | 631 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), DbApiContext.cs` | 4615 | 2025-09-11 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), DbApiContextFactory.cs` | 798 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), DbDapper.cs` | 2632 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), GenericRepository.cs` | 8192 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), IUnitOfWork.cs` | 3304 | 2025-09-11 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), UnitOfWork.cs` | 18765 | 2025-09-11 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), BaseEntity.cs` | 545 | 2025-09-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), Block.cs` | 699 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), CommandLog.cs` | 928 | 2025-09-22 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), Currency.cs` | 965 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), ExternalUser.cs` | 1463 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), FaceInfo.cs` | 1183 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), GroupUser.cs` | 1536 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), InvoiceInformation.cs` | 1783 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), InvoiceInformationDetail.cs` | 1452 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), KioskLanguage.cs` | 923 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), Locker.cs` | 1823 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), LockerSize.cs` | 1299 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), LockerTemplate.cs` | 461 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), AbnormalityLog.cs` | 592 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), ActivityLog.cs` | 443 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), BaseLogEntity.cs` | 543 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), LockerLog.cs` | 720 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), LoginLog.cs` | 665 | 2025-09-04 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), NotificationLog.cs` | 705 | 2025-09-18 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), SmsLog.cs` | 468 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), TransactionLog.cs` | 576 | 2025-09-04 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), NotificationTemplate.cs` | 2095 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), NotificationWaitSend.cs` | 1474 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), Package.cs` | 1184 | 2025-07-22 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), PackageBase.cs` | 1623 | 2025-10-09 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), PaymentLog.cs` | 1750 | 2025-09-30 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), PaymentMethod.cs` | 1445 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), PublicHoliday.cs` | 969 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), SendMethod.cs` | 1139 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), Setting.cs` | 944 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), SettingValue.cs` | 677 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), SubTransaction.cs` | 3043 | 2025-10-09 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), TermAndCondition.cs` | 1093 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), TermAndConditionDetail.cs` | 1169 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), Terminal.cs` | 2921 | 2025-09-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), Transaction.cs` | 1618 | 2025-09-03 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), TransactionImage.cs` | 890 | 2025-09-04 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), User.cs` | 4088 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), GroupUser_Terminal.cs` | 523 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), GroupUser_User.cs` | 536 | 2025-10-29 | - | 2025-06-15 (folder name) | Implemented |
| `locker-hub-apis lineage (June-15-2025), Terminal_PaymentMethod.cs` | 476 | 2025-06-17 | - | 2025-06-15 (folder name) | Implemented |

## 7. legacy code archive controllers: locker-rental-apis (lineage 2025-06-15)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `locker-rental-apis lineage (June-15-2025), APIBaseController.cs`: `APIBaseController` | 751 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), AdminController.cs`: `AdminController` | 29773 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), AuthController.cs`: `AuthController` | 53323 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), ConsumerController.cs`: `ConsumerController` | 7205 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), EmergencyConsumerOpenController.cs`: `EmergencyConsumerOpenController` | 13278 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), InventoryTransactionController.cs`: `InventoryTransactionController` | 29083 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), ItemController.cs`: `ItemController` | 18662 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LockerController.cs`: `LockerController` | 15146 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LogController.cs`: `LogController` | 31025 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LspController.cs`: `LspController` | 15793 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), MediaInfoController.cs`: `MediaInfoController` | 9052 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), ReturnItemController.cs`: `ReturnItemController` | 14586 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), TerminalController.cs`: `TerminalController` | 25768 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), TransactionController.cs`: `TransactionController` | 56298 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), UploadController.cs`: `UploadController` | 8338 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), X509CertificatesController.cs`: `X509CertificatesController` | 7133 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), WeatherForecastController.cs`: `WeatherForecastController` | 1082 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), APIBaseController.cs`: `APIBaseController` | 692 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), AuthController.cs`: `AuthController` | 58558 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), BasicController.cs`: `BasicController` | 40832 | 2025-07-18 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), BlockController.cs`: `BlockController` | 2206 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), CmsController.cs`: `CmsController` | 35511 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), CurrencyController.cs`: `CurrencyController` | 13070 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), DashboardController.cs`: `DashboardController` | 12939 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), FrequentlyAskedQuestionController.cs`: `FrequentlyAskedQuestionController` | 11522 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), GroupPermissionController.cs`: `GroupPermissionController` | 28466 | 2025-08-04 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LocationController.cs`: `LocationController` | 69960 | 2025-08-06 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LockerController.cs`: `LockerController` | 66179 | 2025-07-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LockerSizeController.cs`: `LockerSizeController` | 23811 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LockerTemplateController.cs`: `LockerTemplateController` | 22669 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LogController.cs`: `LogController` | 15938 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), MediaInfoController.cs`: `MediaInfoController` | 19688 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), NotificationController.cs`: `NotificationController` | 21559 | 2025-07-04 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), PackageController.cs`: `PackageController` | 45313 | 2025-06-30 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), PaymentMethodController.cs`: `PaymentMethodController` | 13232 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), PortalController.cs`: `PortalController` | 51410 | 2025-08-06 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), SendMethodController.cs`: `SendMethodController` | 20854 | 2025-08-04 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), SettingController.cs`: `SettingController` | 58825 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), TerminalController.cs`: `TerminalController` | 34529 | 2025-07-07 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), TransactionController.cs`: `TransactionController` | 68428 | 2025-08-04 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), UserController.cs`: `UserController` | 51611 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), WebhookController.cs`: `WebhookController` | 11438 | 2025-07-16 | - | 2025-06-15 (folder name) | Implemented |

Entity and data files: locker-rental-apis: 44 files (entity 40, data non-migration 4).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `locker-rental-apis lineage (June-15-2025), SqlServerConnect.cs` | 641 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), DbApiContext.cs` | 4261 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), DbApiContextFactory.cs` | 805 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), DbDapper.cs` | 2594 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), AlarmLog.cs` | 1068 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Block.cs` | 1662 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Cms.cs` | 1414 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), ConsumerSurvey.cs` | 780 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), ConsumerSurveyDetail.cs` | 1155 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Currency.cs` | 834 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Customer.cs` | 1603 | 2025-08-01 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), EcoLog.cs` | 668 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), EmergencyConsumerOpen.cs` | 1412 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), FrequentlyAskedQuestion.cs` | 791 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), GroupUser.cs` | 1832 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Language.cs` | 872 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Location.cs` | 2494 | 2025-08-06 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LocationLog.cs` | 636 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Locker.cs` | 3091 | 2025-07-08 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LockerLog.cs` | 1146 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LockerSize.cs` | 1836 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LockerTemplate.cs` | 898 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), LoginLog.cs` | 1432 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), MediaInfo.cs` | 1240 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Notification.cs` | 2310 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), NotificationLog.cs` | 1128 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), NotificationWaitSend.cs` | 1262 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Package.cs` | 1514 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), PaymentInfo.cs` | 1281 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), PaymentMethod.cs` | 845 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), SendMethod.cs` | 1171 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Setting.cs` | 1415 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), SettingValue.cs` | 990 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), SystemLog.cs` | 771 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Terminal.cs` | 5323 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Transaction.cs` | 2660 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), TransactionImage.cs` | 941 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), TransactionLog.cs` | 943 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), User.cs` | 3399 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), VersionManage.cs` | 1372 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), GroupUser_Location.cs` | 468 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), GroupUser_User.cs` | 457 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Terminal_Cms.cs` | 713 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |
| `locker-rental-apis lineage (June-15-2025), Terminal_User.cs` | 452 | 2025-06-16 | - | 2025-06-15 (folder name) | Implemented |

## 8. legacy code archive controllers: lockerrental (lineage 2024-06-29)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `lockerrental lineage (June-29th-2024), APIBaseController.cs`: `APIBaseController` | 751 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), AdminController.cs`: `AdminController` | 29773 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), AuthController.cs`: `AuthController` | 53323 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), ConsumerController.cs`: `ConsumerController` | 7205 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), EmergencyConsumerOpenController.cs`: `EmergencyConsumerOpenController` | 13278 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), InventoryTransactionController.cs`: `InventoryTransactionController` | 29083 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), ItemController.cs`: `ItemController` | 18662 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LockerController.cs`: `LockerController` | 15146 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LogController.cs`: `LogController` | 31025 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LspController.cs`: `LspController` | 15793 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), MediaInfoController.cs`: `MediaInfoController` | 9052 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), ReturnItemController.cs`: `ReturnItemController` | 14586 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), TerminalController.cs`: `TerminalController` | 25768 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), TransactionController.cs`: `TransactionController` | 56298 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), UploadController.cs`: `UploadController` | 8338 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), X509CertificatesController.cs`: `X509CertificatesController` | 7133 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), WeatherForecastController.cs`: `WeatherForecastController` | 1082 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), APIBaseController.cs`: `APIBaseController` | 692 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), AuthController.cs`: `AuthController` | 53034 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), BasicController.cs`: `BasicController` | 40832 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), BlockController.cs`: `BlockController` | 2206 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), CmsController.cs`: `CmsController` | 35511 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), CurrencyController.cs`: `CurrencyController` | 13070 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), DashboardController.cs`: `DashboardController` | 12939 | 2024-08-23 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), FrequentlyAskedQuestionController.cs`: `FrequentlyAskedQuestionController` | 11522 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), GroupPermissionController.cs`: `GroupPermissionController` | 28303 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LocationController.cs`: `LocationController` | 53937 | 2024-08-22 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LockerController.cs`: `LockerController` | 63706 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LockerSizeController.cs`: `LockerSizeController` | 23811 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LockerTemplateController.cs`: `LockerTemplateController` | 22669 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LogController.cs`: `LogController` | 15938 | 2024-08-22 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), MediaInfoController.cs`: `MediaInfoController` | 19688 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), NotificationController.cs`: `NotificationController` | 21559 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), PackageController.cs`: `PackageController` | 44172 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), PaymentMethodController.cs`: `PaymentMethodController` | 13232 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), PortalController.cs`: `PortalController` | 36636 | 2024-08-21 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), SendMethodController.cs`: `SendMethodController` | 20844 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), SettingController.cs`: `SettingController` | 58825 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), TerminalController.cs`: `TerminalController` | 34525 | 2024-08-22 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), TransactionController.cs`: `TransactionController` | 66112 | 2024-08-22 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), UserController.cs`: `UserController` | 51611 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), WebhookController.cs`: `WebhookController` | 8823 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |

Entity and data files: lockerrental: 44 files (entity 40, data non-migration 4).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `lockerrental lineage (June-29th-2024), SqlServerConnect.cs` | 641 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), DbApiContext.cs` | 4261 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), DbApiContextFactory.cs` | 805 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), DbDapper.cs` | 2594 | 2024-08-01 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), AlarmLog.cs` | 1068 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Block.cs` | 1662 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Cms.cs` | 1414 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), ConsumerSurvey.cs` | 780 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), ConsumerSurveyDetail.cs` | 1155 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Currency.cs` | 834 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Customer.cs` | 1437 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), EcoLog.cs` | 668 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), EmergencyConsumerOpen.cs` | 1412 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), FrequentlyAskedQuestion.cs` | 791 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), GroupUser.cs` | 1832 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Language.cs` | 872 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Location.cs` | 2095 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LocationLog.cs` | 636 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Locker.cs` | 3040 | 2024-08-01 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LockerLog.cs` | 1146 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LockerSize.cs` | 1836 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LockerTemplate.cs` | 898 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), LoginLog.cs` | 1432 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), MediaInfo.cs` | 1240 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Notification.cs` | 2310 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), NotificationLog.cs` | 1128 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), NotificationWaitSend.cs` | 1262 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Package.cs` | 1457 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), PaymentInfo.cs` | 1281 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), PaymentMethod.cs` | 845 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), SendMethod.cs` | 1171 | 2024-07-29 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Setting.cs` | 1415 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), SettingValue.cs` | 990 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), SystemLog.cs` | 771 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Terminal.cs` | 5323 | 2024-08-22 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Transaction.cs` | 2660 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), TransactionImage.cs` | 941 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), TransactionLog.cs` | 943 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), User.cs` | 3399 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), VersionManage.cs` | 1372 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), GroupUser_Location.cs` | 468 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), GroupUser_User.cs` | 457 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Terminal_Cms.cs` | 713 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |
| `lockerrental lineage (June-29th-2024), Terminal_User.cs` | 452 | 2024-08-19 | - | 2024-06-29 (folder name) | Implemented |

## 9. legacy code archive controllers: api-server-locker-hub (lineage 2025-03-24)

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `api-server-locker-hub lineage (Mar-24-2025), WeatherForecastController.cs`: `WeatherForecastController` | 1079 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), AuthController.cs`: `AuthController` | 5690 | 2025-05-29 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), CacheController.cs`: `CacheController` | 1629 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), CollectController.cs`: `collectController` | 4833 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), ConsumerController.cs`: `ConsumerController` | 3209 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), DepositController.cs`: `DepositController` | 3695 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), RetrieveController.cs`: `RetrieveController` | 3811 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), SubTransactionController.cs`: `SubTransactionController` | 3449 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), TerminalController.cs`: `TerminalController` | 7531 | 2025-05-16 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), TransactionController.cs`: `TransactionController` | 5566 | 2025-05-08 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), AuthController.cs`: `AuthController` | 3408 | 2025-05-09 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), BasicController.cs`: `BasicController` | 5020 | 2025-06-03 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), CurrencyController.cs`: `CurrencyController` | 2422 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), DashboardController.cs`: `DashboardController` | 2213 | 2025-05-22 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), ExternalUserController.cs`: `ExternalUserController` | 4800 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), GroupUserController.cs`: `GroupUserController` | 2390 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), KioskLanguageController.cs`: `KioskLanguageController` | 2988 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), LayoutTemplateController.cs`: `LayoutTemplateController` | 3915 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), LockerController.cs`: `LockerController` | 3116 | 2025-04-22 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), LockerSizeController.cs`: `LockerSizeController` | 2511 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), LogController.cs`: `LogRetriveController` | 3238 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), MediaController.cs`: `MediaController` | 1008 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), NotificationTempleteController.cs`: `NotificationTemplateController` | 4656 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), PackageBaseController.cs`: `PackageBaseController` | 2990 | 2025-09-03 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), PackageController.cs`: `PackageController` | 2840 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), PaymentMethodController.cs`: `PaymentMethodController` | 2811 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), RatingReportController.cs`: `RatingReportController` | 1700 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), SelfController.cs`: `SelfController` | 1730 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), SendMethodController.cs`: `SendMethodController` | 2611 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), SettingController.cs`: `SettingController` | 3992 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), TermAndConditionController.cs`: `TermAndConditionController` | 3594 | 2025-06-13 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), TerminalController.cs`: `TerminalController` | 3715 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), TransactionController.cs`: `TransactionController` | 4784 | 2025-06-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), UserController.cs`: `UserController` | 3788 | 2025-05-12 | - | 2025-03-24 (folder name) | Implemented |

Entity and data files: api-server-locker-hub: 45 files (entity 38, data non-migration 7).

| path | size | modified | sha256 (key specs only) | lineage/date | status |
|---|---|---|---|---|---|
| `api-server-locker-hub lineage (Mar-24-2025), SqlServerConnect.cs` | 631 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), DbApiContext.cs` | 4345 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), DbApiContextFactory.cs` | 798 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), DbDapper.cs` | 2632 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), GenericRepository.cs` | 8192 | 2025-04-14 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), IUnitOfWork.cs` | 3053 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), UnitOfWork.cs` | 17294 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), BaseEntity.cs` | 545 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), Block.cs` | 699 | 2025-04-17 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), Currency.cs` | 965 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), ExternalUser.cs` | 1463 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), FaceInfo.cs` | 1183 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), GroupUser.cs` | 1536 | 2025-06-12 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), KioskLanguage.cs` | 923 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), Locker.cs` | 1823 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), LockerSize.cs` | 1299 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), LockerTemplate.cs` | 461 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), AbnormalityLog.cs` | 592 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), ActivityLog.cs` | 443 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), BaseLogEntity.cs` | 543 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), LockerLog.cs` | 720 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), LoginLog.cs` | 665 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), NotificationLog.cs` | 705 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), SmsLog.cs` | 468 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), TransactionLog.cs` | 576 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), NotificationTemplate.cs` | 2095 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), NotificationWaitSend.cs` | 1474 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), Package.cs` | 1091 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), PackageBase.cs` | 1580 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), PaymentLog.cs` | 1430 | 2025-05-22 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), PaymentMethod.cs` | 1445 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), PublicHoliday.cs` | 969 | 2025-04-21 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), SendMethod.cs` | 1139 | 2025-05-19 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), Setting.cs` | 944 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), SettingValue.cs` | 677 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), SubTransaction.cs` | 2626 | 2025-06-09 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), TermAndCondition.cs` | 1093 | 2025-05-16 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), TermAndConditionDetail.cs` | 1169 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), Terminal.cs` | 2426 | 2025-05-08 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), Transaction.cs` | 1618 | 2025-05-20 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), TransactionImage.cs` | 1009 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), User.cs` | 4088 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), GroupUser_Terminal.cs` | 523 | 2025-04-28 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), GroupUser_User.cs` | 536 | 2025-03-24 | - | 2025-03-24 (folder name) | Implemented |
| `api-server-locker-hub lineage (Mar-24-2025), Terminal_PaymentMethod.cs` | 476 | 2025-05-16 | - | 2025-03-24 (folder name) | Implemented |

## 10. Freeze notes

- `locker-rental-apis` (2025-06-15) and `lockerrental` (2024-06-29) hold the same relative .cs paths: 446 common, 414 byte-identical, 32 differing, 11 only in the 2025 tree. No supersession record exists in either tree; see `contradiction-log.md` C-09.

- `locker-hub-apis` (2025-06-15) and `api-server-locker-hub` (2025-03-24) hold the same relative .cs paths: 480 common, 386 byte-identical, 94 differing, 59 only in the June 2025 tree (including `CustomerInvoiceController` and `InvoiceInformationController`), 1 only in the March 2025 tree. See C-09.

- `locker-rental-apis/` exists in the archive and stays in scope per the design spec Section 10.

## 11. Trait copy appendix: service, enum, and migration names
Copy date: 2026-12-15, taken before archive removal. Writers copied class-name inventories from the legacy trees into this manifest so removal loses no trait. Behaviour restatements live in the module documents and the data model; this appendix preserves names that signal capabilities (fee calculation, notification channels, deposit and collect services) and schema-change history (migration names). Writers claim no behaviour from a name alone.

### locker-hub-apis lineage (2025-06-15)
- Service classes (45): AppSettingService, AuthService, BasicService, CacheService, CalculateFeeService, CheckDuplicateService, CollectService, ConsumerService, CurrencyService, DepositService, ExternalUserService, GroupUserService, HandleNotificationService, InvoiceInformationService, JWTService, KioskLanguagesService, LmsSettingService, LockerService, LockerSizeService, LockerTempleteService, LogRetriveService, LogService, MediaService, MyBackgroundService, NotificationTemplateService, PackageBaseService, PackageService, PaymentMethodService, RandomService, RatingReportService, RealTimeMqttClientBaseService, RealTimeMqttClientMakerService, RealTimeService, RetrieveService, SendEmailService, SendMethodService, SendRealTimeService, SendSmsService, SendTelegramBotService, SettingService, SubTransactionService, TerminalService, TransactionReportService, TransactionService, UserService
- Enum classes (50): AccessToEnum, CollectTypeEnum, CommandLogStatusEnum, CurrencyPositionEnum, ExternalUserStatusEnum, ExternalUserTypeEnum, HeaderAuthEnum, HttpContextEnum, ImportTypeEnum, InvoiceInformationStatusEnum, KiosPermissionEnum, KioskAppSettingEnum, KioskLanguageStatusEnum, LockerActionForKioskEnum, LockerDiagramStateEnum, LockerStatusEnum, LockerTemplateStatusEnum, LockerTypeEnum, LoginCodeStatusEnum, LoginMethodEnum, LoginResultEnum, LoginTypeEnum, MediaTypeEnum, MqttTopicEnum, NotificationChannelEnum, NotificationDataEnum, NotificationLogStatusEnum, OperationTypeEnum, PackageBaseStatusEnum, PackageStatusEnum, PasswordPolicySettingEnum, PaymentMethodStatusEnum, PaymentStatusEnum, PaymentTypeEnum, PermissionControllerEnum, PermissionFunctionEnum, RegistrationTypeEnum, SendMethodTypeEnum, SettingTypeEnum, SubTransactionStatusEnum, SystemSettingEnum, TemplateWillUseEnum, TermAndConditionStatusEnum, TerminalStatusEnum, TransactionStatusEnum, TypeCacheEnum, UserLoginTypeEnum, UserStatusEnum, UserTypeEnum, WorkflowSettingEnum
- Migration classes (23): 20250418025124_init_DB, 20250421021644_update-transaction-DB, 20250421063601_add-transaction-image, 20250422020503_update-info-terminal, 20250422060737_update-payment-method, 20250423070217_update-terminal-info, 20250428025431_update-subtransaction, 20250428073812_update-subtransaction-operation-type, 20250515084637_update-sync-data, 20250521045217_update-payment-sub-transaction1, 20250718030657_Update-change-request-fee-overnight, 20250718072150_update-subtransaction-reminder-daily-closing-time, 20250718100339_update-package-order, 20250728093355_add-overnight_paid_amount, 20250729072944_update-overnightfeetime-subtransaction, 20250910081305_add-invoice-information, 20250910095150_command-log, 20250916040637_update-invoice-information, 20250917020841_update-invoice-information-09170905, 20250918040158_update-command-log, 20250929103902_add-payment_platform_fee, 20251009100230_update-loss-outstanding, DbApiContextModelSnapshot

### locker-rental-apis lineage (2025-06-15)
- Service classes (19): AppNormalityService, BookingService, CacheService, CheckTransactionExistService, ConverService, InteropService, JWTService, LogService, MediaFormatService, MyBackgroundService, NotificationService, PaymentService, RealTimeMqttClientBaseService, RealTimeMqttClientMakerService, RealTimeService, SendEmailService, SendRealTimeService, SendSmsService, VerifyService
- Enum classes (36): AlarmLogStatusEnum, CurrencyPositionEnum, CustomerStatusEnum, EventStatusEnum, FolderImageEnum, FromEnum, GlobalStatusEnum, HeaderKeyEnum, HttpContextEnum, LocationTypeEnum, LockerStagesEnum, LockerTemplateStatusEnum, LockerTypeEnum, MqttEnum, MqttTopicEnum, NotificationEnum, NotificationLogStatusEnum, PackageStatusEnum, PackageTypeEnum, PasswordPolicySettingEnum, PaymentStatusEnum, PaymentTypeEnum, PermissionEnum, PinGenerateOptionEnum, PrioritizationLockerEnum, RandomLockerModeEnum, SendMethodTypeEnum, SettingTypeEnum, SystemSettingEnum, TemplateWillUseEnum, TerminalStatusEnum, TransactionSensitiveTypeEnum, TransactionStatusEnum, TypeCacheEnum, UserStatusEnum, UserTypeEnum

### lockerrental lineage (2024-06-29)
- Service classes (19): AppNormalityService, BookingService, CacheService, CheckTransactionExistService, ConverService, InteropService, JWTService, LogService, MediaFormatService, MyBackgroundService, NotificationService, PaymentService, RealTimeMqttClientBaseService, RealTimeMqttClientMakerService, RealTimeService, SendEmailService, SendRealTimeService, SendSmsService, VerifyService
- Enum classes (34): AlarmLogStatusEnum, CurrencyPositionEnum, CustomerStatusEnum, EventStatusEnum, FolderImageEnum, FromEnum, GlobalStatusEnum, HeaderKeyEnum, HttpContextEnum, LocationTypeEnum, LockerStagesEnum, LockerTemplateStatusEnum, LockerTypeEnum, MqttEnum, MqttTopicEnum, NotificationEnum, NotificationLogStatusEnum, PackageStatusEnum, PackageTypeEnum, PasswordPolicySettingEnum, PaymentStatusEnum, PaymentTypeEnum, PermissionEnum, RandomLockerModeEnum, SendMethodTypeEnum, SettingTypeEnum, SystemSettingEnum, TemplateWillUseEnum, TerminalStatusEnum, TransactionSensitiveTypeEnum, TransactionStatusEnum, TypeCacheEnum, UserStatusEnum, UserTypeEnum

### api-server-locker-hub lineage (2025-03-24)
- Service classes (42): AppSettingService, AuthService, BasicService, CacheService, CheckDuplicateService, CollectService, ConsumerService, CurrencyService, DepositService, ExternalUserService, GroupUserService, HandleNotificationService, JWTService, KioskLanguagesService, LmsSettingService, LockerService, LockerSizeService, LockerTempleteService, LogRetriveService, LogService, MediaService, MyBackgroundService, NotificationTemplateService, PackageBaseService, PackageService, PaymentMethodService, RandomService, RatingReportService, RealTimeMqttClientBaseService, RealTimeMqttClientMakerService, RealTimeService, RetrieveService, SendEmailService, SendMethodService, SendRealTimeService, SendSmsService, SettingService, SubTransactionService, TerminalService, TransactionReportService, TransactionService, UserService
- Enum classes (46): AccessToEnum, CollectTypeEnum, CurrencyPositionEnum, ExternalUserStatusEnum, ExternalUserTypeEnum, HeaderAuthEnum, HttpContextEnum, ImportTypeEnum, KiosPermissionEnum, KioskAppSettingEnum, KioskLanguageStatusEnum, LockerActionForKioskEnum, LockerStatusEnum, LockerTemplateStatusEnum, LockerTypeEnum, LoginCodeStatusEnum, LoginMethodEnum, LoginResultEnum, LoginTypeEnum, MediaTypeEnum, MqttTopicEnum, NotificationDataEnum, NotificationLogStatusEnum, OperationTypeEnum, PackageBaseStatusEnum, PackageStatusEnum, PasswordPolicySettingEnum, PaymentMethodStatusEnum, PaymentStatusEnum, PaymentTypeEnum, PermissionControllerEnum, PermissionFunctionEnum, RegistrationTypeEnum, SendMethodTypeEnum, SettingTypeEnum, SubTransactionStatusEnum, SystemSettingEnum, TemplateWillUseEnum, TermAndConditionStatusEnum, TerminalStatusEnum, TransactionStatusEnum, TypeCacheEnum, UserLoginTypeEnum, UserStatusEnum, UserTypeEnum, WorkflowSettingEnum
