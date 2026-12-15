# DevOps Runbook Template

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products
Owner role: ../01-roles/devops-sre.md
Reviewers: ../01-roles/backend-engineer.md, ../01-roles/security-engineer.md, ../01-roles/qa-engineer.md, ../01-roles/support-operations.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before review. Writer writes each procedure so an on-call engineer completes it without asking the author. Writer states the ISO/IEC/IEEE 12207 life cycle context for operations and follows ISO/IEC/IEEE 15289 documentation practices for review and versioning, without stating unverified section numbers.

## 1. Purpose and scope

- Writer states the services in scope in [service list] and the environments in [environment list].
- Writer names the owning role in [devops-sre role guide] and the escalation contacts in [contact list].

## 2. Architecture and dependencies quick map

Writer lists each service in [service name, purpose, owner role, upstream dependencies, downstream dependencies] and links the SAD in [SAD path].

## 3. Build and deployment

- Writer states the build pipeline in [pipeline steps and tool versions].
- Writer states deployment steps in [step list], approval gates in [gate rules], and rollback steps in [rollback steps].
- Writer states configuration management in [configuration store, secret handling, change approval].

## 4. Monitoring and alerting

| Signal | Metric or log source | Threshold | Alert route | Runbook section |
|---|---|---|---|---|
| [latency, error rate, saturation] | [source path] | [threshold] | [channel or pager] | [section] |

Writer defines service objectives in [SLO list with targets and error budgets].

## 5. Incident procedures

Writer writes each incident playbook in this shape:

| Step | Action | Command or location | Expected result |
|---|---|---|---|
| [step number] | [action text] | [command or console path] | [observable result] |

Writer covers incidents in [outage, data loss, failed deployment, certificate expiry, device fleet outage].

## 6. Backup and recovery

Writer states backup scope in [backup targets], schedule in [schedule], retention in [retention], and restore steps in [restore steps]. Writer records the last tested restore date in [restore test date and result].

## 7. Routine maintenance

Writer lists recurring tasks in [task, cadence, owner role, evidence record].

## Quality rules

- Writer tests every recovery procedure and records the test date and result.
- Writer keeps secrets out of this document and links the secret store instead.
- Reviewer rejects procedures with missing expected results or missing rollback steps.
- Writer updates the runbook in the same change that alters a pipeline, service, or alert.
- On-call engineer flags stale steps through a problem report in [problem-report path].

## Traceability and status note

Writer traces each procedure to services in [service list], SLIs and SLOs in [objective list], and ADRs in [ADR paths]. Writer marks untested procedures Proposed and conflicts between SAD and runbook Contradictory. Writer records the last review date and reviewer in [review record] here.
