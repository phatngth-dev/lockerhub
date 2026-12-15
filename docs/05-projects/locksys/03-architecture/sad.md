# LockSys Software Architecture Description

Governing standard: ISO/IEC/IEEE 42010:2022 Architecture description. Writers use IEEE 1016-2009 structure in spots that need a formal software design description. ISO/IEC/IEEE 42010 governs conflicts between the two standards.
Owner role: System Architect ([system-architect role](../../../01-roles/system-architect.md)).
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.
Overall status: Proposed. You read a restatement of the BMAD architecture document (version 1.0, dated 2026-08-29) and the platform architecture plan. Section 11 records behaviour evidence from prior locker code at dated snapshots. Architects mark structural claims Proposed apart from the Section 11 evidence. Disagreement between sources stays Contradictory.

> Provenance: Archivists froze the design and prior-code sources behind this description in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and file lists.

## 1. Purpose and scope

You use this document to review LockSys structure before you build modules. The BMAD architecture document (version 1.0, dated 2026-08-29) supplies the source pattern: a modular monolith with vertical slices (CQRS) on .NET 8, PostgreSQL 16 with row-level security, MQTT 5.0 for device telemetry, Redis for caching, multi-tenant isolation at 500 tenants or more, 10,000 devices or more, and a path to microservices extraction. Architects mark pattern and stack Proposed.

The v2 architecture description states a narrower evidence base: no application, infrastructure, or deployment artifact exists in the v2 repository. Prior locker code supplies implemented route evidence at dated snapshots. Section 11 lists that evidence by lineage and date.

### Stakeholders and concerns (ISO/IEC/IEEE 42010)

The v2 architecture description supplies the stakeholder table. Architects mark each row Proposed as a design viewpoint.

| Stakeholder | Principal concerns | Where this SAD addresses the concern |
|---|---|---|
| Tenant and site operators | Data isolation, uptime, dashboards | Container view, deployment view, ADR-002, ADR-007 |
| End users and couriers | Access validation latency, credential security | Runtime view, ADR-004, ADR-010 |
| Security auditor and compliance roles | Audit trail, encryption, applicability | Cross-cutting concerns, ADR-009, ADR-011 |
| Hardware integrator | Device protocol, interoperability | Context view, ADR-004 |
| Developer and DevOps roles | Module boundaries, build and deploy | Component view, ADR-003, ADR-013, ADR-014 |

## 2. References and related decisions

- Standards register: `docs/00-framework/standards-register.md` (repo root path).
- Requirements: [srs.md](../01-requirements/srs.md). Section 9 cites quality attributes by SRS identifiers NFR-001 to NFR-038.
- Architecture decisions: [adr-index.md](adr-index.md), ADR-001 to ADR-015 from BMAD architecture Section 2, cross-checked against the v2 index.
- Data model: [data-model.md](data-model.md). API contracts: [api-contracts.md](../05-development/api-contracts.md).
- Design sources in words: BMAD architecture document, BMAD design document, BMAD experience document, v2 architecture description, v2 ADR index, platform architecture plan. The provenance note at the top points you to the freeze manifest for file lists.

## 3. Architecture drivers

Each driver traces to a stated requirement or constraint. Architects mark each driver Proposed.

| Driver | Source requirement or constraint | Impact on structure | Status |
|---|---|---|---|
| Complete tenant data isolation at 500 tenants or more | BMAD context for ADR-002; SRS NFR-008 and the NFR-016 tenant capacity row | PostgreSQL row-level security on tenant-scoped tables, tenant_id from the JWT claim, tenant-scoped Redis keys, RabbitMQ headers, and JWT claims | Proposed |
| 10,000 devices or more concurrent | BMAD context for ADR-004 and ADR-012; SRS NFR-002 and the NFR-016 device capacity row | MQTT 5.0 broker feeds TimescaleDB hypertables for telemetry | Proposed |
| Credential validation under 200 ms | SRS NFR-003; BMAD ADR-005 and ADR-010 contexts | Redis holds access material, access module validates credentials | Proposed |
| Regulated personal and evidence data | BMAD context for ADR-009; SRS NFR-009, NFR-013, NFR-032 to NFR-038 | AES-256 field encryption, immutable audit log, retention and export controls on evidence | Proposed |
| Clear module boundaries with a later extraction path | BMAD Section 1 justification; ADR-003 | One deployable modular monolith with vertical slices, RabbitMQ outbox for domain events | Proposed |
| Locked v1 stack and cloud deployment | BMAD Section 8 constraints: .NET 8, PostgreSQL 16, MQTT 5.0, modular monolith, cloud on AWS or GCP | Architects hold v1 to the monolith. The platform architecture plan also describes self-hosted options. Section 7 marks deployment mode Contradictory. | Contradictory (deployment mode) |

