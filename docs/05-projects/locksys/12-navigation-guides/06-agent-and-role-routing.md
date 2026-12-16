# Agent and Role Routing

Status: Proposed working guide. Evidence status: Verified for role, prompt, and tool names observed on 2026-12-15; task claims remain Proposed. Owner role: Technical Writer with the Delivery Manager. Date: 2026-12-15.

## 1. Operating boundary

The [development plan](../00-governance/development-plan.md) sets the human and agent split. The human solo developer acts as product owner, architect, and final reviewer and owns the main share of the work; the stated 65 percent ratio stays an Assumption until effort is recorded. Agents support bounded tasks.

| Activity | Human owns | Agent support |
|---|---|---|
| Scope, priority, trade-offs | Decides | Summarizes options and conflicts |
| Architecture and ADR approval | Decides and records | Drafts, checks sources, finds contradictions |
| Story implementation | Designs, integrates, accepts | Implements bounded subtasks, tests, boilerplate |
| Verification | Accepts results | Writes and runs tests, reports raw output |
| Documentation claims and status | Owns | Drafts from cited sources, checks links and IDs |
| Compliance, security, legal interpretation | Owns and seeks qualified review | Collects evidence, lists open questions |

Agents never approve scope, change an ADR, mark a story done, or claim compliance. Give each agent one owned file or path set so concurrent edits do not overlap. Treat agent output as draft input until the owning role accepts it. Record session evidence honestly; never invent an agent invocation, tool output, test run, or export.

## 2. Agent start checklist

1. Read root `AGENTS.md` and [docs/README.md](../../../README.md). Follow the repository writing, evidence, commit, and safety rules.
2. Read [evidence-and-traceability.md](../../../00-framework/evidence-and-traceability.md) and [document-control.md](../../../00-framework/document-control.md). Assign one status to each factual claim and keep statuses separate.
3. Identify the owning role guide in [docs/01-roles/README.md](../../../01-roles/README.md) and the template in [docs/02-templates/](../../../02-templates/).
4. Pick the route: [01-repository-map.md](01-repository-map.md) for layout, [02-ideal-to-platform-crosswalk.md](02-ideal-to-platform-crosswalk.md) for ideal starting points, [03-old-source-to-platform-map.md](03-old-source-to-platform-map.md) for predecessor evidence, [04-platform-docs-and-phase-navigation.md](04-platform-docs-and-phase-navigation.md) for the owning document, and [05-build-and-implementation-playbook.md](05-build-and-implementation-playbook.md) for implementation.
5. Read the canonical prompt phrase in [docs/03-prompts/by-role.md](../../../03-prompts/by-role.md), or find it through [by-document.md](../../../03-prompts/by-document.md) or [by-mcp-skill.md](../../../03-prompts/by-mcp-skill.md). Use an `explore` subagent for recon and a `general` subagent for drafting, review, and revision, as the [prompt README](../../../03-prompts/README.md) states. Keep the canonical count at 68 phrases across 18 roles; indexes link to canonical blocks and never copy block text.
6. Check [known-gaps.md](../10-maintenance/known-gaps.md) and [contradiction-log.md](../10-maintenance/contradiction-log.md) for any open item that changes the task.
7. Use the standards register [docs/00-framework/standards-register.md](../../../00-framework/standards-register.md) for every standards citation. Never state a clause from memory.
8. Verify with the affected gates in [docs/04-agents-mcp-skills/verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md) and report real command output.

## 3. Role routing table

Every role has a guide, a code used in prompt identifiers, and a primary document route. The prompt library holds at least three canonical phrases per role across all 18 roles.

