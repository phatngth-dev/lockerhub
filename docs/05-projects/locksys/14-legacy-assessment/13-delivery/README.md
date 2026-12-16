# 13 Delivery Inside 14 Legacy Assessment

Status: Proposed domain subfolder index. Evidence status: Verified for audit observations recorded on 2026-12-15; old-source presence never raises a LockSys delivery status. Owner role: Repository Evidence Analyst with the Delivery Manager. Date: 2026-12-15.

## 1. Purpose

This subfolder sits inside `14-legacy-assessment/` as the legacy delivery view. It records what the old source archive shows about build, CI, packaging, and deployment practice so a reader does not mistake predecessor snapshots for delivered LockSys operations. Current LockSys delivery planning and commercial records live in the sibling project folder [13-delivery/README.md](../../13-delivery/README.md).

## 2. Legacy delivery evidence

| Question | Audit observation | Navigation consequence |
|---|---|---|
| Does the old archive hold CI or automated build evidence? | Finding F-08 records that CI configuration is absent. | Treat old source as source text only; run no build or pipeline credit from it. |
| Are deliverable packages or deployment artifacts present? | The tracked repository and audit records hold no runtime result, deployment artifact, or release evidence for LockSys. Snapshots contain application source and project files, and the audit ran no build, test, migration, broker, or endpoint call. | Do not claim a release, deployment, or operational capability from archive presence. |
| Which runtime baselines do legacy solutions target? | Finding F-13 records targets spanning net8.0, net6.0, netcoreapp3.1, netstandard, .NET Framework v4.7.2, and net9.0 labs. | Settle C-13 and gap G-02 before new delivery infrastructure selects a runtime. |
| Do legacy tests prove delivery quality? | Finding F-04 and F-07 record 30 test projects with zero execution evidence. | Gap G-01 stays open; a test project is not a test result. |
| Does legacy code include secrets or environment configuration? | Finding F-16 records that secret values and HR data were excluded; only key names remain. | Keep variable and key names only. Never copy secret values. |
| Is the legacy tree canonical? | C-09 and gap G-04 record duplicate locker snapshots with no canonical tree decision. | Do not cite a legacy snapshot as the one delivery baseline until a decision record settles it. |

The full evidence sits in the [old-source audit README](../../../../_audit/intern-code-audit/README.md), [13-findings-contradictions-and-recommendations.md](../../../../_audit/intern-code-audit/13-findings-contradictions-and-recommendations.md), [01-scope-and-method.md](../../../../_audit/intern-code-audit/01-scope-and-method.md), and the [source freeze manifest](../../10-maintenance/source-freeze-manifest.md).

## 3. LockSys delivery rules that still apply

1. The [LockSys roadmap](../../02-planning/roadmap.md) commits to sequencing only and approves no date or scope.
2. Release gates live in [quality-gates-and-release-criteria.md](../../../../14-quality/quality-gates-and-release-criteria.md). A release claim needs real evidence under the repository evidence vocabulary.
3. Runtime selection stays open at C-13 and gap G-02. Deployment mode stays open at C-06 and gap G-05. Do not bake either unresolved choice into release records as settled.
4. Current role user guides live under [docs/19-user-guides/](../../../../19-user-guides/); the project [09-user/](../../09-user/) guides are historical records.
5. Phase 15 accepted the documentation set only. The tracked repository holds zero product code, zero test execution results, zero hardware validation, and zero sponsor approvals.

## 4. Related routes

- Parent legacy assessment: [14-legacy-assessment/README.md](../README.md).
- Sibling delivery domain: [13-delivery/README.md](../../13-delivery/README.md).
- Old-source navigation guide: [03-old-source-to-platform-map.md](../../12-navigation-guides/03-old-source-to-platform-map.md).
- Traceability, status, and gaps: [07-traceability-status-and-gaps.md](../../12-navigation-guides/07-traceability-status-and-gaps.md).
- Legacy audit and guide book: [Phase99-Legacy-Assessment-and-Audit-Guide.pdf](../../../../../typst/phase99/Phase99-Legacy-Assessment-and-Audit-Guide.pdf).
