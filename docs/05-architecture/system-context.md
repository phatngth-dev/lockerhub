---
id: ARCH-CTX
title: LockSys System Context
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

# LockSys System Context (ARCH-CTX)

Owner: A5-enterprise-system-architect. Reviewers: A6-domain-module-architect and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

This document draws the C4 Level 1 context view for LockSys. Writers place the system under design at the centre, name each human actor and external system at the boundary, and summarise each trust boundary. Writers state hosting facts with deployment mode neutral under contradiction C-06 and decision DEC-P00-03. Readers open [architecture-description.md](architecture-description.md) for the frame, the evidence labels, and the view index.

Checker note for parallel writers: Phase 06 writers produce sibling documents in the same run. Writers link no sibling Phase 06 file from this document apart from the frame document written in this task, until the Phase 06 gate confirms each sibling path. Link checks on sibling files stay transient during the parallel run.

## 1. Purpose and scope

A context view answers three questions for reviewers. Writers answer the actors question with Table 1. Writers answer the external systems question with Table 2. Writers answer the boundary question with Section 4. Container detail, component detail, and deployment topology live in sibling views under the [view index](architecture-description.md) Section 6.

Writers mark each actor role, surface, and external system Proposed. Writers mark each provider contract Unknown. Writers claim zero product implementation. The tracked repository holds docs and zero application code. Status: Current for the repository fact, Proposed for the context content.

## 2. System under design

LockSys provides multi-tenant locker operations across parcel, rental, key, IT asset, and evidence verticals. The system records tenant and facility hierarchy, compartment assignment, credential validation, door commands, device observations, custody chains, billing facts, work orders, and notice dispatch. Writers trace vertical scope to the [vertical catalog](../01-product/vertical-catalog.md) and capability scope to the [business capability catalog](../01-product/business-capabilities.md). Module ownership for each capability lives in [module-boundaries-and-dependencies.md](../03-domain/module-boundaries-and-dependencies.md). Status: Proposed.

Writers draw the system boundary at the platform API and event seams, the device integration seam, and each provider connector seam. Writers place actors, providers, identity providers, and locker hardware outside the boundary. Writers place surfaces SURF-01 to SURF-06 at the boundary as actor-facing channels. Writers trace surface definitions to [product-surface-and-channel-scope.md](../01-product/product-surface-and-channel-scope.md) Section 3. Status: Proposed.

## 3. Human actors

Writers reuse ACT identifiers from the [persona and role catalog](../01-product/persona-role-catalog.md). Writers add zero new ACT identifier. Table 1 states each actor, the surfaces the actor uses, and the context interaction with LockSys. Writers mark each row Proposed.

Table 1. Human and organisational actors at the context boundary.

| ACT ref | Actor | Surfaces | Interaction with LockSys |
|---|---|---|---|
| ACT-01 | Platform Admin | SURF-01 office web, SURF-05 CLI, SURF-06 APIs | Creates tenants; sets feature flags and service levels; suspends, exports, and deletes tenants |
| ACT-02 | Tenant Admin | SURF-01 office web | Manages organisation settings, users, billing, and branding inside one tenant |
| ACT-03 | Site Manager | SURF-01 office web, SURF-02 field tasks, SURF-04 kiosk oversight | Monitors facility operations; handles exceptions; reviews occupancy and device dashboards |
| ACT-04 | End User (Customer) | SURF-03 recipient experience, SURF-04 kiosk | Rents lockers; presents QR or PIN credentials; collects parcels and rental items |
| ACT-05 | Courier | SURF-02 field tasks, SURF-04 kiosk | Deposits parcels; scans assignment codes; confirms deposits and returns |
| ACT-06 | IT Admin | SURF-01 office web, SURF-02 field tasks, SURF-05 CLI | Manages asset checkout, check-in, charging lockers, maintenance schedules, and MDM exchange |
| ACT-07 | Law Enforcement Officer | SURF-01 office web, SURF-04 kiosk | Registers evidence items; records custody transfers; exports evidence with the custody chain |
| ACT-08 | Maintenance Technician | SURF-02 field tasks, SURF-04 kiosk for on-site device work | Acts on work orders; runs preventive maintenance; verifies repairs with test readings |
| ACT-09 | Finance Manager | SURF-01 office web | Reviews invoices; manages subscriptions and payment methods; views revenue reports |
| ACT-10 | Hardware Integrator | SURF-05 CLI, SURF-06 APIs, device layer | Configures controllers, readers, and biometric devices; proves telemetry flow per model |
| ACT-11 | Security Auditor | SURF-01 office web, SURF-06 APIs | Reviews compliance logs, access trails, and audit reports; exports audit evidence |
| ACT-12 | Support Agent | SURF-01 office web, SURF-06 APIs | Handles customer issues; tracks resolutions; escalates to Site Manager or Technician |
| Grouped | Support/Operations duty roster | SURF-01 office web, SURF-05 CLI | Operates facilities, devices, and customer support across ACT-03, ACT-06, ACT-08, and ACT-12. Writers assign zero new ID to the grouped entry |
| ASTAKE-INT-01 | API integrator (organisation system actor) | SURF-06 APIs | Registers applications; holds API keys; sends and receives signed webhooks inside rate limits. Writers grant zero human user interface to this actor |

