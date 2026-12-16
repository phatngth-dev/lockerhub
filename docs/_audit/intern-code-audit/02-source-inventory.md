---
id: AUDIT-INTERN-INVENTORY
title: SSSS Intern Source Inventory (AUDIT-INTERN-INVENTORY)
status: draft
owner: A19-independent-technical-auditor
reviewers:
  - A1-repository-evidence-analyst
evidence_status: source-presence-only
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Source Inventory

Status: draft. Evidence status: source-presence-only. This file lists all 61 discovered groups from the `SSSS/Intern` archive with counts measured after the exclusions in [01-scope-and-method.md](01-scope-and-method.md). Counts prove presence only.

## 1. Aggregate counts

| Measure | Count |
|---|---:|
| Discovered groups | 61 |
| Nonempty groups | 57 |
| Empty or metadata-only groups | 4 |
| Files counted | 21,767 |
| C# files | 17,273 |
| TypeScript files | 532 |
| JavaScript files | 4 |
| Python files | 12 |
| SQL files | 4 |
| Markdown files | 29 |
| Project files | 308 |
| Solution files | 53 |
| Controller classes listed | 1,010 |
| Entity class files listed | 1,427 |
| Migration scripts | 851 |
| Test projects | 30 |
| Groups with .NET projects | 48 |
| Groups with TypeScript only | 3 |
| Groups with MQTT search hits | 26 |
| Groups with Stripe search hits | 2 |
| Groups with SMTP search hits | 36 |
| Groups with Telegram search hits | 4 |
| Groups with LDAP search hits | 6 |
| Groups with WebSocket search hits | 34 |

The 532 TypeScript files sit in the three Angular LMS snapshots. The 29 Markdown files are scattered README and notes, not a documentation set. The 4 SQL files belong to the vending, SingHealth, and HTX snapshot roots. The archive holds no CI workflow content under `.github/workflows`.

## 2. Group inventory

Column rules: Proj counts `.csproj` files; Ctrl counts controller class names extracted from `Controller.cs` files; Ent counts entity class files; Mig counts non-Designer migration files (migration scripts plus model snapshot); Tests counts test projects; TFM lists declared target frameworks; Signals counts keyword files, not working integrations.

