# Skill map: installed skills and firing conditions

This map states when each installed skill fires, what the skill reads, what the skill produces, and which verification gate consumes the output. The main session invokes a skill only when its trigger fires. Gate names match `verification-gates.md` in this folder.

| Skill | Fires when | Reads | Produces | Gate it feeds |
|---|---|---|---|---|
| `brainstorming` | The owner asks for a new design, feature direction, or documentation approach before any plan exists | Owner request, existing docs, source inventories | Approved design decisions and a spec document | G-TRACE |
| `writing-plans` | An approved spec needs a phase and task plan before implementation starts | Approved spec, gate names, phase dependencies | Phase plan with per-task verification steps | G-LINK |
| `subagent-driven-development` | The plan splits work into independent batches for subagents | Phase plan, batch boundaries, disjoint directory rules | Integrated batch outputs reviewed by the main session | G-LINK |
| `domain-modeling` | The build needs glossary terms, module boundaries, or domain vocabulary decisions | Source specs, module catalog, existing glossary | Glossary entries, module boundary decisions, decision log rows | G-ID-COVER |
| `codebase-design` | The build needs architecture structure, module seams, or deep module interfaces | Module catalog, evidence inventory, approved decisions | SAD structure, module seam decisions, ADR drafts | G-TRACE |
| `research` | A topic needs multi-source investigation with citations beyond one lookup | Official publisher pages, source documents, retrieved excerpts | Markdown findings file with cited claims and retrieval dates | G-STANDARDS |
| `firecrawl-*` | A claim needs a standards publisher page, a market fact, or an upstream issue check | Official URLs found through Firecrawl search and scrape | Cited register rows and market or issue evidence with URLs and dates | G-STANDARDS |
| `context7-mcp` and `find-docs` | A draft states a library, framework, SDK, API, or CLI fact | Official library documentation resolved through Context7 | Dated library claims tied to resolved library IDs and queries | G-STANDARDS |
| `stop-slop` | A document draft finishes and enters its final prose pass | Draft markdown in `docs/` | Tightened prose in active voice with filler removed and em dash crutches removed, plus the recorded pass | G-PROSE |
| `verification-before-completion` | Any agent prepares to claim a task, phase, or document complete | Gate definitions, command outputs, file inventories | Fresh gate evidence checked before the completion claim | All gates in `verification-gates.md` |
| `grilling` | The owner asks the agent to stress-test a plan, decision, or idea, or a decision carries high ownership risk | Plan or decision text, evidence inventory, contradiction log | Challenged assumptions, tested decisions, and resolved or logged contradictions | G-TRACE |
| `caveman` | The owner requests caveman mode, terse output, or a compressed summary or commit message | Draft text or change summary the owner names | Compressed text that keeps every technical fact and drops filler | G-PROSE |

## Sequencing rules

- Run `brainstorming` before `writing-plans`. Run `writing-plans` before batch drafting starts.
- Run `subagent-driven-development` for parallel batches inside `orchestration.md` boundaries. Disjoint directories only, one writer per file.
- Run `domain-modeling` and `codebase-design` before module drafting locks boundaries.
- Run `research`, `firecrawl-*`, and `context7-mcp` or `find-docs` during drafting, whenever a trigger fact appears. Record the citation at draft time and never reconstruct it later from memory.
- Run `stop-slop` as the final prose pass on every document. Run it after content fixes and before the completion claim.
- Run `verification-before-completion` last. It reruns or reads fresh gate evidence and blocks the claim until the owning gates pass.
- Run `grilling` on demand when the owner names a plan or decision to stress-test. Log surviving decisions and open contradictions for the owning phase.
- Run `caveman` only on an explicit owner request for terse mode. Restore normal prose in committed canonical documents and pass the restored text through `stop-slop`.

## Appendix: specv2 identifier mapping (AG-06)

Writers map each identifier in Section 3 of the specv2 document in the frozen source archive to a role guide in `docs/01-roles/` and to a firing skill from the main table in this file. Writers mark a row retired, no equivalent when no role guide carries the responsibility as a primary duty. Writers list a split equivalent when two guides share the responsibility. Readers find the full archive path in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

