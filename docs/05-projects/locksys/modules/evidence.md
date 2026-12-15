# Evidence module

Epic and requirements anchor: Epic 7, FR-037, FR-038, FR-039, FR-040, FR-041, FR-042, stories 7.1 to 7.6.

> Provenance: Writers froze the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Officer registers an evidence item with case number and description, and the chain of custody starts at registration. Every access and transfer writes a custody event with a digital signature, and records stay tamper-evident. Role and clearance gate access: denial returns HTTP 403 and sends a security alert. Authorized staff export evidence in PDF, CSV, and JSON with custody records and signatures, and the export writes an audit entry. Retention policies archive records, run deletion workflows, and produce compliance reports under a 7 year policy (FR-041). The audit trail logs all events, blocks edits, protects records with cryptographic integrity, and supports CJIS review.


## Actors

| Actor | Role in this module |
|---|---|
| Evidence Officer | Custodian for custody, legal hold questions, and court export |
| Officer / Detective | Deposits evidence with case assignment and photo capture |
| Site Manager | Monitors evidence lockers and access oversight |
| Compliance Auditor | Exports audit logs and verifies tamper detection |

## Responsibilities

- Evidence registration CRUD with case number and description
- Chain of custody: immutable access logs, transfer records, digital signatures, tamper evidence
- Role-based access control with clearance checks, 403 denials, security alerts
- Evidence export (PDF, CSV, JSON) with custody records, signatures, export audit
- Retention at 7 years: archive jobs, deletion workflows, compliance reports
- Immutable audit trail with cryptographic integrity

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-037 | The system must register evidence with metadata | Must | 7.1 | Proposed |
| FR-038 | The system must track chain of custody | Must | 7.2 | Proposed |
| FR-039 | The system must enforce access control based on role | Must | 7.3, 7.4 | Proposed |
| FR-040 | The system must export evidence with chain of custody | Should | 7.4 | Proposed |
| FR-041 | The system must manage evidence retention (7 years) | Must | 7.5 | Proposed |
| FR-042 | The system must maintain an immutable audit trail | Must | 7.1, 7.2, 7.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-7.1 | Evidence Registration with Metadata |
| UC-7.2 | Immutable Chain of Custody Tracking |
| UC-7.3 | Role-Based Access Control for Evidence |
| UC-7.4 | Evidence Export with Chain of Custody Records |
| UC-7.5 | Evidence Retention Management (7-Year Policy) |
| UC-7.6 | Immutable Audit Trail with Cryptographic Integrity |

## Key flows

1. Officer creates an evidence record with case number and description. You start the custody chain at creation (FR-037, story 7.1).
2. Officer accesses or transfers an item. You append a signed custody event, block edits to past events, and keep the record tamper-evident (FR-038, story 7.2).
3. User with insufficient role or clearance requests access. You deny with HTTP 403, send a security alert, and log the denial (FR-039, stories 7.3 and 7.4).
4. Authorized staff export evidence. You bundle custody records and signatures into PDF, CSV, or JSON, log the export, and hand the package to the requester (FR-040, story 7.4).
5. Retention job reaches policy age. You archive records, run deletion workflow steps under authorization, and emit a compliance report (FR-041, story 7.5).
6. Auditor reviews the trail. You serve event history with no edits permitted with integrity checks and CJIS-aligned reports (FR-042, stories 7.1, 7.2, 7.6).

## Data

- Evidence record: case number, description, status, retention class
- Custody event: item, actor, action, timestamp, digital signature
- Access decision record: role, clearance, grant or 403 denial, alert state
- Export package: format, custody records, signatures, requester, log entry
- Retention state: archive date, deletion workflow step, compliance report
- Audit record: event type, actor, payload hash, sequence

## Interfaces

- Target LockSys operations: register evidence, append custody events, check role and clearance, export with custody chain, apply retention, read audit trail.
- Old code, relacsys surface: `api/logs` serves abnormality, activity, login, locker, notification, payment, and rating log reads. Operators review those logs through log routes.
- Log entities in old code cover activity, login, locker, notification, payment, SMS, transaction, abnormality, and command records. Generic logs record events.
- No Evidence controller and no Custody controller appear in locker-hub lineage, snapshot 2025-06-15, net8.0, or lockerrental lineage, snapshot 2024-06-29, net6.0. Custody chains, clearance checks, signatures, export bundles, and retention jobs have no controller counterpart.

