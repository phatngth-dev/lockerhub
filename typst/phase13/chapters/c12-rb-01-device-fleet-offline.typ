
= LockSys Runbook RB-01 Device Fleet Offline (RB-01)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: RB-01 - owner: A16-cloud-devsecops-architect - status: draft - evidence status: proposed_]]

Owner: A16-cloud-devsecops-architect, with A10-iot-hardware-architect hardware input and A11-messaging-integration-architect messaging input. Reviewers: A10-iot-hardware-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. Writers claim zero executed incidents and zero drill results from this runbook.

Checker note for parallel writers: Phase 13 writers produce sibling documents in `docs/15-platform-operations/` in the same run. Writers link siblings inside this folder from the runbook index. Link checks on sibling Phase 13 files outside this folder stay transient during the parallel run. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths in the source freeze manifest. Writers cite zero archive paths in this runbook.

== 1. Purpose and scope

A16 uses this runbook for a device fleet offline event: many controllers at one site or in one device group stop reporting fresh evidence at one time. The responder discriminates a network partition from a head-end failure, holds a fail-closed door posture, and returns devices to service on verified evidence per compartment. Writers take posture definitions from the offline and reconnect behavior document (HW-OFFLINE) Section 2, reconciliation duties from HW-OFFLINE Section 7, and recovery guards from HW-OFFLINE Section 8. Writers take containment order from the incident response and security operations document (SEC-IR) Section 4, row Door operations.

== 2. Trigger signals

Each signal states an alert in words. Writers hold each alert identifier, freshness threshold, and count threshold as Unknown pending the observability record and device profile records.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Signal in words*], [*Record the responder books*], [*Value status*]), [Fleet offline alert: heartbeat and telemetry receipt past the stale threshold across a site or device group], [Alert record with device identifiers, compartment identifiers behind each controller, first stale timestamp per device, and tenant scope], [Identifier Unknown. Stale threshold Unknown per HW-OFFLINE Section 2], [Last Will offline payload received for controllers in the group], [Broker session record per controller with receipt timestamp], [Threshold Unknown], [Gateway session churn alert: repeated connect and disconnect cycles per device], [Session change records per device with platform receipt timestamps], [Churn threshold Unknown per HW-OFFLINE Section 5], [Site report of network loss from ACT-03 Site Manager or ACT-10 Hardware Integrator], [Site report with reporter role, site identifier, report time, and local evidence named in words], [Report channel value Unknown], [Head-end failure signals: platform API, gateway, or broker unreachable from platform-side health records while site-local reports show live controllers], [Platform health record per surface with observation timestamps], [Identifier Unknown])]]

== 3. Severity pointer

The Incident Commander assigns SEV-1 to SEV-4 per the quality gates and release criteria document (QA-GATES) Section 5 on observed outcomes. Starting pointer: SEV-2 for a fleet offline event with zero safety outcome and zero tenant-escape outcome in records. Raise to SEV-1 on a safety outcome, a tenant-escape outcome, a secret disclosure, or a second physical or business effect for one identity in records. Lower to SEV-3 where each affected step holds in a recorded pending state with a recorded alternate path. Writers hold tier count thresholds and response clocks as Unknown per QA-GATES UK-07. SEC-IR Tier 4 covers a single device offline episode under inspection; a fleet event leaves Tier 4 at the first multi-device record.

== 4. Immediate containment

The responder holds each step in order. Each step names the actor role.

