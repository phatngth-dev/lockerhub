"""Composed Material 3 components used by the LockSys design pages."""
from helpers import (  # noqa: F401
    T, F, chip, row_item, INK, BODY, MUT, LINE, PAPER, BG, PRI, PRI_L, PRI_D,
    OK, OK_BG, ERR, ERR_BG, WARN, WARN_BG, INFO_BG, DARK,
    CONT, SURFACE, PAGE_BG, M3_SURFACE, M3_SURFACE_LOW, M3_SURFACE_HIGH,
    M3_PRIMARY_CONTAINER, M3_ON_PRIMARY_CONTAINER, M3_SECONDARY_CONTAINER,
    M3_TERTIARY_CONTAINER,
)


def sect(num, title, note=""):
    txt = T(f"{num}  {title}", 15, 700, PRI, w="fill")
    if note:
        txt += T(note, 12, 400, MUT, w="fill")
    return F(txt, flex="col", gap=1, w="fill")


def kv(label, value, note=""):
    col = F(T(label, 13, 400, MUT) + T(value, 13, 700, INK), flex="row", justify="between", py=5, w="fill")
    if note:
        col = F(col + T(note, 11, 400, MUT, w="fill"), flex="col", gap=1, w="fill")
    return col


def rules(*labels):
    row = ""
    for lab in labels:
        row += chip(lab, CONT, PRI)
    return F(row, flex="row", gap=6, w="fill")


def panel(title, body_jsx, bg=PAPER):
    return F(T(title, 15, 700, INK, w="fill") + body_jsx, flex="col", gap=6, p=14,
             bg=bg, stroke=LINE, rounded=16, w="fill")


def step_row(num, label, detail, state):
    if state == "done":
        dot_bg, dot_fg, cb, cf, ct, dt = OK, "#FFFFFF", OK_BG, OK, "DONE", "OK"
    elif state == "current":
        dot_bg, dot_fg, cb, cf, ct, dt = PRI, "#FFFFFF", CONT, PRI, "NOW", str(num)
    else:
        dot_bg, dot_fg, cb, cf, ct, dt = "#E5E7EB", MUT, "#F3F4F6", MUT, "WAITING", str(num)
    dot = F(T(dt, 12, 700, dot_fg, align="center"), w=34, h=34, bg=dot_bg, rounded=17, justify="center", items="center")
    txt = F(T(label, 14, 700, INK if state != "waiting" else MUT, w="fill")
            + T(detail, 12, 400, BODY if state != "waiting" else MUT, w="fill"),
            flex="col", gap=2, grow=1)
    return F(dot + txt + chip(ct, cb, cf), flex="row", gap=10, items="center", py=4, w="fill")


def m3_head(title, sub):
    return F(T("LockSys", 15, 700, PRI, w="fill") + T(title, 24, 700, INK, w="fill")
             + T(sub, 12, 400, MUT, w="fill"), flex="col", gap=3, w="fill")


def web_shell(title, sub, active, content):
    nav_items = ""
    for lab in ["Dashboard", "Facilities", "Lockers", "Assignments", "Parcels", "Exceptions", "Billing", "Settings"]:
        bgc = CONT if lab == active else PAPER
        nav_items += F(T(lab, 13, 700 if lab == active else 400, PRI if lab == active else INK, w="fill"),
                       flex="col", p=10, bg=bgc, rounded=9999, w="fill")
    rail = F(T("LockSys", 17, 700, PRI, w="fill")
             + F(nav_items, flex="col", gap=4, w="fill")
             + T("Tenant: Acme Corp (acme)", 12, 700, INK, w="fill")
             + T("Tenant switch records audit event.", 11, 400, MUT, w="fill"),
             flex="col", gap=12, p=14, bg=PAPER, stroke=LINE, rounded=20, w=208)
    head = F(T(title, 26, 700, INK, w="fill") + T(sub, 13, 400, MUT, w="fill"), flex="col", gap=3, w="fill")
    body = F(head + content, flex="col", gap=12, grow=1)
    return F(rail + body, name=f"WEB {title}", w=1440, h=900, bg=PAGE_BG, flex="row", gap=16, items="start", p=24)