Writers record three actor notes. First, writers keep the grouped Support/Operations entry with zero new ID. Second, writers treat ASTAKE-INT-01 as an Assumption per the persona catalog and grant the integrator zero office, mobile, kiosk, or CLI session. Third, writers leave the on-site surface choice for ACT-08 open pending a surface ruling. Status: Proposed.

Channel status for actor surfaces: writers recommend responsive web and PWA delivery for field and recipient tasks under option (a) at Proposed status. Writers hold DEC-P00-01 open for native operator and native recipient applications. Contradiction C-07 stays open. Status: Proposed.

## 4. External systems

Writers name each external system with contract state. Writers hold contract evidence at Unknown for each row absent a contract, configuration, or test record. Writers state zero service level, endpoint, version, or pricing figure for a provider. Table 2 states the boundary set.

Table 2. External systems at the context boundary.

| External system | Boundary interaction | Contract state |
|---|---|---|
| Payment provider, named Stripe in source records | Checkout, charge confirmation, refund and webhook facts for MOD-10 Billing | Unknown. Writers name the provider and claim zero contract evidence |
| Email provider, named SendGrid in source records | Notice delivery facts for MOD-12 Notifications | Unknown. Writers name the provider and claim zero contract evidence |
| SMS provider, named Twilio in source records | Notice delivery facts for MOD-12 Notifications | Unknown. Writers name the provider and claim zero contract evidence |
| Push providers, named FCM and APNs in source records | Device notice delivery facts for MOD-12 Notifications, where a client surface registers a device token | Unknown. Writers claim zero contract or device token evidence |
| Secondary payment provider, named Adyen in source records | Alternate payment processing facts for MOD-10 Billing | Unknown. Writers record the source variant and assign zero primary provider ruling |
| IT service and endpoint management systems, named ServiceNow, Jamf, and Intune in source records | Asset record exchange and MDM sync facts for MOD-14 Integrations | Unknown. Writers claim zero connector evidence |
| Identity providers for federation and sign-on | Federated sign-in assertions for MOD-13 Identity and Users | Unknown. Writers name zero provider and claim zero federation contract evidence |
| Locker hardware vendor systems per manufacturer model | Controller and reader registration, telemetry ingestion, door commands, and door or occupancy observations through MOD-02 Facilities and MOD-04 Access Credentials | Unknown per model and firmware version. Writers claim zero capability evidence for door reporting, occupancy sensing, tamper sensing, charging reporting, or actuator behaviour |
| Hardware component vendors named in source records: MetroClick, Gantner, Zebra, and LocknCharge | Hardware supply for banks, controllers, readers, and charging facilities at a site | Unknown per model. Writers preserve both source spellings LocknCharge and LocknChg; spelling state Unknown |

Writers record provider restraint as a boundary rule. A name in Table 2 creates zero integration commitment, zero procurement decision, and zero data processing agreement. Writers upgrade a row at contract evidence with a named version and a date. Status: Proposed.

