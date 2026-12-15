---
id: ADR-017
title: Web and PWA Channels for Version 1
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A5-enterprise-system-architect
  - A3-product-business-analyst
  - A10-iot-hardware-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# ADR-017: Web and PWA Channels for Version 1

## 1. Context

Writers record six surfaces in [product-surface-and-channel-scope.md](../../01-product/product-surface-and-channel-scope.md): SURF-01 office web, SURF-02 operator field tasks, SURF-03 recipient experience, SURF-04 kiosk device UI, SURF-05 command-line interface, and SURF-06 platform APIs and events. Issue DEC-P00-01 asks the sponsor for the version 1 channel set. The charter position holds native applications as a version 1 non-goal. A current request asks for an application beside the office web portal. Contradiction C-07 records the tension.

The channel scope document analyses five options, labelled (a) to (e) in that document. Option (a) delivers every human surface as responsive web or PWA. Options (b) to (d) add one or two native applications. Option (e) counts a vendor kiosk UI as the application. Writers use the tasking label M3 for option (a) in this record and keep the (a) label for traceability to the channel scope document.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Channel count: each native surface adds a codebase, a device test matrix, and store release duties.
- Offline tolerance: SURF-02 needs cached assignment reads and queued confirmations with reconciliation on reconnect. Door commands stay online pending a security rule.
- Accessibility duties: one web codebase carries WCAG 2.2 duties across SURF-01, SURF-02, and SURF-03.
- Constitution fit: the charter holds native applications as a version 1 non-goal and excludes white-label mobile applications.
- Kiosk control: platform control of the recipient screen supports the hardware-agnostic strategy.

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A (M3): responsive web and PWA only for version 1 | One web codebase serves SURF-01, SURF-02, and SURF-03. Browser-managed updates reach every user at once. The charter non-goal holds. PWA caching gives SURF-02 an offline tolerance path | PWA background work and hardware access limits vary by browser. Writers record no native push channel for version 1. Field tasks on weak networks depend on the Proposed queued-confirmation rule |
| B: web plus native operator application | Field devices gain stronger background behaviour and on-device storage for SURF-02 | A second codebase enters version 1 scope. Writers record store duties and a device test matrix as added cost. C-07 stays Contradictory until the sponsor supersedes the non-goal |
| C: web plus native recipient application | Account recipients gain a native SURF-03 surface with on-device credential holding | Recipients with no account still need the kiosk path at full strength. Offline presentation validity reads Unknown. C-07 stays Contradictory until the sponsor records the set |
| D: web plus native operator and recipient applications | Field and recipient surfaces gain the strongest device-side storage | Three client codebases enter version 1. UX and accessibility testing repeat per codebase. Effort ranks highest among the options |
| E: vendor kiosk UI as the application | Walk-up screen build effort drops for SURF-04 | A vendor screen sits between LockSys and the recipient. Vendor release cadence and conformance evidence read Unknown per model. Office surfaces still need a separate console |

## 4. Decision

PROPOSED recommendation: writers adopt option A (M3), responsive web and PWA only, for version 1. Writers deliver SURF-02 and SURF-03 as responsive web and PWA experiences. Writers defer native operator and recipient applications to a later release decision. Writers keep door commands online and keep offline credential acceptance fail-closed pending the security ruling in INV-21 of [business-invariants.md](../../03-domain/business-invariants.md).

Writers record this decision as Proposed. Approver: Sponsor / Product Owner role under DEC-P00-01. Approval evidence: Unknown. Approval date: Unknown. This record approves no channel build and no store submission.

## 5. Consequences

### Positive consequences

- Writers carry one web codebase and one browser test matrix into later client phases.
- The charter non-goal holds without a scope-change record.
- SURF-02 offline tolerance gets a stated Proposed rule with reconciliation on reconnect.

### Negative consequences

- Browser limits on background work constrain SURF-02 confirmations on some devices.
- Writers hold no native push channel in version 1, so notification design stays within web and vendor channels.
- A sponsor ruling for a native surface forces rework in client architecture and accessibility duties.

### Follow-ups

- The sponsor records the DEC-P00-01 ruling with maker and date in the canonical decision log, or writers keep C-07 Contradictory.
- A8-frontend-accessibility-architect records PWA cache and queued-confirmation rules per surface with expiry and discard rules.
- A12-security-architect records the offline credential ruling that gates door commands; until that ruling lands, writers hold the fail-closed default.

## 6. Supersedes and relates

- Supersedes-by-proposal: none. No baseline ADR record decides the channel set.
- Relates: contradiction C-07 (mobile application scope). Contradiction C-07 stays open until the sponsor records the channel set.
- Relates: baseline ADR-013 (Docker/Kubernetes Deployment, Proposed source: Accepted) for hosting of web surfaces, and baseline ADR-007 (SignalR for Real-Time WebSocket, Proposed source: Accepted) for dashboard updates. Baseline ADR-001 to ADR-015 keep the titles and statuses in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
