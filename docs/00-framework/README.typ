#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= Framework Rules

Canonical numbering: 00.1. Folder: `docs/00-framework/`.

Framework rules for every document: standards register (13 rows, publisher-verified 2026-12-15), lifecycle and roles, evidence and traceability vocabulary, and document control (naming, versioning, review, approval, change log).

== Contents

#text(size: 8.5pt)[
#table(columns: 2, table.header([*Name*], [*Type*]), [document-control.md], [md], [evidence-and-traceability.md], [md], [lifecycle-and-roles.md], [md], [standards-register.md], [md])
]

== How to read this folder

Start from the master index in `docs/README.pdf` (canonical numbering register) or the sibling README.pdf in this folder, then open the files listed above. Build and refresh every Typst README with `python3 docs/tools/build_typst_readmes.py`.