Writers note two source facts for reviewers. First, the baseline description in [sad.md](../05-projects/locksys/03-architecture/sad.md) names the provider set across a context view and a container view with differing names for delivery tier components. Writers keep provider names at name-only weight in this context view. Second, the module boundary record lists payment, email, SMS, push, ITSM, and MDM provider contracts as open points. Writers carry each contract Unknown into Phase 06 sibling views. Status: Current for the source record facts, Proposed for the boundary placement.

## 5. Trust boundaries

Writers summarise six trust boundaries. The integration sibling view owns control detail per boundary. Writers link each boundary to the owning module edge set in [module-boundaries-and-dependencies.md](../03-domain/module-boundaries-and-dependencies.md).

Table 3. Trust boundary summary.

| Boundary | Crossing | Control intent in words | Status |
|---|---|---|---|
| TB-1 Actor to platform | Each surface request crosses from an actor session into a tenant-scoped handler | Authentication precedes handler execution. Tenant context resolves from the authenticated identity. A cross-tenant reference fails validation | Proposed |
| TB-2 Tenant to tenant | Caches, jobs, exports, backups, message topics, and logs carry tenant scope | Each record class inherits tenant scope from the source record. Writers assign enforcement mechanism design to the data architecture record and claim zero mechanism evidence here | Proposed |
| TB-3 Platform to device | Door commands cross from the platform to a controller or reader. Observations cross back | A command carries one correlation identity and an expiry. An observation completes a door step. Writers hold per-model capability and clock behaviour Unknown | Proposed |
| TB-4 Platform to provider | Payment, notice, push, ITSM, MDM, and federation calls cross each connector seam | MOD-14 Integrations owns registration and translation at each seam. MOD-10 Billing holds zero tender credential or card data outside provider scope. Writers hold each contract Unknown | Proposed |
| TB-5 Walk-up recipient | A recipient with zero account session presents a notice credential at the kiosk | Credential scope binds one holder, one tenant, one compartment, and one stated limit. Writers hold offline presentation behaviour Unknown under a fail-closed default | Proposed |
| TB-6 Integrator to platform API | ASTAKE-INT-01 traffic crosses the public API seam | API keys, signed webhooks, and rate limits govern the crossing. Writers hold key lifecycle and signing detail for the integration view | Proposed |

Writers record the emergency access path as a seventh crossing for the integration view. A break-glass opening requires a recorded authorizer, a reason, and door state before and after actuation. Writers state the rule from the domain record set and assign procedure ownership to operations records. Status: Proposed.

## 6. Deployment-mode neutrality

Writers state zero hosting fact as Target in this view. Contradiction C-06 preserves a cloud platform position against a self-hosted position. DEC-P00-03 holds deployment mode open with the Executive Sponsor as Accountable role and the System Architect as Responsible role. Writers trace ownership to [decision rights and RACI](../00-governance/decision-rights-and-raci.md) DEC-RACI-02. Status: Proposed.

Writers condition each placement statement on the pending decision. A cloud placement and a self-hosted placement each satisfy the context boundary in Tables 1 to 3. Writers assign network zones, regions, clusters, and failure domains to the deployment sibling view at conditional status. Writers record the .NET 8 support end date of 2026-11-10 under contradiction C-13 and assign the runtime ruling to DEC-RACI-03. Status: Proposed.

## 7. Context diagram

Text form of the context:

```text
Actors (ACT-01..ACT-12, grouped Support/Operations, ASTAKE-INT-01)
  -> SURF-01 office web | SURF-02 field tasks | SURF-03 recipient | SURF-04 kiosk | SURF-05 CLI
  -> LockSys platform (system under design)
       -> payment provider (named Stripe)        [contract Unknown]
       -> email provider (named SendGrid)        [contract Unknown]
       -> SMS provider (named Twilio)            [contract Unknown]
       -> push providers (named FCM, APNs)       [contract Unknown]
       -> identity providers (unnamed)           [contract Unknown]
       -> ITSM / MDM systems (named variants)    [contract Unknown]
       -> locker hardware vendor systems         [capability Unknown per model]
```

Mermaid source follows. The block stays unrendered. The [tooling and agent readiness](../_discovery/tooling-and-agent-readiness.md) record states the `mmdc` renderer absent on 2026-12-15, and a live probe in this task returned zero path for `mmdc`. Table 1, Table 2, and the text block above carry the same context in readable form. Writers follow this pattern from the Phase 03 domain model precedent. Status: Current for the tooling fact, Proposed for the diagram content.