| specv2 ID | specv2 agent (Section 3) | Role guide in docs/01-roles/ | Firing skill | Mapping note |
|---|---|---|---|---|
| A0 | Documentation Architect | [`docs/01-roles/delivery-manager.md`](../01-roles/delivery-manager.md) and [`docs/01-roles/technical-writer.md`](../01-roles/technical-writer.md) | `writing-plans`, `subagent-driven-development` | Split equivalent: the Delivery Manager owns plan and coordination, and the Technical Writer owns documentation quality and consistency. The main session still orchestrates delegation. |
| A1 | Repository Evidence Analyst | retired, no equivalent | `research` | No role guide owns full repository inventory and dependency analysis as a primary duty. The skill survives as the investigation method. |
| A2 | Standards & Regulatory Researcher | [`docs/01-roles/compliance-privacy.md`](../01-roles/compliance-privacy.md) | `research` | The Compliance / Privacy guide owns personal data, retention, and accessibility duties and reads the standards register. |
| A3 | Product & Business Analyst | [`docs/01-roles/product-manager.md`](../01-roles/product-manager.md) and [`docs/01-roles/business-analyst.md`](../01-roles/business-analyst.md) | `brainstorming` | Split equivalent: the Product Manager owns roadmap, priorities, and release scope, and the Business Analyst owns problem definition and requirements quality. |
| A4 | Requirements Engineer | [`docs/01-roles/business-analyst.md`](../01-roles/business-analyst.md) | `domain-modeling` | The Business Analyst owns the SRS, acceptance criteria, and the traceability matrix. The skill fires when boundary and vocabulary decisions lock. |
| A5 | Enterprise & System Architect | [`docs/01-roles/system-architect.md`](../01-roles/system-architect.md) | `codebase-design` | The System Architect owns system structure, decisions, and trade-offs. |
| A6 | Domain & Module Architect | [`docs/01-roles/system-architect.md`](../01-roles/system-architect.md) and [`docs/01-roles/business-analyst.md`](../01-roles/business-analyst.md) | `domain-modeling` | Split equivalent: the System Architect owns module boundaries, and the Business Analyst owns glossary terms. |
| A7 | .NET Backend Architect | [`docs/01-roles/backend-engineer.md`](../01-roles/backend-engineer.md) | `context7-mcp` / `find-docs` | The Backend Engineer owns services, APIs, data access, and integrations. Writers confirm .NET library facts through the documentation row in the main table. |
| A8 | Frontend & Accessibility Architect | [`docs/01-roles/frontend-engineer.md`](../01-roles/frontend-engineer.md) and [`docs/01-roles/ui-designer.md`](../01-roles/ui-designer.md) | `context7-mcp` / `find-docs` | Split equivalent: the Frontend Engineer owns web and kiosk clients, and the UI Designer owns the visual system, screens, and tokens. |
| A9 | Data & Multi-Tenancy Architect | [`docs/01-roles/data-engineer.md`](../01-roles/data-engineer.md) and [`docs/01-roles/backend-engineer.md`](../01-roles/backend-engineer.md) | `codebase-design` | Split equivalent: the Data Engineer owns the data model and retention rules, and the Backend Engineer owns service data access. |
| A10 | IoT & Hardware Architect | [`docs/01-roles/embedded-iot-engineer.md`](../01-roles/embedded-iot-engineer.md) | `context7-mcp` / `find-docs` | The Embedded / IoT Engineer owns lock controllers, telemetry, and protocols. Writers confirm device library facts through the documentation row in the main table. |
| A11 | Messaging & Integration Architect | [`docs/01-roles/backend-engineer.md`](../01-roles/backend-engineer.md) | `context7-mcp` / `find-docs` | The Backend Engineer owns integration behaviour with payment providers, notification channels, and locker controller gateways. |
| A12 | Security Architect | [`docs/01-roles/security-engineer.md`](../01-roles/security-engineer.md) | `research` | The Security Engineer owns threats, controls, and audit. |
| A13 | Privacy & Compliance Specialist | [`docs/01-roles/compliance-privacy.md`](../01-roles/compliance-privacy.md) | `firecrawl-*` | The Compliance / Privacy guide owns personal data, retention, and accessibility duties. The skill fires for official publisher pages. |
| A14 | QA & Verification Engineer | [`docs/01-roles/qa-engineer.md`](../01-roles/qa-engineer.md) | `verification-before-completion` | The QA Engineer owns verification strategy, test evidence, and defect reporting. |
| A15 | Performance & SRE Engineer | [`docs/01-roles/devops-sre.md`](../01-roles/devops-sre.md) | `verification-before-completion` | The DevOps / SRE guide owns service level objectives, alerts, dashboards, and recovery. The skill fires before a completion claim on measured evidence. |
| A16 | Cloud & DevSecOps Architect | [`docs/01-roles/devops-sre.md`](../01-roles/devops-sre.md) | `context7-mcp` / `find-docs` | The DevOps / SRE guide owns pipelines, environments, and deployment for the services in scope. |
| A17 | SaaS Commercial & Billing Analyst | [`docs/01-roles/product-manager.md`](../01-roles/product-manager.md) | `firecrawl-*` | Partial equivalent: the Product Manager owns release scope and order for billing capabilities, and no guide owns pricing and metering rules as a primary duty. The skill fires for market and pricing evidence. |
| A18 | Technical Documentation Engineer | [`docs/01-roles/technical-writer.md`](../01-roles/technical-writer.md) | `stop-slop` | The Technical Writer owns documentation quality, consistency, and the user and admin guides. |
| A19 | Independent Technical Auditor | retired, no equivalent | `verification-before-completion`, `grilling` | No role guide reserves an independent auditor separate from the authors. The QA Engineer owns test evidence, and the Technical Writer owns consistency, and neither guide states an independence rule. The skills survive as check methods. |
