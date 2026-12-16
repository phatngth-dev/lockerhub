---
id: AUDIT-INTERN-FINDINGS
title: Archive Audit Findings, Contradictions, and Recommendations (AUDIT-INTERN-FINDINGS)
status: draft
owner: A19-independent-technical-auditor
reviewers:
  - A0-documentation-architect
  - A1-repository-evidence-analyst
evidence_status: source-presence-only
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Findings, Contradictions, and Recommendations

Status: draft. Evidence status: source-presence-only. This file consolidates the per-family audits into findings, links them to the current contradiction log and known gaps, and lists recommended actions. It changes no requirement status.

## 1. Audit result in one paragraph

`SSSS/Intern` holds 61 discovered groups and 57 nonempty source or fixture groups across 308 project files, 53 solutions, and 17,273 C# files. The four manifest-listed locker lineages form a small part of that archive. The two locker API trees provide single-operator predecessor code for facilities, terminals, transactions, templates, users, notifications, and some payment flows. The rental lineage holds the only Stripe checkout and signed webhook code. The newer net8.0 DNC, hospital, TTSH, LTA, CityGym, RP-OSE, and basic API trees show richer parcel and test-project layouts. No tree implements the multi-tenant, evidence, key, maintenance, IT asset charging, generic integration, or pricing scope of the current LockSys set. Every LockSys FR remains Proposed, and no runtime or test claim is supported.

## 2. Consolidated findings

| ID | Finding | Evidence | Impact |
|---|---|---|---|
| F-01 | Archive breadth exceeds the freeze scope | 61 groups, 57 nonempty, 17,273 C# files, 308 projects; non-locker groups dominate | Freeze manifest covers only four locker trees; audit must keep non-locker groups as adjacent evidence |
| F-02 | Locker hub parcel flow is commented out | `CollectController`, `DepositController`, `RetrieveController`, `RatingReportController` and three services hold one non-comment code line each | Static route parsers must not report these as active endpoints |
| F-03 | Rental lineage holds the only Stripe evidence | `Stripe.net` 45.6.0, `TerminalBooking.cs`, `WebhookController.cs` with `Stripe-Signature` and checkout events | Direct presence for FR-057 reference; gateway choice C-22 and webhook ownership C-40 stay open |
| F-04 | Newer trees activate parcel flows | Hospital, DNC, DNC doors, TTSH, LTA, RP-OSE, and basic API routes include active collect, deposit, retrieve, OTP, and transaction actions | These are stronger workflow references than hub, but still single-operator |
| F-05 | Legacy schemas are single-tenant | Entity lists across locker families hold no tenant table; permissions are group and terminal based | FR-001 to FR-007 and NFR-008 need new design; schema reuse is unsafe |
| F-06 | Duplicate snapshots inflate apparent coverage | Locker pairs share 446 and 480 C# paths; CSIT API pair, placement pair, and RP-OSE and basic API show identical class and file counts | Coverage counts must de-duplicate before reporting |
| F-07 | Test projects exist but no test evidence exists | 30 test projects across archive; 2 in locker-hub-apis, 3 each in four DNC or TTSH trees, 2 in several net8.0 trees | G-01 stays open; zero execution result or CI artifact found |
| F-08 | CI configuration is absent | `.github/workflows` is empty and no other workflow file was found | No automated build, test, or security gate evidence |
| F-09 | LDAP evidence sits outside the manifest | `Jan-01st-2025/Ldap.API` and `Ldap_IdentityProvider`; two Active Directory demos | Confirms C-36; identity scope unresolved |
| F-10 | Webhook evidence is payment-only | Rental Stripe handler and hardware webhook entity; no generic subscription, signing, retry, or management API | FR-079 and FR-070 partial only; C-40 unresolved |
| F-11 | No direct evidence for evidence, keys, maintenance, or charging IT assets | No evidence custody, key registry, work order, technician, preventive schedule, charging state, MDM, or CMDB entity or route found | FR-013, FR-014, FR-031 to FR-048, FR-061 to FR-066, FR-036 have no direct archive credit |
| F-12 | Mobile push is absent | No iOS or Android push provider; Telegram package in hub and lab, Telegram bot lab | FR-069 no direct presence; C-07 and G-06 stay open |
| F-13 | Runtime baseline diverges from current docs | Archive targets net8.0, net6.0, netcoreapp3.1, netstandard, .NET Framework v4.7.2, net9.0 labs | C-13 and G-02 need .NET 10 decision; old trees cannot be copied unchanged |
| F-14 | Frontend evidence is predecessor admin UI | Three Angular LMS apps (Angular 9, 17.3, 17.0) plus one output folder; no LockSys screens or design token trace | G-03 remains open; no UI implementation claim |
| F-15 | Assignment and maintenance references are shallow | SmartOffice `AutoAssignGroup`, `FreeModeGroup`, `GroupLocker`, `LockerAssignmentApproval`, `TaskManagement`; ThemePark task management; asset inventory transactions | Adjacent only; policy engine FR-012 to FR-017 and work order FR-061 to FR-066 still need design |
| F-16 | Secret values and sensitive HR data were excluded | Appsettings key names only; `Leave/` read zero files | Audit avoids copying credentials or HR content |

