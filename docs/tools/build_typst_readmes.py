#!/usr/bin/env python3
"""Build Typst README sources and PDFs for every folder under docs/.

Typst replaces the Markdown READMEs as the rendered presentation format:
- README.typ is the editable source (committed).
- README.pdf is the rendered output (committed).
- README.md, where present, is a short stub linking to README.typ/README.pdf
  plus a folder contents list, so existing Markdown links keep resolving.

Usage:
  python3 docs/tools/build_typst_readmes.py            Refresh + compile all Typst READMEs.
  python3 docs/tools/build_typst_readmes.py --stubs    Also (re)write README.md stubs.
  python3 docs/tools/build_typst_readmes.py --force-convert
                                                       Re-convert full Markdown READMEs to Typst
                                                       (only before stubbing; refuses stub sources).

The 7 full Markdown READMEs are converted once (docs/, 01-roles/, 03-prompts/,
05-projects/locksys/, 05-projects/locksys/11-end-to-end-system-design/, mockup/, pdf/).
After conversion README.typ is the source of truth. Generated sections inside
converted files (canonical numbering register, full phrase next-chain) live
between GENERATED markers and are refreshed on every run from data parsed out
of this repository, so counts cannot drift.

Requires: typst on PATH (verified 0.15.1). No network, no installs.
"""
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DOCS = ROOT / "docs"

PREAMBLE = """\
#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]
"""

