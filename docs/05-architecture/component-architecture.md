---
id: ARCH-COMP
title: LockSys Component Architecture (C4 Level 3)
status: draft
owner: A5-enterprise-system-architect
reviewers:
  - A7-dotnet-backend-architect
  - A6-domain-module-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Component Architecture (ARCH-COMP)

Owner: A5-enterprise-system-architect. Reviewers: A7-dotnet-backend-architect, A6-domain-module-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This file proves no product implementation.

Checker note for parallel writers: Phase 06 writers produce sibling documents in `docs/05-architecture/` in the same run. Writers link the module and dependency rules sibling from Section 5 of this file. Link checks on sibling files stay transient during the parallel run.

## 1. Purpose and reading rules

A5 writes this C4 Level 3 view for reviewers who settle component duties inside each container from the companion [container architecture](container-architecture.md). Readers find bounded contexts BC-01 to BC-15 in [bounded contexts](../03-domain/bounded-contexts.md), aggregates AGG-01 to AGG-13 in the [aggregate catalog](../03-domain/aggregates-entities-value-objects.md), module boundaries in [module boundaries and dependencies](../03-domain/module-boundaries-and-dependencies.md), and command and event identifiers CMD-01 to CMD-09 and EVT-01 to EVT-12 in [domain events and commands](../03-domain/domain-events-and-commands.md). Readers find the SAD component rows in the [software architecture description](../05-projects/locksys/03-architecture/sad.md) Section 5. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers apply four reading rules to the tables in this file:

1. A component names one duty inside one container under one module owner. The Module owner column names the MOD row that owns the duty.
2. A synchronous interface is a command or query a caller invokes and awaits. An asynchronous interface is an event a producer publishes and consumers handle after commit. CMD and EVT identifiers come from the events and commands catalog where the catalog assigns an identifier.
3. A transaction boundary names the aggregate root with strong consistency inside the root and eventual consistency across roots, per the aggregate catalog reading rules. A cross-root process coordinator concept joins roots through events and compensating commands; the coordinator mechanism carries Proposed status with zero implementation claim in this file.
4. A command issue record completes zero physical or financial step. Hardware observations and provider confirmations complete physical and financial steps in the receiving aggregate.

Writers flag one catalog gap at the head of the tables. The events and commands catalog assigns identifiers to door, confirmation, custody transfer, credential state, maintenance mode, rejection, and connectivity flows. Commands and events for tenant lifecycle, billing settlement, notification dispatch, identity sign-in, integration registration, and pricing catalogue work carry names in words from the aggregate catalog with zero identifier assigned. Writers invent zero identifiers in this file and carry the gap to the catalog owners in Section 7.

## 2. Platform host components (CONT-06)

CONT-06 hosts one component per module behind authentication and tenant resolution. Each handler runs the cross-cutting pair before module code: MOD-13 supplies authentication facts, and MOD-01 supplies tenant scope. The component table states module duties past that shared entry path.

