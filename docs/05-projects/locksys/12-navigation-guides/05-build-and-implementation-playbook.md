# Build and Implementation Playbook

Status: Proposed working guide. Evidence status: Verified for the current documentation state and recorded commands; planned product steps remain Proposed. Owner role: Delivery Manager with the System Architect and QA Engineer. Date: 2026-12-15.

## 1. Starting position

The prompt-pack phase sequence 00 to 15 stands complete as documentation. The tracked repository holds zero application code, zero migrations, zero deployment artifacts, zero test execution results, and zero sponsor approvals. Every one of the 90 FRs remains Proposed. Hardware evidence cells are Unknown, and every test hook is Not run.

That means "the new complete locker platform" exists today as a specified target: requirements, modules, architecture, data design, API and device contracts, security controls, test plans, operations, support, user guides, design frames, and phase books. The guides in this folder map that target. Building it requires the story loop and evidence rules below, not another status label on an existing document.

## 2. Delivery sequence from the plans

The [roadmap](../02-planning/roadmap.md) groups the 15 modules into four delivery phases, 26 waves, and 91 stories:

| Roadmap phase | Modules | Intent |
|---|---|---|
| Foundation | Tenants, Facilities, Assignment Engine, Access and Credentials | Multi-tenant base, facility hierarchy, locker allocation, authentication. |
| MVP verticals | Parcels, IT Assets, Evidence, Keys | Primary business vertical implementations. |
| Enterprise | Rentals, Billing, Maintenance, Notifications | Subscriptions, payments, work orders, alerts. |
| Monetization | Identity and Users, Integrations, Pricing and Plans | RBAC and SSO, API management, plan definitions. |

The roadmap states sequencing only. It commits to no date and approves nothing. The [development plan](../00-governance/development-plan.md) sets the solo-developer operating model with bounded agent support: the human owns scope, architecture, integration, review, and final acceptance; agents draft, inspect, test, and summarize within one owned path each.

## 3. Story lifecycle

Follow the seven-step loop in the [development plan](../00-governance/development-plan.md). The status set is `backlog`, `ready-for-dev`, `in-progress`, `review`, `done`.

1. **Select.** Take the next unblocked story from the [roadmap](../02-planning/roadmap.md). Story 1.1 `create-tenant` is the first candidate because its story file states `ready-for-dev`, while the epic map and sprint record list it as backlog and epic 1 as in-progress. Resolve that conflict C-11 in the decision log before treating 1.1 as active.
2. **Read.** Read the local story file under `ideals/ReSys.AnyLock/bmad-output/stories/`, the traced FRs in the [SRS](../01-requirements/srs.md), the owning [module file](../modules/), the relevant ADRs, and the domain, data, interface, security, and test documents for the slice. Use [04-platform-docs-and-phase-navigation.md](04-platform-docs-and-phase-navigation.md) to find those documents.
3. **Resolve blockers.** Settle and log every open contradiction or gap that touches the story in the [contradiction log](../10-maintenance/contradiction-log.md) or [decision log](../00-governance/decision-log.md). Do not silently choose one position.
4. **Build.** Work on one branch per story as the development plan states. Keep the change inside the story's owned scope and follow the merged rules in the module, architecture, data, interface, and security documents.
5. **Verify.** Run the tests or reproducible checks that exercise every acceptance criterion. Keep real command, environment, outcome, date, and artifact path. A proposed test strategy is not a result.
6. **Review.** The human reviews the diff against the locked story acceptance criteria. Agent review informs the decision and never replaces it.
7. **Update evidence.** Update status, traceability, and test hook results only after evidence exists. Record tenant-isolation negative tests where the story touches tenant data and review migrations, configuration, and security changes before merge.

The story file sections Acceptance Criteria, Dev Notes, and Testing are locked. Only the planning workflow changes them, through an explicit update and a decision-log entry. Development fills only the Dev Agent Record.

## 4. Blockers to settle before affected work

These are the load-bearing open decisions. None of them closes because a new document repeats a plan. Each closes through the named record.

