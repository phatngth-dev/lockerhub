---
id: HW-ARCH
title: LockSys Device and Controller Architecture
status: draft
owner: A10-iot-hardware-architect
reviewers:
  - A7-dotnet-backend-architect
  - A11-messaging-integration-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "01649d2a3984326064fc218e0728693e567e5863"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 42010
  - ISO/IEC/IEEE 29148:2018
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Device and Controller Architecture (HW-ARCH)

Owner: A10-iot-hardware-architect. Reviewers: A7-dotnet-backend-architect, A11-messaging-integration-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers claim approval for zero topology rows in this document. Writers claim zero hardware capability for any named or unnamed model from this document.

Checker note for parallel writers: Phase 10 writers produce sibling documents in `docs/09-hardware/` in the same run. Writers link sibling documents by file name in this phase. A0 reconciles sibling links at the phase gate. Link checks on sibling files stay transient during the parallel run.

## 1. Purpose and scope

A10 defines the hardware topology and the responsibility split for one locker bank: compartments, doors, locks, and sensors at the edge; the controller behind the bank; the device gateway; the vendor cloud where a model uses one; and the platform device leg. Readers use this document to place each signal, command, and duty on one layer and to name the party that owns the duty.

Writers take the requirement trace from DEV-001 to DEV-017 and IFR-018 in the [interface and device requirements catalog](../04-requirements/interface-and-device-requirements.md), the zone and crossing duties from the [integration and trust boundaries](../05-architecture/integration-and-trust-boundaries.md) rows TZ-04, TZ-05, TZ-06, TZ-08, BC-06, BC-07, BC-08, and INT-05, the two-track rule from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md), and the device and door records from [SM-DEVICE](../03-domain/state-machines/device-lifecycle.md) and [SM-DOOR](../03-domain/state-machines/compartment-door.md). Writers name sources in words. Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md).

Scope in: topology layers, the responsibility split per layer, the gateway translation boundary, and the per-layer capability Unknowns. Scope out: the supported hardware catalog and the compatibility matrix, identity enrolment and key duties in [device identity and key management](device-identity-and-key-management.md), lifecycle and provisioning flow in [device lifecycle and provisioning](device-lifecycle-and-provisioning.md), command envelopes and topic contracts, telemetry thresholds, offline behaviour, emergency access, and hardware test planning. Sibling Phase 10 documents own each scoped-out topic.

## 2. Evidence rule and reading rules

Writers apply four rules to each row in this document:

1. **Unknown per model.** Writers hold manufacturer, model, controller revision, firmware version, protocol support, sensor set, and actuator behaviour as Unknown until a device profile record states the capability for the exact unit. A profile record names the evidence source. Generic vendor literature proves zero capability for a unit.
2. **Proposed status.** Writers mark each contract in this document Proposed. A Proposed row states a design duty for build and test planning. A Proposed row claims zero implementation evidence.
3. **Track separation.** Rule PHY-RULE-1 controls each layer: command issue and controller acknowledgement prove zero physical completion. Sensor reports and inspection records prove physical outcomes. Section 5 restates the rule at the gateway boundary.
4. **No transitive trust.** A layer trusts zero higher layer by position. Each hop authenticates the sender, the channel, and the tenant scope as three separate duties, per the boundary crossing invariant in the trust boundaries document.

## 3. Topology layers

Writers divide one bank into five layers. A bank groups compartments under one controller binding. One controller binds to one tenant, one facility, and one bank at a time under SM-DEVICE. A kiosk service host sits beside the controller in zone TZ-04 as a separate surface. Writers place zero kiosk duty in the controller chain in this section. Section 4 assigns kiosk duties.

```text
compartment / door / lock / sensors (per compartment)
  -> controller (per bank, vendor firmware)
  -> device gateway (broker, enrolment, ingestion validation)
  -> vendor cloud (where the device profile states one; branch, never a default hop)
  -> platform device leg (app tier authorization, correlation, audit)
```

