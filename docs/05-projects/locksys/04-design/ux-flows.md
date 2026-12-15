# LockSys UX Flows

Status: Proposed. Writers restate the end-to-end user journeys from EXPERIENCE.md in the BMAD planning set (dated 2026-08-29) and the module files in `docs/05-projects/locksys/modules/`. Writers name the actor at each step, number the steps, and state the recovery path where a source states one. Writers mark step order Unknown where no source states a sequence. Writers claim no built interface. Readers find the full source path in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md).

Owner role: UX Researcher (`docs/01-roles/ux-researcher.md`).
Reviewers: UI Designer, Frontend Engineer, Mobile Engineer, QA Engineer, Compliance and Privacy roles.
Companion files: [screens-reference.md](screens-reference.md) for frames M1 to M12 and [design-tokens.md](design-tokens.md) for token values.

## 1. Rental flow

Actors: End User (Customer) (ACT-04) drives the flow on web (M3), kiosk (M4), or mobile pattern (M5). Tenant Admin (ACT-02) and Finance Admin configure plans before the flow runs. Sources: `rentals.md` FR-049 to FR-054, `assignment-engine.md` FR-012 to FR-017, `access-credentials.md` FR-018 to FR-020, and the payment decision table in EXPERIENCE.md Section 3. The rentals module PRD describes customer locker booking for daily, weekly, monthly, and annual periods. FR-049 to FR-054 describe tenant subscription management. Writers record that conflict in the contradiction log and write the steps below from the FR set, marking the booking variant as an open question.

1. The End User selects a locker size on the first rental screen.
2. The End User selects a duration or a subscription plan. The system shows the plan comparison where FR-088 applies.
3. The system asks the assignment engine to reserve a matching locker. The engine matches size under FR-012, subscription reservation under FR-015, or day-use assignment under FR-016.
4. The End User pays. The billing module stores the payment method under FR-055 and processes the payment under FR-057.
5. The system activates the rental or subscription under FR-050 and enables the matching features.
6. The system issues a credential for locker access. The End User validates the credential through the PIN, QR, or RFID path in Section 2 of this file.
7. The system shows the confirmation with the locker location, the credential, and the pickup prompt on frame M5.
8. The rentals module meters usage under FR-051 and bills usage under FR-059 at the cycle boundary.
9. The End User upgrades, downgrades, cancels, or renews through FR-052 to FR-054. The system applies upgrades immediately and downgrades at the next billing cycle.

Recovery paths from EXPERIENCE.md Section 3: on a declined card the system shows a payment failure message and prompts the End User to update the payment method. On insufficient funds the system prompts the End User to add a payment method. On subscription expiry the system shows a renewal warning. On webhook failure the system retries with exponential backoff and offers a manual retry. On no available locker the system directs the End User to another location or zone. Step order between payment, activation, and credential issue: Unknown in the sources. Writers record the order above as the coverage order from the SAD rental view and flag it for UX research validation.

## 2. Credential flow

Actors: End User (Customer) (ACT-04), Courier (ACT-05), Maintenance Technician (ACT-08), and a guest holding a temporary credential. Sources: EXPERIENCE.md Section 3 authentication table, `access-credentials.md` FR-018 to FR-024, and SAD Section 6.4 assembled from ADR-005 and ADR-010. Writers mark the order between cache lookup and token checks Unknown, matching the SAD.

