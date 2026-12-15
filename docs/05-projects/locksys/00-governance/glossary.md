# Glossary: LockSys

Status: Verified to the cited source for each term. Terms come from the BMAD project context document in the frozen source archive unless another source is named. Writers of regulated or domain terms treat these definitions as working definitions, not legal advice. Restatement source: the v2 glossary in the frozen source archive. Readers find full source paths in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Module files reuse these terms unchanged.

## Project and process terms

| Term | Definition | Source |
|---|---|---|
| LockSys | Product name used by the project sources | project context |
| frozen locker archivev2 | The v2 documentation home in the frozen source archive; not a product release | v2 plan |
| BMAD | Planning workflow that produced the BMAD planning set in the frozen source archive | project context |
| Vertical slice | End-to-end feature slice from API to data access to UI | project context |
| Module | A capability boundary. Writers plan 15 modules | project context |
| Business vertical | A market, such as parcels or evidence. Writers count verticals separately from modules and slices | v2 plan |
| Epic and story | Epic map entry and its ordered story files | BMAD epics document in the frozen source archive |
| ready-for-dev | Sprint status meaning a planning handoff. The status does not mean implemented or tested | BMAD sprint status document in the frozen source archive |
| Wave | A group of stories planned to run in a sequence step | parallelization plan |
| Evidence status | One of Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory | `docs/00-framework/evidence-and-traceability.md` |

## Domain terms

| Term | Definition |
|---|---|
| Tenant | An organization isolated from others by row-level security |
| Assignment mode | Algorithm that allocates a locker, by size, charging, security level, subscription, day use, or manual override |
| Credential type | Authentication method: PIN, QR, RFID, biometric, mobile, and others |
| Site, Zone, LockerBank, LockerUnit | Facility hierarchy named by the epic map |
| Chain of custody | Recorded handling history of an evidence item |
| Telemetry | Device health and event data received over MQTT |
| Feature flag | Per-tenant switch tied to a subscription plan |
| Work order | Maintenance task assigned to a technician |

## Technology terms

| Term | Meaning |
|---|---|
| RLS | PostgreSQL row-level security |
| CQRS | Command Query Responsibility Segregation |
| MQTT | Lightweight IoT messaging protocol |
| TimescaleDB | PostgreSQL extension for time-series data |
| SignalR | ASP.NET Core real-time WebSocket library |
| Hangfire | .NET background-job library |
| Outbox pattern | Transactional publishing of events through a table |
| JSON:API | Response envelope format chosen in ADR-001 in the sources |
| RTO and RPO | Recovery time objective and recovery point objective |

## Module folder names

Writers name the 15 module folders tenants, facilities, assignment-engine, access-credentials, parcels, it-assets, evidence, keys, rentals, billing, maintenance, notifications, identity-users, integrations, and pricing-plans. The ways-of-work catalog in the frozen source archive governs module boundaries. BMAD epic titles name the same capabilities with different wording. Writers log the naming tension under contradiction C-08 and keep both names in the [traceability matrix](../01-requirements/traceability-matrix.md) mapping.

## Identifier scheme

| Pattern | Meaning | Owner in sources |
|---|---|---|
| FR-### and NFR-### | Requirements | PRD |
| E-## in the PRD and epic-N in sprint status | Epic labels for the same numbers | PRD and sprint status |
| N.M.slug | Story | epics and stories |
| ADR-### | Architecture decision | architecture |
| ACT-## | Actor ID added in v2 for traceability | v2 SRS |
| DR-### | Documentation readiness finding | v2 review |
| OD-## | Open owner decision | v2 review |
| DOC-GAP-### | Local documentation gap, not a product finding | v2 plan |
| TH-FR-### | Test hook in the [traceability matrix](../01-requirements/traceability-matrix.md) | this documentation set |

Writers preserve source IDs and never renumber. Where two sources use different labels for one thing, writers list both labels and choose neither. Writers never reuse an ID.

## Traceability and status note

Writers trace each definition to the source named in its row. Writers mark a definition Contradictory where sources disagree and link the contradiction log entry.
