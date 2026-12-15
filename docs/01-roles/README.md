# Roles

This folder gives every common software role one guide: what the role owns, what it reads first, what it produces, which standards govern its work, who it hands off to, and how it proves the work meets the gate. Start with your guide, follow its reading list into `docs/00-framework/` and `docs/02-templates/`, then produce work that passes the gates in `docs/04-agents-mcp-skills/verification-gates.md`.

Template files named in the RACI table live in `docs/02-templates/`. Framework files live in `docs/00-framework/`.

## Role index

| Role | Owns | Guide |
|---|---|---|
| Sponsor / Product Owner | Value, budget, final acceptance | [sponsor-product-owner.md](sponsor-product-owner.md) |
| Product Manager | Roadmap, priorities, release scope | [product-manager.md](product-manager.md) |
| Business Analyst | Problem definition, requirements quality | [business-analyst.md](business-analyst.md) |
| System Architect | System structure, decisions, trade-offs | [system-architect.md](system-architect.md) |
| UX Researcher | Evidence about users, usability findings | [ux-researcher.md](ux-researcher.md) |
| UI Designer | Visual system, screens, tokens | [ui-designer.md](ui-designer.md) |
| Frontend Engineer | Web and kiosk clients | [frontend-engineer.md](frontend-engineer.md) |
| Backend Engineer | Services, APIs, data, integrations | [backend-engineer.md](backend-engineer.md) |
| Mobile Engineer | Android and iOS clients, offline behaviour | [mobile-engineer.md](mobile-engineer.md) |
| Embedded / IoT Engineer | Lock controllers, telemetry, protocols | [embedded-iot-engineer.md](embedded-iot-engineer.md) |
| Data Engineer | Data pipelines, reporting, retention | [data-engineer.md](data-engineer.md) |
| QA Engineer | Verification strategy and evidence | [qa-engineer.md](qa-engineer.md) |
| DevOps / SRE | Build, deployment, monitoring, recovery | [devops-sre.md](devops-sre.md) |
| Security Engineer | Threats, controls, audit | [security-engineer.md](security-engineer.md) |
| Technical Writer | Documentation quality and consistency | [technical-writer.md](technical-writer.md) |
| Delivery Manager | Plan, dependencies, risk, reporting | [delivery-manager.md](delivery-manager.md) |
| Support / Operations | Incidents, onboarding, customer success | [support-operations.md](support-operations.md) |
| Compliance / Privacy | Personal data, retention, accessibility duties | [compliance-privacy.md](compliance-privacy.md) |

## RACI summary

Rows are the 18 roles. Columns are the 20 templates in `docs/02-templates/`, in the order srs, sad, prd, adr, test-plan, test-strategy, security-plan, devops-runbook, user-guide, admin-guide, risk-register, traceability-matrix, api-contract, data-model, ux-research-plan, release-notes, handover, meeting-record, problem-report, change-request.

Legend: **R** does the work, **A** is accountable for the document (exactly one A in each column), **C** gives input before or during the work, **I** receives the result after the work.

A role with no A in this table still owns artifacts outside the 20 templates, such as OpenPencil mockups for the UI Designer, client code for Frontend and Mobile engineers, controller firmware notes for the Embedded / IoT Engineer, and privacy assessments for Compliance / Privacy. Their guides name those outputs.

The table is wide. Read one column at a time to see who produces, approves, advises on, and receives a single template.

| Role | srs | sad | prd | adr | test-plan | test-strategy | security-plan | devops-runbook | user-guide | admin-guide | risk-register | traceability-matrix | api-contract | data-model | ux-research-plan | release-notes | handover | meeting-record | problem-report | change-request |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Sponsor / Product Owner | C | I | C | I | I | I | I | I | I | I | C | I | I | I | I | C | I | R | I | A |
| Product Manager | R | C | A | C | C | R | C | I | C | C | R | R | I | I | R | C | C | R | C | R |
| Business Analyst | A | C | R | I | C | C | C | I | C | I | I | A | I | C | C | I | I | C | C | C |
| System Architect | R | A | C | A | C | R | R | R | I | R | R | C | R | R | I | I | C | C | I | C |
| UX Researcher | C | I | R | I | I | C | I | I | R | I | I | I | I | I | A | I | I | I | I | I |
| UI Designer | I | I | I | I | I | I | I | I | R | I | I | I | I | I | R | I | I | I | I | I |
| Frontend Engineer | I | R | I | C | R | I | I | I | I | I | I | I | C | I | C | I | I | I | C | I |
| Backend Engineer | I | R | I | R | R | I | R | R | I | R | I | I | A | R | I | I | I | I | R | I |
| Mobile Engineer | I | I | I | C | R | I | I | I | I | I | I | I | C | I | C | I | I | I | C | I |
| Embedded / IoT Engineer | I | R | I | R | R | I | R | R | I | I | I | I | C | I | I | I | I | I | R | I |
| Data Engineer | I | R | I | C | I | I | I | I | I | I | I | I | R | A | I | I | I | I | I | I |
| QA Engineer | C | C | C | C | A | A | C | C | C | C | C | R | C | C | C | C | I | C | A | C |
| DevOps / SRE | I | C | I | R | C | C | R | A | I | C | C | I | I | C | I | R | R | I | C | C |
| Security Engineer | C | C | I | C | C | C | A | C | I | C | C | I | C | C | I | C | C | I | C | C |
| Technical Writer | C | I | I | I | I | I | I | C | A | A | I | C | C | I | I | R | C | I | C | I |
| Delivery Manager | I | I | C | I | I | I | C | C | I | I | A | C | I | I | I | A | R | A | I | R |
| Support / Operations | I | I | C | I | I | I | I | C | R | R | C | I | I | I | I | C | A | C | R | I |
| Compliance / Privacy | C | C | I | I | I | C | C | I | C | C | C | C | I | C | C | I | I | I | I | C |

## How to use a guide

1. Open your guide from the role index.
2. Read the framework files and templates in its Reads first section.
3. Produce the outputs in its Produces section using the linked templates.
4. Apply the standards it names and cite the register in `docs/00-framework/standards-register.md` instead of stating standard claims from memory.
5. Hand off to the roles in Hands off to, with the artifact and decision each needs.
6. Check Done when against `docs/04-agents-mcp-skills/verification-gates.md` and fix every gate failure before you call the work done.
