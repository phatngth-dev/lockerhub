---
id: DISC-TOOLS
title: Tooling and Agent Readiness
status: draft
owner: A2-standards-regulatory-researcher
reviewers:
  - A0-documentation-architect
  - A18-technical-documentation-engineer
source_baseline:
  repository_commit: "1204dff61e24c121c58a6cc7d8806a7cbd0a57be"
  constitution: "unknown"
  decision_log: "unknown"
evidence_status: verified
standards: []
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Tooling and Agent Readiness (DISC-TOOLS)

Scope of the `verified` status: this activity verified the tool-status rows in Sections 2 to 5 and the register reconciliation in Section 6 with its own commands on 2026-12-15. Candidate-not-yet-registered standards carry `Unknown` applicability (Section 6). Phase 00 owns this readiness snapshot only. Phase 01 work stays out of scope for this document.

## 1. Method

This activity followed the OpenCode prompt pack policy in [`MCP_AND_RESEARCH_TOOL_POLICY.md`](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/prompts/MCP_AND_RESEARCH_TOOL_POLICY.md) and Phase 00 activity 6 in [`PHASE-00-REPOSITORY-DISCOVERY.md`](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/prompts/PHASE-00-REPOSITORY-DISCOVERY.md). The activity read the A2 definition at [`a02-standards-regulatory-researcher.md`](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/.opencode/agents/a02-standards-regulatory-researcher.md), Section 7 of [`PROJECT_CONTEXT.md`](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/context/PROJECT_CONTEXT.md), the existing [`standards-register.md`](../00-framework/standards-register.md), [`mcp-map.md`](../04-agents-mcp-skills/mcp-map.md), and [`skill-map.md`](../04-agents-mcp-skills/skill-map.md).

The controller cited the pack path as `docs/ai/locksys/...`. This activity resolved the actual pack path and records the correction here: `docs/ai/locksys/` does not exist at the repository root. The pack sits untracked at [`LockSys-OpenCode-Prompt-Pack-v1.0.0/`](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/) with 45 files, and `git status` reports the pack directory as untracked (`?? LockSys-OpenCode-Prompt-Pack-v1.0.0/`). The pack README instructs the operator to extract the archive into the repository root, which would place prompts under `docs/ai/locksys/` and agent definitions under `.opencode/`. This activity records that extraction as a Phase 00 recommendation and decision request (Section 7). This activity performed no extraction. Phase 00 in this session stays docs-only and changes no machine configuration.

On 2026-12-15 this activity ran read-only probes and recorded each result in the appendix command log. The activity installed nothing into the repository, changed no authentication state, edited no configuration, and committed nothing. The activity recorded no secret values anywhere in this document. The activity extracted only plugin names and configuration key names from the global OpenCode configuration file.

## 2. OpenCode and MCP readiness

The activity distinguishes three evidence surfaces and never collapses them:

- The **plugin list** in `~/.config/opencode/opencode.json` names installed OpenCode plugins. The file lists exactly two entries under its `plugins` key: `@upstash/context7-opencode` and `@firecrawl/opencode`.
- The **MCP server list** from `opencode mcp list` names connected MCP servers.
- A **CLI status probe** (for example `firecrawl --status`) proves that a standalone CLI works. A CLI probe proves nothing about an MCP server of the same name.