## 4. Context view

Actors and external systems come from the BMAD component diagram, the platform architecture plan diagram, and the v2 security view. Architects mark the context view Proposed. The trust boundary sits at the API gateway and tenant resolver: the platform architecture plan routes a request through authentication and tenant resolution before a module handler runs. The v2 description requires tenant isolation checks across caches, jobs, brokers, telemetry, backups, and exports, and records a gap: negative integration tests for isolation do not exist.

| External actor or system | Interaction with LockSys | Source label | Status |
|---|---|---|---|
| Tenant administrators and site operators (web browser) | Administer tenants, facilities, lockers, users, and reports through the web UI | BMAD component diagram; platform plan user layer | Proposed |
| End users at kiosks (MetroClick tablet in the platform plan) | Rent lockers, deposit and collect parcels, present credentials | Platform plan user layer; BMAD hardware layer | Proposed |
| Hardware controllers, RFID readers, and sensors (STM32F4 or EFR32 controllers, Zebra FX9600 readers in the platform plan) | Publish telemetry and door or reader events, receive open commands through the MQTT broker | Platform plan edge and ingress layers; BMAD ADR-004 | Proposed |
| Locker hardware vendors MetroClick, Gantner, Zebra, and LocknCharge | Supply locker hardware through the open device protocol. Sources spell one vendor LocknChg in a diagram and LocknCharge in constraints. Architects preserve both spellings and mark spelling Unknown. | BMAD component diagram and Section 8 constraints | Proposed (vendor spelling Unknown) |
| Payment providers Stripe and Adyen | Process card payments for the billing module | Platform plan external integrations; BMAD component diagram names Stripe | Proposed |
| Email provider SendGrid, SMS provider Twilio, push providers FCM and APNs | Deliver notifications for the notifications module | Platform plan external integrations; BMAD component diagram | Proposed |
| ITSM and MDM systems ServiceNow, Jamf, and Intune | Exchange IT asset and device records with the integrations module | Platform plan external integrations | Proposed |
| OpenTelemetry, Prometheus, and Loki stacks | Collect traces, metrics, and logs | BMAD ADR-015; platform plan observability row | Proposed |

Security controls link to [adr-index.md](adr-index.md) (ADR-009, ADR-010, ADR-011) and SRS compliance rows NFR-032 to NFR-038. Sections 5 and 8 state transport and storage controls from the sources.

## 5. Container view

Each container row lists responsibility and the technology the source states. Unknown marks a cell with no source technology. Architects mark containers Proposed. BMAD and the platform plan give some technologies different names (load balancer, for example). The table keeps the BMAD name and Section 7 records the conflict.

| System (container) | Responsibility | Technology as stated in source | Status |
|---|---|---|---|
| Load balancer | Accept client traffic, forward requests to the API tier | AWS ALB (BMAD component diagram). Platform plan names Traefik or Nginx. | Proposed |
| API gateway | Rate limiting, authentication, request routing | Kong or AWS API Gateway (BMAD diagram). Platform plan names ASP.NET Core 8 as the API gateway. | Proposed |
| LockSys API (modular monolith) | Host all 15 modules as vertical slices behind authentication and tenant resolution | .NET 8 (BMAD executive summary and Section 8 constraints) | Proposed |
| PostgreSQL database | Store transactional tenant data under row-level security | PostgreSQL 16 (BMAD ADR-002) | Proposed |
| TimescaleDB telemetry store | Store device telemetry in hypertables, serve time-series queries | TimescaleDB PostgreSQL extension (BMAD ADR-012) | Proposed |
| Redis cache | Hold feature flags, sessions, rate-limit counters, hybrid cache entries | Redis 7 (BMAD ADR-005) | Proposed |
| RabbitMQ broker | Carry domain events published through the outbox pattern | RabbitMQ (BMAD ADR-006) | Proposed |
| MQTT broker | Ingest telemetry from hardware controllers and readers | Eclipse Mosquitto or AWS IoT Core (BMAD ADR-004). Platform plan names EMQX or HiveMQ. | Proposed |
| Hangfire job host | Run recurring maintenance, notification, renewal, and overdue jobs | Hangfire (BMAD ADR-008). ADR-008 states SQL Server storage and notes PostgreSQL storage as possible. The v2 description flags storage against the PostgreSQL stack. | Proposed |
| Object storage | Hold evidence files, media assets, and firmware binaries under write-once rules | S3 or Azure Blob (platform plan infrastructure layer and technology table) | Proposed |
| SignalR real-time tier | Push dashboard updates to connected web clients | ASP.NET Core SignalR (BMAD ADR-007) | Proposed |
| External payment, email, and SMS services | Process payments, deliver notifications | Stripe, SendGrid, Twilio (BMAD component diagram) | Proposed |

