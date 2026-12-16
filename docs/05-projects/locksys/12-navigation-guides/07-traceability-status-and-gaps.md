# Traceability, Status, Gaps, and Navigation Hazards

Status: Proposed working guide. Evidence status: Verified for counts, paths, and observed conflicts on 2026-12-15; product claims remain Proposed or Unknown. Owner role: Business Analyst with the Delivery Manager. Date: 2026-12-15.

## 1. Canonical identifiers and counts

Preserve these identifiers and counts when editing tracked documents. A change to an owning source requires a recounted table, not a hand-edited number.

| Item | Count and range | Owning record |
|---|---|---|
| Functional requirements | 90, FR-001 to FR-090, all Proposed | [srs.md](../01-requirements/srs.md) and [requirement-inventory.md](../10-maintenance/requirement-inventory.md) |
| Nonfunctional requirement rows | 39 rows under 38 unique IDs, NFR-001 to NFR-038, with NFR-016 duplicated | [srs.md](../01-requirements/srs.md) and C-04 in [contradiction-log.md](../10-maintenance/contradiction-log.md) |
| Inventory IDs | 128: 90 FR IDs plus 38 unique NFR IDs | [requirement-inventory.md](../10-maintenance/requirement-inventory.md) |
| Module files | 15, MOD-01 to MOD-15, carrying FR ranges and `TH-FR-xxx` hooks | [modules/](../modules/) and the [LockSys project README module table](../README.md) |
| Use cases | 91, UC-1.1 to UC-15.6 | [use-cases.md](../01-requirements/use-cases.md) |
| Stories and epics | 91 stories in 15 epics, catalogued across 26 roadmap waves | [epics.md](../02-planning/epics.md), [roadmap.md](../02-planning/roadmap.md), [development plan](../00-governance/development-plan.md) |
| Traceability rows | 90 FR rows linking module, story, test hook, and status | [traceability-matrix.md](../01-requirements/traceability-matrix.md) |
| Actors | 12, ACT-01 to ACT-12 | [srs.md](../01-requirements/srs.md) and [e2e discovery](../11-end-to-end-system-design/01-discovery-ba-domain.md) |
| Architecture decisions | ADR-001 to ADR-015 in the project index, plus ADR-016 to ADR-025 under Phase 06 architecture decisions | [ADR index](../03-architecture/adr-index.md) and [docs/05-architecture/architecture-decisions/](../../../05-architecture/architecture-decisions/) |
| Contradictions and cross-cutting gaps | 71 contradictions C-01 to C-71; 6 gaps G-01 to G-06 | [contradiction-log.md](../10-maintenance/contradiction-log.md) and [known-gaps.md](../10-maintenance/known-gaps.md) |
| Prompt library | 68 canonical phrases across 18 roles, with matching document and MCP/skill indexes | [docs/03-prompts/](../../../03-prompts/) |
| Old source audit | 61 groups, 57 nonempty, 308 project files, 53 solutions, 17,273 C# files, 30 test projects, 851 migration scripts | [old-source audit](../../../_audit/intern-code-audit/README.md) |
| Design frames | 36 exported PNG frames and 36-page vector PDF | `design/mockups/` and `design/README.md` |

Two traceability matrices exist. The project matrix at [docs/05-projects/locksys/01-requirements/traceability-matrix.md](../01-requirements/traceability-matrix.md) owns the baseline 90 FR trace checked by G-TRACE. The broader Phase 04 catalogs and matrix under [docs/04-requirements/](../../../04-requirements/) cover stakeholder, system, interface and device, security and privacy, and acceptance criteria around the same FR baseline. Start from the project matrix for an FR, then use the Phase 04 catalogs for surrounding requirement detail.

## 2. Trace chain

```text
Legacy code path (lineage and date in words) -> module file -> requirement ID -> story ID -> test hook
```

| Segment | Rule | Where to look |
|---|---|---|
| Legacy code path | Cite locker lineage and snapshot date in words. Full paths live in the manifest, not in requirement cells or paragraphs. | [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md) |
| Module file | Name the replacement module under `docs/05-projects/locksys/modules/`. | [modules/](../modules/) |
| Requirement ID | Keep the source FR or NFR ID unchanged. | [srs.md](../01-requirements/srs.md) and [requirement-inventory.md](../10-maintenance/requirement-inventory.md) |
| Story ID | Record the story ID, or Unknown with a reason where no story cites the FR. | [traceability-matrix.md](../01-requirements/traceability-matrix.md) and local ideal story files |
| Test hook | Name test, case, or verification command. Record execution only with a real result. | Module test hook sections and [test-plans.md](../06-verification/test-plans.md) |

A trace chain shows linkage, not proof. Module files carry dated legacy labels in words. A story file is a contract; a test plan is a proposal; a test result needs command, environment, outcome, date, and artifact path.

## 3. Evidence vocabulary

Use one status per factual claim in the allowed vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

