"""LockSys design page builder: p33_office_notifications_pricing."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    notify = panel("Notification templates and delivery",
                   kv("Templates", "Name, key, version, preview")
                   + kv("Channels", "Email, SMS, push, webhook, in-app")
                   + kv("Delivery log", "Sent, confirmed, failed, retry")
                   + kv("Preferences", "Opt in and opt out state")
                   + rules("MOD-12", "FR-067 to FR-072"))
    pricing = panel("Plans, models, and discounts",
                    kv("Plans", "Features, interval, status")
                    + kv("Models", "Flat, usage, tiered, hybrid")
                    + kv("Discounts", "Value, limit, expiry, plan scope")
                    + kv("Comparison", "Feature and price side by side")
                    + rules("MOD-15", "FR-085 to FR-090"))
    content = F(notify + pricing, flex="col", gap=12, w="fill")
    return web_shell("Notifications and pricing", "WEB settings · Material 3 adaptive · MOD-12 and MOD-15", "Settings", content)
