---
id: HW-TELEMETRY
title: LockSys Telemetry and Health (HW-TELEMETRY)
status: draft
owner: A10-iot-hardware-architect
reviewers:
  - A15-performance-sre-engineer
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "01649d2a3984326064fc218e0728693e567e5863"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15288
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Telemetry and Health (HW-TELEMETRY)

Owner: A10-iot-hardware-architect. Input: A15-performance-sre-engineer. Reviewers: A15-performance-sre-engineer, A12-security-architect, and A0-documentation-architect. A15 reviews heartbeat and health-score duties. A12 reviews clock, replay, and tamper duties. Status: draft. Evidence status: Proposed. Writers claim approval for zero rows in this document. Person names stay Unknown.

Checker note for parallel writers: Phase 10 writers produce sibling documents in `docs/09-hardware/` in the same run. Writers link sibling Phase 10 files from this document. Link checks on sibling files stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers name sources in words in the body of this document and cite zero archive paths in the body.

## 1. Purpose and scope

A10 defines device telemetry, health heartbeat, clock sync, diagnostics, firmware version tracking, and the compatibility evidence bar for Phase 10 Activity 5. A15 supplies heartbeat-freshness and health-signal input. A12 reviews clock trust and tamper handling. Readers use this document to name each signal a controller may report, to state what each signal proves, and to route a stale or absent signal to the owning actor.

Writers take signal substance and trust levels from the [locker physical and digital state model](../03-domain/locker-physical-digital-state-model.md) Sections 3, 6, and 8, heartbeat and offline thresholds from the [device lifecycle state machine](../03-domain/state-machines/device-lifecycle.md) Sections 3, 5, and 7, door failure handling from the [compartment door state machine](../03-domain/state-machines/compartment-door.md) Sections 5 and 7, event and command substance from [domain events and commands](../03-domain/domain-events-and-commands.md) CMD-01 to CMD-09 and EVT-01 to EVT-12, exception classes EX-01, EX-05, and EX-07 from the [business process catalog](../02-business-analysis/business-process-catalog.md) Section 2, and storage and retention duties from [telemetry and event storage](../07-data/telemetry-and-event-storage.md) (DATA-TELEMETRY). Writers cite PROC, EX, CMD, EVT, DIV, PHY, DIG, FR, and SM labels as trace anchors and claim zero implementation from a citation.

Writers hold hardware capability as Unknown per manufacturer, model, controller revision, and firmware version. Writers claim zero sensor, zero report rate, zero secure clock, and zero diagnostics readout for a named model. A device profile record states each supported signal per model before a build or test relies on a signal in this document. The hardware catalog sibling document owns the per-model inventory. This document states the evidence bar and the per-signal duties.

Companion document: [offline and reconnect behavior](offline-and-reconnect-behavior.md) (HW-OFFLINE) defines offline states, queue duties, reconnect guards, and recovery verification. This document defines the signals and health facts the companion document consumes on reconnect.

## 2. Signal catalogue

The controller reports physical facts per compartment and device facts per controller. Writers assign each signal a trust statement. Availability stays Unknown per model, controller revision, and firmware version until a device profile record states the signal. No signal completes a business step alone. Rule PHY-RULE-1 in the state model governs completion: the platform completes a step on a join of a valid digital record and matching physical evidence for the same compartment and correlation ID.