| Tool | Version or status | Probe evidence (2026-12-15) | Limitation |
|---|---|---|---|
| OpenCode | `opencode v2.5.1` | `opencode --version` printed `opencode v2.5.1` | Version-sensitive agent, command, and MCP behaviour requires rechecking after any upgrade |
| Context7 MCP server | Connected | `opencode mcp list` printed `context7 connected`. A `resolve-library-id` MCP probe returned `.NET` with library ID `/websites/learn_microsoft_en-us_dotnet` and `Microsoft Learn` with library ID `/websites/learn_microsoft_en-us` | A quota or sign-in error stops a lookup under the policy in Section 1. The operator must record the library ID and query beside every claim that relies on Context7 |
| Context7 plugin entry | Listed in global config | A key-scoped read of `~/.config/opencode/opencode.json` printed the `plugins` list `@upstash/context7-opencode`, `@firecrawl/opencode` | A plugin entry alone proves no MCP connection. The MCP row above carries the connection evidence |
| Context7 CLI (`ctx7`) | Present via `npx ctx7@latest` | `npx -y ctx7@latest --help` printed usage and commands. `npx -y ctx7@latest library "Microsoft Learn .NET" "dotnet"` returned `.NET` with library ID `/websites/learn_microsoft_en-us_dotnet` | `npx @latest` resolves a floating version at run time. The CLI probe complements the MCP probe and does not replace it |
| Firecrawl MCP server | Not listed | `opencode mcp list` printed only `context7` and `open-pencil`. No `firecrawl` MCP server appeared | The project cannot call a Firecrawl MCP server today. Section 7 records the decision request |
| Firecrawl plugin entry | Listed in global config | The same key-scoped read listed `@firecrawl/opencode` under `plugins` | The plugin entry does not place a Firecrawl MCP server in `opencode mcp list`. This document keeps the plugin claim and the MCP claim separate |
| Firecrawl CLI | `1.30.0`, authenticated | `firecrawl --version` printed `1.30.0`. `firecrawl --status` printed `Authenticated via stored credentials`, `Concurrency: 0/2 jobs`, `Credits: 956 / 1,000 (96% left this cycle)`, `.firecrawl: present - 0 sites`, and `.firecrawl ignored: yes`. Line 3 of `.gitignore` reads `/.firecrawl/` | Credits bound further CLI research in this cycle. An auth or credit error stops the call under the policy and the activity reports the blocker instead of retrying |
| OpenPencil MCP server (`open-pencil`) | Connected in MCP list | `opencode mcp list` printed `open-pencil connected` | MCP connection state does not prove a desktop document session. The next row records the desktop limit |
| OpenPencil desktop app documents | App not running | `openpencil documents list` printed `Could not read MCP discovery file. Is the app running? Start it with: bun run tauri dev` | Interactive document work needs the running desktop app. The headless CLI pipeline in Section 5 carries the working path today |
| OpenPencil CLI | `0.18.0` | `openpencil --version` printed `0.18.0`. `openpencil info docs/mockup/source/seed.fig` printed `1 pages, 1 nodes` and `1 FRAME` | CLI file inspection reads saved `.fig` files. The CLI does not open a desktop document session |

## 3. Specialist-agent readiness

The pack ships 20 agent definition files under [`LockSys-OpenCode-Prompt-Pack-v1.0.0/.opencode/agents/`](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/.opencode/agents/). This activity verified the inventory with a directory listing on 2026-12-15.

| ID | Pack definition file |
|---|---|
| A0 | `a00-documentation-architect.md` |
| A1 | `a01-repository-evidence-analyst.md` |
| A2 | `a02-standards-regulatory-researcher.md` |
| A3 | `a03-product-business-analyst.md` |
| A4 | `a04-requirements-engineer.md` |
| A5 | `a05-enterprise-system-architect.md` |
| A6 | `a06-domain-module-architect.md` |
| A7 | `a07-dotnet-backend-architect.md` |
| A8 | `a08-frontend-accessibility-architect.md` |
| A9 | `a09-data-multitenancy-architect.md` |
| A10 | `a10-iot-hardware-architect.md` |
| A11 | `a11-messaging-integration-architect.md` |
| A12 | `a12-security-architect.md` |
| A13 | `a13-privacy-compliance-specialist.md` |
| A14 | `a14-qa-verification-engineer.md` |
| A15 | `a15-performance-sre-engineer.md` |
| A16 | `a16-cloud-devsecops-architect.md` |
| A17 | `a17-commercial-billing-analyst.md` |
| A18 | `a18-technical-documentation-engineer.md` |
| A19 | `a19-independent-technical-auditor.md` |

Installation state rules out native invocation today. This activity verified both absences on 2026-12-15: the repository root holds no `.opencode/` directory, and `~/.config/opencode/agents` does not exist. OpenCode therefore exposes none of the A0 to A19 pack profiles as configured agents in this repository today.

This harness instead exposes general and explore subagents. Phase 00 therefore runs general subagents under role assignments (A1, A2, A5/A6, A18, coordinated by A0). Native A-profile invocation did not happen here. This document states the arrangement plainly: role assignment through a general subagent carried this activity, and no configured `a02-standards-regulatory-researcher` subagent ran here. Readers must not cite this document as evidence of native A-profile execution.

## 4. Skills readiness

