
= LockSys Repository Inventory

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: DISC-INV - owner: A1-repository-evidence-analyst - status: draft - evidence status: verified_]]

== Purpose

The analyst records the repository baseline for Phase 00. Writers use this inventory to separate tracked documentation from excluded archives and from untracked prompt material. Readers treat every inventory fact in this file as verified at the commit recorded in the front matter and inspected on 2026-12-15.

== Scope inspected

The analyst inspected the repository root at `/home/eltowa/Projects/phatngthdev/lockerhub`, the tracked file list, the root tree, the top level of `docs/`, the LockSys project documents, the framework documents, the Python documentation tools, the standards register, the project charter, the constitution file under `frozen archive`, and the untracked prompt pack directory. The analyst also recorded host tool versions and ran the documentation gate checker.

== Exclusions

The analyst excluded the following areas from normal source analysis and counts them separately:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Area*], [*Treatment*], [*Reason*]), [`frozen archive`], [Inspected only for constitution location and nested repository identity], [The root `.gitignore` file lists `frozen archive` and the charter records `frozen archive` as a frozen archive source], [`legacy code trees`], [Counted files only and sampled names only], [The root `.gitignore` file lists `legacy code trees` and the controller brief identifies the contents as intern snapshots], [`.firecrawl/`], [Listed at root only], [The root `.gitignore` file lists `.firecrawl/`], [`.superpowers/`], [Listed at root only], [The root `.gitignore` file lists `.superpowers/`], [`LockSys-OpenCode-Prompt-Pack-v1.0.0/`], [Inventoried as untracked material], [Git status lists the directory as untracked and no file from the directory appears in the tracked set], [Secret values], [Not inspected and not printed], [The analyst recorded only the absence of environment files in the tracked set])]]

== Repository identity

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Value*]), [Repository path], [`/home/eltowa/Projects/phatngthdev/lockerhub`], [Branch], [`main`], [Commit], [`1204dff61e24c121c58a6cc7d8806a7cbd0a57be`], [Git status], [Clean for tracked files. Git reports one untracked directory: `LockSys-OpenCode-Prompt-Pack-v1.0.0/`], [Remotes], [None. The `git remote -v` command returned no output], [Tracked files], [196])]]

== Root tree

The analyst records the root entries from a directory listing on 2026-12-15:

#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)[#text(size: 8.5pt)[#raw("lockerhub/\n  .git/\n  .gitignore\n  docs/\n  .firecrawl/\n  .superpowers/\n  frozen archive/\n  LockSys-OpenCode-Prompt-Pack-v1.0.0/\n  legacy code archive/", block: true)]]

== Tracked inventory by directory

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Directory or file*], [*Tracked count*]), [`docs/00-framework/`], [4], [`docs/01-roles/`], [19], [`docs/02-templates/`], [20], [`docs/03-prompts/`], [4], [`docs/04-agents-mcp-skills/`], [4], [`docs/05-projects/locksys/`], [65], [`docs/mockup/`], [72], [`docs/pdf/`], [3], [`docs/superpowers/`], [2], [`docs/tools/`], [1], [`docs/README.md`], [1], [`.gitignore`], [1], [Total], [196])]]

The LockSys project directory holds 65 tracked files. The analyst breaks the count down as follows:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*LockSys subdirectory*], [*Tracked count*]), [`00-governance/`], [6], [`01-requirements/`], [4], [`02-planning/`], [4], [`03-architecture/`], [4], [`04-design/`], [3], [`05-development/`], [2], [`06-verification/`], [2], [`07-release/`], [2], [`08-operations/`], [2], [`09-user/`], [2], [`10-maintenance/`], [5], [`11-end-to-end-system-design/`], [13], [`modules/`], [15], [`README.md`], [1], [Total], [65])]]

The mockup directory holds 72 tracked files. The analyst counts 25 files directly under `docs/mockup/` and 47 files under `docs/mockup/source/`. The source subdirectory holds 23 `.fig` files, 22 `.pdf` files, and 2 `.py` files.

