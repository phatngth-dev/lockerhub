# PDF communication pack

`LockSys-Communication-Pack.pdf` builds from the markdown sources in `docs/` through `build_pdf.py`. Mockup pages embed the PNGs in `docs/mockup/` once the mockup phase exports them; each mockup page embeds the exported PNG from `design/mockups/screens/`.

## Toolchain

- Python 3 in an isolated venv at `/tmp/opencode/pdfvenv` (outside the repository, never committed)
- reportlab 4.5.1 (pinned at install time, 2026-12-15)
- pypdf 7.4.0 (`--check` mode only)

## Build

```bash
python3 -m venv /tmp/opencode/pdfvenv
/tmp/opencode/pdfvenv/bin/pip install "reportlab==4.5.1" "pypdf==7.4.0"
/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py
```

## Check

```bash
/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check
```

Expected output ends with PASS when all conditions hold: page count above zero, headings LockSys / Contents / Mockup frames present in extracted text, and `images=36` (36 frames from `design/mockups/screens/`).

## Current state note

The rebuild produced 95 pages with headings PASS and images=36 (verified by `build_pdf.py --check`, pages=95). Mockup frames render natively in OpenPencil through the headless CLI (`design/source/build_design.py`, `design/source/main.py`, and the modular `design/source/pages/` builders with `helpers.py` and `kit.py`); each mockup page embeds the exported PNG from `design/mockups/screens/`.

Sources are fixed in the `SECTIONS` list inside `build_pdf.py`. A missing source file fails the build on purpose.
