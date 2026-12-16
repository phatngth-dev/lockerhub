"""LockSys design page builder: p32_office_tenant_config."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    brand = panel("Branding",
                  kv("Logo and colors", "Upload and preview")
                  + kv("Custom domain", "SSL state in text")
                  + kv("Preview", "Office, kiosk attract, notices")
                  + rules("MOD-01", "FR-002"))
    flags = panel("Feature flags and SLA",
                  kv("Flags", "Per setting save and revert")
                  + kv("Uptime target", "Stored value")
                  + kv("Response target", "Stored value")
                  + kv("Escalation", "Rule text")
                  + rules("MOD-01", "FR-003", "FR-004"))
    danger = panel("Export, suspension, and deletion",
                   kv("Export", "JSON or CSV job with expiry")
                   + kv("Suspend", "Data preserved, access blocked")
                   + kv("Delete", "Anonymization job and log")
                   + rules("MOD-01", "FR-005 to FR-007"))
    content = F(brand + flags + danger, flex="col", gap=12, w="fill")
    return web_shell("Tenant configuration", "WEB tenant settings · Material 3 adaptive · MOD-01", "Settings", content)