== Tracked inventory by extension

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Extension*], [*Tracked count*]), [`.md`], [121], [`.pdf`], [25], [`.fig`], [23], [`.png`], [22], [`.py`], [4], [`.gitignore`], [1], [Total], [196])]]

== Document locations map

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Area*], [*Path*], [*Contents the analyst observed*]), [Framework], [`docs/00-framework/`], [Document control, evidence and traceability, lifecycle and roles, standards register], [Roles], [`docs/01-roles/`], [Role descriptions for documentation and engineering roles], [Templates], [`docs/02-templates/`], [Twenty templates covering requirements, architecture, testing, security, user guides, and traceability], [Prompts], [`docs/03-prompts/`], [Role prompt index, document prompt index, MCP and skill prompt index], [Agents and MCP], [`docs/04-agents-mcp-skills/`], [Orchestration, MCP map, skill map, verification gates], [LockSys project], [`docs/05-projects/locksys/`], [Charter, requirements, planning, architecture, design, modules, verification, release, operations, user docs, maintenance], [Mockups], [`docs/mockup/`], [PNG mockups, mockup PDFs, source `.fig` files, and Python builders], [PDF pack], [`docs/pdf/`], [Communication pack PDF, builder script, and builder README], [Tools], [`docs/tools/`], [Documentation gate checker], [Superpowers records], [`docs/superpowers/`], [One plan file and one design spec file])]]

== Application code finding

The analyst finds no application code in the tracked set. A search of tracked paths for C sharp sources, project files, solution files, JavaScript and TypeScript sources, package manifests, Dockerfile names, YAML manifests, and JSON manifests returned no matches. The analyst verifies the same result with a filesystem search under `docs/` for those patterns and receives no matches.

The tracked set holds four Python files and the analyst records each file with its line count:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Python file*], [*Lines*], [*Role the analyst assigns*]), [`docs/tools/check_docs.py`], [133], [Documentation gate checker], [`docs/pdf/build_pdf.py`], [188], [PDF pack builder and checker], [`docs/mockup/source/build_mockups.py`], [424], [Mockup builder script], [`docs/mockup/source/build_surface_mockups.py`], [355], [Surface mockup builder script])]]

Writers therefore classify the tracked repository as a documentation set with Python documentation tooling. No reader treats any tracked Python file as LockSys product code.

== Untracked prompt pack note

Git status reports `LockSys-OpenCode-Prompt-Pack-v1.0.0/` as untracked. The analyst counts 45 untracked files in the directory and counts 0 tracked files from the directory. The pack holds agent definitions under `.opencode/agents/`, one command file under `.opencode/commands/`, a changelog, a README, and LockSys prompt and context files under `docs/ai/locksys/` inside the pack directory.

The resolved prompt pack path for context and prompts is `LockSys-OpenCode-Prompt-Pack-v1.0.0/docs/ai/locksys/`. The analyst reads PROJECT\\\_CONTEXT and the Phase 00 prompt from that resolved path. A user supplied reference in the form `@docs/ai/...` does not resolve at the repository root because no `docs/ai/` directory exists at the root on 2026-12-15. Writers record the discrepancy and use the resolved pack path.

== Excluded archives

=== frozen archive archive

The `frozen archive` directory holds one nested repository at ` (frozen archive)`. The analyst records the nested repository commit as `693ea10bc5706ed283646ddd96bbb78d4ed37759`, records no remotes for the nested repository, and counts 185 tracked files in the nested repository. The nested tracked set holds 173 Markdown files, 5 text files, 2 YAML files, and 2 JSON files. The analyst finds no tracked application code files in the nested set. The root repository ignores `frozen archive` through `.gitignore`, so a reader does not count `frozen archive` files in the root tracked inventory.

=== legacy code archive archive

