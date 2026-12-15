# Change Request Template

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products
Owner role: ../01-roles/delivery-manager.md
Reviewers: ../01-roles/business-analyst.md, ../01-roles/system-architect.md, ../01-roles/qa-engineer.md, ../01-roles/security-engineer.md, ../01-roles/sponsor-product-owner.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before impact review. Writer states this request inside the ISO/IEC/IEEE 12207 change control activities and documents it under ISO/IEC/IEEE 15289 practices, without stating unverified section numbers. No team member implements an approved change until the change owner records the decision in section 6.

## 1. Request identification

Writer states the change ID in [CR-001], the date in [YYYY-MM-DD], the requester role in [role], the change type in [corrective, adaptive, perfective, preventive], and the target release in [release].

## 2. Description of change

Writer describes the current behaviour in [current state], the requested behaviour in [requested state], and the reason in [business or technical reason with evidence path]. Writer states scope boundaries in [in scope] and exclusions in [out of scope].

## 3. Affected items

Writer lists affected requirements in [SRS IDs], designs in [SAD or ADR paths], contracts in [api-contract paths], data in [data-model paths], tests in [test-plan paths], documents in [guide or runbook paths], and modules in [module files].

## 4. Impact assessment

| Dimension | Impact | Evidence |
|---|---|---|
| [cost, schedule, quality, security, privacy, operations] | [impact text with estimate] | [estimate source path] |

Writer states risks introduced by the change in [risk list] and links the register in [risk-register path].

## 5. Alternatives considered

Writer lists alternatives in [option text with advantage and disadvantage] and states why the requester rejects each alternative.

## 6. Decision

| Field | Entry |
|---|---|
| Decision | [approve, approve with conditions, defer, reject] |
| Conditions if any | [condition text] |
| Decision maker | [role and name] |
| Decision date | [YYYY-MM-DD] |

Writer records dissent in [dissent text] and marks the change Proposed until this section approves it.

## 7. Implementation and verification plan

Writer lists tasks in [task, owner role, due date], migration steps in [migration steps if data changes], test updates in [test updates], and documentation updates in [document updates]. Writer states rollback steps in [rollback steps].

## Quality rules

- Writer states current state, requested state, and reason with evidence before anyone estimates effort.
- Reviewer rejects requests without affected items or without a named decision maker.
- Writer traces approval to unaffected baselines and records contradictions in [contradiction log path].
- Change owner updates every affected document in the same release as the implementation.
- QA engineer verifies the change against acceptance criteria in [acceptance criteria path] before closure.

## Traceability and status note

Writer traces the request to SRS requirements in [requirement IDs], ADRs in [ADR paths], stories in [story IDs], tests in [test paths], and release notes in [release-notes path]. Writer marks implemented changes Implemented only with release evidence and records closure approval in [name and date] here.