## Acceptance criteria

### FR-037 Evidence registration with metadata

- Creates, reads, updates, and deletes evidence records.
- Record the case number.
- Record the description.
- Start the chain of custody.

### FR-038 Chain of custody tracking

- Log every access with no edits permitted.
- Record transfers.
- Apply digital signatures.
- Keep the record tamper-evident.

### FR-039 Role-based access control

- Apply role-based access.
- Validate clearance.
- Deny access with HTTP 403.
- Send security alerts.

### FR-040 Evidence export with chain of custody

- Export evidence in PDF, CSV, and JSON.
- The export includes custody records.
- The export includes digital signatures.
- Log the export.

### FR-041 Evidence retention (7 years)

- Apply retention policies.
- Archive records on schedule.
- Run deletion workflows.
- Produce compliance reports.

### FR-042 Immutable audit trail

- Log all events.
- No user can modify a logged event.
- Cryptographic integrity protects every record.
- The audit trail complies with CJIS.

## Old-code behaviour

Log services write activity, login, locker, notification, payment, SMS, transaction, abnormality, and command records. Log routes return filtered reads for operators on the relacsys surface.
Generic log records carry event data for review. Log records hold no case number, custody signature, clearance decision, export bundle, or retention state.
Evidence registration and custody rules in FR-037 to FR-042 stay target behaviours. Builders create the evidence register, custody append path, clearance gate, export bundle, retention jobs, and integrity checks from the FR set.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Log controller with seven log read routes, log entities | Adjacent event recording. No custody chain |
| lockerrental lineage, snapshot 2024-06-29 | Log controllers in kiosk and relacsys sets | Adjacent event recording, historical snapshot |

## Open decisions

- **Retention duration.** FR-041 and story 7.5 set 7 years with deletion workflows. The module plan states indefinite retention under CJIS. The test strategy sets a 7 year minimum for archived evidence. Owner decision pending: delete at 7 years, retain with no deletion date, or archive with no deletion. Deletion needs an authorized owner under each answer.
- **Legal hold.** The module plan requires legal holds with audited removal. FR-037 to FR-042 mention no legal hold. Owner decision pending: add a legal hold requirement and name the owning FR.
- **Hardware bindings.** The module plan binds custody events to pass-through dual-door lockers, biometric plus dual-officer retrieval, WORM photo storage, and tamper sensors. FR-038 and FR-042 state outcomes (immutability, signatures, integrity) with no mechanism named. Owner decision pending: adopt plan mechanisms as requirements or keep outcome-level requirements.
- **Export bound.** The module plan requires court PDF generation inside 60 seconds. The project plan allows export inside 24 hours for standard requests. Owner decision pending: govern the bound for acceptance tests.
- **Destruction owner.** The module plan assigns evidence destruction to a separate workflow with added authorization. FR-041 places deletion workflows inside this module. Owner decision pending: split destruction into a governed workflow or keep deletion here.
- **Export contents.** FR-040 allows PDF, CSV, and JSON. The module plan court export requires a signed PDF with embedded photos and signatures. Owner decision pending: state signed PDF contents in requirements.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-037 | FR-037 | Unit tests for evidence CRUD (#T700) cover registration; the strategy scope lists evidence registration in Section 1. |
| TH-FR-038 | FR-038 | Section 2.1 tests a custody transfer with both signatures and an immutable record; unit tests cover custody tracking (#T701). |
| TH-FR-039 | FR-039 | Section 2.2 tests authorized access and denies access with HTTP 403 plus a security alert; unit tests cover access validation (#T702). |
| TH-FR-040 | FR-040 | Compliance tests cover chain of custody integrity (#T721); the strategy scope lists evidence export in Section 1. |
| TH-FR-041 | FR-041 | Compliance tests cover retention policy enforcement (#T722) against the 7-year minimum in Section 1. |
| TH-FR-042 | FR-042 | Integration tests cover the audit logger (#T711) and the encryption service (#T710); compliance tests verify CJIS (#T720). |
