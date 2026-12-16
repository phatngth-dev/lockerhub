"""LockSys design page builder: p17_identity_users."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def urow(name, meta, verdict, color, bgc):
        left = F(T(name, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    users = panel("Users and roles (sample rows)",
                  urow("S. Patel, Site Manager", "ACT-03. MFA enrolled.", "MFA ON", OK, OK_BG)
                  + urow("J. Ortiz, Technician", "ACT-08. MFA pending.", "MFA PENDING", WARN, WARN_BG)
                  + urow("Auditor (external)", "ACT-11. Read-only export scope.", "READ ONLY", PRI, CONT)
                  + urow("Support lead", "ACT-12. Elevated access governed.", "GOVERNED", PRI, CONT)
                  + rules("SEC authorization rows", "MOD-13 identity", "PRC-CAT roles"))
    note = panel("Authorization rules on screen",
                 T("Delivery roles grant no runtime authorization. Support elevation records actor, reason, and expiry. Auditor scope reads exports and trails, never custody writes.", 13, 400, BODY, w="fill"))
    content = F(users + note, flex="col", gap=12, w="fill")
    return web_shell("Identity, users, and roles", "WEB identity · Material 3 adaptive · MOD-13", "Settings", content)
