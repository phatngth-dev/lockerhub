---
id: PRI-RIGHTS
title: LockSys Data Subject Rights and Retention Interplay
status: draft
owner: A13-privacy-compliance-specialist
reviewers:
  - A12-security-architect
  - A9-data-multitenancy-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "e0de270b65d9bbbd47dae54cee8efbc34e3eb92c"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 29148:2018
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Data Subject Rights and Retention Interplay (PRI-RIGHTS)

Status: draft. Evidence status: Proposed. The Privacy and Compliance Specialist (A13) owns this document. The Security Architect (A12), the Data and Multitenancy Architect (A9), and the Documentation Architect (A0) review this document. Approval record: none. Approver: Unknown. Writers claim zero compliance status from this document. Writers claim zero legal determination from this document.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources with labels in words in the body. Writers cite zero archive paths in this document.

## 1. Purpose, scope, and companion document

A13 uses this document for Phase 11 activity 5: data subject rights workflows per data class, identity-verification duties, retention interplay, tenant offboarding sequence, response-time structure, minors and vulnerable user handling, and the complaint path. Readers pair this document with the companion [privacy and data protection assessment](privacy-data-protection-assessment.md) (PRI-ASSESS). PRI-ASSESS names personal data, subjects, purposes, minimization, notices, transfers, providers, privacy risks, and the biometric gate. PRI-RIGHTS names workflow steps per right, identity proof duties per channel, the retention and hold interplay per class, and escalation handling.

Writers trace class rows CLASS-01 to CLASS-08 to the [data classification and flow document](../07-data/data-classification-and-flow.md) (DATA-CLASS). Writers trace period rows RET-01 to RET-08 and conflicts CONF-01 to CONF-05 to the [retention, deletion, and legal hold document](../07-data/retention-deletion-and-legal-hold.md) (DATA-RETENTION). Writers trace privacy rows PRI-002 to PRI-008 to the [security, privacy, safety, and accessibility requirements](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT). Writers trace actor labels to ACT-01 to ACT-12 in the [persona and role catalog](../01-product/persona-role-catalog.md). Writers trace vertical labels to VERT-01 to VERT-14 in the [vertical catalog](../01-product/vertical-catalog.md) (VERT-CAT). Writers trace the export bundle and deletion verification steps to the [data migration and export document](../07-data/data-migration-and-export.md) (DATA-MIGRATION). The source freeze manifest Section 8 holds the provenance pointer for source labels used in words in this document.

Writers hold four scope limits. First, response-time values read Unknown in Section 7; counsel confirms each value per right, regime candidate, and jurisdiction. Second, period values read Unknown per RET row in DATA-RETENTION; this document sets zero period value. Third, framework rows in Section 7 state applicability as Unknown with counsel escalation on each row. Fourth, export format values follow DATA-MIGRATION Proposed positions; this document sets zero format value as Approved.

## 2. How to read this document

**Rights in words.** Writers use five right labels: access, erasure, portability, rectification, and restriction. A13 records a counsel determination per right, per regime candidate, and per jurisdiction before a workflow carries a settled legal label. Workflow steps in Section 4 state Proposed handling for platform operations.

**Data subjects.** Writers use the subject labels from PRI-ASSESS Section 2: recipients, employees, couriers, and tenants through named contacts. A data subject acts for the own record. A tenant admin acts for tenant administration in tenant scope per SEC-012 and routes a person-level request to the Section 3 workflow for that person. Counsel confirms representation rules per jurisdiction; representation values read Unknown in Section 10.

**Identity verification.** Section 3 states a proof duty per channel. A proof duty names the surface, the session or record check, and the failure result. Proof strength values read Unknown pending A13 and A12 records with counsel input per channel (Section 10).

**Retention interplay.** Section 5 states the effect per RET row and per CONF row. A held record blocks erasure for the held record per PRI-003. An append-only audit record keeps event facts and anonymizes subject keys under the CONF-01 Proposed resolution. A period value lands through a decision record with maker and date in the canonical decision log per DATA-RETENTION Section 3.

**Owner.** A13 owns each workflow row. ACT-12 handles case intake on contacted channels. ACT-02 handles tenant-scope intake for tenant staff. ACT-11 holds audit read on request handling records. A12 reviews identity proof duties and credential-adjacent handling.

