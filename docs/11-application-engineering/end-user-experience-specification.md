---
id: APP-ENDUSER
title: LockSys End-User Experience Specification
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A3-product-business-analyst
  - A10-iot-hardware-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "a264d624500ceb3e20cc14763104bfcc0e6eef95"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys End-User Experience Specification (APP-ENDUSER)

Status: Proposed. The Frontend and Accessibility Architect (A8) owns this specification with input from the Product and Business Analyst (A3) and the IoT and Hardware Architect (A10). The Documentation Architect (A0) reviews this specification. No rule in this specification carries Approved status. Writers claim zero implementation evidence and zero test result from this specification.

## 1. Purpose and basis

Writers specify the recipient experience (SURF-03) for the Frontend and Accessibility Architect duties in Phase 07 activity 4: credential delivery, access, pickup and return, support, and privacy. The recipient surface serves ACT-04 (End User) as parcel recipient, renter, borrower, and guest pass holder. ACT-12 (Support Agent) owns assisted recovery cases. ACT-03 (Site Manager) owns site exceptions and manual overrides. A walk-up recipient holds zero account session under IFR-011 and presents a credential at the kiosk surface, and the kiosk service validates the holder through the access validation path. Writers specify the recipient surface duties in this document and leave kiosk screen duties to the kiosk and vendor UI boundary specification named in words in Section 2.

Writers take screen duties from SCR-REC-001 to SCR-REC-011 in the [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS), rendered frames 06 (pickup with expired credential), 08 (rental pricing), 19 (notifications), and 21 (pickup door failed) in the design frame pack, journey steps from UJ-02, UJ-03, and UJ-05 in the [user journeys catalog](../02-business-analysis/user-journeys.md) (UJ-CAT), pricing and metering rules from BR-24 in the [business rules catalog](../02-business-analysis/business-rules-catalog.md) (BIZ-RULES), credential states from SM-CRED and rental states from SM-RENTAL in the [state machine index](../03-domain/state-machines/index.md), interface duties from IFR-011 in the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT), and privacy and accessibility rules from the [security, privacy, safety, and accessibility requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite SCR, BR, IFR, SEC, PRI, and A11Y labels as trace anchors and claim zero implementation from a citation.

Checker note for parallel writers: Phase 07 writers produce sibling documents in the same run. Writers reference sibling Phase 07 documents by title in words and link no sibling Phase 07 file from this specification. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

**Form factor.** Writers design responsive web and PWA behaviour for this surface. The native application form stays Proposed pending DEC-P00-01 (PWA-first). Writers design zero native-only behaviour in this specification.

**Evidence rule.** Rule PHY-RULE-1 in the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) governs each door screen in this specification: credential acceptance records an attempt, and sensor or inspection evidence records an outcome. The screen states "credential accepted" after validation, "command submitted" after issue, "device acknowledged" after acknowledgement, "door observed open" after the hardware report, and "pickup recorded" after closure plus empty occupancy confirmation. No screen states "opened" or "completed" on credential acceptance alone (BR-19, SM-PARCEL).

## 2. Invitation and notification entry (SCR-REC-001, SCR-REC-006, SCR-REC-009)

Table 1 states each entry path into the recipient surface. A push payload, an email link, and a deep link carry record identifiers with zero PIN, QR payload, or guest pass secret (PRI-001). The credential value sits behind the wallet gate in Section 4.

| Entry | Trigger | Screen on arrival | Expired entry state |
|---|---|---|---|
| Account activation notice | Tenant admin or platform issuance (FR-077) | SCR-REC-001 shows account identity and MFA method choice | LDG, ERR, EXP (link expired), DEN states apply. An expired link routes the holder to the support path in Section 10. |
| Parcel pickup notice | Deposit recorded under SM-PARCEL (Section 5) | SCR-REC-006 shows site and compartment in text, hold expiry in text, and the credential behind the wallet gate | EXP state shows the credential expiry in text and the recovery path in Section 9 |
| Rental notices | Term, renewal, expiry, and overdue thresholds under SM-RENTAL | SCR-REC-009 shows notice type in text (renewal, expiry, overdue, return), deadline, and next action | EXP state keeps the deadline and the extension or support action in text |
| Notification inbox entry | Platform notification record | The inbox entry names parcel, compartment, or rental identity in text with a text state label (NEW, ACTION, INFO in frame 19 wording) | A sent notification proves zero physical step. Pickup completes on hardware evidence, and zero notice proves it. |

