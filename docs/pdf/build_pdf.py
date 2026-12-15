#!/usr/bin/env python3
"""Build the LockSys communication pack PDF from docs/ markdown + mockup PNGs.

Usage:
  python3 build_pdf.py           Build LockSys-Communication-Pack.pdf next to this script.
  python3 build_pdf.py --check   Verify the built PDF: pages, headings, mockup images.

Toolchain: reportlab (pinned in README.md) inside an isolated venv, plus pypdf for --check.
Section sources are fixed below. A missing source file fails the build loudly.
Mockup pages embed docs/mockup/m01..m12 PNGs when present. When a PNG is absent,
the page carries the frame specification from screens-reference.md instead and
--check reports the shortfall as images=<found> with FAIL.
"""
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
DOCS = HERE.parent
OUT = HERE / "LockSys-Communication-Pack.pdf"

# (pack title, source markdown relative to docs/)
SECTIONS = [
    ("How to use this pack", "README.md"),
    ("Standards register (summary)", "00-framework/standards-register.md"),
    ("Roles index (summary)", "01-roles/README.md"),
    ("LockSys project entry", "05-projects/locksys/README.md"),
    ("Project charter (summary)", "05-projects/locksys/00-governance/project-charter.md"),
    ("System architecture description (summary)", "05-projects/locksys/03-architecture/sad.md"),
    ("Requirements summary (SRS)", "05-projects/locksys/01-requirements/srs.md"),
    ("Delivery roadmap", "05-projects/locksys/02-planning/roadmap.md"),
    ("Known gaps and evidence notes", "05-projects/locksys/10-maintenance/known-gaps.md"),
    ("End-to-end system design", "05-projects/locksys/11-end-to-end-system-design/README.md"),
    ("API and device design", "05-projects/locksys/11-end-to-end-system-design/08-api-device-design.md"),
    ("Frozen archive anchor map", "05-projects/locksys/11-end-to-end-system-design/12-ideals-anchor-map.md"),
]

MOCKUP_DIR = DOCS / "mockup"
SURFACE_PNGS = [
    "s1-system-connected.png", "s1-system-offline.png", "s1-system-overdue.png",
    "w1-office-dashboard.png", "w2-office-lockers.png",
    "a1-home.png", "a2-rental.png", "a3-wallet.png", "a4-courier-deposit.png",
    "c1-cli-terminal.png",
]
FRAME_PNGS = [
    "m01-dashboard.png", "m02-locker-map.png", "m03-rental-web.png",
    "m04-rental-kiosk.png", "m05-rental-mobile.png", "m06-credential-pin.png",
    "m07-credential-qr-rfid.png", "m08-parcel-deposit.png", "m09-parcel-pickup.png",
    "m10-billing.png", "m11-maintenance.png", "m12-evidence.png",
]
SCREENS_REF = DOCS / "05-projects/locksys/04-design/screens-reference.md"


def md_lines(path: Path, limit: int = 220) -> list[str]:
    """Return cleaned body lines from a markdown file: headings, bullets, table rows as text."""
    out = []
    in_fence = False
    for raw in path.read_text(encoding="utf-8", errors="ignore").splitlines():
        line = raw.rstrip()
        if line.startswith("```"):
            in_fence = not in_fence
            continue
        if in_fence:
            continue
        s = line.strip()
        if not s:
            continue
        if set(s) <= set("|-: "):
            continue
        s = re.sub(r"!\[[^\]]*\]\([^)]*\)", "", s)
        s = re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", s)
        s = s.strip("#").strip()
        s = s.replace("**", "").replace("`", "")
        if s.startswith("|"):
            s = " | ".join(c.strip() for c in s.strip("|").split("|"))
        out.append(s)
        if len(out) >= limit:
            break
    return out


def frame_specs() -> dict[str, str]:
    """Map frame index (1..12) to its screens-reference table row text."""
    specs: dict[str, str] = {}
    if not SCREENS_REF.exists():
        return specs
    for line in SCREENS_REF.read_text(encoding="utf-8", errors="ignore").splitlines():
        m = re.search(r"\bM(\d{1,2})\b", line)
        if m and line.strip().startswith("|"):
            row = " | ".join(c.strip() for c in line.strip().strip("|").split("|"))
            specs[int(m.group(1))] = re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", row)
    return specs


