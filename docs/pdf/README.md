# PDF communication pack

`LockSys-Communication-Pack.pdf` builds from the markdown sources in `docs/` through `build_pdf.py`. Mockup pages embed the PNGs in `docs/mockup/` once the mockup phase exports them; until then each mockup page carries its frame specification and a pending-export note.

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

Expected output ends with PASS when all conditions hold: page count above zero, headings LockSys / Contents / Mockup frames present in extracted text, and `images=12` (one PNG per mandatory mockup frame M1 to M12).

## Current state note

The 2026-12-15 build produced 49 pages with headings PASS and images=12. Mockup frames M1 to M12 render natively in OpenPencil through the headless CLI (`docs/mockup/source/build_mockups.py`); each mockup page in this pack embeds the exported PNG and its frame specification from `05-projects/locksys/04-design/screens-reference.md`.

Sources are fixed in the `SECTIONS` list inside `build_pdf.py`. A missing source file fails the build on purpose.
