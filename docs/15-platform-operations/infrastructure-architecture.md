---
id: OPS-INFRA
title: LockSys Infrastructure Architecture (OPS-INFRA)
status: draft
owner: A16-cloud-devsecops-architect
reviewers:
  - A15-performance-sre-engineer
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "d048e97d21b6993376faa212124a3eeaa33abc15"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 42010
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Infrastructure Architecture (OPS-INFRA)

Owner: A16-cloud-devsecops-architect. Reviewers: A15-performance-sre-engineer, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed for each target rule in this document. Section 2 absence rows carry Verified status for the tracked tree at the front matter commit. Person names stay Unknown. Approval record: none.

## 1. Purpose, scope, and current state

The Cloud and DevSecOps Architect (A16) writes this document for Phase 13. Readers use this document to inspect the infrastructure artifacts in the tracked tree, to compare candidate cloud providers under the open decision, and to assign landing zone duties before a build team creates a cloud resource.

Writers take the target node set and the dual-mode duty split from the [deployment architecture](../05-architecture/deployment-architecture.md) (ARCH-DEPLOY) Sections 2, 3, and 8. Writers take trust zones and boundary crossings from [integration and trust boundaries](../05-architecture/integration-and-trust-boundaries.md) (ARCH-TRUST) Sections 2 and 3. Writers take the hosting decision record from [ADR-018](../05-architecture/architecture-decisions/ADR-018-hosting-platform.md). Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite ARCH-DEPLOY, ARCH-TRUST, DEC-P00-03, and C-06 as trace anchors and claim zero implementation from a citation.

Writers state the current state in one sentence: the tracked tree holds documentation artifacts and holds zero deployment infrastructure. A16 claims zero cloud account, zero cluster, zero container image, and zero network in the tracked tree at the front matter commit. Writers create zero cloud resource under this document.

Writers hold the primary provider decision open. Decision DEC-P00-03 in the [decision log pointer](../00-governance/decision-log.md) and the canonical log at [decision log](../05-projects/locksys/00-governance/decision-log.md) record zero provider ruling at issue. ADR-018 recommends a dual-mode hold and approves zero provider and zero Kubernetes distribution. Contradiction C-06 stays Contradictory until the sponsor records DEC-P00-03.

Writers state one scope limit for provider names in this document: a service name in Section 3 names a candidate for a dated vendor check. A candidate name carries zero capability claim, zero pricing claim, zero region claim, and zero support claim. A16 records a dated vendor source per candidate row before a selection proposal uses the row.

Checker note: parallel Phase 13 writers produce sibling operations documents in the same run, including a secrets and supply chain document and a CI/CD document. Writers link no sibling file from this document. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Verified absence of deployment artifacts

A16 ran tracked-tree searches with `git ls-files` at the front matter commit on 2026-12-15. The tracked tree holds 682 files at that commit. Table 1 records each search and each result. A16 rates each absence row Verified for the tracked tree at that commit. A row in Table 1 proves zero file of the searched class in the tracked tree and proves zero operating infrastructure of that class.

**Table 1. Verified absence by artifact class.**

| Artifact class | Search run 2026-12-15 | Result at front matter commit | Evidence status |
|---|---|---|---|
| Container image definitions | `git ls-files` filtered for Dockerfile names, docker-compose names, and `.dockerignore` names | Zero files | Verified |
| Helm charts | `git ls-files` filtered for `Chart.yaml` names, Helm names, and chart `values.yaml` names | Zero files | Verified |
| Kubernetes manifests | `git ls-files` filtered for Kubernetes names and YAML file names | Zero manifest files. The tracked tree holds one YAML file: `docs/08-interfaces/openapi/partner-api.yaml`, an OpenAPI specification document. The file defines zero deployment object. | Verified |
| Infrastructure as code | `git ls-files` filtered for `.tf` and `.tfvars` names and Terraform names | Zero files | Verified |
| CI workflow definitions | `git ls-files` filtered for `.github/workflows` paths | Zero files | Verified |
| Cloud provider configuration | `git ls-files` filtered for CloudFormation names, Bicep names, Pulumi names, serverless config names, and cloud config names | Zero files | Verified |
| Compose and cluster profiles | `git ls-files` filtered for docker, helm, kubernetes, compose, and cloud name fragments | Zero files | Verified |

