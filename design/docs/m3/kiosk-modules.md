---
id: DS-M3-KIOSK-MODULES
title: Material 3 Kiosk Module Functionality
status: draft
owner: A10-iot-hardware-architect
reviewers:
  - A8-frontend-accessibility-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "a264d624500ceb3e20cc14763104bfcc0e6eef95"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - WCAG 2.2
  - ISO/IEC/IEEE 42010
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Material 3 Kiosk Module Functionality

Owner: A10-iot-hardware-architect. Status: Proposed. This document exhausts kiosk design by module, service flow, page sequence, device signal, failure branch, and office handoff. Canonical screen IDs stay unchanged from [screen-inventory.md](../screen-inventory.md). Local codes such as K-005.P3 name a page variant inside a canonical screen or a provisional module page and mint no new SCR ID. Writers claim no vendor capability, hardware validation, approval, implementation, or test evidence.

Sources: [end-to-end kiosk design](../../../docs/05-projects/locksys/11-end-to-end-system-design/06-kiosk-design.md), [kiosk vendor boundary](../../../docs/11-application-engineering/kiosk-and-vendor-ui-boundary.md), [frontend security and session model](../../../docs/11-application-engineering/frontend-security-and-session-model.md), [offline and error state model](../../../docs/11-application-engineering/offline-and-error-state-model.md), [device command protocol](../../../docs/09-hardware/device-command-protocol.md), [MQTT contracts](../../../docs/09-hardware/mqtt-topic-and-payload-contracts.md), [physical safety](../../../docs/09-hardware/physical-safety-and-emergency-access.md), and the 15 [module files](../../../docs/05-projects/locksys/modules/access-credentials.md).

## 1. Kiosk system model

One kiosk unit binds to one facility hierarchy record and one locker bank. LockSys owns credential validation, assignment, guidance content, door command issue, session rules, display wording, and evidence records. Vendor kiosk software renders each screen per model. Controller firmware actuates doors and reports door, latch, occupancy, tamper, battery, and firmware facts. Tenant operator owns placement, power, network, and first line response.

| Concern | LockSys platform | Vendor kiosk software | Controller firmware | Tenant operator |
|---|---|---|---|---|
| Attract content and tenant branding | Configuration and content payload | Renders welcome and service choices | None | Site placement and power |
| Credential capture | Validation decision and lockout record | Keypad, scanner, tap zone, audio prompt rendering | Presents reader and keypad signals | Physical access to bank |
| Assignment and guidance | Assignment record and named compartment | Renders guidance panes | Executes one command for one compartment | Keeps adjacent compartments accessible |
| Door cycle | Evidence join and completion record | Shows strongest observed step | Actuates and reports door, latch, occupancy, tamper | First line response |
| Payment | Provider boundary state and receipt reference | Payment touch flow where equipped | None | Payment device placement where equipped |
| Fault and maintenance | Exception, work order, freeze, audit | Fault banner and help action | Reports fault signals | Technician repair and verification |
| Updates | Version records and release gates | Software delivery per model | Firmware delivery per model | Maintenance window and power |

Controlling rule PHY-RULE-1 governs every kiosk page: a valid credential, a sent command, and a controller acknowledgement record attempts. Sensor reports and inspection records record outcomes. The display renders only the strongest observed step: credential accepted, command submitted, acknowledged, door observed, item placed or removed, door closed, occupancy confirmed, recorded.

## 2. Session lifecycle and page anatomy

