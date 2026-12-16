# LockSys Project Documentation

This folder holds the full replacement documentation set for LockSys, the multi-tenant smart locker platform. Writers restated the set from the frozen source baseline and record legacy locker code as implementation evidence. Readers start here and follow the reading order in the next section. Readers never need to open the frozen source archive to get the substance of a requirement, and readers can still trace every requirement to its origin label in words. Readers find full source paths in the [source freeze manifest](10-maintenance/source-freeze-manifest.md).

## Navigation guides

Readers who move between the ideal sources, the old source archive, and the tracked LockSys platform start with the [navigation guide index](12-navigation-guides/README.md). The guides map the repository layout, ideal-to-module crosswalk, old-source audit, phase docs and Typst books, build sequence, agent routing, traceability, open gaps, and current navigation hazards. The project folder also holds [13-delivery/](13-delivery/README.md) for delivery and commercial readiness and [14-legacy-assessment/](14-legacy-assessment/README.md) for old-source legacy assessment, including its [legacy delivery subfolder](14-legacy-assessment/13-delivery/README.md). The [Phase 99 book](../../typst/phase99/Phase99-Legacy-Assessment-and-Audit-Guide.pdf) compiles the legacy assessment context and old-source audit.

## Reading order

1. [Project charter](00-governance/project-charter.md) states purpose, scope, constraints, and success measures.
2. [Glossary](00-governance/glossary.md) defines the shared terms and identifier scheme.
3. [SRS](01-requirements/srs.md) states every functional and non-functional requirement with its frozen source label in words.
4. [PRD](01-requirements/prd.md) states the product problem, personas, goals, and scope.
5. [Use cases](01-requirements/use-cases.md) indexes the 91 use cases with titles, actors, and linked requirements.
6. [Traceability matrix](01-requirements/traceability-matrix.md) links each requirement to its module file, story, and test hook.
7. [Roadmap](02-planning/roadmap.md), [epics](02-planning/epics.md), and [release-plan.md](02-planning/release-plan.md) state the delivery sequence. [Risk register](02-planning/risk-register.md) states open risks.
8. Module files under `modules/` carry full per-module content and dated legacy code labels in words. All 15 module files landed in the module phase. This README states the module status plainly.

## Module status

Every module claim stays Proposed until legacy code evidence or an approved decision raises it. The SRS restates the requirements for each module.

| Module file | Module | FR range | Status |
|---|---|---|---|

| `modules/tenants.md` | Multi-Tenant Provisioning & Management | FR-001 to FR-007 | Restated in module file, Proposed |
| `modules/facilities.md` | Facility Management | FR-008 to FR-011 | Restated in module file, Proposed |
| `modules/assignment-engine.md` | Assignment Engine | FR-012 to FR-017 | Restated in module file, Proposed |
| `modules/access-credentials.md` | Access & Credentials | FR-018 to FR-024 | Restated in module file, Proposed |
| `modules/parcels.md` | Parcel Delivery & Pickup | FR-025 to FR-030 | Restated in module file, Proposed |
| `modules/it-assets.md` | IT Asset Management | FR-031 to FR-036 | Restated in module file, Proposed |
| `modules/evidence.md` | Evidence Management | FR-037 to FR-042 | Restated in module file, Proposed |
| `modules/keys.md` | Key Management | FR-043 to FR-048 | Restated in module file, Proposed |
| `modules/rentals.md` | Rentals & Subscriptions | FR-049 to FR-054 | Restated in module file, Proposed |
| `modules/billing.md` | Billing & Payments | FR-055 to FR-060 | Restated in module file, Proposed |
| `modules/maintenance.md` | Maintenance Management | FR-061 to FR-066 | Restated in module file, Proposed |
| `modules/notifications.md` | Notification Engine | FR-067 to FR-072 | Restated in module file, Proposed |
| `modules/identity-users.md` | Identity & Users | FR-073 to FR-078 | Restated in module file, Proposed |
| `modules/integrations.md` | Integrations Hub | FR-079 to FR-084 | Restated in module file, Proposed |
| `modules/pricing-plans.md` | Pricing & Plans | FR-085 to FR-090 | Restated in module file, Proposed |

## Evidence vocabulary

Writers use one status per claim:

| Status | Meaning |
|---|---|
| Implemented | Legacy source code at a dated snapshot evidences the claim |
| Verified | An identifiable source, configuration, or reproducible observation supports the claim |
| Tested | A real test result exists and a record references it |
| Approved | An authorized stakeholder accepted the claim and the record exists |
| Proposed | A plan states the claim without approval or built evidence |
| Assumption | Writers use the claim provisionally pending confirmation |
| Unknown | The evidence does not establish the claim |
| Contradictory | Sources disagree and writers preserve both positions |

## Sources and freeze rule

Legacy code counts as evidence. Each dated snapshot supports Implemented at its own date, and module files record the lineage and date beside every evidence path. The frozen source archive counts as the frozen source baseline. Writers restate from the frozen copies, preserve every source ID, and route changes through change requests and the contradiction log in `10-maintenance/`. Writers never edit the frozen source files and never edit the frozen Task 1 files in `10-maintenance/` as part of restatement.

## Traceability and status note

Writers trace each requirement from its frozen source label in the SRS to its module file, its story ID, and its test hook in the [traceability matrix](01-requirements/traceability-matrix.md). Module files add legacy code labels in words. Writers mark unsupported claims Assumption or Unknown and conflicts Contradictory.
