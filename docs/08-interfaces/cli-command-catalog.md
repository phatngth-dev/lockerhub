---
id: CLI-CATALOG
title: LockSys CLI Command Catalog
status: draft
owner: A7-dotnet-backend-architect
reviewers:
  - A18-technical-documentation-engineer
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b8da8ef7f9c89dfdef9ecfb0543e3dd3dcda6244"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys CLI Command Catalog (CLI-CATALOG)

Owner: A7-dotnet-backend-architect (A7 Backend Architect), with A18 documentation input. Reviewers: A18-technical-documentation-engineer, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

**Zero commands in this catalog are implemented.** Writers state the fact plainly: the tracked repository holds zero CLI binary, zero command handler, and zero command test. Each row states a Proposed command for build and test planning. A Proposed row claims zero implementation evidence, zero test evidence, and zero release evidence.

Checker note for parallel writers: Phase 09 writers produce sibling interface specifications in the same run. Writers name companion Phase 09 specifications in words and link confirmed documents only. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths and freeze details in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers link the architecture as [CLI architecture](cli-architecture.md) (CLI-ARCH), the requirement catalogue as [interface and device requirements](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT), and the screen inventory as [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS).

## 1. Reading rules

Writers apply the rules from CLI-ARCH to each row: device-code sign-in for human operators, client-credentials service account mode for automation, flags over environment over profile over default, stdout for data and stderr for progress and errors, and one exit code per invocation (0 success, 2 usage, 3 auth, 4 validation including not-found, 5 transient or network, 6 conflict or replay; code 1 reserved).

**Auth scope.** Each row names the minimum grant the API checks. Scope labels stay Proposed. The API enforces scope and role together on each call. Zero row grants CLI authority beyond the API decision (CLI-ARCH Section 1, hard rule).

**Dry-run.** Each mutating row accepts `--dry-run`: the CLI renders the request, sends zero mutation, marks the payload `dryRun: true`, and exits 0. Rows marked "dry-run default" render a preview on each bare invocation.

**Destructive rule.** A destructive leaf sends one mutating request only after two proofs: an explicit `--confirm <target>` flag carrying the exact target slug or ID, and, in an interactive terminal, a typed confirmation of the same slug or ID at the prompt. A mismatch aborts with exit 2 and zero request. In a pipe or script, the CLI refuses a destructive leaf without `--confirm`, prints the preview, and exits 2. `--confirm` bypasses zero authentication, tenant resolution, or authorization control.

**Idempotency.** Each mutating row sends one generated UUID `Idempotency-Key` per invocation, reuses the key across transport retries, and accepts `--idempotency-key <uuid>` for one deliberate replay. A matching replay prints the stored result with `replayed: true` and exits 6. Key reuse with a different payload exits 6 and changes zero state. Read rows send zero key.

**Output shapes.** Table output prints a header row plus one row per record on stdout and a summary line on stderr. Machine output (`--output json`, `--output yaml`) prints one envelope with `data` and `meta` keys on stdout and zero payload on stdout after a failure. Sample shapes in this catalog abbreviate each form.

## 2. Session commands

| ID | Syntax sketch | Auth scope | Dry-run / destructive / idempotency | Example and sample output shape | Status |
|---|---|---|---|---|---|
| CLI-01 | `lockerhub auth login [--profile <name>] [--base-url <url>]` | Device authorization grant; MFA step at the identity provider | No mutation payload; no idempotency key | `lockerhub auth login` then stderr `Signed in as operator@example (profile default)`; exit 0 | Proposed |
| CLI-02 | `lockerhub auth status` | Stored session or service account session | Read-only; no idempotency key | `lockerhub auth status --output json` then stdout `{"data":{"subject":"operator@example","profile":"default","tenant":"acme","tokenExpiresAt":"2026-12-15T10:00:00Z"}}` | Proposed |
| CLI-03 | `lockerhub auth logout` | Stored session revoke | Revokes the session credential; no idempotency key; a failed revocation still clears local state and exits 3 | `lockerhub auth logout` then stderr `Signed out (profile default)`; exit 0 | Proposed |

## 3. Bootstrap commands

