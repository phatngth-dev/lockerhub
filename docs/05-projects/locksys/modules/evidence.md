# Evidence module

LockSys module file for Evidence Management. Epic 7 carries stories 7.1 to 7.6. Functional requirements FR-037 to FR-042 come from the v2 functional set. The module plan lives in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/`. Every requirement in this file carries status `Proposed`: ideals sources state each requirement and the freeze manifest search found no evidence controller in the scoped SSSS trees. Mockup frame M12 (evidence chain of custody timeline and audit view, web, admin only) depends on the chain-of-custody and immutable audit requirements. This file restates those requirements in full.

## Purpose

The evidence module protects physical evidence from deposit to court presentation. An officer registers an evidence item and starts its chain of custody. The system logs every access and transfer in an immutable audit trail. Role-based access control and clearance validation gate every access. Authorized staff export the evidence record with its custody chain. Retention policies archive evidence and run deletion workflows under compliance reporting. The module PRD states the problem in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/prd.md` Section 3: manual handling creates documentation gaps, tampering risk, and court inadmissibility, and evidence lockers without strong authentication and tamper-proof storage fail CJIS and NIST expectations. The project plan scopes the work in `evidence/project-plan.md` Section 1: CJIS-compliant chain of custody, access control, 7-year retention, and multi-format export.

## Actors

The module PRD names four personas in Section 4 of `evidence/prd.md`. The table restates each persona and the need the PRD assigns to it.

| Actor | Role in the module | Key need stated in the PRD |
|---|---|---|
| Evidence Officer | Law enforcement custodian | Chain of custody, biometric access, legal hold, court export |
| Officer / Detective | Evidence depositor | Quick deposit, photo capture, case assignment |
| Site Manager | Facility operations | Evidence locker monitoring, maintenance, access oversight |
| Compliance Auditor | Internal or external auditor | Audit log export, compliance verification, tamper detection |

## Restated requirements

The table restates FR-037 to FR-042 from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`. Each row names the v2 functional file that owns the statement. All rows carry status `Proposed`.

| ID | Statement | Priority | Story | Ideals source (v2 functional FR path) | Status |
|---|---|---|---|---|---|
| FR-037 | The system must register evidence with metadata. | Must | 7.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-037.md` | Proposed |
| FR-038 | The system must track chain of custody. | Must | 7.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-038.md` | Proposed |
| FR-039 | The system must enforce access control based on role. | Must | 7.3, 7.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-039.md` | Proposed |
| FR-040 | The system must export evidence with chain of custody. | Should | 7.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-040.md` | Proposed |
| FR-041 | The system must manage evidence retention (7 years). | Must | 7.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-041.md` | Proposed |
| FR-042 | The system must maintain an immutable audit trail. | Must | 7.1, 7.2, 7.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-042.md` | Proposed |

### Chain of custody and immutable audit in full

Frame M12 shows the chain of custody timeline and the audit view to admins only (design spec Section 11). The screen can only render what the requirements state. This subsection restates the custody and audit requirements in full from FR-038 and FR-042, then adds the binding detail from the module PRD Sections 5 and 6. Acceptance testing and the M12 mockup both trace to this text.

FR-038 requires the system to track chain of custody with four acceptance criteria:

1. The system logs every access immutably.
2. The system records transfers.
3. The system applies digital signatures.
4. The system keeps the custody record tamper-evident.

FR-042 requires the system to maintain an immutable audit trail with four acceptance criteria:

1. The system logs all events.
2. No user can modify a logged event.
3. Cryptographic integrity protects every record.
4. The audit trail complies with CJIS.

FR-037 starts the chain at registration. The system records the case number and the description, and the chain of custody starts at registration (FR-037 acceptance criteria 2 to 4). No evidence item exists outside a custody chain.

FR-039 gates every custody event. The system applies role-based access and clearance validation. The system denies access with HTTP 403 when clearance fails. The system sends security alerts on denied access (FR-039 acceptance criteria 1 to 4). An unauthorized access attempt therefore creates a security alert and never opens a locker or reads a record.

FR-040 exports the custody chain. The system exports evidence in PDF, CSV, and JSON. The export includes custody records and digital signatures. The system logs every export (FR-040 acceptance criteria 1 to 4). The module PRD court export adds embedded photos, officer and witness signatures, and tamper detection status per event.

FR-041 governs the end of the retention period. The system applies retention policies, archives records automatically, runs deletion workflows, and produces compliance reports (FR-041 acceptance criteria 1 to 4). The Contradictions section records the conflict between the 7-year policy and the module PRD indefinite retention statement.

The module PRD binds the same requirements to concrete events and mechanisms:

- Every evidence event enters the immutable audit trail (F-EM-010). Events include deposit, retrieval, transfer, storage condition, tamper, and release (F-EM-011).
- Each event carries an Ed25519 digital signature for tamper verification (F-EM-012). The system verifies signatures within 100 ms (NFR-EM-004).
- Staff query the chain by case number, evidence ID, or date range (F-EM-013). Staff export the chain as a PDF with embedded signatures (F-EM-014).
- Deposit creates the first custody record with an Ed25519 signature (F-EM-006). Retrieval updates the custody record with an Ed25519 signature and records officer ID, witness ID, and timestamp (PRD story US-2).
- A custody transfer records the timestamp and the digital signatures of both parties, then creates an immutable audit record (test strategy Section 2.1).
- An unauthorized modification attempt against a custody record fails, and the system sends a tamper alert (test strategy Section 2.1).
- Legal hold prevents release regardless of case status (F-EM-021). Authorized personnel remove a hold, and the system audits the removal (F-EM-022). Active holds appear on the dashboard (F-EM-023).
- Evidence photos sit in WORM storage (F-EM-040). WORM storage prevents modification and deletion of evidence photos (F-EM-041). Tenants configure WORM storage with S3 Object Lock or Azure WORM (F-EM-042).
- Tamper sensors cover vibration, door, and lock state (F-EM-050). A tamper event alerts the evidence custodian immediately (F-EM-051), locks the locker and prevents access (F-EM-052), and records sensor data with a photo (F-EM-053). The module PRD sets the tamper alert bound at 5 seconds (NFR-EM-006).
- Custody records stay immutable and append-only (NFR-EM-003). Evidence data retention follows the CJIS statement in NFR-EM-007, subject to the retention conflict recorded below.

The M12 timeline therefore shows, per event, the officer identity, timestamp, location, photo, and signature verification status (PRD story US-3). The audit view shows the tamper detection status per event. Neither view offers edit or delete actions, because FR-042 forbids modification and F-EM-041 forbids photo deletion.

## Use cases

The v2 use case set derives one use case per BMAD story. Each file in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/` states planning intent only and marks the lifecycle status as backlog.