# relpath under docs/ -> (canonical numbering label, title, purpose)
FOLDERS = {
    "": ("00 master", "Documentation Framework Entry Point",
         "Master index for the whole docs/ tree. Start here: the canonical folder numbering register, reading order per role group, framework folders, and evidence vocabulary live in this README (Typst source README.typ, rendered README.pdf)."),
    "_discovery": ("00.0", "Phase 00 Discovery Evidence Baseline",
                   "Phase 00 repository discovery outputs: repository and technology inventories, module and vertical-slice inventories, dependency map, implementation evidence, documentation audit, tooling readiness, gap analysis, and production plan. Treat this folder as frozen evidence; later phases cite it and never overwrite its evidence inline."),
    "00-framework": ("00.1", "Framework Rules",
                    "Framework rules for every document: standards register (13 rows, publisher-verified 2026-12-15), lifecycle and roles, evidence and traceability vocabulary, and document control (naming, versioning, review, approval, change log)."),
    "00-governance": ("00.2", "Program Governance Registers",
                     "Prompt-pack program governance: assumptions register (ASM-P00), risks register (R-P00), and the decision-log pointer. The canonical LockSys decision log lives in 05-projects/locksys/00-governance/decision-log.md; this folder never duplicates it."),
    "01-roles": ("01", "Roles",
                 "One guide per common software role (18 roles): owns, reads first, produces, governing standards, handoffs, and done-when gates. Entry README carries the role index and the RACI summary over the 20 templates."),
    "02-templates": ("02", "Templates",
                    "Twenty fill-in templates: srs, sad, prd, adr, test-plan, test-strategy, security-plan, devops-runbook, user-guide, admin-guide, risk-register, traceability-matrix, api-contract, data-model, ux-research-plan, release-notes, handover, meeting-record, problem-report, change-request."),
    "03-prompts": ("03", "Prompt Phrase Library",
                   "Copy-ready prompt phrases (NPR IDs, 68 canonical in by-role.md, indexed by document and by MCP/skill). The Typst README carries the full draft-review-revise-next chain for all 68 phrases until DONE."),
    "04-agents-mcp-skills": ("04", "Agents, MCP and Skills",
                            "Agent orchestration, MCP server map, skill map, and verification gates G-LINK to G-PDF. Install state of prompt-pack A-profiles is recorded in _discovery/tooling-and-agent-readiness.md."),
    "05-projects": ("05", "Projects",
                    "Project instances built with this framework. Currently one project: locksys/ (LockSys example project, 15 modules, FR-001 to FR-090)."),
    "05-projects/locksys": ("05 (project)", "LockSys Project Documentation",
                            "Full replacement documentation set for LockSys, the multi-tenant smart locker platform: governance, requirements, planning, architecture, design, development, verification, release, operations, user guides, maintenance, end-to-end system design, and 15 module files. Every module claim stays Proposed until SSSS evidence or an approved decision raises it."),
    "05-projects/locksys/00-governance": ("05.00", "LockSys Governance",
                                         "Project charter, glossary, project plan files, references, and the canonical append-only decision log."),
    "05-projects/locksys/01-requirements": ("05.01", "LockSys Requirements",
                                            "SRS (FR-001 to FR-090, NFR rows), PRD, 91 use-case index, and traceability matrix."),
    "05-projects/locksys/02-planning": ("05.02", "LockSys Planning",
                                        "Roadmap, epics, release plan, and the canonical project risk register."),
    "05-projects/locksys/03-architecture": ("05.03", "LockSys Architecture",
                                            "System architecture description (SAD), data model, security plan, and ADR index ADR-001 to ADR-015 (all Proposed)."),
    "05-projects/locksys/04-design": ("05.04", "LockSys Design",
                                      "Design tokens, screens reference for frames M1 to M12, and UX flows."),
    "05-projects/locksys/05-development": ("05.05", "LockSys Development",
                                           "API contracts and module guides. Contract claims stay Proposed while no code baseline exists."),
    "05-projects/locksys/06-verification": ("05.06", "LockSys Verification",
                                            "Test strategy and test plans. Strategy text exists; no executed product test result supports Tested status (Phase 00 evidence)."),
    "05-projects/locksys/07-release": ("05.07", "LockSys Release",
                                       "Release notes and release plan. Release claims stay Proposed."),
    "05-projects/locksys/08-operations": ("05.08", "LockSys Operations",
                                          "Runbook and support process. Detail stays Proposed; Phase 13 expands per critical failure."),
    "05-projects/locksys/09-user": ("05.09", "LockSys User Guides",
                                    "Tenant admin guide and user guide (two audiences; Phase 14 extends the set)."),
    "05-projects/locksys/10-maintenance": ("05.10", "LockSys Maintenance",
                                           "Contradiction log C-01 to C-71, known gaps, maintenance plan, requirement inventory (128 IDs), and source freeze manifest. Keep both positions for every contradiction."),
    "05-projects/locksys/11-end-to-end-system-design": ("05.11", "LockSys End-to-End System Design",
                                                        "Numbered design set 01 to 12 plus index: discovery, design systems, web office, mobile customer, mobile courier, kiosk, CLI, API and device, end-to-end architecture, security, verification, ideals anchor map. All Proposed."),
    "05-projects/locksys/modules": ("05.12", "LockSys Modules",
                                    "One file per platform module (15): tenants, facilities, assignment-engine, access-credentials, parcels, it-assets, evidence, keys, rentals, billing, maintenance, notifications, identity-users, integrations, pricing-plans."),
    "mockup": ("06", "LockSys Mockups (OpenPencil)",
               "OpenPencil screen exports built headlessly through the openpencil CLI: 12 generic frames M1 to M12 and 10 surface frames (S1, W, A, C). Editable .fig sources, PNG/PDF exports, and builders live in source/."),
    "mockup/source": ("06.1", "Mockup Sources and Builders",
                      "Editable OpenPencil .fig documents (23), per-frame PDF exports (22), and the two Python builders: build_mockups.py (M frames) and build_surface_mockups.py (S/W/A/C frames). Requires openpencil CLI on PATH and pypdf in the PDF venv."),
    "pdf": ("07", "PDF Communication Pack",
            "Team communication pack: LockSys-Communication-Pack.pdf built by build_pdf.py (reportlab in /tmp/opencode/pdfvenv) from docs/ sources plus mockup PNGs, with --check verification. README sections of the pack now source from the Typst README.pdf files; run build_typst_readmes.py before build_pdf.py."),
    "superpowers": ("08", "Superpowers Planning Records",
                    "Framework planning records: design spec (specs/) and build plan (plans/), both 2026-12-15. Decision provenance for the canonical decision log; keep unchanged as historical record."),
    "superpowers/plans": ("08.1", "Superpowers Plans",
                          "Framework build plan record (2026-12-15)."),
    "superpowers/specs": ("08.2", "Superpowers Specs",
                          "Multi-role documentation framework design spec (2026-12-15); Section 16 is the decision source cited by the canonical decision log."),
    "tools": ("09", "Documentation Tools",
              "Gate checker check_docs.py (G-LINK, G-PHRASE, G-ID-COVER, G-STANDARDS, G-TRACE, G-PROSE manual, G-MOCKUP, G-PDF) and build_typst_readmes.py, the Typst README builder."),
}

# Folders whose full Markdown README is converted to Typst exactly once.
EXISTING_MD = [
    "",
    "01-roles",
    "03-prompts",
    "05-projects/locksys",
    "05-projects/locksys/11-end-to-end-system-design",
    "mockup",
    "pdf",
]

