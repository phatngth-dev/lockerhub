---
id: DATA-RETENTION
title: LockSys Retention, Deletion, and Legal Hold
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

# LockSys Retention, Deletion, and Legal Hold (DATA-RETENTION)

Status: draft. Evidence status: Proposed. The Privacy and Compliance Specialist (A13) owns this retention schedule with input from the Security Architect (A12) on hold mechanics, append-only handling, and disposal evidence. The Data and Multitenancy Architect (A9) and the Documentation Architect (A0) review this document. Approval record: none. Approver: Unknown. Writers claim no legal determination from this document. Writers claim no compliance status from this document. Writers set zero period value as Approved in this schedule.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources with labels in words in the body. Writers cite zero archive paths in this document.

Checker note for parallel writers: Phase 08 writers produce sibling documents in the same run. Writers reference sibling Phase 08 documents by label in words and link no sibling Phase 08 file from this document apart from the companion classification document named in Section 1. The coordinator reruns `python3 docs/tools/check_docs.py` at integration.

## 1. Purpose, scope, and companion document

A13 uses this document for Phase 08 activity 5: map retention, legal hold, deletion, anonymization, and access rules per data class from the companion [data classification and flow document](data-classification-and-flow.md) (DATA-CLASS). Readers use CLASS-01 to CLASS-08 from DATA-CLASS as the row keys in Section 3 of this document. DATA-RETENTION owns period values, clock-start triggers, disposal methods, hold mechanics, conflict resolutions, and the offboarding sequence. DATA-CLASS owns sensitivity bands, store names, flows, access roles, and provider exposure.

Writers trace this schedule to INV-31, INV-32, and INV-33 in the [business invariants catalogue](../03-domain/business-invariants.md) (DOM-INV), to BR-21, BR-22, and BR-26 in the business rules catalog, to PRI-002, PRI-003, PRI-004, and PRI-005 in the [security, privacy, safety, and accessibility requirements](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT), and to the Released to Disposed gate in [state machine SM-EVIDENCE](../03-domain/state-machines/evidence-custody.md). Writers trace vertical rows to the [vertical catalog](../01-product/vertical-catalog.md) (VERT-CAT). Writers trace actor labels to ACT-01 to ACT-12 in the [persona and role catalog](../01-product/persona-role-catalog.md).

Writers hold three scope limits. First, this schedule states each period as Unknown with a source-stated label where a source states a value; Section 2 labels each source-stated value. Second, this schedule states framework applicability as Unknown per PRI-007; Section 7 names the candidate regimes and the counsel escalation path. Third, this schedule proposes disposal methods for A12 and counsel review and selects zero method as Approved.

## 2. The zero-value rule and source-stated labels

Writers state the governing gate from INV-32 and PRI-002. The platform MUST NOT delete a record before the retention schedule for the record data class and vertical permits deletion. Retention periods per vertical and data class read Unknown until A13 records the schedule in a decision record with maker and date. A disposal run with no schedule entry for a data class blocks deletion for that class. A tester asserts the gate and asserts zero period value per row in Section 3.

Writers label three source-stated values with care.

| Source-stated value | Label | Handling in this schedule |
|---|---|---|
| FR-041 states a 7 year evidence retention period | Source claim; Contradictory against an indefinite retention position and an archive-with-no-deletion position in design inputs; A13 confirmation pending with A12 on the evidence conflict | RET-04 carries the value as a labeled source claim with Unknown status for test purposes. No test asserts 7 years. The ruling record owns the value after the conflict closes per SEC-CAT Section 6 |
| Key audit retention of 7 years in a module plan record | Source claim; sharing with the evidence decision open | RET-03 and RET-07 carry the value as a labeled source claim with Unknown status. A13 records whether key audit shares the evidence ruling |
| Tenant deletion anonymization and financial records in anonymized form in tenant administration guidance | Source claim; method selection open | Section 4 carries anonymization as a Proposed option per class with trade-offs. Counsel input gates the financial row in Section 5 |

