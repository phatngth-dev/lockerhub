---
id: DATA-CLASS
title: LockSys Data Classification and Flow
status: draft
owner: A13-privacy-compliance-specialist
reviewers:
  - A12-security-architect
  - A9-data-multitenancy-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "6ad365d56057191dd83abdaff8f8406a275ecb5e"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Data Classification and Flow (DATA-CLASS)

Status: draft. Evidence status: Proposed. The Privacy and Compliance Specialist (A13) owns this classification with input from the Security Architect (A12) on sensitivity bands, access roles, and provider exposure. The Data and Multitenancy Architect (A9) and the Documentation Architect (A0) review this document. A12 supplies authorization input from the security requirements catalogue. Approval record: none. Approver: Unknown. Writers claim no compliance status from this document. Writers claim no legal determination from this document.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources with labels in words in the body. Writers cite zero archive paths in this document.

Checker note for parallel writers: Phase 08 writers produce sibling documents in the same run. Writers reference sibling Phase 08 documents by label in words and link no sibling Phase 08 file from this document apart from the companion retention document named in Section 1. The coordinator reruns `python3 docs/tools/check_docs.py` at integration.

## 1. Purpose, scope, and companion document

A13 uses this document for Phase 08 activity 5: classify personal data, credentials, operational telemetry, evidence data, and financial data, and map access rules and provider exposure per class. A12 supplies input on sensitivity bands and on access roles from the authorization matrix. Readers pair this document with the companion [retention, deletion, and legal hold document](retention-deletion-and-legal-hold.md) (DATA-RETENTION). DATA-CLASS names the class, the sensitivity band, the store, the flow, the access roles, and the provider exposure. DATA-RETENTION names the period, the disposal method, and the legal hold gate per class.

Writers trace class rows to the invariants in the [business invariants catalogue](../03-domain/business-invariants.md) (DOM-INV), to INV-31, INV-32, and INV-33 in particular, and to the privacy rows PRI-001 to PRI-008 in the [security, privacy, safety, and accessibility requirements](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Writers trace custody classes to the evidence state machine in [state machine SM-EVIDENCE](../03-domain/state-machines/evidence-custody.md). Writers trace actor labels to ACT-01 to ACT-12 in the [persona and role catalog](../01-product/persona-role-catalog.md). Writers trace vertical variation to the rows in the [vertical catalog](../01-product/vertical-catalog.md) (VERT-CAT). Section 8 of the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md) holds the provenance pointer for source labels used in words in this document.

Writers hold three scope limits. First, this document sets zero retention period value; DATA-RETENTION owns period values and holds each period Unknown with a source-stated label where a source states a value. Second, this document names provider roles from PRI-006 and approves zero provider data flow; Section 5 records the flow review gate per provider. Third, this document states framework applicability as Unknown per PRI-007; Section 7 names the candidate regimes and the counsel escalation path.

## 2. How to read this classification

**Sensitivity band.** Writers propose three bands and ask A12 and A13 to confirm the scale in a decision record. Band Restricted covers records where disclosure exposes a credential path to a compartment, breaks an evidence chain, or reveals a payment instrument reference at full value. Band Confidential covers personal records and tenant operational records tied to a named person. Band Internal covers tenant records with a weak or absent tie to a named person. A band states a handling tier for access review and export review. A band asserts no legal classification.

**Owner role.** The owner cell names the delivery role accountable for the classification row, A13 in each row, plus the runtime record owner from the ACT roster where a runtime role owns the record in day-to-day operation. A runtime owner holds record duties inside tenant scope. A13 holds classification, retention, and hold duties across tenants.

**Where stored.** Store names state Proposed logical store names. A9 owns physical store names, technology choices, and tenant scoping mechanics in the sibling data architecture document. Writers assert zero physical placement claim in this document. Each store scopes to one tenant per INV-04 in DOM-INV.

**Flow.** The flow cell states the lifecycle chain collected, stored, exported, deleted. DATA-RETENTION owns the deletion gate per step. Section 4 narrates each chain with a named actor at each step.