TOP_NUMBERING = [
    ("00.0", "_discovery/", "Phase 00 evidence baseline (read first; frozen evidence)"),
    ("00.1", "00-framework/", "Framework rules (tier-00 foundation 1; original number 00 kept)"),
    ("00.2", "00-governance/", "Program registers (tier-00 foundation 2; resolves the duplicate 00)"),
    ("01", "01-roles/", "Role guides (18 roles)"),
    ("02", "02-templates/", "Fill-in templates (20)"),
    ("03", "03-prompts/", "Prompt phrases NPR (68 canonical)"),
    ("04", "04-agents-mcp-skills/", "Orchestration, MCP map, skill map, verification gates"),
    ("05", "05-projects/", "Project instances; LockSys example project under 05-projects/locksys/"),
    ("06", "mockup/", "Visual assets: OpenPencil frames M1-M12 and S/W/A/C surfaces (canonical 06; path unnumbered)"),
    ("07", "pdf/", "PDF communication pack build (canonical 07; path unnumbered)"),
    ("08", "superpowers/", "Planning records: specs/ and plans/ (canonical 08; path unnumbered)"),
    ("09", "tools/", "Documentation tooling: gate checker and Typst builder (canonical 09; path unnumbered)"),
]

LOCKSYS_NUMBERING = [
    ("05.00", "00-governance/", "Charter, glossary, plans, canonical decision log"),
    ("05.01", "01-requirements/", "SRS (90 FR), PRD, use cases, traceability matrix"),
    ("05.02", "02-planning/", "Roadmap, epics, release plan, risk register"),
    ("05.03", "03-architecture/", "SAD, data model, security plan, ADR index"),
    ("05.04", "04-design/", "Design tokens, screens reference, UX flows"),
    ("05.05", "05-development/", "API contracts, module guides"),
    ("05.06", "06-verification/", "Test strategy and test plans"),
    ("05.07", "07-release/", "Release notes and release plan"),
    ("05.08", "08-operations/", "Runbook, support process"),
    ("05.09", "09-user/", "Tenant admin guide, user guide"),
    ("05.10", "10-maintenance/", "Contradiction log C-01..C-71, gaps, inventory, freeze manifest"),
    ("05.11", "11-end-to-end-system-design/", "End-to-end design set 01-12 plus index"),
    ("05.12", "modules/", "15 module files (canonical 05.12; path has no number)"),
]


def esc(s: str) -> str:
    """Escape Typst markup-significant characters in plain text."""
    s = s.replace("\\", "\\\\")
    for ch in "*_`<#@[]$~^":
        s = s.replace(ch, "\\" + ch)
    return s


INLINE_RE = re.compile(
    r"(\*\*.+?\*\*|`[^`]+`|\[[^\]]*\]\([^)]+\)|\*[^*\n]+\*)"
)


def inline(s: str) -> str:
    out = []
    for part in INLINE_RE.split(s):
        if not part:
            continue
        if part.startswith("**") and part.endswith("**"):
            out.append("*" + esc(part[2:-2]) + "*")
        elif part.startswith("`"):
            out.append("`" + part.strip("`").replace("`", "") + "`")
        elif part.startswith("["):
            m = re.match(r"\[([^\]]*)\]\(([^)]+)\)", part)
            if m:
                target = m.group(2).replace("\\", "\\\\").replace('"', '\\"')
                out.append(f'#link("{target}")[{esc(m.group(1))}]')
            else:
                out.append(esc(part))
        elif part.startswith("*"):
            out.append("_" + esc(part[1:-1]) + "_")
        else:
            out.append(esc(part))
    return "".join(out)


def is_table_sep(line: str) -> bool:
    cells = [c.strip() for c in line.strip().strip("|").split("|")]
    return bool(cells) and all(re.fullmatch(r":?-{3,}:?", c or "-") for c in cells)


def cells_of(line: str):
    return [c.strip() for c in line.strip().strip("|").split("|")]