## 3. Identity verification (SCR-REC-001, SCR-REC-004)

Writers state four identity duties. Identity verification gates account activation, credential display, and assisted recovery. Each gate records the verification outcome on the platform record.

1. **Account activation.** The holder activates the account and enrols MFA at SCR-REC-001. The MFA method choice includes TOTP where the tenant enables TOTP (FR-077). Channel choice reads tenant policy. Writers hold the enrolment channel values as tenant configuration.
2. **Activation mismatch.** SM-CRED blocks activation on an identity mismatch, records the mismatch, and routes the holder to ACT-12 support. The screen shows the blocked state in text with zero credential value.
3. **Wallet gate.** The holder confirms identity at the wallet gate before the surface renders a PIN value. The surface renders zero credential value before the gate passes (A11Y-007, SEC-CAT wallet rule). The QR image label states purpose, locker identity, expiry, and the PIN text alternative (A11Y-007).
4. **Support verification.** ACT-12 verifies the holder on an approved channel before a replacement credential issues (SM-CRED, PROC-09). The holder shares zero code with support contact, and support sends zero code by voice (frame 06 wording). The holder quotes record references: parcel identity, compartment identity, and case identity where a case exists.

## 4. Credential delivery and retrieval (SCR-REC-004, SCR-REC-006)

SM-CRED in the [credential lifecycle machine](../03-domain/state-machines/credential-lifecycle.md) owns credential states: IssuedInactive, Active, PresentedAwaitingOutcome, LockedOut, LostReported, Revoked, Expired, Discharged. Table 2 states the delivery duties per state group.

| State group | Screen duty |
|---|---|
| IssuedInactive to Active | The holder activates the credential at the recipient surface or kiosk after identity confirmation. Activation requires an identity match, tenant policy allowance for the credential type, and an unexpired credential (SM-CRED). |
| Active (wallet) | SCR-REC-004 shows compartment identity, QR image with text label, PIN behind the wallet gate, and expiry in text. The holder reveals or hides the PIN. Reveal state announces in text (A11Y-007). The holder downloads or prints the credential where the tenant allows download or print. |
| PresentedAwaitingOutcome | The pickup ladder in Section 5 shows each step in text. The credential stays undischarged pending the hardware outcome. Discharge occurs at confirmed retrieval for a single-use credential. |
| LockedOut | Five failed presentations lock the credential for 30 minutes. Ten failed presentations revoke the credential. A successful presentation resets the failure counter (SEC-007, BR-15). The screen shows lock state and lock expiry in text with zero credential value. The counter value after the lockout window reads Unknown (SM-CRED). |
| LostReported to Revoked | A loss report records channel, reporter, and time. Revocation runs before each replacement issue. Revoked carries zero reactivation path (BR-14). Each replacement carries a new identity as a new record. |
| Expired, Discharged | Expired and Discharged close the record with zero exit. A fresh issue creates a new record. Section 9 states the recovery path. |

**Credential types.** PIN and QR credential delivery sit in scope for the recipient surface. RFID badge and guest pass presentation occur at the kiosk and device readers under the kiosk boundary. A guest pass scopes to one compartment, carries a time limit in text, notifies the host at issuance, and logs each use with holder and compartment identity (SEC-008). Guest duration reads Unknown, and tenant configuration owns the value (BR-17).

**Biometric presentation.** SM-CRED lists biometric presentation where a device profile supports the type. Writers hold biometric approval as Unknown. The surface presents a biometric path zero times until a tenant approval record and a device profile record both exist for the model. Biometric template storage location reads Unknown pending the security decision, and writers assume zero raw biometric storage in the platform (SM-CRED, owner Compliance Officer function (A13) with Security Engineer). Supported credential types per device model and firmware read Unknown per model (owner A10 through the device profile record).

## 5. Pickup flow (SCR-REC-006, SCR-REC-007)

Entry: the pickup notice in SCR-REC-006 or the kiosk pickup path. Frame 06 renders the expired credential variant of this flow. Table 3 states the ladder from SM-PARCEL. Each step names compartment identity in text.