Unrendered Mermaid source:

```mermaid
flowchart LR
    subgraph Actors
        A1["Platform Admin ACT-01"]
        A2["Tenant Admin ACT-02"]
        A3["Site Manager ACT-03"]
        A4["End User ACT-04"]
        A5["Courier ACT-05"]
        A6["IT Admin ACT-06"]
        A7["Law Enforcement Officer ACT-07"]
        A8["Maintenance Technician ACT-08"]
        A9["Finance Manager ACT-09"]
        A10["Hardware Integrator ACT-10"]
        A11["Security Auditor ACT-11"]
        A12["Support Agent ACT-12"]
        AI["API integrator ASTAKE-INT-01"]
    end
    subgraph Surfaces
        S1["SURF-01 Office web"]
        S2["SURF-02 Field tasks"]
        S3["SURF-03 Recipient experience"]
        S4["SURF-04 Kiosk"]
        S5["SURF-05 CLI"]
        S6["SURF-06 APIs and events"]
    end
    LS["LockSys system under design"]
    subgraph External
        P1["Payment provider named Stripe - contract Unknown"]
        P2["Email provider named SendGrid - contract Unknown"]
        P3["SMS provider named Twilio - contract Unknown"]
        P4["Push providers named FCM APNs - contract Unknown"]
        P5["Identity providers - contract Unknown"]
        P6["ITSM MDM systems - contract Unknown"]
        HW["Locker hardware vendor systems - capability Unknown per model"]
    end
    A1 --> S1
    A2 --> S1
    A3 --> S1
    A4 --> S3
    A4 --> S4
    A5 --> S2
    A5 --> S4
    A6 --> S1
    A7 --> S1
    A8 --> S2
    A9 --> S1
    A10 --> S5
    A11 --> S1
    A12 --> S1
    AI --> S6
    S1 --> LS
    S2 --> LS
    S3 --> LS
    S4 --> LS
    S5 --> LS
    S6 --> LS
    LS --> P1
    LS --> P2
    LS --> P3
    LS --> P4
    LS --> P5
    LS --> P6
    LS --> HW
```

## 8. Open points

Writers carry four open points to reviewers and approvers.

1. DEC-P00-01 channel scope. Writers hold field and recipient surface delivery at Proposed pending the Product Owner decision. Status: Proposed.
2. DEC-P00-03 deployment mode and runtime lifecycle. Writers hold each hosting and stack statement conditional pending the Executive Sponsor and System Architect decisions. Status: Proposed.
3. Provider contracts. Writers hold payment, email, SMS, push, ITSM, MDM, and federation contracts at Unknown. Writers upgrade zero row on a provider name. Status: Proposed.
4. Hardware capability per model. Writers hold door reporting, occupancy sensing, tamper sensing, charging reporting, reader behaviour, and actuator behaviour at Unknown per manufacturer model and firmware version. Status: Proposed.

## Traceability and status note

Writers trace actor identities ACT-01 to ACT-12, the grouped Support/Operations entry, and ASTAKE-INT-01 to the [persona and role catalog](../01-product/persona-role-catalog.md), stakeholder concerns to the [stakeholder register](../01-product/stakeholder-register.md), surfaces SURF-01 to SURF-06 and the channel recommendation to [product-surface-and-channel-scope.md](../01-product/product-surface-and-channel-scope.md), module edges TB-1 to TB-6 to [module-boundaries-and-dependencies.md](../03-domain/module-boundaries-and-dependencies.md), provider names and prior-code boundary evidence to [sad.md](../05-projects/locksys/03-architecture/sad.md), decision ownership to [decision rights and RACI](../00-governance/decision-rights-and-raci.md), and diagram tooling state to [tooling and agent readiness](../_discovery/tooling-and-agent-readiness.md). Writers trace full source paths to the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers mark this context view Proposed. Approval record: none. Approver: Unknown. Target assertions in this view: zero. Provider contracts at Unknown: each row in Table 2.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A5-enterprise-system-architect | Initial Phase 06 C4 L1 context view ARCH-CTX | Pending A6 and A0 review |
