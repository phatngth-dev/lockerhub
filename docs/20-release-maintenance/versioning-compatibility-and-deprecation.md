---
id: REL-VERSION
title: LockSys Versioning, Compatibility, and Deprecation
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A15-performance-sre-engineer
  - A16-cloud-devsecops-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "63fc369c2c6f3a45f349abeb5e719f0576be693e"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Versioning, Compatibility, and Deprecation (REL-VERSION)

Owner: A18-technical-documentation-engineer, with A15-performance-sre-engineer input on compatibility evidence duties. Reviewers: A15-performance-sre-engineer, A16-cloud-devsecops-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

The tracked repository holds zero published version record at the baseline commit in the front matter. Writers claim zero shipped API version, zero shipped CLI build, and zero compatibility verdict from this document. Each rule below carries Proposed status at issue unless a row states Unknown.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 14 writers produce sibling documents in `docs/20-release-maintenance/` in the same run. Writers reference sibling Phase 14 documents by title in words and link no sibling Phase 14 file from this document until the Phase 14 gate confirms each sibling path. The coordinator reruns `python3 docs/tools/check_docs.py` at integration.

## 1. Purpose and scope

A18 uses this document for Phase 14 activity 5: changelog, deprecation, and compatibility policy per artifact. Readers use this document to classify a change as additive or breaking per artifact, to publish one changelog entry per artifact change, and to retire an artifact version through a gated deprecation.

Scope in: API versioning under `/api/v1`, CLI versioning with exit-code stability, event schema versioning by pointer to EVT-CAT, device firmware compatibility policy, the deprecation process with removal gates, and changelog duties per artifact. Scope out: endpoint spelling and contract detail (the [API guidelines](../08-interfaces/api-guidelines.md) (API-GUIDE) owns GL-01 to GL-16), CLI command detail (the [CLI architecture document](../08-interfaces/cli-architecture.md) owns command and exit-code detail), event envelope and evolution detail (the [event catalog](../08-interfaces/event-contracts/event-catalog.md) (EVT-CAT) owns Section 5 evolution rules), and release classification of a whole candidate (the release management document (REL-MGMT) in this folder owns major, minor, and patch types).

Writers trace versioning rules to API-GUIDE GL-03 and GL-13, EVT-CAT Section 5, and the exit-code table in the CLI architecture document Section 9. Writers trace hardware compatibility authority to DEC-RACI-07 in the [decision rights and RACI document](../00-governance/decision-rights-and-raci.md) (GOV-RACI) and to QG-10 and QG-11 in the [quality gates document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES). Writers trace approval records to [approval and change control](../00-governance/approval-and-change-control.md) (GOV-CHG) Section 4.

## 2. API versioning

Writers place each REST route under a path major version. Version 1 routes carry the segment `/api/v1` per GL-03 in API-GUIDE. Version 1 carries zero version segment in the media type, per GL-03 and the API architecture Table 3 row V-3 pointer in API-GUIDE. Writers mark the path major rule Proposed at issue. Approver for the rule: Unknown.

| Change class | API duty (Proposed) | Source |
|---|---|---|
| Additive inside one major version | Servers MAY add endpoints, optional request fields, response fields, and new `errorCode` values. Clients MUST ignore unknown response fields, unknown problem extensions, and unknown webhook and MQTT payload fields, and MUST fall back to the HTTP status for an unknown `errorCode`. | API-GUIDE GL-13; GL-08 unknown `errorCode` fallback |
| Breaking inside one major version | Servers MUST remove zero fields, rename zero fields, tighten zero optional fields into required fields, and change zero field meanings inside a major version. Contract authors MUST treat a media type versioning scheme change as a breaking change. | API-GUIDE GL-13 |
| Breaking change release | A breaking change ships under a new path major version. The next major segment increments the integer in the path form `/api/v<N>`. Writers record the segment value in the contract publication record. | API-GUIDE GL-03 and GL-13 |
| Deprecated major version in service | Servers MUST announce a deprecated major version with a `Sunset` header on each response from that version. | API-GUIDE GL-13 |

Writers hold the sunset notice period and the support window for a deprecated major version as Unknown, per API-GUIDE open decision 7. Placeholder owner: A11-messaging-integration-architect with the Product Owner. Writers set zero period value and zero window value in this document. A deprecation announcement with a missing period value records the value as Unknown with the placeholder owner named, and the removal gate in Section 6 blocks removal until a decision log entry records a value.