1. The actor presents a credential at a kiosk, reader, or client. The actor presents a 6-digit PIN under FR-018, scans a QR code under FR-019, taps an RFID tag under FR-020, or presents a biometric sample under FR-021.
2. The access module receives the credential through the validate operation.
3. The access module checks cached access material in Redis and validates the credential. PIN, QR, and RFID validation target 200ms at p95 under NFR-003. Biometric validation targets 500ms at p95 under NFR-004.
4. On success, the system grants access, logs the access event, and resets the failed-attempt counter under FR-022.
5. On failure, the system shows the remaining attempts. The system allows retry up to five attempts under EXPERIENCE.md. At five failures the system locks the credential for 30 minutes under FR-022 and alerts the administrator. At ten cumulative failures the system revokes the credential permanently.
6. A host generates a guest pass under FR-023 before the guest arrives. The system limits the guest credential in time and scope, notifies the host, and logs every guest access.
7. An administrator revokes a credential under FR-024. The system invalidates the credential immediately, terminates active sessions, logs the revocation, and offers no reactivation path.
8. On a locked account, the actor contacts an administrator. The administrator unlocks the account under the EXPERIENCE.md recovery row. On session expiry, the system redirects the actor to sign-in. On an MFA challenge, the actor completes the challenge or uses a backup code.

Open points writers preserve: the access-credentials module PRD treats a PIN as single-use after success while FR-018 states no single-use rule. The module PRD puts multi-factor authentication out of scope for locker access while the evidence persona needs a second factor. Writers log both points in the contradiction log and test neither behaviour as settled.

## 3. Parcel flow

Actors: Courier (ACT-05) deposits. End User (Customer) (ACT-04) picks up. Site Manager (ACT-03) handles overdue items. Sources: EXPERIENCE.md Journey 2, `parcels.md` FR-025 to FR-030, and `assignment-engine.md` FR-012. Frames: M8 for deposit and M9 for pickup.

Deposit:

1. The Courier scans the assignment QR code or enters the assignment code at the kiosk.
2. The system validates the code, finds the pre-registered parcel under FR-025, and assigns a locker by size under FR-012.
3. The locker door opens.
4. The Courier places the parcel and confirms the deposit under FR-026.
5. The system sends a notification to the recipient and starts the hold period.
6. The locker closes.

Pickup:

1. The End User receives a notification carrying a QR code or PIN.
2. The End User travels to the locker location and opens the pickup screen on frame M9.
3. The End User scans the QR code or enters the PIN through the credential flow in Section 2.
4. The locker door opens.
5. The End User retrieves the parcel and confirms removal under FR-027.
6. The locker closes and the system releases the assignment.
7. The system sends a survey notification. The parcels module records an open question on whether the survey step stays in scope.

Recovery and exception paths: where no suitable locker exists at deposit, the system suggests an alternative location. Where the End User presents an invalid credential, the system shows an error and offers a retry. Overdue handling under FR-028 sends notifications at configured thresholds, escalates, and auto-returns the parcel after 7 days. The Site Manager starts the return-to-sender workflow under FR-029 and the system notifies the Courier. The End User submits a damage claim under FR-030 with evidence attached. Hold timing conflicts across sources. The module PRD sets a 72 hour default hold with reminders before expiry. FR-028 sets auto-return after 7 days. Writers log the conflict in the contradiction log.

## 4. Billing flow

Actors: Tenant Admin (ACT-02) and Finance Manager (ACT-09) administer billing on frame M10. End User (Customer) (ACT-04) pays. Sources: `billing.md` FR-055 to FR-060, `pricing-plans.md` FR-085 to FR-090, `rentals.md` FR-049 to FR-054, and the EXPERIENCE.md payment decision table. Writers mark the order of the coverage actions Unknown, matching SAD Section 6.6.

1. The Tenant Admin defines subscription plans and pricing models under FR-085 and FR-086, or applies a plan template under FR-089.
2. The Customer adds a payment method under FR-055. The Customer applies a discount code under FR-087 where a discount applies.
3. The system generates an invoice with tax figures under FR-056. Tax ownership stays open. FR-056 requires tax calculation on the invoice and the billing module PRD assigns tax to an external service.
4. The system processes payment through the payment gateway under FR-057. FR-057 names Stripe. The module PRD also names Adyen. Writers log the gateway split in the contradiction log.
5. The system bills subscriptions on the recurring cycle under FR-058 and bills metered usage under FR-059.
6. The Finance Manager reviews invoices, usage charges, and revenue reports under FR-056 and FR-060 on frame M10.
7. On a declined card, the system shows the failure message and prompts the payer to update the payment method. On a webhook failure, the system retries with exponential backoff and offers a manual retry.