Writers state the effect of Table 1 on each target claim in this document: each placement rule, each service candidate, and each landing zone duty in Sections 3 to 6 carries Proposed status. Zero target rule in this document describes an inspected artifact. A build team changes a Proposed rule to an evidence-backed rule with a dated artifact record that names the artifact path, the commit, and the operator role.

## 3. AWS and GCP candidate comparison under an open decision

Writers compare two candidate providers for the cloud-managed mode in ARCH-DEPLOY Section 2. Writers hold the self-hosted mode apart from Table 2. The self-hosted mode runs the same container profile on tenant-operated hosts and consumes zero managed provider service. Writers approve zero provider in Table 2. Writers claim zero active multi-cloud operation in this document. The target after DEC-P00-03 names one primary provider for the cloud-managed mode, with a recorded tenant segment split or a recorded self-hosted segment where the ruling assigns segments. A dual-provider estate without a recorded segment split breaches this rule.

**Table 2. AWS and GCP candidates per platform duty.**

| Duty | AWS candidates (names for a dated vendor check) | GCP candidates (names for a dated vendor check) | Trade-off and status |
|---|---|---|---|
| Managed Kubernetes | Amazon Elastic Kubernetes Service (EKS) | Google Kubernetes Engine (GKE) | Each candidate supplies a managed control plane and worker capacity for the container profile. Node patching duty, upgrade policy, and failure domain counts stay Unknown. A16 records a dated vendor source per candidate before a selection proposal. Status: Proposed candidate, decision open under DEC-P00-03 and ADR-018 |
| Managed app service fit | Amazon Elastic Container Service (ECS) as a candidate beside EKS. Serverless container services carry a separate candidate check. | Cloud Run as a candidate beside GKE | A managed app service reduces cluster duty and adds a provider-specific scheduling and scaling surface. Writers hold the container profile as the portability baseline in Section 4. A proprietary service choice needs a recorded portability exception with A12 review. Status: Proposed candidate |
| PostgreSQL (transactional records, ARCH-DEPLOY Section 2) | Amazon Relational Database Service for PostgreSQL (RDS for PostgreSQL) | Cloud SQL for PostgreSQL | Each candidate must prove PostgreSQL wire compatibility, backup and point-in-time restore duties, and tenant scope enforcement with the app tier. Version values, failover mode, and region values stay Unknown. Status: Proposed candidate |
| TimescaleDB (telemetry store, ARCH-DEPLOY Section 2) | RDS for PostgreSQL with the TimescaleDB extension as a candidate to verify. A TimescaleDB container beside the app tier is the fallback candidate. | Cloud SQL for PostgreSQL with the TimescaleDB extension as a candidate to verify. A TimescaleDB container on GKE is the fallback candidate. | Writers claim zero TimescaleDB support for a candidate at issue. A16 verifies extension availability, version pairing, and upgrade duty per candidate with a dated vendor source. Storage variant and retention stay Unknown in ARCH-DEPLOY Section 2. Status: Unknown pending vendor check |
| Redis (cache and coordination, ARCH-DEPLOY Section 2) | Amazon ElastiCache for Redis OSS | Memorystore for Redis | Each candidate must prove Redis protocol compatibility for idempotency storage and rate limit counters in ARCH-DEPLOY Section 2. Cluster mode, eviction policy, and persistence values stay Unknown. Status: Proposed candidate |
| RabbitMQ (internal platform messages, ARCH-DEPLOY Section 2) | Amazon MQ for RabbitMQ | A RabbitMQ container on GKE as the candidate. Cloud Pub/Sub carries different messaging semantics and substitutes for zero RabbitMQ duty under this document. | A substitute broker needs an A11 and A9 record that names each semantic gap, each delivery guarantee gap, and each migration cost. Broker product for the device leg stays Unknown in ARCH-DEPLOY Section 2. Status: Proposed candidate for AWS. Container candidate for GCP |
| Egress and exit cost | Egress pricing candidates need a dated vendor source before a selection proposal. Region pair transfer charges stay Unknown at issue. | Egress pricing candidates need a dated vendor source before a selection proposal. Region pair transfer charges stay Unknown at issue. | Writers claim zero price figure in this table. A15 owns a cost record with workload volumes from the capacity model before the sponsor rules. Exit work uses the portability rules in Section 4. Status: Unknown |
| Lock-in risk | Provider identity, networking, secret store, and managed queue surfaces each add exit work. Proprietary extensions to PostgreSQL, Redis, or RabbitMQ add data exit work. | Provider identity, networking, secret store, and managed service surfaces each add exit work. Proprietary extensions to PostgreSQL, Redis, or RabbitMQ add data exit work. | Writers rate each risk Proposed. A12 reviews each proprietary surface at selection. A surface with a portability exception records the exception, the reason, and the exit duty in the decision record. Status: Proposed |

