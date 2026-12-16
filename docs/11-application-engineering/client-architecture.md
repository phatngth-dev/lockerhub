---
id: CLIENT-ARCH
title: LockSys Client Architecture (CLIENT-ARCH)
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A5-enterprise-system-architect
  - A7-dotnet-backend-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "a264d624500ceb3e20cc14763104bfcc0e6eef95"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - WCAG 2.2
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Client Architecture (CLIENT-ARCH)

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed. Reviewers: A5-enterprise-system-architect, A7-dotnet-backend-architect, and A0-documentation-architect. A5 architects supplied the container rows this architecture builds on. Technology choices in this document stay Proposed under ADR-017, status draft, approval evidence Unknown.

Checker note for parallel writers: Phase 07 writers produce sibling documents in `docs/11-application-engineering/` in the same run. Writers link sibling Phase 07 files from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 1. Purpose and reading rules

A8 architects the client tier here: the office web application, the operator and recipient PWA surfaces, the vendor kiosk boundary, and the operator CLI pointer. Readers open the [office web application specification](office-web-application-specification.md) for office portal detail, the [operator application specification](operator-application-specification.md) for field tasks, the [end user experience specification](end-user-experience-specification.md) for recipient tasks, the [kiosk and vendor UI boundary](kiosk-and-vendor-ui-boundary.md) for the vendor split, the [frontend security and session model](frontend-security-and-session-model.md) for session rules, the [offline and error state model](offline-and-error-state-model.md) for queue and error rules, and the [page API permission matrix](page-api-permission-matrix.md) for page-level traces.

Writers take surface assignments from the [design surface map](../../design/docs/surface-map.md) (DS-SURF): Material 3 on every interactive surface, adaptive on office web and API docs, large-screen on kiosk, and phone on operator and recipient. Writers take container assignments CONT-01 to CONT-05 from the [container architecture](../05-architecture/container-architecture.md) (ARCH-CONT). Writers take channel status from [ADR-017](../05-architecture/architecture-decisions/ADR-017-web-pwa-channels.md): option A (M3), responsive web and PWA for version 1, stays a Proposed recommendation pending sponsor ruling DEC-P00-01, with contradiction C-07 open. Writers take API duties from IFR-001 to IFR-022 in the [interface and device requirements catalogue](../04-requirements/interface-and-device-requirements.md). Writers take component states from CMP-01 to CMP-24 in the [component inventory](../../design/docs/component-inventory.md) (UX-COMP) and accessibility duties A11Y-001 to A11Y-010 from the [security, privacy, safety, and accessibility requirements](../04-requirements/security-privacy-safety-accessibility-requirements.md).

Writers mark each target rule Proposed. Writers mark zero target rule Approved in this document. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document proves no product implementation.

## 2. Verified current state

Writers ran the searches below on 2026-12-15 at HEAD `a264d624500ceb3e20cc14763104bfcc0e6eef95` on branch `feat/mockup-business-logic`. Each search ran against the tracked file list. Each result carries status Unknown or None for the client stack. Writers claim no framework, router, state library, component library runtime, or build pipeline from these results.

| Search | Command shape | Result | Status |
|---|---|---|---|
| Frontend and project manifests | `git ls-files` filtered for `package.json`, `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml`, `tsconfig*.json`, Vite, Next, Angular, Vue, Svelte, and webpack config names, plus `.csproj`, `.sln`, `Cargo.toml`, `go.mod`, `pom.xml`, `build.gradle`, `Gemfile`, `composer.json`, `deno.json` | Zero matches | None |
| Frontend source extensions | `git ls-files` filtered for `.ts`, `.tsx`, `.js`, `.jsx`, `.vue`, `.svelte`, `.razor`, `.cshtml` | Zero matches | None |
| Markup and style files | `git ls-files` filtered for `.html`, `.css` | Zero matches | None |
| JSON files in tracked set | `git ls-files` filtered for `.json` | Two matches: `design/mockups/annotations.json` and `design/mockups/design-tokens.json` | Tokens and mockup annotations hold data. Product code holds zero JSON manifest |
| PWA assets | `git ls-files` filtered for `service-worker`, `sw.js`, `manifest.webmanifest` | Zero matches | None |
| Phase 07 output folder | `docs/11-application-engineering/` listing before this file | Folder holds zero files | None |