| Role and guide | Code | Primary LockSys route |
|---|---|---|
| [Sponsor / Product Owner](../../../01-roles/sponsor-product-owner.md) | SP | [project charter](../00-governance/project-charter.md), [decision log](../00-governance/decision-log.md), [roadmap](../02-planning/roadmap.md), [known gaps](../10-maintenance/known-gaps.md), [final acceptance](../../../_audit/final-acceptance-report.md). |
| [Product Manager](../../../01-roles/product-manager.md) | PM | [PRD](../01-requirements/prd.md), [product vision](../../../01-product/product-vision.md), [epics](../02-planning/epics.md), [release plan](../02-planning/release-plan.md). |
| [Business Analyst](../../../01-roles/business-analyst.md) | BA | [SRS](../01-requirements/srs.md), [use cases](../01-requirements/use-cases.md), [traceability matrix](../01-requirements/traceability-matrix.md), [requirement inventory](../10-maintenance/requirement-inventory.md), [modules](../modules/), [business rules](../../../02-business-analysis/business-rules-catalog.md). |
| [System Architect](../../../01-roles/system-architect.md) | SA | [SAD](../03-architecture/sad.md), [ADR index](../03-architecture/adr-index.md), [docs/05-architecture/](../../../05-architecture/), [data model](../03-architecture/data-model.md), [end-to-end architecture](../11-end-to-end-system-design/09-e2e-architecture.md). |
| [UX Researcher](../../../01-roles/ux-researcher.md) | UX | [personas and JTBD](../../../01-product/personas-and-jobs-to-be-done.md), [user journeys](../../../02-business-analysis/user-journeys.md), `design/docs/journeys.md`, [e2e discovery](../11-end-to-end-system-design/01-discovery-ba-domain.md). |
| [UI Designer](../../../01-roles/ui-designer.md) | UI | `design/README.md`, `design/docs/design-system.md`, `design/docs/screen-inventory.md`, `design/docs/component-inventory.md`, `design/docs/accessibility-review.md`, [e2e design index](../11-end-to-end-system-design/README.md). |
| [Frontend Engineer](../../../01-roles/frontend-engineer.md) | FE | [office web specification](../../../11-application-engineering/office-web-application-specification.md), [operator application specification](../../../11-application-engineering/operator-application-specification.md), [page API permission matrix](../../../11-application-engineering/page-api-permission-matrix.md), [frontend security and session model](../../../11-application-engineering/frontend-security-and-session-model.md), [offline and error states](../../../11-application-engineering/offline-and-error-state-model.md). |
| [Backend Engineer](../../../01-roles/backend-engineer.md) | BE | Assigned [module file](../modules/), [docs/05-architecture/](../../../05-architecture/), [docs/07-data/](../../../07-data/), [docs/08-interfaces/](../../../08-interfaces/), [API contracts](../05-development/api-contracts.md), [event catalog](../../../08-interfaces/event-contracts/event-catalog.md), [domain state machines](../../../03-domain/state-machines/index.md). |
| [Mobile Engineer](../../../01-roles/mobile-engineer.md) | MO | [client architecture](../../../11-application-engineering/client-architecture.md), [end-user experience specification](../../../11-application-engineering/end-user-experience-specification.md), [mobile customer app design](../11-end-to-end-system-design/04-mobile-customer-app-design.md), [courier app design](../11-end-to-end-system-design/05-mobile-courier-app-design.md), [offline and reconnect behavior](../../../09-hardware/offline-and-reconnect-behavior.md). |
| [Embedded / IoT Engineer](../../../01-roles/embedded-iot-engineer.md) | EM | [docs/09-hardware/](../../../09-hardware/), [device command protocol](../../../09-hardware/device-command-protocol.md), [MQTT contracts](../../../09-hardware/mqtt-topic-and-payload-contracts.md), [physical safety and emergency access](../../../09-hardware/physical-safety-and-emergency-access.md), [HIL testing](../../../14-quality/hardware-integration-and-hil-testing.md). |
| [Data Engineer](../../../01-roles/data-engineer.md) | DE | [docs/07-data/](../../../07-data/), [multi-tenancy and RLS](../../../07-data/multi-tenancy-and-rls.md), [data dictionary](../../../07-data/data-dictionary.md), [retention and legal hold](../../../07-data/retention-deletion-and-legal-hold.md), [telemetry and event storage](../../../07-data/telemetry-and-event-storage.md), [data migration and export](../../../07-data/data-migration-and-export.md). |
| [QA Engineer](../../../01-roles/qa-engineer.md) | QA | [test strategy](../06-verification/test-strategy.md), [test plans](../06-verification/test-plans.md), [docs/14-quality/](../../../14-quality/), [quality gates](../../../14-quality/quality-gates-and-release-criteria.md), [e2e verification design](../11-end-to-end-system-design/11-verification-design.md). |
| [DevOps / SRE](../../../01-roles/devops-sre.md) | DO | [docs/15-platform-operations/](../../../15-platform-operations/), [infrastructure architecture](../../../15-platform-operations/infrastructure-architecture.md), [DevSecOps and CI/CD](../../../15-platform-operations/devsecops-and-ci-cd.md), [observability](../../../15-platform-operations/observability-and-alerting.md), [runbooks index](../../../15-platform-operations/runbooks/index.md), [e2e security design](../11-end-to-end-system-design/10-security-design.md). |
| [Security Engineer](../../../01-roles/security-engineer.md) | SE | [docs/12-security/](../../../12-security/), [threat model](../../../12-security/threat-model.md), [identity and credential security](../../../12-security/identity-access-and-credential-security.md), [device and hardware security](../../../12-security/device-and-hardware-security.md), [incident response](../../../12-security/incident-response-and-security-operations.md), [security design](../11-end-to-end-system-design/10-security-design.md). |
| [Technical Writer](../../../01-roles/technical-writer.md) | TW | [docs framework](../../../README.md), [document control](../../../00-framework/document-control.md), [verification gates](../../../04-agents-mcp-skills/verification-gates.md), phase handoffs under [_handoffs/](../../../../_handoffs/PHASE-15-handoff.md), this guide set. |
| [Delivery Manager](../../../01-roles/delivery-manager.md) | DM | [development plan](../00-governance/development-plan.md), [roadmap](../02-planning/roadmap.md), [risk register](../02-planning/risk-register.md), [known gaps](../10-maintenance/known-gaps.md), [contradiction log](../10-maintenance/contradiction-log.md), [change request template](../../../02-templates/change-request.md). |
| [Support / Operations](../../../01-roles/support-operations.md) | SU | [docs/18-support/](../../../18-support/), [docs/19-user-guides/](../../../19-user-guides/), [runbooks index](../../../15-platform-operations/runbooks/index.md), [release management](../../../20-release-maintenance/release-management.md). |
| [Compliance / Privacy](../../../01-roles/compliance-privacy.md) | CP | [docs/13-privacy-compliance/](../../../13-privacy-compliance/), [privacy assessment](../../../13-privacy-compliance/privacy-data-protection-assessment.md), [data subject rights](../../../13-privacy-compliance/data-subject-rights-and-retention.md), [control and evidence matrix](../../../13-privacy-compliance/control-and-evidence-matrix.md), [known gaps](../10-maintenance/known-gaps.md), [WCAG conflict C-71](../10-maintenance/contradiction-log.md). |