| ID | Syntax sketch | Auth scope | Dry-run / destructive / idempotency | Example and sample output shape | Status |
|---|---|---|---|---|---|
| CLI-04 | `lockerhub tenant create --slug <slug> --name "<name>" --plan <plan> [--dry-run] [--idempotency-key <uuid>]` | Platform scope (`tenant:create`) | Mutating; `--dry-run` previews with zero request; idempotency key on the create call | `lockerhub tenant create --slug acme --name "Acme Ltd" --plan standard` then stdout table row `tenantId slug status plan` plus one record row; stderr prints the audit reference | Proposed |
| CLI-05 | `lockerhub tenant import --file <path> [--apply] [--confirm <slug>] [--idempotency-key <uuid>]` | Platform scope (`tenant:create`) | Dry-run default; `--apply` plus `--confirm <slug>` and typed confirmation send the import; idempotency key on the import call | `lockerhub tenant import --file acme.json --dry-run` then stdout `{"data":{"slug":"acme","steps":4,"wouldCreate":true},"meta":{"dryRun":true}}`; exit 0 with zero request sent | Proposed |
| CLI-06 | `lockerhub tenant get <tenantId>` and `lockerhub tenant list [--status <status>] [--page-size <n>] [--page-token <token>]` | Platform scope (`tenant:read`) | Read-only; no idempotency key | `lockerhub tenant list` then a two-row table (`Tenant ID`, `Slug`, `Status`, `Plan`) and stderr `2 tenants (page 1 of 1)` | Proposed |

## 4. Facilities and devices commands

| ID | Syntax sketch | Auth scope | Dry-run / destructive / idempotency | Example and sample output shape | Status |
|---|---|---|---|---|---|
| CLI-07 | `lockerhub device onboard --facility <facilityId> --kind <kind> --label <label> [--dry-run] [--idempotency-key <uuid>]` | Tenant device scope (`device:create`) with hardware integrator grant | Mutating; `--dry-run` previews the enrolment request; idempotency key on the enrolment call; the platform issues zero door command from this leaf | `lockerhub device onboard --facility F-01 --kind controller --label CTRL-ACME-07 --dry-run` then stdout field block `deviceId facilityId state` with `state: pending` and `meta.dryRun: true` | Proposed |
| CLI-08 | `lockerhub device diagnostics <deviceId>` and `lockerhub locker diagnostics <lockerId>` | Tenant read scope (`device:diagnostics`, `locker:diagnostics`) | Read-only; no idempotency key | `lockerhub --tenant acme locker diagnostics LK-1042` then a field block: `lockerId LK-1042`, `doorState closed`, `lastTelemetry 2026-12-15T09:41:07Z`, `alerts none` | Proposed |
| CLI-09 | `lockerhub locker list [--facility <facilityId>] [--page-size <n>] [--page-token <token>]` and `lockerhub locker get <lockerId>` | Tenant read scope (`locker:read`) | Read-only; no idempotency key | `lockerhub locker list --output json` then stdout `{"data":[...records...],"meta":{"pageSize":50,"totalItems":12}}` | Proposed |
| CLI-10 | `lockerhub locker inventory export --facility <facilityId> --output-format <json\|yaml> [--file <path>]` | Tenant read scope (`locker:read`) | Read-only export; no idempotency key; the export file carries zero credential value | `lockerhub locker inventory export --facility F-01 --file lockers-f01.json` then stdout `{"data":{"facilityId":"F-01","records":48,"format":"json"}}`; stderr prints the file path | Proposed |
| CLI-11 | `lockerhub locker inventory import --file <path> [--apply] [--confirm <facilityId>] [--idempotency-key <uuid>]` | Tenant device scope (`locker:create`) | Dry-run default; `--apply` plus `--confirm <facilityId>` and typed confirmation send the import; idempotency key on the import call | `lockerhub locker inventory import --file lockers-f01.json` then stdout `{"data":{"facilityId":"F-01","rows":48,"valid":48,"invalid":0},"meta":{"dryRun":true}}`; exit 0 with zero request sent | Proposed |

## 5. Operations commands

| ID | Syntax sketch | Auth scope | Dry-run / destructive / idempotency | Example and sample output shape | Status |
|---|---|---|---|---|---|
| CLI-12 | `lockerhub assignment lookup <lockerId>` and `lockerhub assignment lookup --rental <rentalId>` | Tenant read scope (`assignment:read`) under support or site grant | Read-only; no idempotency key | `lockerhub assignment lookup LK-1042 --output json` then stdout `{"data":{"lockerId":"LK-1042","state":"occupied","rentalId":"R-881","expiresAt":"2026-12-16T09:00:00Z"}}` | Proposed |
| CLI-13 | `lockerhub credential revoke <credentialId> [--confirm <credentialId>] [--idempotency-key <uuid>]` | Tenant security scope (`credential:revoke`) | Dry-run default; a bare invocation previews with zero request; `--confirm <credentialId>` plus typed confirmation revoke; idempotency key on the revoke call | `lockerhub credential revoke CRED-5521` then stdout `{"data":{"credentialId":"CRED-5521","action":"revoke"},"meta":{"dryRun":true}}`; exit 0 | Proposed |

## 6. Contracts commands

