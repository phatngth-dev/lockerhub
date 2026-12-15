---
id: QA-FUNCATALOG
title: LockSys Functional and Domain Test Catalog (QA-FUNCATALOG)
status: draft
owner: A14-qa-verification-engineer
reviewers:
  - A7-dotnet-backend-architect
  - A11-messaging-integration-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "f6bc967e381799a89dca0b179b26346e07c1f682"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29119 series
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Functional and Domain Test Catalog (QA-FUNCATALOG)

Owner: A14-qa-verification-engineer. Reviewers: A7-dotnet-backend-architect, A11-messaging-integration-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim zero executed tests in this catalog. Execution status for each case TC-01 to TC-40 reads Not run.

## 1. Purpose and scope

A14 writes this catalog for Phase 12 activities 2 and 4: functional and domain cases for the process and state-machine families, with cases for duplicate commands, replay, stale credentials, offline mid-operation, reconnect, door jam, occupancy mismatch, power loss, wrong tenant, revoked device, event reorder, and reconciliation. Readers execute each case at the named level, record the five-part run record from the [test levels and coverage model](test-levels-and-coverage.md) (QA-LEVELS) Section 2, and count coverage under QA-LEVELS Section 4.

Writers take processes PROC-01 to PROC-13 and exceptions EX-01 to EX-10 from the [business process catalog](../02-business-analysis/business-process-catalog.md) (PROC-CAT). Writers take machines SM-DOOR, SM-ASSIGN, SM-PARCEL, SM-RENTAL, SM-CRED, SM-MAINT, SM-DEVICE, SM-EVIDENCE, SM-KEY, and SM-ITASSET from the [state machine index](../03-domain/state-machines/index.md) (SM-INDEX). Writers take requirements FR-001 to FR-112 from the [functional requirements catalog](../04-requirements/functional-requirements.md) (FR-CAT), criteria AC-001 to AC-041 from the [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT), and bench rows HIL-01 to HIL-17 from the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md) (HW-TESTPLAN). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Physical legs live in HW-TESTPLAN Section 5. Each TC at L3 references the HIL row by identifier and carries zero duplicate row text. Each TC at L1 or L2 carries the software leg with steps, fixtures, and expected records.

## 2. Reading rules

**Case shape.** Each case states a title, requirement traces, level, preconditions, steps in summary form, expected result with physical evidence wording where a door, reader, or sensor carries the leg, negative variants with cross-references, and execution status. Writers hold threshold values as Unknown per QA-LEVELS Section 6. A run against an Unknown threshold records the measured value and records Blocked for the threshold claim.

**Level labels.** This catalog uses the QA-LEVELS fallback labels: L0 evidence review, L1 simulator/unit, L2 contract/integration, L3 HIL, L4 field/UAT. A case with two levels runs the software leg at the first level and the physical leg at L3 per the referenced HIL row.

**Physical evidence wording.** Expected results name the hardware report that completes each step: door-open report, door-closed report, occupancy reading, latch state where the device profile records a latch sensor, reader grant or denial record, or telemetry publish. A sent command and a controller acknowledgement complete zero custody, rental, or check-in steps in each case.

**Execution.** Writers mark each case Not run at issue. A future run record replaces Not run with a dated outcome and an artifact path per QA-LEVELS Section 2.

## 3. Case index and activity 4 map

| TC | Group | Title short form | Level | Status |
|---|---|---|---|---|
| TC-01 | Deposit | Parcel deposit completes on hardware confirmation | L2, L3 leg HIL-02 | Not run |
| TC-02 | Deposit | Evidence deposit starts custody at registration | L2, L3 leg HIL-02 | Not run |
| TC-03 | Deposit | Duplicate door command causes one business effect | L1, L2, L3 leg HIL-06 | Not run |
| TC-04 | Deposit | Replayed assignment code receives a denial | L2, L3 leg HIL-12 | Not run |
| TC-05 | Deposit | Wrong compartment report blocks the deposit record | L2, L3 leg HIL-05 | Not run |
| TC-06 | Pickup | Recipient pickup discharges the credential on retrieval | L2, L3 leg HIL-02 | Not run |
| TC-07 | Pickup | Discharged credential reuse receives a rejection | L2 | Not run |
| TC-08 | Pickup | Expired credential presentation opens zero doors | L2, L3 leg HIL-12 | Not run |
| TC-09 | Pickup | Door jam on close holds the pickup step | L2, L3 leg HIL-03 | Not run |
| TC-10 | Pickup | Occupancy mismatch after removal freezes parcel state | L2, L3 leg HIL-05 | Not run |
| TC-11 | Pickup | Power loss mid-pickup reconciles from restore reports | L2, L3 leg HIL-11 | Not run |
| TC-12 | Custody evidence | Cleared custodian checkout writes a custody event | L2, L3 leg HIL-02 | Not run |
| TC-13 | Custody evidence | Uncleared evidence access receives HTTP 403 | L2 | Not run |
| TC-14 | Custody evidence | Emergency opening appends to the custody chain | L3 leg HIL-17, L0 record check | Not run |
| TC-15 | Custody keys | Key checkout binds the RFID identity | L2, L3 leg HIL-12 | Not run |
| TC-16 | Custody keys | Bulk key checkout writes one event per key | L2 | Not run |
| TC-17 | Custody assets | Asset checkout passes the battery check at threshold | L2, L3 leg HIL-02 | Not run |
| TC-18 | Custody assets | Asset checkout below battery threshold holds and offers an alternative | L2 | Not run |
| TC-19 | Rental | Day-use rental starts, meters, and auto-releases at expiry | L2, L3 leg HIL-02 | Not run |
| TC-20 | Rental | Subscriber reservation renews and routes expiry remainders | L2 | Not run |
| TC-21 | Rental | Payment failure holds the assignment pending payment | L2 sandbox | Not run |
| TC-22 | Credential | Credential issue, activation, and valid use complete | L2, L3 leg HIL-12 | Not run |
| TC-23 | Credential | Five failures lock, ten failures revoke, success resets | L2 | Not run |
| TC-24 | Credential | Revoked credential presentation terminates sessions | L2 | Not run |
| TC-25 | Credential | Guest pass scopes to one locker with host notice | L2 | Not run |
| TC-26 | Credential | Wrong-tenant credential and record access receive denials | L2 | Not run |
| TC-27 | Assignment | Auto-assignment holds eligibility, exclusion, and conflict duties | L2 | Not run |
| TC-28 | Assignment | Manual override completes as a release and create pair | L2 | Not run |
| TC-29 | Maintenance | Maintenance state blocks assignment until verification | L2, L3 leg HIL-16 | Not run |
| TC-30 | Maintenance | Jam clearance plus a fresh command completes the held step | L2, L3 leg HIL-03 | Not run |
| TC-31 | Onboarding | Tenant onboarding creates scope and rejects a duplicate slug | L2 | Not run |
| TC-32 | Onboarding | Device enrolment burns the token and binds the certificate | L2, L3 leg HIL-01 | Not run |
| TC-33 | Onboarding | Revoked device reconnect fails authentication | L2, L3 leg HIL-14 | Not run |
| TC-34 | Onboarding | Firmware mismatch holds acceptance | L2, L3 leg HIL-10 | Not run |
| TC-35 | Offline and reconcile | Offline presentation receives a denial with a queued event | L2, L3 leg HIL-08 | Not run |
| TC-36 | Offline and reconcile | Reconnect revalidates intents and replays zero expired commands | L1, L2, L3 legs HIL-08 and HIL-11 | Not run |
| TC-37 | Offline and reconcile | Out-of-order events hold completion pending a matched set | L1, L2 | Not run |
| TC-38 | Offline and reconcile | Expired command actuates zero doors at platform and controller | L1, L2, L3 leg HIL-07 | Not run |
| TC-39 | Offline and reconcile | Missing acknowledgement and session record separate timeout outcomes | L1, L2, L3 leg HIL-04 | Not run |
| TC-40 | Journey | Deposit to pickup journey completes zero steps on intent | L2, L3 legs HIL-02 | Not run |

