# Roadmap: LockSys Delivery Sequence

Status: Proposed sequencing. Writers drew waves from the BMAD parallelization plan in the frozen source archive through the v2 delivery roadmap in the frozen source archive, and story status from the BMAD sprint status document in the frozen source archive. Readers find full source paths in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Waves state a build order only. Waves commit to no date, claim no implementation, and approve nothing.

## Phases

Source: the BMAD project context document in the frozen source archive.

| Phase | Modules | Intent in source |
|---|---|---|
| Foundation | Tenants, Facilities, Assignment Engine, Access and Credentials | Multi-tenant base, facility hierarchy, locker allocation, and authentication |
| MVP verticals | Parcels, IT Assets, Evidence, Keys | Primary business vertical implementations |
| Enterprise | Rentals, Billing, Maintenance, Notifications | Subscriptions, payments, work orders, and alerts |
| Monetization | Identity and Users, Integrations, Pricing and Plans | RBAC and SSO, API management, and plan definitions |

The SPEC states a 6-month MVP target and a 12-month full-platform target. Writers restate both as targets. No calendar, capacity analysis, or start date exists in the sources, and this roadmap adds none.

## Planned waves

Writers list 26 waves and 91 story rows, each story once. The parallelization plan header states 87 stories and a maximum parallelism of 3, while wave headings in the source sum to 93 in one secondary count. Writers preserve the header claims as claims, state the counted catalog as 91, and log the totals conflict under contradiction C-02 in `10-maintenance/contradiction-log.md`.

| Wave | Focus | Stories in wave | Story IDs |
|---|---|---|---|

| 1 | Foundation | 1 | 1.1 |
| 2 | Tenant Features | 6 | 1.2, 1.3, 1.4, 1.5, 1.6, 1.7 |
| 3 | Identity & Pricing Foundation | 2 | 13.1, 15.1 |
| 4 | Identity & Pricing Chain | 3 | 13.2, 15.2, 15.3 |
| 5 | Identity & Pricing Chain | 3 | 13.3, 15.4, 15.5 |
| 6 | Identity & Facilities | 2 | 13.4, 2.1 |
| 7 | Identity & Facilities | 3 | 13.5, 2.2, 2.3 |
| 8 | Identity & Facilities | 3 | 13.6, 2.4, 2.5 |
| 9 | Assignment Engine | 1 | 3.1 |
| 10 | Assignment & Access | 4 | 3.2, 3.3, 4.1, 4.2 |
| 11 | Assignment & Access | 4 | 3.4, 3.5, 4.3, 4.4 |
| 12 | Assignment & Access | 2 | 3.6, 4.5 |
| 13 | Access | 1 | 4.6 |
| 14 | Access & Module-Specific | 5 | 4.7, 5.1, 6.1, 7.1, 8.1 |
| 15 | Module-Specific | 4 | 5.2, 6.2, 7.2, 8.2 |
| 16 | Module-Specific | 4 | 5.3, 6.3, 7.3, 8.3 |
| 17 | Module-Specific | 4 | 5.4, 6.4, 7.4, 8.4 |
| 18 | Module-Specific | 4 | 5.5, 6.5, 7.5, 8.5 |
| 19 | Module Capstones | 4 | 5.6, 6.6, 7.6, 8.6 |
| 20 | Support Epics | 3 | 9.1, 11.1, 14.1 |
| 21 | Support Chains | 5 | 9.2, 10.1, 11.2, 12.1, 14.2 |
| 22 | Support Chains | 5 | 9.3, 10.2, 11.3, 12.2, 14.3 |
| 23 | Support Chains | 5 | 9.4, 10.3, 11.4, 12.3, 14.4 |
| 24 | Support Chains | 5 | 9.5, 10.4, 11.5, 12.4, 14.5 |
| 25 | Support Capstones | 5 | 9.6, 10.5, 11.6, 12.5, 14.6 |
| 26 | Final Support | 3 | 10.6, 12.6, 15.6 |

## Sequencing rationale

Source: the Notes and dependency lines in the BMAD epics document in the frozen source archive. Epic 1 (Tenants) forms the foundation because all other epics depend on tenant isolation. Epic 2 (Facilities) and Epic 13 (Identity) follow. Epic 3 (Assignment) depends on Epic 2. Epic 4 (Access) depends on Epic 13. Epics 5 to 8 depend on Epic 3 and Epic 4 and can run in parallel after those foundations. Epic 13 and Epic 15 can run in parallel after Epic 1. Epic 12 (Notifications) and Epic 14 (Integrations) act as leaf epics and can run late.

## Current position

- Sprint status marks story 1.1.create-tenant as ready-for-dev and epic 1 as in-progress, with no story in-progress. The story file for 1.1 states ready-for-dev while the epic map lists 1.1 as backlog. Writers log the status conflict under contradiction C-11.
- Every other story carries backlog status. No story carries review or done status.
- Writers count 91 stories as the catalog size from story files and sprint-status records.

## Milestones and exit evidence

A milestone completes only with evidence of the kind named below. A status change alone completes nothing.

| Milestone | Exit evidence required |
|---|---|
| Foundation slice (Tenants with RLS) | Source and migrations in the repository, plus tenant-isolation negative tests with recorded results |
| Access validation | Credential-validation tests with measured p95 results against NFR-003 and NFR-004 in the [SRS](../01-requirements/srs.md) |
| First vertical (Parcels) | Acceptance results for the parcel stories showing each acceptance criterion passes |
| Pre-release | Recorded and approved deployment, security, and compliance applicability decisions |

## Traceability and status note

Writers trace waves to the parallelization plan and sprint status, epics to [epics.md](epics.md), and requirements to the [SRS](../01-requirements/srs.md). Writers mark the roadmap Approved only with a recorded owner approval. Approval record: Unknown in the sources.