| Blocker | Where recorded | Affects | Closing record |
|---|---|---|---|
| Runtime baseline is .NET 8, whose LTS support ended 2026-11-10; .NET 10 LTS is supported to 2028-11-14 | C-13 and gap G-02 | Every new service, build image, and CI job | ADR adopting .NET 10 LTS or a funded support extension, with aligned charter, SRS, and architecture stack statements |
| Deployment mode conflicts between cloud Kubernetes and self-hosted Docker Compose options | C-06 and gap G-05 | Environments, deployment, runbooks, release, cost, compliance | ADR naming the mode, with aligned SAD, release plans, and runbook |
| Mobile scope conflicts between v1 non-goal and iOS or Android push requirement FR-069; the owner direction of 2026-12-15 mandates mobile design documents at Proposed status | C-07 and gap G-06 | Notifications, customer and courier app scope, test matrix | Decision-log scope ruling or scope change with aligned notification module and screen inventory |
| Canonical legacy tree stays undecided among duplicate locker lineages | C-09 and gap G-04 | Any confidence mapping legacy code to new slices | Decision record naming canonical tree and date per codebase with diff summary, reflected in freeze manifest |
| NFR-016 appears twice in the 39-row NFR table; NFR-023 failover metric conflicts; ADR-008 names SQL Server storage inside a PostgreSQL stack | C-04 | NFR acceptance, Hangfire storage | Owner ruling and decision-log update, then SRS and dependent table refresh |
| Payment gateway scope names Stripe only in project docs while module PRD names Stripe and Adyen; webhook ownership spans integrations and notifications | C-22 and C-40 | Billing FR-057 and webhook module ownership | Decision naming launch gateways and webhook responsibility, with FR and test-hook updates |
| Rentals PRD books lockers for customers by period while FR-049 to FR-054 describe tenant subscription plans | C-67 and C-68 | Rentals module design, billing link, acceptance tests | Decision separating or selecting the subscription subject and scope |
| WCAG 2.1 AA and 2.2 AA both appear as contract versions | C-71 | Frontend and design acceptance checks, NFR-024 | Sponsor and QA decision naming the governing version |

Read the full [contradiction log](../10-maintenance/contradiction-log.md) for all 71 entries and [known-gaps.md](../10-maintenance/known-gaps.md) for cross-cutting gaps G-01 to G-06. A story can start only when no blocking decision remains unlogged; a decision can be recorded before a later story.

## 5. Evidence loop for each change

The repository trace chain is:

```text
Legacy code path (lineage and date in words) -> module file -> requirement ID -> story ID -> test hook
```

| Step | What to record | Where |
|---|---|---|
| Requirement link | FR ID, module file, story ID, and test hook `TH-FR-xxx` | [traceability-matrix.md](../01-requirements/traceability-matrix.md) and [requirement-inventory.md](../10-maintenance/requirement-inventory.md) |
| Legacy provenance | Lineage and snapshot date in words when predecessor behavior informs the slice; full path belongs in the manifest | [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md) and module evidence section |
| New implementation fact | Claim status per factual claim, naming files and behavior | Code change and linked module or implementation notes |
| Verification result | Command, environment, outcome, date, and result artifact reference | Test report or evidence link named by the test hook |
| Traceability update | Test hook result and status only after the result exists | Traceability matrix and module test hook section |
| Decision or conflict change | Decision record or both positions with resolution evidence | [decision-log.md](../00-governance/decision-log.md) and [contradiction-log.md](../10-maintenance/contradiction-log.md) |

Keep statuses narrow:

- **Implemented** means code or infrastructure artifacts exist. Presence proves existence, not correct behavior.
- **Verified** means an identifiable source, configuration, approved requirement, or reproducible observation supports the claim.
- **Tested** requires a real result with command, test, report, and outcome.
- **Approved** requires an authorized stakeholder record with approver name and date.
- **Proposed**, **Assumption**, **Unknown**, and **Contradictory** stay in use until evidence changes them.

The [known gaps](../10-maintenance/known-gaps.md) close only when the closing artifact exists and a reviewer records removal through a change request from [docs/02-templates/change-request.md](../../../02-templates/change-request.md).