Activity 4 map: duplicate command TC-03; replay TC-04; stale credential TC-08 and TC-24; offline mid-operation TC-35; reconnect TC-36; door jam TC-09 and TC-30; occupancy mismatch TC-10; power loss TC-11; wrong tenant TC-26; revoked device TC-33; event reorder TC-37; reconciliation TC-11 and TC-36.

## 4. Deposit cases (PROC-04, SM-PARCEL, SM-DOOR, SM-ASSIGN)

### TC-01 Parcel deposit completes on hardware confirmation

- Traces: FR-025, FR-026; INV-12, INV-24, INV-25; BR-07, BR-19, BR-20; AC-002, AC-011; EX-05.
- Level: L2 software leg; L3 door leg per HIL-02.
- Preconditions: Seed tenant holds an accepted controller per a HIL-01 record; assigned compartment sits in ClosedEmpty; depositor holds an active credential or assignment code; seed data holds zero production personal data.
- Steps: 1. Depositor presents the assignment code. 2. Platform auto-assigns a compartment and records the assignment audit event. 3. Platform issues the door command with correlation identity and expiry. 4. Simulator or controller returns the door-open report for the assigned compartment. 5. Depositor closes the door and the door-closed report plus occupied reading arrive.
- Expected result: Platform records the deposit and starts custody on the matched hardware reports. Recipient notice sends after step 5. Physical evidence: door-open report, door-closed report, and occupancy reading each name the assigned compartment identity. Command issue and acknowledgement complete zero custody steps.
- Negative variants: TC-03 duplicate command; TC-05 wrong compartment; TC-09 jam on close.
- Execution: Not run.

### TC-02 Evidence deposit starts custody at registration

- Traces: FR-037, FR-038, FR-014; INV-16, INV-34; BR-11, BR-19; AC-004; EX-04.
- Level: L2; L3 door leg per HIL-02 on a security-level compartment.
- Preconditions: Cleared custodian ACT-07 holds an active credential; security-level compartment sits in ClosedEmpty; case metadata ready for registration.
- Steps: 1. Custodian registers the evidence item with case number and description. 2. Platform binds a security-level compartment and starts the custody record. 3. Platform issues the door command. 4. Door-open report arrives for the assigned compartment. 5. Custodian closes the door; door-closed report plus occupied reading arrive.
- Expected result: Platform appends the registration custody event with digital signature and tamper-evident protection. Each later access appends an event per TC-12. Physical evidence: door reports and occupancy reading name the assigned security-level compartment. Access logs stay append-only per FR-042 in the trace record.
- Negative variants: TC-13 clearance denial at deposit; TC-10 occupancy mismatch freeze.
- Execution: Not run.

### TC-03 Duplicate door command causes one business effect

- Traces: FR-094, FR-026; INV-25; BR-20; AC-025; EX-05.
- Level: L1 simulator duplicate case; L2 broker duplicate case; L3 actuation leg per HIL-06.
- Preconditions: Active assignment and valid credential from TC-01 setup; recorded command identity held for redelivery; simulator and broker versions recorded for L1 and L2 runs.
- Steps: 1. Platform issues one door command. 2. Tester delivers the same command identity a second time through the broker. 3. Controller returns a duplicate acknowledgement with the same identity. 4. Tester compares business records for the compartment and window.
- Expected result: Unit actuates one time and returns the original acknowledgement. Platform records one deposit record and zero duplicate business records. Physical evidence: single actuation record joined on one correlation identity. A duplicate burst variant records delivery count and rate in the run record with zero performance claim.
- Negative variants: Expired redelivery TC-38; duplicate rental start TC-19 variant.
- Execution: Not run.

### TC-04 Replayed assignment code receives a denial

- Traces: FR-096, FR-027; INV-18, INV-19; BR-13, BR-14; AC-023; EX-05.
- Level: L2; L3 reader leg per HIL-12 where a physical reader carries presentation.
- Preconditions: Assignment code completed one presentation in TC-01 setup; platform records the code as discharged upon hardware-confirmed use.
- Steps: 1. Holder presents the discharged assignment code a second time. 2. Platform validates code state, assignment match, and expiry. 3. Tester inspects door records and access events for the second presentation.
- Expected result: Platform rejects the second presentation as a discharged credential and records the attempt. Zero doors open on the replay. Physical evidence: denial access event with zero credential value and zero door-open report for the replay.
- Negative variants: TC-07 discharged pickup reuse; TC-08 expired presentation.
- Execution: Not run.

### TC-05 Wrong compartment report blocks the deposit record

