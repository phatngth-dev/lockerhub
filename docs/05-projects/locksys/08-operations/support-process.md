# LockSys Support Process

Governing standard: ISO/IEC/IEEE 12207:2017 life cycle process context and ISO/IEC/IEEE 15289:2019 documentation practice, following the roles and runbook conventions in this documentation set without stating unverified section numbers.
Owner role: Support and Operations (`docs/01-roles/support-operations.md`).
Reviewers: DevOps and SRE, QA Engineer, Technical Writer, Delivery Manager roles.
Status: Proposed. Writers restate the support duties the sources name for the Support Agent actor (ACT-12) and the runbooks in [runbook.md](runbook.md). Writers state contact channels, response targets, and staffing as Unknown where no source states them.

## 1. Purpose and scope

The Support Agent handles customer issues, tracks resolutions, and manages escalation, per the SRS actor table in [../01-requirements/srs.md](../01-requirements/srs.md). Writers scope this process to tenant and end-user reports against a built LockSys release. Writers state no live support operation exists yet because no release has shipped. Writers mark every step below as the intended process for the first release.

## 2. Intake

1. The Support Agent records the reporter, the tenant, the facility and locker where relevant, the symptom in the reporter's words, and the time the symptom first appeared.
2. The Support Agent checks the known issues list in [../07-release/release-notes.md](../07-release/release-notes.md) and the runbooks in [runbook.md](runbook.md) for a matching procedure.
3. The Support Agent assigns a severity label from the labels the sources state. Writers state severity definitions as Unknown until the QA Engineer records them in [../06-verification/test-strategy.md](../06-verification/test-strategy.md). Until then the Support Agent records the impact in plain words on the ticket.

Writers state intake channels (email, phone, portal, chat) as Unknown in the sources. Writers state response time targets as Unknown. Writers invent no service level.

## 3. Triage and routing

| Report type | Route to | Source basis |
|---|---|---|
| Locker will not open, invalid credential, guest pass problem | Access and Credentials handling with the Site Manager, using the credential flow in [../04-design/ux-flows.md](../04-design/ux-flows.md) Section 2 | FR-018 to FR-024 in `access-credentials.md` |
| Parcel deposit or pickup failure, overdue parcel | Parcels handling with the Site Manager | FR-025 to FR-030 in `parcels.md` |
| Payment declined, invoice question, plan charge question | Billing handling with the Finance Manager | FR-055 to FR-060 in `billing.md` |
| Device offline, locker fault, telemetry gap | Runbook Section 3 in [runbook.md](runbook.md), then Maintenance | FR-009, FR-010, FR-061 in `facilities.md` and `maintenance.md` |
| Suspected cross-tenant data exposure | Runbook Section 4 in [runbook.md](runbook.md) immediately. The Support Agent preserves evidence and escalates before any customer reply. | ADR-002 in [../03-architecture/sad.md](../03-architecture/sad.md) |
| Account lockout after failed attempts | Tenant Admin or administrator unlock path | FR-022 in `access-credentials.md`; EXPERIENCE.md authentication table |

## 4. Problem reports and escalation

1. The Support Agent files a problem report from the template in `docs/02-templates/problem-report.md` for every defect that needs engineering work. The report carries steps to reproduce, expected and actual behaviour, and the artifact evidence the reporter holds.
2. The Support Agent links the report to the FR identifier in [../01-requirements/srs.md](../01-requirements/srs.md) and to the test hook in [../06-verification/test-plans.md](../06-verification/test-plans.md) where a hook covers the behaviour.
3. The Support Agent escalates to the DevOps and SRE role for outage, deployment, backup, and isolation incidents by following the matching section in [runbook.md](runbook.md).
4. The Support Agent escalates to the Delivery Manager for scope, release, and customer commitment questions. Writers state escalation contacts by name as Unknown.

## 5. Resolution and customer communication

1. The Support Agent records the resolution steps, the verifying evidence, and the reporter confirmation on the ticket.
2. The Support Agent tells the reporter what changed in plain language and states any remaining limitation from the release notes known issues list.
3. The Technical Writer converts repeated customer questions into guide updates in [../09-user/user-guide.md](../09-user/user-guide.md) or [../09-user/tenant-admin-guide.md](../09-user/tenant-admin-guide.md) at the next guide revision.
4. The Support Agent closes the ticket only after the reporter confirms the outcome or after the recorded response window expires. Writers state the window length as Unknown in the sources.

## 6. Privacy and evidence handling in support

1. The Support Agent never attaches a tenant data export to a ticket. The tenant lifecycle runbook in [runbook.md](runbook.md) Section 5 delivers export links only to a verified tenant admin.
2. The Support Agent redacts personal data from screenshots before filing a problem report and records the redaction on the ticket.
3. The Support Agent preserves audit records for isolation incidents and hands custody questions to the Security Auditor role. Writers state retention periods for support tickets as Unknown in the sources.

## Traceability and status note

Writers trace the Support Agent role to ACT-12 in [../01-requirements/srs.md](../01-requirements/srs.md), routing rows to the module files named in each row, and incident steps to [runbook.md](runbook.md). Writers mark this process Proposed until a shipped release exercises it and an owner records the first ticket cycle.
