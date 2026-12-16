"""LockSys design page builder: p13_facilities_devices."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    tree = panel("Facility hierarchy (sample)",
                 kv("Acme Corp tenant", "1 tenant")
                 + kv("Central Campus site", "2 zones")
                 + kv("Zone C", "Bank C-1: 12 compartments")
                 + kv("Zone A", "Bank A-1: 8 compartments")
                 + rules("PROC-02 deployment", "SM-DEVICE"))
    devices = panel("Device registry (sample rows)",
                    kv("CTRL-C1 Bank C-1", "Online. Firmware recorded per model.")
                    + kv("CTRL-A1 Bank A-1", "Offline 12 min. Reports stale.")
                    + kv("CTRL-V3 Vault", "Online. Tamper none reported.")
                    + T("Firmware, protocol, and sensor capability stay Unknown per model until a device profile record lands (GOV-CONSULT bar).", 12, 400, WARN, w="fill"))
    content = F(tree + devices, flex="col", gap=12, w="fill")
    return web_shell("Facilities and devices", "WEB facilities · Material 3 adaptive · MOD-02", "Facilities", content)
