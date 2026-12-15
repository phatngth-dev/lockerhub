
= LockSys API and CLI Developer Guide (UG-DEVAPI)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: UG-DEVAPI - owner: A18-technical-documentation-engineer - status: draft - evidence status: proposed_]]

Owner: A18-technical-documentation-engineer with A7-dotnet-backend-architect backend input. Reviewers: A7-dotnet-backend-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This guide proves zero product implementation.

Zero live LockSys API serves requests at the baseline commit in the front matter. Zero CLI binary ships in the tracked repository at the same commit. Writers mark each contract, command, and example Proposed. An example in this guide shows shape for build and contract test planning. An example claims zero executed call and zero conformance result.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial, support, and release documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths and freeze details in the source freeze manifest. Writers cite zero archive paths in this guide.

== 1. Purpose and scope

A18 writes this guide for Phase 14 activity 5: the API and CLI integration guide with examples, changelog pointer, deprecation pointer, and compatibility policy. A7 carries backend input on request shapes, error handling, idempotency, and CLI behaviour.

Integrator developers use this guide to call the partner API. CLI operators and automation owners use this guide to run the `lockerhub` CLI. Test authors use this guide to plan contract tests against the published OpenAPI 3.1 document.

Writers take each normative rule from a confirmed companion document:

- The API guidelines (API-GUIDE) own GL-01 to GL-16: naming, pagination, filtering, sorting, errors, idempotency, correlation, retries, rate limits, compatibility, tenant scoping, audit, and client duties.
- The authentication, tenant propagation, and idempotency standard (API-AUTHIDEM) own the authentication rule per surface, token lifetime Unknown values, tenant propagation, and the stored response rule.
- The CLI architecture (CLI-ARCH) own the command pipeline, configuration precedence, output formats, safety rules, and exit codes.
- The CLI command catalog (CLI-CATALOG) own CLI-01 to CLI-21 with syntax, auth scope, safety flags, and sample output shapes.
- The partner API OpenAPI specification readme (API-OPENAPI-README) own the Proposed OpenAPI 3.1 contract, the generator rule, and the path to requirement mapping.

Writers state each scope name, path spelling, and field set as Proposed. Writers mark each numeric value in Section 10 Unknown where the companion documents fix zero value.

== 2. Getting started

=== 2.1 Choose the authentication rule for the surface

API-AUTHIDEM Table 1 binds one authentication rule to each surface. Table 1 in this guide restates the rule per developer surface. Readers open API-AUTHIDEM Section 2 for the governing text.

\_Table 1. Authentication per developer surface (Proposed)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Surface*], [*Grant and duty*], [*Trace*]), [Partner API integrator], [The integrator obtains a token under the client credentials grant with a narrow granted scope (`integrator.read` for reads, `integrator.write` for mutations). A tenant administrator grants scopes at application registration. The platform resolves tenant and scope from the registration record at call time.], [API-AUTHIDEM Section 2; API-OPENAPI-README Section 6], [Office web and operator field web human session], [The surface runs the Authorization Code flow with PKCE. The identity provider requires MFA for each office session and each elevated scope.], [API-AUTHIDEM Section 2], [CLI human operator], [The CLI runs the OAuth 2.0 device authorization grant and completes MFA in the browser. Section 8.1 states the step sequence.], [API-AUTHIDEM Section 2; CLI-ARCH Section 5.1], [CI service account], [The pipeline injects client identity and secret from the CI secret store. The CLI reads the values from the environment variables `LOCKERRHUB_CLIENT_ID` and `LOCKERRHUB_CLIENT_SECRET`. This guide states variable names only and states zero secret value. The CLI holds the token in memory for the process lifetime.], [API-AUTHIDEM Section 2; CLI-ARCH Section 5.2], [Kiosk service and device gateway], [The kiosk service authenticates with a device bound credential. Each controller authenticates to the broker with mutual TLS and one client certificate. Developer clients hold zero role in either leg.], [API-AUTHIDEM Section 2])]]

Writers record one contract conflict at issue. SEC-005 and the security design state the client credentials grant on the partner leg. The trust boundary catalogue states API key presentation on the same leg and holds key format, rotation, and session issuance Unknown. API-AUTHIDEM Sections 2 and 9 carry both statements as Proposed. A builder ships zero partner leg from either statement alone. A12 records the ruling in API-AUTHIDEM Section 10 item 2 with A11 input.

Writers record one placement conflict at issue. API-GUIDE GL-03 and GL-14 place each route under `/api/v1` with the tenant in the path. The partner API OpenAPI document carries a `/v1` server base with tenant scope from token claims in the current generator output. API-OPENAPI-README Sections 5 and 10 flag the conflict for an A11 ruling. This guide follows GL-03 and GL-14: base path `/api/v1`, tenant in path. A developer treats the OpenAPI server base spelling as Proposed pending the ruling.

