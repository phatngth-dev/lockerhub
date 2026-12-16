# 13 Delivery

Status: Proposed domain index. Evidence status: Verified for paths and counts observed on 2026-12-15; product claims remain Proposed or Unknown. Owner role: Delivery Manager with the Product Manager and Support / Operations. Date: 2026-12-15.

## 1. Purpose

This folder routes LockSys delivery and commercial readiness: epics, roadmap, release planning and notes, risk register, commercial pricing and entitlements, usage metering and billing lifecycle, payment provider boundary, support model, incident intake and escalation, customer and vendor support boundaries, ten role-based user guides, training and change management, versioning and compatibility, and the audit records that state what the delivered documentation set proves.

## 2. Authoritative delivery and commercial documents

| Area | Document or folder | What it defines |
|---|---|---|
| Epics | [epics.md](../02-planning/epics.md) | 15 epics and 91 stories with in-scope FR links. |
| Roadmap | [roadmap.md](../02-planning/roadmap.md) | Four delivery phases, 26 waves, and story sequencing. |
| Planning release plan | [release-plan.md](../02-planning/release-plan.md) | Planned release scope and sequencing. |
| Planning risk register | [risk-register.md](../02-planning/risk-register.md) | Project delivery risks and mitigations. |
| Project development plan | [development-plan.md](../00-governance/development-plan.md) | Solo-developer operating model, story lifecycle, and agent boundaries. |
| Project release records | [docs/05-projects/locksys/07-release/](../07-release/) | Project release plan and release notes. |
| Release management | [release-management.md](../../../20-release-maintenance/release-management.md) | Release process, approvals, and deployment coordination. |
| Versioning and deprecation | [versioning-compatibility-and-deprecation.md](../../../20-release-maintenance/versioning-compatibility-and-deprecation.md) | Version policy, compatibility commitments, and deprecation handling. |
| Training and change management | [training-and-change-management.md](../../../20-release-maintenance/training-and-change-management.md) | Training, adoption, and organizational change plan. |
| Pricing and entitlements | [pricing-and-entitlements.md](../../../16-commercial/pricing-and-entitlements.md) | Plans, entitlements, limits, and pricing model. |
| Metering and billing | [usage-metering-and-billing-lifecycle.md](../../../16-commercial/usage-metering-and-billing-lifecycle.md) | Usage metering, billing lifecycle, invoicing, and reconciliation. |
| Payment provider boundary | [payment-provider-boundary.md](../../../16-commercial/payment-provider-boundary.md) | Payment gateway boundary, tokenization, and provider responsibilities. |
| Support model | [support-model-and-service-catalog.md](../../../18-support/support-model-and-service-catalog.md) | Support tiers, service catalog, and responsibilities. |
| Incident intake | [incident-intake-and-escalation.md](../../../18-support/incident-intake-and-escalation.md) | Intake channels, severity, escalation, and handoff. |
| Support boundaries | [customer-and-vendor-support-boundaries.md](../../../18-support/customer-and-vendor-support-boundaries.md) | Customer, vendor, and LockSys support boundaries. |
| Role user guides | [docs/19-user-guides/](../../../19-user-guides/) | Platform admin, tenant admin, site manager, operator and courier, maintenance technician, end user, support agent, security auditor, API and CLI developer, and hardware integrator guides. |
| Historical project guides | [docs/05-projects/locksys/09-user/](../09-user/) | Earlier tenant-admin and user guides retained as historical project records; current role guides live in `docs/19-user-guides/`. |
| Documentation delivery index | [documentation-delivery-index.md](../../../_audit/documentation-delivery-index.md) | Delivered artifact families, rebuild commands, and recorded hashes. |
| Final acceptance report | [final-acceptance-report.md](../../../_audit/final-acceptance-report.md) | Phase 15 acceptance decision, actual agent activation, and documentation-only limit. |
| Audit reports | [docs/_audit/](../../../_audit/) | Documentation review, traceability report, contradiction report, standards applicability, missing evidence, security and physical access review, delivery index, final acceptance, and old-source audit. |
| Phase 15 handoff | [PHASE-15-handoff.md](../../../../_handoffs/PHASE-15-handoff.md) | Outcome, evidence, gate results, open items, and next-phase instructions for final acceptance. |
| Release and training templates | [release-notes.md](../../../02-templates/release-notes.md), [user-guide.md](../../../02-templates/user-guide.md), [admin-guide.md](../../../02-templates/admin-guide.md), and [handover.md](../../../02-templates/handover.md) | Templates for release notes, guides, and handover. |

