---
id: CHAN-SCOPE
title: LockSys Product Surface and Channel Scope
status: draft
owner: A3-product-business-analyst
reviewers:
  - A17-commercial-billing-analyst
  - A10-iot-hardware-architect
source_baseline:
  repository_commit: "9a8e1828fbfc5ea36f1cbb7d43932b490d731dea"
  constitution: "ideals/ReSys.AnyLock/bmad-output/project-context.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO 9241-210:2019
  - WCAG 2.2
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Product Surface and Channel Scope (CHAN-SCOPE)

Status: Proposed. The A3 product and business analyst owns this document. The A17 commercial and billing analyst and the A10 IoT and hardware architect review this document. This document presents an option analysis for the v1 channel set. This document records a recommendation. This document records no decision. The sponsor / product owner decides under DEC-P00-01. Writers record approver names as Unknown until the canonical decision log carries a named maker and a date.

## 1. Purpose and scope

Issue DEC-P00-01 asks the sponsor for a v1 channel decision. The governing charter records native mobile applications as a v1 non-goal and preserves the tension under contradiction C-07. The current request asks for an application beside the office web portal. Writers resolve the tension in this document as an option analysis with a recommendation. Writers record the decision as pending.

Scope in: surface inventory, option analysis for five channel sets, offline posture per surface, accessibility duties, effort and risk per option, and constitution fit per option. Scope out: screen design, native application architecture, app store submission, and kiosk procurement. Readers find the strategy context in [product strategy and roadmap](product-strategy-and-roadmap.md). Readers find actor definitions ACT-01 to ACT-12 in the [persona and role catalog](persona-role-catalog.md).

## 2. Sources in words

Writers take the five options and the interim default from DEC-P00-01 in the [decision log pointer](../00-governance/decision-log.md). Writers take the accountable role from DEC-RACI-01 in the [decision rights and RACI](../00-governance/decision-rights-and-raci.md): the product owner holds accountability, the requirements engineer holds responsibility, and the product analyst consults. Writers take surface and actor groupings from the end-to-end discovery record in the governing project folders, Section 2 surfaces and Section 3 inventory. Writers take the v1 non-goal position and the exclusion of white-label mobile applications from the [project charter](../05-projects/locksys/00-governance/project-charter.md). Readers find full source paths and freeze details in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Writers note one direction record. The discovery record states owner direction on 2026-12-15 to design mobile customer and mobile courier surfaces in the end-to-end design effort. Writers treat design exploration as design work. Writers treat design exploration as no v1 channel approval. Contradiction C-07 stays open for v1 scope until the sponsor records the channel set in the canonical decision log.

## 3. Surface inventory

Writers assign six surfaces. Each surface serves named actors and runs under a stated connectivity assumption. Writers mark connectivity assumptions Proposed where discovery records the posture as Unknown.

| ID | Surface | Primary users (ACT refs) | Connectivity assumption |
|---|---|---|---|
| SURF-01 | Office web: responsive web application for administration and operations | ACT-01 Platform Admin; ACT-02 Tenant Admin; ACT-03 Site Manager; ACT-06 IT Admin; ACT-07 Law Enforcement Officer; ACT-08 Maintenance Technician (oversight); ACT-09 Finance Manager; ACT-11 Security Auditor; ACT-12 Support Agent | Online. Discovery records offline office work as Unknown. Writers propose read caching for dashboards and no offline write authority for office tasks. |
| SURF-02 | Operator field experience: responsive web / PWA tasks for couriers and field staff on a browser device | ACT-05 Courier; ACT-08 Maintenance Technician on site; ACT-06 IT Admin in the field; ACT-03 Site Manager on site rounds | Online for assignment and deposit confirmation. Writers propose PWA offline tolerance for operator tasks such as cached assignment reads and queued confirmations with reconciliation on reconnect. Door commands stay online pending a security rule. Status: Proposed. |
| SURF-03 | Recipient experience: responsive web links and credential delivery for recipients | ACT-04 End User (Customer); walk-up recipients with a delivery notice and no account session; ACT-07 as evidence custodian where a surface rule confirms custodian access | Online for issuance, revocation, and history. Offline credential presentation stands Unknown in discovery. Writers propose delivery of QR and PIN values through notice channels with kiosk validation online. |
| SURF-04 | Kiosk device UI at the locker bank | ACT-04 End User (Customer); ACT-05 Courier; ACT-07 Law Enforcement Officer; ACT-08 Maintenance Technician for on-site device work; walk-up customers with no account session | Connected to the platform and device layer for validation and door commands. Offline validation and queued door commands stand Unknown. Writers propose fail-closed door behaviour on connectivity loss pending a recorded security decision. |
| SURF-05 | Command-line interface (CLI) for operators and integrators | ACT-01 Platform Admin; ACT-06 IT Admin; ACT-10 Hardware Integrator; grouped Support/Operations duty roster | Online against the platform API. Writers state no offline CLI authority. |
| SURF-06 | Platform APIs and events, with the device layer behind the API | All actors through a surface; ASTAKE-INT-01 API integrator through the public API; hardware controllers and readers as machines | Online system of record. Device actuation follows a validated command. Store-and-forward on device disconnect stands Unknown. |

