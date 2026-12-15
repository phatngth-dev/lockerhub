#!/usr/bin/env python3
"""Build end-to-end surface mockups natively with the OpenPencil CLI (no desktop app).

Frames (specs in docs/05-projects/locksys/11-end-to-end-system-design/):
  S1 system diagram x3 states (09 Section 7), W1/W2 Fluent 2 web office (03),
  A1-A3 Material 3 customer app (04), A4 Material 3 courier app (05), C1 CLI terminal (07).

Pipeline mirrors build_mockups.py: seed .fig -> eval clear -> tool call render (JSX)
-> export PNG/PDF by node -> merge PDFs into locksys-system-design.pdf.
Theme stand-in: LockSys seed blue #1E40AF plays the Fluent brand background and the
M3 primary role. Generated theme files do not exist yet (02-design-systems.md OD-02/03),
so every generated-theme value in these frames is an Assumption recorded in docs/mockup/README.md.
"""
import json
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
MOCKUP = HERE.parent
sys.path.insert(0, str(HERE))
from build_mockups import T, F, card, row_item, chip, INK, BODY, MUT, LINE, PAPER, BG, PRI, PRI_L, OK, OK_BG, ERR, ERR_BG, WARN, WARN_BG, INFO_BG, DARK, CLEAR_JS, ensure_seed

SEED = HERE / "seed.fig"
FLU_BG = "#F5F5F5"; FLU_STROKE = "#D1D1D1"; FLU_BRAND = PRI
M3_SURFACE = "#FFFFFF"; M3_CONTAINER = INFO_BG; M3_DARK = "#1D1B20"


def TF(text, size=14, weight=400, color=BODY, font="JetBrains Mono", align=None, w=None):
    props = f'size={{{size}}} weight={{{weight}}} color="{color}" font="{font}"'
    if align:
        props += f' textAlign="{align}"'
    if w:
        props += f' w="{w}"'
    t = text.replace("&", "and").replace("<", "").replace(">", "").replace("{", "").replace("}", "")
    return f"<Text {props}>{t}</Text>"


def box(label, sub="", w=None, h=None, bg=PAPER, fg=INK, subfg=MUT, bold=700):
    inner = T(label, 13, bold, fg, align="center", w="fill")
    if sub:
        inner += T(sub, 11, 400, subfg, align="center", w="fill")
    return F(inner, flex="col", gap=2, p=8, bg=bg, stroke=LINE, rounded=6, w=w, h=h, justify="center", items="center")


def band(text, h=30, bg="#EEF2FF", fg=PRI):
    return F(T(text, 11, 400, fg, align="center", w="fill"), bg=bg, h=h, justify="center", items="center", w="fill", px=12)


# ---------------- S1 system diagram (3 states) ----------------
MODULES = ["Tenants", "Facilities", "Assignment", "Access", "Parcels", "IT Assets", "Evidence", "Keys", "Rentals",
           "Billing", "Maintenance", "Notifications", "Identity", "Integrations", "Pricing"]
STORES = ["PostgreSQL RLS", "TimescaleDB telemetry", "Redis cache", "RabbitMQ outbox", "Object storage", "Hangfire jobs", "SignalR dashboard push"]
EXTERNALS = ["Payment provider Stripe Adyen", "Push FCM APNs", "Email SendGrid", "SMS Twilio", "Hardware vendors",
             "ITSM MDM ServiceNow Jamf Intune", "Observability OpenTelemetry Prometheus Loki"]
SURFACES = [("Web office", "ACT-01 ACT-02 ACT-03 ACT-06 ACT-07 ACT-08 ACT-09 ACT-11 ACT-12"),
            ("Mobile customer app", "ACT-04"), ("Mobile courier app", "ACT-05 ACT-08 returns"),
            ("Kiosk", "ACT-04 ACT-05 ACT-07 attendant"), ("CLI lockerhub", "ACT-01 ACT-06 ACT-10 Support"),
            ("API integrator", "ASTAKE-INT-01 Assumption")]