### Component view (one row per module)

Fifteen modules come from the BMAD component diagram and the platform plan module layer. Slice counts come from the platform plan module diagram. Responsibilities derive from the BMAD coverage matrix module column and feature PRD subtitles. Architects mark components Proposed. Section 11 maps prior-code controller evidence onto modules.

| Module | Responsibility | Key components and decisions | Slice count in source | Status |
|---|---|---|---|---|
| Tenants | Provision tenants, manage branding, feature flags, SLA settings, suspension, export, deletion (FR-001 to FR-007) | Tenants module on PostgreSQL RLS, Redis feature flags, ADR-002, ADR-005 | 22 | Proposed |
| Facilities | Administer Site, Zone, LockerBank, LockerUnit hierarchy, ingest status (FR-008 to FR-011) | Facilities module on PostgreSQL, MQTT telemetry feed, ADR-002, ADR-004 | 52 | Proposed |
| Assignment Engine | Allocate lockers by size, charging need, security level, subscription, day use, with manual override (FR-012 to FR-017) | Assignment engine under ADR-003 | 22 | Proposed |
| Access and Credentials | Validate PIN, QR, RFID, biometric credentials, block brute force, grant guest access, revoke credentials (FR-018 to FR-024) | Access module with Redis and JWT, hardware readers, ADR-005, ADR-010 | 34 | Proposed |
| Parcels | Register parcels, accept courier deposits, serve customer pickup, manage overdue items, returns, damage claims (FR-025 to FR-030) | Parcels module with assignment and access modules, ADR-001, ADR-003, ADR-010 | 46 | Proposed |
| IT Assets | Register devices, run checkout, check-in, charging status, preventive maintenance, MDM exchange (FR-031 to FR-036) | IT Assets module with access, telemetry, integrations, ADR-004, ADR-010 | 44 | Proposed |
| Evidence | Register evidence, maintain chain of custody, enforce access control, export evidence, manage retention, keep audit trail (FR-037 to FR-042) | Evidence module on PostgreSQL audit storage, ADR-002, ADR-011 | 30 | Proposed |
| Keys | Register keys, run checkout, return, scheduling, bulk checkout, tracking (FR-043 to FR-048) | Keys module with access and telemetry, ADR-004, ADR-010 | 22 | Proposed |
| Rentals | Manage plans, subscription activation, usage metering, plan changes, cancellation, renewals (FR-049 to FR-054) | Rentals module with billing and TimescaleDB metering, ADR-008, ADR-012 | 36 | Proposed |
| Billing | Manage payment methods, generate invoices, process payments, bill subscriptions and usage, report revenue (FR-055 to FR-060) | Billing module on Stripe, ADR-001, ADR-012 | 38 | Proposed |
| Maintenance | Raise work orders, assign technicians, schedule work, track parts, keep maintenance history (FR-061 to FR-066) | Maintenance module with Hangfire scheduling, ADR-008 | 28 | Proposed |
| Notifications | Send email, SMS, push, webhook, in-app messages from managed templates (FR-067 to FR-072) | Notifications module on SendGrid, Twilio, RabbitMQ, SignalR, ADR-006, ADR-007 | 26 | Proposed |
| Identity and Users | Register users, authenticate users, manage profiles and roles, enforce MFA, federate SSO (FR-073 to FR-078) | Identity module on JWT and RBAC, ADR-010, ADR-011 | 36 | Proposed |
| Integrations | Manage webhooks and API keys, connect Zapier and ERP systems, monitor partner health, enforce rate limits (FR-079 to FR-084) | Integrations hub with OpenTelemetry and Redis, ADR-001, ADR-005, ADR-015 | 26 | Proposed |
| Pricing and Plans | Define plans and pricing models, manage discounts, compare plans, apply templates, analyse pricing (FR-085 to FR-090) | Pricing module, ADR-001 | 20 | Proposed |

Module interfaces link to [api-contracts.md](../05-development/api-contracts.md). Data stores link to [data-model.md](data-model.md).

## 6. Runtime view

Sequences trace source statements. Step order stays Unknown where a source names components and coverage with no step order.

### 6.1 Request lifecycle (platform architecture plan)

The platform architecture plan request sequence states nine steps:

