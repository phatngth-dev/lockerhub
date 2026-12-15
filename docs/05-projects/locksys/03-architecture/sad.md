# LockSys Software Architecture Description

Governing standard: ISO/IEC/IEEE 42010:2022 Architecture description. Writers also use IEEE 1016-2009 structure only where a formal software design description needs it. ISO/IEC/IEEE 42010 governs this document where the two differ.
Owner role: System Architect (`docs/01-roles/system-architect.md`).
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.
Overall status: Proposed. Writers restated this architecture from the BMAD architecture document and the platform architecture plan. Section 11 records which pieces SSSS code implements in dated snapshots. Writers mark every other structural claim Proposed.

## 1. Purpose and scope

Writers describe the LockSys enterprise smart locker platform. The source architecture document carries version 1.0 and the date 2026-08-29 (`ideals/ReSys.AnyLock/bmad-output/architecture.md` lines 1 to 6). Writers restate that description here so readers gain the substance without opening the frozen ideals archive. Writers preserve disagreement between sources and mark it Contradictory.

The source pattern is a modular monolith with vertical slices (CQRS) on .NET 8. The source stack names PostgreSQL 16 with row-level security, MQTT 5.0 for device telemetry, and Redis for caching. The source states that the design supports multi-tenant isolation and 10,000 or more concurrent devices and provides a transition path to microservices (`ideals/ReSys.AnyLock/bmad-output/architecture.md` lines 10 to 12). Writers mark the pattern and the stack Proposed. The v2 architecture description states that no application, infrastructure, or deployment artifact exists in the v2 repository (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/architecture-description.md` line 3). SSSS code supplies narrower implemented evidence. Section 11 lists that evidence by dated snapshot path.

### Stakeholders and concerns (ISO/IEC/IEEE 42010)

Writers take the stakeholder table from the v2 architecture description (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/architecture-description.md` lines 7 to 13). Writers mark each row Proposed as a design viewpoint.

| Stakeholder | Principal concerns | Where this SAD addresses the concern |
|---|---|---|
| Tenant and site operators | Data isolation, uptime, dashboards | Container view, deployment view, ADR-002, ADR-007 |
| End users and couriers | Access validation latency, credential security | Runtime view, ADR-004, ADR-010 |
| Security auditor and compliance roles | Audit trail, encryption, applicability | Cross-cutting concerns, ADR-009, ADR-011 |
| Hardware integrator | Device protocol, interoperability | Context view, ADR-004 |
| Developer and DevOps roles | Module boundaries, build and deploy | Component view, ADR-003, ADR-013, ADR-014 |

## 2. References and related decisions

- Standards register: `docs/00-framework/standards-register.md`.
- Requirements: `docs/05-projects/locksys/01-requirements/srs.md`. Writers reference quality attributes by the SRS identifiers NFR-001 to NFR-038 in Section 9.
- Architecture decisions: `docs/05-projects/locksys/03-architecture/adr-index.md`. The index restates ADR-001 to ADR-015 from `ideals/ReSys.AnyLock/bmad-output/architecture.md` Section 2.
- Data model: `docs/05-projects/locksys/03-architecture/data-model.md`.
- API contracts: `docs/05-projects/locksys/05-development/api-contracts.md`.
- Primary design sources: `ideals/ReSys.AnyLock/bmad-output/architecture.md`, `ideals/ReSys.AnyLock/bmad-output/DESIGN.md`, `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`, `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/architecture-description.md`, `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/adr-index.md`, and `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md`.
- SSSS evidence inventory: `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` Sections 6 to 9 list every controller file per SSSS tree.

## 3. Architecture drivers

Writers derive each driver from a stated source requirement or constraint. Writers mark each driver Proposed.