| Signal | Source | Values the platform records | Proves where fitted | Proves zero | Event and store home | Evidence status |
|---|---|---|---|---|---|---|
| Door position | Controller per compartment | Closed, ajar or open where the model resolves each value, with device time and platform receipt time | Door position at the device timestamp | Latch engagement, occupancy, holder identity, business completion | EVT-02. Telemetry store under DATA-TELEMETRY Section 3 | Unknown per model. A model may report a binary closed value with zero ajar resolution. The profile record states the resolution |
| Latch state | Controller per compartment | Engaged or released, with device time and platform receipt time | Latch state at the device timestamp | Door position apart from the door signal, occupancy, completion | EVT-02. Telemetry store under DATA-TELEMETRY Section 3 | Unknown per model. A model with zero latch sensor reports zero latch facts. The platform holds completion pending inspection where latch evidence is required and absent |
| Occupancy | Controller per compartment. Sensor technology Unknown | OCCUPIED-SENSED, EMPTY-SENSED, or OCCUPANCY-UNKNOWN, with device time and platform receipt time | Item-presence signal value at the device timestamp | Item identity, item count, owner, custody state | EVT-03. Telemetry store under DATA-TELEMETRY Section 3 | Unknown per model and per technology. Writers invent zero weight, optical, or radio method in this document |
| Tamper and forced-open | Controller per compartment | TAMPER-CLEAR, TAMPER-ALERT, or TAMPER-UNKNOWN, with device time and platform receipt time | Alert state at the device timestamp | Cause of the alert, actor identity, contents state | EVT-04. Telemetry store and custody alert records under DATA-TELEMETRY Sections 2 and 5 | Unknown per model. Absence of a tamper signal on a model states zero tamper detection for the compartment |
| Actuator outcome | Controller per compartment | Outcome per command ID: moved, failed, or jam reported, with device time and platform receipt time | Actuator result for one command ID | Door position after actuation, latch engagement after actuation, occupancy change | Joins EVT-01 through correlation ID. Telemetry store under DATA-TELEMETRY Section 3 | Unknown per model for report granularity. An actuator outcome substitutes for zero sensor reports |
| Power state | Controller per device or per compartment where fitted | Mains present, battery state, or power-loss report, with device time and platform receipt time | Power condition the device can sense at the device timestamp | Door state, latch state, cause of an outage | Telemetry readings class under DATA-TELEMETRY Section 3. Writers mint zero event ID for power reports in this document | Unknown per model. Writers claim zero power sensor and zero battery telemetry for a named model |
| Network and connectivity | Broker session and gateway ingestion per controller | Session connected or disconnected, Last Will offline payload, retained state publish time, session sequence where the broker provides sequence values | Connection state of one controller session at the publish time | Door state, power state at the compartment, cause of a disconnect | EVT-12. Telemetry store under DATA-TELEMETRY Sections 3 and 4 | Unknown per model and per broker profile for sequence values. A retained value proves zero current facts after a disconnect |
| Temperature | Controller per fitted sensor location where a model fits a sensor | Temperature value with sensor location where the profile records a location, device time and platform receipt time | Temperature at the fitted sensor at the device timestamp | Door state, occupancy, item condition apart from a stated threshold rule | Telemetry readings class under DATA-TELEMETRY Section 3. Writers mint zero event ID for temperature reports in this document | Unknown per model. Temperature enters this catalogue and enters zero device profile until a profile record states a fitted sensor with a location and a range |
| Firmware and protocol version | Controller at registration, provisioning, reconnect, and version change | Manufacturer, model, controller revision, firmware version, protocol version per device binding | Version facts the device reports for the binding record | Capability support ahead of a profile record and a passing provisioning test | Registration and telemetry readings class under DATA-TELEMETRY Section 3. The device lifecycle machine records both versions on mismatch | Unknown per model. Section 6 states the evidence bar for each capability claim |
| Command acknowledgement | Controller per command ID | Acceptance or rejection outcome per command ID, with reason codes for expired, duplicate, and stale credential outcomes | Controller acceptance of one command ID | Latch release, door movement, occupancy, completion | EVT-01 and EVT-11. Event persistence under DATA-TELEMETRY Section 4 | Unknown per model for transport and payload support. Business meaning sits under Rule PHY-RULE-1 |

Writers state three catalogue rules:

1. The platform records a missing signal as an Unknown value. The platform records OCCUPANCY-UNKNOWN where the model fits zero occupancy sensor, TAMPER-UNKNOWN where the model fits zero tamper signal, and zero rows where a signal class has zero fitted source. A signal absent on a model writes zero rows and raises zero retention duty under DATA-TELEMETRY Section 5.
2. The platform marks each retained state value stale on disconnect. A fresh publish after reconnect replaces the stale flag. A stale value proves zero current facts.
3. The platform treats a heartbeat (Section 3) as a session fact. A heartbeat proves zero door, latch, occupancy, or tamper facts.

