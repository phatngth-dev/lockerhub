# LockSys CLI Design: Operator Command Line Against the Platform API

Governing standard: ISO/IEC/IEEE 15289 applies to this CLI guide as a document product. Writers structure this guide as the document product and record no clause content from memory.
Practice reference (not a governing standard): 12-factor CLI conventions. Writers label every rule that draws on that practice reference as a practice rule in the text.
Owner roles: CLI Designer (`docs/01-roles/devops-sre.md` names the DevOps and SRE ownership context for pipelines, environments, and secrets), with the Backend Engineer (`docs/05-projects/locksys/05-development/api-contracts.md`).
Reviewers: Security Engineer, QA Engineer, Support and Operations.
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.
Overall status: Proposed.

Writers design every command against the REST conventions in the sibling document `08-api-device-design.md` in this folder: `/tenants/{tenantId}/...` resource paths, tenant isolation from the authenticated principal, and the problem type mapping in Section 7. Writers link to `08-api-device-design.md` for the authoritative path list, schema fields, pagination rule, and error types. Screen-by-screen CLI and API documentation rules live in [design/docs/m3/api-cli.md](../../../../design/docs/m3/api-cli.md). Writers mark each divergence from `docs/05-projects/locksys/05-development/api-contracts.md` Sections 2, 6, and 7 as Proposed until the owner of document 08 confirms the rule.

## 1. Purpose and scope

Writers give operators one repeatable, scriptable surface for provisioning, diagnostics, export, and audit work against the platform API. Operators run the same command in an interactive terminal and in a pipeline, read a table on screen and JSON in a script, and receive one documented exit code for every outcome.

Writers serve these actors through the CLI:

| Actor | CLI use | Source |
|---|---|---|
| ACT-01 Platform Admin | Creates and suspends tenants, exports tenant data, checks feature flags and SLA parameters | `docs/05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md` Section 2; `docs/05-projects/locksys/01-requirements/srs.md` Section 6.1, FR-001 to FR-007 |
| ACT-06 IT Admin | Runs device and locker diagnostics, checks device checkout and maintenance state through linked commands | Discovery Section 2; SRS Section 6.6, FR-031 to FR-036; Section 6.11, FR-061 to FR-066 |
| ACT-10 Hardware Integrator | Proves telemetry flow, lists controllers and readers, and runs locker diagnostics | Discovery Section 2; SRS Section 6.2, FR-010 |
| Support and Operations (grouped) | Runs repeatable diagnostics, audit queries, parcel and rental lookups, and evidence export checks | Discovery Sections 2 and 3, CLI row: ACT-01, ACT-06, ACT-10, Support/Operations |

Writers grant no CLI authority beyond the web office. Discovery Section 8, question 12, records CLI authority beyond the web office as Unknown, with the System Architect and the Security Engineer as owners. The CLI sends the operator credentials to the platform API, and the API applies the same RBAC decision on every call. Writers state no offline CLI authority. Discovery Section 3 states the posture in one line: "Online operator tool against the platform API."

The CLI therefore runs online only. The CLI stores no tenant record locally, queues no mutation for later delivery, and opens no door, locker, or device directly. Every command calls the platform API, and the API writes the durable record and audit event. Journey D in Discovery Section 5.4 states the same rule for provisioning: an operator repeats or verifies provisioning through the CLI against the platform API, and the CLI writes no tenant record outside the platform API.

Scope in here: the full command tree, global options, authentication, output contract, safety rules, exit codes, shell completions, the C1 terminal frame plan, and verification hooks. Scope out here: customer rental and pickup flows, courier deposit flows, kiosk presentation, firmware behaviour, and direct MQTT publication. The platform API and device layer document (08) owns those contracts. Writers assign no human CLI session to ASTAKE-INT-01, the API integrator role that Discovery Section 2 marks Assumption: the integrator acts through the platform API only.

## 2. Command tree

Writers name the binary `lockerhub`. An operator types `lockerhub <group> <verb> [arguments] [options]`. Writers build the tree as a System.CommandLine `RootCommand` with nested `Command` groups, `Argument` values for resource identity, and `Option` values for named modifiers. Model binding passes typed argument and option values into each handler, so each handler receives parsed values instead of raw strings.

