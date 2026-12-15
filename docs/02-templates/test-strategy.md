# Test Strategy Template

Governing standard: ISO/IEC/IEEE 29119 series Test documentation
Owner role: ../01-roles/qa-engineer.md
Reviewers: ../01-roles/system-architect.md, ../01-roles/business-analyst.md, ../01-roles/security-engineer.md, ../01-roles/devops-sre.md, ../01-roles/delivery-manager.md, ../01-roles/sponsor-product-owner.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer follows the ISO/IEC/IEEE 29119 series structure for test strategy without stating unverified section numbers. Writer replaces every [bracketed placeholder] before review and links each test plan in [test-plan path] to this strategy.

## 1. Purpose and quality goals

- Writer states the quality goals in [quality goal list] and ties each goal to business risk in [risk statement].
- Writer names quality characteristics in [functional suitability, performance, security, usability, reliability, maintainability] and gives a target for each characteristic the project prioritises.

## 2. Scope and level strategy

| Level or type | Goal | Entry criteria | Exit criteria | Owner role |
|---|---|---|---|---|
| [unit, integration, system, acceptance, security, performance, accessibility] | [goal text] | [entry condition] | [exit condition] | [role] |

Writer states where the team automates tests in [automation areas] and where humans explore in [exploratory areas].

## 3. Test design approach

Writer describes requirement-based design in [trace method], risk-based prioritisation in [risk ranking method], and boundary and equivalence techniques in [techniques used]. Writer states defect severity definitions in [severity definitions].

## 4. Environments and data strategy

Writer defines environment layers in [environment list and purpose], data generation in [data generation method], and data refresh rules in [refresh schedule]. Writer bans production personal data in test environments unless a documented control in [control reference] protects it.

## 5. Roles and responsibilities

| Activity | Responsible role | Consulted roles | Approver |
|---|---|---|---|
| [strategy, planning, execution, reporting] | [role] | [roles] | [role] |

## 6. Tools and automation policy

Writer lists tools in [tool name, purpose, version pin] and states automation maintenance rules in [maintenance owner and review rhythm].

## 7. Entry, exit, and suspension rules

- Writer defines release entry gates in [gate conditions].
- Writer defines release exit gates in [gate conditions with thresholds].
- Writer defines suspension and restart rules in [suspension triggers and restart checks].

## 8. Risks and metrics

Writer lists strategy risks in [risk, mitigation] and metrics in [coverage, pass rate, defect escape rate, review rhythm].

## Quality rules

- Writer bases priorities on risk and requirement criticality, not on test effort alone.
- Writer states measurable exit gates and names the approver for each gate.
- Reviewer rejects strategies that promise full coverage without scope, criteria, or resources.
- Writer revises this strategy when the architecture, platforms, or regulations change.
- QA engineer publishes metrics from executed runs and marks forecasts Proposed.

## Traceability and status note

Writer traces quality goals to SRS requirements in [SRS path], risks in [risk-register path], and per-release test plans in [test-plan paths]. Writer marks unproven quality claims Assumption and conflicts Contradictory. Writer records strategy approval in [approver and date] here.
