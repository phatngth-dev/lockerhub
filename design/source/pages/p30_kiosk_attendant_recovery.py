"""LockSys design page builder: p30_kiosk_attendant_recovery."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    panel_left = panel("Attendant panel",
                       kv("Sign in", "Personal staff credential")
                       + kv("Locker", "L-08, Bank C-1")
                       + kv("Door state", "Fault from sensor reports")
                       + kv("Override", "Reason required")
                       + T("Zero customer PIN, receiptless destination, or parcel content shows here.", 12, 400, BODY, w="fill")
                       + rules("MOD-11", "MOD-13 staff", "Audit reason"))
    overlays = panel("Timeout, offline, and fault overlays",
                     kv("Countdown", "More time or End session")
                     + kv("Privacy clear", "All holder data wiped")
                     + kv("Offline", "Fail closed, zero completion claim")
                     + kv("Fault", "Compartment context stays")
                     + rules("SCR-KIOSK-011", "SEC-009", "PRI-008 wipe"))
    note = F(T("Recovery closes on evidence", 15, 700, INK, w="fill")
             + T("Fresh telemetry, test credential acceptance, and Site Manager verification return the locker to service. Expired queued intents never execute.", 13, 400, BODY, w="fill"),
             flex="col", gap=4, p=14, bg=CONT, stroke=LINE, rounded=16, w="fill")
    top = F(T("Attendant and recovery", 28, 700, INK, w="fill")
            + T("KIOSK attendant mode · Material 3 large-screen · MOD-11 maintenance with MOD-13 staff auth", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    cols = F(panel_left + overlays, flex="row", gap=16, items="start", w="fill")
    return F(top + cols + note, name="30 Kiosk attendant and recovery", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