| Ladder step | Screen wording | Evidence shown |
|---|---|---|
| Credential accepted | "Credential accepted for Locker L-08" | Compartment identity in text and credential expiry where the credential belongs to the holder view |
| Command submitted | "Command submitted" | Command reference and issue time |
| Device acknowledged | "Device acknowledged" | Acknowledgement beside the command reference. Acknowledgement proves zero door fact. |
| Door observed open | "Door observed open" | Door report reference for the assigned compartment |
| Parcel removed, door closed by recipient | "Parcel removed and door closed" | Recipient action after the open report. The recipient removes the parcel and closes the door. |
| Empty occupancy confirmed | "Empty occupancy confirmed" | Occupancy report reference with the empty value in text |
| Pickup recorded | "Pickup recorded" | Completion record joining compartment and correlation identities. SM-CRED discharges a single-use credential at this point. A survey prompt triggers under FR-027. |

The recipient continues, reports a fault, or opens the support path from each step. A denial state (DEN) covers an invalid or revoked credential with zero door command. An expired state (EXP) covers an expired credential and routes to Section 9. A partial state (PART) lists completed and failed steps in text.

## 6. Return flows (SCR-REC-005, SCR-REC-009)

**Rental return.** At term end or on voluntary return, the holder removes contents and closes the door. The platform records release on door-closed plus empty occupancy reports, or on an ACT-03 inspection record where device reports fail (SM-RENTAL EndedReleased). The screen shows release state, metering closure, and the settlement handoff in text. Damage found at return inspection records photos, holds the settlement line for ACT-03 disposition, and shows the held state in text from the damage record.

**Active rental management.** SCR-REC-005 shows term dates, metering summary from Section 8, and renewal and expiry notices in text. The holder extends the rental where the rule allows, views notices, and opens the credential for term access. Extension states charge and term end in text before confirmation.

**Parcel return notice.** Return-to-sender collection runs as an operator task in the operator application specification. The recipient surface shows the overdue and return notices in text with deadline and next action. The recipient surface completes zero return step.

**Asset loan confirmation.** SCR-REC-008 confirms an IT asset loan on a second channel with asset identity, loan period, and return instruction in text. The holder acknowledges the loan and views the return reminder. Writers state asset check-in duties at the kiosk boundary and in office oversight screens, and state zero check-in completion from the recipient confirmation screen.

## 7. Rental booking (SCR-REC-002, SCR-REC-003)

Entry: recipient home or the kiosk rental handoff. The holder states size, duration, and charging need. The platform auto-assigns a compartment (FR-012 to FR-016). Table 4 states the booking duties.

| Step | Screen duty |
|---|---|
| Request (SCR-REC-002) | Size choices, duration choices, and charging need in text. Price and term appear before payment confirmation. A no-match result shows the denied state in text with zero compartment invented. |
| Payment and subscription bind (SCR-REC-003) | Price, term, payment redirect state, and pending-payment state in text. Assignment holds pending payment (PART) inside a tenant-configured window. The window value reads Unknown, and tenant configuration owns the value (SM-RENTAL). |
| Confirmation (SCR-REC-004) | Compartment identity, credential delivery under Section 4, and expiry in text. |
| Duplicate start | The platform holds one active assignment per request correlation ID and rejects a duplicate start from a second surface (SM-RENTAL, EX-05). The screen shows the recorded outcome for the request. |

Writers keep tenant subscription screens apart from locker rental screens in names and records (UJ-CAT cross-journey rule). A subscription bind for reservation rights and a locker rental payment stay separate records on screen.

## 8. Pricing transparency and metering tension (SCR-REC-002, SCR-REC-005)

Frame 08 renders the rental fee breakdown. Writers take pricing rules from BR-24 in BIZ-RULES, MOD-15 pricing plans, MOD-10 billing, and PROC-12 settlement. Table 5 states the breakdown duties. Each line carries a source label in text beside the amount.

