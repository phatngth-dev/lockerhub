#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= Agents, MCP and Skills

Canonical numbering: 04. Folder: `docs/04-agents-mcp-skills/`.

Agent orchestration, MCP server map, skill map, and verification gates G-LINK to G-PDF. Install state of prompt-pack A-profiles is recorded in \_discovery/tooling-and-agent-readiness.md.

== Contents

#text(size: 8.5pt)[
#table(columns: 2, table.header([*Name*], [*Type*]), [mcp-map.md], [md], [orchestration.md], [md], [skill-map.md], [md], [verification-gates.md], [md])
]

== How to read this folder

Start from the master index in `docs/README.pdf` (canonical numbering register) or the sibling README.pdf in this folder, then open the files listed above. Build and refresh every Typst README with `python3 docs/tools/build_typst_readmes.py`.

