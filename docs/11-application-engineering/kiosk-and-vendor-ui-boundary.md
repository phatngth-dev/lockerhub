---
id: APP-KIOSK
title: Kiosk and Vendor UI Boundary
status: draft
owner: A10-iot-hardware-architect
reviewers:
  - A12-security-architect
  - A8-frontend-accessibility-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "a264d624500ceb3e20cc14763104bfcc0e6eef95"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 42010
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Kiosk and Vendor UI Boundary (APP-KIOSK)

Owner: A10-iot-hardware-architect. Reviewers: A12-security-architect, A8-frontend-accessibility-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. A10 owns this boundary. A12 supplies security input on session wipe, PIN lockout, and offline defaults. A8 reviews Material 3 large-screen presentation and accessibility duties. Writers claim approval for zero rows in this document. Approver: Unknown.

## 1. Boundary statement

LockSys holds zero approved LockSys-owned kiosk application at HEAD on 2026-12-15. Sponsor approval of the v1 channel set stays pending, and this document records zero approval for a LockSys kiosk build. The LockSys platform team owns the platform contract for the kiosk surface: credential validation, assignment and guidance content, door command issue, session rules, display wording, and evidence records. A hardware vendor supplies kiosk software, controller firmware, and the SDK or API set for a named model. A tenant operator owns site placement, power and network provision, and first-line response at the bank. Section 2 assigns each capability to one accountable owner from four choices: LockSys platform, vendor kiosk software, hardware controller firmware, and tenant operator.

Writers restate Rule PHY-RULE-1 from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) as the controlling boundary for every kiosk screen. A valid credential, a sent command, and a controller acknowledgement each record an attempt. Sensor reports and inspection records record outcomes. The kiosk display follows physical reports per compartment. The display confirms zero deposit, pickup, rental, or custody completion in PHY-FAULT and in PHY-CLOSED-UNLATCHED. Writers render one wording ladder on unlock screens: credential accepted, command submitted, acknowledged, door observed, item retrieved. Writers render the strongest observed step at each moment and render zero stronger step.

Writers hold hardware capability as Unknown per manufacturer, model, controller revision, and firmware version. This document names zero vendor, zero model, and zero firmware version. A device profile record states supported signals and functions per model before build or test work relies on a vendor function. Section 4 states the evidence bar for a device profile. Readers find full source paths and freeze details in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

The kiosk surface binds each unit to one facility hierarchy record and one locker bank. The unit displays lockers in the bound bank and reports telemetry for bound lockers. The surface map records SURF-KIOSK connectivity as online validation with offline rules Unknown and a fail-closed default in the [product surface map](../../design/docs/surface-map.md). Section 5 lists each offline Unknown.

## 2. Responsibility matrix

The accountable owner holds correctness for the capability. A supporting actor performs a named support duty and takes zero ownership share. Writers mark each vendor capability Unknown until a device profile record states the capability per model and firmware version.

| Capability | Accountable owner | Evidence needed before reliance | Status at HEAD |
|---|---|---|---|
| Attract screen: Welcome state, touch-to-start entry, tenant presentation | Vendor kiosk software | Device profile with UI software version per model; screen pack per firmware version; idle wipe test record; tenant presentation configuration method | Unknown per model. Display rules in Section 3 carry Proposed status |
| Authentication: badge, PIN, and parcel code capture with platform validation | LockSys platform for the validation decision; vendor kiosk software captures presentation | Credential readers and keypad per model with manufacturer evidence; BR-15 counter and lockout tests; validation contract tests; masked entry display test | Platform rule Proposed. Capture hardware Unknown per model |
| Compartment guidance: assigned locker named before door movement | LockSys platform for assignment and guidance content; vendor kiosk software renders guidance | Assignment record joined to display test; wrong-compartment negative test under DIV-02; compartment identity per bank record | Platform rule Proposed. Render support Unknown per model |
| Door flow: command issue, acknowledgement, sensor-driven steps | Hardware controller firmware for actuation and reports; LockSys platform for issue and evidence join | DEV-005 to DEV-008 hardware-in-loop records; DEV-011 door and latch reports; DEV-012 occupancy reports with correlation join; acknowledgement deadline value | Unknown per model. Acknowledgement deadline Unknown |
| Error and support display: fault banner, support contact, Get help action | Vendor kiosk software for rendering; LockSys platform for error catalogue content | Error catalogue version per tenant; support contact configuration record; banner tests per divergence case in Section 6 | Unknown render support per model |
| Session wipe: idle expiry, lockout wipe, completion wipe | Vendor kiosk software for wipe execution; LockSys platform for rule values and triggers | Wipe trigger test per firmware version; residual data check after wipe; timer values recorded per tenant policy | Unknown execution per model. Governing timer values Unknown |
| Accessibility physical duties: placement, reach, knee space, control geometry | Tenant operator for site duties; hardware vendor for geometry evidence | A11Y-009 commissioning record per unit with measured values; FR-011 ADA count record per facility | Unknown per unit and per model |
| Updates: kiosk software delivery and controller firmware delivery | Vendor delivery channel for each artefact; LockSys platform records versions under DEV-010 | Update mechanism document per model and firmware version; rollback terms; support lifecycle statement under Section 4 | Unknown per model |

