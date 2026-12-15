# Architecture Decision Record (ADR) Template

Governing standard: ISO/IEC/IEEE 42010:2022 Architecture description
Owner role: ../01-roles/system-architect.md
Reviewers: ../01-roles/backend-engineer.md, ../01-roles/frontend-engineer.md, ../01-roles/data-engineer.md, ../01-roles/security-engineer.md, ../01-roles/qa-engineer.md, ../01-roles/sponsor-product-owner.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer creates one file per decision and names the file [adr-number-short-title]. Writer replaces every [bracketed placeholder] before review. Writer never rewrites an accepted ADR to change its meaning. Writer supersedes it with a new ADR instead.

## 1. Title and status

- Writer states the decision title in [decision title].
- Writer sets the status in [Proposed, Accepted, Deprecated, Superseded] and maps the claim to the status vocabulary below in [vocabulary status].
- Writer records the date in [YYYY-MM-DD], the decision owner in [owner role], and the approver in [approver role or name].

## 2. Context and problem

Writer describes the forces at play in [context summary]: requirements in [requirement IDs], constraints in [constraints], and evidence in [evidence paths with dates]. Writer states the question the decision answers in [decision question].

## 3. Decision drivers

| Driver | Requirement or constraint | Weight |
|---|---|---|
| [performance, cost, security, team skill] | [source] | [decisive, important, minor] |

## 4. Options considered

| Option | Summary | Advantages | Disadvantages | Evidence |
|---|---|---|---|---|
| [option name] | [summary] | [advantage text] | [disadvantage text] | [prototype, benchmark, vendor doc path] |

Writer considers at least two real alternatives and states why the team rejects each rejected option.

## 5. Decision

Writer states the decision in active voice: The team adopts [chosen option] for [scope]. Writer names the boundaries of the decision in [in scope] and [out of scope].

## 6. Consequences

- Writer lists positive consequences in [benefit text].
- Writer lists negative consequences and accepted costs in [cost and risk text].
- Writer lists follow-up work in [task, owner role, due date].

## 7. Compliance and verification

Writer states how the team verifies compliance in [review, test, metric check] and links the SAD views in [SAD path], related contracts in [contract paths], and tests in [test paths].

## Quality rules

- Writer records one decision per ADR and keeps the scope narrow.
- Writer dates and signs every status change and preserves the full history in the file.
- Reviewer rejects decisions without considered alternatives or without an owner.
- Writer marks a decision Implemented only after the team builds it and cites evidence.
- Writer links superseded ADRs both ways: old ADR names the new ADR and new ADR names the old ADR.

## Traceability and status note

Writer traces the decision to SRS requirement IDs in [requirement IDs], SAD sections in [SAD sections], and evidence in [evidence paths]. Writer marks unresolved disagreement Contradictory and records the review trigger in [review date or event] here.