## 4. Specialist agent names and local tool reality

The prompt pack describes specialist roles A0 to A19 and ships in the untracked `LockSys-OpenCode-Prompt-Pack-v1.0.0/` folder when the owner provides it. That folder is absent in the local workspace at guide writing, and no specialist agents are installed at the repository root. Role-assign a `general` subagent for drafting, review, and revision and an `explore` subagent for recon. Record the role assignment and actual session evidence in the handoff. The prompt library in [docs/03-prompts/](../../../03-prompts/) and role guides in [docs/01-roles/](../../../01-roles/) work without the pack.

When the prompt pack is present, treat it as workflow input for task order and handoffs. Never commit the pack unless the owner directs. The phase books under `typst/` and accepted handoffs under `_handoffs/` hold the completed phase record.

## 5. Task recipes

| Task | Route and rule |
|---|---|
| Answer how a capability is specified | Find the owning FR and module in guide 04. Read the SRS, module file, relevant architecture, data, interface, and test plan. Cite the owning path and keep status Proposed unless evidence supports more. |
| Draft or revise a framework or phase document | Use the role guide, template, and canonical prompt phrase. Write standalone prose with active voice, named actor, no filler, no em or en dash characters. Add one provenance pointer to the freeze manifest where provenance is needed. Preserve IDs and counts. Run the affected gates. |
| Work a LockSys project requirement | Read [README.md](../README.md), [traceability matrix](../01-requirements/traceability-matrix.md), and the owning module before editing. If a new capability has no FR, record a change request rather than inventing an ID silently. |
| Implement a story | Follow [05-build-and-implementation-playbook.md](05-build-and-implementation-playbook.md) and the seven-step development plan loop. Record real tests and update traceability only after results exist. |
| Review or audit a change | Compare the diff with the owning specification, template, and acceptance criteria. Separate pre-existing failures from new findings. Preserve both positions in contradiction records. Record evidence status per finding. |
| Research a library or current external fact | Query Context7 or official publisher documentation per repository tool rules, record the retrieval date and source in the standards register or citation set, and mark claims with no retrieved source Unknown. Never invent library output. |
| Run a phase goal | Execute one phase per goal, produce the named deliverables and handoff, run gates, then stop. Do not modify application code, tests, migrations, infrastructure, or deployment config for a documentation phase task; none is tracked today. |
| Prepare a handoff | Write `_handoffs/PHASE-XX-handoff.md` using the existing handoff sections: outcome, environment, agents actually activated, files, evidence, decisions, assumptions, unknowns, contradictions, risks, traceability changes, tools, gate results, open questions, next-phase instructions. |