DEVICES = ["Kiosk controller", "Locker controllers", "RFID readers", "Biometric readers", "Door latch sensors"]
ARROWS_B1 = "REST OAuth session · Push landing deep link · REST OAuth session scan deposit return · REST device credential validate assignment · REST operator service account · REST client credentials"
ARROWS_B3 = "Read write under RLS tenant_id claim · Telemetry record usage metering · Feature flags sessions access material · Domain event publish outbox · Evidence media firmware store · Renewal overdue notification jobs · Dashboard push occupancy health alerts"
ARROWS_B5 = "Command QoS2 ack QoS2 · Telemetry state publish · State telemetry publish · Credential prompt door state confirm · Tag presentation fact · Biometric presentation fact · Door latch sensor facts"
ARROWS_EXT = "Payment methods invoices settlement webhook · Parcel ready overdue expiry push · Email notifications alerts · SMS notifications alerts · Signed webhook delivery · Device protocol hardware supply · IT asset device record exchange · Traces metrics logs"


def s_frame(state):
    surf = ""
    for label, sub in SURFACES:
        extra = ""
        if state == "offline" and label == "Kiosk":
            surf += box(label, sub + " · OFFLINE cached window DENIED outside window", grow_bg := WARN_BG, WARN)
        elif state == "offline" and label == "Mobile customer app":
            surf += box(label, sub + " · signed QR cached keys proposal", INFO_BG, PRI)
        else:
            surf += box(label, sub)
        surf = surf  # boxes grow below via wrapper
    surf_boxes = ""
    for label, sub in SURFACES:
        bgc, fg = PAPER, INK
        if state == "offline" and label == "Kiosk":
            bgc, fg = WARN_BG, WARN
            sub = sub + " OFFLINE cached window DENIED outside window"
        if state == "offline" and label == "Mobile customer app":
            bgc = INFO_BG
            sub = sub + " signed QR cached keys proposal"
        surf_boxes += F(T(label, 13, 700, fg, align="center", w="fill") + T(sub, 10, 400, MUT, align="center", w="fill"),
                        flex="col", gap=2, p=8, bg=bgc, stroke=LINE, rounded=6, grow=1, justify="center", items="center")
    mod_rows = ""
    for r in range(5):
        row_chips = ""
        for m in MODULES[r * 3:(r + 1) * 3]:
            hot = state == "overdue" and m == "Parcels"
            label = m + " OVERDUE" if hot else m
            row_chips += F(T(label, 12, 700, WARN if hot else INK),
                           bg=WARN_BG if hot else PAPER, stroke=LINE, rounded=4, h=36, grow=1, justify="center", items="center")
        mod_rows += F(row_chips, flex="row", gap=6, w="fill")
    modules = F(T("Modular monolith - 15 modules", 14, 700, INK) +
                F(mod_rows, flex="col", gap=6, w="fill"),
                flex="col", gap=8, p=12, bg=PAPER, stroke=LINE, rounded=8, grow=2)
    store_boxes = "".join(F(T(s, 12, 600, INK, align="center", w="fill"), bg=PAPER, stroke=LINE, rounded=4, py=7, justify="center", items="center", w="fill")
                           for s in STORES)
    stores = F(T("Data stores and jobs", 14, 700, INK) + store_boxes, flex="col", gap=6, p=12, bg=PAPER, stroke=LINE, rounded=8, grow=1)
    ext_boxes = "".join(F(T(s, 11, 600, INK, align="center", w="fill"), bg=BG, stroke=LINE, rounded=4, py=8, px=6, justify="center", items="center", w="fill")
                         for s in EXTERNALS)
    ext = F(T("External systems", 13, 700, INK) + ext_boxes +
            T(ARROWS_EXT, 9, 400, MUT, w="fill"), flex="col", gap=8, p=12, w=230)
    dev_boxes = "".join(F(T(d, 12, 700, INK, align="center", w="fill"), bg=PAPER, stroke=LINE, rounded=6, py=12, grow=1, justify="center", items="center")
                         for d in DEVICES)
    callouts = ("Trust boundary: gateway and tenant resolver before module handlers · "
                "Offline QR proposal · Courier queue proposal · Kiosk cached window proposal · "
                "Hosting mode Unknown C-06 · ASTAKE-INT-01 Assumption API only")
    if state == "offline":
        callouts += " · STATE: kiosk offline cached window, evidence lockers DENIED outside window"
    if state == "overdue":
        callouts += " · STATE: parcel overdue, return-to-sender branch active"
    inner = F(
        T("LockSys system - Frame S1 (1440x900)", 22, 700, INK) +
        F(surf_boxes, flex="row", gap=8, w="fill") +
        band(ARROWS_B1, h=34) +
        F(T("API gateway / tenant resolver - auth JWT check tenant scope claims", 15, 700, "#FFFFFF", align="center", w="fill"),
          bg=PRI, rounded=6, py=10, justify="center", items="center", w="fill") +
        band("Tenant resolved module handler call · Trust boundary: gateway and tenant resolver before module handlers", h=26, bg=BG, fg=MUT) +
        F(modules + stores, flex="row", gap=12, w="fill") +
        band(ARROWS_B3, h=34) +
        F(T("MQTT broker - telemetry state command ack", 14, 700, "#FFFFFF", align="center", w="fill"),
          bg=DARK, rounded=6, py=10, justify="center", items="center", w="fill") +
        band("Ingest telemetry publish door command · " + ARROWS_B5, h=34) +
        F(dev_boxes, flex="row", gap=8, w="fill") +
        F(T(callouts, 11, 400, WARN if state != "connected" else MUT, w="fill"), bg=WARN_BG if state != "connected" else BG, rounded=6, p=10, w="fill"),
        flex="col", gap=8, p=20, grow=1)
    return F(inner + ext, name=f"S1 System {state}", w=1440, h=900, bg=BG, flex="row")


