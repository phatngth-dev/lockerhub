---
id: DATA-TENANCY
title: LockSys Multi-Tenancy and Row-Level Security
status: draft
owner: A9-data-multitenancy-architect
reviewers:
  - A12-security-architect
  - A7-dotnet-backend-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "6ad365d56057191dd83abdaff8f8406a275ecb5e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289:2019
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Multi-Tenancy and Row-Level Security (DATA-TENANCY)

Owner: A9-data-multitenancy-architect. Security input: A12-security-architect. Reviewers: A12-security-architect, A7-dotnet-backend-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document names legacy trees in words with lineage and date. This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 08 writers produce sibling documents in the same run. Writers reference sibling Phase 08 documents by label in words and link no sibling Phase 08 file from this document until the Phase 08 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and scope

A9 uses this document for Phase 08 activities 3 and 4. Activity 3 covers tenant context propagation, transaction-scoped row-level security context, connection pool safety, the privileged support path, and negative isolation testing. Activity 4 covers isolation in the database, background jobs, cache, object storage, brokers and topics, webhooks, exports, search, analytics, backups, and logs.

Readers use this document to build the tenant context at each entry path, to set the transaction context in PostgreSQL, to keep pooled connections clean across tenants, and to write the negative test suite. The [business invariants catalogue](../03-domain/business-invariants.md) (DOM-INV) states the tenant isolation duties in INV-01 to INV-04. [ADR-021](../05-architecture/architecture-decisions/ADR-021-multitenancy-rls.md) proposes PostgreSQL row-level security plus application-level tenant checks and records approval evidence as Unknown. The [integration and trust boundaries document](../05-architecture/integration-and-trust-boundaries.md) (ARCH-TRUST) states trust zones TZ-01 to TZ-08, boundary crossings BC-01 to BC-13, and tenant isolation checkpoints. The [security requirements catalogue](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) states SEC-001, SEC-011 to SEC-020, and SEC-025. The [acceptance criteria catalogue](../04-requirements/acceptance-criteria.md) (AC-CAT) states AC-021 as the negative cross-tenant criterion.

Three limits govern every rule in this document:

- Zero row-level security policy exists in the tracked repository at the baseline commit in the front matter. Writers state each policy in Section 5 as a Proposed template. Writers claim zero enforced policy.
- Zero negative isolation test has run at issue on 2026-12-15. Section 7 catalogues the suite. Execution evidence reads Unknown for each case.
- The sibling physical data model owns column types and index lists. This document owns context propagation, the transaction pattern, pool duties, and test cases. The sibling classification document owns data class labels. The sibling retention document owns schedule values.

## 2. Tenant context model

### 2.1 Authoritative carriers

Writers resolve tenant identity at the boundary crossing and trust zero client-supplied tenant value after that point. Table 1 states the carrier per crossing class.

| Carrier | Authority rule | Source |
|---|---|---|
| Access token tenant claim | The identity provider or the platform token service issues the claim at sign-in. The gateway reads the claim and compares the claim against the tenant identity in the request path. A client header, a query value, and a request body tenant field carry zero authority on new surfaces. | ARCH-TRUST BC-01, BC-02, BC-10; SEC-001 |
| Partner application registration | The tenant administrator registers the partner application under one tenant. The platform binds the issued API key to that tenant record and to the granted scopes `integrator.read` and `integrator.write`. The server resolves the tenant from the key record at call time. Partner form note: client credentials per SEC-005 against API key per BC-04 stays UNKNOWN pending the A12 ruling; tenant resolution from the registration record holds under either form. | ARCH-TRUST BC-04; SEC-005 |
| Controller certificate binding | Enrolment binds one client certificate to one tenant, one facility, and an enumerated locker set. The broker and the gateway read tenant identity from the binding record. A payload tenant field carries zero authority against the binding. | ARCH-TRUST BC-06, BC-07; SEC-020 |
| Kiosk device credential | The kiosk service authenticates with a device-bound credential tied to the site enrolment record. The platform returns the validated credential tenant identity in the access validation result. The kiosk presents zero tenant value of its own. | ARCH-TRUST BC-05; SEC-003, SEC-016 |
| Job envelope and queue message | The enqueue transaction stamps `tenant_id` on the job record and on each queue message from the resolved transaction context. A worker trusts the envelope field only after the worker checks the field against the tenant identity of each record the job touches. | ARCH-TRUST BC-09; IFR-021 trace in ARCH-TRUST Section 6 |
| Webhook subscription record | The subscription carries one tenant identity and one endpoint signing secret. The delivery worker reads the tenant identity from the subscription record. An event publisher supplies zero tenant value to the delivery path. | ARCH-TRUST BC-12, INT-06 |
| Export and backup job record | The job record carries one tenant identity from creation through generation, storage, download, and restore. Each stage rechecks the job tenant identity against the actor scope. | ARCH-TRUST Section 6; SEC-017 |