Writers state the current position in one sentence: the tracked tree holds a documentation set, design tokens, and mockup artifacts, and holds zero frontend project. Host toolchain presence proves zero project adoption. The technology stack record and ARCH-CONT state the same caution for the backend runtime. Writers carry framework, routing, state management, component library runtime, localization library, and build pipeline as Unknown in this architecture. Section 4.6 sets candidate criteria for a later decision record. Writers pin zero candidate as Approved.

## 3. Target client architecture per surface

Writers map each surface to one container and one design dialect. Writers hold each row at Proposed status under ADR-017 and DEC-P00-01.

| Surface | Container | Design dialect | Client form (Proposed) | Status |
|---|---|---|---|---|
| SURF-WEB office web portal | CONT-01 | Material 3 adaptive | Browser web application, online | Proposed |
| SURF-OPS operator field app | CONT-02 | Material 3 phone | PWA-first, offline-tolerant queue for reads and confirmations | Proposed |
| SURF-REC recipient experience | CONT-03 | Material 3 phone | Responsive web and PWA, online with offline-tolerant reads | Proposed |
| SURF-KIOSK locker kiosk | CONT-04, vendor-owned | Material 3 large-screen for LockSys-specified screens | Vendor kiosk application under vendor ownership | Proposed; vendor boundary rules in the sibling boundary document |
| SURF-CLI operator CLI | CONT-05 | Terminal conventions | Terminal caller, online | Proposed |

### 3.1 Office web (SURF-WEB, CONT-01)

Writers build one shell for administrators and operators: platform admin, tenant admin, site manager, finance, and auditor. The shell holds a navigation rail, an app bar, and content regions. Width breakpoints in the token file set the rail form: 320px mobile, 768px tablet, 1024px desktop, 1440px desktop-xl. Writers collapse the rail to an icon rail or a menu entry at narrow widths and keep destination labels in text at each width. The app bar holds the tenant switcher, the account menu (CMP-02), and the connection state banner (CMP-18) where the surface variant calls for the banner.

Tenant context rules govern the shell. The app bar shows the active tenant after the first tenant selection, on each web screen. The tenant switcher writes an audit event on switch (DS-SURF cross-surface rule). The client sends the tenant in the API path on each tenant-scoped route (IFR-003). The gateway compares the path tenant identifier with the token tenant claim and rejects a mismatch with a `tenant_mismatch` problem. Platform tenant administration needs a platform scope (IFR-003). Writers hold tenant switch audit detail and scope values in the [frontend security and session model](frontend-security-and-session-model.md).

Routing model, Proposed: writers map one route pattern per issue. The pattern carries the tenant segment from IFR-003, one task segment, and opaque record identifiers (IFR-008). Task segments cover dashboard, tenant, facility, billing, maintenance, identity, and audit work from the CONT-01 responsibility row. Writers keep sort, filter, and page position in the route query where a task needs a shareable link, and writers drop zero task context on tenant switch. The client hides a destination a role cannot open (CMP-03, Den state). The API enforces the denial (IFR-004). A hidden facet proves zero authorization.

Writers hold dashboard push as Proposed. ARCH-CONT names real-time dashboard push from CONT-06 to CONT-01 and cites a SignalR proposal from the architecture description. Writers carry push transport as Unknown pending a contract record. A11Y-003 duties bind each push variant: a realtime update preserves keyboard focus, active sort, filter values, and any open dialog.