Contract evidence for a version change rides at QG-03 in QA-GATES: zero contract failures across published paths, each response valid against the published OpenAPI contract, and each error in `application/problem+json` form. A version claim with zero QG-03 record on the candidate carries zero compatibility evidence.

## 3. CLI versioning and exit-code stability

Writers version the CLI as one artifact apart from the API major version. A CLI release records the CLI version identifier, the API major versions the build targets, and the commit identifier. The CLI version identifier format and the package channel per build read Unknown. Placeholder owner: A7-dotnet-backend-architect with A16 input. The CLI architecture document records binary signing and package channels as Unknown values; writers restate zero value in this document.

| Change class | CLI duty (Proposed) | Source |
|---|---|---|
| Additive | A command group, a leaf command, an optional flag, or a new output format key joins the build. Existing commands, flags, defaults, and output streams keep the recorded behaviour. | CLI architecture document Sections 6 to 8 |
| Breaking | A command removal, a leaf rename, a flag removal or rename, a default value change, a stdout or stderr contract change, or an exit code meaning change counts as breaking. A breaking CLI change enters a major release under REL-MGMT Section 2. | This document; REL-MGMT release types |
| Exit code stability | Writers change zero assigned exit code meaning inside a CLI major version. Code 1 stays reserved for an unhandled internal CLI fault. A new outcome class maps to an assigned code in Table 1 or to code 1 only where the CLI architecture document records the mapping. | CLI architecture document Section 9 |
| New exit code | A code past 6 enters service only on a revision of the CLI architecture document Section 9 table, an exit-code sweep record per outcome class, and a breaking changelog entry under Section 7. | CLI architecture document Section 12 verification hooks |

**Table 1. Exit codes (restated from the CLI architecture document Section 9, Proposed)**

| Exit code | Meaning |
|---|---|
| 0 | Success, a completed dry-run preview, or an SLA check read without `--strict` |
| 1 | Reserved. Unhandled internal CLI fault |
| 2 | Usage error |
| 3 | Authentication or authorization failure |
| 4 | API validation failure, including not-found |
| 5 | Network or transient server failure |
| 6 | Conflict, precondition failure, or idempotency replay |

Writers return exactly one exit code per invocation and map each problem through the published problem suffix table, per the CLI architecture document Section 9. Scripts branch on the code; humans read the stderr message. A CLI changelog entry with an exit code change and zero sweep record records Fail against this document. Test authors run one scripted invocation per exit code row and per problem type suffix, per the CLI architecture document Section 12.

## 4. Event schema versioning

EVT-CAT Section 5 owns event schema evolution rules. This section states the release duties that carry those rules into a candidate. Writers apply EVT-CAT Section 5 in full and restate zero evolution rule as a rival source.

| Duty | Rule (Proposed) | Source pointer |
|---|---|---|
| Additive payload change | Producers MAY add optional payload fields, new `eventType` rows with minted EVT identifiers, and envelope extension members inside one `schemaVersion`. Consumers ignore unknown payload fields and unknown envelope extension members inside one version. | EVT-CAT Section 5 item 1 |
| Breaking payload change | A field removal, a field type change, a meaning change, or a required-field tightening bumps `schemaVersion` by one integer step for the affected `eventType`. Producers publish the new payload shape with the catalog row revision. | EVT-CAT Section 5 item 2 |
| Migration window | Consumers accept the prior version and the new version during a migration window. The window value reads Unknown pending contract approval and consumer release evidence. Placeholder owner: A11 with A12 review. | EVT-CAT Section 5 item 2 and open decision 4 |
| Envelope change | Minting a new EVT identifier revises the schema `enum`, the catalog row set, and the envelope guidance in one change. Consumers reject each `eventType` value outside the closed set pending a schema revision. | EVT-CAT Section 5 item 3 |
| Compatibility record | Contract approval records the consumer versions that accept each `schemaVersion` per `eventType`. Writers claim zero backward compatibility for a version pair with zero record. | EVT-CAT Section 5 compatibility duty |