def md_to_typst_body(md: str) -> str:
    lines = md.splitlines()
    out = []
    i = 0
    in_fence = False
    fence_buf = []
    while i < len(lines):
        line = lines[i]
        i += 1
        if line.strip().startswith("```"):
            if not in_fence:
                in_fence = True
                fence_buf = []
            else:
                in_fence = False
                body = " #linebreak()\n".join(esc(x) if x else "" for x in fence_buf)
                out.append(
                    '#block(fill: luma(245), inset: 6pt, radius: 2pt)[\n'
                    '#text(font: "DejaVu Sans Mono", size: 7.5pt)[\n'
                    + (body + ("\n" if fence_buf else ""))
                    + "]\n]\n"
                )
            continue
        if in_fence:
            fence_buf.append(line.rstrip())
            continue
        stripped = line.strip()
        if not stripped:
            out.append("")
            continue
        m = re.match(r"^(#{1,6})\s+(.*)$", stripped)
        if m:
            out.append("=" * len(m.group(1)) + " " + inline(m.group(2).strip()))
            continue
        if re.fullmatch(r"-{3,}|\*{3,}", stripped):
            out.append('#line(length: 100%, stroke: 0.5pt + luma(180))')
            continue
        if stripped.startswith("|") and i < len(lines) and is_table_sep(lines[i]):
            rows = []
            header = cells_of(stripped)
            i += 1  # skip separator
            while i < len(lines) and lines[i].strip().startswith("|"):
                rows.append(cells_of(lines[i].strip()))
                i += 1
            ncols = max([len(header)] + [len(r) for r in rows] + [1])
            def fmt_row(cells, bold=False):
                cells = cells + [""] * (ncols - len(cells))
                rendered = []
                for c in cells:
                    v = inline(c)
                    if bold and c:
                        v = "*" + esc(c) + "*"
                    rendered.append("[" + v + "]")
                return ", ".join(rendered)
            parts = [f"#table(columns: {ncols}, table.header({fmt_row(header, bold=True)})"]
            parts += [fmt_row(r) for r in rows]
            table = ", ".join(parts) + ")"
            if ncols > 6:
                table = "#text(size: 6pt)[\n" + table + "\n]"
            else:
                table = "#text(size: 8.5pt)[\n" + table + "\n]"
            out.append(table)
            continue
        if stripped.startswith(">"):
            out.append(inline(stripped.lstrip(">").strip()))
            continue
        m = re.match(r"^(\s*)[-*]\s+(.*)$", line)
        if m:
            out.append(" " * len(m.group(1)) + "- " + inline(m.group(2)))
            continue
        m = re.match(r"^(\s*)\d+\.\s+(.*)$", line)
        if m:
            out.append(" " * len(m.group(1)) + "+ " + inline(m.group(2)))
            continue
        # image syntax: keep alt text only
        line = re.sub(r"!\[([^\]]*)\]\([^)]+\)", r"\1", line)
        out.append(inline(line.strip()))
    return "\n".join(out) + "\n"


def slugify(heading: str) -> str:
    s = heading.lower()
    s = re.sub(r"[^a-z0-9 _-]", "", s)
    return s.replace(" ", "-")


def phrases_section() -> str:
    canon = (DOCS / "03-prompts/by-role.md").read_text(encoding="utf-8", errors="ignore")
    phrases = []
    for m in re.finditer(r"^### (NPR-[A-Z]+-\d+) — (.+)$", canon, re.M):
        phrases.append((m.group(1), m.group(2).strip()))
    # order: appearance in by-role.md (canonical grouping), numbers ascending within role
    grouped = {}
    order = []
    for pid, title in phrases:
        role = pid.split("-")[1]
        if role not in grouped:
            grouped[role] = []
            order.append(role)
        grouped[role].append((pid, title))
    for role in grouped:
        grouped[role].sort(key=lambda x: int(x[0].split("-")[2]))
    flat = [p for role in order for p in grouped[role]]
    rows = []
    for idx, (pid, title) in enumerate(flat):
        nxt = flat[idx + 1][0] if idx + 1 < len(flat) else "DONE"
        rows.append((pid, title, nxt))
    lines = []
    lines.append("== All phrases: run draft, then review, then revise, then next, until DONE")
    lines.append("")
    lines.append(
        f"Complete next-chain over every canonical phrase in `by-role.md`: "
        f"{len(flat)} phrases, {len(order)} roles. Run a role chain in order "
        f"(001 draft, 002 review, 003 revise, 004 and above role-specific), then "
        f"move to the next role; the last phrase's next step is DONE. "
        f"Canonical phrase text lives only in `by-role.md` (indexes link, never copy)."
    )
    lines.append("")
    cells = ", ".join(
        "[*\\#*], [*ID*], [*Title*], [*Next phrase*], [*Canonical block*]"
        for _ in [0]
    )
    row_cells = []
    for n, (pid, title, nxt) in enumerate(rows, start=1):
        anchor = slugify(f"{pid} — {title}")
        row_cells.append(
            f"[{n}], [{esc(pid)}], [{esc(title)}], [{esc(nxt)}], "
            f'[#link("by-role.md#{anchor}")[' + esc(pid) + "]]"
        )
    lines.append("#text(size: 8pt)[")
    lines.append(f"#table(columns: 5, table.header({cells}), " + ", ".join(row_cells) + ")")
    lines.append("]")
    lines.append("")
    lines.append(f"Chain ends: {flat[-1][0]} next is DONE. Total phrases: {len(flat)}.")
    lines.append("")
    return "\n".join(lines)