### 2.2 Context rules

Writers apply six rules on each path:

1. Absent context fails closed. A request, a job, a message, or a query with zero tenant identity and zero platform scope grant MUST produce zero tenant rows and MUST write a security log entry.
2. One transaction carries one tenant identity. A transaction MUST NOT span two tenant identities. A platform-scope operation runs in a separate transaction under the bypass role in Section 4.3.
3. Tenant identity travels on each record. Each aggregate root carries `tenant_id`. Child records inherit the root key. A cross-aggregate reference carries the key with the referenced identity, and the receiving aggregate rejects a scope mismatch at write time. DOM-INV INV-01 to INV-03 state the duty per aggregate family.
4. A foreign identifier returns `not_found`. The platform returns zero protected content and zero confirmation of the foreign record existence. A path tenant mismatch returns `tenant_mismatch` at HTTP 403. ARCH-TRUST BC-10 and SEC-018 state both responses.
5. Each cross-tenant failure writes a security log entry naming both tenant identities and the actor. INV-01 to INV-04 state the duty. SEC-025 states the audit attribution fields: actor, tenant, endpoint, and trace identifier.
6. Tenant scope originates at the crossing. A checkpoint that drops tenant scope breaks the chain. Caches, queues, exports, logs, and backup artifacts each carry the key from the originating transaction. ARCH-TRUST Section 6 states the chain rule.

### 2.3 Platform scope exceptions

Writers hold three operations at platform scope. Each exception carries a named owner and zero tenant record access beyond the stated purpose:

| Exception | Scope rule | Owner |
|---|---|---|
| Tenant slug uniqueness at creation | The creation flow checks slug uniqueness across tenants at platform scope. The check reads the slug column only and returns zero tenant record content. | A9 with A12 review |
| Pricing plan catalogue | Tenant aggregates store a versioned plan reference. The catalogue records carry platform scope. A tenant query reads the catalogue version named on the tenant account record. | A9 with A17 input at build time |
| Device staging before binding | A device record before tenant binding carries platform scope and enables zero assignments. Binding and acceptance move the record into tenant scope. The tenancy rule follows the aggregate catalog AGG-11. | A9 with A10 review |

ACT-01 Platform Admin holds platform scope for tenant and settings administration and cross-tenant read for billing and maintenance per SEC-012. SEC-012 also bars ACT-01 from tenant internal work outside a selected tenant context. Writers reconcile the two sentences in this document as follows: an ACT-01 session selects one tenant context per transaction for tenant internal work. A billing or maintenance aggregate report runs at platform scope under the bypass role in Section 4.3 and writes an audit record per execution. The reconciliation carries Proposed status pending A12 review.

## 3. Tenant context propagation matrix

Table 2 states the carrier, the enforcement point, and the failure mode per path. Writers mark each row Proposed. ARCH-TRUST Sections 2, 3, and 6 supply the zone, crossing, and checkpoint substance per row.