+ \_Incident Commander.\_ Open an incident record with runbook RB-01, fleet scope in device and compartment identifiers, first stale timestamp per device, and tenant scopes. Book the severity pointer from Section 3 with the observed outcomes that support the tier.
+ \_Gateway operator role.\_ Preserve gateway session records, heartbeat records, telemetry receipt records, and denial records for the fleet scope before any log rotation. Book record references in the incident record with zero secret values.
+ \_A10-iot-hardware-architect with ACT-10 Hardware Integrator.\_ Classify the event from platform-side evidence and site-side evidence per Section 5, Table 1. Book the classification with the evidence lines that support the class. Where evidence stays absent on a leg, book the leg as Unknown.
+ \_Platform door-control flow.\_ Refuse new door commands to each offline controller. Hold each assignment behind an offline controller in a pending state. Exclude each compartment behind an offline controller from new automatic assignment per HW-OFFLINE Section 2, row Offline controller.
+ \_ACT-03 Site Manager.\_ Alert site staff at each affected site. Hold holder-facing completion claims: tell zero recipients of a successful deposit or pickup for a step with zero server acknowledgement per HW-OFFLINE Section 4.
+ \_Platform door-control flow.\_ Complete zero business steps on stale evidence, retained values, or cached records. Mark each compartment with zero fresh shared evidence as PHY-UNKNOWN per HW-OFFLINE Section 2.
+ \_A12-security-architect.\_ Confirm the fail-closed posture for the fleet scope: zero offline unlock on a cached credential, zero automatic replay of a door command after restore, and firm expiry and dedup checks per HW-OFFLINE Section 3. Book the confirmation with actor role and timestamp.

== 5. Classification: network partition or head-end failure

The responder books one class per fleet scope from Table 1. A class with mixed evidence splits into per-site classes. Each line names the evidence source a reviewer can inspect.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Class*], [*Platform-side evidence*], [*Site-side evidence*], [*Posture*]), [Network partition], [Platform records show zero fresh heartbeat or telemetry from the fleet scope. Platform-side services pass health checks for surfaces outside the scope.], [ACT-03 or ACT-10 site report shows live local evidence at the site with zero shared freshness. Retained values and cached records diverge between sides per HW-OFFLINE Section 2.], [Each side record counts as stale. Zero step completes on a single side record. Reconcile on partition heal per HW-OFFLINE Section 7.], [Head-end failure], [Platform API, gateway, or broker health records show failure on the head-end surface. Session records stop across many sites or device groups at one time.], [Site reports show controllers live at the site with local evidence present.], [Platform completes zero steps and issues zero fresh commands from the head-end surface. Controller-local behavior reads Unknown per model per HW-OFFLINE Section 2, row Cloud unreachable.], [Controller or site power loss], [Heartbeat cessation across controllers behind one site power feed.], [Site power record from ACT-10 or ACT-03.], [Zero step completes from pre-loss intent. On restore, collect the restore report per HW-OFFLINE Section 8.], [Unknown], [One leg holds zero evidence.], [One leg holds zero evidence.], [Hold the fail-closed posture in Section 4. Book each missing evidence line by name. Reclassify on fresh evidence.])]]

== 6. Recovery steps

+ \_Gateway operator role.\_ Restore the failed leg per the class in Section 5: heal the partition, restore the head-end surface, or restore site power through ACT-10. Book restore start and end timestamps per surface.
+ \_Platform door-control flow.\_ Collect a fresh session record and a fresh heartbeat per controller on reconnect, with platform receipt timestamps per HW-OFFLINE Section 8, step 1.
+ \_ACT-10 Hardware Integrator.\_ Collect the restore report per compartment: door state, latch state, occupancy value, tamper value, fault flags, and last command outcome, each value with device time beside receipt time per HW-OFFLINE Section 8, step 2.
+ \_Platform door-control flow.\_ Reconcile each compartment door state to a named state on a fresh report, or hold the compartment in Unknown or DoorFault per HW-OFFLINE Section 8, step 3.
+ \_Platform door-control flow with ACT-03.\_ Run the reconciliation procedure in HW-OFFLINE Section 7 per in-flight step: freeze records in DIG-BLOCKED, collect fresh evidence, join on compartment and correlation identifiers, decide completed, blocked, or unknown, inspect through ACT-03 where evidence stays missing or conflicting, and complete, reopen, or route to a PROC-10 work order.
+ \_Human authorizer.\_ Reissue a fresh door command with new identifiers where a held step stays valid, after revalidation of assignment and credential state per HW-OFFLINE Section 7, step 7. Replay zero queued door command.
+ \_ACT-03 Site Manager.\_ Record acceptance per device where the HW-OFFLINE Section 8 guards pass, and return each reconciled compartment to assignment eligibility on fresh readings or an inspection record.

== 7. Verification and evidence record