## 6. Milestones and exit evidence

| Milestone | Exit evidence required |
|---|---|
| Foundation slice with Tenants and RLS | New source and migrations in the repository; tenant-isolation negative tests with recorded results; RLS coverage on tenant paths reviewed |
| Access validation | Credential-validation tests with measured p95 results against NFR-003 and NFR-004 in the [SRS](../01-requirements/srs.md) |
| First vertical with Parcels | Acceptance results for parcel stories showing every acceptance criterion passes |
| Pre-release | Recorded and approved deployment, security, and compliance applicability decisions, plus release gate evidence under [docs/14-quality/](../../../14-quality/) |
| Hardware acceptance | HIL results against HIL-01 to HIL-17 in [docs/09-hardware/hardware-test-and-acceptance-plan.md](../../../09-hardware/hardware-test-and-acceptance-plan.md) and measured evidence replacing Unknown hardware cells |

No milestone closes on a document restatement, plan approval, or status checkbox alone. Keep providing real commands, environment details, dates, and result records.

## 7. Working on a documentation phase

The phase program is complete, but a later change can reopen a phase deliverable. Work one phase per goal and record the accepted handoff.

1. Find the owning phase in [01-repository-map.md](01-repository-map.md) and the phase output folders in [04-platform-docs-and-phase-navigation.md](04-platform-docs-and-phase-navigation.md).
2. Read the [verification gates](../../../04-agents-mcp-skills/verification-gates.md), the relevant role guide in [docs/01-roles/README.md](../../../01-roles/README.md), the document template in [docs/02-templates/](../../../02-templates/), and the prompt phrase in [docs/03-prompts/by-role.md](../../../03-prompts/by-role.md) or [docs/03-prompts/by-document.md](../../../03-prompts/by-document.md).
3. Read the existing owning document and its linked sources before writing. Keep each document standalone: a reader uses it without opening an archive, gets one short provenance pointer to the [source freeze manifest](../10-maintenance/source-freeze-manifest.md), and sees lineage and date in words where a code claim needs support.
4. Write or update only the files assigned to the task. Preserve IDs, counts, and existing evidence statuses. Mark new claims with the narrowest status.
5. Run the affected gate and record the actual command output. If you change Markdown that feeds a Typst book, PDF pack, or design artifact, rebuild that artifact with the repository command.
6. Write or update the handoff under `_handoffs/PHASE-XX-handoff.md` with what completed, what did not, agents actually activated, evidence, decisions, open items, and next instructions. Never invent tool output, agent invocation, test result, or export.

## 8. Commands and checks

| Check | Command |
|---|---|
| Documentation gate | `python3 docs/tools/check_docs.py` |
| PDF pack check | `/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check` |
| Phase 00 Typst book rebuild | `python3 typst/phase00/convert_phase00.py && typst compile typst/phase00/main.typ typst/phase00/Phase00-Repository-Discovery.pdf` |
| Legacy mockup rebuild | `/tmp/opencode/pdfvenv/bin/python docs/mockup/source/build_mockups.py` |
| Surface mockup rebuild | `/tmp/opencode/pdfvenv/bin/python docs/mockup/source/build_surface_mockups.py` |
| Design rebuild | `bash design/source/build.sh` and `python3 design/mockups/gen_annotations.py --check` |

At guide writing on 2026-12-15, `check_docs.py` passes G-FRONTMATTER, G-TRACE, G-ID-COVER, G-PHRASE, G-STANDARDS, G-MOCKUP, and G-PDF, while G-LINK fails on 8 pre-existing links in `docs/_discovery/` that point to the absent untracked prompt pack folder. Report that failure honestly and keep new link failures separate from it. The current gate state does not print `OVERALL: PASS` until those pre-existing links resolve.

The detailed gate table is [docs/04-agents-mcp-skills/verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md). Frontmatter rules and exemptions live in [docs/00-framework/document-control.md](../../../00-framework/document-control.md). Repository editing and commit rules live in root `AGENTS.md`.
