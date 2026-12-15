---
id: GLOSS-BA
title: LockSys Business Glossary Extension
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A13-privacy-compliance-specialist
  - A0-documentation-architect
source_baseline:
  repository_commit: "9a8e1828fbfc5ea36f1cbb7d43932b490d731dea"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Business Glossary Extension

Status: Proposed. The Technical Documentation Engineer (A18) owns this extension. The Privacy and Compliance Specialist (A13) and the Documentation Architect (A0) review this extension. This file proves no product implementation.

## Purpose and scope

This file extends the [canonical LockSys glossary](../05-projects/locksys/00-governance/glossary.md) for Phase 02 business analysis. The canonical glossary governs each term the canonical glossary already defines. Writers restate no canonical definition in full in this file. This file records two kinds of entry only:

- **Delta entries.** The canonical glossary defines the term. The entry here records only the Phase 02 delta: classification, count status, or a separation rule.
- **New entries.** The canonical glossary carries no entry for the term. The entry here gives the Phase 02 working definition.

Business rules in the [business rules catalog](business-rules-catalog.md) use the terms in this file. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Terms the canonical glossary already defines, and writers do not restate here, include Tenant, Assignment mode, Credential type, Site, Zone, LockerBank, LockerUnit, Chain of custody, Telemetry, Feature flag, and Work order. Readers take the meaning of each term in that list from the canonical glossary.

## Terms

| Term | Phase 02 delta or definition | Not to confuse with | Source (in words) |
|---|---|---|---|
| Business vertical | Delta on the canonical entry. Phase 02 classifies each candidate vertical as v1, later, research, excluded, or Unknown. Writers treat the 14 or more figure as ambition. Approved vertical scope stays Unknown. | Module; vertical slice; capability | Canonical glossary delta; project context section on business verticals; Phase 02 prompt on the vertical catalog |
| Capability | New. A capability states an outcome the business needs LockSys to perform for a vertical, such as deposit, custody transfer, or settlement. Writers describe a capability without naming a module, a screen, or a slice. One capability can span several modules and surfaces. | Module (a code and ownership boundary); vertical slice (a delivery unit); a single screen or feature flag | Phase 02 prompt activity on capabilities separate from modules and slices |
| Module | Delta on the canonical entry. The canonical catalog of 15 modules, MOD-01 to MOD-15, governs module names. Phase 02 adds no module and renumbers no module. A capability-to-module mapping can run many-to-many. | Business vertical; vertical slice; capability | Canonical glossary, module folder names and project terms |
| Vertical slice | Delta on the canonical entry. Phase 00 records the slice count as Unknown. No slice catalog exists and no VS identifier exists. The 544 or more claim stays Contradictory under contradiction C-10. Writers count 91 stories across 15 epics as a proxy. The proxy is not a slice count. | Business vertical; module; story | Phase 00 handoff and vertical slice discovery; contradiction C-10 |
| Compartment (cell) | New. The smallest lockable unit in a locker bank or locker unit. One compartment holds one deposit at a time and carries a door, a size class, and an occupancy state where hardware reports it. | Locker bank; locker unit; site | Project context section on core physical locker concepts |
| Locker bank (station) | New. A grouped set of compartments that writers present as one deposit point at a site or zone. Sources also use station for a hardware deposit unit. Exact bank and station topology per hardware model stays Unknown until the hardware compatibility record lands. | Compartment; site; kiosk (the interface a person uses at the bank) | Project context section on core physical locker concepts; canonical glossary site hierarchy entry |
| Custody | New, with a delta against the canonical Chain of custody entry. Custody means accountable possession of an item from confirmed deposit or issue to confirmed release or return. Each vertical defines custody start, transfer, and end events. Writers use no universal custody lifecycle. | Chain of custody (the evidence record); assignment (the compartment binding); occupancy (a physical fact) | Business rules catalog, custody separation rules BR-06 to BR-12; project context risk notes on separate workflows |
| Assignment | Delta on the canonical Assignment mode entry. Assignment mode names the selection algorithm. An assignment binds one eligible compartment to one item and one holder for a stated purpose and period. | Reservation (a claim on future eligibility); occupancy; custody | Discovery assignment rules FR-012 to FR-017 |
| Reservation | New. A time-bounded claim on eligibility for a future assignment. A reservation opens no door and transfers no custody. A reservation converts to an assignment at start or lapses at its window end. | Assignment; subscription (a tenant plan; discovery records the subscription naming question open) | Business rules catalog BR-04; discovery assignment and rental rules |
| Credential | Delta on the canonical Credential type entry. Credential type lists presentation methods. A credential is the issued artefact or record a holder presents for access, such as a PIN, a QR code, an RFID card, or a mobile pass. Writers track issuance, activation, use, expiry, and revocation per credential. | User account or session; assignment code (a reference to an assignment, not an access right by itself) | Discovery credential lifecycle; business rules catalog BR-13 to BR-17 |
| Provisioning | New. Creation and registration of system records for a tenant, site, bank, compartments, and devices, with health verification before operational acceptance. | Onboarding (entry of the tenant organisation into service); deployment (hosting of the platform) | Project context workflow chain from tenant onboarding to operational acceptance |
| Onboarding | New. Entry of a tenant organisation into service: the tenant record, administrators and users under tenant policy, and first operational use. Tenant offboarding ends the tenancy, subject to export and retention rules. | Provisioning (system records); single user registration | Project context workflow chain; business rules catalog BR-25 and BR-26 |
| Service blueprint | New. A Phase 02 model of one journey that aligns actor-visible steps, platform backstage steps, and support processes. Each step carries an owner and a record. | User journey alone (actor-visible steps only); screen design; one process catalog row | Phase 02 prompt activity on service blueprints and user journeys |
| User journey | New. The end-to-end path one actor takes across surfaces to reach one outcome, with normal, alternate, and exception paths. | Service blueprint (includes backstage steps); one process step | Phase 02 prompt activity on user journeys; discovery end-to-end journeys |
| Touchpoint | New. A moment where an actor meets the system: a kiosk prompt, a credential presentation, a notification, or a door-state message. | Channel (a surface family such as office web or kiosk); handoff | Service blueprint usage in Phase 02 |
| Handoff | New. Transfer of work between actors or surfaces. A handoff completes only when the receiver holds a durable platform record, not a screen-local copy. | Notification (a message can arrive with no transfer of work) | Discovery business capabilities section on surface handoffs |