Component library, office web roles: writers draw office components from CMP-01 buttons, CMP-02 icon buttons, CMP-03 navigation, CMP-05 data grid with sort and filter toolbar, CMP-06 cards, CMP-07 form fields, CMP-08 dialogs, CMP-09 status badges, CMP-16 banners, CMP-17 loading indicators, CMP-18 connection state, CMP-19 live regions, CMP-20 locker map and facility selector, CMP-21 custody timeline and audit list, and CMP-22 toolbar and command bar. Section 4.1 governs token consumption for each component. Writers remap dialect labels per Section 3.5.

### 3.2 Operator and recipient PWA surfaces (SURF-OPS, CONT-02; SURF-REC, CONT-03)

Writers build operator and recipient tasks as PWA-first responsive web under ADR-017 option A. Native forms stay Proposed alternatives pending sponsor ruling DEC-P00-01. Writers hold zero native codebase in this architecture.

The operator shell uses Material 3 phone patterns: top brand row, large title, stacked cards, a stepper for multi-step tasks (deposit, pickup exception, maintenance), and full-width pill actions. Component roles: CMP-04 mobile navigation, CMP-06 cards, CMP-10 filter chips, CMP-11 segmented pickers, CMP-13 one floating action per screen, CMP-15 credential presentation, CMP-16 banners, CMP-18 connection state, and CMP-19 live regions. Scanning duties sit in the [operator application specification](operator-application-specification.md). Writers keep scanning input behind the same permission and audit rules as typed input. Device capability for scanning hardware reads Unknown per device class.

The recipient shell uses a simple linear flow with large targets: credential delivery, pickup or return confirmation, and support entry. Component roles: CMP-01, CMP-06, CMP-14 PIN entry web pattern, CMP-15 credential presentation with a wallet gate before zero credential value renders, CMP-16 error and overdue banners, and CMP-17 loading text. A11Y-010 requires plain-language credential and expiry instructions. Recipients with zero account session keep the kiosk path at full strength (A11Y-010). Writers hold recipient page detail in the [end user experience specification](end-user-experience-specification.md).

Offline-first shell duties, Proposed. Writers assign the service worker five duties per surface:

1. Precaches the application shell and static assets at install and serves the shell on a cold launch with zero network.
2. Caches assignment and credential reads for SURF-OPS within a retention window. Writers set the numeric window as Unknown in the [offline and error state model](offline-and-error-state-model.md).
3. Queues deposit and return confirmations with idempotency references, timestamps, locker identity, and credential event references (IFR-012). The worker attempts a sync on reconnect and on browser background-sync events where the browser supports the event. Browser background work limits vary by browser (ADR-017). Writers record zero support guarantee per browser.
4. Purges stale caches on version change and marks stale data with a disconnect time (CMP-18).
5. Holds zero door command in the queue. Door commands stay online pending a security rule (IFR-012, fail-closed default).

The platform revalidates assignment state and credential state, including revocation, before a queued item completes (IFR-012). The client renders Queued wording for queued items and sends zero success claim (DS-SYSTEM business wording rules). Writers keep queue storage scope, expiry, and discard rules in the sibling offline document. Writers hold cache storage of credential values as a security decision for A12 in the [frontend security and session model](frontend-security-and-session-model.md).

### 3.3 Kiosk vendor boundary pointer (SURF-KIOSK, CONT-04)

Writers hold the kiosk application under vendor ownership per model. This architecture sets zero LockSys-owned kiosk application. The [kiosk and vendor UI boundary](kiosk-and-vendor-ui-boundary.md) owns the split between LockSys-specified screens (Material 3 large-screen dialect, CMP-14 PIN entry, CMP-24 attract prompt and inactivity warning) and vendor-supplied interface areas. Writers label LockSys-owned and vendor-supplied areas on each kiosk screen (DS-SURF). Vendor capability per model reads Unknown until a device profile record states door, occupancy, tamper, and battery reporting support. Offline door behaviour reads Unknown with a Proposed fail-closed default. Readers find container duties in ARCH-CONT CONT-04.

### 3.4 CLI terminal pointer (SURF-CLI, CONT-05)

