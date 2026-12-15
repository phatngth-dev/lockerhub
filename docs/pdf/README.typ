#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= PDF communication pack

`LockSys-Communication-Pack.pdf` builds from the markdown sources in `docs/` through `build_pdf.py`. Mockup pages embed the PNGs in `docs/mockup/` once the mockup phase exports them; until then each mockup page carries its frame specification and a pending-export note.

== Toolchain

- Python 3 in an isolated venv at `/tmp/opencode/pdfvenv` (outside the repository, never committed)
- reportlab 4.5.1 (pinned at install time, 2026-12-15)
- pypdf 7.4.0 (`--check` mode only)

== Build

#block(fill: luma(245), inset: 6pt, radius: 2pt)[
#text(font: "DejaVu Sans Mono", size: 7.5pt)[
python3 -m venv /tmp/opencode/pdfvenv #linebreak()
/tmp/opencode/pdfvenv/bin/pip install "reportlab==4.5.1" "pypdf==7.4.0" #linebreak()
/tmp/opencode/pdfvenv/bin/python docs/pdf/build\_pdf.py
]
]


== Check

#block(fill: luma(245), inset: 6pt, radius: 2pt)[
#text(font: "DejaVu Sans Mono", size: 7.5pt)[
/tmp/opencode/pdfvenv/bin/python docs/pdf/build\_pdf.py --check
]
]


Expected output ends with PASS when all conditions hold: page count above zero, headings LockSys / Contents / Mockup frames present in extracted text, and `images=22` (12 generic M frames plus 10 surface frames).

== Current state note

The 2026-12-15 build produced 71 pages with headings PASS and images=22. Mockup frames M1 to M12 (generic set) and S1/W/A/C surface frames (end-to-end set) render natively in OpenPencil through the headless CLI (`docs/mockup/source/build_mockups.py` and `build_surface_mockups.py`); each mockup page embeds the exported PNG.

Sources are fixed in the `SECTIONS` list inside `build_pdf.py`. A missing source file fails the build on purpose.