A listing of `~/.config/opencode/skills` on 2026-12-15 returned 33 entries: the 32-entry Firecrawl family plus `stop-slop`. The listing returned these Firecrawl entries: `firecrawl`, `firecrawl-agent`, `firecrawl-alexandria`, `firecrawl-business-contacts`, `firecrawl-company-directories`, `firecrawl-competitive-intel`, `firecrawl-crawl`, `firecrawl-dashboard-reporting`, `firecrawl-deep-research`, `firecrawl-demo-walkthrough`, `firecrawl-developer-index`, `firecrawl-download`, `firecrawl-fantasy-sports`, `firecrawl-interact`, `firecrawl-job-postings`, `firecrawl-knowledge-base`, `firecrawl-knowledge-ingest`, `firecrawl-lead-gen`, `firecrawl-lead-research`, `firecrawl-map`, `firecrawl-market-research`, `firecrawl-monitor`, `firecrawl-parse`, `firecrawl-qa`, `firecrawl-research-index`, `firecrawl-research-papers`, `firecrawl-scrape`, `firecrawl-search`, `firecrawl-seo-audit`, `firecrawl-shop`, `firecrawl-website-design-clone`, and `firecrawl-workflows`, plus `stop-slop`.

The directory count scopes the claim. [`skill-map.md`](../04-agents-mcp-skills/skill-map.md) additionally maps harness skills such as `brainstorming`, `writing-plans`, `research`, `context7-mcp`, `find-docs`, and `verification-before-completion` to firing conditions and gates. This activity verified only the 33-entry global directory listing above and treats the wider map as the documented intent in [`mcp-map.md`](../04-agents-mcp-skills/mcp-map.md) and [`skill-map.md`](../04-agents-mcp-skills/skill-map.md), not as a second directory count.

## 5. Design, PDF, and diagram tooling readiness

| Capability | Status | Evidence (2026-12-15) | Limitation |
|---|---|---|---|
| OpenPencil editable sources | Available headlessly | `docs/mockup/source/` holds 23 `.fig` files: `seed.fig` plus 22 frame files (`a1` to `a4`, `c1`, `m01` to `m12`, `s1` connected/offline/overdue, `w1`, `w2`). The directory also holds 22 sibling `.fig` export PDFs | The desktop documents path stays unavailable until an operator starts the app (Section 2) |
| Mockup builders | Present | [`build_mockups.py`](../mockup/source/build_mockups.py) and [`build_surface_mockups.py`](../mockup/source/build_surface_mockups.py) sit in `docs/mockup/source/`. The builder docstring describes a headless OpenPencil CLI pipeline with no desktop app and no HTML step | Builders require the OpenPencil CLI on PATH and the `/tmp/opencode/pdfvenv` interpreter for PDF merging |
| PDF communication pack | Build check passes | `/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check` printed `pages=80`, `headings=PASS`, `images=22`, and `PASS` with exit success. A `pypdf` read of [`LockSys-Communication-Pack.pdf`](../pdf/LockSys-Communication-Pack.pdf) counted 80 pages | The current-state note in [`docs/pdf/README.md`](../pdf/README.md) still records an earlier 71-page build. Teams cite the live check result (80 pages) for the present state |
| Python runtime | Present | `python3 --version` printed `Python 3.15.2` | Teams pin the venv packages below instead of assuming system packages |
| PDF venv packages | Present outside the repo | `/tmp/opencode/pdfvenv/bin/python` imports `reportlab` at version 4.5.1 and `pypdf` at version 7.4.0 | The venv lives outside the repository and stays uncommitted by design |
| Typst | Present | `typst --version` printed `typst 0.15.1` | This activity ran no Typst build. Presence alone proves no document output |
| Mermaid rendering | Not available | `command -v mmdc` returned no path (`mmdc ABSENT`). A search for `mermaid` across `docs/` Markdown files returned no matches | No phase may claim a rendered Mermaid diagram from this toolchain today. Existing documents carry diagrams as text and tables, and this document keeps that form |

## 6. Standards-reference readiness

Section 7 of [`PROJECT_CONTEXT.md`](../../LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/context/PROJECT_CONTEXT.md) supplies a candidate list only and directs Phase 00 and Phase 11 to verify titles, editions, dates, applicability, jurisdiction, and authoritative sources before use. This activity reconciled that candidate list against [`standards-register.md`](../00-framework/standards-register.md), which records 13 rows verified against publisher pages retrieved on 2026-12-15.

This activity states its limits first:

- This activity did not re-fetch publisher pages and did not re-verify editions beyond the register text dated 2026-12-15.
- Teams cite the publisher URL and retrieval date beside any standards claim, per the register rule. This document cites no clause numbers.
- **No-certification-claim statement:** the register and this reconciliation provide reference readiness only. Neither document claims certification, compliance, or legal applicability for LockSys. A standards register is not certification evidence.
- **Phase 11 owns legal applicability.** Phase 11 must assess applicability, jurisdiction, responsible entity, controls, evidence, and assessment needs, and must refer legal determinations to qualified counsel or the designated privacy/compliance officer.

### 6.1 Candidate items the register covers

| Candidate (PROJECT_CONTEXT Section 7) | Register status | Applicability note |
|---|---|---|
| ISO/IEC/IEEE 12207 | Registered and verified 2026-12-15 as ISO/IEC/IEEE 12207:2017 | The register draws software life cycle process scope. Legal applicability stays with Phase 11 |
| ISO/IEC/IEEE 29148 | Registered and verified 2026-12-15 as ISO/IEC/IEEE 29148:2018 | The register draws requirements engineering scope |
| ISO/IEC/IEEE 42010 | Registered and verified 2026-12-15 as ISO/IEC/IEEE 42010:2022 | The register draws architecture description scope |
| ISO/IEC/IEEE 15289 | Registered and verified 2026-12-15, edition mismatch disclosed | The register notes the ISO page edition and a later edition per preview, and draws documentation scope. Teams name the edition a document relies on |
| ISO/IEC 25010 | Registered and verified 2026-12-15 as ISO/IEC 25010:2023 | The register draws product quality model scope |
| ISO/IEC/IEEE 29119 series | Registered and verified 2026-12-15 | The register draws test documentation scope |
| ISO/IEC 27001 | Registered and verified 2026-12-15 as ISO/IEC 27001:2022 | Registration supports reference use only and claims no certification |
| ISO/IEC/IEEE 26514 | Registered and verified 2026-12-15 as ISO/IEC/IEEE 26514:2022 | The register draws user documentation scope |
| WCAG | Registered and verified 2026-12-15 as WCAG 2.2 | The register row covers web accessibility scope. The candidate line also names physical accessibility obligations, and Phase 11 owns that scope question |

### 6.2 Registered rows with no Section 7 candidate line

The register holds four further rows that the Section 7 candidate list does not name. Teams may cite these rows as registered references with the edition notes the register carries.

| Standard | Register status |
|---|---|
| ISO/IEC/IEEE 15288 | Registered and verified 2026-12-15, edition mismatch disclosed in the register |
| ISO/IEC/IEEE 16085:2021 | Registered and verified 2026-12-15 |
| ISO 9241-210:2019 | Registered and verified 2026-12-15 |
| IEEE 1016-2009 | Registered and verified 2026-12-15 |

### 6.3 Candidate-not-yet-registered items

The items below appear in the Section 7 candidate list and have no register row. This activity marks applicability `Unknown` for every item in this table and records no edition claim for any of them. Phase 11 owns the applicability assessment for each item.

| Candidate | Register status | Applicability |
|---|---|---|
| OWASP ASVS | Candidate-not-yet-registered | Unknown |
| NIST SSDF | Candidate-not-yet-registered | Unknown |
| ISO/IEC/IEEE 32675 | Candidate-not-yet-registered | Unknown |
| OASIS MQTT 5.0 | Candidate-not-yet-registered | Unknown |
| GDPR | Candidate-not-yet-registered (GDPR family) | Unknown |
| HIPAA | Candidate-not-yet-registered (GDPR family) | Unknown |
| PCI DSS | Candidate-not-yet-registered (GDPR family) | Unknown |
| FedRAMP | Candidate-not-yet-registered (GDPR family) | Unknown |
| CJIS | Candidate-not-yet-registered (GDPR family) | Unknown |
| SOC 2 | Candidate-not-yet-registered (GDPR family) | Unknown |
| UL 294 | Candidate-not-yet-registered | Unknown |
| Vietnam privacy and data protection laws | Candidate-not-yet-registered | Unknown |

## 7. Blockers and setup requests

This section requests decisions and setup. This activity executed none of the requests. Phase 00 stays docs-only.

