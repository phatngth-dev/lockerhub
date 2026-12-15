#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= Templates

Canonical numbering: 02. Folder: `docs/02-templates/`.

Twenty fill-in templates: srs, sad, prd, adr, test-plan, test-strategy, security-plan, devops-runbook, user-guide, admin-guide, risk-register, traceability-matrix, api-contract, data-model, ux-research-plan, release-notes, handover, meeting-record, problem-report, change-request.

== Contents

#text(size: 8.5pt)[
#table(columns: 2, table.header([*Name*], [*Type*]), [admin-guide.md], [md], [adr.md], [md], [api-contract.md], [md], [change-request.md], [md], [data-model.md], [md], [devops-runbook.md], [md], [handover.md], [md], [meeting-record.md], [md], [prd.md], [md], [problem-report.md], [md], [release-notes.md], [md], [risk-register.md], [md], [sad.md], [md], [security-plan.md], [md], [srs.md], [md], [test-plan.md], [md], [test-strategy.md], [md], [traceability-matrix.md], [md], [user-guide.md], [md], [ux-research-plan.md], [md])
]

== How to read this folder

Start from the master index in `docs/README.pdf` (canonical numbering register) or the sibling README.pdf in this folder, then open the files listed above. Build and refresh every Typst README with `python3 docs/tools/build_typst_readmes.py`.