## 5. Maintenance flow

Actors: Site Manager (ACT-03) raises and schedules work. Maintenance Technician (ACT-08) receives and completes work orders. Tenant Admin (ACT-02) monitors facility state on frames M1 and M2. Sources: `maintenance.md` FR-061 to FR-066, `facilities.md` FR-009 and FR-010 for the alert feed that triggers many work orders, and EXPERIENCE.md Journey 3 decision points for the IT asset variant.

1. The Site Manager or the system creates a work order under FR-061 with a title, description, priority, and locker or asset reference. The system attaches photos where the source requires them.
2. The system assigns a technician under FR-062. The assignment checks availability, skill match, and workload.
3. The system schedules the visit under FR-063 and detects calendar conflicts.
4. The system alerts the technician team and reserves parts under FR-064 where the job needs parts.
5. The Maintenance Technician performs the work and records the outcome. The system locks the affected asset during preventive maintenance under FR-066.
6. The system records the completed history under FR-065 with cost and downtime figures.
7. The system schedules the next preventive maintenance cycle under FR-066 from usage thresholds and raises the next work order automatically.
8. The facilities dashboard shows the locker back in service on frame M2. The Site Manager verifies the state change on frame M1.

Recovery path: where telemetry shows a locker offline, the device offline runbook in `08-operations/runbook.md` directs the Site Manager to mark the locker unavailable, raise a work order, and confirm telemetry resumes before returning the locker to service.

## 6. Evidence flow

Actors: Law Enforcement Officer (ACT-07) acts as custodian. Security Auditor (ACT-11) reviews the trail. Sources: EXPERIENCE.md Journey 4, `evidence.md` FR-037 to FR-042. Frame: M12.

1. The Officer authenticates with badge plus biometric credentials through the credential flow in Section 2.
2. The Officer registers an evidence item with case metadata under FR-037. The system starts the chain of custody.
3. The system checks role and clearance under FR-039 before every access. The system denies unauthorized access with HTTP 403 and raises a security alert.
4. The Officer views the chain of custody timeline on frame M12. The timeline lists every view, transfer, and export in time order.
5. The Officer takes an action. A transfer requires recipient authentication. An export requires a justification and approval under EXPERIENCE.md Journey 4.
6. The system applies a digital signature, writes the immutable audit event under FR-042, and shows a confirmation to the Officer.
7. The Officer exports the evidence record with the custody chain under FR-040 in PDF, CSV, or JSON as FR-040 states.
8. The system archives the record under the retention policy in FR-041 and reports compliance status to the Security Auditor.

Open points writers preserve: retention duration conflicts between a 7 year deletion workflow and indefinite retention. Legal hold has no functional requirement. Court export timing conflicts between 60 seconds and 24 hours. Writers log each point in the contradiction log.

## 7. Cross-cutting interaction rules

Writers restate the EXPERIENCE.md Section 4 and 5 rules that apply to every flow above:

1. The system respects the reduced-motion preference and replaces animation with instant transitions.
2. The system keeps touch targets at 44x44px on mobile and kiosk patterns.
3. The system collapses navigation to a hamburger pattern below desktop width and keeps the primary action reachable.
4. The system announces dynamic content through live regions and keeps focus visible on every interactive element, per the DESIGN.md accessibility contract in `design-tokens.md`.
5. The system shows skeleton loading states with busy signalling while data loads and error banners with a retry action where a load fails.

## Traceability and status note

Writers trace Journey 2, Journey 4, the authentication table, and the payment table to EXPERIENCE.md in the BMAD planning set. Writers trace each numbered step to the FR identifiers cited in the section head. Writers mark every flow Proposed because no built interface evidences the steps. Writers record UX research validation as not run. The UX Researcher validates each flow with participants under the ux-research-plan template before writers mark any step Verified.
