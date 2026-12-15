---
id: AUDIT-CONTRA
title: LockSys Contradiction Rollup Report
status: draft
owner: A0-documentation-architect
reviewers:
  - A19-independent-technical-auditor
  - A3-product-business-analyst
source_baseline:
  repository_commit: "c9e5d003cea4b3e12cd278bb30b3757a0a7ac954"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: verified
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Contradiction Rollup Report

Owner: A0-documentation-architect. Status: draft. Evidence status: Verified for counts and locations; every resolution below stays Proposed until the named owner records a ruling in the canonical decision log. This report rolls up the canonical contradiction log (`docs/05-projects/locksys/10-maintenance/contradiction-log.md`, 71 entries C-01 to C-71) plus open items minted by Phases 00 to 14. Writers preserve both positions on every entry; no entry closes without a decision record.

## 1. Canonical log rollup (C-01 to C-71)

| ID | Topic | Phase 15 status | Owner for ruling |
|---|---|---|---|
| C-01 | Implementation existence | Open. Tracked tree holds zero product code; legacy trees carry old code by lineage label only | Sponsor |
| C-02 | Story and acceptance totals (87/90/93/95 vs counted 91) | Open. Counted catalog 91 stands; other totals stay claims | A3 |
| C-03 | Requirement trace gaps (11 FR / 11 stories uncited) | Open, recorded in traceability matrix gaps | A4 |
| C-04 | NFR table defects (duplicate NFR-016 carrying two meanings) | Open. Identifier ambiguity carried in NFR-CAT; Phase 12 audit F-05 asks Product Owner numbering decision | Product Owner |
| C-05 | Governing specification scope (spe vs specv2) | Open. Precedence table in Phase 00-era records governs reading | A3 |
| C-06 | Deployment mode (cloud-only against self-hosted) | Open. DEC-P00-03 plus ADR-018 pending | Sponsor |
| C-07 | Mobile application scope (v1 non-goal against app request) | Open. DEC-P00-01 pending; ADR-017 Proposed | Sponsor |
| C-08 | Module catalog naming and FR/story fit | Open. MOD mapping in Phase 00 inventory governs; aliases recorded | A6 |
| C-09 | Duplicate legacy code lineages, no supersession | Open. Newest lineage per family governs behaviour reading; freeze manifest is the permanent record after archive removal | A0 |
| C-10 | Vertical-slice count (544+ claim, labels sum 482) | Open. Count Unknown; PHASE 03 defines slices against CAP/PROC records | A6 |
| C-11 | Story and epic status | Open. Sprint-status conflicts stay recorded per story | A3 |
| C-12 | Success targets (two headline sets) | Open. KPI model quotes both under flag; counting definitions in KPI-BA | Product Owner |
| C-13 | Runtime support horizon (.NET 8 ended 2026-11-10) | Open. ADR-016 Proposed (.NET 10 path) | Sponsor |
| C-14 to C-17 | Credential type count, PIN reuse, MFA scope, biometric storage | Open. SEC-IDENTITY and HW-IDENTITY carry Unknowns; biometric gate separate | A12/A13 |
| C-18 to C-21 | Assignment mode, policy scope, charging object, override limits | Open. BIZ-02 board flags priority order Assumption; Domain Expert owns | Domain Expert |
| C-22 to C-25 | Billing gateway, tax ownership, untraced scope, payment timing | Open. COM-PAY/COM-METER carry Unknowns | A17 with A13 |
| C-26 to C-31 | Evidence retention, legal hold without FR, hardware mechanisms, court export, destruction ownership, format duties | Open. DATA-RETENTION CONF rows plus counsel items | A13 with counsel |
| C-32 to C-38 | Dashboard mapping, facilities scope, geolocation, passkey, LDAP, visitor/user lifecycle | Open. Recorded in module documents; no phase closed them | A3/A6 |
| C-39, C-43 | Connector scope (Zapier/ERP, MDM/CMDB) | Open. INT-08 contract Unknown | A11 |
| C-40 | Webhook ownership notifications against integrations | Ruled Proposed at Phase 03 (dispatch MOD-12, registration MOD-14); sponsor confirmation pending | A5 |
| C-41, C-42, C-45 | IT asset actor model, pools/RFID/shift scope, checkout duration | Open. SM-ITASSET carries actor model as Proposed | A6 |
| C-44 | Preventive maintenance ownership it-assets against maintenance | Ruled Proposed at Phase 03 (MOD-11 owns work orders); confirmation pending | A5 |
| C-46 | Compliance reporting boundary in it-assets | Open | A13 |
| C-47 to C-51 | Key security levels, dual-officer, RFID latency, audit retention, naming collision | Open. SM-KEY carries gaps; latency values Unknown | A6/A10 |
| C-52 to C-54 | Maintenance untraced scope, tool naming, duplicate test issue | Open | A6/A14 |
| C-55, C-56 | Notification channel scope, template ownership | Open. MOD-12 owns dispatch under Ruling D | A11 |
| C-57 | Parcel cold-chain/BOPIS/photo scope | Open. Out of v1 candidate scope until vertical approval | Sponsor |
| C-58 | Parcel hold timing (72 hours against 7 days) | Open. No surface hard-codes a value; Domain Expert with Product Manager owns | Domain Expert |
| C-59 to C-61 | Damage claim ownership, pickup survey, carrier channel | Open | A3 |
| C-62, C-63 | Plan definition and usage pricing ownership | Ruled Proposed at Phase 03 (MOD-15 plans, MOD-10 charges); confirmation pending | A5 |
| C-64 to C-66 | Pricing A/B scope, untraced pricing scope, plan actor | Open. COM-PRICE carries catalogue only | A17 |
| C-67 to C-70 | Rental booking vs subscription scope, subject, renewal timing, trial expiry | Open. SM-RENTAL carries state model; values Unknown | A6/A17 |
| C-71 | WCAG 2.1 AA source contract against WCAG 2.2 AA candidate | Open. Candidate target pending Sponsor/QA decision record (CTRL-36 conjunctive evidence) | Sponsor with QA |

