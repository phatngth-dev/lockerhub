# Release Plan: LockSys

Status: Proposed. Writers state release scope, gates, and evidence needs from the frozen sources. Writers record no release date because no source states a calendar date with a start point. Restatement sources: the BMAD SPEC, BMAD project context, and BMAD epics documents in the frozen source archive, and the v2 delivery roadmap exit evidence in the frozen source archive. Readers find full source paths in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md).

## 1. Purpose and scope

Writers define what ships in each planned phase, which gates control each release claim, and which decisions stay open. Release dates: Unknown. Version numbering scheme: Unknown. Environment definitions beyond the cloud-only position: Unknown while contradiction C-06 stays open.

## 2. Planned release scope by phase

| Phase | Module scope from sources | Exit evidence required |
|---|---|---|
| Foundation | Tenants, Facilities, Assignment Engine, Access and Credentials (Epics 1 to 4) | Tenant source and migrations with tenant-isolation negative tests; credential validation tests with measured p95 against NFR-003 and NFR-004 |
| MVP verticals | Parcels, IT Assets, Evidence, Keys (Epics 5 to 8) | Acceptance results for each story in the phase, with recorded pass evidence per acceptance criterion |
| Enterprise | Rentals, Billing, Maintenance, Notifications (Epics 9 to 12) | Acceptance results per story; payment processing evidence for the Stripe stories; recorded work order flow evidence |
| Monetization | Identity and Users, Integrations, Pricing and Plans (Epics 13 to 15) | Acceptance results per story; recorded SSO and rate limiting checks where stories claim them |

Writers order the phases by the dependency chain in [roadmap.md](roadmap.md). Writers claim no phase complete from story status alone.

## 3. Entry gates

Writers require each item before a release candidate counts as releasable:

- Recorded deployment decision resolving contradiction C-06 (cloud-only versus self-hosted).
- Recorded runtime decision resolving contradiction C-13 (the .NET 8 support horizon).
- Framework-by-framework compliance applicability assessments for every regime named in Section 7 of the [PRD](../01-requirements/prd.md).
- Story acceptance evidence for every story in the release scope, recorded against test hooks in the [traceability matrix](../01-requirements/traceability-matrix.md).

## 4. Exit gates

Writers require each item before writers describe a release as done:

- Test run records with command, environment, and result for the release scope.
- Measured results, or an explicit Unknown label, for every NFR in scope. Writers never present the source target as a measured result.
- Human review of security-relevant changes, per the development plan gates in [development-plan.md](../00-governance/development-plan.md).
- Release notes drafted from the release template in `docs/02-templates/release-notes.md` (later release task).

## 5. Rollback and recovery

The sources state recovery targets only: disaster recovery under 4 hours RTO (NFR-022) and failover under 5 minutes RPO (NFR-023) in the [SRS](../01-requirements/srs.md). No source states a rollback procedure. Writers mark the rollback plan Unknown and require an operations decision before the first release claim. Writers note the NFR-023 metric wording conflict under contradiction C-04.

## 6. Approvals and communication

Release approver: Unknown in the sources. Writers require a recorded sponsor approval before any release statement. Communication channel and audience: Unknown in the sources. Writers record both decisions in the [decision log](../00-governance/decision-log.md) when owners make them.

## Traceability and status note

Writers trace release scope to epics in [epics.md](epics.md), to requirements in the [SRS](../01-requirements/srs.md), and to milestones in [roadmap.md](roadmap.md). Writers mark the plan Proposed until a recorded approval exists.
