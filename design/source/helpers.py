"""LockSys design pack primitives and shared token palette.

Layout mirrors the taphoa-pos-dev3 split: helpers.py holds tokens and JSX
primitives, kit.py holds composed components, pages/ holds one builder per
frame, and main.py records build order and export pipeline.

The palette carries stated source values and Material 3 stand-ins until a
generated theme file replaces them. Context was verified on 2026-12-15 through
Context7 `/websites/m3_material_io` and Firecrawl `m3.material.io` pages; see
design/docs/design-system.md for the retrieval record.
"""

INK = "#111827"; BODY = "#374151"; MUT = "#6B7280"; LINE = "#E5E7EB"
PAPER = "#FFFFFF"; BG = "#F9FAFB"; PRI = "#1E40AF"; PRI_L = "#3B82F6"; PRI_D = "#1E3A8A"
OK = "#059669"; OK_BG = "#D1FAE5"; ERR = "#DC2626"; ERR_BG = "#FEE2E2"
WARN = "#D97706"; WARN_BG = "#FEF3C7"; INFO_BG = "#DBEAFE"; DARK = "#111827"
CONT = "#EFF6FF"; SURFACE = "#FFFFFF"; PAGE_BG = "#F5F5F5"

# M3 tonal stand-ins used by large-screen kiosk and state surfaces.
M3_SURFACE = "#F9FAFB"
M3_SURFACE_LOW = "#F3F4F6"
M3_SURFACE_HIGH = "#E5E7EB"
M3_PRIMARY_CONTAINER = "#DBEAFE"
M3_ON_PRIMARY_CONTAINER = "#1E3A8A"
M3_SECONDARY_CONTAINER = "#D1FAE5"
M3_TERTIARY_CONTAINER = "#F3E8FF"


def esc(s):
    return s.replace("&", "and").replace("<", "").replace(">", "").replace("{", "").replace("}", "")


def T(text, size=14, weight=400, color=BODY, align=None, w=None, name=None):
    props = f'size={{{size}}} weight={{{weight}}} color="{color}"'
    if align:
        props += f' textAlign="{align}"'
    if w:
        props += f' w="{w}"'
    if name:
        props += f' name="{name}"'
    return f"<Text {props}>{esc(text)}</Text>"


def F(children, name="Frame", w=None, h=None, bg=None, flex=None, gap=0, p=0, px=None, py=None,
      rounded=0, stroke=None, justify=None, items=None, grow=0, opacity=None):
    props = f'name="{name}"'
    if w is not None:
        props += f" w={{{w}}}" if isinstance(w, int) else f' w="{w}"'
    if h is not None:
        props += f" h={{{h}}}" if isinstance(h, int) else f' h="{h}"'
    if bg:
        props += f' bg="{bg}"'
    if flex:
        props += f' flex="{flex}"'
    if gap:
        props += f" gap={{{gap}}}"
    if p:
        props += f" p={{{p}}}"
    if px:
        props += f" px={{{px}}}"
    if py:
        props += f" py={{{py}}}"
    if rounded:
        props += f" rounded={{{rounded}}}"
    if stroke:
        props += f' stroke="{stroke}" strokeWidth={{1}}'
    if justify:
        props += f' justify="{justify}"'
    if items:
        props += f' items="{items}"'
    if grow:
        props += f" grow={{{grow}}}"
    if opacity:
        props += f" opacity={{{opacity}}}"
    return f"<Frame {props}>{children}</Frame>"


def card(inner, grow=0, p=20, w=None):
    return F(inner, flex="col", bg=PAPER, stroke=LINE, rounded=8, p=p, grow=grow, w=w)


def row_item(label, value, bold=True):
    return F(T(label, 14, 400, MUT) + T(value, 14, 700 if bold else 400, INK),
             flex="row", justify="between", py=10, w="fill")


def btn(label, mt=0):
    return F(T(label, 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI,
             rounded=6, py=14, justify="center", items="center", w="fill")


def head(title, sub, w=1440):
    return T(title, 32, 700, INK) + T(sub, 14, 400, MUT)


def chip(label, bgc, fg):
    return F(T(label, 11, 700, fg), bg=bgc, rounded=9999, px=10, py=2)
