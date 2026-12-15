---
id: ADR-022
title: Device Protocol Strategy with Vendor Interfaces and Per-Model Evidence
status: draft
owner: A10-iot-hardware-architect
reviewers:
  - A5-enterprise-system-architect
  - A11-messaging-integration-architect
  - A6-domain-module-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# ADR-022: Device Protocol Strategy with Vendor Interfaces and Per-Model Evidence

## 1. Context

Writers hold a hardware-agnostic platform strategy: LockSys integrates locker hardware from multiple vendors and builds no custom firmware. Baseline ADR-004 in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md) states MQTT 5.0 for IoT Telemetry at Proposed (source: Accepted). The v2 index records hardware and firmware interoperability as unverified. No device SDK, firmware file, protocol definition per model, or hardware test record exists in the tracked repository at the baseline commit.

Invariants INV-23, INV-24, INV-26, and INV-28 in [business-invariants.md](../../03-domain/business-invariants.md) depend on per-model device facts. A door step completes only on observed door state. Battery state applies only where the device class for a model and firmware version reports battery state. Command expiry duration reads Unknown per device profile. Provisioning completes only on a matching test result for that firmware and protocol version, with the firmware version recorded. Writers hold each per-model fact Unknown until a device profile record states the fact.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Hardware variety: tenants run locker banks from vendor families with different controllers, sensors, and credential mechanisms. The mechanism per model reads Unknown at baseline.
- No custom firmware: the platform strategy excludes LockSys-built firmware, so protocol behaviour follows vendor interfaces plus the gateway contract in ADR-020.
- Physical confirmation: INV-24 needs observed door state per model; a model with no door-state report routes custody steps to an inspection record.
- Provisioning evidence: INV-28 needs a matching test result per firmware and protocol version before assignment enablement.
- Vendor change risk: vendor firmware and API changes enter through per-model records, with version recorded per bank.

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A. Vendor APIs and MQTT through the device gateway, no custom firmware, per-model evidence bar before enablement | The platform stays hardware-agnostic. Writers state one gateway contract and record per-model facts in device profiles. INV-23, INV-24, INV-26, and INV-28 each gain a named evidence source | Writers carry gateway adapters per vendor family. Models with thin vendor interfaces get inspection-record custody paths. Procurement per model needs the evidence bar as a contract term |
| B. One LockSys-owned device protocol for every model, with vendor compliance builds | One protocol rule covers every bank. Gateway work stays uniform | Vendors must build to a LockSys protocol, which conflicts with the no-custom-firmware strategy in claimed form. Writers hold no vendor commitment record. Timeline depends on vendor engineering queues |
| C. Vendor-by-vendor bespoke integrations with no shared gateway contract | Each bank integrates against native vendor behaviour with no translation layer | Writers repeat command, acknowledgement, and telemetry rules per vendor. INV-25 correlation and INV-26 expiry need reimplementation per integration. Tenant hardware swaps rework custody paths |

## 4. Decision

PROPOSED recommendation: writers adopt option A. Writers integrate vendor controllers through vendor APIs and MQTT via the device gateway in ADR-020. Writers build no custom firmware. Writers set a per-model evidence bar: a model and firmware version enters assignment enablement only with a device profile record stating credential mechanism, sensor set, door-state reporting, battery reporting, command expiry duration, and a matching provisioning test result per INV-28. A model with a missing fact carries Unknown for that fact, and custody paths follow the inspection fallback in INV-24 and INV-23.

Writers record this decision as Proposed. Approver: System Architect role (A5-enterprise-system-architect), with A10-iot-hardware-architect input. Approval evidence: Unknown. Approval date: Unknown. This record approves no vendor selection and no model enablement.

## 5. Consequences

### Positive consequences

- Writers keep one gateway contract while vendor variety stays at the edge.
- INV-24, INV-26, and INV-28 each get a stated evidence artefact per model and firmware version.
- Unknown per-model facts stay visible as Unknown, with inspection fallbacks in place of invented behaviour.

### Negative consequences

- Writers carry adapter work per vendor family and re-verification per firmware version.
- Thin vendor interfaces push more custody steps onto inspection records, with staffing cost at sites.
- Procurement timelines depend on vendor evidence quality, which writers hold Unknown at baseline.

### Follow-ups

- A10-iot-hardware-architect records the device profile template: model, controller revision, firmware version, protocol version, sensor set, and test result per fact.
- A11-messaging-integration-architect records gateway payload rules per message class against the profile fields.
- A6-domain-module-architect records the inspection-record custody path for models with no door-state report, per INV-24.

## 6. Supersedes and relates

- Supersedes-by-proposal: any reading of baseline ADR-004 (MQTT 5.0 for IoT Telemetry, Proposed source: Accepted) as a LockSys-owned device protocol for every model. Writers hold the MQTT device leg from ADR-020 and add the vendor-interface and evidence-bar strategy. Writers renumber no baseline record.
- Relates: baseline ADR-012 (TimescaleDB for Telemetry Storage) for the telemetry landing store, and ADR-020 in this set for the device leg topology.
- Relates: invariants INV-23, INV-24, INV-25, INV-26, INV-27, INV-28 in [business-invariants.md](../../03-domain/business-invariants.md). Baseline titles and statuses stand in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
