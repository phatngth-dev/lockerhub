---
id: DS-M3-PACKAGES
title: Material 3 Design Packages by Module
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A0-documentation-architect
  - A10-iot-hardware-architect
  - A12-security-architect
source_baseline:
  repository_commit: "93cfea0"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Material 3 Design Packages by Module

Owner: A8-frontend-accessibility-architect. Status: Proposed. This manifest defines the deliverable packages for office web and kiosk design. A package means the exact files a designer, frontend engineer, mobile engineer, embedded engineer, QA engineer, or BA opens to build and verify one module function. Rendered frames stay at the current 36 frame pack count. Spec only subpages inside rendered boards carry no additional rendered claim.

## 1. Package types

| Package | Paths | Contents | Rebuild or check |
|---|---|---|---|
| Documentation package | `design/docs/design-system.md`, `design/docs/m3/`, `design/docs/screen-inventory.md`, `design/docs/component-inventory.md` | Material 3 rules, screen details, module functionality, page decomposition, states, permissions | `python3 docs/tools/check_docs.py` |
| Builder source package | `design/source/helpers.py`, `design/source/kit.py`, `design/source/pages/`, `design/source/main.py`, `design/source/build.sh` | One builder module per rendered frame, shared primitives, build order, export pipeline | `bash design/source/build.sh` |
| Frame source package | `design/source/frames/*.fig`, `design/source/seed.fig` | Generated OpenPencil frame files. Builders overwrite these files. | `bash design/source/build.sh` |
| Screen image package | `design/mockups/screens/*.png`, `design/mockups/pages/*.png` | One PNG per rendered frame plus page strips | OpenPencil CLI export in `main.py` |
| Frame PDF package | `design/mockups/*.pdf`, `design/mockups/locksys-design-pack.pdf` | One PDF per frame plus merged 36 page pack PDF at current count | `bash design/source/build.sh` |
| Presentation package | `design/presentations/*.pdf` | Business, design, and engineering decks merged from frame PDFs | `bash design/source/build.sh` |
| Annotation package | `design/mockups/annotations.json`, `design/mockups/frame-annotations.md`, `design/mockups/gen_annotations.py` | One entry per exported PNG with module, frame, requirements, business note, and UI note | `python3 design/mockups/gen_annotations.py` then `--check` |
| Token package | `design/mockups/design-tokens.json` | Stated source values and Material 3 role mapping stand-ins | JSON parse in verification |
| Book package | `typst/phase05/` | Phase 05 Typst chapters and `LockSys-Design-Pack.pdf` compiled from design Markdown | `python3 typst/phase05/convert_design.py` then Typst compile |
| Communication package | `docs/pdf/LockSys-Communication-Pack.pdf` | Team PDF pack embedding the 36 screen PNGs and selected specifications | `/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check` |

## 2. Package rule per module

For every LockSys module, the office package contains this file set:

1. Module specification section in [office-web-modules.md](office-web-modules.md) with every FR mapped to pages, actions, rules, states, and test hooks.
2. Screen rows in [office-web.md](office-web.md) for canonical SCR-OFF screens and in [screen-inventory.md](../screen-inventory.md) for task, data, actions, states, and requirements.
3. Page variants for list, detail, create, edit, dialog, side sheet, wizard, timeline, calendar, report, and state overlays named in the module section.
4. Component duties from [component-inventory.md](../component-inventory.md) and the page API permission matrix.
5. Rendered frames where the frame package already draws the module, or a named spec only frame package where no frame exists.
6. Cross surface handoffs to kiosk, operator, recipient, API, and CLI in the module section.

For every LockSys module, the kiosk package contains this file set:

1. Module section in [kiosk-modules.md](kiosk-modules.md) with direct, supporting, consumes only, or no direct kiosk page stated.
2. Canonical SCR-KIOSK rows or provisional page codes where no canonical screen exists.
3. Session phase, page sequence, holder input, platform validation, device signal, completion evidence, and failure branch for each flow.
4. Vendor responsibility, Unknown capabilities, and commissioning evidence needed before reliance.
5. Office handoff screen and record that closes the loop.

## 3. Module package matrix

