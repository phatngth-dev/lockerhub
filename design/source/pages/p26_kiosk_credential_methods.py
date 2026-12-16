"""LockSys design page builder: p26_kiosk_credential_methods."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def method(title, lines, hot=False):
        inner = T(title, 20, 700, M3_ON_PRIMARY_CONTAINER if hot else INK, w="fill")
        for ln in lines:
            inner += T(ln, 13, 400, PRI_D if hot else BODY, w="fill")
        return F(inner, flex="col", gap=7, p=18, bg=M3_PRIMARY_CONTAINER if hot else PAPER, stroke=LINE, rounded=24, grow=1)
    row1 = F(method("QR scan", ["Hold phone or print in frame.", "JWT validation target 200 ms.", "Frame and text guide alignment."], True)
             + method("RFID tap", ["Tap card on marked zone.", "Tag validation target 200 ms.", "Spoken prompt names the tap."]),
             flex="row", gap=14, w="fill")
    row2 = F(method("Guest pass", ["Temporary credential from host.", "One compartment scope.", "Host notified state in text."])
             + method("Biometric where equipped", ["Present sample at reader.", "Validation target 500 ms.", "Fallback to PIN, QR, or RFID."]),
             flex="row", gap=14, w="fill")
    err = F(T("Invalid, expired, or revoked credential", 15, 700, ERR, w="fill")
            + T("Zero door command issues. Text states the reason and the support path. Zero credential value echoes.", 13, 400, BODY, w="fill")
            + rules("MOD-04", "FR-018 to FR-024", "SEC-007 lockout"),
            flex="col", gap=4, p=16, bg=ERR_BG, stroke=LINE, rounded=16, w="fill")
    top = F(T("Present credential", 28, 700, INK, w="fill")
            + T("KIOSK credential methods · Material 3 large-screen · Locker L-08 context after grant only", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    return F(top + row1 + row2 + err, name="26 Kiosk credential methods", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
