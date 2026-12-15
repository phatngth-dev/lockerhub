# Requirement Inventory — LockSys (ideals sources)

One row per ID found by script extraction. FR detail and story text come from BMAD output; v2 FR pages restate them and supply the FR-to-story planning trace used in the `story ID if any` column. Module boundaries follow the ways-of-work catalog per design spec Section 10 precedence; BMAD epic titles name the same 15 modules in the epic and story tables.

Counts: 90 FRs (FR-001–FR-090), 38 unique NFR IDs (NFR-001–NFR-038; the PRD table carries 39 rows because NFR-016 appears twice — see `contradiction-log.md` C-04), 15 epics, 91 stories (90 `backlog`, story 1.1 `ready-for-dev` in its story file), 91 use cases (UC-1.1–UC-15.6), 12 actors (ACT-01–ACT-12, v2-added identifiers).

## Functional requirements (FR)

| requirement ID | module | ideals source path | story ID if any |
|---|---|---|---|
| FR-001 | Multi-Tenant Provisioning & Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-001.md` | — |
| FR-002 | Multi-Tenant Provisioning & Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-002.md` | 1.2, 12.1 |
| FR-003 | Multi-Tenant Provisioning & Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-003.md` | 1.3 |
| FR-004 | Multi-Tenant Provisioning & Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-004.md` | 1.4 |
| FR-005 | Multi-Tenant Provisioning & Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-005.md` | 1.5 |
| FR-006 | Multi-Tenant Provisioning & Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-006.md` | 1.6 |
| FR-007 | Multi-Tenant Provisioning & Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-007.md` | 1.7 |
| FR-008 | Facility Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-008.md` | — |
| FR-009 | Facility Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-009.md` | 2.5 |
| FR-010 | Facility Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-010.md` | — |
| FR-011 | Facility Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-011.md` | 2.4 |
| FR-012 | Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-012.md` | 3.1, 5.2 |
| FR-013 | Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-013.md` | 3.2, 6.2 |
| FR-014 | Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-014.md` | 3.3 |
| FR-015 | Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-015.md` | 3.4 |
| FR-016 | Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-016.md` | 3.5 |
| FR-017 | Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-017.md` | 3.6 |
| FR-018 | Access & Credentials | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-018.md` | 4.1, 5.3 |
| FR-019 | Access & Credentials | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-019.md` | 4.2, 5.3 |
| FR-020 | Access & Credentials | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-020.md` | 4.3 |
| FR-021 | Access & Credentials | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-021.md` | 4.4 |
| FR-022 | Access & Credentials | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-022.md` | 4.5, 5.3 |
| FR-023 | Access & Credentials | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-023.md` | 4.6 |
| FR-024 | Access & Credentials | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-024.md` | 4.6, 4.7 |
| FR-025 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-025.md` | — |
| FR-026 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-026.md` | 5.2 |
| FR-027 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-027.md` | 5.3 |
| FR-028 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-028.md` | 5.1, 5.2, 5.4, 5.5 |
| FR-029 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-029.md` | 5.5 |
| FR-030 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-030.md` | 5.6 |
| FR-031 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-031.md` | 6.1 |
| FR-032 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-032.md` | 6.2 |
| FR-033 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-033.md` | 6.3 |
| FR-034 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-034.md` | 6.4 |
| FR-035 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-035.md` | 6.5 |
| FR-036 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-036.md` | 6.6 |
| FR-037 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-037.md` | 7.1 |
| FR-038 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-038.md` | 7.2 |
| FR-039 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-039.md` | 7.3, 7.4 |
| FR-040 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-040.md` | 7.4 |
| FR-041 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-041.md` | 7.5 |
| FR-042 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-042.md` | 7.1, 7.2, 7.6 |
| FR-043 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-043.md` | — |
| FR-044 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-044.md` | 8.2 |
| FR-045 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-045.md` | 8.3 |
| FR-046 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-046.md` | 8.4 |
| FR-047 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-047.md` | 8.5 |
| FR-048 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-048.md` | 8.6 |
| FR-049 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-049.md` | 9.1 |
| FR-050 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-050.md` | 9.2 |
| FR-051 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-051.md` | 9.3 |
| FR-052 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-052.md` | 9.4 |
| FR-053 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-053.md` | 9.5 |
| FR-054 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-054.md` | 9.6 |
| FR-055 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-055.md` | 10.1 |
| FR-056 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-056.md` | 10.2 |
| FR-057 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-057.md` | 10.3, 10.4 |
| FR-058 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-058.md` | 10.4 |
| FR-059 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-059.md` | 10.5 |
| FR-060 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-060.md` | 10.6 |
| FR-061 | Maintenance Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-061.md` | 6.3, 11.1 |
| FR-062 | Maintenance Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-062.md` | 11.2 |
| FR-063 | Maintenance Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-063.md` | 11.3 |
| FR-064 | Maintenance Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-064.md` | 11.4 |
| FR-065 | Maintenance Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-065.md` | 11.5 |
| FR-066 | Maintenance Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-066.md` | 6.5, 11.6 |
| FR-067 | Notification Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-067.md` | 12.1 |
| FR-068 | Notification Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-068.md` | 12.2 |
| FR-069 | Notification Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-069.md` | 12.3 |
| FR-070 | Notification Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-070.md` | 12.4 |
| FR-071 | Notification Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-071.md` | 12.5 |
| FR-072 | Notification Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-072.md` | 12.1, 12.6 |
| FR-073 | Identity & Users | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-073.md` | 13.1 |
| FR-074 | Identity & Users | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-074.md` | 13.2 |
| FR-075 | Identity & Users | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-075.md` | 13.3 |
| FR-076 | Identity & Users | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-076.md` | 13.4 |
| FR-077 | Identity & Users | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-077.md` | 13.5 |
| FR-078 | Identity & Users | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-078.md` | 13.6 |
| FR-079 | Integrations Hub | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-079.md` | — |
| FR-080 | Integrations Hub | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-080.md` | — |
| FR-081 | Integrations Hub | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-081.md` | — |
| FR-082 | Integrations Hub | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-082.md` | — |
| FR-083 | Integrations Hub | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-083.md` | — |
| FR-084 | Integrations Hub | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-084.md` | — |
| FR-085 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-085.md` | 15.1 |
| FR-086 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-086.md` | 15.2 |
| FR-087 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-087.md` | 15.3 |
| FR-088 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-088.md` | 15.4 |
| FR-089 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-089.md` | 15.5 |
| FR-090 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-090.md` | 15.6 |