Writers state three comparison rules:

1. Writers select one primary provider per recorded tenant segment under DEC-P00-03. Writers operate zero active multi-cloud estate for the platform core.
2. Writers record each candidate row with a dated vendor source, a region shortlist basis, and a data residency note before a selection proposal. A residency note with zero A13 review blocks the proposal.
3. Writers keep the self-hosted container profile in scope until DEC-P00-03 records a cloud-only ruling. The comparison in Table 2 selects zero mode and closes zero contradiction.

## 4. Portability rules (Proposed)

Writers propose six portability rules for build and operations planning. A16 owns each rule. A12 reviews each exception.

1. **Container rule.** Writers package each platform tier as an OCI container image. The same image digest runs in the cloud-managed profile and in the self-hosted profile. Zero tier needs a provider-specific image variant.
2. **Standards protocol rule.** Writers integrate each store and broker through a standards protocol: PostgreSQL wire protocol, Redis protocol, AMQP 0-9-1 for RabbitMQ, MQTT for the device leg, and HTTP over TLS 1.3 for REST legs. Application code calls zero proprietary provider API for a data, cache, queue, or broker duty.
3. **Configuration rule.** Writers pass non-secret configuration through environment variables or a versioned config file per environment. Writers pass secret material through a secret reference by logical name. Section 6 of the environment and deployment strategy document governs per-environment config duties; ARCH-DEPLOY Section 7 governs logical secret names.
4. **Data exit rule.** Writers keep each data store exportable in a documented open format with a schema record. A backup artifact carries tenant scope labels per ARCH-TRUST Section 6. A restore lands records under the owning tenant scope.
5. **Identity rule.** Writers map workload identity to a provider identity service through an adapter record per provider. Application code asserts tenant scope, role scope, and service identity in provider-neutral terms per ARCH-TRUST Sections 2 and 3.
6. **Observability rule.** Writers emit logs, metrics, and traces in formats that a self-hosted collector accepts. Tooling selection stays Unknown in ARCH-DEPLOY Section 2.

Writers state one exception rule: a portability exception records the surface, the reason, the owner role, the exit duty, and a review date in the canonical decision log. An unrecorded exception fails review.

## 5. Target topology pointer

Writers place zero new node in this document. ARCH-DEPLOY Section 2 carries the target node set for both modes: edge kiosk service hosts and locker controllers at tenant sites, the device gateway, the API ingress, the app tier, the background worker tier, PostgreSQL, TimescaleDB, Redis, RabbitMQ, and the observability tier. ARCH-DEPLOY Section 2 carries the mode comparison for hosting substrate, patching duty, scaling unit, data residency, backup execution, and failure domain basis. ARCH-DEPLOY Section 3 carries failure domain placement rules. ARCH-DEPLOY Section 8 carries backup and disaster recovery duties per mode with zero target value.