| Phase | Page variants | Entry | Exit | Data cleared |
|---|---|---|---|---|
| Attract | K-001.P1 attract, K-001.P2 language select, K-001.P3 accessibility entry | Idle display | Holder chooses a service | No holder data exists |
| Authenticate | K-002.P1 PIN status, K-002.P2 keypad, K-003.P1 QR frame, K-003.P2 RFID tap zone, K-003.P3 guest panel, K-003.P4 biometric where equipped | Service choice | Grant, denial, lockout, revoke, or timeout | PIN digits clear on submit, clear key, completion, lockout, timeout |
| Task setup | K-004.P1 size and duration, K-004.P2 summary and payment, K-005.P1 assignment code, K-007.P2 asset offer, K-009.P2 clearance result | Valid presentation or assignment code | Assignment, payment state, or denial | Assignment context stays only inside the session |
| Guidance | Named compartment pane, door instruction pane, progress ladder | Assignment record exists | Door observed or fault | Compartment context stays visible until completion or wipe |
| Door cycle | K-005.P3 deposit ladder, K-006.P3 pickup ladder, K-007.P3 checkout door pane, K-008.P2 check-in door pane, K-009.P3 evidence confirmation, K-010.P2 rental access ladder | Command accepted | Closed plus occupancy evidence, fault, or timeout | Holder session wipes at completion |
| Completion | Receiptless contact pane, confirmation pane, survey prompt where parcel pickup states it | Joined evidence complete | Privacy clear or timeout | Credential and contact values clear |
| Fault | Fault banner, support pane, attendant request | Divergence, jam, tamper, offline, timeout | Attendant ownership or fresh attempt | Personal data suppresses, compartment context may remain |
| Timeout | K-011.P1 countdown warning, K-011.P2 privacy clear, K-011.P3 offline denial | Idle timer or offline validation failure | More time within policy or attract screen | All holder session data clears |
| Attendant | K-011.P4 attendant sign in, K-011.P5 attendant panel, K-011.P6 override reason dialog | Help action plus staff credential | Override logged, fault routed, or timeout | Attendant panel clears at timeout |

Global header on every task page: bank and site identity, service name, session timer, language state, high contrast toggle, audio state where equipped, and Get help action. Global footer on task pages: Back where safe, Cancel session, and support contact. No page depends on hover. Every target measures at least 48 by 48dp.

## 3. Command and evidence lifecycle

| Stage | Platform or controller fact | Kiosk wording | Rule |
|---|---|---|---|
| Issue | Authorization and command record with commandId, idempotencyKey, correlationId, issuedAt, expiresAt, schemaVersion | Command submitted | One business intent reuses one idempotency key. Retries reuse commandId. Expired commands never execute. |
| Publish | Gateway publishes to one controller topic at the class QoS | Command submitted | Retained command publishes are rejected. Zero direct holder to controller path exists. |
| Ack | Controller accepts or rejects one commandId | Acknowledged | Ack proves receipt and acceptance only. Ack proves zero door fact. |
| Evidence | Door, latch, occupancy, tamper, battery, or reader reports join by correlationId and compartment identity | Door observed, occupancy reported, fault held | Completion needs the full evidence set for the step. Partial evidence holds the step incomplete. |
| Complete | Joined evidence matches the required direction | Deposit recorded, pickup recorded, custody recorded, rental accessed | Holder confirmation alone completes zero steps. |
| Reject or expire | Rejected, expired, duplicate, or offline outcome recorded | Denied, expired, offline, or fault text with next action | Human authorizer issues a fresh command with new identifiers where the step stays valid. |
| Dedup | Controller dedups on commandId. Platform dedups on commandId, idempotencyKey, and eventId | No second completion | Duplicate delivery returns the recorded outcome and actuates zero second time. |

Device topics stay Proposed: `cmd/{commandType}`, `evt/ack`, `tel/door`, `tel/occupancy`, `tel/firmware`, `status`, and `status/heartbeat` under the tenant and device namespace in [MQTT contracts](../../../docs/09-hardware/mqtt-topic-and-payload-contracts.md). Per model payload support, secure clock, sequence numbers, dedup storage, ack deadlines, and evidence timeouts stay Unknown until a device profile record states them.

## 4. Module relevance index

