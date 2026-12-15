---
id: HW-SAFETY
title: LockSys Physical Safety and Emergency Access
status: draft
owner: A12-security-architect
reviewers:
  - A10-iot-hardware-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "01649d2a3984326064fc218e0728693e567e5863"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 42010
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Physical Safety and Emergency Access (HW-SAFETY)

Owner: A12-security-architect (A12 Security Architect), with A10-iot-hardware-architect (A10 IoT and Hardware Architect) input. Reviewers: A10-iot-hardware-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation and claims zero executed test.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 10 writers produce sibling hardware documents in the same run. Writers reference sibling Phase 10 documents by title in words and link no sibling Phase 10 file from this document until the Phase 10 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A12 uses this document for Phase 10 activity 8: safety and emergency access and physical maintenance procedures with responsible parties and audit requirements. A10 carries hardware input on door states, maintenance test cycles, and per-model capability Unknowns.

Readers use this document to run an emergency opening under record, to hold a compartment in maintenance under interlock, and to route tamper, door-left-open, jam, and power-loss cases to named actors. The [security requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) states the emergency rule at SEC-027, the physical confirmation rules at SAF-001 and SAF-002, the maintenance return gate at SAF-003, the tamper rule at SAF-004, the jam rule at SAF-005, the power-loss rule at SAF-006, the provisioning gate at SAF-007, and the post-emergency inspection at SAF-008. The [business invariants catalogue](../03-domain/business-invariants.md) (DOM-INV) states dual-person emergency access at INV-30, door confirmation at INV-24, maintenance exclusion at INV-29, and mismatch freeze at INV-17 and INV-27. The [physical and digital state model](../03-domain/locker-physical-digital-state-model.md) (DOM-PHYSTATE) states the emergency entry at Section 7.1, the maintenance entry at Section 7.2, the door states at Section 3.2, and the divergences DIV-03, DIV-05, DIV-06, and DIV-07 in Section 4. The [compartment door state machine](../03-domain/state-machines/compartment-door.md) (SM-DOOR) governs door state transitions for each case in this document.

Writers mark each rule Proposed. Writers hold per-model capability, timer values, and the dual-control ruling as Unknown or Contradictory where Sections 2 and 8 record the value. An Unknown value approves no behaviour.

ACT labels name roles from the business process catalog. ACT-03 is the Site Manager. ACT-07 is the custodian role for evidence custody. ACT-08 is the Maintenance Technician. ACT-10 is the Hardware Integrator. ACT-11 is the Security Auditor.

## 2. Emergency access

### 2.1 Flow

Table 1 states the emergency flow per step. The platform issues an emergency command bearing a command identity, an idempotency key, a correlation identity, and an expiry time. Duplicate and expiry handling under INV-25 and INV-26 applies in full to an emergency command.

| Step | Duty | Actor | Record |
|---|---|---|---|
| 1. Reason recorded | A named authorizer records reason, actor, and time before command issue (EX-09, INV-30). | Authorizer from the authorised-person list, which reads Unknown per tenant | Emergency record, reason field |
| 2. Second person recorded | A second authorised person records identity and witness act under the Proposed dual-control default. Section 2.2 records the Contradictory status and the ruling owner. | Second authorised person | Emergency record, second-person field |
| 3. Door state before | The platform logs door state before the opening from the latest controller report, with a stale flag where the report ages past the freshness rule in the device profile. | Platform | Emergency record, before-state fields |
| 4. Command issued | The platform issues a short-lived emergency command. Expiry duration reads Unknown per device profile (INV-26). | Platform | Command record with correlation identity |
| 5. Opening evidence collected | Door-open, door-closed, latch, occupancy, and tamper reports follow the collection duty for a holder cycle (DOM-PHYSTATE Section 7.1). Each value carries the Unknown flag where a signal stays absent on the model. | Controller reports; platform joins | Evidence message identifiers on the emergency record |
| 6. Alerts sent | The platform alerts ACT-03 and ACT-11 before or at issue where connectivity allows, and on reconnect where connectivity fails. Each delayed alert marks issue time and delivery time. | Platform | Alert records with dual timestamps |
| 7. Post-opening inspection | ACT-03 records contents, occupancy, door and latch state, and reseal state where the model applies. ACT-07 records the emergency event in the evidence custody chain for evidence compartments (SAF-008). Custody records stay append-only through the entry. | ACT-03; ACT-07 for evidence | Inspection record; custody-grade audit event |
| 8. Post-action review | The emergency action enters post-action review by the Information Security Lead (INV-30, SEC-027). The review record names the reviewer, the review time, and the disposition. | Information Security Lead function (A12) | Review record linked to the emergency record identity |