1. The client sends an HTTPS request with a JWT to the load balancer.
2. The load balancer forwards the request to the API gateway.
3. The gateway validates the JWT and extracts claims through the authentication middleware.
4. Authentication passes the tenant identifier to the tenant resolver.
5. The tenant resolver routes the request to a module handler and sets the tenant context.
6. On a cache hit, the handler reads the response from Redis. On a cache miss, the handler queries PostgreSQL under row-level security, then stores the result in Redis under a tenant-scoped key.
7. The handler executes the write command in PostgreSQL where the request changes data.
8. The handler publishes the domain event through the RabbitMQ outbox.
9. The handler returns the response (200, 201, 4xx, or 5xx) to the client.

### 6.2 IoT telemetry flow (platform architecture plan)

The platform architecture plan telemetry sequence states five steps:

1. A hardware controller publishes telemetry (temperature, battery, door state) to the MQTT broker.
2. The MQTT ingestion service forwards the message to the telemetry validator.
3. The validator parses the message, validates the schema, and stores the telemetry record in PostgreSQL.
4. The validator checks thresholds in the alert engine.
5. On a threshold breach, the alert engine triggers the notification service, which sends email, SMS, or push messages.

### 6.3 Parcel deposit and pickup (EXPERIENCE journey)

The BMAD experience document Journey 2 states deposit and pickup steps:

Deposit:

1. The courier scans the assignment QR code.
2. The system validates the code and assigns a locker.
3. The locker door opens.
4. The courier places the parcel and confirms.
5. The system sends a notification to the recipient.
6. The locker closes.

Pickup:

1. The customer receives a notification carrying a QR code or PIN.
2. The customer travels to the locker location.
3. The customer scans the QR code or enters the PIN.
4. The locker door opens.
5. The customer retrieves the parcel.
6. The locker closes.
7. The system sends a survey notification.

The journey states two decision points: the system suggests an alternative location where no suitable locker exists at deposit, and the system shows an error with a retry option where the customer presents an invalid credential at pickup. Architects mark both points Proposed.

### 6.4 Credential validation (assembled from stated sources)

No source states one end-to-end credential validation sequence. Writers assemble the flow from BMAD coverage rows FR-018 to FR-024, ADR-005, ADR-010, the sampled validate endpoint in the BMAD API sample table, the SRS target in NFR-003 (validation under 200 ms at p95), and the authentication decision table in the BMAD experience document Section 3. Step order between cache lookup and token checks stays Unknown.

1. The user presents a PIN, QR code, RFID credential, or biometric sample at a kiosk, reader, or client.
2. The access module receives the credential through the validate operation.
3. The access module checks cached access material in Redis (ADR-005 covers PIN access and brute-force protection, ADR-010 covers QR and biometric access).
4. The access module validates the credential and applies brute-force protection on failure. The experience document states the failure display: the system shows remaining attempts, allows retry up to five attempts, and locks the account past the limit with an administrator unlock path.
5. On success, the system grants access and records the outcome for audit (ADR-002 audit coverage for evidence access, SRS NFR-013 for immutable audit logging).
6. On revocation, the access module withdraws the credential (FR-024). Sources state no revocation propagation time or path. Architects mark the detail Unknown.

Concurrency, offline behaviour, and retry rules past the experience retry limit stay Unknown. Sources state no offline credential rule.

### 6.5 Rental flow (coverage actions)

The BMAD coverage matrix (FR-049 to FR-054) and assignment rows FR-012 to FR-017 name rental components with no step sequence. Coverage actions in matrix order carry runtime order Unknown:

1. The rentals module manages the plan catalogue (FR-049).
2. The assignment engine allocates a subscription locker or a day-use locker under the assignment rules (FR-015, FR-016) and honours a manual override (FR-017).
3. The rentals module activates the subscription with the billing module (FR-050).
4. The rentals module meters usage into TimescaleDB (FR-051).
5. The rentals and billing modules process plan upgrades and downgrades (FR-052).
6. The rentals module processes cancellation (FR-053).
7. Hangfire jobs process renewals (FR-054).

Order of steps 3 to 7 stays Unknown. Sources state no payment step order, grace period, or failure path for rental activation.

### 6.6 Billing flow (coverage actions)

The BMAD coverage matrix (FR-055 to FR-060) names billing components with no step sequence. The experience document Section 3 states payment failure handling:

1. The billing module stores customer payment methods through Stripe (FR-055).
2. The billing module generates invoices (FR-056).
3. The billing module processes payments through Stripe (FR-057).
4. The billing module bills subscriptions (FR-058) and usage from TimescaleDB metering (FR-059).
5. The billing module reports revenue (FR-060).
6. On a declined card, the system shows a payment failure message and prompts the user to update the payment method (experience payment flow table).
7. On a webhook failure, the system retries with exponential backoff and offers manual retry (experience payment flow table).