| Layer | Contents | Records and signals produced | Hop to the next layer |
|---|---|---|---|
| L0 Compartment edge | One compartment door, lock actuator, latch, door sensor, occupancy sensor, and tamper signal where the model provides each signal | Door state, latch state, occupancy value, tamper value, actuator outcome, fault flags, each with a device timestamp | Wired or local link to the controller. Form and support Unknown per model |
| L1 Controller | Vendor firmware on the bank controller. Command receipt and dedup, actuator drive, sensor polling or reporting, acknowledgement generation, telemetry publish, retained state publish, Last Will on ungraceful disconnect | Acknowledgement per command ID, state report per compartment (EVT-02 class), occupancy report (EVT-03 class), tamper alert (EVT-04 class), telemetry (DEV-014), firmware and revision report (DEV-010) | Mutual TLS session to the gateway under one client certificate per controller (DEV-001, BC-07) |
| L2 Device gateway | MQTT broker, enrolment service, ingestion schema validation, retained state handling, certificate-to-binding check | Validated message records, broker rejection records, retained last state with stale flags, enrolment audit events | Platform device leg identity. The gateway validates each message and forwards each accepted record |
| L3 Vendor cloud (where applicable) | Vendor enrolment, firmware distribution, profile, and fleet services in zone TZ-08, present only where the device profile record states the path for the model | Vendor profile data, firmware packages and version notices. Form Unknown per model | Vendor API or vendor console exchange with the controller or the gateway. Contract Unknown per model (INT-05) |
| L4 Platform device leg | App tier modules in zone TZ-06: authorization, assignment and credential checks, command issue, correlation and dedup, reconciliation, audit | Authorization record, command record, completion or divergence record, audit event per attempt and result (IFR-018) | Office web, mobile, partner API, and CLI surfaces call the platform API. Zero surface calls a controller direct |

Writers state two topology rules:

- **Direct path default.** Where the device profile supports a controller session to the gateway, steady-state door traffic runs L1 to L2 to L4 and holds zero dependency on L3. A vendor service outage pauses enrolment, firmware, and profile duties for affected models and pauses zero steady-state door traffic on the direct path (INT-05 failure row).
- **Branch, never default.** Writers claim zero vendor cloud presence for any model. L3 enters the topology only through a device profile record that names the vendor service, the data classes exchanged, and the evidence source. Absent that record, planners draw the chain without L3.

Table 1 carries the topology in readable form for readers without a diagram renderer.

### Table 1: Topology chain with trust zones

| Hop | From | To | Zone step | Gate at the hop |
|---|---|---|---|---|
| T-1 | L0 sensors and actuator | L1 controller | Inside TZ-04 | Sensor presence and report form Unknown per model. The controller reports each value with a device timestamp |
| T-2 | L1 controller | L2 gateway | TZ-04 to TZ-05 | Mutual TLS with one client certificate per controller (DEV-001). The broker binds the certificate to one tenant, one facility, and an enumerated locker set (DEV-003, BC-07) |
| T-3 | L1 controller or L2 gateway | L3 vendor cloud, where applicable | TZ-04 or TZ-05 to TZ-08 | Vendor contract Unknown per model (INT-05). Zero door authorization crosses this hop |
| T-4 | L2 gateway | L4 platform device leg | TZ-05 to TZ-06 | The app tier validates actor, tenant, credential or authorizer state, assignment match, and expiry before each door command issue (BC-08, IFR-018) |
| T-5 | L4 platform device leg | Kiosk service host and holder surfaces beside L1 | TZ-06 to TZ-04 and TZ-02 | The kiosk service authenticates with a device-bound credential. The platform validates the holder credential in the access flow before command issue (BC-05) |

Mermaid source follows. The block stays unrendered. The host lacks the `mmdc` renderer, so writers ship labelled source only. Table 1 and the text chain in this section carry the same topology in readable form. Status: Current for the tooling fact, Proposed for the diagram content.

Unrendered Mermaid source:

```mermaid
flowchart LR
    subgraph L0["L0 Compartment edge - per compartment"]
        D["Door lock actuator sensors - capability Unknown per model"]
    end
    subgraph L1["L1 Controller - per bank - TZ-04"]
        C["Vendor firmware controller - one certificate per controller"]
    end
    subgraph L2["L2 Device gateway - TZ-05"]
        G["MQTT broker enrolment ingestion validation"]
    end
    subgraph L3["L3 Vendor cloud - TZ-08 - where applicable only"]
        V["Vendor services - presence and contract Unknown per model"]
    end
    subgraph L4["L4 Platform device leg - TZ-06"]
        P["Authorization correlation dedup audit"]
    end
    K["Kiosk service host - beside controller - TZ-04"]
    D --> C
    C -->|"mutual TLS - certificate bound to tenant facility locker set"| G
    G --> P
    C -.->|"optional branch - profile record required"| V
    G -.->|"optional branch - profile record required"| V
    P -->|"validated door command - acknowledgement proves no door fact"| G
    P --> K
    K -->|"device-bound credential - access validation in platform"| P
```

## 4. Responsibility split per layer

Writers assign each duty to one primary owner. A support entry assists the primary owner and owns zero decision right. A zero entry marks no duty. Section 6 carries each form factor and support value as Unknown per model.

| Duty | LockSys platform (L4, TZ-06) | Vendor controller (L1, TZ-04) | Vendor cloud (L3, where applicable) | Tenant operator (ACT-03 site, ACT-10 integrator, ACT-08 technician) |
|---|---|---|---|---|
| Physical actuation of one lock | Zero. The platform issues zero direct actuator drive | Primary. Drives the actuator for one accepted command ID, at most once per command ID (DEV-008) | Zero | Zero in normal operation. ACT-08 performs mechanical repair under a work order |
| Door, latch, occupancy, and tamper sensing | Zero. The platform records submitted reports and flags stale values | Primary. Senses and reports each signal the model provides (DEV-011, DEV-012, DEV-013) | Zero | ACT-03 or ACT-08 records an inspection where a signal stays absent |
| Door command authorization | Primary. Validates actor, tenant, credential or authorizer state, assignment match, and expiry before issue (CMD-01, CMD-09, IFR-018) | Zero. The controller executes or rejects a received command and authorizes zero holder | Zero. A vendor service grants zero LockSys door authority | ACT-03 owns site policy inputs. ACT-10 owns zero authorization decision |
| Command dedup and expiry check | Primary for the business record. Dedups on command ID, idempotency key, and event ID (DEV-008) | Support. Dedups on command ID and validates expiry at receipt where the profile supports the check (DEV-006) | Zero | Zero |
| Device identity enrolment | Support. The enrolment service validates the one-time token once, issues one client certificate, and binds the certificate to the device record (DEV-002, BC-06) | Support. Generates a key pair locally and submits a certificate signing request where the model supports the form | Support where applicable. Vendor-side enrolment form Unknown per model | ACT-10 presents the provisioning intent and owns the site act. Detail sits in the identity sibling document |
| Topic and certificate binding enforcement | Support at the gateway. The broker rejects each message with a mismatched topic and certificate binding (DEV-003) | Support. Publishes and subscribes inside the bound topic set only | Zero | Zero |
| Message schema validation and ingestion | Primary at the gateway. Validates each accepted message schema and stores each accepted record (DEV-004) | Zero | Zero | Zero |
| Telemetry ingestion, threshold checks, and alarms | Primary. Ingests telemetry, checks thresholds, and raises the alarm path (DEV-014). Threshold values stay Unknown | Support. Publishes readings the profile states | Zero | ACT-03 receives site alarms. ACT-10 reviews repeated faults |
| Firmware update execution | Support. Records each reported firmware change on the device record (DEV-010) | Primary for execution on the device. Package form and update path Unknown per model | Support where applicable. Distributes packages where the profile states the duty | ACT-10 schedules and verifies the update. Firmware change triggers reprovisioning under SM-DEVICE |
| Firmware and revision reporting | Support. Stores each reported version and ties the profile to the reported revision (DEV-010) | Primary. Reports firmware version, controller revision, and supported schema versions where the model supports the report | Zero | ACT-10 corrects a profile record on mismatch |
| Offline behaviour at the door | Primary for the platform posture. Refuses new door commands to an offline controller and holds assignments under the fail-closed Proposed default | Support where the profile states a queue. Writers claim zero offline door authority and zero store-and-forward queue per model | Zero | ACT-10 attends site. ACT-03 withdraws compartments per tenant policy |
| Maintenance hold and return to service | Support. Excludes held compartments from assignment and records the hold | Support. Continues physical reporting where the model provides each signal | Zero | Primary on site. ACT-08 repairs and records test readings. ACT-03 verifies return to service. ACT-10 owns device faults beyond technician repair |
| Emergency opening authorization | Primary for the recorded authorization. A named authorizer records reason, actor, and time before issue (CMD-09) | Support. Executes a received emergency command under the same dedup and expiry rules. Mechanical bypass capability Unknown per model | Zero | ACT-03 records the post-opening inspection. The authorizer role list stays Unknown per tenant |
| Decommissioning and credential revocation | Primary for the platform act. Revokes the credential, denies broker access, and writes the audit record (DEV-017) | Zero. The controller proves zero revocation act | Support where applicable. Vendor-side deregistration form Unknown per model | ACT-10 deregisters and removes the device on site. ACT-01 or ACT-03 records the decision per scope. Detail sits in the lifecycle sibling document |

