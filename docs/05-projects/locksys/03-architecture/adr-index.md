# LockSys Architecture Decision Record Index

Governing standard: ISO/IEC/IEEE 42010:2022 Architecture description.
Owner role: System Architect ([system-architect role](../../../01-roles/system-architect.md)).
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

> Provenance: Archivists froze the design sources behind these decisions in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and file lists.

BMAD architecture Section 2 and the v2 ADR index list the same 15 decisions, ADR-001 to ADR-015. Identifiers and titles preserve source wording. BMAD marks each record Accepted. The v2 index states a planning workflow generated the status and no recorded approval by System Architect or Product Owner exists in evidence. Architects adopt the v2 evidence status: each ADR carries Proposed (source: Accepted). No ADR carries Implemented status. The v2 index states no decision exists as implemented in the v2 set, and [sad.md](sad.md) Section 11 covers prior-code route existence with no decision compliance claim.

## Index table

| ADR ID | Title | Status | Source label |
|---|---|---|---|
| ADR-001 | REST API with JSON:API Envelope | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-002 | PostgreSQL Row-Level Security for Multi-Tenancy | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-003 | CQRS with Vertical Slices | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-004 | MQTT 5.0 for IoT Telemetry | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-005 | Redis for Caching and Session Management | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-006 | RabbitMQ for Event Publishing | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-007 | SignalR for Real-Time WebSocket | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-008 | Hangfire for Background Jobs | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-009 | AES-256 Encryption at Rest | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-010 | JWT + MFA Authentication | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-011 | RBAC Authorization | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-012 | TimescaleDB for Telemetry Storage | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-013 | Docker/Kubernetes Deployment | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-014 | GitHub Actions CI/CD | Proposed (source: Accepted) | BMAD architecture; v2 index |
| ADR-015 | OpenTelemetry for Observability | Proposed (source: Accepted) | BMAD architecture; v2 index |

## Restated decisions

Each paragraph restates one BMAD decision with consequences from the source text. V2 open questions append as a closing sentence where the v2 index records one.

### ADR-001: REST API with JSON:API Envelope

Status: Proposed (source: Accepted). Architects adopt a REST API with a JSON:API envelope for endpoints across the 15 modules. Positive consequences in source: consistent response formats, standard error handling and pagination, OpenAPI and client generator tooling support. Negative consequences: payloads carry more structure than plain JSON, teams face a JSON:API learning curve. Source rejects GraphQL for complexity and caching challenges, and gRPC for browser compatibility requirements. The v2 index records no open question for ADR-001.

### ADR-002: PostgreSQL Row-Level Security for Multi-Tenancy

Status: Proposed (source: Accepted). Architects apply PostgreSQL row-level security policies on tenant-scoped tables with tenant_id from the JWT claim, targeting 500 tenants or more with overhead under 5 ms. Positive consequences: database-level enforcement with no application bypass, one database, benchmark overhead under 5 ms per query in source. Negative consequences: connection pooling complexity with PgBouncer, careful RLS policy updates during schema migrations. Source rejects separate databases per tenant for operational complexity at scale, and application-level filtering for bypass risk. The v2 index records an open question: RLS coverage across caches, jobs, exports, brokers, and backups, plus overhead measurement pending.

### ADR-003: CQRS with Vertical Slices

Status: Proposed (source: Accepted). Architects adopt CQRS with vertical slices (feature-based organization) and separate read and write operations for scalability and maintainability. Positive consequences: independent read and write optimization, clear feature boundaries, testable self-contained slices. Negative consequences: more classes and interfaces, potential data synchronization complexity. Source rejects traditional N-tier for tight coupling, and event sourcing for v1 complexity. The v2 index records no open question for ADR-003.

### ADR-004: MQTT 5.0 for IoT Telemetry

Status: Proposed (source: Accepted). Architects adopt MQTT 5.0 with a topic hierarchy for telemetry from 10,000 devices or more. Positive consequences: lightweight IoT protocol, QoS levels for reliable delivery, flexible topic routing. Negative consequences: broker infrastructure (Eclipse Mosquitto or AWS IoT Core), growing MQTT 5.0 adoption in the hardware ecosystem. Source rejects HTTP and WebSocket for constrained device overhead, and AMQP for IoT complexity. The v2 index records open questions: 10,000-device capacity unmeasured, hardware and firmware interoperability unverified.

### ADR-005: Redis for Caching and Session Management

Status: Proposed (source: Accepted). Architects adopt Redis 7 for feature flag caching, session storage, and rate limiting at 500 tenants or more, with sub-millisecond feature flag checks as the target. Positive consequences: sub-millisecond response times, built-in TTL expiration, pub/sub cache invalidation. Negative consequences: one added infrastructure component, cache consistency challenges. Source rejects in-memory cache for multi-instance scaling limits, and database caching for latency requirements. The v2 index records no open question for ADR-005.

### ADR-006: RabbitMQ for Event Publishing

Status: Proposed (source: Accepted). Architects adopt RabbitMQ with the outbox pattern for transactional domain event publishing. Positive consequences: reliable at-least-once delivery, decoupled producers and consumers, dead letter queue for failed events. Negative consequences: eventual consistency challenges, one added infrastructure component. Source rejects PostgreSQL LISTEN/NOTIFY for reliability concerns, and Kafka for v1 complexity. The v2 index records no open question for ADR-006.

### ADR-007: SignalR for Real-Time WebSocket

Status: Proposed (source: Accepted). Architects adopt ASP.NET Core SignalR for dashboard updates to 500 concurrent users or more per tenant. Positive consequences: built-in WebSocket management, automatic fallback to long-polling or SSE, group-based routing per tenant. Negative consequences: Redis backplane requirement for scaling, connection management complexity. Source rejects raw WebSocket for complexity, and Socket.io for .NET ecosystem fit. The v2 index records no open question for ADR-007.

