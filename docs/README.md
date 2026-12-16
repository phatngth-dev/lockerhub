# Documentation Framework Entry Point

Status: Proposed. Owner: Technical Writer role coordinates the set; the sponsor approves.

Readers start with the framework files, then follow the role group order, then open the linked folders. Teams label every factual claim with one evidence status. See the vocabulary summary at the end of this file and the full rules in [evidence-and-traceability.md](00-framework/evidence-and-traceability.md).

## Framework files

- [Standards register](00-framework/standards-register.md): publisher URL, retrieval date, source type, claims used, and governing templates per standard.
- [Lifecycle and roles](00-framework/lifecycle-and-roles.md): 12207 process groups mapped to roles and gates.
- [Evidence and traceability](00-framework/evidence-and-traceability.md): status vocabulary, trace chain, snapshot rule, freeze rule, contradiction handling.
- [Document control](00-framework/document-control.md): naming, versioning, review, approval, and change log rules.

## Framework folders

- [01-roles/](01-roles/): role guides and the RACI summary. Entry file: [README.md](01-roles/README.md).
- [02-templates/](02-templates/): fill-in templates for SRS, SAD and related deliverables.
- [03-prompts/](03-prompts/): prompt phrase library, indexed by role, document, and MCP or skill. Entry files: [README.md](03-prompts/README.md), [by-role.md](03-prompts/by-role.md), [by-document.md](03-prompts/by-document.md), [by-mcp-skill.md](03-prompts/by-mcp-skill.md).
- [04-agents-mcp-skills/](04-agents-mcp-skills/): agent orchestration, MCP map, skill map, and verification gates. Entry files: [orchestration.md](04-agents-mcp-skills/orchestration.md), [mcp-map.md](04-agents-mcp-skills/mcp-map.md), [skill-map.md](04-agents-mcp-skills/skill-map.md), [verification-gates.md](04-agents-mcp-skills/verification-gates.md).
- [05-projects/locksys/](05-projects/locksys/): the LockSys example project built with this framework. Entry file: [README.md](05-projects/locksys/README.md). Navigation guides across ideal, old source, and target platform: [12-navigation-guides/README.md](05-projects/locksys/12-navigation-guides/README.md). Delivery domain: [13-delivery/README.md](05-projects/locksys/13-delivery/README.md). Legacy assessment and old-source audit context: [14-legacy-assessment/README.md](05-projects/locksys/14-legacy-assessment/README.md) and its [Phase 99 Typst book](../typst/phase99/Phase99-Legacy-Assessment-and-Audit-Guide.pdf).
- [mockup/](../design/mockups/): OpenPencil screen exports land here after the mockup phase (see the entry file for current status). Entry file: [README.md](../design/README.md).
- [pdf/](pdf/): the team PDF pack and the build script. Entry file: [README.md](pdf/README.md).

## Reading order per role group

### Sponsor and Product Owner

1. [Lifecycle and roles](00-framework/lifecycle-and-roles.md): gates and approval duties.
2. [Document control](00-framework/document-control.md): approval records and change log rules.
3. [Standards register](00-framework/standards-register.md): governing standard per document type.
4. [sponsor-product-owner.md](01-roles/sponsor-product-owner.md) and [product-manager.md](01-roles/product-manager.md): charter, PRD, roadmap, and release scope duties.
5. [05-projects/locksys/](05-projects/locksys/): LockSys governance, requirements, and release documents.

### Business Analyst

1. [Evidence and traceability](00-framework/evidence-and-traceability.md): status vocabulary and the trace chain `Legacy code path (lineage and date in words) -> module file -> requirement ID -> story ID -> test hook`.
2. [Standards register](00-framework/standards-register.md): 29148 governs requirements; 25010 supplies quality characteristics.
3. [business-analyst.md](01-roles/business-analyst.md) and [product-manager.md](01-roles/product-manager.md): SRS, use cases, and priorities.
4. [srs.md](02-templates/srs.md), [prd.md](02-templates/prd.md), and [traceability-matrix.md](02-templates/traceability-matrix.md): templates teams fill first.
5. [by-role.md](03-prompts/by-role.md): draft, review, and revise phrases for the role.

### System Architect

1. [Standards register](00-framework/standards-register.md): 42010 governs architecture description; 1016-2009 governs formal SDD structure where teams need one.
2. [Lifecycle and roles](00-framework/lifecycle-and-roles.md): architecture baseline gate and the verification and validation split.
3. [system-architect.md](01-roles/system-architect.md): SAD, ADR, and data model duties.
4. [sad.md](02-templates/sad.md), [adr.md](02-templates/adr.md), and [data-model.md](02-templates/data-model.md): structure templates.
5. [05-projects/locksys/](05-projects/locksys/): LockSys architecture and module documents.

### Engineer (frontend, backend, mobile, embedded / IoT, data)

