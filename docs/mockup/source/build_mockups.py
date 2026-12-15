#!/usr/bin/env python3
"""Build LockSys mockup frames natively with the OpenPencil CLI (no desktop app, no HTML).

Pipeline per screen (frames M1 to M12 from docs/05-projects/locksys/04-design/screens-reference.md):
  1. copy a blank seed .fig (created once by importing a 1x1 placeholder),
  2. clear the seed page through `openpencil eval` (Figma plugin API),
  3. render the screen JSX through `openpencil tool call render` (the same render
     tool the MCP server exposes, run headlessly against the file),
  4. export the rendered frame node to PNG (docs/mockup/) and PDF (source/),
then merge the 12 PDFs into docs/mockup/locksys-mockup.pdf with pypdf.

Usage (venv supplies pypdf for the merge; openpencil CLI must be on PATH):
  /tmp/opencode/pdfvenv/bin/python docs/mockup/source/build_mockups.py

Tokens come from docs/05-projects/locksys/04-design/design-tokens.md.
"""
import json
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
MOCKUP = HERE.parent
SEED = HERE / "seed.fig"

# Token palette (design-tokens.md)
INK = "#111827"; BODY = "#374151"; MUT = "#6B7280"; LINE = "#E5E7EB"
PAPER = "#FFFFFF"; BG = "#F9FAFB"; PRI = "#1E40AF"; PRI_L = "#3B82F6"; PRI_D = "#1E3A8A"
OK = "#059669"; OK_BG = "#D1FAE5"; ERR = "#DC2626"; ERR_BG = "#FEE2E2"
WARN = "#D97706"; WARN_BG = "#FEF3C7"; INFO_BG = "#DBEAFE"; DARK = "#111827"


def esc(s):
    return s.replace("&", "and").replace("<", "").replace(">", "").replace("{", "").replace("}", "")


def T(text, size=14, weight=400, color=BODY, align=None, w=None, name=None):
    props = f'size={{{size}}} weight={{{weight}}} color="{color}"'
    if align:
        props += f' textAlign="{align}"'
    if w:
        props += f' w="{w}"'
    if name:
        props += f' name="{name}"'
    return f"<Text {props}>{esc(text)}</Text>"


def F(children, name="Frame", w=None, h=None, bg=None, flex=None, gap=0, p=0, px=None, py=None,
      rounded=0, stroke=None, justify=None, items=None, grow=0, opacity=None):
    props = f'name="{name}"'
    if w is not None:
        props += f" w={{{w}}}" if isinstance(w, int) else f' w="{w}"'
    if h is not None:
        props += f" h={{{h}}}" if isinstance(h, int) else f' h="{h}"'
    if bg:
        props += f' bg="{bg}"'
    if flex:
        props += f' flex="{flex}"'
    if gap:
        props += f" gap={{{gap}}}"
    if p:
        props += f" p={{{p}}}"
    if px:
        props += f" px={{{px}}}"
    if py:
        props += f" py={{{py}}}"
    if rounded:
        props += f" rounded={{{rounded}}}"
    if stroke:
        props += f' stroke="{stroke}" strokeWidth={{1}}'
    if justify:
        props += f' justify="{justify}"'
    if items:
        props += f' items="{items}"'
    if grow:
        props += f" grow={{{grow}}}"
    if opacity:
        props += f" opacity={{{opacity}}}"
    return f"<Frame {props}>{children}</Frame>"


def card(inner, grow=0, p=20, w=None):
    return F(inner, flex="col", bg=PAPER, stroke=LINE, rounded=8, p=p, grow=grow, w=w)


def row_item(label, value, bold=True):
    return F(T(label, 14, 400, MUT) + T(value, 14, 700 if bold else 400, INK),
             flex="row", justify="between", py=10, w="fill")


