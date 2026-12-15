---
id: ARCH-DESC
title: LockSys Architecture Description
status: draft
owner: A5-enterprise-system-architect
reviewers:
  - A6-domain-module-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Architecture Description (ARCH-DESC)

Owner: A5-enterprise-system-architect. Reviewers: A6-domain-module-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

This document frames the LockSys architecture description under ISO/IEC/IEEE 42010:2022. Writers record architecture stakeholders, concerns, viewpoints, notation, scope, a view index, consistency rules, and the evidence policy here. Sibling Phase 06 documents own each view. This document owns zero view content and restates zero sibling table.

Checker note for parallel writers: Phase 06 writers produce sibling documents in the same run. Writers link sibling Phase 06 files in the view index in Section 6. Link checks on sibling files stay transient during the parallel run and settle at the Phase 06 gate.

## 1. Purpose

Readers use this frame to judge whether a sibling view answers a named stakeholder concern and whether readers can trace each assertion to evidence. A5 writes this frame for Phase 06. A6 reviews module viewpoints. A0 reviews documentation consistency.

The frame governs seven views: context, container, component, deployment, module rules, integration and trust boundaries, and quality attribute scenarios. Writers label every assertion Current, Target, or Proposed under Section 3. Writers change no requirement, decision, or module boundary from this frame.

## 2. Stakeholders and concerns

Writers derive stakeholder groups from the Phase 01 [stakeholder register](../01-product/stakeholder-register.md) rows STK-01 to STK-56 and the runtime anchors ACT-01 to ACT-12 in the [persona and role catalog](../01-product/persona-role-catalog.md). Writers group the 56 rows into eight architecture stakeholder groups. Writers record person names as Unknown for each group.

| Group | Register rows and ACT anchors | Principal architecture concerns | Views that address the concern |
|---|---|---|---|
| Sponsor and steering | STK-01, STK-02 | Funding commitments precede channel and deployment decisions DEC-P00-01 and DEC-P00-03 | Context, deployment, quality |
| Product ownership | STK-03 to STK-10 | Scope drift across channel claims and module counts; roadmap dates assume later evidence | Context, component, quality |
| Enterprise and system architecture | STK-11, STK-12 | Tenant variants diverge; deployment contradiction C-06 and runtime support date C-13 block a build target | Container, deployment, module rules |
| Security, privacy, and compliance | STK-20 to STK-24, with STK-15 | Offline credential use; device command abuse; biometric and location data persist past need; audit claims outrun evidence | Integration and trust boundaries, quality |
| Domain and operations consultants | STK-13, STK-14, STK-17 to STK-19 | Carrier cut-off variance; site power and network capacity; custody chain gaps fail audit review | Component, integration and trust boundaries |
| Hardware vendors and integrators | STK-16, STK-25, STK-35, with ACT-10 | Teams accept vendor claims with zero model and version evidence; sent commands read as open doors | Context, integration and trust boundaries |
| Delivery engineering and operations | STK-30 to STK-40 | Cross-tenant leaks through jobs, cache, and exports; runtime support end leaves a runtime unpatched; recovery paths lack drills | Container, deployment, module rules, quality |
| Runtime users and external parties | STK-47 to STK-56, with ACT-01 to ACT-12 and ASTAKE-INT-01 | Door state at site disagrees with platform state; provider outage blocks pickup, payment, or notice delivery; PIN or QR loss triggers lockout | Context, container, quality |

Writers mark each group assignment Proposed. Writers claim stakeholder agreement for zero groups. Coverage note: STK-26 to STK-29 and STK-41 to STK-46 sit in no group above at issue; group assignment for those rows stays UNKNOWN pending A5 review.

## 3. Notation and evidence labels

Writers label each assertion with one label from Table 1. A table row carries a Status cell with the label. A prose paragraph closes with a status sentence. Writers assign Unknown or Contradictory from the evidence vocabulary where a label from Table 1 leaves a fact open. Writers never collapse Unknown into Proposed.

Table 1. Evidence labels for architecture assertions.

| Label | Meaning | Admission rule |
|---|---|---|
| Current | An observer can verify the assertion in the tracked repository at the recorded commit, or in dated prior-code evidence restated in the baseline description [sad.md](../05-projects/locksys/03-architecture/sad.md) Section 11 | Writers cite a tracked document path or a lineage snapshot date per assertion |
| Target | An approver holds an approved direction with a name and a date in the canonical decision log | Writers state the approval record or state zero approved Target assertions |
| Proposed | Design intent for a future build | Writers state the proposing document and carry zero approval claim |

