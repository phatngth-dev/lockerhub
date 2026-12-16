"""LockSys design page builder: p07_kiosk_self_service (Material 3 large-screen)."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def kpanel(num, title, body_lines, accent=False):
        bgc = M3_PRIMARY_CONTAINER if accent else PAPER
        fg = M3_ON_PRIMARY_CONTAINER if accent else INK
        sub = PRI_D if accent else BODY
        inner = (T(f"STEP {num} OF 4", 13, 700, PRI, w="fill")
                 + T(title, 22, 700, fg, w="fill"))
        for bl in body_lines:
            inner += T(bl, 13, 400, sub, w="fill")
        return F(inner, flex="col", gap=8, p=18, bg=bgc, stroke=LINE, rounded=24, grow=1)
    s1 = kpanel(1, "Welcome", ["Touch to start pickup.", "One primary action per pane.", "Session wipes after 60 seconds idle (sample value)."], accent=True)
    s2 = kpanel(2, "Authenticate", ["Badge or PIN, then parcel code.", "Wrong code three times locks the credential (BR-15).", "Support number stays on screen."])
    s3 = kpanel(3, "Locker L-08", ["Compartment named before any door moves.", "Command CMD-8841 goes to L-08 only.", "Door state reports drive the next line."])
    s4 = kpanel(4, "Door observed", ["Open report, then close plus empty.", "Take the parcel, close the door.", "Done only after closed and empty reports."])
    row = F(s1 + s2 + s3 + s4, flex="row", gap=14, items="start", w="fill")
    err = F(T("Door did not close (30 seconds, sample timer)", 15, 700, ERR, w="fill")
            + T("Deposit and pickup stay unconfirmed. Screen keeps the compartment context and calls support. Timeout values stay Unknown per tenant policy until hardware evidence lands.", 13, 400, BODY, w="fill")
            + rules("M3 large-screen", "SM-DOOR", "EX-03 jam"),
            flex="col", gap=4, p=16, bg=ERR_BG, stroke=LINE, rounded=16, w="fill")
    top = F(T("Kiosk self-service flow", 28, 700, INK, w="fill")
            + T("KIOSK flow · Material 3 large-screen · 48dp minimum targets · Vendor UI labelled where LockSys owns the screen · Session data wipes on expiry", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    big = F(F(T("Begin pickup", 17, 700, "#FFFFFF", align="center"), bg=PRI, rounded=9999, px=28, py=16, justify="center")
            + F(T("Get help", 17, 700, PRI, align="center"), bg=M3_PRIMARY_CONTAINER, rounded=9999, px=28, py=16, justify="center"),
            flex="row", gap=12)
    return F(top + row + err + big, name="07 Kiosk self-service flow", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