FRs with no story in their planning trace: FR-001, FR-008, FR-010, FR-025, FR-043, FR-079, FR-080, FR-081, FR-082, FR-083, FR-084. Cross-check: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/10-maintenance/documentation-readiness-review.md` DR-008 lists the same 11 FRs.

## Non-functional requirements (NFR)

Source path names the PRD, which owns NFR text. The story column lists epics whose in-scope list cites the NFR in `epics.md`. NFR-016 carries two PRD rows (tenant capacity; device capacity) under one ID.

| requirement ID | module | ideals source path | story ID if any |
|---|---|---|---|
| NFR-001 | Performance — Dashboard load time | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 2 |
| NFR-002 | Performance — MQTT ingestion throughput | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 2 |
| NFR-003 | Performance — Credential validation | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 4 |
| NFR-004 | Performance — Biometric validation | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 4 |
| NFR-005 | Performance — Assignment engine response | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 3 |
| NFR-006 | Performance — Telemetry query latency | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 2 |
| NFR-007 | Performance — WebSocket concurrent users | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-008 | Performance — RLS overhead | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-009 | Security — Data encryption at rest | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-010 | Security — Data encryption in transit | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-011 | Security — Authentication | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 4, Epic 13 |
| NFR-012 | Security — Authorization | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 4, Epic 13 |
| NFR-013 | Security — Audit logging | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-014 | Security — Penetration testing | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-015 | Security — Vulnerability scanning | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-016 | Tenant capacity; device capacity (second PRD row under same ID) | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 1 |
| NFR-017 | Scalability — Storage scalability | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-018 | Scalability — Horizontal scaling | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-019 | Reliability — Platform uptime | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-020 | Reliability — Data durability | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-021 | Reliability — Backup frequency | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-022 | Reliability — Disaster recovery | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-023 | Reliability — Failover | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-024 | Usability — WCAG compliance | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-025 | Usability — Mobile responsiveness | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-026 | Usability — Browser support | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-027 | Usability — Keyboard navigation | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-028 | Maintainability — Code coverage | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-029 | Maintainability — Code review | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-030 | Maintainability — Documentation | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-031 | Maintainability — Monitoring | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-032 | Compliance — GDPR compliance | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 1 |
| NFR-033 | Compliance — HIPAA compliance | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-034 | Compliance — PCI-DSS compliance | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 7 |
| NFR-035 | Compliance — FedRAMP compliance | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 10 |
| NFR-036 | Compliance — CJIS compliance | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |
| NFR-037 | Compliance — SOC 2 Type II | `ideals/ReSys.AnyLock/bmad-output/prd.md` | Epic 7 |
| NFR-038 | Compliance — ISO 27001 | `ideals/ReSys.AnyLock/bmad-output/prd.md` | — |

## Epics

| requirement ID | module | ideals source path | story ID if any |
|---|---|---|---|
| Epic 1 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 1.1–1.7 (7 stories) |
| Epic 2 | Facility & Locker Management | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 2.1–2.5 (5 stories) |
| Epic 3 | Locker Assignment Engine | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 3.1–3.6 (6 stories) |
| Epic 4 | Access Control & Authentication | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 4.1–4.7 (7 stories) |
| Epic 5 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 5.1–5.6 (6 stories) |
| Epic 6 | IT Asset Management | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 6.1–6.6 (6 stories) |
| Epic 7 | Evidence Management | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 7.1–7.6 (6 stories) |
| Epic 8 | Key Management | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 8.1–8.6 (6 stories) |
| Epic 9 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 9.1–9.6 (6 stories) |
| Epic 10 | Billing & Payments | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 10.1–10.6 (6 stories) |
| Epic 11 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 11.1–11.6 (6 stories) |
| Epic 12 | Notifications & Messaging | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 12.1–12.6 (6 stories) |
| Epic 13 | Identity & Access Management | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 13.1–13.6 (6 stories) |
| Epic 14 | Integrations & Webhooks | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 14.1–14.6 (6 stories) |
| Epic 15 | Pricing & Plans | `ideals/ReSys.AnyLock/bmad-output/epics.md` | 15.1–15.6 (6 stories) |

## Stories

| requirement ID | module | ideals source path | story ID if any |
|---|---|---|---|
| 1.1 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/bmad-output/stories/1.1.create-tenant.story.md` | 1.1 |
| 1.2 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/bmad-output/stories/1.2.white-label-branding.story.md` | 1.2 |
| 1.3 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/bmad-output/stories/1.3.feature-flags.story.md` | 1.3 |
| 1.4 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/bmad-output/stories/1.4.sla-config.story.md` | 1.4 |
| 1.5 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/bmad-output/stories/1.5.tenant-suspension.story.md` | 1.5 |
| 1.6 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/bmad-output/stories/1.6.data-export.story.md` | 1.6 |
| 1.7 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/bmad-output/stories/1.7.tenant-deletion.story.md` | 1.7 |
| 10.1 | Billing & Payments | `ideals/ReSys.AnyLock/bmad-output/stories/10.1.payment-methods.story.md` | 10.1 |
| 10.2 | Billing & Payments | `ideals/ReSys.AnyLock/bmad-output/stories/10.2.invoice-generation.story.md` | 10.2 |
| 10.3 | Billing & Payments | `ideals/ReSys.AnyLock/bmad-output/stories/10.3.payment-processing.story.md` | 10.3 |
| 10.4 | Billing & Payments | `ideals/ReSys.AnyLock/bmad-output/stories/10.4.subscription-billing.story.md` | 10.4 |
| 10.5 | Billing & Payments | `ideals/ReSys.AnyLock/bmad-output/stories/10.5.usage-billing.story.md` | 10.5 |
| 10.6 | Billing & Payments | `ideals/ReSys.AnyLock/bmad-output/stories/10.6.revenue-reporting.story.md` | 10.6 |
| 11.1 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/bmad-output/stories/11.1.work-orders.story.md` | 11.1 |
| 11.2 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/bmad-output/stories/11.2.technician-assignment.story.md` | 11.2 |
| 11.3 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/bmad-output/stories/11.3.maintenance-scheduling.story.md` | 11.3 |
| 11.4 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/bmad-output/stories/11.4.parts-inventory.story.md` | 11.4 |
| 11.5 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/bmad-output/stories/11.5.maintenance-history.story.md` | 11.5 |
| 11.6 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/bmad-output/stories/11.6.preventive-maintenance.story.md` | 11.6 |
| 12.1 | Notifications & Messaging | `ideals/ReSys.AnyLock/bmad-output/stories/12.1.email-notifications.story.md` | 12.1 |
| 12.2 | Notifications & Messaging | `ideals/ReSys.AnyLock/bmad-output/stories/12.2.sms-notifications.story.md` | 12.2 |
| 12.3 | Notifications & Messaging | `ideals/ReSys.AnyLock/bmad-output/stories/12.3.push-notifications.story.md` | 12.3 |
| 12.4 | Notifications & Messaging | `ideals/ReSys.AnyLock/bmad-output/stories/12.4.webhook-notifications.story.md` | 12.4 |
| 12.5 | Notifications & Messaging | `ideals/ReSys.AnyLock/bmad-output/stories/12.5.in-app-notifications.story.md` | 12.5 |
| 12.6 | Notifications & Messaging | `ideals/ReSys.AnyLock/bmad-output/stories/12.6.template-management.story.md` | 12.6 |
| 13.1 | Identity & Access Management | `ideals/ReSys.AnyLock/bmad-output/stories/13.1.user-registration.story.md` | 13.1 |
| 13.2 | Identity & Access Management | `ideals/ReSys.AnyLock/bmad-output/stories/13.2.user-authentication.story.md` | 13.2 |
| 13.3 | Identity & Access Management | `ideals/ReSys.AnyLock/bmad-output/stories/13.3.profile-management.story.md` | 13.3 |
| 13.4 | Identity & Access Management | `ideals/ReSys.AnyLock/bmad-output/stories/13.4.role-management.story.md` | 13.4 |
| 13.5 | Identity & Access Management | `ideals/ReSys.AnyLock/bmad-output/stories/13.5.mfa.story.md` | 13.5 |
| 13.6 | Identity & Access Management | `ideals/ReSys.AnyLock/bmad-output/stories/13.6.sso-integration.story.md` | 13.6 |
| 14.1 | Integrations & Webhooks | `ideals/ReSys.AnyLock/bmad-output/stories/14.1.webhook-management.story.md` | 14.1 |
| 14.2 | Integrations & Webhooks | `ideals/ReSys.AnyLock/bmad-output/stories/14.2.api-key-management.story.md` | 14.2 |
| 14.3 | Integrations & Webhooks | `ideals/ReSys.AnyLock/bmad-output/stories/14.3.zapier-integration.story.md` | 14.3 |
| 14.4 | Integrations & Webhooks | `ideals/ReSys.AnyLock/bmad-output/stories/14.4.erp-integration.story.md` | 14.4 |
| 14.5 | Integrations & Webhooks | `ideals/ReSys.AnyLock/bmad-output/stories/14.5.health-monitoring.story.md` | 14.5 |
| 14.6 | Integrations & Webhooks | `ideals/ReSys.AnyLock/bmad-output/stories/14.6.rate-limiting.story.md` | 14.6 |
| 15.1 | Pricing & Plans | `ideals/ReSys.AnyLock/bmad-output/stories/15.1.plan-definition.story.md` | 15.1 |
| 15.2 | Pricing & Plans | `ideals/ReSys.AnyLock/bmad-output/stories/15.2.pricing-models.story.md` | 15.2 |
| 15.3 | Pricing & Plans | `ideals/ReSys.AnyLock/bmad-output/stories/15.3.discount-management.story.md` | 15.3 |
| 15.4 | Pricing & Plans | `ideals/ReSys.AnyLock/bmad-output/stories/15.4.plan-comparison.story.md` | 15.4 |
| 15.5 | Pricing & Plans | `ideals/ReSys.AnyLock/bmad-output/stories/15.5.plan-templates.story.md` | 15.5 |
| 15.6 | Pricing & Plans | `ideals/ReSys.AnyLock/bmad-output/stories/15.6.pricing-analytics.story.md` | 15.6 |
| 2.1 | Facility & Locker Management | `ideals/ReSys.AnyLock/bmad-output/stories/2.1.facility-hierarchy.story.md` | 2.1 |
| 2.2 | Facility & Locker Management | `ideals/ReSys.AnyLock/bmad-output/stories/2.2.real-time-dashboard.story.md` | 2.2 |
| 2.3 | Facility & Locker Management | `ideals/ReSys.AnyLock/bmad-output/stories/2.3.mqtt-telemetry.story.md` | 2.3 |
| 2.4 | Facility & Locker Management | `ideals/ReSys.AnyLock/bmad-output/stories/2.4.ada-compliance.story.md` | 2.4 |
| 2.5 | Facility & Locker Management | `ideals/ReSys.AnyLock/bmad-output/stories/2.5.device-health.story.md` | 2.5 |
| 3.1 | Locker Assignment Engine | `ideals/ReSys.AnyLock/bmad-output/stories/3.1.size-based-assign.story.md` | 3.1 |
| 3.2 | Locker Assignment Engine | `ideals/ReSys.AnyLock/bmad-output/stories/3.2.charging-assign.story.md` | 3.2 |
| 3.3 | Locker Assignment Engine | `ideals/ReSys.AnyLock/bmad-output/stories/3.3.security-assign.story.md` | 3.3 |
| 3.4 | Locker Assignment Engine | `ideals/ReSys.AnyLock/bmad-output/stories/3.4.subscription-assign.story.md` | 3.4 |
| 3.5 | Locker Assignment Engine | `ideals/ReSys.AnyLock/bmad-output/stories/3.5.day-use-assign.story.md` | 3.5 |
| 3.6 | Locker Assignment Engine | `ideals/ReSys.AnyLock/bmad-output/stories/3.6.manual-override.story.md` | 3.6 |
| 4.1 | Access Control & Authentication | `ideals/ReSys.AnyLock/bmad-output/stories/4.1.pin-validation.story.md` | 4.1 |
| 4.2 | Access Control & Authentication | `ideals/ReSys.AnyLock/bmad-output/stories/4.2.qr-validation.story.md` | 4.2 |
| 4.3 | Access Control & Authentication | `ideals/ReSys.AnyLock/bmad-output/stories/4.3.rfid-validation.story.md` | 4.3 |
| 4.4 | Access Control & Authentication | `ideals/ReSys.AnyLock/bmad-output/stories/4.4.biometric-validation.story.md` | 4.4 |
| 4.5 | Access Control & Authentication | `ideals/ReSys.AnyLock/bmad-output/stories/4.5.brute-force-protection.story.md` | 4.5 |
| 4.6 | Access Control & Authentication | `ideals/ReSys.AnyLock/bmad-output/stories/4.6.guest-access.story.md` | 4.6 |
| 4.7 | Access Control & Authentication | `ideals/ReSys.AnyLock/bmad-output/stories/4.7.credential-revocation.story.md` | 4.7 |
| 5.1 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/bmad-output/stories/5.1.parcel-preregister.story.md` | 5.1 |
| 5.2 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/bmad-output/stories/5.2.courier-deposit.story.md` | 5.2 |
| 5.3 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/bmad-output/stories/5.3.customer-pickup.story.md` | 5.3 |
| 5.4 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/bmad-output/stories/5.4.overdue-management.story.md` | 5.4 |
| 5.5 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/bmad-output/stories/5.5.return-to-sender.story.md` | 5.5 |
| 5.6 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/bmad-output/stories/5.6.damage-claims.story.md` | 5.6 |
| 6.1 | IT Asset Management | `ideals/ReSys.AnyLock/bmad-output/stories/6.1.asset-registration.story.md` | 6.1 |
| 6.2 | IT Asset Management | `ideals/ReSys.AnyLock/bmad-output/stories/6.2.asset-checkout.story.md` | 6.2 |
| 6.3 | IT Asset Management | `ideals/ReSys.AnyLock/bmad-output/stories/6.3.asset-checkin.story.md` | 6.3 |
| 6.4 | IT Asset Management | `ideals/ReSys.AnyLock/bmad-output/stories/6.4.charging-monitor.story.md` | 6.4 |
| 6.5 | IT Asset Management | `ideals/ReSys.AnyLock/bmad-output/stories/6.5.preventive-maintenance.story.md` | 6.5 |
| 6.6 | IT Asset Management | `ideals/ReSys.AnyLock/bmad-output/stories/6.6.mdm-integration.story.md` | 6.6 |
| 7.1 | Evidence Management | `ideals/ReSys.AnyLock/bmad-output/stories/7.1.evidence-registration.story.md` | 7.1 |
| 7.2 | Evidence Management | `ideals/ReSys.AnyLock/bmad-output/stories/7.2.chain-of-custody.story.md` | 7.2 |
| 7.3 | Evidence Management | `ideals/ReSys.AnyLock/bmad-output/stories/7.3.evidence-access-control.story.md` | 7.3 |
| 7.4 | Evidence Management | `ideals/ReSys.AnyLock/bmad-output/stories/7.4.evidence-export.story.md` | 7.4 |
| 7.5 | Evidence Management | `ideals/ReSys.AnyLock/bmad-output/stories/7.5.retention-management.story.md` | 7.5 |
| 7.6 | Evidence Management | `ideals/ReSys.AnyLock/bmad-output/stories/7.6.immutable-audit.story.md` | 7.6 |
| 8.1 | Key Management | `ideals/ReSys.AnyLock/bmad-output/stories/8.1.key-registration.story.md` | 8.1 |
| 8.2 | Key Management | `ideals/ReSys.AnyLock/bmad-output/stories/8.2.key-checkout.story.md` | 8.2 |
| 8.3 | Key Management | `ideals/ReSys.AnyLock/bmad-output/stories/8.3.key-return.story.md` | 8.3 |
| 8.4 | Key Management | `ideals/ReSys.AnyLock/bmad-output/stories/8.4.access-scheduling.story.md` | 8.4 |
| 8.5 | Key Management | `ideals/ReSys.AnyLock/bmad-output/stories/8.5.bulk-checkout.story.md` | 8.5 |
| 8.6 | Key Management | `ideals/ReSys.AnyLock/bmad-output/stories/8.6.key-tracking.story.md` | 8.6 |
| 9.1 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/bmad-output/stories/9.1.plan-management.story.md` | 9.1 |
| 9.2 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/bmad-output/stories/9.2.subscription-activation.story.md` | 9.2 |
| 9.3 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/bmad-output/stories/9.3.usage-metering.story.md` | 9.3 |
| 9.4 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/bmad-output/stories/9.4.plan-upgrade-downgrade.story.md` | 9.4 |
| 9.5 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/bmad-output/stories/9.5.cancellation.story.md` | 9.5 |
| 9.6 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/bmad-output/stories/9.6.renewals.story.md` | 9.6 |

