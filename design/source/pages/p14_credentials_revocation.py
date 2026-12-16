"""LockSys design page builder: p14_credentials_revocation."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def cred(name, meta, verdict, color, bgc):
        left = F(T(name, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    table = panel("Credentials (sample rows)",
                  cred("PIN, recipient C-118", "Issued Day 1. Single-use for pickup.", "ACTIVE", OK, OK_BG)
                  + cred("QR JWT, courier staff", "Short-lived. Rotation Unknown.", "ACTIVE", OK, OK_BG)
                  + cred("RFID card, technician", "Revoked Day 4. No reactivation.", "REVOKED", ERR, ERR_BG)
                  + cred("Guest pass, visitor", "Expires in 2 hours (sample).", "EXPIRING", WARN, WARN_BG)
                  + rules("FR-024", "KPI-06 revocation latency", "SM-CRED"))
    confirm = panel("Revoke credential",
                    T("Revocation invalidates instantly in source wording (FR-024). Measurement follows KPI-06: record timestamp to effective timestamp, median and p95.", 13, 400, BODY, w="fill")
                    + F(F(T("Revoke selected credential", 14, 700, "#FFFFFF", align="center"), bg=ERR, rounded=9999, px=18, py=11, justify="center")
                        + F(T("Cancel", 14, 700, PRI, align="center"), stroke=PRI, rounded=9999, px=18, py=11, justify="center"), flex="row", gap=10, w="fill"))
    content = F(table + confirm, flex="col", gap=12, w="fill")
    return web_shell("Credentials and revocation", "WEB credentials · Material 3 adaptive · MOD-04", "Parcels", content)
