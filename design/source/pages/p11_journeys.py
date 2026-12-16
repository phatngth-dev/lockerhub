"""LockSys design page builder: p11_journeys."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def lane(uj, title, steps, refs):
        inner = T(f"{uj}  {title}", 15, 700, INK, w="fill")
        for i, s in enumerate(steps, 1):
            inner += F(T(str(i), 12, 700, "#FFFFFF", align="center"), w=26, h=26, bg=PRI, rounded=13, justify="center", items="center") \
                     if False else T(f"{i}. {s}", 13, 400, BODY, w="fill")
        inner += rules(*refs)
        return F(inner, flex="col", gap=5, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
    lanes_top = F(
        lane("UJ-01", "Tenant onboarding", ["Tenant record created", "Facility hierarchy built", "Devices registered and paired", "Health verified, site accepted"], ["PROC-01", "PROC-02", "PROC-03"])
        + lane("UJ-02", "Parcel deposit and pickup", ["Courier deposits on evidence", "Recipient notified", "Pickup completes on empty report"], ["PROC-04", "PROC-05", "SM-PARCEL"]),
        flex="row", gap=12, items="start", w="fill")
    lanes_mid = F(
        lane("UJ-03", "IT asset checkout", ["Badge plus PIN at kiosk", "Battery at 80 percent or higher", "Charging locker opens, custody logs"], ["PROC-07", "SM-ITASSET", "BR battery rule"])
        + lane("UJ-04", "Evidence custody", ["Register item, chain starts", "Transfers append events", "Hold blocks disposal"], ["PROC-07", "SM-EVIDENCE", "INV legal hold"]),
        flex="row", gap=12, items="start", w="fill")
    lanes_bot = F(
        lane("UJ-05", "Rental lifecycle", ["Reserve and bind compartment", "Metered stay, renew or return", "Settle on confirmed release"], ["PROC-06", "PROC-08", "SM-RENTAL"])
        + panel("Reading rule", T("Every lane separates software intent from hardware confirmation. Exception exits route to PROC-11. Timing values stay open where Phase 03 records them Contradictory.", 13, 400, BODY, w="fill")),
        flex="row", gap=12, items="start", w="fill")
    top = F(T("Journeys and process lanes", 26, 700, INK, w="fill")
            + T("Five priority journeys over thirteen lifecycle processes. Each step cites its Phase 03 machine or process.", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    return F(top + lanes_top + lanes_mid + lanes_bot, name="11 Journeys and process lanes", w=1440, h=1100, bg=PAGE_BG, flex="col", gap=14, p=24)
