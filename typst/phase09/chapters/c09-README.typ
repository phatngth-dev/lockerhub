
= LockSys Partner API OpenAPI Specification (API-OPENAPI-README)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: API-OPENAPI-README - owner: A7-dotnet-backend-architect - status: draft - evidence status: proposed_]]

Owner: A7-dotnet-backend-architect. Reviewers: A11-messaging-integration-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

Readers find full source paths in the source freeze manifest. Writers state source behaviour in LockSys terms in this folder and cite zero archive paths.

Checker note for parallel writers: Phase 09 writers produce sibling documents in `docs/08-interfaces/` in the same run, and the API guidelines document in that folder may not exist during this run. Writers name sibling files in words and link zero sibling files from this README. Link and gate checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

== 1. Status and source basis

Writers mark each operation and schema in `partner-api.yaml` Proposed. The specification version reads `1.0.0-proposed`. The `info.description` field opens with a PROPOSED - NOT IMPLEMENTED banner, and the `x-contract-status` extension repeats the same status.

Source-backed content: none. No live LockSys API exists in the tracked repository at the baseline commit in the front matter. Staff have no running service, no service annotation set, and no captured API output to generate a contract from. Phase 09 output guidance permits a Proposed contract where a writer labels the contract as Proposed. This folder takes that route and claims zero implementation evidence and zero test evidence.

Writers take requirement intent from the interface and device requirements catalogue, rows IFR-001 to IFR-022. Writers take field names from the data dictionary (DATA-DICT) and state the names in words in the schema descriptions. Writers claim zero table, zero column, and zero endpoint as existing product artifacts.

== 2. Files in this folder

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*File*], [*Role*]), [`generate_spec.py`], [Generator. Staff edit this file and rerun this file.], [`partner-api.yaml`], [Generated OpenAPI 3.1 document. Staff never hand-edit this file.], [`README.md`], [This document (API-OPENAPI-README).])]]

JSON is valid YAML. The generator builds a Python dict, writes the dict with `json.dump` at indent 2 into `partner-api.yaml`, and the resulting file parses as YAML 1.2 in each YAML parser and OpenAPI tool. The generator docstring states the same fact.

== 3. Generation

Readers run one command from the repository root:

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("python3 docs/08-interfaces/openapi/generate_spec.py", block: true)]]

The generator writes `partner-api.yaml` next to the generator script and prints the byte count. Section 4 records the output from the 2026-12-15 run.

== 4. Validation record (2026-12-15)

The writer ran the generator and a Python parse check on 2026-12-15. Recorded output:

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("wrote .../docs/08-interfaces/openapi/partner-api.yaml (75773 bytes)\nopenapi= 3.1.0 title= LockSys Partner API version= 1.0.0-proposed\npaths= 12 operations= 13\nresponse codes used= ['200', '201', '400', '401', '403', '404', '409', '429']\nchecks: summary+security+responses present, mutating Idempotency-Key present, errors use Problem = PASS\nyaml.safe_load paths= 12", block: true)]]

The parse check loads the generated file with `json.load` and asserts four facts: each operation carries a summary, a security field, and responses; each mutating operation carries the Idempotency-Key header parameter; each error response references the Problem schema with content type `application/problem+json`; the document carries 12 path templates and 13 operations. A `yaml.safe_load` pass confirms the YAML reading of the same file. The check proves parse shape. The check proves zero contract conformance, because no service answers requests against this document.

== 5. Fixed conventions

The specification follows six conventions:

- \_Format.\_ OpenAPI 3.1.0. The server base `https://api.example.invalid/v1` supplies the `/v1` prefix, and path templates carry the resource segments.
- \_Errors.\_ RFC 9457 Problem Details with content type `application/problem+json`. The Problem schema carries `type`, `title`, `status`, `detail`, and `instance`, plus the extension members `traceId`, `tenantId`, and `errorCode`.
- \_Pagination.\_ List operations accept `cursor`, `limit`, and `sort` query parameters and return a `data` array plus a `paging` envelope with `nextCursor`, `hasMore`, and `limit`. The Proposed `limit` ceiling reads 500.
- \_Idempotency.\_ Each mutating operation (POST) requires an `Idempotency-Key` header. A repeated key with an identical body replays the stored response with zero state change. A repeated key with a different body returns a conflict problem. The retention window stays Unknown.
- \_Tenant scope.\_ Tenant scope comes from OAuth token claims. The client sends no tenant identifier on tenant-scoped calls, and each operation description states this rule.
- \_Naming.\_ Field names use camelCase. Resource identifiers stay opaque strings. Timestamps use UTC ISO 8601 form with a `Z` suffix.

One convention conflict needs a ruling. IFR-001 and IFR-003 place routes under `/api/v1` with the tenant in the path, and the fixed convention for this contract uses the `/v1` server base with tenant scope in OAuth claims. A11 owns the resolution at Phase 09 integration. Writers flag the conflict here and invent zero reconciliation rule in the specification.