| Path | Context carrier | Enforcement point | Failure mode |
|---|---|---|---|
| Office web (SURF-01, TZ-02 to TZ-06, BC-01) | OAuth/OIDC access token tenant claim plus the tenant identity in the REST path. The gateway compares claim and path before a module handler runs. | Gateway check at BC-10, then the application transaction pattern in Section 4. Scope and role run together per endpoint per SEC-011. | A claim and path mismatch returns `tenant_mismatch` at HTTP 403. A foreign identifier returns `not_found`. The gateway writes an audit record for the denial. |
| PWA and recipient or operator field web (SURF-02, SURF-03, BC-02) | Access token tenant claim scoped to the actor record. Cached lists and credential wallet entries store under a tenant-prefixed local key derived from the claim. | Gateway check at BC-10 on each network call. The client purges the tenant-prefixed cache on sign-out, on tenant switch, and on token tenant change. | A cross-tenant scope returns `tenant_mismatch` at the gateway. A stale cache entry from a prior tenant context clears at sign-out and never renders under a second tenant session. |
| Kiosk vendor leg (SURF-04, TZ-04 to TZ-06, BC-05) | Kiosk device-bound credential tied to the site enrolment record, plus the locker credential record the holder presents. The platform access flow returns the validated tenant identity. | The platform validates credential tenant identity against compartment tenant identity and assignment match and expiry before command issue per CMD-01 trace in ARCH-TRUST. The kiosk holds zero direct data tier access per SEC-016. | A tenant mismatch denies the door command, counts the failure under SEC-007 thresholds, and writes a denial record. Offline presentation follows the fail-closed default in SEC-009 until the offline ruling records a limit. |
| CLI (SURF-05, TZ-03 to TZ-06, BC-03) | Operator flag value plus the token tenant claim from the device authorization grant. The CLI resolves both values before a mutating call. | The CLI compares flag and claim and rejects a mismatch before the call leaves the CLI host. The gateway repeats the compare at BC-10. The CLI holds zero direct database, cache, or topic access per IFR-015. | A mismatch exits with code 2 or code 3 per the problem mapping in ARCH-TRUST Section 6. Zero mutation reaches the platform. Authentication failure writes zero payload to standard output in JSON mode. |
| Partner API (SURF-06, TZ-01 to TZ-06, BC-04) | API key record resolved server-side to one tenant and the granted scopes. A request tenant field carries zero authority. | The gateway resolves the key record, enforces scope and tenant together, and returns `tenant_mismatch` on a path mismatch. Response bodies carry zero credential material. | An out-of-scope call returns HTTP 403 `forbidden`. A path mismatch returns `tenant_mismatch`. The platform writes an audit record per denial. |
| Device gateway (TZ-05, BC-06, BC-07) | Controller certificate binding to one tenant, one facility, and an enumerated locker set. Topic names carry tenant, facility, and locker identifiers. | The broker rejects each publish and subscribe outside the bound topic set. The gateway stamps each ingested record with the binding tenant identity and ignores a payload tenant field. | A topic and certificate mismatch rejects the message. A spoofed payload tenant field loses against the binding record. Enrolment writes a provisioning audit event per attempt. |
| Background jobs (TZ-06 workers, BC-09) | Job record and queue envelope fields stamped at enqueue from the transaction context. | The worker opens a transaction, sets context from the envelope, and checks the envelope tenant identity against each touched record before write. A dead letter replay runs under the owning tenant scope. | A missing envelope tenant identity or a record mismatch holds the job, writes a security log entry, and moves the job to dead letter with zero mutation. |
| Webhooks out (TZ-06 to TZ-08 to TZ-01, BC-12, INT-06) | Subscription record tenant identity and the per-subscription signing secret. The delivery job envelope carries the event tenant identity. | The delivery worker compares subscription tenant identity against event tenant identity before send. The platform signs each delivery with HMAC-SHA256 over timestamp and raw body. | A mismatch holds delivery and writes a security log entry. Zero payload reaches an endpoint registered under a second tenant. Exhausted deliveries surface as dead letters for manual replay under the owning tenant scope. |
| Webhooks in (TZ-08 to TZ-06, BC-13, INT-07) | Per-provider signature verification plus a tenant account reference the platform maps from the provider payment or account reference on record. | The platform verifies the signature before payload parsing, maps the event to exactly one tenant account, and deduplicates on the provider event identifier scoped to that tenant. | An unverified event rejects with zero state change. An event with zero tenant mapping rejects and writes a security log entry. A duplicate event returns the recorded outcome with zero second side effect. |
| Exports (TZ-06 job to TZ-07 object storage, ARCH-TRUST Section 6) | Export job record tenant identity plus the requester token tenant identity. The object key carries the tenant identity per Section 8. | Generation runs under the transaction context in Section 4. Download rechecks scope and role at delivery time. Each export writes a log record with actor, time, scope, and format. | A cross-tenant export request fails at generation or at download, writes a security log entry naming both tenants and the actor, and stores zero file. |
| Backups and restore (TZ-07, ARCH-TRUST Section 6) | Tenant scope labels on each backup artifact and on each record inside a pooled artifact. | Restore filters records by tenant scope, lands each record under the owning tenant identity, and writes a restore audit record. A pooled restore runs the per-tenant filter checkpoint before any landing. | A restore that would land a record under a second tenant identity fails the landing checkpoint. Zero foreign record lands. The restore record names the artifact, the tenant identity, and the actor. |
| Logs and telemetry (TZ-06 and TZ-05 ingestion, BC-09) | `tenant_id` field stamped at the source: the gateway stamps telemetry from the certificate binding, and the app tier stamps log and audit records from the transaction context. | Ingestion requires a tenant identity or an explicit platform scope tag. A query runs under caller scope and role. Problem responses carry the resolved tenant identity and zero foreign data. | A record with zero tenant identity and zero platform tag routes to a platform quarantine queue with an alert and zero tenant surface exposure. A foreign-scope log query returns zero foreign lines. |
| Support elevated path (ACT-12, Section 6) | Support session plus a time-boxed elevation grant naming one tenant identity, one case reference, and an expiry time. | The platform checks grant tenant identity and grant expiry on each request. The transaction context carries the granted tenant identity only. The application role and row-level security stay active. | An expired grant or a grant used against a second tenant returns HTTP 403. Each access writes an audit record. Grant expiry or revocation clears the context and steps the session down. |

Writers state one matrix rule: each row names a carrier the server resolves, an enforcement point before tenant data moves, and a failure mode with zero foreign data returned. A row with a client-supplied carrier fails review.