## 3. Delivery status and sequencing facts

| Item | Current state |
|---|---|
| Stories | 91 stories across 15 epics and 26 roadmap waves |
| Delivery phases | Foundation; MVP verticals; Enterprise; Monetization |
| Story status | No story is done. Story 1.1 states ready-for-dev in its story file while epic and sprint records list backlog at C-11. |
| Requirement status | All 90 FRs remain Proposed |
| Product code and tests | Zero tracked product implementation and zero test execution results |
| Approvals | Zero sponsor approvals recorded |
| Phase 15 acceptance | Documentation set accepted with explicit limits: no product code, no test result, no hardware validation, and no compliance certification |
| User guides | 10 current role-based guides under `docs/19-user-guides/`; two earlier project guides under `docs/05-projects/locksys/09-user/` remain historical records |
| Delivery gate baseline | At guide writing, G-LINK fails on 8 pre-existing links in `docs/_discovery/` that point to the absent untracked prompt pack folder. Other gates pass. Report old failures separately. |

## 4. Delivery rules and open decisions

1. The roadmap commits to sequencing only. It sets no approved delivery date and approves no scope. Keep planned dates and effort estimates marked Proposed or Assumption.
2. Resolve C-11 before starting story 1.1: align story file, epic, and sprint records through a decision-log entry.
3. Settle open blockers before the affected stories start: C-13 and G-02 runtime baseline, C-06 and G-05 deployment mode, C-07 and G-06 mobile scope, C-22 and C-40 payment gateway and webhook ownership, and C-67 and C-68 rental subscription subject.
4. Confirm the commercial boundary for payment providers. Stripe appears in older project wording while the module PRD names Stripe and Adyen. Record the launch gateway decision and provider contract before billing or checkout implementation.
5. Support and user guide content describes expected tasks and boundaries. Do not claim a procedure works in production without a recorded test or operational result.
6. Phase 14 handoff records the current role guide set under `docs/19-user-guides/`. When a task cites project guides under `09-user/`, label them as historical project records rather than current role guidance.
7. For a release claim, satisfy [quality-gates-and-release-criteria.md](../../../14-quality/quality-gates-and-release-criteria.md), record actual command or test evidence, and update delivery records only after the artifact exists.

## 5. Related routes

- Product scope and epics context: [docs/01-product/](../../../01-product/) and [project PRD](../01-requirements/prd.md).
- Requirements and traceability: [01-requirements/](../01-requirements/) and [SRS](../01-requirements/srs.md).
- Test plans and release quality gates: [test strategy](../06-verification/test-strategy.md) and [docs/14-quality/](../../../14-quality/).
- Infrastructure, runbooks, and service operations: [docs/15-platform-operations/](../../../15-platform-operations/).
- Security and privacy controls: [docs/12-security/](../../../12-security/) and [docs/13-privacy-compliance/](../../../13-privacy-compliance/).
- Build sequence and evidence loop: [05-build-and-implementation-playbook.md](../12-navigation-guides/05-build-and-implementation-playbook.md).
- Legacy assessment and old-source audit: [14-legacy-assessment/README.md](../14-legacy-assessment/README.md).
- LockSys project entry: [docs/05-projects/locksys/README.md](../README.md).
- Legacy audit and guide book: [Phase99-Legacy-Assessment-and-Audit-Guide.pdf](../../../../typst/phase99/Phase99-Legacy-Assessment-and-Audit-Guide.pdf).
