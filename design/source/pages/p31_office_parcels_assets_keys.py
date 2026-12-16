"""LockSys design page builder: p31_office_parcels_assets_keys."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    parcels = panel("Parcels oversight",
                    kv("Pre-registered", "Recipient notified state")
                    + kv("Deposited", "Evidence ladder per parcel")
                    + kv("Overdue", "Platform deadline in text")
                    + kv("Damage claims", "Investigation state")
                    + rules("MOD-05", "FR-025 to FR-030", "SCR-OFF-013 variants"))
    assets = panel("IT assets and charging",
                   kv("Assets", "Type, serial, owner, status")
                   + kv("Loans", "Checkout and check-in records")
                   + kv("Charging", "Battery where reported")
                   + kv("Sync", "MDM and CMDB state")
                   + rules("MOD-06", "FR-031 to FR-036", "SCR-OFF-014"))
    keys = panel("Keys register and location",
                 kv("Keys", "RFID tag and type")
                 + kv("Checkout", "Holder and hold period")
                 + kv("Schedule", "Window and override audit")
                 + kv("Location", "Reader and timestamp")
                 + rules("MOD-08", "FR-043 to FR-048", "Promotion pending"))
    content = F(parcels + assets + keys, flex="col", gap=12, w="fill")
    return web_shell("Parcels, assets, and keys", "WEB custody oversight · Material 3 adaptive · MOD-05, MOD-06, MOD-08", "Parcels", content)
