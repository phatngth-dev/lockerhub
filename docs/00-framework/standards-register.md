# Standards Register

Status: Verified against publisher pages retrieved on 2026-12-15.
Rule: a row states one clause-free scope sentence only. The register cites no clause numbers. Teams cite the publisher URL and retrieval date beside any standards claim in a project document.

## Register

| standard | publisher URL | retrieved | source type | claims used | governing templates |
|---|---|---|---|---|---|
| ISO/IEC/IEEE 12207:2017 | https://www.iso.org/standard/63712.html | 2026-12-15 | official publisher page | The project draws software life cycle process scope including life cycle stages, process ownership, and role assignments. | `00-framework/lifecycle-and-roles.md`; lifecycle stages, process ownership, role assignments |
| ISO/IEC/IEEE 15288 | https://www.iso.org/standard/63711.html | 2026-12-15 | official publisher page (edition mismatch disclosed) | The ISO page lists the 2015 edition and IEEE 15288-2023 exists; the project notes both editions and draws system life cycle scope covering system context, stakeholder needs, and the verification and validation split. | `00-framework/lifecycle-and-roles.md`; system context, stakeholder needs, verification and validation split |
| ISO/IEC/IEEE 29148:2018 | https://www.iso.org/standard/72089.html | 2026-12-15 | official publisher page | The project draws requirements engineering scope covering SRS structure, requirement quality rules, and traceability. | `02-templates/srs.md`, `02-templates/traceability-matrix.md`; SRS structure, requirement quality rules, traceability |
| ISO/IEC/IEEE 42010:2022 | https://www.iso.org/standard/74393.html | 2026-12-15 | official publisher page | The project draws architecture description scope covering the architecture description framework, views, and ADRs. | `02-templates/sad.md`, `02-templates/adr.md`, `02-templates/data-model.md`; architecture description framework, views, ADRs |
| ISO/IEC 25010:2023 | https://www.iso.org/standard/78176.html | 2026-12-15 | official publisher page | The project draws product quality model scope covering the quality characteristics teams use in requirements and test plans. | `02-templates/srs.md`, `02-templates/test-plan.md`; quality characteristics in requirements and test plans |
| ISO/IEC/IEEE 16085:2021 | https://www.iso.org/standard/74371.html | 2026-12-15 | official publisher page | The project draws risk management scope covering the risk register format and review cadence. | `02-templates/risk-register.md`; risk register format and review cadence |
| ISO/IEC 27001:2022 | https://www.iso.org/standard/27001 | 2026-12-15 | official publisher page | The project draws information security management scope covering security plan structure and control ownership. | `02-templates/security-plan.md`; security plan structure, control ownership |
| ISO 9241-210:2019 | https://www.iso.org/standard/77520.html | 2026-12-15 | official publisher page | The project draws human-centred design scope covering UX research and usability evaluation steps. | `02-templates/ux-research-plan.md`; UX research and usability evaluation steps |
| WCAG 2.2 | https://www.w3.org/TR/WCAG22/ | 2026-12-15 | official publisher page | The project draws web accessibility scope covering accessibility requirements and checks for every user interface. | `02-templates/ux-research-plan.md` and every user interface template; accessibility requirements and checks |
| IEEE 1016-2009 | https://standards.ieee.org/standard/1016-2009.html | 2026-12-15 | official publisher page | The project draws software design description scope covering design document structure for projects that need a formal SDD. | `02-templates/sad.md`; design document structure where a formal SDD is needed |
| ISO/IEC/IEEE 15289 | https://www.iso.org/standard/71950.html | 2026-12-15 | official publisher page (edition mismatch disclosed) | The ISO page lists the 2017 edition and the 2019(E) edition exists per preview; the project notes both and draws documentation processes and products scope covering document types, naming, review, and approval records. | `00-framework/document-control.md`; document types, naming, review and approval records |
| ISO/IEC/IEEE 29119 series | https://www.iso.org/standard/81291.html | 2026-12-15 | official publisher page | The project draws test documentation scope covering the test plan and test strategy templates for the series. | `02-templates/test-plan.md`, `02-templates/test-strategy.md`; test plan and test strategy templates |
| ISO/IEC/IEEE 26514:2022 | https://www.iso.org/standard/77451.html | 2026-12-15 | official publisher page | The project draws user documentation scope covering the user guide and admin guide templates. | `02-templates/user-guide.md`, `02-templates/admin-guide.md`; user guide and admin guide templates |

## Edition notes

- 15288: the ISO publisher page lists the 2015 edition. IEEE 15288-2023 exists. Teams cite both facts and name the edition a document relies on.
- 15289: the ISO publisher page lists the 2017 edition. The 2019(E) edition duties exist per preview. Teams cite both facts and claim no clause content from memory.

## Overlap rules

Teams apply one governing standard per document type:

- Test documents follow 29119.
- User guides follow 26514.
- Document management follows 15289.
- Requirements follow 29148.

Teams record the governing standard and register row in each framework document.

## Reconciliation with frozen archive `references.md`

The frozen archive v2 `references.md` file already names 15289 for documentation and information items, the 29119 series for test documentation, and 26514:2022 for user guide structure. The register keeps all three entries, confirms each entry against the publisher page listed in the table, and applies the overlap rules in this file where the scope of two standards touches one template.