def build() -> Path:
    from reportlab.lib.pagesizes import A4
    from reportlab.lib.units import mm
    from reportlab.lib.styles import getSampleStyleSheet
    from reportlab.platypus import (SimpleDocTemplate, Paragraph, Spacer,
                                    PageBreak, Image, KeepTogether)
    from reportlab.lib.enums import TA_CENTER

    missing = [src for _, src in SECTIONS if not (DOCS / src).exists()]
    if missing:
        raise SystemExit(f"FAIL missing section sources: {missing}")

    styles = getSampleStyleSheet()
    title_style = styles["Title"]
    h1 = styles["Heading1"]
    body = styles["BodyText"]
    center = styles["BodyText"]
    center.alignment = TA_CENTER

    doc = SimpleDocTemplate(str(OUT), pagesize=A4,
                            leftMargin=18 * mm, rightMargin=18 * mm,
                            topMargin=16 * mm, bottomMargin=16 * mm,
                            title="LockSys Communication Pack",
                            author="LockerHub documentation framework")
    story = []
    story.append(Spacer(1, 60 * mm))
    story.append(Paragraph("LockSys", title_style))
    story.append(Paragraph("Enterprise Smart Locker Platform", h1))
    story.append(Spacer(1, 8 * mm))
    story.append(Paragraph("Communication pack built from the multi-role documentation framework in docs/.", center))
    story.append(Paragraph("Sources: legacy locker code (dated evidence) and the frozen specification set.", center))
    story.append(PageBreak())

    story.append(Paragraph("Contents", h1))
    for title, _ in SECTIONS:
        story.append(Paragraph(title, body))
    story.append(Paragraph("Mockup frames M1 to M12", body))
    story.append(PageBreak())

    specs = frame_specs()
    all_frames = FRAME_PNGS + SURFACE_PNGS
    for title, src in SECTIONS:
        story.append(Paragraph(title, h1))
        for line in md_lines(DOCS / src):
            safe = (line.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;"))
            story.append(Paragraph(safe, body))
            story.append(Spacer(1, 1.2 * mm))
        story.append(PageBreak())

    story.append(Paragraph("Mockup frames", h1))
    for i, name in enumerate(all_frames, start=1):
        story.append(Paragraph(f"M{i} — {name}", h1))
        spec = specs.get(i, "")
        if spec:
            story.append(Paragraph(spec.replace("&", "&amp;").replace("<", "&lt;"), body))
        png = MOCKUP_DIR / name
        if png.exists():
            story.append(Image(str(png), width=170 * mm, height=110 * mm))
        else:
            story.append(Paragraph(
                f"Mockup image pending: {name} has not been exported from OpenPencil yet. "
                "Start the OpenPencil desktop app, open a document, then run Task 13 exports "
                "and rebuild this pack.", body))
        story.append(Spacer(1, 4 * mm))
        story.append(PageBreak())

    doc.build(story)
    return OUT


def check() -> int:
    from pypdf import PdfReader

    if not OUT.exists():
        print("FAIL pdf missing:", OUT)
        return 1
    reader = PdfReader(str(OUT))
    pages = len(reader.pages)
    text = "\n".join((p.extract_text() or "") for p in reader.pages)
    headings_ok = "LockSys" in text and "Mockup frames" in text and "Contents" in text
    found = sum(1 for n in FRAME_PNGS + SURFACE_PNGS if (MOCKUP_DIR / n).exists())
    print(f"pages={pages}")
    print(f"headings={'PASS' if headings_ok else 'FAIL'}")
    print(f"images={found}")
    ok = pages > 0 and headings_ok and found == len(FRAME_PNGS + SURFACE_PNGS)
    print("PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    if "--check" in sys.argv:
        raise SystemExit(check())
    built = build()
    print(f"built {built} ({built.stat().st_size} bytes)")
