---
id: AUDIT-SECPHYS
title: LockSys Security and Physical Access Review (AUDIT-SECPHYS)
status: draft
owner: A19-independent-technical-auditor
reviewers:
  - A12-security-architect
  - A10-iot-hardware-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "c9e5d003cea4b3e12cd278bb30b3757a0a7ac954"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: verified
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC 27001:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Security and Physical Access Review (AUDIT-SECPHYS)

Owner: A19-independent-technical-auditor. Reviewers: A12-security-architect, A10-iot-hardware-architect, and A0-documentation-architect. Status: draft. Evidence status: Verified for audit observations in this report. Approval record: none. Approver: Unknown. A19 read the security, hardware, application, quality, and operations sets in read-only mode. A19 edited zero tracked file outside the audit folder. A19 fixes zero finding in this report.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite lineage in words in this report: the locker-hub-apis lineage dated 2025-06-15 and the lockerrental lineage dated 2024-06-29. Writers cite zero archive path in this report.

## 1. Scope and method

Area: Phase 15 activity 4 and activity 5. A19 traced unlock, credential, device, offline, maintenance, emergency, custody, and recovery workflows end to end across [threat-model.md](../12-security/threat-model.md) (SEC-THREAT), [physical-safety-and-emergency-access.md](../09-hardware/physical-safety-and-emergency-access.md) (HW-SAFETY), [frontend-security-and-session-model.md](../11-application-engineering/frontend-security-and-session-model.md) (APP-SECUI), [offline-and-error-state-model.md](../11-application-engineering/offline-and-error-state-model.md) (APP-OFFLINE), and runbooks RB-01 to RB-06 in the [runbook index](../15-platform-operations/runbooks/index.md).

A19 read the threat register rows THR-01 to THR-40, the eight abuse cases, the hardware safety sections on emergency access, maintenance mode, tamper handling, door states, and power loss, the offline sections on fail-closed defaults and reconciliation, the unlock evidence ladder, the emergency screen duties, the credential issue and revoke duties, support elevation duties, and each runbook containment and recovery section. A19 cross-checked each workflow against BR-13 to BR-16, BR-19, BR-23, INV-18 to INV-30, SEC-006 to SEC-009, SEC-021, SEC-022, SEC-027, SAF-001 to SAF-008, and SM-CRED, SM-DOOR, SM-ASSIGN, SM-DEVICE, and SM-MAINT.

A19 records the baseline position in one paragraph. Writers hold zero implemented control and zero executed test at baseline. Each threat row carries Gap status. Each control row carries Gap status. Writers claim zero mitigated threat from a design statement. A design statement in a GAP row states a target for build and test planning.

## 2. End-to-end workflow trace

A19 traced each workflow across documents. The trace column names the home document per leg.

| Workflow | Trace across documents | Audit result |
|---|---|---|
| Unlock and door completion | APP-SECUI Section 6 ladder, SM-DOOR CommandPending, BR-19, HW-OFFLINE Section 7 reconciliation | Coherent. Writers complete a step on sensor evidence joined with the digital record. Writers complete zero step on command issue or acknowledgement. |
| Credential issue, use, lockout, revocation | BR-13 to BR-16, SEC-006 to SEC-009, SM-CRED, APP-SECUI Section 8 | Coherent in normative documents. F-P01 records a frame annotation conflict. |
| Device identity and command authority | SEC-020, HW-IDENTITY, HW-CMDPROTO, SEC-THREAT abuse cases 4.2 and 4.3 | Coherent as a Proposed design. Writers hold certificate values, rotation windows, and payload signing at Unknown per model. |
| Offline presentation and queued intent | SEC-009, BR-16, HW-OFFLINE Sections 3 to 6, APP-OFFLINE Sections 3 and 7 | Coherent fail-closed Proposed default. F-P05 records the open ruling. |
| Maintenance entry and return to service | HW-SAFETY Section 3, SM-MAINT, PROC-10 | Coherent. Writers block holder commands in maintenance and gate return on fresh reports plus a test cycle plus ACT-03 verification. |
| Emergency opening | HW-SAFETY Section 2, APP-SECUI Section 7, INV-30, SEC-027, SAF-008 | Flow traces end to end. F-P03 and F-P04 record a screen branch gap and the open dual-control ruling. |
| Custody start and end | SM-PARCEL, SM-RENTAL, SM-EVIDENCE, SM-KEY, SM-ITASSET, BR-06 to BR-12 | Coherent. Writers separate five custody lifecycles and complete each lifecycle on hardware confirmation. Writers keep custody records append-only. |
| Power loss and recovery | HW-SAFETY Section 6, HW-OFFLINE Sections 7 and 8, EX-07 | Coherent. Writers replay zero command on restore and reconcile each in-flight step from fresh reports plus an inspection record. |
| Support elevation | SEC-015, DATA-TENANCY Section 6, APP-SECUI Section 9, TEN-13 | Coherent. Writers keep elevation apart from emergency door access. One grant authorizes zero action in the second ceremony. |
| Incident containment and restore | SEC-THREAT Section 4, SEC-IR, RB-01 to RB-06 | Coherent with one runbook gap. F-P02 records the restore step gap. |