- Traces: FR-097, FR-026; INV-17, INV-24, INV-27; BR-12, BR-19; AC-031; EX-02.
- Level: L2 platform compare leg; L3 sensor leg per HIL-05.
- Preconditions: Assignment binds compartment A; test setup reports door-open state for compartment B or an occupancy reading against item state.
- Steps: 1. Platform issues the door command for compartment A. 2. Hardware report names compartment B, or occupancy contradicts item state. 3. Tester inspects the compartment record, item state, and ACT-03 alerts.
- Expected result: Platform blocks the completion record, freezes the compartment, keeps item state unchanged, and alerts ACT-03 with both identities or both readings. Release needs a physical inspection record plus a fresh hardware report. Physical evidence: dual-identity mismatch record with freeze record.
- Negative variants: TC-10 occupancy variant at pickup; TC-02 evidence freeze leg.
- Execution: Not run.

## 5. Pickup cases (PROC-05, SM-PARCEL, SM-CRED)

### TC-06 Recipient pickup discharges the credential on retrieval

- Traces: FR-027; INV-12, INV-18; BR-07, BR-13; AC-002; EX-06.
- Level: L2; L3 door leg per HIL-02.
- Preconditions: TC-01 records a confirmed deposit; recipient credential holds active state with the compartment assignment; hold period remains open under the governing timing value.
- Steps: 1. Recipient presents the QR code or PIN. 2. Platform validates credential, assignment, tenant, and expiry. 3. Platform issues the door command. 4. Door-open report arrives for the assigned compartment. 5. Recipient removes the item and closes the door; door-closed report plus empty reading arrive.
- Expected result: Platform records retrieval, closes the parcel record, and discharges the credential use. Survey prompt triggers per FR-027. Physical evidence: door-open report, empty occupancy reading, and door-closed report each name the assigned compartment. Credential presentation alone discharges zero use.
- Negative variants: TC-07 reuse after discharge; TC-10 occupancy mismatch after removal.
- Execution: Not run.

### TC-07 Discharged credential reuse receives a rejection

- Traces: FR-096; INV-19; BR-14; AC-023; EX-05.
- Level: L2.
- Preconditions: TC-06 completes a hardware-confirmed retrieval; platform records the credential as discharged.
- Steps: 1. Holder presents the discharged credential a second time. 2. Platform validates credential state. 3. Tester inspects access records and door commands for the second presentation.
- Expected result: Platform rejects the second attempt, records the rejection, and issues zero door commands. Physical evidence: zero door-open reports after the first retrieval and a denial record with zero credential value.
- Negative variants: TC-04 code replay at deposit; TC-24 revoked presentation.
- Execution: Not run.

### TC-08 Expired credential presentation opens zero doors

- Traces: FR-018, FR-019, FR-020, FR-024; INV-18, INV-19; BR-13, BR-16; AC-023, AC-026; EX-06.
- Level: L2; L3 reader leg per HIL-12.
- Preconditions: Credential expiry time passes before presentation; compartment assignment remains recorded until expiry handling closes the credential.
- Steps: 1. Holder presents the expired PIN, QR credential, or RFID credential at the equipped surface. 2. Platform validates type proof, expiry, and lockout state. 3. Tester inspects door commands and access events.
- Expected result: Platform denies the presentation, counts the failure per FR-022, and opens zero doors. Kiosk shows the fail-closed outcome and the support path per FR-104. Physical evidence: denial access event with zero credential value and zero door actuation.
- Negative variants: TC-24 revoked credential; TC-23 lockout counts; TC-26 wrong-tenant credential.
- Execution: Not run.

### TC-09 Door jam on close holds the pickup step

- Traces: FR-098, FR-027; INV-24; BR-19; AC-033; EX-03.
- Level: L2 hold logic; L3 bench leg per HIL-03.
- Preconditions: Pickup reaches the open state per TC-06 steps 1 to 4; test setup induces jam or ajar state on close under the HW-TESTPLAN Table 2 clearance rule.
- Steps: 1. Holder closes the door after removal. 2. Controller reports jam or not-closed state. 3. Platform holds the pickup step and blocks a second command to the door. 4. ACT-08 clears the fault and confirms door state; a fresh command carries a new correlation identity.
- Expected result: Platform records zero pickup completions for the jammed cycle and holds parcel state pending clearance. Physical evidence: jam report with reason code, block record, and clearance readings per compartment. Custody completes on confirmed closure after clearance, zero completion on the close attempt.
- Negative variants: TC-30 clearance completion case; TC-05 wrong-compartment block.
- Execution: Not run.

### TC-10 Occupancy mismatch after removal freezes parcel state

- Traces: FR-097, FR-027; INV-24, INV-27; BR-19; AC-031; EX-04.
- Level: L2; L3 sensor leg per HIL-05.
- Preconditions: TC-06 reaches door close after removal; occupancy sensor continues an occupied reading against the removal report.
- Steps: 1. Holder reports item removal and closes the door. 2. Occupancy reading reports occupied against the recorded removal. 3. Platform freezes parcel state and alerts ACT-03. 4. ACT-03 records the inspection outcome.
- Expected result: Platform blocks the retrieval completion, keeps parcel state frozen, and resumes the step from the inspection record plus a fresh hardware report. Physical evidence: dual readings record with freeze record and inspection record. Zero completions record from the contradictory pair.
- Negative variants: TC-05 deposit-direction mismatch; TC-02 evidence freeze.
- Execution: Not run.

### TC-11 Power loss mid-pickup reconciles from restore reports

- Traces: FR-098; INV-24, INV-28; BR-19; AC-012, AC-033; EX-07.
- Level: L2 reconciliation logic; L3 bench leg per HIL-11.
- Preconditions: Pickup holds an in-flight step in CommandPending or an open state; test setup cuts power or network under the HW-TESTPLAN Table 2 isolation rule.
- Steps: 1. Tester cuts power or network during the open step. 2. Tester restores power or network. 3. Controller reports door state, occupancy, and last command outcome per compartment. 4. ACT-10 and ACT-03 reconcile each in-flight step from the restore report plus an inspection record.
- Expected result: Zero steps complete from pre-loss intent. Platform completes or reopens the pickup from hardware evidence plus the inspection record, with zero automatic command replay. Physical evidence: restore reports per compartment and per-step reconciliation outcome.
- Negative variants: TC-36 reconnect reconciliation for network loss; TC-39 timeout hold.
- Execution: Not run.

## 6. Custody cases, variants separate (PROC-07, PROC-08; SM-EVIDENCE, SM-KEY, SM-ITASSET)

### TC-12 Cleared custodian checkout writes a custody event

