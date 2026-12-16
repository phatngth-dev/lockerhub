"""LockSys design page builder: p28_kiosk_asset_flows."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    out = panel("IT asset checkout",
                kv("Employee", "Badge plus PIN accepted")
                + kv("Asset offered", "Laptop LT-104")
                + kv("Battery", "92 percent where reported")
                + kv("Charging locker", "C-04 named before door moves")
                + step_row(1, "Door observed open", "Take asset.", "current")
                + step_row(2, "Loan recorded", "After closed plus empty evidence.", "waiting")
                + rules("MOD-06", "FR-032", "Battery 80 percent rule"))
    back = panel("IT asset check-in",
                 kv("Return compartment", "C-04 named")
                 + kv("Condition", "Checklist in text")
                 + kv("Loan closure", "After closed plus occupied evidence")
                 + step_row(1, "Place and close", "Door reports decide state.", "current")
                 + step_row(2, "Check-in recorded", "Condition fault holds loan.", "waiting")
                 + rules("MOD-06", "FR-033", "SAF-002 condition"))
    warn = F(T("No charged asset ready", 15, 700, WARN, w="fill")
             + T("Wait state names the next step or Unknown. Zero door claim renders before assignment and evidence.", 13, 400, BODY, w="fill"),
             flex="col", gap=4, p=14, bg=WARN_BG, stroke=LINE, rounded=16, w="fill")
    top = F(T("IT asset flows at kiosk", 28, 700, INK, w="fill")
            + T("KIOSK assets · Material 3 large-screen · MOD-06 with MOD-03 charging assignment", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    cols = F(out + back, flex="row", gap=16, items="start", w="fill")
    return F(top + cols + warn, name="28 Kiosk asset flows", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
