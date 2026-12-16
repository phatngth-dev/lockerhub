"""LockSys design page builder: p00_cover."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    stats = F(
        F(T("24", 30, 700, PRI, align="center", w="fill") + T("BOARDS", 11, 700, MUT, align="center", w="fill"), flex="col", gap=2, grow=1)
        + F(T("93", 30, 700, PRI, align="center", w="fill") + T("TOKENS", 11, 700, MUT, align="center", w="fill"), flex="col", gap=2, grow=1)
        + F(T("57+", 30, 700, PRI, align="center", w="fill") + T("SCREENS INVENTORIED", 11, 700, MUT, align="center", w="fill"), flex="col", gap=2, grow=1)
        + F(T("10", 30, 700, PRI, align="center", w="fill") + T("STATE MACHINES TRACED", 11, 700, MUT, align="center", w="fill"), flex="col", gap=2, grow=1),
        flex="row", gap=10, w="fill")
    rows = ""
    for num, name, sysname in [
        ("00", "Cover and pack index", "This board"),
        ("01", "Design system board", "Material 3 tokens, roles, components, and states"),
        ("02", "Office web dashboard and exceptions", "Material 3 adaptive"),
        ("03", "Office web lockers and assignment", "Material 3 adaptive"),
        ("04", "Operator deposit confirmation", "Material 3 phone"),
        ("05", "Operator offline queue and sync", "Material 3 phone"),
        ("06", "Recipient pickup", "Material 3 phone"),
        ("07", "Kiosk self-service flow", "Material 3 large-screen"),
        ("08", "Rental pricing and settlement", "Material 3 phone"),
        ("09", "Evidence custody chain", "Material 3 adaptive"),
        ("10", "System design map", "Surfaces to aggregates to devices"),
        ("11", "Journeys and process lanes", "UJ-01 to UJ-05 over PROC-01..13"),
    ]:
        rows += F(T(num, 14, 700, PRI) + T(name, 14, 700, INK, w="fill") + T(sysname, 12, 400, MUT),
                  flex="row", gap=14, items="center", py=9, w="fill")
    idx = panel("Pack contents. Read in order.", F(rows, flex="col", w="fill"))
    note = F(T("How to read this pack", 15, 700, INK, w="fill")
             + T("Each board names its design system, owning module, and Phase 03 traces as chips. Sample people, prices, hashes, and clock times carry Assumption labels. No frame claims product behaviour.", 13, 400, BODY, w="fill")
             + rules("DEC-P00-01 pending", "M3 adaptive", "M3 large-screen", "SM traces"),
             flex="col", gap=6, p=14, bg=CONT, rounded=16, w="fill")
    head = F(T("LockSys Design Pack", 34, 700, "#FFFFFF", w="fill")
             + T("Rebuilt from scratch 2026-12-15. Modular boards over Phase 03 domain records. Material 3 across interactive surfaces with seed blue #1E40AF until a generated theme file lands.", 14, 400, "#DBEAFE", w="fill"),
             flex="col", gap=4, p=24, bg=PRI, rounded=20, w="fill")
    return F(head + stats + idx + note, name="00 Cover and pack index", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