Writers keep SURF-02 and SURF-03 as task surfaces inside option (a). Option (a) delivers SURF-02 and SURF-03 as responsive web and PWA experiences. Options (b) to (d) deliver one or both task surfaces as native applications. Option (e) delivers SURF-04 through a vendor-supplied kiosk UI.

## 4. Option analysis

### Option (a): responsive web / PWA only

| Dimension | Assessment |
|---|---|
| Surfaces covered | SURF-01 office web; SURF-02 operator field tasks as PWA; SURF-03 recipient experience as responsive web; SURF-04 kiosk UI built by LockSys or supplied as a thin client under platform control; SURF-05 CLI; SURF-06 APIs and events |
| Users served | ACT-01, ACT-02, ACT-03, ACT-04, ACT-05, ACT-06, ACT-07, ACT-08, ACT-09, ACT-10, ACT-11, ACT-12, and ASTAKE-INT-01 through SURF-06 |
| Offline capability | PWA caching supports operator task tolerance: cached reads, queued confirmations, and reconciliation on reconnect. Credential validation and door commands stay online. Offline risk stays with the security decision for kiosk validation. |
| Accessibility duties | WCAG 2.2 duties apply to SURF-01, SURF-02, and SURF-03 from one web codebase. SURF-04 carries physical access duties at the facility plus screen duties for the kiosk UI. Legal applicability per jurisdiction stands Unknown pending an A13 assessment. |
| Effort and risk | Lowest channel count: one web codebase, one browser test matrix, browser-managed updates. Risk R-P00-02 stays closed for channel split. Residual risk: PWA limits on background work and device hardware access vary by browser. Writers record effort as Low relative to options (b) to (d). |
| Constitution fit | Fits the charter position: native applications stay a v1 non-goal and white-label mobile applications stay excluded. C-07 tension resolves toward the charter position on sponsor approval. |

### Option (b): responsive web plus native operator application

| Dimension | Assessment |
|---|---|
| Surfaces covered | SURF-01, SURF-03, SURF-04, SURF-05, and SURF-06 as in option (a); SURF-02 delivered as a native operator application for courier and field tasks |
| Users served | Field users ACT-05, ACT-08, and ACT-06 gain a native surface. Remaining actors use the surfaces in option (a). |
| Offline capability | A native operator application can store assignment data on device and queue confirmations with stronger background behaviour than a PWA. Writers mark the offline rule set Proposed until a security decision covers credential validation and door commands on a disconnected device. |
| Accessibility duties | Web surfaces carry WCAG 2.2 duties. The native application carries platform accessibility duties for labels, text scaling, and assistive technology, plus the duties a tenant contract imposes. Writers record the duty set as Proposed. |
| Effort and risk | Medium to high relative effort: a second codebase, device testing, store release duties, and push notification handling. Risk: field task rules split between PWA guidance for recipients and native guidance for operators. Writers map the split risk to R-P00-02. |
| Constitution fit | Conflicts with the charter v1 non-goal for native applications. C-07 stays Contradictory until the sponsor records the channel set and supersedes the non-goal in the canonical log. |

### Option (c): responsive web plus native recipient application

| Dimension | Assessment |
|---|---|
| Surfaces covered | SURF-01, SURF-02 as PWA, SURF-04, SURF-05, and SURF-06 as in option (a); SURF-03 delivered as a native recipient application |
| Users served | ACT-04 and walk-up recipients with an account gain a native surface. Recipients with no account session still use SURF-04 and notice-based credential delivery. |
| Offline capability | A native recipient application can hold a credential on device for presentation. Offline presentation validity stands Unknown in discovery. Writers state no offline validation rule for v1. |
| Accessibility duties | Web surfaces carry WCAG 2.2 duties. The native application carries platform accessibility duties. Notification text and credential screens need plain-language review for recipients with low digital confidence. Writers record the duty set as Proposed. |
| Effort and risk | Medium relative effort: a second codebase for the highest-volume audience, store release duties, and account recovery design. Residual risk: recipients without a smartphone or without an account need the kiosk path at full strength. |
| Constitution fit | Conflicts with the charter v1 non-goal for native applications. C-07 stays Contradictory until the sponsor records the channel set. |

### Option (d): responsive web plus native operator and recipient applications

