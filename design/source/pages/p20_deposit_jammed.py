"""LockSys design page builder: p20_deposit_jammed."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    err = F(T("Door did not close", 22, 700, ERR, w="fill")
            + T("Locker L-08, Zone C. Door sensor still reports open after 30 seconds (sample timer).", 13, 400, BODY, w="fill"),
            flex="col", gap=4, p=14, bg=ERR_BG, rounded=16, w="fill")
    state = F(T("Current evidence", 16, 700, INK, w="fill")
              + kv("Credential", "Accepted at 09:41")
              + kv("Command CMD-8841", "Submitted and acknowledged")
              + kv("Door", "Open. Latch report missing.")
              + kv("Deposit", "Unconfirmed. Custody not transferred.", "PHY-RULE-1 governs this line.")
              + rules("EX-03 jam", "SM-DOOR DoorFault", "PROC-11"),
              flex="col", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    acts = F(T("Safe next steps", 15, 700, INK, w="fill")
             + T("1. Keep clear of L-08. 2. Contact support with CMD-8841 and photos only where policy allows. 3. Technician clears the fault under WO-104. 4. Fresh reports reconcile before any custody step.", 13, 400, BODY, w="fill"),
             flex="col", gap=4, p=14, bg=CONT, rounded=16, w="fill")
    btn1 = F(T("Contact support", 16, 700, "#FFFFFF", align="center", w="fill"), bg=ERR, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn2 = F(T("Open work order WO-104", 15, 700, PRI, align="center", w="fill"), stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    return F(m3_head("Deposit halted", "OPS jammed door · Material 3 phone · SCR-OPS-011") + err + state + acts + btn1 + btn2,
             name="20 Deposit jammed variant", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)