def numbering_section(rows, heading) -> str:
    lines = [f"== {heading}", ""]
    lines.append(
        "Canonical display numbering. Folder paths on disk are unchanged, so "
        "every existing Markdown link and tool path keeps resolving; the numbers "
        "in this register are the correct numbering to cite. Duplicate and "
        "missing numbers are resolved here (tier-00 foundations 00.1/00.2; "
        "unnumbered asset folders take canonical 06-09; LockSys modules take 05.12)."
    )
    lines.append("")
    cells = []
    for num, path, role in rows:
        cells.append(f"[{esc(num)}], [{esc(path)}], [{esc(role)}]")
    lines.append("#text(size: 8.5pt)[")
    lines.append("#table(columns: 3, table.header([*Canonical*], [*Folder*], [*Role*]), "
                 + ", ".join(cells) + ")")
    lines.append("]")
    lines.append("")
    return "\n".join(lines)


def generated_block(key: str, body: str) -> str:
    return (f"// === GENERATED:{key}:START ===\n{body}\n"
            f"// === GENERATED:{key}:END ===")


def refresh_generated(text: str, sections: dict) -> str:
    for key, body in sections.items():
        block = generated_block(key, body)
        pat = re.compile(
            r"// === GENERATED:" + re.escape(key) + r":START ===.*?// === GENERATED:"
            + re.escape(key) + r":END ===", re.S)
        if pat.search(text):
            text = pat.sub(block, text, count=1)
        else:
            text = text.rstrip() + "\n\n" + block + "\n"
    return text


def generated_sections_for(rel: str) -> dict:
    if rel == "":
        return {"NUMBERING": numbering_section(TOP_NUMBERING, "Canonical folder numbering (correct numbering register)")}
    if rel == "03-prompts":
        return {"PHRASES": phrases_section()}
    if rel == "05-projects/locksys":
        return {"NUMBERING": numbering_section(LOCKSYS_NUMBERING, "Canonical LockSys folder numbering (correct numbering register)")}
    return {}


def folder_listing(folder: Path):
    entries = []
    for p in sorted(folder.iterdir(), key=lambda x: (x.is_file(), x.name.lower())):
        if p.name == "__pycache__":
            continue
        entries.append(p)
    return entries


def generated_folder_typ(rel: str) -> str:
    label, title, purpose = FOLDERS[rel]
    folder = DOCS / rel
    lines = [PREAMBLE.rstrip(), "", f"= {esc(title)}", ""]
    lines.append(f"Canonical numbering: {esc(label)}. Folder: `docs/{rel}/`.")
    lines.append("")
    lines.append(inline(purpose))
    lines.append("")
    lines.append("== Contents")
    lines.append("")
    names = []
    for p in folder_listing(folder):
        kind = "folder" if p.is_dir() else p.suffix.lstrip(".") or "file"
        names.append(f"[{esc(p.name)}], [{esc(kind)}]")
    lines.append("#text(size: 8.5pt)[")
    lines.append("#table(columns: 2, table.header([*Name*], [*Type*]), "
                 + ", ".join(names) + ")")
    lines.append("]")
    lines.append("")
    lines.append("== How to read this folder")
    lines.append("")
    lines.append(
        "Start from the master index in `docs/README.pdf` (canonical numbering "
        "register) or the sibling README.pdf in this folder, then open the files "
        "listed above. Build and refresh every Typst README with "
        "`python3 docs/tools/build_typst_readmes.py`.")
    lines.append("")
    sections = generated_sections_for(rel)
    for key, body in sections.items():
        lines.append(generated_block(key, body))
    return "\n".join(lines) + "\n"