Writers trace row duties to device requirements DEV-001 to DEV-017 in the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md). DEV-001 assigns per-controller mutual TLS. DEV-005 to DEV-008 assign command identifiers, expiry checks, acknowledgements, and deduplication. DEV-010 assigns firmware version reporting. DEV-011 to DEV-013 assign door, latch, occupancy, and tamper reports. DEV-015 assigns clock handling. DEV-016 assigns retained state and Last Will offline marking. Each DEV row keeps hardware capability Unknown per model pending a device profile.

## 3. Material 3 large-screen flow specification

A8 owns Material 3 large-screen presentation review for this flow. The flow uses large panes, 24 to 28dp cards, 48dp minimum targets, tonal surface containers, and linear steps. One screen carries one action. One Material 3 system governs every kiosk screen, and writers mix zero other GUI controls into LockSys-owned kiosk screens. The LockSys platform owns session rules, content, and evidence joins in this section. Vendor kiosk software renders each screen per model, with support Unknown per model under Section 2.

### 3.1 Self-service flow frame

The frame titled Kiosk self-service flow shows four steps in sequence with a fault banner and two actions. Writers name the steps in words here. Sample values inside the frame stay flagged as sample values in each row.

| Step | Screen content | Input from platform or controller | Exit rule |
|---|---|---|---|
| Step 1: Welcome | Touch to start pickup. Large type. One action per screen | Attract content from tenant configuration; bound bank identity | Holder touch starts a session. Idle expiry wipes session data and returns the display to Welcome. The frame renders a 60 second idle sample. Governing idle value: Unknown per tenant policy |
| Step 2: Authenticate | Badge or PIN entry, then parcel code entry. Support contact stays visible | Platform validation response per presentation; BR-15 failure counter state | Valid presentation proceeds to guidance. Failed presentation increments the counter under Section 3.2. Support contact stays visible at each failure state |
| Step 3: Locker guidance | Assigned compartment named, for example Locker L-08 in the frame. Compartment identity appears before door movement | Assignment record for the compartment; door command record with unique command identifier per DEV-005 | Guidance names the assigned compartment and zero other compartment as the target. The frame renders a sample command reference to Locker L-08. Platform issuance creates one command identifier per issuance |
| Step 4: Door observed | Open report arrives, holder takes the item and closes the door, display confirms completion | Door-open report, door-closed report, latch report where the model provides a latch sensor, occupancy report per DEV-011 and DEV-012 | Completion renders after closed-door evidence plus occupancy evidence in the direction the step requires: empty after pickup removal, occupied after deposit placement. Holder confirmation alone completes zero steps |

The frame fault banner states a door-did-not-close condition. The banner sample timer reads 30 seconds. Governing prompt value: Unknown per model firmware and tenant policy. Deposit and pickup stay unconfirmed under the banner. The display keeps compartment context visible and directs the holder to support. Primary action Begin pickup and secondary action Get help stay available on the Welcome state. Writers trace the banner condition to PHY-CLOSED-UNLATCHED and PHY-FAULT in Section 6 of the state model, and to door jam exception class EX-03.

### 3.2 PIN entry and lockout