The responder closes the incident with one evidence record. Each field carries a value or the word Unknown with the missing source named.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Content*]), [Incident and runbook identifiers], [Incident record identifier; RB-01], [Scope], [Tenant scopes, device identifiers, compartment identifiers, site identifiers], [Classification], [Class per Section 5 per site scope, with evidence record references per line], [Timestamps], [First stale timestamp per device; classification time; restore start and end per surface; first fresh report time per compartment; acceptance time per device], [Door posture], [Count of compartments held in PHY-UNKNOWN, count reconciled, count in DoorFault, count returned to assignment eligibility], [Command counts], [Commands refused to offline controllers; expired rejections; duplicate suppressions with reason duplicate; fresh reissues by human action], [Step outcomes], [Per in-flight step: completed, blocked, reopened, or unknown, with evidence or inspection record references], [Actor roles], [Role per containment and recovery step with step timestamps], [Unknown fields], [Each missing value by name: alert identifiers, stale threshold, churn threshold, controller-local behavior per model], [Sign-off], [Incident Commander sign-off line with tier rationale and open items])]]

== 8. Escalation

Escalate to the Incident Commander at step 1 in Section 4 with the severity pointer and observed outcomes. The Incident Commander holds severity decisions per SEC-IR Section 8 and GOV-RACI DEC-RACI-11, with the Operations Lead role Accountable. Route security disposition to A12-security-architect per SEC-IR Section 4. Route device fault facts to ACT-10 Hardware Integrator and site outcomes to ACT-03 Site Manager. Route personal-data facts to A13-privacy-compliance-specialist for counsel handling per SEC-IR Section 5. Writers hold each notification timeline as Unknown until Legal Counsel records a determination.

== 9. Rollback and abort criteria

+ \_Abort return to assignment\_ for a compartment with zero fresh report or with conflicting restore reports. Hold the compartment in Unknown or DoorFault. Route the compartment to ACT-08 maintenance through a PROC-10 work order and keep the compartment out of assignment.
+ \_Abort classification\_ to Unknown where a leg holds zero evidence. Hold the Section 4 posture. Reclassify on a fresh evidence record.
+ \_Abort bulk replay\_ where dedup counts show a second business record for one correlation identity. Stop the replay run. Book the duplicate lines with command and event identifiers. Raise the severity pointer per QA-GATES Section 5.
+ \_Rollback of a released freeze\_ needs a recorded custodian or ACT-03 disposition per step. Writers edit zero prior record to lift a hold.

== 10. Open values

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Value*], [*Status*], [*Owner role*]), [Alert identifiers for fleet offline and session churn signals], [Unknown], [A16-cloud-devsecops-architect with A10 and A11 input], [Heartbeat stale threshold and assignment withdrawal timing per posture], [Unknown per HW-OFFLINE Section 9], [A10-iot-hardware-architect with tenant policy], [Retry backoff, rate limit, and dedup retention values], [Unknown per HW-OFFLINE Section 5], [A11-messaging-integration-architect with A15-performance-sre-engineer], [Controller-local behavior per model in cloud unreachable posture], [Unknown per model], [A10-iot-hardware-architect with ACT-10 evidence], [Tier count thresholds and response clocks], [Unknown per QA-GATES UK-07], [QA Lead with A14; Sponsor as approver])]]

== 11. Traceability and drill pointer

Writers trace posture rows and recovery guards to HW-OFFLINE Sections 2, 7, and 8, queue duties to HW-OFFLINE Section 4, containment order to SEC-IR Section 4, and severity assignment to QA-GATES Section 5. Writers trace the drill duty to RES-05 device fleet partition in the resilience and recovery test plan (QA-RESIL) Section 4, with RES-06 power loss mid-command as companion for the power loss class. A drill record follows the QA-RESIL Section 7 evidence duties. Writers claim zero drill result from this runbook.

Approval record: none. Approver: Unknown. Date: 2026-12-15.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A16-cloud-devsecops-architect], [Initial Phase 13 draft: RB-01 fleet offline runbook with partition and head-end discrimination table, fail-closed containment steps, HW-OFFLINE recovery sequence, evidence record format, and Unknown-value register], [Pending A10, A12, and A0 review])]]
