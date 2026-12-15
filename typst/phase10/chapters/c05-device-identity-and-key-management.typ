
= LockSys Device Identity and Key Management (HW-IDENTITY)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: HW-IDENTITY - owner: A10-iot-hardware-architect - status: draft - evidence status: proposed_]]

Owner: A10-iot-hardware-architect (A10 IoT and Hardware Architect), with A12-security-architect (A12 Security Architect) input. Reviewers: A12-security-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation and claims zero executed test.

Readers find full source paths in the source freeze manifest. This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 10 writers produce sibling hardware documents in the same run. Writers reference sibling Phase 10 documents by title in words and link no sibling Phase 10 file from this document until the Phase 10 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

== 1. Purpose and scope

A10 uses this document for Phase 10 activity 2: device identity, onboarding, provisioning, certificates and keys, rotation, revocation, replacement, ownership transfer, decommissioning, and secure reset.

Readers use this document to bind one device identity to one controller, to enrol a controller under a trust anchor, to run mutual TLS (mTLS) from the controller to the device gateway, and to record each key operation in audit. The security requirements catalogue (SEC-CAT) states the controller certificate rule at SEC-020, the command integrity rules at SEC-021 to SEC-024, and the no-secret-in-log rule at SEC-026. The business invariants catalogue (DOM-INV) states the controller binding and provisioning test at INV-28, the tenant scope rules at INV-01 to INV-04, and the door command correlation rules at INV-25 and INV-26. The authentication and idempotency standard (API-AUTHIDEM) states the device gateway leg in Table 1, the certificate values that read Unknown in Table 2, and the tenant propagation pattern in Section 4. The physical and digital state model (DOM-PHYSTATE) states the controller report duties in Section 6. The device command protocol and the MQTT topic contracts govern message shape in sibling Phase 10 documents named in words.

Writers mark each rule Proposed. Writers hold generation location, certificate expiry, rotation window, and revocation latency as Unknown where Section 9 records Unknown. An Unknown value approves no behaviour.

== 2. Device identity model

=== 2.1 One identity per controller

The platform binds one controller to one locker bank at a time (INV-28). The platform authenticates each locker controller with one mTLS client certificate per controller and forbids a shared fleet certificate (SEC-020). A replacement controller receives a new device identity and a new certificate. The platform records the predecessor identity and the successor identity in the replacement audit event (Section 4).

The platform holds one device identity record per enrolled controller. Table 1 states the record fields.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Rule*]), [Device identity], [One unique identity per controller, issued at enrolment. The identity carries zero reuse after revocation or decommission.], [Manufacturer, model, controller revision, firmware version, protocol version], [Recorded at provisioning (INV-28). Each value reads Unknown per model until a device profile record states the value.], [Tenant identity], [Exactly one tenant per record (INV-01, INV-02). The gateway resolves tenant identity from the certificate binding at the crossing (API-AUTHIDEM Section 4).], [Facility identity], [Exactly one facility per record. A binding for a second facility requires a binding change audit event.], [Enumerated locker set], [The named bank and compartment set the certificate authorises. The gateway rejects a message where topic identifiers and certificate binding disagree (SEC-020).], [Certificate fingerprint], [Recorded at enrolment and at each rotation. The fingerprint identifies the certificate in audit records. Key material enters zero log and zero audit record (SEC-026).], [Identity state], [Enrolment pending, accepted in service, suspended, revoked, or decommissioned. Writers mark each state Proposed.], [Provisioning test result], [One matching test result for the firmware and protocol version before assignment enablement (INV-28). The test result joins the test command outcome, door state report, occupancy report, and telemetry record.])]]

The platform enables assignment to compartments behind a controller in accepted state. The platform enables assignment to zero compartments behind a controller in enrolment pending, suspended, revoked, or decommissioned state (INV-28).

=== 2.2 Gateway, kiosk, and controller identities stay distinct

