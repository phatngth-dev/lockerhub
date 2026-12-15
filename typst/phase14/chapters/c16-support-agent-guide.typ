
= LockSys Support Agent Guide (UG-SUPPORT)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: UG-SUPPORT - owner: A18-technical-documentation-engineer - status: draft - evidence status: proposed_]]

Owner: A18-technical-documentation-engineer with A7-dotnet-backend-architect backend input. Reviewers: A7-dotnet-backend-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown. This guide proves zero product implementation.

Zero live LockSys system backs the steps in this guide at the baseline commit in the front matter. Writers mark each procedure, grant, and command Proposed. A step in this guide states a duty for build, training, and service design. A step claims zero executed case and zero service result.

Checker note for parallel writers: Phase 14 writers produce sibling guides and commercial, support, and release documents in the same run. Writers name sibling Phase 14 documents by title in words and link zero sibling Phase 14 file from this guide. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

Readers find full source paths and freeze details in the source freeze manifest. Writers cite zero archive paths in this guide.

== 1. Purpose and scope

A18 writes this guide for Phase 14 activity 2 and activity 3: support tiers, service desk intake, triage, escalation, vendor support boundary, severity, and customer communication, applied to the support agent role guide. A7 carries backend input on lookup commands, duty boundaries, and audit references.

The Support Agent (ACT-12) uses this guide for first-line case work: intake, triage questions, assignment and device read-back, credential reissue help, queue reconciliation help, invoice question routing, governed elevation requests, knowledge base upkeep, and handoff to Tier 2 and vendor queues.

Writers take each standing right and elevation rule from the frontend security and session model (APP-SECUI) Sections 8, 9, and 10, and from SEC-015 in the security requirements catalogue cited in APP-SECUI. Writers take each support command from the CLI command catalog (CLI-CATALOG) CLI-12, CLI-17, and CLI-18 and from the CLI architecture (CLI-ARCH). Writers take each authentication and tenant rule from the authentication, tenant propagation, and idempotency standard (API-AUTHIDEM).

Writers state the tier model, the service catalogue, severity definitions, and response timers in companion support documents named in Section 2. This guide states the agent script and the agent duties. This guide invents zero severity level, zero response timer, zero price, and zero refund rule.

== 2. Companion documents named in words

Writers name each companion Phase 14 document by title in words at issue. Writers link zero sibling Phase 14 file from this guide. The coordinator links each confirmed sibling path at integration after the Phase 14 gate confirms the path.

- The companion support document titled Support Model and Service Catalog holds the tier definitions, the service catalogue, standing grants per tier, and vendor boundary summary.
- The companion support document titled Incident Intake and Escalation (label SUP-INTAKE) holds the severity definitions, intake fields, escalation triggers, and customer communication timers.
- The companion support document titled Customer and Vendor Support Boundaries holds the vendor queue rules and the customer producer duties.
- Companion commercial documents titled Pricing and Entitlements, Usage Metering and Billing Lifecycle, and Payment Provider Boundary hold the pricing, metering, invoicing, and payment provider rules for invoice questions. Section 5.3 routes each invoice question type to the governing title.

== 3. Standing access and duties

APP-SECUI Section 9 states the standing grant. ACT-12 holds rental lookup, parcel oversight, and dashboard read scopes. ACT-12 holds zero approval right over a refund, a billing change, or evidence custody detail (SEC-015). A scope narrows a role and expands zero role rights (API-AUTHIDEM Section 5).

The Support Agent (ACT-12) follows five standing duties on each case:

+ The Support Agent (ACT-12) signs in with MFA for office sessions and elevated scopes and confirms the tenant name shown in the surface header before the agent opens a tenant record.
+ The Support Agent (ACT-12) works inside one tenant scope per case. The agent stops at a `tenant_mismatch` response, returns to the tenant selector, and records the security log reference (APP-SECUI Sections 5 and 10).
+ The Support Agent (ACT-12) records references and zero values. The case record carries tenant, compartment, assignment, credential reference, command reference, correlation reference, trace identifier, and timestamps. The case record carries zero PIN value, zero QR payload value, zero token value, and zero webhook signing secret (SEC-026).
+ The Support Agent (ACT-12) runs read-back commands inside the standing grant: assignment lookup (CLI-12), locker and device diagnostics (CLI-08), audit export (CLI-17), and event replay inspection (CLI-18, read-only with zero replay execution).
+ The Support Agent (ACT-12) requests a governed elevation for work outside the standing grant under Section 6. The agent performs zero elevated action on a standing session.