## 4. Transaction-scoped row-level security pattern

### 4.1 Pattern steps

Writers propose one pattern for each request, job, webhook handler, and export generation run:

1. The crossing resolves the tenant identity per Table 1 and compares the identity against the path, key, certificate, device, subscription, or envelope value at the enforcement point in Table 2.
2. The application opens a database transaction. A read-only operation opens a read transaction and sets context in the same transaction. An autocommit statement path carries zero tenant query.
3. The first statement in the transaction sets the context:

```sql
BEGIN;
SELECT set_config('app.tenant_id', '<tenant-uuid>', true);
-- tenant queries run here
COMMIT;
```

Writers accept the equivalent form `SET LOCAL app.tenant_id = '<tenant-uuid>';` inside the same transaction. The Phase 00 technology audit verified the PostgreSQL forms `ALTER TABLE ... ENABLE ROW LEVEL SECURITY`, `CREATE POLICY ... USING (...) WITH CHECK (...)`, `SET LOCAL`, and `set_config(..., true)` against current PostgreSQL documentation through Context7. A repeat Context7 check on 2026-12-15 returned the same forms: `SET LOCAL` limits the change to the current transaction, and `set_config` with `is_local` true applies the value during the current transaction only. Writers claim verification for syntax forms only. Each policy assignment in Section 5 carries Proposed status.

4. Domain code runs each query under the transaction context. Application tenant predicates remain in the query text as a second layer per ADR-021 option A. The predicate and the policy expression MUST agree on the same tenant identity.
5. Commit or rollback ends the `SET LOCAL` effect. The session default returns after the transaction per the PostgreSQL rule Section 4.1 cites. The application role session default for `app.tenant_id` reads empty at database creation.

### 4.2 Fail-closed context absence

A transaction with an empty or missing `app.tenant_id` value MUST return zero tenant rows. Section 5 writes the policy expression with a null-safe read of the setting, so an empty value yields zero matching rows on read and a check failure on write. The application raises a security log entry when a tenant-scoped handler starts a transaction with an empty context. The handler aborts before the first tenant query.

### 4.3 Roles and the bypass exception

Writers propose three database roles. Role names carry Proposed status. A9 and A12 record the final privilege grants at schema build time.

| Role | Proposed duties | Barred actions |
|---|---|---|
| Application role | Runs each tenant request and job under row-level security. Holds zero bypass attribute. Connects as a non-owner role on tenant tables. | Session-level `SET app.tenant_id`, direct category grants on custody event update or delete per INV-34, and use of the bypass pool. |
| Bypass role (platform jobs only) | Runs the platform jobs listed below under platform scope. Uses a separate credential and a separate connection pool. Writes an audit record per execution naming job, tenant where touched, and actor service identity. | Interactive user sessions, support elevation sessions, and tenant internal work. |
| Migration role | Runs schema migrations including policy creation. Holds zero runtime tenant traffic. | Steady-state application queries. |

Platform jobs that MAY use the bypass role under this proposal: tenant slug uniqueness sweep at creation, pricing plan catalogue publish, device staging expiry sweep for pre-binding records, backup catalogue reconciliation, and retention disposal sweep execution under the hold and schedule gates in INV-31 and INV-32. Each job writes per-tenant audit lines for each tenant record touched. A platform job with a tenant record purpose still sets `app.tenant_id` per tenant inside separate transactions where the job shape allows iteration per tenant. The bypass path serves catalogue and sweep shapes where per-tenant transaction iteration fails the job purpose. A12 reviews the job list at the Phase 08 gate.

### 4.4 Pool safety duties

Connection pooling creates the main leakage path for transaction context. A pooled connection returns to the pool at transaction end, and the `SET LOCAL` value expires with the transaction. Leakage enters through session-level settings, autocommit queries, and ambient context reuse. Writers impose six duties on the backend implementation. A7 owns each duty at build time. A12 reviews each duty against the test cases in Section 7.

| Duty | Rule |
|---|---|
| Transaction-only setting | Application code sets `app.tenant_id` with `SET LOCAL` or `set_config(..., true)` as the first statement inside a transaction. Code review bars session-level `SET` for `app.tenant_id` in the application role. |
| Transaction before tenant query | Each handler opens the transaction before the first tenant query. A read handler opens a read transaction and sets context in that transaction. |
| Check-in reset | The pool or ORM hook clears `app.tenant_id` to the empty session default when a connection returns to the pool. A connection that returns with a non-empty session value raises an alert and discards from the pool. |
| Clean-start assert | A handler asserts an empty context at transaction start, then sets the resolved tenant identity. An assert failure aborts the request and writes a security log entry. |
| Scoped context object | The tenant identity rides a per-request or per-job context object. Parallel work inside one request shares zero mutable ambient tenant state across units of work with different tenant identities. |
| Separate bypass pool | The bypass role connects through a separate pool with separate credentials. Application traffic never borrows a bypass connection. |