- Traces: FR-038, FR-039; INV-16, INV-34; BR-11, BR-13; AC-004, AC-022; EX-10 dispute leg.
- Level: L2; L3 door leg per HIL-02 on the assigned compartment.
- Preconditions: Evidence item record exists under TC-02; custodian ACT-07 holds clearance for the custody scope; receiver assignment binds the checkout compartment.
- Steps: 1. Custodian presents the access credential for checkout. 2. Platform validates clearance, assignment, and compartment security level. 3. Platform issues the door command. 4. Door-open report arrives; custodian removes the item and closes the door. 5. Door-closed report plus empty reading arrive.
- Expected result: Platform appends the checkout custody event with giver, receiver, item, compartment, and time. Chain records stay tamper-evident and append-only. Physical evidence: matched door and occupancy reports for the named compartment joined to the custody event.
- Negative variants: TC-13 clearance denial; TC-14 emergency opening entry; dispute freeze variant under EX-10 records both condition records and freezes transfers.
- Execution: Not run.

### TC-13 Uncleared evidence access receives HTTP 403

- Traces: FR-039; INV-16; BR-11, BR-13; AC-022.
- Level: L2.
- Preconditions: Evidence custody record exists; actor holds a signed-in session with zero clearance for the evidence scope.
- Steps: 1. Actor requests evidence custody detail and an opening action. 2. Platform evaluates the authorization matrix for the actor role. 3. Tester inspects the response body, security alert record, and audit log.
- Expected result: Platform returns HTTP 403 with a denial message naming zero custody content, writes a security alert record, and writes a denial audit event. Zero door commands issue. Physical evidence: zero door-open reports for the compartment and zero custody content in the denial.
- Negative variants: TC-26 wrong-tenant denial shape; TC-24 revoked credential denial.
- Execution: Not run.

### TC-14 Emergency opening appends to the custody chain

- Traces: FR-099, FR-100; INV-30, INV-34; BR-23; AC-028; EX-09.
- Level: L3 per HIL-17 under the Proposed dual control default; L0 inspection of the run record.
- Preconditions: Evidence compartment holds a custody record; two distinct authorized persons stand rostered for the run with authorizer and second person named before actuation.
- Steps: 1. One person attempts the emergency opening alone. 2. Two authorized persons complete the opening with reason and time recorded before actuation. 3. Tester compares door state before and after and inspects the custody chain.
- Expected result: Single-person attempt actuates zero doors under the Proposed default. Dual-control opening writes a custody-grade audit event into the evidence chain with door state pair and a post-action review record. Physical evidence: door state before and after, dual-control artifacts, and the contradiction note from HIL-17. Writers pass the case against the Proposed default until a ruling record replaces the default.
- Negative variants: Single-person attempt (step 1); missing second-person record blocks actuation.
- Execution: Not run.

### TC-15 Key checkout binds the RFID identity

- Traces: FR-043, FR-044, FR-046; INV-10, INV-14; BR-09, BR-13; AC-004.
- Level: L2; L3 reader leg per HIL-12 for RFID presentation.
- Preconditions: Key record binds key identity to RFID tag; borrower holds an active credential inside the access schedule; target compartment sits ClosedEmpty.
- Steps: 1. Borrower presents badge plus PIN or RFID credential. 2. Platform validates schedule window, assignment, and credential state. 3. Platform issues the door command. 4. Door-open report arrives; borrower takes the key and closes the door. 5. Door-closed report plus empty reading arrive.
- Expected result: Platform writes the key checkout custody event with key identity, borrower, compartment, and time. Physical evidence: matched door reports and occupancy change for the named compartment. Platform records zero checkout from credential presentation alone.
- Negative variants: Outside-schedule presentation denial per FR-046; TC-08 expired presentation.
- Execution: Not run.

### TC-16 Bulk key checkout writes one event per key

- Traces: FR-047, FR-044; INV-10, INV-14; BR-09; AC-004.
- Level: L2.
- Preconditions: Bulk parent reference ready; each key in the bulk set holds a registered RFID identity; borrower credential covers the bulk scope.
- Steps: 1. Borrower presents the credential for bulk checkout. 2. Platform validates each key record in the set. 3. Platform writes one custody event per key under the parent reference. 4. Tester counts events against the bulk set.
- Expected result: Platform records one custody event per key with the shared parent reference and zero merged event for the set. Physical evidence: door cycle reports per compartment joined to the matching key event. A key with a failed validation writes a per-key denial and zero event for that key.
- Negative variants: Partial-set denial variant; TC-15 single-key path.
- Execution: Not run.

### TC-17 Asset checkout passes the battery check at threshold

- Traces: FR-031, FR-032, FR-013; INV-15, INV-23; BR-10, BR-18; AC-004 (Partial battery leg).
- Level: L2; L3 door and battery leg per HIL-02 with battery reporting per model.
- Preconditions: Asset record binds metadata and serial identity; asset sits in a charging-capable compartment; device class reports battery state at or above 80 percent in the bench record, or records Unknown where the profile reports zero battery state.
- Steps: 1. Custodian registers the checkout intent for the asset. 2. Platform reads the battery state and evaluates the 80 percent rule. 3. Platform issues the door command for the assigned compartment. 4. Door-open report arrives; borrower takes the asset and closes the door. 5. Door-closed report plus empty reading arrive.
- Expected result: Platform writes the asset checkout custody event with the battery reading recorded. Physical evidence: battery reading with model identity, door reports, and occupancy change for the named compartment. The battery check subject reads Unknown per QA-LEVELS Section 6; the case asserts the recorded reading and zero invented subject.
- Negative variants: TC-18 below-threshold hold; TC-10 occupancy mismatch freeze.
- Execution: Not run.

### TC-18 Asset checkout below battery threshold holds and offers an alternative

- Traces: FR-032; INV-23; BR-18; AC-004; EX-04 asset leg.
- Level: L2.
- Preconditions: Asset checkout intent ready per TC-17 setup; reported battery state sits below 80 percent, or the device class records zero battery reporting.
- Steps: 1. Platform evaluates the battery reading for the requested asset. 2. Platform holds the checkout and offers an alternative charged device where one exists. 3. Tester inspects the checkout record, offer outcome, and door commands.
- Expected result: Platform records the hold and the offer outcome, and issues zero door commands for the held asset. Where zero battery reporting exists, the platform records Unknown for the battery leg and zero pass claim for the threshold. Physical evidence: zero door-open reports for the held asset compartment.
- Negative variants: TC-17 pass path; no-charging-compartment variant records the unmet checkout notice to ACT-06.
- Execution: Not run.