Writers verified the library facts through Context7 (`/websites/deepwiki_dotnet_command-line-api`, retrieved 2026-12-15): the library organizes parsing around a `RootCommand`, `Command`, `Option`, and `Argument` symbol hierarchy with model binding; `GetCompletions` and custom completion sources supply context-aware completions; and `System.CommandLine.StaticCompletions` generates native completion scripts for bash, zsh, pwsh, fish, and nushell. Writers also retrieved matching lines through Firecrawl search on 2026-12-15: the Microsoft Learn page states "Add subcommands to the root for applications" that perform more than one action (https://learn.microsoft.com/en-us/dotnet/api/system.commandline.rootcommand?view=net-11.0-pp), and a retrieved build guide states "The RootCommand is the main entry point of your CLI tool" (https://dev.to/chakewitz/building-command-line-tools-with-c-and-systemcommandline-gb7). Writers treat both retrieved lines as entry point evidence only. Writers design the pipeline in this section as a Proposed design decision.

Writers run one fixed pipeline for every command: resolve configuration (Section 3), load or refresh credentials (Section 4), resolve the tenant (Section 3), call the platform API, format output (Section 5), and map the outcome to an exit code (Section 7). Handlers contain command logic only. The pipeline owns authentication, tenant scoping, progress output, and error remapping, so no handler reimplements those rules.

### 2.1 Full command tree with traceability

Writers trace each leaf to one FR group in `docs/05-projects/locksys/01-requirements/srs.md` Section 6 and to the owning module file. Writers map each leaf to a `/tenants/{tenantId}/...` REST resource in `08-api-device-design.md`; writers mark every REST path in this table Proposed until document 08 confirms the path.

| Command | Platform API resource (Proposed, owned by 08) | FR trace | Module |
|---|---|---|---|
| `lockerhub auth login` | OAuth 2.0 device authorization endpoint (Section 4) | FR-074, FR-077 (SRS 6.13) | identity-users |
| `lockerhub auth logout` | Token revocation endpoint (Section 4) | FR-074 (SRS 6.13) | identity-users |
| `lockerhub auth status` | Token introspection plus `/self` read | FR-074, FR-077 (SRS 6.13) | identity-users |
| `lockerhub tenant list` | `GET /tenants` | FR-001 (SRS 6.1) | tenants |
| `lockerhub tenant get <tenantId>` | `GET /tenants/{tenantId}` | FR-001, FR-002 (SRS 6.1) | tenants |
| `lockerhub tenant create` | `POST /tenants` | FR-001, FR-002 (SRS 6.1) | tenants |
| `lockerhub tenant update <tenantId>` | `PUT /tenants/{tenantId}` | FR-001, FR-002 (SRS 6.1) | tenants |
| `lockerhub tenant suspend <tenantId>` | `POST /tenants/{tenantId}/suspend` | FR-005 (SRS 6.1) | tenants |
| `lockerhub tenant reactivate <tenantId>` | `POST /tenants/{tenantId}/reactivate` | FR-005 (SRS 6.1) | tenants |
| `lockerhub tenant delete <tenantId>` | `DELETE /tenants/{tenantId}` | FR-007 (SRS 6.1) | tenants |
| `lockerhub tenant export <tenantId>` | `POST /tenants/{tenantId}/exports` | FR-006 (SRS 6.1) | tenants |
| `lockerhub tenant export status <tenantId> <exportId>` | `GET /tenants/{tenantId}/exports/{exportId}` | FR-006 (SRS 6.1) | tenants |
| `lockerhub tenant feature list` | `GET /tenants/{tenantId}/features` | FR-003, FR-049, FR-085 (SRS 6.1, 6.9, 6.15) | tenants, pricing-plans |
| `lockerhub tenant feature get <featureKey>` | `GET /tenants/{tenantId}/features/{featureKey}` | FR-003 (SRS 6.1) | tenants |
| `lockerhub tenant feature set <featureKey>` | `PUT /tenants/{tenantId}/features/{featureKey}` | FR-003 (SRS 6.1) | tenants |
| `lockerhub tenant sla get` | `GET /tenants/{tenantId}/sla` | FR-004 (SRS 6.1) | tenants |
| `lockerhub tenant sla check [--strict]` | `GET /tenants/{tenantId}/sla` plus plan read | FR-004, FR-049 (SRS 6.1, 6.9) | tenants, rentals |
| `lockerhub tenant sla set` | `PUT /tenants/{tenantId}/sla` | FR-004 (SRS 6.1) | tenants |
| `lockerhub facility site list|get|create|update|delete` | `GET|POST /tenants/{tenantId}/sites`, `GET|PUT|DELETE /tenants/{tenantId}/sites/{siteId}` | FR-008 (SRS 6.2) | facilities |
| `lockerhub facility zone list|get|create|update|delete` | `/tenants/{tenantId}/zones`, `/tenants/{tenantId}/zones/{zoneId}` | FR-008 (SRS 6.2) | facilities |
| `lockerhub facility locker-bank list|get|create|update|delete` | `/tenants/{tenantId}/locker-banks`, `/tenants/{tenantId}/locker-banks/{lockerBankId}` | FR-008 (SRS 6.2) | facilities |
| `lockerhub facility ada report` | `GET /tenants/{tenantId}/facilities/ada-report` | FR-011 (SRS 6.2) | facilities |
| `lockerhub locker list|get` | `GET /tenants/{tenantId}/lockers`, `GET /tenants/{tenantId}/lockers/{lockerId}` | FR-008, FR-009 (SRS 6.2) | facilities |
| `lockerhub locker create|update` | `POST /tenants/{tenantId}/lockers`, `PUT /tenants/{tenantId}/lockers/{lockerId}` | FR-008 (SRS 6.2) | facilities |
| `lockerhub locker disable <lockerId>` | `POST /tenants/{tenantId}/lockers/{lockerId}/disable` | FR-008, FR-013 (SRS 6.2, 6.3) | facilities, assignment-engine |
| `lockerhub locker enable <lockerId>` | `POST /tenants/{tenantId}/lockers/{lockerId}/enable` | FR-008 (SRS 6.2) | facilities |
| `lockerhub locker diagnostics <lockerId>` | `GET /tenants/{tenantId}/lockers/{lockerId}/diagnostics` | FR-009, FR-010 (SRS 6.2) | facilities |
| `lockerhub rental list|get` | `GET /tenants/{tenantId}/rentals`, `GET /tenants/{tenantId}/rentals/{rentalId}` | FR-049 to FR-054 (SRS 6.9) | rentals |
| `lockerhub rental create` | `POST /tenants/{tenantId}/rentals` | FR-015, FR-016, FR-050 (SRS 6.3, 6.9) | rentals, assignment-engine |
| `lockerhub rental cancel <rentalId>` | `POST /tenants/{tenantId}/rentals/{rentalId}/cancel` | FR-053 (SRS 6.9) | rentals |
| `lockerhub rental override <rentalId>` | `POST /tenants/{tenantId}/rentals/{rentalId}/override` | FR-017 (SRS 6.3) | assignment-engine |
| `lockerhub parcel list|get` | `GET /tenants/{tenantId}/parcels`, `GET /tenants/{tenantId}/parcels/{parcelId}` | FR-025 to FR-030 (SRS 6.5) | parcels |
| `lockerhub parcel create` | `POST /tenants/{tenantId}/parcels` | FR-025, FR-026 (SRS 6.5) | parcels |
| `lockerhub parcel status <parcelId>` | `GET /tenants/{tenantId}/parcels/{parcelId}/status` | FR-026, FR-028 (SRS 6.5) | parcels |
| `lockerhub parcel return <parcelId>` | `POST /tenants/{tenantId}/parcels/{parcelId}/return-to-sender` | FR-029 (SRS 6.5) | parcels |
| `lockerhub billing invoice list|get` | `GET /tenants/{tenantId}/invoices`, `GET /tenants/{tenantId}/invoices/{invoiceId}` | FR-056, FR-058 (SRS 6.10) | billing |
| `lockerhub billing invoice download <invoiceId> --file <path>` | `GET /tenants/{tenantId}/invoices/{invoiceId}/document` | FR-056 (SRS 6.10) | billing |
| `lockerhub evidence list|get` | `GET /tenants/{tenantId}/evidence`, `GET /tenants/{tenantId}/evidence/{evidenceId}` | FR-037, FR-038 (SRS 6.7) | evidence |
| `lockerhub evidence export create` | `POST /tenants/{tenantId}/evidence/exports` | FR-040 (SRS 6.7) | evidence |
| `lockerhub evidence export list|get` | `GET /tenants/{tenantId}/evidence/exports`, `GET /tenants/{tenantId}/evidence/exports/{exportId}` | FR-040, FR-042 (SRS 6.7) | evidence |
| `lockerhub evidence export download <exportId> --file <path>` | `GET /tenants/{tenantId}/evidence/exports/{exportId}/document` | FR-040 (SRS 6.7) | evidence |
| `lockerhub device list|get` | `GET /tenants/{tenantId}/devices`, `GET /tenants/{tenantId}/devices/{deviceId}` | FR-010 (SRS 6.2) | facilities |
| `lockerhub device diagnostics <deviceId>` | `GET /tenants/{tenantId}/devices/{deviceId}/diagnostics` | FR-009, FR-010 (SRS 6.2) | facilities |
| `lockerhub audit query` | `GET /tenants/{tenantId}/audit-events` | FR-042 (SRS 6.7), NFR-013 (SRS Section 7) | evidence |
| `lockerhub audit get <auditEventId>` | `GET /tenants/{tenantId}/audit-events/{auditEventId}` | FR-038, FR-042 (SRS 6.7) | evidence |
| `lockerhub audit export` | `POST /tenants/{tenantId}/audit-events/exports` | FR-042 (SRS 6.7) | evidence |
| `lockerhub completion <shell>` | No API call; the CLI prints a shell script (Section 8) | Supports FR-001 to FR-090 operation; no FR owns completions | All groups |

Writers keep `tenant feature check` and `tenant sla check` in the tree because Discovery Section 3 names feature flag and SLA checks as a core CLI capability. The `check` leaves read state, compare the effective tenant configuration against the subscription plan, and print one PASS or FAIL line per item. Without `--strict`, the CLI exits 0 after a successful read and reports drift in the payload as `compliant: false`. With `--strict`, the CLI exits 6 (Section 7) when any item fails, so a pipeline fails on drift without parsing output.

Writers route every leaf through the tenant scope. A leaf that acts inside one tenant accepts the tenant through `--tenant` (Section 3) and builds the `/tenants/{tenantId}/...` path from the resolved tenant ID. Platform level leaves (`tenant list`, `tenant create`, `auth *`) act without a tenant scope. The API enforces tenant isolation on every call, and the CLI never trusts a tenant identifier that disagrees between the flag, the profile, and the token claim: the CLI exits 2 and prints both values on stderr.

### 2.2 Arguments versus options

Writers apply one rule. An argument names the resource identity in the path, in reading order, with no flag prefix. An option modifies behaviour, filtering, output, or safety, and carries a `--` prefix. Writers require exactly one primary resource argument per leaf, plus at most one child argument for a nested read such as `tenant export status <tenantId> <exportId>`.

| Form | Example | Rule |
|---|---|---|
| Argument | `lockerhub tenant get 8f14...` | Positional resource ID. The handler binds the value to a typed `Argument<T>` and places the value in the matching REST path segment. |
| Argument | `lockerhub locker diagnostics LK-1042` | Positional locker ID. Completion sources offer locker IDs for the active tenant (Section 8). |
| Option | `lockerhub tenant list --status active` | Named filter. The handler binds the value to a typed `Option<T>` and sends the value as a query parameter. |
| Option | `lockerhub tenant create --slug acme --name "Acme Ltd" --plan standard` | Named create fields. The handler sends the values in the request body. |
| Option | `lockerhub billing invoice download INV-2041 --file ./inv-2041.pdf` | Named output target. The option exists on download leaves only; `--output` (Section 3) still controls the report format. |
| Global option | `lockerhub --tenant acme locker list` | Inherited option on `RootCommand`. Every leaf inherits the value (Section 3). |

Writers reject unknown arguments and unknown options with a usage error (exit 2, Section 7) and print the corrected command form on stderr. Writers never accept credentials, tokens, or tenant secrets as arguments or options, because shells record command lines in history and process lists.

## 3. Global options, environment, and config file

Writers define the global options once on the `RootCommand`. System.CommandLine propagates the values to every leaf, and model binding delivers the resolved values to each handler. Writers treat this block as a practice rule from the 12-factor CLI practice reference: configuration arrives through flags and environment, and the binary runs identically on an operator laptop and in a pipeline. Writers label 12-factor guidance as practice reference throughout this document, never as a governing standard.

| Global option | Type and default | Environment variable | Effect |
|---|---|---|---|
| `--tenant <tenantIdOrSlug>` | String, no default | `LOCKERRHUB_TENANT` | Selects the tenant scope for `/tenants/{tenantId}/...` calls. The CLI accepts a tenant ID or a unique slug and resolves the slug through the API before the first scoped call. |
| `--profile <name>` | String, default `default` | `LOCKERRHUB_PROFILE` | Selects a named profile from the user config file: base URL, default tenant, default output format, and timeout. Profiles hold no credentials (Section 4). |
| `--output <table\|json\|yaml>` | Enum, default `table` | `LOCKERRHUB_OUTPUT` | Selects the stdout format (Section 5). |
| `--base-url <url>` | URL, default from the active profile | `LOCKERRHUB_BASE_URL` | Overrides the platform API base URL for the invocation. |
| `--timeout <seconds>` | Integer seconds, default 30 | `LOCKERRHUB_TIMEOUT` | Bounds each API call. The CLI aborts a call at the timeout and exits 5 (Section 7). |
| `--quiet` | Flag, default off | `LOCKERRHUB_QUIET=true` | Suppresses progress and informational stderr output (Section 5). |
| `--dry-run` | Flag, default off, forced on for delete and suspend previews | `LOCKERRHUB_DRY_RUN=true` | Renders the request and sends no mutation (Section 6). |
| `--yes` | Flag, default off | No environment equivalent | Confirms a destructive action in a script (Section 6). Writers refuse an environment equivalent, so a profile or shell export alone never confirms a deletion. |

Writers resolve each setting in one fixed precedence order, highest first:

1. The command line flag value.
2. The `LOCKERRHUB_*` environment variable.
3. The active profile value in the user config file.
4. The built-in default.

Writers read the user config file from the operating system config directory (`lockerhub/config.toml` under the per-user config path) and create no project local config file. A repository checkout therefore carries no tenant, endpoint, or credential defaults. The config file holds only non-secret settings: profile names, base URLs, default tenant, default output format, and timeout. Section 4 forbids secrets in the config file without exception.

Writers print the resolved profile, tenant, and base URL in `auth status` output, so an operator verifies the effective configuration before running a mutation. Writers never print credential material in any status output.

Precedence conflicts produce one deterministic result. When an operator passes `--tenant` and sets `LOCKERRHUB_TENANT` to a different value, the flag wins and the CLI notes the override on stderr. When the token carries a tenant claim that disagrees with the resolved tenant, the CLI exits 2 before any scoped call and prints both identifiers. Writers record both rules as Proposed design decisions for document 08 to confirm against the tenant claim rule in `docs/05-projects/locksys/05-development/api-contracts.md` Section 2 (ADR-002 tenant claim, Proposed).

## 4. Authentication design

Writers authenticate operators with the OAuth 2.0 device authorization grant. The grant fits a terminal with no browser redirect handler and no embedded web view. The flow mirrors the planned platform direction in `docs/05-projects/locksys/05-development/api-contracts.md` Section 2 (JWT with MFA per ADR-010, Proposed) and FR-074 plus FR-077 in SRS Section 6.13. Writers mark the device grant, token lifetimes, and revocation endpoint Proposed until document 08 and the Security Engineer confirm them.

`lockerhub auth login` runs these steps in order:

1. The CLI opens a device authorization request at the identity endpoint of the active base URL and receives a user code and a verification address.
2. The CLI prints the verification address and user code on stderr and opens the address in the operator browser when the terminal supports it. The CLI never prints the code to stdout, so `--output json` pipelines keep a clean payload channel.
3. The operator approves the request in the browser and completes MFA (FR-077) at the identity provider.
4. The CLI polls the token endpoint at the interval the server returns, stops at the server stated expiry, and stores the access token and refresh token in the operating system keychain (below).
5. The CLI prints `Signed in as <subject> (profile <name>)` on stderr and exits 0.

Expiry and refresh behaviour:

- The CLI checks the stored access token expiry before every API call.
- The CLI refreshes an expired or expiring access token silently with the stored refresh token, writes the new token pair to the keychain, and continues the call. The operator sees no prompt.
- The CLI exits 3 (Section 7) when the refresh fails, the refresh token expires, or the server revokes the session. The CLI prints one instruction line on stderr: `Run lockerhub auth login to sign in again.` The CLI never prompts for a password or a one-time code in the terminal.
- `lockerhub auth status` reports the subject, profile, tenant scope, base URL, and token expiry, and the CLI exits 3 when the CLI holds no valid credential.
- `lockerhub auth logout` revokes the refresh token at the server, deletes the keychain entry, and exits 0. A failed revocation still deletes the local entry and exits 3, so the operator can always clear local state.

Token storage:

- The CLI stores tokens only in the operating system credential store: macOS Keychain, Windows Credential Manager, or the Linux Secret Service through libsecret. The CLI keys each entry by profile, base URL, and subject, so two profiles never share a token.
- The CLI never writes a token to the config file, an environment file, a log line, an argument, or stdout. Writers state this rule as a hard design constraint, and Section 10 tests it.
- When the operating system store stays unavailable, the CLI fails closed: the CLI prints the store error on stderr and exits 3. The CLI offers no plaintext file fallback.
- The CLI scrubs tokens from every error path. Problem detail text, request summaries, and dry-run previews never echo an `Authorization` value.

Service account mode for CI:

- A pipeline authenticates with the OAuth 2.0 client credentials grant. The pipeline injects the client ID and client secret through the CI secret store as `LOCKERRHUB_CLIENT_ID` and `LOCKERRHUB_CLIENT_SECRET`. The CLI reads both values from the environment only.
- The CLI requests a short lived access token, holds the token in memory for the process lifetime, and writes no token to disk or keychain. The process exit discards the token.
- `docs/01-roles/devops-sre.md` assigns pipelines, environments, and secrets handling to the DevOps and SRE role, with the Security Engineer as the secrets control owner. The CLI document defines the mode and the variable names; the DevOps and SRE role owns secret provisioning, rotation, and pipeline wiring.
- A service account profile carries a narrow scope (for example `tenant:read` or `locker:diagnostics`). The API rejects any call outside the granted scope with a problem of type `forbidden`, and the CLI exits 3 (Section 7). The CLI never escalates a service account session into an interactive operator session.

Writers propagate the authenticated subject in the `Authorization` header on every call. The API records the subject, profile name where the client sends it, and tenant scope in the audit event for every mutation. Discovery Section 5.4, Journey D, and FR-001 acceptance items require an audit event for provisioning. Writers assume document 08 defines the exact header and claim names, and writers mark that assumption here rather than inventing claim names in the CLI.

## 5. Output design

Writers keep two channels strictly separate. Stdout carries data only. Stderr carries progress, prompts, warnings, and errors. A script captures stdout and parses a stable payload, while a human reads progress on the terminal. Writers state this channel rule as a 12-factor era practice rule, labelled as practice reference in the header.

Human table output (default):

- The CLI prints a headed ASCII table, one row per record, sized to the terminal width. The CLI reads the width from the terminal, wraps long values, and never emits colour when stdout redirects to a file or pipe.
- The CLI prints a trailing summary line on stderr, for example `12 tenants (page 1 of 3)`. Writers keep counts and page position off stdout so JSON consumers never parse them.
- Every table column header names the field in words an operator recognises (`Tenant ID`, `Slug`, `Status`), not the wire key.

Machine output (`--output json` and `--output yaml`):

- The CLI emits the same key set in both formats. Keys use lower camelCase and stay stable across releases within a major CLI version. Writers treat a key rename, a key removal, or a type change as a breaking CLI change and version the CLI major accordingly. Document 08 owns the wire field names; the CLI maps wire fields to stable CLI keys in one mapping table per command and never passes wire objects through unexamined.
- JSON mode wraps records in one envelope object: `data` holds the records or the single record, and `meta` holds pagination (`page`, `pageSize`, `totalItems`, `nextToken`) plus `dryRun` where Section 6 applies. Arrays sit under `data` in list commands. Writers mark the envelope shape Proposed and align the final shape with document 08.
- YAML mode emits the identical structure with identical keys, so a script swaps formats without changing its keys.
- Progress, prompts, and errors never enter stdout in machine mode. The CLI writes errors as one JSON problem object on stderr (Section 7) and writes nothing to stdout on failure, so `jq` consumers read an empty payload plus a documented exit code.

`--quiet`:

- The CLI suppresses progress lines, page summaries, and confirmation echoes on stderr.
- The CLI still emits the full stdout payload in the selected format. A quiet create still prints the created record, so scripts capture the new ID.
- The CLI never suppresses error output. Errors always reach stderr, quiet or not.

Progress:

- Long operations (exports, diagnostics over many lockers, audit export) print progress to stderr with a human readable counter, for example `Exporting tenant acme... 40%`. Writers update the line in place on a terminal and print plain lines when stderr redirects to a file.
- The CLI prints no progress line for a single fast read.

Paging flags:

| Flag | Effect |
|---|---|
| `--page-size <n>` | Requests `n` records per page. The CLI passes the value to the API pagination parameters document 08 defines. Writers mark the parameter names Proposed, because `docs/05-projects/locksys/05-development/api-contracts.md` Section 2 records the planned pagination rule as a JSON:API envelope promise (ADR-001, Proposed) and the legacy code rule as Unknown. |
| `--page <n>` / `--page-token <token>` | The user selects a specific page with this flag. The CLI supports whichever cursor form document 08 confirms and rejects the other form with a usage error. |
| `--all` | Follows every next page until the API returns no further token, printing one progress line per page on stderr. The CLI emits all records in one payload. |

Writers cap `--page-size` at a documented maximum (Proposed 500) and exit 2 above the cap, so one flag never triggers an unbounded scan. Writers route the cap decision to document 08 in the traceability note.

## 6. Safety rules for mutating commands

Writers classify every leaf as read or mutating. Read leaves (`list`, `get`, `status`, `diagnostics`, `query`, `check`) never prompt. Mutating leaves (`create`, `update`, `set`, `suspend`, `reactivate`, `delete`, `cancel`, `override`, `return`, `disable`, `enable`, `export create`) follow the rules in this section. The API applies RBAC on every mutating call, and the API records the audit event; the CLI adds preview and confirmation discipline on top.

Dry-run preview (default for delete and suspend):

- `tenant delete` and `tenant suspend` default to preview. Without `--yes` and without an interactive confirmation, the CLI renders the full request (target tenant ID and slug, API method and path, consequence summary) and sends no mutating request. Writers state the consequence summary from the FR acceptance items: suspension blocks all API access within one minute and preserves data (FR-005); deletion anonymizes PII within 30 days and retains anonymized financial records (FR-007), in SRS Section 6.1. The preview marks the payload `dryRun: true` in machine output and exits 0.
- An operator passes `--dry-run` explicitly on any mutating leaf to preview the request without sending it. The CLI renders the same preview and exits 0.
- When document 08 provides a server side dry-run mode, the CLI calls that mode and prints the server validation result inside the preview. Until document 08 confirms a server mode, the CLI renders the preview locally and sends no request at all. Writers mark the server mode Unknown.

Confirmation prompts:

- With a terminal attached, the CLI prompts before a destructive leaf (`tenant delete`, `tenant suspend`, `locker disable`, `rental cancel`) and requires the operator to type the target slug or ID exactly. A mismatch or an empty answer aborts the command, sends no request, and exits 2.
- With no terminal attached (a pipe, a script, a CI job), the CLI refuses a destructive leaf without `--yes`: the CLI prints the preview and exits 2. Interactive prompts never block a pipeline.
- Ordinary creates and updates (`tenant create`, `locker create`, `rental create`, `tenant feature set`) run without a prompt. The CLI prints the created or updated record on stdout and the audit reference on stderr.

`--yes` in scripts:

- An operator passes `--yes` to confirm a destructive leaf from a script. The CLI still prints the target summary on stderr before the call, so logs show what ran. `--quiet` suppresses that summary line and nothing else.
- Writers provide no environment variable for `--yes` (Section 3). A script states confirmation explicitly on the command line, and shell history plus pipeline logs record the decision.
- `--yes` never bypasses authentication, tenant resolution, or API authorization. The API still rejects out of scope calls.

Idempotency through the Idempotency-Key header:

- The CLI generates one UUID idempotency key per mutating invocation and sends the key in the `Idempotency-Key` header on POST, PUT, and PATCH calls. Retries inside one invocation (transport retry after a timeout) reuse the same key.
- An operator may pass `--idempotency-key <uuid>` on a mutating leaf to replay one intended operation deliberately, for example after a pipeline crash between the API call and the exit code read. Writers define the option on mutating leaves only.
- Document 08 must store the key with the tenant scope, the authenticated subject, and the resulting response. A replay with the same key and the same payload returns the stored result and changes no state. The CLI labels the replay in output (`replayed: true`) and exits 6 (Section 7), so a script distinguishes a fresh mutation from a replay.
- A replay with the same key and a different payload produces a conflict problem from the API. The CLI exits 6 and sends no second mutation.
- Writers mark the idempotency contract Proposed. `docs/05-projects/locksys/05-development/api-contracts.md` Section 2 states idempotency Unknown in all inspected sources, and Section 6 states no idempotency key rule. Writers therefore present this section as the CLI side proposal that document 08 must confirm or replace, and writers record the dependency in the traceability note.

## 7. Exit codes

Writers return exactly one exit code per invocation from the table below. Scripts branch on the code; humans read the stderr message. Writers map CLI parse failures to code 2 before any API call, and writers map every API problem (RFC 9457 Problem Details shape, Proposed alignment with document 08) through the problem `type` suffix.

| Exit code | Meaning | Trigger | CLI behaviour |
|---|---|---|---|
| 0 | Success | The API returns a success status, or the CLI completes a dry-run preview (Section 6), or `tenant sla check` without `--strict` completes a read | Prints the payload on stdout in the selected format. |
| 2 | Usage error | Unknown command, argument, or option; missing required argument; invalid `--output` value; `--page-size` above the cap; tenant mismatch between flag and token; aborted confirmation prompt; destructive leaf without `--yes` in a non-interactive shell | Prints the usage line and the corrected command form on stderr. Sends no API mutation. |
| 3 | Authentication or authorization failure | No credential, expired refresh token, revoked session, HTTP 401, HTTP 403 (including a disabled feature returning 403 per FR-003 acceptance items, SRS Section 6.1) | Prints the problem title and detail on stderr. Tells the operator to run `lockerhub auth login` for credential failures. Never retries silently. |
| 4 | API validation failure | HTTP 400, HTTP 404, HTTP 422 problems | Prints the problem `type`, `title`, and `detail` on stderr. In JSON mode the CLI emits one problem object on stderr and nothing on stdout. |
| 5 | Network or transient server failure | DNS failure, connection refusal, TLS failure, timeout (Section 3 `--timeout`), HTTP 429, HTTP 5xx | Prints the failure and, for HTTP 429, the `Retry-After` value from the problem extensions when the server sends one. Retries a transport failure once with the same idempotency key (Section 6), then exits 5. |
| 6 | Conflict or idempotency replay | HTTP 409 or HTTP 412 problems; idempotency replay with a matching payload; idempotency key reuse with a different payload; `tenant sla check --strict` detects drift | Prints the conflict detail on stderr. For a matching replay the CLI also prints the stored result payload on stdout with `replayed: true`, so the operator reads the original outcome. |

Writers map RFC 9457 problem types to codes by stable `type` suffix, never by parsing `detail` text:

| Problem `type` suffix (Proposed set for document 08) | HTTP status | Exit code |
|---|---|---|
| `urn:lockerhub:problem:unauthorized` | 401 | 3 |
| `urn:lockerhub:problem:forbidden` | 403 | 3 |
| `urn:lockerhub:problem:token-expired` | 401 | 3 |
| `urn:lockerhub:problem:feature-disabled` | 403 | 3 |
| `urn:lockerhub:problem:validation` | 422 | 4 |
| `urn:lockerhub:problem:bad-request` | 400 | 4 |
| `urn:lockerhub:problem:not-found` | 404 | 4 |
| `urn:lockerhub:problem:rate-limited` | 429 | 5 |
| `urn:lockerhub:problem:unavailable` | 503 | 5 |
| `urn:lockerhub:problem:conflict` | 409 | 6 |
| `urn:lockerhub:problem:precondition-failed` | 412 | 6 |
| `urn:lockerhub:problem:idempotency-replayed` | 200 or 201 replay | 6 |
| `urn:lockerhub:problem:idempotency-conflict` | 409 | 6 |

Writers note two alignment facts for document 08. First, `docs/05-projects/locksys/05-development/api-contracts.md` Section 2 records a Proposed JSON:API style error body (`errors`, `id`, `status`, `title`, `detail`, `source.pointer`) from the BMAD sample, and Section 6 states no schema beyond that sample. Second, writers propose the RFC 9457 `type` mapping in this table as the CLI contract and ask document 08 to adopt the type suffixes or publish the replacement mapping. The exit code table itself stays stable either way: the CLI remaps codes only through the published type table, never through message text. Writers reserve exit code 1 for an unhandled internal CLI fault and route every classified outcome through codes 0, 2, 3, 4, 5, and 6.

## 8. Shell completions

Writers ship completions through one command: `lockerhub completion <shell>`, where `<shell>` accepts `bash`, `zsh`, `pwsh`, `fish`, or `nushell`. The command prints a native script for the named shell. An operator installs the script once per shell profile, for example by appending the printed output to the shell startup file. Writers include no install step that writes shell files automatically; the operator reviews and appends the script personally.

Static completions:

- The `completion` command builds the script from the `RootCommand` tree with `System.CommandLine.StaticCompletions`, which the verified Context7 facts describe as the generator for native scripts across bash, zsh, pwsh, fish, and nushell. The generated script completes command names, leaf verbs, argument placeholders, and every declared option, including global options.
- The generated script calls a hidden internal callback, `lockerhub __complete`, with the words typed so far. Writers keep the callback out of `--help` output and out of the documented tree in Section 2.

Dynamic completions:

- The `__complete` callback resolves context-aware candidates through `GetCompletions` on the parse result, plus custom completion sources attached to the relevant `Argument<T>` and `Option<T>` symbols. Writers attach custom sources to the tenant argument, the `--tenant` option, and the locker, facility, device, invoice, parcel, rental, and audit event arguments.
- Custom sources read a local cache and call the platform API only on a cache miss. The tenant source caches tenant IDs and slugs from `GET /tenants`. The locker source caches locker IDs per tenant from the locker list resource. Writers set a Proposed cache lifetime of five minutes per profile and tenant, stored as IDs and slugs only under the per-user cache directory.
- The cache holds identifiers and display names only. The cache holds no token, no customer name, no parcel recipient, and no evidence metadata. Writers state this content rule so completion caching never becomes a second data store.
- A completion failure never blocks the operator. On a network error, an expired token, or a cache miss with no network path, the callback returns the static candidates only and exits 0. Shells print nothing extra, and the operator types the ID manually.
- Writers scope dynamic candidates to the resolved tenant (Section 3). A `--tenant` value on the command line overrides the profile value for completion purposes, and the callback never mixes locker IDs across tenants.

## 9. Mockup frame plan: frame C1

Writers name the single CLI mockup frame C1. The UI Designer renders C1 from this specification. Writers claim no built terminal from this frame plan.

Frame specification:

| Element | Specification |
|---|---|
| Canvas | 1200 x 760 px, dark terminal window, square corners on the window chrome |
| Title bar | 36 px high bar with the window title `lockerhub: acme (profile default)`. The bar shows the profile and tenant scope so a reviewer confirms scope at a glance. |
| Body | Monospace text area with 24 px padding, line height 1.5, prompt text `operator@workstation:~$` followed by the command. Command text renders in the primary foreground colour; output renders one step dimmer; the trailing summary line renders on stderr style. |
| Colours | Dark background, light neutral foreground, one accent colour for the prompt symbol, and one warning colour reserved for the `FAIL` marker in a check line. Writers mark every colour value Assumption until the UI Designer publishes the terminal theme tokens; Discovery and the design systems document assign the CLI to terminal conventions with no GUI design system (`02-design-systems.md` Section 1). |
| Status cues | C1 marks status with text (`active`, `suspended`, `FAIL`) in every case. Colour reinforces the text and never replaces it. |
| Annotations | Callout labels C1-A to C1-D sit outside the terminal body: C1-A names the prompt and command line, C1-B names the table header row, C1-C names the diagnostics field block, and C1-D names the stderr summary line. |

Command sequence inside C1:

```text
operator@workstation:~$ lockerhub tenant list
Tenant ID                          Slug        Status    Plan
8f14e45f-ea0a-4c1d-9b2a-...        acme        active    standard
77be1c10-...                       northwind   suspended standard
2 tenants (page 1 of 1)

operator@workstation:~$ lockerhub --tenant acme locker diagnostics LK-1042
lockerId       LK-1042
doorState      closed
lastTelemetry  2026-12-15T09:41:07Z
controller     CTRL-ACME-07 (online)
battery        82%
alerts         none
```

Writers treat every value in the sequence as illustrative sample data marked Assumption. The sequence demonstrates two output shapes the CLI must render: a multi-row table for `tenant list`, and a field block for a single-record diagnostics read. The UI Designer keeps both shapes inside the 1200 x 760 canvas without horizontal scrolling at the stated padding, and the designer records any overflow decision against this frame plan and shrinks no text below readability in silence.

## 10. Verification hooks

Writers attach one verification hook to every rule in Sections 2 to 9. The QA Engineer owns the test plan; the Backend Engineer owns the contract fixtures from document 08. Writers mark every hook Proposed until a test run records a result.

| Hook | Coverage | Pass condition |
|---|---|---|
| Help snapshots | Every leaf in Section 2.1: `lockerhub <group> <verb> --help` | The snapshot matches the golden help text exactly. A change to any argument, option, or global option fails the snapshot and forces a deliberate golden update with a traceability note. |
| Output snapshots | Every leaf in table, JSON, and YAML modes with a fixed terminal width, disabled colour, fixed profile, and scrubbed IDs and timestamps | Stdout matches the golden payload. JSON and YAML key sets match exactly, key for key. Table snapshots never enter machine mode assertions. |
| Contract tests against document 08 | Recorded or stubbed API responses for every leaf, including each problem type in Section 7 | The CLI maps each recorded problem to the documented exit code, prints the problem object on stderr in JSON mode, and prints nothing on stdout. A schema change in document 08 fails the mapping test until the CLI mapping table updates. |
| Safety tests | `tenant delete`, `tenant suspend`, `locker disable`, `rental cancel` with and without `--dry-run`, `--yes`, and a terminal | A dry-run or unconfirmed destructive call sends zero mutating requests to the stub API. A non-interactive destructive call without `--yes` exits 2. A confirmed call sends exactly one mutating request. |
| Idempotency tests | One mutating call, one transport retry, one deliberate replay with `--idempotency-key` | The stub API receives one state change. The replay prints `replayed: true` and exits 6. A same key different payload replay exits 6 and changes no state. |
| Authentication tests | Device code login against a stub identity endpoint, silent refresh, expired refresh, `auth logout`, service account mode with environment credentials | The CLI stores tokens only through the operating system store interface (mocked in tests), refreshes silently, exits 3 on refresh failure, and writes no token to config, stdout, stderr, or logs. Service account tokens stay in memory and vanish at process exit. |
| Completion tests | `lockerhub completion <shell>` for bash, zsh, pwsh, fish, and nushell; `__complete` callback against the stub API | Each generated script contains every group and leaf name from Section 2. Dynamic candidates return tenant-scoped IDs from cache, return static candidates only on network failure, and exit 0 in every case. |
| Exit code sweep | One scripted invocation per row of the Section 7 tables | The process exit code equals the documented code for each row, including the `tenant sla check --strict` drift case (exit 6) and the compliant case (exit 0). |
| Frame C1 check | The rendered C1 frame from UI Designer artwork | A reviewer confirms the 1200 x 760 canvas, both command shapes, text status cues without colour dependence, and annotations C1-A to C1-D against Section 9. |

Writers run the snapshot and contract suites in the pipeline the DevOps and SRE role owns (`docs/01-roles/devops-sre.md`: pipelines, environments, and release mechanics). A red snapshot blocks the release record until the CLI Designer updates the golden file and the Backend Engineer confirms the document 08 contract still holds. Writers record test outcomes in the release record, and writers claim no Implemented or Tested status from this design document alone.

## Traceability and status note

Writers trace the actor list and the online only posture to `docs/05-projects/locksys/11-end-to-end-system-design/01-discovery-ba-domain.md` Section 2 (ACT-01, ACT-06, ACT-10, Support/Operations), Section 3 (CLI row), Section 5.4 Journey D, and Section 8 question 12. Writers trace every FR group to `docs/05-projects/locksys/01-requirements/srs.md` Section 6: tenants FR-001 to FR-007 (6.1), facilities FR-008 to FR-011 (6.2), assignment FR-012 to FR-017 (6.3), access and identity FR-018 to FR-024 and FR-073 to FR-078 (6.4, 6.13), parcels FR-025 to FR-030 (6.5), IT assets FR-031 to FR-036 (6.6), evidence FR-037 to FR-042 (6.7), rentals FR-049 to FR-054 (6.9), billing FR-055 to FR-060 (6.10), maintenance FR-061 to FR-066 (6.11), and pricing FR-085 to FR-090 (6.15). Writers trace the API baseline to `docs/05-projects/locksys/05-development/api-contracts.md` Section 2 (conventions), Section 4 (planned platform sample endpoints), Section 6 (data schemas, errors, and security notes), and Section 7 (change and version policy). Writers trace the authoritative REST paths, problem types, pagination rule, and idempotency rule to the sibling document `08-api-device-design.md` in this folder. Writers trace pipeline and secret ownership to `docs/01-roles/devops-sre.md`. Writers trace the CLI design system assignment to `02-design-systems.md` Section 1 (terminal conventions, no GUI design system, 12-factor CLI guidance as practice reference). Writers verified System.CommandLine facts through Context7 `/websites/deepwiki_dotnet_command-line-api` and through Firecrawl search, both retrieved 2026-12-15, and writers cite the retrieved lines in Section 2.

Writers mark the whole document Proposed. Writers mark the device code grant details, the RFC 9457 type suffix set, the pagination parameter names, the idempotency store contract, the five minute completion cache lifetime, the page size cap of 500, the C1 colour values, and the C1 sample data as Proposed or Assumption as labelled in each section. Writers record three open dependencies for document 08 and the Security Engineer: `docs/05-projects/locksys/05-development/api-contracts.md` Sections 2 and 6 state idempotency and pagination rules Unknown and record a Proposed JSON:API style error body, so the CLI proposals in Sections 5, 6, and 7 need confirmation or replacement there; Discovery Section 8 question 12 leaves CLI authority beyond the web office Unknown, so the CLI claims no extra authority; and contradiction C-06 leaves the deployment mode Unknown, so the CLI treats the base URL as profile configuration and assumes no hosting topology. Approval record: none. Approver: Unknown. Date: 2026-12-15.