**Access roles.** The access cell names ACT anchors with read or write scope from SEC-012 to SEC-016 and SEC-019 in SEC-CAT. A scope narrows a role and expands no role. A deny rule in SEC-CAT governs where this table and SEC-CAT disagree; A0 routes the conflict to A12 and A13 at the phase gate.

**Provider exposure.** The provider cell names a provider where a source names the provider. Naming a provider approves no flow. PRI-006 requires a data flow review per named provider before integration work starts. Section 5 states the review record.

**Status.** Each row carries Proposed status for the classification and Unknown status for each value Section 6 lists as open.

## 3. Classification table

| ID | Data class and examples | Owner role | Sensitivity | Where stored (Proposed store name) | Flow: collected to stored to exported to deleted | Access roles | Provider exposure |
|---|---|---|---|---|---|---|---|
| CLASS-01 | Personal identity: tenant staff accounts, end-user account identity, contact details, recipient name and destination details for pickup notice, host identity for a guest credential | A13 classification; ACT-02 Tenant Admin record owner per tenant; ACT-01 Platform Admin record owner at platform scope | Confidential; Restricted where a contact detail serves as a delivery destination for a credential twin | Identity store (Proposed) | Collected at sign-up, invitation, or tenant administration -> stored in the identity store under one tenant scope -> exported in a tenant offboarding export or a subject-rights export under a logged export record -> deleted or anonymized per DATA-RETENTION after the schedule gate and the hold check pass | ACT-01 platform scope; ACT-02 own tenant; ACT-04 own record; ACT-12 support lookup with a support grant and no bulk export; ACT-11 audit read of identity audit facts | SendGrid and Twilio named-only for notice delivery; template content, recipient fields, region, and terms Unknown per Section 5 |
| CLASS-02 | Credentials and secrets-adjacent records: credential references, issuance and revocation events, failure counters, token references, webhook signing-secret references, controller certificate references; PIN values, full QR payloads, access tokens, refresh tokens, client secrets, and webhook signing secrets fall outside log and audit records | A13 classification; A12 security input; ACT-01 and ACT-02 grant owners per scope | Restricted | Credential reference store (Proposed); secret values in a managed secret store (Proposed name; mechanism Unknown) | Collected at issuance presented by the issuer surface -> stored as a reference with holder, scope, and expiry rule and a secret value in the secret store -> exported as a reference count and event fact in an audit export with zero secret value -> deleted or anonymized per DATA-RETENTION; revocation invalidates the platform record at once in the worded source target per INV-19 | ACT-01 and ACT-02 issuance within scope; ACT-04 own credential wallet actions; ACT-11 identity audit read; ACT-07 evidence clearance reads (no holder presentation duty); kiosk service under a device-bound credential with a short session | No named provider. Contract and hosting terms for a secret store read Unknown |
| CLASS-03 | Parcel and customer operational records: parcel custody events, assignment and reservation records, rental records, key custody records, IT asset custody records, occupancy and door-state results tied to an item and a holder | A13 classification; ACT-03 Site Manager operational owner; ACT-05 Courier and ACT-04 End User as record subjects per lifecycle | Confidential where a record ties an item to a named holder; Internal for a compartment state record with no holder tie | Operational custody store (Proposed) | Collected at deposit, pickup, rental start, checkout, and return events confirmed by hardware reports -> stored under one tenant scope with compartment identity and door-state result -> exported in a tenant export or an operational report under a logged export record -> deleted or anonymized per DATA-RETENTION per lifecycle schedule | ACT-03 facility and assignment scope; ACT-04 own records; ACT-05 assigned shift tasks; ACT-06 IT asset scope for IT records; ACT-12 parcel oversight and rental lookup; ACT-11 audit read | SendGrid and Twilio named-only for recipient and custodian notice; fields per notice read Unknown per Section 5 |
| CLASS-04 | Evidence and custody records: evidence registration, case reference, custody chain events with giver, receiver, item, compartment, and time, clearance denial records, tamper events, export log records, dispute freeze records | A13 classification; ACT-07 Law Enforcement Officer custodian record owner; A13 schedule authority for disposal | Restricted | Evidence custody chain store, append-only (Proposed); export staging store for governed exports (Proposed) | Collected at registration and at each hardware-confirmed custody event -> stored append-only with tamper-evident protection per INV-34 -> exported with the full custody chain under a logged export record per INV-33 -> disposed per DATA-RETENTION through the SM-EVIDENCE Released to Disposed gate with a hold check and an ACT-11 disposal record | ACT-07 evidence and evidence locker read; ACT-11 evidence audit read; ACT-01 or ACT-02 with an evidence clearance grant; ACT-03 facility scope with zero evidence export right; ACT-12 zero evidence custody detail | No named provider. Export recipient list per tenant reads Unknown |
| CLASS-05 | Financial and billing records: plan and subscription records, invoices, charges, payment references, refund records, billing export records | A13 classification; ACT-09 Finance Manager record owner; ACT-02 Tenant Admin tenant billing scope contact | Confidential; Restricted for a payment instrument reference value | Billing store (Proposed) | Collected at plan selection, metering close (contested payment-bind-to-first-access interval carries the COM-METER §5 tension flag; charge treatment UNKNOWN pending the Finance Lead ruling), and payment attempt events -> stored as platform payment references with raw card data at the payment provider per PRI-001 -> exported in a tenant offboarding export and in finance reports under a logged export record -> deleted or anonymized per DATA-RETENTION; invoice period values read Unknown pending counsel input in DATA-RETENTION Section 5 | ACT-09 billing, plan, and subscription read; ACT-02 own tenant billing administration; ACT-01 cross-tenant billing read at platform scope; ACT-12 zero refund approval and zero billing change | Stripe named-only for payment processing per PRI-006; contract, data processing terms, subprocessor list, region, and provider log retention Unknown. SendGrid and Twilio named-only for billing notice where a tenant enables notice |
| CLASS-06 | Device telemetry: controller reports, door-state reports, occupancy readings, battery results, tamper and forced-open reports, connectivity and firmware records, provisioning test results | A13 classification; ACT-10 Hardware Integrator provisioning owner; ACT-08 Maintenance Technician work-order consumer | Internal; Confidential where a telemetry record ties to a named holder through a custody event reference | Telemetry store (Proposed); operational custody store holds the custody-event reference | Collected from controllers and sensors at each report cycle -> stored with tenant, facility, bank, and firmware scope -> exported in device diagnostics and maintenance reports under a logged export record -> deleted or aggregated per DATA-RETENTION with the aggregation rule Unknown | ACT-08 assigned work orders and locker state; ACT-03 facility dashboards; ACT-10 device configuration scope; ACT-06 device and charging scope; ACT-11 alert read | No named provider. Broker and hosting terms read Unknown |
| CLASS-07 | Audit logs: custody events, access and denial events, mutation records with actor, tenant, endpoint, and trace identifier, security log entries, export log records, emergency access records | A13 classification; ACT-11 Security Auditor read owner; A12 attribution input | Confidential where an actor reference resolves to a person; Internal for an event fact with an anonymized subject key | Audit event log, append-only (Proposed) | Collected at each mutation, denial, custody event, and export -> stored append-only with zero credential value per SEC-026 -> exported as audit evidence under a logged export record -> deleted or anonymized per DATA-RETENTION Section 5 conflict CONF-01: subject keys anonymize and event facts remain | ACT-11 evidence audit read, identity audit read, and dashboard alert read; ACT-01 platform audit scope; ACT-07 denial alert recipient for evidence events; ACT-03 alert recipient for facility events; zero modify right for each role | No named provider. Log platform terms read Unknown |
| CLASS-08 | Support records: support cases, correspondence, escalation records, resolution notes, support session references | A13 classification; ACT-12 Support Agent record owner | Confidential; Restricted where a support record carries a credential-event reference or a payment dispute detail | Support record store (Proposed) | Collected at case open from a surface or a call record -> stored under one tenant scope with case ownership -> exported in a tenant offboarding export under a logged export record -> deleted or anonymized per DATA-RETENTION | ACT-12 case handling and escalation; ACT-03 escalation recipient; ACT-08 work-order recipient where a case opens maintenance; ACT-02 own tenant case visibility per tenant policy Unknown | SendGrid and Twilio named-only for case notice where a tenant enables notice; attachment transfer to a provider reads Unknown and gates on the Section 5 review |