Writers record the evidence conflict in full: one position sets deletion after 7 years with deletion workflows inside the evidence module, a second position sets indefinite retention, and a third position sets archival with zero deletion date. Destruction ownership carries a matching split between an in-module deletion workflow and a separate governed destruction workflow. A13 with A12 resolves the period and the owner through a decision record. Counsel input feeds the ruling per Section 7.

## 3. Retention schedule per data class

Owner per row: A13. Status per row: Proposed for the gate and the trigger; Unknown for the period value. A row gains a period value through a decision record with maker and date in the canonical decision log. Backup copies follow Section 5 conflict CONF-04.

| ID | Data class (DATA-CLASS key) | Period value | Clock-start trigger (Proposed) | Legal hold applies | Disposal method options (Section 4) | Owner | Status |
|---|---|---|---|---|---|---|---|
| RET-01 | CLASS-01 Personal identity | Unknown | Tenant offboarding disposal record per BR-26, or account closure event where a tenant records closure | Yes, per INV-31 for identity records in scope of a hold matter | Anonymize subject keys in identity store; delete contact details after export verification | A13 | Proposed gate; Unknown period |
| RET-02 | CLASS-02 Credentials and secrets-adjacent records | Unknown | Revocation record time plus expiry record time, each event recorded per INV-19 | Yes, per INV-31 | Delete secret-store entry at revocation effect; anonymize holder key in credential reference history after the schedule gate | A13 | Proposed gate; Unknown period |
| RET-03 | CLASS-03 Parcel and customer operational records, with rental, key, and IT asset lifecycles separate per INV-11 | Unknown per lifecycle | Lifecycle terminal event: parcel pickup or return to sender per INV-12; rental return or expiry release per INV-13; key return per INV-14; IT asset check-in per INV-15 | Yes for custody records in scope of a hold matter | Delete operational record after the schedule gate; anonymize holder key and keep event facts in the audit log per CONF-01 | A13 | Proposed gate; Unknown period; key audit 7 year source claim labeled in Section 2 |
| RET-04 | CLASS-04 Evidence and custody records | Unknown; FR-041 7 year source claim Contradictory per Section 2 | SM-EVIDENCE Released state entry, with the custody chain and export logs in scope | Yes; hold blocks disposal past any period value per INV-31 and INV-33 | Disposal record through the Section 4 gate after retention expiry, hold release, and an ACT-11 disposal record; archival with zero deletion remains a candidate pending the ruling | A13, with A12 on the evidence conflict and ACT-07 custodian input | Proposed gate; Unknown period; Contradictory source positions open |
| RET-05 | CLASS-05 Financial and billing records | Unknown | Invoice issue date or payment settlement date per invoice class; per-class trigger values Unknown | Yes for billing records in scope of a hold matter | Retain invoice facts in anonymized form after the counsel-confirmed period per CONF-02; delete payment reference values at the schedule gate | A13, with ACT-09 Finance Manager input and counsel escalation | Proposed gate; Unknown period |
| RET-06 | CLASS-06 Device telemetry | Unknown | Last report time per device and firmware scope, or aggregation run time where an aggregation rule lands | Yes where a telemetry record forms evidence in a hold matter | Delete raw reports at the schedule gate; aggregate to period summaries under a recorded aggregation rule | A13, with A10 input on device scope | Proposed gate; Unknown period; aggregation rule Unknown |
| RET-07 | CLASS-07 Audit logs | Unknown | Audit event append time per event class | Yes, per INV-31 for audit records in scope of a hold matter | Anonymize subject keys and keep event facts per CONF-01; delete event classes at the schedule gate where no integrity duty attaches | A13, with A12 on append-only handling | Proposed gate; Unknown period |
| RET-08 | CLASS-08 Support records | Unknown | Case closure record time | Yes where a case record forms evidence in a hold matter | Delete case records at the schedule gate; anonymize contact details in retained case facts | A13, with ACT-12 operational input | Proposed gate; Unknown period |

Writers record one vertical rule over the table. A vertical variant in Section 6 inherits the class row and adds a vertical period value through a decision record. A missing vertical value blocks deletion for that vertical and class pair under the same gate as INV-32.