The frame titled Enter PIN shows a masked PIN entry screen with locker context named. The display shows entry position dots and a digit count. The display shows zero typed digit values. Clear removes entered digits. Submission sends the presentation to platform validation. The frame sample shows 2 of 4 digits entered with one attempt remaining. Sample PIN length in the frame reads 4 digits. Governing PIN length: Unknown per tenant policy and credential type. Keypad keys carry large touch targets in a three-column grid with Clear, 0, and Enter in the bottom row.

A12 governs lockout rules for this screen. Rule BR-15 states the governing counts: five failed presentations lock the credential for 30 minutes, ten failed presentations revoke the credential, and a successful presentation resets the failure counter to zero. SEC-007 carries the same counts as a mandatory requirement in the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md). The platform owns the counter, the lockout decision, and the revocation record. Vendor kiosk software displays attempts remaining from the platform response and wipes session data at lockout.

Writers flag a conflict between the frame sample and BR-15. The frame renders a three-attempt lockout sample. BR-15 governs build and test planning with counts of five and ten until a recorded ruling supersedes BR-15. The frame lockout text states lockout duration as Unknown per tenant policy. BR-15 states 30 minutes with Proposed status. Section 7 carries the variance ruling as an open decision for A12 with A13. Zero door command issues on a locked, revoked, expired, or discharged credential. The support contact stays visible during lockout. Failure counting window beyond the BR-15 counts of five and ten: Unknown. Owner: Compliance Officer (A13) with A12 review.

### 3.3 Session rules

Session data covers presented credential material, parcel code entry, assignment context, and guidance state for the active holder. Wipe triggers cover idle expiry, lockout, step completion, fault timeout with session end under DIV-03, and power loss with restore under PHY-UNKNOWN. The display retains compartment context during a fault banner inside an active session. Wipe removes holder session data at each trigger and returns the display to the Welcome state. Timer governing values stay Unknown per tenant policy and per model firmware, with confirmation duties in Section 7. Vendor wipe execution holds Unknown status per model under Section 2.

## 4. Vendor contract evidence bar

GOV-CONSULT in the [consultant and vendor engagement plan](../00-governance/consultant-and-vendor-engagement-plan.md) sets the evidence bar for each vendor claim. A10 applies the bar to each kiosk claim. A claim lacking one required field stays Unknown, and A10 records the missing field beside the claim.

Each vendor claim carries eight fields:

1. Manufacturer legal name and model name.
2. Controller revision.
3. Firmware version and protocol version, plus SDK or API version where the vendor ships an SDK.
4. Document title, version number, and publication date, with the issuing organisation named.
5. Each tested function, one row per function.
6. Test record per function: test environment, unit or controller identifier, date, tester name or role, and result.
7. Manufacturer support lifecycle statement: support end date, firmware update policy, and end-of-life notice terms.
8. Evidence path: a repository path or contract file reference that a reader can open.

Marketing material carries zero weight as compatibility evidence. Verbal assurance carries zero weight. A10 accepts a function claim from a dated manufacturer document with a version number, or from a LockSys or accredited-lab test record tied to an exact model and firmware version. Interview notes support requirements work and confirm zero hardware functions.

A device profile record for a kiosk model lists each capability from Section 2 with fields 1 to 8, plus signal presence per DEV-011, DEV-012, and DEV-013, command and acknowledgement payload support per DEV-005 and DEV-007, receipt-side expiry support per DEV-006, command storage per DEV-008, firmware reporting per DEV-010, clock support per DEV-015, and Last Will configuration per DEV-016. Workstream CONS-01 for locker manufacturers and controller integrators holds Unknown status at HEAD in GOV-CONSULT, with zero signed vendor contracts and zero model-level hardware evidence in the tracked tree. A10 owns hardware compatibility rulings. A17 owns commercial terms. A13 owns privacy and legal clearance. A vendor contract requires all three clearances before sponsor signature.

## 5. Offline kiosk behaviour

Writers carry hardware offline behaviour as Unknown pending a recorded ruling from the Security Engineer with the System Architect and A10, per DEV-009 in the interface and device requirements catalogue. Zero offline door behaviour ships before the ruling. The Proposed default holds fail-closed: the platform refuses new door commands to an offline controller, holds each assignment pending, and alerts the Site Manager role. Writers claim zero offline door authority and zero store-and-forward queue support per model.