| Use case | Title | Primary actor | Story |
|---|---|---|---|
| UC-7.1 | Evidence Registration with Metadata | Law Enforcement Officer | 7.1 |
| UC-7.2 | Immutable Chain of Custody Tracking | Law Enforcement Officer | 7.2 |
| UC-7.3 | Role-Based Access Control for Evidence | Security Administrator | 7.3 |
| UC-7.4 | Evidence Export with Chain of Custody Records | Law Enforcement Officer | 7.4 |
| UC-7.5 | Evidence Retention Management (7-Year Policy) | Compliance Officer | 7.5 |
| UC-7.6 | Immutable Audit Trail with Cryptographic Integrity | Compliance Officer | 7.6 |

## Acceptance criteria

The extract in `fr-statements.md` lists the acceptance criteria per FR. The subsections restate each list in full. The chain-of-custody and immutable audit lists also appear in full in the Restated requirements section because frame M12 depends on them.

### FR-037 Evidence registration with metadata

1. The system creates, reads, updates, and deletes evidence records.
2. The system records the case number.
3. The system records the description.
4. The system starts the chain of custody.

### FR-038 Chain of custody tracking

1. The system logs every access immutably.
2. The system records transfers.
3. The system applies digital signatures.
4. The system keeps the record tamper-evident.

### FR-039 Role-based access control

1. The system applies role-based access.
2. The system validates clearance.
3. The system denies access with HTTP 403.
4. The system sends security alerts.

### FR-040 Evidence export with chain of custody

1. The system exports evidence in PDF, CSV, and JSON.
2. The export includes custody records.
3. The export includes digital signatures.
4. The system logs the export.

### FR-041 Evidence retention (7 years)

1. The system applies retention policies.
2. The system archives records automatically.
3. The system runs deletion workflows.
4. The system produces compliance reports.

### FR-042 Immutable audit trail

1. The system logs all events.
2. No user can modify a logged event.
3. Cryptographic integrity protects every record.
4. The audit trail complies with CJIS.

## SSSS evidence