Order of steps 1 to 5 stays Unknown. Sources state no invoice numbering, tax computation, or refund steps. Architects record those topics as Unknown.

## 7. Deployment view

Two source positions disagree. Architects mark the deployment view Contradictory and preserve both positions.

Position A (cloud Kubernetes): BMAD ADR-013 adopts Docker containers orchestrated by Kubernetes on AWS EKS or GCP GKE. BMAD Section 8 locks deployment to cloud on AWS or GCP. ADR-014 adopts GitHub Actions for CI/CD with Docker image publishing. Status: Proposed (source: Accepted). The v2 ADR index notes zero CI/CD workflows for ADR-014.

Position B (self-hosted options): The platform architecture plan describes Docker and Docker Compose for development and production environments and self-hosted deployment, plus a Docker Compose dev and staging topology and a Kubernetes SaaS topology side by side. Status: Proposed.

The v2 architecture description states the conflict (DR-003): Docker and Kubernetes on AWS EKS or GCP GKE with GitHub Actions against self-hosted options in the platform plan, unresolved. Architects assign no environment, network zone, or device class past those statements. Pipeline and recovery procedures link to the runbook at runbook creation. Sources state no recovery procedure past SRS targets NFR-021 (daily backups) and NFR-022 (recovery under 4 hours).

## 8. Cross-cutting concerns

Security design (Proposed): JWT with MFA (ADR-010), RBAC with predefined and custom roles (ADR-011), AES-256 encryption at rest for sensitive fields (ADR-009), TLS 1.3 in transit (SRS NFR-010), PostgreSQL row-level security with tenant_id from the JWT claim (ADR-002), immutable audit logging (SRS NFR-013). The v2 security view requires assessment of tenant context across connection pooling, privileged support access, background jobs, caches, object storage, brokers, telemetry, backups, and exports. ADR-009 states no key management design past key management complexity as a consequence.

Observability (Proposed): OpenTelemetry distributed tracing, Prometheus metrics, Loki logs (ADR-015). The platform plan adds Serilog structured logs and Grafana dashboards. Sources state no alert thresholds.

Accessibility (Proposed): WCAG 2.1 AA (SRS NFR-024), responsive layouts from 320 px (SRS NFR-025), full keyboard navigation (SRS NFR-027), responsive and reduced-motion notes in the BMAD experience document Sections 4 and 5. Visual tokens live in the BMAD design document. Architects link tokens there with no token values restated in this description.

## 9. Quality attributes and trade-offs

SRS rows NFR-001 to NFR-038 in Section 8 of [srs.md](../01-requirements/srs.md) supply the quality attributes. The SRS marks each row Proposed and Untested, with measurement pending. Architects claim no achieved target in this section.

| Attribute group | SRS identifiers | Target in source | Design response in this SAD | Status |
|---|---|---|---|---|
| Performance | NFR-001 to NFR-008 | Dashboard under 2 s, 10,000+ devices, credential validation under 200 ms, biometric under 500 ms, assignment under 500 ms, telemetry query under 5 min, 500+ WebSocket users per tenant, RLS overhead under 5 ms | Redis cache and SignalR (ADR-005, ADR-007), MQTT and TimescaleDB (ADR-004, ADR-012), access module cache (ADR-005), assignment engine (ADR-003), RLS policies (ADR-002) | Proposed (Untested) |
| Security | NFR-009 to NFR-015 | AES-256 at rest, TLS 1.3, JWT + MFA, RBAC, immutable audit, quarterly penetration tests, continuous vulnerability scanning | ADR-009, ADR-010, ADR-011, ADR-002 audit storage, ADR-014 pipeline scanning | Proposed (Untested) |
| Scalability | NFR-016 (tenant capacity row and device capacity row), NFR-017, NFR-018 | 500+ tenants, 10,000+ devices, PB-scale storage, stateless horizontal scaling | PostgreSQL RLS (ADR-002), MQTT and TimescaleDB (ADR-004, ADR-012), Kubernetes (ADR-013) | Proposed (Untested) |
| Reliability | NFR-019 to NFR-023 | 99.9% monthly uptime, 11 nines durability, daily backups, recovery under 4 hours, RPO under 5 minutes | Kubernetes health checks (ADR-013), PostgreSQL backups (ADR-002). Sources state no tested restore procedure. | Proposed (Untested) |
| Usability | NFR-024 to NFR-027 | WCAG 2.1 AA, 320 px and wider viewports, current Chrome, Firefox, Safari, and Edge, full keyboard navigation | Frontend accessibility work under ADR-001 per the BMAD coverage matrix, experience responsive rules | Proposed (Untested) |
| Maintainability | NFR-028 to NFR-031 | Code coverage over 80%, review of each pull request, documentation for each module, full observability | xUnit tests and GitHub pull requests (ADR-014), OpenTelemetry stack (ADR-015), API docs and runbooks (ADR-001) | Proposed (Untested) |
| Compliance | NFR-032 to NFR-038 | GDPR, HIPAA, PCI-DSS Level 1, FedRAMP Moderate, CJIS, SOC 2 Type II, ISO 27001 | RLS and audit (ADR-002), encryption (ADR-009), Stripe card handling (ADR-001 per coverage matrix), security controls (ADR-009 per coverage matrix) | Proposed (Untested) |