## 7. Rental cases (PROC-06, SM-RENTAL, SM-ASSIGN, PROC-12 billing legs)

### TC-19 Day-use rental starts, meters, and auto-releases at expiry

- Traces: FR-016, FR-049, FR-050, FR-051; INV-08, INV-13, INV-35; BR-05, BR-24; AC-003; EX-05.
- Level: L2; L3 door leg per HIL-02 for first access and release inspection.
- Preconditions: Ready compartment pool per TC-27 setup; renter payment binds under PROC-12 or an account subscription covers the rental; metering trigger reads Unknown per SM-INDEX open values.
- Steps: 1. Renter requests a day-use rental with size and duration. 2. Platform auto-assigns a compartment and binds payment. 3. Platform starts usage metering and activates the rental credential. 4. Expiry time passes with the compartment empty per door and occupancy reports, or with item state per the inspection record. 5. Platform releases the compartment and closes metering.
- Expected result: Platform records one active assignment per compartment through the term, releases the compartment at expiry on hardware reports or an inspection record, and passes charges to PROC-12. Physical evidence: door-closed and empty occupancy reports at release, or an ACT-03 inspection record where device reports fail. Zero metering value asserts before a run record exists.
- Negative variants: Duplicate rental start from two surfaces rejects the second request on the request correlation identity per FR-096; expiry with item remaining routes to TC-20.
- Execution: Not run.

### TC-20 Subscriber reservation renews and routes expiry remainders

- Traces: FR-015, FR-054, FR-028; INV-05, INV-07, INV-12, INV-35; BR-04, BR-07, BR-24; AC-003; EX-08.
- Level: L2.
- Preconditions: Active subscriber reservation under TC-19 setup; renewal and grace values read Unknown under tenant policy; parcel hold timing reads Contradictory per QA-LEVELS Section 6.
- Steps: 1. Platform sends expiry and renewal notices at configured thresholds. 2. Renter accepts renewal or allows expiry. 3. On expiry with item remaining, platform routes the item to the return path in PROC-08. 4. Tester inspects assignment, metering, and routing records.
- Expected result: Platform records the renewal outcome, continues or closes metering per the outcome, and routes remainder items to PROC-08 with zero hard-coded duration. Physical evidence: door and occupancy reports at release or the PROC-08 inspection record. The case asserts routing and notice records and asserts zero day count.
- Negative variants: Failed renewal timing variant records the tenant-policy outcome with the value Unknown; TC-19 expiry release path.
- Execution: Not run.

### TC-21 Payment failure holds the assignment pending payment

- Traces: FR-050, FR-055, FR-056, FR-057, FR-058; INV-35; BR-24; AC-006; EX-05 financial leg.
- Level: L2 with payment provider sandbox.
- Preconditions: Rental assignment pending payment in TC-19 setup; sandbox provider records a failed payment outcome; pending-payment window reads Unknown under tenant configuration.
- Steps: 1. Platform submits the charge to the sandbox provider. 2. Provider returns a failure outcome. 3. Platform holds the assignment in pending-payment state and notifies ACT-02 and ACT-09. 4. Tester delivers a duplicate payment callback with the same provider reference.
- Expected result: Platform holds one pending assignment, settles zero charges from request intent, and records one settlement record for the duplicate callback pair upon provider confirmation. Raw card data stays at the provider; payment references stay in the platform. Physical evidence: zero door commands for the unpaid assignment until provider confirmation completes the bind.
- Negative variants: Provider outage variant holds the step pending per FR-109; TC-19 bound-payment path.
- Execution: Not run.

## 8. Credential cases (PROC-09, SM-CRED)

### TC-22 Credential issue, activation, and valid use complete

- Traces: FR-018, FR-019, FR-073, FR-074, FR-077; INV-18; BR-13; AC-023.
- Level: L2; L3 reader leg per HIL-12 for equipped PIN, QR, RFID, and biometric methods.
- Preconditions: Identity record exists with role grant; tenant policy allows the credential type under test; assignment binds the credential scope to one compartment set.
- Steps: 1. Issuer creates the credential bound to one holder, one tenant, and one assignment scope. 2. Holder activates the credential on the recipient surface or kiosk. 3. Holder presents the credential at the equipped reader. 4. Platform validates proof, assignment match, expiry, and lockout state. 5. Door-open report arrives for the assigned compartment.
- Expected result: Platform records issue, activation, and each successful use as access audit events, and resets the failure counter on success per FR-022. Physical evidence: reader grant record plus door-open report for the assigned compartment. A method with zero reader on the unit records not equipped for that unit.
- Negative variants: Holder identity mismatch at activation blocks activation per PROC-09; TC-08 expired presentation.
- Execution: Not run.

### TC-23 Five failures lock, ten failures revoke, success resets

- Traces: FR-022; INV-20; BR-15; AC-023; EX-06.
- Level: L2.
- Preconditions: Active credential under TC-22 setup with failure counter at zero; presentation surface ready for repeated attempts.
- Steps: 1. Tester presents an invalid proof five times. 2. Platform locks the credential and alerts the issuer and ACT-12. 3. Tester presents a valid proof after a recorded success path resets the counter in a second run setup. 4. Tester presents invalid proofs to the tenth failure in a fresh setup.
- Expected result: Platform locks the credential for 30 minutes at five failures, revokes the credential at ten failures, and resets the counter on success. Each attempt writes an audit event with actor, tenant, and trace identity. Physical evidence: zero door-open reports across lockout and revocation attempts.
- Negative variants: TC-24 revoked presentation after the tenth failure; lockout expiry variant records the counter behaviour with the window value from the source rule.
- Execution: Not run.

### TC-24 Revoked credential presentation terminates sessions

- Traces: FR-024; INV-19; BR-14; AC-023; EX-06 lost-credential leg.
- Level: L2.
- Preconditions: Credential holds active state with a live session in TC-22 setup; issuer or ACT-01 executes revocation, or ACT-12 reports a lost credential for revocation before reissue.
- Steps: 1. Issuer revokes the credential. 2. Platform terminates active sessions and logs the revocation. 3. Holder presents the revoked credential. 4. Tester attempts reactivation of the same credential identity.
- Expected result: Platform denies the presentation as revoked, terminates sessions at revocation, and allows zero reactivation of the identity. Replacement issue proceeds under ACT-03 approval with a new identity where the assignment stays live. Physical evidence: zero door-open reports and a revocation log record naming holder and issuer roles.
- Negative variants: TC-08 expired presentation; TC-25 guest pass revocation variant.
- Execution: Not run.

