
= LockSys API Guidelines (API-GUIDE)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: API-GUIDE - owner: A7-dotnet-backend-architect - status: draft - evidence status: proposed_]]

Owner: A7-dotnet-backend-architect. Input: A11-messaging-integration-architect. Reviewers: A11-messaging-integration-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This document proves no product implementation.

Checker note for parallel writers: Phase 09 writers produce sibling documents in `docs/08-interfaces/` in the same run. Writers reference sibling Phase 09 documents by label in words and link a sibling file after the Phase 09 gate confirms the sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths and freeze details in the source freeze manifest. Writers name sources in words in the body of this document and cite zero archive paths in the body.

== 1. Purpose and scope

A7 writes this document for Phase 09 activity 3. Each guideline GL-01 to GL-16 states a normative rule for REST contract authors, client implementers, and test authors. Readers open the companion API architecture (API-ARCH) for the surface taxonomy, the gateway translation boundary, the legacy shape inventory, and the versioning strategy. Readers open the interface and device requirements catalogue (IFDEV-CAT) for IFR-001 to IFR-022 and the multi-tenancy and row-level security document (DATA-TENANCY) for tenant carrier resolution, the transaction pattern, and TEN-01 to TEN-16.

Scope in: resource naming, pagination, filtering and sorting, the error model, idempotency, correlation identifiers, retries, rate limits, backward compatibility, tenant scoping enforcement, audit and secret handling, and webhook and event client duties. Scope out: endpoint path spelling per resource (API and device layer design Section 5, each spelling Proposed), CLI exit code mapping detail (CLI architecture label), webhook envelope field detail (webhook contracts label), and provider failure behaviour (external integrations label).

== 2. Reading rules

Writers apply four rules in this document:

- \_Status.\_ Each guideline row carries status Proposed. Writers claim approval for zero rows and claim zero implementation evidence for each row.
- \_Unknown values.\_ Writers mark the idempotency retention window, numeric rate limits, retry backoff values, token lifetimes, and offset pagination limits as Unknown where the design fixes zero value. Section 13 lists each open value with an owner role.
- \_Trace column.\_ Each guideline row traces to an IFR row in IFDEV-CAT or to a GUIDELINE pointer in DATA-TENANCY. A guideline restates the IFR duty in API contract terms and adds zero new business rule.
- \_Normative verbs.\_ Writers use MUST for a rule a contract test asserts, SHOULD for a rule a reviewer asserts in code review, and MAY for a permitted client choice. Each verb states a proposal at Proposed status.

== 3. Resource naming and wire format

\_Table 1. Naming rules\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-01], [Resource nouns in paths], [Contract authors MUST use lowercase plural resource nouns in paths, for example `facilities`, `lockers`, and `assignments`. Contract authors MUST nest a child resource under the parent resource path. Contract authors MUST express an action as a POST subresource under the named resource, for example `POST .../assignments/{assignmentId}/release`.], [IFR-008], [Proposed], [GL-02], [Field names, identifiers, and timestamps], [Servers MUST emit camelCase field names. Servers MUST accept case-sensitive camelCase input. Servers MUST use opaque string identifiers for each resource and clients MUST treat each identifier as an opaque value. Servers MUST emit timestamps in UTC ISO 8601 form with a `Z` suffix and MUST reject offset-free timestamps on write endpoints. Clients MUST send timestamps in UTC ISO 8601 form with a `Z` suffix.], [IFR-008], [Proposed], [GL-03], [Version segment and content types], [Contract authors MUST place each REST route under a path major version (`/api/v1`). Clients MUST send and accept `application/json` for success responses. Servers MUST return `application/problem+json` for each error response per GL-08. Version 1 carries zero version segment in the media type per API-ARCH Table 3 row V-3.], [IFR-001, IFR-008], [Proposed])]]

== 4. Pagination

\_Table 2. Pagination rules\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-04], [Cursor pagination], [Contract authors MUST offer cursor pagination on each list endpoint. Clients MUST send `cursor` and `limit` query parameters and MUST follow `nextCursor` until `hasMore` equals false. Servers MUST return a `data` array plus a `paging` envelope with `nextCursor`, `hasMore`, and `limit`. Servers MUST cap `limit` at 500 and MUST reject a larger value with `validation_failed`. Contract authors SHOULD offer zero offset parameters in version 1. Offset page limits and maximum page depth stay Unknown pending a recorded endpoint decision. The CLI sends `--page-size` as `limit` and `--page-token` as `cursor` per IFR-017.], [IFR-006, IFR-017], [Proposed])]]