Two identifier facts aid traceability. The SRS carries NFR-016 twice (tenant capacity and device capacity) and preserves both rows. The BMAD coverage matrix numbers the same targets one row higher from NFR-017 onward, with device capacity as NFR-017. This description uses SRS identifiers and preserves BMAD numbering in quoted coverage references.

Trade-offs the source records (BMAD Section 7, each Proposed):

| Trade-off | Decision in source | Rationale in source |
|---|---|---|
| Monolith vs. microservices | Monolith first | Simpler deployment, clearer boundaries, future extraction path |
| Single DB vs. polyglot | Single PostgreSQL | Operational simplicity, RLS support, TimescaleDB extension |
| REST vs. GraphQL | REST | Browser compatibility, tooling support, team expertise |
| MQTT vs. HTTP for IoT | MQTT | Lightweight, QoS support, IoT standard |
| Redis vs. in-memory | Redis | Multi-instance support, persistence, pub/sub |

## 10. Decisions

[adr-index.md](adr-index.md) restates each significant decision. Architects bury no decision in this document alone. Each decision carries Proposed (source: Accepted) following the v2 ADR index, with no recorded approval by the System Architect or Product Owner evidenced.

| Decision | ADR | Status | Affected views |
|---|---|---|---|
| REST API with JSON:API envelope | ADR-001 | Proposed (source: Accepted) | Container, component |
| PostgreSQL row-level security for multi-tenancy | ADR-002 | Proposed (source: Accepted) | Container, component, security |
| CQRS with vertical slices | ADR-003 | Proposed (source: Accepted) | Component, runtime |
| MQTT 5.0 for IoT telemetry | ADR-004 | Proposed (source: Accepted) | Context, runtime |
| Redis for caching and session management | ADR-005 | Proposed (source: Accepted) | Container, runtime |
| RabbitMQ for event publishing | ADR-006 | Proposed (source: Accepted) | Container, runtime |
| SignalR for real-time WebSocket | ADR-007 | Proposed (source: Accepted) | Container |
| Hangfire for background jobs | ADR-008 | Proposed (source: Accepted) | Container, runtime |
| AES-256 encryption at rest | ADR-009 | Proposed (source: Accepted) | Security |
| JWT + MFA authentication | ADR-010 | Proposed (source: Accepted) | Context, security |
| RBAC authorization | ADR-011 | Proposed (source: Accepted) | Security, component |
| TimescaleDB for telemetry storage | ADR-012 | Proposed (source: Accepted) | Container, runtime |
| Docker/Kubernetes deployment | ADR-013 | Proposed (source: Accepted); deployment mode Contradictory with platform plan | Deployment |
| GitHub Actions CI/CD | ADR-014 | Proposed (source: Accepted) | Deployment |
| OpenTelemetry for observability | ADR-015 | Proposed (source: Accepted) | Cross-cutting |

## 11. Prior-code behaviour evidence (dated snapshots)

Prior locker code gives route-level evidence at snapshot dates. Code state falls short of the BMAD container view. Two lineages carry the evidence: locker-hub lineage, snapshot 2025-06-15, and lockerrental lineage, snapshot 2024-06-29. [api-contracts.md](../05-development/api-contracts.md) Table 1 lists active actions with routes, methods, auth attributes, and action names for both lineages (204 actions in hub lineage, 208 actions in lockerrental lineage).

### Shared shape in both lineages

Controllers delegate to service classes. Hub projects target net8.0 (kiosk service, relacsys service, gateway, libraries). Rental projects target net6.0, with a netstandard2.0 model library and a net8.0 interop placeholder.

Auth runs through custom filters and middleware beside JWT helpers:

- The APIAuthenKey filter reads header values by header name (terminal_id and sibling names from an enum) and checks the named caller record in the database.
- JwtMiddleware reads api_token and user_token headers, decrypts JWT values through the JWT service, and attaches the caller to request context.
- Relacsys controllers carry permission attributes on classes and actions. Kiosk controllers carry the header-key filter and no permission attributes in the hub snapshot survey.

Architects mark equivalence between header-key plus permission attributes and ADR-010 or ADR-011 behaviour Contradictory. Token format behind the attributes stays Unknown pending service inspection.

### Locker-hub lineage, snapshot 2025-06-15 (net8.0)

The manifest lists 36 controller files. Four files carry commented-out code with no active routes: Collect, Deposit, and Retrieve in the kiosk service, RatingReport in the relacsys service. Deposit routes cover recipient-email check, locker-available read, and transaction create. Collect routes cover login, confirm, skip, and rating. Retrieve routes cover get, confirm, and skip. Rating report routes cover summary and list reads. Commented routes serve no requests in the snapshot.

Active kiosk surface (terminals): Auth (terminal-login, admin-login, staff-login, service-open-locker), Cache (cache update), Consumer (face image and info), SubTransaction (snapshot upload, reads), Terminal (settings, available lockers, locker lists, disable-locker, ab-log, packages, locker sizes, payment methods, terms, data sync), Transaction (create, sub-transaction upsert, snapshots, transaction and payment logs, invoice capture).

Active relacsys surface (operators): Auth (login, refresh, logout, password set and reset, policy reads), Basic (terminal, block, size, user, group, external user, send method, package base, payment method lookups), Currency, CustomerInvoice, Dashboard (transaction, parcel, active locker, utilization and revenue reports), ExternalUser (CRUD, import, promote, mass actions), GroupUser, InvoiceInformation, KioskLanguage, LayoutTemplate (CRUD, previews), Locker (CRUD, import, status, diagram), LockerSize, Log (seven log read routes), Media, NotificationTemplete (template CRUD, test send), Package, PackageBase, PaymentMethod, SendMethod, Setting (workflow, system, kiosk app, password policy), TermAndCondition, Terminal (CRUD, settings, command logs, payment assignment, sensor check), Transaction (reads, end, payment and transaction logs, sub-transactions, snapshots, outstanding collect marking), User (CRUD, status, reset password), Self (self info, permission state, password update). A gateway placeholder controller sits in the reverse proxy sample.

Entity records carry: Locker (hardware and board addresses, position, type, status, availability, dimensions, coordinates, terminal and block links), Terminal (token, operation type, status, online state, sensor flags, platform and tenant profit shares), Block (name, terminal link), LockerSize (key, dimensions), Transaction and SubTransaction (contact, registration type, status, terminal, completion time, snapshots, payment and notification logs), Package and PackageBase (price, duration, overdue and overnight fees, free minutes, size and currency links), PaymentMethod (key, name, status, currency link), User, GroupUser, ExternalUser, FaceInfo, NotificationTemplate (audience groups and users, subject, body), log entities (activity, login, locker, notification, payment, SMS, transaction, abnormality, command). Helpers cover JWT issue and decrypt, header auth, fee calculation, email, SMS and Telegram sends, cache sync, settings, media, and audit log templates.

### Lockerrental lineage, snapshot 2024-06-29 (net6.0)

The manifest lists 42 controller files: 33 active, 2 base controllers with no actions, and 7 commented-out files (Consumer, EmergencyConsumerOpen, InventoryTransaction, Item, Lsp, ReturnItem, X509Certificates). Commented files serve no requests.

Active kiosk surface: Admin, Auth, Locker, Log, MediaInfo, Terminal, Transaction, Upload. Active relacsys portal surface: Auth, Basic, Block, Cms, Currency, Dashboard, FrequentlyAskedQuestion, GroupPermission, Location, Locker, LockerSize, LockerTemplate, Log, MediaInfo, Notification, Package, PaymentMethod, Portal (rental reads, payment status, locations, packages, transaction history), SendMethod, Setting, Terminal, Transaction, User, Webhook. An interop placeholder controller sits in the interop sample.

### Module mapping from controller evidence

