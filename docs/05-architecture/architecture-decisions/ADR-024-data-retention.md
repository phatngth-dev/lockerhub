---
id: ADR-024
title: Data Retention and Legal Hold Gate
status: draft
owner: A9-data-multitenancy-architect
reviewers:
  - A5-enterprise-system-architect
  - A13-privacy-compliance-specialist
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# ADR-024: Data Retention and Legal Hold Gate

## 1. Context

Invariants INV-31, INV-32, INV-33, and INV-34 in [business-invariants.md](../../03-domain/business-invariants.md) govern disposal. A disposal job checks the hold register at execution time. A record under legal hold receives no deletion or disposal, even past retention expiry. A disposal run with no schedule entry for its data class blocks deletion for that class. Retention periods per vertical and per data class (parcel, rental, key, IT asset, evidence, credential, audit, billing, telemetry) read Unknown until the Privacy and Compliance Specialist (A13) records the schedule. Legal hold ownership and placement authority read Unknown pending the recorded compliance decision.

No baseline ADR record sets retention periods. Baseline ADR-009 in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md) states AES-256 Encryption at Rest at Proposed (source: Accepted), with key management, rotation, and PII scope as open questions. Writers need a retention architecture rule that holds disposal shut until schedule values and hold ownership land, without inventing a single period for every class.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Legal hold gate: INV-31 blocks disposal of held custody, credential, audit, and evidence records at execution time, ahead of retention expiry checks.
- Schedule gate: INV-32 blocks deletion for a data class with no schedule entry. Writers set no period value in this record.
- Append-only audit: INV-34 keeps custody events append-only with compensating corrections, so retention rules must state how audit classes age without permitting update or delete privilege.
- Evidence availability: INV-33 keeps the evidence custody chain exportable until the schedule authorises disposal.
- Tenant offboarding: BR-26 flow in the invariants catalogue runs export, hold check, and per-class disposal record before tenant deletion.

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A. Per-class retention schedule with a legal hold gate checked at execution time; periods Unknown until A13 records values | Disposal follows INV-31 and INV-32 as written. Each data class carries an owner role and a stated period once recorded. Writers block deletion by default for unset classes | Writers carry schedule and hold-register artefacts as standing compliance work. Telemetry volume grows until periods land. Tenant offboarding waits on schedule values per class |
| B. One uniform retention period for every data class | One value simplifies job design and reporting. Writers can state a single number in operations runbooks | Evidence, credential, audit, and telemetry classes carry distinct duties in INV-31 to INV-34. One value risks early disposal of held or audit-grade records and late disposal of telemetry. Writers hold no source for a uniform value |
| C. Retain everything indefinitely with no disposal path | Writers never delete a held record in error. Evidence chains stay exportable without schedule work | Storage growth runs unbounded. Tenant offboarding deletion under BR-26 gets no path. Personal-data duties per jurisdiction stay unaddressed. INV-32 schedule gate receives no implementation |

## 4. Decision

PROPOSED recommendation: writers adopt option A. Writers keep a retention schedule record per data class and per vertical, with period values Unknown until A13 records each value with maker and date. Writers gate every disposal job on two checks at execution time: the hold register check from INV-31, then the schedule check from INV-32. Writers block deletion for any class with no schedule entry. Writers keep custody and audit events append-only per INV-34, with disposal only through the gated job path.

Writers record this decision as Proposed. Approver: Privacy and Compliance Specialist role (A13-privacy-compliance-specialist), with System Architect role (A5-enterprise-system-architect) concurrence. Approval evidence: Unknown. Approval date: Unknown. This record sets zero period values and approves no deletion run.

## 5. Consequences

### Positive consequences

- Writers match the INV-31 and INV-32 gates as written, with fail-closed disposal for unset classes.
- Evidence export under INV-33 stays available until a recorded schedule authorises disposal.
- Per-class owners give later data phases a stated artefact to fill.

### Negative consequences

- Storage volume for telemetry and audit classes grows until A13 records periods.
- Tenant offboarding timelines depend on schedule values that read Unknown at baseline.
- Hold ownership and placement authority stay Unknown, so hold placement workflow design waits on the compliance ruling.

### Follow-ups

- A13-privacy-compliance-specialist records period values per data class and vertical, hold ownership, and placement authority, each with maker and date.
- A9-data-multitenancy-architect records the disposal job gate design: hold check, schedule check, per-class disposal record, and export-first offboarding flow.
- A12-security-architect records append-only privilege rules per role for custody and audit stores, per INV-34.

## 6. Supersedes and relates

- Supersedes-by-proposal: none. No baseline ADR record sets retention periods.
- Relates: baseline ADR-009 (AES-256 Encryption at Rest, Proposed source: Accepted) for stored-record protection during retention, baseline ADR-002 (PostgreSQL Row-Level Security for Multi-Tenancy) for tenant-scoped backup sets in INV-04 scope, and ADR-021 in this set for backup tenancy rules.
- Relates: invariants INV-31, INV-32, INV-33, INV-34 in [business-invariants.md](../../03-domain/business-invariants.md). Baseline titles and statuses stand in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