### TC-25 Guest pass scopes to one locker with host notice

- Traces: FR-023; INV-22; BR-17; AC-023.
- Level: L2; L3 reader leg per HIL-12 where a physical reader carries presentation.
- Preconditions: Host holds an active assignment for one locker; guest pass duration reads Unknown under tenant configuration.
- Steps: 1. Host requests a guest pass for one locker. 2. Platform issues the pass scoped to the one locker and notifies the host. 3. Guest presents the pass at the scoped locker. 4. Guest presents the pass at a second locker.
- Expected result: Platform logs each guest use against the one-locker scope, notifies the host at issue, and denies the second-locker presentation with zero door effect. Physical evidence: door-open report for the scoped locker on the valid presentation and a denial record with zero actuation on the second presentation.
- Negative variants: Expired guest pass denial per TC-08 pattern; discharged guest pass reuse per TC-07 pattern.
- Execution: Not run.

### TC-26 Wrong-tenant credential and record access receive denials

- Traces: FR-101, FR-102; INV-01, INV-02; BR-25; AC-021; EX-05 tenant leg.
- Level: L2 with per-tenant seed data for two tenants.
- Preconditions: Tenant A and Tenant B seed records exist with separate tokens, caches, jobs, and exports; Tenant A credential names a Tenant B compartment, assignment, or device in the test request.
- Steps: 1. Tester requests a Tenant B record, export, cache entry, job, message, and backup with a Tenant A token. 2. Tester presents a Tenant A credential against a Tenant B compartment binding. 3. Tester inspects responses, door records, and the security log.
- Expected result: Platform returns `tenant_mismatch` for a path mismatch and `not_found` for a foreign identifier, returns zero foreign rows in each response, writes a security log entry naming both tenant identities and the actor, and produces zero door effect in either tenant. Tenant A reads zero Tenant B rows in each list, search, and export case. Physical evidence: zero door commands and zero door-open reports under the foreign binding.
- Negative variants: Suspended-tenant variant per FR-102 opens zero doors and starts zero assignments while custody and rental records persist.
- Execution: Not run.

## 9. Assignment cases (SM-ASSIGN, PROC-04, PROC-06, PROC-11)

### TC-27 Auto-assignment holds eligibility, exclusion, and conflict duties

- Traces: FR-012, FR-013, FR-014, FR-015, FR-016, FR-017; INV-05, INV-06, INV-09; BR-01, BR-02, BR-03, BR-04; AC-001, AC-005.
- Level: L2.
- Preconditions: Facility pool holds compartments across size classes, charging capability, security levels, maintenance states, and ready states; item requests cover parcel, asset, and evidence shapes.
- Steps: 1. Tester submits an item assignment request per shape. 2. Platform excludes maintenance, security-mismatch, and charging-missing compartments. 3. Tester submits a second overlapping request for the assigned compartment and window. 4. Tester inspects assignment records and audit events.
- Expected result: Platform creates one active assignment for each fitting request, excludes each ineligible compartment, and rejects the overlapping request with the compartment identity and the conflicting assignment identity. Physical evidence: zero door commands for excluded compartments. The total priority order reads Assumption per SM-INDEX; the case asserts exclusion and conflict outcomes and asserts zero total order.
- Negative variants: No-compartment-available outcome records the unmet request count for ACT-03; TC-28 override pair.
- Execution: Not run.

### TC-28 Manual override completes as a release and create pair

- Traces: FR-017; INV-09; BR-03; AC-005.
- Level: L2.
- Preconditions: Active assignment exists under TC-27; ACT-03 holds override authority for the site scope.
- Steps: 1. ACT-03 releases the original assignment with a recorded reason. 2. Platform creates the replacement assignment. 3. Platform notifies each affected holder. 4. Tester inspects both assignment records and notifications.
- Expected result: Platform completes the override as a pair with both records logged and notices sent to each affected holder. A replacement assignment in active state with zero linked released original or zero reason fails the case. Physical evidence: zero door commands under the released assignment after the pair completes.
- Negative variants: Override on a security-level assignment records the manual override limit as Unknown per SM-INDEX; TC-27 conflict rejection.
- Execution: Not run.

## 10. Maintenance and incident cases (PROC-10, PROC-11, SM-MAINT, SM-DOOR)

### TC-29 Maintenance state blocks assignment until verification

- Traces: FR-061, FR-062, FR-063, FR-064, FR-065; INV-06, INV-29; BR-02; AC-032.
- Level: L2 work order leg; L3 return leg per HIL-16.
- Preconditions: Work order links a fault record to site, bank, and compartment; ACT-03 assigns ACT-08 with a schedule window; parts state recorded.
- Steps: 1. ACT-03 creates the work order and assigns the technician. 2. ACT-08 places the compartment in maintenance state and performs repair. 3. Tester submits assignment requests against the compartment. 4. ACT-08 records work performed and post-repair test readings. 5. ACT-03 verifies and returns the compartment to service.
- Expected result: Platform excludes the compartment from assignment from maintenance entry through verification, records history per repair, and returns the compartment on verification plus hardware test readings. A repair completion record alone leaves the compartment in maintenance state. Physical evidence: post-repair door and sensor readings joined to the verification record.
- Negative variants: Repair test failure returns the task to ACT-08 with failed readings; parts-unavailable variant holds the work order with an ACT-03 alert.
- Execution: Not run.

### TC-30 Jam clearance plus a fresh command completes the held step

- Traces: FR-098; INV-24; BR-19; AC-033; EX-03.
- Level: L2 hold and reissue logic; L3 bench leg per HIL-03.
- Preconditions: Door step holds in DoorFault with reason Jam per TC-09 setup; ACT-08 staffed for clearance under the HW-TESTPLAN Table 2 clearance rule.
- Steps: 1. ACT-08 clears the jam and confirms door state. 2. Platform records fault clearance with both reading sets. 3. Human authorizer issues a fresh command with a new correlation identity. 4. Door-open report arrives for the assigned compartment.
- Expected result: Platform completes the held step on the fresh hardware confirmation and records zero completions for the jammed cycle. Physical evidence: clearance readings, fresh command identity, and matched door reports. Platform replays zero pre-fault commands.
- Negative variants: TC-09 jam hold; persistent jam variant escalates to ACT-10 and keeps the compartment out of assignment.
- Execution: Not run.

## 11. Onboarding and device cases (PROC-01, PROC-02, PROC-03, SM-DEVICE)