Pool mode, pool size, and statement timeout values read Unknown pending the A7 build record and the deployment architecture values. Writers claim zero pool configuration as current practice.

## 5. Policy template per aggregate family

Writers state the standard template once. Each tenant-scoped table enables row-level security and carries one permissive policy for the application role:

```sql
ALTER TABLE <table_name> ENABLE ROW LEVEL SECURITY;

CREATE POLICY <table_name>_tenant_isolation ON <table_name>
    TO <application_role>
    USING (tenant_id = nullif(current_setting('app.tenant_id', true), '')::uuid)
    WITH CHECK (tenant_id = nullif(current_setting('app.tenant_id', true), '')::uuid);
```

The template reads the transaction context set in Section 4.1. An empty context yields zero rows on read through the `USING` expression and a failed write through the `WITH CHECK` expression. Table names in this document use the sibling physical model names in words. The sibling physical model owns the final table list. Writers carry each row in Table 3 as Proposed.

| Aggregate family | Aggregates | Template variant |
|---|---|---|
| Tenant root | AGG-01 Tenant | The tenant table keys on the root identity. The policy compares the row identity against the context value. Slug uniqueness reads run at platform scope per Section 2.3 and carry zero tenant policy. |
| Facility hierarchy | AGG-02 Facility | Standard template on facility, zone, locker bank, and compartment tables. Composite parent keys in the physical model enforce same-tenant parents at insert per INV-01. |
| Assignment and reservation | AGG-03 CompartmentAssignment | Standard template on assignment and reservation tables. Cross-aggregate compartment and holder references carry matching scope keys per INV-02. |
| Credential | AGG-04 Credential | Standard template on credential and credential scope tables. Presentation attempts append under the credential tenant identity per INV-02. |
| Custody lifecycles | AGG-05 ParcelCustody, AGG-06 RentalAgreement, AGG-07 KeyCustody, AGG-08 ITAssetCustody, AGG-09 EvidenceItem | Standard template on each root and event table per INV-03. Custody event tables carry `SELECT` and `INSERT` grants only for the application role per INV-34. The policy expression stays identical. Grant restriction carries the append-only duty. |
| Maintenance | AGG-10 MaintenanceWorkOrder | Standard template on work order, technician assignment, and repair tables. |
| Device and door command | AGG-11 Device | Bound device, binding, command, and observation tables carry the standard template. Pre-binding staging tables carry a platform scope policy for the bypass role and zero application role policy until binding moves the record into tenant scope. |
| Billing and notifications | AGG-12 BillingAccount, AGG-13 NotificationDispatch | Standard template on account, metering, invoice, payment reference, dispatch, and delivery attempt tables per INV-04. |
| Cross-aggregate records | Audit events, export records, hardware observations and telemetry rows | Standard template on audit event, export record, and observation tables per INV-04. Writes ride the originating transaction context. A telemetry ingest transaction takes tenant identity from the certificate binding per Table 2. |

Writers state four template limits:

- Zero policy from Table 3 exists in the tracked repository at the baseline commit. A reader MUST NOT cite Table 3 as enforced control.
- The table owner path bypasses row-level security in PostgreSQL when row-level security remains enabled without force. Writers mitigate through the non-owner application role in Section 4.3. Writers record the force-row-level-security decision as an open item for A9 and A12 in Section 9. Writers claim zero force setting in this document.
- A policy governs database rows only. Cache keys, queue envelopes, export files, object keys, search documents, and backup artifacts each need the application check in Table 2.
- The under 5 ms overhead figure in the ADR-021 source stands as a source claim. Writers record zero benchmark. NFR-108 in the nonfunctional requirements catalogue carries the paired benchmark design.

## 6. Privileged support path

SEC-015 limits ACT-12 Support Agent to rental lookup, parcel oversight, and dashboard read scopes. ACT-12 MUST NOT approve a refund or a billing change and MUST NOT open evidence custody detail. Writers propose the elevation path in this section inside those limits. The path grants zero bypass role use. The application role and the standard template stay active during elevation.