A19 records three strong design properties for the coordinator:

- Writers separate transport receipt from physical outcome in the unlock ladder, in SM-DOOR, and in reconciliation. An acknowledgement advances zero custody step in each document.
- Writers hold door authority at zero for cached credentials, queued intents, retained values, and stale reports in the fail-closed default.
- Writers hold the power-loss safe state at Unknown per model and claim zero fail-secure and zero fail-safe behaviour for a named model.

## 3. Multi-tenancy negative test statement

Presence: Writers present a negative test catalogue. [multi-tenancy-and-rls.md](../07-data/multi-tenancy-and-rls.md) Section 7 catalogues TEN-01 to TEN-16 with a scenario and an expected denial per case. [tenant-isolation-and-security-testing.md](../14-quality/tenant-isolation-and-security-testing.md) Section 3 restates the sixteen cases as executable cases with setup tenants, attack steps, expected denial, and evidence artifact per case. AC-021 anchors the suite. SEC-017 and SEC-018 state the scoping duty and the release gate duty. NFR-115 states the suite target.

Coverage in the catalogue: record access, list and search scope, foreign parent writes, token and path mismatch, exports, cache and idempotency keys, job envelopes and dead letter replay, certificate and topic binding, outbound and inbound webhooks, backup restore landing, pooled connection context, support elevation abuse, log and telemetry queries, kiosk and device-bound credentials, and CLI and partner key scope.

Execution: Writers record zero executed case at baseline. Each case carries execution evidence Unknown. The suite rule in [multi-tenancy-and-rls.md](../07-data/multi-tenancy-and-rls.md) line 230 bars a release claim from a partial run. A skipped case records outcome Blocked with a cause.

A19 statement: Negative test design stands present and complete against the sixteen-case catalogue. Negative test execution stands absent. A19 raises zero pass claim for a TEN case.

## 4. Findings

### F-P01 High: Frame 22 annotations state a three-failure lockout against the governing rule

Evidence: The frame annotation file states a three wrong PIN lockout and an Unknown duration. See the frame 22 row in [frame-annotations.md](../../design/mockups/frame-annotations.md) line 42. The JSON sidecar carries the same text in the entry for frame 22-kiosk-pin-lockout in [annotations.json](../../design/mockups/annotations.json). The annotation cites SEC-009, the offline rule. The governing lockout rule sits in BR-15 and SEC-007. See [business-rules-catalog.md](../02-business-analysis/business-rules-catalog.md) line 86 and [security-privacy-safety-accessibility-requirements.md](../04-requirements/security-privacy-safety-accessibility-requirements.md) line 60. BR-15 states five failures lock for 30 minutes, ten failures revoke, and a success resets the counter. The kiosk boundary document flags the frame sample as a variance against BR-15. See [kiosk-and-vendor-ui-boundary.md](../11-application-engineering/kiosk-and-vendor-ui-boundary.md) line 77. The Phase 07 handoff records a correction, a rebuild of 24 frames, and a re-inspection of frame 22. See [PHASE-07 handoff](../../_handoffs/PHASE-07-handoff.md) line 99. The annotation sidecars at the baseline commit still carry the sample text.

Impact: A builder or a tester who reads the annotation sidecar implements a three-failure lockout. A holder reads a lockout duration marked Unknown against a 30 minute rule. The sidecar cites the offline requirement for a lockout duty.

Correction path: A8 regenerates the annotation entries from the corrected frame state, cites BR-15 and SEC-007 beside the lockout text, and adds a gate check for annotation text against BR-15 counts. A12 reviews the regenerated text. Owner role: A8-frontend-accessibility-architect with A12-security-architect review.

