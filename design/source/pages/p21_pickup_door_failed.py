"""LockSys design page builder: p21_pickup_door_failed."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    err = F(T("Door did not open", 22, 700, ERR, w="fill")
            + T("Locker L-08 stayed closed. No parcel moved. Pickup incomplete.", 13, 400, BODY, w="fill"),
            flex="col", gap=4, p=14, bg=ERR_BG, rounded=16, w="fill")
    ev_list = F(T("Evidence so far", 16, 700, INK, w="fill")
                + kv("Credential", "Accepted.")
                + kv("Command CMD-8842", "Acked, then expired.")
                + kv("Door", "Closed and latched.")
                + kv("Parcel P-221", "Still in L-08.")
                + rules("EX-03", "SM-DOOR"),
                flex="col", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    steps = F(T("Recovery path", 15, 700, INK, w="fill")
              + T("1. Request a fresh credential from support. 2. Technician checks L-08 under a work order. 3. New command issues only after the fault clears. 4. Pickup completes on closed plus empty reports.", 13, 400, BODY, w="fill"),
              flex="col", gap=4, p=12, bg=CONT, rounded=12, w="fill")
    btn1 = F(T("Contact support", 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn2 = F(T("Request new credential", 15, 700, PRI, align="center", w="fill"), stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    return F(m3_head("Pickup halted", "REC door failed · Material 3 phone · SCR-REC-012") + err + ev_list + steps + btn1 + btn2,
             name="21 Pickup door failed", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)