| Component | Module owner | Synchronous interfaces | Asynchronous interfaces | Transaction boundary |
|---|---|---|---|---|
| Tenancy component | MOD-01 Tenants (BC-01) | CreateTenant, ProvisionTenantAdmin, GrantRole, SuspendTenant, ReactivateTenant, BeginOffboarding (names in words, aggregate catalog); tenant resolution per request | Publishes TenantCreated and TenantSuspended and OffboardingStarted (names in words); zero EVT identifier assigned | AGG-01 strong inside tenant, members, and role grants; billing account opening and plan activation follow as eventual effects |
| Facility and device registry component | MOD-02 Facilities (BC-02) | CreateFacility, RegisterCompartment, RegisterDevice, BindDeviceToBank, AcceptDeviceIntoService (names in words); compartment pool queries | Consumes EVT-02 DoorStateReported, EVT-03 OccupancyReported, EVT-04 TamperAlerted, and EVT-12 DeviceConnectivityChanged through CONT-07; publishes CompartmentRegistered and DeviceAcceptedIntoService (names in words) and HardwareFaultReported | AGG-02 strong for hierarchy and readiness state; AGG-11 strong for device binding and observation records; telemetry appends sit in CONT-10 outside root child records (Proposed) |
| Assignment component | MOD-03 Assignment Engine (BC-03) | ReserveCompartment, AssignCompartment, OverrideAssignment, ReleaseAssignment (names in words); confirmation joins under CMD-03 ConfirmDeposit and CMD-04 ConfirmPickup | Publishes CompartmentAssigned and AssignmentReleased and AssignmentOverridden (names in words); the assignment join produces EVT-05 DepositConfirmed and EVT-06 PickupConfirmed | AGG-03 strong for the one-active-assignment rules; deposit, custody, rental, and metering effects follow as eventual events |
| Access credential component | MOD-04 Access Credentials (BC-04) | IssueCredential, RecordPresentationAttempt, RevokeCredential under CMD-06, IssueGuestPass (names in words); validates each presentation before any CMD-01 UnlockDoor issue | Publishes CredentialIssued and CredentialRevoked (names in words) and EVT-08 CredentialStateChanged; emits EVT-11 CommandRejected with reason stale credential ahead of command issue | AGG-04 strong for credential state, counters, and lockout; door actuation and custody completion follow as eventual effects after AGG-11 observations |
| Parcel component | MOD-05 Parcels (BC-05) | StartCustodyOnConfirmedDeposit under CMD-03 and CompletePickupOnConfirmedRetrieval under CMD-04; MarkParcelOverdue and InitiateReturnToSender (names in words) | Publishes ParcelDeposited and PickupCompleted and ParcelOverdue (names in words); consumes EVT-01 DoorCommandAcked joins through the assignment record | AGG-05 strong for parcel state; assignment release, credential discharge, survey prompt, and notification dispatch follow as eventual effects |
| IT asset component | MOD-06 IT Assets (BC-06) | RegisterITAsset, CheckoutAsset, RecordAssetCheckIn (names in words); CMD-05 TransferCustody joins custody moves into compartments | Publishes AssetCheckedOut and AssetCheckedIn and AssetConditionFaultRecorded (names in words); appends EVT-07 CustodyEventWritten per custody step | AGG-08 strong per asset custody record; compartment, credential, charging, and reminder effects follow as eventual effects |
| Evidence component | MOD-07 Evidence (BC-07) | RegisterEvidenceItem, AppendCustodyEvent, PlaceLegalHold, ReleaseLegalHold, ExportCustodyChain (names in words); CMD-05 TransferCustody joins evidence transfers | Publishes CustodyEventAppended and CustodyChainExported and LegalHoldPlaced (names in words); consumes EVT-04 TamperAlerted for tamper appends | AGG-09 strong for the item record and chain appends, with the export log record inside the root; compartment and credential effects follow as eventual effects |
| Key component | MOD-08 Keys (BC-08) | RegisterKey, CheckoutKey, RecordKeyReturn (names in words); CMD-05 TransferCustody records one custody event per key under a bulk group reference | Publishes KeyCheckedOut and KeyReturned and KeyOverdue (names in words); appends EVT-07 CustodyEventWritten per key record | AGG-07 strong per key custody record; occupancy, credential, and reminder effects follow as eventual effects |
| Rental component | MOD-09 Rentals (BC-09) | StartRentalOnConfirmedAccess, ExtendRental, RenewRental, EndRentalOnReturn, ReleaseRentalOnExpiryInspection (names in words) | Publishes RentalStarted and RentalEnded (names in words) and MeteringHandoverRequested to MOD-10; consumes EVT-05 and EVT-06 joins at confirmed access | AGG-06 strong for agreement term and rental state; metering settlement, charging, compartment release, and credential discharge follow as eventual effects |
| Billing component | MOD-10 Billing (BC-10) | OpenBillingAccount, BindPaymentMethod, GenerateInvoice, RecordProviderPaymentConfirmation, ApplyCreditOrRefund, CancelSubscription (names in words); reads plan facts from MOD-15 per Ruling C | Publishes InvoiceGenerated and PaymentSettled and PaymentFailed (names in words); provider callbacks deduplicate on the provider payment reference | AGG-12 strong for account, metering, invoice, and payment reference records; provider calls and rental handovers arrive as eventual inputs |
| Maintenance component | MOD-11 Maintenance (BC-11) | CreateWorkOrder, AssignTechnician, StartRepair (names in words); CMD-07 EnterMaintenanceMode and CMD-08 ExitMaintenanceMode | Publishes WorkOrderCreated and RepairRecorded and WorkOrderVerifiedForReturn (names in words) plus EVT-09 MaintenanceModeEntered and EVT-10 MaintenanceModeExited; consumes EVT-04 TamperAlerted and fault facts from MOD-02 | AGG-10 strong for work order state; facility readiness changes and assignment eligibility follow as eventual effects into AGG-02 and AGG-03 |
| Notification component | MOD-12 Notifications (BC-12) | RequestDispatch, RecordDeliveryAttempt, RecordProviderConfirmation, MarkDispatchFailed (names in words from AGG-13); zero CMD identifier assigned in the catalog | Consumes EVT-05 DepositConfirmed and EVT-06 PickupConfirmed plus parcel, rental, billing, and fault events in words; publishes NotificationDelivered and NotificationFailed (names in words) | AGG-13 strong per dispatch record, one dispatch per source event, recipient, and template; source workflow effects follow as eventual inputs |
| Identity component | MOD-13 Identity and Users (BC-13) | Sign-in authentication and role grant commands (names in words); authorizes each CONT-06 handler before module code runs; audit trail queries and exports | Consumes audit feed records in words from BC-04 to BC-09; zero EVT identifier assigned for audit feed events | Contained member and role records inside AGG-01 carry strong consistency; authentication results enter AGG-04 presentation attempts as validated references |
| Integration component | MOD-14 Integrations (BC-14) | Endpoint registration, API key management, and partner connector sync commands (names in words); zero CMD identifier assigned in the catalog | Consumes domain events through the MOD-12 dispatch path per Ruling D; hands signed outbound delivery to MOD-12; publishes integration health events (names in words) | Referenced endpoint records with zero domain root; AGG-12 payment webhooks and AGG-13 webhook dispatch hold endpoint references |
| Pricing component | MOD-15 Pricing Plans (BC-15) | Plan definition commands and plan price queries serving MOD-09 terms and MOD-10 charges (names in words); serves MOD-10 per Ruling C | Publishes plan lifecycle events (names in words); zero EVT identifier assigned in the catalog | Referenced catalogue records at platform scope; AGG-06 and AGG-12 store a versioned plan reference per tenant record |