A denied screen renders zero protected content. Facet hiding in the interface passes zero test. The platform API enforces each decision (APP-SECUI Section 10). The Support Agent (ACT-12) treats a denial message as a stop signal and routes the case under Sections 5 and 7.

== 4. Triage script

Writers assign severity, set communication timers, and trigger escalation from the companion document titled Incident Intake and Escalation (SUP-INTAKE). The agent follows the seven steps in Table 1 on each intake. The agent records the answer for each step in the case record.

\_Table 1. Triage script for the Support Agent (ACT-12)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Step*], [*Agent action*], [*Record in the case*]), [1. Identify the tenant and the caller], [The agent confirms the caller identity through the service desk channel, names the tenant slug and tenant identifier in the case, and confirms the tenant shown in the surface header matches the case tenant.], [Tenant slug, tenant identifier, caller role in words, channel name], [2. Identify the compartment and the work record], [The agent asks for the facility identifier, the compartment or locker identifier, and the assignment, rental, or parcel identifier where the caller holds a reference.], [Facility identifier, compartment identifier, assignment or rental or parcel identifier], [3. Identify the command references], [The agent asks for the credential reference (reference only), the command or correlation reference from the holder screen, the trace identifier from a problem response, and the error code value where the surface showed a problem. The agent maps the work to a CLI command reference: CLI-12 for assignment lookup, CLI-13 for a credential revoke preview, CLI-17 for an audit export, CLI-18 for event inspection, CLI-08 for diagnostics.], [Credential reference, command reference, correlation reference, trace identifier, error code value, CLI command reference], [4. Read back current state], [The agent runs a read-only lookup inside the standing grant and quotes the returned state in the case. The agent uses the evidence ladder wording in Section 5.2 for door steps.], [Lookup time in UTC, returned state in words, record identifiers], [5. Classify the case], [The agent assigns severity from SUP-INTAKE, marks evidence custody involvement, marks billing involvement, and marks device involvement.], [Severity label from SUP-INTAKE, custody flag, billing flag, device flag], [6. State the next action], [The agent tells the caller the next action, the owner queue, and the update interval from SUP-INTAKE in plain words.], [Next action text, owner queue name, update promise from SUP-INTAKE], [7. Close or hand off], [The agent closes the case with a resolution summary or hands off the packet under Section 7.], [Resolution summary or handoff packet reference])]]

Sample values in Table 2 illustrate the record shape. Sample values carry sample labels and prove zero live record.

\_Table 2. Intake record fields (Proposed)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Field*], [*Sample value label*], [*Agent duty*]), [Tenant identifier], [`sample-tenant-001` (sample value)], [Confirm against the surface header before record access], [Compartment identifier], [`sample-locker-1042` (sample value)], [Quote in each holder facing message], [Assignment or rental identifier], [`sample-assignment-881` (sample value)], [Use for CLI-12 lookup], [Credential reference], [`sample-credential-5521` (sample value, reference only)], [Record the reference. Record zero credential value.], [Command and correlation references], [`sample-command-441` and `sample-correlation-441` (sample values)], [Join the authorization record, the command, the ack, and the evidence set], [Trace identifier and error code], [`sample-trace-1001` and `validation_failed` (sample values)], [Quote in each Tier 2 and vendor handoff], [Device identifier], [`sample-device-07` (sample value)], [Use for CLI-08 diagnostics where a device step applies])]]

The agent asks zero holder for a PIN value, a QR payload value, or a token value. The agent asks the holder for reference identifiers shown on the holder screen and for times shown in text on the holder screen. A holder screen shows credential expiry in text before the wallet gate opens (APP-SECUI Table 1, SURF-03 row). The agent records the expiry time and the lock state in words.

The agent stops the script at three signals. A `tenant_mismatch` response stops record access and routes the case to the security log path. A `not_found` response for a foreign tenant identifier renders zero existence signal for the foreign record and the agent records zero protected content (APP-SECUI Section 10). An evidence clearance denial returns HTTP 403 and the agent routes the case to an evidence grant holder under Section 7 with zero custody content in the case record.

== 5. Common tasks

=== 5.1 Credential reissue help