# ---------------- W1 Fluent dashboard ----------------
def w1():
    nav = ["Dashboard", "Facilities", "Lockers", "Rentals", "Parcels", "Billing", "Maintenance", "Evidence", "Identity", "Settings"]
    navs = "".join(F(T(n, 14, 600 if i == 0 else 400, FLU_BRAND if i == 0 else BODY),
                     bg="#EEF2FF" if i == 0 else None, rounded=4, px=12, py=10) for i, n in enumerate(nav))
    side = F(T("LockSys", 20, 600, INK) + T("Office", 12, 400, MUT) + navs, w=260, bg=PAPER, stroke=LINE, flex="col", gap=4, p=16)
    kpis = "".join(F(T(v, 28, 600, INK) + T(l, 12, 400, MUT), grow=1, p=20, bg=PAPER, stroke=FLU_STROKE, rounded=4, flex="col")
                   for v, l in [("68%", "Occupancy"), ("342", "Active rentals"), ("3", "Active alarms"), ("1,248", "Devices online")])
    hdr = F("".join(T(x, 13, 600, MUT) for x in ["Alert", "Locker", "Severity", "Age"]), flex="row", gap=12, py=10, w="fill")
    rows = ""
    for a, l, sev, bgc, fg, age in [("Controller offline", "A-14", "HIGH", ERR_BG, ERR, "42 min"),
                                    ("Door forced", "Bank C-3", "HIGH", ERR_BG, ERR, "12 min"),
                                    ("Parcel overdue", "P-221", "MED", WARN_BG, WARN, "2 days"),
                                    ("Battery low", "B-07", "INFO", OK_BG, OK, "1 hour")]:
        rows += F(T(a, 14, 400, BODY) + T(l, 14, 400, BODY) + chip(sev, bgc, fg) + T(age, 14, 400, BODY),
                  flex="row", gap=12, items="center", py=12, w="fill")
    grid = F(hdr + rows, flex="col", p=20, bg=PAPER, stroke=FLU_STROKE, rounded=4, grow=2)
    bars = "".join(F(T(z, 14, 400, BODY), flex="row", gap=12, items="center") for z in [])
    occ_rows = ""
    for z, wpx, c, p in [("Zone A", 200, FLU_BRAND, "74%"), ("Zone B", 160, PRI_L, "58%"), ("Zone C", 185, OK, "66%"), ("Zone D", 120, WARN, "44%")]:
        occ_rows += F(T(z, 14, 400, BODY) + F("", w=wpx, h=12, bg=c, rounded=2) + T(p, 14, 400, BODY), flex="row", gap=12, items="center")
    occ = F(T("Occupancy by zone", 16, 600, INK) + occ_rows +
            T("Zone A 74 pct · Zone B 58 pct · Zone C 66 pct · Zone D 44 pct", 13, 400, MUT, w="fill"),
            flex="col", gap=12, p=20, bg=PAPER, stroke=FLU_STROKE, rounded=4, grow=1)
    main = F(F(T("Operations dashboard", 28, 600, INK) +
               F(T("Refresh", 14, 600, "#FFFFFF"), bg=FLU_BRAND, rounded=4, px=16, py=8), flex="row", justify="between", items="center") +
             T("W1 · Fluent 2 web office · Tenant admin · Live SignalR updates (FR-009)", 14, 400, MUT) +
             F(kpis, flex="row", gap=16, w="fill") +
             F(grid + occ, flex="row", gap=16, w="fill"),
             grow=1, flex="col", gap=16, p=32)
    return F(side + main, name="W1 Fluent dashboard", w=1440, h=900, bg=FLU_BG, flex="row")