Writers state the emergency invariant from DOM-PHYSTATE Section 7.1 in operational form: an emergency command authorises an attempt. Sensor evidence and the inspection record prove the opening and the outcome. An emergency entry with zero evidence stays open in incident handling.

### 2.2 Dual control: Contradictory status and ruling owner

Writers record dual control as **Contradictory**. Table 2 states the two source positions in full.

| Position | Source | Statement |
|---|---|---|
| Unconditional dual control | INV-30 in DOM-INV; SEC-027 first sentences in SEC-CAT | Emergency access requires two distinct authorised persons. One person completes zero emergency openings alone. |
| Per-tenant variation | EX-09 in the business process catalog; SEC-027 Contradictory note in SEC-CAT | A witnessing second person applies where tenant policy requires dual control. The per-tenant policy reads Unknown. |

The Information Security Lead function (A12-security-architect) owns the ruling. Writers propose the reconciled default from SEC-027: dual control applies unless a recorded tenant policy with compensating audit states otherwise. Writers mark the reconciled default Proposed. The ruling record owns the final rule.

Until the ruling record lands, the emergency record carries the control path in force for each opening:

- Dual-control path: authorizer identity, second-person identity, reason, and time, each recorded before actuation.
- Recorded tenant-policy path: authorizer identity, reason, time, the tenant policy reference, and the compensating audit duty named in the policy. The platform routes each record on this path to ACT-11 review.

The authorised-person list per tenant reads Unknown pending the recorded security decision (INV-30, SEC-027). Roster tests wait for the list. SEC-027 and SAF-008 test to the Proposed default until the ruling record lands.

### 2.3 Break-glass path

Writers model break-glass as a physical bypass path with capability Unknown per model (DOM-PHYSTATE Section 7.1; break-glass capability per model in Section 8). Writers claim zero break-glass sensor for any model.

Where a model supports a mechanical bypass, the platform learns of the opening through sensor reports or the inspection record. The post-action review duty in Section 2.1 Step 8 applies to a break-glass opening in full. ACT-03 records the inspection after a break-glass opening: contents, occupancy, door and latch state, and reseal state where applicable. A break-glass opening with a tamper alert also enters tamper handling in Section 4.

## 3. Maintenance mode

Writers model maintenance mode as DIG-MAINTENANCE with continued physical reporting (DOM-PHYSTATE Section 7.2, SM-DOOR, SM-MAINT). ACT-03 creates and assigns each work order. ACT-08 executes repair. ACT-10 owns device faults beyond technician repair.

### 3.1 Entry interlocks

| Interlock | Rule |
|---|---|
| Work order first | Software authorisation marks the compartment out of assignment at work order start (PROC-10). Entry records actor, work order identity, and linked fault or schedule. |
| Assignment exclusion | The platform excludes the compartment from automatic assignment and from selection (INV-06, INV-29, SAF-003). A compartment in maintenance receives zero new assignments. |
| Live assignments disposed | ACT-03 dispositions each live assignment on the compartment before entry completes: release and reassignment under the override pair rule, or hold with holder notice where policy states. |
| Holder commands blocked | The platform blocks holder door commands to the compartment during maintenance. Technician test commands carry a distinct maintenance correlation identity. |
| Technician identity | ACT-08 acts under a personal credential bound to the work order. Each test command records technician identity, work order identity, and test outcome. |

