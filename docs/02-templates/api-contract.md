# API Contract Template

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products
Owner role: ../01-roles/backend-engineer.md
Reviewers: ../01-roles/frontend-engineer.md, ../01-roles/mobile-engineer.md, ../01-roles/embedded-iot-engineer.md, ../01-roles/security-engineer.md, ../01-roles/qa-engineer.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before review. Writer states this contract inside the ISO/IEC/IEEE 12207 life cycle and documents it under ISO/IEC/IEEE 15289 practices, without stating unverified section numbers. Writer versions every breaking change.

## 1. Purpose and scope

Writer states the API name and base URL in [API name and base path], the consumers in [consumer roles], and the capabilities in scope in [capability list].

## 2. Conventions

Writer defines authentication in [auth scheme and token rules], authorisation in [permission rules], versioning in [version scheme], pagination in [pagination parameters], error format in [error body example], and idempotency in [idempotency rules].

## 3. Endpoints

Writer documents one endpoint per subsection in this shape:

### [METHOD] [path]

- Writer states the purpose in [purpose sentence] and the linked requirement in [requirement ID].
- Writer lists request parameters in [parameter name, location, type, required flag, example].
- Writer shows a request example in [example payload].
- Writer lists response codes in [code, meaning, response body example].
- Writer states rate limits in [limit and window] and timeout behaviour in [timeout rule].

Writer repeats this shape for each endpoint in [endpoint list].

## 4. Data schemas

Writer defines each schema in [schema name, fields, types, constraints] and links the canonical model in [data-model path]. Writer names enums in [enum values].

## 5. Errors and edge cases

| Error code | Cause | Client action | Status |
|---|---|---|---|
| [code] | [cause text] | [retry, fix input, escalate] | [status] |

## 6. Security and privacy notes

Writer states data sensitivity in [data classes exchanged], transport protection in [TLS rule], and log redaction rules in [redaction rules]. Writer links controls in [security-plan path].

## 7. Change and version policy

Writer states deprecation notice in [notice period], version support window in [support window], and the change request route in [change-request path].

## Quality rules

- Writer gives one example request and one example response for every endpoint.
- Writer marks every field required or optional and states size and format constraints.
- Reviewer rejects endpoints without error responses or without requirement links.
- Writer updates this contract in the same change that alters the running API.
- Backend engineer marks contracts Tested only after contract tests pass in [contract test path].

## Traceability and status note

Writer traces each endpoint to SRS requirements in [requirement IDs], stories in [story IDs], SAD views in [SAD path], and tests in [contract test paths]. Writer marks planned endpoints Proposed and conflicting client expectations Contradictory. Writer records the API version in [version] here.