## 3. Contradiction mapping

| Contradiction | Audit observation | Recommended disposition |
|---|---|---|
| C-01 implementation existence | Four locker lineages plus wide archive exist outside the tracked repo. Current docs still report zero tracked implementation evidence. | Keep the distinction: archive is untracked predecessor evidence, not product baseline |
| C-09 duplicate lineages without supersession | Manifest counts confirmed. Hub and March 2025 pair share 480 paths; rental and 2024 pair share 446 paths. CSIT and placement pairs also duplicate. | Resolve with G-04 through a change request and canonical tree decision |
| C-13 runtime support horizon | Source targets net6.0, net8.0, netcoreapp3.1, netstandard, .NET Framework v4.7.2, and net9.0 labs. | Record .NET 10 LTS or funded support extension before implementation |
| C-14 to C-17 credential scope, PIN reuse, MFA scope, biometric storage | Source has access codes, face-image routes, terminal login, OTP in parcel flows. No complete credential matrix, PIN single-use rule, or MFA policy. | Owner decisions remain; source does not settle them |
| C-18 to C-19 assignment modes and policy | SmartOffice has group assignment and approval; hub and rental have availability and change-locker. No policy engine or wear or fragmentation logic found. | Decide capturing assignment policy scope before reusing SmartOffice patterns |
| C-22 billing gateway scope | Rental uses Stripe.net and signed webhook; HWL and ThemePark show Zalo online pay callback; no Adyen code found. | Decide one or two launch gateways and record in billing FR-057 |
| C-36 LDAP evidence outside frozen trees | Two Jan-01st-2025 LDAP projects confirmed. | Add LDAP tree to manifest by change request or decide SAML and OpenID Connect replace LDAP |
| C-39 connector scope | No Zapier, ERP, ServiceNow, Jamf, Intune, HRIS, or carrier connector found. | Keep scope decision open; archive gives no connector implementation |
| C-40 webhook ownership | Only locker webhook is a Stripe payment callback in rental admin API; hardware has webhook entity. | Decide integrations versus notifications ownership before mapping |
| C-51 physical keys versus API keys | No physical key module; API token header attributes only. | Keep naming distinction and do not count token headers as key module |
| C-57 to C-61 parcel scope, hold timing, damage claim, survey, carrier notification | Active parcel deposit, collect, retrieve, OTP, signature, and rating routes in newer trees. No cold chain, BOPIS, hold timing, damage claim, or carrier API. | Resolve scope and timing decisions; source only supports base parcel flow |
| C-62 to C-66 pricing and plan scope | Package and package price CRUD exist; no plan comparison, discount, pricing analytics, or A/B code. | Decide plan ownership, pricing model, and out-of-scope items |
| C-67 to C-69 rental booking versus subscription | Rental booking and payment exist; no recurring subscription lifecycle. Reservation entities exist in newer trees. | Decide whether rentals module covers locker booking or tenant SaaS subscription before mapping |