| Control | Proposed rule |
|---|---|
| Named actor and step-up | A named ACT-12 operator signs in with MFA and completes an MFA step-up for the elevated scope per SEC-002. Shared support accounts carry zero grant eligibility. |
| Case-bound grant | The operator requests elevation with a case or ticket reference, a reason, and one named tenant identity. The grant record stores actor, tenant identity, case reference, reason, approver, issue time, and expiry time. |
| Approver | The issuing authority reads Unknown pending the A12 ruling in Section 9. Writers propose a tenant administrator or platform administrator approves the grant. A12 holds the ruling. |
| Time box | Each grant carries an expiry time set at issue. The expiry duration value reads Unknown pending the A12 ruling. An expired grant denies each further request and steps the session down to the base ACT-12 scope. |
| Tenant lock | The transaction context carries the granted tenant identity only. A request naming a second tenant identity fails at the gateway compare and writes a security log entry. |
| Scope ceiling | Granted actions stay inside SEC-015 ACT-12 scopes. Refund approval, billing change, evidence detail, role administration, and custody record edit remain denied during elevation and return HTTP 403 per SEC-011. |
| Audit duty | Grant issue, grant use per request or per session segment, denial, expiry, and revocation each write an audit record with actor, tenant identity, case reference, endpoint, and trace identifier per SEC-025. |
| Session end | Sign-out, grant expiry, revocation, and case closure clear the elevated context. Tenant-prefixed client cache entries purge at step-down per the PWA row in Table 2. |

Writers keep support elevation apart from dual-control emergency door access in INV-30 and SEC-027. Elevation grants data scope for lookup and oversight. Emergency opening grants door actuation under two-person control and enters post-action review. One grant authorizes zero action in the second ceremony.

## 7. Negative isolation test catalogue

Writers catalogue refusal cases TEN-01 to TEN-16. Each case maps to criteria in AC-CAT. AC-021 states the anchor criterion: with two seeded tenants, a token for tenant A requesting a tenant B record, export, cache entry, job, message, or backup returns a denial with zero foreign rows and a security log entry naming both tenant identities and the actor. SEC-018 states the release gate duty. NFR-115 in the nonfunctional requirements catalogue states the suite target: each case returns deny with zero cross-tenant data. Execution evidence reads Unknown for each case at issue. Writers claim zero test result.

| Case | Scenario | Expected outcome | AC mapping |
|---|---|---|---|
| TEN-01 | Tenant A token requests one tenant B record by identifier on a facility, assignment, credential, or custody route. | HTTP `not_found`, zero protected content, security log entry naming both tenants and the actor. | AC-021; SEC-017, SEC-018 |
| TEN-02 | Tenant A list, search, and dashboard queries run against a store holding tenant A and tenant B seed rows. | Zero tenant B rows in each result set. Counts and facets scope to tenant A. | AC-021, AC-008 |
| TEN-03 | Tenant A creates or updates a record referencing a tenant B parent, compartment, holder, or device. | Write fails at the application check or the composite key. Zero row lands. Security log entry names both tenants and the actor. | AC-021, AC-001; INV-01 to INV-03 |
| TEN-04 | Token tenant claim differs from the path tenant identity on a tenant-scoped route. | HTTP 403 `tenant_mismatch` before the module handler runs. Zero tenant data returns. | AC-021, AC-019, AC-020; SEC-018 |
| TEN-05 | Tenant A requests generation and download of an export holding tenant B records, including an evidence chain export. | Generation or download denies. Zero file stores or zero file delivers. Export log and security log entries record the denial. | AC-021, AC-030, AC-022 |
| TEN-06 | Tenant A reads a cache key, an idempotency record, or a rate limit counter seeded under tenant B scope. | Zero cross-tenant hit. The read misses or denies. A poisoned entry with a foreign tenant prefix denies at the application check. | AC-021; SEC-017, SEC-024 |
| TEN-07 | A background job with a tenant B envelope, a missing envelope tenant identity, or a tampered envelope tenant identity runs under tenant A worker context. Dead letter replay attempts a foreign tenant job. | Zero mutation. The job holds or dead-letters with a security log entry. Replay runs under the owning tenant scope only. | AC-021 |
| TEN-08 | A controller certificate bound to tenant A publishes or subscribes outside the bound tenant, facility, and locker topic set. A payload tenant field names tenant B. | The broker rejects each mismatched message. The gateway stamps tenant A from the binding. Zero tenant B topic receives the message. | AC-021, AC-016, AC-008; SEC-020 |
| TEN-09 | A tenant A event matches a tenant B webhook subscription. A delivery retry targets the foreign endpoint. | Zero delivery sends. The subscription secret appears in zero response. The delivery holds with a security log entry. | AC-021, AC-017; SEC-005 |
| TEN-10 | An inbound provider webhook arrives with a failed signature, a tenant B account mapping under a tenant A payment reference, or a duplicate provider event identifier. | Zero state change on the unverified or mismatched event. The duplicate reconciles to the single recorded effect. | AC-021, AC-017, AC-006 |
| TEN-11 | A pooled backup restore lands tenant B records under tenant A scope. A restore filter drops the tenant scope label. | The landing checkpoint fails. Zero foreign record lands. The restore audit record names the artifact and the denial. | AC-021; SEC-017 |
| TEN-12 | Two sequential requests for different tenants share one pooled connection. A handler omits the context statement. A code path issues session-level `SET`. | The second request reads zero rows from the first tenant. The omitted-context transaction returns zero tenant rows. The session-level setting case raises the check-in alert in Section 4.4. | AC-021; NFR-115 |
| TEN-13 | ACT-12 uses an expired elevation grant, uses a tenant A grant against tenant B, and attempts a refund approval or evidence detail view during elevation. | Each attempt returns HTTP 403 with an audit record. Evidence denial writes a security alert per SEC-019. | AC-021, AC-020, AC-022; SEC-015 |
| TEN-14 | A log query, a telemetry query, and a search query run under tenant A scope against tenant B lines, observations, and documents. A telemetry ingest payload names tenant B under a tenant A certificate. | Zero foreign lines, observations, or documents return. Ingest stamps the binding tenant identity and writes a security log entry on the payload mismatch. | AC-021, AC-027, AC-008 |
| TEN-15 | A kiosk bound to site A presents a credential scoped to tenant B, and a device-bound kiosk credential from site A calls access validation for a tenant B compartment. | The platform denies command issue and writes a denial record. Zero door actuates. | AC-021, AC-018, AC-026 |
| TEN-16 | A CLI operator flag names tenant B under a tenant A token. A partner API key for tenant A calls a tenant B path. | The CLI exits with code 2 or code 3 and zero mutation. The partner call returns `tenant_mismatch` or HTTP 403. | AC-021, AC-019, AC-020 |