| Module | Kiosk relevance | Canonical or provisional pages | Office handoff |
|---|---|---|---|
| MOD-01 Tenants | Direct presentation only | SCR-KIOSK-001 attract branding, language, bank identity | Office SCR-OFF-004 branding and language configuration |
| MOD-02 Facilities | Direct | SCR-KIOSK-001 bank identity, SCR-KIOSK-004 choices, SCR-KIOSK-011 device unavailable and offline states | SCR-OFF-006, SCR-OFF-007, SCR-OFF-008, SCR-OFF-011, SCR-OFF-024 |
| MOD-03 Assignment Engine | Direct | Assignment result panes inside SCR-KIOSK-004, SCR-KIOSK-005, SCR-KIOSK-007, SCR-KIOSK-009, SCR-KIOSK-010 and provisional key pages | SCR-OFF-013, SCR-OFF-022 |
| MOD-04 Access and Credentials | Direct | SCR-KIOSK-002, SCR-KIOSK-003, SCR-KIOSK-012 | SCR-OFF-018, SCR-OFF-025 |
| MOD-05 Parcels | Direct | SCR-KIOSK-005, SCR-KIOSK-006 | SCR-OFF-013 parcel pages, SCR-OFF-012, SCR-OFF-021 |
| MOD-06 IT Assets | Direct | SCR-KIOSK-007, SCR-KIOSK-008 | SCR-OFF-014 |
| MOD-07 Evidence | Direct and restricted | SCR-KIOSK-009 | SCR-OFF-015, SCR-OFF-016 |
| MOD-08 Keys | Direct, provisional pages | KIOSK-MOD08.P1 to KIOSK-MOD08.P5 | OFF-013.KEY1 to OFF-013.KEY8 |
| MOD-09 Rentals | Direct with subject conflict stated | SCR-KIOSK-004, SCR-KIOSK-010 | SCR-OFF-009, SCR-OFF-020, SCR-OFF-022 |
| MOD-10 Billing | Direct payment step only | Payment panes inside SCR-KIOSK-004 | SCR-OFF-009, SCR-OFF-020, SCR-OFF-026 |
| MOD-11 Maintenance | Direct fault and attendant support | SCR-KIOSK-011, fault overlays, attendant panel | SCR-OFF-017, SCR-OFF-027, SCR-OFF-012 |
| MOD-12 Notifications | Consumes outcomes only | Receiptless contact panes, guest host notice state | OFF-NOT.P1 to OFF-NOT.P7 |
| MOD-13 Identity | Staff sign in only | Attendant sign in inside SCR-KIOSK-011 | SCR-OFF-001, SCR-OFF-005, SCR-OFF-028 |
| MOD-14 Integrations | Device gateway status only | Device unavailable and offline overlays | SCR-OFF-029 |
| MOD-15 Pricing | Published price display only | Price and duration panes inside SCR-KIOSK-004 | SCR-OFF-020, pricing pages in office modules doc |

## 5. MOD-01 Tenants at kiosk

Function: render tenant presentation, language options, terms entry, and bank identity. No tenant administration occurs at kiosk.

| Page | Layout | Data shown | Actions and rules |
|---|---|---|---|
| SCR-KIOSK-001.P1 Attract | Full screen surface, tenant mark, bank and site name, three service cards | Tenant brand from MOD-01, site and bank identity, service choices in text | Touch starts a session. No credential value shows. |
| SCR-KIOSK-001.P2 Language select | Language chips in header or first pane | Available languages from tenant configuration | Raise selected language in text and audio where equipped. |
| SCR-KIOSK-001.P3 Accessibility entry | High contrast toggle, audio activation instruction | Toggle state in text, audio provision Unknown per model | Toggle resets at privacy clear. Audio mirrors screen text and speaks zero PIN digits. |

Handoff: office SCR-OFF-004 owns branding, flags, SLA, export, suspend, and deletion. Open decision: localization administration stays later scope.

## 6. MOD-02 Facilities and device leg at kiosk

Function: bind the unit to one bank, show only that bank, filter assignments to reachable and compliant compartments, and state device availability honestly.