Token lifetimes, refresh rotation rules, signing key rotation, and password hashing parameters read Unknown in API-AUTHIDEM Table 2 and API-GUIDE GL-15. The Security Engineer function approves each value with A12 review. Client builds wait for approved values. A developer invents zero local lifetime.

=== 2.2 Set the tenant scope

Each tenant scoped route carries the tenant in the path under `/api/v1/tenants/{tenantId}/...` (GL-14). The gateway compares the path `tenantId` against the token tenant claim before a module handler runs. A mismatch returns HTTP 403 with a `tenant_mismatch` problem. A resource identifier from a foreign tenant returns `not_found` under the caller tenant scope with zero protected content.

A client supplied tenant header, query value, or body field carries zero authority on tenant scoped calls (API-AUTHIDEM Section 2). Platform tenant administration routes name the tenant as the managed resource and require a platform scope (GL-14).

=== 2.3 Read the contract before the first call

The platform publishes one OpenAPI 3.1 document per major version and republishes the document with each release (API-ARCH Table 3 row V-2, in the API architecture). Contract tests fail the build on drift between service annotations and runtime behaviour.

Writers hold the current contract as Proposed in the partner API specification. Staff generate the file from `generate_spec.py` in the same folder as API-OPENAPI-README. Staff commit the generator change and the regenerated file in one change. A hand edit to the generated file counts as drift.

A developer fetches and inspects the contract through the CLI:

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("lockerhub contract openapi fetch --version v1 --file openapi-v1.json\nlockerhub contract openapi inspect --version v1 --path-prefix /tenants\nlockerhub contract schema diff openapi-v1.json openapi-v2.json", block: true)]]

CLI-14 to CLI-16 own the three commands. Each command holds Proposed status. Section 9 states the compatibility rule for contract changes.

=== 2.4 First call checklist

+ The developer obtains a token for the surface in Table 1 with the narrowest scope for the task.
+ The developer confirms the tenant identifier in the path against the token tenant claim.
+ The developer sends `Accept: application/json` and reads success bodies as JSON.
+ The developer sends field names in camelCase, identifiers as opaque strings, and timestamps in UTC ISO 8601 form with a `Z` suffix (GL-02). The server rejects offset-free timestamps on write endpoints.
+ The developer sends one `Idempotency-Key` value per business intent on each mutating call (Section 5).
+ The developer reads `traceId` from each response problem and quotes the value in each support case.

== 3. Core flows

Writers mark each flow in this section Proposed contract with base path `/api/v1`. Writers take field sets from the partner API schemas named in API-OPENAPI-README Section 8. Writers label each code block with a sample values statement. Sample identifiers carry a `sample-` prefix. Sample timestamps, UUIDs, and tokens show shape only. Sample values prove zero live record.

=== 3.1 Assign a compartment

The assignment flow creates one assignment record for one compartment and one holder. The client sends `POST /api/v1/tenants/{tenantId}/assignments` with an `Idempotency-Key` header (GL-09). The OpenAPI mapping traces the operation to IFR-001, IFR-004, IFR-007, IFR-008, and IFR-013.

Sample values in the request and response blocks in this section illustrate shape. Values carry sample labels in text and in identifier prefixes.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("POST /api/v1/tenants/sample-tenant-001/assignments HTTP/1.1\nHost: api.example.invalid\nAuthorization: Bearer sample-token-do-not-use\nContent-Type: application/json\nAccept: application/json\nIdempotency-Key: 11111111-2222-4333-8444-555555555555\n\n{\n  \"compartmentId\": \"sample-locker-1042\",\n  \"holderType\": \"customer\",\n  \"holderRef\": \"sample-holder-771\",\n  \"mode\": \"rental\",\n  \"windowStart\": \"2026-12-16T09:00:00Z\",\n  \"windowEnd\": \"2026-12-23T09:00:00Z\"\n}", block: true)]]

The request body carries the `AssignmentCreateRequest` fields. The contract requires `compartmentId`, `holderType`, and `holderRef` and `mode`. The contract lists `windowStart`, `windowEnd`, and `holdUntil` as optional fields. Status property values stay plain strings in the contract. The state model catalogues own each enum list.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("HTTP/1.1 201 Created\nContent-Type: application/json\nETag: \"sample-etag-01\"\nX-RateLimit-Limit: sample-limit-value\nX-RateLimit-Remaining: sample-remaining-value\nX-RateLimit-Reset: sample-reset-value\n\n{\n  \"id\": \"sample-assignment-881\",\n  \"tenantId\": \"sample-tenant-001\",\n  \"compartmentId\": \"sample-locker-1042\",\n  \"holderType\": \"customer\",\n  \"holderRef\": \"sample-holder-771\",\n  \"mode\": \"rental\",\n  \"status\": \"sample-status-value\",\n  \"windowStart\": \"2026-12-16T09:00:00Z\",\n  \"windowEnd\": \"2026-12-23T09:00:00Z\"\n}", block: true)]]

