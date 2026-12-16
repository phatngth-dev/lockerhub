"""LockSys design page builder: p18_integrations_webhooks."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def eprow(name, meta, verdict, color, bgc):
        left = F(T(name, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    eps = panel("Webhook endpoints (sample)",
                eprow("Partner orders intake", "Inbound events. Signing secret per tenant.", "ACTIVE", OK, OK_BG)
                + eprow("Pickup notifications out", "Outbound EVT delivery. Retry policy Unknown values.", "ACTIVE", OK, OK_BG)
                + eprow("Legacy ERP bridge", "Signature failures 3 today (sample).", "FAILING", ERR, ERR_BG)
                + rules("C-40 split ruling D", "MOD-14 integrations", "MOD-12 dispatch"))
    log = panel("Delivery log (sample)",
                kv("10:02 pickup EVT delivered", "HTTP 200 in 180 ms (sample).")
                + kv("09:58 deposit EVT retry 2", "Backoff values: Unknown.")
                + kv("09:41 CMD-8841 linkage", "Duplicate delivery rejected by idempotency key."))
    content = F(eps + log, flex="col", gap=12, w="fill")
    return web_shell("Integrations and webhooks", "WEB integrations · Material 3 adaptive · MOD-14", "Settings", content)
