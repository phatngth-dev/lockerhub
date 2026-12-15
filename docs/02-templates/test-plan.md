# Test Plan Template

Governing standard: ISO/IEC/IEEE 29119 series Test documentation
Owner role: ../01-roles/qa-engineer.md
Reviewers: ../01-roles/business-analyst.md, ../01-roles/system-architect.md, ../01-roles/backend-engineer.md, ../01-roles/frontend-engineer.md, ../01-roles/security-engineer.md, ../01-roles/delivery-manager.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer follows the ISO/IEC/IEEE 29119 series structure for test plans without stating unverified section numbers. Writer replaces every [bracketed placeholder] before review and links this plan to [test-strategy path].

## 1. Introduction and scope

- Writer states the system and version under test in [system name and version].
- Writer states the test scope in [scope in] and lists excluded areas in [scope out with reasons].
- Writer names the requesting role in [requester] and the approval owner in [approver].

## 2. References

Writer links the SRS in [SRS path], the test strategy in [test-strategy path], and each data or environment document in [reference paths].

## 3. Test items

| Test item | Build or version | Location | Owner role |
|---|---|---|---|
| [component, service, or device] | [build identifier] | [repository or environment path] | [role] |

## 4. Features to test and features not to test

- Writer lists features to test in [feature list] and ties each feature to requirement IDs in [requirement IDs].
- Writer lists features not to test in [excluded feature list] and states the residual risk for each exclusion.

## 5. Approach

Writer describes test levels in [unit, integration, system, acceptance approach], test types in [functional, security, performance, accessibility approach], and automation rules in [automation scope and tools]. Writer states regression strategy in [regression approach].

## 6. Entry and exit criteria

- Entry: Writer requires [build health, environment readiness, data readiness, entry test pass rate].
- Exit: Writer requires [defect counts by severity, requirement coverage, mandatory test pass rate, sign-off roles].

Writer states every criterion as a checkable condition with a threshold.

## 7. Environment and test data

Writer describes environments in [environment names and URLs], test data in [data sets and refresh method], and device coverage in [hardware and firmware versions].

## 8. Resources and schedule

| Activity | Owner role | Start | Finish | Dependency |
|---|---|---|---|---|
| [activity text] | [role] | [date] | [date] | [dependency] |

## 9. Risks and contingencies

Writer lists risks in [risk, probability, impact, contingency] and links the register in [risk-register path].

## 10. Deliverables and traceability

Writer lists deliverables in [test report, defect reports, sign-off record] and states coverage targets in [requirement coverage target]. Writer links the traceability matrix in [traceability-matrix path].

## Quality rules

- Writer ties every test item to requirement IDs before execution starts.
- Writer defines entry and exit criteria with numbers, not opinions.
- Reviewer rejects plans without environments, data, owners, or dates for each activity.
- Writer updates the plan when scope, build, or schedule changes and records the change date in [change log].
- QA engineer reports coverage and defects from executed tests only and never claims Tested without test evidence.

## Traceability and status note

Writer traces each test item to SRS requirements in [SRS path], stories in [story IDs], and evidence runs in [test run paths]. Writer marks untested scope Unknown and conflicting expectations Contradictory. Writer records plan approval in [approver and date] here.