Table 2 separates three device-facing identities. Each identity carries a distinct credential, a distinct binding, and a distinct revocation path.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Identity*], [*Credential (Proposed)*], [*Binding*], [*Revocation effect*]), [Locker controller], [One mTLS client certificate per controller (SEC-020)], [One tenant, one facility, enumerated locker set], [The gateway rejects the controller session. Assignment enablement behind the controller stops under INV-28.], [Device gateway], [Gateway service identity governs the broker and vendor leg duties in the device and controller architecture sibling document], [Tenant-scoped routes per bound certificate], [Gateway credential rotation follows the key management design value in SEC-010, which reads Unknown.], [Kiosk service], [Device-bound credential tied to the site enrolment record (API-AUTHIDEM Table 1, SEC-016)], [Site enrolment and access validation duty], [The kiosk service loses access validation authority. The kiosk holds zero direct data tier access in each state.])]]

A controller certificate authorises zero kiosk service functions. A kiosk service credential authorises zero controller sessions. Writers record a binding mismatch between the three identities as a security event for ACT-11 review.

=== 2.3 Enrolment trust anchor

The platform enrols each controller under an enrolment trust anchor. Table 3 states the enrolment duties.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Duty*], [*Rule (Proposed)*], [*Status*]), [One-time provisioning token], [Enrolment presents a one-time provisioning token. The platform burns the token at issue (SEC-020). Token issue records actor, tenant, facility, device identity, and time. Token values enter zero log and zero audit record (SEC-026).], [Proposed], [Key pair at enrolment], [The enrolment flow receives a locally generated key pair from the controller (API-AUTHIDEM Table 1). Generation location per model reads Unknown (Section 3).], [Unknown per model], [Trust anchor chain], [The platform validates the presented credential chain against the enrolment trust anchor before the platform binds the certificate. Anchor issuer, chain format, and validation failures read Unknown pending the device profile record and the A12 ruling in Section 9.], [Unknown], [Certificate binding at issue], [The platform binds the issued certificate to one tenant, one facility, and the enumerated locker set (SEC-020).], [Proposed], [Provisioning test], [The platform completes provisioning on a matching test result for the firmware and protocol version (INV-28). A failed test keeps the identity in enrolment pending and writes a provisioning failure audit event.], [Proposed], [Firmware record], [Each provisioning event records the firmware version (INV-28).], [Proposed])]]

Writers claim zero trust anchor mechanism for any model at issue. A device profile record states the mechanism per model, controller revision, and firmware version before a build or a test relies on a mechanism in this section.

== 3. Key and certificate lifecycle

=== 3.1 Generation and storage

Generation location reads Unknown per hardware. Writers hold three candidate locations for the device profile record to settle per model: generation in the controller, generation in a fitted secure element, and generation under vendor provisioning with delivery to the controller. A profile record states the settled location with manufacturer evidence before the platform records a generation claim for a model.

Storage follows the fitted hardware. A model that fits a secure element stores private key material in the secure element. A model with no fitted secure element records the storage location as Unknown in the device profile record, and the platform records a risk entry with A10 and A12 owners for the model.

Writers name the ATECC608B secure element family as a candidate in sources. Writers claim zero capability for an exact SKU from the family name. Exact SKU capabilities read Unknown until a manufacturer datasheet for the fitted SKU enters the device profile record. Storage capacity, key export behaviour, algorithm support, and certification statements for a fitted unit each wait for that datasheet evidence.

Private key material enters zero platform log, zero audit record, zero error response, and zero dry-run preview (SEC-026). The platform records key operation events by device identity, certificate fingerprint, actor, tenant, and trace identifier with zero key value.

=== 3.2 Lifecycle operations