Writers record one cross-class rule from PRI-001. Each surface collects, shows, and retains personal data inside the surface minimization rule: platform payment references with raw card data at the payment provider, record identifiers with zero PIN, QR payload, or guest pass secret in push payloads and deep links, session data at the kiosk with a full wipe at completion, identifiers and display names with zero token or recipient metadata in the CLI completion cache, granted-scope data at the API integrator, and telemetry with zero credential value at the device layer. Writers trace the rule to PRI-001 and to INV-04.

## 4. Flow narrative per class

Writers narrate each lifecycle with a named actor at each step. The deletion step in each narrative cites DATA-RETENTION for the gate and the method. A step that waits on an Unknown value names the owner from Section 6.

### 4.1 CLASS-01 Personal identity

ACT-02 invites a tenant staff member or ACT-04 registers an end-user account, and the platform stores the account identity and contact details in the identity store under one tenant scope. ACT-04 views the own record on the recipient surface and updates a contact detail through a tenant-scoped query. The platform sends a pickup or rental notice through SendGrid or Twilio where a tenant enables notice, and the template carries the destination under the Section 5 review. ACT-01 or ACT-02 runs a tenant offboarding export, the platform writes an export log record with actor, time, scope, and format, and DATA-RETENTION governs the delete or anonymize step after the hold check.

