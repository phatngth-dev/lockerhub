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