| Driver | Source requirement or constraint | Impact on structure | Status |
|---|---|---|---|
| Complete tenant data isolation at 500 or more tenants | BMAD context for ADR-002; SRS NFR-008 and NFR-016 (tenant capacity row) | Writers place PostgreSQL row-level security on tenant-scoped tables and take `tenant_id` from the JWT claim. Writers also scope Redis keys, RabbitMQ headers, and JWT claims per tenant (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md` Appendix B). | Proposed |
| 10,000 or more concurrent devices | BMAD context for ADR-004 and ADR-012; SRS NFR-002 and NFR-016 (device capacity row) | Writers route device telemetry through an MQTT 5.0 broker into TimescaleDB hypertables. | Proposed |
| Credential validation under 200 ms | SRS NFR-003; BMAD ADR-005 and ADR-010 contexts | Writers cache access material in Redis and validate credentials in the access module. | Proposed |
| Regulated personal and evidence data | BMAD context for ADR-009; SRS NFR-009, NFR-013, NFR-032 to NFR-038 | Writers encrypt sensitive fields with AES-256, write an immutable audit log, and keep evidence under retention and export controls. | Proposed |
| Clear module boundaries with a later extraction path | BMAD Section 1 justification; ADR-003 | Writers build one deployable modular monolith with vertical slices and route domain events through the RabbitMQ outbox pattern. | Proposed |
| Locked v1 stack and cloud deployment | BMAD Section 8 constraints: .NET 8, PostgreSQL 16, MQTT 5.0, modular monolith, cloud only on AWS or GCP | Writers do not restate microservices for v1. The platform architecture plan also describes self-hosted options. Writers mark the deployment choice Contradictory in Section 7. | Contradictory (deployment mode) |

## 4. Context view

Writers list external actors and systems from the BMAD component diagram, the platform architecture plan diagram, and the v2 security view. Writers mark the context view Proposed. Writers name the trust boundary at the API gateway and tenant resolver: the platform architecture plan routes every request through authentication and tenant resolution before any module handler runs (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md` lines 106 to 138). The v2 description requires tenant isolation checks across caches, jobs, brokers, telemetry, backups, and exports, and states that negative integration tests for isolation do not exist (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/architecture-description.md` line 34).

| External actor or system | Interaction with LockSys | Source | Status |
|---|---|---|---|
| Tenant administrators and site operators (web browser) | Administer tenants, facilities, lockers, users, and reports through the web UI | BMAD component diagram; platform plan user layer | Proposed |
| End users at kiosks (MetroClick tablet in the platform plan) | Rent lockers, deposit and collect parcels, present credentials | Platform plan user layer; BMAD hardware layer | Proposed |
| Hardware controllers, RFID readers, and sensors (STM32F4 or EFR32 controllers, Zebra FX9600 readers in the platform plan) | Publish telemetry and door or reader events; receive open commands through the MQTT broker | Platform plan edge and ingress layers; BMAD ADR-004 | Proposed |
| Locker hardware vendors MetroClick, Gantner, Zebra, and LocknCharge | Supply locker hardware that integrates through the open device protocol. The BMAD diagram spells one vendor `LocknChg` and the BMAD constraints list spells `LocknCharge`. Writers preserve both spellings here and mark the spelling Unknown. | BMAD component diagram and Section 8 constraints | Proposed (vendor spelling Unknown) |
| Payment providers Stripe and Adyen | Process card payments for the billing module | Platform plan external integrations; BMAD component diagram names Stripe | Proposed |
| Email provider SendGrid, SMS provider Twilio, push providers FCM and APNs | Deliver notifications for the notifications module | Platform plan external integrations; BMAD component diagram | Proposed |
| ITSM and MDM systems ServiceNow, Jamf, and Intune | Exchange IT asset and device records with the integrations module | Platform plan external integrations | Proposed |
| OpenTelemetry, Prometheus, and Loki stacks | Collect traces, metrics, and logs | BMAD ADR-015; platform plan observability row | Proposed |

Writers link security controls to `docs/05-projects/locksys/03-architecture/adr-index.md` (ADR-009, ADR-010, ADR-011) and to the SRS compliance rows NFR-032 to NFR-038. Writers state no transport or storage control beyond the sources in Sections 5 and 8.

## 5. Container view

Writers list each container with its responsibility and the technology the source states. Writers write Unknown where no source states a technology. Writers mark every container Proposed. The BMAD diagram and the platform plan name some technologies differently (for example the load balancer). Writers keep the BMAD name in the table and record the conflict in Section 7.

| System (container) | Responsibility | Technology as stated in source | Status |
|---|---|---|---|
| Load balancer | Accept client traffic and forward requests to the API tier | AWS ALB (BMAD component diagram). The platform plan names Traefik or Nginx. | Proposed |
| API gateway | Rate limiting, authentication, and request routing | Kong or AWS API Gateway (BMAD diagram). The platform plan names ASP.NET Core 8 as the API gateway. | Proposed |
| LockSys API (modular monolith) | Host all 15 modules as vertical slices behind authentication and tenant resolution | .NET 8 (BMAD executive summary and Section 8 constraints) | Proposed |
| PostgreSQL database | Store transactional tenant data under row-level security | PostgreSQL 16 (BMAD ADR-002) | Proposed |
| TimescaleDB telemetry store | Store device telemetry in hypertables and serve time-series queries | TimescaleDB PostgreSQL extension (BMAD ADR-012) | Proposed |
| Redis cache | Hold feature flags, sessions, rate-limit counters, and hybrid cache entries | Redis 7 (BMAD ADR-005) | Proposed |
| RabbitMQ broker | Carry domain events published through the outbox pattern | RabbitMQ (BMAD ADR-006) | Proposed |
| MQTT broker | Ingest telemetry from hardware controllers and readers | Eclipse Mosquitto or AWS IoT Core (BMAD ADR-004). The platform plan names EMQX or HiveMQ. | Proposed |
| Hangfire job host | Run recurring maintenance, notification, renewal, and overdue jobs | Hangfire (BMAD ADR-008). ADR-008 states SQL Server storage and notes that PostgreSQL storage is possible. The v2 description flags the storage choice against the PostgreSQL stack. | Proposed |
| Object storage | Hold evidence files, media assets, and firmware binaries under write-once rules | S3 or Azure Blob (platform plan infrastructure layer and technology table) | Proposed |
| SignalR real-time tier | Push dashboard updates to connected web clients | ASP.NET Core SignalR (BMAD ADR-007) | Proposed |
| External payment, email, and SMS services | Process payments and deliver notifications | Stripe, SendGrid, Twilio (BMAD component diagram) | Proposed |

### Component view (one row per module)

Writers list the 15 modules from the BMAD component diagram and the platform plan module layer. Slice counts come from the platform plan module diagram (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md` lines 48 to 65). Writers derive each responsibility from the BMAD coverage matrix module column and the feature PRD subtitle in the matching ways-of-work folder. Writers mark each component Proposed as a design element. Section 11 maps SSSS controller evidence onto modules.

