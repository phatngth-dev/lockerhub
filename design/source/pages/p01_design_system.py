"""LockSys design page builder: p01_design_system."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    def swatch(hexv, name, sub, fg="#FFFFFF"):
        return F(T(name, 13, 700, fg, w="fill") + T(sub, 10, 400, fg, w="fill"),
                 flex="col", gap=2, p=10, bg=hexv, rounded=10, w=150, h=64)
    swatches = F(
        swatch(PRI, "Primary", "#1E40AF") + swatch(PRI_L, "Primary light", "#3B82F6")
        + swatch(OK, "Success", "#067647") + swatch(WARN, "Warning", "#B54708")
        + swatch(ERR, "Error", "#B42318") + swatch(DARK, "On surface", "#101828")
        + swatch("#E5E7EB", "Outline", "#D1D5DB", fg=INK) + swatch("#FFFFFF", "Surface", "#FFFFFF", fg=INK),
        flex="row", gap=8, w="fill")
    bridge = F(
        F(T("Material 3 adaptive (web + API docs)", 15, 700, INK, w="fill")
          + T("Expanded navigation rail, app bar, cards, data tables, dialogs, chips. Shape corners 16 to 28 and surface container steps.", 12, 400, BODY, w="fill")
          + rules("Office web", "API docs"), flex="col", gap=6, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
        + F(T("Material 3 large-screen and phone", 15, 700, INK, w="fill")
            + T("Kiosk large-screen panes, operator and recipient cards, chips, steppers, 48dp minimum targets. Vendor UI labelled.", 12, 400, BODY, w="fill")
            + rules("Kiosk", "Operator PWA", "Recipient"), flex="col", gap=6, p=14, bg=M3_PRIMARY_CONTAINER, stroke=LINE, rounded=16, grow=1),
        flex="row", gap=12, w="fill")
    type_rows = ""
    for label, size, weight, sample in [
        ("Display / 28 bold", 24, 700, "Locker L-08, Zone C"),
        ("Title / 20 semibold", 18, 600, "Deposit confirmation"),
        ("Body / 14 regular", 14, 400, "Door reports decide completion."),
        ("Label / 12 bold caps", 11, 700, "TARGET COMPARTMENT"),
    ]:
        type_rows += F(T(label, 11, 700, MUT) + T(sample, size, weight, INK), flex="row", gap=16, items="center", py=4, w="fill")
    gallery = F(
        F(T("Loading", 13, 700, INK, w="fill") + T("Skeleton rows hold layout.", 12, 400, BODY, w="fill"), flex="col", gap=3, p=12, bg="#F3F4F6", rounded=10, grow=1)
        + F(T("Empty", 13, 700, INK, w="fill") + T("No exceptions. Queue clear.", 12, 400, BODY, w="fill"), flex="col", gap=3, p=12, bg=PAPER, stroke=LINE, rounded=10, grow=1)
        + F(T("Error", 13, 700, ERR, w="fill") + T("Server refused. Values stay. Retry names the action.", 12, 400, BODY, w="fill"), flex="col", gap=3, p=12, bg=ERR_BG, rounded=10, grow=1)
        + F(T("Offline", 13, 700, WARN, w="fill") + T("Queued marks device storage only.", 12, 400, BODY, w="fill"), flex="col", gap=3, p=12, bg=WARN_BG, rounded=10, grow=1),
        flex="row", gap=10, w="fill")
    ladder = F(
        T("Unlock wording ladder. UI text names only the strongest observed evidence.", 13, 700, INK, w="fill")
        + F(chip("1 Credential accepted", OK_BG, OK) + chip("2 Command submitted", CONT, PRI)
            + chip("3 Acknowledged", CONT, PRI) + chip("4 Door observed", WARN_BG, WARN)
            + chip("5 Item retrieved", OK_BG, OK), flex="row", gap=6, w="fill")
        + T("Never render step 5 from step 2 or 3. BR-19 and PHY-RULE-1 govern every unlock screen.", 12, 400, BODY, w="fill"),
        flex="col", gap=6, p=12, bg=CONT, rounded=16, w="fill")
    head = F(T("Design System", 28, 700, "#FFFFFF", w="fill")
             + T("One seed colour, one Material 3 system across every interactive surface. Terminal conventions govern CLI output only.", 13, 400, "#DBEAFE", w="fill"),
             flex="col", gap=4, p=20, bg=PRI, rounded=20, w="fill")
    body = (
        sect("01", "System mapping", "Owner direction 2026-12-15. Material 3 on office web, kiosk, operator, recipient, and API docs. Early mixed-dialect notes are superseded.")
        + bridge
        + sect("02", "Colour roles", "Token pairs carry text. Colour never carries meaning alone.")
        + panel("Semantic colours (seed stand-in, theme files pending)", swatches)
        + sect("03", "Typography", "Product fonts follow the token dictionary.")
        + panel("Type scale specimens", F(type_rows, flex="col", w="fill"))
        + sect("04", "State gallery", "Every list and form screen ships these specimens.")
        + panel("Loading, empty, error, offline", gallery)
        + sect("05", "Business wording", "The deposit stepper renders this ladder live.")
        + ladder
        + sect("06", "Annotation legend", "Rule chips cite the governing record beside each element.")
        + panel("Chip vocabulary",
                F(rules("BR-xx rule", "INV-xx invariant", "FR-xxx requirement")
                  + rules("CMD-xx command", "EVT-xx event", "SM-xx state machine")
                  + T("Developers trace each chip to its catalog row before building.", 12, 400, BODY, w="fill"),
                  flex="col", gap=6, w="fill"))
    )
    return F(head + body, name="01 Design system board", w=1440, h=1500, bg=PAGE_BG, flex="col", gap=12, p=24)
