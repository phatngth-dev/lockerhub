"""LockSys design page builder: p10_system_design."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def box(title, lines, accent=False):
        fg = "#FFFFFF" if accent else INK
        sg = "#BFDBFE" if accent else BODY
        inner = T(title, 15, 700, fg, w="fill")
        for ln in lines:
            inner += T(ln, 12, 400, sg, w="fill")
        return F(inner, flex="col", gap=4, p=14, bg=PRI if accent else PAPER, stroke=None if accent else LINE, rounded=16, grow=1)
    surfaces = F(
        box("Office web (M3)", ["Tenant selector. Dashboard, lockers, exceptions, billing.", "MOD-01, 02, 10, 11, 13"])
        + box("Operator + recipient (M3 phone)", ["Deposit ladder, pickup, offline queue.", "MOD-03, 04, 05, 06, 08"])
        + box("Kiosk (M3 large-screen)", ["Linear touch flow. Session wipe.", "MOD-04, 02 device leg"], accent=True)
        + box("CLI + partner API", ["Provisioning, diagnostics, webhooks.", "MOD-13, 14"], accent=True),
        flex="row", gap=12, w="fill")
    arrow = F(T("HTTPS / OAuth  -  device gateway mTLS  -  MQTT 5 topics  -  webhooks (all Proposed contracts, Phase 09 owns values)", 13, 700, PRI, align="center", w="fill"),
              flex="row", p=10, bg=CONT, rounded=9999, justify="center", w="fill")
    domain = F(
        box("Platform kernel", ["Tenants MOD-01. Facilities MOD-02. Identity MOD-13.", "Shared by every vertical."])
        + box("Assignment + credentials", ["Assignment Engine MOD-03. Access MOD-04.", "SM-ASSIGN, SM-CRED."])
        + box("Custody domains (separate)", ["Parcels MOD-05. Rentals MOD-09. Keys MOD-08.", "IT Assets MOD-06. Evidence MOD-07."])
        + box("Commerce + ops", ["Billing MOD-10. Pricing MOD-15. Maintenance MOD-11.", "Notifications MOD-12. Integrations MOD-14."]),
        flex="row", gap=12, w="fill")
    lower = F(
        box("Device layer (MOD-02 leg)", ["Controllers report door, latch, occupancy, tamper.", "Commands carry correlation ID, expiry, idempotency key."])
        + box("Physical truth rule", ["PHY-RULE-1: sensor evidence completes steps.", "Command sent or acknowledged never completes custody."], accent=True)
        + box("Offline default", ["Fail-closed until Security Engineer rules.", "Queued marks device storage only."]),
        flex="row", gap=12, w="fill")
    top = F(T("System design map", 26, 700, INK, w="fill")
            + T("Surfaces to domain aggregates to devices. Phase 03 records govern every box. Values stay Proposed until Phases 06-10 decide them.", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    return F(top + surfaces + arrow + domain + lower + rules("AGG-01..13", "INV-01..35", "CMD-01..09", "EVT-01..12"),
             name="10 System design map", w=1440, h=1100, bg=PAGE_BG, flex="col", gap=14, p=24)
