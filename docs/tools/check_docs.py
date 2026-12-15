#!/usr/bin/env python3
"""Gate checker for the docs/ tree. Prints one PASS/FAIL/SKIP line per gate.

Usage: python3 docs/tools/check_docs.py   (exit 1 if any gate FAILs)
Gates: G-LINK, G-TRACE, G-ID-COVER, G-PHRASE, G-STANDARDS, G-PROSE, G-MOCKUP, G-PDF
G-PROSE is a manual stop-slop pass recorded in the plan file; this script reports SKIP.
G-PDF requires the built PDF plus all 24 design PNGs; full content check lives in docs/pdf/build_pdf.py --check.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DOCS = ROOT / "docs"
LOCKSYS = DOCS / "05-projects/locksys"
results = []


def report(gate, ok, detail):
    status = "PASS" if ok else "FAIL"
    results.append((gate, ok))
    print(f"{gate}: {status} ({detail})")


def read(p):
    return p.read_text(encoding="utf-8", errors="ignore") if p.exists() else ""


def gate_link():
    bad = []
    checked = 0
    scan_roots = [DOCS, ROOT / "design", ROOT / "_handoffs"]
    for md in [m for r in scan_roots for m in r.rglob("*.md")]:
        for target in re.findall(r"\]\(([^)]+)\)", read(md)):
            t = target.strip().split("#")[0].strip()
            if not t or t.startswith(("http://", "https://", "mailto:")):
                continue
            checked += 1
            if not (md.parent / t).exists():
                bad.append(f"{md.relative_to(ROOT)} -> {target}")
    report("G-LINK", not bad, f"{checked} links checked" + ("" if not bad else f", broken: {bad[:8]}"))


def gate_phrase():
    canon = DOCS / "03-prompts/by-role.md"
    idx1 = DOCS / "03-prompts/by-document.md"
    idx2 = DOCS / "03-prompts/by-mcp-skill.md"
    c = len(re.findall(r"^### NPR-", read(canon), re.M))
    i1 = len(set(re.findall(r"NPR-[A-Z]+-\d+", read(idx1))))
    i2 = len(set(re.findall(r"NPR-[A-Z]+-\d+", read(idx2))))
    dup = bool(re.search(r"^### NPR-", read(idx1) + read(idx2), re.M))
    per_role = {}
    for code in re.findall(r"^### NPR-([A-Z]+)-", read(canon), re.M):
        per_role[code] = per_role.get(code, 0) + 1
    min_roles = sum(1 for v in per_role.values() if v >= 3)
    ok = 60 <= c <= 75 and i1 == c and i2 == c and not dup and len(per_role) >= 18 and min_roles == len(per_role)
    report("G-PHRASE", ok, f"canonical={c} indexes={i1}/{i2} roles={len(per_role)} roles>=3={min_roles} dup_blocks={dup}")


def gate_id_cover():
    inv = read(LOCKSYS / "10-maintenance/requirement-inventory.md")
    ids = sorted(set(re.findall(r"\bFR-\d{3}\b", inv)) | set(re.findall(r"\bNFR-\d{3}\b", inv)))
    corpus = read(LOCKSYS / "01-requirements/srs.md") + read(LOCKSYS / "10-maintenance/contradiction-log.md")
    for m in sorted((LOCKSYS / "modules").glob("*.md")):
        corpus += read(m)
    missing = [i for i in ids if i not in corpus]
    report("G-ID-COVER", not missing and len(ids) >= 120, f"{len(ids)} IDs in inventory, missing={missing[:10]}")


def gate_standards():
    reg = read(DOCS / "00-framework/standards-register.md")
    rows = [l for l in reg.splitlines()
            if re.match(r"\| (ISO|IEEE|WCAG)", l) and "https://" in l and "2026-" in l]
    report("G-STANDARDS", len(rows) >= 13, f"{len(rows)} register rows with URL+date")


def gate_trace():
    tm = read(LOCKSYS / "01-requirements/traceability-matrix.md")
    srs = read(LOCKSYS / "01-requirements/srs.md")
    rows = []
    for line in tm.splitlines():
        m = re.match(r"\| (FR-\d+) \| ([^|]+) \|", line)
        if m:
            rows.append((m.group(1), m.group(2).strip()))
    fails = []
    for fr, mod in rows:
        modfile = LOCKSYS / "modules" / mod if mod.endswith(".md") else LOCKSYS / "modules" / f"{mod}.md"
        if not modfile.exists():
            # module column may hold display names; fall back to any module file containing the FR
            found = any(fr in read(p) for p in (LOCKSYS / "modules").glob("*.md"))
            if not found:
                fails.append(f"{fr}: no module file")
                continue
        else:
            if fr not in read(modfile):
                fails.append(f"{fr}: not in {modfile.name}")
        if fr not in srs:
            fails.append(f"{fr}: not in SRS")
        hook = f"TH-{fr}"
        if not any(hook in read(p) for p in (LOCKSYS / "modules").glob("*.md")):
            fails.append(f"{fr}: hook {hook} missing")
    report("G-TRACE", rows and not fails, f"{len(rows)} rows sampled all, fails={fails[:8]}")



def gate_frontmatter():
    # YAML-front-matter regime applies to phase deliverable folders; templates,
    # role guides, framework pages, and historical records use body headers
    # (exemption register in docs/00-framework/document-control.md).
    roots = ["docs/00-governance", "docs/01-product", "docs/02-business-analysis",
             "docs/03-domain", "docs/04-requirements", "docs/05-architecture",
             "docs/07-data", "docs/08-interfaces", "docs/09-hardware",
             "docs/11-application-engineering", "docs/12-security",
             "docs/13-privacy-compliance", "docs/14-quality",
             "docs/15-platform-operations", "docs/16-commercial",
             "docs/18-support", "docs/19-user-guides", "docs/20-release-maintenance",
             "docs/_audit", "design/docs", "_handoffs"]
    missing = []
    total = 0
    for r in roots:
        for md in sorted((ROOT / r).rglob("*.md")):
            if md.name == "README.md":
                continue
            total += 1
            head = read(md).lstrip()
            if not head.startswith("---"):
                missing.append(str(md.relative_to(ROOT)))
    report("G-FRONTMATTER", not missing, f"{total} files checked, missing={missing[:8]}")


def gate_mockup():
    pngs = sorted((ROOT / "design/mockups/screens").glob("*.png"))
    pdf = ROOT / "design/mockups/locksys-design-pack.pdf"
    ok = len(pngs) == 24 and pdf.exists() and pdf.stat().st_size > 1000
    report("G-MOCKUP", ok, f"pngs={len(pngs)} vector_pdf={'yes' if pdf.exists() else 'no'}")


def gate_pdf():
    pdf = DOCS / "pdf/LockSys-Communication-Pack.pdf"
    images = len(list((ROOT / "design/mockups/screens").glob("*.png")))
    ok = pdf.exists() and pdf.stat().st_size > 10000 and images == 24
    report("G-PDF", ok, f"size={pdf.stat().st_size if pdf.exists() else 0} images={images}")


def main():
    gate_link()
    gate_phrase()
    gate_id_cover()
    gate_standards()
    gate_trace()
    print("G-PROSE: SKIP (manual stop-slop pass, recorded in plan Verification record)")
    gate_mockup()
    gate_frontmatter()
    gate_pdf()
    failed = [g for g, ok in results if not ok]
    print("OVERALL:", "FAIL " + ",".join(failed) if failed else "PASS (G-PROSE manual)")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