| Module | Prior-code surface (controllers and services in words) | Status |
|---|---|---|
| Tenants | Setting, TermAndCondition, KioskLanguage, LayoutTemplate surfaces. No tenant controller in either lineage. | Adjacent config surface. Tenant lifecycle rules Proposed (unproven) |
| Facilities | Locker, LockerSize, Block lookups, Terminal, Dashboard, Location (rental lineage). Hierarchy CRUD for Site and Zone has no named controller. | Implemented (2025-06-15) for locker, size, terminal routes. Hierarchy, ADA, MQTT rules Proposed |
| Assignment Engine | Available-locker reads on kiosk Terminal surface, Locker pool records. Deposit-time assignment routes sit commented out in hub lineage. | Pool routes Implemented (2025-06-15). Allocation rules Proposed |
| Access and Credentials | Auth controllers, Consumer face routes, JWT helpers, header-key filter, JwtMiddleware. No PIN, QR, or RFID controller by name. | Login routes Implemented (2025-06-15). Credential validation rules Proposed |
| Parcels | Transaction and SubTransaction routes active. Deposit, Collect, Retrieve commented out in hub lineage. Portal transaction history in rental lineage. | Session routes Implemented (2025-06-15). Deposit and pickup entry flows Proposed |
| IT Assets | Terminal item sensor check in hub lineage. Item, InventoryTransaction, ReturnItem commented out in rental lineage. | Adjacent sensing. Asset register, checkout, charging feed Proposed |
| Evidence | Log controller with seven read routes, log entities. No Evidence or Custody controller. | Generic logs Implemented (2025-06-15). Custody, clearance, export, retention Proposed |
| Keys | No key controller or key entity in either lineage. | No evidence. Module Proposed in full |
| Rentals | Package and PackageBase CRUD, kiosk package reads, Transaction routes, rental Portal reads in rental lineage. | Hire-price routes Implemented (2025-06-15 and 2024-06-29). Subscription lifecycle Proposed |
| Billing | PaymentMethod, CustomerInvoice, InvoiceInformation, Currency routes, payment logs, fee calculation helper. Stripe webhook surface in rental lineage portal set. | Record routes Implemented (2025-06-15). Gateway processing, tax, recurring billing Proposed |
| Maintenance | Abnormality log routes, command logs, terminal sensor checks, kiosk ab-log reads. | Fault capture adjacent. Work orders, assignment, parts, scheduling Proposed |
| Notifications | NotificationTemplete template CRUD and test send, SendMethod CRUD, email, SMS, Telegram send helpers, queue and log entities. Notification controller in rental lineage. | Template routes Implemented (2025-06-15). Push, webhook, in-app, preference rules Proposed |
| Identity and Users | User, GroupUser, ExternalUser, Auth, Self routes, JWT helpers. GroupPermission in rental lineage. | Account routes Implemented (2025-06-15). MFA, SSO federation Proposed |
| Integrations | Webhook controller in rental lineage portal set. Cache and Setting routes, header token checks in hub lineage. | Webhook routes Implemented (2024-06-29, historical). API keys, Zapier, ERP, health, rate limiting Proposed |
| Pricing and Plans | Package and PackageBase price records, LockerSize, Currency, Dashboard revenue reports. | Hire-price routes Implemented (2025-06-15). Plan definition, discounts, comparison, templates, analytics Proposed |

Status in the table covers controller and route existence at the snapshot date. Module behaviour behind routes stays Unknown pending service inspection per module.

### Contradictions between prior code and the proposed design

- **Auth equivalence.** Prior code checks named headers through APIAuthenKey, reads api_token and user_token headers in JwtMiddleware, decrypts JWT values with a JWT service, and gates relacsys actions with permission attributes. BMAD design states JWT with MFA (ADR-010) and RBAC (ADR-011) with no naming of the custom filters. Architects mark equivalence Contradictory and token format Unknown.
- **Hangfire storage.** ADR-008 states Hangfire with SQL Server storage. The BMAD stack standardizes on PostgreSQL 16. The v2 description flags the conflict (DR-002). Architects keep storage Proposed with the conflict open.
- **Deployment mode.** Section 7 records cloud Kubernetes against self-hosted Docker options as Contradictory (DR-003).
- **Controller style.** Prior controllers delegate to service classes with per-action permission attributes. BMAD design states vertical slices with CQRS handlers (ADR-003). Architects mark the service-to-slice mapping Unknown pending module reviews.

## Traceability and status note

Context view traces to Section 1 stakeholder concerns. Container and component views trace to SRS module requirements and ADR-001 to ADR-015. Runtime view traces to platform plan sequences and experience journeys. Deployment view traces to ADR-013 and ADR-014. Quality summary traces to SRS NFR-001 to NFR-038. Open architectural risks from the v2 list: deployment mode (DR-003), Hangfire storage (DR-002), mobile scope (DR-004), .NET baseline (DR-007). Architects mark unresolved conflicts Contradictory. No approver and no approval date appear in this description: the v2 ADR index states no recorded approval. Version: restated 2026-12-15 from BMAD architecture version 1.0 dated 2026-08-29.