**Status.** Writers mark each workflow Proposed. Writers mark each value Section 10 lists as open Unknown or Contradictory per the label in that section.

## 3. Common workflow and identity-verification duties

Writers state common steps with a named actor at each step. A request enters on a surface or a contacted channel. ACT-12 records a case on a contacted channel per MAP-08 in PRI-ASSESS. ACT-02 records tenant staff intake in tenant scope. The platform records receipt time, channel, right label in words, tenant scope, and requester identity facts for the handling record. A13 confirms tenant scope and class reach for the request. The platform checks the legal hold register at handling time per Section 5. A13 records the identity proof result per channel in this section. The platform searches the classes in Section 4 for the confirmed subject. A13 compiles the response or the refusal with reasons in words. The platform delivers the response through the verified channel and writes an audit record with actor, tenant, scope, and trace identity per SEC-025. ACT-11 holds audit read on the handling record. A refusal or a partial response records the class rows affected, the hold or schedule reason in words, and the complaint path in Section 9.

| ID | Channel | Identity-verification duty (Proposed) | Failure result | Owner | Status |
|---|---|---|---|---|---|
| IDV-01 | SURF-01 office web signed-in session | Platform verifies the staff session per SEC-002, resolves tenant identity per SEC-001, and checks role scope per SEC-012 to SEC-015 before a staff requester reads own-record data or acts in a tenant admin intake role | Deny tenant-scope access on a scope mismatch with HTTP 403 and a security log entry per SEC-001 and SEC-011 | A13 with A12 review | Proposed; proof strength values Unknown |
| IDV-02 | SURF-03 recipient signed-in session | Platform verifies the recipient session and limits the search to own records per SEC-016; a recipient requester reaches zero record of a second recipient and zero record of a second tenant | Return zero foreign record; record the denial in the handling record | A13 with A12 review | Proposed; proof strength values Unknown |
| IDV-03 | SURF-04 kiosk task and walk-up recipient | Kiosk binds the task to one short session per SEC-003; A13 verifies requester identity for a walk-up rights request through a tenant-record check or a support-assisted check with a logged grant; proof method values read Unknown pending the A13 and A12 record | Block record release on zero proof; route the requester to the support path in Section 9 with a case record | A13 with A12 review | Proposed; walk-up proof method Unknown |
| IDV-04 | SURF-02 operator field sign-in | Platform verifies the operator session for the signed-in shift per SEC-016; courier display data clears at shift handover per PRI-008 before a second courier acts on the device | Deny prior-shift history access per SEC-016; clear session data at handover per PRI-008 | A13 with A12 review | Proposed; proof strength values Unknown |
| IDV-05 | Contacted channel through ACT-12 support | ACT-12 verifies requester identity through a tenant-record match plus a callback or a signed-in surface confirmation; ACT-12 records proof facts in the case record per MAP-08 and grants zero evidence or billing scope past SEC-015 | Hold the request at intake with a case record; deny release until proof records pass | A13 with ACT-12 input and A12 review | Proposed; callback values Unknown |
| IDV-06 | Tenant admin intake for tenant staff | ACT-02 verifies staff identity in tenant scope per SEC-012; A13 confirms tenant scope before a cross-class search runs for an employee requester | Deny a second-tenant search per SEC-017; write a security log entry naming both tenant identities and the actor per SEC-017 | A13 with A12 review | Proposed; proof strength values Unknown |
| IDV-07 | SURF-06 integrator channel | Integrator routes a person-level request to the tenant; the platform accepts integrator-carried request facts for a tenant-scoped subject after tenant confirmation per NOTICE-07 in PRI-ASSESS; granted-scope limits per MIN-06 in PRI-ASSESS govern data reach | Reject a request past granted scope; record the rejection in the handling record | A13 with qualified counsel input | Proposed; routing values Unknown |

Writers record three handling guards. Handlers write zero PIN value, zero full QR payload, zero token value, and zero signing-secret value into a handling record, a case note, or a response letter per SEC-026. Handlers search under one tenant scope per SEC-017 and return zero foreign record. Handlers check the hold register at handling time and at disposal time per PRI-003 and DATA-RETENTION Section 4.2.

## 4. Rights workflows per right and per class

### 4.1 Workflow per right