== 6. Security schemes

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Scheme*], [*Type*], [*Status and rule*]), [`oauth2ClientCredentials`], [OAuth 2.0 client credentials grant], [Proposed. Token URL uses the placeholder host. Scopes read `integrator.read` for reads and `integrator.write` for mutations. Tenant admins grant scopes at application registration.], [`bearerAuth`], [HTTP bearer (JWT)], [Proposed alternative for a token from a user session or a service account session. Token lifetimes stay Unknown.])]]

Each authenticated operation names `oauth2ClientCredentials` with the read or write scope. The health operation names zero security requirement and returns zero tenant data. The platform enforces scope and role together per IFR-004, and a valid token with a missing scope returns the `forbidden` problem at HTTP 403.

== 7. Path to requirement mapping

IFR-002 (additive change inside one major version), IFR-005 (Problem Details), and IFR-009 (rate limit headers and `Retry-After` on HTTP 429) apply to each authenticated operation. The table maps the remaining requirement rows per path.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Operation*], [*Effective path*], [*IFR rows*]), [GET listTenants], [`/v1/tenants`], [IFR-001, IFR-003, IFR-004, IFR-006, IFR-013], [POST createTenant], [`/v1/tenants`], [IFR-001, IFR-003, IFR-004, IFR-007, IFR-013], [GET getTenant], [`/v1/tenants/{id}`], [IFR-001, IFR-003, IFR-004, IFR-008, IFR-013], [GET listFacilities], [`/v1/facilities`], [IFR-001, IFR-004, IFR-006, IFR-013], [GET listLockers], [`/v1/lockers`], [IFR-001, IFR-004, IFR-006, IFR-013], [GET getLocker], [`/v1/lockers/{id}`], [IFR-001, IFR-004, IFR-008, IFR-013], [POST createAssignment], [`/v1/assignments`], [IFR-001, IFR-004, IFR-007, IFR-008, IFR-013], [POST releaseAssignment], [`/v1/assignments/{id}/release`], [IFR-001, IFR-004, IFR-007, IFR-013], [GET listCredentials], [`/v1/credentials`], [IFR-001, IFR-004, IFR-006, IFR-013], [POST revokeCredential], [`/v1/credentials/{id}/revoke`], [IFR-004, IFR-007, IFR-013], [GET listAuditEvents], [`/v1/audit-events`], [IFR-004, IFR-006, IFR-013], [POST createDevice], [`/v1/devices`], [IFR-001, IFR-004, IFR-007, IFR-013, IFR-018], [GET getHealth], [`/v1/health`], [IFR-009, IFR-014])]]

The device row covers the one REST enrolment call in IFR-018. Device steady state traffic runs over the device gateway protocol, and zero MQTT message shape appears in this document.

== 8. Schema notes

Components in the specification: `Problem`, `PageInfo`, `Tenant`, `Facility`, `Locker`, `Assignment`, `Credential`, `AuditEvent`, `Device`, plus request bodies and `HealthStatus`. Writers take property names from DATA-DICT entries in words: tenant slug, name, and status; facility name, address text, and status; compartment bank reference, unit number, size class, security level, and state for the Locker schema; assignment compartment reference, holder reference, mode, and window timestamps; credential holder reference, credential type, expiry or use limit, and status; audit actor, action, entity, correlation, and occurred timestamp; device code, device role, manufacturer, model, firmware version, and protocol version.

Writers hold four exclusions in place. The Credential schema returns zero secret hashes, zero raw PIN or QR payload values, and zero biometric template references (IFR-004, IFR-013). The Device schema returns zero device credential hashes. The AuditEvent schema returns zero snapshot payloads. Status properties stay plain strings with zero enum list, because the state model catalogues own the enum values and the catalogues sit outside this contract.

== 9. Drift rule

Staff change the contract in `generate_spec.py` and rerun the generator. Staff commit the generator change and the regenerated `partner-api.yaml` in the same change. A hand edit to `partner-api.yaml` counts as drift and the next regeneration discards the edit. Readers treat a mismatch between the generator output and the committed file as a defect.

When a real service exists, staff generate the OpenAPI document from service annotations per IFR-001 and replace the generator output. At that point writers re-label the status from Proposed with build and test evidence. Until that point, zero writer claims conformance between this document and runtime behaviour, and contract tests against a live service stay out of reach.

== 10. Open values

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Value*], [*Status*], [*Owner role*]), [OAuth scope names past `integrator.read` and `integrator.write`], [Proposed, pending registration records], [A11 with A12], [Token lifetimes and rotation rules], [Unknown], [A12 with A11], [Numeric rate limits per client class], [Unknown], [A11 with operations evidence], [Idempotency key retention window], [Unknown], [A11], [Status enum lists per schema], [Proposed, owned by the state model catalogues], [A7 with A9], [Version and tenant placement: `/v1` server base and token claims in this contract against `/api/v1` path tenant in IFR-001 and IFR-003], [Conflict, ruling pending], [A11])]]

== 11. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A7-dotnet-backend-architect], [Initial Phase 09 draft: Proposed partner API OpenAPI 3.1 contract, generator, validation record, and path to IFR mapping], [])]]