## 6. Safety, scope, and repository rules

| Rule | Detail |
|---|---|
| Old source archive | Never edit `SSSS/Intern/`. Never read, quote, or link `SSSS/Intern/Leave/`. Do not copy secret values; key names only. |
| Ideal folder | Treat `ideals/ReSys.AnyLock/` as read-only. It has its own `.git`; never stage or commit its files. |
| Git staging | Stage explicit paths. Never use `git add -A` over untracked archives. Keep `SSSS/Intern/`, `ideals/`, `.firecrawl/`, `.superpowers/`, `LockSys-OpenCode-Prompt-Pack-v1.0.0/`, and generated per-folder `README.typ` and `README.pdf` set uncommitted unless the owner directs otherwise. Never push or add a remote. |
| Commit style | Use caveman-style Conventional Commit format: `<type>(<scope>): <imperative summary>`, max 72 characters, no period, no emoji, no AI attribution. Run `check_docs.py` after staging edits and before committing. |
| Links and frontmatter | Use relative links that resolve from the file. YAML frontmatter is required in listed phase roots including `docs/_audit`, `design/docs`, and `_handoffs`; LockSys project folders use body headers. README files are exempt from frontmatter. |
| Prose | Apply stop-slop: active voice with a named actor, no em or en dashes, no filler or meaning-free adverbs, specifics over praise. Preserve requirement cells and historical records unless a ruling supersedes them. |
| Unknown claims | Mark Unknown with the evidence needed. Do not fill a gap with memory, a plan, or a likely value. |
| External tools | Firecrawl runs through the CLI and global skills; Context7 resolves a library ID before queries; OpenPencil CLI works headless on saved `.fig` files. Record actual versions and outputs in handoffs. |

## 7. Verification quick reference

| Gate | Check | Current working note |
|---|---|---|
| G-LINK | All internal Markdown links resolve across `docs/`, `design/`, `_handoffs/` | Run `python3 docs/tools/check_docs.py`. At guide writing, 8 pre-existing links in `docs/_discovery/` fail because the untracked prompt pack folder is absent. Keep new failures separate and do not claim `OVERALL: PASS` while G-LINK fails. |
| G-TRACE | Traceability rows connect module, requirement, story, and test hook | Gate checks all rows in `docs/05-projects/locksys/01-requirements/traceability-matrix.md`. |
| G-ID-COVER | Every inventory requirement ID appears in SRS, module files, or contradiction log | Inventory IDs count 128: 90 FR IDs plus 38 unique NFR IDs. |
| G-PHRASE | Canonical phrase library and indexes agree | 68 canonical phrases across 18 roles; matching index counts; no copied blocks in indexes. |
| G-STANDARDS | Standards register rows carry URL and retrieval date | Update the register when adding a standard citation. Do not state clause content from memory. |
| G-PROSE | Manual stop-slop pass | Run on new or edited prose and record the scope and date. |
| G-MOCKUP and G-PDF | Mockup frames and PDF pack exist and pass checks | See [verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md) and run the PDF builder check. |

The full gate definitions and pass conditions live in [docs/04-agents-mcp-skills/verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md). The checker implementation lives in [docs/tools/check_docs.py](../../../tools/check_docs.py).