### 3.2 During maintenance

The physical track keeps reporting door, latch, occupancy, and tamper values where the model provides each signal. Signal availability per model reads Unknown pending the device profile record. Technician test door cycles write zero custody, deposit, pickup, or rental completion records. Test outcomes record as maintenance evidence under the work order.

A second holder command to a compartment in maintenance fails validation and writes a denial record with reason maintenance. The platform logs each denial with actor, tenant, and trace identifier (SEC-025).

### 3.3 Return to service

| Exit element | Rule |
|---|---|
| Repair record | ACT-08 records work performed, parts consumed, and test results (SAF-003, INV-29). |
| Fresh telemetry | Fresh telemetry reports normal door and latch sensors for the repaired compartment. |
| Test cycle | One test credential acceptance or technician test cycle passes at the repaired compartment where the device profile supports the test. Command issue and acknowledgement pass zero test element. Sensor reports pass the test element. |
| Verification | ACT-03 verifies the readings against the repair record and returns the compartment to DIG-AVAILABLE (INV-29, SAF-003). Repair completion alone returns zero compartments to service. |
| Failed exit | A failed test reading keeps the compartment in DIG-MAINTENANCE, returns the task to ACT-08 with the failed readings, and escalates a persistent door fault to ACT-10 under the maintenance work order process. |

## 4. Tamper and forced-open handling

Table 3 routes a tamper or forced-open report with zero matching authorised command (DIV-07, SAF-004). ACT-03 and ACT-11 receive alerts. ACT-10 owns device fault facts.

| Step | Duty |
|---|---|
| Alert | The platform raises a security alert to ACT-03 and ACT-11 on a tamper alert or a forced-open report with zero matching authorised command. |
| Freeze | The platform freezes transfers and credential discharge for items in the affected compartment. Custody and rental state freeze for the compartment. |
| Preserve | The platform preserves each report, each command record, and each sensor value for incident handling. Sensor timestamps alone reconcile zero cases in this divergence. |
| Reconcile | The platform reconciles the door cycle against a later-arriving command record through an ACT-03 incident record with an inspection. ACT-03 records compartment identity, door and latch state observed, contents observed, and occupancy observed. |
| Release | The platform releases the freeze on the incident record outcome. A custody dispute routes disposition to the custodian role for the item class. |

Tamper signal availability per model and firmware version reads Unknown pending the device profile record (SAF-004). A model with zero tamper signal records TAMPER-UNKNOWN. Absence of a tamper signal states zero tamper detection for the compartment. Writers claim zero tamper detection for a model with an Unknown tamper record.

## 5. Door-left-open and jam safety states

Writers use the SM-DOOR states from DOM-PHYSTATE Section 3.2: PHY-LOCKED, PHY-UNLOCKED-PENDING-OPEN, PHY-OPEN, PHY-CLOSED-UNLATCHED, PHY-FAULT, and PHY-UNKNOWN. Table 4 states the safety handling per case.

| Case | SM-DOOR states | Platform rule | Actor after timeout |
|---|---|---|---|
| Door left open after placement or removal (DIV-03, EX-03) | PHY-OPEN past the prompt window | The platform holds the step incomplete. The kiosk prompts the holder to close and confirm. Zero automatic relock timer runs with the door open. | Timeout enters PHY-FAULT, ends the holder session, and alerts ACT-03. |
| Door closed with zero latch confirmation (DIV-03) | PHY-CLOSED-UNLATCHED | The platform completes zero deposit, pickup, rental, or custody step in this state. The holder confirms latch engagement at the prompt. | Prompt timeout without latch confirmation enters PHY-FAULT and alerts ACT-03. ACT-08 confirms closure before the platform records completion. |
| Jam or actuator fault (DIV-05, EX-03) | PHY-FAULT with conflicting latch or door reports | The platform blocks a second command to the same door, holds the step in DIG-BLOCKED, and opens a maintenance work order. Zero custody steps complete for the jammed cycle from command intent (SAF-005). | ACT-08 performs repair. Return to service follows Section 3.3 verification. |
| Sensors conflict (EX-03, EX-04) | PHY-FAULT | The platform freezes custody and rental state for the compartment and blocks a second command to the same door. | ACT-03 collects an inspection record. ACT-08 records repair facts beside the inspection where a fault caused the divergence. |