| Module | Office package | Kiosk package | Rendered frames today | Spec only pages to render or promote |
|---|---|---|---|---|
| MOD-01 Tenants | OFF-002, OFF-003, OFF-004, OFF-023 with branding, flags, SLA, export, suspend, delete variants | Attract branding, language, bank identity | Frames 12 and 32 | Tenant detail subpages stay spec detail inside frame 32 |
| MOD-02 Facilities | OFF-006, OFF-007, OFF-008, OFF-010, OFF-011, OFF-024 | Bank identity, available lockers, accessible choice, device unavailable | Frames 02, 03, 13 patterns | Hierarchy builder forms, provisioning test panel, telemetry detail |
| MOD-03 Assignment | OFF-011 candidates, OFF-013 oversight, OFF-022 override pair | Assignment result panes in rental, parcel, asset, evidence, key flows | Frame 03 pattern | Candidate explainer, reservation detail, override audit pair frame |
| MOD-04 Access | OFF-018, OFF-025, OFF-021 lost credential actions | SCR-KIOSK-002, SCR-KIOSK-003, SCR-KIOSK-012 | Frame 14, frame 22 | Issue wizard by credential type, guest pass form, denial log |
| MOD-05 Parcels | OFF-013 parcel variants PAR1 to PAR7 | SCR-KIOSK-005 deposit, SCR-KIOSK-006 pickup | Frames 27 and 31 patterns | Parcel detail subpages stay spec detail inside frame 31 |
| MOD-06 IT Assets | OFF-014 register, loans, charging, sync variants | SCR-KIOSK-007 checkout, SCR-KIOSK-008 check-in | Frames 28 and 31 patterns | Asset detail subpages stay spec detail inside frame 31 |
| MOD-07 Evidence | OFF-015, OFF-016, OFF-019 | SCR-KIOSK-009 | Frame 09 | Retention panel, release dialog detail |
| MOD-08 Keys | OFF-013.KEY1 to KEY8 | Provisional KIOSK-MOD08.P1 to P6 | Frames 29 and 31 patterns | Key detail subpages stay spec detail inside frames 29 and 31 |
| MOD-09 Rentals | OFF-009, OFF-020 usage, OFF-022 oversight | SCR-KIOSK-004 rental, SCR-KIOSK-010 access | Frames 15 and 34 patterns | Rental override detail stays spec detail inside frame 34 |
| MOD-10 Billing | OFF-009, OFF-020, OFF-026 | Payment panes in SCR-KIOSK-004 | Frame 15 | Payment attempts, credits, revenue report frame |
| MOD-11 Maintenance | OFF-017, OFF-027, OFF-012 links | Fault overlays, attendant panel K-011.P4 to P6 | Frame 16 | Calendar, parts inventory, preventive trigger frames |
| MOD-12 Notifications | OFF-NOT.P1 to P7 | Receiptless contact and host notice states | Frames 19 and 33 patterns | Template editor detail stays spec detail inside frame 33 |
| MOD-13 Identity | OFF-001, OFF-005, OFF-028 | Staff sign in inside attendant mode | Frames 17 and 24 | SSO settings detail stays spec detail inside frame 24 |
| MOD-14 Integrations | OFF-029 pages P1 to P8 | Device gateway status text only | Frame 18 | API keys, connectors, rate limits, dead letter detail |
| MOD-15 Pricing | Pricing pages P1 to P6 plus MOD-10 invoice pages | Published price panes in SCR-KIOSK-004 | Frames 15, 33, 34, and 35 patterns | Pricing detail subpages stay spec detail inside frames 33 to 35 |

## 4. Rendered frame package extension

Priority P0 drew the missing entry and physical flow frames. Priority P1 drew administration detail frames. Priority P2 drew later report and administration frames.