## 4. Legal hold mechanics and disposal methods

### 4.1 Hold register and placement

A13 owns hold placement authority as a Proposed model with the value Unknown pending a compliance decision record and counsel input. Writers propose the register record with these fields: hold identity, tenant identity, data class and record identities in scope, matter reference, placing actor and role, placement time, scope statement per record class, and release record link. ACT-07 holds custodian input for evidence records in scope. ACT-11 holds read visibility on the register for evidence matters. A placing actor outside the recorded authority holds zero placement right; the authority list reads Unknown.

Writers propose placement steps with a named actor at each step. A13 or a recorded placing authority opens a hold record with the register fields. The platform marks each in-scope record and blocks each disposal path for the record. The platform writes an audit event with actor, tenant, scope, and trace identifier. ACT-11 receives the hold notice for evidence matters. Custodians keep export rights under INV-33 during a hold; a hold blocks disposal and blocks zero export.

### 4.2 Release and the disposal gate

Writers state the disposal gate from INV-31, INV-32, and SM-EVIDENCE. A disposal job checks the hold register at execution time. Disposal of a held record requires a recorded hold clearance plus a retention authorization. For evidence records the gate carries three conditions: retention period elapsed per the A13 schedule, zero legal hold covering the record, and a disposal record appended to the custody chain with ACT-11 visibility as the audit record of the disposal. ACT-07 records the disposal with A13 schedule authority. ACT-11 holds read and audit scope and holds zero modify right on the custody record.

Writers propose release steps with a named actor at each step. The placing authority records a hold clearance with matter reference and release time. A13 records a retention authorization naming class, record identities, and schedule entry. The platform clears the hold mark, writes an audit event, and returns each record to schedule-driven disposal eligibility. A release with no clearance record leaves the block in force. A disposal run that finds a hold mark at execution time blocks the delete, writes a security log entry, and alerts A13 and ACT-11 for evidence records.

### 4.3 Deletion, anonymization, and crypto-shredding options

Writers propose three disposal methods and ask A12, A9, and counsel to select a method per class in a decision record. Writers select zero method as Approved.

| Method | Mechanism (Proposed) | Fits | Trade-offs |
|---|---|---|---|
| Deletion | The platform removes the record from the primary store and writes a disposal record with actor, time, class, and schedule entry | CLASS-01 contact details after anonymization review; CLASS-02 secret-store entries; CLASS-06 raw telemetry; CLASS-08 case records | Backup copies persist until rotation or a restore re-delete cycle per CONF-04. Deletion ends export availability for the record, so the export-before-delete duty in Section 6 gates each run |
| Anonymization | The platform replaces direct identifiers and subject keys with a tombstone value or a keyed pseudonym, and event facts, amounts in aggregate form, and tenant scope remain | CLASS-07 audit subject keys per CONF-01; CLASS-05 invoice facts per CONF-02; CLASS-03 holder keys in retained event facts | A pseudonym with a retained key mapping remains personal data in substance until counsel confirms the treatment; key destruction moves the record toward anonymization with a residual re-identification risk from rare event combinations. Tamper-evident chains need an A12 review where a subject key enters a hash input |
| Crypto-shredding | The platform encrypts each record under a per-record or per-subject key and destroys the key at disposal, leaving ciphertext in place | CLASS-04 evidence attachments and exports in staging; CLASS-01 identity records in backup sets; CLASS-07 subject-key mappings | Key custody carries the full burden: a lost key destroys recoverability before schedule expiry, and a retained key copy defeats the disposal. Ciphertext in backups needs key destruction proof per backup set, and restore handling follows CONF-04 |

Writers record the selection rule. A13 selects per class with A12 review on append-only and tamper-evident effects and with counsel input on invoice and evidence rows. A9 records store mechanics and backup rotation values in the sibling data architecture and migration documents. Writers state zero store mechanics value in this schedule.

## 5. Conflicts modeled