### TC-31 Tenant onboarding creates scope and rejects a duplicate slug

- Traces: FR-001, FR-002, FR-003, FR-004, FR-005; INV-01, INV-04; BR-25; AC-008, AC-010.
- Level: L2.
- Preconditions: ACT-01 holds platform admin scope; sponsor plan selection recorded; tenant slug free for the positive path and occupied for the negative path.
- Steps: 1. ACT-01 submits slug, organization details, and plan. 2. Platform validates slug uniqueness, creates the tenant, and provisions the default tenant admin. 3. ACT-01 applies branding, feature flags, and SLA parameters. 4. Tester resubmits the occupied slug. 5. ACT-02 accepts the admin account and activates the subscription per PROC-01 step 5.
- Expected result: Platform creates one tenant scope with audit events per change, rejects the duplicate slug with the conflicting record identity returned to ACT-01, and enables plan features at subscription activation. Physical evidence: zero door commands and zero device bindings before PROC-02 and PROC-03 steps supply facility and device records.
- Negative variants: Payment failure leaves the tenant created and inactive per PROC-01; CLI partial failure reruns the failed step with zero tenant recreation per FR-105 and FR-106 dry-run records.
- Execution: Not run.

### TC-32 Device enrolment burns the token and binds the certificate

- Traces: FR-008, FR-009, FR-010; INV-01, INV-28; BR-19, BR-25; AC-008, AC-016.
- Level: L2 enrolment logic with in-process broker; L3 physical enrolment per HIL-01.
- Preconditions: Facility hierarchy exists per PROC-02; device profile names manufacturer, model, controller revision, firmware version, and protocol version, or records Unknown per function; one-time provisioning token issued for the cycle.
- Steps: 1. ACT-10 enrols the controller with the one-time token. 2. Platform burns the token, binds one certificate to one tenant, one facility, and an enumerated locker set, and records firmware and `schemaVersion` reports. 3. Tester publishes on a topic outside the bound set. 4. Tester replays the provisioning token. 5. ACT-10 runs the provisioning test cycle on one compartment; ACT-03 accepts the device.
- Expected result: Platform rejects the out-of-bound publication and the replayed token, marks the device provisioned on matching door, occupancy, and telemetry reports, and enables assignment behind the accepted controller. Physical evidence: certificate binding record, version reports, telemetry publish, and ACT-03 acceptance. Command issue and acknowledgement alone pass zero parts of the cycle.
- Negative variants: TC-34 firmware mismatch hold; TC-33 revoked certificate denial after decommission.
- Execution: Not run.

### TC-33 Revoked device reconnect fails authentication

- Traces: FR-111; INV-28, INV-32; BR-19, BR-21; AC-016.
- Level: L2 broker denial logic; L3 leg per HIL-14.
- Preconditions: Controller holds AcceptedInService state per TC-32; ACT-01 or ACT-10 decommissions the controller through platform administration.
- Steps: 1. Platform revokes the device credential and writes the decommissioning audit record. 2. Tester attempts publish and subscribe access under the revoked binding. 3. Tester reconnects with the revoked certificate. 4. Tester inspects device history and telemetry records.
- Expected result: Broker denies publish and subscribe access, reconnect fails authentication, further commands to the retired identity receive blocks, and device history persists under the retention schedule. Physical evidence: denial logs, failed reconnect record, and zero door actuations under the retired binding.
- Negative variants: Replacement controller variant repeats TC-32 with a new controller identity and a full provisioning test; unreachable-device variant closes the record on the ACT-10 on-site removal record per PROC-13.
- Execution: Not run.

### TC-34 Firmware mismatch holds acceptance

- Traces: FR-008, FR-010; INV-28; BR-19; AC-032.
- Level: L2 hold logic; L3 leg per HIL-10 at enrolment and at reprovisioning after a firmware change.
- Preconditions: Device profile row records the expected firmware and `schemaVersion` values for the model; test unit reports a value outside the profile row.
- Steps: 1. ACT-10 enrols or reconnects the unit with the mismatched version. 2. Platform records expected and reported versions and holds acceptance. 3. Tester submits an assignment request behind the controller. 4. Tester corrects firmware or profile record and repeats the TC-32 cycle.
- Expected result: Platform holds acceptance, blocks assignment behind the controller, and clears the failure on correction plus a repeat provisioning cycle. Physical evidence: dual version record, hold record, and repeat cycle identifier with matched test reports.
- Negative variants: TC-32 matching-version enrolment; protocol version mismatch variant under the same dual record.
- Execution: Not run.

## 12. Offline, reconnect, and reconciliation cases (cross-process PROC-04 to PROC-11 legs; SM-DOOR, SM-ASSIGN, SM-CRED; EX-01, EX-05, EX-07)

### TC-35 Offline presentation receives a denial with a queued event

- Traces: FR-091, FR-093, FR-104; INV-21, INV-24; BR-16, BR-19; AC-026; EX-01.
- Level: L2 queued-denial logic; L3 leg per HIL-08 with a disconnected kiosk or controller.
- Preconditions: Kiosk or controller loses platform reach in test setup; holder presents a credential (valid, revoked, and expired variants) at the disconnected device; fail-closed posture holds as the Proposed default.
- Steps: 1. Tester disconnects the device from the platform. 2. Holder presents the credential. 3. Platform path records a denial and a queued denial event with zero credential value. 4. Tester inspects door records and the offline queue.
- Expected result: Device opens zero doors, queues the denial event under the fail-closed default, and holds zero offline door authority from cached data. A revoked credential presented offline records the bounded lag outcome with the risk stated per AC-026. Physical evidence: denial event, queue contents with original event identities, and zero door-open reports.
- Negative variants: TC-36 reconnect handling of the queued items; TC-08 expired presentation with reach.
- Execution: Not run.

### TC-36 Reconnect revalidates intents and replays zero expired commands

- Traces: FR-092, FR-098, FR-110; INV-21, INV-24, INV-28; BR-16, BR-19; AC-012; EX-01, EX-07.
- Level: L1 queue and revalidation logic; L2 gateway reconciliation; L3 legs per HIL-08 and HIL-11.
- Preconditions: Offline queue holds denial events and pending intents from TC-35 setup; assignment and credential states change during the outage window, including one revocation; command expiry times recorded per queued intent.
- Steps: 1. Tester restores connectivity. 2. Platform replays zero expired commands and revalidates assignment and credential state per queued item, including revocation. 3. Platform issues a fresh command with a new identity for each intent with valid state. 4. Tester reconciles each item against hardware restore reports plus inspection records where reports fail.
- Expected result: Platform records a per-item reconciliation outcome (completed, reopened, compensated, or denied queue entry), actuates zero doors from expired queued commands, and completes zero steps from pre-loss intent. Physical evidence: restore reports per compartment, fresh command identities, and per-item outcome records. Zero automatic command replay occurs.
- Negative variants: TC-11 power-loss reconciliation; TC-37 out-of-order restore reports.
- Execution: Not run.