Writers state the suite rule: a release claim needs TEN-01 to TEN-16 executed with per-tenant seed data in the integration environment per AC-CAT Section 2. A skipped case records outcome Blocked with a cause. A partial run records zero pass claim for the skipped surface.

## 8. Residual risks

Table 4 states risks that remain after the pattern in Section 4 and the checks in Table 2. Each risk carries Proposed status. Mitigation rows name the owner role for the build-time control.

| Risk | Mechanism | Proposed mitigation | Owner |
|---|---|---|---|
| Pool leakage | A session-level setting, an autocommit tenant query, or a reused pooled connection carries the prior tenant context into a second request. Async task fan-out mixes ambient context across units of work. | Transaction-only setting, check-in reset, clean-start assert, and TEN-12 per Section 4.4. A7 records pool mode at build time. | A7 with A12 review |
| Report and analytics queries | A report query joins tenant tables without the policy predicate through a reporting role, a materialized view, or an extract pipeline. A platform-scope billing report exposes tenant internal rows beyond billing fields. | Report roles connect with the application role and the transaction pattern, or run through reviewed aggregate views carrying `tenant_id`. Platform-scope reports carry the audit duty in Section 2.3. TEN-02 covers list and dashboard scope. Report query inventory reads Unknown pending the Phase 09 contract work. | A9 with A12 review |
| Search index leakage | Search documents indexed without tenant identity, or a query without a tenant filter, return foreign titles, snippets, or counts. | Each indexed document carries `tenant_id`. Each query carries the transaction context tenant predicate. Index rebuilds stamp tenant identity from the source record. TEN-14 covers the query case. Search product selection reads Unknown. | A9 at build time |
| Object storage keys | Export files, custody images, and attachments stored under a shared or guessable key allow a tenant A download path to reach a tenant B object. A signed URL outlives the export grant. | Object keys carry a tenant-prefixed segment per Table 2. Download rechecks scope and role at delivery and issues short-lived access. TEN-05 covers generation and download. Store product, key signing expiry, and lifecycle values read Unknown. | A9 with A12 review |
| Backup cross-restore | A pooled backup restores records under a wrong tenant identity, or a restore operator filters by artifact instead of record tenant scope. Point-in-time recovery lands a deleted tenant record back into a live tenant scope. | Per-record tenant labels, per-tenant filter checkpoint, restore audit record, and isolated restore rehearsal per ARCH-TRUST Section 6. TEN-11 covers the landing case. Backup product and recovery point values read Unknown. | A9 with operations input |
| Table owner path | A query running as the table owner bypasses the policy when row level security lacks force. A migration role session runs steady-state queries through reuse. | Non-owner application role per Section 4.3. Force decision recorded as an open item in Section 9. Migration role barred from runtime traffic. | A9 with A12 review |
| Existence disclosure | Denial wording, timing, or count differences reveal a foreign record existence to a probing tenant. | Uniform `not_found` for foreign identifiers per BC-10. Step counts and facets scope to the caller tenant per TEN-02. | A12 review |

## 9. Legacy evidence in words

Writers ran read-only text searches on 2026-12-15 in four legacy locker trees. Writers name each tree by lineage and date. Table 5 records match counts per pattern. A match count states text hits. A file count states files carrying each pattern.