== 5. Filtering and sorting

\_Table 3. Filtering and sorting rules\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-05], [Filtering], [Clients MUST filter with named query parameters that mirror resource fields, for example `status=open` or `facilityId={facilityId}`. Servers MUST reject an unknown filter field and an unknown enum value with `validation_failed`. Contract authors MUST publish each filter field and each accepted enum value in the OpenAPI 3.1 document.], [IFR-006], [Proposed], [GL-06], [Sorting], [Clients MUST sort with a `sort` parameter with comma-separated field names and a `-` prefix for descending order, for example `sort=-createdAt`. Servers MUST reject an unknown sort field with `validation_failed`. Contract authors MUST publish each sortable field in the OpenAPI 3.1 document and MUST state the default sort per list endpoint in the contract.], [IFR-006], [Proposed])]]

== 6. Conditional updates

\_Table 4. Conditional update rules\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-07], [ETag guards], [Servers MUST return an `ETag` header on each GET, PUT, and PATCH response for a mutable resource. Clients MUST send `If-Match` with the current ETag on each PUT and PATCH. Servers MUST reject a stale ETag with HTTP 412 and a `precondition_failed` problem. Contract authors MUST document the ETag behaviour per mutable resource in the OpenAPI 3.1 document.], [IFR-007], [Proposed])]]

== 7. Error model

\_Table 5. Error rules\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-08], [RFC 9457 problems], [Servers MUST return RFC 9457 Problem Details with content type `application/problem+json` for each error response. Each problem MUST carry `type`, `title`, `status`, `detail`, and `instance`, plus the extension members `traceId`, `tenantId`, and `errorCode`. Servers MUST draw `errorCode` from the closed version 1 enum. Clients MUST ignore extension members the client does not recognise and MUST fall back to the HTTP status for an unknown `errorCode`. Servers MUST return zero credential material, zero payment card data, and zero webhook signing secrets in a problem body.], [IFR-004, IFR-005], [Proposed])]]

Writers hold the version 1 code catalogue at one pointer. The catalogue table in Section 4 of the platform API and device layer design lists each `errorCode`, the `type` URI, the HTTP status, the meaning, and the CLI exit mapping. The catalogue classes in words cover validation, authentication, tenant, precondition, idempotency, locker availability, rate limit, device, and internal error outcomes. Contract authors MUST add a new `errorCode` value through the additive rule in GL-13 and MUST publish the value in the OpenAPI 3.1 document with the catalogue table. Test authors validate each problem body against the published schema, the three extension members, and the HTTP status per `errorCode` per IFR-005.

== 8. Idempotency and correlation

\_Table 6. Idempotency and correlation rules\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-09], [Idempotency keys], [Clients MUST send an `Idempotency-Key` header on each POST create endpoint and on each POST action that creates a payment, a rental, a parcel, or a door command. Servers MUST scope each key to tenant, authenticated subject, and endpoint. Servers MUST store the first response under the key and MUST replay the stored response with `X-Idempotency-Replayed: true` for a repeated key with an identical body. A replay MUST change zero state. Servers MUST reject a repeated key with a different body with HTTP 409 and an `idempotency_conflict` problem. The key retention window stays Unknown pending an A11 ruling with operations evidence. The CLI generates one UUID key per mutating invocation and reuses the key across transport retries inside the invocation per IFR-017.], [IFR-007, IFR-017], [Proposed], [GL-10], [Correlation identifiers], [Servers MUST generate a `traceId` per request and MUST return the value in each problem extension member and in each audit record for the request. Producers MUST stamp each platform event with an `eventId` and each command with a `commandId`, an `idempotencyKey`, and a `correlationId` per IFR-021. Consumers MUST join delayed acknowledgements and sensor reports on `correlationId` and MUST record device time and platform receipt time as dual timestamps per IFDEV-CAT DEV-015. Clients MAY send a correlation value on a create call. The client-supplied correlation header name stays Unknown pending the build record.], [IFR-004, IFR-007, IFR-021; DEV-005, DEV-015], [Proposed])]]

