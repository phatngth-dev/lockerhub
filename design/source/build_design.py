#!/usr/bin/env python3
"""Build the LockSys design pack natively with the OpenPencil CLI (headless).

Rebuilt from scratch (2026-12-15, owner direction) in the taphoa-pos-dev3
modular layout: one builder per pack, page boards plus screen frames,
per-frame PNG/PDF exports, audience decks, and a merged whole-pack PDF.

Design-system mapping (owner direction, supersedes the Phase 05 mapping):
  Office web            Material 3 adaptive (rail, app bar, data tables)
  Operator/recipient    Material 3 phone (PWA-first, 390x844)
  Kiosk                 Fluent 2 (large touch, high contrast, linear flow)
  CLI                   terminal conventions (frames in legacy mockup set)
  API/developer         Material 3 web documentation surface

Every frame carries Phase 03 traces (SM/BR/INV/CMD) and honest state
wording. Sample values carry Assumption labels where no source exists.

Usage: /tmp/opencode/pdfvenv/bin/python design/source/build_design.py
Outputs: design/grocery-style sources under design/source/frames/*.fig,
screens design/mockups/screens/*.png, pages design/mockups/pages/*.png,
PDFs design/mockups/*.pdf, decks design/presentations/*.pdf.
"""
import json
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
FIG_OUT = HERE / "frames"
SCREEN_OUT = ROOT / "design" / "mockups" / "screens"
PAGE_OUT = ROOT / "design" / "mockups" / "pages"
PDF_OUT = ROOT / "design" / "mockups"
DECK_OUT = ROOT / "design" / "presentations"
SURFACE = "#FFFFFF"
CONT = "#EFF6FF"
FLU_BG = "#F5F5F5"
FLU_DARK = "#0F2A5C"

