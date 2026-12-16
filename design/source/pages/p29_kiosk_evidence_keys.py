"""LockSys design page builder: p29_kiosk_evidence_keys."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    ev = panel("Evidence deposit and access",
               kv("Clearance", "Granted in text")
               + kv("Compartment", "Vault V-03 named")
               + kv("Custody", "Event after hardware evidence")
               + step_row(1, "Door observed", "Place or remove item.", "current")
               + step_row(2, "Custody recorded", "Closed plus occupancy direction.", "waiting")
               + rules("MOD-07", "FR-038", "Offline fail closed"))
    keys = panel("Key checkout and return, provisional",
                 kv("Service", "Get a key or Return a key")
                 + kv("Schedule", "Inside window stated")
                 + kv("Assignment", "Named cell before door moves")
                 + step_row(1, "Cell door observed", "Take or place key.", "current")
                 + step_row(2, "Return recorded", "After closed evidence.", "waiting")
                 + rules("MOD-08", "FR-044 to FR-048", "Promotion pending"))
    deny = F(T("Clearance or schedule denial", 15, 700, ERR, w="fill")
             + T("Denial panes show zero custody content and zero key location detail. Attendant help remains available.", 13, 400, BODY, w="fill"),
             flex="col", gap=4, p=14, bg=ERR_BG, stroke=LINE, rounded=16, w="fill")
    top = F(T("Evidence and keys at kiosk", 28, 700, INK, w="fill")
            + T("KIOSK restricted flows · Material 3 large-screen · MOD-07 evidence and MOD-08 keys", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    cols = F(ev + keys, flex="row", gap=16, items="start", w="fill")
    return F(top + cols + deny, name="29 Kiosk evidence and keys", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