Writers model five conflicts with a Proposed resolution and an owner per conflict. A resolution gains effect through a decision record. Writers keep Contradictory values Contradictory until the ruling record lands.

**CONF-01 Deletion duties against append-only audit.** A subject deletion request or a schedule disposal meets INV-34: custody events stay append-only, zero application role holds update or delete privilege on a logged custody event, and a correction appends a compensating event. Resolution (Proposed, A13 with A12): anonymize subject keys in the identity and credential reference stores, replace the actor reference in audit views with a tombstone value, and keep event facts with event type, time, tenant scope, compartment identity, and credential event reference. A12 reviews hash-chain effects where a subject key enters an integrity input; the mechanism detail reads Unknown. KPI-10 audit completeness reporting continues on event facts with the denominator Unknown per DOM-INV.

**CONF-02 Invoice retention against tenant offboarding export.** BR-26 requires a verified tenant export before deletion. Invoice facts carry retention value past offboarding under tax and contract duties that read Unknown pending counsel. Resolution (Proposed, A13 with ACT-09 input and counsel): the offboarding export carries invoice records and payment references to the tenant; the platform then anonymizes tenant personal keys in billing records and retains invoice facts in anonymized form for the counsel-confirmed period. A period value lands through the Section 7 counsel path. Writers state zero period value here.

**CONF-03 Evidence disposal against court hold.** The schedule date passes and a legal hold covers the evidence record. Resolution (rule from INV-31 and INV-33, owner A13): the hold blocks disposal, the custody chain stays available for export with signatures and export logs, and disposition proceeds under custodian process outside the locker door legs. Release follows Section 4.2 with a clearance record plus a retention authorization plus an ACT-11 disposal record.

**CONF-04 Backup copies lagging deletion.** A primary-store deletion completes and a backup set still holds the record. Resolution (Proposed, A13 with A9): backup rotation values read Unknown and A9 owns the values. Writers state a restore re-delete duty: a restore that reintroduces a deleted or anonymized record returns the record to the disposal queue at restore time, the platform re-applies anonymization or deletion before the record serves a read path, and credential records from a backup never reactivate a revoked credential per INV-19. Tenant isolation on restore follows INV-04.

**CONF-05 Evidence period and destruction ownership.** FR-041 states 7 years with in-module deletion workflows; a competing position states indefinite retention under a justice-sector regime candidate; a third position states archival with zero deletion date; destruction ownership splits between an in-module workflow and a separate governed workflow. Resolution: Contradictory, open. A13 with A12 records the period ruling and the destruction owner through a decision record with counsel input. RET-04 blocks deletion under the zero-value rule until the ruling lands, and a tester asserts the hold block and the schedule gate with zero period assertion.

## 6. Tenant offboarding sequence and vertical variation

Writers state the offboarding sequence from BR-26 and PRI-004 with a named actor at each step. ACT-01 or ACT-02 initiates offboarding for one tenant. The platform produces a verified tenant export per data class with an export log record per export. A13 confirms legal hold status per class against the register. The platform records disposal per record class against the retention schedule, marking each class as exported and held, exported and disposal-eligible, or blocked with zero schedule entry. Deletion or anonymization proceeds per class after the export verification, the hold check, and the disposal record. ACT-11 holds audit read on the export log records and the disposal records. A class under hold stays retained and leaves the offboarding deletion set.

Writers record vertical variation with zero period value per vertical. VERT-01 parcel delivery inherits RET-03 parcel lifecycle and RET-01 identity rows. VERT-02 workplace IT asset custody inherits RET-03 IT asset lifecycle row. VERT-03 evidence and custody storage inherits RET-04 with the FR-041 source claim labeled in Section 2. VERT-04 key management inherits RET-03 key lifecycle row with the key audit source claim labeled in Section 2. VERT-05 rental and storage inherits RET-03 rental lifecycle and RET-05 billing rows. VERT-06 residential parcel rooms, VERT-07 campus lockers, and VERT-08 retail pickup inherit the class rows of the parent pattern with sponsor priority Unknown. VERT-09 banking valuables custody, VERT-10 healthcare item transfer, and VERT-11 government records and custody storage carry research classification with regulation applicability Unknown and period values Unknown. VERT-12 education custody and VERT-13 equipment and tools lending carry unknown classification with period values Unknown. VERT-14 forms a residual row with each cell Unknown. A vertical period value lands per vertical and class pair through a decision record; a missing pair blocks deletion under Section 2.