Timer values carry Proposed status. The pending-open hold, the closed-unlatched prompt window, and the evidence timeout per step read Unknown per firmware version pending controller evidence (DOM-PHYSTATE Sections 3.2 and 9). Writers carry the 30-second sample values from source design material as Proposed sample values with zero pass line for a model. A device profile record states the firmware value per model before a test relies on a timer.

## 6. Power-loss safe state

Writers hold the power-loss safe state as Unknown per model. Writers claim zero fail-secure behaviour, zero fail-safe behaviour, and zero locked-on-loss behaviour for any model at issue. A device profile record states the power-loss behaviour per manufacturer, model, controller revision, and firmware version with manufacturer evidence before a procedure relies on a power-loss claim.

Table 5 states the platform duties at power or network loss mid-cycle (DIV-06, EX-07, SAF-006). Each duty holds with the safe state Unknown.

| Duty | Rule |
|---|---|
| State at loss | The platform marks each affected compartment PHY-UNKNOWN. Zero steps complete from the pre-loss intent record (INV-24). |
| Restore report | On restore, the controller reports door state, latch, occupancy, tamper, last command outcome, and device timestamp per compartment where the model provides each signal. |
| Reconciliation | The platform reconciles each in-flight step from the hardware restore report plus an inspection record under DOM-PHYSTATE Section 5. Each unconfirmed step routes to incident handling. |
| Command replay | The platform replays zero door command automatically after restore. A human reissue carries a fresh correlation identity and a fresh command identity, with revalidation of assignment, credential state, and revocation state. |
| Offline authority | The platform refuses new door commands to an offline controller, holds each assignment pending, and alerts ACT-03. Writers claim zero offline door authority and zero store-and-forward queue per model pending the SEC-009 ruling. |

Last known values at loss carry a stale flag. A stale value proves zero current facts after disconnect. The first fresh report after restore replaces the stale flag per signal.

## 7. Responsible parties

Table 6 assigns each duty to a named party. ACT-03, ACT-08, and ACT-11 carry the site and review duties in this document. ACT-10 carries device fault facts. A12 carries the dual-control ruling.

| Duty | Responsible party | Record produced |
|---|---|---|
| Emergency authorisation and second-person witness | Authorizer and second authorised person from the per-tenant list (list Unknown) | Emergency record with reason, identities, and time |
| Emergency alerts and audit event | Platform | Custody-grade audit event; alert records to ACT-03 and ACT-11 |
| Post-opening inspection | ACT-03 Site Manager | Inspection record: contents, occupancy, door and latch state, reseal state |
| Evidence custody entry for an emergency opening | ACT-07 custodian role for evidence items | Custody chain append entry |
| Post-action review of emergency access | Information Security Lead function (A12) | Review record with disposition; ACT-11 holds audit read |
| Dual-control ruling and authorised-person list | A12-security-architect (Information Security Lead function), Security Engineer function input | Decision record in the canonical decision log |
| Work order creation and assignment | ACT-03 Site Manager | Work order with technician assignment |
| Repair execution and test cycles | ACT-08 Maintenance Technician | Repair record with parts and test results under personal credential |
| Return-to-service verification | ACT-03 Site Manager | Verification record returning the compartment to service |
| Tamper and forced-open incident outcome | ACT-03 Site Manager owns the site outcome; ACT-11 Security Auditor reviews | Incident record; freeze and release records |
| Door fault clearance and closure confirmation | ACT-08 Maintenance Technician | Fault clearance record; closure confirmation |
| Device faults beyond technician repair | ACT-10 Hardware Integrator | Device fault record under the work order |
| Power-loss reconciliation outcome | ACT-03 Site Manager owns the site outcome; ACT-10 owns device facts | Reconciliation record per in-flight step |

