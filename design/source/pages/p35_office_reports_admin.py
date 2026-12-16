"""LockSys design page builder: p35_office_reports_admin."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    reports = panel("Revenue and usage reports",
                    kv("Period", "Date range chips")
                    + kv("Breakdown", "Tenant, plan, locker size")
                    + kv("Export", "PDF and CSV actions")
                    + rules("MOD-10", "MOD-15", "Later screen"))
    admin = panel("Localization and offboarding",
                  kv("Languages", "Translation status table")
                  + kv("Preview", "Office, kiosk, notices")
                  + kv("Offboarding", "Export and deletion checklist")
                  + kv("Audit", "Export log and deletion log")
                  + rules("MOD-01", "Later screens"))
    content = F(reports + admin, flex="col", gap=12, w="fill")
    return web_shell("Reports and administration", "WEB reports · Material 3 adaptive · Later office screens", "Settings", content)
