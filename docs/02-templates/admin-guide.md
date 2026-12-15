# Administrator Guide Template

Governing standard: ISO/IEC/IEEE 26514:2022 User documentation
Owner role: ../01-roles/technical-writer.md
Reviewers: ../01-roles/security-engineer.md, ../01-roles/backend-engineer.md, ../01-roles/devops-sre.md, ../01-roles/support-operations.md, ../01-roles/compliance-privacy.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer follows the ISO/IEC/IEEE 26514 structure for user documentation. Writer replaces every [bracketed placeholder] before review. Writer addresses administrators in second person and warns before destructive actions.

## 1. About this guide

Writer states the product and version in [product name and version], the administrator roles in [admin roles], and the decisions administrators make with this guide in [decision list]. Writer states the access prerequisites in [privilege prerequisites].

## 2. Installation and initial setup

Writer walks administrators through setup in [setup steps], states the expected result after each step in [expected result], and links deployment detail in [devops-runbook path].

## 3. Accounts, roles, and permissions

- Writer explains how administrators create accounts in [account steps].
- Writer maps permission sets to roles in [permission matrix].
- Writer explains how administrators disable accounts in [disable steps] and audit access in [audit steps].

## 4. Configuration tasks

Writer writes one configuration task per section in this shape:

### [Configuration task title]

- Writer states the goal in [goal sentence].
- Writer warns about impact in [impact warning] before the steps.
- Writer numbers the steps: 1. [action verb], 2. [action verb], 3. [action verb].
- Writer states how administrators verify the change in [verification steps].

## 5. Data, privacy, and retention administration

Writer explains export duties in [export steps], retention settings in [retention settings], and deletion procedures in [deletion steps]. Writer links privacy rules in [security-plan path] and states legal hold handling in [legal hold rules].

## 6. Monitoring, backup, and recovery administration

Writer explains health checks in [health check steps], backup verification in [backup check steps], and restore approval rules in [restore approval]. Writer links incident procedures in [devops-runbook path].

## 7. Troubleshooting and support escalation

| Symptom | Administrator action | Escalation target | Status |
|---|---|---|---|
| [error or alarm text] | [action steps] | [team or role] | [status] |

## Quality rules

- Writer warns before irreversible or destructive steps and states how administrators undo them.
- Writer tests every procedure with an administrator account on the built product.
- Reviewer rejects permission guidance that grants access the product denies.
- Writer keeps secrets out of this guide and links the secret store in [secret store reference].
- Writer updates this guide with every admin-visible release change.

## Traceability and status note

Writer traces each procedure to SRS requirements in [SRS path], stories in [story IDs], and build evidence in [evidence paths]. Writer marks unbuilt admin features Proposed and guidance conflicts Contradictory. Writer records the reviewed product version in [version] here.