| Breakdown line | Frame 08 example | Source rule |
|---|---|---|
| Base charge | Base: 2 days at daily rate, $6.00 in frame 08 | Rate value carries an Assumption label in design frames. Production rates come from the MOD-15 plan record for the tenant. |
| Size uplift | Space size uplift (L), $1.00 | Plan rule MOD-15. Value carries an Assumption label in design frames. |
| Overdue charge | Overdue: 1 day at overdue rate, $3.00 | Overdue rate from tenant policy. Grace window reads Unknown, and tenant policy owns the value. |
| Total due | Total due now, $10.00 sample total | The screen states the total in text before payment confirmation. Custom payment processing stays at the provider, and the provider charges the renter (frame 08). |

Writers trace the breakdown accuracy duty to KPI-09 in the business KPI model and the settlement handoff to PROC-12. Settlement steps on screen read: return items, door-closed plus empty evidence ends custody, the system meters the stay, the invoice records the breakdown (frame 08).

**Metering tension flag (open).** PROC-06 step 2 starts metering at payment bind. BR-24 starts metering at the confirmed rental start and stops metering at confirmed return or expiry release. SM-RENTAL records the trigger as Unknown pending a ruling. The Finance Lead with the Domain Expert owns the ruling. The pricing screen shows the tension flag in text beside the metering summary: "Metering start: open tension. Finance Lead rules before build." (frame 08 wording, adapted). The screen states each charge line from the platform breakdown record and derives zero charge from an unset trigger in this specification.

## 9. Expired and invalid credential recovery (SCR-REC-006, SCR-REC-010)

Frame 06 renders the expired credential variant. The holder sees: credential expired at a stated time, compartment stays closed and zero door opened, parcel identity, compartment identity, credential expiry, and parcel state still in the compartment with pickup incomplete. Table 6 states the recovery duty per credential state.

| Credential state | Screen message duty | Next action |
|---|---|---|
| Expired | Expiry time in text, compartment closed, pickup incomplete | Contact support. Quote parcel identity and compartment identity. Support verifies identity, then sends a new credential. Use the new credential at the compartment. |
| Revoked (lost) | Revoked state in text with zero credential value | Report loss at SCR-REC-010. Revocation precedes replacement (Section 4). ACT-03 approval supports a replacement where the assignment stays live. |
| LockedOut | Lock state and lock expiry in text | Wait for window end or contact support. Five failures lock for 30 minutes under SEC-007. |
| Discharged | Discharged state in text | A second pickup under the same assignment needs a fresh credential issue. Support opens the replacement path. |

Support contact values (phone number, hours, channels per tenant template) come from the tenant record. Frame 06 values carry sample labels in design review. Writers set zero contact value in this specification. The holder shares zero code with support contact, and support sends zero code by voice.

## 10. Door-failed recovery (SCR-REC-007, SCR-REC-010)

Frame 21 renders the halted pickup (SCR-REC-012 in the frame pack appendix numbering). The screen title reads pickup halted. The holder sees the door alert in text ("Door did not open. Locker L-08 stayed closed. No parcel moved. Pickup incomplete." in frame wording) and an evidence table: credential accepted, command acknowledged then expired, door closed and latched, parcel still in the compartment. Tags in the frame cite EX-03 and SM-DOOR. Table 7 states the recovery path.

| Step | Duty |
|---|---|
| 1. Request fresh credential | The holder requests a new credential from support (Section 9) or reports the fault at SCR-REC-010. |
| 2. Technician check | A technician checks the compartment under a work order. The compartment stays out of assignment during repair (SM-MAINT). |
| 3. Fresh command after clearance | A new command issues under a new correlation identity after fault clearance. Zero repeated command issues against the faulted door. |
| 4. Completion on evidence | Pickup completes on door-closed plus empty occupancy reports. Credential acceptance alone completes zero pickup. |

The support case opens at submit (PART state). Disposition stays with ACT-12 and ACT-03 (SCR-REC-010).

## 11. Support paths (SCR-REC-010)

Entry: SCR-REC-006, SCR-REC-007, SCR-REC-009, or recipient home. Table 8 states the support duties.

| Action | Screen duty |
|---|---|
| Report damage | Report type, linked parcel or rental record, and damage description in text. The platform preserves deposit and pickup evidence for disposition (FR-030 class). |
| Report lost credential | Report type and linked record. The action requests credential revocation under Section 4. |
| Contact support | Each contact action names the target record in the visible label (parcel identity, compartment identity, or case identity). The action carries the correlation reference where a door step failed. |
| Case state | After submit the screen shows the case identity. The holder views case state in text. ACT-12 owns customer communication and ACT-03 owns site disposition. |