| Status | Practical test | Current LockSys state |
|---|---|---|
| Implemented | Application or infrastructure artifacts exist. Presence proves existence only; behavior still needs verification. | Zero tracked product implementation evidence. Old archive presence stays predecessor evidence only. |
| Verified | Identifiable source, configuration, approved requirement, or reproducible observation supports the claim. | Tracked repository paths, counts, and documentation records can be Verified. Product behavior claims are not. |
| Tested | Real result record names command, test, report, and outcome. | Zero test execution results. Gap G-01 stays open. |
| Approved | Authorized stakeholder accepted with named approver and date. | Zero sponsor approvals recorded. |
| Proposed | Design or recommendation with no approval or built evidence. Frozen source specs and plans support Proposed. | All 90 FRs, all design frames, all ADRs, and all operating targets remain Proposed. |
| Assumption | Provisional claim pending confirmation. | Used where sources state a working assumption, such as the development effort ratio. |
| Unknown | Evidence does not establish the claim. | Hardware catalog and compatibility cells, measured performance, capacity, cost, and support values. |
| Contradictory | Sources disagree and both positions stay visible. | 71 contradiction entries and several architecture observations. |

Documentation acceptance from Phase 15 covers documents only. It raises no product requirement, hardware claim, control, price, SLA, or test result to Approved or Tested.

## 4. Cross-cutting gaps

| Gap | Summary | Closing artifact |
|---|---|---|
| G-01 | No test execution evidence exists. Every test hook and NFR row is Not run. No test project, configuration, or CI exists in the tracked repository. | Recorded test run series under `docs/05-projects/locksys/06-verification/` with command, environment, outcome, date, artifact path, and measured NFR results or explicit Unknown labels. |
| G-02 | .NET 8 LTS support ended 2026-11-10, already before the 2026-12-15 freeze date. .NET 10 LTS is supported to 2028-11-14. | ADR adopting .NET 10 LTS or a funded support extension, with aligned context, SRS, and SAD stack statements. |
| G-03 | 24 mockup frames exist but no UI reviewer approved them against requirements. | Reviewer sign-off recorded in `design/README.md` or the owning review record after frame checks, with Unknown tokens recorded as Assumption. |
| G-04 | Canonical legacy tree stays undecided because two locker lineages share hundreds of paths with differing files. | Decision record naming canonical tree and date per codebase with diff summary, reflected in the freeze manifest. |
| G-05 | Deployment mode conflicts between cloud Kubernetes and self-hosted Docker Compose options. | ADR naming deployment mode, updating SAD deployment view, both release plans, and runbook. |
| G-06 | Mobile scope conflicts between v1 non-goal and push notification requirement; owner direction mandates mobile design documents at Proposed status. | Decision-log scope ruling or scope change with aligned notifications module and screen inventory. |

Gap rows close only when the closing artifact exists and a reviewer records removal through a change request from [docs/02-templates/change-request.md](../../../02-templates/change-request.md).

## 5. Contradictions builders should read early

Read the [full contradiction log](../10-maintenance/contradiction-log.md) before changing scope or acceptance criteria. High-impact entries for planned build work:

| Entry | Conflict in one line | Read before |
|---|---|---|
| C-09 | Duplicate locker lineages without a declared canonical tree. | Any claim that maps legacy code to a new slice. |
| C-13 | .NET 8 baseline sits past support end; .NET 10 decision needed. | Any service, CI, build, or deployment story. |
| C-06 | Cloud Kubernetes versus self-hosted Docker Compose. | Environments, operations, release, cost, compliance. |
| C-07 | Mobile v1 non-goal versus iOS and Android push requirement. | Notifications and mobile surface scope. |
| C-04 | Duplicate NFR-016 ID and NFR-023 metric mismatch; ADR-008 storage conflict. | NFR acceptance and background job design. |
| C-22 | Stripe-only project docs versus Stripe and Adyen in module PRD; related to webhook ownership C-40. | Billing gateway and webhook design. |
| C-67 and C-68 | Rentals PRD books lockers for customers by period while FR-049 to FR-054 describe tenant subscription plans. | Rentals, billing linkage, and acceptance tests. |
| C-71 | WCAG 2.1 AA and WCAG 2.2 AA both appear as interface contract. | Frontend, design, and accessibility acceptance checks. |
| C-14 and C-18 | Module PRDs list more credential types and assignment modes than the FR rows cover. | Access and assignment scope. |
| C-26 to C-31 | Evidence retention, legal hold, hardware mechanism, export timing, destruction ownership, and export obligations differ across sources. | Evidence module design and compliance review. |

Record a new conflict as Contradictory with both positions and the resolution evidence needed. Never delete the losing position or silently pick the newer-looking statement. Decisions go in the [LockSys decision log](../00-governance/decision-log.md) or framework decision log as the owning record requires.

## 6. Audit navigation