## 3. Surface and gateway components

Writers state surface components at duty strength. Screen-level design sits with the design work, and field-level contracts sit with requirements work.

| Container | Component | Module owner | Synchronous interfaces | Asynchronous interfaces | Transaction boundary |
|---|---|---|---|---|---|
| CONT-01 Office web | Tenant and facility administration screens | MOD-01, MOD-02 | Tenant lifecycle and facility hierarchy commands and queries to CONT-06 (names in words) | Dashboard push updates (Proposed SignalR leg); zero domain event originates at the screen | Zero write boundary at the screen; CONT-06 handlers own each transaction |
| CONT-01 Office web | Billing oversight and maintenance oversight screens | MOD-10, MOD-11 | Invoice, payment status, and work order queries and commands (names in words) | Fault alert display from EVT-04 and EVT-12 facts | Zero write boundary at the screen |
| CONT-01 Office web | Identity administration and audit export screens | MOD-13 | Role grant commands and audit queries and exports (names in words) | Audit feed refresh on committed records | AGG-01 contained records through CONT-06 handlers |
| CONT-02 Operator PWA | Assignment read and deposit confirmation components | MOD-03, MOD-05 | Assignment reads; CMD-03 ConfirmDeposit submission with queue-and-sync on reconnect (Proposed) | EVT-05 outcome confirms deposit state at the surface | Device queue holds copies; AGG-03 and AGG-05 transactions commit at CONT-06 |
| CONT-02 Operator PWA | Checkout, check-in, and on-site maintenance components | MOD-06, MOD-08, MOD-11 | CMD-05 TransferCustody submissions; work order accept and repair record commands (names in words) | EVT-07 CustodyEventWritten confirms custody records at the surface | AGG-07 and AGG-08 transactions commit at CONT-06 |
| CONT-03 Recipient web and PWA | Credential display and pickup confirmation components | MOD-04, MOD-05, MOD-09 | CMD-04 ConfirmPickup submission; credential reads for presentation | EVT-06 PickupConfirmed confirms completion at the surface | Zero write boundary at the surface past the confirmation submission; receiving aggregate commits at CONT-06 |
| CONT-04 Vendor kiosk (vendor-owned) | Presentation and door progress screens | MOD-04, MOD-02 device leg | Credential presentation to CONT-06 validation; CMD-01 UnlockDoor progress display under the wording ladder (credential accepted, command submitted, acknowledged, door observed, item retrieved) | EVT-01 DoorCommandAcked and EVT-02 DoorStateReported drive progress wording | Zero transaction at the kiosk; validation, command issue, and completion commit at CONT-06 |
| CONT-05 CLI | Operator command groups | MOD-01, MOD-02, MOD-14 | Lifecycle, facility, and registration commands carrying the same tenant scoping and audit duties as the partner API (names in words) | Zero event originates at the terminal; outcomes return synchronously | Zero write boundary at the terminal; CONT-06 handlers own each transaction |
| CONT-06 partner API surface | Partner authentication and registration surface | MOD-14 | Partner-leg authentication under the unresolved contract form (UNKNOWN: client credentials per SEC-005 or API key per BC-04, pending A12 ruling), endpoint registration reads, integrator queries (names in words) | Translates partner records into platform requests; owning contexts confirm each operational fact | Referenced endpoint records; zero domain write at the edge |
| CONT-07 Device gateway | MQTT subscription and telemetry validation component | MOD-02 | Door command dispatch toward the addressed controller under CMD-01, CMD-02, and CMD-09 joins | Publishes EVT-01 through EVT-04 and EVT-12 source facts to CONT-06; lands telemetry in CONT-10 (Proposed) | AGG-11 command correlation and observation records commit at CONT-06; gateway holds transient copies |
| CONT-08 Background workers | Renewal, expiry, and overdue timer components | MOD-09, MOD-05 | Zero caller-facing synchronous interface; invokes CONT-06 handlers per job record | Consumes rental and parcel events in words; publishes handover facts for MOD-10 metering | Receiving aggregate transactions commit at CONT-06; job state records carry retry state (Proposed) |
| CONT-08 Background workers | Notification retry dispatch component | MOD-12 | Zero caller-facing synchronous interface | Consumes dispatch requests for MOD-12; delivery completes on provider confirmation | AGG-13 strong per dispatch record |
| CONT-08 Background workers | Preventive schedule generator and reconciliation sweep components | MOD-11 with MOD-06 facts; cross-root sweep | Raises preventive request facts to MOD-11 per Ruling E (names in words) | Consumes EVT-09 and EVT-10 and observation facts; opens inspection records in words toward PROC-11 handling | AGG-10 strong for generated work orders; reconciliation writes compensating records in receiving aggregates |