Owner per row: A13. Status per row: Proposed workflow; response-time values Unknown per Section 7.

| ID | Right in words | Workflow steps (Proposed) | Classes touched | Output or exception | Owner |
|---|---|---|---|---|---|
| RIGHT-01 | Access | Verify identity per Section 3; confirm tenant scope; search CLASS-01 to CLASS-08 for the subject; compile categories, purposes pointer to PRI-ASSESS Section 3, recipients pointer to PRI-ASSESS Section 6, and retention pointer to DATA-RETENTION Section 3; deliver through the verified channel; log the release | CLASS-01 to CLASS-08 | Subject copy in the DATA-MIGRATION bundle shape per Section 6; redaction of a second person facts and zero credential value per SEC-026; hold status stated in words where a hold covers a record | A13 |
| RIGHT-02 | Erasure | Verify identity per Section 3; confirm tenant scope; check period value per RET row and hold status per Section 5; export-before-delete where DATA-MIGRATION Section 3.4 applies; anonymize or delete per class row in Section 4.2; record a disposal record; state backup lag per CONF-04 in the response | CLASS-01, CLASS-02, CLASS-03, CLASS-05, CLASS-06, CLASS-08; CLASS-04 and CLASS-07 per Section 5 exceptions | Deletion or anonymization proof per class; refusal or partial refusal with hold or schedule reasons in words and the complaint path per Section 9 | A13 |
| RIGHT-03 | Portability | Verify identity per Section 3; confirm tenant scope; compile subject records in classes the subject supplied or generated through platform use per the counsel determination in Section 7; package per the DATA-MIGRATION bundle position in Section 6; deliver through the verified channel with a manifest and checksums per DATA-MIGRATION Section 3.3 | CLASS-01, CLASS-03, CLASS-05, CLASS-08; CLASS-02 references with zero secret value per DATA-MIGRATION Section 2.6 | Bundle with manifest, structured dump, and media files where media exists per DATA-MIGRATION Section 3.3; format values Proposed per DATA-MIGRATION | A13 with A9 input on bundle mechanics |
| RIGHT-04 | Rectification | Verify identity per Section 3; receive corrected facts in words from the subject; confirm tenant scope; correct the identity or operational record in the primary store; append a compensating event for a custody or audit fact per SEC-025; notify recipients in PRI-ASSESS Section 6 where a corrected fact reached a provider flow; log the correction | CLASS-01; CLASS-03 custody facts through compensating events; CLASS-08 case facts; CLASS-05 contact facts | Corrected record plus compensating event reference; refusal where a source record rule blocks correction, with reasons in words | A13 |
| RIGHT-05 | Restriction | Verify identity per Section 3; confirm tenant scope; mark the subject records for restricted handling in the handling record; suspend provider notice sends and non-essential reads for marked records per the counsel determination in Section 7; keep security, custody-proof, and hold duties in force; record a review date value per Section 7 | CLASS-01, CLASS-03, CLASS-05, CLASS-08; CLASS-02 presentation handling per SEC-007 lockout facts | Restriction mark plus handling log; a restricted record serves zero marketing or notice send past the counsel-confirmed exception list; review outcome recorded with maker and date | A13 with qualified counsel input |

### 4.2 Effect per class

Writers state the handling effect per class for each right. DATA-RETENTION owns period values, disposal methods, and hold mechanics. A class row with zero schedule entry blocks deletion for that class per PRI-002.

