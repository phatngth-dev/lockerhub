#!/usr/bin/env python3
"""Build five business-logic mockup frames natively with the OpenPencil CLI (headless).

Pattern source: taphoa-pos-dev3 design package (design/README.md) - one tall
design-system board page, state-named operational screens with dense real
business data, per-module business boards, and a merged whole-document PDF.
LockSys adaptation: every frame carries on-canvas rule callouts (BR/INV/FR
labels), the unlock evidence ladder, and Assumption tags on sample values.

Frames:
  BIZ-01 design system board (Fluent + M3 specimen, 1440x1560)
  BIZ-02 assignment decision board (Fluent 2, 1440x900)
  BIZ-03 rental pricing and settlement (Material 3, 390x844)
  BIZ-04 evidence custody chain (Fluent 2, 1440x900)
  BIZ-05 offline sync and replay handling (Fluent 2, 1440x900)

Theme stand-in: seed #1E40AF plays Fluent brand and M3 primary. Generated
theme values stay Assumptions until theme files exist.

Usage:
  /tmp/opencode/pdfvenv/bin/python docs/10-ux-and-design/mockups/build_business_mockups.py

Outputs:
  .fig sources   docs/10-ux-and-design/mockups/source/
  PNG/PDF        docs/17-visual-delivery/business/
  Merged PDF     docs/17-visual-delivery/business/business-logic-mockups.pdf
"""
import json
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
UX = HERE.parent
DELIVERY = UX.parent / "17-visual-delivery"
FIG_OUT = HERE / "source"
PNG_OUT = DELIVERY / "business"
PDF_OUT = DELIVERY / "business"
SURFACE = "#FFFFFF"
CONT = INFO_BG = "#EFF6FF"
FLU_BG = "#F5F5F5"

sys.path.insert(0, str(UX.parent / "mockup" / "source"))
from build_mockups import (  # noqa: E402
    T, F, chip, row_item,
    INK, BODY, MUT, LINE, PAPER, BG, PRI, PRI_L, PRI_D,
    OK, OK_BG, ERR, ERR_BG, WARN, WARN_BG, DARK,
    CLEAR_JS, ensure_seed, SEED,
)


def run(args, input_text=None):
    print("+", " ".join(str(a) for a in args))
    r = subprocess.run(args, capture_output=True, text=True, input=input_text)
    if r.returncode != 0:
        print(r.stdout[-3000:])
        print(r.stderr[-3000:])
        raise SystemExit(f"FAIL: {args}")
    return r.stdout


def sect(num, title, note=""):
    txt = T(f"{num}  {title}", 15, 700, PRI, w="fill")
    if note:
        txt += T(note, 12, 400, MUT, w="fill")
    return F(txt, flex="col", gap=1, w="fill")


def kv(label, value, note=""):
    right = T(value, 13, 700, INK)
    col = F(T(label, 13, 400, MUT) + right, flex="row", justify="between", py=5, w="fill")
    if note:
        col = F(col + T(note, 11, 400, MUT, w="fill"), flex="col", gap=1, w="fill")
    return col


def rules(*labels):
    row = ""
    for lab in labels:
        row += chip(lab, CONT, PRI)
    return F(row, flex="row", gap=6, w="fill")


def panel(title, body_jsx, bg=PAPER, stroke=LINE):
    return F(T(title, 15, 700, INK, w="fill") + body_jsx, flex="col", gap=6, p=14,
             bg=bg, stroke=stroke, rounded=12, w="fill")


