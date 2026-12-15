# Security Plan Template

Governing standard: ISO/IEC 27001:2022 Information security management
Owner role: ../01-roles/security-engineer.md
Reviewers: ../01-roles/system-architect.md, ../01-roles/backend-engineer.md, ../01-roles/devops-sre.md, ../01-roles/compliance-privacy.md, ../01-roles/sponsor-product-owner.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before review. Writer states control ownership and evidence for each control and never claims certification from this plan alone.

## 1. Purpose and scope

- Writer states the information assets in scope in [asset list] and the systems in [system boundary].
- Writer names the security owner in [security-engineer role guide] and the approval owner in [approver].
- Writer links the risk assessment in [risk assessment path].

## 2. Roles and responsibilities

| Role | Security responsibility | Backup role |
|---|---|---|
| [role guide path] | [responsibility text] | [backup role] |

## 3. Assets and classification

| Asset | Classification | Owner role | Storage location |
|---|---|---|---|
| [asset name] | [public, internal, confidential, restricted] | [role] | [location] |

Writer applies the handling rules in [handling rule reference] to each classification.

## 4. Threats and risk treatment

Writer summarises threats in [threat list], links the full risk register in [risk-register path], and states treatment decisions in [treat, transfer, accept, or avoid per risk].

## 5. Controls

| Control | Owner role | Implementation evidence | Review rhythm | Status |
|---|---|---|---|---|
| [access control, encryption, logging, backup] | [role] | [evidence path] | [monthly, quarterly] | [status] |

Writer describes identity and access rules in [authentication and authorisation rules], cryptography rules in [encryption standards and key handling], and secure development rules in [review and testing rules].

## 6. Privacy and compliance duties

Writer lists personal data categories in [data categories], lawful handling rules in [handling rules], retention periods in [retention periods], and breach notification duties in [notification duties and timelines]. Writer links compliance checks in [compliance-privacy role guide].

## 7. Incident response

Writer states detection steps in [detection steps], escalation contacts in [contact list], containment steps in [containment steps], and post-incident review rules in [review rules]. Writer links the runbook in [devops-runbook path].

## 8. Training and awareness

Writer states training audiences in [audiences], topics in [topics], and cadence in [cadence].

## Quality rules

- Writer assigns a named owner and evidence to every control.
- Writer states review dates for controls and retires stale controls through a change request.
- Reviewer rejects controls without owners, evidence, or review rhythm.
- Writer marks unimplemented controls Proposed and never claims Verified without audit or test evidence.
- Security engineer reviews this plan after incidents, major releases, and threat changes.

## Traceability and status note

Writer traces each control to assets in [asset list], risks in [risk-register path], and requirements in [SRS security requirements]. Writer marks unknown exposure Unknown and conflicting guidance Contradictory. Writer records approval in [approver and date] here.
