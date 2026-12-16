# LockSys Navigation Guides: Ideal, Old Source, and Target Platform

Status: Proposed working guide set. Evidence status: Verified for the repository paths, counts, and links recorded on 2026-12-15; every product claim in the linked LockSys documents stays Proposed or Unknown. Owner role: Technical Writer, with the Delivery Manager as co-owner for build sequencing. Date: 2026-12-15.

These guides help a human or an agent move between three bodies of material without mixing their meanings:

| Source | Local location | What it gives a reader |
|---|---|---|
| Ideal | `ideals/ReSys.AnyLock/` | The LockSys constitution, BMAD product and architecture set, epics, 91 story files, and earlier idea notes. It states intended scope and design direction. |
| Old source | `SSSS/Intern/` | Predecessor and adjacent application source snapshots. It supplies source-presence evidence only, and the four manifest locker lineages remain predecessor code, not a LockSys implementation. |
| Target platform | `docs/`, `typst/`, and `design/` | The tracked LockSys requirement set, module files, architecture, data, interface, hardware, security, verification, operations, commercial, support, user, release, design, and audit documents. |

The tracked target documents in `docs/05-projects/locksys/` own current LockSys claims. The old source archive and the ideal folder are untracked local inputs. Tracked documents cite lineage labels in words and point to the [source freeze manifest](../10-maintenance/source-freeze-manifest.md) for provenance. Readers never need either untracked folder to use the tracked document set.

Project folders [13-delivery/](../13-delivery/README.md) and [14-legacy-assessment/](../14-legacy-assessment/README.md) provide delivery and legacy assessment entrances, and the [Phase 99 Typst book](../../../../typst/phase99/Phase99-Legacy-Assessment-and-Audit-Guide.pdf) compiles the legacy assessment context and full old-source audit. Use the guides below for a cross-source route or a working method.

## Guide set

| Guide | Use it when |
|---|---|
| [01-repository-map.md](01-repository-map.md) | You need the folder layout across the ideal, old source, tracked docs, typst books, design pack, handoffs, and audits. |
| [02-ideal-to-platform-crosswalk.md](02-ideal-to-platform-crosswalk.md) | You start from the ideal and need the matching LockSys module, requirement range, architecture record, design source, or story. |
| [03-old-source-to-platform-map.md](03-old-source-to-platform-map.md) | You need predecessor source evidence, the old-source audit, or a warning about what not to copy into LockSys. |
| [04-platform-docs-and-phase-navigation.md](04-platform-docs-and-phase-navigation.md) | You need the right tracked document for a role, surface, phase, or engineering concern. |
| [05-build-and-implementation-playbook.md](05-build-and-implementation-playbook.md) | You plan to turn the documentation into a built platform and need the story loop, blockers, evidence rules, and commands. |
| [06-agent-and-role-routing.md](06-agent-and-role-routing.md) | You are an agent or a role owner and need reading order, prompts, boundaries, and handoff rules. |
| [07-traceability-status-and-gaps.md](07-traceability-status-and-gaps.md) | You need IDs, counts, trace chains, evidence status rules, open gaps, contradictions, or current navigation hazards. |

## Fast routes

| Question | Read in this order |
|---|---|
| I am new to the project | This README, [01-repository-map.md](01-repository-map.md), [02-ideal-to-platform-crosswalk.md](02-ideal-to-platform-crosswalk.md), then [../README.md](../README.md) and [04-platform-docs-and-phase-navigation.md](04-platform-docs-and-phase-navigation.md). |
| I want to build the platform from the plans | [05-build-and-implementation-playbook.md](05-build-and-implementation-playbook.md), [07-traceability-status-and-gaps.md](07-traceability-status-and-gaps.md), then [../README.md](../README.md) and the story files named by the roadmap. |
| I need old source evidence for a requirement | [03-old-source-to-platform-map.md](03-old-source-to-platform-map.md), the [old-source audit](../../../_audit/intern-code-audit/README.md), and [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). |
| I am an agent starting a task | [06-agent-and-role-routing.md](06-agent-and-role-routing.md), [07-traceability-status-and-gaps.md](07-traceability-status-and-gaps.md), and repository `AGENTS.md`. |
| I work on design or UX | [04-platform-docs-and-phase-navigation.md](04-platform-docs-and-phase-navigation.md), `design/README.md`, the [end-to-end design index](../11-end-to-end-system-design/README.md), and the design hazard in [07-traceability-status-and-gaps.md](07-traceability-status-and-gaps.md). |
| I verify or review a document set | [06-agent-and-role-routing.md](06-agent-and-role-routing.md), [docs/04-agents-mcp-skills/verification-gates.md](../../../04-agents-mcp-skills/verification-gates.md), and [07-traceability-status-and-gaps.md](07-traceability-status-and-gaps.md). |

## Status rules these guides preserve

1. The old source archive is single-operator predecessor material. It carries no tenant entity, no platform-admin layer, and no multi-tenant schema. Source presence never upgrades a LockSys requirement to Implemented, Verified, Tested, or Approved.
2. The ideal states intent. Its architecture records mark 15 ADRs Accepted in source, but the tracked LockSys ADR index records every one as Proposed with source status Accepted because no approval record exists. Ideal targets such as the 544-plus vertical-slice figure need verification and conflict with counted catalogs.
3. The tracked platform set carries 90 functional requirements (FR-001 to FR-090), 39 NFR rows under 38 unique IDs because NFR-016 appears twice, 15 module files, 91 use cases, and 91 stories. All 90 FRs remain Proposed.
4. Phase 15 accepted the documentation set only. The tracked repository holds zero product implementation, zero test execution results, zero hardware validation, and zero sponsor approvals.
5. The old source archive excludes `SSSS/Intern/Leave/` in full as sensitive HR material. Agents read zero files and quote zero content from that folder, edit nothing under `SSSS/Intern/`, and edit nothing under `ideals/ReSys.AnyLock/`.

## Ownership and upkeep

The Technical Writer updates these guides when a counted identifier, phase output, folder route, or gate changes. The Delivery Manager owns gap and sequencing changes. The System Architect owns contradictions that change architecture or design direction. Update the affected guide in the same change as the owning document, keep all relative links valid, and run `python3 docs/tools/check_docs.py`.