| # | Request | Current state | Action requested |
|---|---|---|---|
| 1 | Install pack agents to `.opencode/` | The pack ships 20 agent definitions plus a command helper under `LockSys-OpenCode-Prompt-Pack-v1.0.0/.opencode/`. The repository root holds no `.opencode/` directory today, so no A-profile launches natively | The owner extracts the pack into the repository root per the pack README, reviews same-named files before merging `.opencode/agents/` and `.opencode/commands/`, then verifies that OpenCode lists the specialist agents. Until the owner completes installation, teams state role assignment honestly (Section 3) |
| 2 | Decide Firecrawl MCP server versus CLI-only | The global config lists the `@firecrawl/opencode` plugin entry and the Firecrawl CLI authenticates with credits remaining (Section 2). `opencode mcp list` shows no Firecrawl MCP server | The owner decides whether to add the Firecrawl MCP server through the policy setup path in Section 1 or to standardise on the authenticated CLI. This activity adds no server and changes no authentication |
| 3 | OpenPencil desktop app (optional) | The headless CLI pipeline builds and inspects the 23 `.fig` sources today (Section 5). The desktop documents path fails because the app is not running (Section 2) | The owner starts the desktop app only when a task needs interactive document work. No Phase 00 output depends on the desktop session |
| 4 | Mermaid renderer (decision for a later phase) | `mmdc` is absent, so Mermaid rendering stays Not available (Section 5). Existing documents use text and tables | A later diagram-producing phase decides whether to install a renderer or to keep text and table diagrams. This activity installs nothing |

## Appendix: command log

This activity ran the commands below on 2026-12-15 and recorded the outputs cited in Sections 2 to 6. The log records outcomes only and contains no secret values.

| Command | Outcome |
|---|---|
| `opencode --version` | Printed `opencode v2.5.1` |
| `opencode mcp list` | Printed `context7 connected` and `open-pencil connected`. No Firecrawl MCP server appeared |
| Key-scoped read of `~/.config/opencode/opencode.json` (printed only the `plugins` key and top-level key names) | Printed the plugin list `@upstash/context7-opencode`, `@firecrawl/opencode` |
| Context7 MCP `resolve-library-id` probe for Microsoft Learn .NET | Returned `/websites/learn_microsoft_en-us_dotnet` and `/websites/learn_microsoft_en-us` |
| `npx -y ctx7@latest --help` | Printed usage and the command list |
| `npx -y ctx7@latest library "Microsoft Learn .NET" "dotnet"` | Returned `/websites/learn_microsoft_en-us_dotnet` as the first match |
| `firecrawl --version` | Printed `1.30.0` |
| `firecrawl --status` | Printed authenticated state, concurrency `0/2`, credits `956 / 1,000`, `.firecrawl` present, and `.firecrawl` ignored |
| `grep -n firecrawl .gitignore` | Printed line 3: `/.firecrawl/` |
| `openpencil --version` | Printed `0.18.0` |
| `openpencil info docs/mockup/source/seed.fig` | Printed `1 pages, 1 nodes` and `1 FRAME` |
| `openpencil documents list` | Printed `Could not read MCP discovery file. Is the app running?` |
| `python3 --version` | Printed `Python 3.15.2` |
| `/tmp/opencode/pdfvenv/bin/python` import check for `reportlab` and `pypdf` | Printed `reportlab 4.5.1` and `pypdf 7.4.0` |
| `typst --version` | Printed `typst 0.15.1` |
| `command -v mmdc`, `command -v pandoc`, `command -v wkhtmltopdf` | Each command returned no path; the log records `mmdc ABSENT`, `pandoc ABSENT`, `wkhtmltopdf ABSENT` |
| `ls ~/.config/opencode/skills` | Counted 33 entries (Section 4) |
| `ls LockSys-OpenCode-Prompt-Pack-v1.0.0/.opencode/agents` | Counted 20 definition files (Section 3) |
| `ls -d .opencode` and `ls -d ~/.config/opencode/agents` | Both probes reported no such directory |
| `ls docs/mockup/source/*.fig` | Counted 23 `.fig` files (Section 5) |
| `/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check` | Printed `pages=80`, `headings=PASS`, `images=22`, `PASS` |
| `pypdf` page count for `docs/pdf/LockSys-Communication-Pack.pdf` | Counted 80 pages |
| `find LockSys-OpenCode-Prompt-Pack-v1.0.0 -type f` | Counted 45 files. `git status` reported the pack directory as untracked |
| `git rev-parse HEAD` and `git branch --show-current` | Printed commit `1204dff61e24c121c58a6cc7d8806a7cbd0a57be` on branch `main` |