# ---------------- W2 Fluent locker operations ----------------
def w2():
    cells = ""
    states = ["av", "av", "oc", "oc", "od", "av", "oc", "av", "oc", "av", "av", "oc", "av", "oos", "av", "oc",
              "av", "od", "av", "oc", "av", "av", "oc", "av"]
    bgmap = {"av": OK_BG, "oc": INFO_BG, "od": WARN_BG, "oos": ERR_BG}
    for i, s in enumerate(states, 1):
        cells += F(T(f"A-{i:02d}", 13, 600, ERR if s == "oos" else INK, align="center", w="fill"),
                   bg=bgmap[s], rounded=4, h=56, justify="center", items="center")
    grid = F(T("Bank A-1 locker map (ADA units marked)", 16, 600, INK) +
             f'<Frame name="LockerGrid" columns="repeat(8, 1fr)" gap={{8}} w="fill">' + cells + "</Frame>" +
             T("Available · Occupied · Overdue · Out of service (colour plus text in the grid cells)", 12, 400, MUT, w="fill"),
             flex="col", gap=12, p=20, bg=PAPER, stroke=FLU_STROKE, rounded=4, grow=2)
    hdr = F("".join(T(x, 13, 600, MUT) for x in ["Rental", "Locker", "Customer", "Ends", "Status"]), flex="row", gap=10, py=10, w="fill")
    rows = ""
    for r, l, c, e, st, bgc, fg in [("R-9041", "A-07", "C-118", "Mon 18:00", "ACTIVE", INFO_BG, PRI),
                                   ("R-9042", "A-03", "C-204", "Tue 09:00", "ACTIVE", INFO_BG, PRI),
                                   ("R-9038", "A-05", "C-077", "Overdue", "OVERDUE", WARN_BG, WARN),
                                   ("R-9050", "B-11", "Guest G-12", "Today 18:00", "GUEST", "#EEF2FF", PRI)]:
        rows += F(T(r, 14, 400, BODY) + T(l, 14, 400, BODY) + T(c, 14, 400, BODY) + T(e, 14, 400, BODY) + chip(st, bgc, fg),
                  flex="row", gap=10, items="center", py=12, w="fill")
    rgrid = F(T("Rental operations", 16, 600, INK) + hdr + rows +
              F(T("Assign locker", 14, 600, "#FFFFFF", align="center", w="fill"), bg=FLU_BRAND, rounded=4, py=10, justify="center", items="center", w="fill"),
              flex="col", gap=8, p=20, bg=PAPER, stroke=FLU_STROKE, rounded=4, grow=2)
    return F(T("Locker operations", 28, 600, INK) +
             T("W2 · Fluent 2 web office · Facilities FR-008 to FR-011, assignments FR-012 to FR-017, rentals FR-049 to FR-054", 14, 400, MUT) +
             F(grid + rgrid, flex="row", gap=16, w="fill"),
             name="W2 Fluent lockers", w=1440, h=900, bg=FLU_BG, flex="col", gap=16, p=32)


# ---------------- A1-A3 Material 3 customer app ----------------
def m3_nav(active):
    items = [("Home", active == 0), ("Rentals", active == 1), ("Parcels", active == 2), ("Wallet", active == 3)]
    out = ""
    for label, on in items:
        pill = F(T(label, 12, 700 if on else 400, PRI if on else MUT, align="center", w="fill"),
                 bg=M3_CONTAINER if on else None, rounded=16, py=6, justify="center", items="center", w="fill")
        out += F(pill, grow=1, justify="center")
    return F(out, flex="row", bg="#F3EDF7", py=10, px=8, w="fill")


def m3_top(title, sub=""):
    return F(T("LockSys", 16, 700, PRI) + F(T("CA", 14, 700, "#FFFFFF"), w=40, h=40, bg=PRI, rounded=20, justify="center", items="center"),
             flex="row", justify="between", items="center", w="fill") + T(title, 28, 700, INK, w="fill") + (T(sub, 14, 400, MUT, w="fill") if sub else "")