## 3. Heartbeat duties and stale thresholds

The controller holds a session duty and a freshness duty. The platform holds the staleness decision. Writers state each duty as Proposed pending per-model profile evidence and the broker profile record.

| Duty | Actor | Rule |
|---|---|---|
| Heartbeat publish | Controller per device | The controller publishes a heartbeat or session-state report at the interval the device profile records. The interval value reads Unknown per device class. Owner: A10-iot-hardware-architect with ACT-10 evidence |
| Heartbeat receipt record | Platform gateway | The gateway records platform receipt time for each heartbeat and each sensor report. The platform clock governs freshness decisions (Proposed, Section 4) |
| Stale decision | Platform telemetry monitor | The monitor marks a device stale where heartbeat or telemetry receipt passes the recorded threshold. The threshold value reads Unknown per device class. Owner: A10-iot-hardware-architect. Tenant policy owns assignment withdrawal timing past the threshold |
| Offline entry | Platform under SM-DEVICE | The platform moves the device AcceptedInService to DegradedOffline on threshold expiry. The platform records offline start and last contact time, refuses new door commands to the controller, holds assignments behind the device, and alerts ACT-03 and ACT-08 |
| Physical track effect | Platform under the state model | Each compartment behind the stale controller enters PHY-UNKNOWN. Last known values carry a stale flag and prove zero current facts. SM-DOOR reads the compartment as Unknown |
| Ungraceful disconnect inference | Broker and platform | The broker publishes a Last Will offline payload on ungraceful disconnect. The platform marks the controller session offline and raises the alert path. ACT-10 confirms cause where the site record requires a cause |
| Assignment exclusion | Platform | The platform excludes compartments behind an offline controller from new automatic assignment. EX-01 handling holds a new assignment pending and offers a compartment behind a connected controller where one exists |
| Recovery | Controller and platform | The controller publishes fresh state on reconnect. The platform clears stale flags on fresh publish and routes each in-flight step through HW-OFFLINE reconciliation. A heartbeat alone clears zero stale flags on door, latch, occupancy, or tamper values |

Writers state one threshold rule: the device lifecycle machine records the heartbeat and offline threshold values as Unknown per device class. This document fixes zero interval value, zero threshold value, and zero withdrawal timing value. A tenant policy record states the withdrawal timing. A profile record states the interval.

## 4. Clock sync duties

Writers state the clock rule from the state model Section 6 trust rule and the skew rule in domain events and commands Section 5.5. A12 reviews replay resistance duties in this section.

1. **Device time stays untrusted.** The platform treats each device timestamp as a claim from the reporting device. Firmware, secure clock support, and sync mechanism read Unknown per model. Writers claim zero secure clock and zero sync protocol for a named model.
2. **Server receipt time governs decisions.** The platform clock governs expiry, freshness, and ordering decisions (Proposed). The gateway records platform receipt time beside device time on each report. Custody and audit order follows platform commit order. Device time serves forensic comparison and serves zero ordering duty.
3. **Skew tolerance reads Unknown.** The tolerance value per device class reads Unknown. Owner: A10-iot-hardware-architect with A12-security-architect. This document fixes zero tolerance value and zero flag threshold value.
4. **Skew flag duty.** The platform flags each report with skew beyond the Unknown tolerance for ACT-10 review. ACT-10 reviews each device with repeated skew flags under device health handling. A skew flag extends zero command lifetime, zero credential lifetime, and zero queued intent freshness.
5. **Sync duty where fitted.** Where a device profile record states a sync mechanism, the controller syncs to the platform time source at the interval the profile records. The interval value reads Unknown per model. Absent a profile record, the platform assumes zero sync and relies on receipt time plus the skew flag.
6. **Expiry duty.** The platform validates expiry before command issue. The controller validates expiry at receipt where the device profile supports the check. Each validator rejects an expired command and actuates zero doors. A skew flag moves zero expiry decision.

## 5. Diagnostics readout duties

Writers define diagnostics as device-reported facts a technician or the platform reads for fault handling. Writers claim zero readout availability per model. A profile record states each readout the model supports.