## 12. Privacy notices (SCR-REC-001 to SCR-REC-011)

Writers state one privacy notice duty per screen group. Each notice screen (SCR-REC-001 activation, SCR-REC-004 wallet, SCR-REC-006 pickup notice, SCR-REC-009 notices) shows the data classes on the screen, the purpose, and the retention pointer in text. Table 9 states the notice content.

| Screen group | Data shown | Retention pointer |
|---|---|---|
| Activation and wallet | Account identity, credential type, compartment identity, expiry. Zero credential value renders before the wallet gate. | Parcel, rental, credential, and audit records persist under the retention schedule for the record class. Period values read Unknown (PRI-002, BR-21, owner A13). |
| Pickup and rental notices | Parcel or rental identity, compartment identity, site name in text, notice deadline, contact channel reference. Push and deep link payloads carry identifiers with zero secrets (PRI-001). | Notice and credential use records persist under the parcel and rental schedules. Period values read Unknown. |
| Pricing and history | Price lines, payment reference with zero raw card data at the platform (PRI-001, PRI-006), past rental, pickup, and loan records per lifecycle (SCR-REC-011) | Billing and rental records persist under the billing and rental schedules. Period values read Unknown. |
| Support reports | Report type, linked record identity, case identity, contact channel entered by the holder | Case records persist under the support schedule. Legal hold blocks disposal past period end (PRI-003). Disposal with zero schedule entry stays blocked for the class (PRI-002). |

Provider flows (payment provider, email delivery, SMS delivery) require a data flow review per provider before integration work starts (PRI-006). Contract terms, subprocessor lists, and provider log retention read Unknown per provider. Naming a provider approves zero data flow. The notice states the Unknown values as Unknown and claims zero retention period, zero certification (PRI-007), and zero provider term in this specification.

At the kiosk, session data wipes at completion, timeout, and return to the attract screen (PRI-008). The recipient surface states the wipe duty on kiosk handoff screens in text where the holder continues a task at the kiosk.

## 13. Accessibility duties per screen

Writers apply the A11Y rows in SEC-CAT to each recipient screen. Writers test to the WCAG 2.2 AA candidate with zero compliance claim pending the C-71 ruling (A11Y-001). Defect OD-07 (input border contrast) stays open against A11Y-005. Table 10 states the duty per screen group.

| Screen group | Accessibility duty |
|---|---|
| SCR-REC-001 activation | Keyboard operation with visible focus (A11Y-002). Field errors beside the affected input and linked to the input label (A11Y-004). Plain language for holders with low digital confidence (A11Y-010). |
| SCR-REC-002, SCR-REC-003 booking and payment | Size, duration, price, term, and expiry in text at 200 percent font scaling with zero truncation (A11Y-006). Targets measure at least 48 by 48dp (A11Y-006). |
| SCR-REC-004 wallet | QR image label states purpose, locker identity, expiry, and the PIN text alternative. PIN reveal action states reveal or hide state. Zero credential value renders before the wallet gate (A11Y-007). |
| SCR-REC-005 active rental | Term dates, metering summary, and notice types in text with zero colour-only state (A11Y-004). |
| SCR-REC-006 pickup notice | Site and compartment in text, and zero location information in a map image alone (UJ-02 accessibility note). Expiry in text at 200 percent scaling. |
| SCR-REC-007 pickup ladder | Each ladder step announces the result in text for screen reader users (A11Y-007). Status text follows sensor reports with zero colour-only state. |
| SCR-REC-008 loan confirmation | Asset identity, loan period, and return instruction in text sentences (A11Y-010). |
| SCR-REC-009 notices | Notice type, deadline, and next action in text. Zero notice relies on colour alone (A11Y-004). |
| SCR-REC-010 support report | Each action names the target record in the visible label. Field errors beside the affected input (A11Y-004). Plain language steps for low digital confidence paths (A11Y-010). |
| SCR-REC-011 history | Record outcome per lifecycle in text. Filter state holds across updates (A11Y-003). |

Cross-screen duties apply to each row: realtime updates preserve focus, sort, filter values, and open dialog state, and a disconnect names the disconnect time and stops value patching (A11Y-003). Each action names the target record in the visible text label (A11Y-004).