# ---------------- BIZ-01 design system board (1440x1560) ----------------
def biz01():
    def swatch(hexv, name, sub, fg="#FFFFFF"):
        return F(T(name, 13, 700, fg, w="fill") + T(sub, 10, 400, fg, w="fill"),
                 flex="col", gap=2, p=10, bg=hexv, rounded=10, w=150, h=64)
    swatches = F(
        swatch(PRI, "Primary", "#1E40AF") + swatch(PRI_L, "Primary light", "#3B82F6")
        + swatch(OK, "Success", "#067647") + swatch(WARN, "Warning", "#B54708")
        + swatch(ERR, "Error", "#B42318") + swatch(DARK, "On surface", "#101828")
        + swatch("#E5E7EB", "Outline", "#D1D5DB", fg=INK) + swatch("#FFFFFF", "Surface", "#FFFFFF", fg=INK),
        flex="row", gap=8, w="fill")
    type_rows = ""
    for label, size, weight, sample in [
        ("Display / 28 bold", 24, 700, "Locker L-08, Zone C"),
        ("Title / 20 semibold", 18, 600, "Deposit confirmation"),
        ("Body / 14 regular", 14, 400, "Door reports decide completion."),
        ("Label / 12 bold caps", 11, 700, "TARGET COMPARTMENT"),
    ]:
        type_rows += F(T(label, 11, 700, MUT) + T(sample, size, weight, INK), flex="row", gap=16, items="center", py=4, w="fill")
    buttons = F(
        F(T("Primary action", 13, 700, "#FFFFFF", align="center"), bg=PRI, rounded=8, px=16, py=10, justify="center")
        + F(T("Secondary", 13, 700, PRI, align="center"), stroke=PRI, rounded=8, px=16, py=10, justify="center")
        + F(T("Disabled queued", 13, 700, MUT, align="center"), bg="#F3F4F6", rounded=8, px=16, py=10, justify="center")
        + chip("DONE", OK_BG, OK) + chip("QUEUED", WARN_BG, WARN) + chip("BR-19", CONT, PRI),
        flex="row", gap=8, items="center", w="fill")
    rhythm = F(
        F(T("4", 11, 700, INK, align="center"), w=24, h=24, bg=PRI_L, rounded=2, justify="center", items="center")
        + F(T("8", 11, 700, "#FFFFFF", align="center"), w=32, h=32, bg=PRI, rounded=4, justify="center", items="center")
        + F(T("16", 11, 700, INK, align="center"), w=48, h=48, bg="#DBEAFE", rounded=8, justify="center", items="center")
        + F(T("24", 11, 700, INK, align="center"), w=64, h=64, bg="#DBEAFE", rounded=12, justify="center", items="center")
        + T("Spacing returns 4, 8, 16, 24, 32, 48, 64. Radius: inputs 8, cards 12, phones 16, pills full.", 12, 400, BODY, w="fill"),
        flex="row", gap=10, items="center", w="fill")
    ladder = F(
        T("Unlock wording ladder. UI text names only the strongest observed evidence.", 13, 700, INK, w="fill")
        + F(chip("1 Credential accepted", OK_BG, OK) + chip("2 Command submitted", CONT, PRI)
            + chip("3 Acknowledged", CONT, PRI) + chip("4 Door observed", WARN_BG, WARN)
            + chip("5 Item retrieved", OK_BG, OK), flex="row", gap=6, w="fill")
        + T("Never render step 5 from step 2 or 3. BR-19 and PHY-RULE-1 govern every unlock screen.",
            12, 400, BODY, w="fill"),
        flex="col", gap=6, p=12, bg=CONT, rounded=12, w="fill")
    header = F(
        T("LockSys Design System", 28, 700, "#FFFFFF", w="fill")
        + T("Fluent 2 office web. Material 3 operator and recipient. Seed blue #1E40AF shared. 93 tokens. 57 screens. 4+5 frames in this pack.", 13, 400, "#DBEAFE", w="fill"),
        flex="col", gap=4, p=20, bg=PRI, rounded=16, w="fill")
    body = (
        sect("01", "Colour roles", "Token pairs carry text. Colour never carries meaning alone.")
        + panel("Semantic colours (seed stand-in, theme files pending)", swatches)
        + sect("02", "Typography", "Liberation Serif and Sans in exports. Product fonts follow the token file.")
        + panel("Type scale specimens", F(type_rows, flex="col", w="fill"))
        + sect("03", "Components and states", "Every component ships default, focus, disabled, loading, and error forms.")
        + panel("Buttons and state chips", buttons)
        + sect("04", "Rhythm", "8px grid. Touch targets meet 48dp on phone surfaces and 24px minimum on desktop.")
        + panel("Spacing and radius", rhythm)
        + sect("05", "Business wording", "The deposit stepper in the operator frame renders this ladder live.")
        + ladder
        + sect("06", "State gallery", "Every list and form screen ships these specimens. Screens never invent a fifth style.")
        + panel("Loading, empty, error, offline specimens",
                F(F(T("Loading", 13, 700, INK, w="fill") + T("Skeleton rows hold layout. No spinner-only screens.", 12, 400, BODY, w="fill"), flex="col", gap=3, p=12, bg="#F3F4F6", rounded=10, grow=1)
                  + F(T("Empty", 13, 700, INK, w="fill") + T("No exceptions. Queue clear. Next check in 5 minutes (sample).", 12, 400, BODY, w="fill"), flex="col", gap=3, p=12, bg=PAPER, stroke=LINE, rounded=10, grow=1)
                  + F(T("Error", 13, 700, ERR, w="fill") + T("Server refused the write. Form values stay. Retry button names the action.", 12, 400, BODY, w="fill"), flex="col", gap=3, p=12, bg=ERR_BG, rounded=10, grow=1)
                  + F(T("Offline", 13, 700, WARN, w="fill") + T("Queued marks device storage. Queued sends no success claim.", 12, 400, BODY, w="fill"), flex="col", gap=3, p=12, bg=WARN_BG, rounded=10, grow=1),
                  flex="row", gap=10, w="fill"))
        + sect("07", "Annotation legend", "Rule chips on every business frame cite the governing record.")
        + panel("Chip vocabulary",
                F(rules("BR-xx business rule", "INV-xx invariant", "FR-xxx functional requirement")
                  + rules("CMD-xx command", "EVT-xx event", "SM-xx state machine")
                  + T("A chip names the record that governs the element beside it. Developers trace chip to catalog row before building.", 12, 400, BODY, w="fill"),
                  flex="col", gap=6, w="fill"))
    )
    return F(header + body, name="BIZ-01 Design system board", w=1440, h=1500, bg=FLU_BG, flex="col", gap=12, p=24)