| Data class | Access effect | Erasure effect | Portability effect | Rectification effect | Restriction effect |
|---|---|---|---|---|---|
| CLASS-01 Personal identity (RET-01) | Copy of account identity and contact facts for the subject | Anonymize subject keys; delete contact details after export verification per DATA-RETENTION RET-01, subject to the hold check and the schedule gate | Contact and account facts in the subject bundle per DATA-MIGRATION Section 3.2 | Correct contact and identity facts in the primary store; propagate to notice templates in reach per PRI-ASSESS Section 5 | Restrict notice sends to marked destinations; keep account security facts in force |
| CLASS-02 Credentials and secrets-adjacent records (RET-02) | Reference facts (type, scope, status, expiry) with zero secret value per DATA-MIGRATION Section 2.6 | Delete secret-store entry at revocation effect; anonymize holder key in credential history after the schedule gate per DATA-RETENTION RET-02 | Credential references with zero secret value, or a re-enrolment note per credential per DATA-MIGRATION Section 3.2 | Correct scope or expiry facts through a new issuance record per SEC-006; history facts gain a compensating event per SEC-025 | Restrict presentation handling through lockout and revocation machinery per SEC-007; a revoked credential stays revoked |
| CLASS-03 Parcel and customer operational records (RET-03) | Own custody, rental, key, and IT asset facts for the subject | Delete operational record after the schedule gate; anonymize holder key and keep event facts in the audit log per CONF-01 | Own operational facts in the bundle per DATA-MIGRATION Section 3.2 | Correct operational facts in the primary store; custody corrections append compensating events per SEC-025 | Restrict non-essential reads and notice sends for marked records; keep custody proof in force |
| CLASS-04 Evidence and custody records (RET-04) | Custodian access follows clearance per SEC-019; a subject who appears in a chain receives facts per the counsel determination in Section 7; export log facts included per PRI-005 | Hold blocks disposal past a period value per CONF-03 and PRI-003; disposal runs through the SM-EVIDENCE Released to Disposed gate after period expiry, hold release, and an ACT-11 disposal record per DATA-RETENTION RET-04 | Chain export with zero event edited per DATA-MIGRATION Section 3.3 where the counsel determination covers the requester role | Correction appends a compensating custody event per SEC-025 and INV-34 in DOM-INV; zero update or delete privilege on a logged custody event | Restriction marks conspicuous custody handling; the chain stays available for export under hold per PRI-005 |
| CLASS-05 Financial and billing records (RET-05) | Invoice, charge, and payment reference facts for the subject or the tenant contact | Retain invoice facts in anonymized form after the counsel-confirmed period per CONF-02; delete payment reference values at the schedule gate per DATA-RETENTION RET-05 | Billing facts in the bundle per DATA-MIGRATION Section 3.2 with raw card data at the provider per PRI-001 stated in the manifest cover note | Correct billing contact facts in the primary store; invoice corrections follow ACT-09 handling per SEC-015 | Restrict billing notice sends for marked contacts; keep invoice facts for the schedule gate |
| CLASS-06 Device telemetry (RET-06) | Telemetry facts tied to the subject through a custody-event reference, per the linkage rule in PRI-ASSESS DPIA-03 | Delete raw reports at the schedule gate; aggregate to period summaries under a recorded aggregation rule per DATA-RETENTION RET-06 | Telemetry rows in the retained window per DATA-MIGRATION Section 3.2 | Correct device facts through provisioning or maintenance records; a holder tie correction follows the CLASS-03 row | Restrict holder-linked telemetry reads for marked subjects; keep device safety reports in force |
| CLASS-07 Audit logs (RET-07) | Event facts naming the subject, with actor references per the anonymization state per CONF-01 | Anonymize subject keys and keep event facts per CONF-01; delete event classes at the schedule gate where zero integrity duty attaches per DATA-RETENTION RET-07 | Audit facts in the bundle per DATA-MIGRATION Section 3.2 with tombstone handling where anonymization ran | Zero edit to a logged event; correction appends a compensating event per SEC-025 | Restrict reads of holder-linked audit facts for marked subjects; ACT-11 audit duties stay in force |
| CLASS-08 Support records (RET-08) | Own case facts and correspondence for the subject | Delete case records at the schedule gate; anonymize contact details in retained case facts per DATA-RETENTION RET-08 | Case facts in the bundle per DATA-MIGRATION Section 3.2 | Correct case contact facts in the primary store; resolution notes gain a dated addendum | Restrict case notices for marked contacts; keep case handling for an open safety or custody fault in force |

## 5. Retention interplay and legal hold

Writers trace rows in this section to RET-01 to RET-08, CONF-01 to CONF-05, PRI-002, PRI-003, and PRI-004 in SEC-CAT. Writers state each period as Unknown per DATA-RETENTION Section 3. A disposal run with zero schedule entry blocks deletion for that class per PRI-002. A hold blocks disposal past a schedule date per PRI-003.

