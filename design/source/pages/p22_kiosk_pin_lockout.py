"""LockSys design page builder: p22_kiosk_pin_lockout (Material 3 large-screen)."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    dots = F(T("PIN", 15, 700, PRI_D, w="fill")
             + F(F(T("", 12, 700, "#FFFFFF"), w=22, h=22, bg=PRI, rounded=11)
                 + F(T("", 12, 700, "#FFFFFF"), w=22, h=22, bg=PRI, rounded=11)
                 + F(T("", 12, 700, "#FFFFFF"), w=22, h=22, bg=PAPER, stroke=PRI, rounded=11)
                 + F(T("", 12, 700, "#FFFFFF"), w=22, h=22, bg=PAPER, stroke=PRI, rounded=11),
                 flex="row", gap=12, w="fill")
             + T("2 of 4 digits entered (sample).", 13, 400, BODY, w="fill"),
             flex="col", gap=10, p=20, bg=M3_PRIMARY_CONTAINER, stroke=LINE, rounded=24, w="fill")
    def keypad():
        rows = ""
        for r in [["1", "2", "3"], ["4", "5", "6"], ["7", "8", "9"], ["Clear", "0", "Enter"]]:
            cells = ""
            for k in r:
                is_enter = k == "Enter"
                cells += F(T(k, 20, 700, "#FFFFFF" if is_enter else INK, align="center"),
                           bg=PRI if is_enter else PAPER, stroke=None if is_enter else LINE,
                           rounded=20, py=16, grow=1, justify="center", items="center")
            rows += F(cells, flex="row", gap=10, w="fill")
        return F(rows, flex="col", gap=10, w="fill")
    warn = F(T("Lockout rule: 5 wrong PINs lock the credential for 30 minutes; 10 revoke it (BR-15). Tenant policy records the counting window.", 14, 700, WARN, w="fill")
             + T("Session data wipes on lockout and on idle expiry. Support number stays visible.", 13, 400, BODY, w="fill")
             + rules("M3 large-screen", "SM-CRED locked", "SEC-009 offline"),
             flex="col", gap=4, p=16, bg=WARN_BG, stroke=LINE, rounded=16, w="fill")
    top = F(T("Enter PIN", 28, 700, INK, w="fill")
            + T("KIOSK PIN · Material 3 large-screen · 48dp minimum targets · Scratch value never renders · Locker L-08 context stays named", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    return F(top + dots + keypad() + warn, name="22 Kiosk PIN lockout", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