The agent helps the holder and the issuer complete a reissue. The agent performs zero step alone. APP-SECUI Section 8 states the issue, revoke, and replace duties on the credential administration screen.

The Support Agent (ACT-12) follows six steps:

+ The Support Agent (ACT-12) confirms the holder identity, the tenant, the compartment scope, and the assignment state through CLI-12 lookup.
+ The Support Agent (ACT-12) reads the credential state in words: active, locked with lock expiry time, expired with expiry time, discharged, or revoked. Five failures lock a credential for 30 minutes and ten failures revoke a credential under the Proposed rule in APP-SECUI Section 8. A success resets the failure counter. The revocation numeric target reads Unknown and KPI-06 carries the measurable definition (APP-SECUI Section 8).
+ The Support Agent (ACT-12) records the loss report reference or the issuer instruction reference for a revoke. The agent records zero credential value.
+ The Support Agent (ACT-12) previews a revoke through CLI-13. A bare invocation renders the preview with zero request sent and zero state change. The agent quotes the preview target in the case and routes the confirming revoke to a holder of the `credential:revoke` scope or to an elevation grant under Section 6. ACT-03 approval applies where the assignment stays live (CMD-06, cited in APP-SECUI Section 8).
+ The Support Agent (ACT-12) confirms the replacement duty to the holder in plain words: the revoked credential carries zero reactivation path and the replacement credential carries a new identity with a new scope record and a stated expiry time or use count.
+ The Support Agent (ACT-12) records the revocation record reference, the session termination count where the platform reports a count, the holder notice state, and the trace identifier. The platform writes an audit event naming issuer, holder, scope, and expiry rule with zero credential value in a list, a log, or a preview.

The agent never reactivates a revoked credential. The agent never sends a credential value through chat, email, or the case record. The agent routes a locked credential case to the lock expiry time shown in text and offers the reissue path through support after the lock clears or after a revoke and replace decision from the issuer.

=== 5.2 Queue reconciliation help

Field surfaces queue confirmations during a connection loss. Support helps the operator reconcile the queue on reconnect. APP-SECUI Sections 2 and 6 state the governing rules.

The Support Agent (ACT-12) follows five steps:

+ The Support Agent (ACT-12) confirms the tenant, the compartment, and the assignment through CLI-12 lookup before the operator sends a queued item.
+ The Support Agent (ACT-12) confirms zero queued mutation submits from an expired screen copy after sign-in. The surface revalidates each queued item against the live assignment, credential state, and record version before a send (SEC-002, APP-SECUI Section 2).
+ The Support Agent (ACT-12) confirms the operator takes a fresh door command under a new correlation identity for each still-valid intent. The operator and the surface replay zero expired command. Zero actuation follows an expired command (SEC-022, EVT-11, cited in APP-SECUI Section 6).
+ The Support Agent (ACT-12) reads the timeout state in the ladder wording: a missing acknowledgement converts to `device_timeout` and a missing controller session converts to `device_offline`. The surface holds the step and alerts ACT-03 through the platform record. A duplicate acknowledgement reconciles to the single recorded effect.
+ The Support Agent (ACT-12) inspects the event record through CLI-18 with zero replay execution and records the correlation reference that joins the authorization record, the command, the ack, the sensor evidence set, and the completion or divergence record.

Writers state the ladder rule for agent wording. Command submission proves zero physical completion. An acknowledgement proves controller acceptance for one command. Sensor evidence proves completion in a join with the digital record for the same compartment and the same correlation reference (APP-SECUI Section 6). The agent quotes the ladder step name from APP-SECUI Table 5 in each case update and states zero shorthand completion claim on a partial evidence set.

=== 5.3 Invoice question routing

The Support Agent (ACT-12) holds zero approval right over a refund and a billing change (SEC-015). The agent answers invoice questions from the governing commercial document for the question type and routes the decision to the commercial owner. Writers name each governing document by title in words. Writers claim zero price value and zero commercial rule in this guide.

