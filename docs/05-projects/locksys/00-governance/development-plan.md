# Development Plan: LockSys Solo Developer With Agent Support

Status: Proposed working method. Writers organize how one human builds LockSys with optional agent help. The plan states no schedule and claims no capacity or velocity. Restatement source: the v2 development plan in the frozen source archive. Readers find the full path in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Related: [documentation-plan.md](documentation-plan.md), the [roadmap](../02-planning/roadmap.md), and the role guides in `docs/01-roles/`.

## Operating model

The human solo developer acts as product owner, architect, and final reviewer. The v2 plan states a working assumption that the human performs the main share of the work (about 65 percent) and agents support the rest. Writers mark that ratio Assumption. The ratio comes from the project owner as a planning input. Writers record actual effort per task before anyone relies on the ratio.

| Work type | Human | Agent support, bounded |
|---|---|---|
| Scope, priority, and trade-offs | Decides | Summarizes options and conflicts |
| Architecture and ADR approval | Decides and records | Drafts, finds contradictions, and checks against sources |
| Implementation of a story | Owns design, integration, and acceptance | Implements bounded subtasks, tests, and boilerplate |
| Verification | Accepts results | Writes tests, runs suites, and reports raw output |
| Documentation | Owns claims and status | Drafts from cited sources and checks links and IDs |
| Compliance, security, and legal | Owns interpretation and seeks qualified review | Collects evidence and lists open questions |

Agents never approve scope, change an ADR, mark a story done, or claim compliance. Writers give each agent one owned file or path set so concurrent changes do not overlap. Writers name one owner role per document and treat agent output as draft input until the owner accepts it.

## Story lifecycle

Statuses follow the BMAD sprint status document in the frozen source archive: backlog, ready-for-dev, in-progress, review, done. Story files lock acceptance criteria, dev notes, and testing guidance. Only the planning workflow changes locked content, through a decision log entry.

1. Select: the developer takes the next unblocked story from the [roadmap](../02-planning/roadmap.md). The sources name story 1.1.create-tenant as the first ready-for-dev story.
2. Read: the developer reads the story file, its FRs in the [SRS](../01-requirements/srs.md), the module file when it exists, and the relevant ADRs.
3. Resolve blockers: the developer settles and logs any open contradiction in `10-maintenance/contradiction-log.md` that affects the story.
4. Build: the developer uses one branch per story as the parallelization plan names, within the owned scope of the story.
5. Verify: the developer runs the story tests and keeps real output.
6. Review: the human reviews the diff against the acceptance criteria. An agent review informs the decision and never replaces it.
7. Update status and traceability only after evidence exists.

## Definition of done for a story

- Every acceptance criterion in the story file passes and a test or reproducible check demonstrates the pass.
- Test runs exist with command, environment, and result recorded.
- Tenant-isolation negative tests exist where the story touches tenant data.
- Writers review migrations, configuration, and security-relevant changes before merge.
- Writers update the test hook result in the [traceability matrix](../01-requirements/traceability-matrix.md) with a pointer to the result.
- Writers refresh the codebase scan when the first source or manifest lands.

## Quality gates

| Gate | Check | Evidence kept |
|---|---|---|
| Before coding | Story status ready-for-dev and blocking decisions logged | Decision log entry |
| Before review | Tests pass locally | Test output |
| Before merge | Human review done and no unrelated changes present | Diff review |
| Before any release claim | Deployment, security, and compliance decisions approved | Recorded approvals |

## Security practice

Writers follow the secure-development references in [references.md](references.md) as checklists. Writers treat secrets, tenant boundaries, authentication, audit logging, and background jobs as review focus areas. Writers use no real customer data in tests.

## Documentation upkeep

Writers update the affected guide and the project [README](../README.md) in the same change as the work. Writers re-run link checks. Writers re-derive computed tables (SRS counts, traceability rows, roadmap waves) from the frozen sources when those sources change under a change request, and never hand-edit a count without recounting.

## Traceability and status note

Writers trace each story to FR IDs in the [SRS](../01-requirements/srs.md), to use cases in [use-cases.md](../01-requirements/use-cases.md), and to test hooks in the [traceability matrix](../01-requirements/traceability-matrix.md). Writers mark the plan Approved only with a recorded owner approval.
