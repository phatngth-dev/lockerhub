#!/usr/bin/env python3
"""Convert Phase 06 Markdown deliverables to Typst chapters.

Reads docs/_discovery/*.md, docs/00-governance/*.md and
_handoffs/PHASE-00-handoff.md from the repository root and writes
typst/phase06/chapters/*.typ. Run from the repository root:
    python3 typst/phase06/convert_phase06.py
Then compile:
    typst compile typst/phase06/main.typ typst/phase06/Phase06-Architecture-ADRs.pdf
"""
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / "typst" / "phase06" / "chapters"

CHAPTERS = [
    ("c01", "docs/05-architecture/architecture-description.md"),
    ("c02", "docs/05-architecture/system-context.md"),
    ("c03", "docs/05-architecture/container-architecture.md"),
    ("c04", "docs/05-architecture/component-architecture.md"),
    ("c05", "docs/05-architecture/deployment-architecture.md"),
    ("c06", "docs/05-architecture/module-and-dependency-rules.md"),
    ("c07", "docs/05-architecture/integration-and-trust-boundaries.md"),
    ("c08", "docs/05-architecture/quality-attribute-scenarios.md"),
    ("c09", "docs/05-architecture/architecture-decisions/ADR-016-runtime-lifecycle.md"),
    ("c10", "docs/05-architecture/architecture-decisions/ADR-017-web-pwa-channels.md"),
    ("c11", "docs/05-architecture/architecture-decisions/ADR-018-hosting-platform.md"),
    ("c12", "docs/05-architecture/architecture-decisions/ADR-019-modular-monolith.md"),
    ("c13", "docs/05-architecture/architecture-decisions/ADR-020-messaging-topology.md"),
    ("c14", "docs/05-architecture/architecture-decisions/ADR-021-multitenancy-rls.md"),
    ("c15", "docs/05-architecture/architecture-decisions/ADR-022-device-protocol.md"),
    ("c16", "docs/05-architecture/architecture-decisions/ADR-023-identity-authentication.md"),
    ("c17", "docs/05-architecture/architecture-decisions/ADR-024-data-retention.md"),
    ("c18", "docs/05-architecture/architecture-decisions/ADR-025-service-extraction-criteria.md"),
    ("c19", "_handoffs/PHASE-06-handoff.md"),
]

SPECIALS = "\\#$@<>*_`~^"


def esc(text):
    out = []
    for ch in text:
        if ch in SPECIALS:
            out.append("\\" + ch)
        elif ch == "[":
            out.append("\\[")
        elif ch == "]":
            out.append("\\]")
        else:
            out.append(ch)
    return "".join(out)


def inline(text):
    store = []

    def protect(rendered):
        store.append(rendered)
        return "\ue000%d\ue001" % (len(store) - 1)

    # code spans first
    def code_sub(m):
        content = m.group(1).replace("`", "'").replace("\n", " ")
        return protect("`" + content + "`")

    text = re.sub(r"`([^`\n]+)`", code_sub, text)
    # images -> alt text
    text = re.sub(r"!\[([^\]]*)\]\([^)]*\)", r"\1", text)
    # external links -> typst link, internal links -> link text only
    def link_sub(m):
        label, url = m.group(1), m.group(2).strip()
        label_r = esc(label)
        if url.startswith(("http://", "https://")):
            return protect('#link("%s")[%s]' % (url.replace('"', "%22"), label_r))
        return label_r

    text = re.sub(r"\[([^\]]+)\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)", link_sub, text)
    # autolinks
    def auto_sub(m):
        url = m.group(1)
        return protect('#link("%s")[%s]' % (url, esc(url)))
    text = re.sub(r"<((?:https?://)[^>\s]+)>", auto_sub, text)
    # strip stray html tags
    text = re.sub(r"</?[a-zA-Z][^>]*>", " ", text)
    # bold
    text = re.sub(r"\*\*([^*]+)\*\*", lambda m: "*" + esc(m.group(1)) + "*", text)
    text = re.sub(r"__([^_]+)__", lambda m: "*" + esc(m.group(1)) + "*", text)
    # italic with asterisks (single)
    text = re.sub(r"(?<![\w*])\*([^*\n]+)\*(?![\w*])", lambda m: "_" + esc(m.group(1)) + "_", text)
    # italic with underscores (word-bounded pairs)
    text = re.sub(r"(?<![\w])_([^_\n]+)_(?![\w])", lambda m: "_" + esc(m.group(1)) + "_", text)
    text = esc(text)
    # restore protected segments
    def restore(m):
        return store[int(m.group(1))]
    text = re.sub("\ue000(\\d+)\ue001", restore, text)
    return text


def plain(text):
    text = re.sub(r"!\[([^\]]*)\]\([^)]*\)", r"\1", text)
    text = re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", text)
    text = re.sub(r"`([^`]*)`", r"\1", text)
    text = text.replace("**", "").replace("__", "")
    text = re.sub(r"</?[a-zA-Z][^>]*>", " ", text)
    return esc(text.strip())


def split_row(line):
    cells, cur, in_code, prev = [], [], False, ""
    s = line.strip()
    if s.startswith("|"):
        s = s[1:]
    if s.endswith("|") and not s.endswith("\\|"):
        s = s[:-1]
    for ch in s:
        if ch == "`" and prev != "\\":
            in_code = not in_code
            cur.append(ch)
        elif ch == "|" and not in_code and prev != "\\":
            cells.append("".join(cur).strip())
            cur = []
        else:
            cur.append(ch)
        prev = ch
    cells.append("".join(cur).strip())
    return [c.replace("\\|", "|") for c in cells]