Table 4 states one row per lifecycle operation. Each operation writes the audit event named in Section 6.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Operation*], [*Rule (Proposed)*], [*Unknown values*]), [Enrolment], [The platform issues the certificate under the trust anchor in Section 2.3, binds tenant, facility, and locker set, and records the provisioning test result before enablement.], [Anchor issuer and chain format], [Rotation], [The platform issues a successor certificate for the same device identity, binds the successor to the same tenant, facility, and locker set, and records both fingerprints. Overlap behaviour between predecessor and successor certificates reads Unknown pending the A12 ruling.], [Rotation window, overlap rule], [Renewal before expiry], [The platform renews ahead of expiry under the rotation rule. Expiry period and renewal window read Unknown (SEC-020, API-AUTHIDEM Table 2).], [Expiry period, renewal window], [Suspension], [A named actor suspends an identity on suspected compromise or clone evidence. The gateway rejects new controller sessions for a suspended identity. The platform holds assignment enablement behind the controller.], [Suspension authority per tenant], [Revocation], [The platform revokes the certificate at decommission and on confirmed compromise (SEC-020). Revocation terminates the controller session at the gateway. Propagation timing reads Unknown (Section 5).], [Revocation latency target], [Replacement], [A replacement controller receives a new identity and a new certificate. The platform revokes the predecessor certificate, records the predecessor and successor link, and runs a fresh provisioning test (INV-28).], [Link record format], [Ownership transfer], [A transfer between tenants or facilities revokes the prior binding, re-enrols the controller under the receiving tenant, and records authorisation from each tenant. Wipe duties on transfer read Unknown per model (Section 3.3).], [Authorising roles, wipe method], [Decommission], [The platform revokes the credential at decommission (SEC-020), closes assignment enablement, and records the decommission actor and time. Secure reset evidence follows Section 3.3.], [Reset method per model])]]

=== 3.3 Decommission and secure reset

The platform records a decommission complete on revocation plus a reset result for the model. A model with a documented secure reset records the reset outcome and the evidence reference from Section 7. A model with zero documented reset records reset capability Unknown. Writers claim zero verified wipe for a model with an Unknown reset record.

A decommissioned identity returns to service under zero condition. A controller that returns from decommission enrols as a new identity under a new one-time provisioning token.

== 4. Credential-to-device binding

The certificate binding carries tenant identity, facility identity, and the enumerated locker set (SEC-020). The gateway resolves tenant identity from the certificate binding at the crossing and compares the binding against the identifiers in the message at the gateway (API-AUTHIDEM Section 4). A mismatch rejects the message and writes a security event naming the device identity and the mismatched identifiers with zero key value.

Holder credentials bind apart from device identity. An access credential scopes to one tenant and to one compartment or one named compartment set, with a stated expiry or use count (INV-18, SEC-006). The platform validates holder, tenant, credential state, assignment match, and expiry before command issue (DOM-PHYSTATE Section 3.1). A controller certificate proves controller identity for a message. A holder credential proves holder authorisation for a door step. Each proof stands apart, and each proof substitutes for zero part of the other proof.

A binding change writes an audit event with the prior binding, the new binding, the actor, and the reason. The platform applies a binding change to zero in-flight door command. An in-flight command completes under the correlation rules in INV-25 or routes to divergence handling in DOM-PHYSTATE Section 4.

Tenant isolation duties apply to the device record. A cross-tenant binding attempt fails validation and writes a security log entry naming both tenant identities and the actor (INV-01, INV-02, SEC-017).

== 5. Anti-clone duties and revocation propagation

=== 5.1 Anti-clone duties

The platform enforces four anti-clone duties at enrolment and in service:

+ One certificate per controller. The platform forbids a shared fleet certificate (SEC-020).
+ One-time token burn. The platform burns the provisioning token at issue, so a second enrolment under one token fails (SEC-020).
+ Duplicate identity detection. The gateway flags a certificate fingerprint or a device identity presented from a second concurrent session. Detection thresholds and session rules read Unknown pending the gateway profile record in Section 9.
+ Clone response. A confirmed clone or compromise suspends the identity, stops assignment enablement behind the controller, alerts ACT-03 and ACT-11, and routes handling to incident records. ACT-10 owns device fault facts. A12 owns the security disposition.

Writers claim zero clone resistance for any model at issue. Clone resistance per model reads Unknown until manufacturer evidence and hardware-in-the-loop results enter the device profile record (Section 7).

=== 5.2 Revocation propagation lag

Certificate expiry period, rotation window, and revocation latency read Unknown (SEC-020). Writers set zero numeric latency target in this document.