| Page | Layout | Data and actions | Failure branch |
|---|---|---|---|
| SCR-KIOSK-001.P4 Bank identity | Header strip under attract title | Site, zone, bank name in text | Device unavailable banner when binding record is missing |
| SCR-KIOSK-004.P1 Rental choices | Size, duration, charging, and accessible locker options | Only compartments the assignment record permits | No matching compartment denial with attendant help |
| SCR-KIOSK-011.P7 Device unavailable | Full pane banner | Bank identity, last platform contact where known, support action | Offline denial, zero completion claim |
| Attendant device pane | Bank, controller, firmware where profile reports it, last heartbeat | Mark unavailable and request work order actions | Unknown values stay Unknown |

Signals: heartbeat, door, latch, occupancy, tamper, firmware, battery where reported. Retained values show stale flags and publish times, never current facts after disconnect.

## 7. MOD-03 Assignment Engine at kiosk

Function: show the one assigned compartment, the constraint result, and the next physical instruction. The kiosk never presents a candidate browser for parcels, assets, evidence, or keys. Rental choice filters options before assignment.

| Flow input | Assignment result pane | Rules shown to holder | Office evidence |
|---|---|---|---|
| Parcel size and assignment code, FR-012 | SCR-KIOSK-005 named compartment | Size match stated, closest zone preference stays platform side | SCR-OFF-013 candidate explanation and audit event |
| Asset battery and charging need, FR-013 | SCR-KIOSK-007 offered asset and compartment | Battery value in text where reported, maintenance exclusions platform side | SCR-OFF-014 loan record |
| Evidence security level, FR-014 | SCR-KIOSK-009 cleared compartment | Clearance result in text, zero custody content on denial | SCR-OFF-015 custody event |
| Subscription or day use, FR-015 and FR-016 | SCR-KIOSK-004 summary or SCR-KIOSK-010 access pane | Term, expiry, compartment identity in text | SCR-OFF-022 oversight |
| Manual override, FR-017 | Attendant panel only | Reason required, door state before and after, holder notice state | SCR-OFF-022 dual audit pair |

Failure branches: no matching compartment, maintenance exclusion removes every candidate, security mismatch denial, expired reservation, and wrong compartment door report. Wrong compartment report blocks completion, keeps item state unchanged, and alerts Site Manager with both identities.

## 8. MOD-04 Access and Credentials at kiosk

Function: capture one presentation, validate it online under the access flow, show attempts and lockout honestly, and never echo secret values.

| FR | Kiosk pages | Holder action | Validation and display rule | Failure branch |
|---|---|---|---|---|
| FR-018 PIN | SCR-KIOSK-002.P1 status pane, SCR-KIOSK-002.P2 keypad | Enter digits on screen or tactile pad, Clear, Submit | Masked dots only, zero digit echo, 200 ms target, access event logged | Wrong PIN counter, lockout, revoke, offline denial |
| FR-019 QR | SCR-KIOSK-003.P1 scanner frame | Hold phone or print steady in frame | JWT validation target 200 ms, frame and text guidance, event logged | Scan failure prompt, expired code, denied code |
| FR-020 RFID | SCR-KIOSK-003.P2 tap zone | Tap card at marked zone | Tag validation target 200 ms, tap action spoken where audio exists | No read prompt, denied tag, revoked tag |
| FR-021 Biometric | SCR-KIOSK-003.P4 reader pane where equipped | Present sample at reader | Validation target 500 ms, event logged, fallback to PIN, QR, or RFID after failure | Reader unavailable, template storage Unknown |
| FR-022 Brute force | SCR-KIOSK-012 and K-002.P3 lockout pane | Correct presentation after lockout expires | 5 failures lock 30 minutes, 10 revoke, success resets counter, alerts sent | Locked pane shows remaining rule in text and Get help |
| FR-023 Guest | SCR-KIOSK-003.P3 guest panel | Present temporary guest credential | One compartment scope, time window, host notice, access logged | Expired guest, wrong compartment, host not notified state |
| FR-024 Revocation | Denial pane inside SCR-KIOSK-002 and SCR-KIOSK-003 | Present another valid credential or seek help | Revoked credential denied instantly, sessions terminated platform side, zero reactivation | Revoked text with zero credential detail |

