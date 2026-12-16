"""LockSys design page builder: p09_evidence_chain."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def ev(time, title, actor, ref, hot=False):
        dot = F(T("E", 11, 700, "#FFFFFF", align="center"), w=28, h=28, bg=ERR if hot else PRI, rounded=14, justify="center", items="center")
        txt = F(T(title, 14, 700, INK, w="fill") + T(f"{time} - {actor} - {ref}", 12, 400, MUT, w="fill"), flex="col", gap=2, grow=1)
        return F(dot + txt, flex="row", gap=10, items="center", py=8, w="fill")
    chain = panel("Custody chain: item EV-1042 (sample)",
                  ev("Day 1, 09:12", "Registered at deposit", "ACT-07 Evidence Officer", "EVT-1042-01, append-only")
                  + ev("Day 1, 09:20", "Custody to vault locker V-03", "ACT-07", "Door closed and occupied evidence")
                  + ev("Day 3, 11:04", "Access for lab transfer", "ACT-07 + ACT-11 review", "Credential and clearance checked")
                  + ev("Day 3, 11:31", "Returned to V-03", "ACT-07", "Occupancy evidence matches")
                  + ev("Day 5, 08:15", "Legal hold placed", "ACT-11 Security Auditor", "Disposal blocked", hot=True)
                  + rules("SM-EVIDENCE", "INV audit append-only", "BR-21 retention"))
    side = panel("Chain controls",
                 kv("Chain integrity", "Hash-linked records", "Sample hashes omitted. Algorithm: Assumption.")
                 + kv("Legal hold", "Active. Disposal blocked.", "Release needs ACT-11 record.")
                 + kv("Retention", "Period Unknown", "A13 owns per-class periods.")
                 + F(F(T("Export custody chain", 14, 700, "#FFFFFF", align="center"), bg=PRI, rounded=9999, px=18, py=11, justify="center")
                     + F(T("Place legal hold", 14, 700, ERR, align="center"), stroke=ERR, rounded=9999, px=18, py=11, justify="center"), flex="row", gap=10, w="fill")
                 + T("Export writes a signed bundle. Deletion follows retention expiry and hold release.", 12, 400, MUT, w="fill"))
    verify = panel("Chain verification strip (sample)",
                   F(chip("EVT-01 registered", CONT, PRI) + chip("EVT-02 custody", CONT, PRI) + chip("EVT-03 access", CONT, PRI)
                     + chip("EVT-04 returned", CONT, PRI) + chip("EVT-05 hold", ERR_BG, ERR), flex="row", gap=6, w="fill")
                   + kv("Export bundle", "Chain records + actor directory + hold records")
                   + kv("Disposal gate", "Retention expiry AND hold released AND ACT-11 record"))
    cols = F(chain + side, flex="row", gap=16, items="start", grow=1)
    content = F(cols + verify, flex="col", gap=12, w="fill")
    return web_shell("Evidence custody chain", "WEB evidence · Material 3 adaptive · MOD-07", "Parcels", content)