Writers hold the CLI as an online terminal caller with zero offline authority (Proposed, ARCH-CONT CONT-05). CLI output components sit in CMP-23: status words in text, errors on standard error, and one exit code per invocation (IFR-015). CLI authority stays at or below web authority (DS-SURF). The CLI previews mutating calls under dry-run and sends zero mutation for a preview (IFR-016). Writers hold CLI command detail outside this architecture. The page API permission matrix traces CLI leaves to API routes.

### 3.5 Component dialect remap

Writers record that the earlier dialect labels are resolved. Component inventory rows now carry Material 3 across interactive surfaces: adaptive on office web and API docs, large-screen on kiosk, and phone on operator and recipient. DS-SURF and the design system agree on that mapping. Writers carry CMP identifiers, required states (D, H, F, Dis, L, E, O, Den), accessibility notes, and size floors from the inventory. Writers remap the dialect column per DS-SURF before a screen spec builds a component. A8 owns the remap at the screen phase. Writers hold the remap as an open defect until screen specs land.

### 3.6 Server state and client state rules

Writers split state by ownership. CONT-01 to CONT-05 own zero system-of-record tables (ARCH-CONT). CONT-06 tables hold the record for each module.

| State class | Examples | Rule | Status |
|---|---|---|---|
| Server state | Tenant, facility, device, assignment, credential, custody, billing, and audit records | The client reads server state through the API client (Section 4.3) and treats each record as a cached copy. The client sends `If-Match` ETags on writes and honours `precondition_failed` at HTTP 412 (IFR-007) | Proposed |
| Client presentation state | Selected tenant in the app bar, open dialog, sort and filter values, stepper position, PIN reveal toggle | The client holds presentation state for the signed-in session. Tenant selection stays visible after the first selection. A realtime refresh preserves sort, filter, focus, and open dialogs (A11Y-003) | Proposed |
| Device-local queued state | Operator queued confirmations with idempotency references (IFR-012) | The client holds queued copies on device. The platform revalidates each item on reconnect. Expiry and discard values stay Unknown in the sibling offline document | Proposed |
| Transient sensitive state | Entered PIN digits, revealed credential values | The client wipes PIN digits at completion, timeout, and return to the attract screen (CMP-14). Zero credential value renders before the wallet gate passes (CMP-15) | Proposed |

## 4. Shared platform layer

Section 4 rules bind each surface in Section 3. Writers hold each rule at Proposed status.

### 4.1 Design token consumption

Writers consume tokens from [design-tokens.json](../../design/mockups/design-tokens.json) (UX-DESIGN-TOKENS, status Proposed, owner A8). The file carries seed primary #1E40AF, semantic colour roles, a type scale, spacing steps on an 8px grid, radius steps, shadows, motion durations, focus outline 2px solid, breakpoints, and target floors (48px touch, 48dp kiosk, 24px web minimum).

Consumption rules:

1. Component code binds semantic roles: brand-primary, text-primary, surface-card, border-divider, focus-indicator, error, success, warning, and info groups. Component code holds zero raw hex value as a design decision.
2. The build step generates theme values from the JSON file. Generated Material 3 role values carry Assumption status in each token description (OD-02, OD-03). Writers test generated pairs at build and record contrast results per token pair (A11Y-005).
3. Success, warning, and info mappings on Material 3 surfaces carry Assumption status (OD-06). Writers treat CMP-09 and CMP-16 touch variants as component-level Assumptions until a ruling lands.
4. The input border pair measures 1.5:1 against a stated 3:1 requirement (OD-07). Writers record OD-07 as an open defect against A11Y-001 and A11Y-005. Writers ship zero screen spec against the failing pair.
5. Dark mode values, Neutral 400/600/800, font fallback stacks, letter spacing, and easing read Unknown in the token file. Writers hold zero fallback invention for Unknown tokens.

### 4.2 Auth and session hooks

Writers hold session lifecycle detail in the [frontend security and session model](frontend-security-and-session-model.md). This architecture sets the client hooks:

- Office web runs a browser OAuth session: authorization code flow with PKCE, plus an MFA step-up for elevated scopes (IFR-010). Role scopes include `tenant.admin`, `site.manager`, `it.admin`, `finance.manager`, `security.auditor`, and `support.agent` (IFR-010).
- Operator and recipient PWA sessions run authorization code flow with PKCE, scoped to the owning tenant and the actor record (IFR-011). ADR-017 holds the PWA form as Proposed. Token lifetimes and refresh rotation rules read Unknown (IFR-004 register).
- The CLI runs a device authorization grant or a service account session (IFR-015). The client holds zero direct MQTT, database, or cache access on each surface.
- CMP-08 session-expired dialog states the expiry, offers sign-in again, and holds each queued mutation for a fresh user action after sign-in.
- Walk-up holders hold zero OAuth session (IFR-011). The kiosk service authenticates with a device-bound credential. Section 3.3 and the sibling boundary document govern the kiosk leg.

### 4.3 API client contract rules

Writers bind each client to CONT-06 through one API client layer per codebase. The layer implements IFR-001 to IFR-009 for each surface family (IFR-010 office, IFR-011 phone, IFR-012 offline, IFR-015 CLI):

| Rule | Client duty | Trace |
|---|---|---|
| Versioned routes | The client calls `/api/v1` paths and consumes the published OpenAPI 3.1 document per major version. Contract tests fail the build on drift | IFR-001 |
| Additive tolerance | The client ignores unknown response fields and unknown problem extensions, falls back to HTTP status for an unknown `errorCode`, and honours the `Sunset` header. Sunset period reads Unknown | IFR-002 |
| Tenant path | The client builds each tenant-scoped path with the tenant identifier and handles `tenant_mismatch` at HTTP 403 and foreign identifiers as `not_found` | IFR-003 |
| Scope and role | The client presents the session token, renders denials from `forbidden` problems at HTTP 403, and echoes zero credential material in error text | IFR-004 |
| Problem Details | The client maps RFC 9457 problems (`type`, `title`, `status`, `detail`, `instance`, plus `traceId`, `tenantId`, `errorCode`) to CMP-16 banners and CMP-23 CLI text | IFR-005 |
| Lists | The client follows `cursor` and `limit`, walks `nextCursor` until `hasMore` equals false, caps `limit` at 500, and surfaces `validation_failed` for rejected filter and sort fields | IFR-006 |
| Concurrency | The client sends `If-Match` ETags on writes, sends `Idempotency-Key` on create and door-command posts, and handles replay headers and HTTP 409 conflicts | IFR-007 |
| Wire form | The client sends and accepts camelCase fields and UTC ISO 8601 timestamps with a `Z` suffix, and treats identifiers as opaque strings | IFR-008 |
| Rate limits | The client honours `Retry-After` on HTTP 429 `rate_limited` problems and reads `X-RateLimit-*` headers. Numeric limits read Unknown | IFR-009 |

### 4.4 Error and offline model pointer

Writers hold error and offline behaviour in the [offline and error state model](offline-and-error-state-model.md). This architecture binds the shared components: CMP-16 banners pair each background with a text heading and a next action, CMP-18 states disconnect time in text and stops value patching while disconnected, CMP-19 announces alert changes through a polite live region and moves focus to zero element, and CMP-17 pairs each spinner and skeleton with text status. IFR-012 governs queued confirmations and reconciliation. Door commands stay online pending a security ruling. Writers render the unlock wording ladder on each surface: credential accepted, command submitted, acknowledged, door observed, item retrieved. Writers render the strongest observed step (DS-SURF, DS-SYSTEM).

### 4.5 Internationalization and time zone rules

Writers hold each value in this section at Proposed status. Values read as follows:

- Storage holds UTC. The API emits UTC ISO 8601 timestamps with a `Z` suffix and rejects offset-free timestamps on write endpoints (IFR-008).
- Render converts each timestamp to the tenant time zone for display. Tenant locale and time zone values come from the tenant record. Writers set the source field and default value as Unknown pending a tenant record ruling.
- Interface text resolves through a locale bundle per tenant locale. Writers hold fallback locale, plural rules, and numeral form as Unknown. The accessibility review records language, time zone, and locale rendering as Not run at build.
- The client sends timestamps in UTC on each write and renders dates, times, and durations from the tenant locale. The client holds zero local-timezone assumption in date arithmetic.

