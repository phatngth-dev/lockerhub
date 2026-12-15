# LockSys Release Notes

Governing standard: ISO/IEC/IEEE 12207:2017 for the release process and ISO/IEC/IEEE 15289:2019 for documentation practice, following the release notes template in `docs/02-templates/release-notes.md` without stating unverified section numbers.
Owner role: Delivery Manager (`docs/01-roles/delivery-manager.md`).
Reviewers: DevOps and SRE, QA Engineer, Support and Operations, Technical Writer roles.

## 1. Release identification

| Field | Entry |
|---|---|
| Product | LockSys |
| Version | Unknown. No shipped release exists in the sources. |
| Release date | Unknown |
| Previous version | Unknown |
| Release owner | Delivery Manager role. Named person: Unknown |
| Approver | Unknown. No approval record exists in the sources. |

## 2. Summary

Writers record no shipped release. The v2 sources state a planning baseline with no verified application implementation in that set, and legacy code trees hold dated predecessor code. Writers therefore publish this file as a release record shell. Writers add a dated section per shipped release and never backfill a release that did not ship.

## 3. New features

Writers list no feature as shipped. Writers claim no Implemented or Tested status for any feature in this file.

| Feature | User benefit | Linked requirement | Status |
|---|---|---|---|
| None recorded | No release has shipped from this documentation set | Not applicable | Not run |

## 4. Improvements and fixes

Writers record no improvement or fix. Writers require a problem report identifier and executed test evidence before writers list any fix here.

## 5. Breaking changes and upgrade steps

Writers record no breaking change and no upgrade step. Writers state the rollback plan as Unknown, matching [release-plan.md](release-plan.md) and [../02-planning/release-plan.md](../02-planning/release-plan.md). Writers require upgrade and rollback steps in the first real release section before approval.

## 6. Known issues and limitations

Writers carry the release-blocking limitations here until owners close them:

| Known issue | Workaround | Linked record | Status |
|---|---|---|---|
| Deployment mode stays undecided between cloud Kubernetes and self-hosted options | Operators wait for the deployment decision | Contradiction C-06 in [../10-maintenance/contradiction-log.md](../10-maintenance/contradiction-log.md) | Contradictory |
| Runtime baseline targets .NET 8 past its support end date | Owners record a runtime decision before implementation starts | Contradiction C-13 in [../10-maintenance/contradiction-log.md](../10-maintenance/contradiction-log.md) | Contradictory |
| No test execution evidence exists for any hook or NFR row | Teams run hooks and record five-part results in [../06-verification/test-plans.md](../06-verification/test-plans.md) | [../10-maintenance/known-gaps.md](../10-maintenance/known-gaps.md) | Not run |
| Native mobile scope conflicts across sources | Teams treat mobile frames as patterns until owners settle scope | Contradiction C-07 in [../10-maintenance/contradiction-log.md](../10-maintenance/contradiction-log.md) | Contradictory |

Unsupported configurations: Unknown. No source lists a supported configuration matrix for a shipped build.

## 7. Verification record

Writers record no test summary, no approval record, and no deployment record because no release ran. Writers require all three records before writers mark any future release section Approved.

## Traceability and status note

Writers trace future entries to requirement identifiers in [../01-requirements/srs.md](../01-requirements/srs.md), to change requests filed from `docs/02-templates/change-request.md`, and to test evidence in [../06-verification/test-plans.md](../06-verification/test-plans.md). Writers mark this shell Proposed.