The response body carries the `Assignment` schema fields. The server returns an `ETag` header on the response for a mutable resource (GL-07). Rate limit header values read Unknown under GL-12. Section 7 states the client duty for each header.

The client reuses the same `Idempotency-Key` value across transport retries of the one intent. The server replays the stored response with `X-Idempotency-Replayed: true` for a repeated key with an identical body and changes zero state. Section 5 states the full rule.

The CLI reads assignment state through CLI-12: `lockerhub assignment lookup <lockerId>` or `lockerhub assignment lookup --rental <rentalId>` under tenant read scope (`assignment:read`). Support staff run the same lookup read-only. Section 8 groups CLI-01 to CLI-21.

=== 3.2 Revoke a credential

The revoke flow invalidates one credential and terminates sessions for the credential. The client sends `POST /api/v1/tenants/{tenantId}/credentials/{credentialId}/revoke` with an `Idempotency-Key` header. The OpenAPI mapping traces the operation to IFR-004, IFR-007, and IFR-013.

Sample values in the request and response blocks in this section illustrate shape.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("POST /api/v1/tenants/sample-tenant-001/credentials/sample-credential-5521/revoke HTTP/1.1\nHost: api.example.invalid\nAuthorization: Bearer sample-token-do-not-use\nContent-Type: application/json\nAccept: application/json\nIdempotency-Key: 22222222-3333-4444-8555-666666666666\n\n{\n  \"reason\": \"sample-reason-loss-report\"\n}", block: true)]]

The request body carries the optional `reason` field from `CredentialRevokeRequest`. The caller records the loss report reference or the issuer instruction reference in the reason text or in the case record that cites the trace identifier.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("HTTP/1.1 200 OK\nContent-Type: application/json\nX-RateLimit-Limit: sample-limit-value\nX-RateLimit-Remaining: sample-remaining-value\nX-RateLimit-Reset: sample-reset-value\n\n{\n  \"id\": \"sample-credential-5521\",\n  \"tenantId\": \"sample-tenant-001\",\n  \"holderType\": \"customer\",\n  \"holderRef\": \"sample-holder-771\",\n  \"credentialType\": \"sample-credential-type-value\",\n  \"status\": \"revoked\",\n  \"expiresAt\": \"2026-12-20T09:00:00Z\",\n  \"issuedBy\": \"sample-issuer-03\",\n  \"compartmentIds\": [\"sample-locker-1042\"]\n}", block: true)]]

The response body carries the `Credential` schema fields and zero credential material. The schema returns zero secret hash, zero raw PIN value, zero QR payload value, and zero biometric template reference (API-OPENAPI-README Section 8). The platform records revocation at once in the platform record and terminates active sessions for the credential. A replacement credential carries a new identity. The revoked credential holds zero reactivation path.

The CLI previews the revoke through CLI-13. A bare `lockerhub credential revoke <credentialId>` invocation renders a dry-run preview and sends zero request. The operator confirms with `--confirm <credentialId>` plus typed confirmation in an interactive terminal. Section 8.2 states the destructive rule.

=== 3.3 Export audit events

The audit flow gives an auditor or a support reader a tenant scoped record set for one window. The API read path lists audit events through `GET /api/v1/tenants/{tenantId}/audit-events` under cursor pagination (Section 4). The CLI writes the export file through CLI-17. Writers present the flow as one read path with two surfaces. Writers mark each surface Proposed.

Sample values in the request and response blocks in this section illustrate shape.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("GET /api/v1/tenants/sample-tenant-001/audit-events?limit=50&sort=-occurredAt HTTP/1.1\nHost: api.example.invalid\nAuthorization: Bearer sample-token-do-not-use\nAccept: application/json", block: true)]]

The client sends `limit` with a value at or below the 500 cap (GL-04). The client sends `sort` with a `-` prefix for descending order (GL-06). The contract publishes each sortable field and each default sort per list endpoint. The client follows `nextCursor` until `hasMore` equals false.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("HTTP/1.1 200 OK\nContent-Type: application/json\n\n{\n  \"data\": [\n    {\n      \"id\": \"sample-audit-90112\",\n      \"tenantId\": \"sample-tenant-001\",\n      \"actorType\": \"sample-actor-type-value\",\n      \"actorRef\": \"sample-actor-12\",\n      \"action\": \"credential.revoked\",\n      \"entityType\": \"credential\",\n      \"entityId\": \"sample-credential-5521\",\n      \"correlationId\": \"sample-correlation-441\",\n      \"occurredAt\": \"2026-12-15T08:12:00Z\"\n    }\n  ],\n  \"paging\": {\n    \"nextCursor\": \"sample-cursor-value\",\n    \"hasMore\": true,\n    \"limit\": 50\n  }\n}", block: true)]]