The root `.gitignore` file lists `legacy code trees`. A filesystem count finds 17,343 files with the `.cs` extension under `legacy code trees`. The analyst samples names only and observes intern snapshot paths such as `parts-vending-apis lineage (Dec-1-2025)`. Writers state explicitly that the `legacy code trees` contents form an unrelated intern archive and supply no LockSys implementation evidence.

=== Other excluded directories

The root `.gitignore` file also lists `.firecrawl/`, `.superpowers/`, `__pycache__/`, `*.pyc`, and `/docs/pdf/.venv/`. The analyst lists the directories at the root and excludes their contents from the tracked inventory.

== Constitution location

The analyst locates the constitution at `BMAD project context (frozen archive)`. The file self-describes as the project constitution in its opening lines. Readers open the constitution file through a relative link from this inventory. The constitution lives inside the gitignored `frozen archive` archive and inside the nested ` (frozen archive)` repository. Writers cite the path and the nested commit when they reference constitution claims.

== Canonical decision log location

The analyst locates the canonical LockSys decision log at `docs/05-projects/locksys/00-governance/decision-log.md`. Readers open the decision log through a relative link from this inventory. The log records 2026-12-15 documentation framework decisions and restates earlier BMAD planning decisions as historical context. Writers add new entries to the log and preserve past entries.

== Secrets handling

The analyst inspects no secret values. The analyst searches tracked paths for environment file names and receives no matches. The analyst also reads `.gitignore` and records exclusion patterns for `legacy code trees`, `frozen archive`, `.firecrawl/`, `.superpowers/`, `__pycache__/`, `*.pyc`, and `/docs/pdf/.venv/`. Writers record variable names and locations only in later phases and never print secret values.

== Related discovery files

Readers continue with technology stack and implementation evidence. Writers keep the three discovery files as separate records with separate evidence tables.

== Evidence appendix

The analyst records the commands and results behind the inventory facts. Writers describe each command in words in the table and avoid embedded pipe characters in table cells.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Check*], [*Command or search*], [*Result on 2026-12-15*]), [Branch], [`git rev-parse --abbrev-ref HEAD`], [`main`], [Commit], [`git rev-parse HEAD`], [`1204dff61e24c121c58a6cc7d8806a7cbd0a57be`], [Status], [`git status --porcelain`], [One untracked entry for `LockSys-OpenCode-Prompt-Pack-v1.0.0/`], [Remotes], [`git remote -v`], [No output], [Tracked count], [Count of `git ls-files` output], [196], [Extension counts], [Extension tally over `git ls-files` output], [121 md, 25 pdf, 23 fig, 22 png, 4 py, 1 gitignore], [Directory counts], [Directory tally over `git ls-files` output], [Counts match the tables in this inventory], [Application patterns], [Search tracked paths for C sharp, project, package, Dockerfile, YAML, and JSON patterns], [No matches], [Environment files], [Search tracked paths for `.env` file names], [No matches], [Python line counts], [`wc -l` on the four tracked Python files], [133, 188, 424, and 355 lines in the order listed in this inventory], [Prompt pack count], [Count of untracked files under `LockSys-OpenCode-Prompt-Pack-v1.0.0/`], [45 untracked files and 0 tracked files], [Root `docs/ai/` check], [Directory existence check for `docs/ai/`], [Directory does not exist at the repository root], [Nested frozen archive commit], [`git -C frozen archive: frozen locker archive rev-parse HEAD`], [`693ea10bc5706ed283646ddd96bbb78d4ed37759`], [Nested frozen archive remotes], [`git -C frozen archive: frozen locker archive remote -v`], [No output], [Nested frozen archive count], [Count of nested tracked files], [185], [legacy code archive C sharp count], [Filesystem count of `.cs` files under `legacy code trees`], [17,343], [Gate run], [`python3 docs/tools/check_docs.py`], [OVERALL PASS with counts recorded in the implementation evidence file])]]
