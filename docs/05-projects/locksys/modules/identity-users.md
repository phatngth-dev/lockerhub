# Identity and Users (Epic 13)

Requirements FR-073 through FR-078. Stories 13.1 through 13.6. Status: Proposed. SSSS trees hold authentication and user controllers. The manifest lists no MFA, SAML, OIDC, or LDAP controller in the scoped trees, so FR-077 and FR-078 stay Proposed.

## Purpose

The identity module controls who uses LockSys and what each user may do. It registers users, authenticates them, manages profiles, assigns roles and permissions, challenges users with multi-factor authentication, and federates login through SSO providers. The module PRD also plans passkeys (FIDO2), corporate HRIS synchronisation, visitor passes, and full user lifecycle operations. No FR in FR-073 through FR-078 covers passkeys, HRIS sync, or visitor passes, so this file records them as open scope in the contradictions section.

## Actors

| Actor | Inventory ID | Role in this module | Source |
|---|---|---|---|
| Platform Admin | ACT-01 | Manages users across tenants, SSO configuration, and security policies | Module PRD persona table |
| Tenant Admin | ACT-02 | Provisions tenant users, assigns roles, and sets up SSO | Module PRD persona table |
| Employee / Member | Related to ACT-04 End User (Customer) | Maintains a self-service profile, enrols in MFA, resets passwords | Module PRD persona table |
| Visitor | None in inventory | Holds temporary time-limited access credentials | Module PRD persona table |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source | Status |
|---|---|---|---|---|---|
| FR-073 | System must register users | Must | 13.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-073.md` | Implemented (presence, behaviour unverified) |
| FR-074 | System must authenticate users | Must | 13.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-074.md` | Implemented (presence, behaviour unverified) |
| FR-075 | System must manage user profiles | Must | 13.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-075.md` | Implemented (presence, behaviour unverified) |
| FR-076 | System must manage roles and permissions | Must | 13.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-076.md` | Implemented (presence, behaviour unverified) |
| FR-077 | System must support MFA | Must | 13.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-077.md` | Proposed |
| FR-078 | System must integrate with SSO providers | Should | 13.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-078.md` | Proposed |

## Use cases

| Use case | Title | Story | Ideals source |
|---|---|---|---|
| UC-13.1 | Implement User Registration Workflow | 13.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.1.md` |
| UC-13.2 | Build JWT Authentication | 13.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.2.md` |
| UC-13.3 | Add User Profile Management | 13.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.3.md` |
| UC-13.4 | Implement RBAC Role Management | 13.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.4.md` |
| UC-13.5 | Add TOTP-Based MFA | 13.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.5.md` |
| UC-13.6 | Integrate SAML/OIDC SSO | 13.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-13.6.md` |

## Acceptance criteria

### FR-073 Register users (story 13.1)

- The system registers users with email and password.
- The system verifies user email addresses.
- The system creates a profile for each registered user.
- The system audit-logs each registration.

### FR-074 Authenticate users (story 13.2)

- The system logs users in with email and password.
- The system supports SSO authentication.
- The system challenges users with MFA when MFA applies.
- The system issues a JWT token after successful login.
- The system audit-logs each login.

### FR-075 Manage user profiles (story 13.3)

- The system supports profile CRUD.
- The system accepts avatar uploads.
- The system stores user preferences.
- The system stores privacy settings.

### FR-076 Manage roles and permissions (story 13.4)

- The system provides predefined roles.
- The system supports custom roles.
- The system assigns permissions to roles.
- The system applies role changes immediately.

### FR-077 Support MFA (story 13.5)

- The system enrols users in TOTP authentication.
- The system issues backup codes.
- The system provides an MFA recovery workflow.
- The system manages trusted devices.

### FR-078 Integrate with SSO providers (story 13.6)

- The system supports SAML 2.0 federation.
- The system supports OpenID Connect federation.
- The system integrates Google and Microsoft identity providers.
- The system provisions users just in time on first SSO login.

## SSSS evidence

Scoped trees hold Auth, User, ExternalUser, GroupUser, and GroupPermission controllers from 2024-06-29 through 2025-06-15. Presence proves files exist at each lineage date. Nobody verified registration, JWT issuance, RBAC enforcement, or profile behaviour.

