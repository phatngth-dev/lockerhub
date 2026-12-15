# Identity and Users module

Epic and requirements anchor: Epic 13, FR-073, FR-074, FR-075, FR-076, FR-077, FR-078, stories 13.1 to 13.6.

> Provenance: Editors froze the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Platform Admin registers users with email and password, verifies email addresses, creates a profile per user, and audit-logs registration (FR-073). Login checks email and password, supports SSO, challenges with MFA where policy applies, issues a JWT on success, and audit-logs each login (FR-074). Profile management covers CRUD, avatar uploads, preferences, and privacy settings (FR-075). Roles carry permissions: predefined roles ship standard sets, custom roles add scope, and role changes take effect on the next request (FR-076). MFA enrols TOTP, issues backup codes, offers a recovery workflow, and manages trusted devices (FR-077). SSO federation supports SAML 2.0 and OpenID Connect with Google and Microsoft providers, plus just-in-time provisioning on first SSO login (FR-078).


## Actors

| Actor | Role in this module |
|---|---|
| Platform Admin | Registers users, owns roles and federation settings |
| Tenant Admin | Manages tenant users, profiles, and role assignments |
| Employee / Member | Signs in, completes MFA, manages profile |
| Visitor | Uses guest access under access-credentials rules |

## Responsibilities

- User registration with email verification, profile creation, audit log
- Authentication: password login, SSO path, MFA challenge, JWT issue, login audit
- Profile CRUD with avatar, preferences, privacy settings
- Role and permission management: predefined roles, custom roles, at-once effect on next request
- MFA with TOTP enrolment, backup codes, recovery workflow, trusted devices
- SSO federation: SAML 2.0, OpenID Connect, Google and Microsoft providers, just-in-time provisioning

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-073 | System must register users | Must | 13.1 | Proposed |
| FR-074 | System must authenticate users | Must | 13.2 | Proposed |
| FR-075 | System must manage user profiles | Must | 13.3 | Proposed |
| FR-076 | System must manage roles and permissions | Must | 13.4 | Proposed |
| FR-077 | System must support MFA | Must | 13.5 | Proposed |
| FR-078 | System must integrate with SSO providers | Should | 13.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-13.1 | Implement User Registration Workflow |
| UC-13.2 | Build JWT Authentication |
| UC-13.3 | Add User Profile Management |
| UC-13.4 | Implement RBAC Role Management |
| UC-13.5 | Add TOTP-Based MFA |
| UC-13.6 | Integrate SAML/OIDC SSO |

## Key flows

1. User registers with email and password. You verify the email address, create the profile, and audit-log registration (FR-073, story 13.1).
2. User signs in. You check password or SSO, challenge with MFA where policy applies, issue a JWT, and audit-log login (FR-074, story 13.2).
3. User updates profile. You store avatar, preferences, and privacy settings through profile CRUD (FR-075, story 13.3).
4. Tenant Admin assigns a role. You apply permissions from predefined or custom roles, and changes take effect on the next request (FR-076, story 13.4).
5. User enrols in MFA. You set up TOTP, issue backup codes, record trusted devices, and offer a recovery workflow (FR-077, story 13.5).
6. User arrives through SAML or OpenID Connect. You federate Google or Microsoft identity, provision the user on first login, and issue session credentials (FR-078, story 13.6).

## Data

- User record: email, username, password credential, full name, mobile, avatar, status
- Group and external user records for operator cohorts
- Role and permission records: predefined and custom roles, permission sets
- Profile record: avatar, preferences, privacy settings
- MFA enrollment: TOTP secret state, backup codes, trusted devices
- Session and token records: JWT issue, refresh, revocation state

## Interfaces

- Target LockSys operations: register user, authenticate with JWT and MFA, manage profile, manage roles and permissions, enrol MFA, federate SSO.
- Old code, relacsys surface: `api/user` accepts user create, update, reads, delete, bulk delete, status changes, and password reset. `api/group-user` accepts group user CRUD. `api/external-user` accepts external user CRUD, import, promote, status changes, and mass actions.
- `api/auth` accepts login, refresh-token, logout, token-reset-pass, set-pass, forgot password, and password policy reads. `api/self` serves self info, permission-accept reads, profile updates, and password updates.
- Kiosk surface: `api/auth` accepts terminal-login, admin-login, staff-login, and service-open-locker for device and staff sign-in.
- Auth mechanics in old code: JWT services issue and decrypt tokens. JwtMiddleware reads api_token and user_token headers. The APIAuthenKey filter reads named headers on protected actions. Permission attributes gate relacsys actions.