### 4.2 CLASS-02 Credentials and secrets-adjacent records

ACT-01 or ACT-02 issues a credential to an authenticated holder, the platform stores a credential reference with holder, tenant scope, compartment scope, and expiry rule in the credential reference store, and the platform writes an audit event with issuer, holder, scope, and expiry rule per INV-18. The surface presents a PIN, QR, or other credential presentation at the kiosk or field surface. The platform logs access and denial events by credential event reference, locker identity, actor reference, tenant, and trace identifier per SEC-026; a log record carries zero PIN value, zero full QR payload, and zero token value. ACT-07 supports a holder through a lockout recovery under SM-CRED handling, ACT-01 or ACT-02 revokes a credential, the platform invalidates the platform record and terminates active sessions, and a replacement credential carries a new identity. Offline acceptance stays fail-closed in the Proposed default per INV-21, and the offline limit reads Unknown pending the A13 ruling with A12 review. DATA-RETENTION governs deletion of credential reference records and secret-store entries.

### 4.3 CLASS-03 Parcel and customer operational records

ACT-05 deposits a parcel or ACT-04 starts a rental, the platform assigns a compartment under INV-06 eligibility, hardware confirms door state and occupancy, and the platform appends a custody event with compartment identity and door-state result per INV-12 and INV-13. ACT-04 or ACT-05 completes pickup, return, checkout, or check-in on hardware confirmation; software intent and acknowledgment alone advance zero custody state. The platform sends a recipient or custodian notice through a named provider where a tenant enables notice. ACT-03 reviews facility oversight records and ACT-12 reviews parcel oversight records inside tenant scope. ACT-01 or ACT-02 exports tenant operational records at offboarding under a logged export record, and DATA-RETENTION governs per-lifecycle disposal after the schedule gate.

### 4.4 CLASS-04 Evidence and custody records

ACT-07 registers an evidence item, registration starts the custody chain, and the platform appends the custody start event. ACT-07 deposits the item in a security-level compartment, hardware confirms placement and closure, and the platform appends a signed custody event with actor, compartment, and time. Each access, transfer, condition note, tamper event, emergency opening, and release appends a custody record per INV-16. A clearance failure returns HTTP 403, alerts ACT-07 and ACT-11, and appends a denial record with zero access record. ACT-07 exports record copies with the full custody chain, and the export appends a log entry with recipient, format, and actor. The SM-EVIDENCE Released state keeps the chain available for export until DATA-RETENTION authorizes disposal, and a legal hold blocks disposal past the schedule date.

