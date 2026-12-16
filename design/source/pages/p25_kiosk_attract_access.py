"""LockSys design page builder: p25_kiosk_attract_access."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def svc(title, body, hot=False):
        bg = M3_PRIMARY_CONTAINER if hot else PAPER
        fg = M3_ON_PRIMARY_CONTAINER if hot else INK
        return F(T(title, 22, 700, fg, w="fill") + T(body, 14, 400, BODY if not hot else PRI_D, w="fill"),
                 flex="col", gap=8, p=22, bg=bg, stroke=LINE, rounded=24, grow=1)
    row = F(svc("Rent a locker", "Size, duration, price, then credential.", True)
            + svc("Deposit a parcel", "Scan code, named locker, close door.")
            + svc("Pick up a parcel", "Present credential, take item, close door."),
            flex="row", gap=14, w="fill")
    access = panel("Accessibility entry",
                   kv("Language", "English selected")
                   + kv("High contrast", "Off, toggle in header")
                   + kv("Audio prompts", "Start by jack or activation")
                   + T("Audio mirrors screen text and speaks zero PIN digits. Toggle resets at privacy clear.", 12, 400, BODY, w="fill")
                   + rules("MOD-01 branding", "MOD-02 bank", "A11Y-006"))
    top = F(T("LockSys lockers", 30, 700, INK, w="fill")
            + T("KIOSK attract · Central Campus Bank C-1 · Material 3 large-screen · 48dp targets", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    return F(top + row + access, name="25 Kiosk attract and accessibility", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