| ID | Interplay point | Handling rule (Proposed where a resolution reads Proposed in DATA-RETENTION) | Rights effect | Owner |
|---|---|---|---|---|
| RETX-01 | CONF-01: erasure against append-only audit | Anonymize subject keys in identity and credential reference stores; replace the actor reference in audit views with a tombstone value; keep event facts (event type, time, tenant scope, compartment identity, credential event reference) per DATA-RETENTION CONF-01 | Erasure performs on CLASS-07 through key anonymization; event facts remain; access answers state the tombstone treatment in words | A13 with A12 review |
| RETX-02 | CONF-02: invoice retention against an erasure or offboarding request | Export invoice records to the tenant at offboarding; anonymize tenant personal keys in billing records; retain invoice facts in anonymized form for the counsel-confirmed period per DATA-RETENTION CONF-02 | Erasure performs on billing contact keys; invoice facts remain in anonymized form; period value reads Unknown pending counsel | A13 with ACT-09 input and qualified counsel |
| RETX-03 | CONF-03: legal hold against erasure for evidence | Hold blocks disposal; the custody chain stays available for export with signatures and export logs; release follows a clearance record plus a retention authorization plus an ACT-11 disposal record per DATA-RETENTION Sections 4.2 and 5 | Erasure refused or deferred for held CLASS-04 records with reasons in words; access and export continue during the hold per PRI-005 | A13 with ACT-07 custodian input |
| RETX-04 | Legal hold against erasure for non-evidence classes | Hold register check at handling time and at disposal time per PRI-003; a held record in CLASS-01, CLASS-02, CLASS-03, CLASS-05, CLASS-06, CLASS-07, or CLASS-08 stays retained for the hold scope in DATA-RETENTION Section 4.1 | Erasure deferred for held records; the response names class rows held and the complaint path per Section 9 | A13 |
| RETX-05 | CONF-04: backup copies lagging erasure | Backup rotation values read Unknown with A9 ownership per DATA-RETENTION CONF-04; a restore re-applies anonymization or deletion before a restored record serves a read path; a restored credential never reactivates a revoked credential per INV-19 in DOM-INV | Erasure proof states primary-store completion and states backup lag in words; restored records return to the disposal queue at restore time | A13 with A9 input |
| RETX-06 | CONF-05: evidence period conflict | FR-041 7 year source claim, indefinite retention position, and archival position stand Contradictory per DATA-RETENTION Section 2; RET-04 blocks deletion under the zero-value rule until the ruling record lands | Erasure for CLASS-04 waits for the period ruling; hold and gate handling in RETX-03 governs disputes in the interim | A13 with A12; decision record with maker and date |
| RETX-07 | Disposal method selection | Deletion, anonymization, and crypto-shredding stand as Proposed options per DATA-RETENTION Section 4.3; A13 selects per class with A12 review and counsel input on invoice and evidence rows | Erasure method per class follows the selection record; zero method reads Approved at issue | A13 with A12 review and qualified counsel |

Writers record the export availability duty from PRI-005. Evidence custody records stay available for export with the full custody chain until the schedule authorizes disposal under PRI-002 and PRI-003. A restriction mark or an erasure request leaves export availability in force during a hold. A13 states the interplay in the response letter in words.

## 6. Tenant offboarding export and erasure sequence

Writers point the offboarding sequence to DATA-MIGRATION Sections 3.1 to 3.4 and to DATA-RETENTION Section 6. A tenant offboarding run and a subject portability or erasure run share bundle mechanics and differ in scope: offboarding covers a tenant across classes; a subject request covers one subject across classes in tenant scope.

Writers state the sequence with a named actor at each step. ACT-01 or ACT-02 initiates offboarding for one tenant. The platform confirms an identity proof result per Section 3 for the initiating actor. Each live assignment and each open custody chain carries a disposition record (completed, transferred inside tenant scope, or held under a legal hold with a hold reference) per DATA-MIGRATION Section 3.1. A13 records a retention and legal hold position per class against the register per DATA-RETENTION Section 6. The platform produces a verified tenant export per class with an export log record per export (actor, time, scope, format) per PRI-004. Verification runs five checks per DATA-MIGRATION Section 3.4: count per class, checksum per file, custody chain continuity, isolated restore read per class, and retention plus hold position per class. Deletion or anonymization proceeds per class after export verification, the hold check, and the disposal record. Deletion proof records a zero-count result per store per class, the job identity, the actor, and the time; A13 receives the proof per DATA-MIGRATION Section 3.4. ACT-11 holds audit read on export log records and disposal records. A class under hold stays retained and leaves the deletion set per DATA-RETENTION Section 6.