### 4.6 Build pipeline and framework candidates

Writers hold the pipeline as Proposed. No product build exists in the tracked tree (Section 2). Writers propose this order for the first frontend build:

1. Validate design tokens and generate theme values from [design-tokens.json](../../design/mockups/design-tokens.json). Fail the build on a token pair with a recorded contrast failure (OD-07).
2. Generate or verify the typed API client against the published OpenAPI 3.1 document (IFR-001). Fail the build on annotation drift.
3. Typecheck the client codebase.
4. Lint the codebase, with accessibility lint rules in scope. Tool selection reads Unknown pending owner confirmation.
5. Run unit and component tests covering CMP states D, H, F, Dis, L, E, O, and Den per component.
6. Run accessibility scans per screen and contract tests per surface family. Writers record scan violations as defects and claim zero compliance from a scan.
7. Build the bundle and the service worker precache manifest for PWA surfaces.

Framework candidates stay open. Writers evaluate candidate classes against six criteria and pin zero class as Approved:

| Criterion | Test a candidate must pass |
|---|---|
| Material 3 adaptive rendering | The candidate renders the rail, app bar, data grid (CMP-05), dialogs (CMP-08), and phone stepper patterns with token-driven themes |
| PWA support | The candidate ships a service worker precache, install metadata, and a queued-confirmation store on target browsers |
| API client generation | The candidate generates a typed client from an OpenAPI 3.1 document with Problem Details, ETag, and idempotency handling |
| Accessibility hooks | The candidate exposes keyboard, focus, live-region, and label hooks for A11Y-002 to A11Y-008 checks |
| Token consumption | The candidate consumes semantic token roles from the JSON token file with zero per-component hex values |
| Support window | The candidate publishes a support lifecycle with dates. Writers verify dates at the vendor source before a decision record cites a date |

Candidate classes for evaluation: a client-rendered single-page framework, a server-rendered framework with client islands, and a server-side component framework hosted beside CONT-06. A7 reviews backend-hosted classes. Writers record the selection in a successor decision record to ADR-017 after sponsor ruling DEC-P00-01. Writers hold each class at Proposed status in this document.

### 4.7 Accessibility conformance hooks

Writers test to the WCAG 2.2 AA candidate target. A11Y-001 governs the candidate status: checks record candidate results with zero compliance claim until a sponsor decision record resolves contradiction C-71. OD-07 stays open as a defect. The [accessibility review](../../design/docs/accessibility-review.md) (DS-A11Y) records each surface check as Not run. Writers claim zero WCAG certification from this architecture.

| Requirement | Client hook | Evidence status |
|---|---|---|
| A11Y-001 | Candidate results carry the WCAG 2.2 AA candidate label. Zero record claims compliance before the decision record | Proposed |
| A11Y-002 | Keyboard paths per CMP-03, CMP-05, and CMP-08: arrow-key grid movement, Enter activation, Escape close with focus return, dialog focus trap | Proposed |
| A11Y-003 | Visible focus indicator on each interactive element. CMP-19 polite live region. CMP-18 disconnect banner with reconnect action | Proposed |
| A11Y-004 | Text labels name each target record. Status badges pair colour with text (CMP-09). Field errors sit beside inputs (CMP-07) | Proposed |
| A11Y-005 | Token pair contrast measurement per theme state. OD-07 recorded as a defect | Proposed |
| A11Y-006 | 48dp phone, PWA, and kiosk targets. 200 percent font scaling with zero truncation | Proposed |
| A11Y-007 | Screen reader labels state unlock steps, QR purpose, locker identity, expiry, and PIN alternative (CMP-14, CMP-15) | Proposed |
| A11Y-008 | Kiosk inactivity warning, high-contrast toggle, audio prompts, tactile keypad mirror (CMP-24). Vendor hardware evidence absent | Proposed |
| A11Y-009 | Physical locker commissioning per facility. Hardware records sit outside the client tier | Proposed |
| A11Y-010 | CLI status in text with zero colour dependence (CMP-23). Recipient plain-language instructions | Proposed |