The response body carries a `data` array of `AuditEvent` records plus a `paging` envelope with `nextCursor`, `hasMore`, and `limit` (GL-04). Each record carries zero snapshot payload. Export generation and download recheck scope and role per tenant (API-ARCH Table 1 row 6).

The operator writes the same record set to a file through CLI-17:

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("lockerhub audit export --tenant sample-tenant-001 --from 2026-12-01T00:00:00Z --to 2026-12-15T23:59:59Z --file audit-dec-sample.json", block: true)]]

Sample values in the command block show shape. CLI-17 requires auditor or support read scope (`audit:export`). The export file carries zero credential value. The CLI prints the record count on stdout and the file path plus audit reference on stderr.

== 4. Pagination, filtering, and sorting

=== 4.1 Cursor pagination

Each list endpoint offers cursor pagination (GL-04). The client sends `cursor` and `limit` query parameters. The server returns a `data` array plus a `paging` envelope with `nextCursor`, `hasMore`, and `limit`. The client follows `nextCursor` until `hasMore` equals false.

Servers cap `limit` at 500 and reject a larger value with a `validation_failed` problem. Contract authors offer zero offset parameters in version 1 as a SHOULD rule. Offset page limits and maximum page depth read Unknown pending a recorded endpoint decision from A7 with A11 input.

Sample values in the request block in this section illustrate shape.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("GET /api/v1/tenants/sample-tenant-001/lockers?limit=50&cursor=sample-cursor-value HTTP/1.1\nHost: api.example.invalid\nAuthorization: Bearer sample-token-do-not-use\nAccept: application/json", block: true)]]

The CLI maps `--page-size` to `limit` and `--page-token` to `cursor` (GL-04 trace to IFR-017). The CLI exits 2 for a `--page-size` value above 500 and rejects numeric page selection as a usage error (CLI-ARCH Section 7). The `--all` flag follows each next page to the end and emits one payload.

=== 4.2 Filtering

Clients filter with named query parameters that mirror resource fields, for example `status=open` or `facilityId={facilityId}` (GL-05). Servers reject an unknown filter field and an unknown enum value with `validation_failed`. Contract authors publish each filter field and each accepted enum value in the OpenAPI 3.1 document.

=== 4.3 Sorting

Clients sort with a `sort` parameter with comma-separated field names and a `-` prefix for descending order, for example `sort=-createdAt` (GL-06). Servers reject an unknown sort field with `validation_failed`. Contract authors publish each sortable field in the OpenAPI 3.1 document and state the default sort per list endpoint in the contract.

== 5. Idempotency, correlation, and conditional updates

=== 5.1 Idempotency keys

Clients send an `Idempotency-Key` header on each POST create endpoint and on each POST action that creates a payment, a rental, a parcel, or a door command (GL-09). Servers scope each key to tenant, authenticated subject, and endpoint. Servers store the first response under the key.

A repeated key with an identical body replays the stored response with `X-Idempotency-Replayed: true`. A replay changes zero state. A repeated key with a different body returns HTTP 409 with an `idempotency_conflict` problem and zero state change.

The key retention window reads Unknown pending an A11 ruling with operations evidence. A developer stores each key value with the business intent record and reuses the value across retries of the one intent. A new business intent takes a new key value.

The CLI generates one UUID key per mutating invocation and reuses the key across transport retries inside the invocation (GL-09 trace to IFR-017). An operator passes `--idempotency-key <uuid>` for one deliberate replay. A matching replay prints the stored result with `replayed: true` and exits 6. Read rows send zero key (CLI-CATALOG Section 1).

=== 5.2 Correlation identifiers

Servers generate a `traceId` per request. Servers return the value in each problem extension member and in each audit record for the request (GL-10). Producers stamp each platform event with an `eventId`. Producers stamp each command with a `commandId`, an `idempotencyKey`, and a `correlationId`. Consumers join delayed acknowledgements and sensor reports on `correlationId`.

Clients may send a correlation value on a create call. The client supplied correlation header name reads Unknown pending the build record from A7. A developer quotes `traceId` and `correlationId` values in each support case and stores zero credential value beside either reference.

=== 5.3 Conditional updates with ETag

Servers return an `ETag` header on each GET, PUT, and PATCH response for a mutable resource (GL-07). Clients send `If-Match` with the current ETag value on each PUT and PATCH. Servers reject a stale ETag with HTTP 412 and a `precondition_failed` problem. Contract authors document the ETag behaviour per mutable resource in the OpenAPI 3.1 document.

=== 5.4 Retries

