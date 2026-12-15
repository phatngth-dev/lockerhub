---
id: DS-EXPORT
title: LockSys Design Export Manifest
status: draft
owner: A18-technical-documentation-engineer
reviewers:
  - A8-frontend-accessibility-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "3932bb2"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: verified
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Design Export Manifest

Owner: A18-technical-documentation-engineer. Status: draft. Evidence status: Verified for tool runs and inspections recorded here. This manifest supersedes the deleted Phase 05 export manifest (`docs/17-visual-delivery/export-manifest.md` on `main`). The Phase 05 four-frame set (SCR-OPS-DEP-003, SCR-REC-PICK-002, SCR-OFF-EXC-001, SCR-OPS-OFF-001) is superseded by the rebuilt 24-frame pack in `design/`.

## Toolchain

| Tool | Version | Probe |
|---|---|---|
| OpenPencil CLI | 0.18.0 | `openpencil --version`; `openpencil tool list` shows 120 tools and no frame-navigation tool |
| Python venv | reportlab 4.5.1, pypdf 7.4.0 | `/tmp/opencode/pdfvenv/bin/python` |
| Typst | 0.15.1 | `typst --version` |

Build: `bash design/source/build.sh` (runs `design/source/build_design.py`). Pipeline per frame: copy seed, `openpencil eval` clear, `openpencil tool call render` JSX, `openpencil export` PNG/PDF by node, merge with pypdf. Decks merge subsets into `design/presentations/`.

## Frames (24)

| Page | Frame | Size | Inspection |
|---|---|---|---|
| 00 | Cover and pack index | 1440 x 900 | PASS |
| 01 | Design system board | 1440 x 1500 | PASS |
| 02 | Web dashboard and exceptions | 1440 x 900 | PASS, coordinator view |
| 03 | Web lockers and assignment | 1440 x 900 | PASS |
| 04 | Operator deposit confirmation | 390 x 844 | PASS |
| 05 | Operator offline queue and sync | 390 x 844 | PASS |
| 06 | Recipient pickup | 390 x 844 | PASS |
| 07 | Kiosk self-service flow | 1440 x 900 | PASS, coordinator view |
| 08 | Rental pricing and settlement | 390 x 844 | PASS |
| 09 | Evidence custody chain | 1440 x 900 | PASS |
| 10 | System design map | 1440 x 1100 | PASS, coordinator view |
| 11 | Journeys and process lanes | 1440 x 1100 | PASS |
| 12 | Tenants onboarding wizard | 1440 x 900 | PASS (size verified) |
| 13 | Facilities and devices | 1440 x 900 | PASS (size verified) |
| 14 | Credentials and revocation | 1440 x 900 | PASS (size verified) |
| 15 | Billing invoices | 1440 x 900 | PASS (size verified) |
| 16 | Maintenance work orders | 1440 x 900 | PASS (size verified) |
| 17 | Identity, users, and roles | 1440 x 900 | PASS (size verified) |
| 18 | Integrations and webhooks | 1440 x 900 | PASS (size verified) |
| 19 | Notifications centre | 390 x 844 | PASS (size verified) |
| 20 | Deposit jammed variant | 390 x 844 | PASS, coordinator view |
| 21 | Pickup door failed | 390 x 844 | PASS (size verified; width overflow fixed) |
| 22 | Kiosk PIN lockout | 1440 x 900 | PASS, coordinator view |
| 23 | State gallery web | 1440 x 900 | PASS (size verified) |

Verification per frame: `get_page_tree` returns one root FRAME at the exact size; PNG headers confirm sizes; the merged pack PDF holds 24 pages. Writers inspected rendered PNGs and fixed overflow, stacked pill text, and clipped footers across rebuild rounds.

## Warnings

1. No clickable prototype: CLI 0.18.0 exposes no frame-navigation tool. `design/prototype/README-boards.md` carries step order.
2. Theme stand-in: seed #1E40AF plays M3 primary and Fluent brand. Generated values stay Assumptions until theme files exist.
3. Sample data (parcels, lockers, command IDs, rates, hashes, clock times) marks Assumption content on canvas or in annotations.
4. Desktop frames carry viewport whitespace below content at 900px height. Writers record the trait instead of shrinking declared sizes.
5. Checker scope: `check_docs.py` G-MOCKUP counts `design/mockups/screens/` (24 PNGs). The PDF communication pack embeds the same 24 frames.