Writers restate two invariants from ARCH-DEPLOY Section 2 for operations planning. The device leg terminates at the device gateway in each mode. Controllers hold zero direct connection to the app tier, the data tier, or the public REST surface. The partner and user legs terminate at the API ingress in each mode. Partner and user clients hold zero direct connection to the broker, the data tier, or the controllers.

Writers assign infrastructure duties by mode in Table 3. Each duty carries Proposed status until DEC-P00-03 records a mode ruling.

**Table 3. Infrastructure duty by mode.**

| Duty | Cloud-managed mode (Proposed) | Self-hosted mode (Proposed) |
|---|---|---|
| Cluster or host operation | Platform operations role owns cluster operation and node patching | Tenant operations role owns host operation and host patching under platform release guidance |
| Landing zone operation | Platform operations role owns accounts or projects, network zones, and identity boundaries in Section 6 | Tenant operations role owns host network zones and local identity stores under platform guidance. Platform operations role owns guidance records and release notes |
| Data service operation | Platform operations role owns managed PostgreSQL, TimescaleDB, Redis, and RabbitMQ lifecycle duties | Tenant operations role owns container lifecycle for each store on tenant hosts |
| Backup execution | Platform operations role runs backup jobs and restore rehearsals | Tenant operations role runs backup jobs and restore rehearsals with platform guidance |
| Edge site operation | Tenant site holds kiosk hosts and controllers in each mode. Site power and site network duties sit with the tenant site record | Tenant site holds kiosk hosts and controllers in each mode. Site power and site network duties sit with the tenant site record |

## 6. Landing zone duties (Proposed)

Writers propose a landing zone duty set for the cloud-managed mode. The self-hosted mode carries the tenant-host duties in Table 3 with platform guidance. A16 owns landing zone design. A12 reviews identity boundaries, network zones, and secret custody. A15 owns capacity evidence for zone counts and sizing values.

### 6.1 Account and project separation per environment

Writers separate each deployment environment into a distinct cloud account on AWS or a distinct cloud project on GCP. Account/project form stays Proposed pending DEC-P00-03; the per-environment separation duty holds under either mode. Production holds a distinct boundary from each non-production environment. A platform administration boundary holds zero production workload and zero production data.

| Boundary | Proposed rule | Status |
|---|---|---|
| Production boundary | One account or project per deployment mode segment. Production workloads, production data stores, and production secret material sit inside the production boundary and inside zero non-production boundary | Proposed |
| Non-production boundaries | One account or project per QA-ENV rung that needs a deployed environment, per the environment and deployment strategy document. Development and integration boundaries hold synthetic tenant records and zero production personal data | Proposed |
| Platform administration boundary | One account or project for landing zone administration, shared logging configuration, and policy records. Administration identities hold zero standing production workload rights | Proposed |
| Pilot boundary | A field pilot segment holds pilot tenant records inside a boundary apart from fleet production. A pilot record carries zero fleet-wide claim, per QA-ENV ENV-6 | Proposed |

### 6.2 Network zones: ingress and egress per trust zone

Writers map each landing zone network rule to an ARCH-TRUST trust zone in Section 2 of that document and to a boundary crossing in Section 3 of that document. Writers state each rule Proposed.

| Network rule | Trust zone anchor | Proposed duty |
|---|---|---|
| Public ingress terminates at the API ingress and at the device gateway endpoints. Zero other platform endpoint accepts a public connection | TZ-01 Internet to TZ-06 Platform core (BC-01, BC-02, BC-04) and TZ-01 to TZ-05 Device gateway | Platform operations role owns ingress hardening and TLS termination records. Certificate values stay Unknown |
| The platform core sits in private network space with zero direct public route | TZ-06 Platform core | Platform operations role owns core network records. Service-to-service calls use workload identity per BC-09 |
| The data tier accepts connections from TZ-06 service identities and from zero client zone | TZ-07 Data tier (BC-09) | Data tier operations role owns data network records per mode. Tenant scope travels on each query, queue message, and cache entry |
| External provider calls exit through a controlled egress path with a per-integration record | TZ-08 External providers (BC-11, BC-12, BC-13) | Integration duty owner per INT row owns the egress record. Egress destinations, ports, and certificate duties stay Unknown per provider contract |
| Site edge traffic exits a tenant site toward the device gateway endpoints and toward zero data tier endpoint | TZ-04 Kiosk and vendor hardware to TZ-05 Device gateway (BC-06, BC-07) | Site record owns site network values. Controller certificates bind each controller to one tenant, one facility, and an enumerated locker set |