| Dimension | Assessment |
|---|---|
| Surfaces covered | SURF-01, SURF-04, SURF-05, and SURF-06 as in option (a); SURF-02 as a native operator application; SURF-03 as a native recipient application |
| Users served | ACT-05, ACT-08, and ACT-06 in the field; ACT-04 and account recipients; office actors on SURF-01 |
| Offline capability | Strongest device-side storage across field and recipient surfaces. Writers mark each offline behaviour Proposed: queued operator confirmations, cached recipient credentials, and online validation for door commands. |
| Accessibility duties | WCAG 2.2 duties for web surfaces, platform accessibility duties for two native applications, and facility duties for SURF-04. Writers record three duty sets to assess and test. |
| Effort and risk | Highest relative effort: three client codebases, a multi-device test matrix, store operations for two applications, and duplicated UX maintenance. Risk R-P00-02 records the split-scope cost in full. |
| Constitution fit | Conflicts with the charter v1 non-goal on two surfaces. Writers require a sponsor decision that supersedes the non-goal and funds both native surfaces. |

### Option (e): kiosk vendor UI as the application

| Dimension | Assessment |
|---|---|
| Surfaces covered | SURF-04 delivered as a vendor-supplied kiosk UI and counted as the application; SURF-06 APIs and events behind the vendor UI; SURF-01, SURF-02, SURF-03, and SURF-05 need separate provision, because a kiosk UI serves walk-up tasks at a locker bank and holds no office administration function |
| Users served | ACT-04, ACT-05, and ACT-07 at the kiosk; ACT-08 for on-site device work. Office actors ACT-01, ACT-02, ACT-03, ACT-06, ACT-09, ACT-11, and ACT-12 need a console outside the vendor UI. |
| Offline capability | Depends on vendor device behaviour. Writers record offline validation, queued door commands, and store-and-forward behaviour as Unknown for each vendor model. |
| Accessibility duties | Screen duties depend on vendor UI conformance evidence. Physical locker access duties stay with the facility. Writers require WCAG conformance evidence per vendor UI version before a tenant commitment. |
| Effort and risk | Apparent build effort drops for walk-up screens. Integration risk rises: vendor release cadence, vendor UI change control, and lock-in at the recipient surface. The charter names vendor lock-in as part of the problem. Procurement and support terms stand Unknown. |
| Constitution fit | Conflicts with the hardware-agnostic strategy in [product strategy and roadmap](product-strategy-and-roadmap.md). A vendor UI as the application puts a vendor screen between LockSys and the recipient. Writers record fit as Poor pending a hardware-agnostic integration record per vendor model. |

## 5. Recommendation

Writers recommend option (a), responsive web / PWA only, for v1. Writers include PWA offline tolerance for operator tasks under SURF-02 as a Proposed v1 behaviour: cached assignment reads, queued deposit and return confirmations, and reconciliation on reconnect, with door commands held online pending a security decision.

Writers keep options (b), (c), and (d) at Proposed status as later-release candidates. Writers keep option (e) at Proposed status with a lock-in warning. Writers record no native application as v1 scope in this document.

## 6. Decision rights and timing

The sponsor / product owner holds the decision under DEC-P00-01. DEC-RACI-01 in the decision rights matrix assigns accountability to the product owner, responsibility to the requirements engineer, and consultation to the product analyst, the domain architect, the privacy and compliance specialist, the IoT and hardware architect, the UX researcher, and legal counsel. The A17 commercial analyst consults on channel cost duties for store operations, support load, and vendor terms.

Writers set the decision deadline before Phase 05. Phase 05 compares channels with cost and accessibility evidence. Writers record the deadline as a phase gate, and writers record no calendar date as a commitment in this document. Phase 02 personas, journeys, and service design supply the user evidence for the Phase 05 comparison.

## 7. Risks

| Risk | Effect on channel scope | Register pointer | Owner |
|---|---|---|---|
| Split channel scope across duplicate UX and requirements work | Each added native surface doubles task design, accessibility testing, and release duties for the same lifecycle | R-P00-02 in the [risks register](../00-governance/risks-register.md) | A3 product analyst |
| Offline credential and door behaviour stays undecided | Field and kiosk surfaces promise an offline tolerance the security rule forbids | Discovery open questions on offline validation; C-07 for channel tension | Security engineer with the system architect |
| Vendor kiosk UI carries no conformance record | Tenants inherit accessibility and lock-in exposure at the recipient surface | DEC-RACI-07 compatibility rule in the decision rights matrix | IoT and hardware architect |

## 8. Evidence and maintenance

Writers mark the surface inventory Proposed and connectivity assumptions Proposed where discovery records Unknown. The A3 analyst updates this document on the sponsor decision recorded in the canonical decision log. Writers append the decision outcome to the canonical log and supersede the recommendation in this document by amendment. Writers change no v1 requirement status from the direction record in Section 2 alone.

## 9. Traceability and status note

Writers trace options to DEC-P00-01, accountability to DEC-RACI-01, actor IDs to ACT-01 to ACT-12 and ASTAKE-INT-01, surfaces to SURF-01 to SURF-06 in this document, and the v1 non-goal to the charter constraints table with contradiction C-07. Writers trace accessibility scope to WCAG 2.2 in the standards register and to the human-centred design standard ISO 9241-210:2019, each retrieved 2026-12-15 per the register. Approval record: none. Decision: pending sponsor / product owner. Date: 2026-12-15.