Writers state one responsibility invariant: the platform owns each authorization decision and each business record. The controller owns each physical act and each sensor fact. The vendor cloud owns zero LockSys authorization and zero LockSys business record. The tenant operator owns each site acceptance, inspection, and repair fact. A duty row with two primary owners fails review until writers name the deciding actor.

## 5. Gateway translation boundary

Writers restate the controlling boundary in topology terms: **the device protocol never equals the public API.** The platform serves human and partner surfaces through the versioned REST API under IFR-001 to IFR-022. The platform serves controllers through the device leg only. Writers state the boundary through five rules:

1. **One REST exchange at enrolment.** An operator enrols a controller through one REST provisioning call, and steady-state traffic runs over MQTT (IFR-018, DEV-002, DEV-003). The CLI publishes zero direct MQTT messages and holds zero direct data tier access (IFR-015). The CLI reaches device administration through the REST API only.
2. **Gateway termination.** The gateway terminates the controller mutual TLS session, binds the client certificate to one tenant, one facility, and an enumerated locker set, rejects topic and certificate mismatches, and validates each message schema before ingestion (DEV-001, DEV-003, DEV-004, BC-07). A shared fleet certificate carries zero authorization.
3. **Translation without fact creation.** The gateway and the app tier translate each validated device message into a platform record and each platform command into the device message form the profile states (DEV-005). Translation creates zero physical facts. An acknowledgement record proves controller acceptance of one command ID and proves zero latch, door, or occupancy facts (DEV-007). Sensor records prove physical values at the device timestamp, subject to sensor presence per model.
4. **Authorization stays platform-side.** The app tier validates actor, tenant, credential or authorizer state, assignment match, and expiry before each command issue (BC-08, IFR-018). The gateway forwards zero unauthorized command. The contract carries command ID, idempotency key, correlation ID, expiry, and schema version (DEV-005, DEV-006). Expired and duplicate commands reject and actuate zero doors.
5. **Vendor leg carries zero public contract.** Where L3 exists, the vendor exchange runs under a vendor contract with presence, payload support, and firmware duties Unknown per model (INT-05). No vendor payload form becomes a LockSys public API field. Writers claim zero end-to-end exactly-once guarantee across the translation. QoS 2 provides per-hop transport discipline and provides zero end-to-end business guarantee (IFR-022). Platform dedup carries the business duty after controller retention expiry (DEV-008).

Writers state one translation invariant: a reader traces each public API field to a platform record and each platform record to a validated device message or to a named platform decision. A field with zero trace in either direction fails review.

## 6. Per-layer capability Unknowns

Writers hold each capability in this table Unknown per manufacturer, model, controller revision, and firmware version until a device profile record states the value with an evidence source. Owner A10 closes each row with ACT-10 Hardware Integrator evidence. A12 reviews each row that touches key custody, expiry, or tamper handling. A11 reviews each row that touches gateway payload forms.

