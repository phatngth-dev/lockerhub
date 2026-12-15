# User Guide Template

Governing standard: ISO/IEC/IEEE 26514:2022 User documentation
Owner role: ../01-roles/technical-writer.md
Reviewers: ../01-roles/ux-researcher.md, ../01-roles/frontend-engineer.md, ../01-roles/support-operations.md, ../01-roles/compliance-privacy.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer follows the ISO/IEC/IEEE 26514 structure for user documentation. Writer replaces every [bracketed placeholder] before review. Writer addresses end users in second person and writes short steps in active voice.

## 1. About this guide

Writer states the product and version in [product name and version], the audience in [user groups], and the goals the guide helps users reach in [goal list]. Writer links support channels in [support contacts].

## 2. Getting started

- Writer states prerequisites in [account, device, network prerequisites].
- Writer walks the user through first use in [step list] with the expected result after each step in [expected result].
- Writer explains sign-in in [sign-in steps] and password reset in [reset steps].

## 3. Task guides

Writer writes one task per section in this shape:

### [Task title]

- Writer states the goal in [goal sentence].
- Writer lists what the user needs in [prerequisites].
- Writer numbers the steps: 1. [action verb], 2. [action verb], 3. [action verb].
- Writer states the result the user sees in [expected result] and links recovery steps in [if something goes wrong section].

Writer covers core tasks in [task list drawn from SRS user stories].

## 4. Screens and controls reference

Writer describes each screen in [screen name, purpose, controls]. Writer explains each control the user presses in [control name and effect].

## 5. Accessibility and language

Writer states keyboard navigation in [keyboard rules], screen reader support in [assistive technology notes], text size rules in [scaling notes], and the WCAG 2.2 target in [accessibility target]. Writer states available languages in [language list].

## 6. Troubleshooting and support

| Symptom | Likely cause | Action user takes | Status |
|---|---|---|---|
| [error text user sees] | [cause] | [action steps] | [status] |

Writer tells users how to reach support in [support steps] and what information to share in [information list].

## Quality rules

- Writer tests every step against the built product and removes steps the product rejects.
- Writer uses one term per concept and defines terms in [glossary path].
- Reviewer rejects paragraphs over three sentences in task sections and walls of text without steps.
- Writer updates this guide with every user-visible release change.
- Writer marks planned features Proposed and removes screenshots of unbuilt screens.

## Traceability and status note

Writer traces each task to SRS requirements in [SRS path], stories in [story IDs], and screens in [mockup or build evidence]. Writer marks unsupported steps Unknown and product contradictions Contradictory. Writer records the reviewed product version in [version] here.