Writers record zero Target assertions in the Phase 06 set. The canonical decision log holds DEC-P00-01 for channel scope and DEC-P00-03 for deployment mode and runtime lifecycle as open requests. Contradiction C-06 preserves cloud deployment against self-hosted deployment. Contradiction C-13 records the .NET 8 support end date of 2026-11-10 against the documented .NET 8 baseline. No approver and no approval date stand in the decision record for a runtime version, a hosting platform, or a channel set. Status: Proposed.

Writers use C4 notation in view documents: L1 context, L2 container, L3 component. Writers use tables as the primary notation. Writers render Mermaid source in an unrendered block where a view carries a diagram, per the Phase 03 domain model precedent at Section 4.1 of [domain-model.md](../03-domain/domain-model.md). The [tooling and agent readiness](../_discovery/tooling-and-agent-readiness.md) record states the `mmdc` renderer absent on 2026-12-15. A live probe in this task returned zero path for `mmdc`. Status: Current for the tooling fact, Proposed for the diagram content.

## 4. Scope and boundaries

This architecture description covers the LockSys system under design and each external system, actor, and device class at the system boundary. Writers draw the boundary at the LockSys platform API, event, and device integration seams described in sibling views. Writers place payment, notice delivery, identity federation, and locker hardware on the external side of the boundary. Status: Proposed.

Scope in:

- Runtime actors ACT-01 to ACT-12, the grouped Support/Operations duty roster, and ASTAKE-INT-01 as external actors.
- Surfaces SURF-01 to SURF-06 from [product-surface-and-channel-scope.md](../01-product/product-surface-and-channel-scope.md), each with the channel status Section 5 states.
- Modules MOD-01 to MOD-15 with the dependency rulings in [module-boundaries-and-dependencies.md](../03-domain/module-boundaries-and-dependencies.md).
- External providers and device classes named in the context view, each with contract state Unknown where contract evidence holds zero records.

Scope out:

- Screen layout, visual tokens, and prototype behaviour. Phase 05 owns surface design records.
- Field-level data schemas and API payload contracts. Requirements and data architecture phases own those records.
- Deployment runbooks, recovery procedures, and pipeline configuration. Operations records own those artefacts at build time.
- Product code, infrastructure code, and test execution. The tracked repository holds zero product implementation. Status: Current.

Boundary rules:

1. Writers treat each runtime actor as external to the system under design. A delivery role confers zero runtime authorization. A platform grant confers zero delivery approval rights, per the [decision rights and RACI](../00-governance/decision-rights-and-raci.md) separation rule. Status: Proposed.
2. Writers treat a device command as platform intent and a device observation as the completion proof for a door step. Writers record per-model device capability as Unknown. Status: Proposed.
3. Writers treat each cross-tenant read or write as a validation failure with a security audit event, per business rule BR-25 in the domain record set. Status: Proposed.
4. Writers keep deployment mode neutral in each view. Writers state hosting facts as conditional on DEC-P00-03. Status: Proposed.

## 5. Channel and deployment posture

DEC-P00-01 holds the v1 channel decision open. The Phase 02 channel analysis recommends option (a), responsive web and PWA surfaces, and records zero decision. Writers carry SURF-01 to SURF-06 as Proposed surfaces. Writers label native operator and native recipient applications as Proposed later-release candidates. Contradiction C-07 stays open. Status: Proposed.

DEC-P00-03 holds deployment mode and runtime lifecycle open. Contradiction C-06 preserves a cloud Kubernetes position against a self-hosted Docker position. Contradiction C-13 records the .NET 8 support end date. Writers state zero hosting platform, zero runtime version, and zero availability zone as Target. Status: Proposed.

The Phase 05 handoff records the design package targeted at the option (a) recommendation and labels native forms Proposed. Writers cite the handoff as design-direction evidence at Proposed weight. Status: Proposed.

## 6. View index

Table 2 indexes each Phase 06 view document against the governing viewpoint and the stakeholder concerns the view answers. Writers link each sibling document. Writers mark each view Proposed at issue.

Table 2. Phase 06 view index.