\_Table 3. Invoice question routing by title (Proposed)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Question type from the caller*], [*Governing companion document by title*], [*Agent action*]), [Plan name, entitlement limit, feature access for a tenant], [Pricing and Entitlements], [Confirm the tenant and plan reference from the record. Quote the entitlement text from the governing document. Route a plan change request to the commercial owner queue.], [Invoice line meaning, usage quantity, metering window, subscription state], [Usage Metering and Billing Lifecycle], [Record the invoice reference, the line reference, the period dates, and the `traceId` value where the surface showed a problem. Route the explanation or correction request to the commercial owner queue.], [Payment method failure, provider decline text, payment receipt question], [Payment Provider Boundary], [Record the provider reference text shown to the caller and the time in UTC. Ask zero cardholder for card data. Route the case to the commercial owner queue at the provider boundary.], [Refund request, credit request, billing change request], [Usage Metering and Billing Lifecycle with approval from the commercial owner], [Record the request in the caller words. Promise zero outcome. Route the case for a decision from a holder of the approval right.])]]

The agent records the tenant identifier, the invoice or account reference where the platform exposes a reference, the period, and the question text. The agent records zero card value, zero bank value, and zero credential value. Payment provider duties stay at the provider boundary under the governing commercial document. A12 holds PCI scope review with the billing module owner per the API architecture boundary statement in the API architecture Section 4.2. This guide assigns zero PCI scope outcome.

=== 5.4 Read-back and export help

The agent runs four read-only commands inside the standing grant and quotes each output reference in the case:

- CLI-12 `lockerhub assignment lookup <lockerId>` returns assignment state, rental reference, and expiry time for support or site grant holders.
- CLI-08 `lockerhub locker diagnostics <lockerId>` and `lockerhub device diagnostics <deviceId>` return door state, last telemetry time, and alerts in words.
- CLI-17 `lockerhub audit export` writes the audit record set for a window to a file with zero credential value and prints the audit reference on stderr.
- CLI-18 `lockerhub event replay inspect <eventId>` returns the event type, tenant, occurrence time, and schema version with zero replay execution.

Each command sends the agent credential to the platform API on each call. The API enforces the same scope and role decision as the office web surface. Zero CLI flag grants authority past the API decision (CLI-ARCH Section 1).

== 6. Governed elevation procedure

Writers govern support elevation as a time-boxed grant (APP-SECUI Section 9). An elevation expands zero standing role rights past the grant record. A scope narrows a role. The grant carries a narrow scope for one record class.

\_Table 4. Elevation steps (Proposed)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Step*], [*Duty*], [*Record*]), [1. Request], [The Support Agent (ACT-12) names the case, the target record, the requested scope, and a reason in text. The screen shows the zero default rights of ACT-12 beside the request.], [Request record with agent identity, tenant, target record, scope request, reason text, time], [2. Approval], [A named approver approves or denies the request. The screen names the approver identity and the approval time. The screen blocks self-approval. The approver list per tenant reads Unknown pending an A12 ruling.], [Approval record with approver identity and time, or denial record], [3. Step-up], [The surface completes an MFA step-up for the elevated scope (SEC-002).], [Step-up result on the grant record with zero credential value], [4. Use], [The agent works inside the granted scope, the one record class, and the grant window. The screen shows grant start, grant expiry, and a countdown in text.], [Audit record per use with actor, tenant, endpoint, and trace identifier (SEC-025)], [5. Expiry or close], [Expiry returns the surface to the denied state for the elevated facet. The agent records the close outcome in the case.], [Expiry record and case close summary])]]

Writers mark each numeric value in Table 4 Unknown. The grant duration value reads Unknown. The scope catalogue for elevation grants reads Unknown. A12 owns each value with A14 review (APP-SECUI Section 12). The agent states the expiry time from the grant record in each case update and plans zero work past the expiry time.

Writers state three boundaries for elevation:

- \_Door operations stay outside the grant.\_ The Support Agent (ACT-12) issues zero door command under an elevation grant. The agent opens zero door, locker, or device. Emergency access belongs to a named authorizer with a personal credential, a second authorized person under the Proposed dual control default, and a post-opening inspection duty (APP-SECUI Section 7). Support elevation grants zero emergency access right.
- \_Evidence detail stays closed.\_ Evidence detail stays closed to ACT-12 past an elevation grant request. ACT-07, ACT-11, and an administrator with an evidence grant hold the Evidence facet. A clearance failure returns HTTP 403 with zero custody content (APP-SECUI Section 10).
- \_Billing approval stays outside the grant.\_ The agent requests zero elevation for a refund approval or a billing change under the standing rule in SEC-015. Section 5.3 routes each billing decision to the commercial owner queue.

