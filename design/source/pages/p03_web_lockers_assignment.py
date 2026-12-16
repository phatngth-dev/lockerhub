"""LockSys design page builder: p03_web_lockers_assignment."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def cand(name, meta, verdict, color, bgc):
        left = F(T(name, 15, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    def cell(lab, st, bgc, fg):
        return F(T(lab, 12, 700, fg, align="center", w="fill") + T(st, 10, 400, fg, align="center", w="fill"),
                 flex="col", gap=1, p=8, bg=bgc, rounded=12, grow=1, justify="center")
    grid_rows = F(
        F(cell("L-07", "READY", OK_BG, OK) + cell("L-08", "SELECTED", PRI, "#FFFFFF") + cell("L-09", "TOO SMALL", ERR_BG, ERR)
          + cell("L-10", "READY", OK_BG, OK) + cell("L-11", "RESERVED", WARN_BG, WARN) + cell("L-12", "OTHER TENANT", "#F3F4F6", MUT), flex="row", gap=8, w="fill"),
        flex="col", gap=8, w="fill")
    grid = panel("Bank C-1 grid at decision time (sample)", grid_rows)
    cands = panel("Candidates for parcel P-221",
                  cand("L-08, Zone C, Bank C-1", "Size L. Security standard. Ready. Same tenant.", "SELECTED", OK, OK_BG)
                  + cand("L-09, Zone C", "Size S. Parcel needs L.", "REJECTED: SIZE", ERR, ERR_BG)
                  + cand("L-15, Zone C", "Size L. Maintenance hold WO-104.", "EXCLUDED: MAINTENANCE", WARN, WARN_BG))
    checks = panel("Assignment checks in order",
                   T("1. Tenant match. 2. Size fits. 3. Security clears. 4. Ready plus fresh door reports. 5. No live overlap.", 13, 400, BODY, w="fill")
                   + rules("BR-01", "INV-02", "SM-ASSIGN")
                   + T("Priority among passing candidates: Assumption. Domain Expert owns the order ruling.", 12, 700, WARN, w="fill")
                   + F(F(T("Confirm L-08", 14, 700, "#FFFFFF", align="center"), bg=PRI, rounded=9999, px=18, py=11, justify="center")
                       + F(T("Override FR-017", 14, 700, PRI, align="center"), stroke=PRI, rounded=9999, px=18, py=11, justify="center"),
                       flex="row", gap=10, w="fill"))
    content = F(cands + checks + grid, flex="col", gap=12, w="fill")
    return web_shell("Lockers and assignment", "WEB lockers · Material 3 adaptive · MOD-02 + MOD-03", "Lockers", content)
