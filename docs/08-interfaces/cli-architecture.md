---
id: CLI-ARCH
title: LockSys CLI Architecture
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
  - ISO/IEC/IEEE 42010
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys CLI Architecture (CLI-ARCH)

Owner: A7-dotnet-backend-architect (A7 Backend Architect), with A18 documentation input. Reviewers: A18-technical-documentation-engineer, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero implemented CLI commands and zero test evidence in this architecture. The tracked repository holds documentation only for this surface.

Checker note for parallel writers: Phase 09 writers produce sibling interface specifications in the same run. Writers name companion Phase 09 specifications in words and link confirmed documents only. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths and freeze details in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers link the governing requirement catalogue as [interface and device requirements](../04-requirements/interface-and-device-requirements.md) (IFDEV-CAT) and the screen inventory as [screen inventory](../../design/docs/screen-inventory.md) (UX-SCREENS).

## 1. Purpose and scope

Writers give operators one scriptable surface for tenant bootstrap, facility and device work, diagnostics, contract inspection, support evidence, and administration against the platform API. Operators run the same command in an interactive terminal and in a pipeline, read a table on screen and JSON or YAML in a script, and receive one documented exit code for every outcome.

The CLI runs online only. The CLI stores zero tenant record locally, queues zero mutation for later delivery, publishes zero direct MQTT message, and opens zero door, locker, or device directly. Every command calls the platform API. The API writes the durable record and the audit event. Scope out of this architecture: customer rental and pickup flows, courier deposit flows, kiosk presentation, firmware behaviour, and direct device protocol traffic. The platform API owns those contracts.

**Hard rule.** The CLI grants zero authority beyond the application authorization decision. The CLI sends the operator credential to the platform API on every call. The API enforces the same scope and role decision for a CLI call as for an office web call, compares the path tenant with the token tenant claim, and rejects a mismatch before a module handler runs. No CLI flag, profile, service account mode, confirmation flag, or dry-run setting bypasses authentication, tenant resolution, or API authorization. Writers record CLI authority beyond the web office as Unknown until the System Architect and A12 confirm a ruling.

## 2. User groups

Writers serve five user groups. Each group signs in as a named human operator or as a named service account, and the API applies the group grant on every call.

| User group | CLI work | Anchor actors |
|---|---|---|
| Platform engineers | Create and suspend tenants, read tenant state, export tenant data, check feature flags and SLA parameters | ACT-01 Platform Admin |
| Tenant onboarding automation | Bootstrap a tenant from a script, import tenant or locker inventory under dry-run first, verify read-back state after each step | Service account session; ACT-01 grant behind the pipeline credential |
| Hardware integrators | Register facilities, zones, locker banks, controllers, and lockers; run device and locker diagnostics; prove telemetry flow through API reads | ACT-10 Hardware Integrator, ACT-01 Platform Admin |
| Support | Run repeatable diagnostics, look up assignments, inspect audit and event records, export evidence, and revoke a credential under a preview | ACT-12 Support Agent, ACT-11 Security Auditor |
| Release and operations | Run contract inspection and schema diff in a pipeline, check SLA drift with a failing exit code, review audit exports before a release | Release pipeline service account; ACT-01 grant behind the pipeline credential |

Writers assign zero human CLI session to the API integrator role. The integrator acts through the platform API only.

## 3. Distribution and installation

Status: Proposed.

- Writers shape the product as one binary named `lockerhub`. An operator types `lockerhub <group> <verb> [arguments] [options]`.
- Writers build the command tree on a `RootCommand` with nested command groups, typed arguments for resource identity, and typed options for named modifiers. Model binding passes typed values into each handler.
- Writers record binary signing as Unknown. Writers record package channels and installer behaviour as Unknown pending a release decision from the release owner. Writers state no download source, checksum rule, or auto-update behaviour in this architecture.
- Writers ship shell completions through the `completion` command (Section 11). The operator reviews and appends the printed script personally. The CLI writes zero shell startup file automatically.

## 4. Command model

Writers run one fixed pipeline for every command: resolve configuration (Section 6), load or refresh credentials (Section 5), resolve the tenant, call the platform API, format output (Section 7), and map the outcome to an exit code (Section 9). Handlers hold command logic only; the pipeline owns authentication, tenant scoping, progress output, and error remapping.

Writers apply one syntax rule. An argument names the resource identity in reading order with zero flag prefix. An option modifies behaviour, filtering, output, or safety and carries a `--` prefix. Writers require exactly one primary resource argument per leaf, plus at most one child argument for a nested read. Writers reject an unknown argument or option with a usage error (exit 2) and print the corrected command form on stderr. Writers accept zero credential, token, or tenant secret as an argument or option, because shells record command lines in history and process lists.

