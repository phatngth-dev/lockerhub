#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= Documentation Tools

Canonical numbering: 09. Folder: `docs/tools/`.

Gate checker check\_docs.py (G-LINK, G-PHRASE, G-ID-COVER, G-STANDARDS, G-TRACE, G-PROSE manual, G-MOCKUP, G-PDF) and build\_typst\_readmes.py, the Typst README builder.

== Contents

#text(size: 8.5pt)[
#table(columns: 2, table.header([*Name*], [*Type*]), [build\_typst\_readmes.py], [py], [check\_docs.py], [py])
]

== How to read this folder

Start from the master index in `docs/README.pdf` (canonical numbering register) or the sibling README.pdf in this folder, then open the files listed above. Build and refresh every Typst README with `python3 docs/tools/build_typst_readmes.py`.

