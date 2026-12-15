# AGENTS.md

LockSys documentation repository. No application code is tracked. Docs, mockup
sources, PDFs, and Typst sources are the product. The former frozen planning and legacy-code archives were removed
from this repository; the source freeze
manifest (`docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`)
is the permanent record of both. Treat `.firecrawl/` and `.superpowers/` as
local working folders (gitignored).
Treat `LockSys-OpenCode-Prompt-Pack-v1.0.0/` as an untracked prompt source;
never commit it unless the owner says so.

## Commands

- Gate check (run before every commit): `python3 docs/tools/check_docs.py`
  Must end `OVERALL: PASS`. G-PHRASE counts are load-bearing: 68 canonical
  phrases, 18 roles. Keep counts when editing `docs/03-prompts/`.
- PDF pack check: `/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check`
  System python lacks reportlab/pypdf. Expect `pages=80 ... images=22 PASS`.
- Phase 00 Typst book: `python3 typst/phase00/convert_phase00.py && typst compile typst/phase00/main.typ typst/phase00/Phase00-Repository-Discovery.pdf`
- Mockup rebuilds (native OpenPencil CLI, headless):
  `/tmp/opencode/pdfvenv/bin/python docs/mockup/source/build_mockups.py`
  and `build_surface_mockups.py`. Desktop app connection is not required.
- Tool probes: `opencode mcp list`, `firecrawl --status`,
  `openpencil info docs/mockup/source/seed.fig`.

## Writing rules

- Write documents standalone. Readers must not need any removed archive to
  use a product document. The archives are gone; no document may link to
  or cite a filesystem path inside them. Cite sources by lineage label (tree
  name plus folder date for code lineages, document labels for planning
  sources). The provenance homes carry the permanent record:
  `source-freeze-manifest.md`, `requirement-inventory.md`,
  `12-ideals-anchor-map.md`, `contradiction-log.md`, and the evidence docs in
  `docs/_discovery/`. Everywhere else use one provenance pointer to the
  freeze manifest.
- Legacy code traits live in the freeze manifest and in the restated module,
  contract, and state-machine documents. Restate behaviour in LockSys terms
  from those records. Locker lineages were locker-hub-apis (2025-06-15) and
  lockerrental (2024-06-29); cite lineage plus date in words.
- Apply stop-slop to new prose: active voice with a named actor, no em/en
  dashes, cut filler and meaning-free `-ly` adverbs, no binary contrasts,
  specifics (IDs, dates, counts) over vague praise. Keep requirement cells
  and historical records untouched unless a ruling supersedes them.
- Preserve IDs and counts when editing: 90 FR, 38+1 NFR rows, 128 inventory
  IDs, MOD-01..15, ADR-001..015. Front matter cites the freeze manifest and
  lineage labels, never removed archive paths.
- Evidence vocabulary: Implemented, Verified, Tested, Approved, Proposed,
  Assumption, Unknown, Contradictory. Never collapse statuses. The tracked
  repo holds zero product implementation evidence; docs prove docs only.

## MCP and tools

- Context7 is connected (`opencode mcp list`); resolve a library ID before
  querying. Firecrawl runs through the CLI (v1.30.0, stored credentials) and
  global firecrawl skills, not as an OpenCode MCP server here. OpenPencil
  CLI 0.18.0 works headless on saved `.fig` files.
- Verify version-sensitive claims at the official source before writing them
  (example: .NET 8 LTS support ended 2026-11-10; .NET 10 LTS ends 2028-11-14).
- Never invent tool output, agent invocation, test results, or exports.
  Specialist agents A0-A19 ship in the prompt pack but are not installed at
  the repo root; role-assign general subagents and record session evidence.
- Execute one prompt-pack phase per goal, then stop. Write the handoff to
  `_handoffs/PHASE-XX-handoff.md`. Do not modify application code, tests,
  migrations, infrastructure, or deployment config (none is tracked).

## Commits (private repo, caveman-commit style)

- Commit all project changes to this private repository on `main` when the
  task ends. No remote is configured; never push or add one unless the owner
  asks. Stage explicit paths; never `git add -A` over untracked archives.
- Format: `<type>(<scope>): <imperative summary>`, max 72 chars, no period,
  no emoji, no AI attribution. Types: docs, fix, refactor, build, chore.
  Write the body only for non-obvious why, breaking changes, or reversions.
  Wrap body lines at 72 chars. Example:
  `docs(prompts): require standalone docs in by-role phrases`
- Run `check_docs.py` after staging edits and before committing. Leave
  `LockSys-OpenCode-Prompt-Pack-v1.0.0/`, `.firecrawl/`, `.superpowers/`, and
  the generated per-folder `README.typ`/`README.pdf` set uncommitted unless
  the owner directs otherwise. Never commit secrets; record variable names
  only.