### F-P02 Medium: RB-03 omits a post-backup replay step for revocations and anonymizations

Evidence: RB-03 checks credential state for credentials revoked in the backup set. See [rb-03-database-restore.md](../15-platform-operations/runbooks/rb-03-database-restore.md) Section 6, credential state row. RB-03 states a re-delete duty for tenant deletion. See the same runbook Section 7. The data migration document states the re-delete duty for a deleted tenant identity. See [data-migration-and-export.md](../07-data/data-migration-and-export.md) lines 241 to 247. THR-37 proposes per-record integrity checks, a tenant filter checkpoint, and re-applied revocation and anonymization before a restored record serves a read path. See [threat-model.md](../12-security/threat-model.md) line 178. The retention document states the restore duty for a deleted or anonymized record, and the resilience plan states the same duty at restore time before a read path serves the record. See [retention-deletion-and-legal-hold.md](../07-data/retention-deletion-and-legal-hold.md) line 105 and [resilience-and-recovery-test-plan.md](../14-quality/resilience-and-recovery-test-plan.md) line 235.

Impact: A restore takes a backup point before a revocation or a subject anonymization. RB-03 as written checks the backup state and the tenant deletion registry. A responder following RB-03 alone can promote a scope with a resurrected credential or a reintroduced subject record.

Correction path: A16 adds a restore step that replays post-backup revocation and anonymization records in the isolated environment, blocks promotion on an open replay line, and books the replay count in the evidence record. A9 and A13 review the step. Owner role: A16-cloud-devsecops-architect with A9-data-multitenancy-architect and A13-privacy-compliance-specialist.

### F-P03 Medium: Emergency screen duties omit the tenant-policy path

Evidence: The emergency screen table requires a second authorized person on each opening. See [frontend-security-and-session-model.md](../11-application-engineering/frontend-security-and-session-model.md) Section 7, second person row. HW-SAFETY carries two paths until the ruling lands: a dual-control path and a recorded tenant-policy path with a policy reference and a compensating audit duty. See [physical-safety-and-emergency-access.md](../09-hardware/physical-safety-and-emergency-access.md) lines 69 to 74. SEC-027 holds dual control at Contradictory status between INV-30 and the per-tenant position.

Impact: A builder who follows the screen table alone blocks the tenant-policy path and omits the policy reference field and the compensating audit route to ACT-11. A tester maps a policy-path case to a screen with zero field for the path.

Correction path: A12 adds a policy-path branch to the emergency screen duties with a policy reference field, a compensating audit field, and an ACT-11 review route. A8 reviews the branch against SCR-OPS-009. Owner role: A12-security-architect with A8-frontend-accessibility-architect.

### F-P04 Medium: Emergency dual-control ruling and authorized-person list stay open

Evidence: HW-SAFETY records dual control as Contradictory with two source positions and names the Information Security Lead function as ruling owner. See [physical-safety-and-emergency-access.md](../09-hardware/physical-safety-and-emergency-access.md) lines 58 to 74. The authorized-person list per tenant reads Unknown. SEC-THREAT abuse case 4.5 traces the misuse path with the same open ruling. See [threat-model.md](../12-security/threat-model.md) lines 108 to 110.

Impact: Builders hold a Proposed default with zero ruling record. Roster tests wait for the list. A tenant policy path can enter service with zero recorded compensating audit until the ruling lands.

Correction path: The Information Security Lead function records the ruling and the per-tenant list rule in the decision log. A12 then updates HW-SAFETY, APP-SECUI, and SEC-THREAT traces. Owner role: Information Security Lead function (A12-security-architect).

### F-P05 Medium: Offline credential ruling stays open under a fail-closed default

Evidence: SEC-009 holds offline acceptance at zero under the Proposed fail-closed default and records the limit, the cache window, and the queued confirmation rule at Unknown. See [security-privacy-safety-accessibility-requirements.md](../04-requirements/security-privacy-safety-accessibility-requirements.md) line 62. BR-16 bars offline acceptance until the Compliance Officer records a limit. See [business-rules-catalog.md](../02-business-analysis/business-rules-catalog.md) line 87. HW-OFFLINE and APP-OFFLINE carry the same position. Design inputs conflict on scope: a signed QR proposal against a PIN, QR, and RFID proposal. See [security-privacy-safety-accessibility-requirements.md](../04-requirements/security-privacy-safety-accessibility-requirements.md) line 65.