Writers classify an event schema break as a major change in the candidate under REL-MGMT Section 2. A webhook consumer duty rides under GL-16 in API-GUIDE: verify the signature before payload parsing, deduplicate on the event identifier, and append zero second business record on a replayed delivery. Writers state zero payload field list per event type in this document; EVT-CAT open decision 5 assigns per-type payload lists to module owners with A11.

## 5. Device firmware compatibility policy

Writers claim compatibility per exact hardware identity. A compatibility claim names the manufacturer, the model, the controller revision, and the firmware version. The IoT and Hardware Architect (A10) approves each claim per exact model, document, and firmware version under DEC-RACI-07, per [product strategy and roadmap](../01-product/product-strategy-and-roadmap.md) (PROD-STRAT) Section 3.3. Writers transfer zero verdict across models. Writers transfer zero verdict across firmware versions of one model. Writers transfer zero verdict across controller revisions of one model and firmware version.

| Compatibility record field | Rule (Proposed) |
|---|---|
| Manufacturer, model, controller revision, firmware version | Mandatory fields. A record with a missing field supports zero compatibility claim |
| Protocol and payload support | Per-model values stated in the record or marked Unknown per field. Zero field carries an assumed value |
| Evidence location | Attended lab record per model and firmware version at QG-10 for physical safety rows and QG-11 for identity rows, per QA-GATES Section 4 |
| Approver | A10 by role. Person name: Unknown until a decision log entry records the name per GOV-CHG Section 4 |
| Firmware change | A firmware version change reopens the compatibility row for the model. The prior firmware verdict carries zero effect on the new firmware version |
| Adapter scope | One adapter per hardware family sits behind the platform integration layer, per PROD-STRAT Section 3.3. A new family needs a new adapter and a new compatibility record |

A hardware-in-loop flagged criterion with a stub result records Blocked at QG-10 or QG-11, per QA-GATES Section 4. A Blocked hardware record supports zero compatibility claim and zero firmware rollout to tenant sites. Writers hold door command expiry, acknowledgement windows, and jam-hold durations per model and firmware as Unknown values in device profile records, with A10 as placeholder owner under QA-GATES UK-06.

## 6. Deprecation process

Writers deprecate an artifact version through the steps in Table 2. A deprecation record names the artifact, the version, the owning role, the announcement date, the notice period value or Unknown label, the removal candidate release type, and the decision log pointer. A18 owns the deprecation register shape in this section. Artifact owners supply register entries at announcement date.

**Table 2. Deprecation steps**

| Step | Duty (Proposed) | Record |
|---|---|---|
| 1. Announce | The owner announces deprecation in the changelog entry for the artifact, in the release notes breaking changes section where tenant-visible, and through the channel per artifact: the `Sunset` header on each API response from a deprecated major version per GL-13; a schema revision note for an event `schemaVersion`; a CLI release note line for a deprecated command or flag | Deprecation register entry with announcement date and artifact pointer |
| 2. Notice period | The notice period runs from the announcement date. The period value reads Unknown for the API sunset period, the event schema migration window, and the CLI command deprecation window. Placeholder owners: A11 with the Product Owner for the API period; A11 with A12 for the event window; A7 with A18 for the CLI window | Period value or Unknown label with placeholder owner in the register entry |
| 3. Migration support | The owner publishes migration duties per affected consumer role in the release notes and in the owning guide. Tenant-visible migration duties ride in the tenant notice under REL-MGMT Section 6 | Migration duty lines with guide pointers |
| 4. Removal gate | Removal enters service only where each gate in Table 3 holds a record | Removal record joining each gate record |
| 5. Remove | The owner removes the version in a major release under REL-MGMT Section 2, with a breaking changelog entry and a new major version record where the artifact carries path or schema versions | Changelog entry and version record |

**Table 3. Removal gates**

| Gate | Pass condition |
|---|---|
| Notice period recorded | A decision log entry records a period value, or a sponsor scope decision removes the deprecation claim. An Unknown period blocks removal |
| Zero in-scope consumer on the deprecated version | Consumer version records per artifact show zero consumer on the deprecated version: API client version records at contract approval, event consumer versions per `schemaVersion` under EVT-CAT Section 5, CLI build records for pipeline service accounts |
| Contract evidence on the successor version | A QG-03 contract record on the successor version for API artifacts; a consumer acceptance record per `schemaVersion` for event artifacts |
| Approval record | A decision log entry with approver name, date, approved version, and scope per GOV-CHG Section 4 |
| Changelog and notes | A breaking changelog entry under Section 7 and a filled release notes copy under REL-MGMT Section 3 |