## Acceptance criteria

### FR-073 Register users (story 13.1)

- Register users with email and password.
- Verify user email addresses.
- Create a profile for each registered user.
- Audit-log each registration.

### FR-074 Authenticate users (story 13.2)

- Log users in with email and password.
- Support SSO authentication.
- Challenge users with MFA when MFA applies.
- Issue a JWT token after successful login.
- Audit-log each login.

### FR-075 Manage user profiles (story 13.3)

- Support profile CRUD.
- Accept avatar uploads.
- Store user preferences.
- Store privacy settings.

### FR-076 Manage roles and permissions (story 13.4)

- Provide predefined roles.
- Support custom roles.
- Assign permissions to roles.
- Apply role changes at once.

### FR-077 Support MFA (story 13.5)

- Enrol users in TOTP authentication.
- Issue backup codes.
- Provide an MFA recovery workflow.
- Manage trusted devices.

### FR-078 Integrate with SSO providers (story 13.6)

- Support SAML 2.0 federation.
- Support OpenID Connect federation.
- Integrate Google and Microsoft identity providers.
- Provision users just in time on first SSO login.

## Old-code behaviour

User records carry email, username, password field, full name, mobile number, card number fields, avatar, and status. GroupUser and ExternalUser records support operator cohorts and imported users.
Auth services back operator login, token refresh, logout, password set and reset flows, and password policy checks. Self routes serve the signed-in user record and permission state.
Kiosk auth services back terminal, admin, and staff logins plus service locker opening. Hub lineage, snapshot 2025-06-15, net8.0, holds full user CRUD routes on the relacsys surface.
Lockerrental lineage, snapshot 2024-06-29, net6.0, holds User and GroupPermission controllers in the relacsys portal set. MFA enrolment, trusted devices, SAML and OpenID Connect federation, and just-in-time provisioning under FR-077 and FR-078 have no controller counterpart in either snapshot. Registration, login, profile, and role routes prove account management exists.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | Auth, User, GroupUser, ExternalUser, Self controllers, JWT helpers | Implemented for account routes. MFA and SSO federation unproven |
| lockerrental lineage, snapshot 2024-06-29 | Auth, User, GroupPermission controllers | Implemented for routes, historical snapshot |

## Open decisions

- **Passkey scope.** FR-078 requires SAML 2.0, OpenID Connect, and Google and Microsoft providers. Story 13.6 and UC-13.6 name SAML and OIDC. The module plan adds passkeys (FIDO2) and local authentication, with no passkey FR. Owner decision pending: include passkeys at launch or defer.
- **LDAP standing.** Dated trees outside the frozen set hold LDAP projects (January 2025 lineage on disk). The freeze manifest lists no LDAP tree. Owner decision pending: add LDAP to the manifest with a change request, or record SAML and OIDC as the federation path.
- **Visitor owner.** The module plan includes visitor passes. FR-023 covers guest credentials with temporary passes in access-credentials. FR-073 to FR-078 state no visitor rule. Owner decision pending: identity owns visitor lifecycle or access-credentials owns guest passes.
- **Lifecycle scope.** The module plan includes provisioning, onboarding, suspension, and deactivation. FR-073 to FR-078 cover registration, authentication, profiles, roles, MFA, and SSO. Owner decision pending: add lifecycle requirements or defer suspension and deactivation rules.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-073 | FR-073 | #T1310 auth API integration tests. |
| TH-FR-074 | FR-074 | #T1301 JWT generation unit tests; #T1310 auth API integration tests. |
| TH-FR-075 | FR-075 | #T1310 auth API integration tests (profile endpoints). |
| TH-FR-076 | FR-076 | #T1302 RBAC validation unit tests; #T1320 auth endpoint penetration testing. |
| TH-FR-077 | FR-077 | No dedicated MFA issue. #T1310 auth API integration tests and #T1322 session management tests cover the challenge path. Record the gap. |
| TH-FR-078 | FR-078 | #T1311 SSO connector integration tests. |