## 4. Known gaps status after this audit

| Gap | Status after audit | Reason |
|---|---|---|
| G-01 No test execution evidence | Open | 30 test projects exist in source, but zero test command, pass count, coverage report, or CI run was observed |
| G-02 .NET 8 support horizon | Open, reinforced | Archive mixes unsupported and older frameworks; no .NET 10 decision exists |
| G-03 Mockup approval | Open | LMS snapshots do not approve LockSys mockups; no UI reviewer sign-off found |
| G-04 Canonical legacy tree undecided | Open, reinforced | Duplicate locker, CSIT, placement, and RP-OSE patterns confirmed |
| G-05 Deployment mode undecided | Open | Archive holds no deployment architecture that settles cloud versus self-hosted decision |
| G-06 Mobile scope | Open, reinforced | No native mobile push or app code found; Telegram is not mobile push |

## 5. Unknowns that need a decision or execution

These items stay Unknown and must not be reported as working:

1. Build status for every project. The audit did not restore or compile.
2. Runtime behavior of every active route.
3. Authentication and authorization correctness, token validation, secret handling, and certificate validation.
4. Stripe signature tolerance, replay defense, idempotency, refunds, and retry behavior.
5. MQTT broker security, reconnect behavior, throughput, and telemetry integrity.
6. Database migration state and schema integrity across snapshots.
7. Test pass rate, coverage, and environment; none were run.
8. LDAP bind, TLS, group mapping, and account provisioning behavior.
9. Actual feature set of the three Angular LMS apps; routes and API clients were not traced.
10. Any legal, privacy, or HR implication of the excluded `Leave/` folder; the audit did not read it.

## 6. Recommended next actions

| ID | Action | Owner role | Output |
|---|---|---|---|
| R-01 | Record this audit as archive presence evidence only. Do not import code or promote any FR status. | Documentation architect | Link this audit from maintenance index with source-presence label |
| R-02 | Resolve G-04 and C-09: choose canonical locker tree and date per codebase and publish a diff summary. | Delivery manager and architecture owner | Change request and decision log entry |
| R-03 | Resolve C-36: add named LDAP tree to the freeze manifest or record SAML and OIDC as replacement. | Identity owner | Change request or decision record |
| R-04 | Resolve C-22 and C-40 before design reuse of payment and webhook code. | Billing and integrations owners | Updated FR-057, FR-070, FR-079 and decision record |
| R-05 | Decide C-67 and C-68: locker booking versus tenant subscription. | Rentals and pricing owners | Module scope decision and trace update |
| R-06 | Use the newer DNC, hospital, TTSH, LTA, RP-OSE, and rental trees as reference only for parcel, admin, and test-layout design. Never cite hub commented controllers as active. | Architecture owner | Architecture notes with explicit presence status |
| R-07 | If build or test evidence is wanted, authorize a separate controlled run on a named canonical tree with recorded command, environment, result, and artifact path. | QA lead and delivery manager | Test run record that can close G-01 only for executed cases |
| R-08 | Keep `Leave/`, build output, secrets, and nested `.git` excluded from any future summary. Record variable names only. | Security and privacy owner | Audit exclusion note remains in force |
| R-09 | Revisit FR-013, FR-014, FR-031 to FR-048, FR-061 to FR-066, FR-069, and FR-081 to FR-084 as new design work, not legacy extraction. | Product and architecture owners | Updated module plans and gaps |

## 7. Audit completion statement

The audit is complete for source comparison across all 61 discovered groups. It edited zero file under `SSSS/Intern`, changed zero requirement status, executed zero build or test command, and produced source-presence evidence only. All 90 FRs remain Proposed. Verification of any behavior requires a separate authorized build, test, and review record.