## 7. Changelog duties per artifact

Writers publish one changelog entry per artifact change at candidate assembly. A changelog entry names the artifact, the prior version, the new version, the change class (additive or breaking per Sections 2 to 5), the release type of the candidate, the date in UTC, and the owner role. A18 owns the changelog duty table. Artifact owners write entries for artifacts under the owning role.

| Artifact | Owner role | Entry trigger | Record duty |
|---|---|---|---|
| Platform API contract | A7-dotnet-backend-architect | Endpoint, field, `errorCode`, or path major version change | Publish the OpenAPI contract revision with the entry. New `errorCode` values publish in the OpenAPI document with the catalogue table per API-GUIDE Section 7 |
| CLI build | A7-dotnet-backend-architect | Command, flag, default, output, or exit code change | Entry states the exit code effect per Table 1. Zero exit code meaning change inside one CLI major version |
| Event schema and catalog | A11-messaging-integration-architect | `schemaVersion` bump, new EVT identifier, envelope revision | Entry joins the catalog row revision and the envelope schema revision in one change per EVT-CAT Section 5 item 3 |
| Device adapter and firmware compatibility | A10-iot-hardware-architect | New hardware family, adapter revision, firmware compatibility verdict | Entry joins the compatibility record fields in Section 5. A firmware verdict entry names the exact model and firmware version |
| Documentation set | A18-technical-documentation-engineer | Scope or structure change in a controlled document | Change log table row per GOV-CHG Sections 1 and 4, with resubmission after a scope or structure change |
| User guides and training material | A18-technical-documentation-engineer | Behaviour change in a role task covered by a guide | Entry in the guide change log plus a training delta note under the training and change management document (REL-TRAIN) Section 2 |

Writers keep changelog entries append-only in effect: a correction adds a new entry referencing the prior entry identifier and date, per the supersession pattern in GOV-CHG Section 3. Writers edit zero published entry in place.

## 8. Open decisions

| # | Value or decision | Status | Placeholder owner |
|---|---|---|---|
| 1 | Sunset notice period and support window for a deprecated API major version | Unknown | A11 with the Product Owner, per API-GUIDE open decision 7 |
| 2 | Event schema migration window per `schemaVersion` bump | Unknown | A11 with A12, per EVT-CAT open decision 4 |
| 3 | CLI version identifier format and package channels | Unknown | A7 with A16 input |
| 4 | CLI command and flag deprecation notice period | Unknown | A7 with A18 |
| 5 | Consumer version record format per artifact | Unknown | A11 with A7 input |
| 6 | Approver person names for compatibility and removal decisions | Unknown | Sponsor records names in the canonical decision log |

## 9. Traceability and status note

Writers trace Section 2 to API-GUIDE GL-03, GL-08, and GL-13 and to QG-03 in QA-GATES. Writers trace Section 3 to the CLI architecture document Sections 9 and 12. Writers trace Section 4 to EVT-CAT Section 5 and API-GUIDE GL-16. Writers trace Section 5 to DEC-RACI-07 in GOV-RACI, PROD-STRAT Section 3.3, and QG-10 and QG-11 in QA-GATES. Writers trace Section 6 approval gates to GOV-CHG Section 4. Writers trace Section 7 documentation rows to GOV-CHG Sections 1 and 3. Writers claim zero published version, zero compatibility verdict, and zero deprecation from a citation.

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark each rule Proposed at issue. Execution evidence for this document: none. Product implementation evidence in the tracked repository: none.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A18-technical-documentation-engineer with A15-performance-sre-engineer input | Initial Phase 14 draft: `/api/v1` major versioning with additive duties per GL-13, CLI versioning with exit-code stability for codes 0 to 6, event schema versioning by pointer to EVT-CAT Section 5, exact model and firmware compatibility policy under DEC-RACI-07 with zero assumed compatibility, deprecation steps with removal gates and Unknown notice windows, and changelog duties per artifact | Pending A15, A16, and A0 review |