| Module | Responsibility | Key components and decisions | Slice count in source | Status |
|---|---|---|---|---|
| Tenants | Provision tenants and manage branding, feature flags, SLA settings, suspension, export, and deletion (FR-001 to FR-007) | Tenants module on PostgreSQL RLS; Redis feature flags; ADR-002, ADR-005 | 22 | Proposed |
| Facilities | Administer the site, zone, locker bank, and locker unit hierarchy and ingest status (FR-008 to FR-011) | Facilities module on PostgreSQL; MQTT telemetry feed; ADR-002, ADR-004 | 52 | Proposed |
| Assignment Engine | Allocate lockers by size, charging need, security level, subscription, and day use, with manual override (FR-012 to FR-017) | Assignment engine under ADR-003 | 22 | Proposed |
| Access and Credentials | Validate PIN, QR, RFID, and biometric credentials; block brute force; grant guest access; revoke credentials (FR-018 to FR-024) | Access module with Redis and JWT; hardware readers; ADR-005, ADR-010 | 34 | Proposed |
| Parcels | Register parcels, accept courier deposits, serve customer pickup, manage overdue items, returns, and damage claims (FR-025 to FR-030) | Parcels module with assignment and access modules; ADR-001, ADR-003, ADR-010 | 46 | Proposed |
| IT Assets | Register devices and run checkout, check-in, charging status, preventive maintenance, and MDM exchange (FR-031 to FR-036) | IT Assets module with access, telemetry, and integrations; ADR-004, ADR-010 | 44 | Proposed |
| Evidence | Register evidence, maintain chain of custody, enforce access control, export evidence, manage retention, and keep the audit trail (FR-037 to FR-042) | Evidence module on PostgreSQL audit storage; ADR-002, ADR-011 | 30 | Proposed |
| Keys | Register keys and run checkout, return, scheduling, bulk checkout, and tracking (FR-043 to FR-048) | Keys module with access and telemetry; ADR-004, ADR-010 | 22 | Proposed |
| Rentals | Manage plans, subscription activation, usage metering, plan changes, cancellation, and renewals (FR-049 to FR-054) | Rentals module with billing and TimescaleDB metering; ADR-008, ADR-012 | 36 | Proposed |
| Billing | Manage payment methods, generate invoices, process payments, bill subscriptions and usage, and report revenue (FR-055 to FR-060) | Billing module on Stripe; ADR-001, ADR-012 | 38 | Proposed |
| Maintenance | Raise work orders, assign technicians, schedule work, track parts, and keep maintenance history (FR-061 to FR-066) | Maintenance module with Hangfire scheduling; ADR-008 | 28 | Proposed |
| Notifications | Send email, SMS, push, webhook, and in-app messages from managed templates (FR-067 to FR-072) | Notifications module on SendGrid, Twilio, RabbitMQ, and SignalR; ADR-006, ADR-007 | 26 | Proposed |
| Identity and Users | Register users, authenticate users, manage profiles and roles, enforce MFA, and federate SSO (FR-073 to FR-078) | Identity module on JWT and RBAC; ADR-010, ADR-011 | 36 | Proposed |
| Integrations | Manage webhooks and API keys, connect Zapier and ERP systems, monitor partner health, and enforce rate limits (FR-079 to FR-084) | Integrations hub with OpenTelemetry and Redis; ADR-001, ADR-005, ADR-015 | 26 | Proposed |
| Pricing and Plans | Define plans and pricing models, manage discounts, compare plans, apply templates, and analyse pricing (FR-085 to FR-090) | Pricing module; ADR-001 | 20 | Proposed |

