# Software Requirements Specification (SRS) Template

Governing standard: ISO/IEC/IEEE 29148:2018 Requirements engineering
Owner role: ../01-roles/business-analyst.md
Reviewers: ../01-roles/product-manager.md, ../01-roles/system-architect.md, ../01-roles/qa-engineer.md, ../01-roles/sponsor-product-owner.md, ../01-roles/compliance-privacy.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before review. Writer keeps requirement IDs stable after approval and routes every later change through [change-request path].

## 1. Purpose and scope

- Writer states the project name in [project name], the system name in [system name], and the release or version in [version].
- Writer names the readers in [reader roles] and states what decision each reader makes from this document.
- Writer draws the system boundary in [scope in] and [scope out] and names the external systems in [external systems].

## 2. References and sources

- Writer links the standards register entry in [../00-framework/standards-register.md entry] and cites the governing standard above.
- Writer lists each source document in [source path], each source code tree in [legacy code label with lineage and snapshot date in words], and each frozen source in [frozen source label in words]. Writer cites lineage and date in words and keeps full paths in the source freeze manifest.
- Writer records the source freeze manifest path in [manifest path] for every restated requirement.

## 3. Stakeholders, actors, and user classes

| Actor | Goal | Frequency | Decision right |
|---|---|---|---|
| [actor role] | [actor goal] | [daily, occasional, rare] | [approves, operates, uses, audits] |

Writer defines each actor once and reuses the same name in every requirement and story.

## 4. Overall description

- Writer describes the product context in [context summary] and links the context view in [SAD path].
- Writer lists operating constraints in [hosting, device, network, regulatory constraints].
- Writer lists assumptions in [assumption text] and marks each assumption Unknown until evidence supports it.

## 5. Functional requirements

Writer writes one capability per requirement. Writer uses active voice and names the actor, the action, and the observable result.

| Requirement ID | Requirement statement | Source trace | Priority | Verification | Status |
|---|---|---|---|---|---|
| [FR-001] | [actor] shall [observable action and result] | [frozen source label or legacy code label with lineage and date in words] | [must, should, could] | [test, inspection, demonstration, analysis] | [status] |

- Writer explains business rules under each requirement in [business rule text].
- Writer states preconditions in [precondition] and postconditions in [postcondition].

## 6. Non-functional requirements

Writer groups quality requirements by characteristic and gives a measurable threshold for each claim.

| Requirement ID | Characteristic | Requirement with measurable threshold | Measurement method | Status |
|---|---|---|---|---|
| [NFR-001] | [performance, security, usability, reliability, maintainability, portability] | [threshold value and unit] | [measurement method] | [status] |

- Writer states accessibility requirements against WCAG 2.2 in [accessibility target] and names the checking method in [checker or audit method].
- Writer states data protection requirements in [personal data categories, retention period, residency rule].

## 7. Interfaces

- Writer describes user interfaces in [screens, kiosk surfaces, mobile surfaces] and links mockups in [mockup path].
- Writer describes hardware interfaces in [device, protocol, connector].
- Writer describes software and communication interfaces in [system, protocol, data format] and links contracts in [api-contract path].

## 8. Data summary

Writer summarises data entities in [entity list], links the full model in [data-model path], and states retention rules in [retention rule].

## 9. Acceptance criteria

Writer writes acceptance criteria for each requirement in [criterion text] and links each criterion to a test hook in [test hook path].

## 10. Traceability

Writer links each requirement ID to its module in [module file], its story ID in [story ID], its legacy code evidence in [evidence label in words], its frozen source in [source label in words], and its test hook in [test path]. Writer maintains the matrix in [traceability-matrix path].

## 11. Open issues and contradictions

Writer logs unresolved points in [contradiction log path], preserves both positions for Contradictory items, and names an owner and a due date for each open issue.

## Quality rules

- Writer assigns a unique, stable ID to every requirement and never reuses an ID.
- Writer writes each requirement so a tester can pass or fail it without guessing.
- Writer bans vague words such as fast, easy, robust, and user-friendly unless the same sentence gives a measurable threshold.
- Reviewer rejects any requirement without a source trace or an explicit Assumption status.
- Reviewer checks that the SRS states requirements only and leaves design choices to the SAD and ADRs.
- Sponsor approves the SRS before the team treats requirements as the build baseline.

## Traceability and status note

Writer closes the document by confirming that every requirement traces to a stakeholder need, a frozen source, or legacy code evidence. Writer marks unsupported claims Assumption or Unknown and marks conflicts Contradictory until evidence resolves them. Writer records the approval date, approver name in [approver], and version in [version] here.