== 9. Retries

\_Table 7. Retry rules\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-11], [Client and server retries], [Clients MUST honour `Retry-After` on each HTTP 429 response. Clients SHOULD retry a failed call with exponential backoff and jitter and MUST reuse the same `Idempotency-Key` value across retries of one mutating intent. Clients MUST send zero retry for a `validation_failed`, `forbidden`, `tenant_mismatch`, or `idempotency_conflict` problem. Servers MUST retry webhook delivery on network failures, timeouts, and 5xx responses with exponential backoff, MUST honour consumer `Retry-After` responses, and MUST stop delivery on permanent 4xx responses apart from 429 per IFR-020. Servers MUST surface exhausted webhook deliveries as dead letters through the integrations API for manual replay. Client backoff base values, maximum attempt counts, and the webhook backoff schedule stay Unknown pending operations rulings.], [IFR-009, IFR-017, IFR-020], [Proposed])]]

== 10. Rate limits

\_Table 8. Rate limit header rule\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-12], [Rate limit headers and client classes], [Servers MUST return `X-RateLimit-Limit`, `X-RateLimit-Remaining`, and `X-RateLimit-Reset` on each response and MUST return `Retry-After` on each HTTP 429 response with a `rate_limited` problem. Clients MUST honour `Retry-After` values.], [IFR-009, IFR-014], [Proposed])]]

\_Table 9. Numeric rate limit values\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Client class*], [*Requests per window*], [*Burst allowance*], [*Window length*], [*Status*]), [Office web human session], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown], [Mobile customer and courier sessions], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown], [Partner application with client credentials], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown], [CLI operator and service sessions], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown], [Kiosk service credential], [Unknown], [Unknown], [Unknown], [Proposed contract; values Unknown])]]

Writers assign each numeric value in Table 9 to A11 with operations evidence. Writers claim zero load evidence for each client class at issue on 2026-12-15.

== 11. Backward compatibility

\_Table 10. Compatibility rules\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-13], [Additive changes inside a major version], [Inside one major version servers MAY add endpoints, optional request fields, response fields, and new `errorCode` values. Servers MUST remove zero fields, rename zero fields, tighten zero optional fields into required fields, and change zero field meanings inside a major version. Clients MUST ignore unknown response fields, unknown problem extensions, and unknown webhook and MQTT payload fields. Clients MUST fall back to the HTTP status for an unknown `errorCode`. A breaking change MUST ship under a new path major version. Servers MUST announce a deprecated major version with a `Sunset` header on each response from that version. The sunset notice period and the support window stay Unknown. Contract authors MUST treat a media type versioning scheme, a field removal, and a field meaning change as breaking changes per API-ARCH Table 3.], [IFR-002], [Proposed])]]

== 12. Tenant scoping, audit, and client duties

\_Table 11. Enforcement and client duty rules\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*ID*], [*Guideline*], [*Statement*], [*Trace*], [*Status*]), [GL-14], [Tenant scoping enforcement], [Each tenant-scoped route MUST carry the tenant in the path under `/api/v1/tenants/{tenantId}/...`. The gateway MUST compare the path tenantId against the token tenant claim before a module handler runs and MUST reject a mismatch with a `tenant_mismatch` problem at HTTP 403. A resource identifier from a foreign tenant MUST return `not_found` under the caller tenant scope. Platform tenant administration routes name the tenant as the managed resource and require a platform scope. Writers state carrier resolution, the transaction-scoped context pattern, pool duties, and the bypass role limits in DATA-TENANCY Sections 2 to 4 and claim zero duplicate rule in this guideline. Test authors run TEN-01 to TEN-16 from DATA-TENANCY Section 7 per endpoint family.], [IFR-003; DATA-TENANCY Sections 2 to 4, Section 7], [Proposed], [GL-15], [Scope, role, transport, and audit], [Servers MUST enforce scope and role together on each endpoint and MUST deny a valid token lacking scope or role with a `forbidden` problem at HTTP 403. A scope MUST narrow a role and MUST expand zero role. Servers MUST carry each API exchange over TLS 1.3. Servers MUST write an immutable audit record for each mutation, keyed by actor, tenant, endpoint, and trace identifier. Token lifetimes, refresh rotation rules, signing key rotation, and password hashing parameters stay Unknown.], [IFR-004], [Proposed], [GL-16], [Webhook and event client duties], [Consumers MUST verify the `X-LockSys-Signature` HMAC-SHA256 value over the timestamp and the raw body before payload parsing. Consumers MUST deduplicate on the event identifier, MUST route each event through an idempotent handler, and MUST return a 2xx response after durable acceptance. Consumers MUST deduplicate replayed events and replayed acknowledgements on the original identifiers and MUST append zero second business record. Producers MUST append platform events in platform commit order per IFR-021. Writers state envelope fields, delivery guarantees, replay order, and dead letter handling in IFR-019 to IFR-022 and in the sibling webhook contracts label.], [IFR-019, IFR-020, IFR-021, IFR-022], [Proposed])]]