Impact: Builders hold zero offline door authority. A sponsor acceptance step for bounded revocation lag stays open. Pickup flows at disconnected sites wait for the ruling.

Correction path: The Compliance Officer function records one reconciled scope with A12 review. The sponsor accepts the bounded revocation lag in a decision record. A12 updates SEC-009 traces in HW-OFFLINE and APP-OFFLINE. Owner role: Compliance Officer function (A13-privacy-compliance-specialist) with A12-security-architect.

### F-P06 Low: EX-05 surface wording names acknowledgement reconciliation

Evidence: APP-OFFLINE maps EX-05 to a resolution on the single recorded acknowledgement. See [offline-and-error-state-model.md](../11-application-engineering/offline-and-error-state-model.md) Section 5, EX-05 row. APP-SECUI Section 6 bars completion wording on acknowledgement and states sensor evidence as the completion proof. See [frontend-security-and-session-model.md](../11-application-engineering/frontend-security-and-session-model.md) lines 91 to 111.

Impact: A builder reads the EX-05 row as an acknowledgement-based completion rule for duplicate and stale commands.

Correction path: A14 rewords the EX-05 resolution to a recorded outcome joined with sensor evidence under the reconciliation procedure. Owner role: A14-qa-verification-engineer with A12-security-architect review.

### F-P07 Low: Threat model holds an orphan table row between sections

Evidence: A single table row sits between the open rulings section and the verification duties section in [threat-model.md](../12-security/threat-model.md) line 155. The row numbering conflicts with the rulings table above the fragment. The addendum at lines 169 to 182 carries the merged threat rows with a header row.

Impact: A reader meets a stray row with zero header context. A section link lands beside the fragment.

Correction path: A12 deletes the fragment or moves the row into the rulings table. Owner role: A12-security-architect.

## 5. Runbook coverage

A19 read RB-01 to RB-06 and the index. Each runbook states trigger signals in words, a severity pointer, containment steps with a named actor role per step, recovery steps, an evidence record format, escalation, and rollback criteria. Each runbook holds timer and threshold values at Unknown with an owner named in an open values table.

| Runbook | Audit result |
|---|---|
| RB-01 fleet offline | Fail-closed containment, partition classification, and recovery verification trace to HW-OFFLINE. Drill pointer RES-05 stands recorded. |
| RB-02 controller compromise | Command freeze scope and custody reconciliation trace to SEC-020 and HW-IDENTITY. Zero dedicated drill row stands open in the index with a named owner. |
| RB-03 database restore | Isolated restore, count reconciliation, custody continuity, tenant negatives, and tenant re-delete stand recorded. F-P02 records the replay gap. |
| RB-04 broker outage | Queue duties during outage and dedup on recovery trace to HW-CMDPROTO. Drill pointer RES-03 stands recorded. |
| RB-05 mass credential revocation | Platform effect, session termination, KPI-06 cohort lines, and device propagation lag lines stand separate. Writers claim zero instant device effect past platform reach. |
| RB-06 door jam surge | EX-03 batch handling and technician dispatch trace to HW-SAFETY Section 5. Zero dedicated drill row stands open in the index with a named owner. |

Writers record zero executed drill and zero incident outcome for each runbook. A19 raises zero rehearsal claim.

## 6. Verdict

Verdict: Accept with open items for the security and physical access design set. A19 issues zero final acceptance. The coordinator owns the final acceptance report.

Counts: Critical 0. High 1. Medium 4. Low 2.

Rationale: Writers trace unlock, credential, device, offline, maintenance, emergency, custody, and recovery workflows end to end with a consistent evidence rule. Writers hold each open value at Unknown with a named owner. Writers claim zero enforced control and zero executed test. One frame annotation conflict misstates the lockout rule in a builder-facing sidecar. One runbook step gap sits on the restore path. Two rulings stay open under a fail-closed Proposed default.

Next actions in order: A8 and A12 close F-P01 before a build task cites frame 22. A16 closes F-P02 or records an accepted risk with A9 and A13. A12 closes F-P03. The Information Security Lead function and the Compliance Officer function record rulings under F-P04 and F-P05. A14 and A12 close F-P06 and F-P07 as editorial corrections.

Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A19-independent-technical-auditor | Initial Phase 15 security and physical access audit: workflow trace, multi-tenancy statement, findings F-P01 to F-P07, runbook coverage, and verdict | Pending A12 review |

