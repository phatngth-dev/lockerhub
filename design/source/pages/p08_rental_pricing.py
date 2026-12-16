"""LockSys design page builder: p08_rental_pricing."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    head = F(T("LockSys Rentals", 15, 700, PRI, w="fill") + T("Rental fee breakdown", 24, 700, INK, w="fill")
             + T("Rental pricing · Material 3 phone · Sample rates are Assumptions", 12, 400, MUT, w="fill"),
             flex="col", gap=3, w="fill")
    rental = F(kv("Compartment", "L-21, Zone A (size L)") + kv("Plan", "Storage monthly (MOD-15)")
               + kv("Rental state", "Active since Day 1, 09:00 (SM-RENTAL)") + rules("BR-24 metering", "INV custody split"),
               flex="col", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    fees = F(T("How the charge builds", 16, 700, INK, w="fill")
             + kv("Base: 2 days at daily rate", "$6.00", "Rate value: Assumption sample.")
             + kv("Space size uplift (L)", "$1.00", "Plan rule MOD-15. Value: Assumption.")
             + kv("Overdue: 1 day at overdue rate", "$3.00", "Grace window: Unknown tenant policy.")
             + kv("Total due now", "$10.00") + rules("KPI-09 accuracy", "PROC-12 settlement"),
             flex="col", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    tension = F(T("Metering start: open tension", 14, 700, WARN, w="fill")
                + T("PROC-06 starts metering at payment bind. BR-24 ties metering to confirmed rental start. Finance Lead rules before build.", 13, 400, BODY, w="fill"),
                flex="col", gap=3, p=12, bg=WARN_BG, rounded=12, w="fill")
    steps = F(T("Settlement steps", 14, 700, INK, w="fill")
              + T("1. Return items. 2. Door-closed and empty evidence ends custody. 3. System meters the stay. 4. Invoice records the breakdown.", 13, 400, BODY, w="fill"),
              flex="col", gap=3, p=12, bg=CONT, rounded=12, w="fill")
    btn = F(T("Pay $10.00 (sample total)", 15, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    return F(head + rental + fees + tension + steps + btn
             + T("Custom payment processing stays out of v1. The provider charges the renter.", 12, 400, MUT, w="fill"),
             name="08 Rental pricing and settlement", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)