Writers route every tenant-scoped leaf through `--tenant` and build the `/tenants/{tenantId}/...` resource path from the resolved tenant ID. Platform-level leaves act without a tenant scope. The CLI exits 2 before a scoped call when a flag, profile, and token tenant claim disagree, and the CLI prints both identifiers on stderr.

The companion catalogue in this folder, `cli-command-catalog.md` (CLI-CATALOG), lists each command with syntax, auth scope, safety flags, idempotency behaviour, an example invocation, and a sample output shape. Writers mark each catalogued command Proposed.

## 5. Authentication

Status: Proposed. Writers mark the device authorization grant, token lifetimes, and revocation endpoint Proposed until A12 confirms each item.

### 5.1 Device-code sign-in for human operators

`lockerhub auth login` runs these steps in order:

1. The CLI opens a device authorization request at the identity endpoint of the active base URL and receives a user code and a verification address.
2. The CLI prints the verification address and user code on stderr and opens the address in the operator browser when the terminal supports it. The CLI prints zero code to stdout, so machine-output pipelines keep a clean payload channel.
3. The operator approves the request in the browser and completes the MFA step at the identity provider.
4. The CLI polls the token endpoint at the server-returned interval, stops at the server-stated expiry, and stores the token pair in the operating system credential store (Section 5.3).
5. The CLI prints the signed-in subject and profile name on stderr and exits 0.

The CLI checks token expiry before every API call and refreshes an expired or expiring access token with the stored refresh token. The CLI exits 3 on a failed refresh, an expired refresh token, or a revoked session, and prints one instruction line on stderr: `Run lockerhub auth login to sign in again.` The CLI prompts for zero password and zero one-time code in the terminal. `lockerhub auth status` reports subject, profile, tenant scope, base URL, and token expiry, and exits 3 when the CLI holds zero valid credential. `lockerhub auth logout` revokes the refresh token at the server, deletes the local credential entry, and exits 0; a failed revocation still deletes the local entry and exits 3.

### 5.2 Service account mode for automation

A pipeline authenticates with the client credentials grant. The pipeline injects the client ID and client secret through the CI secret store as the environment variables `LOCKERRHUB_CLIENT_ID` and `LOCKERRHUB_CLIENT_SECRET`. The CLI reads each value from the environment only. Writers state variable names in this architecture and state zero secret value anywhere.

The CLI requests a short-lived access token, holds the token in memory for the process lifetime, and writes zero token to disk. Process exit discards the token. The API rejects a call outside the granted service scope with a forbidden problem, and the CLI exits 3. The CLI escalates zero service account session into an interactive operator session.

### 5.3 Token storage duties

- The CLI stores human-session tokens only in the operating system credential store (macOS Keychain, Windows Credential Manager, or the Linux Secret Service). The CLI keys each entry by profile, base URL, and subject. Two profiles share zero token.
- The CLI writes zero token to the config file, an environment file, a log line, an argument, or stdout. Problem text, request summaries, and dry-run previews carry zero `Authorization` value.
- The CLI fails closed when the operating system store stays unavailable: the CLI prints the store error on stderr and exits 3. The CLI offers zero plaintext file fallback.
- Sign-in and session status map to SCR-CLI-001 in the screen inventory. Status output shows store state and zero token value.

## 6. Configuration and precedence

Writers define global options once on the root command. Every leaf inherits each value. Writers resolve each setting in one fixed order, highest first:

1. The command line flag value.
2. The `LOCKERRHUB_*` environment variable.
3. The active profile value in the user config file.
4. The built-in default.

| Global option | Default | Environment variable | Effect |
|---|---|---|---|
| `--tenant <tenantIdOrSlug>` | none | `LOCKERRHUB_TENANT` | Selects the tenant scope for scoped calls |
| `--profile <name>` | `default` | `LOCKERRHUB_PROFILE` | Selects a named profile: base URL, default tenant, default output format, timeout |
| `--output <table\|json\|yaml>` | `table` | `LOCKERRHUB_OUTPUT` | Selects the stdout format (Section 7) |
| `--base-url <url>` | profile value | `LOCKERRHUB_BASE_URL` | Overrides the platform API base URL for the invocation |
| `--timeout <seconds>` | `30` | `LOCKERRHUB_TIMEOUT` | Bounds each API call; the CLI exits 5 at the timeout |
| `--quiet` | off | `LOCKERRHUB_QUIET` | Suppresses progress and informational stderr output |
| `--dry-run` | off; forced on for delete, suspend, import, and credential revoke previews | `LOCKERRHUB_DRY_RUN` | Renders the request and sends zero mutation (Section 8) |
| `--confirm <target>` | none | zero environment equivalent | Confirms a destructive leaf in a script (Section 8) |