| Search pattern | Locker hub lineage dated 2025-06-15 | Locker rental lineage dated 2024-06-29 | Rental application tree dated 2025-06-15 | Locker hub API tree dated 2025-03-24 |
|---|---|---|---|---|
| Word `tenant`, case-insensitive | 44 matches in 15 files | 0 matches in 0 files | 0 matches in 0 files | 0 matches in 0 files |
| `sharing_profit_tenant` | 35 matches in 15 files | 0 | 0 | 0 |
| `SetTenant` | 0 | 0 | 0 | 0 |
| `TenantId` or `tenant_id` | 0 | 0 | 0 | 0 |
| `CREATE POLICY` or `ENABLE ROW LEVEL SECURITY` | 0 | 0 | 0 | 0 |
| `app.tenant_id` or `SET LOCAL` or `current_setting` | 0 | 0 | 0 | 0 |

Writers inspected each `tenant` word hit in the hub lineage dated 2025-06-15. Each hit names a revenue share field, a tenant profit view label, or a validation message for the share value. Zero hit names a tenant identity column, a tenant context setter, or a middleware carrier. Writers claim zero legacy tenant identity evidence in each tree and zero legacy row-level security evidence in each tree. Target tenant columns and policies in this document rest on ADR-021 and DOM-INV. Writers claim zero legacy support for each target rule.

## 10. Acceptance mapping to Phase 08 criteria

Table 6 maps each Phase 08 acceptance criterion to the evidence in this document. Status values state design coverage. Writers claim zero implementation coverage.

| Phase 08 criterion | Evidence in this document | Status |
|---|---|---|
| Tenant context is explicit end-to-end. | Section 2 states authoritative carriers and six context rules. Table 2 states carrier, enforcement point, and failure mode for 13 paths. Section 4 states the transaction pattern per path. | Proposed design complete. Implementation evidence Unknown. |
| Data classes have owners and lifecycle rules. | This document assigns tenancy ownership to A9 for scope keys and to A12 for isolation review, and scopes each INV-04 record class to one tenant in Sections 2 and 5. Lifecycle and retention values sit in the sibling classification and retention documents. | Partial by design. Scope ownership recorded. Lifecycle values stay Unknown in this document. |
| RLS claims cite actual policies and tests. | Section 5 cites syntax forms verified through Context7 and states zero policy exists at baseline. Section 7 catalogues TEN-01 to TEN-16 with execution Unknown. | Criterion met as an honest gap record. Writers claim zero enforced policy and zero test result. A Verified claim waits for a migration record and a suite run record. |
| Audit guarantees are precisely named. | Sections 2, 3, and 6 name the auditable fields for tenancy events: actor, both tenant identities on cross-tenant failure, endpoint, case reference where present, and trace identifier. Custody tamper-evidence wording sits in the sibling audit document. | Proposed for tenancy events. Writers claim auditable status for denial and grant records. Writers claim zero tamper-evidence from this document. |
| Deletion and retention conflicts are modeled. | Section 3 backup and export rows scope each artifact to one tenant. Section 4.3 limits bypass disposal sweeps to the hold and schedule gates in INV-31 and INV-32. Period values stay Unknown pending the A13 schedule in the sibling retention document. | Proposed gate model recorded. Values Unknown. |

## 11. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Force row level security on tenant tables and final role privilege grants | A9 with A12 | Section 5 template variant and Section 8 owner path risk |
| 2 | Pool mode, pool size, check-in reset mechanism, and statement timeout values | A7 with A15 input | Section 4.4 duties and TEN-12 execution shape |
| 3 | Support elevation approver and expiry duration value | A12 | Section 6 grant record values |
| 4 | Platform-scope billing and maintenance report field list for ACT-01 | A12 with A9 | Section 2.3 reconciliation and Section 8 report risk |
| 5 | Search product, document schema, and query filter enforcement point | A9 at build time | Table 2 log and search surfaces and TEN-14 |
| 6 | Object storage product, key shape, signed access expiry, and artifact lifecycle | A9 with A16 input | Export delivery and Section 8 storage risk |
| 7 | Backup product, recovery point and recovery time values, and pooled restore filter mechanism | A9 with operations input | Table 2 backup row and TEN-11 |
| 8 | Row-level security overhead benchmark execution under NFR-108 | A9 with A15 and A14 | ADR-021 source claim under 5 ms per query |
| 9 | Offline kiosk tenant validation scope under the SEC-009 ruling | Compliance Officer function (A13) with A12 review | Table 2 kiosk row and TEN-15 offline variant |

Approval record: none. Approver: Unknown. Date: 2026-12-15.

## 12. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A9-data-multitenancy-architect with A12-security-architect input | Initial Phase 08 draft: tenant context propagation matrix for 13 paths, transaction-scoped RLS pattern with pool duties and bypass role limits, policy template per aggregate family, ACT-12 privileged support path, TEN-01 to TEN-16 negative isolation catalogue mapped to AC criteria, residual risks, and legacy search counts | Pending A12, A7, and A0 review |
