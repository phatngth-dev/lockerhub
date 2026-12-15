# Product Requirements Document (PRD) Template

Governing standard: ISO/IEC/IEEE 29148:2018 Requirements engineering
Owner role: ../01-roles/sponsor-product-owner.md
Reviewers: ../01-roles/product-manager.md, ../01-roles/business-analyst.md, ../01-roles/system-architect.md, ../01-roles/ux-researcher.md, ../01-roles/delivery-manager.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: The sponsor owns this document and approves product value, scope, and success measures. The product manager drafts updates and the business analyst traces every product claim into the SRS. Writer replaces every [bracketed placeholder] before review.

## 1. Purpose and product problem

- Writer states the problem in [problem statement] and names the affected users in [user segments].
- Writer cites evidence for the problem in [research, sales, support, or usage evidence path]. Writer marks unsupported problem claims Assumption.
- Writer states the opportunity in [opportunity summary] and the cost of doing nothing in [cost of inaction].

## 2. Goals and success measures

| Goal | Measure | Target | Review date | Status |
|---|---|---|---|---|
| [goal text] | [metric name] | [numeric target] | [date] | [status] |

Writer defines each measure so a reader can compute it from named data in [data source].

## 3. Users and personas

Writer describes each primary user group in [group name, goals, constraints, access channel] and links research evidence in [ux-research-plan path].

## 4. Scope

- Writer lists in-scope capabilities in [capability list with priority].
- Writer lists out-of-scope items in [excluded capability list] and states the reason for each exclusion.
- Writer names release scope in [release name and date window] and links the release plan in [release plan path].

## 5. Product requirements summary

| PRD ID | Capability | User value | Linked SRS requirement | Priority | Status |
|---|---|---|---|---|---|
| [PRD-001] | [capability text] | [value statement] | [SRS ID] | [must, should, could] | [status] |

Writer keeps implementation choices out of this table and records them in the SRS, SAD, and ADRs.

## 6. Experience and accessibility expectations

Writer states experience goals in [key flows], links mockups in [mockup path], and sets the accessibility target in [WCAG 2.2 target] with the checking method in [audit method].

## 7. Business constraints

Writer states budget limits in [budget], timeline limits in [timeline], pricing assumptions in [pricing assumption], and regulatory constraints in [regulation list]. Writer marks each uncertain constraint Assumption or Unknown.

## 8. Dependencies and risks

Writer lists dependencies in [dependency, owner, needed date] and links risks in [risk-register path].

## 9. Acceptance and release decision

- Sponsor approves scope and success measures in [approval record path].
- Writer states the go or no-go criteria in [entry criteria] and names the decision owner in [sponsor name].

## Quality rules

- Writer states user outcomes and value, not internal implementation steps.
- Writer gives every goal a measurable target and a review date.
- Writer keeps scope exclusions explicit so teams stop scope creep at review.
- Reviewer rejects features without an owner, a priority, and a linked SRS requirement.
- Writer updates this PRD through a change request after sponsor approval.

## Traceability and status note

Writer traces each PRD capability to a stakeholder need or research finding, to SRS requirements in [SRS path], and to stories in [story index path]. Writer marks claims Implemented only with legacy code or release evidence and marks conflicts Contradictory. Writer cites lineage and date in words; the source freeze manifest holds full paths. Writer records the sponsor approval date and version in [version] here.