Writers state one egress rule: each egress path records source zone, destination, protocol, duty holder role, and review date. An egress path with zero record fails landing zone review.

### 6.3 Identity boundaries per environment

Writers state four identity rules Proposed. A12 owns each rule with A16.

1. **Per-environment workload identity.** Each environment holds distinct workload identities per tier. A credential from a non-production environment authenticates zero production workload. A production credential authenticates zero non-production workload.
2. **Human administration separation.** Human platform administration uses named accounts per environment with multi-factor authentication where the identity contract in ARCH-TRUST BC-01 to BC-03 requires a step-up. Break-glass access records a named approver, a UTC date, and a reason in the canonical decision log. Break-glass procedure values stay Unknown.
3. **Tenant identity separation.** Tenant user identity sits apart from platform administration identity. A tenant scope check at BC-10 governs each tenant-scoped route. Platform tenant administration uses a platform scope with an audit record.
4. **Secret custody separation.** Secret material sits in a secret store per environment under logical names from ARCH-DEPLOY Section 7. Documents, logs, and responses carry zero secret values. The Phase 13 secrets and supply chain document carries rotation, signing, and supply chain duties in words at integration.

## 7. Open decisions carried by this document

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Primary provider and mode ruling DEC-P00-03 with a dated vendor check per Table 2 row | Sponsor and product owner with system architect | Sections 3 to 6 provider and boundary values |
| 2 | Region shortlist, data residency values, and backup location per segment | A13 with A16 and A9 input | Landing zone region records and transfer maps |
| 3 | TimescaleDB extension availability and RabbitMQ service fit per candidate | A16 with A9 and A11 input | Table 2 TimescaleDB and RabbitMQ rows |
| 4 | Egress pricing record and exit cost record with workload volumes | A15 with A16 | Table 2 egress row and capacity model |
| 5 | Failure domain counts, replica counts, and zone counts per mode | A16 with A15 | ARCH-DEPLOY Section 3 counts |
| 6 | Secret store product per environment and identity adapter per provider | A16 with A12 | Section 6.3 values and Section 4 identity rule |
| 7 | Portability exceptions per proprietary surface | A12 with A16 | Section 4 exception records |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark each target rule in this document Proposed and claim validation for zero target rule.

## 8. Traceability and status note

Writers trace the verified absence rows to tracked-tree searches at the front matter commit in Section 2. Writers trace the dual-mode topology and duty split to ARCH-DEPLOY Sections 2, 3, and 8. Writers trace trust zones TZ-01 to TZ-08 and crossings BC-01 to BC-13 to ARCH-TRUST Sections 2 and 3. Writers trace the open provider decision to DEC-P00-03, contradiction C-06, and ADR-018. Writers trace tenant-scope backup duties to ARCH-TRUST Section 6 and ARCH-DEPLOY Section 8. Writers claim zero cloud operation, zero cluster operation, and zero container operation from a citation.

Writers mark this document Proposed at issue on 2026-12-15, with Verified status for Table 1 absence rows. Test evidence for this document: none. Approval record: none. Approver: Unknown.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect | Initial Phase 13 draft OPS-INFRA: verified absence table, AWS and GCP candidate comparison under DEC-P00-03, portability rules, ARCH-DEPLOY topology pointer, and Proposed landing zone duties |  |