| Group | Files | .cs | .ts | Proj | Ctrl | Ent | Mig | Tests | TFM | Signals |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| `.github/workflows` | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `Aug-1th-2025` | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `Aug-5th-2025/asset-distribution-apis` | 692 | 599 | 0 | 5 | 29 | 52 | 53 | 0 | net6.0,netstandard2.0 | MQTT:9, SMTP:2, LDAP:1, WS:2 |
| `Aug-5th-2025/dnc-v2-doors-apis` | 705 | 474 | 0 | 12 | 23 | 32 | 17 | 3 | net8.0 | SMTP:1 |
| `Augst-15-2024/csit_apis` | 608 | 580 | 0 | 5 | 28 | 51 | 49 | 0 | net6.0,netstandard2.0 | MQTT:9, SMTP:2, WS:3 |
| `Dec-1-2025/parts-vending-apis` | 527 | 489 | 0 | 6 | 25 | 44 | 12 | 0 | net8.0,netcoreapp3.1 | MQTT:3, SMTP:2, WS:10 |
| `Dec-30th-2024/smartoffice_apis` | 463 | 386 | 0 | 8 | 33 | 31 | 20 | 0 | netcoreapp3.1,net6.0,netstandard2.0 | MQTT:2, SMTP:2, LDAP:2, WS:15 |
| `Feb-04-2025/api-server-lta` | 526 | 465 | 0 | 10 | 30 | 37 | 17 | 2 | net8.0 | SMTP:1, WS:1 |
| `Feb-04-2025/ezybox-APIs` | 576 | 511 | 0 | 6 | 26 | 44 | 49 | 0 | net8.0,netstandard2.1,netcoreapp3.1 | MQTT:3, SMTP:2, WS:10 |
| `Feb-04-2025/ezybox-HWCs` | 169 | 147 | 0 | 7 | 12 | 9 | 2 | 0 | v4.7.2,net8.0,netstandard2.1,netcoreapp3.1 | WS:36 |
| `Jan-01st-2025/Ldap.API` | 22 | 15 | 0 | 1 | 2 | 0 | 0 | 0 | net8.0 | LDAP:6 |
| `Jan-01st-2025/Ldap_IdentityProvider` | 20 | 12 | 0 | 1 | 0 | 0 | 0 | 0 | net8.0 | LDAP:3 |
| `Jan-10th-2025/api-server-rp-ose` | 420 | 384 | 0 | 10 | 24 | 29 | 22 | 2 | net8.0 | SMTP:1, WS:1 |
| `July-05th-2024/HWL` | 492 | 441 | 0 | 8 | 32 | 40 | 3 | 0 | netcoreapp3.1,netstandard2.0 | MQTT:3, SMTP:3, WS:14 |
| `July-17-2024/themeparkserver` | 495 | 456 | 0 | 9 | 30 | 43 | 15 | 1 | netcoreapp3.1,netstandard2.0 | SMTP:2, WS:9 |
| `July-28th-2025/dnc-v2-apis` | 833 | 498 | 0 | 12 | 23 | 33 | 24 | 3 | net8.0 | SMTP:1 |
| `June-11-2025/hospital-dnc-apis` | 731 | 458 | 0 | 12 | 23 | 32 | 16 | 3 | net8.0 | SMTP:1 |
| `June-12th-2024/htx_cid_request` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `June-12th-2024/htx_cid_server` | 558 | 516 | 0 | 6 | 26 | 54 | 3 | 0 | net6.0,netstandard2.0,net8.0 | MQTT:9, SMTP:2, WS:3 |
| `June-15-2025/locker-hub-apis` | 605 | 539 | 0 | 10 | 29 | 41 | 23 | 2 | net8.0 | MQTT:6, SMTP:1, Telegram:7, WS:2 |
| `June-15-2025/locker-rental-apis` | 538 | 457 | 0 | 6 | 28 | 36 | 9 | 0 | net6.0,netstandard2.0,net8.0 | MQTT:9, Stripe:5, SMTP:2, WS:2 |
| `June-20th-2024/smartoffice_apis` | 432 | 341 | 0 | 8 | 31 | 28 | 13 | 0 | netcoreapp3.1,net6.0,netstandard2.0 | MQTT:2, SMTP:2, WS:14 |
| `June-20th-2024/smartoffice_apis_request_testing` | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `June-22-2024/placement_v2_server` | 496 | 465 | 0 | 5 | 31 | 41 | 30 | 0 | netcoreapp3.1,netstandard2.0 | MQTT:9, SMTP:2, WS:1 |
| `June-29th-2024/lockerrental` | 518 | 446 | 0 | 6 | 28 | 36 | 6 | 0 | net6.0,netstandard2.0,net8.0 | MQTT:9, Stripe:4, SMTP:2, WS:2 |
| `Mar-11-2025/sl.netapis_imda` | 590 | 544 | 0 | 5 | 32 | 41 | 76 | 0 | netcoreapp3.1,netstandard2.0 | MQTT:12, SMTP:2, WS:1 |
| `Mar-24-2025/api-server-locker-hub` | 541 | 481 | 0 | 10 | 27 | 38 | 11 | 2 | net8.0 | MQTT:6, SMTP:1, WS:2 |
| `Mar-24-2025/placement_v2_server` | 493 | 465 | 0 | 5 | 31 | 41 | 30 | 0 | netcoreapp3.1,netstandard2.0 | MQTT:9, SMTP:2, WS:1 |
| `May-13-2025/ttsh_f5-server-apis` | 511 | 429 | 0 | 12 | 23 | 34 | 13 | 3 | net8.0 | SMTP:1 |
| `May-13th-2024/csit_apis` | 657 | 580 | 0 | 5 | 28 | 51 | 49 | 0 | net6.0,netstandard2.0 | MQTT:9, SMTP:2, WS:3 |
| `May-13th-2024/csit_server` | 592 | 564 | 0 | 5 | 27 | 50 | 46 | 0 | net6.0,netstandard2.0 | MQTT:9, SMTP:2, WS:3 |
| `May-17th-2024/pcmsmandai_lms` | 273 | 0 | 144 | 0 | 0 | 0 | 0 | 0 | - | - |
| `May-22th-2024/ah_server` | 375 | 328 | 0 | 5 | 22 | 32 | 2 | 0 | net6.0,netstandard2.0 | MQTT:3, SMTP:2, WS:1 |
| `May-22th-2024/mandailms` | 292 | 0 | 117 | 0 | 0 | 0 | 0 | 0 | - | - |
| `May-22th-2024/sl.netapis_hardware` | 123 | 93 | 0 | 5 | 11 | 7 | 7 | 0 | v4.7.2,netstandard2.1,net6.0,netcoreapp3.1 | WS:1 |
| `May-26th-2024/csit_lms` | 651 | 0 | 271 | 0 | 0 | 0 | 0 | 0 | - | - |
| `May-29th-2024/shtf_apis` | 657 | 589 | 0 | 5 | 28 | 55 | 35 | 0 | net6.0,netstandard2.0 | MQTT:9, SMTP:2, WS:3 |
| `May-29th-2024/shtf_apis__request` | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `May-30th-2024/sl.netapis_hardware_mandai` | 129 | 101 | 0 | 5 | 11 | 7 | 8 | 0 | v4.7.2,net6.0,netstandard2.1,netcoreapp3.1 | SMTP:1, WS:1 |
| `May-3rd-2024/phat_demo_0503` | 48 | 22 | 0 | 1 | 2 | 0 | 2 | 0 | net8.0 | - |
| `May-7th-2024/ktph-server` | 430 | 391 | 0 | 5 | 24 | 36 | 23 | 0 | netcoreapp3.1,netstandard2.0 | MQTT:3, SMTP:2, WS:1 |
| `Nov-04-2025/citi-gym-apis` | 598 | 501 | 0 | 12 | 23 | 34 | 10 | 2 | net8.0 | MQTT:1, SMTP:1, Telegram:4 |
| `Nov-19th-2024` | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `Nov-1th-2024` | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `Nov-25-2024/basic_net_apis_spll` | 443 | 384 | 0 | 10 | 24 | 29 | 22 | 2 | net8.0 | SMTP:1, WS:1 |
| `Nov-25-2024/demoactivedirectory-` | 17 | 8 | 0 | 1 | 0 | 0 | 0 | 0 | v4.7.2 | LDAP:3 |
| `Nov-28th-2024/citi-gym-apis` | 704 | 551 | 0 | 12 | 25 | 36 | 17 | 2 | net8.0 | MQTT:1, SMTP:1, Telegram:4 |
| `Oct-14th-2024/demoactivedirectory-` | 14 | 6 | 0 | 1 | 0 | 0 | 0 | 0 | v4.7.2 | LDAP:1 |
| `Oct-17th-2024/astar` | 366 | 325 | 0 | 5 | 23 | 32 | 0 | 0 | net6.0,netstandard2.0 | MQTT:3, SMTP:2, WS:1 |
| `Onboard/test-blank-project` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `Publish/CityGym` | 304 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |
| `Sep-04th-2024/Sockets` | 3 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | net8.0 | - |
| `Sep-04th-2024/ezybox-APIs` | 600 | 506 | 0 | 6 | 27 | 44 | 47 | 0 | net8.0,netstandard2.1,netcoreapp3.1 | MQTT:3, SMTP:2, WS:10 |
| `Sep-04th-2024/ezybox-HWCs` | 154 | 130 | 0 | 7 | 12 | 9 | 2 | 0 | v4.7.2,netstandard2.1,netcoreapp3.1 | WS:23 |
| `Sep-04th-2024/singhealth` | 426 | 387 | 0 | 6 | 25 | 37 | 14 | 0 | netcoreapp3.1,netstandard2.0 | MQTT:3, SMTP:2, WS:10 |
| `Sep-04th-2024/vandingmachinehardware` | 154 | 130 | 0 | 7 | 12 | 9 | 2 | 0 | v4.7.2,netstandard2.1,netcoreapp3.1 | WS:23 |
| `Sep-10th-2024/shtf_apis` | 640 | 589 | 0 | 5 | 28 | 55 | 35 | 0 | net6.0,netstandard2.0 | MQTT:9, SMTP:2, WS:3 |
| `Sep-11-2025/lta-apis` | 500 | 465 | 0 | 10 | 30 | 37 | 17 | 2 | net8.0 | SMTP:1, WS:1 |
| `labs/lab` | 30 | 19 | 0 | 3 | 2 | 0 | 0 | 1 | net9.0 | - |
| `labs/telegram_bot` | 14 | 5 | 0 | 1 | 0 | 0 | 0 | 0 | net9.0 | Telegram:1 |
| `release-notes-templates` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | - | - |

## 3. Reading notes

- Migration counts exclude Designer files and include the model snapshot. Full migration folder totals are higher: locker-hub-apis holds 45 migration files for 23 non-Designer files, locker-rental-apis holds 17 for 9, lockerrental holds 11 for 6, and CSIT holds 97 for 49.
- Target frameworks mix net8.0, net6.0, netcoreapp3.1, netstandard2.0, netstandard2.1, .NET Framework v4.7.2, and one net9.0 lab. The archive therefore does not share the LockSys .NET 8 target, and contradiction C-13 still needs an owner decision on .NET 10 or a supported baseline.
- The ten `dnc`, hospital, TTSH, LTA, CityGym, basic API, and RP-OSE trees share the newer `Solution_NET_APIs_SPLL` layout with `APIs_Authentication`, `APIs_Kiosk_App_Service`, and `APIs_Relacsys_Service`. They are not raw copies of locker-hub-apis: they carry different entities such as `Reservation`, `GroupUser_Location`, `AccessLog`, `FaceInfo`, and `TemperatureReport`.
- `Publish/CityGym` holds 304 files with zero C#, TypeScript, or project source. The audit counts it as an output folder and draws no implementation conclusion from it.