| Layer | Capability | Status | Trace |
|---|---|---|---|
| L0 | Door sensor resolution: binary closed value against closed, ajar, and open values | Unknown per model | DEV-011 |
| L0 | Latch sensor presence and report granularity | Unknown per model | DEV-011 |
| L0 | Occupancy sensor presence and sensing technology | Unknown per model. Writers claim zero sensing method | DEV-012 |
| L0 | Tamper and forced-open signal presence and alert sequence values | Unknown per model. Absence states zero tamper detection | DEV-013 |
| L0 | Mechanical break-glass bypass presence | Unknown per model. Writers claim zero bypass sensor | Physical-digital state model Section 7.1 |
| L1 | Private key generation, storage, and protection; certificate signing request support | Unknown per model | DEV-001, DEV-002 |
| L1 | Command payload support, acknowledgement payload support, receipt-side expiry check | Unknown per model | DEV-005, DEV-006, DEV-007 |
| L1 | Command identifier and key storage duration for controller dedup | Unknown per model | DEV-008 |
| L1 | Store-and-forward queue presence, retention, and replay order | Unknown per model. Writers claim zero queued door authority | DEV-009 |
| L1 | Firmware version, revision, and schema version reporting payload | Unknown per model. Design names zero firmware field today | DEV-010 |
| L1 | Telemetry payload fields and sensor reading set | Unknown per model | DEV-014 |
| L1 | Secure clock support and clock skew tolerance | Unknown per model and per device class | DEV-015 |
| L1 | Last Will configuration and session sequence values | Unknown per model and broker profile | DEV-016 |
| L1 | Actuator outcome report granularity | Unknown per model | Physical-digital state model Section 6 |
| L2 | Ingestion schema forms and supported schema versions per device class | Unknown pending the Phase 06 contract decision and profile records | DEV-004, DEV-010 |
| L2 | Retained state handling and stale flag timing per topic class | Unknown pending profile and broker evidence | DEV-004, DEV-016 |
| L3 | Vendor cloud presence per model | Unknown. Writers claim zero presence for any model | INT-05 |
| L3 | Vendor API form, payload support, enrolment role, and firmware distribution duty | Unknown per model | INT-05, DEV-002, DEV-010 |
| L4 | Acknowledgement deadline and timeout conversion values | Unknown | IFR-018, DEV-007 |
| L4 | Telemetry threshold values and heartbeat and offline thresholds per device class | Unknown. Tenant policy owns assignment withdrawal timing | DEV-014, SM-DEVICE Section 7 |

## 7. Traceability

Writers trace topology layers L0 to L4 to DEV-001 to DEV-017, IFR-018, INT-05, and boundary crossings BC-06, BC-07, and BC-08 in the trust boundaries document. Writers trace the track separation and the translation boundary to Rule PHY-RULE-1 in the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) and to DEV-007. Writers trace the controller binding rule and the maintenance and decommissioning rows to [SM-DEVICE](../03-domain/state-machines/device-lifecycle.md) and the door record rule to [SM-DOOR](../03-domain/state-machines/compartment-door.md). Writers claim zero implementation, zero test execution, and zero hardware validation from a citation.

## 8. Open decisions carried by this document

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Per-model sensor, actuator, key custody, and payload inventory | A10 with ACT-10 Hardware Integrator | Section 6 rows stay Unknown per model |
| 2 | Vendor cloud presence, API form, and firmware duty per model | A10 with ACT-10 Hardware Integrator | L3 branch in Section 3 and the vendor column in Section 4 |
| 3 | Gateway ingestion schema forms and supported schema versions per device class | A10 with A11 | DEV-004 and DEV-010 payload duties |
| 4 | Certificate expiry periods, rotation windows, and private key custody per model | A10 with A12 | DEV-001, DEV-002, and DEV-017 values |
| 5 | Offline store-and-forward ruling per model | Security Engineer role with A10 and A12 | Section 4 offline row |
| 6 | Acknowledgement deadline, telemetry thresholds, and offline thresholds per device class | A10 with A11 and tenant policy | Section 6 L4 rows |

## 9. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A10-iot-hardware-architect | Initial Phase 10 draft: five topology layers, responsibility split, gateway translation boundary, unrendered Mermaid source, and per-layer capability Unknowns | |