def a1():
    rental = F(T("Active rental", 14, 700, PRI) + T("Locker A-12 · Zone A", 20, 700, INK) +
               T("Until Mon 18:00 · Medium · Basic plan", 14, 400, BODY, w="fill") +
               T("Credential ready in Wallet", 14, 400, MUT, w="fill"),
               flex="col", gap=6, p=20, bg=M3_CONTAINER, rounded=16, w="fill")
    parcel = F(T("Parcel ready for pickup", 14, 700, PRI) + T("Parcel P-221 · Locker L-08", 20, 700, INK) +
               T("Code 739204 · Collect within 7 days", 14, 400, BODY, w="fill"),
               flex="col", gap=6, p=20, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    fab = F(T("+ Rent a locker", 16, 700, "#FFFFFF"), bg=PRI, rounded=28, px=20, py=14)
    return F(m3_top("Hello, Customer", "A1 · Material 3 home") + rental + parcel +
             F(T("Nearby lockers", 20, 700, INK) +
               T("Zone A: 28 medium lockers free · Zone B: 9 large free", 14, 400, BODY, w="fill"),
               flex="col", gap=6, p=20, bg=PAPER, stroke=LINE, rounded=16, w="fill") +
             F(fab, flex="row", justify="end", w="fill") +
             F(m3_nav(0), grow=1, justify="end", w="fill"),
             name="A1 App home", w=390, h=844, bg=M3_SURFACE, flex="col", gap=16, p=20)


def a2():
    sizes = "".join(F(T(s, 14, 700, "#FFFFFF" if s == "Medium" else PRI, align="center", w="fill"),
                      bg=PRI if s == "Medium" else None, stroke=None if s == "Medium" else PRI, rounded=9999, py=12, grow=1, justify="center", items="center")
                    for s in ["Small", "Medium", "Large", "XL"])
    durs = "".join(F(T(d, 14, 700, "#FFFFFF" if d == "7 days" else INK, align="center", w="fill"),
                     bg=PRI if d == "7 days" else "#E8DEF8", rounded=8, py=12, grow=1, justify="center", items="center")
                   for d in ["1 day", "7 days", "30 days"])
    summ = F(row_item("Locker size", "Medium, Zone A") + row_item("Duration", "7 days") +
             row_item("Authorization hold", "$49.00") + row_item("Plan", "Basic, usage billed"),
             flex="col", p=20, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    return F(m3_top("Rent a locker", "A2 · Material 3 flow · Steps 1 of 4") +
             T("Size", 16, 700, INK) + F(sizes, flex="row", gap=8, w="fill") +
             T("Duration", 16, 700, INK) + F(durs, flex="row", gap=8, w="fill") + summ +
             F(T("Continue to payment", 16, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=9999, py=16, justify="center", items="center", w="fill") +
             F(m3_nav(1), grow=1, justify="end", w="fill"),
             name="A2 App rental", w=390, h=844, bg=M3_SURFACE, flex="col", gap=16, p=20)


def a3():
    qr = F(T("QR", 20, 700, "#FFFFFF"), w=140, h=140, bg=DARK, rounded=12, justify="center", items="center")
    wallet = F(T("Locker A-12 credential", 14, 700, PRI) + T("4821", 34, 700, INK, align="center", w="fill") + qr +
               T("Scan QR or enter PIN at the locker", 13, 400, MUT, align="center", w="fill"),
               flex="col", items="center", gap=10, p=20, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    bio = F(F(T("Biometric unlock", 16, 400, INK) + T("Face or fingerprint before PIN shows", 13, 400, MUT, w="fill"), flex="col", gap=2, grow=1) +
            F(T("ON", 13, 700, PRI), bg=M3_CONTAINER, rounded=9999, px=14, py=6),
            flex="row", gap=12, items="center", p=16, bg=PAPER, stroke=LINE, rounded=16, w="fill")
    guest = F(T("Guest pass", 14, 700, PRI) + T("Issued to guest · valid today 14:00 to 18:00 · host notified", 14, 400, BODY, w="fill"),
              flex="col", gap=4, p=16, bg="#E8DEF8", rounded=16, w="fill")
    return F(m3_top("Credential wallet", "A3 · Material 3 wallet") + wallet + bio + guest +
             F(m3_nav(3), grow=1, justify="end", w="fill"),
             name="A3 App wallet", w=390, h=844, bg=M3_SURFACE, flex="col", gap=16, p=20)


# ---------------- A4 courier app ----------------
def a4():
    scan = F(T("SCAN PARCEL LABEL", 16, 700, "#FFFFFF", align="center", w="fill"), h=240, bg=DARK, rounded=16, justify="center", items="center", w="fill")
    assign = F(T("Auto-assigned locker", 14, 700, PRI) + T("L-08 · Zone C", 24, 700, INK) +
               T("Size match for parcel P-221 · door opens on confirm", 14, 400, BODY, w="fill"),
               flex="col", gap=4, p=20, bg=M3_CONTAINER, rounded=16, w="fill")
    queue = F(T("Offline queue: 2 deposits pending sync · signed intents stored on device", 14, 400, WARN, w="fill"),
              bg=WARN_BG, rounded=12, p=14, w="fill")
    btnf = F(T("Confirm deposit", 17, 700, "#FFFFFF", align="center", w="fill"), bg=PRI, rounded=9999, py=18, justify="center", items="center", w="fill")
    return F(m3_top("Courier deposit", "A4 · Material 3 staff app · FR-025, FR-026") + scan + assign + queue +
             F(btnf, grow=1, justify="end", w="fill"),
             name="A4 Courier", w=430, h=900, bg=M3_SURFACE, flex="col", gap=16, p=20)


# ---------------- C1 CLI terminal ----------------
def c1():
    lines = [
        ("$ lockerhub tenant list --output table", "#7DD3FC"),
        ("TENANT           SLUG          PLAN      LOCKERS  STATUS", "#E5E7EB"),
        ("acme-corp        acme          Growth    1,000    active", "#E5E7EB"),
        ("north-clinic     north         Starter   120      active", "#E5E7EB"),
        ("", "#E5E7EB"),
        ("$ lockerhub device diagnostics --facility central-a --locker A-07", "#7DD3FC"),
        ("locker     A-07   door=closed/locked   battery=82%   rssi=-61", "#E5E7EB"),
        ("heartbeat  12s ago   telemetry=ok        firmware=2.4.1", "#E5E7EB"),
        ("", "#E5E7EB"),
        ("$ lockerhub evidence export --id E-5519 --out ./e5519.json", "#7DD3FC"),
        ("exported E-5519 with custody chain (11 entries) to ./e5519.json", "#86EFAC"),
        ("exit code 0 · tenant acme · profile operator · dry-run off", "#9CA3AF"),
    ]
    body = "".join(TF(t if t else " ", 17, 400, c, w="fill") for t, c in lines)
    return F(F(TF("operator@locksys: ~/ops", 15, 400, "#9CA3AF") +
               TF("lockerhub CLI · C1", 15, 700, "#FFFFFF"), flex="row", justify="between", w="fill") +
             F(body, flex="col", gap=6, w="fill") +
             TF("$ ", 17, 400, "#86EFAC", w="fill"),
             name="C1 CLI terminal", w=1200, h=760, bg="#0C0C0C", flex="col", gap=20, p=32)


SCREENS = {
    "s1-system-connected": lambda: s_frame("connected"),
    "s1-system-offline": lambda: s_frame("offline"),
    "s1-system-overdue": lambda: s_frame("overdue"),
    "w1-office-dashboard": w1, "w2-office-lockers": w2,
    "a1-home": a1, "a2-rental": a2, "a3-wallet": a3,
    "a4-courier-deposit": a4, "c1-cli-terminal": c1,
}


def run(args, input_text=None):
    print("+", " ".join(str(a) for a in args))
    r = subprocess.run(args, capture_output=True, text=True, input=input_text)
    if r.returncode != 0:
        print(r.stdout[-3000:]); print(r.stderr[-3000:])
        raise SystemExit(f"FAIL: {args}")
    return r.stdout


def main():
    ensure_seed()
    pdfs = []
    for name, builder in SCREENS.items():
        fig = HERE / f"{name}.fig"
        subprocess.run(["cp", str(SEED), str(fig)], check=True)
        run(["openpencil", "eval", str(fig), "--stdin", "-w"], input_text=CLEAR_JS)
        af = HERE / f"{name}.args.json"
        af.write_text(json.dumps({"jsx": builder(), "x": 0, "y": 0}))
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
    out = MOCKUP / "locksys-system-design.pdf"
    with open(out, "wb") as fh:
        writer.write(fh)
    print(f"merged {out} pages={len(writer.pages)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