## 7. Candidate regimes and counsel escalation

Writers list candidate regimes from project context Section 7 in the prompt pack, restated in words here: GDPR, HIPAA, PCI DSS, FedRAMP, CJIS, SOC 2, ISO/IEC 27001, UL 294, and Vietnam privacy and data protection laws where Vietnam forms a deployment market or involves relevant data subjects. Writers state applicability per regime as Unknown per PRI-007. Writers claim certification and compliance for zero regimes. Breach notification duties and timelines read Unknown pending an A13 assessment per framework covering data, roles, jurisdiction, and evidence.

A13 escalates each legal determination to qualified counsel. The escalation path runs: A13 frames the question with class, vertical, jurisdiction candidates, and the Proposed resolution; counsel returns a determination with reasons; A13 records the determination, the maker, and the date in the canonical decision log; the schedule row gains the period value or the method selection through that record. The counsel role carries no named person in the tracked repository; the identity reads Unknown. Open counsel questions at issue: evidence period and destruction ownership for CONF-05, invoice period for CONF-02, anonymization treatment for CONF-01, biometric handling for CLASS-02 in DATA-CLASS, and provider terms per PRI-006 in DATA-CLASS Section 5.

## 8. Open values and owners

| Item | Status | Owner role | Blocking effect |
|---|---|---|---|
| Retention period per data class and vertical, RET-01 to RET-08 | Unknown; FR-041 7 year and key audit 7 year source claims labeled in Section 2 | A13, with A12 on RET-04 and counsel input per Section 7 | Disposal for a class with no schedule entry stays blocked |
| Legal hold placement authority, placing roles, and authority list | Unknown | A13 with counsel input; ACT-07 custodian input for evidence | Hold placement tests wait for the authority record |
| Evidence period ruling and destruction owner, CONF-05 | Contradictory | A13 with A12; decision record with maker and date | RET-04 disposal waits; hold and gate tests run with zero period assertion |
| Invoice period and anonymized-form treatment, CONF-02 | Unknown | A13 with ACT-09 input and counsel | Billing disposal waits for the counsel-confirmed value |
| Anonymization treatment for audit subject keys and hash-chain effect, CONF-01 | Unknown mechanism detail | A13 with A12 review | Anonymization builds wait for the A12 mechanism record |
| Backup rotation values and restore re-delete mechanics, CONF-04 | Unknown | A9-data-multitenancy-architect, with A13 review | Backup deletion timing stays untestable; the restore duty stands as a rule |
| Disposal method selection per class: deletion, anonymization, crypto-shredding | Proposed options; selection Unknown | A13 with A12 review and counsel on RET-04 and RET-05 | Builds implement zero method as Approved until selection records land |
| Framework applicability and breach duties per candidate regime | Unknown | A13 assessment; counsel determinations per Section 7 | No compliance claim stands |

## 9. Evidence and status note

Writers mark each schedule row Proposed at issue on 2026-12-15. Writers mark each period value Unknown with a source-stated label where Section 2 records a source claim. Writers mark the evidence period and destruction ownership Contradictory. Test evidence for this document: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace RET-01 to RET-08 to PRI-002, PRI-003, and PRI-004, to INV-31 and INV-32, and to BR-21 and BR-26. Writers trace RET-04 and CONF-03 and CONF-05 to PRI-005, INV-33, BR-22, FR-041 as a labeled source claim, and the SM-EVIDENCE Released to Disposed gate. Writers trace CONF-01 to INV-34 and SEC-025. Writers trace CONF-04 to INV-04 and INV-19.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A13-privacy-compliance-specialist | Initial Phase 08 retention schedule RET-01 to RET-08 with A12 input | Pending A12, A9, and A0 review |