# ---------------- BIZ-02 assignment decision board (1440x900) ----------------
def biz02():
    def cand(name, meta, verdict, color, bgc):
        left = F(T(name, 15, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=10, w="fill")
    cands = F(
        T("Candidate compartments for parcel P-221 (sample)", 15, 700, INK, w="fill")
        + cand("L-08, Zone C, Bank C-1", "Size L. Security standard. Ready. Same tenant.", "SELECTED", OK, OK_BG)
        + cand("L-09, Zone C", "Size S. Parcel needs L. Size check fails.", "REJECTED: SIZE", ERR_BG, ERR)
        + cand("L-12, Zone D", "Size L. Partner tenant bank. Tenant check fails.", "REJECTED: TENANT", ERR_BG, ERR)
        + cand("L-15, Zone C", "Size L. Maintenance hold under WO-104.", "EXCLUDED: MAINTENANCE", WARN_BG, WARN),
        flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=12, w="fill")
    checks = F(
        T("Assignment checks in order", 15, 700, INK, w="fill")
        + T("1. Tenant match. 2. Size fits parcel class. 3. Security level clears item class. 4. Compartment ready and door reports fresh. 5. No live assignment overlaps.", 13, 400, BODY, w="fill")
        + rules("BR-01", "INV-02", "SM-ASSIGN")
        + T("Priority order among passing candidates: Assumption. Discovery states checks and states no total order. Domain Expert owns the ruling.", 12, 400, WARN, w="fill")
        + F(F(T("Confirm assignment to L-08", 14, 700, "#FFFFFF", align="center"), bg=PRI, rounded=8, px=18, py=11, justify="center")
            + F(T("Manual override (FR-017)", 14, 700, PRI, align="center"), stroke=PRI, rounded=8, px=18, py=11, justify="center"),
            flex="row", gap=10)
        + T("Override records actor, reason, and replaced candidate. Audit event lands in the chain.", 12, 400, MUT, w="fill"),
        flex="col", gap=8, p=14, bg=PAPER, stroke=LINE, rounded=12, w="fill")
    top = F(T("Assignment decision", 26, 700, INK, w="fill")
            + T("BIZ-02 · Fluent 2 office web · Tenant: Acme Corp (acme) · MOD-03 Assignment Engine · Sample data", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    def cell(lab, st, bgc, fg):
        return F(T(lab, 12, 700, fg, align="center", w="fill") + T(st, 10, 400, fg, align="center", w="fill"),
                 flex="col", gap=1, p=8, bg=bgc, rounded=8, grow=1, justify="center")
    grid_row1 = F(cell("L-01", "READY", OK_BG, OK) + cell("L-02", "READY", OK_BG, OK) + cell("L-03", "ASSIGNED", CONT, PRI)
                  + cell("L-04", "OCCUPIED", "#EDE9FE", "#5B21B6") + cell("L-05", "READY", OK_BG, OK) + cell("L-06", "FAULT", ERR_BG, ERR), flex="row", gap=8, w="fill")
    grid_row2 = F(cell("L-07", "READY", OK_BG, OK) + cell("L-08", "SELECTED", PRI, "#FFFFFF") + cell("L-09", "TOO SMALL", ERR_BG, ERR)
                  + cell("L-10", "READY", OK_BG, OK) + cell("L-11", "RESERVED", WARN_BG, WARN) + cell("L-12", "OTHER TENANT", "#F3F4F6", MUT), flex="row", gap=8, w="fill")
    grid = panel("Bank C-1 compartment grid (sample states at decision time)",
                 F(grid_row1 + grid_row2, flex="col", gap=8, w="fill")
                 + T("Grid states come from SM-ASSIGN plus fresh door reports. A grey cell next to a selected cell still passes no check silently.", 12, 400, MUT, w="fill"))
    audit = panel("Assignment audit trail (sample)",
                  kv("09:41:33", "Candidate checks ran for P-221")
                  + kv("09:41:34", "L-08 selected. Rule checks recorded.")
                  + kv("09:41:35", "Binding created. No override used."),
                  bg=CONT)
    cols = F(cands + checks, flex="row", gap=16, items="start", w="fill")
    foot = F(grid + audit + rules("FR-017", "PROC-04", "KPI-03 utilization")
             + T("Assignment reserves a binding. Occupancy starts only after door and sensor evidence. SM-ASSIGN owns the binding states.", 12, 400, MUT, w="fill"),
             flex="col", gap=6, p=12, bg=CONT, rounded=12, w="fill")
    return F(top + cols + foot, name="BIZ-02 Assignment decision board", w=1440, h=900, bg=FLU_BG, flex="col", gap=14, p=24)


# ---------------- BIZ-03 rental pricing (390x844, M3) ----------------
def biz03():
    head = F(T("LockSys Rentals", 15, 700, PRI, w="fill") + T("Rental fee breakdown", 24, 700, INK, w="fill")
             + T("BIZ-03 · Material 3 renter app · Sample rates are Assumptions", 12, 400, MUT, w="fill"),
             flex="col", gap=3, w="fill")
    rental = F(
        kv("Compartment", "L-21, Zone A (size L)")
        + kv("Plan", "Storage monthly (MOD-15)")
        + kv("Rental state", "Active since Day 1, 09:00 (SM-RENTAL)")
        + rules("BR-24 metering", "INV custody split"),
        flex="col", p=14, bg=SURFACE, stroke=LINE, rounded=16, w="fill")
    fees = F(
        T("How the charge builds", 16, 700, INK, w="fill")
        + kv("Base: 2 days at daily rate", "$6.00", "Rate value: Assumption sample.")
        + kv("Space size uplift (L)", "$1.00", "Plan rule MOD-15. Value: Assumption.")
        + kv("Overdue: 1 day at overdue rate", "$3.00", "Grace window: Unknown tenant policy.")
        + kv("Total due now", "$10.00")
        + rules("KPI-09 billing accuracy", "PROC-12 settlement"),
        flex="col", p=14, bg=SURFACE, stroke=LINE, rounded=16, w="fill")
    tension = F(
        T("Metering start: open tension", 14, 700, WARN, w="fill")
        + T("PROC-06 starts metering at payment bind. BR-24 ties metering to confirmed rental start. Finance Lead rules before build (Phase 03 open value). This screen charges neither way until the ruling lands.", 13, 400, BODY, w="fill"),
        flex="col", gap=3, p=12, bg=WARN_BG, rounded=12, w="fill")
    steps = F(
        T("Settlement steps", 14, 700, INK, w="fill")
        + T("1. Renter returns items. 2. Door-closed and empty evidence ends custody. 3. System meters the stay. 4. Invoice records the breakdown above.", 13, 400, BODY, w="fill"),
        flex="col", gap=3, p=12, bg=CONT, rounded=12, w="fill")
    btn = F(T("Pay $10.00 (sample total)", 15, 700, "#FFFFFF", align="center", w="fill"),
            bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    foot = T("Custom payment processing stays out of v1. The provider charges the renter.", 12, 400, MUT, w="fill")
    return F(head + rental + fees + tension + steps + btn + foot,
             name="BIZ-03 Rental pricing and settlement", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)


# ---------------- BIZ-04 evidence custody chain (1440x900) ----------------
def biz04():
    def ev(time, title, actor, ref, hot=False):
        dot = F(T("E", 11, 700, "#FFFFFF", align="center"), w=28, h=28, bg=ERR if hot else PRI, rounded=14, justify="center", items="center")
        txt = F(T(title, 14, 700, INK, w="fill") + T(f"{time} · {actor} · {ref}", 12, 400, MUT, w="fill"), flex="col", gap=2, grow=1)
        return F(dot + txt, flex="row", gap=10, items="center", py=8, w="fill")
    chain = F(
        T("Custody chain: item EV-1042 (sample)", 15, 700, INK, w="fill")
        + ev("Day 1, 09:12", "Registered at deposit", "ACT-07 Evidence Officer", "Event EVT-1042-01, append-only")
        + ev("Day 1, 09:20", "Custody to vault locker V-03", "ACT-07", "Door closed and occupied evidence")
        + ev("Day 3, 11:04", "Access for lab transfer", "ACT-07 + ACT-11 review", "Credential and clearance checked")
        + ev("Day 3, 11:31", "Returned to V-03", "ACT-07", "Occupancy evidence matches")
        + ev("Day 5, 08:15", "Legal hold placed", "ACT-11 Security Auditor", "Disposal blocked (INV legal hold)", hot=True)
        + rules("SM-EVIDENCE", "INV audit append-only", "BR-21 retention"),
        flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=12, w="fill")
    side = F(
        T("Chain controls", 15, 700, INK, w="fill")
        + kv("Chain integrity", "Hash-linked records", "Sample hashes omitted. Algorithm: Assumption.")
        + kv("Legal hold", "Active. Disposal blocked.", "Release needs ACT-11 record.")
        + kv("Retention", "Period Unknown", "A13 owns per-class periods.")
        + F(F(T("Export custody chain", 14, 700, "#FFFFFF", align="center"), bg=PRI, rounded=8, px=16, py=11, justify="center")
            + F(T("Place legal hold", 14, 700, PRI, align="center"), stroke=ERR, rounded=8, px=16, py=11, justify="center"),
            flex="row", gap=10)
        + T("Export writes a signed bundle. Deletion follows retention expiry and hold release, never a single button.", 12, 400, MUT, w="fill"),
        flex="col", gap=8, p=14, bg=PAPER, stroke=LINE, rounded=12, w="fill")
    top = F(T("Evidence custody chain", 26, 700, INK, w="fill")
            + T("BIZ-04 · Fluent 2 office web · MOD-07 Evidence · ACT-07 custodian, ACT-11 auditor · Sample data", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    verify = panel("Chain verification strip (sample)",
                   F(chip("EVT-01 registered", CONT, PRI) + chip("EVT-02 custody", CONT, PRI) + chip("EVT-03 access", CONT, PRI)
                     + chip("EVT-04 returned", CONT, PRI) + chip("EVT-05 hold", ERR_BG, ERR), flex="row", gap=6, w="fill")
                   + T("Each link carries the prior record hash (sample hashes omitted here). Verification recomputes the chain and reports the first broken link by event ID.", 12, 400, BODY, w="fill")
                   + kv("Export bundle", "Chain records + actor directory + hold records")
                   + kv("Disposal gate", "Retention expiry AND hold released AND ACT-11 record"))
    cols = F(chain + side, flex="row", gap=16, items="start", w="fill")
    foot = F(verify + rules("PROC-07 custody", "FR-041 retention source value", "AUDIT export")
             + T("Custody changes never close the chain. Terminal states stay Released (locker leg) and Disposed (item record) under SM-EVIDENCE.", 12, 400, MUT, w="fill"),
             flex="col", gap=6, p=12, bg=CONT, rounded=12, w="fill")
    return F(top + cols + foot, name="BIZ-04 Evidence custody chain", w=1440, h=900, bg=FLU_BG, flex="col", gap=14, p=24)


# ---------------- BIZ-05 offline sync replay board (1440x900) ----------------
def biz05():
    def stepn(n, title, detail, state):
        if state == "done":
            bgc, fg, lab, lbg = OK, "#FFFFFF", "DONE", OK_BG
            dt = "OK"
        elif state == "now":
            bgc, fg, lab, lbg = PRI, "#FFFFFF", "NOW", CONT
            dt = str(n)
        else:
            bgc, fg, lab, lbg = "#E5E7EB", MUT, "HELD", WARN_BG
            dt = str(n)
        dot = F(T(dt, 12, 700, fg, align="center"), w=32, h=32, bg=bgc, rounded=16, justify="center", items="center")
        txt = F(T(title, 14, 700, INK, w="fill") + T(detail, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(dot + txt + chip(lab, lbg, fg if state == "done" else (PRI if state == "now" else WARN)), flex="row", gap=10, items="center", py=8, w="fill")
    seq = F(
        T("Reconnect sequence: Bank C-1 controller", 15, 700, INK, w="fill")
        + stepn(1, "Queue sends oldest first", "Device queue order holds. Server received no queued claim before reconnect.", "done")
        + stepn(2, "CMD-8841 duplicate rejected", "Same command ID and idempotency key delivered twice. One effect only.", "done")
        + stepn(3, "CMD-8842 expired, rejected", "Command expiry passed during the outage. No door actuates on replay.", "done")
        + stepn(4, "Fresh door and occupancy reports reconcile", "Server compares device reports with assignment state and opens discrepancies for ACT-03.", "now")
        + stepn(5, "Custody steps stay until evidence matches", "Queued deposit and pickup reports complete zero steps on send alone.", "wait"),
        flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=12, w="fill")
    side = F(
        T("Rules in force", 15, 700, INK, w="fill")
        + kv("Duplicate delivery", "Rejected by idempotency key")
        + kv("Expired command", "Rejected. No actuation.", "Expiry duration value: Unknown per tenant policy.")
        + kv("Clock skew", "Tolerance Unknown", "A10 with A12 owns the value.")
        + kv("Retry backoff", "Values Unknown", "Reconnect storm guard: Proposed.")
        + rules("CMD-01..09", "EVT-01..12", "EX-07 power and network loss")
        + T("A reconnect storm guard spaces device retries. Exact intervals wait for device evidence.", 12, 400, MUT, w="fill"),
        flex="col", gap=8, p=14, bg=PAPER, stroke=LINE, rounded=12, w="fill")
    top = F(T("Offline sync and replay handling", 26, 700, INK, w="fill")
            + T("BIZ-05 · Fluent 2 operations board · MOD-02 device layer + MOD-14 integrations · Sample commands", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    timeline = panel("Outage window timeline (sample clock)",
                     F(chip("09:38 disconnect", ERR_BG, ERR) + chip("09:41 CMD-8841 queued twice", WARN_BG, WARN)
                       + chip("09:44 CMD-8842 expires", WARN_BG, WARN) + chip("09:52 reconnect", CONT, PRI)
                       + chip("09:53 reconcile opens 2 discrepancies", OK_BG, OK), flex="row", gap=6, w="fill")
                     + kv("DISC-01 occupancy mismatch L-08", "ACT-03 inspection before custody advances")
                     + kv("DISC-02 door report gap L-11", "Fresh report on next controller cycle"))
    cols = F(seq + side, flex="row", gap=16, items="start", w="fill")
    foot = F(timeline + rules("PHY-RULE-1", "SM-DOOR CommandPending", "PROC-11 incidents")
             + T("Offline defaults stay fail-closed: no cached credential opens a door without platform validation until the Security Engineer rules otherwise.", 12, 400, MUT, w="fill"),
             flex="col", gap=6, p=12, bg=CONT, rounded=12, w="fill")
    return F(top + cols + foot, name="BIZ-05 Offline sync and replay handling", w=1440, h=900, bg=FLU_BG, flex="col", gap=14, p=24)


SCREENS = {
    "biz-01-design-system-board": biz01,
    "biz-02-assignment-decision": biz02,
    "biz-03-rental-pricing": biz03,
    "biz-04-evidence-chain": biz04,
    "biz-05-sync-replay": biz05,
}


def main():
    ensure_seed()
    for d in (FIG_OUT, PNG_OUT, PDF_OUT):
        d.mkdir(parents=True, exist_ok=True)
    pdfs = []
    for name, builder in SCREENS.items():
        fig = FIG_OUT / f"{name}.fig"
        shutil.copyfile(SEED, fig)
        run(["openpencil", "eval", str(fig), "--stdin", "-w"], input_text=CLEAR_JS)
        af = FIG_OUT / f"{name}.args.json"
        af.write_text(json.dumps({"jsx": builder(), "x": 0, "y": 0}))
        out = run(["openpencil", "tool", "call", "render", str(fig),
                   "--args-file", str(af), "-w"])
        af.unlink(missing_ok=True)
        node_id = json.loads(out[out.index("{"):])["id"]
        print(name, "frame id", node_id)
        png = PNG_OUT / f"{name}.png"
        pdf = PDF_OUT / f"{name}.pdf"
        run(["openpencil", "export", str(fig), "-f", "png", "--node", node_id, "-o", str(png)])
        run(["openpencil", "export", str(fig), "-f", "pdf", "--node", node_id, "-o", str(pdf)])
        pdfs.append(pdf)
        print(f"{name}: fig={fig.stat().st_size} png={png.stat().st_size} pdf={pdf.stat().st_size}")
    from pypdf import PdfReader, PdfWriter
    writer = PdfWriter()
    for pdf in pdfs:
        with open(pdf, "rb") as fh:
            for page in PdfReader(fh).pages:
                writer.add_page(page)
    merged = PDF_OUT / "business-logic-mockups.pdf"
    with open(merged, "wb") as fh:
        writer.write(fh)
    print(f"merged {merged} pages={len(writer.pages)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