| Viewpoint | Document | Level | Primary stakeholder concerns answered | Status |
|---|---|---|---|---|
| Context | [system-context.md](system-context.md) (ARCH-CTX) | C4 L1 | Runtime actors, external systems, and trust boundary placement for sponsor, product, security, and hardware groups | Proposed |
| Container | [container-architecture.md](container-architecture.md) | C4 L2 | Deployable units, data stores, brokers, and job hosts for architecture, security, and delivery groups | Proposed |
| Component | [component-architecture.md](component-architecture.md) | C4 L3 | Module responsibilities, interfaces, and data ownership for product, domain, and delivery groups | Proposed |
| Deployment | [deployment-architecture.md](deployment-architecture.md) | Deployment topology | Hosting mode neutrality, network zones, failure domains, and recovery targets for sponsor and operations groups | Proposed |
| Module rules | [module-and-dependency-rules.md](module-and-dependency-rules.md) | Dependency rules | MOD-01 to MOD-15 edges, Rulings A to E, and forbidden reaches for architecture and domain groups | Proposed |
| Integration and trust boundaries | [integration-and-trust-boundaries.md](integration-and-trust-boundaries.md) | Integration | Provider contracts, device protocol seams, identity federation, and boundary controls for security, hardware, and runtime groups | Proposed |
| Quality attribute scenarios | [quality-attribute-scenarios.md](quality-attribute-scenarios.md) | Quality scenarios | Measurable scenarios for performance, security, scalability, reliability, usability, maintainability, and compliance groups | Proposed |
| Decisions | [architecture-decisions/](architecture-decisions/) (ADR records) | Decision records | Options, consequences, and approval state for runtime, hosting, tenancy, messaging, identity, and extraction criteria | Proposed |

Writers trace viewpoint definitions to ISO/IEC/IEEE 42010:2022. Writers trace stakeholder groups to Section 2. Status: Proposed.

## 7. Consistency rules

Writers apply eight consistency rules across the view set. A review that finds a breach files a finding against the breaching document. A5 rules on conflicts between views at Phase 06 consolidation.

1. **One label per assertion.** A row or a paragraph carries Current, Target, or Proposed. Writers assign zero row two labels. Status: Proposed.
2. **One location per fact.** A view owns each fact class. The context view owns actors and external systems. The module rules view owns edges. The quality view owns scenario targets. A sibling view links the owning view and restates zero target value. Status: Proposed.
3. **One name per concept.** Writers use domain terms from the Phase 03 domain set for compartment, bank, facility, and custody concepts. Writers map source labels in a terminology note where a source label differs. Status: Proposed.
4. **Zero silent promotion.** Writers promote an assertion from Proposed to Target at a canonical decision log entry with a named maker and a date. Writers promote an assertion to Current at tracked evidence with a commit or a dated snapshot. Status: Proposed.
5. **Contradiction preservation.** Writers preserve both source positions for C-06, C-07, and C-13 in each affected view. Writers close a contradiction at a decision record and record zero wins by preference. Status: Proposed.
6. **Module identity lock.** Writers use MOD-01 to MOD-15 identities from the [module inventory](../_discovery/module-inventory.md) and CAP-01 to CAP-18 traces from the [business capability catalog](../01-product/business-capabilities.md). Writers mint zero rival module ID. Status: Proposed.
7. **Provider restraint.** Writers name payment, notice, push, identity, and hardware providers with contract state Unknown absent contract, configuration, or test evidence. Writers upgrade zero provider edge status on a name alone. Status: Proposed.
8. **Deployment neutrality.** Writers condition each hosting statement on DEC-P00-03. Writers state zero zone, region, or cluster name as Target. Status: Proposed.

## 8. Evidence policy

Writers ground each architectural assertion in one of four evidence classes. Writers state the class in the row or paragraph that carries the assertion.

| Evidence class | Form | Weight rule |
|---|---|---|
| Tracked repository state | A document, manifest, or tool record at the recorded commit | Supports Current for documentation facts. Supports zero claim for product behaviour |
| Dated prior-code evidence | Route and entity evidence restated in [sad.md](../05-projects/locksys/03-architecture/sad.md) Section 11 at hub lineage 2025-06-15 and rental lineage 2024-06-29 | Supports Current for route existence at the snapshot date. Module behaviour behind routes stays Unknown pending service inspection per module |
| Approved decision record | A canonical decision log entry with maker name and date | Supports Target. Zero entries exist for channel scope, deployment mode, or runtime version at this writing |
| Design intent record | A Phase 01 to Phase 05 document, a domain ruling, or a sibling Phase 06 view | Supports Proposed |