== 13. Open decisions

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*\#*], [*Value or decision*], [*Status*], [*Owner role*], [*Guideline affected*]), [1], [Idempotency key retention window], [Unknown], [A11], [GL-09], [2], [Numeric rate limits per client class and window lengths], [Unknown], [A11 with operations evidence], [GL-12], [3], [Client backoff base values, maximum attempt counts, webhook backoff schedule and attempt count], [Unknown], [A11 with operations decision], [GL-11], [4], [Offset pagination support and maximum page depth], [Unknown], [A7 with A11 input], [GL-04], [5], [Client-supplied correlation header name], [Unknown], [A7 at build time], [GL-10], [6], [Token lifetimes, refresh rotation rules, signing key rotation, password hashing parameters], [Unknown], [A12 with A11], [GL-15], [7], [Sunset notice period and support window for a deprecated major version], [Unknown], [A11 with the Product Owner], [GL-13], [8], [Server-side dry-run mode for CLI previews], [Unknown], [A11], [GL-04, GL-09 (CLI trace)])]]

== 14. Verification design

Writers verify each guideline at contract test level. Writers mark each check Proposed and Untested until test records exist.

- \_GL-01 to GL-07.\_ Contract tests validate paths, field names, timestamps, pagination envelopes, filter and sort rejection, and ETag behaviour against the published OpenAPI 3.1 document per IFR-001, IFR-006, IFR-007, and IFR-008.
- \_GL-08.\_ Contract tests validate each problem body against the published schema, the `traceId`, `tenantId`, and `errorCode` extension members, and the HTTP status per `errorCode` per IFR-005.
- \_GL-09 and GL-11.\_ Concurrency tests assert stale ETag rejection, idempotent replay with zero state change, conflict handling for a reused key with a different body, and `Retry-After` honour on HTTP 429 per IFR-007 and IFR-009.
- \_GL-14.\_ Negative tenant tests run TEN-01 to TEN-16 from DATA-TENANCY Section 7 and assert `tenant_mismatch`, foreign identifier handling, and tenant-scoped cache keys, jobs, and exports per IFR-003.
- \_GL-16.\_ Tests assert webhook envelope fields, HMAC verification accept and reject cases, duplicate delivery handling on the consumer side, and dead letter surfacing per IFR-019 and IFR-020. Simulation covers consumer signature and dedup logic.

== 15. Traceability and status note

Writers trace GL-01 to GL-03 to IFR-001 and IFR-008, GL-04 to GL-06 to IFR-006, GL-07 and GL-09 to IFR-007, GL-08 to IFR-005, GL-10 to IFR-021 and DEV-005, GL-11 and GL-12 to IFR-009, IFR-014, and IFR-020, GL-13 to IFR-002, GL-14 to IFR-003 and DATA-TENANCY, GL-15 to IFR-004, and GL-16 to IFR-019 to IFR-022 in IFDEV-CAT. Writers trace the versioning rules to API-ARCH Table 3 and the catalogue pointer in Section 7 to the API and device layer design Section 4. Writers claim zero implementation, zero test execution, and zero approval from a citation.

Writers mark this document Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15.

== 16. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A7-dotnet-backend-architect with A11-messaging-integration-architect input], [Initial Phase 09 draft: API-GUIDE GL-01 to GL-16 covering naming, pagination, filtering and sorting, errors, idempotency, correlation, retries, rate limits, compatibility, tenant scoping, and client duties], [Pending A11, A12, and A0 review])]]