| Readout | Consumer | Duty |
|---|---|---|
| Fault codes and conflicting signal values | ACT-08 on site, ACT-10 for device faults, ACT-03 for alerts | The controller reports fault codes where the model provides fault codes. The platform records the fault code beside PHY-FAULT and the work order reference, blocks a second command to the door outside technician test and emergency handling, and opens a PROC-10 work order |
| Actuator outcome per command ID | Platform reconciliation, ACT-08 | The platform joins each actuator outcome to the command record through command ID and correlation ID. An outcome with zero matching sensor reports leaves the step blocked |
| Last command outcome at restore | ACT-10, ACT-03, platform reconciliation | On restore after power or network loss (EX-07), the controller reports door state, latch state, occupancy value, tamper value, fault flags, and last command outcome per compartment. HW-OFFLINE Section 7 governs each in-flight step |
| Signal absence flags | ACT-10, A10 profile maintenance | The platform records a missing-signal flag on the step record where a required signal stays absent on the model. ACT-10 corrects the profile record or ACT-08 records an inspection outcome per step |
| Version readout | ACT-10, platform binding record | The controller reports firmware and protocol versions at registration, provisioning, reconnect, and change. Section 6 governs mismatch handling |
| Skew and session readout | ACT-10, A15 health handling | The platform derives skew flags and session change records (EVT-12) from receipt records. ACT-10 reviews repeated skew flags. A15 consumes freshness inputs under Section 7 |

Writers state one diagnostics rule: a readout proves device-reported facts at the device timestamp, subject to clock skew (Section 4). A readout completes zero business steps. Repair completion alone returns zero compartments to service. ACT-03 verifies fresh readings and a passing test cycle before return to service, under the maintenance exit rule in the state model Section 7.2.

## 6. Firmware version tracking and compatibility policy

Writers state an evidence bar ahead of a compatibility claim. The bar applies to each capability in this document and to each sibling Phase 10 capability claim.

1. **Binding record.** ACT-10 registers controller ID, bank ID, firmware version, and protocol version per device binding through the platform API or CLI. The binding record ties one controller to one tenant, one facility, and one bank at a time and carries manufacturer, model, and controller revision references from the hardware catalog sibling document.
2. **Exact evidence bar.** A capability claim requires a profile record naming manufacturer, exact model, controller revision, and firmware version, plus a passing provisioning test on that combination. Writers copy zero capability across models, across controller revisions, and across firmware steps. A firmware step between two tested versions holds capability as Unknown until a test record covers the new version.
3. **Mismatch handling.** A firmware or protocol mismatch at provisioning or reprovisioning moves the device to ProvisioningFailed. The platform records both versions in the audit event and holds acceptance. ACT-10 corrects the firmware or the profile record and repeats the test cycle. Command issue and acknowledgement alone pass zero tests.
4. **Change handling.** A firmware change or a replacement controller moves the device to ReprovisioningPending. The platform repeats the provisioning test cycle before acceptance resumes. ACT-03 acceptance returns the device to AcceptedInService on a confirmation match.
5. **Version readout duty.** The controller reports version facts at registration, provisioning, reconnect, and change (Section 5). The platform suspends capability claims for a binding with an Unknown version until ACT-10 records the version and a test cycle passes.
6. **Compatibility matrix home.** The hardware compatibility matrix sibling document owns the per-model and per-firmware matrix rows. This document owns the bar: zero rows in the matrix carry a supported value with zero exact-model and exact-firmware evidence behind the row.

Writers claim zero firmware update mechanism, zero rollback mechanism, and zero remote update duty for a named model. Each mechanism reads Unknown pending vendor evidence in the profile record.

## 7. Health scoring inputs (Proposed)

A15 proposes health inputs for a per-device and per-compartment health view. Writers mark each input Proposed. Writers fix zero formula, zero weight, and zero threshold value in this document. A health score proves zero physical facts and overrides zero assignment exclusion, zero PHY-UNKNOWN entry, and zero command refusal.