## 4. Cross-component flows

Writers trace three flows at component strength. Field-level payloads and ordering guarantees sit with the events and commands catalog.

1. **Deposit and pickup.** The kiosk or operator surface presents a credential. The MOD-04 access credential component validates the presentation and owes a verdict before CMD-01 UnlockDoor issue. CONT-07 dispatches the command, and EVT-01, EVT-02, and EVT-03 return acknowledgement and door and occupancy evidence. CMD-03 or CMD-04 joins holder confirmation with evidence at the MOD-03 assignment component. The receiving custody component (MOD-05 to MOD-09) commits the custody start or completion inside the owning aggregate, and EVT-05 or EVT-06 fans out to MOD-12 for recipient notice. Assignment release and credential discharge follow as eventual effects.
2. **Rental metering.** Confirmed access starts AGG-06 in the MOD-09 rental component (BR-08). Metering start carries the PROC-06 payment-bind against BR-24 confirmed-start tension; contested-interval charge treatment stays UNKNOWN pending the Finance Lead ruling. The rental component publishes a metering handover. The MOD-10 billing component consumes the handover and records metering inside AGG-12 against MOD-15 plan facts. Return release or expiry release after inspection stops the billable interval per BR-24.
3. **Return to service.** Fault facts from MOD-02 and EVT-04 open work in the MOD-11 maintenance component. CMD-07 enters maintenance mode and EVT-09 excludes the compartment at MOD-03. CMD-08 exits maintenance mode on fresh test evidence with EVT-10, and MOD-02 applies the ready state. Repair completion alone returns zero compartments to service.

## 5. Dependency rules (summary)

Writers summarize the binding rules here and hold the full rulings in the sibling [module and dependency rules](module-and-dependency-rules.md). Domain rulings Ruling A to Ruling E sit in [module boundaries and dependencies](../03-domain/module-boundaries-and-dependencies.md).