| Offline topic | Rule or Unknown statement | Status |
|---|---|---|
| Offline credential presentation at badge reader or keypad | Offline acceptance of badge, PIN, or parcel code presentation pending the recorded ruling. Fail-closed default governs planning | Unknown |
| Queued unlock intent after reconnect | Proposed rule: queued intent records idempotency reference, timestamp, locker identity, and credential event reference. Platform revalidates assignment and credential state including revocation on reconnect and issues a fresh command per valid intent. Platform replays zero expired commands | Proposed |
| Queued intent freshness window | Governing value Unknown. A 2 minute proposal in kiosk design material carries governing value Unknown per DEV-009 | Unknown |
| Store-and-forward queue support, retention, and replay order | Queue support per model Unknown. Retention duration and replay order Unknown | Unknown |
| Reconnect retry backoff and per-compartment rate limits | Increasing delay with jitter carries Proposed status. Backoff values and rate limits Unknown | Unknown |
| Offline display content: attract screen, guidance, and error text per firmware | Content source and offline rendering per model Unknown. Display shows offline state from platform records and zero current door facts from retained values | Unknown |
| Retained state values after disconnect | Platform marks retained values stale at disconnect. A fresh publish after reconnect replaces the stale flag. Last known values prove zero current facts | Proposed under DEV-016 |
| Power loss versus network loss cause at the controller | Cause determination per model Unknown. Platform records PHY-UNKNOWN for each affected compartment at loss | Unknown |

## 6. Failure modes

The display follows physical reports at each failure. The platform writes divergence records, blocks completion records, and routes repair or inspection to named actors. Section 4 and Section 5 of the state model in Section 1 govern divergence handling and reconciliation for each row.

| Failure | Physical and digital state | Kiosk behaviour | Platform record and resolving actor |
|---|---|---|---|
| Door jam or actuator fault during a cycle (DIV-05, EX-03) | PHY-FAULT with DIG-BLOCKED. Conflicting latch or door reports possible per model | Display holds compartment context, states the step stays unconfirmed, and directs the holder to support through Get help | Platform blocks a second command to the same door and opens a PROC-10 work order. Maintenance Technician (ACT-08) performs repair. Site Manager verifies return to service under maintenance exit rules |
| Door did not close, or closed without latch confirmation (DIV-03, EX-03) | PHY-CLOSED-UNLATCHED, then PHY-FAULT on prompt timeout with DIG-EXCHANGE-PENDING held incomplete | Display prompts the holder to close the door and confirm latch state, per the Section 3.1 fault banner. Timeout ends the holder session and wipes session data | Platform completes zero steps in PHY-CLOSED-UNLATCHED. Platform alerts Site Manager (ACT-03). Maintenance Technician confirms closure before the platform records completion |
| Controller offline or network partition (DIV-06, EX-01) | PHY-UNKNOWN per affected compartment. Assignment holds pending under offline hold record | Display shows offline state and zero completion claim. Guidance and attract content follow offline Unknowns in Section 5 | Platform refuses new door commands, returns device_offline at HTTP 503 per IFR-018, and alerts Site Manager. EX-01 handling offers a compartment behind a connected controller where one exists |
| Power or network loss mid-session (DIV-06, EX-07) | PHY-UNKNOWN at loss. Pre-loss intent completes zero steps | Session context after restore holds Unknown status per firmware. Platform records govern the restored display | On restore the controller reports door state, latch state, occupancy, tamper state, and last command outcome. Platform reconciles each in-flight step: freeze, collect fresh evidence, join on compartment and correlation identity, decide, inspect where evidence stays missing, then complete, reopen, or route. Human authorizer reissues fresh commands with new identifiers. Site Manager owns site outcome |
| Door opens on a compartment other than the assigned compartment (DIV-02, EX-02) | Door-open report names a second compartment. Assignment record names the assigned compartment | Display guidance continues to name the assigned compartment only. Display renders zero completion for the opened compartment | Platform blocks the completion record, keeps item state unchanged, and alerts Site Manager with both compartment identities. Site Manager directs the holder and records the outcome |
| Tamper or forced-open report with zero matching authorization (DIV-07) | TAMPER-ALERT or PHY-OPEN with zero command record | Display shows fault and support direction. Session data wipes under Section 3.3 triggers | Platform alerts Site Manager and Security Auditor (ACT-11), freezes transfers and credential discharge for the compartment, and routes handling to incident process PROC-11 |