| Priority | Proposed builder module | Frame name | Surface | Pages drawn | Why it closes a gap |
|---|---|---|---|---|---|
| P0 | `design/source/pages/p24_office_signin_mfa.py` | `24-office-signin-mfa` | Office web | SCR-OFF-001 sign in, MFA challenge, expired session return | MOD-13 entry has no rendered frame |
| P0 | `design/source/pages/p25_kiosk_attract_access.py` | `25-kiosk-attract-access` | Kiosk | SCR-KIOSK-001 attract, language, high contrast, audio entry | MOD-01, MOD-02, MOD-04 entry has no dedicated frame |
| P0 | `design/source/pages/p26_kiosk_credential_methods.py` | `26-kiosk-credential-methods` | Kiosk | SCR-KIOSK-003 QR frame, RFID tap zone, guest panel, biometric pane | MOD-04 methods beyond PIN have no dedicated frame |
| P0 | `design/source/pages/p27_kiosk_parcel_flows.py` | `27-kiosk-parcel-flows` | Kiosk | SCR-KIOSK-005 deposit ladder and SCR-KIOSK-006 pickup ladder | MOD-05 physical ladders need one kiosk package |
| P0 | `design/source/pages/p28_kiosk_asset_flows.py` | `28-kiosk-asset-flows` | Kiosk | SCR-KIOSK-007 checkout offer and SCR-KIOSK-008 check-in condition | MOD-06 kiosk flow has no dedicated frame |
| P0 | `design/source/pages/p29_kiosk_evidence_keys.py` | `29-kiosk-evidence-keys` | Kiosk | SCR-KIOSK-009 evidence pane and provisional key checkout and return panes | MOD-07 and MOD-08 need restricted kiosk patterns |
| P0 | `design/source/pages/p30_kiosk_attendant_recovery.py` | `30-kiosk-attendant-recovery` | Kiosk | Attendant sign in, panel, override dialog, timeout and offline overlays | MOD-11 and MOD-13 staff recovery has no frame |
| P0 | `design/source/pages/p31_office_parcels_assets_keys.py` | `31-office-parcels-assets-keys` | Office web | Parcel oversight, IT asset register, key register and checkout variants | MOD-05, MOD-06, MOD-08 office pages have no frames |
| P1 | `design/source/pages/p32_office_tenant_config.py` | `32-office-tenant-config` | Office web | Branding, feature flags, SLA, export, suspend, delete tabs | MOD-01 detail beyond onboarding needs a frame |
| P1 | `design/source/pages/p33_office_notifications_pricing.py` | `33-office-notifications-pricing` | Office web | Template editor, delivery log, plan designer, discounts, comparison | MOD-12 and MOD-15 administration needs frames |
| P1 | `design/source/pages/p34_office_rental_revenue.py` | `34-office-rental-revenue` | Office web | Subscription lifecycle, plan change, revenue report, export | MOD-09 and MOD-10 detail beyond invoices needs frames |
| P2 | `design/source/pages/p35_office_reports_admin.py` | `35-office-reports-admin` | Office web | Revenue reports, localization admin, offboarding checklist | Later screens need scope promotion before render |

Writers rendered p24 to p35 in the 36 frame pack. `design/source/pages/__init__.py`, `annotations.json`, the screen inventory appendix, the export manifest, and the checker frame count carry the same 36 frame count.

## 5. Builder package rules for new frames

1. Add one builder module per frame under `design/source/pages/pXX_*.py` with a single `build()` function.
2. Import only `helpers.py` and `kit.py` primitives. Compose office pages with `web_shell`, `panel`, `kv`, `rules`, and `step_row` where they fit. Compose kiosk pages with large tonal panes and 48dp targets.
3. Wire the frame into `PAGE_MODULES` in `design/source/pages/__init__.py` in numeric order.
4. Add one `annotations.json` entry with module, frame, requirements, business note, and UI note before export.
5. Regenerate `frame-annotations.md` and run the annotation check.
6. Update the screen inventory appendix, export manifest, design README tree, checker counts, PDF frame list, and delivery index in the same change.
7. Inspect every exported PNG for overflow, clipped text, stacked pills, and footer clipping before session close.

## 6. Verification package

| Check | Command | Evidence to record |
|---|---|---|
| Documentation gate | `python3 docs/tools/check_docs.py` | Gate lines and the known pre-existing G-LINK result stated separately |
| Annotation gate | `python3 design/mockups/gen_annotations.py --check` | PASS line with exported PNG count |
| Design rebuild | `bash design/source/build.sh` | Frame IDs, sizes, merged pack page count, deck page counts |
| Phase 05 book | `python3 typst/phase05/convert_design.py` and Typst compile of `typst/phase05/main.typ` | Chapter list and PDF page count |
| Communication PDF | `/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py --check` | Pages, headings, images, PASS or FAIL |

## Traceability and status note

Writers trace package contents to [office-web-modules.md](office-web-modules.md), [kiosk-modules.md](kiosk-modules.md), [screen-inventory.md](../screen-inventory.md), [component-inventory.md](../component-inventory.md), the page API permission matrix, and the module files. Writers mark every package Proposed. Rendered frame count stays 36 until a frame change updates every count in the same change. Approval record: none. Approver: Unknown. Date: 2026-12-15.