Clients honour `Retry-After` on each HTTP 429 response (GL-11). Clients retry a failed call with exponential backoff and jitter as a SHOULD rule. Clients reuse the same `Idempotency-Key` value across retries of one mutating intent. Clients send zero retry for a `validation_failed`, `forbidden`, `tenant_mismatch`, or `idempotency_conflict` problem.

Client backoff base values, maximum attempt counts, and the webhook backoff schedule read Unknown pending operations rulings from A11. A developer records the retry policy in the client runbook and treats each numeric value as unset at issue on 2026-12-15.

== 6. Error handling with problem documents

Servers return RFC 9457 Problem Details with content type `application/problem+json` for each error response (GL-08). Each problem carries `type`, `title`, `status`, `detail`, and `instance`. Each problem also carries the extension members `traceId`, `tenantId`, and `errorCode`.

Servers draw `errorCode` from the closed version 1 enum. Clients ignore extension members the client holds zero handler for. Clients fall back to the HTTP status for an unknown `errorCode` value. Servers return zero credential material, zero payment card data, and zero webhook signing secret in a problem body.

Writers hold the version 1 code catalogue at one pointer: Section 4 of the platform API and device layer design lists each `errorCode`, the `type` URI, the HTTP status, the meaning, and the CLI exit mapping. Writers restate the catalogue classes in Table 2 in words. Writers claim zero new code value in this guide.

\_Table 2. Problem classes and client handling (Proposed)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Error class in words*], [*HTTP status in the catalogue pattern*], [*Client handling*]), [Validation outcome (`validation_failed`)], [400], [Fix the request. Send zero retry with the same body. CLI exit 4.], [Authentication outcome], [401], [Obtain a fresh token for the surface. CLI exit 3 after a failed sign-in.], [Authorization outcome (`forbidden`)], [403], [Request the missing scope through the grant path. Send zero retry. CLI exit 3.], [Tenant outcome (`tenant_mismatch`)], [403], [Correct the path tenant against the token tenant claim. Send zero retry with the mismatched path. CLI exit 3.], [Precondition outcome (`precondition_failed`)], [412], [Read the current resource and the current ETag. Resubmit with a fresh `If-Match` value. CLI exit 6.], [Idempotency outcome (`idempotency_conflict`)], [409], [Stop the intent. Record the conflict with the `traceId` value. Take a new key value for a new intent. CLI exit 6.], [Rate limit outcome (`rate_limited`)], [429], [Honour `Retry-After`. Retry with backoff and the same key value for a mutating intent. CLI exit 5.], [Not found outcome], [404], [Treat a foreign tenant identifier as absent. CLI exit 4.], [Device and internal outcomes], [503 and 500 in the catalogue pattern], [Record the `traceId` value and route the case through support. CLI exit 5 for transient server failure.])]]

Sample values in the problem blocks in this section illustrate shape. The `type` URI value, the `instance` value, the timestamps, and the identifiers in each block carry sample labels in the lead sentence.

Sample problem for a validation outcome. The values show shape only.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("HTTP/1.1 400 Bad Request\nContent-Type: application/problem+json\n\n{\n  \"type\": \"https://api.example.invalid/problems/validation-failed\",\n  \"title\": \"Validation failed\",\n  \"status\": 400,\n  \"detail\": \"Sample detail text: limit exceeds the maximum value.\",\n  \"instance\": \"/api/v1/tenants/sample-tenant-001/lockers\",\n  \"traceId\": \"sample-trace-1001\",\n  \"tenantId\": \"sample-tenant-001\",\n  \"errorCode\": \"validation_failed\"\n}", block: true)]]

Sample problem for a tenant mismatch outcome. The values show shape only.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("HTTP/1.1 403 Forbidden\nContent-Type: application/problem+json\n\n{\n  \"type\": \"https://api.example.invalid/problems/tenant-mismatch\",\n  \"title\": \"Tenant mismatch\",\n  \"status\": 403,\n  \"detail\": \"Sample detail text: path tenant differs from the token tenant claim.\",\n  \"instance\": \"/api/v1/tenants/sample-other-tenant-002/lockers\",\n  \"traceId\": \"sample-trace-1002\",\n  \"tenantId\": \"sample-tenant-001\",\n  \"errorCode\": \"tenant_mismatch\"\n}", block: true)]]

Sample problem for a rate limit outcome. The values show shape only. The `Retry-After` header value reads sample seconds in this block.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("HTTP/1.1 429 Too Many Requests\nContent-Type: application/problem+json\nRetry-After: sample-retry-after-seconds\nX-RateLimit-Limit: sample-limit-value\nX-RateLimit-Remaining: sample-remaining-value\nX-RateLimit-Reset: sample-reset-value\n\n{\n  \"type\": \"https://api.example.invalid/problems/rate-limited\",\n  \"title\": \"Rate limited\",\n  \"status\": 429,\n  \"detail\": \"Sample detail text: the client class reached the window limit.\",\n  \"instance\": \"/api/v1/tenants/sample-tenant-001/lockers\",\n  \"traceId\": \"sample-trace-1003\",\n  \"tenantId\": \"sample-tenant-001\",\n  \"errorCode\": \"rate_limited\"\n}", block: true)]]

