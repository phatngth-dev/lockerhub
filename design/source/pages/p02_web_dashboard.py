"""LockSys design page builder: p02_web_dashboard."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    cards = F(
        F(T("Open exceptions", 12, 700, MUT, w="fill") + T("42", 28, 700, ERR, w="fill") + T("7 critical (sample)", 12, 400, BODY, w="fill"), flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
        + F(T("Devices online", 12, 700, MUT, w="fill") + T("96%", 28, 700, OK, w="fill") + T("Bank C-1 offline 12 min", 12, 400, BODY, w="fill"), flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
        + F(T("Pickups today", 12, 700, MUT, w="fill") + T("318", 28, 700, PRI, w="fill") + T("12 await door evidence", 12, 400, BODY, w="fill"), flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
        + F(T("Occupancy", 12, 700, MUT, w="fill") + T("71%", 28, 700, INK, w="fill") + T("Zone C fullest (sample)", 12, 400, BODY, w="fill"), flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1),
        flex="row", gap=12, w="fill")
    def exc(sev, sc, txt, meta, action):
        left = F(chip(sev, sc[1], sc[0]) + T(txt, 13, 700, INK, w="fill") + T(meta, 12, 400, MUT, w="fill"), flex="col", gap=3, grow=1)
        btn = F(T(action, 13, 700, "#FFFFFF", align="center"), bg=PRI, rounded=9999, px=18, py=9, justify="center")
        return F(left + btn, flex="row", gap=12, items="center", py=10, w="fill")
    table = panel("Exception queue (sample rows)",
                  exc("CRITICAL", (ERR, ERR_BG), "Door forced alarm, Bank C-3", "C-31 · Central Campus · 12 min · Unassigned", "Review")
                  + exc("CRITICAL", (ERR, ERR_BG), "Controller offline, Bank A", "A-14 · Central Campus · 42 min · S. Patel", "Review")
                  + exc("HIGH", (WARN, WARN_BG), "Door did not close after deposit", "L-08 · Zone C · CMD-8841 · 8 min", "Review")
                  + exc("HIGH", (WARN, WARN_BG), "Credential expired at pickup", "L-08 · Zone C · Recipient C-118 · 26 min", "Review")
                  + exc("MEDIUM", (PRI, CONT), "Parcel overdue 2 days", "P-221 · L-08 · Hold timing Contradictory", "Review")
                  + rules("EX-03 jam", "EX-06 credential", "PROC-11 incidents"))
    content = F(cards + table, flex="col", gap=12, w="fill")
    return web_shell("Operations dashboard", "WEB dashboard · Material 3 adaptive · Sample data", "Dashboard", content)