Writers link each module interface to `docs/05-projects/locksys/05-development/api-contracts.md` and each data store to `docs/05-projects/locksys/03-architecture/data-model.md`. Writers state no module interface beyond the sources.

## 6. Runtime view

Writers trace each flow only as far as a source states the steps. Writers mark the runtime view Proposed. Where a source names components and coverage but not step order, writers say so and mark step order Unknown instead of inventing a sequence.

### 6.1 Request lifecycle (platform architecture plan)

The platform plan `sequenceDiagram` for the request lifecycle states these steps (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md` lines 106 to 138):

1. The client sends an HTTPS request with a JWT to the load balancer.
2. The load balancer forwards the request to the API gateway.
3. The gateway validates the JWT and extracts claims through the authentication middleware.
4. Authentication passes the tenant identifier to the tenant resolver.
5. The tenant resolver routes the request to a module handler and sets the tenant context.
6. On a cache hit, the handler reads the response from Redis. On a cache miss, the handler queries PostgreSQL under row-level security and then stores the result in Redis under a tenant-scoped key.
7. The handler executes the write command in PostgreSQL where the request changes data.
8. The handler publishes the domain event through the RabbitMQ outbox.
9. The handler returns the response (200, 201, 4xx, or 5xx) to the client.

### 6.2 IoT telemetry flow (platform architecture plan)

The platform plan telemetry sequence states these steps (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md` lines 140 to 161):

1. A hardware controller publishes telemetry (temperature, battery, door state) to the MQTT broker.
2. The MQTT ingestion service forwards the message to the telemetry validator.
3. The validator parses the message, validates the schema, and stores the telemetry record in PostgreSQL.
4. The validator checks thresholds in the alert engine.
5. On a threshold breach, the alert engine triggers the notification service, which sends email, SMS, or push messages.

### 6.3 Parcel deposit and pickup (EXPERIENCE journey)

`ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md` Journey 2 (lines 34 to 65) states the deposit and pickup steps:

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

The same journey states two decision points: the system suggests an alternative location where no suitable locker exists at deposit, and the system shows an error with a retry option where the customer presents an invalid credential at pickup. Writers mark both decision points Proposed.