Test authors validate each problem body against the published schema, the three extension members, and the HTTP status per `errorCode` (GL-08 trace to IFR-005). Writers mark each check Proposed and Untested until test records exist.

== 7. Rate limits

Servers return `X-RateLimit-Limit`, `X-RateLimit-Remaining`, and `X-RateLimit-Reset` on each response (GL-12). Servers return `Retry-After` on each HTTP 429 response with a `rate_limited` problem. Clients honour each `Retry-After` value.

\_Table 3. Numeric rate limit values (Proposed contract; values Unknown)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Client class*], [*Requests per window*], [*Burst allowance*], [*Window length*], [*Status*]), [Office web human session], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown], [Mobile customer and courier sessions], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown], [Partner application with client credentials], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown], [CLI operator and service sessions], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown], [Kiosk service credential], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown])]]

A11 owns each numeric value in Table 3 with operations evidence. Writers claim zero load evidence for each client class at issue on 2026-12-15. A developer reads the three headers on each response, records the values in client telemetry with zero token value, and plans zero capacity claim from header shape. A developer treats an absent header value as Unknown and raises the gap through the support path in Section 11.

== 8. CLI quickstart

Writers shape the product as one binary named `lockerhub`. Zero command in CLI-01 to CLI-21 carries implementation evidence at the baseline commit. Each command in this section holds Proposed status.

=== 8.1 Sign in with the device flow

CLI-01 to CLI-03 own the session commands. The operator runs:

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("lockerhub auth login\nlockerhub auth status --output json\nlockerhub auth logout", block: true)]]

Sample values in the command block show shape. The login command opens a device authorization request, prints the verification address and user code on stderr, and opens the address in the browser where the terminal supports the action (CLI-ARCH Section 5.1). The operator approves the request in the browser and completes MFA at the identity provider. The CLI polls the token endpoint at the server returned interval, stops at the server stated expiry, and stores the token pair in the operating system credential store keyed by profile, base URL, and subject.

The CLI checks token expiry before each API call and refreshes an expired or expiring access token with the stored refresh token. The CLI exits 3 on a failed refresh, an expired refresh token, or a revoked session and prints one instruction line on stderr. The CLI prompts for zero password and zero one-time code in the terminal.

`lockerhub auth status` reports subject, profile, tenant scope, base URL, and token expiry and shows zero token value. The CLI exits 3 where the CLI holds zero valid credential. `lockerhub auth logout` revokes the refresh token at the server, deletes the local credential entry, and exits 0. A failed revocation still deletes the local entry and exits 3.

The CLI fails closed with exit 3 where the operating system credential store stays unavailable. The CLI offers zero plaintext file fallback. Zero profile shares a token with a second profile.

Automation owners use service account mode. The pipeline injects `LOCKERRHUB_CLIENT_ID` and `LOCKERRHUB_CLIENT_SECRET` from the CI secret store. The CLI requests a short lived access token, holds the token in memory for the process lifetime, and writes zero token to disk. Process exit discards the token. The API rejects a call outside the granted service scope with a forbidden problem and the CLI exits 3. A service account session escalates into zero interactive operator session.

Writers state configuration precedence in one order, highest first: command line flag, `LOCKERRHUB_*` environment variable, active profile value in the user config file, built-in default (CLI-ARCH Section 6). Global options include `--tenant`, `--profile`, `--output`, `--base-url`, `--timeout`, `--quiet`, `--dry-run`, and `--confirm`. The config file holds non-secret settings only. The `--confirm` flag carries zero environment equivalent. A developer verifies the effective profile, tenant, and base URL through `auth status` before a mutation.

Writers record one flag name open item. CLI-ARCH and CLI-CATALOG use `--confirm <target>`. The end-to-end CLI design and IFR-016 name the script confirmation flag `--yes`. A12 and A0 confirm the name at review. The typed confirmation rule holds under either name.

=== 8.2 Run dry-run first

Each mutating command accepts `--dry-run`. A preview renders the request target, method, path, and consequence summary and sends zero mutation. A preview exits 0 and marks the payload `dryRun: true` in machine output. Destructive and bulk leaves default to preview: tenant import (CLI-05), locker inventory import (CLI-11), and credential revoke (CLI-13). The CLI renders each preview in the CLI process and sends zero request. Server side dry-run support reads Unknown pending an A11 ruling (API-GUIDE Section 13 item 8).

Sample values in the command blocks in this section show shape.

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("lockerhub credential revoke sample-credential-5521\nlockerhub locker inventory import --file lockers-f01-sample.json\nlockerhub tenant feature set parcel-delivery --enabled true --dry-run", block: true)]]