Page decomposition: K-002.P1 PIN amount and masked dots, K-002.P2 keypad, K-002.P3 validation progress, K-002.P4 wrong attempt banner, K-003.P1 QR scan frame, K-003.P2 RFID tap zone, K-003.P3 guest scope card, K-003.P4 biometric reader pane, K-012.P1 lockout card, K-012.P2 revocation denial. PIN length, counting window, reuse, and factor rules stay recorded in MOD-04 open decisions.

## 9. MOD-05 Parcels at kiosk

### 9.1 Deposit

| Step | Page | Holder sees and does | Evidence required before next claim | Branch |
|---|---|---|---|---|
| 1 | SCR-KIOSK-005.P1 service and courier authentication | Courier credential prompt | Valid courier presentation under MOD-04 | Denial returns to authentication |
| 2 | SCR-KIOSK-005.P2 assignment code | Scan QR or type assignment code | Pre-registration match under FR-025 and assignment under FR-026 | Invalid code, expired code, no locker |
| 3 | SCR-KIOSK-005.P3 named compartment | Locker identity before door movement | Assignment record and command submitted | Wrong compartment guidance stays named |
| 4 | SCR-KIOSK-005.P4 door cycle | Place parcel after door observed open, close door | Door closed plus occupied report | Jam, mismatched occupancy, timeout holds unconfirmed |
| 5 | SCR-KIOSK-005.P5 confirmation | Deposit reference and receiptless option | Deposit recorded after joined evidence | Fault banner keeps compartment context |

Deposit completes zero step on credential acceptance, command submission, or acknowledgement alone.

### 9.2 Pickup, overdue, return, and damage report

| Step | Page | Holder sees and does | Evidence rule | Branch |
|---|---|---|---|---|
| 1 | SCR-KIOSK-006.P1 credential | QR, PIN, RFID, guest, or biometric where equipped | Pickup credential validated under FR-027 | Expired, revoked, wrong holder denial |
| 2 | SCR-KIOSK-006.P2 named compartment | Compartment identity and door instruction | Assignment or parcel record names the compartment | Service elsewhere text where parcel sits at another bank |
| 3 | SCR-KIOSK-006.P3 door cycle | Remove parcel, close door | Door closed plus empty report | Jam or door failed keeps pickup incomplete |
| 4 | SCR-KIOSK-006.P4 confirmation | Pickup reference, optional survey, receiptless destination | Pickup recorded after joined evidence | Survey never blocks evidence completion |
| Overdue | SCR-KIOSK-006.P5 banner | Overdue state, deadline text from platform, next action | Kiosk displays platform status without calculating hold expiry | Return in progress denial under FR-029 |
| Damage or fault report | SCR-KIOSK-006.P6 report pane | Report fault or damage, contact support | Case opens platform side, disposition stays with support | PART case opened, resolution pending |

## 10. MOD-06 IT Assets at kiosk

| Flow | Pages | Steps | Rules and branches |
|---|---|---|---|
| Checkout FR-032 | SCR-KIOSK-007.P1 badge and PIN, P2 authorization result, P3 asset offer, P4 door cycle, P5 confirmation | Employee authenticates, platform validates authorization, battery reading shown where reported, charging locker assigned, holder accepts offered asset, door opens, holder takes asset, closes door | Battery below threshold, no charging compartment, unauthorized employee, and offline denial each stop before door movement. Wait state names queue or Unknown. |
| Check-in FR-033 | SCR-KIOSK-008.P1 compartment instruction, P2 place and close, P3 condition checklist, P4 loan closure | Employee returns asset, platform opens assigned or return compartment, holder places asset, closes door, records condition | Condition fault holds loan. Occupancy evidence required before release wording. |
| Charging FR-034 | Offer and detail panes | Battery and charging state in text where profile reports them | Failure alert routes to office exception queue. |
| Preventive FR-035 | Attendant and fault panes | Asset lock state shown to attendant only | Office creates work order under MOD-11. |
| MDM FR-036 | No kiosk page | No kiosk action | Office sync panel only. |

