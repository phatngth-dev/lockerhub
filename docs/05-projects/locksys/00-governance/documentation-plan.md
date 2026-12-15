# Documentation Plan: LockSys

This plan governs the LockSys documentation home in `docs/05-projects/locksys/`. Writers organize the home for a solo developer first, with optional agent support and named framework roles in `docs/01-roles/`. Writers restate requirement, story, architecture, and module content into this structure from the frozen source baseline and leave the frozen sources unchanged.

The documentation home does not evidence an implemented platform. The v2 codebase scan in the frozen set reports no application source in that tree. Legacy locker code lineages supply implementation evidence at dated snapshots, and module files cite lineage and date in words claim by claim. Readers find full paths in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Writers refresh the evidence picture when module recon lands.

## Documentation map

The project [README](../README.md) is the entry point. Section guides describe purpose and maturity and link to canonical files.

| Section | Purpose and canonical sources |
|---|---|
| `00-governance` | Charter, development plan, glossary, references, decision log, and this plan |
| `01-requirements` | SRS, PRD, use cases, and traceability matrix restated from the BMAD PRD, v2 FR files, and v2 use-case files |
| `02-planning` | Roadmap, epics, release plan, and risk register |
| `03-architecture` | SAD, ADRs, context and container views, and data model (later task) |
| `04-design` | UX flows, UI screen reference, and design tokens (later task) |
| `05-development` | API contracts, module implementation guides, and coding standards link (later task) |
| `06-verification` | Test strategy, test plans per module group, and entry and exit gates (later task) |
| `07-release` | Release notes (later task) |
| `08-operations` | Runbook, monitoring, and support process (later task) |
| `09-user` | End user guide and tenant admin guide (later task) |
| `10-maintenance` | Maintenance plan, source freeze manifest, contradiction log, and known gaps (frozen Task 1 files plus later additions) |
| `modules/` | One full replacement file per module, 15 files (module task) |

Section guides are navigation aids. Writers omit a section guide where no useful source, cross-reference, or evidence gap exists.

## Source authority and conflict handling

Writers use the source best suited to each claim:

| Claim | Evidence to use |
|---|---|
| Current implemented behavior | Legacy application source, configuration, migrations, and tests at dated snapshots |
| Approval or project decision | A recorded decision plus evidence that the authorized owner approved it |
| Planned behavior | Project context, SPEC and PRD, epics, stories, architecture and design material, and module plans in the frozen source archive |
| Documentation workflow | This plan and the framework guides in `docs/00-framework/` |

A generated plan counts as no owner approval. Where sources disagree, writers retain both statements, mark the item Contradictory, and record the evidence or authorized decision needed to resolve it in `10-maintenance/contradiction-log.md`. Writers never silently prefer a newer, more detailed, or more convenient document.

The sources disagree on story totals. The BMAD PRD claims 95 stories, the epic map delivery tracking states 87, and the file catalogs contain 91 story files, 91 sprint-status records, and 91 use cases. The requirement inventory counts 91 stories by script. Writers preserve every story ID and status and log the totals under contradiction C-02. Writers state 91 as the counted catalog size and preserve the conflicting claims as claims.

Other open conflicts include cloud-only versus self-hosted deployment (C-06), the v1 mobile exclusion versus future-mobile diagrams (C-07), the .NET 8 support horizon (C-13), and unverified scale, performance, compliance, and hardware-support claims behind the NFR tables.

## Evidence vocabulary

Writers use the statuses from `docs/00-framework/evidence-and-traceability.md`:

| Status | Use |
|---|---|
| Implemented | Present in application or infrastructure artifacts at a dated snapshot |
| Verified | Supported by an identifiable source, approved requirement, configuration, or reproducible observation |
| Tested | A real test or verification result exists and a record references it |
| Approved | An authorized stakeholder accepted the decision and the approval record exists |
| Proposed | Recommended or designed but not approved or implemented |
| Assumption | Used provisionally and still requires confirmation |
| Unknown | The available evidence does not establish the fact |
| Contradictory | Relevant sources disagree and the conflict stays unresolved |

Statuses describe distinct evidence dimensions. A plan may count as Verified to exist while the feature it describes stays Proposed. Listing a law or standard establishes no applicability, implementation, certification, or compliance.

## IDs and terminology

- Writers preserve FR, NFR, ADR, epic, story, module, and sprint status identifiers. Writers do not renumber or regenerate BMAD records.
- Writers keep three separate catalogs: business verticals, platform modules, and vertical slices.
- Writers use LockSys for the product name and frozen locker archivev2 only for the frozen v2 documentation home.
- Writers use ready-for-dev only as a planning handoff status. The status means neither implemented, tested, nor released.
- Writers use DOC-GAP numbers only for local documentation gaps. DOC-GAP IDs never replace product requirement, story, or decision IDs.
- Writers define terms once in the [glossary](glossary.md) and reuse the same names in module files.

## Ownership and workflow

The documentation lead retains accountability for scope, product and technical decisions, implementation claims, integration, and final acceptance. Framework role guides in `docs/01-roles/` name one owner role per document type. Agent support stays optional:

1. The human scopes the work and identifies the source area.
2. The human or a bounded discovery assignment gathers read-only evidence.
3. One named owner writes a document. Agents do not edit another owner file.
4. The human integrates terminology, traceability, and cross-links.
5. A reviewer challenges evidence and consistency. The human resolves findings and accepts the result.
6. Without agents, the human performs each step sequentially.

Writers claim an independent review only where a review actually occurred.

## Review and acceptance

Before writers accept a documentation change, writers confirm that:

- each implementation, test, or approval claim carries evidence appropriate to the claim, or carries the label Proposed, Assumption, Unknown, or Contradictory;
- requirement, story, decision, and module IDs retain their meaning;
- section guides link to canonical content and duplicate no requirements;
- conflicts and evidence gaps stay visible with a next action where possible;
- relative links resolve and terminology stays consistent; and
- the worktree contains no unrelated changes.

For standards and compliance, writers assess each framework separately, verify date-sensitive references against authoritative sources before any currentness claim, and keep applicability evidence distinct from compliance evidence.

## Maintenance

Writers review this home when any item changes: project scope, requirements, authorized decisions, or terminology; legacy source, configuration, migrations, tests, or deployment evidence; story IDs, statuses, dependencies, or module plans; a relevant standard edition or applicability record; or a section owner, location, or canonical source. Writers update the affected guide and the project README in the same change. Writers add no section solely to make the tree look complete.

## Current next planning milestone

The sequencing record lists story 1.1.create-tenant as ready-for-dev. Writers treat the status as the next recorded planning handoff. The status evidences no implementation start, no test pass, and no release.

## Traceability and status note

Writers trace this plan to the v2 documentation plan in the frozen source archive and to the framework document control rules in `docs/00-framework/document-control.md`. Writers mark the plan Approved only with a recorded owner approval.