### 6.4 Credential validation (assembled only from stated sources)

No source states one end-to-end credential validation sequence. Writers assemble the flow below only from the BMAD coverage rows FR-018 to FR-024, ADR-005, ADR-010, the sampled endpoint `POST /api/v1/access/validate` (BMAD API sample table), the SRS target in NFR-003 (validation under 200 ms at p95), and the authentication decision table in `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md` Section 3. Writers mark step order between cache lookup and token checks Unknown.

1. The user presents a PIN, QR code, RFID credential, or biometric sample at a kiosk, reader, or client.
2. The access module receives the credential through the validate operation.
3. The access module checks cached access material in Redis (ADR-005 covers PIN access and brute-force protection; ADR-010 covers QR and biometric access).
4. The access module validates the credential and applies brute-force protection on failure. EXPERIENCE states the failure display: the system shows the remaining attempts, allows retry up to five attempts, and locks the account after the limit with an administrator unlock path.
5. On success, the system grants access and records the outcome for audit (ADR-002 audit coverage for evidence access; SRS NFR-013 for immutable audit logging).
6. On revocation, the access module withdraws the credential (FR-024). The source does not state the revocation propagation time or path. Writers mark that detail Unknown.

Concurrency, offline behaviour, and retry rules beyond the EXPERIENCE retry limit: Unknown in the sources. Writers state no offline credential rule because `ideals/ReSys.AnyLock/bmad-output/architecture.md` states none.

### 6.5 Rental flow (coverage actions only)

The BMAD coverage matrix (FR-049 to FR-054) and the assignment rows FR-012 to FR-017 name the rental components but state no step sequence. Writers list the coverage actions in matrix order and mark the runtime order Unknown:

1. The rentals module manages the plan catalogue (FR-049).
2. The assignment engine allocates a subscription locker or a day-use locker under the assignment rules (FR-015, FR-016) and honours a manual override (FR-017).
3. The rentals module activates the subscription with the billing module (FR-050).
4. The rentals module meters usage into TimescaleDB (FR-051).
5. The rentals and billing modules process plan upgrades and downgrades (FR-052).
6. The rentals module processes cancellation (FR-053).
7. Hangfire jobs process renewals (FR-054).

Writers mark the order of steps 3 to 7 Unknown. No source states the payment step order, the grace period, or the failure path for rental activation.

### 6.6 Billing flow (coverage actions only)

The BMAD coverage matrix (FR-055 to FR-060) names the billing components but states no step sequence. EXPERIENCE Section 3 states payment failure handling. Writers combine only those statements:

1. The billing module stores customer payment methods through Stripe (FR-055).
2. The billing module generates invoices (FR-056).
3. The billing module processes payments through Stripe (FR-057).
4. The billing module bills subscriptions (FR-058) and usage from TimescaleDB metering (FR-059).
5. The billing module reports revenue (FR-060).
6. On a declined card, the system shows a payment failure message and prompts the user to update the payment method (EXPERIENCE payment flow table).
7. On a webhook failure, the system retries with exponential backoff and offers manual retry (EXPERIENCE payment flow table).

Writers mark the order of steps 1 to 5 Unknown. No source states invoice numbering, tax computation, or refund steps. Writers state those topics as Unknown.

## 7. Deployment view

Writers record two source positions that disagree. Writers mark the deployment view Contradictory and preserve both positions.

Position A (cloud Kubernetes): BMAD ADR-013 adopts Docker containers orchestrated by Kubernetes on AWS EKS or GCP GKE. BMAD Section 8 locks deployment to cloud only (AWS or GCP). ADR-014 adopts GitHub Actions for CI/CD with Docker image publishing. Status: Proposed (source: Accepted). The v2 ADR index notes that no CI/CD workflows exist for ADR-014.

Position B (self-hosted options): The platform architecture plan describes Docker and Docker Compose for consistent development and production environments and self-hosted deployment (`ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md` technology table), plus a Docker Compose dev and staging topology and a Kubernetes SaaS topology side by side (platform plan Appendix C). Status: Proposed.