- Each module depends on MOD-01 for tenant context and on MOD-13 for authentication before handler code runs. Writers state the edge once here per the boundary document reading rule.
- A consuming module reads provider state through an exposed interface, a query, or a domain event. A consuming module holds zero direct write access to provider tables.
- MOD-03 depends on MOD-04 for holder eligibility facts (Ruling A). MOD-10 depends on MOD-15 for price facts, and MOD-15 holds zero dependency on MOD-10 (Ruling C). MOD-14 acts as an anti-corruption layer at each connector edge and owns zero domain state (Ruling B).
- MOD-14 owns endpoint registration, event filters, and signing secrets. MOD-12 owns dispatch and signing at send time (Ruling D). MOD-11 owns every work order. MOD-06 owns asset maintenance attributes and raises preventive request facts (Ruling E).
- Writers keep BC-05 to BC-09 apart per BR-06. Shared traits enter each vertical through references to facilities, assignment, credentials, and device records, and zero shared lifecycle crosses a vertical boundary.
- A forbidden dependency (a direct table reach, a write into provider state, or a cycle through a provider the consumer already calls) fails review. The consumer takes an event or a query from the provider instead.

## 6. Legacy shape note

Prior locker code gives route-level evidence at two dated snapshots, recorded in words in SAD Section 11: the locker-hub lineage at snapshot 2025-06-15 and the lockerrental lineage at snapshot 2024-06-29. Writers cite the SAD Section 11 record by label in this file and hold full source paths in the freeze manifest pointer at the head of this file.

The shared legacy shape layers controllers over service classes. Authentication runs through a header-key filter reading named headers such as terminal identifiers, a JWT middleware reading `api_token` and `user_token` headers and decrypting JWT values through a JWT service, and permission attributes on operator controllers. Kiosk controllers carry the header-key filter with zero permission attributes in the hub snapshot survey.

Architects mark equivalence between the header-key plus permission attribute shape and the Proposed JWT with MFA design (SAD ADR-010) with RBAC (SAD ADR-011) as Contradictory. Token format behind the attributes stays Unknown pending service inspection, and the mapping from legacy service classes to Proposed vertical-slice components stays Unknown pending module reviews. Route presence in a snapshot proves zero component behaviour behind the route.

## 7. Open points

| Item | Status | Impact on this view |
|---|---|---|
| CMD and EVT identifiers for MOD-01, MOD-10, MOD-12, MOD-13, MOD-14, and MOD-15 commands and events | Unknown; names in words from the aggregate catalog | Table rows in Section 2 carry zero identifier for those flows until catalog owners assign identifiers |
| Enforcement mechanics per boundary (interface style, event transport, store separation) | Unknown, held by data architecture work | Component interfaces state duty and direction; transport detail beyond Sections 2 to 4 stays open |
| Cross-root process coordinator mechanism | Proposed concept | Flows in Section 4 name event joins and compensating commands with zero mechanism claim |
| Runtime version for CONT-06 and CONT-08 components | Proposed pending an ADR (.NET 8 support ended 2026-11-10; .NET 10 LTS ends 2028-11-14) | Writers pin zero target framework in this file |
| Device capability per model (door, occupancy, tamper, battery reporting) | Unknown per model | Gateway and kiosk components carry profile-gated duties per BR-18 and BR-19 |

## 8. Traceability and status note

Writers trace component rows to MOD-01 to MOD-15 in [module boundaries and dependencies](../03-domain/module-boundaries-and-dependencies.md), bounded contexts BC-01 to BC-15 in [bounded contexts](../03-domain/bounded-contexts.md), transaction boundaries AGG-01 to AGG-13 in the [aggregate catalog](../03-domain/aggregates-entities-value-objects.md), CMD-01 to CMD-09 and EVT-01 to EVT-12 in [domain events and commands](../03-domain/domain-events-and-commands.md), surface rows to the design surface map cited in the companion container file, legacy shape claims to SAD Section 11 in [software architecture description](../05-projects/locksys/03-architecture/sad.md), and dependency rulings to the sibling [module and dependency rules](module-and-dependency-rules.md). Writers trace full source paths to the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers mark each component and interface Proposed. Test evidence for this file: zero. Product implementation evidence in the tracked repository: zero.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A5-enterprise-system-architect with A7-dotnet-backend-architect | Initial Phase 06 component view ARCH-COMP, C4 Level 3, MOD-01 to MOD-15 | Pending A7, A6, and A0 review |
