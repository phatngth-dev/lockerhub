
= Identity, LDAP, and Integration Audit

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: AUDIT-INTERN-IDENTITY - owner: A19-independent-technical-auditor - status: draft - evidence status: source-presence-only_]]

Status: draft. Evidence status: source-presence-only. This file covers LDAP and Active Directory projects, identity patterns across locker and hardware trees, and integration evidence against FR-073 to FR-084.

== 1. LDAP and Active Directory snapshots

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 8, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Snapshot*], [*Files*], [*.cs*], [*Proj*], [*TFM*], [*Packages*], [*LDAP hits*], [*Note*]), [`Jan-01st-2025/Ldap.API`], [22], [15], [1], [net8.0], [Swashbuckle.AspNetCore, System.DirectoryServices.Protocols], [6], [`AuthController` with `Login`; `WeatherForecastController`], [`Jan-01st-2025/Ldap_IdentityProvider`], [20], [12], [1], [net8.0], [Swashbuckle.AspNetCore, System.DirectoryServices.AccountManagement, System.DirectoryServices.Protocols], [3], [Project path `LdapManagement.Api`; no controller class listed], [`Nov-25-2024/demoactivedirectory-`], [17], [8], [1], [v4.7.2], [.NET Framework project], [3], [No controller class], [`Oct-14th-2024/demoactivedirectory-`], [14], [6], [1], [v4.7.2], [.NET Framework project], [1], [No controller class])]]

The two Jan-01st-2025 projects sit at the same folder date as other active development snapshots and use net8.0 with `System.DirectoryServices.Protocols` and `AccountManagement`. `Ldap.API` exposes a login controller. `Ldap_IdentityProvider` names an LDAP management API but holds no controller class matching the extraction rule, so its route surface stays Unknown.

The two `demoactivedirectory-` projects are small .NET Framework experiments with no controller class, no migration, and no test project. They show directory lookup exploration, not a production identity provider.

\_Contradiction C-36:\_ the source freeze manifest lists no LDAP tree. These snapshots sit outside the four frozen locker trees. This audit confirms the source presence and records that the manifest and current identity module do not own a decision on LDAP. The owner must either add a named LDAP tree to the manifest through a change request or record that SAML and OpenID Connect replace LDAP login.

== 2. Identity patterns in locker and admin trees

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 3, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Capability*], [*Source evidence*], [*LockSys comparison*]), [User registration], [`UserController` create in hub and rental admin APIs; `ExternalUserController` create, import, promote, status, mass actions; CityGym `User3rdParty` entity and controller], [FR-073 Direct presence], [Login and sessions], [Kiosk and admin `AuthController` classes; login, refresh token, logout; terminal login, admin login, staff login; rental `verify-otp`], [FR-074 Direct presence], [Profile management], [`SelfController` self info, update user, update password; user avatar, status, password reset routes], [FR-075 Direct presence], [Roles and permissions], [`GroupUser` with locker system, kiosk app, and LMS root permissions; `GroupUser_Location`, `GroupUser_User`, `GroupUser_Terminal` links; `GroupPermissionController`; `APIAuthenKey` header attributes], [FR-076 Direct presence], [Password policy], [`SettingController` password policy get and update; auth password policy route; reset pass and set pass routes], [Partial, supports FR-074 and FR-076], [MFA], [`verify-otp` route in rental `AuthController`; OTP generation in emergency open and DNC collect controllers; no verified enrollment, recovery, or second-factor policy], [FR-077 Partial presence, MFA behavior Unknown], [SSO], [LDAP projects at Jan-01st-2025; IdentityServer4 and JwtBearer packages in vending hardware OAuth project; no SAML or OpenID Connect login route in locker trees], [FR-078 Adjacent presence only], [Access codes], [`SelfController` access-code state, generate, revoke; `UserController` access-code generate, revoke, update], [FR-024 Partial presence], [Biometric identity], [Hub `FaceInfo` entity and `ConsumerController` face-image, face-info, faces-info; CityGym `FaceInfoController` and face entities], [FR-021 Partial presence, template storage Unknown])]]

The identity surface is broad in single-operator user and group management. It does not show tenant-scoped role assignment, self-service tenant signup, SSO federation, multi-factor challenge policy, or audit of identity changes in a form that matches FR-001 to FR-007 and FR-073 to FR-078 end to end.

== 3. Integration comparison FR-079 to FR-084

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 4, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*FR*], [*Requirement*], [*Archive evidence*], [*Match*]), [FR-079], [Manage webhooks], [Rental `WebhookController` handles Stripe payments only; vending hardware has a `Webhook` entity and `WebhooksController`; no generic subscription registry, signing, retry, or event fan-out], [Partial presence], [FR-080], [Manage API keys], [`APIAuthenKey` header attributes across controllers; header enums such as `api_token`, `user_token`, `terminal_id`, `device_token`; no API key entity, CRUD route, expiry, rotation, or scope model found], [Partial presence], [FR-081], [Integrate with Zapier], [No Zapier code or connector found], [No presence], [FR-082], [Integrate with ERP], [No ERP connector found], [No presence], [FR-083], [Monitor integration health], [Serilog logging exists; no integration health endpoint, queue metric, or monitor found], [No presence], [FR-084], [Enforce API rate limiting], [No rate limiter middleware or policy found in inspected project files], [Unknown])]]

Integration observations:

- \_MQTT\_ appears in 26 of 61 groups as an integration signal, concentrated in locker, vending, asset, placement, IMDA, SHTF, and hardware families. It provides operational device or terminal connectivity. It is not an integrations hub.
- \_Stripe\_ appears in only the rental locker lineage and its 2024 predecessor. Checkout and signed webhook code exist there. No Adyen reference appears in the archive, which leaves C-22 open for owner decision.
- \_Webhook ownership conflict C-40\_ is visible: the only locker webhook handler is a payment callback inside the rental admin API, while FR-070 assigns webhook notifications to notifications and FR-079 assigns webhook management to integrations.
- \_API key versus token header:\_ the code uses static header names and token values from appsettings key blocks. It does not show per-tenant key issuance, hashing, scoped permissions, or revocation.
- \_OAuth package:\_ IdentityServer4 and JwtBearer appear in the vending hardware OAuth project with target frameworks including .NET Framework v4.7.2 and netcoreapp3.1. The audit did not verify package version, support status, or token validation security.

== 4. Findings and actions

+ \_C-36 is confirmed.\_ Two LDAP projects exist outside the source freeze manifest. The owner must make the manifest decision before identity requirements cite them as baseline evidence.
+ \_FR-074 and FR-076 have strong predecessor evidence.\_ User login, refresh, password reset, group permissions, and location-scoped admin links exist. They are single-operator and need tenant isolation and RBAC redesign for LockSys.
+ \_SSO is not implemented in source.\_ LDAP login code exists, but FR-078 names SAML 2.0, OpenID Connect, and Google or Microsoft providers. No such federation route or metadata endpoint appears in the reviewed locker trees.
+ \_MFA stays Unknown.\_ OTP routes exist in hospital and DNC flows for parcel collect and admin verification. That does not prove user MFA enrollment, recovery, or policy compliance under FR-077.
+ \_FR-079 to FR-084 have weak direct presence.\_ The archive holds a payment callback and header token checks. It lacks generic webhook management, API key lifecycle, Zapier, ERP, integration health, and rate limiting. C-39, C-40, and C-51 stay open.
