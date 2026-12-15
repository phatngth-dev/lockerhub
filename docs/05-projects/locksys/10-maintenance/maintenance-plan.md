# LockSys Maintenance Plan

Status: Proposed. Writers state the documentation maintenance cadence, the change-request path, and the source freeze update rule for the LockSys set in `docs/05-projects/locksys/`. Writers keep platform documentation maintenance separate from the product Maintenance module (FR-061 to FR-066 in `../modules/maintenance.md`), which manages locker and asset work orders as a product feature.

Owner role: Delivery Manager (`docs/01-roles/delivery-manager.md`).
Reviewers: Technical Writer, QA Engineer, System Architect, Sponsor and Product Owner roles.

## 1. Purpose and scope

Writers maintain this set so a reader can trust every claim carries a source trace and an evidence status. Writers update a document in the same change that alters the requirement, design, contract, test hook, or procedure behind the document. Writers never edit the frozen source archive. Writers record conflicts in [contradiction-log.md](contradiction-log.md) and gaps in [known-gaps.md](known-gaps.md).

## 2. Review cadence

The sources state no review calendar for this documentation set. Writers state the cadence below as an Assumption for owner approval:

| Cadence | Action | Owner role | Status |
|---|---|---|---|
| Per change | Update every affected document in the same change request that changes a requirement, ADR, contract, hook, runbook step, or guide step | Change owner named in the request | Assumption |
| Per release | Re-verify the [../06-verification/test-plans.md](../06-verification/test-plans.md) result statuses, update [../07-release/release-notes.md](../07-release/release-notes.md), and rerun the brief verification checks for this set | QA Engineer with Delivery Manager | Assumption |
| Monthly | Review [contradiction-log.md](contradiction-log.md) and [known-gaps.md](known-gaps.md) for entries an owner can now close with evidence | Delivery Manager | Assumption |
| Quarterly | Re-check the source freeze manifest hashes for the key specification files and confirm no frozen file changed silently | Technical Writer | Assumption |
| On adoption of a new legacy code snapshot | Add the snapshot through a change request, update [source-freeze-manifest.md](source-freeze-manifest.md), and label every new evidence path with lineage and date | System Architect | Assumption, rule from design spec Section 3 |

Writers record owner approval of this cadence as Unknown. No approver or approval date exists in the sources for this plan.

## 3. Change-request path

Writers route every change to restated content through the change request template at [../../../02-templates/change-request.md](../../../02-templates/change-request.md). Writers follow the template steps:

1. The requester files a change request from the template and states the current behaviour, the requested behaviour, and the reason with an evidence path.
2. The requester lists affected items: SRS identifiers, designs, contracts, data documents, test hooks, guides, runbooks, and module files.
3. The Delivery Manager records the impact assessment across cost, schedule, quality, security, privacy, and operations.
4. The named decision maker records approve, approve with conditions, defer, or reject in the template decision section. No team member implements an approved change until the change owner records the decision.
5. The change owner updates every affected document in the same release, updates the traceability matrix, and records any new conflict in [contradiction-log.md](contradiction-log.md).
6. The QA Engineer verifies the change against its acceptance criteria before closure.

Writers mark a change Proposed until the decision section approves it. Writers mark a change Implemented only with release evidence.

## 4. Source freeze update rule

Writers treat the frozen source archive and the legacy code archives as read-only inputs. Writers record the frozen baseline in [source-freeze-manifest.md](source-freeze-manifest.md) with path, size, modified date, and SHA-256 hashes for the key specification files. Writers follow one update rule:

1. Writers add new source material only through an approved change request filed from [../../../02-templates/change-request.md](../../../02-templates/change-request.md).
2. The approved change updates [source-freeze-manifest.md](source-freeze-manifest.md) in the same change: new path, size, modified date, hash where the manifest requires one, and the reason the material enters the baseline.
3. Writers label every claim drawn from a new legacy code snapshot with the snapshot lineage date beside the path.
4. Writers update [requirement-inventory.md](requirement-inventory.md) when a new snapshot or frozen source file adds or removes a requirement identifier.
5. Writers never rewrite a frozen source file to match a restated document. Writers resolve drift through the change request and the contradiction log.

## 5. Contradiction and gap upkeep

Writers append new rows to [contradiction-log.md](contradiction-log.md) with sequential C identifiers and never renumber a closed row. Writers close a row only when the resolution evidence column names an artifact that makes both positions decidable, and writers record the closing artifact beside the row through a dated amendment note in the same change. Writers review [known-gaps.md](known-gaps.md) at the monthly cadence and remove a gap row only when its closing artifact exists.

## Traceability and status note

Writers trace the freeze rule to design spec Section 3 in `docs/superpowers/specs/2026-12-15-multi-role-documentation-framework-design.md`, the change path to [../../../02-templates/change-request.md](../../../02-templates/change-request.md), and the manifest duty to [source-freeze-manifest.md](source-freeze-manifest.md). Writers mark this plan Proposed.