## Integration verification (2026-12-15)

A19 re-read the frame annotation files, RB-03, the emergency screen table, and the EX-05 row in read-only mode on the integration worktree. Head stays at c9e5d003cea4b3e12cd278bb30b3757a0a7ac954. Integration edits sit in the worktree as uncommitted changes. A19 edited zero tracked file in this re-review. A19 appends this section to the audit report and keeps the original findings text intact above this section.

A19 ran the annotation presence check in read-only mode. Result: PASS with 24 exported PNG files annotated.

| Finding | Disposition | Evidence at re-review |
|---|---|---|
| F-P01 High, frame 22 lockout annotations | Partially fixed | JSON sidecar entry at lines 245 to 254 in [annotations.json](../../design/mockups/annotations.json) cites BR-15 and SEC-007 and states 5 failures lock for 30 minutes and 10 failures revoke. Generated Markdown at line 42 in [frame-annotations.md](../../design/mockups/frame-annotations.md) still states three wrong PINs, an Unknown duration, and SEC-009. The generator header in the same file states generation from the JSON sidecar. Writers ran zero regeneration at re-review. |
| F-P02 Medium, RB-03 post-backup replay step | Fixed | Integrity table row at line 78 in [rb-03-database-restore.md](../15-platform-operations/runbooks/rb-03-database-restore.md) replays revocation and anonymization records issued after the backup point, blocks promotion on an open replay line, and books replay counts with A9 and A13 review. |
| F-P03 Medium, emergency screen tenant-policy path | Fixed | Tenant-policy path row at line 122 in [frontend-security-and-session-model.md](../11-application-engineering/frontend-security-and-session-model.md) records a policy reference and a compensating audit field and routes the opening to ACT-11 review. |
| F-P04 Medium, dual-control ruling and authorized-person list open | Still open | HW-SAFETY Section 2.2 in [physical-safety-and-emergency-access.md](../09-hardware/physical-safety-and-emergency-access.md) still records Contradictory status with the Information Security Lead function as ruling owner. The Proposed default holds the workflow in a buildable state. Zero ruling record stands in the decision log at re-review. |
| F-P05 Medium, offline credential ruling open | Still open | SEC-009 at line 62 in [security-privacy-safety-accessibility-requirements.md](../04-requirements/security-privacy-safety-accessibility-requirements.md) still holds the fail-closed Proposed default with limit and window values at Unknown pending the Compliance Officer ruling. Zero ruling record stands at re-review. |
| F-P06 Low, EX-05 acknowledgement wording | Partially fixed | Behaviour cell at line 121 in [offline-and-error-state-model.md](../11-application-engineering/offline-and-error-state-model.md) now reconciles on a recorded outcome joined with sensor evidence. Resolving actor cell in the same row still states reconciliation on the acknowledgement record. |
| F-P07 Low, threat model orphan row | Fixed | Row sits in the rulings table at line 145 in [threat-model.md](../12-security/threat-model.md). The table now carries two rows numbered 6. A renumber closes the cosmetic defect. |

Final verdict for AUDIT-SECPHYS: Accept with open items.

Rationale: A19 closes F-P02, F-P03, and F-P07. A19 carries F-P01 and F-P06 as Partially fixed. A19 carries F-P04 and F-P05 as Still open under named ruling owners with a fail-closed Proposed default in force. Zero Critical finding stands open. One High finding stands Partially fixed on the generated Markdown leg. Multi-tenancy negative test execution still reads Unknown for TEN-01 to TEN-16. A19 records zero pass claim.

Next actions in order: A8 regenerates the frame annotations Markdown from the JSON sidecar and A19 rechecks line 42 under F-P01. A14 rewords the EX-05 resolving actor cell under F-P06. The Information Security Lead function records the dual-control ruling under F-P04. The Compliance Officer function records the offline scope ruling under F-P05.

Approval record: none. Approver: Unknown. Date: 2026-12-15.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.2 | 2026-12-15 | A19-independent-technical-auditor | Integration verification: annotation recheck, runbook and screen duty rechecks, per-finding dispositions F-P01 to F-P07, and final verdict | Pending A12 review |