| Record | What it proves | Limit |
|---|---|---|
| [old-source audit index](../../../_audit/intern-code-audit/README.md) | Scope, 61-group inventory, lineage deep dives, requirement comparison matrix, findings F-01 to F-16, contradiction links, recommendations. | Source presence only; zero build, run, test, or runtime verification. |
| [documentation delivery index](../../../_audit/documentation-delivery-index.md) | Delivered artifact families, rebuild commands, recorded hashes. | Hashes describe current files and change after rebuilds. |
| [final acceptance report](../../../_audit/final-acceptance-report.md) | Phase 15 acceptance decision and actual agent activation record. | Documentation acceptance only; zero product code, hardware support, compliance, or measured performance. |
| [traceability report](../../../_audit/traceability-report.md), [contradiction report](../../../_audit/contradiction-report.md), [missing-evidence report](../../../_audit/missing-evidence-report.md) | Audit findings on links, contradictions, evidence gaps. | Audit observations do not resolve product contradictions or close gaps. |
| [documentation review](../../../_audit/documentation-review.md), [standards applicability report](../../../_audit/standards-applicability-report.md), [security and physical access review](../../../_audit/security-and-physical-access-review.md) | Review findings against documentation standards, cited frameworks, and security scope. | No compliance or security certification claim. |

## 7. Current navigation hazards

These mismatches exist in the tracked set at guide writing. Read them before following a path that crosses the affected areas.

| Hazard | Observed state on 2026-12-15 | Safe action |
|---|---|---|
| Design-system assignment mismatch resolved | The 2026-12-15 decision log entry "Material 3 across LockSys interactive surfaces" sets Material 3 on every interactive surface: adaptive on office web and API docs, large-screen on kiosk, phone on operator and recipient, with CLI terminal conventions. `design/README.md`, `design/docs/design-system.md`, `design/docs/m3/`, the end-to-end design set, and the application engineering docs now use that mapping. | Treat any older mixed-dialect statement as superseded. Check the decision log entry and the [Material 3 screen details](../../../../design/docs/m3/README.md) before editing design rules. |
| G-LINK fails on absent prompt pack links | `docs/_discovery/documentation-production-plan.md`, `existing-documentation-audit.md`, and `implementation-evidence.md` contain 8 links into untracked `LockSys-OpenCode-Prompt-Pack-v1.0.0/`, which is absent locally, so `check_docs.py` reports `OVERALL: FAIL G-LINK`. | Report pre-existing link failures separately from new work. Provide the pack or repair those links through an owning change; never claim OVERALL PASS while the gate fails. |
| Old source archive is not the manifest | The archive holds 61 groups while the freeze manifest names four locker lineages. LDAP paths outside the manifest confirm C-36, and the canonical tree stays open at C-09 and G-04. | Use the [old-source audit](../../../_audit/intern-code-audit/README.md) to navigate. Do not treat all groups as LockSys scope or all source presence as product evidence. |
| Phase 05 historical paths moved | The [Phase 05 handoff](../../../../_handoffs/PHASE-05-handoff.md) keeps earlier design paths and carries a superseded pointer; current design output lives in `design/` and `typst/phase05/`. | Follow the superseded pointer, `design/README.md`, and the [end-to-end design index](../11-end-to-end-system-design/README.md). |
| Project operations and user guides coexist with phase 14 outputs | `docs/05-projects/locksys/09-user/` holds earlier guides that the Phase 14 handoff marks as historical records, while current role guides live in [docs/19-user-guides/](../../../19-user-guides/). Project `08-operations/` also predates the phase operations set under [docs/15-platform-operations/](../../../15-platform-operations/). | Use the phase handoff record and delivery index to identify the current set for a task. Link to historical records as history, not as current proof. |
| UI frames are Proposed and unapproved | 24 exports exist, but gap G-03 records no UI reviewer approval and the screen inventory carries Assumptions for unknown tokens. | Treat frames as design drafts; do not present them as approved or verified screenshots. |

## 8. Change and upkeep map

| Change | Owning record | Upkeep |
|---|---|---|
| New capability, scope change, or requirement edit | [Change request template](../../../02-templates/change-request.md), [requirements change log](../../../04-requirements/requirements-change-log.md), and owning SRS or module file | Preserve IDs; keep counts recounted; update traceability and affected phase outputs. |
| Decision that resolves a contradiction or selects an option | [LockSys decision log](../00-governance/decision-log.md) or framework decision log, plus [contradiction log](../10-maintenance/contradiction-log.md) update | Record resolution evidence and resolver; align every affected document in the same change. |
| New source material or changed legacy snapshot | [Source freeze manifest](../10-maintenance/source-freeze-manifest.md) through a change request | Record lineage label, date, hash where applicable, and status. Do not quietly replace a baseline. |
| Gap closure | [Known gaps](../10-maintenance/known-gaps.md) through a change request | Remove the row only after the closing artifact exists and a reviewer records removal. |
| Phase deliverable update | Owning phase folder under `docs/`, `typst/`, `design/`, and [_handoffs/](../../../../_handoffs/PHASE-15-handoff.md) | Rebuild affected PDF, Typst, or mockup artifacts; run gates; record real tool output and handoff. |
| Navigation route or guide update | This guide set | Update the guide in the same change as the moved path or changed count; run `python3 docs/tools/check_docs.py`. |