### 4.5 CLASS-05 Financial and billing records

ACT-02 selects a plan, the platform meters rental use from confirmed start to confirmed return per INV-35, and the billing store records charges and platform payment references. The payment provider holds raw card data per PRI-001, and the platform stores a reference value with Restricted handling. ACT-09 reviews invoices, subscriptions, and revenue reports; ACT-09 changes zero locker assignment and zero user role. ACT-02 exports billing records in a tenant offboarding export, and DATA-RETENTION Section 5 models the invoice retention conflict against the offboarding export.

### 4.6 CLASS-06 Device telemetry

A controller reports door state, occupancy, battery result where the model reports a battery state, tamper state where the model reports tamper state, and connectivity state. The platform stores each report in the telemetry store with tenant, facility, bank, and firmware scope. ACT-08 consumes assigned work orders and locker state, ACT-03 reviews facility dashboards, and ACT-10 proves telemetry flow at provisioning. A model with zero door-state report records Unknown for the door result and routes the step to an inspection record per INV-24. DATA-RETENTION governs deletion and aggregation of telemetry records, and the aggregation rule reads Unknown.

### 4.7 CLASS-07 Audit logs

Each mutation, denial, custody event, and export writes an audit record attributed by actor, tenant, endpoint, and trace identifier per SEC-025. ACT-11 reviews evidence audit, identity audit, and dashboard alerts with zero modify right. An emergency opening writes a custody-grade audit event and enters post-action review by the Information Security Lead function per INV-30. DATA-RETENTION Section 5 states the anonymize-subject, keep-event-fact resolution for deletion duties against the append-only store.

### 4.8 CLASS-08 Support records

ACT-04 or ACT-12 opens a case, ACT-12 records correspondence and resolution notes in the support record store, and ACT-12 escalates facility faults to ACT-03 and maintenance faults to ACT-08. ACT-12 holds rental lookup, parcel oversight, and dashboard read scopes, approves zero refund, approves zero billing change, and opens zero evidence custody detail per SEC-015. A tenant offboarding export carries support records under a logged export record, and DATA-RETENTION governs disposal of case records after the schedule gate.

## 5. Provider exposure and the flow review gate

Writers name three providers from PRI-001 and PRI-006: Stripe for payment processing, SendGrid for email delivery, and Twilio for SMS delivery. Writers state the exposure per class in Section 3 and hold each flow Unknown. Naming a provider approves zero data flow. A13 records a data flow review per named provider before integration work starts. The review record names data classes, recipients, purpose, and template content per flow. Contract status, data processing terms, subprocessor list, sending region, and provider log retention read Unknown for each provider at issue per PRI-006.

Writers record the per-provider position in one table. A13 owns each row with the integration architect as consulted role. A12 reviews Restricted handling for CLASS-02 and CLASS-05 flows.

| Provider named | Data classes in reach | Flow position |
|---|---|---|
| Stripe | CLASS-05 payment references; CLASS-01 account identity where a billing contact exists | Named-only. Raw card data at the provider per PRI-001. Reference handling Restricted. Terms, subprocessors, region, and provider log retention Unknown |
| SendGrid | CLASS-01 contact details; CLASS-03 notice facts; CLASS-05 billing notice facts; CLASS-08 case notice facts | Named-only. Template content, recipient fields, region, and terms Unknown. A template with a credential twin destination gates on the review record |
| Twilio | CLASS-01 contact details; CLASS-03 notice facts; CLASS-08 case notice facts | Named-only. Template content, recipient fields, region, and terms Unknown |

Platform operators hold one operational duty under this gate: a release that enables a provider flow with no completed review record violates PRI-006, and ACT-11 records the gap in audit reporting. Integration work waits for the review record per flow.

## 6. Open values and owners

Writers hold these values Unknown. No row in this document invents a value for an entry in this list.