Each bare invocation in the block renders a preview with zero request sent. The operator reads the target, the consequence summary, and the scope line on stdout and stderr before a confirming invocation.

A destructive leaf sends one mutating request after two proofs: an explicit `--confirm <target>` flag with the exact target slug or ID, and typed confirmation of the same slug or ID at the prompt in an interactive terminal. A mismatch aborts with exit 2 and zero request. In a pipe or script, the CLI refuses a destructive leaf without `--confirm`, prints the preview, and exits 2. `--confirm` bypasses zero authentication step, zero tenant resolution step, and zero authorization control (CLI-CATALOG Section 1).

=== 8.3 Read output and page through results

Stdout carries data only. Stderr carries progress, prompts, warnings, and errors (CLI-ARCH Section 7). Table output prints a header row plus one row per record on stdout and a summary line on stderr. Machine output (`--output json` and `--output yaml`) prints one envelope with `data` and `meta` keys on stdout. On failure the CLI writes one problem object on stderr and zero payload on stdout in machine mode.

Writers group CLI-01 to CLI-21 for operator navigation:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Group*], [*Commands*], [*Work*]), [Session], [CLI-01 to CLI-03], [Sign in, check status, sign out], [Bootstrap], [CLI-04 to CLI-06], [Create and import tenants, read tenant state], [Facilities and devices], [CLI-07 to CLI-11], [Onboard devices, run diagnostics, list lockers, export and import inventory], [Operations], [CLI-12 and CLI-13], [Look up assignments, revoke credentials under preview], [Contracts], [CLI-14 to CLI-16], [Fetch, inspect, and diff the OpenAPI contract], [Support], [CLI-17 and CLI-18], [Export audit records, inspect event replay records read-only], [Admin], [CLI-19 to CLI-21], [Read and set feature flags, read and set SLA parameters])]]

=== 8.4 Exit codes

Writers return one exit code per invocation (CLI-ARCH Section 9). Scripts branch on the code. Humans read the stderr message. Writers map each RFC 9457 problem to a code through the problem `type` suffix. The suffix set holds Proposed status for the API owner to confirm.

\_Table 4. CLI exit codes (Proposed)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Exit code*], [*Meaning*], [*Trigger in brief*]), [0], [Success], [API success, a completed dry-run preview, or an SLA check read without `--strict`], [1], [Reserved], [Unhandled internal CLI fault], [2], [Usage error], [Unknown command, argument, or option; missing required argument; `--page-size` above 500; tenant mismatch between flag and token; aborted typed confirmation; destructive leaf without `--confirm` in a non-interactive shell], [3], [Authentication or authorization failure], [Zero credential; expired or revoked session; HTTP 401 or HTTP 403], [4], [API validation failure], [HTTP 400, HTTP 404, or HTTP 422 problem], [5], [Network or transient server failure], [DNS failure, connection refusal, TLS failure, timeout, HTTP 429, or HTTP 5xx problem], [6], [Conflict or idempotency replay], [HTTP 409 or HTTP 412 problem; a matching idempotency replay; key reuse with a different payload; `tenant sla check --strict` drift])]]

== 9. Changelog, compatibility, and deprecation

Writers state the compatibility rule from API-GUIDE GL-13 and API-ARCH Table 3. Inside one major version servers may add endpoints, optional request fields, response fields, and new `errorCode` values. Servers remove zero fields, rename zero fields, tighten zero optional fields into required fields, and change zero field meanings inside a major version. Clients ignore unknown response fields, unknown problem extensions, and unknown webhook and MQTT payload fields. Clients fall back to the HTTP status for an unknown `errorCode` value.

A breaking change ships under a new path major version. Servers announce a deprecated major version with a `Sunset` header on each response from that version. The sunset notice period and the support window read Unknown pending a ruling from A11 with the Product Owner. Writers treat a media type versioning scheme, a field removal, and a field meaning change as breaking changes.

Changelog and deprecation duties sit in the companion release documentation. Writers name the release document titled Versioning, Compatibility, and Deprecation in words. The companion release document holds the versioning rule set, the changelog form, and the deprecation notice form for API and CLI surfaces. Writers link zero sibling Phase 14 file from this guide at issue. The coordinator links the confirmed sibling path at integration after the Phase 14 gate confirms the path.

A developer tracks each release through three habits: fetch the contract with CLI-14, inspect routes with CLI-15, and diff schemas with CLI-16. A `--strict` diff exits 6 on drift and exits 0 with a drift count in the payload without `--strict` (CLI-16). A developer records the contract version, the fetch date, and the `traceId` values for failed calls in the integration defect record.

== 10. Open values