## 11. MOD-07 Evidence at kiosk

| Step | Page | Rule |
|---|---|---|
| Clearance | SCR-KIOSK-009.P1 custodian credential and clearance result | ACT-07 presentation validated. Clearance failure shows 403 style denial text with zero custody content. |
| Assignment | SCR-KIOSK-009.P2 security matched compartment | Assignment under FR-014 names one compartment. |
| Deposit or access | SCR-KIOSK-009.P3 door cycle | Holder places or removes item. Custody event waits for door closed plus occupancy direction evidence. |
| Confirmation | SCR-KIOSK-009.P4 custody pending or recorded pane | Wording stays at strongest observed evidence. Tamper note action stays available. |
| Offline | SCR-KIOSK-009.P5 offline denial | Fail closed. Evidence access grants zero offline exception in the Proposed default. |

Office handoff: SCR-OFF-015 register and timeline, SCR-OFF-016 export and release, SCR-OFF-019 audit search. Retention, legal hold, and hardware bindings stay in MOD-07 open decisions.

## 12. MOD-08 Keys at kiosk, provisional pages

No canonical kiosk screen exists for physical keys. Writers specify these provisional pages for promotion. Kiosk key tasks require a key locker or cabinet profile that states RFID readers, compartment signals, and schedule support per model.

| Provisional page | Holder flow | Rules |
|---|---|---|
| KIOSK-MOD08.P1 Key service select | Employee chooses Get a key or Return a key after authentication | Service choice in text, schedule state shown before selection where available |
| KIOSK-MOD08.P2 Single checkout | Present credential, platform validates authorization and schedule, named key cell assigned | Assignment result before door movement. Hold period in text. |
| KIOSK-MOD08.P3 Bulk checkout | Supervisor selects multiple keys in one transaction | Per key holds listed. Partial failure lists completed and failed keys. |
| KIOSK-MOD08.P4 Return | Present credential, return key to assigned cell, close door | Return recorded only after closed plus occupied evidence where profile reports it. |
| KIOSK-MOD08.P5 Schedule denial and override request | Out of window request denied, emergency override requires reason and attendant or second person where policy states it | Denial text, override audit planned, zero silent grant. |
| KIOSK-MOD08.P6 Location fault | RFID read fails or key missing at return | Fault banner, attendant help, office location history stays source of truth |

Office handoff: OFF-013.KEY1 to OFF-013.KEY8. Open decisions: security levels, dual officer rule for Critical keys, missing key escalation, and RFID latency.

## 13. MOD-09 Rentals, MOD-10 Billing, and MOD-15 Pricing at kiosk

| Step | Pages | Holder sees | Rules and branches |
|---|---|---|---|
| Choose | SCR-KIOSK-004.P1 size, duration, charging, accessible options | Options with price basis beside controls | Segmented duration picker, one selected segment, no matching compartment denial |
| Review | SCR-KIOSK-004.P2 summary card | Size, compartment where assigned, term, price lines, taxes or fees where stated, expiry | Sample rates carry Assumption labels in design artifacts |
| Pay | SCR-KIOSK-004.P3 payment state pane | Provider payment state, pending, failed, or confirmed text | Zero raw card data in LockSys records. Failed payment holds activation pending. |
| Access | SCR-KIOSK-010.P1 credential, P2 term state, P3 door cycle | Named compartment and term status | Expired rental denial, offline denial, fault hold |
| Confirm | SCR-KIOSK-004.P4 or SCR-KIOSK-010.P4 | Compartment, credential path, receiptless option | Credential issue wording follows MOD-04 evidence |