Each request, approval, use, and expiry writes an audit record with actor, tenant, endpoint, and trace identifier (SEC-025). The agent quotes the grant reference and the trace identifier in the case record and records zero credential value.

== 7. Handoff to Tier 2 and vendor queues

Writers hold tier definitions, response timers, and queue names in the companion document titled Support Model and Service Catalog. Writers hold vendor queue rules in the companion document titled Customer and Vendor Support Boundaries. Writers hold severity definitions and escalation triggers in the companion document titled Incident Intake and Escalation (SUP-INTAKE). Writers name each document by title in words at issue.

The Support Agent (ACT-12) hands off a case at three triggers: work outside the standing grant after an elevation denial or expiry, a severity trigger from SUP-INTAKE, and a record class owned by a specialist queue (evidence custody, billing approval, security denial review, device hardware).

\_Table 5. Handoff packet (Proposed)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Packet field*], [*Content duty*]), [Tenant and caller], [Tenant slug and identifier, caller role in words, contact channel], [Work record], [Facility identifier, compartment identifier, assignment or rental or parcel identifier], [References], [Credential reference with zero value, command reference, correlation reference, trace identifier, error code value, event identifier where CLI-18 applies], [Read-back results], [CLI-12 state, CLI-08 diagnostics values with device time and platform receipt time as dual timestamps, CLI-17 audit reference, CLI-18 event type and occurrence time], [Elevation state], [Grant reference, granted scope in words, grant expiry time, approval or denial record reference, or zero grant statement], [Customer impact], [Impact in plain words from the caller statement and the record state, severity label from SUP-INTAKE], [Actions tried], [Read-only steps from Sections 4 and 5 with times in UTC and zero mutation statement per step])]]

Tier 2 owns investigation past the ACT-12 standing scopes and past an expired elevation grant. The vendor queue owns kiosk and device hardware items inside a device profile record. Writers claim zero vendor capability per model at issue. A device profile record states door, occupancy, tamper, and battery reporting support per model before a case relies on a signal (API architecture Section 4.4). The agent sends the vendor queue the device identifier, the facility identifier, the diagnostics output reference, and the dual timestamps. The agent performs zero firmware action and zero direct device action.

The agent routes each specialist class to the owning queue in words: evidence custody to an evidence grant holder, billing decisions to the commercial owner queue under Section 5.3, repeated tenant mismatch and cross-tenant attempts to the security log path for A12 review, and emergency access cases to the authorizer path in APP-SECUI Section 7. The agent states the receiving queue name from the Support Model and Service Catalog in the handoff message and records zero promise on outcome or timing past the SUP-INTAKE text.

== 8. Knowledge base maintenance duties

The Support Agent (ACT-12) maintains knowledge base articles from closed cases. A18 owns this guide. A0 reviews each guide change. The agent drafts article changes and routes each change for review before publication.

\_Table 6. Knowledge base duties (Proposed)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Duty*], [*Trigger*], [*Output*]), [Draft a case article], [Case close with a repeatable resolution step], [Article draft with tenant scope statement, record references in sample form, command references, and ladder wording where a door step applies], [Correct a guide defect], [Field behaviour differs from a step in this guide], [Defect note to A18 and A0 with case references, the observed state in words, and a Proposed correction. The agent records the variance as Unknown or Contradictory in the case and invents zero workaround rule.], [Retire a stale article], [API, CLI, device profile, or companion document change removes a step], [Retirement note citing the governing change and the successor article title in words], [Review article quality], [Scheduled review per the documentation maintenance trigger in the governing document record], [Review record with reviewer identity, date, and disposition per article])]]

The agent writes zero credential value, zero PIN value, zero QR payload value, zero token value, zero card value, and zero evidence custody detail in an article. The agent writes sample-labelled identifiers in each example. The agent marks each article Proposed until a reviewer approves the article. A reviewer records the approval in the change log for the article set.

== 9. Negative states and stop rules

