
= LockSys End User Guide (UG-ENDUSER)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: UG-ENDUSER - owner: A18-technical-documentation-engineer - status: draft - evidence status: proposed_]]

Status: Proposed. No live LockSys system backs the steps in this guide. Writers claim zero implementation evidence, zero test results, and zero approvals from this guide. The A18 Technical Documentation Engineer owns this guide with A8 frontend and accessibility input. The A8 Frontend and Accessibility Architect, the A12 Security Architect, and the A0 Documentation Architect review this guide.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial and support documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the source freeze manifest. Writers cite zero archive paths in this guide.

== 1. Who this guide serves and sample values

You use this guide to find a locker, collect a parcel, rent a locker, return items, and get help. Writers map each screen step to the screen inventory (SCR-REC-006, SCR-REC-007, SCR-REC-012) in the screen inventory (UX-SCREENS). Writers take pickup steps from SM-PARCEL and the wording ladder BR-19, rental steps from SM-RENTAL, and door-fault steps from SM-DOOR and EX-03. Writers take credential rules from the authentication and idempotency standard (API-AUTHIDEM) and the security architecture (SEC-ARCH).

Frame values in this guide carry sample labels. Frame 06 shows parcel P-221 in locker L-08, Zone C, Central Campus, with a credential that expired at 08:00. Frame 21 shows command CMD-8841 for the same sample parcel and locker. Frame 08 shows locker L-21, Zone A (size L), a sample total of \$10.00, and rates marked Assumption. Record the live values from your notice and your screen. Sample values prove zero live fact about your parcel, your locker, your fee, or a support contact.

\_Plain rule for door steps.\_ Each screen names the strongest step the locker sensors have reported. Read the step in Table 1. Treat each earlier step as an attempt record. Treat sensor reports as the outcome record.

== 2. Find your locker

+ Open your notice. Read the site name, zone, locker number, and parcel reference in text. Locker location information appears in text on the notice. A map image carries zero location information on its own (SCR-REC-006, A11Y-007 pattern).
+ Arrive at the named site and zone. Match the locker number on the physical label with the locker number in your notice.
+ Stop at a mismatch between the label and your notice. Contact support under Section 9. Quote your parcel reference and the locker number in your notice. A wrong-compartment report blocks the completion record and alerts site staff with both compartment identities (SM-DOOR guard). Staff resolve the mismatch before a pickup completes.
+ Use a reachable locker where your assignment names one. Facilities provide ADA-compliant lockers under FR-011 with at least 5 percent of lockers and no fewer than one of each type where facility counts apply. Commissioning values per unit read Unknown pending a unit record (A11Y-009). Contact support under Section 9 where your assigned locker stays out of reach. Quote the locker number from your notice.

== 3. Pick up a parcel and read each step

Entry: your pickup notice, a phone pickup screen, or a kiosk pickup screen.

+ Go to the locker in your notice. Present your credential at the kiosk or on your phone. A PIN entry offers an alternative to QR scanning at the kiosk (Proposed, SCR-KIOSK-006 pattern).
+ Read each step on the screen as the locker reports progress. Open the door after the door-observed-open step appears.
+ Take your parcel. Close the door fully.
+ Wait for the pickup recorded step before you leave. Credential acceptance alone completes zero pickup.

\_Table 1: Pickup wording ladder (SCR-REC-007, BR-19)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Screen wording*], [*What the step proves*], [*Your next step*]), [Credential accepted], [The platform accepted your credential for this locker], [Wait for the next step], [Command submitted], [The platform sent one door command. The command carries a command reference], [Wait. Claim zero door fact from this step], [Acknowledged], [The controller accepted the command. Acceptance time appears beside the command reference], [Wait for a door sensor report], [Door observed open], [A door sensor reported the door open for your locker], [Open the door. Take your parcel. Close the door], [Parcel removed and door closed by you], [You confirmed removal and closure on the screen], [Wait for the next two steps], [Compartment empty confirmed], [A sensor reported the compartment empty. The report proves item presence changed. The report proves zero parcel identity], [Wait for the pickup recorded step], [Pickup recorded], [The platform joined the door-closed report and the empty report], [Pickup completes. Keep your notice record])]]

Frame 06 states the completion rule in sample form: pickup completes after L-08 reports door closed and compartment empty. Writers restate the rule with your live locker number in place of L-08.

== 4. Recover from an expired credential

Frame 06 (SCR-REC-007 support path) shows this state for sample parcel P-221: the credential expired at 08:00, L-08 stayed closed, zero door opened, and the parcel stayed in L-08 with pickup incomplete.

+ Stop presenting the expired credential. Repeated failed presentations count toward credential lockout (SEC-007). Support issues a fresh credential for recovery.
+ Call support or use the Request new credential action on your screen. Use the support number on your live pickup screen or site notice. Frame 06 shows a sample number, 0800 555 0142, with sample hours from 07:00 to 22:00 and a press-option-2 prompt for pickup help. Writers flag the number and the hours as sample values. Live values read Unknown pending a site support record.
+ Quote your parcel reference and your locker number. Support checks your identity before support sends a new credential.
+ Use the new credential at the same locker. The expired credential carries zero further use. A fresh issue creates a new credential record (SM-CRED expired state).
+ Share zero code with any caller. Support sends zero code by voice (frame 06 step text).