`epics.md` lists all 91 stories as `backlog`; story file 1.1 alone states `ready-for-dev`. See C-11 in `contradiction-log.md`.

## Use cases (v2)

| requirement ID | module | ideals source path | story ID if any |
|---|---|---|---|
| UC-1.1 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.1.md` | 1.1 |
| UC-1.2 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.2.md` | 1.2 |
| UC-1.3 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.3.md` | 1.3 |
| UC-1.4 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.4.md` | 1.4 |
| UC-1.5 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.5.md` | 1.5 |
| UC-1.6 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.6.md` | 1.6 |
| UC-1.7 | Tenant Management & Onboarding | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-1.7.md` | 1.7 |
| UC-10.1 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.1.md` | 10.1 |
| UC-10.2 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.2.md` | 10.2 |
| UC-10.3 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.3.md` | 10.3 |
| UC-10.4 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.4.md` | 10.4 |
| UC-10.5 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.5.md` | 10.5 |
| UC-10.6 | Billing & Payments | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-10.6.md` | 10.6 |
| UC-11.1 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.1.md` | 11.1 |
| UC-11.2 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.2.md` | 11.2 |
| UC-11.3 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.3.md` | 11.3 |
| UC-11.4 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.4.md` | 11.4 |
| UC-11.5 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.5.md` | 11.5 |
| UC-11.6 | Maintenance & Work Orders | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-11.6.md` | 11.6 |
| UC-12.1 | Notifications & Messaging | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.1.md` | 12.1 |
| UC-12.2 | Notifications & Messaging | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.2.md` | 12.2 |
| UC-12.3 | Notifications & Messaging | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.3.md` | 12.3 |
| UC-12.4 | Notifications & Messaging | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.4.md` | 12.4 |
| UC-12.5 | Notifications & Messaging | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.5.md` | 12.5 |
| UC-12.6 | Notifications & Messaging | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.6.md` | 12.6 |
| UC-13.1 | Identity & Access Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.1.md` | 13.1 |
| UC-13.2 | Identity & Access Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.2.md` | 13.2 |
| UC-13.3 | Identity & Access Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.3.md` | 13.3 |
| UC-13.4 | Identity & Access Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.4.md` | 13.4 |
| UC-13.5 | Identity & Access Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.5.md` | 13.5 |
| UC-13.6 | Identity & Access Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.6.md` | 13.6 |
| UC-14.1 | Integrations & Webhooks | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.1.md` | 14.1 |
| UC-14.2 | Integrations & Webhooks | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.2.md` | 14.2 |
| UC-14.3 | Integrations & Webhooks | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.3.md` | 14.3 |
| UC-14.4 | Integrations & Webhooks | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.4.md` | 14.4 |
| UC-14.5 | Integrations & Webhooks | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.5.md` | 14.5 |
| UC-14.6 | Integrations & Webhooks | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-14.6.md` | 14.6 |
| UC-15.1 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.1.md` | 15.1 |
| UC-15.2 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.2.md` | 15.2 |
| UC-15.3 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.3.md` | 15.3 |
| UC-15.4 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.4.md` | 15.4 |
| UC-15.5 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.5.md` | 15.5 |
| UC-15.6 | Pricing & Plans | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-15.6.md` | 15.6 |
| UC-2.1 | Facility & Locker Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.1.md` | 2.1 |
| UC-2.2 | Facility & Locker Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.2.md` | 2.2 |
| UC-2.3 | Facility & Locker Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.3.md` | 2.3 |
| UC-2.4 | Facility & Locker Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.4.md` | 2.4 |
| UC-2.5 | Facility & Locker Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-2.5.md` | 2.5 |
| UC-3.1 | Locker Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.1.md` | 3.1 |
| UC-3.2 | Locker Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.2.md` | 3.2 |
| UC-3.3 | Locker Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.3.md` | 3.3 |
| UC-3.4 | Locker Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.4.md` | 3.4 |
| UC-3.5 | Locker Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.5.md` | 3.5 |
| UC-3.6 | Locker Assignment Engine | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-3.6.md` | 3.6 |
| UC-4.1 | Access Control & Authentication | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.1.md` | 4.1 |
| UC-4.2 | Access Control & Authentication | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.2.md` | 4.2 |
| UC-4.3 | Access Control & Authentication | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.3.md` | 4.3 |
| UC-4.4 | Access Control & Authentication | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.4.md` | 4.4 |
| UC-4.5 | Access Control & Authentication | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.5.md` | 4.5 |
| UC-4.6 | Access Control & Authentication | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.6.md` | 4.6 |
| UC-4.7 | Access Control & Authentication | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-4.7.md` | 4.7 |
| UC-5.1 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.1.md` | 5.1 |
| UC-5.2 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.2.md` | 5.2 |
| UC-5.3 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.3.md` | 5.3 |
| UC-5.4 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.4.md` | 5.4 |
| UC-5.5 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.5.md` | 5.5 |
| UC-5.6 | Parcel Delivery & Pickup | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-5.6.md` | 5.6 |
| UC-6.1 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.1.md` | 6.1 |
| UC-6.2 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.2.md` | 6.2 |
| UC-6.3 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.3.md` | 6.3 |
| UC-6.4 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.4.md` | 6.4 |
| UC-6.5 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.5.md` | 6.5 |
| UC-6.6 | IT Asset Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-6.6.md` | 6.6 |
| UC-7.1 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.1.md` | 7.1 |
| UC-7.2 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.2.md` | 7.2 |
| UC-7.3 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.3.md` | 7.3 |
| UC-7.4 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.4.md` | 7.4 |
| UC-7.5 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.5.md` | 7.5 |
| UC-7.6 | Evidence Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-7.6.md` | 7.6 |
| UC-8.1 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.1.md` | 8.1 |
| UC-8.2 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.2.md` | 8.2 |
| UC-8.3 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.3.md` | 8.3 |
| UC-8.4 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.4.md` | 8.4 |
| UC-8.5 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.5.md` | 8.5 |
| UC-8.6 | Key Management | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-8.6.md` | 8.6 |
| UC-9.1 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.1.md` | 9.1 |
| UC-9.2 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.2.md` | 9.2 |
| UC-9.3 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.3.md` | 9.3 |
| UC-9.4 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.4.md` | 9.4 |
| UC-9.5 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.5.md` | 9.5 |
| UC-9.6 | Rentals & Subscriptions | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-9.6.md` | 9.6 |

## Actors (v2 SRS)

| requirement ID | module | ideals source path | story ID if any |
|---|---|---|---|
| ACT-01 | Platform Admin (Primary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-02 | Tenant Admin (Primary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-03 | Site Manager (Primary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-04 | End User (Customer) (Primary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-05 | Courier (Primary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-06 | IT Admin (Primary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-07 | Law Enforcement Officer (Primary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-08 | Maintenance Technician (Primary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-09 | Finance Manager (Primary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-10 | Hardware Integrator (Secondary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-11 | Security Auditor (Secondary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |
| ACT-12 | Support Agent (Secondary) | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/srs.md` | — |

## Module catalog mapping (ways-of-work folder → FR module → epic)

Ways-of-work folders: access-credentials, assignment-engine, billing, evidence, facilities, identity-users, integrations, it-assets, keys, maintenance, notifications, parcels, pricing-plans, rentals, tenants. Each folder's `prd.md` opens with its feature title; FR module names and epic titles differ in wording for the same capabilities — facilities holds 4 FRs (FR-008–FR-011) against 5 epic-2 stories. See C-08 in `contradiction-log.md`.

