"""LockSys design page builder: p04_operator_deposit."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    target = F(T("TARGET COMPARTMENT", 11, 700, PRI, w="fill") + T("Locker L-08, Zone C", 24, 700, INK, w="fill")
               + T("Bank C-1, Central Campus. Parcel P-221, recipient C-118.", 13, 400, BODY, w="fill")
               + T("Deposit opens L-08 and no other compartment.", 13, 400, MUT, w="fill"),
               flex="col", gap=3, p=14, bg=CONT, rounded=16, w="fill")
    steps = F(T("Deposit progress", 16, 700, INK, w="fill")
              + step_row(1, "Credential accepted", "Passed at 09:41. Server recorded it.", "done")
              + step_row(2, "Command submitted", "CMD-8841 sent to the L-08 controller.", "done")
              + step_row(3, "Acknowledged", "Controller accepted CMD-8841 at 09:41.", "done")
              + step_row(4, "Door observed", "Waiting for a door sensor report.", "current")
              + step_row(5, "Deposit confirmed", "After door-closed and occupied reports for L-08.", "waiting")
              + rules("SM-PARCEL", "PHY-RULE-1", "CMD-8841"),
              flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    jam = F(T("Jammed-door variant", 14, 700, ERR, w="fill")
            + T("After 30 seconds with the door open: Door did not close. Deposit stays unconfirmed.", 13, 400, BODY, w="fill")
            + T("Keep clear. Contact support with CMD-8841. Do not mark complete.", 13, 400, BODY, w="fill"),
            flex="col", gap=3, p=12, bg=ERR_BG, rounded=12, w="fill")
    btn1 = F(T("Waiting for door report", 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn2 = F(T("Contact support", 15, 700, PRI, align="center", w="fill"), stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    return F(m3_head("Deposit confirmation", "OPS deposit · Material 3 phone · SCR-OPS-004")
             + target + steps + jam + btn1 + btn2 + T("Text follows sensor reports.", 12, 400, MUT, w="fill"),
             name="04 Operator deposit confirmation", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)