Pickup then follows the ladder in Table 1 from the new credential.

== 5. Recover when the door does not open

Frame 21 (SCR-REC-012) shows a second fault state for sample parcel P-221 in sample locker L-08: the credential was accepted, command CMD-8841 was acked and then expired, the door reported closed and latched throughout, and the parcel stayed in L-08. The screen headline reads: Door did not open. Locker L-08 stayed closed. No parcel moved. Pickup incomplete (EX-03, SM-DOOR).

+ Step back from the door. Force zero door by hand. Pull zero door against a latched report.
+ Read the evidence list on your screen. Match the locker number in the list with your notice. Report a mismatch under Section 2, step 3.
+ Request a fresh credential from support under Section 4. Use the Contact support or Request new credential action on the screen.
+ Wait for technician clearance. A technician checks the locker under a work order before a new command issues. Recovery needs a fresh credential plus technician clearance after the fault clears (frame 21 recovery path).
+ Return to the locker with the fresh credential after support confirms clearance. Follow Table 1. Pickup completes on door-closed and compartment-empty reports for your locker.

Sections 4 and 5 name two distinct faults. Section 4 covers a credential that expired before a command issued. Section 5 covers a command that the controller acked and then expired with the door closed throughout.

== 6. Rent a locker and read the fee

Entry: a rental screen where you choose compartment size and duration.

+ Choose a size and a duration. Read the assigned locker number, zone, and size class in text before you pay.
+ Read the full fee breakdown before you confirm payment. Confirm each line in Table 2 against your screen. Ask support under Section 9 before you pay where a line carries zero value or zero label.
+ Confirm payment through the payment provider screen. LockSys v1 holds zero custom payment processing. The provider charges you as the renter (frame 08 payment note).
+ Record the locker number, plan name, rental start date and time, and total due from your confirmation screen. Frame 08 shows a sample rental active since Day 1 at 09:00 for sample locker L-21, Zone A.

\_Table 2: Rental fee lines from frame 08, sample values\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Fee line*], [*Sample value on frame 08*], [*Status*]), [Base: 2 days at daily rate], [\$6.00], [Rate value: Assumption sample], [Space size uplift (L)], [\$1.00], [Plan rule MOD-15. Value: Assumption], [Overdue: 1 day at overdue rate], [\$3.00], [Sample line for one overdue day], [Grace window], [Zero value shown], [Unknown tenant policy], [Total due now], [\$10.00], [Sample total. BR-24 metering. INV custody split])]]

Read each line in plain terms:

- \_Base\_ counts your rental days at the daily rate for your size class.
- \_Space size uplift\_ adds the amount for the larger size class under your plan.
- \_Overdue\_ adds a charge per overdue day at the overdue rate. Frame 08 shows one overdue day in the sample.
- \_Grace window\_ states the period after your term ends before the overdue charge starts. The value reads Unknown tenant policy in frame 08. Read the grace value on your live rental screen where your tenant records one.

\_Metering start: open decision.\_ Frame 08 carries an open tension for readers: PROC-06 starts metering at payment bind, and BR-24 ties metering to confirmed rental start. The Finance Lead rules on the start point before build. Writers claim zero resolved start rule in this guide. Read the rental start date and time on your confirmation screen. That recorded start governs your stay record pending the ruling.

== 7. Return items and settle a rental

Frame 08 lists four settlement steps. Writers restate the steps for your return visit:

+ Return your items to the rented compartment.
+ Close the door fully. Door-closed and compartment-empty evidence ends custody for the rental.
+ Wait for the settlement steps on screen. The system meters your stay and records each fee line from Section 6.
+ Read the invoice breakdown before you leave. The invoice records the base charge, the size uplift, and each overdue line with the total due.

Stay at the locker until the screen shows the completed return state. A return step with a door fault follows Section 5 from your rental screen. A parcel return-to-sender collection completes on the same door-closed and empty reports at the assigned compartment where staff direct a return (UJ-02 return step pattern).

== 8. Your information: what shows where

\_Table 3: Information shown on each surface\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Surface*], [*Information in text*], [*Information held from view*]), [Pickup notice and pickup screen], [Parcel reference, site, zone, locker number, credential expiry in text, ladder step, support actions], [Credential code value renders zero time before the identity wallet gate passes (SCR-REC-004 pattern)], [Kiosk screen], [Locker number, door instruction after a grant, ladder progress, denial or lockout state in text], [PIN digits wipe at completion, at timeout, and at return to the attract screen (PRI-008)], [Error and denial screens], [Denial reason in text, expiry time, next valid action], [Zero submitted credential value in error text (SEC-026)], [Phone notifications and deep links], [Record reference for your parcel or rental], [Zero PIN, zero QR payload, and zero guest pass secret ride a push payload or a deep link (PRI-001 pattern in SEC-ARCH Section 6.4)], [Support case handling], [Parcel reference, locker number, ladder results, fault state], [Support sends zero code by voice. Share zero code with callers (frame 06 rule)], [Rental and payment screens], [Locker number, plan, fee lines, rental start, total due], [The payment provider handles card payment in v1. LockSys holds zero custom payment processing (frame 08 note)])]]

