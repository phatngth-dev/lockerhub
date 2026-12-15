# LockSys Tenant Admin Guide

Governing standard: ISO/IEC/IEEE 26514:2022 user documentation, following the administrator guide template in `docs/02-templates/admin-guide.md`.
Owner role: Technical Writer (`docs/01-roles/technical-writer.md`).
Reviewers: Security Engineer, Backend Engineer, DevOps and SRE, Support and Operations, Compliance and Privacy roles.
Status: Proposed. Writers restate the Tenant Admin and Site Manager tasks for frames M1, M2, and M10 from the module files. No built interface backs these steps yet. Writers verify every step against the built product before the first release.

Audience: Tenant Admin (ACT-02) and Site Manager (ACT-03). Writers write in second person and warn before destructive actions. The Finance Manager (ACT-09) joins the billing tasks in Section 5.

## 1. About this guide

You use this guide to monitor your facilities on the dashboard (M1), manage lockers on the facility map (M2), and administer plans, invoices, and usage charges (M10). You need a Tenant Admin or Site Manager account with permission for the task. Writers state the permission matrix for each task as Unknown in the sources until the identity module fixes role permissions under FR-076.

## 2. Monitor operations on the dashboard (M1)

Goal: you read occupancy, device health, and active alerts for your facilities.

1. Open the dashboard for your tenant.
2. Read the summary cards for occupancy, alerts, active users, and revenue.
3. Read the occupancy view per zone and the alert feed. Act on critical alerts first.
4. Open the device health table and filter by site, zone, bank, and status.
5. Open a locker from the health table to reach the locker detail on frame M2.

You see data refresh without a page reload. FR-009 targets a refresh every 30 seconds and a load within 2 seconds for 1,000 lockers. Writers state both figures as targets under NFR-001 and FR-009 acceptance criteria. Writers claim no measured result.

Warning: dashboard figures scope to your tenant only. You report any figure from another tenant to the support process in [../08-operations/support-process.md](../08-operations/support-process.md) as a possible isolation incident.

Requirement trace: FR-008 and FR-009 in `facilities.md`. Frame: M1.

## 3. Manage facilities and lockers on the map (M2)

Goal: you create the facility hierarchy and keep locker states correct.

1. Create a site, then zones inside the site, then locker banks inside each zone, then locker units inside each bank under FR-008.
2. Set each site location data the hierarchy requires.
3. Open the locker map and select a locker to read the detail panel: status, size, location path, current assignment, and history.
4. Mark a faulty locker out of service through the maintenance path so the assignment engine excludes the locker.
5. Configure ADA parameters per zone under FR-011 and generate the compliance view for your facility.

You see parent and child links between site, zone, bank, and unit after each creation. Requirement trace: FR-008, FR-010, and FR-011 in `facilities.md`; out-of-service handling follows `maintenance.md`. Frame: M2.

Warning before destructive actions: you archive or remove hierarchy records only after you check active assignments on the lockers inside the record. Writers state the exact delete behaviour for hierarchy records as Unknown in the sources. You stop and contact support when active assignments exist.

## 4. Handle assignments and overrides

Goal: you correct a locker assignment when automation picks the wrong locker.

1. Open the assignment record for the parcel, asset, evidence item, or rental.
2. Choose manual override under FR-017 and record a reason.
3. Confirm the new locker. The system releases the original assignment, logs both assignments, and notifies the affected users.

You verify the override in the assignment history and the audit log. Requirement trace: FR-012 to FR-017 in `assignment-engine.md`. Writers flag one open point: whether policy blocks an override that breaks a security level rule stays unresolved in the contradiction log.

## 5. Administer billing and pricing (M10)

Goal: you define plans, review invoices, and track usage charges.

1. Define or edit subscription plans and pricing models under FR-085 and FR-086. Apply a plan template under FR-089 where a template fits.
2. Create and manage discount codes under FR-087 with usage limits and expiry dates.
3. Review plan comparison output under FR-088 before you change a customer-facing plan.
4. Open the billing view for payment methods under FR-055, monthly invoices under FR-056, and subscription charges under FR-058.
5. Review usage charges from metering under FR-059 and revenue reports under FR-060.
6. Export the report your finance review needs and store the export outside the ticket system.

Warning: plan price changes affect customer charges. You confirm the effective date and the affected tenant accounts before you publish a price change. Writers state the exact publish flow as Unknown until the built product defines it.

Requirement trace: FR-055 to FR-060 in `billing.md` and FR-085 to FR-090 in `pricing-plans.md`. Frame: M10.

## 6. Accounts, roles, and permissions

You manage organisation users under the identity module in `identity-users.md`: register users under FR-073, assign roles and permissions under FR-076, and review access in the audit log. Writers state the prebuilt role list per tenant as defined by FR-076 acceptance criteria and state custom role creation as available under the same requirement. You disable a departed user's access through your administrator process and verify the audit record. Writers state the exact disable steps and timing as Unknown in the sources beyond the FR-076 immediate-effect criterion.

Tenant lifecycle actions that belong to the Platform Admin sit outside this guide. You follow the runbook in [../08-operations/runbook.md](../08-operations/runbook.md) Section 5 for suspension, export, and deletion requests and you escalate through [../08-operations/support-process.md](../08-operations/support-process.md).

## 7. Data, privacy, and retention administration

You export tenant data only through the verified export path in the runbook. You never attach an export to a support ticket. You apply retention settings per module record: evidence retention under FR-041, tenant deletion anonymization under FR-007, and financial record retention in anonymized form under FR-007 acceptance criteria. Writers state legal hold handling for evidence as unresolved because no FR covers legal hold. You contact the Compliance and Privacy role before you delete any evidence record.

## 8. Monitoring, backup, and recovery administration

You check facility health on frame M1 and device health in the facilities module. You verify backups through the DevOps and SRE role under the runbook in [../08-operations/runbook.md](../08-operations/runbook.md) Section 6. Writers state backup verification steps for tenant admins as Unknown in the sources. You approve no restore yourself. You raise the request through support and the DevOps and SRE role plans the restore into an isolated environment first.

## 9. Troubleshooting and support escalation

| Symptom you see | Administrator action | Escalation target | Status |
|---|---|---|---|
| Dashboard shows stale occupancy | Refresh the view and check device health for the zone | Site Manager, then support process | Proposed, target figures only |
| Locker stuck in maintenance state on the map | Open the locker detail and the linked work order in `maintenance.md` | Maintenance Technician (ACT-08) | Proposed |
| Invoice total does not match usage | Compare the usage view under FR-059 with the invoice under FR-056 | Finance Manager (ACT-09) | Proposed |
| Plan change did not reach a tenant | Check feature flags under FR-003 and the flag cache timing in `tenants.md` | Platform Admin through support | Proposed |
| User reports account lockout | Confirm failed attempts under FR-022 and unlock through the administrator path | Support and Operations | Proposed |

## Traceability and status note

Writers trace dashboard tasks to FR-008 and FR-009, map tasks to FR-008, FR-010, and FR-011, override tasks to FR-017, and billing tasks to FR-055 to FR-060 plus FR-085 to FR-090, each in the module file named in the section. Writers trace frames to [../04-design/screens-reference.md](../../../../design/docs/screen-inventory.md). Writers mark this guide Proposed and record the reviewed product version as: none shipped.