| Item | Status | Owner role | Blocking effect |
|---|---|---|---|
| Sensitivity band scale and band-to-tier mapping | Proposed bands; scale approval Unknown | A13 with A12 review; decision record with maker and date | Export and access reviews apply the Proposed bands with no approved tier claim |
| Physical store names, technologies, and tenant scoping mechanics | Unknown; logical store names Proposed in Section 3 | A9-data-multitenancy-architect | Placement and scoping tests wait for the physical model |
| Secret store mechanism for CLASS-02 secret values | Unknown | A12-security-architect with A13 review | Builds wait for a recorded mechanism |
| Biometric template handling where a source applies a biometric credential | Unknown; necessity, consent, storage, and legal assessment each open | A13 with A12 review; counsel escalation per Section 7 | Writers state zero biometric storage claim and zero biometric flow approval |
| Provider contract status, data processing terms, subprocessor lists, regions, provider log retention, template content per flow | Unknown per provider | A13 with the integration architect; A12 review on Restricted flows | Provider flows stay unapproved until each review record lands |
| Export recipient authorization list per tenant for CLASS-04 | Unknown | ACT-07 custodian role with A13 | Evidence export tests wait for the list |
| Support case visibility per tenant and support attachment handling | Unknown | A13 with ACT-02 tenant policy input | Case scope tests wait for tenant values |
| Telemetry aggregation rule and telemetry-to-holder linkage rule | Unknown | A13 with A10-iot-hardware-architect input | Aggregation and deletion tests wait for the rule |
| Kiosk session storage detail, shared-device wipe detail, and queue retention limits | Unknown per PRI-008 | A13 with A12 review | Wipe tests run to the PRI-008 statement with zero numeric limit |

## 7. Candidate regimes, counsel escalation, and vertical variation

Writers list candidate regimes from project context Section 7 in the prompt pack, restated in words here: GDPR, HIPAA, PCI DSS, FedRAMP, CJIS, SOC 2, ISO/IEC 27001, UL 294, and Vietnam privacy and data protection laws where Vietnam forms a deployment market or involves relevant data subjects. Writers state applicability per regime as Unknown per PRI-007. A13 records an assessment per framework covering data, roles, jurisdiction, and evidence before a writer claims applicability. Breach notification duties and timelines read Unknown pending the assessment. Writers claim certification and compliance for zero regimes in this document.

A13 escalates each legal determination to qualified counsel. The counsel role carries no named person in the tracked repository; the identity reads Unknown. A13 records the counsel input, the maker, and the date in the canonical decision log. A determination gains effect through that record. A13 holds provider contract questions, biometric questions, billing retention questions, and evidence retention questions on the same path.

Writers record vertical variation from VERT-CAT with zero period value. VERT-01 parcel delivery, VERT-02 workplace IT asset custody, VERT-03 evidence and custody storage, VERT-04 key management, and VERT-05 rental and storage carry v1-candidate classification with sponsor approval Proposed and pending. VERT-03 carries retention period and certification Unknown. VERT-06 residential parcel rooms, VERT-07 campus lockers, and VERT-08 retail pickup carry later classification as site variants. VERT-09 banking valuables custody, VERT-10 healthcare item transfer, and VERT-11 government records and custody storage carry research classification with regulation applicability Unknown. VERT-12 education custody and VERT-13 equipment and tools lending carry unknown classification. VERT-14 forms a residual row with each cell Unknown. DATA-RETENTION Section 6 carries the per-vertical retention position.

## 8. Evidence and status note

Writers mark each classification row Proposed at issue on 2026-12-15. Writers mark each physical store name, provider term, template content, biometric handling value, and framework applicability statement Unknown where Section 6 records the value. Test evidence for this document: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace CLASS-01 to CLASS-08 to PRI-001 to PRI-008, to INV-31, INV-32, and INV-33, and to BR-21, BR-22, and BR-26. Writers trace CLASS-04 flows to SM-EVIDENCE states and transitions, to FR-037 to FR-042 class anchors in words, and to SEC-019 clearance handling. Writers trace CLASS-02 handling to INV-18 to INV-22 and SEC-026. Writers trace access roles to SEC-012 to SEC-016.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A13-privacy-compliance-specialist | Initial Phase 08 classification CLASS-01 to CLASS-08 with A12 input | Pending A12, A9, and A0 review |
