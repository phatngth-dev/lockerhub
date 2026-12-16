"""LockSys design page builder: p15_billing_invoices."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def invrow(name, meta, amount, verdict, color, bgc):
        left = F(T(name, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        right = F(T(amount, 14, 700, INK) + chip(verdict, bgc, color), flex="row", gap=8, items="center")
        return F(left + right, flex="row", gap=10, items="center", py=9, w="fill")
    lst = panel("Invoices (sample)",
                invrow("INV-2026-041", "Storage monthly, Nov. 12 rentals.", "$486.00", "ISSUED", PRI, CONT)
                + invrow("INV-2026-040", "Storage monthly, Oct. Paid.", "$452.00", "PAID", OK, OK_BG)
                + invrow("INV-2026-039", "Correction: overdue line reversed.", "-$3.00", "CREDIT NOTE", WARN, WARN_BG)
                + rules("MOD-10 billing", "MOD-15 pricing", "KPI-09 accuracy"))
    detail = panel("Invoice INV-2026-041 breakdown (sample)",
                   kv("Base rental lines", "$420.00", "Rate values: Assumption samples.")
                   + kv("Size uplift lines", "$36.00")
                   + kv("Overdue lines", "$30.00", "Grace windows: tenant policy Unknown.")
                   + kv("Total", "$486.00")
                   + T("Custom payment processing stays out of v1. The provider charges the tenant. Metering-start tension (PROC-06 against BR-24) flags affected lines until Finance Lead rules.", 12, 400, WARN, w="fill"))
    content = F(lst + detail, flex="col", gap=12, w="fill")
    return web_shell("Billing invoices", "WEB billing · Material 3 adaptive · MOD-10 + MOD-15", "Billing", content)
