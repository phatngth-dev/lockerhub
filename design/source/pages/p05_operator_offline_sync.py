"""LockSys design page builder: p05_operator_offline_sync."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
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
