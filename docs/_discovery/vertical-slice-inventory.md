---
id: DISC-SLICE
title: LockSys Vertical Slice Inventory
status: draft
owner: A6-domain-module-architect
reviewers:
  - A5-enterprise-system-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "1204dff61e24c121c58a6cc7d8806a7cbd0a57be"
  constitution: "ideals/ReSys.AnyLock/bmad-output/project-context.md"
  decision_log: "ideals/ReSys.AnyLock/bmad-output/decision-log.md"
evidence_status: unknown
standards: []
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Vertical Slice Inventory (DISC-SLICE)

Writers inventory vertical slices for Phase 00. Writers find no slice catalog in the tracked repository and no application code in the tracked repository. Writers therefore record the slice count as Unknown and record the 544 or more claim as Contradictory and Unverified. Writers give reviewers the searches, the claim sources, and a countable story proxy so a later phase can build a real catalog. Writers do not repeat 544 or more as a fact anywhere in this file except as a quoted claim under reconciliation.

## Definition: vertical slice

Writers define a vertical slice as one capability slice inside one module. The pack and the sources converge on three elements:

1. [PROJECT_CONTEXT.md Section 3](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/context/PROJECT_CONTEXT.md) places vertical slices inside modules and warns that the 15 module catalog "is not a vertical-slice count". Section 10 of the same file places the vertical slice between the domain or module level and the requirement level in the traceability chain.
2. The glossary in [ideals project-context.md](../../ideals/ReSys.AnyLock/bmad-output/project-context.md) defines vertical slice as an end-to-end feature slice spanning the API, business logic, data access, and UI layers.
3. Section 1 of [ideals arch.md](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) states that each feature forms a self-contained slice with its own command or query handler, validation, and response, with no shared service layer. ADR-003 in [adr-index.md](../05-projects/locksys/03-architecture/adr-index.md) adopts CQRS with vertical slices as a Proposed decision.

Writers therefore count a slice only when a catalog entry names one handler-level capability inside one module, with its own request contract and acceptance criteria. Writers treat a module, a business vertical, an epic, a story, a requirement, an endpoint, and a use case as different counting units. [module-inventory.md](module-inventory.md) defines the three catalogs side by side.

## Searchable evidence: searches writers ran

Writers run the following searches at baseline commit `1204dff61e24c121c58a6cc7d8806a7cbd0a57be` and record the outcome of each search. Writers run the searches against the tracked tree unless a search names the ideals tree.

| # | Search | Outcome |
|---|---|---|
| 1 | `git ls-files '*.cs'` | Zero tracked C# files. Writers find no application code and therefore no code-level slices in the tracked repository. |
| 2 | `git ls-files` piped to a case-insensitive match on `slice` | No matches. No tracked file names a slice catalog. |
| 3 | Filename search for `*slice*` across the working tree, excluding `ideals/`, `SSSS/`, and `.git/` | No files. Writers find no slice inventory file outside the frozen ideals sources. |
| 4 | Content search for the identifier prefix `VS-` in `docs/05-projects/locksys/modules/` and in [sad.md](../05-projects/locksys/03-architecture/sad.md) | No matches. No source assigns VS identifiers to slices. |
| 5 | Content search for `544` across the ideals constitution, the ideals decision log, the platform plan, and the tracked decision log at [decision-log.md](../05-projects/locksys/00-governance/decision-log.md) | Writers find claim statements only. Section "Reconciling the 544 or more claim" lists every hit with its path. No hit lists slice entries. |
| 6 | Story filename extraction in `ideals/ReSys.AnyLock/bmad-output/stories/` | Writers count 91 story files. Section "Story-based proxy count" breaks the count down by epic. |

Writers conclude from searches 1 to 4 that slice evidence in the tracked repository stays at the level of stated counts and labels. No tracker entry, handler, endpoint list, or test file enumerates individual slices.

## Per-module slice labels in the sources

Two ideals sources attach a slice number to each module. [sad.md Section 5](../05-projects/locksys/03-architecture/sad.md) reproduces the labels from the module diagram in Section 2 of [ideals arch.md](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md). Writers copy the labels into the table and check the arithmetic. Writers treat labels as claims, not as catalog entries, because no source lists the slices behind any label.