## Maintenance rule

Writers add a term to this file only when Phase 02 business analysis needs the term and the canonical glossary carries no governing definition. Writers record a delta entry when the canonical definition stands and Phase 02 adds a classification, a count status, or a separation from a neighbouring term. Writers send a canonical wording change to the canonical glossary owner. Writers renumber no term, module, or identifier in this file.

Checker note for parallel writers: Phase 02 writers produce sibling documents in the same run. This file links only the canonical glossary, the business rules catalog in the same folder, and the source freeze manifest. Writers add no sibling Phase 02 link until the phase gate confirms the sibling path.

## Traceability and status note

Writers trace delta entries for Business vertical, Module, and Vertical slice to the [canonical LockSys glossary](../05-projects/locksys/00-governance/glossary.md). Writers trace the vertical slice count note to Phase 00: the [Phase 00 handoff](../../_handoffs/PHASE-00-handoff.md) records the count as Unknown, and the [vertical slice inventory](../_discovery/vertical-slice-inventory.md) records the 544 or more claim as Contradictory under C-10. Writers trace Compartment, Locker bank, and Custody to the project context physical concepts section. Writers trace Assignment, Reservation, and Credential to the [end-to-end system design discovery](../05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md) domain rules. Writers trace Provisioning and Onboarding to the project context workflow chain. Writers trace Service blueprint, User journey, Touchpoint, and Handoff to the Phase 02 prompt activities and the discovery surface handoff rule.

Writers mark every entry Proposed. Writers mark the vertical slice count Unknown, the 544 or more claim Contradictory, and approved vertical scope Unknown. Writers mark bank and station topology per hardware model Unknown. Test evidence for this file: none. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer | Initial Phase 02 extension with delta entries for vertical, module, and slice, and new entries for capability, compartment, bank, custody, assignment, reservation, credential, provisioning, onboarding, and blueprint terms | Pending A13 and A0 review |
