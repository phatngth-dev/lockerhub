
= Demos, Labs, and Placeholder Audit

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: AUDIT-INTERN-LABS - owner: A19-independent-technical-auditor - status: draft - evidence status: source-presence-only_]]

Status: draft. Evidence status: source-presence-only. This file covers the demo API, socket server, labs, request fixtures, empty folders, and blank templates. None is product evidence for LockSys.

== 1. Inventory

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 10, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Path*], [*Files*], [*.cs*], [*Proj*], [*Ctrl*], [*Ent*], [*Mig*], [*Tests*], [*TFM*], [*Content*]), [`May-3rd-2024/phat_demo_0503`], [48], [22], [1], [2], [0], [2], [0], [net8.0], [`postman.login` demo with `CatalogController` and `UserController`], [`Sep-04th-2024/Sockets`], [3], [1], [1], [0], [0], [0], [0], [net8.0], [`TcpSocketServer/Program.cs`], [`labs/lab`], [30], [19], [3], [2], [0], [0], [1], [net9.0], [`TodoApi`, `TestMaspter`, `TodoApi.Tests`], [`labs/telegram_bot`], [14], [5], [1], [0], [0], [0], [0], [net9.0], [Telegram notifier console or service], [`June-20th-2024/smartoffice_apis_request_testing`], [6], [0], [0], [0], [0], [0], [0], [-], [Six `.http` request files], [`June-12th-2024/htx_cid_request`], [1], [0], [0], [0], [0], [0], [0], [-], [One request fixture], [`May-29th-2024/shtf_apis__request`], [3], [0], [0], [0], [0], [0], [0], [-], [Three request fixtures], [`Onboard/test-blank-project`], [1], [0], [0], [0], [0], [0], [0], [-], [One short README plus a nested `.git` folder], [`release-notes-templates`], [1], [0], [0], [0], [0], [0], [0], [-], [One Markdown template], [`Publish/CityGym`], [304], [0], [0], [0], [0], [0], [0], [-], [Compiled DLL, EXE, PDB, JSON, and config output], [`.github/workflows`], [0], [0], [0], [0], [0], [0], [0], [-], [Empty], [`Aug-1th-2025`], [0], [0], [0], [0], [0], [0], [0], [-], [Empty], [`Nov-19th-2024`], [0], [0], [0], [0], [0], [0], [0], [-], [Empty], [`Nov-1th-2024`], [0], [0], [0], [0], [0], [0], [0], [-], [Empty])]]

== 2. Demo API

`May-3rd-2024/phat_demo_0503` is a net8.0 demo with one project, two controllers (`CatalogController`, `UserController`), one migration script, and no entity class under an Entities folder. The `postman.login` folder name and controller pair indicate a login and catalog exercise. It carries no LockSys domain, no test project, and no deployment record.

== 3. Socket server

`Sep-04th-2024/Sockets` holds `TcpSocketServer/Program.cs`, one project, and no test or configuration beyond the project file. It is a minimal TCP socket exercise. It gives no MQTT, HTTP API, security, or LockSys integration evidence.

== 4. Labs

`labs/lab` holds 3 projects and one test project on net9.0:

- `TodoApi` with controllers, contracts, EF Core `TodoContext`, repositories, services, and validation attributes.
- `TodoApi.Tests` with `TodoControllerTests`, a test controller, a result logger extension, and CSV test data.
- `TestMaspter` with a single `Program.cs`.

The test project is source presence only. The audit ran zero `dotnet test` command. The lab demonstrates a minimal API and test pattern, not a LockSys module.

`labs/telegram_bot` holds 5 C\# files on net9.0: `Program.cs`, `NotifyRequest`, `ITelegramNotifier`, `TelegramNotifier`, and `TelegramOptions`. It is a Telegram notification lab. It does not implement FR-069 mobile push, and it has no test project.

== 5. Request fixtures and templates

- `smartoffice_apis_request_testing` holds `.http` files for Auth, AutoAssignGroup, Base, GroupLocker, Locker, User3rd, QuickSearch, and login logs. These are manual request examples, not automated tests.
- `htx_cid_request` holds one fixture with no code.
- `shtf_apis__request` holds three fixtures with no code.
- `Onboard/test-blank-project` holds a 35-byte README and a nested `.git` folder. The inventory excludes `.git`, so the group counts one Markdown file. It is a blank onboarding repository.
- `release-notes-templates` holds one Markdown template for release notes.

No fixture was executed and no response was recorded. The fixtures give no Tested status.

== 6. Empty and output groups

Four groups are empty: `.github/workflows`, `Aug-1th-2025`, `Nov-19th-2024`, and `Nov-1th-2024`. The first has no workflow file, so the archive holds zero CI definition. The other three are empty date folders.

`Publish/CityGym` holds 304 files: 265 DLL, 3 EXE, 15 PDB, 18 JSON, and 3 config files. It is build output. It proves that some CityGym build existed at some point, but it holds no source, no build log, and no test result. The audit does not use it as implementation evidence.

== 7. Comparison and findings

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 3, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Item*], [*LockSys relevance*], [*Match*]), [Demo login and catalog], [None; no tenant, locker, or parcel domain], [No presence], [TCP socket server], [None; no LockSys protocol or integration contract], [No presence], [Todo lab and test], [Test pattern reference only; test project exists but was not run], [Adjacent, Tested not claimed], [Telegram bot lab], [Adjacent to notification channel experiments; not FR-069 mobile push], [Adjacent presence], [`.http` fixtures], [Manual request examples; not test execution], [No Tested status], [Blank and release templates], [Documentation scaffolding only], [No presence], [CityGym publish output], [Build artifact only; no source evidence], [No presence], [Empty workflows], [Confirms no CI record in the archive], [No presence])]]

Findings:

+ \_No lab closes a LockSys requirement.\_ Labs and demos are prototype evidence at most.
+ \_No fixture or test was executed.\_ The Todo test project and `.http` files do not support a Tested claim.
+ \_No CI exists.\_ `.github/workflows` is empty, and no other CI configuration was found in the inventory.
+ \_Output is not source.\_ Publish/CityGym holds binaries and config only. The audit draws no behavior or security conclusion from compiled files.
+ \_The archive contains blank scaffolding.\_ Onboard and release templates show preparation, not product delivery.