Writers read the user config file from the operating system config directory. The config file holds non-secret settings only: profile names, base URLs, default tenant, default output format, and timeout. Writers forbid secrets in the config file without exception. Secret material travels in environment variable names only, per Section 5.2. The confirmation flag carries zero environment equivalent, so a profile or a shell export alone confirms zero deletion. `auth status` prints the resolved profile, tenant, and base URL so an operator verifies the effective configuration before a mutation. Status output prints zero credential material.

Flag naming note: the end-to-end CLI design named the script confirmation flag `--yes`, and IFR-016 states that name. This architecture and CLI-CATALOG use `--confirm <target>` per the Phase 09 brief. Writers mark flag-name alignment between `--confirm` and `--yes` as a Proposed decision for A12 and A0 to confirm at review. The typed-confirmation rule in Section 8 holds under either name.

## 7. Output formats

Writers keep two channels apart. Stdout carries data only. Stderr carries progress, prompts, warnings, and errors. A script captures stdout and parses a stable payload. A human reads progress on the terminal.

**Table (default).** The CLI prints a headed ASCII table, one row per record, sized to the terminal width. The CLI prints zero colour when stdout redirects to a file or pipe. The CLI prints a trailing summary line on stderr with the record count and page position. Table headers name fields in operator words, not wire keys.

**Machine formats.** `--output json` and `--output yaml` emit the identical key set. Keys use lower camelCase and stay stable within a major CLI version. JSON mode wraps records in one envelope: `data` holds the record or records, and `meta` holds pagination plus `dryRun` and `replayed` markers where Section 8 applies. On failure the CLI writes one problem object on stderr and zero payload on stdout, with `traceId` and `errorCode` in the machine-readable problem. `--quiet` suppresses progress, page summaries, and confirmation echoes on stderr, emits the full stdout payload, and suppresses zero error output.

**Progress.** Long operations print progress to stderr with a counter. Single fast reads print zero progress line.

**Paging.** `--page-size <n>` maps to the API `limit` parameter and caps at 500; the CLI exits 2 above the cap. `--page-token <token>` maps to the API `cursor` parameter. The CLI rejects numeric page selection as a usage error (exit 2) before a mutating API call. `--all` follows each next page to the end and emits one payload.

## 8. Safety rules: dry-run, destructive confirmation, idempotency

### 8.1 Dry-run preview

Each mutating command accepts `--dry-run`. A preview renders the request (target, method, path, consequence summary) and sends zero mutation. A preview exits 0 and marks the payload `dryRun: true` in machine output. Destructive and bulk leaves default to preview: tenant delete, tenant suspend, tenant import, locker inventory import, and credential revoke. The CLI renders each preview locally and sends zero request. A server-side dry-run mode stays Unknown until the API owner confirms one.

### 8.2 Destructive confirmation

A destructive leaf requires two proofs before the CLI sends one mutating request:

1. An explicit `--confirm <target>` flag that carries the exact target slug or ID.
2. In an interactive terminal, a typed confirmation: the operator types the target slug or ID exactly at the prompt. A mismatch or an empty answer aborts the command, sends zero request, and exits 2.

With zero terminal attached (a pipe, a script, a CI job), the CLI refuses a destructive leaf without `--confirm`. The CLI prints the preview and exits 2. Interactive prompts block zero pipeline. Ordinary creates and updates run without a prompt and print the created or updated record on stdout with the audit reference on stderr. `--confirm` bypasses zero authentication step, zero tenant resolution step, and zero API authorization decision.

### 8.3 Idempotency keys

The CLI generates one UUID idempotency key per mutating invocation and sends the key in the `Idempotency-Key` header on each POST, PUT, and PATCH call. Transport retries inside one invocation reuse the same key. An operator passes `--idempotency-key <uuid>` on a mutating leaf for one deliberate replay, for example after a pipeline crash between the API call and the exit code read. Writers define the option on mutating leaves only.

The API scopes each key to tenant, authenticated subject, and endpoint, stores the first response under the key, and replays the stored response for a repeated key with an identical payload. A replay changes zero state, prints the stored result with `replayed: true`, and exits 6. A repeated key with a different payload returns a conflict problem, changes zero state, and exits 6. Writers mark the idempotency store contract Proposed. The key retention window stays Unknown.

## 9. Exit codes

Writers return exactly one exit code per invocation. Scripts branch on the code. Humans read the stderr message. Writers mark the full table Proposed.