1. [Evidence and traceability](00-framework/evidence-and-traceability.md): snapshot rule, freeze rule, and claim statuses for code facts.
2. [frontend-engineer.md](01-roles/frontend-engineer.md), [backend-engineer.md](01-roles/backend-engineer.md), [mobile-engineer.md](01-roles/mobile-engineer.md), [embedded-iot-engineer.md](01-roles/embedded-iot-engineer.md), and [data-engineer.md](01-roles/data-engineer.md): pick the guide for the stack in hand.
3. [api-contract.md](02-templates/api-contract.md) and [data-model.md](02-templates/data-model.md): contract and model shapes.
4. [by-role.md](03-prompts/by-role.md) and [mcp-map.md](04-agents-mcp-skills/mcp-map.md): phrases and MCP triggers for drafting implementation guides.
5. [05-projects/locksys/](05-projects/locksys/): module implementation guides and legacy code labels in words.

### QA Engineer

1. [Standards register](00-framework/standards-register.md): the 29119 series governs test documents; 25010 supplies quality characteristics.
2. [Lifecycle and roles](00-framework/lifecycle-and-roles.md): verification entry and exit gates.
3. [qa-engineer.md](01-roles/qa-engineer.md): test strategy, test plans, and defect duties.
4. [test-strategy.md](02-templates/test-strategy.md), [test-plan.md](02-templates/test-plan.md), and [problem-report.md](02-templates/problem-report.md): verification templates.
5. [Evidence and traceability](00-framework/evidence-and-traceability.md): the test hook segment closes each trace chain.

### Operations (DevOps / SRE, Support / Operations, Delivery Manager)

1. [Lifecycle and roles](00-framework/lifecycle-and-roles.md): transition, operation, and maintenance duties.
2. [devops-sre.md](01-roles/devops-sre.md), [support-operations.md](01-roles/support-operations.md), and [delivery-manager.md](01-roles/delivery-manager.md): runbook, support, and plan duties.
3. [devops-runbook.md](02-templates/devops-runbook.md), [release-notes.md](02-templates/release-notes.md), and [handover.md](02-templates/handover.md): operating templates.
4. [Document control](00-framework/document-control.md): release and handover approval records.
5. [05-projects/locksys/](05-projects/locksys/): LockSys release, operations, and maintenance documents.

### UX Researcher and UI Designer

1. [Standards register](00-framework/standards-register.md): 9241-210 governs human-centred design; WCAG 2.2 governs interface accessibility.
2. [ux-researcher.md](01-roles/ux-researcher.md) and [ui-designer.md](01-roles/ui-designer.md): research findings, visual system, screens, and tokens.
3. [ux-research-plan.md](02-templates/ux-research-plan.md): research plan template.
4. [screens-reference.md](../design/docs/screen-inventory.md) and [design-tokens.md](../design/mockups/design-tokens.json): LockSys frame inventory M1 to M12 and token tables for the mockup phase.

### Security Engineer

1. [Standards register](00-framework/standards-register.md): ISO/IEC 27001 governs the security plan structure and control ownership.
2. [security-engineer.md](01-roles/security-engineer.md): threat model and control duties.
3. [security-plan.md](02-templates/security-plan.md): security plan template.
4. [05-projects/locksys/](05-projects/locksys/): credential, identity, and evidence module documents carry the security-relevant requirements.

### Compliance and Privacy

1. [Standards register](00-framework/standards-register.md): WCAG 2.2 for accessibility duties; 27001 for information security governance.
2. [compliance-privacy.md](01-roles/compliance-privacy.md): personal data, retention, and accessibility duties.
3. [Evidence and traceability](00-framework/evidence-and-traceability.md): evidence handling rules for personal data claims.
4. [known-gaps.md](05-projects/locksys/10-maintenance/known-gaps.md): open compliance gaps and the artifacts that close them.

### Technical Writer

1. [Document control](00-framework/document-control.md): naming, versioning, review, approval, and change log rules for the whole set.
2. [Standards register](00-framework/standards-register.md): 15289 governs document management; 26514 governs user and admin guides.
3. [technical-writer.md](01-roles/technical-writer.md): documentation quality duties.
4. [user-guide.md](02-templates/user-guide.md) and [admin-guide.md](02-templates/admin-guide.md): guide templates.
5. [README.md](03-prompts/README.md) and [verification-gates.md](04-agents-mcp-skills/verification-gates.md): phrase anatomy and the checks a document passes before teams count the document as done.

## Evidence vocabulary summary

Teams assign one status per factual claim. Full definitions live in [evidence-and-traceability.md](00-framework/evidence-and-traceability.md).

| Status | Short meaning |
|---|---|
| Implemented | Teams locate the claim in code or infrastructure artifacts; legacy source supports this status |
| Verified | Identifiable evidence supports the claim, such as a source symbol, configuration, or reproducible observation |
| Tested | A verification result exists and teams cite command, test, report, and result |
| Approved | An authorized stakeholder accepts the claim with a record |
| Proposed | Teams design or recommend the claim; Frozen source specs support this status |
| Assumption | Teams use the claim provisionally pending confirmation |
| Unknown | Evidence does not establish the claim |
| Contradictory | Sources disagree and teams keep both positions until evidence resolves the conflict |

## Trace chain in one line

Teams trace each requirement as `Legacy code path (lineage and date in words) -> module file -> requirement ID -> story ID -> test hook`. Teams record the newest legacy code snapshot for current behaviour claims and quote the frozen baseline from `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`.