| Module (see [module-inventory.md](module-inventory.md)) | Label in arch.md Section 2 and SAD Section 5 |
|---|---|
| MOD-01 Tenants | 22 |
| MOD-02 Facilities | 52 |
| MOD-03 Assignment Engine | 22 |
| MOD-04 Access Credentials | 34 |
| MOD-05 Parcels | 46 |
| MOD-06 IT Assets | 44 |
| MOD-07 Evidence | 30 |
| MOD-08 Keys | 22 |
| MOD-09 Rentals | 36 |
| MOD-10 Billing | 38 |
| MOD-11 Maintenance | 28 |
| MOD-12 Notifications | 26 |
| MOD-13 Identity and Users | 36 |
| MOD-14 Integrations | 26 |
| MOD-15 Pricing Plans | 20 |
| **Sum of the 15 labels** | **482** |

Writers sum the labels and obtain 482. The sum contradicts the 544 or more figure in the same sources. Appendix A of [ideals epic.md](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md) repeats the same 15 labels row by row and then prints a total row of about 544. The printed total exceeds the sum of its own rows by 62. Writers record the gap as part of the contradiction. Writers assign no slice to fill the gap.

## Reconciling the 544 or more claim

Writers find the claim in the following sources. Writers quote each location so reviewers can open the exact line.

| Source path | Claim statement |
|---|---|
| [ideals project-context.md Scope](../../ideals/ReSys.AnyLock/bmad-output/project-context.md) | The Scope heading reads "15 Modules (544+ vertical slices)". |
| [ideals decision-log.md](../../ideals/ReSys.AnyLock/bmad-output/decision-log.md) | The rationale cites "544+ vertical slices across 15 modules" as a planning driver. |
| [ideals brainstorming-report.md](../../ideals/ReSys.AnyLock/bmad-output/brainstorming-report.md) | A bullet restates "15 modules, 544+ vertical slices". |
| [ideals specv2.md](../../ideals/ReSys.AnyLock/specv2.md) | Section 1 lists 544+ vertical slices and instructs verifiers to confirm the count from actual stories, endpoints, or use cases and to refuse the number without a catalog. A later table repeats the instruction to create a reproducible slice inventory. |
| [ideals arch.md](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md) | Section 5 names a "544-slice architecture" and the Section 6 estimate table states scope as 15 modules, 544 vertical slices, and 14 or more business verticals. |
| [ideals epic.md Appendix A](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md) | The module summary prints per-module labels that sum to 482 and a total row of about 544. |
| [tracked decision-log.md](../05-projects/locksys/00-governance/decision-log.md) | The tracked log restates the 544 or more figure and logs the topic under contradiction C-10 because no catalog supports the count. |

Writers reconcile the claim under entry C-10 in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md). C-10 records the constitution figure against catalogs that count 90 functional requirements, 91 stories, and 91 use cases, with no 544-entry slice catalog in any source. The [project charter](../05-projects/locksys/00-governance/project-charter.md) states the same position: writers plan 15 modules, writers count no slice catalog, and writers keep verticals, modules, and slices as three separate catalogs.

Writers assign two statuses:

- **Slice count: Unknown.** No catalog enumerates slices, so no count survives verification. The 482 sum in the label table counts labels, not catalog entries, and still contradicts the printed total.
- **544 or more claim: Contradictory and Unverified.** The claim contradicts the sum of its own per-module labels (482 against about 544) and lacks any enumerating catalog. Writers record 544 or more as a target and claim only.

## Story-based proxy count

Writers offer the story count as a proxy for documented planning units, not as a slice count. Writers extract story identifiers from the 91 filenames in `ideals/ReSys.AnyLock/bmad-output/stories/` and confirm each identifier in exactly one epic row of Section 3 in [12-ideals-anchor-map.md](../05-projects/locksys/11-end-to-end-system-design/12-ideals-anchor-map.md). Writers count stories per epic as follows.

