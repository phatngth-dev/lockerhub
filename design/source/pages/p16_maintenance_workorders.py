"""LockSys design page builder: p16_maintenance_workorders."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def worow(name, meta, verdict, color, bgc):
        left = F(T(name, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    queue = panel("Work orders (sample)",
                  worow("WO-104 Bank C-1 door jam", "Raised by EX-03. Technician ACT-08.", "IN PROGRESS", PRI, CONT)
                  + worow("WO-105 L-06 latch fault", "Awaits parts. Fault history attached.", "AWAITING PARTS", WARN, WARN_BG)
                  + worow("WO-101 Bank A inspection", "Preventive schedule (sample).", "SCHEDULED", MUT, "#F3F4F6")
                  + rules("SM-MAINT", "PROC-10", "Ruling E ownership"))
    detail = panel("WO-104 detail",
                   kv("State", "In progress (SM-MAINT)")
                   + kv("Safe path", "Technician test commands only under maintenance mode.")
                   + kv("Return to service", "Fresh readings plus ACT-03 verification.")
                   + T("Preventive triggers and missed-window thresholds stay Unknown (SM-INDEX open values).", 12, 400, WARN, w="fill"))
    content = F(queue + detail, flex="col", gap=12, w="fill")
    return web_shell("Maintenance work orders", "WEB maintenance · Material 3 adaptive · MOD-11", "Dashboard", content)
