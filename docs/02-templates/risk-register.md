# Risk Register Template

Governing standard: ISO/IEC/IEEE 16085:2021 Risk management
Owner role: ../01-roles/delivery-manager.md
Reviewers: ../01-roles/sponsor-product-owner.md, ../01-roles/system-architect.md, ../01-roles/security-engineer.md, ../01-roles/qa-engineer.md, ../01-roles/compliance-privacy.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before review. Writer reviews this register on the cadence in [review cadence] and after every major decision, incident, or release.

## 1. Purpose and scope

Writer states the project and phase in [project name and phase], the risk appetite in [appetite statement], and the review cadence in [cadence with day or interval].

## 2. Scoring scales

| Score | Probability meaning | Impact meaning |
|---|---|---|
| [1 to 5] | [probability band in words and percent range] | [impact band on cost, schedule, quality, safety] |

Writer defines each band once and applies the same bands to every risk.

## 3. Risk register

| Risk ID | Risk statement (cause, event, effect) | Category | Probability | Impact | Exposure | Owner role | Response | Trigger | Review date | Status |
|---|---|---|---|---|---|---|---|---|---|---|
| [R-001] | [cause leads to event which causes effect] | [technical, schedule, security, compliance, supplier] | [score] | [score] | [probability times impact] | [role guide] | [avoid, mitigate, transfer, accept plus action text] | [trigger event or metric] | [date] | [status] |

Writer writes each risk as a cause, an event, and an effect so owners act on causes.

## 4. Response plans

Writer details each active response in [action steps, owner role, due date, cost] and links contingency plans in [contingency path].

## 5. Opportunities

Writer logs upside risks in [opportunity statement] with the action that captures the gain in [capture action].

## Quality rules

- Writer assigns one named owner role and one review date to every open risk.
- Writer states responses as actions with dates, not wishes.
- Reviewer rejects risks without triggers or without exposure scores.
- Writer closes risks only with evidence and records the closure reason in [closure note].
- Delivery manager escalates high-exposure risks to the sponsor at each review.

## Traceability and status note

Writer traces each risk to requirements in [SRS IDs], ADRs in [ADR paths], test plans in [test-plan paths], and the security plan in [security-plan path]. Writer marks speculative risks Assumption and disputed ratings Contradictory. Writer records the last review date, attendees in [attendee roles], and next review date in [date] here.
