"""LockSys design page builder: p23_state_gallery_web."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def spec(title, body_lines, bgc, fg):
        inner = T(title, 14, 700, fg, w="fill")
        for bl in body_lines:
            inner += T(bl, 12, 400, BODY, w="fill")
        return F(inner, flex="col", gap=3, p=12, bg=bgc, rounded=16, grow=1)
    row1 = F(spec("Loading", ["Skeleton rows hold layout.", "Actions disable until data lands."], "#F3F4F6", INK)
             + spec("Empty", ["No exceptions match the filter.", "Clear filters action returns rows."], PAPER, INK)
             + spec("Error", ["Write refused. Values stay on screen.", "Retry names the failed action."], ERR_BG, ERR),
             flex="row", gap=12, w="fill")
    row2 = F(spec("Offline", ["Queued marks device storage.", "No success claim renders."], WARN_BG, WARN)
             + spec("Denied", ["Tenant scope blocks the row.", "Request access path names the owner."], PAPER, INK)
             + spec("Session expired", ["Re-authenticate keeps context.", "Unsent work stays queued, not lost."], CONT, PRI),
             flex="row", gap=12, w="fill")
    content = panel("Six state specimens every web screen ships",
                    F(row1 + row2, flex="col", gap=12, w="fill")
                    + T("Specimens follow the Phase 05 state catalog. Phone surfaces reuse the same six states with M3 components.", 12, 400, MUT, w="fill"))
    return web_shell("State gallery", "WEB states · Material 3 adaptive · All surfaces", "Dashboard", content)