| Exit code | Meaning | Trigger | CLI behaviour |
|---|---|---|---|
| 0 | Success | API success, or a completed dry-run preview, or an SLA check read without `--strict` | Prints the payload on stdout in the selected format |
| 1 | Reserved | Unhandled internal CLI fault | Prints the fault on stderr; scripts treat the run as failed |
| 2 | Usage error | Unknown command, argument, or option; missing required argument; invalid `--output` value; `--page-size` above 500; numeric page selection; tenant mismatch between flag and token; aborted typed confirmation; destructive leaf without `--confirm` in a non-interactive shell | Prints the usage line and the corrected command form on stderr; sends zero API mutation |
| 3 | Authentication or authorization failure | Zero credential; expired or revoked session; HTTP 401 or HTTP 403, including a disabled feature | Prints the problem on stderr and the sign-in instruction for credential failures; retries zero call silently |
| 4 | API validation failure | HTTP 400, HTTP 404 (not found), or HTTP 422 problems | Prints problem `type`, `title`, and `detail` on stderr; writes zero payload on stdout in machine mode |
| 5 | Network or transient server failure | DNS failure, connection refusal, TLS failure, timeout, HTTP 429, HTTP 5xx, or device failure | Prints the failure and any `Retry-After` value; retries a transport failure once with the same idempotency key, then exits 5 |
| 6 | Conflict or idempotency replay | HTTP 409 or HTTP 412 problems; a matching idempotency replay; key reuse with a different payload; `tenant sla check --strict` detects drift | Prints the conflict detail on stderr; a matching replay also prints the stored result on stdout with `replayed: true` |

Writers map each RFC 9457 problem to a code through the problem `type` suffix and zero through `detail` text. The suffix set stays Proposed for the API owner to confirm or replace. The code table stays stable under either outcome, because the CLI remaps codes through the published suffix table only.

## 10. Audit logging

The API writes one append-only audit record for each mutating call (corrections land as compensating records per SEC-025), keyed by actor, tenant, endpoint, and trace identifier. The audit record covers each CLI mutation with zero exception: tenant create and suspend, device onboarding, inventory import, credential revoke, feature flag set, and SLA set. The CLI sends the authenticated subject on every call so the API audit record names the operator or the service account. The CLI prints the audit reference on stderr after a create or update. Read commands write zero audit record from the CLI side. Writers mark audit export commands in CLI-CATALOG as the read-back path for audit evidence (SCR-CLI-004).

## 11. Shell completions

Status: Proposed. Writers ship completions through `lockerhub completion <shell>` for bash, zsh, and powershell (`pwsh`). The command prints a native script; the operator installs the script once per shell profile. The generator also covers fish and nushell as Proposed additions.

Static completions cover command names, leaf verbs, argument placeholders, and every declared option. Dynamic completions offer tenant IDs and slugs for `--tenant` and resource IDs for locker, device, facility, invoice, parcel, rental, and audit event arguments. Dynamic sources read a local cache of identifiers and display names only, with a Proposed five-minute lifetime per profile and tenant. The cache holds zero token, zero customer name, zero parcel recipient, and zero evidence metadata. A completion failure returns the static candidates only and exits 0; zero completion path blocks the operator.

## 12. Verification hooks and traceability

Writers attach one verification hook to each rule in this architecture. The QA Engineer owns the test plan. Writers mark each hook Proposed until a test run records a result.

| Hook | Coverage | Pass condition |
|---|---|---|
| Exit code sweep | One scripted invocation per exit code row and per problem type suffix (IFR-015) | The process code equals the documented code for each row |
| Safety tests | Each destructive leaf with and without `--dry-run`, `--confirm`, and a terminal (IFR-016) | A preview or an unconfirmed call sends zero mutating request; a confirmed call sends one |
| Idempotency tests | One mutating call, one transport retry, one deliberate replay (IFR-017) | Zero second state change; the replay prints `replayed: true` and exits 6 |
| Authentication tests | Device-code login against a stub identity endpoint, silent refresh, `auth logout`, service account mode | Zero token reaches config, stdout, stderr, or logs; failure exits 3 with zero plaintext fallback |
| Output snapshots | Each leaf in table, JSON, and YAML modes with scrubbed IDs and timestamps | Stdout matches the golden payload; JSON and YAML key sets match key for key |
| Completion tests | `completion` for bash, zsh, and powershell; the hidden callback against a stub API | Each script holds every group and leaf name; dynamic candidates stay tenant-scoped |

Traceability: writers trace the online-only posture, device-code auth, exit codes, completions, and safety rules to IFR-015, IFR-016, and IFR-017 in IFDEV-CAT, and the common API rules under those rows to IFR-001 through IFR-009. Writers trace sign-in to SCR-CLI-001, tenant provisioning to SCR-CLI-002, facility and controller provisioning to SCR-CLI-003, and read-back verification and export to SCR-CLI-004 in UX-SCREENS. The office web specification names zero CLI duty. Writers state each Unknown in place: binary signing, package channels, token lifetimes, server-side dry-run mode, and the idempotency retention window.

Approval record: none. Approver: Unknown. Date: 2026-12-15.
