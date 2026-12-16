"""LockSys design page builder: p34_office_rental_revenue."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    rental = panel("Subscription and rental oversight",
                   kv("Plan", "Selection and activation state")
                   + kv("Usage", "Locker hours, API calls, storage")
                   + kv("Change", "Upgrade now, downgrade next cycle")
                   + kv("Renewal", "Reminders, grace, failed payment")
                   + rules("MOD-09", "FR-049 to FR-054"))
    revenue = panel("Billing and revenue",
                    kv("Invoices", "Issued, paid, credit note")
                    + kv("Payments", "Provider reference only")
                    + kv("Usage charges", "Metered lines and overage")
                    + kv("Revenue", "MRR, ARR, plan breakdown, export")
                    + rules("MOD-10", "FR-055 to FR-060"))
    content = F(rental + revenue, flex="col", gap=12, w="fill")
    return web_shell("Rentals and revenue", "WEB billing · Material 3 adaptive · MOD-09 and MOD-10", "Billing", content)
