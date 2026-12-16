#!/usr/bin/env python3
"""Build the final Phase 15 PDF bundle.

Merges the numbered phase books (00-04, 06-14) plus the design pack. The Phase 15 book is excluded at issue; add only on owner direction with rebuilt page count
(Phase 05 successor) into docs/17-visual-delivery/pdf/LockSys-Documentation-Set.pdf
and copies the design pack PDF to LockSys-UX-Mockups.pdf.

Requires pypdf in the venv:
  /tmp/opencode/pdfvenv/bin/python typst/phase15/build_master_pdf.py
"""
import shutil
import sys
from pathlib import Path

from pypdf import PdfReader, PdfWriter

ROOT = Path(__file__).resolve().parents[2]
OUT_DIR = ROOT / "docs" / "17-visual-delivery" / "pdf"
BOOKS = [
    "typst/phase00/Phase00-Repository-Discovery.pdf",
    "typst/phase01/Phase01-Stakeholders-Governance.pdf",
    "typst/phase02/Phase02-Product-Business-Analysis.pdf",
    "typst/phase03/Phase03-Domain-Modeling.pdf",
    "typst/phase04/Phase04-Requirements-Traceability.pdf",
    "typst/phase05/LockSys-Design-Pack.pdf",
    "typst/phase06/Phase06-Architecture-ADRs.pdf",
    "typst/phase07/Phase07-Application-Engineering.pdf",
    "typst/phase08/Phase08-Data-Multitenancy.pdf",
    "typst/phase09/Phase09-API-CLI-Events.pdf",
    "typst/phase10/Phase10-Hardware-IoT-Offline.pdf",
    "typst/phase11/Phase11-Security-Privacy-Compliance.pdf",
    "typst/phase12/Phase12-Quality-Testing-Performance.pdf",
    "typst/phase13/Phase13-Cloud-Operations-DevSecOps.pdf",
    "typst/phase14/Phase14-Commercial-Support-Release.pdf",
]


def main():
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    writer = PdfWriter()
    for rel in BOOKS:
        path = ROOT / rel
        if not path.exists():
            raise SystemExit(f"FAIL missing book: {rel}")
        pages = PdfReader(str(path)).pages
        for page in pages:
            writer.add_page(page)
        print(f"{rel}: {len(pages)} pages")
    merged = OUT_DIR / "LockSys-Documentation-Set.pdf"
    with open(merged, "wb") as fh:
        writer.write(fh)
    print(f"merged {merged} pages={len(writer.pages)}")
    ux_src = ROOT / "design/mockups/locksys-design-pack.pdf"
    ux_dst = OUT_DIR / "LockSys-UX-Mockups.pdf"
    shutil.copyfile(ux_src, ux_dst)
    print(f"copied {ux_dst} pages={len(PdfReader(str(ux_dst)).pages)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