## 2. Phase 00 to 14 open items (not in the canonical log)

| Item | Topic | Owner | Blocking |
|---|---|---|---|
| DEC-P00-01 | V1 channel set | Sponsor | Native design and estimates |
| DEC-P00-02 | Prompt pack installation path | Project owner | Native A-profile use |
| DEC-P00-03 | Deployment mode plus runtime | Sponsor | Phase 13 provider duties |
| Dual control | INV-30 unconditional against EX-09 per-tenant policy | Information Security Lead (A12) | Emergency UI pattern |
| Offline scope | SEC-009 proposals against fail-closed default | Compliance Officer with A12, sponsor accepts lag | Offline door authority (zero today) |
| Metering start | PROC-06 bind against BR-24 confirmed start | Finance Lead | Rental invoice lines |
| Partner leg form | Client credentials against API key | A12 with A11 | Partner onboarding contract |
| PERF-08 percentile | Notification target percentile (A19 F-09 carry) | Product Owner with A15/A14 | Performance verdicts |
| Soak shape | 72-hour figure provenance (A19 F-10 carry) | Product Owner with A15/A14 | Soak gate wording |
| E-06 narrowing | Vault-reference rule for seed credentials | A10 with A12 | Bench intake |
| RB-07..10 | Runbooks for ALERT-03/06/07/08 | Operations Lead with A16 | Alert response completeness |
| Thresholds | Coverage, latency, RTO/RPO, retention values | Per UK/PW/REC registers | Release gates record Blocked by design |

## 3. Reading rule

Writers cite a contradiction by ID plus host document. Writers close an entry only through a decision record in the canonical entries log with maker, date, and approver. Phase 15 closes zero entries; writers record three Phase 03 rulings as Proposed (C-40, C-44, C-62/C-63 via DOM-BOUND Rulings D/E/C) pending sponsor confirmation.
