
= LMS and Frontend Audit

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: AUDIT-INTERN-LMS - owner: A19-independent-technical-auditor - status: draft - evidence status: source-presence-only_]]

Status: draft. Evidence status: source-presence-only. This file covers the three Angular LMS snapshots and the Publish/CityGym output folder. No frontend source maps to a LockSys FR directly.

== 1. Snapshot inventory

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 8, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Snapshot*], [*Files*], [*TypeScript*], [*Projects*], [*Package name*], [*Angular core*], [*Bootstrap*], [*Notes*]), [`May-17th-2024/pcmsmandai_lms`], [273], [144], [0], [`angular-admin-lte-demo`], [`~9.1.0`], [`^4.5.2`], [Includes `library/angular-admin-lte` with Angular `^7.2.3`], [`May-22th-2024/mandailms`], [292], [117], [0], [`mandai-lms`], [`^17.3.0`], [`^5.3.3`], [Angular 17 admin application], [`May-26th-2024/csit_lms`], [651], [271], [0], [`CS-Relacsys`], [`^17.0.0`], [`^5.3.2`], [Largest TypeScript surface], [`Publish/CityGym`], [304], [0], [0], [none], [none], [none], [Zero C\#, TypeScript, or project source; output artifact only])]]

No `.csproj`, solution, controller, entity, migration, or test project exists in the LMS snapshots. The audit did not run `npm install`, `ng build`, or `ng test`.

== 2. PCMS Mandai LMS

`pcmsmandai_lms` is an Angular 9 admin application with a local `angular-admin-lte` library built on Angular 7.2.3 and Bootstrap 4.5.2. It holds 144 TypeScript files, two Markdown files, and no .NET backend.

The package name `angular-admin-lte-demo` and the library folder indicate an admin dashboard template adapted for the project. The audit did not trace feature modules, routes, API clients, or authentication guards, so the actual PCMS feature surface stays Unknown.

== 3. Mandai LMS

`mandailms` is an Angular 17.3 admin application with Bootstrap 5.3.3. It holds 117 TypeScript files and one Markdown file. The package name `mandai-lms` names the product directly. The audit did not trace its API base URL, feature modules, or authentication flow.

== 4. CSIT LMS

`csit_lms` is an Angular 17.0 application with Bootstrap 5.3.2 and package name `CS-Relacsys`. It holds 271 TypeScript files and one Markdown file, the largest frontend source set in the archive. The package name suggests an administrative frontend for a Relacsys or CSIT backend, but the audit did not verify API coupling or deployment.

== 5. Publish/CityGym

`Publish/CityGym` holds 304 files with zero C\#, TypeScript, or project source. It is a built or deployed output folder. The audit counts it as an artifact and draws no implementation conclusion. It is not source evidence for CityGym features or LockSys UI.

== 6. Comparison with LockSys

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 3, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*LockSys area*], [*LMS evidence*], [*Match*]), [Tenant and admin UX FR-001 to FR-007], [Angular admin shells exist, no tenant, branding, flag, or SLA feature trace], [No presence], [Facilities and locker admin FR-008 to FR-017], [Admin dashboard templates and possible locker screens, but feature modules were not traced], [Unknown], [Billing and pricing UI FR-055 to FR-060, FR-085 to FR-090], [No billing, invoice, plan, or pricing module was read], [No presence], [Notifications FR-067 to FR-072], [No notification center or template UI was read], [Unknown], [Identity FR-073 to FR-078], [No login guard, SSO, MFA, or role screen was traced], [Unknown], [Design system and mockups], [Current LockSys design evidence lives in `design/mockups/` and screen inventory, not in these LMS apps], [No direct comparison])]]

The LMS snapshots are predecessor admin frontends. They do not implement the LockSys multi-tenant console, white-label branding, evidence workspace, key desk, maintenance board, or pricing analytics screens. They also do not prove that any current LockSys screen or design token was built.

== 7. Risks

- \_Framework age:\_ the PCMS snapshot uses Angular 9 and an Angular 7 library, while the other snapshots use Angular 17. The audit did not check support status, vulnerability state, or dependency compatibility.
- \_No build evidence:\_ no `node_modules`, build output, test result, or deployment record was used. Build and runtime status stay Unknown.
- \_No backend contract:\_ no OpenAPI, typed client, or API route inventory was traced for the LMS apps. Backend coupling is an Assumption from package naming only.
- \_No UI approval:\_ G-03 still applies. The mockup frames and these legacy apps carry no UI reviewer approval for LockSys.