| Input | Source record | Direction for review |
|---|---|---|
| Heartbeat and telemetry freshness | Receipt records under Section 3, EVT-12 session records | Longer gaps raise review priority for ACT-10 and ACT-03 |
| Offline episodes and duration | SM-DEVICE DegradedOffline audit events, last contact time | Repeated or long episodes raise review priority |
| Fault episodes | PHY-FAULT entries, DoorFault reason codes, PROC-10 work orders | Repeated faults on one door raise review priority for ACT-08 and ACT-10 |
| Tamper alerts | EVT-04 TAMPER-ALERT records | Each alert raises review priority for ACT-03 and ACT-11 |
| Clock skew flags | Dual timestamps under Section 4 | Repeated flags raise review priority for ACT-10 |
| Command timeouts and rejections | EVT-11 records per reason, acknowledgement timeouts | Rising counts raise review priority for ACT-10 |
| Firmware mismatch state | Binding record, ProvisioningFailed audit events | A mismatch holds the device out of acceptance under Section 6 |
| Missing-signal flags | Step records under Section 2 | A persistent missing signal raises profile review for A10 and ACT-10 |

Writers state one scoring rule: A15 with A10 owns the formula decision after fleet evidence exists. Dashboards display input values beside a score. A score with zero displayed inputs supports zero maintenance decision.

## 8. Retention pointer

DATA-TELEMETRY owns storage, rollup, and retention for each signal class in Section 2. This document sets zero retention period, zero chunk interval, and zero rollup window. Period values read Unknown per tenant policy and device profile under DATA-TELEMETRY Sections 3.2 and 5. Custody and audit records generated from tamper episodes sit in the transactional store under DATA-TELEMETRY Section 2. Legal hold duties sit in DATA-TELEMETRY Section 6. Readers follow DATA-TELEMETRY for each retention value.

## 9. Open decisions

| # | Decision | Owner role | Impact |
|---|---|---|---|
| 1 | Per-model signal inventory: door resolution, latch sensor, occupancy method, tamper signal, power reporting, temperature sensor fit and location, actuator report granularity | A10-iot-hardware-architect with ACT-10 Hardware Integrator | Section 2 availability Unknown per model |
| 2 | Heartbeat interval, stale threshold, and assignment withdrawal timing per device class and tenant | A10-iot-hardware-architect with tenant policy | Section 3 threshold values Unknown |
| 3 | Clock skew tolerance and skew flag threshold per device class, sync mechanism per model | A10-iot-hardware-architect with A12-security-architect | Section 4 tolerance value Unknown |
| 4 | Diagnostics readout set and fault code list per model | A10-iot-hardware-architect with ACT-10 | Section 5 readout availability Unknown per model |
| 5 | Firmware update, rollback, and remote management mechanisms per model | A10-iot-hardware-architect with vendor evidence | Section 6 mechanism claims Unknown |
| 6 | Health score formula, weights, and review thresholds | A15-performance-sre-engineer with A10-iot-hardware-architect | Section 7 inputs Proposed, formula open |
| 7 | Retention periods per signal class | A9-data-multitenancy-architect with A13-privacy-compliance-specialist | Section 8 pointer to DATA-TELEMETRY |

## 10. Traceability

Writers trace signal rows to Sections 3.2 and 6 of the state model, heartbeat and threshold rows to SM-DEVICE Sections 3, 5, and 7, fault rows to SM-DOOR Sections 5 and 7, event rows to EVT-01, EVT-02, EVT-03, EVT-04, EVT-11, and EVT-12 in domain events and commands, version rows to SM-DEVICE registration and mismatch transitions, and retention rows to DATA-TELEMETRY Sections 3 and 5. Writers trace offline entry to EX-01, stale command handling to EX-05 and DIV-08, and restore readout duties to EX-07 and DIV-06. Writers claim zero implementation, zero fleet measurement, and zero vendor evidence from a citation.

## 11. Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A10-iot-hardware-architect | Initial Phase 10 draft: signal catalogue per signal with Unknown evidence, heartbeat and stale duties, clock trust rule, diagnostics duties, firmware evidence bar, Proposed health inputs, retention pointer to DATA-TELEMETRY | |