Writers record bundle mechanics in one paragraph. DATA-MIGRATION Section 3.3 proposes a manifest with tenant identity, export time, schema version, class list, row count per class, file list, and a checksum per file, plus a structured dump per class, plus media files keyed by record identity, plus a custody chain export per item. Dump format reads Unknown pending contract work and the deployment mode decision under DEC-P00-03 in the [decision log pointer](../05-projects/locksys/00-governance/decision-log.md). A bundle carries zero secret value past the DATA-MIGRATION Section 2.6 ruling and zero record from a foreign tenant. A subject portability bundle under RIGHT-03 reuses the manifest, count, and checksum duties with subject scope in place of tenant scope.

## 7. Response-time duties: structure with values Unknown pending counsel

Writers state response-time values as Unknown pending counsel confirmation per right, per regime candidate, and per jurisdiction. This section sets zero statutory deadline as settled fact. Counsel confirms each value and A13 records the value, the maker, and the date in the canonical decision log. A workflow step in Section 4 runs to the recorded value after the record lands.

Writers propose clock structure in words. Clock start: platform receipt timestamp on the handling record in Section 3. Acknowledgment: A13 sends an acknowledgment through the verified channel with a handling reference; acknowledgment timing values read Unknown. Identity proof pause: A13 pauses the response clock at proof request and resumes the clock at proof record; pause and resume values read Unknown. Extension handling: A13 records an extension reason in words per class complexity and hold checks; extension values read Unknown. Refusal notice: A13 issues a refusal with reasons and the complaint path per Section 9 inside the confirmed timing values. Each timing value in this paragraph reads Unknown pending counsel confirmation.

| ID | Right | Clock segments for counsel confirmation | Timing value | Owner |
|---|---|---|---|---|
| TIME-01 | Access (RIGHT-01) | Receipt, proof, search across CLASS-01 to CLASS-08, compile, deliver | Unknown pending counsel confirms per regime candidate and jurisdiction | A13 with qualified counsel |
| TIME-02 | Erasure (RIGHT-02) | Receipt, proof, schedule and hold checks per Section 5, export-before-delete, disposal record, proof delivery | Unknown pending counsel confirms per regime candidate and jurisdiction | A13 with qualified counsel |
| TIME-03 | Portability (RIGHT-03) | Receipt, proof, compile, bundle verification per Section 6, deliver | Unknown pending counsel confirms per regime candidate and jurisdiction | A13 with qualified counsel; A9 input on bundle timing |
| TIME-04 | Rectification (RIGHT-04) | Receipt, proof, primary-store correction, compensating event, provider propagation where Section 6 of PRI-ASSESS applies | Unknown pending counsel confirms per regime candidate and jurisdiction | A13 with qualified counsel |
| TIME-05 | Restriction (RIGHT-05) | Receipt, proof, restriction mark, notice-send suspension, review date record | Unknown pending counsel confirms per regime candidate and jurisdiction | A13 with qualified counsel |

Writers record framework rows for timing values. Each row states the counsel escalation. Applicability per regime candidate reads Unknown per PRI-007 in SEC-CAT and PRI-ASSESS Section 9.

| Framework candidate | Timing and rights duties position | Legal determination |
|---|---|---|
| GDPR | Unknown pending counsel confirms timing values, extension handling, and refusal duties per jurisdiction | Legal determination escalated to qualified counsel |
| HIPAA | Unknown pending counsel confirms subject rights handling for VERT-10 research scope and timing values | Legal determination escalated to qualified counsel |
| PCI DSS | Unknown pending counsel confirms duties touching CLASS-05 subject requests and timing values | Legal determination escalated to qualified counsel |
| FedRAMP | Unknown pending counsel confirms duties for a VERT-11 research scope and timing values | Legal determination escalated to qualified counsel |
| CJIS | Unknown pending counsel confirms duties for VERT-03 and VERT-11 custody scope and timing values | Legal determination escalated to qualified counsel |
| SOC 2 | Unknown pending counsel confirms control-evidence duties touching request handling and timing values | Legal determination escalated to qualified counsel |
| ISO/IEC 27001 | Unknown pending counsel confirms control duties touching request handling and timing values | Legal determination escalated to qualified counsel |
| Vietnam privacy and data protection laws | Unknown pending counsel confirms timing values and request handling where Vietnam forms a deployment market or involves relevant data subjects | Legal determination escalated to qualified counsel |