The freeze manifest search found no controller with Evidence or Custody in its name in the four scoped trees (`locker-hub-apis`, `lockerrental`, `api-server-locker-hub`, `locker-rental-apis`). General log controllers and log entities exist in those trees. This file does not map generic logs to the evidence audit trail, because no source confirms the mapping. No SSSS evidence supports any FR in this module, so every row keeps status `Proposed`.

Open question: does any SSSS tree outside the scoped lineages hold evidence handling code, or does the new set build the module fresh from the ideals plan? The module carries legal weight through CJIS compliance and court export, so the owner should answer this question before implementation starts.

## Ideals sources

- Module PRD: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/prd.md` (freeze manifest status Verified, modified 2026-08-29)
- Project plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/project-plan.md`
- Implementation plan: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/implementation-plan.md`
- Test strategy: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/test-strategy.md`
- V2 functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-037.md` to `FR-042.md`
- V2 use cases: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.1.md` to `UC-7.6.md`
- BMAD stories: 7.1 Evidence Registration with Metadata (backlog, `7.1.evidence-registration.story.md`); 7.2 Immutable Chain of Custody Tracking (backlog, `7.2.chain-of-custody.story.md`); 7.3 Role-Based Access Control for Evidence (backlog, `7.3.evidence-access-control.story.md`); 7.4 Evidence Export with Chain of Custody Records (backlog, `7.4.evidence-export.story.md`); 7.5 Evidence Retention Management (7-Year Policy) (backlog, `7.5.retention-management.story.md`); 7.6 Immutable Audit Trail with Cryptographic Integrity (backlog, `7.6.immutable-audit.story.md`), all under `ideals/ReSys.AnyLock/bmad-output/stories/`

## Contradictions and open questions

- Retention duration conflicts. FR-041 and story 7.5 set a 7-year retention policy with deletion workflows. The module PRD non-functional requirement NFR-EM-007 states that evidence data stays retained indefinitely under a CJIS requirement. The test strategy sets a 7-year minimum for archived evidence. Open question: does the system delete evidence after 7 years, retain it indefinitely, or archive it without deletion? The deletion workflow in FR-041 needs an authorized owner under any answer.
- Legal hold has no functional requirement. The module PRD requires legal holds with audited removal (F-EM-020 to F-EM-023) and story US-4. FR-037 to FR-042 never mention legal hold. Open question: does the new set add a legal hold requirement, and which FR owns it?
- The module PRD binds custody events to pass-through dual-door lockers, biometric plus dual-officer retrieval, WORM photo storage, and tamper sensors (F-EM-001 to F-EM-053). FR-038 and FR-042 state immutability, signatures, and cryptographic integrity without naming those mechanisms. Open question: does the new set adopt the PRD mechanisms as requirements, or does it keep the FR level of abstraction?
- Court export timing conflicts. The module PRD requires PDF generation within 60 seconds (F-EM-033, NFR-EM-005). The project plan success criteria allow export within 24 hours for standard requests. Open question: which bound governs acceptance testing?
- Evidence destruction sits outside the module PRD scope (Section 8 assigns it to a separate workflow with additional authorization). FR-041 requires deletion workflows inside this module. Open question: does this module run deletion, or does it only hand records to the separate destruction workflow?
- FR-040 allows PDF, CSV, and JSON export. The module PRD court export requires a digitally signed PDF with embedded photos and signatures (F-EM-030 to F-EM-032). Open question: do CSV and JSON exports carry the same signature and photo obligations as the court PDF?

## Test hooks

Each hook traces one FR to the module test strategy in `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/test-strategy.md`.

| Hook | FR | Test hook from the test strategy |
|---|---|---|
| TH-FR-037 | FR-037 | Unit tests for evidence CRUD (#T700) cover registration; the strategy scope lists evidence registration in Section 1. |
| TH-FR-038 | FR-038 | Section 2.1 tests a custody transfer with both signatures and an immutable record; unit tests cover custody tracking (#T701). |
| TH-FR-039 | FR-039 | Section 2.2 tests authorized access and denies access with HTTP 403 plus a security alert; unit tests cover access validation (#T702). |
| TH-FR-040 | FR-040 | Compliance tests cover chain of custody integrity (#T721); the strategy scope lists evidence export in Section 1. |
| TH-FR-041 | FR-041 | Compliance tests cover retention policy enforcement (#T722) against the 7-year minimum in Section 1. |
| TH-FR-042 | FR-042 | Integration tests cover the audit logger (#T711) and the encryption service (#T710); compliance tests verify CJIS (#T720). |
