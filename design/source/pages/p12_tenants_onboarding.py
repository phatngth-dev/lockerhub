"""LockSys design page builder: p12_tenants_onboarding."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    steps = F(
        step_row(1, "Tenant record", "Organization, plan MOD-15, admin invite. Sample only.", "done")
        + step_row(2, "Facilities and sites", "Hierarchy under the tenant. PROC-02.", "current")
        + step_row(3, "Devices", "Register controllers. Firmware per model record.", "waiting")
        + step_row(4, "Review and activate", "Subscription and payment method. PROC-01.", "waiting")
        + rules("PROC-01", "PROC-02", "PROC-03"),
        flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    form = panel("Tenant record (sample values)",
                 kv("Organization", "Acme Corp (sample)")
                 + kv("Tenant slug", "acme", "Platform-scope exception in Phase 03 model.")
                 + kv("Plan", "Storage monthly (MOD-15)")
                 + kv("Deployment mode", "Open. DEC-P00-03 pending.", "Wizard edits no deployment assumption.")
                 + F(F(T("Continue to facilities", 14, 700, "#FFFFFF", align="center"), bg=PRI, rounded=9999, px=18, py=11, justify="center"), flex="row", gap=10, w="fill"))
    content = F(steps + form, flex="col", gap=12, w="fill")
    return web_shell("Tenants and onboarding", "WEB tenants · Material 3 adaptive · MOD-01", "Dashboard", content)