| Epic | Module | Story identifiers | Count |
|---|---|---|---|
| Epic 1: Tenant Management and Onboarding | MOD-01 Tenants | 1.1 to 1.7 | 7 |
| Epic 2: Facility and Locker Management | MOD-02 Facilities | 2.1 to 2.5 | 5 |
| Epic 3: Locker Assignment Engine | MOD-03 Assignment Engine | 3.1 to 3.6 | 6 |
| Epic 4: Access Control and Authentication | MOD-04 Access Credentials | 4.1 to 4.7 | 7 |
| Epic 5: Parcel Delivery and Pickup | MOD-05 Parcels | 5.1 to 5.6 | 6 |
| Epic 6: IT Asset Management | MOD-06 IT Assets | 6.1 to 6.6 | 6 |
| Epic 7: Evidence Management | MOD-07 Evidence | 7.1 to 7.6 | 6 |
| Epic 8: Key Management | MOD-08 Keys | 8.1 to 8.6 | 6 |
| Epic 9: Rentals and Subscriptions | MOD-09 Rentals | 9.1 to 9.6 | 6 |
| Epic 10: Billing and Payments | MOD-10 Billing | 10.1 to 10.6 | 6 |
| Epic 11: Maintenance and Work Orders | MOD-11 Maintenance | 11.1 to 11.6 | 6 |
| Epic 12: Notifications and Messaging | MOD-12 Notifications | 12.1 to 12.6 | 6 |
| Epic 13: Identity and Access Management | MOD-13 Identity and Users | 13.1 to 13.6 | 6 |
| Epic 14: Integrations and Webhooks | MOD-14 Integrations | 14.1 to 14.6 | 6 |
| Epic 15: Pricing and Plans | MOD-15 Pricing Plans | 15.1 to 15.6 | 6 |
| **Total** | 15 epics | 91 story identifiers | **91** |

Writers stress the limit of the proxy. A story can require several slices, and one slice can serve several stories. The count 91 therefore measures documented story files across 15 epics. The count proves nothing about slice total, slice implementation, or slice verification. Contradiction C-02 in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md) further records rival story totals (87, 90, 93, and 95) in other sources, so writers treat even the story total as a filename count pending the authoritative recount that C-02 requires.

## Recommendation for Phase 03 and Phase 04

Writers recommend that Phase 03 and Phase 04 build the slice catalog before any writer states a slice count. The catalog work holds five steps:

1. Writers define the counting unit in one sentence: one handler-level capability inside one module, with its own request contract and acceptance criteria.
2. Writers assign stable VS identifiers per module, for example VS-MOD05-001, and keep the identifiers fixed across later restatements.
3. Writers trace each VS entry to its module (MOD identifier), its requirement identifiers, its story identifiers, its interface contract, and its planned test hook.
4. Writers recount the catalog by script from the catalog file itself and record the script output and the catalog path beside any total.
5. Writers keep 544 or more in the claim column only, marked as a source target, until step 4 produces a reproducible total.

Writers assign the catalog to the domain modeling and requirements phases because those phases own module boundaries and requirement traces. Writers start no Phase 01 work in this inventory.

## Traceability and status note

Writers trace the definition to [PROJECT_CONTEXT.md Sections 3 and 10](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/context/PROJECT_CONTEXT.md), to the glossary in [ideals project-context.md](../../ideals/ReSys.AnyLock/bmad-output/project-context.md), to Section 1 of [ideals arch.md](../../ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md), and to ADR-003 in [adr-index.md](../05-projects/locksys/03-architecture/adr-index.md). Writers trace the claim to the seven sources in the reconciliation table, to C-10 and C-02 in [contradiction-log.md](../05-projects/locksys/10-maintenance/contradiction-log.md), and to the Scope section of the [project charter](../05-projects/locksys/00-governance/project-charter.md). Writers trace the proxy count to the story filenames and to Section 3 of [12-ideals-anchor-map.md](../05-projects/locksys/11-end-to-end-system-design/12-ideals-anchor-map.md). Writers apply the evidence vocabulary in [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md). Writers mark the slice count Unknown, the 544 or more claim Contradictory and Unverified, and the story proxy count as a filename count only. Approval record: none.
