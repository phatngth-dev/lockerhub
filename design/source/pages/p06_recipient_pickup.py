"""LockSys design page builder: p06_recipient_pickup."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    expired = F(T("Credential expired", 16, 700, ERR, w="fill")
                + T("Your credential expired at 08:00 today. L-08 stays closed and no door opened.", 13, 400, BODY, w="fill"),
                flex="col", gap=3, p=12, bg=ERR_BG, rounded=12, w="fill")
    detail = F(kv("Parcel", "P-221") + kv("Locker", "L-08, Zone C, Central Campus")
               + kv("Credential", "Expired 08:00 today") + kv("Parcel state", "Still in L-08. Pickup incomplete."),
               flex="col", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    def sstep(n, title, text):
        dot = F(T(str(n), 12, 700, "#FFFFFF", align="center"), w=30, h=30, bg=PRI, rounded=15, justify="center", items="center")
        txt = F(T(title, 14, 700, INK, w="fill") + T(text, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(dot + txt, flex="row", gap=10, items="center", w="fill")
    support = F(T("Get a fresh credential", 16, 700, INK, w="fill")
                + sstep(1, "Call support on 0800 555 0142", "07:00 to 22:00. Press option 2 for pickup help.")
                + sstep(2, "Quote parcel P-221 and locker L-08", "Support checks identity, then sends a new credential.")
                + sstep(3, "Use the new credential at L-08", "Share no code. Support sends no code by voice."),
                flex="col", gap=8, p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    rule = F(T("When pickup completes", 14, 700, PRI, w="fill")
             + T("After L-08 reports door closed and compartment empty. Credential acceptance alone completes no pickup.", 13, 400, BODY, w="fill")
             + rules("SM-PARCEL", "BR-19"),
             flex="col", gap=4, p=12, bg=CONT, rounded=12, w="fill")
    btn1 = F(T("Contact support", 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn2 = F(T("Request new credential", 15, 700, PRI, align="center", w="fill"), stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    return F(m3_head("Pick up parcel P-221", "REC pickup · Material 3 phone · SCR-REC-007") + expired + detail + support + rule + btn1 + btn2,
             name="06 Recipient pickup", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)