| SSSS path | Lineage date | Status | Supports |
|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Kiosk_App_Service/Controllers/AuthController.cs` | 2025-06-15 | Implemented (presence) | FR-074 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/AuthController.cs` | 2025-06-15 | Implemented (presence) | FR-073, FR-074 |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs.Controller/Controller/AuthController.cs` | 2025-06-15 | Implemented (presence) | FR-073, FR-074 |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/AuthController.cs` | 2025-06-15 | Implemented (presence) | FR-073, FR-074 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/UserController.cs` | 2025-06-15 | Implemented (presence) | FR-073, FR-075 |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/UserController.cs` | 2025-06-15 | Implemented (presence) | FR-073, FR-075 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/ExternalUserController.cs` | 2025-06-15 | Implemented (presence) | FR-073 (adjacent) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/GroupUserController.cs` | 2025-06-15 | Implemented (presence) | FR-076 (adjacent) |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/GroupPermissionController.cs` | 2025-06-15 | Implemented (presence) | FR-076 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/User.cs` | 2025-06-15 | Implemented (presence) | FR-073, FR-075 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/GroupUser.cs` | 2025-06-15 | Implemented (presence) | FR-076 (adjacent) |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/UserController.cs` | 2025-03-24 | Implemented (presence, historical) | FR-073, FR-075 |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/GroupPermissionController.cs` | 2024-06-29 | Implemented (presence, historical) | FR-076 |

The manifest lists no MFA, TOTP, SAML, OIDC, SSO, or LDAP controller or entity in the scoped trees. Dated folders outside the scoped list hold LDAP projects on the archive disk (`SSSS/Intern/Jan-01st-2025/Ldap.API/`, `SSSS/Intern/Jan-01st-2025/Ldap_IdentityProvider/`). The freeze manifest does not list those folders, so this file claims no frozen evidence from them. FR-077 and FR-078 stay Proposed. Status for LDAP evidence: Unknown, with the reason that the folders sit outside the manifest scope.

## Ideals sources

- Module plans: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/identity-users/prd.md`, `project-plan.md`, `implementation-plan.md`, `test-strategy.md` (Verified in the freeze manifest).
- Functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-073.md` through `FR-078.md`.
- Stories: `ideals/ReSys.AnyLock/bmad-output/stories/13.1.user-registration.story.md` (13.1 Implement User Registration Workflow), `13.2.user-authentication.story.md` (13.2 Build JWT Authentication), `13.3.profile-management.story.md` (13.3 Add User Profile Management), `13.4.role-management.story.md` (13.4 Implement RBAC Role Management), `13.5.mfa.story.md` (13.5 Add TOTP-Based MFA), `13.6.sso-integration.story.md` (13.6 Integrate SAML/OIDC SSO). Each story file states Status: backlog.
- Epic: `ideals/ReSys.AnyLock/bmad-output/epics.md`, Epic 13 Identity and Access Management.
- Use cases: UC-13.1 through UC-13.6 in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/`.
- FR statements, priorities, and acceptance criteria come from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`, Identity and Users section.

## Contradictions and open questions

- SSO protocol scope split: FR-078 requires SAML 2.0, OpenID Connect, and Google/Microsoft providers. Story 13.6 and UC-13.6 name SAML/OIDC. The PRD solution adds Passkeys (FIDO2) and local authentication. No FR covers passkeys. Question: does launch scope include passkeys? Status: Open.
- LDAP evidence gap: SSSS dated folders outside the scoped trees hold `Ldap.API` and `Ldap_IdentityProvider` projects (Jan-01st-2025 lineage on disk). The freeze manifest lists no LDAP path. Question: does the platform integrate LDAP directory login, or do SAML/OIDC providers replace it? Status: Unknown. A change request must add any LDAP tree to the manifest before a module file can cite it as frozen evidence.
- Visitor scope split: the PRD plans visitor passes (US-5). FR-023 covers guest access with temporary credentials in the access credentials module. No FR in FR-073 through FR-078 covers visitors. Question: does identity own visitor lifecycle or does access credentials own guest passes? Status: Open.
- Lifecycle scope split: the PRD plans provisioning, onboarding, suspension, and deactivation (US-4). FR-073 through FR-078 cover registration, authentication, profiles, roles, MFA, and SSO only. Question: which FRs own suspension and deactivation? Status: Unknown.
- Implementation existence: ideals sources state that no verified implementation exists in the v2 set, while SSSS trees hold auth and user code (see C-01). This file claims presence only for FR-073 through FR-076. Status: Contradictory until the owner declares a baseline.

## Test hooks

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-073 | FR-073 | #T1310 auth API integration tests | Integration | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/identity-users/test-strategy.md` |
| TH-FR-074 | FR-074 | #T1301 JWT generation unit tests; #T1310 auth API integration tests | Unit, integration | Same test strategy |
| TH-FR-075 | FR-075 | #T1310 auth API integration tests (profile endpoints) | Integration | Same test strategy |
| TH-FR-076 | FR-076 | #T1302 RBAC validation unit tests; #T1320 auth endpoint penetration testing | Unit, security | Same test strategy |
| TH-FR-077 | FR-077 | No dedicated MFA issue. #T1310 auth API integration tests and #T1322 session management tests cover the challenge path. Gap recorded. | Integration, security (partial) | Same test strategy |
| TH-FR-078 | FR-078 | #T1311 SSO connector integration tests | Integration | Same test strategy |
