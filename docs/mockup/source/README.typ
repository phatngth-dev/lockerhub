#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= Mockup Sources and Builders

Canonical numbering: 06.1. Folder: `docs/mockup/source/`.

Editable OpenPencil .fig documents (23), per-frame PDF exports (22), and the two Python builders: build\_mockups.py (M frames) and build\_surface\_mockups.py (S/W/A/C frames). Requires openpencil CLI on PATH and pypdf in the PDF venv.

== Contents

#text(size: 8.5pt)[
#table(columns: 2, table.header([*Name*], [*Type*]), [a1-home.fig], [fig], [a1-home.pdf], [pdf], [a2-rental.fig], [fig], [a2-rental.pdf], [pdf], [a3-wallet.fig], [fig], [a3-wallet.pdf], [pdf], [a4-courier-deposit.fig], [fig], [a4-courier-deposit.pdf], [pdf], [build\_mockups.py], [py], [build\_surface\_mockups.py], [py], [c1-cli-terminal.fig], [fig], [c1-cli-terminal.pdf], [pdf], [m01-dashboard.fig], [fig], [m01-dashboard.pdf], [pdf], [m02-locker-map.fig], [fig], [m02-locker-map.pdf], [pdf], [m03-rental-web.fig], [fig], [m03-rental-web.pdf], [pdf], [m04-rental-kiosk.fig], [fig], [m04-rental-kiosk.pdf], [pdf], [m05-rental-mobile.fig], [fig], [m05-rental-mobile.pdf], [pdf], [m06-credential-pin.fig], [fig], [m06-credential-pin.pdf], [pdf], [m07-credential-qr-rfid.fig], [fig], [m07-credential-qr-rfid.pdf], [pdf], [m08-parcel-deposit.fig], [fig], [m08-parcel-deposit.pdf], [pdf], [m09-parcel-pickup.fig], [fig], [m09-parcel-pickup.pdf], [pdf], [m10-billing.fig], [fig], [m10-billing.pdf], [pdf], [m11-maintenance.fig], [fig], [m11-maintenance.pdf], [pdf], [m12-evidence.fig], [fig], [m12-evidence.pdf], [pdf], [s1-system-connected.fig], [fig], [s1-system-connected.pdf], [pdf], [s1-system-offline.fig], [fig], [s1-system-offline.pdf], [pdf], [s1-system-overdue.fig], [fig], [s1-system-overdue.pdf], [pdf], [seed.fig], [fig], [w1-office-dashboard.fig], [fig], [w1-office-dashboard.pdf], [pdf], [w2-office-lockers.fig], [fig], [w2-office-lockers.pdf], [pdf])
]

== How to read this folder

Start from the master index in `docs/README.pdf` (canonical numbering register) or the sibling README.pdf in this folder, then open the files listed above. Build and refresh every Typst README with `python3 docs/tools/build_typst_readmes.py`.