A13 records the counsel input, the maker, and the date in the canonical decision log per Section 1.

## 8. Minors and vulnerable users

Writers state minors handling as Unknown. VERT-07 campus lockers and VERT-12 education custody involve student subjects per VERT-CAT; sponsor intent and the VERT-07 to VERT-12 boundary read Unknown. VERT-06 residential parcel rooms involve residents; VERT-08 retail pickup involves walk-up shoppers. SEC-CAT A11Y-010 requires plain-language credential and expiry instructions for recipients with low digital confidence, with the kiosk path at full strength for a recipient with zero account session. Writers propose handling steps in this section and record each legal value as Unknown pending counsel determination with A8 review on presentation duties.

| ID | Population in words | Proposed handling | Unknown values | Owner |
|---|---|---|---|---|
| MINOR-01 | Students in VERT-07 campus lockers and VERT-12 education custody | Collect zero age category for locker operations unless a counsel-directed assessment records a need with maker and date; route a rights request through the verified session per Section 3; present notices in plain language per NOTICE-02 and NOTICE-03 in PRI-ASSESS | Age thresholds, guardian or institution representation rules, and permission handling for a minor subject read Unknown pending counsel determination | A13 with qualified counsel; A8 review |
| MINOR-02 | Residents in VERT-06 and shoppers in VERT-08 as walk-up recipients | Offer the kiosk path and the support path per Section 9 for a requester with zero account session; ACT-03 site contact assists intake in tenant scope where tenant policy records the duty | Building or store operator authority for intake reads Unknown per tenant | A13 with ACT-02 tenant policy input |
| MINOR-03 | Recipients with low digital confidence; recipients using audio or high-contrast kiosk paths | Present rights intake in plain language on SURF-03 and SURF-04 per A11Y-010 and A11Y-007; spoken prompts mirror screen text and speak zero PIN digits or receipt destinations per A11Y-007; ACT-12 accepts a contacted-channel request per IDV-05 | Assisted-access proof values and representative handling read Unknown pending A13 and A12 records | A13 with A8 and A12 review |
| MINOR-04 | Employees and couriers as requesters in employer contexts (VERT-02, VERT-04) | Route intake through the verified staff or operator session per IDV-01, IDV-04, and IDV-06; A13 confirms tenant scope before a cross-class search; employer visibility into a person-level request follows the counsel determination in Section 7 | Employer access to request content reads Unknown pending counsel determination per jurisdiction | A13 with qualified counsel |

Writers record one guard. A handler collects an age category, a guardian identity, or a representative identity for a rights request after counsel records the collection duty with maker and date. A handler grants zero representative access on an unrecorded claim.

## 9. Complaint and escalation path

Writers propose complaint handling with a named actor at each step. A requester files a complaint about a refusal, a partial response, a timing breach against a counsel-confirmed value, or handling quality. ACT-12 records the complaint as a CLASS-08 case where the complaint enters on a contacted channel. A13 reviews the handling record, the proof record, the hold check result, and the disposal record for the request. A12 reviews identity proof disputes and credential-adjacent handling. A13 records an outcome in words with a maker and a date: uphold, revise, or escalate. An escalation to qualified counsel records the legal question per framework row in Section 7. A regulator or authority complaint route per jurisdiction reads Unknown pending counsel determination; A13 states the route in the outcome letter after counsel records the route.

| ID | Step | Actor | Record |
|---|---|---|---|
| ESC-01 | Complaint intake on a surface or a contacted channel | Requester files; ACT-12 records a contacted-channel complaint | Case record per CLASS-08 with channel and subject facts in words |
| ESC-02 | Handling review | A13 reviews the Section 3 handling record and Section 5 interplay rows | Review note with outcome label in words and reasons |
| ESC-03 | Security review where proof or credential handling stands in dispute | A12 reviews IDV rows and SEC-026 guard results | Review note linked to the handling record |
| ESC-04 | Counsel escalation on a legal question | A13 escalates per framework row in Section 7 | Counsel determination recorded in the canonical decision log with maker and date |
| ESC-05 | Outcome letter to the requester | A13 issues the letter through the verified channel | Letter states outcome, reasons in words, class rows affected, and the authority route value after counsel records the route |
| ESC-06 | Audit closure | ACT-11 holds audit read on complaint handling records | Audit record per SEC-025; zero complaint record edit after closure, corrections append events per SEC-025 |