## 7. Accessibility physical duties pointer

FR-011 requires each facility to track ADA compliance. The count rule holds at least 5 percent of lockers per facility and no fewer than one compliant locker of each type, with compliance under ADA Standards section 811 for lockers under section 225.2.1. Facility class applicability of the count stays Unknown pending owner confirmation. A13 owns the applicability confirmation with A8 review. This document claims zero facility applicability ruling.

A11Y-009 in the security, privacy, safety, and accessibility requirements catalogue governs commissioning duties. Staff commission compliant lockers per unit and record reach height, operating force, knee space, approach floor clearance, door swing clearance, and placement of the tactile keypad, audio jack, volume control, tap zone marker, and high-contrast toggle. Staff operate every control from a seated approach at commissioning and record pass or fail per control with measured values. Numeric reach, force, and clearance values read Unknown until the hardware owner records commissioning values per unit against ADA Standards section 811. Tenant operator owns placement duties at the site: approach floor kept clear, door swing kept outside knee space, and power plus network provision at the bank. Vendor hardware evidence owns geometry claims per model under Section 4. A8 reviews Material 3 large-screen software duties for contrast, target size, text scaling, and audio provision. Audio cue provision per model holds Unknown status pending device profile evidence.

## 8. Open decisions

| # | Decision | Owner role | Status and impact |
|---|---|---|---|
| 1 | Per-model inventory: display hardware, credential readers, keypad, door resolution, latch sensor, occupancy method, tamper signal, actuator report granularity, secure clock, queue support, update channel | A10 with Hardware Integrator (ACT-10) | Unknown per model. Sections 2, 5, and 6 vendor rows stay Unknown |
| 2 | Offline credential presentation and offline deposit behaviour, fail-open versus fail-closed door behaviour | Security Engineer (A12) with System Architect and A10 | Unknown pending recorded ruling. Section 5 fail-closed default governs planning |
| 3 | Timer values: idle wipe, pending-open hold, closed-unlatched prompt, evidence timeout | A10 with ACT-10 evidence and tenant policy values | Unknown governing values. Frame samples in Section 3 carry sample status |
| 4 | PIN length, failure counting window, and lockout variance between frame sample counts and BR-15 counts of five and ten | A12 with A13 Compliance Officer | Unknown. BR-15 governs planning under Section 3.2 |
| 5 | Firmware and kiosk software update mechanism, rollback terms, and support end dates | A10 with A17 commercial terms | Unknown per model. Section 2 update row stays Unknown |
| 6 | ADA facility class applicability for the FR-011 count | A13 with A8 review, sponsor confirmation recorded | Unknown. Section 7 count rule carries zero applicability ruling |
| 7 | Device clock skew tolerance and freshness window for queued intents | A10 with A11 and A12 | Unknown. Section 5 freshness row stays Unknown |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark this document Proposed and claim validation for zero rows.

## 9. Traceability

Writers trace the boundary to Rule PHY-RULE-1, physical states PHY-LOCKED through PHY-UNKNOWN, divergence cases DIV-02, DIV-03, DIV-05, DIV-06, and DIV-07, reconciliation steps, signal trust statements, maintenance exit rules, and safe failure defaults in the locker physical and digital state model. Writers trace device duties to DEV-001 to DEV-017 and gateway conversions to IFR-018 in the interface and device requirements catalogue. Writers trace lockout counts to BR-15 and SEC-007, and ADA commissioning duties to A11Y-009 and FR-011. Writers trace the evidence bar to GOV-CONSULT Section 1 with workstream CONS-01. Writers trace SURF-KIOSK ownership to MOD-04 and the MOD-02 device leg in the product surface map. Writers claim zero implementation, zero test execution, and zero hardware validation from a citation.

## 10. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A10-iot-hardware-architect | Initial Phase 07 draft: boundary statement, responsibility matrix, Material 3 large-screen flow and PIN lockout rules, vendor evidence bar, offline Unknowns, ADA pointer, failure modes | |