\_Table 5. Open values and ruling owners\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*\#*], [*Value or decision*], [*Status*], [*Owner role*], [*Guide section affected*]), [1], [Numeric rate limits per client class and window lengths], [Unknown], [A11 with operations evidence], [Section 7], [2], [Idempotency key retention window], [Unknown], [A11], [Section 5.1], [3], [Client backoff base values, maximum attempt counts, webhook backoff schedule], [Unknown], [A11 with operations decision], [Section 5.4], [4], [Offset pagination support and maximum page depth], [Unknown], [A7 with A11 input], [Section 4.1], [5], [Client supplied correlation header name], [Unknown], [A7 at build time], [Section 5.2], [6], [Token lifetimes, refresh rotation rules, signing key rotation, password hashing parameters], [Unknown], [A12 with A11], [Section 2.1], [7], [Sunset notice period and support window for a deprecated major version], [Unknown], [A11 with the Product Owner], [Section 9], [8], [Server side dry-run mode for CLI previews], [Unknown], [A11], [Section 8.2], [9], [Partner leg contract form and scope names past `integrator.read` and `integrator.write`], [Proposed, ruling pending], [A12 with A11], [Section 2.1], [10], [Tenant placement conflict between `/api/v1` path tenant and the OpenAPI server base form], [Conflict, ruling pending], [A11], [Section 2.1], [11], [`--confirm` flag name alignment with the `--yes` name in IFR-016], [Proposed, ruling pending], [A12 and A0], [Section 8.1], [12], [Status enum lists per schema], [Proposed, owned by the state model catalogues], [A7 with A9], [Section 3])]]

== 11. Developer duties and verification design

Writers verify each guideline at contract test level. Writers mark each check Proposed and Untested until test records exist (API-GUIDE Section 14).

- \_Contract shape.\_ Test authors validate paths, field names, timestamps, pagination envelopes, filter and sort rejection, and ETag behaviour against the published OpenAPI 3.1 document.
- \_Problem shape.\_ Test authors validate each problem body against the published schema, the `traceId`, `tenantId`, and `errorCode` extension members, and the HTTP status per `errorCode`.
- \_Idempotency and retries.\_ Test authors assert stale ETag rejection, idempotent replay with zero state change, conflict handling for a reused key with a different body, and `Retry-After` honour on HTTP 429.
- \_Tenant scope.\_ Test authors run TEN-01 to TEN-16 from the data tenancy catalogue per endpoint family and assert `tenant_mismatch`, foreign identifier handling, and tenant scoped cache keys, jobs, and exports.
- \_CLI safety.\_ Test authors run one scripted invocation per exit code row and per problem type suffix, each destructive leaf with and without `--dry-run`, `--confirm`, and a terminal, and one mutating call with one transport retry and one deliberate replay. A preview or an unconfirmed call sends zero mutating request. A confirmed call sends one. A replay prints `replayed: true` and exits 6.
- \_Authentication storage.\_ Test authors assert zero token reaches config, stdout, stderr, or logs and assert exit 3 with zero plaintext fallback where the credential store stays unavailable.

A developer raises a defect through the support path with the tenant identifier, the path, the HTTP status, the `errorCode` value, the `traceId` value, and the CLI command reference where the CLI produced the call. The developer records zero token value, zero credential value, and zero secret value in the defect record.

== 12. Traceability and status note

Writers trace Section 2 to API-AUTHIDEM Table 1 and Sections 6 and 7, GL-03, GL-14, and GL-15, and API-OPENAPI-README Section 6. Writers trace Section 3 to the assignment, credential, and audit operations in API-OPENAPI-README Section 7, GL-09, and CLI-12, CLI-13, and CLI-17. Writers trace Section 4 to GL-04, GL-05, and GL-06. Writers trace Section 5 to GL-07, GL-09, GL-10, and GL-11. Writers trace Section 6 to GL-08. Writers trace Section 7 to GL-12. Writers trace Section 8 to CLI-01 to CLI-21, CLI-ARCH Sections 5 to 9, and IFR-015, IFR-016, and IFR-017 in the interface and device requirements catalogue. Writers trace Section 9 to GL-13 and API-ARCH Table 3. Writers trace Section 10 to API-GUIDE Section 13 and API-AUTHIDEM Section 10.

Writers mark this guide Proposed. Writers claim zero implementation, zero executed example, zero test execution, and zero approval from a citation. Approval record: none. Approver: Unknown. Date: 2026-12-15.

== 13. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A18-technical-documentation-engineer with A7-dotnet-backend-architect input], [Initial Phase 14 draft (UG-DEVAPI): getting started per surface, assign and credential revoke and audit export flows with Proposed `/api/v1` shapes, pagination and idempotency and problem handling, CLI quickstart with device flow and dry-run and exit codes, changelog and deprecation pointer by title, and rate limit Unknown values], [Pending A7, A12, and A0 review])]]