The platform records three timestamps per revocation: the revocation record time in the platform, the gateway effective time, and the controller acknowledgement time where the model reports acknowledgement. A controller offline at revocation records acknowledgement Unknown. The platform measures elapsed time from revocation record to gateway effective time per identity and reports the elapsed values for A10 and A12 review. Reader guidance: hold credential revocation under INV-19 separate from device certificate revocation. INV-19 governs holder credential invalidation in the platform record and carries the KPI-06 measurable definition in the business KPI model. Device certificate revocation governs controller session acceptance at the gateway.

Offline effect for a revoked certificate reads Unknown pending the SEC-009 ruling on offline credential acceptance with A12 review (INV-21, API-AUTHIDEM Section 10 item 8). Writers claim zero offline revocation behaviour in this document.

== 6. Audit events per operation

Table 5 states one audit event per key operation. Each event records actor, tenant identity, facility identity, device identity, certificate fingerprint, timestamp, correlation identifier, and outcome. Each event carries zero secret value, zero token value, and zero key value (SEC-026).

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Operation*], [*Audit event*], [*Extra fields*]), [Provisioning token issued], [`device.enrol.token_issued`], [Tenant, facility, device identity, issuer actor], [Enrolment presented], [`device.enrol.presented`], [Presented fingerprint, firmware version, outcome], [Token burned], [`device.enrol.token_burned`], [Token reference with zero token value], [Certificate bound], [`device.cert.bound`], [Tenant, facility, enumerated locker set, fingerprint], [Provisioning test recorded], [`device.provision.test_recorded`], [Test outcome per signal, firmware, protocol version], [Binding changed], [`device.binding.changed`], [Prior binding, new binding, actor, reason], [Rotation issued], [`device.cert.rotated`], [Predecessor fingerprint, successor fingerprint], [Identity suspended], [`device.identity.suspended`], [Reason, actor, scope of suspension], [Certificate revoked], [`device.cert.revoked`], [Reason, actor, revocation record time], [Gateway effective], [`device.cert.revocation_effective`], [Effective time at the gateway, elapsed value], [Replacement linked], [`device.identity.replaced`], [Predecessor identity, successor identity, bank identity], [Ownership transferred], [`device.identity.transferred`], [Supplying tenant, receiving tenant, authorisers, wipe result or Unknown], [Decommission requested], [`device.decommission.requested`], [Actor, reason, linked work record], [Decommission recorded], [`device.decommission.recorded`], [Revocation reference, reset result or Unknown, reset evidence reference], [mTLS rejection], [`device.session.rejected`], [Reason: expired, revoked, suspended, binding mismatch, unknown fingerprint], [Clone suspect flagged], [`device.identity.clone_suspected`], [Fingerprint, session identifiers, detector rule reference])]]

Event names carry Proposed status pending the event contracts sibling document. Writers hold name format Unknown until A11 records the contract.

== 7. Verification duties

Table 6 states the evidence each capability claim needs before a model enters assignment enablement. Writers mark each row Open at issue. Zero rows carry executed evidence in this document.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Claim*], [*Evidence required*], [*Method*], [*Owner*], [*Status*]), [Per-device certificate and mTLS per model and firmware], [Manufacturer datasheet or vendor security manual for the fitted model, plus gateway negotiation test], [Test, Inspection], [A10 with A12 review], [Open, hardware-in-the-loop required], [Generation location per model], [Manufacturer evidence naming the generation location for the fitted unit], [Inspection], [A10], [Unknown per model], [Secure element fit and exact SKU capability], [Manufacturer datasheet for the fitted SKU entered in the device profile record. The ATECC608B family name in sources supports candidate status, and zero SKU claim.], [Inspection], [A10 with A12 review], [Unknown until datasheet evidence attaches], [Key storage location and export behaviour], [Datasheet statement plus hardware-in-the-loop key operation test on the fitted revision], [Test], [A10], [Unknown per model], [Rotation and renewal], [Gateway contract test with successor and predecessor fingerprints under the recorded window], [Test], [A10 with A12 review], [Blocked on window values in Section 9], [Revocation propagation], [Timed revocation run per gateway build, with record, effective, and acknowledgement timestamps], [Test, Monitor], [A10 with A12 review], [Blocked on latency target in Section 9], [Anti-clone detection], [Duplicate session test at the gateway with the recorded threshold rule], [Test], [A12], [Blocked on threshold rule in Section 9], [Secure reset at decommission], [Manufacturer reset procedure plus a decommission run record per model], [Demonstration, Inspection], [A10 with ACT-10 input], [Unknown per model], [Provisioning test before enablement], [Test command outcome, door state report, occupancy report, and telemetry record for the firmware and protocol version (INV-28)], [Test, hardware-in-the-loop], [A10 with ACT-10], [Open per model])]]