## 8. Verification duties

Table 7 states the evidence each safety claim needs. Writers mark each row Open at issue. Zero rows carry executed evidence in this document.

| Claim | Evidence required | Method | Owner | Status |
|---|---|---|---|---|
| Emergency flow with reason, identities, and audit | Tabletop run of the full flow on a platform test build, plus a hardware-in-the-loop opening per model class | Demonstration, Inspection | A12 with A10 | Blocked on the dual-control ruling in Section 2.2 |
| Dual-control rule per tenant | Decision record from the Information Security Lead function plus the per-tenant authorised-person list | Inspection | A12 | Contradictory, ruling open |
| Break-glass capability per model | Manufacturer evidence per model in the device profile record | Inspection | A10 | Unknown per model |
| Maintenance interlocks and return gate | Work order run with assignment exclusion check, test cycle reports, and ACT-03 verification record | Demonstration, hardware-in-the-loop | A12 with A10 | Open per model |
| Tamper and forced-open handling | Tamper report injection per model with alert, freeze, and incident records | Demonstration | A10 with A12 | Blocked on tamper signal availability per model |
| Door-left-open and jam handling | Kiosk and controller run per firmware version with PHY-OPEN, PHY-CLOSED-UNLATCHED, and PHY-FAULT transitions and timer values from the device profile | Demonstration, hardware-in-the-loop | A10 | Blocked on firmware timer values |
| Power-loss behaviour per model | Manufacturer evidence plus a power interruption run per model and firmware version | Inspection, hardware-in-the-loop | A10 | Unknown per model |
| Restore reconciliation at scale | Restore run with in-flight steps per compartment and reconciliation records | Demonstration | A10 with A12 | Open pending the offline and reconnect sibling document |

Test evidence for this document: none. Product implementation evidence in the tracked repository: none. A skipped verification case records outcome Blocked with a cause in the test record.

## 9. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Dual-control rule and authorised-person list per tenant (INV-30 against EX-09) | Information Security Lead function (A12-security-architect) | Section 2.2 carries Contradictory status until the ruling record lands |
| 2 | Break-glass capability and reseal duty per model | A10-iot-hardware-architect with A12 review | Section 2.3 path waits for device profile records |
| 3 | Door timer values per firmware version: pending-open hold, closed-unlatched prompt, evidence timeout | A10-iot-hardware-architect with ACT-10 input | Section 5 timer rows carry Proposed sample values |
| 4 | Power-loss safe state per model, controller revision, and firmware version | A10-iot-hardware-architect | Section 6 duties hold with the safe state Unknown |
| 5 | Tamper and forced-open signal per model and firmware version | A10-iot-hardware-architect through the device profile record | Section 4 wording holds; detection claims wait |
| 6 | Offline door authority and queued intent handling under the SEC-009 ruling | Compliance Officer function (A13) with A12 review | Section 6 offline row holds the fail-closed Proposed default |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

Writers trace Section 2 to INV-30, SEC-027, SAF-008, and DOM-PHYSTATE Section 7.1. Writers trace Section 3 to INV-06, INV-29, SAF-003, and DOM-PHYSTATE Section 7.2. Writers trace Section 4 to SAF-004 and DIV-07. Writers trace Section 5 to INV-24, SAF-005, DIV-03, DIV-05, and SM-DOOR. Writers trace Section 6 to INV-24, INV-28, SAF-006, and DIV-06. Writers trace Section 7 to INV-30, INV-29, SAF-003, SAF-004, and SAF-008.

## 10. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A12-security-architect with A10-iot-hardware-architect input | Initial Phase 10 draft: emergency flow with dual-control Contradictory record and A12 ruling owner, break-glass review duty, maintenance interlocks and return gate, tamper handling, door-left-open and jam states under SM-DOOR, power-loss duties with safe state Unknown per model, responsible parties, and verification duties | Pending A10 and A0 review |
