---
id: ADR-020
title: Messaging Topology with MQTT Device Leg and RabbitMQ Internal Leg
status: draft
owner: A11-messaging-integration-architect
reviewers:
  - A5-enterprise-system-architect
  - A10-iot-hardware-architect
  - A9-data-multitenancy-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# ADR-020: Messaging Topology with MQTT Device Leg and RabbitMQ Internal Leg

## 1. Context

Baseline ADR-004 in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md) states MQTT 5.0 for IoT Telemetry at Proposed (source: Accepted), with a topic hierarchy for telemetry from 10,000 devices or more. Baseline ADR-006 states RabbitMQ for Event Publishing at Proposed (source: Accepted), with the outbox pattern for transactional domain event publishing. The v2 index records open questions on ADR-004: 10,000-device capacity sits unmeasured, and hardware and firmware interoperability sits unverified. No broker configuration, topic definition, or message contract file exists in the tracked repository at the baseline commit.

Writers need one topology rule that keeps device traffic apart from internal domain events. Invariants INV-24, INV-25, and INV-26 in [business-invariants.md](../../03-domain/business-invariants.md) govern door commands: one correlation identity causes at most one actuation and one business effect, and an expired command receives rejection at the controller. A topology that mixes device commands with internal events muddies those checks.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Device constraints: controllers and readers need a lightweight protocol with quality-of-service levels, per the ADR-004 source rationale.
- Transactional publishing: domain events need at-least-once delivery from the outbox pattern, per the ADR-006 source rationale.
- Tenant scoping: INV-04 requires each message topic publication to scope to exactly one tenant.
- Command safety: door commands need correlation identity, expiry, and duplicate rejection per INV-25 and INV-26, on a leg with stated acknowledgement rules.
- Capacity honesty: writers hold the 10,000-device figure as a source claim with no load record.

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A. Split topology: MQTT 5.0 on the device leg, RabbitMQ on the internal leg, with a gateway between | Device traffic uses a protocol built for constrained devices. Internal events use broker features for routing, dead-letter handling, and outbox relay. Writers enforce tenant scoping and command expiry at the gateway | Two brokers enter the platform. The gateway becomes a stated component with its own failure mode. Writers hold capacity for both legs as Unknown until load tests land |
| B. MQTT for devices and internal events (one broker family) | One broker technology to operate. Topic space stays uniform across legs | Internal event guarantees the ADR-006 source rationale needs sit outside the device leg design. Event routing and dead-letter rules need reinvention on the MQTT leg |
| C. RabbitMQ for devices and internal events (one broker) | One broker to operate. Outbox relay stays uniform | Device leg traffic rides a heavier protocol than constrained controllers need. The ADR-004 source position rejects AMQP for IoT complexity. Gateway translation still needs a home |

## 4. Decision

PROPOSED recommendation: writers adopt option A, the split topology. Writers carry device telemetry, door commands, acknowledgements, and door-state reports on MQTT 5.0 topics scoped per tenant, per site, and per device. Writers carry internal domain events on RabbitMQ with outbox relay. Writers place a device gateway at the boundary: the gateway validates tenant scope, command correlation identity, and expiry before issue or forwarding, and the gateway records each rejected command.

Writers record this decision as Proposed. Approver: System Architect role (A5-enterprise-system-architect), with A11-messaging-integration-architect input. Approval evidence: Unknown. Approval date: Unknown. This record approves no broker purchase, no topic build, and no capacity claim.

## 5. Consequences

### Positive consequences

- Writers align each leg with the baseline ADR-004 and ADR-006 source rationales.
- INV-25 and INV-26 checks gain one enforcement point at the gateway plus controller-side expiry rejection.
- Tenant scoping per INV-04 gets a stated check on topic names and internal routing headers.

### Negative consequences

- Writers operate two broker stacks and one gateway component from version 1.
- Capacity claims stay Unknown: writers hold no device-count load record for either leg.
- Gateway failure blocks door commands on the affected leg; writers need a stated fail-closed behaviour per INV-21 and INV-24.

### Follow-ups

- A11-messaging-integration-architect records topic hierarchy, payload rules, quality-of-service per message class, and retention per topic.
- A10-iot-hardware-architect records per-model device protocol support before any topic rule binds to a model (see ADR-022 in this set).
- A14-qa-verification-engineer records load and duplicate-delivery test designs for INV-25, with pass lines set by the approver role.

## 6. Supersedes and relates

- Supersedes-by-proposal: no part of baseline ADR-004 (MQTT 5.0 for IoT Telemetry) or baseline ADR-006 (RabbitMQ for Event Publishing). Writers clarify scope split between the two records and hold both at baseline status, Proposed (source: Accepted). Writers renumber no baseline record.
- Relates: baseline ADR-005 (Redis for Caching and Session Management) for gateway session state, and baseline ADR-012 (TimescaleDB for Telemetry Storage) for the MQTT leg landing store.
- Relates: invariants INV-04, INV-24, INV-25, INV-26 in [business-invariants.md](../../03-domain/business-invariants.md). Baseline titles and statuses stand in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
