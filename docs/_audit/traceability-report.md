---
id: AUDIT-TRACE
title: LockSys Traceability Report (AUDIT-TRACE)
status: draft
owner: A1-repository-evidence-analyst
reviewers:
  - A19-independent-technical-auditor
  - A0-documentation-architect
source_baseline:
  repository_commit: "c9e5d003cea4b3e12cd278bb30b3757a0a7ac954"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: verified
standards:
  - ISO/IEC/IEEE 15289
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Traceability Report (AUDIT-TRACE)

Owner: A1-repository-evidence-analyst. Reviewers: A19-independent-technical-auditor and A0-documentation-architect. Status: draft. Evidence status: Verified for the counts in Sections 2 to 6, measured by script at the baseline commit in the front matter. Approval record: none. Approver: Unknown. Date: 2026-12-15.

A1 measured this report at commit `c9e5d003cea4b3e12cd278bb30b3757a0a7ac954`. A1 counts zero product implementation artifact in the tracked tree at that commit. A1 therefore reads trace links as document links and records execution evidence as absent for product claims. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive path. Legacy lineage names appear in words: the locker-hub-apis lineage (2025-06-15) and the lockerrental lineage (2024-06-29).

## 1. Purpose, scope, and measurement rules

A1 wrote this report for Phase 15 activities 1, 6, and 9. Activity 1 inventories deliverables with owner, status, and evidence status. Activity 6 audits target metrics and records each target as measured, proposed, approved, unknown, or contradicted. Activity 9 publishes the traceability report.

**Population.** A1 takes the Phase 00 to Phase 14 deliverable population from Section 4 of each handoff in `_handoffs/` (15 handoffs). The handoffs list 180 rows. One path repeats: `docs/12-security/threat-model.md` appears in the Phase 11 handoff and in the Phase 12 handoff as an integration edit. A1 counts the path once. The unique path count reads 179. The Phase 03 handoff lists one directory path for the state machine set. A1 expands that path to the 11 Markdown files in the directory. The expanded file population reads 189 files: 178 Markdown files, 10 missing paths, and 1 JSON schema file. Section 3 lists each expanded file.

**Front matter rule.** A1 parses top-level `id`, `owner`, `status`, and `evidence_status` lines in the first front matter block of each file. A1 records `Missing field` for an absent key. A1 records `Missing at HEAD` for a handoff path with no file at the baseline commit.

**Corpus census scope.** Section 5 counts front matter over `git ls-files` Markdown files: 297 files under `docs/`, 15 handoff files, and 19 other tracked Markdown files (331 total). A1 excludes this report and the sibling evidence gap report from each denominator. Writers of later audit files add those files to a recount.

**Trace rules.** A1 range-expands identifier ranges before a count. A1 counts a trace link at the granularity the source document defines, and A1 states the rule beside each table. A mention in prose counts under the file-level rule in Section 4.4. A section heading assignment counts under the rule in Section 4.2. An execution count counts a five-part run record under the [test levels and coverage model](../14-quality/test-levels-and-coverage.md) Section 2 rule.

**Claim rule.** Section 6 defines claim extraction and classification. Section 7 defines target status assignment.

**Sources.** A1 reads the [requirements traceability matrix](../04-requirements/requirements-traceability-matrix.md) (REQ-TRACE), the [functional requirements catalog](../04-requirements/functional-requirements.md) (FR-CAT), the [stakeholder requirements catalog](../04-requirements/stakeholder-requirements.md) (SR-CAT), the [acceptance criteria catalog](../04-requirements/acceptance-criteria.md) (AC-CAT), the [nonfunctional requirements catalog](../04-requirements/nonfunctional-requirements.md) (NFR-CAT), the [functional and domain test catalog](../14-quality/functional-and-domain-test-catalog.md) (QA-FUNCATALOG), the [hardware test and acceptance plan](../09-hardware/hardware-test-and-acceptance-plan.md) (HW-TESTPLAN), the [performance, load, and soak test plan](../14-quality/performance-load-and-soak-test-plan.md) (QA-PERF), the [control and evidence matrix](../13-privacy-compliance/control-and-evidence-matrix.md) (CTRL-MATRIX), the [requirement inventory](../05-projects/locksys/10-maintenance/requirement-inventory.md), and the Phase 00, Phase 04, and Phase 14 handoffs.

## 2. Inventory summary

Table 1 sums Section 3 by phase. The evidence-field column counts expanded files with an `evidence_status` key. Missing paths count in no other column.

**Table 1. Deliverable counts by phase (expanded files).**

| Phase | Expanded files | Files with evidence_status | Files with missing field or path | Missing paths |
|---|---|---|---|---|
| 00 | 14 | 13 | 1 | 0 |
| 01 | 9 | 8 | 1 | 0 |
| 02 | 15 | 14 | 1 | 0 |
| 03 | 22 | 21 | 1 | 0 |
| 04 | 11 | 10 | 1 | 0 |
| 05 | 11 | 0 | 11 | 10 |
| 06 | 9 | 8 | 1 | 0 |
| 07 | 9 | 8 | 1 | 0 |
| 08 | 11 | 10 | 1 | 0 |
| 09 | 11 | 9 | 2 | 0 |
| 10 | 12 | 11 | 1 | 0 |
| 11 | 12 | 11 | 1 | 0 |
| 12 | 12 | 11 | 1 | 0 |
| 13 | 11 | 10 | 1 | 0 |
| 14 | 20 | 19 | 1 | 0 |
| Total | 189 | 163 | 26 | 10 |

Table 2 states the population arithmetic in full.

**Table 2. Population reconciliation.**

| Population step | Count |
|---|---|
| Handoff Section 4 rows, Phase 00 to Phase 14 | 180 |
| Duplicate path rows (threat model, Phase 11 and Phase 12) | 1 |
| Unique handoff paths | 179 |
| Directory expansion (1 directory path to 11 Markdown files) | +10 net |
| Expanded files in Section 3 | 189 |
| Existing Markdown files with all four front matter keys (id, owner, status, evidence_status) | 163 |
| Existing Markdown files with front matter and no evidence_status key (the 15 handoffs) | 15 |
| Existing non-Markdown deliverable (event envelope JSON schema) | 1 |
| Missing paths at HEAD | 10 |

A1 finds zero value of `implemented`, `tested`, or `approved` in the `evidence_status` key over the expanded population. Section 5 states the wider corpus census.

**Missing front matter in the deliverable population.** A1 lists each case:

- Missing paths (10): Section 3 rows for Phase 05. Section 8 record BT-01 carries the owner and repair path.
- Missing `evidence_status` key (15): each handoff file from `_handoffs/PHASE-00-handoff.md` to `_handoffs/PHASE-14-handoff.md`. Each handoff carries `id`, `owner`, and `status`. Section 8 records BT-07.
- Directory row (1 handoff row): the Phase 03 state machine directory row carries no front matter as a directory. Each of the 11 member files carries all four keys. Section 8 records BT-08.
- Non-Markdown file (1): `docs/08-interfaces/event-contracts/event-envelope.schema.json` carries zero front matter by file type. Section 8 records BT-09.

In the wider tracked corpus, 119 Markdown files carry no front matter block. A1 groups the 119 files by folder in Section 5. The groups sit outside the Phase 00 to Phase 14 deliverable population, with one overlap: zero deliverable file sits in the no-front-matter group. Each existing deliverable Markdown file carries a front matter block.

## 3. Deliverable inventory

Table 3 lists each expanded deliverable file. The owner column gives the front matter owner for an existing file and the handoff table owner for a missing path or the JSON schema file. Status and evidence status give front matter values, with `Missing field` and `Missing at HEAD` marks from Section 1.

**Table 3. Phase 00 to Phase 14 deliverables at HEAD c9e5d003 (189 expanded files).**