Court-grade custody detail and staff audit trails stay outside end user surfaces. SEC-ARCH Section 6.4 states the platform rule behind Table 3: logs, audit records, error responses, and previews carry zero PIN value, zero full QR payload, zero access token, zero refresh token, and zero client secret.

== 9. Get help

+ Use the Contact support action on your pickup, rental, or door-fault screen. Use the Request new credential action for an expired or refused credential.
+ Have ready: your parcel reference or rental locker number, the locker number from your notice, the date and time, and the screen wording you last saw (for example Credential expired or Door did not open).
+ State the fault in one sentence. Give the parcel reference and locker number first. Describe the last ladder step on screen second.
+ Follow the identity check from Section 4 before support issues a new credential.
+ Record the support reference from your case screen where the surface shows one. Quote the reference on each later contact.

Support number reminder from Section 4: 0800 555 0142 and hours from 07:00 to 22:00 are frame 06 sample values. Use the live number and hours on your pickup screen or site notice. Live values read Unknown pending a site support record.

== 10. Make screens easier to read and use

- \_Larger text.\_ Cards grow at 200 percent font scaling with locker identity, price, and expiry held visible and zero truncation (A11Y-006, AC-035 pattern). Increase text size in your device settings or the screen text control where your surface offers one. Read the locker number and each fee line again after the size change.
- \_Screen reader labels.\_ Each ladder step announces the result in text with the locker identity and the PIN alternative in the label (A11Y-007). Screen reader users hear the strongest reported step from Table 1, never a step ahead of sensor evidence.
- \_PIN alternative.\_ Kiosk credential entry offers PIN entry beside QR scanning (Proposed, SCR-KIOSK-002 pattern). Use the entry form your credential supports.
- \_Words beside colour.\_ Status appears in words beside each colour marker. Zero status relies on colour alone (A11Y-004).
- \_Kiosk controls.\_ The tactile keypad mirrors each PIN action. Audio prompts mirror screen text and speak zero PIN digits (A11Y-008). Audio provision per device model reads Unknown pending a device profile record. Ask site staff where your kiosk model provides zero audio prompt.
- \_Reachable lockers and support.\_ Section 2 names the FR-011 locker counts. Commissioning reach, knee space, and door swing values read Unknown per unit pending a unit record (A11Y-009). Contact support under Section 9 where your assigned locker or kiosk control stays out of reach. Quote the locker number from your notice.

Writers claim zero WCAG compliance verdict from this guide. A11Y-001 holds the WCAG 2.2 AA candidate pending a ruling. Defect OD-07 on input border contrast stays open against A11Y-005.

== 11. Open values

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Item*], [*Status*], [*Owner*]), [Live support number, support hours, and phone menu options per site], [Unknown. Frame 06 values carry sample labels], [Site support record owner with A12 review], [Rental daily rates, size uplifts, and overdue rates], [Assumption sample values from frame 08. \$6.00 base, \$1.00 uplift (L), \$3.00 overdue day, \$10.00 total], [Finance Lead with A17 input], [Metering start point: payment bind against confirmed rental start (PROC-06 against BR-24)], [Contradictory. Finance Lead rules before build], [Finance Lead], [Grace window per tenant], [Unknown tenant policy], [Tenant policy owner], [Kiosk audio provision and prompt set per device model], [Unknown per device profile], [A10 with A8 review], [Reachable locker commissioning values per unit], [Unknown per unit], [Site owner role with A8 review], [WCAG conformance claim per surface], [Unknown pending the A11Y-001 ruling. OD-07 stays open], [A8-frontend-accessibility-architect with A12 review])]]

Approval record: none. Approver: Unknown. Date: 2026-12-15.

Writers trace Section 2 to SCR-REC-006, FR-011, and A11Y-009. Writers trace Section 3 to SCR-REC-007, SM-PARCEL, BR-19, and frame 06. Writers trace Section 4 to frame 06, SM-CRED expiry states, and SEC-007. Writers trace Section 5 to frame 21, SCR-REC-012, EX-03, and SM-DOOR. Writers trace Section 6 to frame 08, SM-RENTAL, MOD-15, BR-24, PROC-06, and PROC-12. Writers trace Section 7 to frame 08 settlement steps and INV custody split. Writers trace Section 8 to SEC-026, PRI-001, PRI-008, and API-AUTHIDEM Section 2. Writers trace Section 9 to SCR-REC-010 support report duties. Writers trace Section 10 to A11Y-002 to A11Y-010 and AC-035. Writers claim zero implementation and zero live rate, number, or conformance verdict from a citation.

== 12. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A18-technical-documentation-engineer with A8-frontend-accessibility-architect input], [Initial Phase 14 draft: plain-language find, pickup ladder, and rental return tasks, frame 06 expired-credential recovery, frame 21 door-failed recovery, frame 08 fee reading with Assumption labels, privacy surface table, accessibility helps with sample support number flagged, and open values], [Pending A8, A12, and A0 review])]]