Conflict stated plainly: FR-049 to FR-054 describe tenant subscription plans, while walk-up rental screens sell locker hire by size and duration. Writers keep both subjects visible and mark the rental subject decision open in MOD-09 and MOD-15. Kiosk price panes consume published hire packages or plan prices and never define a price.

## 14. MOD-11 Maintenance and attendant recovery at kiosk

| Page or state | Actor | Actions | Rules |
|---|---|---|---|
| SCR-KIOSK-011.P4 Attendant sign in | ACT-08, ACT-03, trained attendant | Personal credential entry | Staff credential validated. Customer credential never entered by attendant. |
| SCR-KIOSK-011.P5 Attendant panel | Attendant | View locker identity, door state, fault code text, transaction type | No customer PIN, receiptless destination, or parcel content description. |
| SCR-KIOSK-011.P6 Override dialog | Attendant | Reason required, mark unavailable, push privacy clear, request work order, verified locker open where policy allows | Door state before and after logged. Manual assignment follows FR-017. |
| Fault banner | Holder | Get help, keep clear, contact support | Compartment context stays, personal data suppresses, zero completion claim. |
| Maintenance mode | Technician under work order | Test commands only under maintenance mode | Return to service needs fresh readings plus Site Manager verification. |
| Offline recovery | Attendant and platform | Reconcile restore reports, fresh evidence, inspection where missing | Human authorizer reissues fresh commands. Expired queued intents never execute. |

Emergency opening at kiosk stays office governed under SCR-OFF-012 and SCR-OPS-009 patterns. Local break glass or attendant physical access stays Unknown per model and tenant policy.

## 15. MOD-12 Notifications at kiosk

Kiosk consumes notification outcomes and captures receiptless destinations. It administers zero template.

| Page | Function | Rules |
|---|---|---|
| Completion contact pane | Optional email or mobile destination for confirmation | Destination never speaks aloud, never prints with credential material by default, clears at privacy wipe |
| Guest host notice state | Shows host notified or pending text after guest presentation | Zero guest secret in text |
| Pickup ready context | Holder may arrive from a notice and present a credential | Notice text is not the credential. Validation still occurs at presentation. |
| Support contact pane | Support number and reference remain visible on fault and denial panes | Contact action persists through lockout and offline denial |

## 16. MOD-13 Identity at kiosk

Holder presentation uses MOD-04 credentials and zero office session. Staff override uses personal staff credentials under MOD-13 role rules. Kiosk shows role result only as allowed or denied. It shows zero profile, zero role list, and zero tenant administration.

| Actor | Kiosk use | Rule |
|---|---|---|
| ACT-04, ACT-05, ACT-07, guest | Holder presentation | One factor per access event unless evidence access states a stronger rule by owner decision |
| Attendant and ACT-08 | Attendant mode | Personal PIN or staff credential, role check, reason, audit |
| ACT-01, ACT-02, ACT-03 office roles | No office session at kiosk | Administration stays on office web |

## 17. MOD-14 Integrations and MOD-15 Pricing at kiosk

MOD-14: kiosk consumes device gateway health only. Attendant and fault panes may show connected, offline, stale, or device error text. Webhook registration, API keys, Zapier, ERP, and rate limit administration stay on office web under SCR-OFF-029.

MOD-15: kiosk consumes published prices only. Duration, size, charging, accessible locker, and fee lines appear beside the selection control. Discount entry at kiosk stays Unknown unless a published rental flow states a discount field. Plan definition, comparison administration, templates, and analytics stay on office web.

## 18. Failure and divergence matrix