## 5. Security-sensitive UI patterns

Writers bind four patterns across surfaces. Detail sits in the [frontend security and session model](frontend-security-and-session-model.md).

| Pattern | Client rule | Trace |
|---|---|---|
| Unlock | The client renders the strongest observed ladder step and sends zero success claim for a queued item | DS-SURF, CMP-15, IFR-012 |
| Credential issue and reveal | Zero credential value renders before the wallet gate passes. The PIN reveal action states the reveal or hide state in text | CMP-15, A11Y-007 |
| Tenant switch | The app bar keeps tenant context visible. A switch writes an audit event and rebuilds each tenant-scoped query | DS-SURF, IFR-003 |
| Session expiry | CMP-08 states the expiry and offers sign-in again. Each queued mutation waits for a fresh user action after sign-in | CMP-08, SEC-002 trace in UX-COMP |

## 6. Open decisions and unknowns

| Item | Status | Impact on this architecture |
|---|---|---|
| Version 1 channel set (DEC-P00-01, C-07) | Proposed under ADR-017, approval evidence Unknown | Writers target web and PWA. A native ruling forces rework in Sections 3.2 and 4.6 |
| Frontend framework, router, state library, build tool | Unknown (Section 2 searches) | Writers set candidate criteria in Section 4.6 and pin zero candidate |
| Component dialect remap (Section 3.5) | Open defect, owner A8 | Screen specs remap CMP dialect labels per DS-SURF before build |
| Token pairs OD-02, OD-03, OD-06, generated theme values | Assumption | Writers test generated pairs at build (A11Y-005) |
| Input border contrast OD-07 at 1.5:1 | Open defect | Writers ship zero screen spec against the failing pair |
| Governing WCAG version (C-71) | Contradictory, WCAG 2.2 AA candidate in use | Checks carry candidate labels with zero compliance claim (A11Y-001) |
| Token lifetimes, refresh rotation, rate limits, idempotency retention | Unknown | The API client handles expiry and 429 responses with zero numeric assumption |
| Offline queue retention, expiry, discard values | Unknown, sibling offline document owns values | Writers hold door commands online with a fail-closed default |
| PWA browser background-sync limits | Unknown per browser | Writers record zero background guarantee in Section 3.2 |
| Tenant locale, time zone source field, fallback locale | Unknown | Writers set UTC storage and tenant-locale render rules in Section 4.5 |
| CLI runtime and server-side dry-run mode | Unknown | Writers hold CLI rules to IFR-015 to IFR-017 contract behaviour |
| Vendor kiosk capability per model | Unknown per model | Writers hold zero capability claim until device profile records land |

## 7. Traceability and status note

Writers trace surfaces SURF-WEB, SURF-OPS, SURF-REC, SURF-KIOSK, and SURF-CLI to DS-SURF and containers CONT-01 to CONT-05 to ARCH-CONT. Writers trace channel status to ADR-017 and DEC-P00-01, with C-07 open. Writers trace API duties to IFR-001 to IFR-017, component and state rules to CMP-01 to CMP-24, token values to UX-DESIGN-TOKENS, and accessibility duties to A11Y-001 to A11Y-010 and DS-A11Y. Writers trace session hooks to IFR-010, IFR-011, and IFR-015, with lifecycle detail in the [frontend security and session model](frontend-security-and-session-model.md). Writers trace offline duties to IFR-012, with values in the [offline and error state model](offline-and-error-state-model.md).

Writers mark each rule and each technology choice Proposed. Approval record: none. Approver: Unknown. Test evidence for this file: zero. Product implementation evidence in the tracked repository: zero.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial Phase 07 client architecture (CLIENT-ARCH) | Pending A5, A7, and A0 review |
