"""LockSys design page builder: p27_kiosk_parcel_flows."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    dep = panel("Parcel deposit at kiosk",
                step_row(1, "Assignment code accepted", "Parcel P-221 matched.", "done")
                + step_row(2, "Locker L-08 named", "Command goes to L-08 only.", "done")
                + step_row(3, "Door observed open", "Place parcel, then close door.", "current")
                + step_row(4, "Deposit recorded", "After closed plus occupied evidence.", "waiting")
                + rules("MOD-05", "FR-026", "PHY-RULE-1"))
    pick = panel("Parcel pickup at kiosk",
                 step_row(1, "Credential accepted", "QR or PIN validated.", "done")
                 + step_row(2, "Locker L-08 named", "Door instruction in text.", "current")
                 + step_row(3, "Remove and close", "Door closed plus empty evidence.", "waiting")
                 + step_row(4, "Pickup recorded", "Survey offered after completion.", "waiting")
                 + rules("MOD-05", "FR-027", "BR-19 ladder"))
    note = F(T("Overdue and return branches", 15, 700, WARN, w="fill")
             + T("Overdue banner shows platform deadline text. Return in progress denies pickup. Kiosk calculates zero hold expiry on device.", 13, 400, BODY, w="fill"),
             flex="col", gap=4, p=14, bg=WARN_BG, stroke=LINE, rounded=16, w="fill")
    top = F(T("Parcel flows at kiosk", 28, 700, INK, w="fill")
            + T("KIOSK parcels · Material 3 large-screen · MOD-05 with MOD-03 assignment", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    cols = F(dep + pick, flex="row", gap=16, items="start", w="fill")
    return F(top + cols + note, name="27 Kiosk parcel flows", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