## 14. Session and API dependencies

The platform scopes the account session to the owning tenant and the customer actor record under IFR-011. Common REST rules IFR-001 to IFR-009 apply to each call. Token lifetimes read Unknown (SEC-010). The locker credential lifecycle (Section 4) stays separate from account session refresh. A walk-up recipient holds zero account session, and the kiosk service authenticates with a device-bound credential while the holder validates through the presented credential (IFR-011). Table 11 states the screen dependencies.

| Screen | API dependency | Permission rule |
|---|---|---|
| SCR-REC-001 activation | Account activation and MFA enrolment (FR-077) | Holder identity match under Section 3 |
| SCR-REC-002, SCR-REC-003 booking | Rental request, assignment, payment bind (FR-012 to FR-016, FR-050) | Customer scope for the session tenant |
| SCR-REC-004 wallet | Credential delivery read (FR-018, FR-019) | Holder binding and wallet gate under Section 3 |
| SCR-REC-006, SCR-REC-007 pickup | Notice read, credential validation, door command path (FR-025 to FR-028, IFR-018) | Tenant, assignment, credential, and expiry validation before command issue |
| SCR-REC-009 notices | Notice list with cursor paging (IFR-006) | Holder scope for the session tenant |
| SCR-REC-010 support | Support case create (FR-030 class) | Holder identity for the linked record |

## 15. Open values

| Item | Status | Owner |
|---|---|---|
| Native form against PWA-first delivery (DEC-P00-01) | Proposed, pending decision | Product Owner with sponsor |
| Biometric approval, template storage, and processing model | Unknown. Section 4 states the zero-presentation rule. | Compliance Officer function (A13) with Security Engineer |
| Supported credential types per device model and firmware | Unknown per model | A10-iot-hardware-architect through device profile records |
| Guest pass duration | Unknown, tenant configuration owns the value | Compliance Officer function (A13) |
| Metering start trigger | Unknown. PROC-06 payment bind against BR-24 confirmed rental start. Section 8 states the flag duty. | Finance Lead with Domain Expert |
| Rental grace, renewal windows, failed renewal handling, pending-payment window | Unknown, tenant policy owns values | Finance Lead with Product Owner |
| Parcel hold, reminder, grace, and auto-return timing on notices | Contradictory: 72 hours against 7 days. Writers hard-code neither value. Notice deadlines come from the platform record. | Domain Expert with Product Manager |
| Retention periods per record class and legal hold authority | Unknown (PRI-002, PRI-003) | Privacy and Compliance Specialist (A13) |
| Provider contract terms per named provider | Unknown (PRI-006) | A13 with integration architect |
| Governing WCAG version | Contradictory per C-71. Writers test to the WCAG 2.2 AA candidate with zero compliance claim. | Sponsor with QA (A14) |
| Lockout counter value after window expiry | Unknown past the BR-15 counts of 5 and 10 | Compliance Officer function (A13) |
| Support contact values and hours | Tenant record owns values. Frame values carry sample labels. | Product Owner |

## 16. Evidence and status note

Writers mark each rule Proposed at issue on 2026-12-15. Test evidence for this specification: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace Section 2 to SCR-REC-001, SCR-REC-006, SCR-REC-009, and PRI-001. Writers trace Section 4 to SCR-REC-004, SM-CRED, SEC-006 to SEC-008, and A11Y-007. Writers trace Section 5 to SCR-REC-007, SM-PARCEL, and BR-19. Writers trace Section 7 to SCR-REC-002, SCR-REC-003, and SM-RENTAL. Writers trace Section 8 to BR-24, MOD-15, MOD-10, PROC-12, and KPI-09. Writers trace Section 9 to frame 06, SM-CRED expiry and revocation states, and SEC-007. Writers trace Section 10 to frame 21, EX-03, and SM-DOOR. Writers trace Section 12 to PRI-001 to PRI-003, PRI-006, and PRI-008. Writers trace Section 13 to A11Y-001 to A11Y-010.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 07 draft: invitation entry, identity verification, credential wallet, pickup ladder, return flows, rental booking, pricing transparency, metering tension flag, credential recovery, door-failed recovery, support paths, privacy notices, accessibility duties | Pending A3, A10, and A0 review |