Writers record one limit. Section 9 states a Proposed internal path. Authority complaint routes, authority identities, and filing deadlines per jurisdiction read Unknown pending counsel determination per Section 7 framework rows.

## 10. Open values and owners

Writers hold these values Unknown or Contradictory. No row in this document invents a value for an entry in this list.

| Item | Status | Owner role | Blocking effect |
|---|---|---|---|
| Response-time values per right, TIME-01 to TIME-05, and per framework row in Section 7 | Unknown pending counsel confirms | A13 with qualified counsel | Workflows run to Proposed structure with zero settled deadline |
| Retention period per class and vertical, RET-01 to RET-08 | Unknown; FR-041 7 year and key audit 7 year source claims labeled in DATA-RETENTION Section 2 | A13 with A12 on RET-04 and counsel input | Erasure disposal for a class with zero schedule entry stays blocked per PRI-002 |
| Evidence period ruling and destruction owner, CONF-05 | Contradictory | A13 with A12; decision record with maker and date | CLASS-04 disposal waits; RETX-06 governs interim handling |
| Legal hold placement authority and authority list | Unknown per PRI-003 and DATA-RETENTION Section 4.1 | A13 with counsel input; ACT-07 custodian input for evidence | Hold placement tests wait for the authority record |
| Identity proof strength values and walk-up proof method, IDV-01 to IDV-07 | Unknown | A13 with A12 review; counsel input per channel | Proof tests run to Proposed duties with zero strength claim |
| Representation rules for minors, guardians, institutions, and tenant contacts, Section 8 | Unknown | A13 with qualified counsel | Representative handling waits for counsel determinations |
| Employer visibility into employee and courier requests, MINOR-04 | Unknown | A13 with qualified counsel | Tenant intake routing stays Proposed |
| Authority complaint routes, identities, and filing deadlines, ESC-05 | Unknown | A13 with qualified counsel | Outcome letters state the internal path with zero authority route value |
| Portability scope determination per class and bundle format values, RIGHT-03 | Unknown; bundle mechanics Proposed per DATA-MIGRATION Section 3.3 | A13 with A9 input and qualified counsel | Bundle builds wait for scope and format records |
| Backup rotation values and restore re-delete mechanics, RETX-05 | Unknown | A9 with A13 review | Backup lag timing stays untestable; the restore duty stands as a rule |

## 11. Evidence and status note

Writers mark each workflow row Proposed at issue on 2026-12-15. Writers mark each response-time value Unknown pending counsel confirms. Writers mark each period value Unknown with a source-stated label where DATA-RETENTION Section 2 records a source claim. Writers mark the evidence period and destruction ownership Contradictory. Test evidence for this document: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace IDV-01 to IDV-07 to SEC-001, SEC-002, SEC-003, SEC-011, SEC-012 to SEC-017, and PRI-008. Writers trace RIGHT-01 to RIGHT-05 and Section 4.2 rows to CLASS-01 to CLASS-08, RET-01 to RET-08, PRI-002, PRI-003, PRI-004, PRI-005, and SEC-025. Writers trace RETX-01 to RETX-07 to CONF-01 to CONF-05, PRI-002, and PRI-003. Writers trace Section 6 to PRI-004, DATA-MIGRATION Sections 3.1 to 3.4, and DATA-RETENTION Section 6. Writers trace TIME-01 to TIME-05 and Section 7 framework rows to PRI-007. Writers trace MINOR-01 to MINOR-04 to VERT-06, VERT-07, VERT-08, VERT-12, A11Y-007, and A11Y-010. Writers trace ESC-01 to ESC-06 to CLASS-08, SEC-025, and PRI-007.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A13-privacy-compliance-specialist | Initial Phase 11 rights document IDV-01 to IDV-07, RIGHT-01 to RIGHT-05, RETX-01 to RETX-07, TIME-01 to TIME-05, MINOR-01 to MINOR-04, and ESC-01 to ESC-06 | Pending A12, A9, and A0 review |
