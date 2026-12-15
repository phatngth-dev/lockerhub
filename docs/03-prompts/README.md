# Prompt phrase library

This library gives every role a copy-ready phrase for the documents that role owns. `by-role.md` holds the one canonical copy of each phrase block. `by-document.md` indexes phrases by output document and template. `by-mcp-skill.md` indexes phrases by MCP server and skill. The two indexes link to the canonical blocks and never copy phrase text.

## Phrase anatomy

Every block in `by-role.md` starts with a level-3 heading in the form `NPR-<code>-<nnn>` followed by an em dash separator and a title. Keep the em dash separator in every heading. Each block then carries seven labeled parts in this order:

1. **Role and agent:** Name the role in words and by code, and name the agent type that runs the phrase. Use an `explore` subagent for recon and a `general` subagent for drafting, reviewing, and revising.
2. **Context:** Name the project, the framework entry points to read first, and the source rules. State that the frozen source archive stays read-only and the legacy code archives supply code evidence for LockSys phrases. State lineage and date in words; the source freeze manifest holds full paths.
3. **Inputs:** List exact input paths or exact MCP queries. Name input files and folders with full paths from the repository root so a reader copies the phrase and runs it without hunting for sources.
4. **Standards:** Name the governing standard for the role and document, and point the reader at the matching entry in `docs/00-framework/standards-register.md`.
5. **Output:** Name the exact output file path and the template in `docs/02-templates/` the writer follows.
6. **Constraints:** Assign every factual claim one evidence status from Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, and Contradictory. Cite lineage and snapshot date in words for Implemented claims and cite the frozen source label in words for Proposed claims. Keep full archive paths in the source freeze manifest. Never invent clause numbers. Mark unresolved conflicts Contradictory and preserve both positions with source labels in words. Write active voice stop-slop prose with a human subject where the language allows it.
7. **Verification:** Name the gate from `docs/04-agents-mcp-skills/verification-gates.md` and state the check the result must pass. Gates in use across the library: G-LINK, G-TRACE, G-ID-COVER, G-PHRASE, G-STANDARDS, G-PROSE, G-MOCKUP, and G-PDF.

Each block closes with one fenced code block. The fenced block repeats the role, the agent, the exact inputs, the standard, the task, the output path, the constraints, and the gate in copy-ready form. Paste the fenced block into a session and the agent produces the named document.

## ID rules

- Format every ID as `NPR-<code>-<nnn>`, for example `NPR-BA-001`.
- Use one of the 18 role codes: SP, PM, BA, SA, UX, UI, FE, BE, MO, EM, DE, QA, DO, SE, TW, DM, SU, CP.
- Reserve `001` for the draft phrase, `002` for the review phrase, and `003` for the revise phrase of each role.
- Number MCP-specific and LockSys-specific phrases from `004` upward inside the owning role. Examples: `NPR-FE-004` runs a Context7 lookup, `NPR-BA-004` runs frozen source recon, and `NPR-BE-005` runs a Firecrawl developer search.
- Never reuse an ID. Assign the next free number inside the role when you add a phrase.
- Keep the heading title short and specific. Write the title so a reader picks the right phrase from the index tables without opening the block.
- Link from the indexes with the lowercase slug of the heading, for example `[NPR-BA-001](by-role.md#npr-ba-001--draft-the-locksys-software-requirements-specification-srs)`. Approximate slugs still count as links only when the target heading exists, so generate each anchor from its heading.

## Counting rule

Count phrases once each, by unique ID, in `by-role.md` only. Indexes never add to the count because the indexes hold links, not phrases. The set must satisfy every minimum at the same time:

- Total phrases: 60 to 75 unique IDs.
- Per role: at least 3 phrases for each of the 18 roles, with draft, review, and revise variants present for every role. The per-role minimums alone require 54 phrases.
- Per template: at least 1 draft phrase for each of the 20 templates in `docs/02-templates/`. The templates are srs, sad, prd, adr, test-plan, test-strategy, security-plan, devops-runbook, user-guide, admin-guide, risk-register, traceability-matrix, api-contract, data-model, ux-research-plan, release-notes, handover, meeting-record, problem-report, and change-request.
- MCP-specific phrases and LockSys recon, restatement, and contradiction hunt phrases count inside the 60 to 75 total. Do not add them on top of the total.

Verify the counts with three commands:

```bash
grep -c "^### NPR-" docs/03-prompts/by-role.md
grep -c "NPR-" docs/03-prompts/by-document.md
grep -c "NPR-" docs/03-prompts/by-mcp-skill.md
```

All three counts must match, and the shared total must sit between 60 and 75.

## Selection guide

Pick a phrase by task type first, then by role. Use `by-document.md` when you start from the document you must produce. Use `by-mcp-skill.md` when you start from a tool you must call. Use `by-role.md` when you start from the role you own.

| Task type | Start here | Phrase pattern |
|---|---|---|
| Draft a new document | `by-document.md`, find the template row, follow the link to the draft phrase | Role `001` phrase, or a LockSys draft phrase at `004` and above |
| Review a finished draft | `by-role.md`, open the owning role group | Role `002` phrase |
| Revise from review findings | `by-role.md`, open the owning role group | Role `003` phrase |
| Confirm a library or framework fact | `by-mcp-skill.md`, Context7 section | `NPR-FE-004`, `NPR-BE-004`; resolve the library ID first, then query the docs |
| Confirm a standard or market fact | `by-mcp-skill.md`, Firecrawl section | `NPR-CP-004`; scrape the publisher page and search for the official scope page |
| Check an upstream library defect | `by-mcp-skill.md`, Firecrawl developer search section | `NPR-BE-005`; cite the issue URL and status |
| Build or export mockup screens | `by-mcp-skill.md`, OpenPencil section | `NPR-UI-004`; call `list_documents`, then `get_authoring_reference`, then render, then export PNG and PDF |
| Recon LockSys sources | `by-role.md`, BA and BE groups, or `by-mcp-skill.md`, explore subagent section | `NPR-BA-004` for the frozen source archive, `NPR-BE-006` for legacy code |
| Restate LockSys content per module group | `by-document.md`, find the SRS, ADR, or test strategy row | `NPR-BA-005`, `NPR-SA-004`, `NPR-QA-005` |
| Hunt contradictions across sources | `by-role.md`, BA, QA, and SP groups | `NPR-BA-006`, `NPR-QA-004`, `NPR-SP-004`; preserve both positions and mark Contradictory |
| Ship release notes into the PDF pack | `by-document.md`, release-notes section | `NPR-PM-004`, verified against G-PDF |

Work in this order inside one role: run the draft phrase, run the review phrase on the result, then run the revise phrase with the review findings file as an input. Run an MCP phrase before you write any claim that depends on a library API, a standards page, an upstream issue, or a mockup export.
