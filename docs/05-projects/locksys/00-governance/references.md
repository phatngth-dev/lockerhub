# References: LockSys

Status: Standards act as engineering references and verification criteria here. Listing a standard claims no adoption, conformance, certification, or legal applicability. Verify each edition claim against the publisher before you assert the claim. The framework [standards register](../../../00-framework/standards-register.md) governs standards claims for this set.

Provenance: full source paths and freeze details sit in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md).

## Project sources

Point each source at the replacement document in this set where a replacement exists. Use the source label column for material with a home in the frozen baseline. Open the freeze manifest for full paths.

| Source | Replacement in this set | Source label |
|---|---|---|
| Project charter | [project-charter.md](project-charter.md) | v2 project charter |
| Glossary | [glossary.md](glossary.md) | v2 glossary |
| Development plan | [development-plan.md](development-plan.md) | v2 development plan |
| Documentation plan | [documentation-plan.md](documentation-plan.md) | v2 documentation plan |
| SRS | [srs.md](../01-requirements/srs.md) | v2 SRS and FR files |
| PRD | [prd.md](../01-requirements/prd.md) | BMAD PRD |
| Use cases | [use-cases.md](../01-requirements/use-cases.md) | v2 use cases |
| Traceability | [traceability-matrix.md](../01-requirements/traceability-matrix.md) | v2 requirements traceability |
| Epics and stories | [epics.md](../02-planning/epics.md) | BMAD epics and story files |
| Roadmap | [roadmap.md](../02-planning/roadmap.md) | v2 delivery roadmap and BMAD sprint status list |
| Project context | Cited inline in the charter and PRD | BMAD project context |
| SPEC | Cited inline in the charter and PRD | SPEC |
| Product brief, PRFAQ, research | Cited inline in the PRD | BMAD product brief, PRFAQ, and research report |
| Architecture | SAD and ADRs in [03-architecture/](../03-architecture/) (later task) | BMAD architecture |
| Design and experience | [04-design/](../../../../design/docs/) (later task) in this set | BMAD design and experience documents |
| Module plans | [modules/](../modules/) files (module task) in this set | platform plan module documents |
| Documentation method guides | Framework documents in [docs/00-framework/](../../../00-framework/) | SPE and Spec v2 method guides (subordinate sources) |
| Requirement inventory and contradictions | [requirement-inventory.md](../10-maintenance/requirement-inventory.md) and [contradiction-log.md](../10-maintenance/contradiction-log.md) | Derived from frozen sources at freeze time |

## Engineering standards

This table draws on the v2 references and the framework standards register. Re-verify edition and currency statements against the publisher before any document asserts the statements. State no clause number without a cited official page.

| Area | Reference | Use here |
|---|---|---|
| Lifecycle | ISO/IEC/IEEE 12207 | Lifecycle governance vocabulary |
| Requirements | ISO/IEC/IEEE 29148:2018 | SRS layout, traceability, and acceptance criteria |
| Architecture description | ISO/IEC/IEEE 42010:2022 | Stakeholders, concerns, views, and decisions |
| Documentation | ISO/IEC/IEEE 15289:2019 | Information items |
| Quality model | ISO/IEC 25010:2023 | Quality attribute vocabulary |
| Testing | ISO/IEC/IEEE 29119 series | Test documentation |
| Security management | ISO/IEC 27001:2022 | Governance reference |
| Secure development | NIST SSDF and ISO/IEC/IEEE 32675 | DevSecOps practices |
| Application security | OWASP ASVS | Verification checklist |
| User documentation | ISO/IEC/IEEE 26514:2022 | Guide structure |
| Accessibility | WCAG and jurisdictional rules | Web UI and, in parallel, physical locker operation |
| Risk management | ISO/IEC/IEEE 16085:2021 | Risk register format in [risk-register.md](../02-planning/risk-register.md) |
| System lifecycle | ISO/IEC/IEEE 15288 | System context and verification and validation split |

## Compliance frameworks

GDPR, HIPAA, PCI-DSS, FedRAMP, CJIS, SOC 2, ISO 27001, FERPA, ADA, PDPA, and UL 294 appear in the sources. Treat applicability for each framework as Unknown until a framework-by-framework assessment records the data processed, the roles, the jurisdiction, and the evidence. SOC 2 Type II and ISO 27001 appear as Certified targets in NFR-037 and NFR-038. An external audit grants certification. No document in this set delivers certification.

## Citation rules

- Cite a repository path for project facts and a publisher page for standards or law.
- Quote no more than needed and copy no standards text.
- Record the access date where a claim depends on a standard current edition.
- Hold third-party statistics in SPEC and the research report at Unknown until you trace each figure to a source.
- Freeze-manifest sources win for restated content where this set and a frozen source disagree. Record each difference in the [contradiction log](../10-maintenance/contradiction-log.md).

## Traceability and status note

Trace each replacement document to its source label in the table above. Mark this references list Verified where each path resolves.