\_Table 7. Negative states for the Support Agent (Proposed)\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*State*], [*Trigger*], [*Agent action*]), [Denied, scope or role mismatch], [HTTP 403 `forbidden`], [Stop. Record the action name and record reference in text. Request a grant or hand off under Section 7. Render zero protected content claim in the case.], [Denied, tenant mismatch], [Token tenant claim differs from the path tenant], [Stop record access. Return to the tenant selector. Record the security log reference naming both tenant identities and the actor.], [Denied, foreign identifier], [Resource identifier from a second tenant under the caller scope], [Record a zero result outcome. State zero existence claim for the foreign record.], [Denied, evidence clearance failure], [ACT-12 opens the Evidence facet under a grant request], [Record zero custody content. Route the case to an evidence grant holder.], [Expired, session], [Token expiry or refresh failure], [Sign in again with MFA. Revalidate the pending intent after sign-in. Submit zero queued mutation from the expired screen copy.], [Expired, credential], [Credential expiry passes before presentation], [Show the expiry time in text to the holder. Route the holder to the reissue path in Section 5.1.], [Expired, command], [Command expiry passes before issue or at controller receipt], [Record the command reference and expiry time. Offer a fresh attempt under a new correlation identity through human action where the step stays valid. Replay zero expired command.], [Locked or revoked credential], [Five failures lock, ten failures revoke, or a revocation record stands], [Show the lock or revoke state and the lock expiry time where locked. Record zero credential value. Route the holder to Section 5.1.])]]

Writers trace Table 7 to APP-SECUI Section 10. Each check in this table holds Proposed status until test records exist.

== 10. Open values

\_Table 8. Open values and ruling owners\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*\#*], [*Value or decision*], [*Status*], [*Owner role*]), [1], [Elevation grant duration and scope catalogue], [Unknown], [A12 with A14 review], [2], [Support elevation approver list per tenant], [Unknown], [Security Engineer function with A12 review], [3], [Token lifetimes, refresh rotation rules, signing key rotation, password hashing parameters], [Unknown], [Security Engineer function with A12 review], [4], [Revocation numeric target and disconnected device propagation lag], [Unknown target; KPI-06 carries the definition], [Compliance Officer function (A13)], [5], [Guest credential duration], [Unknown, tenant configuration owns the value], [Compliance Officer function (A13)], [6], [Offline credential limit, cache validity window, queued confirmation window], [Unknown, fail-closed Proposed default], [Compliance Officer function (A13) with A12 review], [7], [Severity definitions, response timers, escalation triggers, communication intervals], [Owned by the companion document titled Incident Intake and Escalation (SUP-INTAKE)], [Support model owner in the companion document], [8], [Tier definitions, service catalogue entries, queue names, vendor boundary summary], [Owned by the companion documents titled Support Model and Service Catalog and Customer and Vendor Support Boundaries], [Support model owner in the companion documents], [9], [Pricing values, entitlement limits, invoice rules, payment provider duties], [Owned by the companion commercial documents named in Section 5.3], [Commercial owner in the companion documents])]]

== 11. Traceability and status note

Writers trace Section 3 to APP-SECUI Sections 9 and 10 and SEC-015. Writers trace Section 4 to SUP-INTAKE by title pointer, APP-SECUI Section 10, and CLI-08, CLI-12, CLI-13, CLI-17, and CLI-18. Writers trace Section 5.1 to APP-SECUI Section 8, SEC-006, SEC-007, and CMD-06. Writers trace Section 5.2 to APP-SECUI Sections 2 and 6, SEC-002, SEC-021, SEC-022, and EVT-11. Writers trace Section 5.3 to SEC-015 and the commercial document titles in Section 2. Writers trace Section 6 to APP-SECUI Section 9, SEC-002, and SEC-025. Writers trace Section 7 to the Support Model and Service Catalog, Customer and Vendor Support Boundaries, and SUP-INTAKE title pointers and to API-AUTHIDEM Section 5. Writers trace Section 8 to Phase 14 activity 7 document maintenance duties. Writers trace Section 9 to APP-SECUI Section 10. Writers trace Section 10 to APP-SECUI Section 12 and the companion document owners.

Writers mark this guide Proposed. Writers claim zero implementation, zero executed case, zero test execution, and zero approval from a citation. Approval record: none. Approver: Unknown. Date: 2026-12-15.

== 12. Change log

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A18-technical-documentation-engineer with A7-dotnet-backend-architect input], [Initial Phase 14 draft (UG-SUPPORT): triage script with tenant and compartment and command references and SUP-INTAKE severity pointer by title, credential reissue and queue reconciliation and invoice routing tasks, governed time-boxed elevation with zero door operations, knowledge base duties, and Tier 2 and vendor handoff boundaries by title], [Pending A7, A12, and A0 review])]]