| Phase | Document ID | Path | Owner | Status | Evidence status |
|---|---|---|---|---|---|
| 00 | HANDOFF-PHASE-00 | `_handoffs/PHASE-00-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 00 | GOV-ASSUMP | `docs/00-governance/assumptions-register.md` | A0-documentation-architect | draft | assumption |
| 00 | GOV-DEC | `docs/00-governance/decision-log.md` | A0-documentation-architect | draft | proposed |
| 00 | GOV-RISK | `docs/00-governance/risks-register.md` | A0-documentation-architect | draft | assumption |
| 00 | DISC-DEP | `docs/_discovery/dependency-map.md` | A5-enterprise-system-architect | draft | proposed |
| 00 | DISC-GAP | `docs/_discovery/documentation-gap-analysis.md` | A18-technical-documentation-engineer | draft | proposed |
| 00 | DISC-PLAN | `docs/_discovery/documentation-production-plan.md` | A18-technical-documentation-engineer | draft | proposed |
| 00 | DISC-DOCAUD | `docs/_discovery/existing-documentation-audit.md` | A18-technical-documentation-engineer | draft | verified |
| 00 | DISC-EVID | `docs/_discovery/implementation-evidence.md` | A1-repository-evidence-analyst | draft | verified |
| 00 | DISC-MOD | `docs/_discovery/module-inventory.md` | A5-enterprise-system-architect | draft | proposed |
| 00 | DISC-INV | `docs/_discovery/repository-inventory.md` | A1-repository-evidence-analyst | draft | verified |
| 00 | DISC-TECH | `docs/_discovery/technology-stack.md` | A1-repository-evidence-analyst | draft | verified |
| 00 | DISC-TOOLS | `docs/_discovery/tooling-and-agent-readiness.md` | A2-standards-regulatory-researcher | draft | verified |
| 00 | DISC-SLICE | `docs/_discovery/vertical-slice-inventory.md` | A6-domain-module-architect | draft | unknown |
| 01 | HANDOFF-PHASE-01 | `_handoffs/PHASE-01-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 01 | GOV-CHG | `docs/00-governance/approval-and-change-control.md` | A18-technical-documentation-engineer | draft | proposed |
| 01 | GOV-CONSULT | `docs/00-governance/consultant-and-vendor-engagement-plan.md` | A17-commercial-billing-analyst | draft | proposed |
| 01 | GOV-RACI | `docs/00-governance/decision-rights-and-raci.md` | A4-requirements-engineer | draft | proposed |
| 01 | GOV-DOCMGMT | `docs/00-governance/document-management.md` | A18-technical-documentation-engineer | draft | proposed |
| 01 | GOV-DOCSTD | `docs/00-governance/documentation-standards.md` | A18-technical-documentation-engineer | draft | proposed |
| 01 | GOV-STKGOV | `docs/00-governance/stakeholder-governance.md` | A3-product-business-analyst | draft | proposed |
| 01 | PRC-CAT | `docs/01-product/persona-role-catalog.md` | A3-product-business-analyst | draft | proposed |
| 01 | STK-REG | `docs/01-product/stakeholder-register.md` | A3-product-business-analyst | draft | proposed |
| 02 | HANDOFF-PHASE-02 | `_handoffs/PHASE-02-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 02 | CAP-CAT | `docs/01-product/business-capabilities.md` | A6-domain-module-architect | draft | proposed |
| 02 | PERS-JTBD | `docs/01-product/personas-and-jobs-to-be-done.md` | A3-product-business-analyst | draft | proposed |
| 02 | PROD-STRAT | `docs/01-product/product-strategy-and-roadmap.md` | A3-product-business-analyst | draft | proposed |
| 02 | CHAN-SCOPE | `docs/01-product/product-surface-and-channel-scope.md` | A3-product-business-analyst | draft | proposed |
| 02 | PROD-VISION | `docs/01-product/product-vision.md` | A3-product-business-analyst | draft | proposed |
| 02 | VERT-CAT | `docs/01-product/vertical-catalog.md` | A6-domain-module-architect | draft | proposed |
| 02 | GLOSS-BA | `docs/02-business-analysis/business-glossary.md` | A18-technical-documentation-engineer | draft | proposed |
| 02 | KPI-BA | `docs/02-business-analysis/business-kpi-and-measurement-model.md` | A17-commercial-billing-analyst | draft | proposed |
| 02 | BA-PROB | `docs/02-business-analysis/business-problem-and-outcomes.md` | A3-product-business-analyst | draft | proposed |
| 02 | PROC-CAT | `docs/02-business-analysis/business-process-catalog.md` | A3-product-business-analyst | draft | proposed |
| 02 | BR-CAT | `docs/02-business-analysis/business-rules-catalog.md` | A4-requirements-engineer | draft | proposed |
| 02 | SB-CAT | `docs/02-business-analysis/service-blueprints.md` | A3-product-business-analyst | draft | proposed |
| 02 | BA-NEEDS | `docs/02-business-analysis/stakeholder-needs.md` | A3-product-business-analyst | draft | proposed |
| 02 | UJ-CAT | `docs/02-business-analysis/user-journeys.md` | A3-product-business-analyst | draft | proposed |
| 03 | HANDOFF-PHASE-03 | `_handoffs/PHASE-03-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 03 | DOM-AGG | `docs/03-domain/aggregates-entities-value-objects.md` | A6-domain-module-architect | draft | proposed |
| 03 | DOM-CTX | `docs/03-domain/bounded-contexts.md` | A6-domain-module-architect | draft | proposed |
| 03 | DOM-INV | `docs/03-domain/business-invariants.md` | A6-domain-module-architect | draft | proposed |
| 03 | DOM-EVENTS | `docs/03-domain/domain-events-and-commands.md` | A10-iot-hardware-architect | draft | proposed |
| 03 | DOM-MODEL | `docs/03-domain/domain-model.md` | A6-domain-module-architect | draft | proposed |
| 03 | DOM-OVERVIEW | `docs/03-domain/domain-overview.md` | A6-domain-module-architect | draft | proposed |
| 03 | DOM-PHYSTATE | `docs/03-domain/locker-physical-digital-state-model.md` | A10-iot-hardware-architect | draft | proposed |
| 03 | DOM-BOUND | `docs/03-domain/module-boundaries-and-dependencies.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-ASSIGN | `docs/03-domain/state-machines/assignment-reservation.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-DOOR | `docs/03-domain/state-machines/compartment-door.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-CRED | `docs/03-domain/state-machines/credential-lifecycle.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-DEVICE | `docs/03-domain/state-machines/device-lifecycle.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-EVIDENCE | `docs/03-domain/state-machines/evidence-custody.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-INDEX | `docs/03-domain/state-machines/index.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-ITASSET | `docs/03-domain/state-machines/itasset-custody.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-KEY | `docs/03-domain/state-machines/key-custody.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-MAINT | `docs/03-domain/state-machines/maintenance-workorder.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-PARCEL | `docs/03-domain/state-machines/parcel-custody.md` | A6-domain-module-architect | draft | proposed |
| 03 | SM-RENTAL | `docs/03-domain/state-machines/rental-lifecycle.md` | A6-domain-module-architect | draft | proposed |
| 03 | DOM-LANG | `docs/03-domain/ubiquitous-language.md` | A6-domain-module-architect | draft | proposed |
| 03 | DOM-VAR | `docs/03-domain/vertical-specific-lifecycle-variations.md` | A6-domain-module-architect | draft | proposed |
| 04 | HANDOFF-PHASE-04 | `_handoffs/PHASE-04-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 04 | AC-CAT | `docs/04-requirements/acceptance-criteria.md` | A14-qa-verification-engineer | draft | proposed |
| 04 | FR-CAT | `docs/04-requirements/functional-requirements.md` | A4-requirements-engineer | draft | proposed |
| 04 | IFDEV-CAT | `docs/04-requirements/interface-and-device-requirements.md` | A11-messaging-integration-architect | draft | proposed |
| 04 | NFR-CAT | `docs/04-requirements/nonfunctional-requirements.md` | A15-performance-sre-engineer | draft | proposed |
| 04 | REQ-CHGLOG | `docs/04-requirements/requirements-change-log.md` | A4-requirements-engineer | draft | proposed |
| 04 | REQ-MGMT | `docs/04-requirements/requirements-management-plan.md` | A4-requirements-engineer | draft | proposed |
| 04 | REQ-TRACE | `docs/04-requirements/requirements-traceability-matrix.md` | A4-requirements-engineer | draft | proposed |
| 04 | SEC-CAT | `docs/04-requirements/security-privacy-safety-accessibility-requirements.md` | A12-security-architect | draft | proposed |
| 04 | SR-CAT | `docs/04-requirements/stakeholder-requirements.md` | A4-requirements-engineer | draft | proposed |
| 04 | SYS-CAT | `docs/04-requirements/system-requirements.md` | A4-requirements-engineer | draft | proposed |
| 05 | HANDOFF-PHASE-05 | `_handoffs/PHASE-05-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 05 | UX-A11YREV | `docs/10-ux-and-design/accessibility-review.md` | A8 | Missing at HEAD | Missing at HEAD |
| 05 | UX-COMP | `docs/10-ux-and-design/component-inventory.md` | A8 | Missing at HEAD | Missing at HEAD |
| 05 | UX-DESIGN | `docs/10-ux-and-design/design-system.md` | A8 | Missing at HEAD | Missing at HEAD |
| 05 | UX-DESIGN-TOKENS | `docs/10-ux-and-design/design-tokens.json` | A8 | Missing at HEAD | Missing at HEAD |
| 05 | UX-IA | `docs/10-ux-and-design/information-architecture.md` | A8 | Missing at HEAD | Missing at HEAD |
| 05 | UX-SURFACE | `docs/10-ux-and-design/product-surface-map.md` | A8 | Missing at HEAD | Missing at HEAD |
| 05 | UX-PROTO | `docs/10-ux-and-design/prototypes/README-boards.md` | A8 | Missing at HEAD | Missing at HEAD |
| 05 | UX-RBAC | `docs/10-ux-and-design/role-navigation-permission-matrix.md` | A8 | Missing at HEAD | Missing at HEAD |
| 05 | UX-SCREENS | `docs/10-ux-and-design/screen-inventory.md` | A8 | Missing at HEAD | Missing at HEAD |
| 05 | VIS-MANIFEST | `docs/17-visual-delivery/export-manifest.md` | A18 | Missing at HEAD | Missing at HEAD |
| 06 | HANDOFF-PHASE-06 | `_handoffs/PHASE-06-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 06 | ARCH-DESC | `docs/05-architecture/architecture-description.md` | A5-enterprise-system-architect | draft | proposed |
| 06 | ARCH-COMP | `docs/05-architecture/component-architecture.md` | A5-enterprise-system-architect | draft | proposed |
| 06 | ARCH-CONT | `docs/05-architecture/container-architecture.md` | A5-enterprise-system-architect | draft | proposed |
| 06 | ARCH-DEPLOY | `docs/05-architecture/deployment-architecture.md` | A16-cloud-devsecops-architect | draft | proposed |
| 06 | ARCH-TRUST | `docs/05-architecture/integration-and-trust-boundaries.md` | A16-cloud-devsecops-architect | draft | proposed |
| 06 | ARCH-MODRULES | `docs/05-architecture/module-and-dependency-rules.md` | A6-domain-module-architect | draft | proposed |
| 06 | ARCH-QAS | `docs/05-architecture/quality-attribute-scenarios.md` | A15-performance-sre-engineer | draft | proposed |
| 06 | ARCH-CTX | `docs/05-architecture/system-context.md` | A5-enterprise-system-architect | draft | proposed |
| 07 | HANDOFF-PHASE-07 | `_handoffs/PHASE-07-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 07 | CLIENT-ARCH | `docs/11-application-engineering/client-architecture.md` | A8-frontend-accessibility-architect | draft | proposed |
| 07 | APP-ENDUSER | `docs/11-application-engineering/end-user-experience-specification.md` | A8-frontend-accessibility-architect | draft | proposed |
| 07 | APP-SECUI | `docs/11-application-engineering/frontend-security-and-session-model.md` | A12-security-architect | draft | proposed |
| 07 | APP-KIOSK | `docs/11-application-engineering/kiosk-and-vendor-ui-boundary.md` | A10-iot-hardware-architect | draft | proposed |
| 07 | APP-OFFICE | `docs/11-application-engineering/office-web-application-specification.md` | A8-frontend-accessibility-architect | draft | proposed |
| 07 | APP-OFFLINE | `docs/11-application-engineering/offline-and-error-state-model.md` | A14-qa-verification-engineer | draft | proposed |
| 07 | APP-OPERATOR | `docs/11-application-engineering/operator-application-specification.md` | A8-frontend-accessibility-architect | draft | proposed |
| 07 | APP-MATRIX | `docs/11-application-engineering/page-api-permission-matrix.md` | A8-frontend-accessibility-architect | draft | proposed |
| 08 | HANDOFF-PHASE-08 | `_handoffs/PHASE-08-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 08 | DATA-AUDIT | `docs/07-data/audit-and-custody-data-model.md` | A9-data-multitenancy-architect | draft | proposed |
| 08 | DATA-ARCH | `docs/07-data/data-architecture.md` | A9-data-multitenancy-architect | draft | proposed |
| 08 | DATA-CLASS | `docs/07-data/data-classification-and-flow.md` | A13-privacy-compliance-specialist | draft | proposed |
| 08 | DATA-DICT | `docs/07-data/data-dictionary.md` | A9-data-multitenancy-architect | draft | proposed |
| 08 | DATA-MIGRATION | `docs/07-data/data-migration-and-export.md` | A9-data-multitenancy-architect | draft | proposed |
| 08 | DATA-LOGICAL | `docs/07-data/logical-data-model.md` | A9-data-multitenancy-architect | draft | proposed |
| 08 | DATA-TENANCY | `docs/07-data/multi-tenancy-and-rls.md` | A9-data-multitenancy-architect | draft | proposed |
| 08 | DATA-PHYSICAL | `docs/07-data/physical-data-model.md` | A9-data-multitenancy-architect | draft | proposed |
| 08 | DATA-RETENTION | `docs/07-data/retention-deletion-and-legal-hold.md` | A13-privacy-compliance-specialist | draft | proposed |
| 08 | DATA-TELEMETRY | `docs/07-data/telemetry-and-event-storage.md` | A11-messaging-integration-architect | draft | proposed |
| 09 | HANDOFF-PHASE-09 | `_handoffs/PHASE-09-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 09 | API-ARCH | `docs/08-interfaces/api-architecture.md` | A7-dotnet-backend-architect | draft | proposed |
| 09 | API-GUIDE | `docs/08-interfaces/api-guidelines.md` | A7-dotnet-backend-architect | draft | proposed |
| 09 | API-AUTHIDEM | `docs/08-interfaces/authentication-and-idempotency.md` | A12-security-architect | draft | proposed |
| 09 | CLI-ARCH | `docs/08-interfaces/cli-architecture.md` | A7-dotnet-backend-architect | draft | proposed |
| 09 | CLI-CATALOG | `docs/08-interfaces/cli-command-catalog.md` | A7-dotnet-backend-architect | draft | proposed |
| 09 | EVT-CAT | `docs/08-interfaces/event-contracts/event-catalog.md` | A11-messaging-integration-architect | draft | proposed |
| 09 | Envelope schema | `docs/08-interfaces/event-contracts/event-envelope.schema.json` | A11 | Exists, non-Markdown | Missing field (non-Markdown) |
| 09 | API-EXT | `docs/08-interfaces/external-integrations.md` | A11-messaging-integration-architect | draft | proposed |
| 09 | API-OPENAPI-README | `docs/08-interfaces/openapi/README.md` | A7-dotnet-backend-architect | draft | proposed |
| 09 | API-WEBHOOK | `docs/08-interfaces/webhook-contracts.md` | A7-dotnet-backend-architect | draft | proposed |
| 10 | HANDOFF-PHASE-10 | `_handoffs/PHASE-10-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 10 | HW-ARCH | `docs/09-hardware/device-and-controller-architecture.md` | A10-iot-hardware-architect | draft | proposed |
| 10 | HW-CMDPROTO | `docs/09-hardware/device-command-protocol.md` | A11-messaging-integration-architect | draft | proposed |
| 10 | HW-IDENTITY | `docs/09-hardware/device-identity-and-key-management.md` | A10-iot-hardware-architect | draft | proposed |
| 10 | HW-LIFECYCLE | `docs/09-hardware/device-lifecycle-and-provisioning.md` | A10-iot-hardware-architect | draft | proposed |
| 10 | HW-CATALOG | `docs/09-hardware/hardware-catalog.md` | A10-iot-hardware-architect | draft | unknown |
| 10 | HW-MATRIX | `docs/09-hardware/hardware-compatibility-matrix.md` | A10-iot-hardware-architect | draft | unknown |
| 10 | HW-TESTPLAN | `docs/09-hardware/hardware-test-and-acceptance-plan.md` | A14-qa-verification-engineer | draft | proposed |
| 10 | HW-MQTT | `docs/09-hardware/mqtt-topic-and-payload-contracts.md` | A11-messaging-integration-architect | draft | proposed |
| 10 | HW-OFFLINE | `docs/09-hardware/offline-and-reconnect-behavior.md` | A15-performance-sre-engineer | draft | proposed |
| 10 | HW-SAFETY | `docs/09-hardware/physical-safety-and-emergency-access.md` | A12-security-architect | draft | proposed |
| 10 | HW-TELEMETRY | `docs/09-hardware/telemetry-and-health.md` | A10-iot-hardware-architect | draft | proposed |
| 11 | HANDOFF-PHASE-11 | `_handoffs/PHASE-11-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 11 | SEC-DEVICE | `docs/12-security/device-and-hardware-security.md` | A10-iot-hardware-architect | draft | proposed |
| 11 | SEC-IDENTITY | `docs/12-security/identity-access-and-credential-security.md` | A12-security-architect | draft | proposed |
| 11 | SEC-IR | `docs/12-security/incident-response-and-security-operations.md` | A12-security-architect | draft | proposed |
| 11 | SEC-ARCH | `docs/12-security/security-architecture.md` | A12-security-architect | draft | proposed |
| 11 | SEC-RISKREG | `docs/12-security/security-risk-register.md` | A12-security-architect | draft | proposed |
| 11 | SEC-THREAT | `docs/12-security/threat-model.md` | A12-security-architect | draft | proposed |
| 11 | COMP-MATRIX | `docs/13-privacy-compliance/compliance-applicability-matrix.md` | A13-privacy-compliance-specialist | draft | proposed |
| 11 | CTRL-MATRIX | `docs/13-privacy-compliance/control-and-evidence-matrix.md` | A13-privacy-compliance-specialist | draft | proposed |
| 11 | PRI-RIGHTS | `docs/13-privacy-compliance/data-subject-rights-and-retention.md` | A13-privacy-compliance-specialist | draft | proposed |
| 11 | PRI-ASSESS | `docs/13-privacy-compliance/privacy-data-protection-assessment.md` | A13-privacy-compliance-specialist | draft | proposed |
| 11 | STD-REG | `docs/13-privacy-compliance/standards-and-regulatory-register.md` | A2-standards-regulatory-researcher | draft | proposed |
| 12 | HANDOFF-PHASE-12 | `_handoffs/PHASE-12-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 12 | QA-A11YTEST | `docs/14-quality/accessibility-and-usability-testing.md` | A8-frontend-accessibility-architect | draft | proposed |
| 12 | QA-FUNCATALOG | `docs/14-quality/functional-and-domain-test-catalog.md` | A14-qa-verification-engineer | draft | proposed |
| 12 | QA-HIL | `docs/14-quality/hardware-integration-and-hil-testing.md` | A10-iot-hardware-architect | draft | proposed |
| 12 | QA-PERF | `docs/14-quality/performance-load-and-soak-test-plan.md` | A15-performance-sre-engineer | draft | proposed |
| 12 | QA-GATES | `docs/14-quality/quality-gates-and-release-criteria.md` | A14-qa-verification-engineer | draft | proposed |
| 12 | QA-MGMT | `docs/14-quality/quality-management-plan.md` | A14-qa-verification-engineer | draft | proposed |
| 12 | QA-RESIL | `docs/14-quality/resilience-and-recovery-test-plan.md` | A15-performance-sre-engineer | draft | proposed |
| 12 | QA-SECTEST | `docs/14-quality/tenant-isolation-and-security-testing.md` | A12-security-architect | draft | proposed |
| 12 | QA-ENV | `docs/14-quality/test-environment-and-data.md` | A14-qa-verification-engineer | draft | proposed |
| 12 | QA-LEVELS | `docs/14-quality/test-levels-and-coverage.md` | A14-qa-verification-engineer | draft | proposed |
| 12 | QA-STRATEGY | `docs/14-quality/test-strategy.md` | A14-qa-verification-engineer | draft | proposed |
| 13 | HANDOFF-PHASE-13 | `_handoffs/PHASE-13-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 13 | OPS-DR | `docs/15-platform-operations/backup-restore-and-disaster-recovery.md` | A16-cloud-devsecops-architect | draft | proposed |
| 13 | OPS-CAPACITY | `docs/15-platform-operations/capacity-performance-and-cost-model.md` | A16-cloud-devsecops-architect | draft | proposed |
| 13 | OPS-CICD | `docs/15-platform-operations/devsecops-and-ci-cd.md` | A16-cloud-devsecops-architect | draft | proposed |
| 13 | OPS-ENV | `docs/15-platform-operations/environment-and-deployment-strategy.md` | A16-cloud-devsecops-architect | draft | proposed |
| 13 | OPS-INCIDENT | `docs/15-platform-operations/incident-problem-and-change-management.md` | A16-cloud-devsecops-architect | draft | proposed |
| 13 | OPS-INFRA | `docs/15-platform-operations/infrastructure-architecture.md` | A16-cloud-devsecops-architect | draft | proposed |
| 13 | OPS-OBS | `docs/15-platform-operations/observability-and-alerting.md` | A15-performance-sre-engineer | draft | proposed |
| 13 | OPS-READY | `docs/15-platform-operations/production-readiness-and-service-acceptance.md` | A18-technical-documentation-engineer | draft | proposed |
| 13 | OPS-SECRETS | `docs/15-platform-operations/secrets-and-supply-chain-security.md` | A16-cloud-devsecops-architect | draft | proposed |
| 13 | OPS-SLO | `docs/15-platform-operations/slo-sli-sla-and-service-ownership.md` | A15-performance-sre-engineer | draft | proposed |
| 14 | HANDOFF-PHASE-14 | `_handoffs/PHASE-14-handoff.md` | A0-documentation-architect | Accepted | Missing field |
| 14 | COM-PAY | `docs/16-commercial/payment-provider-boundary.md` | A17-commercial-billing-analyst | draft | proposed |
| 14 | COM-PRICE | `docs/16-commercial/pricing-and-entitlements.md` | A17-commercial-billing-analyst | draft | proposed |
| 14 | COM-METER | `docs/16-commercial/usage-metering-and-billing-lifecycle.md` | A17-commercial-billing-analyst | draft | proposed |
| 14 | SUP-BOUNDARY | `docs/18-support/customer-and-vendor-support-boundaries.md` | A17-commercial-billing-analyst | draft | proposed |
| 14 | SUP-INTAKE | `docs/18-support/incident-intake-and-escalation.md` | A15-performance-sre-engineer | draft | proposed |
| 14 | SUP-MODEL | `docs/18-support/support-model-and-service-catalog.md` | A17-commercial-billing-analyst | draft | proposed |
| 14 | UG-DEVAPI | `docs/19-user-guides/api-and-cli-developer-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | UG-ENDUSER | `docs/19-user-guides/end-user-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | UG-INTEGRATOR | `docs/19-user-guides/hardware-integrator-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | UG-TECHNICIAN | `docs/19-user-guides/maintenance-technician-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | UG-OPERATOR | `docs/19-user-guides/operator-and-courier-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | UG-PLATFORM | `docs/19-user-guides/platform-admin-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | UG-AUDITOR | `docs/19-user-guides/security-auditor-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | UG-SITE | `docs/19-user-guides/site-manager-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | UG-SUPPORT | `docs/19-user-guides/support-agent-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | UG-TENANT | `docs/19-user-guides/tenant-admin-guide.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | REL-MGMT | `docs/20-release-maintenance/release-management.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | REL-TRAIN | `docs/20-release-maintenance/training-and-change-management.md` | A18-technical-documentation-engineer | draft | proposed |
| 14 | REL-VERSION | `docs/20-release-maintenance/versioning-compatibility-and-deprecation.md` | A18-technical-documentation-engineer | draft | proposed |

A1 finds zero front matter ID conflict: each existing file carries the ID its handoff row names. A1 counts zero existing deliverable file with a missing `id`, `owner`, or `status` key. The 15 handoffs miss the `evidence_status` key as a set.

## 4. Coverage counts

### 4.1 Requirements trace coverage

A1 counts unique identifiers, range-expanded, in each catalog file at HEAD.

**Table 4. Requirement families.**

| Family | Numerator | Denominator | Rule and result |
|---|---|---|---|
| FR in FR-CAT | 112 | 112 (FR-001 to FR-112) | Range-expanded unique FR identifiers in FR-CAT. Missing identifiers: zero. |
| FR in SRS baseline | 90 | 90 (FR-001 to FR-090) | Unique FR identifiers in the SRS file. FR-091 to FR-112 sit outside the SRS baseline by design in FR-CAT. |
| FR baseline rows in FR-CAT | 90 | 90 | FR-001 to FR-090 present in FR-CAT. |
| FR gap rows in FR-CAT | 22 | 22 (FR-091 to FR-112) | Gap identifiers present in FR-CAT. |
| NFR in requirement inventory | 128 total IDs (90 FR + 38 NFR) | 128 | Inventory file identifiers. NFR-016 holds two rows under one ID in the source table, per NFR-CAT Section 4. |
| NEED to SR | 32 NEED covered; 32 SR rows carry a NEED link on the row line | 32 NEED; 32 SR | NEED identifiers in the needs catalog; SR rows in SR-CAT. Missing NEED links: zero. |
| SYS | 14 | 14 (SYS-001 to SYS-014) | Unique SYS identifiers in the system requirements catalog. |
| IFR | 22 | 22 (IFR-001 to IFR-022) | Unique IFR identifiers in the interface and device requirements catalog. |
| DEV requirements | 17 | 17 (DEV-001 to DEV-017) | Unique DEV identifiers in the same catalog. |
| AC to FR | 90 FR carry an AC link in AC-CAT | 112 FR | Range-expanded FR identifiers in AC-CAT. FR-091 to FR-112 carry zero AC link in AC-CAT. |
| TC to FR | 64 FR carry a TC trace | 112 FR | Range-expanded FR identifiers on `Traces:` lines in QA-FUNCATALOG case blocks. |
| FR with AC or TC link | 105 | 112 | Union of the two rows above. Seven FR carry neither link: FR-103, FR-105, FR-106, FR-107, FR-108, FR-109, FR-112. |
| PROC in REQ-TRACE | 13 | 13 (PROC-01 to PROC-13) | Segment rows in REQ-TRACE Section 3. A1 reads the matrix count from the file text. |

The 48 FR identifiers with zero TC trace read: FR-006, FR-007, FR-011, FR-021, FR-029, FR-030, FR-033, FR-034, FR-035, FR-036, FR-040, FR-041, FR-042, FR-045, FR-048, FR-052, FR-053, FR-059, FR-060, FR-066, FR-067, FR-068, FR-069, FR-070, FR-071, FR-072, FR-075, FR-076, FR-078, FR-079, FR-080, FR-081, FR-082, FR-083, FR-084, FR-085, FR-086, FR-087, FR-088, FR-089, FR-090, FR-103, FR-105, FR-106, FR-107, FR-108, FR-109, FR-112.

Section 4.2 states process and state machine coverage at case level. AC-CAT and QA-FUNCATALOG own the row level links for the families in Table 4. A catalog link asserts a planned check and asserts zero execution result. QA-FUNCATALOG marks each case `Not run` (40 of 40 cases). AC execution records at HEAD read zero of 41 criteria.

### 4.2 Process and state machine coverage to test cases

QA-FUNCATALOG groups cases under section headings that name PROC and SM identifiers. A1 assigns each case to the PROC and SM identifiers in the heading of the case section. Table 5 counts section assignments. Table 6 counts machines.

**Table 5. PROC coverage by TC section heading.**

| Process | TC cases in sections naming the process | Section coverage |
|---|---|---|
| PROC-01 | 4 | Covered |
| PROC-02 | 4 | Covered |
| PROC-03 | 4 | Covered |
| PROC-04 | 13 | Covered |
| PROC-05 | 12 | Covered |
| PROC-06 | 10 | Covered |
| PROC-07 | 12 | Covered |
| PROC-08 | 12 | Covered |
| PROC-09 | 10 | Covered |
| PROC-10 | 7 | Covered |
| PROC-11 | 9 | Covered |
| PROC-12 | 3 | Covered at billing-leg strength in the rental section |
| PROC-13 | 0 | No section names PROC-13. One negative variant line in TC-33 names PROC-13. |

Section coverage reads 12 of 13 processes. PROC-13 carries the single variant mention and zero dedicated case. Section 8 records BT-02 with owner A14-qa-verification-engineer.

**Table 6. State machine coverage to TC cases and HIL rows.**

| Machine | TC cases (section or block) | HIL rows naming the machine ID | HIL legs in QA-LEVELS Table 2 |
|---|---|---|---|
| SM-DOOR | 12 | 15 rows | HIL-02 to HIL-05, HIL-11 |
| SM-ASSIGN | 15 | 0 | None named |
| SM-PARCEL | 11 | 0 | None named |
| SM-RENTAL | 3 | 0 | None named |
| SM-CRED | 16 | 1 (HIL-12) | HIL-12 |
| SM-MAINT | 2 | 0 | HIL-16 |
| SM-DEVICE | 4 | 9 rows | HIL-01, HIL-10, HIL-14 |
| SM-EVIDENCE | 7 | 0 | HIL-17 |
| SM-KEY | 7 | 0 | None named |
| SM-ITASSET | 7 | 0 | None named |

TC section coverage reads 10 of 10 machines. Explicit machine-ID coverage in HW-TESTPLAN HIL rows reads 3 of 10 machines (SM-DOOR, SM-CRED, SM-DEVICE). QA-LEVELS Table 2 names a HIL leg for 5 of 10 machines. Section 8 records BT-06. Execution coverage reads zero: QA-FUNCATALOG marks 40 of 40 cases Not run, and HW-TESTPLAN HIL rows carry zero bench run record at HEAD.

### 4.3 NFR-101 to NFR-118 coverage to performance tests

NFR-CAT defines 18 measurable candidate requirements, NFR-101 to NFR-118. A1 counts a performance trace where QA-PERF names the NFR identifier anywhere in the file.

**Table 7. NFR-101 to NFR-118 to QA-PERF.**

| Measure | Count |
|---|---|
| Candidate requirements in NFR-CAT | 18 of 18 named |
| Named in QA-PERF | 13 of 18 (NFR-101 to NFR-110, NFR-112, NFR-113, NFR-118) |
| Absent in QA-PERF | 5 of 18: NFR-111, NFR-114, NFR-115, NFR-116, NFR-117 |

The five absent identifiers carry these titles in NFR-CAT: NFR-111 offline queue durability and replay; NFR-114 backup, restore RTO, and RPO; NFR-115 tenancy isolation negative tests; NFR-116 data durability measurement; NFR-117 tenant capacity at load. Section 8 records BT-05. A QA-PERF mention asserts a planned test row and asserts zero benchmark result. Section 7 records the target status for each identifier.

### 4.4 Security and control traces

A1 counts SEC identifiers in the [security, privacy, safety, and accessibility requirements catalog](../04-requirements/security-privacy-safety-accessibility-requirements.md) (SEC-CAT) and file-level mentions in QA-FUNCATALOG and the [tenant isolation and security testing catalog](../14-quality/tenant-isolation-and-security-testing.md) (QA-SECTEST). A1 counts CTRL rows in CTRL-MATRIX.

**Table 8. Security families and control evidence status.**

| Family | Rows at HEAD | Traced at file level | Evidence status in source rows |
|---|---|---|---|
| SEC-001 to SEC-027 | 27 | 27 of 27 named in QA-FUNCATALOG or QA-SECTEST | Proposed target rows; zero execution record |
| PRI-001 to PRI-008 | 8 | Traced in SEC-CAT segment rows (REQ-TRACE Section 5) | Retention and duty values Unknown per row |
| SAF-001 to SAF-008 | 8 | Traced in SEC-CAT segment rows | Physical guards Proposed; per-model reporting Unknown |
| A11Y-001 to A11Y-010 | 10 | Traced in SEC-CAT segment rows | Audit record absent per row |
| CTRL-01 to CTRL-40 | 40 | 40 of 40 rows carry Gap status in CTRL-MATRIX | Gap on 40 of 40 rows; Implemented, Verified, Tested, and Approved status on 0 rows |

A1 reads the CTRL result as a trace with zero evidence: each CTRL row links SEC identifiers and carries Gap status. The single `Approved` word hit in CTRL-MATRIX sits in a future duty sentence for CTRL-02 (approved parameter values each client must record before shipment). Section 6 counts that line as a duty statement and counts zero Approved status claim in the matrix.

### 4.5 Goal, outcome, and KPI chains

A1 reads GOAL to OUT links from REQ-TRACE Section 2 and OUT links from KPI definition rows in the [business KPI and measurement model](../02-business-analysis/business-kpi-and-measurement-model.md) (KPI-BA). KPI-BA carries 15 KPI definition rows (KPI-01 to KPI-15). Each definition row names at least one OUT identifier. A1 counts 15 of 15 definition rows with an OUT link and zero definition rows with a GOAL identifier. Goal reach runs through the OUT link.

**Table 9. GOAL to OUT to KPI chain counts.**

| Chain link | Numerator | Denominator | Missing items |
|---|---|---|---|
| GOAL with at least one OUT (REQ-TRACE) | 8 | 8 goals (GOAL-01 to GOAL-08) | None |
| OUT with a KPI definition row | 8 | 11 outcomes (OUT-01 to OUT-11) | OUT-01, OUT-04, OUT-05 |
| GOAL to OUT edges with KPI backing on the OUT | 13 edges | 19 edges | GOAL-01 to OUT-01; GOAL-03 to OUT-04; GOAL-05 to OUT-05; GOAL-06 to OUT-01; GOAL-06 to OUT-04; GOAL-07 to OUT-05 |
| GOAL with at least one KPI-backed OUT | 8 | 8 goals | None at goal level |

KPI-11 traces to OUT-02 at label strength. REQ-TRACE Section 2 and KPI-BA Section 9 record the absent dedicated support outcome. Section 8 records BT-04 and BT-12. A KPI definition link asserts a measurement model and asserts zero measured KPI value: each KPI-BA definition row records the source record status as Unknown.

## 5. Evidence status census

Table 10 counts `evidence_status` values over `git ls-files` Markdown files at HEAD. A1 excludes this report and the sibling evidence gap report from each count.

**Table 10. Evidence status census at HEAD c9e5d003.**

| Corpus | Proposed | Verified | Assumption | Unknown | Front matter, no evidence_status key | No front matter | Total |
|---|---|---|---|---|---|---|---|
| Expanded deliverables (Table 3) | 153 | 5 | 2 | 3 | 15 handoffs + 1 JSON | 10 missing paths counted as missing, zero as files | 189 expanded (178 Markdown files + 1 JSON + 10 missing) |
| Tracked Markdown under docs/ | 170 | 5 | 2 | 3 | 0 | 117 | 297 |
| Tracked handoffs | 0 | 0 | 0 | 0 | 15 | 0 | 15 |
| Other tracked Markdown | 16 | 1 | 0 | 0 | 0 | 2 | 19 |
| All tracked Markdown | 186 | 6 | 2 | 3 | 15 | 119 | 331 |

The deliverable row counts the 11 state machine files in the Proposed cell. The five Verified deliverable files read: DISC-INV, DISC-TECH, DISC-EVID, DISC-TOOLS, and DISC-DOCAUD under `docs/_discovery/`. The sixth Verified tracked file sits outside the deliverable population at `design/docs/export-manifest.md` (DS-EXPORT). A1 counts zero `implemented`, zero `tested`, and zero `approved` value in each row of Table 10.

**No-front-matter groups in the wider corpus.** A1 counts 119 tracked Markdown files with no front matter block: 62 under `docs/05-projects/locksys/`, 20 under `docs/02-templates/`, 19 under `docs/01-roles/`, 4 under `docs/00-framework/`, 4 under `docs/03-prompts/`, 4 under `docs/04-agents-mcp-skills/`, 2 under `docs/superpowers/`, and 1 each at `AGENTS.md`, `design/README.md`, `docs/README.md`, and `docs/pdf/README.md`. Each group sits outside the Phase 00 to Phase 14 deliverable population. Writers of the framework and legacy project sets own front matter adoption for the groups.

Section 6 classifies body status claims in the deliverable files. Table 10 covers front matter values only.

## 6. Status claims in deliverable files

A1 greps case-sensitive `Implemented`, `Verified`, `Tested`, and `Approved` over the 178 existing deliverable Markdown files. The grep returns 244 word hits: Implemented 29, Verified 112, Tested 33, Approved 70. A1 reads each hit in line context and assigns one class per hit:

- **Assertion claim:** the line assigns a status word to a stated fact, count, tool result, or retrieval result.
- **Negation or absence mention:** the line states a zero count, an absent record, or an approval record of none.
- **Definition or vocabulary mention:** the line defines a status word or lists the vocabulary set.
- **Conditional, needed-value, or duty mention:** the line states a future record, an approval prerequisite, or a design duty.
- **Design narrative or governance role mention:** the line uses a status word inside target behaviour text or a role assignment.

Accounting reads: 244 hits = 99 assertion claims + 145 mentions. Mentions split as 85 negation or absence, 33 definition or vocabulary, 24 conditional or duty, and 3 narrative or role statements. The split sums to the mention count. A1 counts zero assertion claim with the word Approved. A1 counts 97 supported assertion claims and 2 unsupported assertion claims.

**Supported rule.** A1 marks an assertion supported where the line records a reproducible search, a dated tool run on documents or artifacts, a publisher retrieval with a source record in the file, or a legacy lineage restatement with a lineage label in words. Each supported claim carries the scope limit in Table 11. A supported documentation claim proves a document, tool, count, or retrieval fact. A supported claim proves zero product behaviour claim. Writers hold each product claim at Proposed in the deliverable set, and A1 finds zero product assertion claim in the 244 hits.

**Unsupported rule.** A1 marks an assertion unsupported where the cited evidence path misses at HEAD or where a sponsor approval record would carry the claim and no such record exists in the tracked tree. Two assertions meet the rule. Each assertion sits in `_handoffs/PHASE-05-handoff.md` at lines 76 and 77 and cites VIS-MANIFEST sections. The handoff path for VIS-MANIFEST misses at HEAD. A successor manifest sits at `design/docs/export-manifest.md` (DS-EXPORT) and records supersession of the Phase 05 four-frame set. A1 classifies the handoff assertions as unsupported as cited and records the successor path in Table 11. Section 8 records BT-01.

**Table 11. Assertion claim register (grouped by file and class, each line listed).**

| File | Lines (word) | Claims | Class | Scope note |
|---|---|---|---|---|
| `_handoffs/PHASE-00-handoff.md` | 84 (Verified), 85 (Tested), 135 (Verified) | 3 | Supported | Tool probe and documentation gate results at the Phase 00 baseline commit in that handoff |
| `_handoffs/PHASE-05-handoff.md` | 76 (Verified), 77 (Verified) | 2 | Unsupported | Inspection claims cite VIS-MANIFEST sections. The cited path misses at HEAD c9e5d003. |
| `_handoffs/PHASE-07-handoff.md` | 118 (Verified) | 1 | Supported | Git status scope for that phase change set |
| `_handoffs/PHASE-09-handoff.md` | 76 (Verified) | 1 | Supported | OpenAPI parse scope. Contract execution sits outside the claim scope in the same row. |
| `_handoffs/PHASE-10-handoff.md` | 76 (Verified) | 1 | Supported | Publisher page class facts. Exact part fit reads Unknown in the same row. |
| `_handoffs/PHASE-11-handoff.md` | 73 (Verified), 76 (Verified), 101 (Verified) | 3 | Supported | Publisher edition retrieval and applied document fix list |
| `docs/00-governance/assumptions-register.md` | 35 (Verified), 37 (Verified) | 2 | Supported | Phase 00 path resolution and tracked-tree absence searches |
| `docs/03-domain/domain-model.md` | 45 (Implemented) | 1 | Supported | Legacy lineage entity class restatement with a source label. LockSys product scope reads Proposed in the same sentence. |
| `docs/07-data/data-architecture.md` | 24 (Verified), 91 (Verified), 92 (Verified), 93 (Verified), 94 (Verified), 95 (Verified), 96 (Verified), 97 (Verified), 98 (Verified), 99 (Verified), 100 (Verified), 101 (Verified), 102 (Verified), 103 (Verified), 104 (Verified), 105 (Verified), 165 (Verified) | 17 | Supported | Legacy lineage file and pattern search counts from the recorded search sets |
| `docs/07-data/logical-data-model.md` | 44 (Verified), 189 (Implemented), 194 (Implemented) | 3 | Supported | Legacy lineage search counts and entity class restatement |
| `docs/07-data/physical-data-model.md` | 78 (Verified), 185 (Verified) | 2 | Supported | Retrieved PostgreSQL syntax forms. Product policy scope reads Proposed in the same document. |
| `docs/11-application-engineering/client-architecture.md` | 36 (Verified) | 1 | Supported | Section scope over the tracked-tree current state record in that document |
| `docs/13-privacy-compliance/compliance-applicability-matrix.md` | 23 (Verified), 54 (Verified), 58 (Verified), 60 (Verified), 61 (Verified), 63 (Verified), 64 (Verified), 67 (Verified), 68 (Verified), 69 (Verified), 117 (Verified) | 11 | Supported | Publisher edition retrieval on 2026-12-15 |
| `docs/13-privacy-compliance/standards-and-regulatory-register.md` | 22 (Verified), 41 (Verified), 42 (Verified), 43 (Verified), 46 (Verified), 48 (Verified), 51 (Verified), 52 (Verified), 90 (Verified) | 9 | Supported | Publisher edition retrieval on 2026-12-15, with URL and retrieval date per row |
| `docs/14-quality/quality-management-plan.md` | 24 (Verified), 34 (Verified), 36 (Verified), 42 (Verified), 43 (Verified), 44 (Verified) | 6 | Supported | Tracked-tree absence and count searches at the front matter baseline commit |
| `docs/14-quality/test-strategy.md` | 24 (Verified), 34 (Verified), 36 (Verified) | 3 | Supported | Tracked-tree absence scope, with counts in QA-MGMT Section 2 |
| `docs/15-platform-operations/infrastructure-architecture.md` | 24 (Verified), 40 (Verified), 42 (Verified), 44 (Verified), 50 (Verified), 168 (Verified) | 6 | Supported | Tracked-tree deployment artifact absence searches at the front matter baseline commit |
| `docs/_discovery/dependency-map.md` | 21 (Implemented), 76 (Implemented), 82 (Implemented), 83 (Implemented), 134 (Implemented) | 5 | Supported | Documentation tooling scope. Product dependencies read Proposed-documented in the same document. |
| `docs/_discovery/existing-documentation-audit.md` | 43 (Verified) | 1 | Supported | Second-hand scope over the standards register rows |
| `docs/_discovery/implementation-evidence.md` | 48 (Tested), 52 (Tested), 53 (Tested), 54 (Tested), 55 (Tested), 56 (Tested), 58 (Tested), 59 (Tested), 60 (Tested), 62 (Tested), 68 (Implemented), 69 (Tested) | 12 | Supported | Documentation gate runs at the Phase 00 baseline. Each gate row states documentation scope in text. |
| `docs/_discovery/technology-stack.md` | 70 (Implemented), 70 (Tested), 74 (Implemented), 74 (Tested), 75 (Implemented), 75 (Tested), 76 (Implemented), 77 (Implemented), 78 (Tested) | 9 | Supported | Documentation tooling scope at the Phase 00 baseline. Product layers read Proposed or Unknown in the same document. |

Front matter claims sit outside Table 11. Section 5 counts five deliverable files with `evidence_status: verified`. Each file records counts or retrieval results over documents and tooling. A1 reads each front matter Verified value as supported within that scope. Each file holds product scope at Proposed or Unknown in body text.

A wider grep over all 331 tracked Markdown files returns 1,923 word hits. Two pre-existing files carry 1,299 hits: the prompt phrase index under `docs/03-prompts/` and the source freeze manifest under `docs/05-projects/locksys/10-maintenance/`. Each file restates vocabulary entries or lineage status inventories for the pre-existing corpus. A1 scopes the claim register to deliverable files per the Phase 15 activity 1 population and counts front matter values over the wider corpus in Table 10. Table 10 records zero `implemented`, `tested`, or `approved` front matter value in the wider corpus.

## 7. Target metrics register

A1 reads target values from NFR-CAT Sections 4 and 5, KPI-BA, the [SLO, SLI, SLA, and service ownership document](../15-platform-operations/slo-sli-sla-and-service-ownership.md), the [backup, restore, and disaster recovery document](../15-platform-operations/backup-restore-and-disaster-recovery.md), SUP-MODEL, QA-GATES, and the [retention, deletion, and legal hold document](../07-data/retention-deletion-and-legal-hold.md). A1 assigns one status per row:

- **Measured:** an executed run record states the value. A1 counts zero rows in this class.
- **Proposed:** a source figure stands as a target with an approver record absent.
- **Unknown:** each source text sets no value, or the value waits on a named decision with zero figure in the text.
- **Contradictory:** two source texts state rival values or rival units for one measure.

NFR-CAT carries 57 target rows: 39 adopted rows (30 Proposed target, 9 Unknown) and 18 measurable rows (15 Proposed target, 3 Unknown). Measured rows read zero of 57. Table 12 lists each numeric target named in the Phase 15 activity 6 scope and each numeric target with a figure or a rival pair in the sources above.

**Table 12. Numeric target register.**

| ID | Metric | Value in source | Source IDs | Status | Approver or decision owner in source |
|---|---|---|---|---|---|
| TM-01 | Credential validation latency | p95 under 200 ms | NFR-003, NFR-101, SLI-02 | Proposed | Product Owner with A15-performance-sre-engineer and A14-qa-verification-engineer |
| TM-02 | Biometric validation latency | p95 under 500 ms | NFR-004, NFR-102 | Proposed | Product Owner with A15 and A14 |
| TM-03 | Assignment response latency | p95 under 500 ms | NFR-005, NFR-103, SLI-05 | Proposed | Product Owner with A15 and A14 |
| TM-04 | Dashboard load time | p95 under 2 seconds at 1,000 lockers | NFR-001, NFR-104, SLI-04 | Proposed | Product Owner with A15 and A14 |
| TM-05 | Telemetry query latency | Queryable within 5 minutes from ingestion | NFR-006, NFR-106, SLI-08 | Proposed (percentile rule Unknown) | Product Owner with A15 and A14, with a percentile decision |
| TM-06 | RLS overhead | p95 delta under 5 ms per query | NFR-008, NFR-108, SLI-10 | Proposed | A9-data-multitenancy-architect with A15 and A14 |
| TM-07 | Concurrent devices | 10,000 or more devices | NFR-002, NFR-016 (device row), NFR-105 | Proposed (workload values Unknown) | Product Owner with A15 and A14 |
| TM-08 | Tenant capacity | 500 or more tenants against 200 customers at 12 months in KPI-01 | NFR-016 (tenant row), NFR-117, KPI-01 | Contradictory (rival denominators under C-12) | Product Owner with A15 and A9 |
| TM-09 | WebSocket connections | 500 or more per tenant | NFR-007, NFR-107 | Proposed (message rate Unknown) | Product Owner with A15 and A14 |
| TM-10 | Platform availability | 99.9 percent per calendar month | NFR-019, NFR-110, KPI-14, SLI-01 | Proposed (service boundary Unknown) | Operations Lead with Product Owner approval |
| TM-11 | Data durability | 99.999999999 percent (11 nines) | NFR-020, NFR-116 | Proposed (counting unit Unknown) | A9 with Product Owner approval |
| TM-12 | Backup cadence | Daily backup | NFR-021, NFR-114, REC-03 | Proposed | Operations Lead with Product Owner approval |
| TM-13 | Recovery time objective | RTO under 4 hours | NFR-022, NFR-114, REC-01 | Proposed | Operations Lead with Product Owner approval |
| TM-14 | Recovery point objective | RPO under 5 minutes against a daily cadence with no mechanism record | NFR-023, NFR-114, REC-02 | Contradictory (daily cadence allows a loss interval up to 24 hours) | Operations Lead with A9 for mechanism values |
| TM-15 | Notification delivery clocks | Email within 30 seconds; SMS within 60 seconds; push within 10 seconds; webhook within 30 seconds | NFR-112, SLI-07 | Proposed (in-app clock Unknown) | Product Owner with A15 and A14 |
| TM-16 | Support response clocks per SEV tier | No value set in SUP-MODEL Table 4 or QA-GATES UK-07 | SUP-MODEL, QA-GATES UK-07 | Unknown | Sponsor with QA Lead and A14 input |
| TM-17 | Support hours, rosters, channel addresses | No value set in SUP-MODEL Table 4 | SUP-MODEL | Unknown | Sponsor with Operations Lead and Support Lead input |
| TM-18 | Evidence retention period | FR-041 states 7 years; rival positions state indefinite retention and archive with no deletion; per-class periods read Unknown | FR-041, RET-03, RET-04, INV-32 | Contradictory | A13-privacy-compliance-specialist with A12-security-architect and counsel |
| TM-19 | Parcel hold and auto-return timing | 72 hours with grace against 7 days in FR-028 | FR-026, FR-028, FR-029 (CHG-08) | Contradictory | Domain Expert with Product Manager |
| TM-20 | Unit and component code coverage | Over 80 percent | NFR-028, AC-041 | Proposed (counting unit Unknown) | Sponsor with A14 record owner |
| TM-21 | Test coverage targets (10 measures in QA-LEVELS Table 3) | No value set for each measure | QA-LEVELS Table 3 | Unknown | Sponsor decision per measure, A14 record owner |
| TM-22 | Penetration test cadence and vulnerability scanning | Quarterly penetration test; continuous scanning with interval Unknown | NFR-014, NFR-015 | Proposed cadence; Unknown interval | A12-security-architect with sponsor record |
| TM-23 | Storage scale | PB-scale | NFR-017, NFR-118 | Proposed (numeric volume and rate Unknown) | Product Owner with A15 and A9 |
| TM-24 | Accessibility edition | WCAG 2.1 AA in NFR-024 against a WCAG 2.2 AA candidate target | NFR-024, A11Y rows | Contradictory (edition pair, ruling absent) | Sponsor with legal confirmation and A14 review |

A1 counts Table 12 as 15 Proposed rows (TM-05 and TM-07 carry Unknown sub-values in the same row), 3 Unknown rows, 5 Contradictory rows, and 1 mixed Proposed and Unknown row (TM-22). Measured rows read zero. Each Proposed figure waits on an approver record in the canonical decision log. Each Unknown row waits on a value record with an owner in the table. Each Contradictory row waits on a ruling record that retires one rival value.

## 8. Broken traces and owners

A1 lists each break with the repair owner role. Repair work sits with each document owner after the audit. A19 reviews repairs and edits zero reviewed material.

**Table 13. Broken-trace register.**

| ID | Break | Count evidence | Owner | Repair record |
|---|---|---|---|---|
| BT-01 | Phase 05 handoff paths miss at HEAD: 9 paths under a UX design folder and the export manifest path | 10 missing paths in Table 3; DS-EXPORT at `design/docs/export-manifest.md` records supersession of the export manifest path | A8-frontend-accessibility-architect for UX rows; A18-technical-documentation-engineer for VIS-MANIFEST; A0-documentation-architect for handoff pointers | Stub or redirect record at each handoff path, or a handoff amendment naming successor paths in the design pack and Phase 07 application documents |
| BT-02 | PROC-13 carries zero TC section and one variant mention | PROC-13 reads 0 cases in Table 5; TC-33 names PROC-13 in a negative variant | A14-qa-verification-engineer | Dedicated offboarding case row in QA-FUNCATALOG with PROC-13 in the section heading or the case trace line |
| BT-03 | FR gap rows carry zero AC link; seven FR carry zero AC and zero TC link | FR-091 to FR-112 absent in AC-CAT (22 of 112); FR-103, FR-105, FR-106, FR-107, FR-108, FR-109, FR-112 carry neither link | A4-requirements-engineer with A14 | AC rows for FR-091 to FR-112 in AC-CAT, or a recorded deferral per FR identifier with owner and reason |
| BT-04 | OUT-01, OUT-04, and OUT-05 carry zero KPI definition row | Table 9; 6 GOAL to OUT edges land on the three outcomes | A17-commercial-billing-analyst (KPI-BA owner) with A3-product-business-analyst (outcome links) | KPI rows naming each outcome, or an outcome amendment with a recorded rationale |
| BT-05 | Five candidate NFR identifiers carry zero QA-PERF mention | NFR-111, NFR-114, NFR-115, NFR-116, NFR-117 absent in QA-PERF | A15-performance-sre-engineer | PERF rows for each identifier in QA-PERF, or a recorded deferral to resilience, tenancy, or data test documents with pointers |
| BT-06 | Five state machines carry zero HIL leg in QA-LEVELS Table 2; three machines carry an explicit ID in HIL rows | Table 6: SM-ASSIGN, SM-PARCEL, SM-RENTAL, SM-KEY, SM-ITASSET read None named; explicit ID coverage reads 3 of 10 | A10-iot-hardware-architect with A14 | HIL leg or software-level deferral record per machine in HW-TESTPLAN or QA-LEVELS, with the physical leg owner named |
| BT-07 | Fifteen handoffs carry no evidence_status key | Table 10 handoff row: 15 of 15 missing the key | A0-documentation-architect | Front matter amendment per handoff, or a recorded schema ruling that handoffs carry evidence status in body tables only |
| BT-08 | Phase 03 handoff lists a directory as one deliverable row | Table 2 reconciliation; 11 member files each carry front matter | A6-domain-module-architect with A0 | Handoff amendment listing the 11 files, or a counting ruling for directory rows |
| BT-09 | Event envelope JSON schema deliverable carries no front matter and no parse record in the inventory row | 1 JSON file in Table 2 | A11-messaging-integration-architect | Schema validation record with tool name, date, and result beside the file path in the owning catalog |
| BT-10 | Threat model path repeats in two handoff tables | 180 rows to 179 unique paths | A0-documentation-architect | Counting note in each handoff index; zero file repair |
| BT-11 | KPI-11 traces to OUT-02 at label strength with zero dedicated support outcome | Table 9 notes; KPI-BA Section 9 records the gap | A3-product-business-analyst with sponsor confirmation | Outcome amendment adding a support outcome, or a sponsor record confirming the OUT-02 link |
| BT-12 | CTRL traces carry Gap evidence on each row | 40 of 40 CTRL rows carry Gap in CTRL-MATRIX; SEC traces name the rows at file level in Table 8 | A12-security-architect with A13-privacy-compliance-specialist | Evidence record per CTRL row at build time; zero document repair at audit time |

BT-12 records an evidence break and records zero document break. Each CTRL row links target controls. Zero row carries build evidence.

## 9. Checker note and reproducibility

A1 ran each count from the tracked tree at the baseline commit in the front matter with Python parsers and `git ls-files`. A reader reproduces each count from the population and trace rules in Section 1 and the catalog files named in Section 4. A1 ran the gate checker after adding this report and the sibling evidence gap report:

`python3 docs/tools/check_docs.py` prints `OVERALL: PASS (G-PROSE manual)`. Gate lines read: G-LINK PASS (3479 links checked); G-PHRASE PASS (canonical=68, indexes=68/68, roles=18, roles>=3=18); G-ID-COVER PASS (128 IDs, missing=[]); G-STANDARDS PASS (13 register rows); G-TRACE PASS (90 rows, fails=[]); G-MOCKUP PASS (pngs=24, vector_pdf=yes); G-PDF PASS (size=2698702, images=24).

G-PROSE reads SKIP in the checker output. A1 recorded a manual stop-slop pass over this report: active voice with a named actor, zero em dash or en dash character, and zero archive path. The checker validates links, prompt phrase counts, inventory ID coverage, standards register rows, trace samples, mockup artifacts, and PDF presence. The checker proves document gates and proves zero product behaviour claim.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A1-repository-evidence-analyst | Initial Phase 15 audit report AUDIT-TRACE: deliverable inventory, coverage counts, evidence census, claim register, target register, and broken-trace register at HEAD c9e5d003 | Pending A19-independent-technical-auditor and A0-documentation-architect review |