| Failure | Kiosk display | Platform and device outcome | Resolving actor |
|---|---|---|---|
| Jam or actuator fault, DIV-05 and EX-03 | Fault banner, locker identity, Get help, zero completion | Second command blocked, work order opened | ACT-08 repair, ACT-03 verify |
| Door closed without latch, DIV-03 | Push door closed prompt, then fault on timeout | Step held incomplete, Site Manager alerted | Holder closes, attendant verifies |
| Controller offline, DIV-06 and EX-01 | Offline banner, zero new completion claim | Door commands refused, assignment held pending, `device_offline` handling | ACT-03 and platform operations |
| Power or network loss mid-session, EX-07 | Restored display follows platform records, session context Unknown | Freeze, collect fresh evidence, join by correlation, inspect where missing, complete or route | ACT-03 owns site outcome |
| Wrong compartment opens, DIV-02 and EX-02 | Guidance still names assigned compartment only | Completion blocked, item state unchanged, both identities alerted | ACT-03 directs holder and records outcome |
| Tamper or forced open, DIV-07 | Fault and support direction, session wipe | Transfers freeze, ACT-03 and ACT-11 alerted, incident process opens | ACT-03 and ACT-11 |
| Credential expired, revoked, or locked | Denial text beside entry control, support path | Zero door command, access event logged | Holder obtains fresh credential through office or support |
| Payment failed or pending | Payment state text, retry or help action | Assignment holds pending, zero access grant on failed payment | Holder retries or support assists |
| Occupancy mismatch | Step held banner with both readings in office, simple held text at kiosk | Completion blocked, exception opened | ACT-03 triage |

## 19. Accessibility and commissioning package

| Duty | Kiosk design rule | Evidence record |
|---|---|---|
| Targets | At least 48 by 48dp on every action, including keypad keys and chips | Frame measurement and device test record |
| PIN access | Tactile keypad mirrors on screen pad, audio never speaks digits, wipe at completion, lockout, timeout, and attract return | Commissioning record per unit |
| Audio | Spoken prompts mirror screen text, start on jack insertion or accessibility activation, stop at session end, privacy clear, and jack removal | Device profile per model |
| High contrast | Toggle on attract and every task header, strongest role pairing, reset at privacy clear | Theme and contrast record |
| Reach and knee space | Lowered controls unit, tilted screen, lowered readers and keypad, clear approach and knee space | A11Y-009 commissioning record per unit with measured values |
| Font scaling | Cards grow vertically, actions stack, locker identity, price, and expiry stay visible with zero truncation | Usability test record, status Not run in design evidence |
| Language | Language choice in header or attract pane, selected language named in text | Tenant configuration and device profile |

ADA count rule: at least 5 percent of lockers per facility and no fewer than one compliant locker of each type where lockers exist, under ADA Standards section 811 and section 225.2.1 as recorded in domain discovery. Facility class applicability and numeric reach, force, clearance, and operating values stay Unknown until commissioning records state them.

## 20. Vendor evidence bar for kiosk packages

A kiosk package claim stays Unknown until one device profile record states manufacturer, model, controller revision, firmware and protocol versions, SDK or API version, document title and date, capability per function, test environment and result, support lifecycle, and repository evidence path. Required capabilities: display rendering, PIN keypad and tactile mirror, QR scan alignment, RFID tap zone, biometric reader where claimed, audio jack and prompts, high contrast support, session wipe triggers, door and latch signals, occupancy method, tamper signal, battery and charging signals where claimed, secure clock, command expiry check, dedup storage, firmware reporting, Last Will, queue support, update channel, and rollback terms.

## Traceability and status note

Writers trace screen IDs and states to [screen-inventory.md](../screen-inventory.md), responsibilities to [kiosk vendor boundary](../../../docs/11-application-engineering/kiosk-and-vendor-ui-boundary.md), flows to [end-to-end kiosk design](../../../docs/05-projects/locksys/11-end-to-end-system-design/06-kiosk-design.md), endpoints and components to the [page API permission matrix](../../../docs/11-application-engineering/page-api-permission-matrix.md), device duties to [device command protocol](../../../docs/09-hardware/device-command-protocol.md) and [MQTT contracts](../../../docs/09-hardware/mqtt-topic-and-payload-contracts.md), and module rules to the linked [module files](../../../docs/05-projects/locksys/modules/access-credentials.md). Writers mark every row Proposed. Approval record: none. Approver: Unknown. Hardware validation: none. Date: 2026-12-15.
