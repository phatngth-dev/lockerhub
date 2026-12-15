# Traceability Matrix Template

Governing standard: ISO/IEC/IEEE 29148:2018 Requirements engineering
Owner role: ../01-roles/business-analyst.md
Reviewers: ../01-roles/qa-engineer.md, ../01-roles/system-architect.md, ../01-roles/product-manager.md, ../01-roles/delivery-manager.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before review. Writer keeps one row per requirement and updates this matrix in the same change that adds or alters a requirement, story, or test.

## 1. Purpose and scope

Writer states the project in [project name], the requirement baseline in [SRS path and version], and the coverage goal in [coverage target]. Writer states the update trigger in [change event list].

## 2. Traceability matrix

Writer records every requirement in this exact column layout:

requirement ID | module | SSSS evidence | ideals source | story | test hook | status

| requirement ID | module | SSSS evidence | ideals source | story | test hook | status |
|---|---|---|---|---|---|---|
| [FR-001] | [module name and module file path] | [SSSS path with snapshot date or none stated] | [ideals path or none stated] | [story ID and story path] | [test ID and test path] | [status] |

Writer fills SSSS evidence with a dated snapshot path for Implemented claims and writes Assumption, Unknown, or the register reason where no evidence exists. Writer fills ideals source with the frozen source path for restated requirements.

## 3. Coverage summary

| Status | Count | Share |
|---|---|---|
| [each status vocabulary value used] | [count] | [percent] |

Writer reports orphan requirements (no story), orphan stories (no requirement), and untested requirements in [orphan lists].

## 4. Rules for status assignment

- Writer marks Implemented only with SSSS code evidence at a dated snapshot.
- Writer marks Proposed for approved plans without built evidence.
- Writer marks Tested only with executed test evidence in [test run path].
- Writer marks Contradictory where sources disagree and links both positions in [contradiction log path].

## Quality rules

- Writer never leaves a cell blank: writer enters a path, an ID, or an explicit Unknown with a reason.
- Writer preserves requirement IDs across baselines and records superseded IDs in [superseded ID note].
- Reviewer spot-checks SSSS paths, ideals paths, story links, and test hooks at each review.
- QA engineer reconciles test hooks against executed runs before release sign-off.
- Writer regenerates counts from the table after every edit and corrects the summary here.

## Traceability and status note

Writer closes the matrix by confirming the chain requirement ID to module to SSSS evidence to ideals source to story to test hook for every row. Writer records the baseline version in [SRS version], the last reconciliation date in [date], and open Contradictory rows in [contradiction log path] here.
