#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= LockSys Project Documentation

This folder holds the full replacement documentation set for LockSys, the multi-tenant smart locker platform. Writers restated the set from the frozen planning baseline and record legacy locker code as implementation evidence. Readers start here and follow the reading order in the next section. The archives were removed from this repository; readers get the full substance of every requirement here and trace each requirement to its lineage label in the source freeze manifest.

== Reading order

+ #link("00-governance/project-charter.md")[Project charter] states purpose, scope, constraints, and success measures.
+ #link("00-governance/glossary.md")[Glossary] defines the shared terms and identifier scheme.
+ #link("01-requirements/srs.md")[SRS] states every functional and non-functional requirement with its frozen source label.
+ #link("01-requirements/prd.md")[PRD] states the product problem, personas, goals, and scope.
+ #link("01-requirements/use-cases.md")[Use cases] indexes the 91 use cases with titles, actors, and linked requirements.
+ #link("01-requirements/traceability-matrix.md")[Traceability matrix] links each requirement to its module file, story, and test hook.
+ #link("02-planning/roadmap.md")[Roadmap], #link("02-planning/epics.md")[epics], and #link("02-planning/release-plan.md")[release-plan.md] state the delivery sequence. #link("02-planning/risk-register.md")[Risk register] states open risks.
+ Module files under `modules/` carry full per-module content and dated legacy evidence lineage labels. All 15 module files landed in the module phase. This README states the module status plainly.

== Module status

Every module claim stays Proposed until legacy-code evidence or an approved decision raises it. The SRS restates the requirements for each module.

#text(size: 8.5pt)[
#table(columns: 4, table.header([*Module file*], [*Module*], [*FR range*], [*Status*]))
]

| `modules/tenants.md` | Multi-Tenant Provisioning & Management | FR-001 to FR-007 | Restated in module file, Proposed |
| `modules/facilities.md` | Facility Management | FR-008 to FR-011 | Restated in module file, Proposed |
| `modules/assignment-engine.md` | Assignment Engine | FR-012 to FR-017 | Restated in module file, Proposed |
| `modules/access-credentials.md` | Access & Credentials | FR-018 to FR-024 | Restated in module file, Proposed |
| `modules/parcels.md` | Parcel Delivery & Pickup | FR-025 to FR-030 | Restated in module file, Proposed |
| `modules/it-assets.md` | IT Asset Management | FR-031 to FR-036 | Restated in module file, Proposed |
| `modules/evidence.md` | Evidence Management | FR-037 to FR-042 | Restated in module file, Proposed |
| `modules/keys.md` | Key Management | FR-043 to FR-048 | Restated in module file, Proposed |
| `modules/rentals.md` | Rentals & Subscriptions | FR-049 to FR-054 | Restated in module file, Proposed |
| `modules/billing.md` | Billing & Payments | FR-055 to FR-060 | Restated in module file, Proposed |
| `modules/maintenance.md` | Maintenance Management | FR-061 to FR-066 | Restated in module file, Proposed |
| `modules/notifications.md` | Notification Engine | FR-067 to FR-072 | Restated in module file, Proposed |
| `modules/identity-users.md` | Identity & Users | FR-073 to FR-078 | Restated in module file, Proposed |
| `modules/integrations.md` | Integrations Hub | FR-079 to FR-084 | Restated in module file, Proposed |
| `modules/pricing-plans.md` | Pricing & Plans | FR-085 to FR-090 | Restated in module file, Proposed |

== Evidence vocabulary

Writers use one status per claim:

#text(size: 8.5pt)[
#table(columns: 2, table.header([*Status*], [*Meaning*]), [Implemented], [Legacy source code at a dated snapshot evidences the claim], [Verified], [An identifiable source, configuration, or reproducible observation supports the claim], [Tested], [A real test result exists and a record references it], [Approved], [An authorized stakeholder accepted the claim and the record exists], [Proposed], [A plan states the claim without approval or built evidence], [Assumption], [Writers use the claim provisionally pending confirmation], [Unknown], [The evidence does not establish the claim], [Contradictory], [Sources disagree and writers preserve both positions])
]

== Sources and freeze rule

Legacy locker code counts as evidence. Each dated snapshot supports Implemented at its own date, and module files record the lineage and date beside every evidence label. The frozen planning set counts as the source baseline. Writers restated from frozen copies, preserved every source ID, and route changes through change requests and the contradiction log in `10-maintenance/`. The archives were removed after restatement; the source freeze manifest is the permanent record and writers edit no frozen baseline file.

== Traceability and status note

Writers trace each requirement from its frozen source label in the SRS to its module file, its story ID, and its test hook in the #link("01-requirements/traceability-matrix.md")[traceability matrix]. Module files add legacy evidence lineage labels. Writers mark unsupported claims Assumption or Unknown and conflicts Contradictory.

// === GENERATED:NUMBERING:START ===
== Canonical LockSys folder numbering (correct numbering register)

Canonical display numbering. Folder paths on disk are unchanged, so every existing Markdown link and tool path keeps resolving; the numbers in this register are the correct numbering to cite. Duplicate and missing numbers are resolved here (tier-00 foundations 00.1/00.2; unnumbered asset folders take canonical 06-09; LockSys modules take 05.12).

#text(size: 8.5pt)[
#table(columns: 3, table.header([*Canonical*], [*Folder*], [*Role*]), [05.00], [00-governance/], [Charter, glossary, plans, canonical decision log], [05.01], [01-requirements/], [SRS (90 FR), PRD, use cases, traceability matrix], [05.02], [02-planning/], [Roadmap, epics, release plan, risk register], [05.03], [03-architecture/], [SAD, data model, security plan, ADR index], [05.04], [04-design/], [Design tokens, screens reference, UX flows], [05.05], [05-development/], [API contracts, module guides], [05.06], [06-verification/], [Test strategy and test plans], [05.07], [07-release/], [Release notes and release plan], [05.08], [08-operations/], [Runbook, support process], [05.09], [09-user/], [Tenant admin guide, user guide], [05.10], [10-maintenance/], [Contradiction log C-01..C-71, gaps, inventory, freeze manifest], [05.11], [11-end-to-end-system-design/], [End-to-end design set 01-12 plus index], [05.12], [modules/], [15 module files (canonical 05.12; path has no number)])
]

// === GENERATED:NUMBERING:END ===