A model with an Open row holds the affected claim at Proposed or Unknown. The platform enables assignment behind a controller under INV-28 on the provisioning test result. Test evidence for this document: none. Product implementation evidence in the tracked repository: none.

== 8. Responsible parties

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Duty*], [*Responsible party*], [*Consulted*]), [Device profile record per model], [A10-iot-hardware-architect], [ACT-10 Hardware Integrator], [Enrolment trust anchor ruling], [A12-security-architect], [A10-iot-hardware-architect], [Certificate values: expiry, rotation window, revocation latency], [A10-iot-hardware-architect proposes, Security Engineer function approves with A12 review], [A11-messaging-integration-architect for gateway timing], [Clone disposition and suspension security call], [A12-security-architect], [ACT-11 Security Auditor, ACT-03 Site Manager], [Site acts: enrolment visit, replacement, decommission], [ACT-03 Site Manager records; ACT-08 Maintenance Technician executes on site], [ACT-10 Hardware Integrator for device faults], [Audit completeness review], [ACT-11 Security Auditor], [A12-security-architect])]]

== 9. Open decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*\#*], [*Decision*], [*Owner role*], [*Impact*]), [1], [Enrolment trust anchor issuer, chain format, and validation failure handling], [A12-security-architect with A10 input], [Section 2.3 enrolment path waits for vendor evidence], [2], [Certificate expiry period, rotation window, and predecessor overlap rule], [A10-iot-hardware-architect proposes; Security Engineer function approves with A12 review], [Section 3.2 rotation and renewal values stay Unknown], [3], [Revocation latency target and measurement cohort], [A10-iot-hardware-architect with A12 review], [Section 5.2 elapsed-value reporting carries zero pass line], [4], [Generation location and storage location per model, secure element SKU selection with datasheet evidence], [A10-iot-hardware-architect with A12 review], [Section 3.1 claims stay Unknown per model], [5], [Duplicate session detection thresholds and clone suspension authority per tenant], [A12-security-architect], [Section 5.1 detection duty waits for gateway rules], [6], [Ownership transfer authorising roles and wipe verification per model], [A12-security-architect with A10 input], [Section 3.2 transfer row waits for the ruling], [7], [Offline effect of a revoked certificate under the SEC-009 ruling], [Compliance Officer function (A13) with A12 review], [Section 5.2 offline sentence stays Unknown], [8], [Audit event name format for device key operations], [A11-messaging-integration-architect with A10 and A12 review], [Section 6 event names carry Proposed status])]]

Approval record: none. Approver: Unknown. Date: 2026-12-15.

Writers trace Section 2 to SEC-020, INV-01, INV-02, INV-28, and API-AUTHIDEM Table 1. Writers trace Section 3 to SEC-010, SEC-020, SEC-026, and API-AUTHIDEM Table 2. Writers trace Section 4 to INV-02, INV-18, SEC-006, SEC-017, and SEC-020. Writers trace Section 5 to SEC-020, INV-19, INV-21, and SEC-009. Writers trace Section 6 to SEC-025 and SEC-026. Writers trace Section 7 to INV-28 and SAF-007 in SEC-CAT.

== 10. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A10-iot-hardware-architect with A12-security-architect input], [Initial Phase 10 draft: device identity model, mTLS and enrolment trust anchor, key lifecycle with secure element candidate status, credential-to-device binding, anti-clone duties, revocation timestamps, audit events, and verification duties], [Pending A12 and A0 review])]]