def btn(label, mt=0):
    inner = F(T(label, 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=6, py=14, justify="center", items="center", w="fill")
    return inner


def chip(label, bgc, fg):
    return F(T(label, 11, 700, fg), bg=bgc, rounded=9999, px=10, py=2)


def head(title, sub, w=1440):
    return T(title, 32, 700, INK) + T(sub, 14, 400, MUT)


# ---------- M1 dashboard ----------
def m1():
    nav = ["Dashboard", "Facilities", "Lockers", "Rentals", "Parcels", "Billing", "Maintenance", "Evidence"]
    navs = "".join(
        F(T(n, 14, 700 if i == 0 else 400, "#FFFFFF" if i == 0 else "#E5E7EB"),
          bg=PRI if i == 0 else None, rounded=6, px=12, py=10) for i, n in enumerate(nav))
    side = F(T("LockSys", 20, 700, "#FFFFFF") + navs, w=240, h=900, bg=DARK, flex="col", gap=4, p=24)
    kpis = "".join(F(T(v, 32, 700, INK) + T(l, 12, 400, MUT), grow=1, p=20, bg=PAPER, stroke=LINE, rounded=8, flex="col")
                   for v, l in [("68%", "Occupancy"), ("342", "Active rentals"), ("3", "Active alarms"), ("1,248", "Devices online")])
    bars = "".join(
        F(T(z, 14, 400, BODY) + F("", w=wpx, h=16, bg=c, rounded=4) + T(p, 14, 400, BODY),
          flex="row", gap=12, items="center") for z, wpx, c, p in
        [("Zone A", 420, PRI, "74%"), ("Zone B", 330, PRI_L, "58%"), ("Zone C", 380, OK, "66%"), ("Zone D", 250, WARN, "44%")])
    occ = card(T("Occupancy by zone", 16, 700, INK) + F(bars, flex="col", gap=12) +
               T("Device health: 1,248 online, 19 degraded, 3 offline", 14, 400, BODY), grow=2)
    alerts = "".join(F(T(t, 14, 400, BODY) + chip(c, bgc, fg), flex="row", justify="between", py=12)
                     for t, c, bgc, fg in [("Locker A-14 offline 42 min", "HIGH", ERR_BG, ERR),
                                           ("Door forced: Bank C-3", "HIGH", ERR_BG, ERR),
                                           ("Parcel P-221 overdue 2 days", "MED", WARN_BG, WARN),
                                           ("Battery low: Locker B-07", "INFO", OK_BG, OK)])
    main = F(head("Operations dashboard", "M1 · Tenant admin · Site: Central Campus · Live updates") +
             F(kpis, flex="row", gap=16, w="fill") +
             F(occ + card(T("Active alerts", 16, 700, INK) + alerts, grow=1), flex="row", gap=16, w="fill"),
             grow=1, flex="col", gap=24, p=32)
    return F(side + main, name="M1 Dashboard", w=1440, h=900, bg=BG, flex="row")


# ---------- M2 locker map ----------
def m2():
    cells = []
    states = ["av", "av", "oc", "oc", "od", "av", "oc", "av", "oc", "av", "av", "oc", "av", "oos", "av", "oc",
              "av", "od", "av", "oc", "av", "av", "oc", "av"]
    bgmap = {"av": OK_BG, "oc": "#DBEAFE", "od": WARN_BG, "oos": ERR_BG}
    for i, s in enumerate(states, 1):
        sel = ' stroke="#1E40AF" strokeWidth={3}' if i == 7 else ""
        cells.append(f'<Frame name="Locker A-{i:02d}" h={{64}} bg="{bgmap[s]}" rounded={{6}} justify="center" items="center"{sel}>'
                     + T(f"A-{i:02d}", 14, 700, ERR if s == "oos" else INK) + "</Frame>")
    grid = f'<Frame name="LockerGrid" columns="repeat(8, 1fr)" gap={{10}}>' + "".join(cells) + "</Frame>"
    legend = F("".join(F(f'<Frame w={{12}} h={{12}} bg="{c}" rounded={{3}} />' + T(l, 13, 400, BODY), flex="row", gap=6, items="center")
                        for c, l in [(OK, "Available"), (PRI_L, "Occupied"), (WARN, "Overdue"), (ERR, "Out of service")]),
               flex="row", gap=24)
    detail = card(T("Locker A-07", 20, 700, INK) +
                  row_item("Size", "Medium 450mm") + row_item("Status", "Occupied, rental R-9041") +
                  row_item("Door", "Closed, locked") + row_item("Telemetry", "Battery 82 pct, signal good") +
                  row_item("Last heartbeat", "12 seconds ago") + row_item("ADA unit", "Yes, lowered controls") +
                  row_item("Service state", "In service") + btn("Open work order"), w=420, p=24)
    mp = card(T("Bank A-1, 40 units", 16, 700, INK) + grid + legend, grow=2, p=24)
    return F(head("Facility locker map", "M2 · Central Campus, Zone A, Bank A-1 · FR-008 hierarchy, FR-010 telemetry, FR-011 ADA") +
             F(mp + detail, flex="row", gap=16, w="fill"), name="M2 Locker map", w=1440, h=900, bg=BG, flex="col", gap=20, p=32)


# ---------- M3 rental web ----------
def m3():
    steps = ["1 Size", "2 Duration", "3 Payment", "4 Credential"]
    srow = "".join(F(T(s, 14, 700, "#FFFFFF" if i < 2 else BODY), grow=1, bg=PRI if i < 2 else "#F3F4F6",
                     rounded=6, py=12, justify="center") for i, s in enumerate(steps))
    sizes = [("Small", "$4/day", "150 x 300 x 450mm, 12 free in Zone A", False),
             ("Medium", "$7/day", "300 x 450 x 600mm, 28 free in Zone A", True),
             ("Large", "$11/day", "450 x 600 x 900mm, 9 free in Zone B", False),
             ("XL + charging", "$15/day", "600 x 600 x 900mm with power, 4 free", False)]
    scards = "".join(
        F(T(n, 20, 700, INK) + T(pr, 28, 700, PRI) + T(d, 14, 400, BODY), flex="col", gap=4, p=24,
          bg=PAPER, rounded=8, stroke=PRI if on else LINE) for n, pr, d, on in sizes)
    dur = F("".join(F(T(x, 14, 700, "#FFFFFF" if x == "7 days" else PRI), bg=PRI if x == "7 days" else None,
                      stroke=PRI if x != "7 days" else None, rounded=9999, px=16, py=8)
                    for x in ["1 day", "7 days", "30 days"]), flex="row", gap=8)
    summ = card(T("Your rental", 20, 700, INK) + T("Duration", 14, 700, INK) + dur +
                row_item("Locker", "Medium, Zone A") + row_item("Authorization hold", "$49.00") +
                row_item("Due at end", "$49.00") + row_item("Credential", "PIN + QR issued") +
                btn("Continue to payment") +
                T("Subscription billing activates on confirmation (FR-050). Assignment runs by size, charging, and security level (FR-012 to FR-017).", 13, 400, MUT, w="fill"), w=460, p=24)
    return F(F(T("Rent a locker", 32, 700, INK) + T("M3 · Web · Plan: Basic (FR-049)", 14, 400, MUT), flex="row", justify="between", items="center") +
             F(srow, flex="row", gap=8, w="fill") +
             F(f'<Frame name="Sizes" columns="1fr 1fr" gap={{16}} grow={{2}}>' + scards + "</Frame>" + summ, flex="row", gap=16, w="fill"),
             name="M3 Rental web", w=1440, h=900, bg=BG, flex="col", gap=20, p=32)


# ---------- M4 rental kiosk ----------
def m4():
    cards_data = [("Small", "12 free · Zone A", "$4 / day", False), ("Medium", "28 free · Zone A", "$7 / day", True),
                  ("Large", "9 free · Zone B", "$11 / day", False), ("XL + charging", "4 free · Zone C", "$15 / day", False)]
    cards = "".join(
        F(T(n, 36, 700, "#FFFFFF") + T(d, 20, 400, "#9CA3AF") + T(pr, 36, 700, "#60A5FA"), flex="col", gap=8,
          p=36, h=220, bg=PRI_D if on else "#1F2937", rounded=12, stroke="#3B82F6" if on else "#374151")
        for n, d, pr, on in cards_data)
    return F(T("Rent a locker", 48, 700, "#FFFFFF") +
             T("M4 · Kiosk · Central Campus lobby · Touch targets 44px and up", 22, 400, "#9CA3AF") +
             f'<Frame name="Sizes" columns="1fr 1fr" gap={{20}} w="fill">' + cards + "</Frame>" +
             T("Duration today: 1 day · 7 days · 30 days", 24, 400, "#FFFFFF") +
             F(T("Continue", 30, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=12, py=28, justify="center", items="center", w="fill") +
             F(T("Step 1 of 4 · Size · Support: call ext. 4400", 20, 400, "#9CA3AF", align="center", w="fill"), grow=1, justify="end"),
             name="M4 Rental kiosk", w=1080, h=1350, bg=DARK, flex="col", gap=28, p=40)


# ---------- M5 rental mobile ----------
def m5():
    okc = F(T("OK", 20, 700, "#FFFFFF"), w=72, h=72, bg=OK, rounded=36, justify="center", items="center")
    summ = F(row_item("Locker", "A-12 · Zone A") + row_item("Size", "Medium") +
             row_item("Until", "Mon 18:00") + row_item("Plan", "Basic, usage billed"),
             flex="col", p=16, bg=PAPER, stroke=LINE, rounded=10, w="fill")
    qr = F(T("QR", 20, 700, "#FFFFFF"), w=150, h=150, bg=DARK, rounded=8, justify="center", items="center")
    cred = F(T("YOUR PIN", 13, 400, MUT, align="center", w="fill") + T("4821", 28, 700, INK, align="center", w="fill") +
             qr + T("Scan or enter PIN at the locker", 13, 400, MUT, align="center", w="fill"),
             flex="col", items="center", gap=12, p=16, bg=PAPER, stroke=LINE, rounded=10, w="fill")
    return F(F(okc, flex="row", justify="center") +
             T("Rental confirmed", 26, 700, INK, align="center", w="fill") +
             T("M5 · Mobile pattern · Locker assigned", 14, 400, MUT, align="center", w="fill") +
             summ + cred +
             F(F(T("Done, go to locker", 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=8, py=16, justify="center", w="fill"), grow=1, justify="end", w="fill"),
             name="M5 Rental mobile", w=390, h=844, bg=PAPER, flex="col", gap=16, p=24)


# ---------- M6 credential PIN ----------
def m6():
    keys = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "Clear", "0", "Open"]
    pad = ""
    for k in keys:
        if k == "Open":
            pad += F(T(k, 22, 700, "#FFFFFF"), bg=PRI, rounded=10, py=28, justify="center")
        elif k == "Clear":
            pad += F(T(k, 20, 700, INK), bg=BG, stroke=LINE, rounded=10, py=28, justify="center")
        else:
            pad += F(T(k, 32, 700, INK), bg=BG, stroke=LINE, rounded=10, py=28, justify="center")
    padf = '<Frame name="Keypad" columns="repeat(3, 1fr)" gap={16}>' + pad + "</Frame>"
    banner = F(T("Security notice: 5 failed attempts lock this credential for 30 minutes. 10 failures revoke it permanently.", 16, 400, BODY),
               bg=WARN_BG, rounded=6, p=16)
    inner = F(T("Enter your PIN", 36, 700, INK, align="center", w="fill") +
              T("M6 · Credential entry · Kiosk and web pattern · FR-018, FR-022", 16, 400, MUT, align="center", w="fill") +
              T("●●●○", 40, 700, PRI, align="center", w="fill") + banner + padf +
              T("Validation target under 200ms · Every attempt writes an access log entry", 14, 400, MUT, align="center", w="fill"),
              flex="col", gap=20, p=40, bg=PAPER, rounded=12, grow=1, h=920)
    return F(inner, name="M6 Credential PIN", w=960, h=1000, bg="#F3F4F6", flex="row", p=40)


# ---------- M7 QR / RFID + guest ----------
def m7():
    qr = F(T("SCAN AREA", 24, 700, "#FFFFFF"), h=300, bg=DARK, rounded=10, justify="center", items="center")
    rfid = F(T("TAP HERE", 24, 700, PRI), h=300, rounded=10, stroke=PRI_L, justify="center", items="center")
    c1 = card(T("QR code", 20, 700, INK) + qr + T("JWT-signed QR credential. Point the camera at the locker code.", 14, 400, BODY, w="fill"), grow=1, p=28)
    c2 = card(T("RFID card", 20, 700, INK) + rfid + T("Hold your card against the reader on the locker door.", 14, 400, BODY, w="fill"), grow=1, p=28)
    guest = F(T("Guest access", 20, 700, INK) + row_item("Guest", "Temporary credential issued") +
              row_item("Valid window", "Today 14:00 to 18:00") + row_item("Locker", "B-04") +
              row_item("Host notification", "Sent to host on issue and on open") +
              F(T("Issue guest credential", 16, 700, "#FFFFFF"), bg=PRI, rounded=6, py=12, px=24),
              flex="col", gap=4, p=24, bg="#EEF2FF", stroke=PRI_L, rounded=10, w="fill")
    return F(head("Open with QR or RFID", "M7 · Credential methods + guest access panel · FR-019, FR-020, FR-023") +
             F(c1 + c2, flex="row", gap=16, w="fill") + guest,
             name="M7 QR RFID guest", w=1080, h=1000, bg="#F3F4F6", flex="col", gap=20, p=40)


# ---------- M8 parcel deposit ----------
def m8():
    steps = ["1 Scan parcel", "2 Auto-assign", "3 Deposit", "4 Notify"]
    srow = "".join(F(T(s, 13, 700, "#FFFFFF" if i < 2 else BODY), grow=1, bg=PRI if i < 2 else "#F3F4F6",
                     rounded=6, py=10, justify="center") for i, s in enumerate(steps))
    okb = F(T("Assigned: Locker L-08 matches the parcel size class. Place the parcel, close the door.", 16, 400, BODY),
            bg="#ECFDF5", rounded=6, p=16, stroke=OK)
    inner = F(T("Courier deposit", 32, 700, INK) +
              T("M8 · Staff app pattern · Parcel pre-registered (FR-025)", 15, 400, MUT) +
              F(srow, flex="row", gap=8, w="fill") +
              row_item("Parcel", "P-221 · 320 x 220 x 140mm") + row_item("Recipient", "Customer C-118") +
              row_item("Assigned locker", "L-08 (size match, 500ms)") + row_item("Door", "Open L-08 now") +
              okb + row_item("Recipient notification", "Sends on door close") + btn("Confirm deposit"),
              flex="col", gap=16, p=32, bg=PAPER, rounded=12, grow=1, h=916)
    return F(inner, name="M8 Parcel deposit", w=760, h=980, bg="#F3F4F6", flex="row", p=32)


# ---------- M9 parcel pickup ----------
def m9():
    banner = F(T("Overdue: 2 days past first notice. Return to sender after 7 days (FR-028).", 14, 400, BODY, w="fill"),
               bg=WARN_BG, rounded=6, p=14, w="fill")
    det = F(row_item("Parcel", "P-221") + row_item("Locker", "L-08 · Zone C") +
            row_item("Deposited", "Tue 09:14") + row_item("Opened by", "QR or PIN"),
            flex="col", p=16, bg=PAPER, stroke=LINE, rounded=10, w="fill")
    code = F(T("PICKUP CODE", 13, 400, MUT, align="center", w="fill") + T("739204", 30, 700, PRI, align="center", w="fill") +
             T("Enter the code or scan your QR at locker L-08", 13, 400, MUT, align="center", w="fill"),
             flex="col", gap=8, p=16, bg=PAPER, stroke=LINE, rounded=10, w="fill")
    return F(T("Collect your parcel", 28, 700, INK) +
             T("M9 · Mobile and kiosk pattern · FR-027, FR-028", 14, 400, MUT) +
             banner + det + code +
             F(F(T("Open locker", 17, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=8, py=18, justify="center", w="fill"), grow=1, justify="end", w="fill"),
             name="M9 Parcel pickup", w=430, h=900, bg="#F3F4F6", flex="col", gap=16, p=24)


# ---------- M10 billing ----------
def m10():
    plans = [("Starter", "$49/mo", "100 lockers · usage billing", False),
             ("Growth (current)", "$199/mo", "1,000 lockers · discounts on", True),
             ("Enterprise", "Custom", "Unlimited · templates and SSO", False)]
    pcards = "".join(F(T(n, 16, 700, INK) + T(pr, 30, 700, PRI) + T(d, 14, 400, BODY), grow=1, flex="col", gap=4,
                       p=24, bg=PAPER, rounded=8, stroke=PRI if on else LINE) for n, pr, d, on in plans)
    hdr = F("".join(T(x, 14, 400, MUT) for x in ["Invoice", "Period", "Amount", "Status"]), flex="row", gap=8, py=12, w="fill")
    rows = [("INV-2026-114", "Nov 2026", "$199.00", "PAID"), ("INV-2026-118", "Usage, Nov", "$37.40", "PAID"),
            ("INV-2026-121", "Dec 2026", "$199.00", "DUE")]
    body_rows = ""
    for inv, per, amt, st in rows:
        bgc, fg = (OK_BG, OK) if st == "PAID" else (WARN_BG, WARN)
        body_rows += F(T(inv, 14, 400, BODY) + T(per, 14, 400, BODY) + T(amt, 14, 400, BODY) + chip(st, bgc, fg),
                       flex="row", gap=8, items="center", py=12, w="fill")
    inv_card = F(hdr + body_rows, grow=2, flex="col", bg=PAPER, stroke=LINE, rounded=8, p=0, px=16)
    bars = "".join(F("", grow=1, h=hgt, bg=PRI_L, rounded=4) for hgt in [40, 55, 48, 70, 62, 84])
    usage = card(T("Usage charges, last 6 months", 16, 700, INK) +
                 F(bars, flex="row", gap=10, items="end", h=90, w="fill") +
                 T("Payment method: card via Stripe · Revenue reporting in FR-060", 13, 400, MUT, w="fill"), grow=1, p=24)
    return F(head("Billing and plans", "M10 · Web · Tenant admin and finance · FR-055 to FR-060, FR-085 to FR-090") +
             F(pcards, flex="row", gap=16, w="fill") + F(inv_card + usage, flex="row", gap=16, w="fill"),
             name="M10 Billing", w=1440, h=900, bg=BG, flex="col", gap=20, p=32)


# ---------- M11 maintenance ----------
def m11():
    hdr = F("".join(T(x, 14, 400, MUT) for x in ["Order", "Locker", "Issue", "Priority", "Technician", "Status"]),
            flex="row", justify="between", py=12)
    data = [("WO-1042", "A-14", "Controller offline", "HIGH", ERR_BG, ERR, "Unassigned", "Open"),
            ("WO-1039", "C-3 door", "Door forced alarm", "HIGH", ERR_BG, ERR, "S. Patel", "EN ROUTE"),
            ("WO-1031", "B-07", "Battery swap", "MED", WARN_BG, WARN, "J. Ortiz", "SCHEDULED"),
            ("WO-1026", "D-11", "Reader replaced", "LOW", OK_BG, OK, "J. Ortiz", "DONE")]
    rows = ""
    for oid, lock, issue, pr, bgc, fg, tech, st in data:
        rows += F(T(oid, 14, 400, BODY) + T(lock, 14, 400, BODY) + T(issue, 14, 400, BODY) +
                  chip(pr, bgc, fg) + T(tech, 14, 400, BODY) + T(st, 14, 700, INK),
                  flex="row", justify="between", items="center", py=12)
    table = F(hdr + rows, grow=2, flex="col", bg=PAPER, stroke=LINE, rounded=8, px=16)
    side = card(T("WO-1042 assignment", 18, 700, INK) + row_item("Suggested technician", "S. Patel (nearest)") +
                row_item("Window", "Today 15:00 to 17:00") + row_item("Parts needed", "Controller board x1") +
                row_item("Parts stock", "Board: 6 in stores") + row_item("Preventive due", "Bank A inspection, Fri") +
                btn("Assign technician"), w=460, p=24)
    return F(head("Maintenance work orders", "M11 · Web · Technician assignment and scheduling · FR-061 to FR-066") +
             F(table + side, flex="row", gap=16, w="fill"),
             name="M11 Maintenance", w=1440, h=900, bg=BG, flex="col", gap=20, p=32)


# ---------- M12 evidence ----------
def m12():
    steps = [("Registered", "Officer Lee, locker EV-02", "sha 9f2c a41b · Tue 08:02", True),
             ("Sealed", "Tamper seal applied", "sha 77be 09d3 · Tue 08:05", True),
             ("Checked out", "Officer Lee to lab", "sha c810 e772 · Tue 11:40", True),
             ("Returned pending", "Awaiting lab sign-off", "chain verified at each handover", False),
             ("Audit review", "Immutable audit trail (FR-042)", "", False)]
    tl = ""
    for title, desc, hsh, done in steps:
        dot = F("", w=22, h=22, bg=OK if done else PRI, rounded=11)
        txt = T(title, 16, 700, INK) + T(desc, 14, 400, BODY)
        if hsh:
            txt += T(hsh, 12, 400, MUT)
        tl += F(dot + F(txt, flex="col", gap=2), flex="row", gap=16)
    timeline = F(tl, grow=2, flex="col", gap=24, p=28, bg=PAPER, stroke=LINE, rounded=8)
    side = card(T("Access and retention", 18, 700, INK) + row_item("View role", "Security Auditor") +
                row_item("Export", "With custody chain") + row_item("Retention", "Per case policy") +
                row_item("Audit integrity", "Hash chained, locked") + btn("Export custody chain") +
                T("Role-based access control gates every view and export (FR-039, FR-040).", 13, 400, MUT, w="fill"), w=460, p=24)
    top = F(T("Evidence chain of custody", 32, 700, INK) + chip("ADMIN ONLY", ERR, "#FFFFFF"), flex="row", gap=16, items="center")
    return F(top + T("M12 · Web, admin only · Evidence E-5519 · FR-037 to FR-042", 14, 400, MUT) +
             F(timeline + side, flex="row", gap=16, w="fill"),
             name="M12 Evidence", w=1440, h=900, bg=BG, flex="col", gap=20, p=32)


SCREENS = {
    "m01-dashboard": m1, "m02-locker-map": m2, "m03-rental-web": m3, "m04-rental-kiosk": m4,
    "m05-rental-mobile": m5, "m06-credential-pin": m6, "m07-credential-qr-rfid": m7,
    "m08-parcel-deposit": m8, "m09-parcel-pickup": m9, "m10-billing": m10,
    "m11-maintenance": m11, "m12-evidence": m12,
}

CLEAR_JS = "const p = figma.currentPage; const kids = [...p.children]; kids.forEach(c => c.remove()); console.log('cleared', kids.length);"


def run(args, input_text=None):
    print("+", " ".join(str(a) for a in args))
    r = subprocess.run(args, capture_output=True, text=True, input=input_text)
    if r.returncode != 0:
        print(r.stdout[-3000:]); print(r.stderr[-3000:])
        raise SystemExit(f"FAIL: {args}")
    return r.stdout


def ensure_seed():
    if SEED.exists():
        return
    with tempfile.TemporaryDirectory() as td:
        html = Path(td) / "seed.html"
        html.write_text("<!doctype html><html><body style='margin:0'><div style='width:10px;height:10px;background:#fff'></div></body></html>")
        run(["openpencil", "import", str(html), "-o", str(SEED), "-f", "fig"])


def main():
    ensure_seed()
    pdfs = []
    for name, builder in SCREENS.items():
        fig = HERE / f"{name}.fig"
        subprocess.run(["cp", str(SEED), str(fig)], check=True)
        run(["openpencil", "eval", str(fig), "--stdin", "-w"], input_text=CLEAR_JS)
        args = {"jsx": builder(), "x": 0, "y": 0}
        af = HERE / f"{name}.args.json"
        af.write_text(json.dumps(args))
        out = run(["openpencil", "tool", "call", "render", str(fig), "--args-file", str(af), "-w"])
        node_id = json.loads(out[out.index("{"):])["id"]
        print(name, "frame id", node_id)
        png = MOCKUP / f"{name}.png"
        pdf = HERE / f"{name}.pdf"
        run(["openpencil", "export", str(fig), "-f", "png", "--node", node_id, "-o", str(png)])
        run(["openpencil", "export", str(fig), "-f", "pdf", "--node", node_id, "-o", str(pdf)])
        pdfs.append(pdf)
        print(f"{name}: fig={fig.stat().st_size} png={png.stat().st_size} pdf={pdf.stat().st_size}")
        af.unlink(missing_ok=True)
    from pypdf import PdfReader, PdfWriter
    writer = PdfWriter()
    for pdf in pdfs:
        with open(pdf, "rb") as fh:
            for page in PdfReader(fh).pages:
                writer.add_page(page)
    out = MOCKUP / "locksys-mockup.pdf"
    with open(out, "wb") as fh:
        writer.write(fh)
    print(f"merged {out} pages={len(writer.pages)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