def is_separator(line):
    cells = split_row(line)
    return bool(cells) and all(re.fullmatch(r":?-{3,}:?", c or "-") for c in cells)


def convert_table(lines, i):
    header = split_row(lines[i])
    i += 1
    if i < len(lines) and is_separator(lines[i]):
        i += 1
    rows = []
    while i < len(lines) and lines[i].strip().startswith("|"):
        rows.append(split_row(lines[i]))
        i += 1
    n = len(header)
    header_cells = ", ".join("[*%s*]" % plain(c) for c in header)
    body = []
    for r in rows:
        r = (r + [""] * n)[:n]
        body.extend("[%s]" % inline(c) for c in r)
    cols = ", ".join(["1fr"] * n)
    parts = ", ".join(["table.header(%s)" % header_cells] + body) if body else "table.header(%s)" % header_cells
    block = (
        '#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (%s), align: (left,) * %d, stroke: 0.4pt + luma(190), inset: 4pt, %s)]]'
        % (cols, 1, parts)
    )
    return block, i


def convert_body(body_lines):
    out = []
    i = 0
    in_fence = False
    fence_buf = []
    while i < len(body_lines):
        line = body_lines[i]
        stripped = line.strip()
        if stripped.startswith("```"):
            if in_fence:
                block = ('#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)'
                         '[#text(size: 8.5pt)[#raw(%s, block: true)]]') % json.dumps("\n".join(fence_buf))
                out.append(block)
                fence_buf = []
                in_fence = False
            else:
                in_fence = True
            i += 1
            continue
        if in_fence:
            fence_buf.append(line)
            i += 1
            continue
        m = re.match(r"^(#{1,4})\s+(.*)$", line)
        if m:
            level = len(m.group(1))
            out.append("=" * level + " " + plain(m.group(2)))
            i += 1
            continue
        if stripped and set(stripped) <= set("-* ") and len(stripped) >= 3 and i + 1 < len(body_lines) and not body_lines[i + 1].strip().startswith("|"):
            # horizontal rule (avoid eating a list item): only --- or *** alone
            if re.fullmatch(r"(-{3,}|\*{3,})", stripped):
                out.append('#line(length: 100%, stroke: 0.5pt + luma(180))')
                i += 1
                continue
        if stripped.startswith("|") and i + 1 < len(body_lines) and is_separator(body_lines[i + 1]):
            block, i = convert_table(body_lines, i)
            out.append(block)
            continue
        if stripped.startswith(">"):
            text = re.sub(r"^>\s?", "", stripped).strip()
            if text:
                out.append("#pad(left: 8pt)[_" + inline(text) + "_]")
            i += 1
            continue
        lst = re.match(r"^(\s*)([-*+]|\d+[.)])\s+(.*)$", line)
        if lst and not re.fullmatch(r"(-{3,})", stripped):
            indent, marker, content = lst.group(1), lst.group(2), lst.group(3)
            if marker in ("-", "*", "+"):
                out.append("%s- %s" % (indent, inline(content)))
            else:
                out.append("%s+ %s" % (indent, inline(content)))
            i += 1
            continue
        if stripped == "":
            out.append("")
            i += 1
            continue
        out.append(inline(line))
        i += 1
    if in_fence and fence_buf:
        block = ('#block(above: 6pt, below: 6pt, fill: luma(245), inset: 8pt, radius: 4pt)'
                 '[#text(size: 8.5pt)[#raw(%s, block: true)]]') % json.dumps("\n".join(fence_buf))
        out.append(block)
    return "\n".join(out)


def parse_front_matter(lines):
    meta = {}
    body = lines
    if lines and lines[0].strip() == "---":
        j = 1
        nested_key = None
        while j < len(lines) and lines[j].strip() != "---":
            raw = lines[j]
            m = re.match(r"^([A-Za-z_][\w-]*):\s*(.*)$", raw)
            if m:
                nested_key = m.group(1)
                meta[nested_key] = m.group(2).strip().strip('"')
            j += 1
        body = lines[j + 1:]
    return meta, body


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    for slug, rel in CHAPTERS:
        src = ROOT / rel
        lines = src.read_text(encoding="utf-8", errors="ignore").splitlines()
        meta, body = parse_front_matter(lines)
        converted = convert_body(body)
        meta_bits = []
        for key in ("id", "owner", "status", "evidence_status"):
            if meta.get(key):
                meta_bits.append("%s: %s" % (key.replace("_", " "), meta[key]))
        commit = meta.get("repository_commit") or meta.get("source_commit") or ""
        if commit:
            meta_bits.append("baseline commit: %s" % commit)
        meta_line = ""
        if meta_bits:
            meta_line = ('#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_%s_]]\n\n'
                         % esc(" - ".join(meta_bits)))
        # insert meta line right after the first level-1 heading
        conv_lines = converted.splitlines()
        insert_at = 0
        for idx, cl in enumerate(conv_lines):
            if cl.startswith("= "):
                insert_at = idx + 1
                break
        if meta_line:
            conv_lines.insert(insert_at, "")
            conv_lines.insert(insert_at + 1, meta_line.rstrip())
        dest = OUT / ("%s-%s.typ" % (slug, src.stem))
        dest.write_text("\n".join(conv_lines) + "\n", encoding="utf-8")
        print("wrote %s (%d lines)" % (dest.relative_to(ROOT), len(conv_lines)))


if __name__ == "__main__":
    main()
