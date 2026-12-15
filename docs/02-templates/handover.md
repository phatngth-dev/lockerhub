# Handover Template

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products
Owner role: ../01-roles/delivery-manager.md
Reviewers: ../01-roles/support-operations.md, ../01-roles/devops-sre.md, ../01-roles/system-architect.md, ../01-roles/sponsor-product-owner.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before the handover meeting. Writer states this record inside the ISO/IEC/IEEE 12207 transition activities and documents it under ISO/IEC/IEEE 15289 practices, without stating unverified section numbers.

## 1. Handover identification

Writer states the system and version in [system name and version], the handover date in [YYYY-MM-DD], the outgoing owner in [role and name], and the incoming owner in [role and name].

## 2. Scope transferred

Writer lists artifacts transferred in [artifact path list], access transferred in [account and permission list], and responsibilities transferred in [responsibility list].

## 3. System state summary

Writer states build and deployment state in [build identifier and environment state], open defects in [defect list with severity], and known limitations in [limitation list]. Writer links status dashboards in [dashboard paths].

## 4. Operations readiness

Writer confirms runbook coverage in [devops-runbook path], monitoring coverage in [alert list], backup test status in [last restore test date], and incident contacts in [on-call contacts].

## 5. Decisions, risks, and open items

Writer summarises key ADRs in [ADR paths], top risks in [risk-register path], and open actions in [action, owner role, due date].

## 6. Training and support transition

Writer records training delivered in [training sessions and attendees], support queue transfer in [queue procedure], and escalation routes in [escalation list].

## 7. Acceptance

Both owners sign acceptance here: Outgoing owner [name and date]. Incoming owner [name and date]. Sponsor witness [name and date].

## Quality rules

- Writer transfers artifacts by path and grants access before the meeting, never after.
- Writer lists open defects and risks with statuses and owners.
- Reviewer rejects handovers without a signed acceptance block.
- Writer schedules a follow-up review in [review date] and logs unresolved items as actions.
- Incoming owner confirms each transferred item during the meeting and records gaps in the handover notes.

Status note: writers use Accepted for package acceptance under the phase orchestrator completion rules (deliverables exist, gates pass, open items recorded). Accepted claims zero sponsor approval of product content; approval needs a named approver with a date in the decision log.

## Traceability and status note

Writer traces transferred scope to SRS baseline in [SRS path], SAD in [SAD path], release record in [release-notes path], and risk register in [risk-register path]. Writer marks unverified readiness claims Unknown and disputed ownership Contradictory. Writer records acceptance signatures and date in section 7 here.