def stub_md(rel: str) -> str:
    label, title, purpose = FOLDERS[rel]
    folder = DOCS / rel
    lines = [f"# {title}", ""]
    lines.append(
        "> This README is rendered with Typst. Editable source: "
        "[README.typ](README.typ). Rendered file: [README.pdf](README.pdf). "
        "Rebuild both with `python3 docs/tools/build_typst_readmes.py` (Typst on PATH). "
        "This Markdown file stays as the link target and contents list.")
    lines.append("")
    lines.append(purpose)
    lines.append("")
    lines.append("## Folder contents")
    lines.append("")
    for p in folder_listing(folder):
        if p.is_dir():
            lines.append(f"- [{p.name}/]({p.name}/)")
        elif p.name != "README.md":
            lines.append(f"- [{p.name}]({p.name})")
    lines.append("")
    if rel == "":
        lines.append("## Canonical numberings")
        lines.append("")
        lines.append("| Canonical | Folder |")
        lines.append("|---|---|")
        for num, path, _role in TOP_NUMBERING:
            lines.append(f"| {num} | [{path}]({path}) |")
        lines.append("")
    if rel == "05-projects/locksys":
        lines.append("## Canonical LockSys numberings")
        lines.append("")
        lines.append("| Canonical | Folder |")
        lines.append("|---|---|")
        for num, path, _role in LOCKSYS_NUMBERING:
            lines.append(f"| {num} | [{path}]({path}) |")
        lines.append("")
    return "\n".join(lines) + "\n"


def ensure_typ(rel: str, force_convert: bool) -> Path:
    folder = DOCS / rel
    typ_path = folder / "README.typ"
    md_path = folder / "README.md"
    sections = generated_sections_for(rel)
    if typ_path.exists() and not force_convert:
        text = typ_path.read_text(encoding="utf-8", errors="ignore")
        text = refresh_generated(text, sections)
        typ_path.write_text(text, encoding="utf-8")
        return typ_path
    if rel in EXISTING_MD:
        if not md_path.exists():
            raise SystemExit(f"FAIL missing Markdown README source: {md_path}")
        md_text = md_path.read_text(encoding="utf-8", errors="ignore")
        if "rendered with Typst. Editable source" in md_text and typ_path.exists():
            raise SystemExit(
                f"FAIL {md_path} is a Typst stub; not reconverting. "
                "Remove the stub clash or drop --force-convert.")
        body = md_to_typst_body(md_text)
        text = PREAMBLE + "\n" + body
        text = refresh_generated(text, sections)
        typ_path.write_text(text, encoding="utf-8")
        return typ_path
    typ_path.write_text(generated_folder_typ(rel), encoding="utf-8")
    return typ_path


def main() -> int:
    args = set(sys.argv[1:])
    force_convert = "--force-convert" in args
    stubs = "--stubs" in args
    if subprocess.run(["typst", "--version"], capture_output=True).returncode != 0:
        print("FAIL typst not on PATH")
        return 1
    dirs = sorted({""} | {str(p.relative_to(DOCS)) for p in DOCS.rglob("*") if p.is_dir() and "__pycache__" not in p.parts})
    # every directory under docs/ gets a Typst README; data must cover all of them
    missing_data = [d for d in dirs if d not in FOLDERS]
    if missing_data:
        print(f"FAIL folder data missing for: {missing_data}")
        return 1
    # Phase 1: convert the full Markdown READMEs to Typst BEFORE any stub
    # overwrites them; generated folder Typst files fall through to phase 2.
    for rel in EXISTING_MD:
        ensure_typ(rel, force_convert)
    if stubs:
        for rel in dirs:
            (DOCS / rel / "README.md").write_text(stub_md(rel), encoding="utf-8")
        print(f"STUBS written: {len(dirs)} README.md stubs")
        # stubs changed folder listings; drop generated typ files so phase 2
        # regenerates their contents tables (converted typ files keep content).
        for rel in dirs:
            if rel not in EXISTING_MD:
                (DOCS / rel / "README.typ").unlink(missing_ok=True)
    failures = []
    for rel in dirs:
        typ_path = ensure_typ(rel, force_convert)
        pdf_path = typ_path.with_suffix(".pdf")
        proc = subprocess.run(
            ["typst", "compile", str(typ_path), str(pdf_path)],
            capture_output=True, text=True)
        if proc.returncode != 0:
            failures.append(rel or ".")
            print(f"TYPST-README FAIL {rel or '.'}: {proc.stderr.strip()[:400]}")
        else:
            print(f"TYPST-README PASS {rel or '.'} pdf={pdf_path} bytes={pdf_path.stat().st_size}")
    print(f"SUMMARY folders={len(dirs)} failures={failures}")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
