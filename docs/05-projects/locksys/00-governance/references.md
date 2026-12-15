# References: LockSys

Status: Standards act as engineering references and verification criteria. Listing a standard claims no adoption, conformance, certification, or legal applicability. Writers verify each edition claim against the publisher before they assert it. The framework standards register in `docs/00-framework/standards-register.md` governs standards claims for this documentation set. Restatement source: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/references.md`.

## Project sources

Writers point each source at the replacement document in this set where one exists, and at the frozen ideals path for substance that stays only in the baseline.

| Source | Replacement in this set | Frozen ideals source |
|---|---|---|
| Project charter | [project-charter.md](project-charter.md) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/project-charter.md` |
| Glossary | [glossary.md](glossary.md) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/glossary.md` |
| Development plan | [development-plan.md](development-plan.md) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/development-plan.md` |
| Documentation plan | [documentation-plan.md](documentation-plan.md) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/00-governance/documentation-plan.md` |
| SRS | [srs.md](../01-requirements/srs.md) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` and the FR files under `functional/` |
| PRD | [prd.md](../01-requirements/prd.md) | `ideals/ReSys.AnyLock/bmad-output/prd.md` |
| Use cases | [use-cases.md](../01-requirements/use-cases.md) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/` |
| Traceability | [traceability-matrix.md](../01-requirements/traceability-matrix.md) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/requirements-traceability.md` |
| Epics and stories | [epics.md](../02-planning/epics.md) | `ideals/ReSys.AnyLock/bmad-output/epics.md` and `ideals/ReSys.AnyLock/bmad-output/stories/` |
| Roadmap | [roadmap.md](../02-planning/roadmap.md) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/02-planning/delivery-roadmap.md` and `ideals/ReSys.AnyLock/bmad-output/sprint-status.yaml` |
| Project context | Cited inline in the charter and PRD | `ideals/ReSys.AnyLock/bmad-output/project-context.md` |
| SPEC | Cited inline in the charter and PRD | `ideals/ReSys.AnyLock/bmad-output/SPEC.md` |
| Product brief, PRFAQ, research | Cited inline in the PRD | `ideals/ReSys.AnyLock/bmad-output/product-brief.md`, `prfaq.md`, `research-report.md` |
| Architecture | SAD and ADRs in `03-architecture/` (later task) | `ideals/ReSys.AnyLock/bmad-output/architecture.md` |
| Design and experience | `04-design/` (later task) in this set | `ideals/ReSys.AnyLock/bmad-output/DESIGN.md` and `EXPERIENCE.md` |
| Module plans | `modules/` files (module task) in this set | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/` |
| Documentation method guides | Framework documents in `docs/00-framework/` | `ideals/ReSys.AnyLock/spe.md` and `specv2.md` (subordinate sources) |
| Requirement inventory and contradictions | `10-maintenance/requirement-inventory.md` and `10-maintenance/contradiction-log.md` | Derived from the frozen sources at freeze time |

## Engineering standards

Writers take this table from the v2 references and the framework standards register. Writers re-verify edition and currency statements against the publisher before any document asserts them. Writers state no clause number without a cited official page.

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
| Accessibility | WCAG and jurisdictional rules | Web UI and, separately, physical locker operation |
| Risk management | ISO/IEC/IEEE 16085:2021 | Risk register format in [risk-register.md](../02-planning/risk-register.md) |
| System lifecycle | ISO/IEC/IEEE 15288 | System context and verification and validation split |

## Compliance frameworks

GDPR, HIPAA, PCI-DSS, FedRAMP, CJIS, SOC 2, ISO 27001, FERPA, ADA, PDPA, and UL 294 appear in the sources. Writers treat applicability for each framework as Unknown until a framework-by-framework assessment records the data processed, the roles, the jurisdiction, and the evidence. SOC 2 Type II and ISO 27001 appear as Certified targets in NFR-037 and NFR-038. Certification is an external audit outcome. No document in this set delivers certification.

## Citation rules

- Writers cite a repository path for project facts and a publisher page for standards or law.
- Writers quote no more than needed and copy no standards text.
- Writers record the access date where a claim depends on a standard current edition.
- Third-party statistics in the SPEC and research report stay Unknown until writers trace them to a source.
- Where this set and a frozen source disagree, the frozen source wins for restated content and the difference goes to `10-maintenance/contradiction-log.md`.

## Traceability and status note

Writers trace each replacement document to its frozen source in the table above. Writers mark the references list Verified only where each path resolves.