Writers record three standing limits:

- The tracked repository holds zero product implementation evidence. Documentation proves documentation. Status: Current.
- Prior-code evidence covers controller and route existence. Writers claim zero equivalence between prior auth filters and the proposed JWT and role design. The baseline description marks the equivalence Contradictory and the token format Unknown. Status: Current for the route record, Contradictory for the equivalence claim.
- Each hardware-dependent assertion holds per-model status Unknown. Writers require a device profile record per manufacturer model and firmware version before a view asserts door reporting, occupancy sensing, tamper sensing, charging reporting, or actuator behaviour. Status: Proposed.

Writers place full source lineage and file lists in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources in words in view bodies and use zero archive path strings in bodies. Status: Proposed.

## 9. Architecture drivers

Writers trace each driver to a requirement, a decision request, or a contradiction. Table 3 states the driver set for the view documents.

Table 3. Architecture drivers.

| Driver | Source | Status |
|---|---|---|
| Tenant isolation across stores, caches, jobs, brokers, exports, and backups | STK-30 concern; business rule BR-25; DEC-RACI-02 consult set | Proposed |
| Door steps complete on device observation, with zero completion claim on command issue | STK-35 concern; business rules BR-19 and BR-20 | Proposed |
| Credential validation latency and lockout behaviour under delivery time pressure | STK-50 concern; business rules BR-13 to BR-16 | Proposed |
| Deployment mode and runtime lifecycle await DEC-P00-03 under contradictions C-06 and C-13 | Phase 00 decision requests; [decision rights and RACI](../00-governance/decision-rights-and-raci.md) DEC-RACI-02 and DEC-RACI-03 | Proposed |
| Channel set await DEC-P00-01 under contradiction C-07 | [product-surface-and-channel-scope.md](../01-product/product-surface-and-channel-scope.md) Section 5 recommendation | Proposed |
| Provider outage containment at payment, notice, and device seams | STK-56 concern; dependency open points in [module-boundaries-and-dependencies.md](../03-domain/module-boundaries-and-dependencies.md) Section 4 | Proposed |
| Custody chain integrity for evidence and asset verticals | STK-19 and STK-18 concerns; business rules BR-10 to BR-12 | Proposed |

Writers mark each driver Proposed. Writers record zero driver as Target.

## 10. Open decisions carried into views

| Decision | Owner role | Blocks | Status |
|---|---|---|---|
| DEC-P00-01, v1 channel set | Product Owner, with Executive Sponsor oversight | Client boundary lock in container and component views | Proposed; decision pending |
| DEC-P00-03 deployment mode, part of C-06 | Executive Sponsor | Hosting statements in deployment and container views | Proposed; decision pending |
| DEC-P00-03 runtime lifecycle, part of C-13 | System Architect, with A5 as Responsible | Stack statements in container and component views | Proposed; decision pending |
| Rulings A to E on module edges | A6-domain-module-architect proposes; A9, A5, and A0 review | Edge statements in module rules and component views | Proposed; approval record none |

Writers trace decision ownership to [decision rights and RACI](../00-governance/decision-rights-and-raci.md) rows DEC-RACI-01 to DEC-RACI-03. Status: Proposed.

## Traceability and status note

Writers trace stakeholder groups to the [stakeholder register](../01-product/stakeholder-register.md) STK-01 to STK-56, runtime actors to the [persona and role catalog](../01-product/persona-role-catalog.md) ACT-01 to ACT-12 and ASTAKE-INT-01, surfaces to SURF-01 to SURF-06 in [product-surface-and-channel-scope.md](../01-product/product-surface-and-channel-scope.md), module identities to the [module inventory](../_discovery/module-inventory.md), edges and Rulings A to E to [module-boundaries-and-dependencies.md](../03-domain/module-boundaries-and-dependencies.md), baseline views and prior-code evidence to [sad.md](../05-projects/locksys/03-architecture/sad.md), decision ownership to [decision rights and RACI](../00-governance/decision-rights-and-raci.md), and diagram tooling state to [tooling and agent readiness](../_discovery/tooling-and-agent-readiness.md). Writers trace full source paths to the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers mark this frame Proposed. Approval record: none. Approver: Unknown. Target assertions in this set: zero.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A5-enterprise-system-architect | Initial Phase 06 architecture description frame ARCH-DESC | Pending A6 and A0 review |