### TC-37 Out-of-order events hold completion pending a matched set

- Traces: FR-094, FR-098; INV-24, INV-25; BR-19, BR-20; AC-012, AC-015; EX-05.
- Level: L1 simulator ordering cases; L2 broker ordering cases.
- Preconditions: Simulator and broker record delivery order per event; active assignment with valid credential ready for a door cycle; event set covers acknowledgement, door-open report, occupancy reading, and door-closed report.
- Steps: 1. Tester delivers the door-closed report before the door-open report. 2. Tester delivers the occupancy reading after the close report with a stale reading time. 3. Tester delivers the acknowledgement after the door reports. 4. Tester delivers a fresh matched set in order.
- Expected result: Platform holds the step pending on each out-of-order delivery, completes zero custody steps from a partial or stale set, and completes the step on the matched fresh set with compartment identity agreement. Physical evidence: zero completion records for partial sets and one completion record joined on the correlation identity for the matched set. A skew flag extends zero command lifetime, zero credential lifetime, and zero queued intent freshness.
- Negative variants: TC-03 duplicate ordering pair; TC-38 expired delivery in the set.
- Execution: Not run.

### TC-38 Expired command actuates zero doors at platform and controller

- Traces: FR-095; INV-26; BR-20; AC-024; EX-05.
- Level: L1 platform validator case; L2 broker delivery case; L3 controller leg per HIL-07.
- Preconditions: Door command issued with recorded expiry time and correlation identity; expiry duration per device profile reads Unknown; test setup delays delivery past expiry.
- Steps: 1. Platform evaluates the command at issue and at delivery. 2. Tester delivers the command after the expiry time. 3. Tester inspects platform rejection records and attended door state.
- Expected result: Platform rejects the expired command before issue or records an EVT-11 rejection with reason expired and the correlation identity, and the door record returns to the prior closed state. Physical evidence: zero actuations and zero latch energisation where the device profile records receipt-side expiry support; a profile with support recorded as Unknown records Blocked for the controller leg with a manufacturer gate action.
- Negative variants: TC-03 duplicate delivery inside the validity window; TC-37 stale report set.
- Execution: Not run.

### TC-39 Missing acknowledgement and session record separate timeout outcomes

- Traces: FR-098; INV-24; BR-19; AC-012, AC-015; EX-01, EX-07.
- Level: L1 timeout conversion cases; L2 gateway cases; L3 leg per HIL-04.
- Preconditions: Active assignment with valid credential; acknowledgement deadline value reads Unknown with a named source or an Unknown label recorded before the run.
- Steps: 1. Platform issues the door command. 2. Tester suppresses the acknowledgement while the controller session stays present. 3. Tester suppresses the controller session in a second run. 4. Tester inspects conversion records, step state, and ACT-03 alerts.
- Expected result: Platform records `device_timeout` for the missing acknowledgement and `device_offline` for the missing session, holds the step, blocks a second command to the door, and alerts ACT-03. The run record states the configured deadline value and source, or records Unknown and Blocked for the threshold claim. Physical evidence: elapsed time record, conversion record, and zero door-open completions for suppressed reports.
- Negative variants: TC-36 reconnect after offline conversion; TC-11 power-loss conversion to Unknown.
- Execution: Not run.

## 13. End-to-end journey case (SYS family, PROC-04 to PROC-05)

### TC-40 Deposit to pickup journey completes zero steps on intent

- Traces: SYS family; FR-025, FR-026, FR-027; INV-12, INV-24; BR-07, BR-19, BR-20; AC-002, AC-011; EX-01, EX-02, EX-03, EX-05.
- Level: L2 journey against the simulator endpoint; L3 door legs per HIL-02 on a physical bank.
- Preconditions: Seed tenant, accepted controller, and recipient credential ready per TC-01 and TC-06 setups; journey surface set spans office web, API, and device layer records.
- Steps: 1. Courier deposits per TC-01 steps 1 to 5. 2. Platform holds custody at the pre-command value during each pending leg and advances custody on each hardware confirmation. 3. Recipient picks up per TC-06 steps 1 to 5. 4. Tester holds one leg with zero hardware report and inspects custody state before the inspection record path.
- Expected result: Platform completes each custody step on hardware confirmation, holds custody state at the pre-command value for the suppressed leg, and routes the held leg to an inspection record. Zero steps complete on software intent in the journey record. Physical evidence: per-step door state artifacts with compartment identities, occupancy readings per transition, and custody event records joined per step.
- Negative variants: TC-03, TC-05, TC-09, and TC-10 each inject one fault into the journey at the owning step.
- Execution: Not run.

## 14. Evidence status and traceability

Writers mark this catalog Proposed at issue on 2026-12-15. Execution evidence for this catalog: none. Cases TC-01 to TC-40 each read Not run. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace TC-01 to TC-40 to FR-001 to FR-112 in FR-CAT, to INV-01 to INV-35 substance via the acceptance criteria catalogue, to BR-01 to BR-26 via PROC-CAT, to SYS family journey duties via AC-011 to AC-013, to AC-001 to AC-041 in AC-CAT, to HIL-01 to HIL-17 in HW-TESTPLAN for L3 legs, to SM-DOOR, SM-ASSIGN, SM-PARCEL, SM-RENTAL, SM-CRED, SM-MAINT, SM-DEVICE, SM-EVIDENCE, SM-KEY, and SM-ITASSET in SM-INDEX, and to PROC-01 to PROC-13 with EX-01 to EX-10 in PROC-CAT. Writers trace level duties and coverage counting to the [test levels and coverage model](test-levels-and-coverage.md) (QA-LEVELS).

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A14-qa-verification-engineer | Initial Phase 12 catalog QA-FUNCATALOG: cases TC-01 to TC-40 grouped by deposit, pickup, custody variants, rental, credential, assignment, maintenance, onboarding, offline and reconciliation, and journey, with activity 4 fault map and all cases Not run | Pending A7, A11, and A0 review |
