#!/usr/bin/env python3
"""Build four Phase 05 mockup frames natively with the OpenPencil CLI (headless).

Pipeline mirrors docs/mockup/source/build_surface_mockups.py:
seed .fig -> eval clear -> tool call render (JSX) -> export PNG/PDF by node -> merge PDFs.

Frames:
  SCR-OPS-DEP-003 operator deposit confirmation (Material 3, 390x844)
  SCR-REC-PICK-002 recipient pickup, credential expired (Material 3, 390x844)
  SCR-OFF-EXC-001 office exception queue (Fluent 2, 1440x900)
  SCR-OPS-OFF-001 operator offline queue (Material 3, 390x844)

Theme stand-in: LockSys seed colour #1E40AF from
docs/05-projects/locksys/04-design/design-tokens.md plays the Fluent brand
background and the Material 3 primary role. Generated theme files do not
exist yet, so every generated-theme value in these frames is an Assumption.

Usage (venv supplies pypdf for the merge; openpencil CLI must be on PATH):
  /tmp/opencode/pdfvenv/bin/python docs/10-ux-and-design/mockups/build_phase05_mockups.py

Outputs:
  .fig sources   docs/10-ux-and-design/mockups/source/
  PNG exports    docs/17-visual-delivery/png/
  Per-frame PDFs docs/17-visual-delivery/pdf/
  Merged PDF     docs/17-visual-delivery/pdf/phase05-mockups.pdf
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
PNG_OUT = DELIVERY / "png"
PDF_OUT = DELIVERY / "pdf"

sys.path.insert(0, str(UX.parent / "mockup" / "source"))
from build_mockups import (  # noqa: E402
    T, F, chip, row_item,
    INK, BODY, MUT, LINE, PAPER, BG, PRI, PRI_L, PRI_D,
    OK, OK_BG, ERR, ERR_BG, WARN, WARN_BG, INFO_BG, DARK,
    CLEAR_JS, ensure_seed, SEED,
)

M3_SURFACE = "#FFFFFF"
M3_CONTAINER = INFO_BG
FLU_BG = "#F5F5F5"
FLU_STROKE = "#D1D1D1"
FLU_BRAND = PRI


def run(args, input_text=None):
    print("+", " ".join(str(a) for a in args))
    r = subprocess.run(args, capture_output=True, text=True, input=input_text)
    if r.returncode != 0:
        print(r.stdout[-3000:])
        print(r.stderr[-3000:])
        raise SystemExit(f"FAIL: {args}")
    return r.stdout


def m3_top(title, sub):
    """Operator app top block: brand row, screen title, screen id line."""
    return (
        F(T("LockSys Operator", 15, 700, PRI) +
          F(T("OP", 13, 700, "#FFFFFF"), w=38, h=38, bg=PRI, rounded=19,
            justify="center", items="center"),
          flex="row", justify="between", items="center", w="fill")
        + T(title, 26, 700, INK, w="fill")
        + T(sub, 13, 400, MUT, w="fill")
    )


def step_row(num, label, detail, state):
    """One stepper row. state is done, current, or waiting."""
    if state == "done":
        dot_bg, dot_fg, chip_bg, chip_fg, chip_txt = OK, "#FFFFFF", OK_BG, OK, "DONE"
        dot_txt = "OK"
    elif state == "current":
        dot_bg, dot_fg, chip_bg, chip_fg, chip_txt = PRI, "#FFFFFF", INFO_BG, PRI, "NOW"
        dot_txt = str(num)
    else:
        dot_bg, dot_fg, chip_bg, chip_fg, chip_txt = "#E5E7EB", MUT, "#F3F4F6", MUT, "WAITING"
        dot_txt = str(num)
    dot = F(T(dot_txt, 12, 700, dot_fg), w=34, h=34, bg=dot_bg, rounded=17,
            justify="center", items="center")
    text = F(T(label, 14, 700, INK if state != "waiting" else MUT, w="fill")
             + T(detail, 12, 400, BODY if state != "waiting" else MUT, w="fill"),
             flex="col", gap=2, grow=1)
    return F(dot + text + chip(chip_txt, chip_bg, chip_fg),
             flex="row", gap=10, items="center", py=4, w="fill")


# ---------------- SCR-OPS-DEP-003 operator deposit confirmation ----------------
def scr_ops_dep_003():
    target = F(
        T("TARGET COMPARTMENT", 11, 700, PRI, w="fill")
        + T("Locker L-08, Zone C", 24, 700, INK, w="fill")
        + T("Bank C-1, Central Campus. Parcel P-221, recipient C-118.", 13, 400, BODY, w="fill")
        + T("Deposit opens L-08 and no other compartment.", 13, 400, MUT, w="fill"),
        flex="col", gap=3, p=14, bg=M3_CONTAINER, rounded=16, w="fill",
    )
    steps = F(
        T("Deposit progress", 16, 700, INK, w="fill")
        + step_row(1, "Credential accepted",
                   "Passed at 09:41. Server recorded it.", "done")
        + step_row(2, "Command submitted",
                   "CMD-8841 sent to the L-08 controller.", "done")
        + step_row(3, "Acknowledged",
                   "Controller accepted CMD-8841 at 09:41.", "done")
        + step_row(4, "Door observed",
                   "Waiting for a door sensor report.", "current")
        + step_row(5, "Deposit confirmed",
                   "After door-closed and occupied reports for L-08.", "waiting"),
        flex="col", gap=2, p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill",
    )
    jam = F(
        T("Jammed-door variant", 14, 700, ERR, w="fill")
        + T("After 30 seconds with the door open, the screen shows: Door did not close. "
            "Deposit stays unconfirmed.", 13, 400, BODY, w="fill")
        + T("Keep clear. Contact support with CMD-8841. Do not mark complete.", 13, 400, BODY, w="fill"),
        flex="col", gap=3, p=12, bg=ERR_BG, rounded=12, w="fill",
    )
    btn_wait = F(T("Waiting for door report", 16, 700, "#FFFFFF", align="center", w="fill"),
                 bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn_sup = F(T("Contact support", 15, 700, PRI, align="center", w="fill"),
                stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    foot = T("Text follows sensor reports.", 12, 400, MUT, w="fill")
    return F(
        m3_top("Deposit confirmation", "SCR-OPS-DEP-003 · Material 3 operator app")
        + target + steps + jam + btn_wait + btn_sup + foot,
        name="SCR-OPS-DEP-003 Deposit confirmation",
        w=390, h=844, bg=M3_SURFACE, flex="col", gap=10, p=16,
    )


# ---------------- SCR-REC-PICK-002 recipient pickup, credential expired ----------------
def compact_row(label, value):
    return F(T(label, 13, 400, MUT) + T(value, 13, 700, INK),
             flex="row", justify="between", py=6, w="fill")


def scr_rec_pick_002():
    expired = F(
        T("Credential expired", 16, 700, ERR, w="fill")
        + T("Your credential expired at 08:00 today. L-08 stays closed and no door opened.",
            13, 400, BODY, w="fill"),
        flex="col", gap=3, p=12, bg=ERR_BG, rounded=12, w="fill",
    )
    detail = F(
        compact_row("Parcel", "P-221")
        + compact_row("Locker", "L-08, Zone C, Central Campus")
        + compact_row("Credential", "Expired 08:00 today")
        + compact_row("Parcel state", "Still in L-08. Pickup incomplete."),
        flex="col", px=14, py=2, bg=PAPER, stroke=LINE, rounded=16, w="fill",
    )

    def support_step(n, title, text):
        dot = F(T(str(n), 12, 700, "#FFFFFF"), w=30, h=30, bg=PRI, rounded=15,
                justify="center", items="center")
        txt = F(T(title, 14, 700, INK, w="fill") + T(text, 12, 400, BODY, w="fill"),
                flex="col", gap=2, grow=1)
        return F(dot + txt, flex="row", gap=10, items="center", w="fill")

    support = F(
        T("Get a fresh credential", 16, 700, INK, w="fill")
        + support_step(1, "Call support on 0800 555 0142",
                       "07:00 to 22:00. Press option 2 for pickup help.")
        + support_step(2, "Quote parcel P-221 and locker L-08",
                       "Support checks identity, then sends a new credential.")
        + support_step(3, "Use the new credential at L-08",
                       "Share no code. Support sends no code by voice."),
        flex="col", gap=8, p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill",
    )
    rule = F(
        T("When pickup completes", 14, 700, PRI, w="fill")
        + T("After L-08 reports door closed and compartment empty. "
            "Credential acceptance alone completes no pickup.", 13, 400, BODY, w="fill"),
        flex="col", gap=3, p=12, bg=M3_CONTAINER, rounded=12, w="fill",
    )
    btn_main = F(T("Contact support", 16, 700, "#FFFFFF", align="center", w="fill"),
                 bg=PRI, rounded=9999, py=13, justify="center", items="center", w="fill")
    btn_new = F(T("Request new credential", 15, 700, PRI, align="center", w="fill"),
                stroke=PRI, rounded=9999, py=11, justify="center", items="center", w="fill")
    foot = T("No Open locker button shows here. An expired credential opens no door.",
             12, 400, MUT, w="fill")
    return F(
        m3_top("Pick up parcel P-221", "SCR-REC-PICK-002 · Material 3 recipient app")
        + expired + detail + support + rule + btn_main + btn_new + foot,
        name="SCR-REC-PICK-002 Recipient pickup",
        w=390, h=844, bg=M3_SURFACE, flex="col", gap=10, p=16,
    )


# ---------------- SCR-OPS-OFF-001 operator offline queue ----------------
def queued_item(title, meta, note):
    txt = F(T(title, 14, 700, INK, w="fill")
            + T(meta, 12, 400, BODY, w="fill")
            + T(note, 12, 400, MUT, w="fill"),
            flex="col", gap=2, grow=1)
    return F(txt + chip("QUEUED", WARN_BG, WARN), flex="row", gap=10, items="center", py=8, w="fill")


def scr_ops_off_001():
    banner = F(
        T("Offline. No network connection.", 15, 700, "#92400E", w="fill")
        + T("Actions queue on this device. The server received nothing yet. "
            "Queued marks storage on device, and queued states send no success claim.", 13, 400, BODY, w="fill"),
        flex="col", gap=4, p=14, bg=WARN_BG, rounded=12, w="fill",
    )
    reconnect = F(
        F(T("Reconnecting", 14, 700, PRI, w="fill")
          + T("Last attempt 09:41:12. Next attempt follows the retry timer. "
              "The queue sends in order after reconnect.", 12, 400, BODY, w="fill"),
          flex="col", gap=2, grow=1)
        + chip("RETRYING", INFO_BG, PRI),
        flex="row", gap=10, items="center", p=14, bg=PAPER, stroke=LINE, rounded=16, w="fill",
    )
    queue = F(
        T("Queued actions (3)", 16, 700, INK, w="fill")
        + queued_item("Deposit confirmation for L-08",
                      "Queued 09:38 · Parcel P-221 · CMD-8841",
                      "Not sent. No server acknowledgement.")
        + queued_item("Door-closed report for L-08",
                      "Queued 09:40 · Deposit step 4 of 5",
                      "Not sent. Deposit stays unconfirmed.")
        + queued_item("Pickup start for L-08",
                      "Queued 09:41 · Recipient C-118",
                      "Not sent. Pickup stays incomplete."),
        flex="col", gap=2, px=16, py=10, bg=PAPER, stroke=LINE, rounded=16, w="fill",
    )
    storage = F(
        row_item("Device queue storage", "OK, 3 actions held")
        + row_item("Send order", "Queue order, oldest first"),
        flex="col", px=14, py=4, bg=PAPER, stroke=LINE, rounded=16, w="fill",
    )
    btn_wait = F(T("Waiting for connection", 16, 700, MUT, align="center", w="fill"),
                 bg="#F3F4F6", rounded=9999, py=15, justify="center", items="center", w="fill")
    foot = T("Tell no recipient that a deposit succeeded until the server acknowledgement arrives. "
             "Surface text uses Queued on device for every unsent action.",
             12, 400, MUT, w="fill")
    return F(
        m3_top("Offline queue", "SCR-OPS-OFF-001 · Material 3 operator app")
        + banner + reconnect + queue + storage + btn_wait + foot,
        name="SCR-OPS-OFF-001 Offline queue",
        w=390, h=844, bg=M3_SURFACE, flex="col", gap=12, p=16,
    )


# ---------------- SCR-OFF-EXC-001 office exception queue ----------------
def scr_off_exc_001():
    nav_names = ["Dashboard", "Facilities", "Lockers", "Rentals", "Parcels",
                 "Exceptions", "Billing", "Maintenance", "Evidence", "Settings"]
    navs = ""
    for i, n in enumerate(nav_names):
        on = n == "Exceptions"
        navs += F(T(n, 14, 600 if on else 400, FLU_BRAND if on else BODY),
                  bg="#EEF2FF" if on else None, rounded=4, px=12, py=9, w="fill")
    side = F(T("LockSys", 20, 600, INK, w="fill") + T("Office", 12, 400, MUT, w="fill") + navs,
             w=228, h=900, bg=PAPER, stroke=LINE, flex="col", gap=4, p=16)

    # Tenant selector carries the keyboard focus outline (3px Primary Dark stroke).
    tenant = (
        '<Frame name="Tenant selector (keyboard focus)" stroke="#1E3A8A" strokeWidth={3} '
        'rounded={4} bg="#FFFFFF" px={12} py={9} w={340} flex="row" justify="between" items="center">'
        + T("Tenant: Acme Corp (acme)", 14, 600, INK)
        + T("Change", 13, 600, PRI)
        + "</Frame>"
    )
    # Chip pattern: plain text (no fill width) inside padded frames, as in chip().
    filters = ""
    for label, on in [("All severities", True), ("Critical 3", False), ("High 9", False),
                      ("Medium 18", False), ("Low 12", False)]:
        filters += F(T(label, 13, 600 if on else 400, "#FFFFFF" if on else BODY),
                     bg=FLU_BRAND if on else None, stroke=None if on else FLU_STROKE,
                     rounded=9999, px=14, py=8)
    toolbar = F(tenant + F(filters, flex="row", gap=8),
                flex="row", gap=16, items="center", w="fill")
    focus_note = F(
        T("Keyboard focus: tenant selector shows a 3px outline. Tab order runs tenant selector, "
          "severity filters, then the first row action. Focus stays visible in every state.", 12, 400, PRI, w="fill"),
        bg="#EEF2FF", rounded=4, px=12, py=8, w="fill",
    )

    # Plain-text row pattern (the W1 table pattern): texts hug content and
    # stay on one line. Fixed text widths made the renderer wrap cells.
    header = F("".join(T(c, 12, 600, MUT) for c in
                       ["Severity", "Exception", "Locker", "Age", "State", "Owner", "Action"]),
               flex="row", gap=14, items="center", py=8, w="fill")
    rows_data = [
        ("CRITICAL", ERR_BG, ERR, "Door forced alarm", "C-31, Central", "12 min", "OPEN", "Unassigned", True),
        ("CRITICAL", ERR_BG, ERR, "Controller offline", "A-14, Central", "42 min", "OPEN", "S. Patel", False),
        ("HIGH", WARN_BG, WARN, "Door open, CMD-8841", "L-08, Zone C", "8 min", "OPEN", "Unassigned", False),
        ("HIGH", WARN_BG, WARN, "Credential expired", "L-08, Zone C", "26 min", "OPEN", "Unassigned", False),
        ("MEDIUM", WARN_BG, WARN, "Parcel overdue P-221", "L-08, Zone C", "2 days", "OPEN", "J. Ortiz", False),
        ("MEDIUM", INFO_BG, PRI, "Operator queue offline", "Bank C, Central", "5 min", "OPEN", "S. Patel", False),
        ("LOW", OK_BG, OK, "Battery low", "B-07, Zone B", "1 hour", "ACKNOWLEDGED", "J. Ortiz", False),
        ("HIGH", WARN_BG, WARN, "Door sensor timeout", "L-08, Zone C", "19 min", "OPEN", "Unassigned", False),
        ("MEDIUM", INFO_BG, PRI, "Payment retry failed", "INV-2026-121", "3 hours", "OPEN", "J. Ortiz", False),
        ("LOW", OK_BG, OK, "Firmware update due", "A-14, Central", "4 days", "SCHEDULED", "S. Patel", False),
    ]
    rows = ""
    for sev, sev_bg, sev_fg, exc, lock, age, state, owner, focused in rows_data:
        if focused:
            action = F(T("Review exception", 12, 600, "#FFFFFF"),
                       bg=FLU_BRAND, rounded=4, px=12, py=7)
        else:
            action = T("Review", 13, 600, PRI)
        rows += F(chip(sev, sev_bg, sev_fg) + T(exc, 13, 400, BODY) + T(lock, 13, 400, BODY)
                  + T(age, 13, 400, BODY) + chip(state, "#F3F4F6", BODY)
                  + T(owner, 13, 400, BODY) + action,
                  flex="row", gap=14, items="center", py=9, w="fill")
    pager = F(
        T("Rows 1 to 10 of 42 exceptions", 13, 400, MUT, w="fill")
        + T("Previous", 13, 600, MUT) + T("Next page", 13, 600, PRI),
        flex="row", gap=16, items="center", py=10, w="fill",
    )
    table = F(T("Exception queue", 16, 600, INK, w="fill") + header + rows + pager,
              flex="col", p=16, bg=PAPER, stroke=FLU_STROKE, rounded=4, w="fill")
    foot = T("Severity text travels with colour. Row actions carry text labels.",
             12, 400, MUT, w="fill")
    main = F(
        F(T("Office exception queue", 28, 600, INK, w="fill")
          + F(T("Refresh", 14, 600, "#FFFFFF"), bg=FLU_BRAND, rounded=4, px=16, py=8),
          flex="row", justify="between", items="center", w="fill")
        + T("SCR-OFF-EXC-001 · Fluent 2 web office · Tenant admin · Live updates", 13, 400, MUT, w="fill")
        + toolbar + focus_note + table + foot,
        grow=1, flex="col", gap=12, p=24,
    )
    return F(side + main, name="SCR-OFF-EXC-001 Exception queue",
             w=1440, h=900, bg=FLU_BG, flex="row")


SCREENS = {
    "scr-ops-dep-003-operator-deposit": scr_ops_dep_003,
    "scr-rec-pick-002-recipient-pickup": scr_rec_pick_002,
    "scr-off-exc-001-office-exceptions": scr_off_exc_001,
    "scr-ops-off-001-operator-offline": scr_ops_off_001,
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
    merged = PDF_OUT / "phase05-mockups.pdf"
    with open(merged, "wb") as fh:
        writer.write(fh)
    print(f"merged {merged} pages={len(writer.pages)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
