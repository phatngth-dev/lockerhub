# UX Research Plan Template

Governing standard: ISO 9241-210:2019 Human-centred design; WCAG 2.2 Web accessibility checks
Owner role: ../01-roles/ux-researcher.md
Reviewers: ../01-roles/ui-designer.md, ../01-roles/product-manager.md, ../01-roles/frontend-engineer.md, ../01-roles/compliance-privacy.md, ../01-roles/qa-engineer.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer follows ISO 9241-210 human-centred design activities and checks every interface against WCAG 2.2. Writer replaces every [bracketed placeholder] before recruitment starts.

## 1. Purpose and research questions

Writer states the product decision in [decision the research informs] and lists research questions in [question list]. Writer states what evidence changes the decision in [decision rule].

## 2. Users and context

Writer describes participant groups in [group name, goals, experience, access needs, devices] and contexts of use in [environment, connectivity, interruptions]. Writer states exclusion rules in [exclusion criteria].

## 3. Methods

| Method | Question it answers | Participants | Output |
|---|---|---|---|
| [interview, diary study, usability test, survey, field observation] | [research question] | [count and recruitment source] | [finding format] |

Writer justifies each method in [method rationale] and states the human-centred iteration point in [iteration milestone].

## 4. Tasks and scenarios

Writer writes test tasks in [task text] that mirror real goals in [core task list]. Writer states success criteria per task in [completion, errors, time criteria].

## 5. Accessibility checks (WCAG)

Writer lists checks per interface in this table:

| Interface or flow | WCAG 2.2 check | Method | Result | Status |
|---|---|---|---|---|
| [screen or flow name] | [perceivable, operable, understandable, robust check text] | [keyboard walkthrough, screen reader pass, automated scan, manual review] | [finding] | [status] |

Writer tests keyboard operation, focus order, contrast, text scaling, labels, and error identification for every flow in [flow list].

## 6. Ethics, privacy, and consent

Writer states consent steps in [consent process], recording rules in [recording rules], personal data handling in [data handling], and withdrawal rights in [withdrawal steps]. Writer links privacy review in [compliance-privacy role guide].

## 7. Analysis and reporting

Writer states coding and synthesis steps in [synthesis method], finding severity rules in [severity definitions], and the report path in [report path]. Writer names the decision meeting in [review meeting].

## Quality rules

- Writer recruits participants who match the defined user groups, states sample limits, and names who the sample excludes.
- Writer pilots tasks and fixes confusing wording before real sessions.
- Reviewer rejects findings without participant evidence or session references.
- Writer separates observations from interpretations in every finding.
- Writer reruns WCAG checks after each interface redesign and records dates here.

## Traceability and status note

Writer traces each finding to research questions in [question list], SRS requirements in [requirement IDs], PRD goals in [PRD path], and screens in [mockup path]. Writer marks untested accessibility claims Unknown and conflicting findings Contradictory. Writer records plan approval in [approver and date] here.
