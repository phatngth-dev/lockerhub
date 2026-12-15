# Software Architecture Description (SAD) Template

Governing standard: ISO/IEC/IEEE 42010:2022 Architecture description; IEEE 1016-2009 Software design descriptions (supporting note)
Owner role: ../01-roles/system-architect.md
Reviewers: ../01-roles/backend-engineer.md, ../01-roles/frontend-engineer.md, ../01-roles/embedded-iot-engineer.md, ../01-roles/data-engineer.md, ../01-roles/security-engineer.md, ../01-roles/qa-engineer.md, ../01-roles/devops-sre.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before review. Writer maps each view to stakeholder concerns and links each significant decision to an ADR. Note on IEEE 1016: Writer may borrow IEEE 1016-2009 design description structure for a formal software design description where the project needs one. ISO/IEC/IEEE 42010 governs this template and wins where the two differ.

## 1. Purpose and scope

- Writer states the system name in [system name], the version in [version], and the decisions this description supports.
- Writer names stakeholders in [stakeholder roles] and lists each stakeholder concern in [concern list].

## 2. References and related decisions

- Writer links the standards register entry in [register path], the SRS in [SRS path], and the source evidence in [legacy code evidence labels with lineage and snapshot dates in words; full paths live in the source freeze manifest].
- Writer lists each ADR in [ADR path] and states which view each ADR governs.

## 3. Architecture drivers

| Driver | Source requirement | Impact on structure | Status |
|---|---|---|---|
| [security, scale, offline behaviour, cost] | [requirement ID] | [structure consequence] | [status] |

## 4. Context view

- Writer draws external actors and systems in [context diagram or table] and states each interaction in [interaction summary].
- Writer names trust boundaries in [trust boundary] and links controls in [security-plan path].

## 5. Container and component views

- Writer lists containers in [container name, responsibility, technology, owner role].
- Writer lists components inside each container in [component name, responsibility, interfaces, owner role].
- Writer links each interface to its contract in [api-contract path] and each data store to [data-model path].

## 6. Runtime view

- Writer traces key flows step by step in [flow name and steps], including failure paths in [failure path].
- Writer states concurrency, offline behaviour, and retry rules in [runtime rule text].

## 7. Deployment view

- Writer describes hosting in [environments], networks in [network zones], and devices in [device classes].
- Writer links pipeline and recovery procedures to [devops-runbook path].

## 8. Cross-cutting concerns

- Writer states security design in [authentication, authorisation, encryption approach].
- Writer states observability in [logs, metrics, traces, alerts].
- Writer states accessibility design in [WCAG 2.2 approach] for each user interface.

## 9. Quality scenarios and trade-offs

| Scenario | Attribute | Response measure | Design response | Trade-off accepted |
|---|---|---|---|---|
| [scenario text] | [attribute] | [measure and threshold] | [design choice] | [cost or risk accepted] |

## 10. Decisions

| Decision | ADR path | Status | Affected views |
|---|---|---|---|
| [decision short name] | [ADR file] | [status] | [view names] |

Writer records each significant decision in a separate ADR file and never buries a decision only in this document.

## Quality rules

- Writer maps every view to named stakeholder concerns and drops views nobody uses.
- Writer distinguishes descriptive views from prescriptive rules and labels each view accordingly.
- Writer links every structural claim to an SRS requirement, an ADR, or evidence with a status.
- Reviewer rejects diagrams without legends, containers without owners, and interfaces without contracts.
- Writer marks planned structures Proposed and built structures Implemented only with evidence.
- Architect updates this description in the same change that delivers a structural change.

## Traceability and status note

Writer closes the SAD by tracing each view to requirements and ADRs, listing open architectural risks in [risk register path], and marking unresolved conflicts Contradictory. Writer records the approval date, approver in [approver], and version in [version] here.