| ID | Syntax sketch | Auth scope | Dry-run / destructive / idempotency | Example and sample output shape | Status |
|---|---|---|---|---|---|
| CLI-14 | `lockerhub contract openapi fetch [--version <major>] [--file <path>]` | Authenticated read scope (`contract:read`) | Read-only; no idempotency key; writes zero record | `lockerhub contract openapi fetch --version v1 --file openapi-v1.json` then stdout `{"data":{"version":"v1","bytes":184220,"savedTo":"openapi-v1.json"}}` | Proposed |
| CLI-15 | `lockerhub contract openapi inspect [--file <path> \| --version <major>] [--path-prefix <prefix>]` | Authenticated read scope (`contract:read`) | Read-only; no idempotency key | `lockerhub contract openapi inspect --version v1 --path-prefix /tenants` then a table (`Method`, `Path`, `Scope`) with one row per matching route | Proposed |
| CLI-16 | `lockerhub contract schema diff <baseFile> <headFile> [--strict]` | Authenticated read scope (`contract:read`) | Read-only; no idempotency key; without `--strict` drift prints in the payload with exit 0; with `--strict` drift exits 6 | `lockerhub contract schema diff openapi-v1.json openapi-v2.json` then stdout `{"data":{"breaking":0,"additive":3,"removed":0}}`; exit 0 | Proposed |

## 7. Support commands

| ID | Syntax sketch | Auth scope | Dry-run / destructive / idempotency | Example and sample output shape | Status |
|---|---|---|---|---|---|
| CLI-17 | `lockerhub audit export [--tenant <tenantId>] [--from <timestamp>] [--to <timestamp>] [--file <path>]` | Auditor or support read scope (`audit:export`); tenant-scoped export under the bound tenant grant | Read-only export; no idempotency key; the export carries zero credential value | `lockerhub audit export --from 2026-12-01T00:00:00Z --file audit-dec.json` then stdout `{"data":{"records":312,"format":"json"}}`; stderr prints the export path and audit reference | Proposed |
| CLI-18 | `lockerhub event replay inspect <eventId>` | Support or auditor read scope (`event:read`) | Read-only inspection; zero replay execution; no idempotency key | `lockerhub event replay inspect EVT-90112 --output json` then stdout `{"data":{"eventId":"EVT-90112","type":"rental.created","tenantId":"acme","occurredAt":"2026-12-15T08:12:00Z","schemaVersion":1}}` | Proposed |

## 8. Admin commands

| ID | Syntax sketch | Auth scope | Dry-run / destructive / idempotency | Example and sample output shape | Status |
|---|---|---|---|---|---|
| CLI-19 | `lockerhub tenant feature list`, `lockerhub tenant feature get <featureKey>`, `lockerhub tenant feature set <featureKey> --enabled <true\|false> [--dry-run] [--idempotency-key <uuid>]` | Platform or tenant admin scope (`feature:read` for list and get; `feature:set` for set) | List and get read-only; set mutating with `--dry-run` preview and idempotency key | `lockerhub tenant feature set parcel-delivery --enabled true --dry-run` then stdout `{"data":{"featureKey":"parcel-delivery","enabled":true},"meta":{"dryRun":true}}`; exit 0 | Proposed |
| CLI-20 | `lockerhub tenant sla get` and `lockerhub tenant sla check [--strict]` | Platform or tenant admin scope (`sla:read`) | Read-only; without `--strict` a read exits 0 and reports drift as `compliant: false`; with `--strict` drift exits 6 | `lockerhub tenant sla check --strict` then stdout lines `plan-limit PASS` and `support-window FAIL`; exit 6 on drift | Proposed |
| CLI-21 | `lockerhub tenant sla set --plan-limit <n> --support-window <value> [--dry-run] [--idempotency-key <uuid>]` | Platform scope (`sla:set`) | Mutating; `--dry-run` previews with zero request; idempotency key on the set call | `lockerhub tenant sla set --plan-limit 500 --dry-run` then stdout `{"data":{"planLimit":500},"meta":{"dryRun":true}}`; exit 0 | Proposed |

## 9. Traceability and status note

Writers trace session commands to SCR-CLI-001, bootstrap commands to SCR-CLI-002 tenant provisioning, facilities and devices commands to SCR-CLI-003 facility and controller provisioning, and support export commands to SCR-CLI-004 read-back verification and export, each in UX-SCREENS. Writers trace exit codes, dry-run, destructive confirmation, and idempotency behavior to IFR-015, IFR-016, and IFR-017 in IFDEV-CAT, and the shared API rules under each row to IFR-001 through IFR-009. Writers place the full architecture rules in CLI-ARCH.

Writers mark each command Proposed. Writers claim zero implemented command, zero executed example, and zero sample output from a live system. Each example and sample shape illustrates the output contract only. Writers record three open items in place: auth scope label names await A11 confirmation against the API scope catalogue; the `--confirm` flag name awaits alignment with the `--yes` name in IFR-016 (CLI-ARCH Section 6); and server-side dry-run support stays Unknown.

Approval record: none. Approver: Unknown. Date: 2026-12-15.
