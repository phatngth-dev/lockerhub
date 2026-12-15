#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= Phase 00 Discovery Evidence Baseline

Canonical numbering: 00.0. Folder: `docs/_discovery/`.

Phase 00 repository discovery outputs: repository and technology inventories, module and vertical-slice inventories, dependency map, implementation evidence, documentation audit, tooling readiness, gap analysis, and production plan. Treat this folder as frozen evidence; later phases cite it and never overwrite its evidence inline.

== Contents

#text(size: 8.5pt)[
#table(columns: 2, table.header([*Name*], [*Type*]), [dependency-map.md], [md], [documentation-gap-analysis.md], [md], [documentation-production-plan.md], [md], [existing-documentation-audit.md], [md], [implementation-evidence.md], [md], [module-inventory.md], [md], [repository-inventory.md], [md], [technology-stack.md], [md], [tooling-and-agent-readiness.md], [md], [vertical-slice-inventory.md], [md])
]

== How to read this folder

Start from the master index in `docs/README.pdf` (canonical numbering register) or the sibling README.pdf in this folder, then open the files listed above. Build and refresh every Typst README with `python3 docs/tools/build_typst_readmes.py`.