The v2 architecture description states the conflict directly: the source position is Docker and Kubernetes on AWS EKS or GCP GKE with GitHub Actions, the platform plan also describes self-hosted options, and the two positions stay Contradictory and unresolved (DR-003) (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/architecture-description.md` line 38). Writers assign no environment, network zone, or device class beyond those statements. Writers link pipeline and recovery procedures to the runbook when the runbook exists; writers state no recovery procedure here because the architecture sources state none beyond the SRS targets NFR-021 (daily backups) and NFR-022 (recovery under 4 hours) in `docs/05-projects/locksys/01-requirements/srs.md`.

## 8. Cross-cutting concerns

Security design (Proposed): writers restate JWT with MFA (ADR-010), RBAC with predefined and custom roles (ADR-011), AES-256 encryption at rest for sensitive fields (ADR-009), TLS 1.3 in transit (SRS NFR-010), PostgreSQL row-level security with `tenant_id` from the JWT claim (ADR-002), and immutable audit logging (SRS NFR-013). The v2 security view requires assessment of tenant context across connection pooling, privileged support access, background jobs, caches, object storage, brokers, telemetry, backups, and exports (`ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/03-architecture/architecture-description.md` line 34). Writers state no key management design because ADR-009 states none beyond key management complexity as a consequence.

Observability (Proposed): writers restate OpenTelemetry distributed tracing, Prometheus metrics, and Loki logs (ADR-015). The platform plan adds Serilog structured logs and Grafana dashboards in its technology table. Writers state no alert thresholds because the sources state none.

Accessibility (Proposed): writers restate WCAG 2.1 AA (SRS NFR-024), responsive layouts from 320 px (SRS NFR-025), full keyboard navigation (SRS NFR-027), and the EXPERIENCE responsive and reduced-motion notes (`ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md` Sections 4 and 5). Writers link visual tokens to `ideals/ReSys.AnyLock/bmad-output/DESIGN.md` without restating token values in this description.

## 9. Quality attributes and trade-offs

Writers summarise the quality attributes from the SRS rows NFR-001 to NFR-038 in `docs/05-projects/locksys/01-requirements/srs.md` Section 8. The SRS marks every row Proposed and Untested and states that measurement has not run. Writers therefore claim no achieved target in this section.

| Attribute group | SRS identifiers | Target in source | Design response in this SAD | Status |
|---|---|---|---|---|
| Performance | NFR-001 to NFR-008 | Dashboard under 2 s; 10,000+ devices; credential validation under 200 ms; biometric under 500 ms; assignment under 500 ms; telemetry query under 5 min; 500+ WebSocket users per tenant; RLS overhead under 5 ms | Redis cache and SignalR (ADR-005, ADR-007); MQTT and TimescaleDB (ADR-004, ADR-012); access module cache (ADR-005); assignment engine (ADR-003); RLS policies (ADR-002) | Proposed (Untested) |
| Security | NFR-009 to NFR-015 | AES-256 at rest; TLS 1.3; JWT + MFA; RBAC; immutable audit; quarterly penetration tests; continuous vulnerability scanning | ADR-009, ADR-010, ADR-011; ADR-002 audit storage; ADR-014 pipeline scanning | Proposed (Untested) |
| Scalability | NFR-016 (tenant capacity row and device capacity row), NFR-017, NFR-018 | 500+ tenants; 10,000+ devices; PB-scale storage; stateless horizontal scaling | PostgreSQL RLS (ADR-002); MQTT and TimescaleDB (ADR-004, ADR-012); Kubernetes (ADR-013) | Proposed (Untested) |
| Reliability | NFR-019 to NFR-023 | 99.9% monthly uptime; 11 nines durability; daily backups; recovery under 4 hours; RPO under 5 minutes | Kubernetes health checks (ADR-013); PostgreSQL backups (ADR-002). The sources state no tested restore procedure. | Proposed (Untested) |
| Usability | NFR-024 to NFR-027 | WCAG 2.1 AA; 320 px and wider viewports; current Chrome, Firefox, Safari, and Edge; full keyboard navigation | Frontend accessibility work under ADR-001 per the BMAD coverage matrix; EXPERIENCE responsive rules | Proposed (Untested) |
| Maintainability | NFR-028 to NFR-031 | Code coverage over 80%; review of every pull request; comprehensive docs; full observability | xUnit tests and GitHub pull requests (ADR-014); OpenTelemetry stack (ADR-015); API docs and runbooks (ADR-001) | Proposed (Untested) |
| Compliance | NFR-032 to NFR-038 | GDPR; HIPAA; PCI-DSS Level 1; FedRAMP Moderate; CJIS; SOC 2 Type II; ISO 27001 | RLS and audit (ADR-002); encryption (ADR-009); Stripe card handling (ADR-001 per coverage matrix); security controls (ADR-009 per coverage matrix) | Proposed (Untested) |

Writers note two identifier facts for traceability. First, the SRS carries NFR-016 twice (tenant capacity and device capacity) and preserves both rows. Second, the BMAD coverage matrix in `ideals/ReSys.AnyLock/bmad-output/architecture.md` numbers the same targets one row higher from NFR-017 onward because the matrix numbers device capacity as NFR-017. Writers use SRS identifiers in this document and preserve the BMAD numbering only inside quoted coverage references.

Trade-offs the source records (BMAD Section 7, each Proposed):

| Trade-off | Decision in source | Rationale in source |
|---|---|---|
| Monolith vs. microservices | Monolith first | Simpler deployment, clearer boundaries, future extraction path |
| Single DB vs. polyglot | Single PostgreSQL | Operational simplicity, RLS support, TimescaleDB extension |
| REST vs. GraphQL | REST | Browser compatibility, tooling support, team expertise |
| MQTT vs. HTTP for IoT | MQTT | Lightweight, QoS support, IoT standard |
| Redis vs. in-memory | Redis | Multi-instance support, persistence, pub/sub |

## 10. Decisions

Writers restate each significant decision in `docs/05-projects/locksys/03-architecture/adr-index.md` and never bury a decision only in this document. Writers mark each decision Proposed (source: Accepted) following the v2 ADR index, which states that no recorded approval by the System Architect or Product Owner is evidenced.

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

## 11. SSSS implementation evidence (dated snapshots)

Writers record SSSS code here as Implemented evidence at each snapshot date. Writers do not claim that SSSS code implements the full BMAD container view. The SSSS trees use layered .NET services and custom header and permission attributes. Writers mark the equivalence between SSSS auth attributes and ADR-010 or ADR-011 behaviour Contradictory until a module review inspects the auth implementation behind the attributes. Writers inspected controller routes and attributes for this section and inspected no service implementation.

### locker hub APIs, lineage 2025-06-15

Path prefix: `SSSS/Intern/June-15-2025/locker-hub-apis/`. Status: Implemented (2025-06-15 snapshot). The manifest lists 36 controller files in this tree (`docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` Section 6). Writers found 32 active controller files that carry routed actions and 4 controller files with every line commented out (CollectController, DepositController, RetrieveController, and RatingReportController). Active controller groups:

- Kiosk app service controllers (kiosk and terminal surface): AuthController, CacheController, ConsumerController, SubTransactionController, TerminalController, TransactionController in `Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/`.
- Relacsys service controllers (operator and admin surface): AuthController, BasicController, CurrencyController, CustomerInvoiceController, DashboardController, ExternalUserController, GroupUserController, InvoiceInformationController, KioskLanguageController, LayoutTemplateController, LockerController, LockerSizeController, LogController, MediaController, NotificationTempleteController, PackageBaseController, PackageController, PaymentMethodController, SelfController, SendMethodController, SettingController, TermAndConditionController, TerminalController, TransactionController, and UserController in `Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/`.
- Gateway placeholder: WeatherForecastController in `Solution_NET_APIs_SPLL/gateway/ReverseProxy/Controllers/`.

Writers map these controller groups to modules as follows: locker, locker size, block, and terminal controllers support the facilities component; transaction, sub-transaction, deposit-adjacent, collect-adjacent, and retrieve-adjacent controllers support the rentals and parcels components where active; user, group user, and external user controllers support the identity-users component; package and package base controllers support the pricing-plans component; payment method, customer invoice, and invoice information controllers support the billing component; notification template controllers support the notifications component; log controllers support the evidence component. Writers mark each mapping Implemented (2025-06-15) only for the existence of the controller and its routes. Writers mark the underlying module behaviour Unknown until module reviews inspect the services behind the controllers. `docs/05-projects/locksys/05-development/api-contracts.md` Table 1 lists the 204 active hub actions with routes, methods, auth attributes, action names, and controller file paths.

### lockerrental, lineage 2024-06-29

Path prefix: `SSSS/Intern/June-29th-2024/lockerrental/`. Status: Implemented (2024-06-29 snapshot). The manifest lists 42 controller files in this tree (`docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` Section 8). Writers found 33 active controller files that carry routed actions, 2 base controller files without actions (APIBaseController in each controller project), and 7 controller files with every line commented out (ConsumerController, EmergencyConsumerOpenController, InventoryTransactionController, ItemController, LspController, ReturnItemController, and X509CertificatesController). Active controller groups:

- Kiosk and rental controllers: AdminController, AuthController, LockerController, LogController, MediaInfoController, TerminalController, TransactionController, and UploadController in `sl_APIs.Controller/Controller/`.
- Relacsys and portal controllers: AuthController, BasicController, BlockController, CmsController, CurrencyController, DashboardController, FrequentlyAskedQuestionController, GroupPermissionController, LocationController, LockerController, LockerSizeController, LockerTemplateController, LogController, MediaInfoController, NotificationController, PackageController, PaymentMethodController, PortalController, SendMethodController, SettingController, TerminalController, TransactionController, UserController, and WebhookController in `sl_APIs_Relacsys.Controller/Controller/`.
- Interop placeholder: WeatherForecastController in `sl_APIs_Interop/Controllers/`.

Writers map the portal controller (rental, payment status, locations, packages, and transaction history actions) to the rentals component, the transaction and locker controllers to the rentals and facilities components, the location and terminal controllers to the facilities component, the user and group permission controllers to the identity-users component, the package controllers to the pricing-plans component, the payment method and Stripe webhook controllers to the billing component, and the log controllers to the evidence component. Writers mark each mapping Implemented (2024-06-29) only for controller and route existence. `docs/05-projects/locksys/05-development/api-contracts.md` Table 1 lists the 208 active lockerrental actions with routes, methods, auth attributes, action names, and controller file paths.

### Contradictions between SSSS evidence and the proposed design

- Auth mechanism: SSSS controllers carry `[APIAuthenKey]` header attributes and `[APIPermission]` attributes on classes and actions. The BMAD design states JWT with MFA (ADR-010) and RBAC (ADR-011) without naming these custom attributes. Writers mark the equivalence Contradictory and the token format Unknown.
- Hangfire storage: ADR-008 states Hangfire with SQL Server storage. The BMAD stack otherwise standardises on PostgreSQL 16. The v2 description flags the conflict (DR-002). Writers mark the storage choice Proposed with an open conflict.
- Deployment mode: Section 7 records the cloud Kubernetes position against the self-hosted position as Contradictory (DR-003).
- Controller style: SSSS controllers delegate to service classes and carry per-action permission attributes. The BMAD design states vertical slices with CQRS handlers (ADR-003). Writers mark the mapping between SSSS services and BMAD slices Unknown until module reviews inspect the services.

## Traceability and status note

Writers trace the context view to Section 1 stakeholder concerns, the container and component views to the SRS module requirements and ADR-001 to ADR-015, the runtime view to the platform plan sequences and EXPERIENCE journeys, the deployment view to ADR-013 and ADR-014, and the quality summary to SRS NFR-001 to NFR-038. Writers record open architectural risks in the v2 open items: deployment mode (DR-003), Hangfire storage (DR-002), mobile scope (DR-004, stated in the v2 description open list), and the .NET baseline (DR-007, stated in the v2 description open list). Writers mark unresolved conflicts Contradictory. Writers record no approver and no approval date because the v2 ADR index states that no recorded approval is evidenced. Version: restated 2026-12-15 from BMAD architecture version 1.0 dated 2026-08-29.
