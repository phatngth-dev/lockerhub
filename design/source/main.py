#!/usr/bin/env python3
"""Build the LockSys design pack natively with the OpenPencil CLI.

Build order lives in pages/__init__.py. This module mirrors the taphoa-pos-dev3
main.js role: import each page builder, render it through OpenPencil, export
PNG/PDF, merge the 36-page pack PDF, and merge audience decks.

Design system: Material 3 across office web, kiosk, operator, recipient, and
API documentation surfaces. CLI keeps terminal conventions. Tokens and Context7
and Firecrawl retrieval dates are recorded in design/docs/design-system.md and
design/docs/m3/.
"""
import importlib
import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

from pages import DECKS, PAGE_MODULES

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
FIG_OUT = HERE / "frames"
SCREEN_OUT = ROOT / "design" / "mockups" / "screens"
PAGE_OUT = ROOT / "design" / "mockups" / "pages"
PDF_OUT = ROOT / "design" / "mockups"
DECK_OUT = ROOT / "design" / "presentations"
SEED = HERE / "seed.fig"
CLEAR_JS = (
    "const p = figma.currentPage; const kids = [...p.children]; "
    "kids.forEach(c => c.remove()); console.log('cleared', kids.length);"
)


def run(args, input_text=None):
    print("+", " ".join(str(a) for a in args))
    r = subprocess.run(args, capture_output=True, text=True, input=input_text)
    if r.returncode != 0:
        print(r.stdout[-3000:])
        print(r.stderr[-3000:])
        raise SystemExit(f"FAIL: {args}")
    return r.stdout


def ensure_seed():
    if SEED.exists():
        return
    with tempfile.TemporaryDirectory() as td:
        html = Path(td) / "seed.html"
        html.write_text(
            "<!doctype html><html><body style='margin:0'>"
            "<div style='width:10px;height:10px;background:#fff'></div>"
            "</body></html>"
        )
        run(["openpencil", "import", str(html), "-o", str(SEED), "-f", "fig"])


def page_builders():
    builders = []
    for name, module_name in PAGE_MODULES:
        module = importlib.import_module(f"pages.{module_name}")
        builders.append((name, module.build))
    return builders


def main():
    ensure_seed()
    for d in (FIG_OUT, SCREEN_OUT, PAGE_OUT, PDF_OUT, DECK_OUT):
        d.mkdir(parents=True, exist_ok=True)
    from pypdf import PdfReader, PdfWriter

    made = {}
    builders = page_builders()
    for name, builder in builders:
        fig = FIG_OUT / f"{name}.fig"
        shutil.copyfile(SEED, fig)
        run(["openpencil", "eval", str(fig), "--stdin", "-w"], input_text=CLEAR_JS)
        af = FIG_OUT / f"{name}.args.json"
        af.write_text(json.dumps({"jsx": builder(), "x": 0, "y": 0}))
        out = run(["openpencil", "tool", "call", "render", str(fig), "--args-file", str(af), "-w"])
        af.unlink(missing_ok=True)
        node_id = json.loads(out[out.index("{"):])["id"]
        print(name, "frame id", node_id)
        png = SCREEN_OUT / f"{name}.png"
        run(["openpencil", "export", str(fig), "-f", "png", "--node", node_id, "-o", str(png)])
        shutil.copyfile(png, PAGE_OUT / f"{name}.png")
        pdf = PDF_OUT / f"{name}.pdf"
        run(["openpencil", "export", str(fig), "-f", "pdf", "--node", node_id, "-o", str(pdf)])
        made[name] = pdf
        print(f"{name}: fig={fig.stat().st_size} png={png.stat().st_size} pdf={pdf.stat().st_size}")

    writer = PdfWriter()
    for name, _ in builders:
        with open(made[name], "rb") as fh:
            for page in PdfReader(fh).pages:
                writer.add_page(page)
    merged = PDF_OUT / "locksys-design-pack.pdf"
    with open(merged, "wb") as fh:
        writer.write(fh)
    print(f"merged {merged} pages={len(writer.pages)}")

    for deck, names in DECKS.items():
        w = PdfWriter()
        for n in names:
            with open(made[n], "rb") as fh:
                for page in PdfReader(fh).pages:
                    w.add_page(page)
        out = DECK_OUT / f"{deck}.pdf"
        with open(out, "wb") as fh:
            w.write(fh)
        print(f"deck {out} pages={len(w.pages)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