### ADR-008: Hangfire for Background Jobs

Status: Proposed (source: Accepted). Architects adopt Hangfire with SQL Server storage for maintenance, notification, and scheduled tasks. Positive consequences: job monitoring dashboard, retry logic and failure handling, recurring job support. Negative consequences: SQL Server storage requirement (source notes PostgreSQL storage as possible), memory usage at large job queues. Source rejects Quartz.NET for complexity, and custom implementation for reliability concerns. The v2 index records no open question for ADR-008. The v2 architecture description flags SQL Server storage against the PostgreSQL stack as open item DR-002.

### ADR-009: AES-256 Encryption at Rest

Status: Proposed (source: Accepted). Architects apply AES-256 at rest to sensitive fields with PII, PHI, and sensitive data in scope for GDPR, HIPAA, and PCI-DSS compliance. Positive consequences: industry-standard encryption, compliance coverage, transparent decryption for authorized users. Negative consequences: encryption and decryption performance overhead, key management complexity. Source rejects database-level encryption for limited field-level control, and application-level encryption alone for backup exposure. The v2 index records an open question: key management, rotation, and PII scope lack specification.

### ADR-010: JWT + MFA Authentication

Status: Proposed (source: Accepted). Architects adopt JWT tokens with MFA (TOTP) for user authentication across PIN, QR, RFID, and biometric credential types. Positive consequences: stateless authentication, multiple credential type support, short-lived tokens. Negative consequences: token refresh complexity, MFA enrollment overhead. Source rejects session-based auth for scalability requirements, and OAuth on MFA grounds in the source rationale. The v2 index records an open question: MFA policy per persona lacks specification.

### ADR-011: RBAC Authorization

Status: Proposed (source: Accepted). Architects adopt role-based access control with predefined and custom roles for 14 business verticals or more with distinct permission requirements. Positive consequences: clear permission boundaries, manageable administration, scalability across verticals. Negative consequences: role explosion risk, permission granularity limits. Source rejects ABAC for v1 complexity, and ACL for management overhead. The v2 index records no open question for ADR-011.

### ADR-012: TimescaleDB for Telemetry Storage

Status: Proposed (source: Accepted). Architects adopt TimescaleDB (PostgreSQL extension) for telemetry hypertables with efficient time-series store and query. Positive consequences: PostgreSQL integration in one database, time-series optimized queries, continuous aggregates for dashboards. Negative consequences: extension management burden, hypertable partitioning complexity. Source rejects InfluxDB for added database management, and PostgreSQL native tables for query performance. The v2 index records no open question for ADR-012.

### ADR-013: Docker/Kubernetes Deployment

Status: Proposed (source: Accepted). Architects adopt Docker containers orchestrated by Kubernetes on AWS EKS or GCP GKE at 500 tenants or more with auto-scaling. Positive consequences: horizontal auto-scaling, container isolation per service, rolling deployments. Negative consequences: Kubernetes operational complexity, container networking challenges. Source rejects VMs for scaling limits, and serverless for cold start and IoT requirements. The v2 index records an open question: ADR-013 conflicts with self-hosted options in the platform architecture plan. Architects mark deployment mode Contradictory on that basis.

### ADR-014: GitHub Actions CI/CD

Status: Proposed (source: Accepted). Architects adopt GitHub Actions with Docker image publishing for build, test, and deployment automation. Positive consequences: GitHub repository integration, matrix testing across environments, secret management through GitHub Secrets. Negative consequences: vendor lock-in to GitHub, complex workflow management. Source rejects GitLab CI on repository hosting grounds, and Jenkins for operational overhead. The v2 index records an open question: CI/CD workflows stand at zero in evidence.

### ADR-015: OpenTelemetry for Observability

Status: Proposed (source: Accepted). Architects adopt OpenTelemetry for distributed tracing, Prometheus for metrics, and Loki for logs at 10,000 devices or more. Positive consequences: vendor-neutral instrumentation, correlated traces across services, traces metrics and logs under one observability stack. Negative consequences: added infrastructure components, instrumentation overhead. Source rejects Application Insights for vendor lock-in, and the ELK stack for resource requirements. The v2 index records no open question for ADR-015.

## Contradictory observations and open slots

Architects assign no new ADR identifiers in this index. Sources assign none. Each observation below carries Contradictory or Unknown status for a future ADR slot decision by the System Architect.

- **Deployment mode.** ADR-013 (cloud Kubernetes) conflicts with self-hosted Docker Compose options in the platform architecture plan. The v2 description marks the conflict DR-003. Status: Contradictory.
- **Hangfire storage.** ADR-008 states SQL Server storage inside an otherwise PostgreSQL 16 stack. The v2 description marks the conflict DR-002. Status: Contradictory.
- **Prior-code auth attributes.** Hub lineage (snapshot 2025-06-15) and lockerrental lineage (snapshot 2024-06-29) controllers carry APIAuthenKey header checks and permission attributes on controller classes and actions. ADR-010 and ADR-011 state JWT with MFA and RBAC with no naming of the custom filters. Architects mark equivalence Contradictory and token format Unknown.
- **Prior-code structure.** Prior code layers services behind controllers. BMAD design states vertical slice handlers. Architects mark the mapping Unknown. No source proposes an ADR-016 or later identifier for this point, and architects create none.

## Traceability and status note

ADR-001 to ADR-015 trace to the BMAD coverage matrix (architecture Section 6), SRS requirements in [srs.md](../01-requirements/srs.md), and SAD views in [sad.md](sad.md) Section 10. Supersession appends to the source decision log per the v2 index instruction. Architects renumber no source record. No approver appears in this index: the v2 index states no recorded approval in evidence.
