# LockSys Release Plan

Status: Proposed. Writers do not duplicate release scope here. Writers state release scope, phase order, and milestone evidence in [../02-planning/release-plan.md](../02-planning/release-plan.md) and [../02-planning/roadmap.md](../02-planning/roadmap.md). Writers restate only release mechanics and gates in this file.

Owner role: Delivery Manager (`docs/01-roles/delivery-manager.md`).
Reviewers: DevOps and SRE, QA Engineer, Support and Operations, Technical Writer roles.

## 1. Release mechanics

Writers name the mechanics decision makers must still settle before any release claim:

| Mechanic | Position in sources | Status |
|---|---|---|
| Build and image pipeline | BMAD ADR-014 adopts GitHub Actions for CI/CD with Docker image publishing. The v2 ADR index notes that no CI/CD workflows exist for ADR-014. | Proposed |
| Deployment target | BMAD ADR-013 adopts Docker containers on Kubernetes on AWS EKS or GCP GKE. The platform architecture plan also describes self-hosted Docker Compose options. | Contradictory under C-06 in [../10-maintenance/contradiction-log.md](../10-maintenance/contradiction-log.md) |
| Environment names | No source names staging, production, or preview addresses for the new platform. | Unknown |
| Version numbering | No source states a version scheme. | Unknown |
| Release date | No source states a calendar date with a start point. | Unknown |
| Rollback procedure | The planning release plan states recovery targets only (NFR-022 and NFR-023) and marks the rollback plan Unknown. | Unknown |
| Release approver | No source names a release approver. | Unknown |

Writers require an operations decision on rollback before the first release claim. Writers require a recorded sponsor approval before any release statement, per the planning release plan.

## 2. Release gates

Writers apply the entry gates from [../02-planning/release-plan.md](../02-planning/release-plan.md) Section 3:

1. Writers record a deployment decision that resolves contradiction C-06.
2. Writers record a runtime decision that resolves contradiction C-13.
3. Writers complete compliance applicability assessments for every regime the PRD names.
4. Writers hold story acceptance evidence for every story in the release scope, recorded against the hooks in [../06-verification/test-plans.md](../06-verification/test-plans.md).

Writers apply the exit gates from the same planning release plan Section 4 and [../06-verification/test-strategy.md](../06-verification/test-strategy.md) Section 6:

1. Writers hold test run records with command, environment, outcome, date, and artifact for the scope.
2. Writers hold measured NFR results or an explicit Unknown label for every NFR in scope.
3. Writers hold no open Critical or High severity defect under the labels the tenants test strategy states.
4. Writers complete human review of security-relevant changes.
5. Writers publish release notes from [release-notes.md](release-notes.md) in this folder with the release.

## 3. Release communication

Writers draft release notes from the template in `docs/02-templates/release-notes.md` for each shipped release and record the notes in [release-notes.md](release-notes.md). Writers correct errors in published notes through a dated amendment and never through a silent rewrite. Writers state the communication channel and audience as Unknown in the sources. Writers record both decisions in [../00-governance/decision-log.md](../00-governance/decision-log.md) when owners make them.

## Traceability and status note

Writers trace scope to [../02-planning/release-plan.md](../02-planning/release-plan.md), sequence to [../02-planning/roadmap.md](../02-planning/roadmap.md), gates to [../06-verification/test-strategy.md](../06-verification/test-strategy.md), and contradiction identifiers to [../10-maintenance/contradiction-log.md](../10-maintenance/contradiction-log.md). Writers mark this plan Proposed until a recorded approval exists.