sys.path.insert(0, str(HERE))
from mockup_kit import (  # noqa: E402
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
    col = F(T(label, 13, 400, MUT) + T(value, 13, 700, INK), flex="row", justify="between", py=5, w="fill")
    if note:
        col = F(col + T(note, 11, 400, MUT, w="fill"), flex="col", gap=1, w="fill")
    return col


def rules(*labels):
    row = ""
    for lab in labels:
        row += chip(lab, CONT, PRI)
    return F(row, flex="row", gap=6, w="fill")


def panel(title, body_jsx, bg=PAPER):
    return F(T(title, 15, 700, INK, w="fill") + body_jsx, flex="col", gap=6, p=14,
             bg=bg, stroke=LINE, rounded=16, w="fill")


def step_row(num, label, detail, state):
    if state == "done":
        dot_bg, dot_fg, cb, cf, ct, dt = OK, "#FFFFFF", OK_BG, OK, "DONE", "OK"
    elif state == "current":
        dot_bg, dot_fg, cb, cf, ct, dt = PRI, "#FFFFFF", CONT, PRI, "NOW", str(num)
    else:
        dot_bg, dot_fg, cb, cf, ct, dt = "#E5E7EB", MUT, "#F3F4F6", MUT, "WAITING", str(num)
    dot = F(T(dt, 12, 700, dot_fg, align="center"), w=34, h=34, bg=dot_bg, rounded=17, justify="center", items="center")
    txt = F(T(label, 14, 700, INK if state != "waiting" else MUT, w="fill")
            + T(detail, 12, 400, BODY if state != "waiting" else MUT, w="fill"),
            flex="col", gap=2, grow=1)
    return F(dot + txt + chip(ct, cb, cf), flex="row", gap=10, items="center", py=4, w="fill")


def m3_head(title, sub):
    return F(T("LockSys", 15, 700, PRI, w="fill") + T(title, 24, 700, INK, w="fill")
             + T(sub, 12, 400, MUT, w="fill"), flex="col", gap=3, w="fill")


def web_shell(title, sub, active, content):
    nav_items = ""
    for lab in ["Dashboard", "Facilities", "Lockers", "Assignments", "Parcels", "Exceptions", "Billing", "Settings"]:
        bgc = CONT if lab == active else PAPER
        nav_items += F(T(lab, 13, 700 if lab == active else 400, PRI if lab == active else INK, w="fill"),
                       flex="col", p=10, bg=bgc, rounded=9999, w="fill")
    rail = F(T("LockSys", 17, 700, PRI, w="fill")
             + F(nav_items, flex="col", gap=4, w="fill")
             + T("Tenant: Acme Corp (acme)", 12, 700, INK, w="fill")
             + T("Tenant switch records audit event.", 11, 400, MUT, w="fill"),
             flex="col", gap=12, p=14, bg=PAPER, stroke=LINE, rounded=20, w=208)
    head = F(T(title, 26, 700, INK, w="fill") + T(sub, 13, 400, MUT, w="fill"), flex="col", gap=3, w="fill")
    body = F(head + content, flex="col", gap=12, grow=1)
    return F(rail + body, name=f"WEB {title}", w=1440, h=900, bg=FLU_BG, flex="row", gap=16, items="start", p=24)


# ---------------- P00 cover ----------------
def p00():
    stats = F(
        F(T("24", 30, 700, PRI, align="center", w="fill") + T("BOARDS", 11, 700, MUT, align="center", w="fill"), flex="col", gap=2, grow=1)
        + F(T("93", 30, 700, PRI, align="center", w="fill") + T("TOKENS", 11, 700, MUT, align="center", w="fill"), flex="col", gap=2, grow=1)
        + F(T("57+", 30, 700, PRI, align="center", w="fill") + T("SCREENS INVENTORIED", 11, 700, MUT, align="center", w="fill"), flex="col", gap=2, grow=1)
        + F(T("10", 30, 700, PRI, align="center", w="fill") + T("STATE MACHINES TRACED", 11, 700, MUT, align="center", w="fill"), flex="col", gap=2, grow=1),
        flex="row", gap=10, w="fill")
    rows = ""
    for num, name, sysname in [
        ("00", "Cover and pack index", "This board"),
        ("01", "Design system board", "M3 web + Fluent kiosk + shared tokens"),
        ("02", "Office web dashboard and exceptions", "Material 3 adaptive"),
        ("03", "Office web lockers and assignment", "Material 3 adaptive"),
        ("04", "Operator deposit confirmation", "Material 3 phone"),
        ("05", "Operator offline queue and sync", "Material 3 phone"),
        ("06", "Recipient pickup", "Material 3 phone"),
        ("07", "Kiosk self-service flow", "Fluent 2 kiosk"),
        ("08", "Rental pricing and settlement", "Material 3 phone"),
        ("09", "Evidence custody chain", "Material 3 adaptive"),
        ("10", "System design map", "Surfaces to aggregates to devices"),
        ("11", "Journeys and process lanes", "UJ-01 to UJ-05 over PROC-01..13"),
    ]:
        rows += F(T(num, 14, 700, PRI) + T(name, 14, 700, INK, w="fill") + T(sysname, 12, 400, MUT),
                  flex="row", gap=14, items="center", py=9, w="fill")
    idx = panel("Pack contents. Read in order.", F(rows, flex="col", w="fill"))
    note = F(T("How to read this pack", 15, 700, INK, w="fill")
             + T("Each board names its design system, owning module, and Phase 03 traces as chips. Sample people, prices, hashes, and clock times carry Assumption labels. No frame claims product behaviour.", 13, 400, BODY, w="fill")
             + rules("DEC-P00-01 pending", "M3 web", "Fluent kiosk", "SM traces"),
             flex="col", gap=6, p=14, bg=CONT, rounded=16, w="fill")
    head = F(T("LockSys Design Pack", 34, 700, "#FFFFFF", w="fill")
             + T("Rebuilt from scratch 2026-12-15. Modular boards over Phase 03 domain records. Seed blue #1E40AF shared across systems.", 14, 400, "#DBEAFE", w="fill"),
             flex="col", gap=4, p=24, bg=PRI, rounded=20, w="fill")
    return F(head + stats + idx + note, name="00 Cover and pack index", w=1440, h=900, bg=FLU_BG, flex="col", gap=14, p=24)


# ---------------- P01 design system board ----------------
def p01():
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
        F(T("Material 3 (web + phone)", 15, 700, INK, w="fill")
          + T("Nav rail, app bar, cards, sheets, chips. Rounded 16 to 28. Tonal containers.", 12, 400, BODY, w="fill")
          + rules("Office web", "Operator PWA", "Recipient"), flex="col", gap=6, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
        + F(T("Fluent 2 (kiosk)", 15, 700, INK, w="fill")
            + T("Large touch targets, square corners, high contrast. Linear step flow.", 12, 400, BODY, w="fill")
            + rules("Kiosk only", "Vendor UI labelled"), flex="col", gap=6, p=14, bg=PAPER, stroke=LINE, rounded=4, grow=1),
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
             + T("One seed colour, two system dialects. Shared semantic tokens carry brand. Each surface speaks one dialect only.", 13, 400, "#DBEAFE", w="fill"),
             flex="col", gap=4, p=20, bg=PRI, rounded=20, w="fill")
    body = (
        sect("01", "System mapping", "Owner direction 2026-12-15. Supersedes the Phase 05 Fluent-office mapping.")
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
    return F(head + body, name="01 Design system board", w=1440, h=1500, bg=FLU_BG, flex="col", gap=12, p=24)


# ---------------- P02 office web dashboard (M3) ----------------
def p02():
    cards = F(
        F(T("Open exceptions", 12, 700, MUT, w="fill") + T("42", 28, 700, ERR, w="fill") + T("7 critical (sample)", 12, 400, BODY, w="fill"), flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
        + F(T("Devices online", 12, 700, MUT, w="fill") + T("96%", 28, 700, OK, w="fill") + T("Bank C-1 offline 12 min", 12, 400, BODY, w="fill"), flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
        + F(T("Pickups today", 12, 700, MUT, w="fill") + T("318", 28, 700, PRI, w="fill") + T("12 await door evidence", 12, 400, BODY, w="fill"), flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
        + F(T("Occupancy", 12, 700, MUT, w="fill") + T("71%", 28, 700, INK, w="fill") + T("Zone C fullest (sample)", 12, 400, BODY, w="fill"), flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1),
        flex="row", gap=12, w="fill")
    def exc(sev, sc, txt, meta, action):
        left = F(chip(sev, sc[1], sc[0]) + T(txt, 13, 700, INK, w="fill") + T(meta, 12, 400, MUT, w="fill"), flex="col", gap=3, grow=1)
        btn = F(T(action, 13, 700, "#FFFFFF", align="center"), bg=PRI, rounded=9999, px=18, py=9, justify="center")
        return F(left + btn, flex="row", gap=12, items="center", py=10, w="fill")
    table = panel("Exception queue (sample rows)",
                  exc("CRITICAL", (ERR, ERR_BG), "Door forced alarm, Bank C-3", "C-31 · Central Campus · 12 min · Unassigned", "Review")
                  + exc("CRITICAL", (ERR, ERR_BG), "Controller offline, Bank A", "A-14 · Central Campus · 42 min · S. Patel", "Review")
                  + exc("HIGH", (WARN, WARN_BG), "Door did not close after deposit", "L-08 · Zone C · CMD-8841 · 8 min", "Review")
                  + exc("HIGH", (WARN, WARN_BG), "Credential expired at pickup", "L-08 · Zone C · Recipient C-118 · 26 min", "Review")
                  + exc("MEDIUM", (PRI, CONT), "Parcel overdue 2 days", "P-221 · L-08 · Hold timing Contradictory", "Review")
                  + rules("EX-03 jam", "EX-06 credential", "PROC-11 incidents"))
    content = F(cards + table, flex="col", gap=12, w="fill")
    return web_shell("Operations dashboard", "WEB dashboard · Material 3 adaptive · Sample data", "Dashboard", content)


# ---------------- P03 office web lockers + assignment (M3) ----------------
def p03():
    def cand(name, meta, verdict, color, bgc):
        left = F(T(name, 15, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    def cell(lab, st, bgc, fg):
        return F(T(lab, 12, 700, fg, align="center", w="fill") + T(st, 10, 400, fg, align="center", w="fill"),
                 flex="col", gap=1, p=8, bg=bgc, rounded=12, grow=1, justify="center")
    grid_rows = F(
        F(cell("L-07", "READY", OK_BG, OK) + cell("L-08", "SELECTED", PRI, "#FFFFFF") + cell("L-09", "TOO SMALL", ERR_BG, ERR)
          + cell("L-10", "READY", OK_BG, OK) + cell("L-11", "RESERVED", WARN_BG, WARN) + cell("L-12", "OTHER TENANT", "#F3F4F6", MUT), flex="row", gap=8, w="fill"),
        flex="col", gap=8, w="fill")
    grid = panel("Bank C-1 grid at decision time (sample)", grid_rows)
    cands = panel("Candidates for parcel P-221",
                  cand("L-08, Zone C, Bank C-1", "Size L. Security standard. Ready. Same tenant.", "SELECTED", OK, OK_BG)
                  + cand("L-09, Zone C", "Size S. Parcel needs L.", "REJECTED: SIZE", ERR, ERR_BG)
                  + cand("L-15, Zone C", "Size L. Maintenance hold WO-104.", "EXCLUDED: MAINTENANCE", WARN, WARN_BG))
    checks = panel("Assignment checks in order",
                   T("1. Tenant match. 2. Size fits. 3. Security clears. 4. Ready plus fresh door reports. 5. No live overlap.", 13, 400, BODY, w="fill")
                   + rules("BR-01", "INV-02", "SM-ASSIGN")
                   + T("Priority among passing candidates: Assumption. Domain Expert owns the order ruling.", 12, 700, WARN, w="fill")
                   + F(F(T("Confirm L-08", 14, 700, "#FFFFFF", align="center"), bg=PRI, rounded=9999, px=18, py=11, justify="center")
                       + F(T("Override FR-017", 14, 700, PRI, align="center"), stroke=PRI, rounded=9999, px=18, py=11, justify="center"),
                       flex="row", gap=10, w="fill"))
    content = F(cands + checks + grid, flex="col", gap=12, w="fill")
    return web_shell("Lockers and assignment", "WEB lockers · Material 3 adaptive · MOD-02 + MOD-03", "Lockers", content)


# ---------------- P04 operator deposit (M3 phone) ----------------
def p04():
    target = F(T("TARGET COMPARTMENT", 11, 700, PRI, w="fill") + T("Locker L-08, Zone C", 24, 700, INK, w="fill")
               + T("Bank C-1, Central Campus. Parcel P-221, recipient C-118.", 13, 400, BODY, w="fill")
               + T("Deposit opens L-08 and no other compartment.", 13, 400, MUT, w="fill"),
               flex="col", gap=3, p=14, bg=CONT, rounded=16, w="fill")
    steps = F(T("Deposit progress", 16, 700, INK, w="fill")
              + step_row(1, "Credential accepted", "Passed at 09:41. Server recorded it.", "done")
              + step_row(2, "Command submitted", "CMD-8841 sent to the L-08 controller.", "done")
              + step_row(3, "Acknowledged", "Controller accepted CMD-8841 at 09:41.", "done")
              + step_row(4, "Door observed", "Waiting for a door sensor report.", "current")
              + step_row(5, "Deposit confirmed", "After door-closed and occupied reports for L-08.", "waiting")
              + rules("SM-PARCEL", "PHY-RULE-1", "CMD-8841"),
              flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    jam = F(T("Jammed-door variant", 14, 700, ERR, w="fill")
            + T("After 30 seconds with the door open: Door did not close. Deposit stays unconfirmed.", 13, 400, BODY, w="fill")
            + T("Keep clear. Contact support with CMD-8841. Do not mark complete.", 13, 400, BODY, w="fill"),
            flex="col", gap=3, p=12, bg=ERR_BG, rounded=12, w="fill")
    btn1 = F(T("Waiting for door report", 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn2 = F(T("Contact support", 15, 700, PRI, align="center", w="fill"), stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    return F(m3_head("Deposit confirmation", "OPS deposit · Material 3 phone · SCR-OPS-004")
             + target + steps + jam + btn1 + btn2 + T("Text follows sensor reports.", 12, 400, MUT, w="fill"),
             name="04 Operator deposit confirmation", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)


# ---------------- P05 operator offline + sync (M3 phone) ----------------
def p05():
    banner = F(T("Offline. No network connection.", 15, 700, "#92400E", w="fill")
               + T("Actions queue on this device. The server received nothing yet.", 13, 400, BODY, w="fill"),
               flex="col", gap=3, p=12, bg=WARN_BG, rounded=12, w="fill")
    def qitem(title, meta, note):
        txt = F(T(title, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill") + T(note, 12, 400, MUT, w="fill"), flex="col", gap=2, grow=1)
        return F(txt + chip("QUEUED", WARN_BG, WARN), flex="row", gap=10, items="center", py=8, w="fill")
    queue = F(T("Queued actions (3)", 16, 700, INK, w="fill")
              + qitem("Deposit confirmation for L-08", "Queued 09:38 · Parcel P-221 · CMD-8841", "Not sent. No server acknowledgement.")
              + qitem("Door-closed report for L-08", "Queued 09:40 · Deposit step 4 of 5", "Not sent. Deposit stays unconfirmed.")
              + qitem("Pickup start for L-08", "Queued 09:41 · Recipient C-118", "Not sent. Pickup stays incomplete."),
              flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    sync = F(T("On reconnect", 15, 700, PRI, w="fill")
             + T("Queue sends oldest first. Duplicate CMD-8841 rejected by idempotency key. Expired commands actuate no door. Custody steps wait for evidence.", 13, 400, BODY, w="fill")
             + rules("CMD-01..09", "EVT-01..12", "EX-07 offline"),
             flex="col", gap=4, p=12, bg=CONT, rounded=12, w="fill")
    btn = F(T("Waiting for connection", 15, 700, MUT, align="center", w="fill"), bg="#F3F4F6", rounded=9999, py=13, justify="center", items="center", w="fill")
    return F(m3_head("Offline queue", "OPS offline · Material 3 phone · SCR-OPS-006") + banner + queue + sync + btn
             + T("Tell no recipient that a deposit succeeded until server acknowledgement.", 12, 400, MUT, w="fill"),
             name="05 Operator offline queue and sync", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)


# ---------------- P06 recipient pickup (M3 phone) ----------------
def p06():
    expired = F(T("Credential expired", 16, 700, ERR, w="fill")
                + T("Your credential expired at 08:00 today. L-08 stays closed and no door opened.", 13, 400, BODY, w="fill"),
                flex="col", gap=3, p=12, bg=ERR_BG, rounded=12, w="fill")
    detail = F(kv("Parcel", "P-221") + kv("Locker", "L-08, Zone C, Central Campus")
               + kv("Credential", "Expired 08:00 today") + kv("Parcel state", "Still in L-08. Pickup incomplete."),
               flex="col", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    def sstep(n, title, text):
        dot = F(T(str(n), 12, 700, "#FFFFFF", align="center"), w=30, h=30, bg=PRI, rounded=15, justify="center", items="center")
        txt = F(T(title, 14, 700, INK, w="fill") + T(text, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(dot + txt, flex="row", gap=10, items="center", w="fill")
    support = F(T("Get a fresh credential", 16, 700, INK, w="fill")
                + sstep(1, "Call support on 0800 555 0142", "07:00 to 22:00. Press option 2 for pickup help.")
                + sstep(2, "Quote parcel P-221 and locker L-08", "Support checks identity, then sends a new credential.")
                + sstep(3, "Use the new credential at L-08", "Share no code. Support sends no code by voice."),
                flex="col", gap=8, p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    rule = F(T("When pickup completes", 14, 700, PRI, w="fill")
             + T("After L-08 reports door closed and compartment empty. Credential acceptance alone completes no pickup.", 13, 400, BODY, w="fill")
             + rules("SM-PARCEL", "BR-19"),
             flex="col", gap=4, p=12, bg=CONT, rounded=12, w="fill")
    btn1 = F(T("Contact support", 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn2 = F(T("Request new credential", 15, 700, PRI, align="center", w="fill"), stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    return F(m3_head("Pick up parcel P-221", "REC pickup · Material 3 phone · SCR-REC-007") + expired + detail + support + rule + btn1 + btn2,
             name="06 Recipient pickup", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)


# ---------------- P07 kiosk Fluent flow board ----------------
def p07():
    def kpanel(num, title, body_lines, accent=False):
        bgc = FLU_DARK if accent else PAPER
        fg = "#FFFFFF" if accent else INK
        sub = "#BFDBFE" if accent else BODY
        inner = T(f"STEP {num}", 13, 700, "#93C5FD" if accent else PRI, w="fill") + T(title, 22, 700, fg, w="fill")
        for bl in body_lines:
            inner += T(bl, 13, 400, sub, w="fill")
        return F(inner, flex="col", gap=6, p=16, bg=bgc, rounded=4, grow=1)
    s1 = kpanel(1, "Welcome", ["Touch to start pickup.", "Large type. One action per screen.", "Session wipes after 60 seconds idle (sample value)."], accent=True)
    s2 = kpanel(2, "Authenticate", ["Badge or PIN, then parcel code.", "Wrong code three times locks the credential (BR-15).", "Support number stays on screen."])
    s3 = kpanel(3, "Locker L-08", ["Compartment named before any door moves.", "Command CMD-8841 goes to L-08 only.", "Door state reports drive the next line."])
    s4 = kpanel(4, "Door observed", ["Open report, then close plus empty.", "Take the parcel, close the door.", "Done only after closed and empty reports."])
    row = F(s1 + s2 + s3 + s4, flex="row", gap=12, items="start", w="fill")
    err = F(T("Door did not close (30 seconds, sample timer)", 15, 700, ERR, w="fill")
            + T("Deposit and pickup stay unconfirmed. Screen keeps the compartment context and calls support. Timeout values stay Unknown per tenant policy until hardware evidence lands.", 13, 400, BODY, w="fill")
            + rules("Fluent 2 kiosk", "SM-DOOR", "EX-03 jam"),
            flex="col", gap=4, p=14, bg=ERR_BG, rounded=4, w="fill")
    top = F(T("Kiosk self-service flow", 28, 700, INK, w="fill")
            + T("KIOSK flow · Fluent 2 · Vendor UI labelled where LockSys owns the screen · Session data wipes on expiry", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    big = F(F(T("Begin pickup", 17, 700, "#FFFFFF", align="center"), bg=PRI, rounded=4, px=28, py=16, justify="center")
            + F(T("Get help", 17, 700, PRI, align="center"), stroke=PRI, rounded=4, px=28, py=16, justify="center"),
            flex="row", gap=12)
    return F(top + row + err + big, name="07 Kiosk self-service flow", w=1440, h=900, bg="#FFFFFF", flex="col", gap=14, p=24)


# ---------------- P08 rental pricing (M3 phone) ----------------
def p08():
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


# ---------------- P09 evidence chain (M3 adaptive) ----------------
def p09():
    def ev(time, title, actor, ref, hot=False):
        dot = F(T("E", 11, 700, "#FFFFFF", align="center"), w=28, h=28, bg=ERR if hot else PRI, rounded=14, justify="center", items="center")
        txt = F(T(title, 14, 700, INK, w="fill") + T(f"{time} - {actor} - {ref}", 12, 400, MUT, w="fill"), flex="col", gap=2, grow=1)
        return F(dot + txt, flex="row", gap=10, items="center", py=8, w="fill")
    chain = panel("Custody chain: item EV-1042 (sample)",
                  ev("Day 1, 09:12", "Registered at deposit", "ACT-07 Evidence Officer", "EVT-1042-01, append-only")
                  + ev("Day 1, 09:20", "Custody to vault locker V-03", "ACT-07", "Door closed and occupied evidence")
                  + ev("Day 3, 11:04", "Access for lab transfer", "ACT-07 + ACT-11 review", "Credential and clearance checked")
                  + ev("Day 3, 11:31", "Returned to V-03", "ACT-07", "Occupancy evidence matches")
                  + ev("Day 5, 08:15", "Legal hold placed", "ACT-11 Security Auditor", "Disposal blocked", hot=True)
                  + rules("SM-EVIDENCE", "INV audit append-only", "BR-21 retention"))
    side = panel("Chain controls",
                 kv("Chain integrity", "Hash-linked records", "Sample hashes omitted. Algorithm: Assumption.")
                 + kv("Legal hold", "Active. Disposal blocked.", "Release needs ACT-11 record.")
                 + kv("Retention", "Period Unknown", "A13 owns per-class periods.")
                 + F(F(T("Export custody chain", 14, 700, "#FFFFFF", align="center"), bg=PRI, rounded=9999, px=18, py=11, justify="center")
                     + F(T("Place legal hold", 14, 700, ERR, align="center"), stroke=ERR, rounded=9999, px=18, py=11, justify="center"), flex="row", gap=10, w="fill")
                 + T("Export writes a signed bundle. Deletion follows retention expiry and hold release.", 12, 400, MUT, w="fill"))
    verify = panel("Chain verification strip (sample)",
                   F(chip("EVT-01 registered", CONT, PRI) + chip("EVT-02 custody", CONT, PRI) + chip("EVT-03 access", CONT, PRI)
                     + chip("EVT-04 returned", CONT, PRI) + chip("EVT-05 hold", ERR_BG, ERR), flex="row", gap=6, w="fill")
                   + kv("Export bundle", "Chain records + actor directory + hold records")
                   + kv("Disposal gate", "Retention expiry AND hold released AND ACT-11 record"))
    cols = F(chain + side, flex="row", gap=16, items="start", grow=1)
    content = F(cols + verify, flex="col", gap=12, w="fill")
    return web_shell("Evidence custody chain", "WEB evidence · Material 3 adaptive · MOD-07", "Parcels", content)


# ---------------- P10 system design map ----------------
def p10():
    def box(title, lines, accent=False):
        fg = "#FFFFFF" if accent else INK
        sg = "#BFDBFE" if accent else BODY
        inner = T(title, 15, 700, fg, w="fill")
        for ln in lines:
            inner += T(ln, 12, 400, sg, w="fill")
        return F(inner, flex="col", gap=4, p=14, bg=PRI if accent else PAPER, stroke=None if accent else LINE, rounded=16, grow=1)
    surfaces = F(
        box("Office web (M3)", ["Tenant selector. Dashboard, lockers, exceptions, billing.", "MOD-01, 02, 10, 11, 13"])
        + box("Operator + recipient (M3 phone)", ["Deposit ladder, pickup, offline queue.", "MOD-03, 04, 05, 06, 08"])
        + box("Kiosk (Fluent 2)", ["Linear touch flow. Session wipe.", "MOD-04, 02 device leg"], accent=True)
        + box("CLI + partner API", ["Provisioning, diagnostics, webhooks.", "MOD-13, 14"], accent=True),
        flex="row", gap=12, w="fill")
    arrow = F(T("HTTPS / OAuth  -  device gateway mTLS  -  MQTT 5 topics  -  webhooks (all Proposed contracts, Phase 09 owns values)", 13, 700, PRI, align="center", w="fill"),
              flex="row", p=10, bg=CONT, rounded=9999, justify="center", w="fill")
    domain = F(
        box("Platform kernel", ["Tenants MOD-01. Facilities MOD-02. Identity MOD-13.", "Shared by every vertical."])
        + box("Assignment + credentials", ["Assignment Engine MOD-03. Access MOD-04.", "SM-ASSIGN, SM-CRED."])
        + box("Custody domains (separate)", ["Parcels MOD-05. Rentals MOD-09. Keys MOD-08.", "IT Assets MOD-06. Evidence MOD-07."])
        + box("Commerce + ops", ["Billing MOD-10. Pricing MOD-15. Maintenance MOD-11.", "Notifications MOD-12. Integrations MOD-14."]),
        flex="row", gap=12, w="fill")
    lower = F(
        box("Device layer (MOD-02 leg)", ["Controllers report door, latch, occupancy, tamper.", "Commands carry correlation ID, expiry, idempotency key."])
        + box("Physical truth rule", ["PHY-RULE-1: sensor evidence completes steps.", "Command sent or acknowledged never completes custody."], accent=True)
        + box("Offline default", ["Fail-closed until Security Engineer rules.", "Queued marks device storage only."]),
        flex="row", gap=12, w="fill")
    top = F(T("System design map", 26, 700, INK, w="fill")
            + T("Surfaces to domain aggregates to devices. Phase 03 records govern every box. Values stay Proposed until Phases 06-10 decide them.", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    return F(top + surfaces + arrow + domain + lower + rules("AGG-01..13", "INV-01..35", "CMD-01..09", "EVT-01..12"),
             name="10 System design map", w=1440, h=1100, bg=FLU_BG, flex="col", gap=14, p=24)


# ---------------- P11 journeys board ----------------
def p11():
    def lane(uj, title, steps, refs):
        inner = T(f"{uj}  {title}", 15, 700, INK, w="fill")
        for i, s in enumerate(steps, 1):
            inner += F(T(str(i), 12, 700, "#FFFFFF", align="center"), w=26, h=26, bg=PRI, rounded=13, justify="center", items="center") \
                     if False else T(f"{i}. {s}", 13, 400, BODY, w="fill")
        inner += rules(*refs)
        return F(inner, flex="col", gap=5, p=14, bg=PAPER, stroke=LINE, rounded=16, grow=1)
    lanes_top = F(
        lane("UJ-01", "Tenant onboarding", ["Tenant record created", "Facility hierarchy built", "Devices registered and paired", "Health verified, site accepted"], ["PROC-01", "PROC-02", "PROC-03"])
        + lane("UJ-02", "Parcel deposit and pickup", ["Courier deposits on evidence", "Recipient notified", "Pickup completes on empty report"], ["PROC-04", "PROC-05", "SM-PARCEL"]),
        flex="row", gap=12, items="start", w="fill")
    lanes_mid = F(
        lane("UJ-03", "IT asset checkout", ["Badge plus PIN at kiosk", "Battery at 80 percent or higher", "Charging locker opens, custody logs"], ["PROC-07", "SM-ITASSET", "BR battery rule"])
        + lane("UJ-04", "Evidence custody", ["Register item, chain starts", "Transfers append events", "Hold blocks disposal"], ["PROC-07", "SM-EVIDENCE", "INV legal hold"]),
        flex="row", gap=12, items="start", w="fill")
    lanes_bot = F(
        lane("UJ-05", "Rental lifecycle", ["Reserve and bind compartment", "Metered stay, renew or return", "Settle on confirmed release"], ["PROC-06", "PROC-08", "SM-RENTAL"])
        + panel("Reading rule", T("Every lane separates software intent from hardware confirmation. Exception exits route to PROC-11. Timing values stay open where Phase 03 records them Contradictory.", 13, 400, BODY, w="fill")),
        flex="row", gap=12, items="start", w="fill")
    top = F(T("Journeys and process lanes", 26, 700, INK, w="fill")
            + T("Five priority journeys over thirteen lifecycle processes. Each step cites its Phase 03 machine or process.", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    return F(top + lanes_top + lanes_mid + lanes_bot, name="11 Journeys and process lanes", w=1440, h=1100, bg=FLU_BG, flex="col", gap=14, p=24)


# ---------------- P12 tenants onboarding wizard (M3 web) ----------------
def p12():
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


# ---------------- P13 facilities and devices (M3 web) ----------------
def p13():
    tree = panel("Facility hierarchy (sample)",
                 kv("Acme Corp tenant", "1 tenant")
                 + kv("Central Campus site", "2 zones")
                 + kv("Zone C", "Bank C-1: 12 compartments")
                 + kv("Zone A", "Bank A-1: 8 compartments")
                 + rules("PROC-02 deployment", "SM-DEVICE"))
    devices = panel("Device registry (sample rows)",
                    kv("CTRL-C1 Bank C-1", "Online. Firmware recorded per model.")
                    + kv("CTRL-A1 Bank A-1", "Offline 12 min. Reports stale.")
                    + kv("CTRL-V3 Vault", "Online. Tamper none reported.")
                    + T("Firmware, protocol, and sensor capability stay Unknown per model until a device profile record lands (GOV-CONSULT bar).", 12, 400, WARN, w="fill"))
    content = F(tree + devices, flex="col", gap=12, w="fill")
    return web_shell("Facilities and devices", "WEB facilities · Material 3 adaptive · MOD-02", "Facilities", content)


# ---------------- P14 credentials and revocation (M3 web) ----------------
def p14():
    def cred(name, meta, verdict, color, bgc):
        left = F(T(name, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    table = panel("Credentials (sample rows)",
                  cred("PIN, recipient C-118", "Issued Day 1. Single-use for pickup.", "ACTIVE", OK, OK_BG)
                  + cred("QR JWT, courier staff", "Short-lived. Rotation Unknown.", "ACTIVE", OK, OK_BG)
                  + cred("RFID card, technician", "Revoked Day 4. No reactivation.", "REVOKED", ERR, ERR_BG)
                  + cred("Guest pass, visitor", "Expires in 2 hours (sample).", "EXPIRING", WARN, WARN_BG)
                  + rules("FR-024", "KPI-06 revocation latency", "SM-CRED"))
    confirm = panel("Revoke credential",
                    T("Revocation invalidates instantly in source wording (FR-024). Measurement follows KPI-06: record timestamp to effective timestamp, median and p95.", 13, 400, BODY, w="fill")
                    + F(F(T("Revoke selected credential", 14, 700, "#FFFFFF", align="center"), bg=ERR, rounded=9999, px=18, py=11, justify="center")
                        + F(T("Cancel", 14, 700, PRI, align="center"), stroke=PRI, rounded=9999, px=18, py=11, justify="center"), flex="row", gap=10, w="fill"))
    content = F(table + confirm, flex="col", gap=12, w="fill")
    return web_shell("Credentials and revocation", "WEB credentials · Material 3 adaptive · MOD-04", "Parcels", content)


# ---------------- P15 billing invoices (M3 web) ----------------
def p15():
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


# ---------------- P16 maintenance work orders (M3 web) ----------------
def p16():
    def worow(name, meta, verdict, color, bgc):
        left = F(T(name, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    queue = panel("Work orders (sample)",
                  worow("WO-104 Bank C-1 door jam", "Raised by EX-03. Technician ACT-08.", "IN PROGRESS", PRI, CONT)
                  + worow("WO-105 L-06 latch fault", "Awaits parts. Fault history attached.", "AWAITING PARTS", WARN, WARN_BG)
                  + worow("WO-101 Bank A inspection", "Preventive schedule (sample).", "SCHEDULED", MUT, "#F3F4F6")
                  + rules("SM-MAINT", "PROC-10", "Ruling E ownership"))
    detail = panel("WO-104 detail",
                   kv("State", "In progress (SM-MAINT)")
                   + kv("Safe path", "Technician test commands only under maintenance mode.")
                   + kv("Return to service", "Fresh readings plus ACT-03 verification.")
                   + T("Preventive triggers and missed-window thresholds stay Unknown (SM-INDEX open values).", 12, 400, WARN, w="fill"))
    content = F(queue + detail, flex="col", gap=12, w="fill")
    return web_shell("Maintenance work orders", "WEB maintenance · Material 3 adaptive · MOD-11", "Dashboard", content)


# ---------------- P17 identity users and roles (M3 web) ----------------
def p17():
    def urow(name, meta, verdict, color, bgc):
        left = F(T(name, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    users = panel("Users and roles (sample rows)",
                  urow("S. Patel, Site Manager", "ACT-03. MFA enrolled.", "MFA ON", OK, OK_BG)
                  + urow("J. Ortiz, Technician", "ACT-08. MFA pending.", "MFA PENDING", WARN, WARN_BG)
                  + urow("Auditor (external)", "ACT-11. Read-only export scope.", "READ ONLY", PRI, CONT)
                  + urow("Support lead", "ACT-12. Elevated access governed.", "GOVERNED", PRI, CONT)
                  + rules("SEC authorization rows", "MOD-13 identity", "PRC-CAT roles"))
    note = panel("Authorization rules on screen",
                 T("Delivery roles grant no runtime authorization. Support elevation records actor, reason, and expiry. Auditor scope reads exports and trails, never custody writes.", 13, 400, BODY, w="fill"))
    content = F(users + note, flex="col", gap=12, w="fill")
    return web_shell("Identity, users, and roles", "WEB identity · Material 3 adaptive · MOD-13", "Settings", content)


# ---------------- P18 integrations and webhooks (M3 web) ----------------
def p18():
    def eprow(name, meta, verdict, color, bgc):
        left = F(T(name, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    eps = panel("Webhook endpoints (sample)",
                eprow("Partner orders intake", "Inbound events. Signing secret per tenant.", "ACTIVE", OK, OK_BG)
                + eprow("Pickup notifications out", "Outbound EVT delivery. Retry policy Unknown values.", "ACTIVE", OK, OK_BG)
                + eprow("Legacy ERP bridge", "Signature failures 3 today (sample).", "FAILING", ERR, ERR_BG)
                + rules("C-40 split ruling D", "MOD-14 integrations", "MOD-12 dispatch"))
    log = panel("Delivery log (sample)",
                kv("10:02 pickup EVT delivered", "HTTP 200 in 180 ms (sample).")
                + kv("09:58 deposit EVT retry 2", "Backoff values: Unknown.")
                + kv("09:41 CMD-8841 linkage", "Duplicate delivery rejected by idempotency key."))
    content = F(eps + log, flex="col", gap=12, w="fill")
    return web_shell("Integrations and webhooks", "WEB integrations · Material 3 adaptive · MOD-14", "Settings", content)


# ---------------- P19 notifications (M3 phone) ----------------
def p19():
    def nitem(title, meta, verdict, color, bgc):
        left = F(T(title, 14, 700, INK, w="fill") + T(meta, 12, 400, BODY, w="fill"), flex="col", gap=2, grow=1)
        return F(left + chip(verdict, bgc, color), flex="row", gap=10, items="center", py=9, w="fill")
    lst = F(T("Notifications", 16, 700, INK, w="fill")
            + nitem("Parcel ready at L-08", "Pickup credential included. Hold timing Contradictory.", "NEW", PRI, CONT)
            + nitem("Door did not close, Bank C-1", "Deposit P-221 unconfirmed. CMD-8841.", "ACTION", ERR, ERR_BG)
            + nitem("Rental overdue reminder", "L-21. Grace window Unknown per tenant policy.", "INFO", WARN, WARN_BG)
            + nitem("Invoice INV-2026-041 issued", "Billing MOD-10. Breakdown on web.", "INFO", MUT, "#F3F4F6"),
            flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    pref = F(T("Delivery preferences (sample)", 14, 700, INK, w="fill")
             + kv("Push pickup alerts", "On")
             + kv("Email receipts", "On")
             + kv("Quiet hours", "22:00 to 07:00 (sample values)"),
             flex="col", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    return F(m3_head("Notifications", "OPS notifications · Material 3 phone · SCR-OPS-010") + lst + pref
             + T("Notification failure queues retries. A sent notification never proves pickup.", 12, 400, MUT, w="fill"),
             name="19 Notifications centre", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)


# ---------------- P20 deposit jammed variant (M3 phone) ----------------
def p20():
    err = F(T("Door did not close", 22, 700, ERR, w="fill")
            + T("Locker L-08, Zone C. Door sensor still reports open after 30 seconds (sample timer).", 13, 400, BODY, w="fill"),
            flex="col", gap=4, p=14, bg=ERR_BG, rounded=16, w="fill")
    state = F(T("Current evidence", 16, 700, INK, w="fill")
              + kv("Credential", "Accepted at 09:41")
              + kv("Command CMD-8841", "Submitted and acknowledged")
              + kv("Door", "Open. Latch report missing.")
              + kv("Deposit", "Unconfirmed. Custody not transferred.", "PHY-RULE-1 governs this line.")
              + rules("EX-03 jam", "SM-DOOR DoorFault", "PROC-11"),
              flex="col", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    acts = F(T("Safe next steps", 15, 700, INK, w="fill")
             + T("1. Keep clear of L-08. 2. Contact support with CMD-8841 and photos only where policy allows. 3. Technician clears the fault under WO-104. 4. Fresh reports reconcile before any custody step.", 13, 400, BODY, w="fill"),
             flex="col", gap=4, p=14, bg=CONT, rounded=16, w="fill")
    btn1 = F(T("Contact support", 16, 700, "#FFFFFF", align="center", w="fill"), bg=ERR, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn2 = F(T("Open work order WO-104", 15, 700, PRI, align="center", w="fill"), stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    return F(m3_head("Deposit halted", "OPS jammed door · Material 3 phone · SCR-OPS-011") + err + state + acts + btn1 + btn2,
             name="20 Deposit jammed variant", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)


# ---------------- P21 pickup door failed (M3 phone) ----------------
def p21():
    err = F(T("Door did not open", 22, 700, ERR, w="fill")
            + T("Locker L-08 stayed closed. No parcel moved. Pickup incomplete.", 13, 400, BODY, w="fill"),
            flex="col", gap=4, p=14, bg=ERR_BG, rounded=16, w="fill")
    ev_list = F(T("Evidence so far", 16, 700, INK, w="fill")
                + kv("Credential", "Accepted.")
                + kv("Command CMD-8842", "Acked, then expired.")
                + kv("Door", "Closed and latched.")
                + kv("Parcel P-221", "Still in L-08.")
                + rules("EX-03", "SM-DOOR"),
                flex="col", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    steps = F(T("Recovery path", 15, 700, INK, w="fill")
              + T("1. Request a fresh credential from support. 2. Technician checks L-08 under a work order. 3. New command issues only after the fault clears. 4. Pickup completes on closed plus empty reports.", 13, 400, BODY, w="fill"),
              flex="col", gap=4, p=12, bg=CONT, rounded=12, w="fill")
    btn1 = F(T("Contact support", 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn2 = F(T("Request new credential", 15, 700, PRI, align="center", w="fill"), stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    return F(m3_head("Pickup halted", "REC door failed · Material 3 phone · SCR-REC-012") + err + ev_list + steps + btn1 + btn2,
             name="21 Pickup door failed", w=390, h=844, bg=SURFACE, flex="col", gap=10, p=16)


# ---------------- P22 kiosk PIN lockout (Fluent) ----------------
def p22():
    dots = F(T("PIN", 15, 700, "#FFFFFF", w="fill")
             + F(F(T("", 12, 700, "#FFFFFF"), w=22, h=22, bg="#FFFFFF", rounded=11)
                 + F(T("", 12, 700, "#FFFFFF"), w=22, h=22, bg="#FFFFFF", rounded=11)
                 + F(T("", 12, 700, "#FFFFFF"), w=22, h=22, bg="transparent", stroke="#FFFFFF", rounded=11)
                 + F(T("", 12, 700, "#FFFFFF"), w=22, h=22, bg="transparent", stroke="#FFFFFF", rounded=11),
                 flex="row", gap=12, w="fill")
             + T("2 of 4 digits entered (sample). Attempts left: 1.", 13, 400, "#BFDBFE", w="fill"),
             flex="col", gap=10, p=18, bg=FLU_DARK, rounded=4, w="fill")
    def keypad():
        rows = ""
        for r in [["1", "2", "3"], ["4", "5", "6"], ["7", "8", "9"], ["Clear", "0", "Enter"]]:
            cells = ""
            for k in r:
                cells += F(T(k, 20, 700, INK if k != "Enter" else "#FFFFFF", align="center"), bg=PRI if k == "Enter" else "#F3F4F6", rounded=4, py=16, grow=1, justify="center", items="center")
            rows += F(cells, flex="row", gap=10, w="fill")
        return F(rows, flex="col", gap=10, w="fill")
    warn = F(T("Lockout: 3 wrong PINs lock the credential (BR-15). Lockout duration: Unknown tenant policy.", 14, 700, WARN, w="fill")
             + T("Session data wipes on lockout and on idle expiry. Support number stays visible. One wrong attempt remains in this sample.", 13, 400, BODY, w="fill")
             + rules("Fluent 2 kiosk", "SM-CRED locked", "SEC-009 offline"),
             flex="col", gap=4, p=14, bg=WARN_BG, rounded=4, w="fill")
    top = F(T("Enter PIN", 28, 700, INK, w="fill")
            + T("KIOSK PIN · Fluent 2 · Scratch value never renders · Locker L-08 context stays named", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    return F(top + dots + keypad() + warn, name="22 Kiosk PIN lockout", w=1440, h=900, bg="#FFFFFF", flex="col", gap=14, p=24)


# ---------------- P23 state gallery web (M3) ----------------
def p23():
    def spec(title, body_lines, bgc, fg):
        inner = T(title, 14, 700, fg, w="fill")
        for bl in body_lines:
            inner += T(bl, 12, 400, BODY, w="fill")
        return F(inner, flex="col", gap=3, p=12, bg=bgc, rounded=16, grow=1)
    row1 = F(spec("Loading", ["Skeleton rows hold layout.", "Actions disable until data lands."], "#F3F4F6", INK)
             + spec("Empty", ["No exceptions match the filter.", "Clear filters action returns rows."], PAPER, INK)
             + spec("Error", ["Write refused. Values stay on screen.", "Retry names the failed action."], ERR_BG, ERR),
             flex="row", gap=12, w="fill")
    row2 = F(spec("Offline", ["Queued marks device storage.", "No success claim renders."], WARN_BG, WARN)
             + spec("Denied", ["Tenant scope blocks the row.", "Request access path names the owner."], PAPER, INK)
             + spec("Session expired", ["Re-authenticate keeps context.", "Unsent work stays queued, not lost."], CONT, PRI),
             flex="row", gap=12, w="fill")
    content = panel("Six state specimens every web screen ships",
                    F(row1 + row2, flex="col", gap=12, w="fill")
                    + T("Specimens follow the Phase 05 state catalog. Phone surfaces reuse the same six states with M3 components.", 12, 400, MUT, w="fill"))
    return web_shell("State gallery", "WEB states · Material 3 adaptive · All surfaces", "Dashboard", content)


PAGES = {
    "00-cover": p00, "01-design-system": p01, "02-web-dashboard": p02,
    "03-web-lockers-assignment": p03, "04-operator-deposit": p04,
    "05-operator-offline-sync": p05, "06-recipient-pickup": p06,
    "07-kiosk-fluent-flow": p07, "08-rental-pricing": p08,
    "09-evidence-chain": p09, "10-system-design": p10, "11-journeys": p11,
    "12-tenants-onboarding": p12, "13-facilities-devices": p13,
    "14-credentials-revocation": p14, "15-billing-invoices": p15,
    "16-maintenance-workorders": p16, "17-identity-users": p17,
    "18-integrations-webhooks": p18, "19-notifications": p19,
    "20-deposit-jammed": p20, "21-pickup-door-failed": p21,
    "22-kiosk-pin-lockout": p22, "23-state-gallery-web": p23,
}
DECKS = {
    "business-deck": ["00-cover", "10-system-design", "11-journeys", "08-rental-pricing", "09-evidence-chain"],
    "design-deck": ["01-design-system", "02-web-dashboard", "07-kiosk-fluent-flow"],
    "engineering-deck": ["10-system-design", "03-web-lockers-assignment", "05-operator-offline-sync"],
}


def main():
    ensure_seed()
    for d in (FIG_OUT, SCREEN_OUT, PAGE_OUT, PDF_OUT, DECK_OUT):
        d.mkdir(parents=True, exist_ok=True)
    from pypdf import PdfReader, PdfWriter
    made = {}
    for name, builder in PAGES.items():
        fig = FIG_OUT / f"{name}.fig"
        shutil.copyfile(SEED, fig)
        run(["openpencil", "eval", str(fig), "--stdin", "-w"], input_text=CLEAR_JS)
        af = FIG_OUT / f"{name}.args.json"
        af.write_text(json.dumps({"jsx": builder(), "x": 0, "y": 0}))
        out = run(["openpencil", "tool", "call", "render", str(fig), "--args-file", str(af), "-w"])
        af.unlink(missing_ok=True)
        node_id = json.loads(out[out.index("{"):])["id"]
        print(name, "frame id", node_id)
        png = SCREEN_OUT / f"{name}.png"
        run(["openpencil", "export", str(fig), "-f", "png", "--node", node_id, "-o", str(png)])
        shutil.copyfile(png, PAGE_OUT / f"{name}.png")
        pdf = PDF_OUT / f"{name}.pdf"
        run(["openpencil", "export", str(fig), "-f", "pdf", "--node", node_id, "-o", str(pdf)])
        made[name] = pdf
        print(f"{name}: fig={fig.stat().st_size} png={png.stat().st_size} pdf={pdf.stat().st_size}")
    writer = PdfWriter()
    for name in PAGES:
        with open(made[name], "rb") as fh:
            for page in PdfReader(fh).pages:
                writer.add_page(page)
    merged = PDF_OUT / "locksys-design-pack.pdf"
    with open(merged, "wb") as fh:
        writer.write(fh)
    print(f"merged {merged} pages={len(writer.pages)}")
    for deck, names in DECKS.items():
        w = PdfWriter()
        for n in names:
            with open(made[n], "rb") as fh:
                for page in PdfReader(fh).pages:
                    w.add_page(page)
        out = DECK_OUT / f"{deck}.pdf"
        with open(out, "wb") as fh:
            w.write(fh)
        print(f"deck {out} pages={len(w.pages)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
