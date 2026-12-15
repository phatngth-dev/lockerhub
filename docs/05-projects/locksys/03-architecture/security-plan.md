# LockSys Security Plan

Governing standard: ISO/IEC 27001:2022 Information security management (structure only; this plan claims no certification)
Owner role: Security Engineer (`../../../01-roles/security-engineer.md`)
Reviewers: System Architect, Backend Engineer, DevOps/SRE, Compliance/Privacy, Sponsor/Product Owner
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Status rule: Writers mark every control Proposed and Untested until a test or audit record exists. Writers state compliance framework applicability (GDPR, HIPAA, PCI-DSS, FedRAMP, SOC 2, ISO 27001 certification) as Unknown until a framework-by-framework assessment records data, roles, jurisdiction, and evidence, following the citation rules in [references.md](../00-governance/references.md).

## 1. Purpose and scope

Writers scope this plan to the LockSys platform in [sad.md](sad.md): tenant administration, locker rental and credentials, parcel handling, billing through an external payment provider, IT asset and key custody, maintenance, and evidence handling. Writers name the trust boundary at the API gateway and tenant resolver (SAD context view): every request passes authentication and tenant resolution before any module handler runs. Writers link the risk register in [risk-register.md](../02-planning/risk-register.md) and the security requirements in [srs.md](../01-requirements/srs.md) (NFR-009 to NFR-015, FR-018 to FR-024, FR-039, FR-042).

## 2. Roles and responsibilities

| Role | Security responsibility | Backup role |
|---|---|---|
| Security Engineer | Owns this plan, threat list, control reviews | System Architect |
| System Architect | Owns tenant isolation design, trust boundary, ADR security effects | Backend Engineer |
| Backend Engineer | Implements authentication, authorization, encryption, audit logging | Security Engineer |
| DevOps/SRE | Owns deployment hardening, secrets handling, monitoring routes | Backend Engineer |
| Compliance/Privacy | Owns personal-data duties, retention rules, framework assessment | Security Engineer |
| Sponsor/Product Owner | Accepts residual risk and approves this plan | Delivery Manager |

## 3. Assets and classification

| Asset | Classification | Owner role | Storage location |
|---|---|---|---|
| Tenant organization data and user accounts | Confidential | Backend Engineer | PostgreSQL tenant schemas (planned) |
| Credential material (PIN verifier, QR JWT, RFID identifiers, biometric templates where story 4.4 applies) | Restricted | Security Engineer | Credential stores per access-credentials module; storage detail Unknown |
| Payment references (provider tokens; raw card data stays with the payment provider) | Confidential | Backend Engineer | Payment provider; local references in billing tables |
| Locker telemetry and device identities | Internal | Embedded/IoT Engineer | TimescaleDB telemetry store (planned) |
| Parcel contents metadata and pickup codes | Confidential | Backend Engineer | Parcel module tables (planned) |
| Evidence items and custody chain | Restricted | Security Engineer | Evidence module lockers and storage (planned) |
| Audit logs | Confidential | Security Engineer | Immutable audit trail (FR-042) |

Writers apply least-privilege handling to Restricted assets and need-to-know handling to Confidential assets. Writers record storage locations as Proposed because the platform stores remain design elements until built.

## 4. Threats and risk treatment

| Threat | Treatment | Traced risk |
|---|---|---|
| PIN brute force against locker credentials | Lockout after 5 failures for 30 minutes, permanent revocation at 10 failures (FR-022) | Credential abuse |
| Cross-tenant data access through missing isolation checks | Row-level security plus tenant resolver; negative isolation tests currently do not exist (recorded Unknown in the SAD) | Tenant isolation failure |
| Credential forgery (QR, RFID cloning, session theft) | JWT with MFA sessions (NFR-011), short-lived guest credentials (FR-023) | Account takeover |
| Evidence tampering or custody gaps | Hash-chained immutable audit trail (FR-042), custody export with chain (FR-040) | Evidence integrity loss |
| Payment fraud and billing manipulation | Provider-held card data, idempotent payment processing in the billing module (FR-055 to FR-060) | Financial loss |
| Device impersonation on telemetry channels | Device identity per locker controller; protocol authentication detail Unknown | Telemetry spoofing |

Writers score and review these threats in [risk-register.md](../02-planning/risk-register.md) at the adoption review. Writers mark every rating Assumption until owners score with evidence.

## 5. Controls

| Control | Owner role | Implementation evidence | Review rhythm | Status |
|---|---|---|---|---|
| Encryption at rest AES-256 for sensitive data (NFR-009) | Backend Engineer | SRS NFR-009; no build evidence | Quarterly | Proposed, Untested |
| Encryption in transit TLS 1.3 on all APIs (NFR-010) | Backend Engineer | SRS NFR-010; no build evidence | Quarterly | Proposed, Untested |
| Authentication JWT + MFA for all sessions (NFR-011; story 13.5 MFA) | Backend Engineer | SRS NFR-011; identity-users module | Quarterly | Proposed, Untested |
| Authorization RBAC on all endpoints (NFR-012); evidence RBAC (FR-039) | Backend Engineer | SRS NFR-012; evidence module | Quarterly | Proposed, Untested |
| Tenant isolation by row-level security and resolver checks | System Architect | FR-001 acceptance (RLS policies); SAD trust boundary | Per release | Proposed; negative tests Unknown |
| Immutable audit logging on all mutations (NFR-013, FR-042) | Backend Engineer | SRS NFR-013; evidence module | Quarterly | Proposed, Untested |
| Brute-force lockout and revocation (FR-022) | Backend Engineer | Access-credentials module | Quarterly | Proposed, Untested |
| Guest credential expiry and host notification (FR-023) | Backend Engineer | Access-credentials module | Quarterly | Proposed, Untested |
| Continuous vulnerability scanning (NFR-015) | DevOps/SRE | SRS NFR-015; pipeline location Unknown | Continuous | Proposed, Untested |
| Penetration testing quarterly (NFR-014) | Security Engineer | SRS NFR-014; no report exists | Quarterly | Proposed, Not run |
| OWASP ASVS verification checklist for the web API | Security Engineer | Named as a verification reference in [references.md](../00-governance/references.md) | Per release | Proposed, Not run |

Writers describe secure development duties (review, dependency scanning, secrets outside source) as Proposed practices with no tooling evidence yet. Writers state key management, password hashing parameters, and token lifetimes as Unknown because no source states them.

## 6. Privacy and compliance duties

Writers list personal data categories: account identity and contact details, locker rental history, parcel pickup codes tied to a customer, credential material including biometric templates where story 4.4 applies, payment references, and support correspondence. Writers state lawful handling under GDPR duties in NFR-032 (Articles 17 and 20 named in the SRS row) as Proposed. Writers state HIPAA (NFR-033), FedRAMP Moderate (NFR-035), SOC 2 Type II (NFR-037), and ISO 27001 (NFR-038) as target outcomes named by the sources, each with applicability Unknown pending the framework assessment. Writers bar any external claim of certification from this plan. Writers record retention periods per data category as Unknown except where the evidence module states a period (and its 7-year versus indefinite conflict stays Contradictory in the contradiction log). Writers assign breach notification duties and timelines as Unknown until the Compliance/Privacy role records them.

## 7. Incident response

Writers detect incidents through monitoring signals in [runbook.md](../08-operations/runbook.md) Section 1C and dashboard alarms (FR-009). Writers escalate through the runbook incident procedures (device offline, tenant isolation incident, tenant suspend/export/delete). Writers state escalation contacts, containment steps beyond the runbook, and post-incident review cadence as Unknown because no source names an on-call rota. Writers record the first incident review in this file with date and decisions when an incident occurs.

## 8. Training and awareness

Writers state training audiences (operators, couriers, technicians, evidence handlers), topics (credential handling, tenant data duties, evidence custody), and cadence as Unknown. Writers assign the Security Engineer to propose a cadence at the adoption review.

## Quality rules

- Writers assign a named owner and evidence to every control.
- Writers state review dates for controls and retire stale controls through a change request.
- Reviewer rejects controls without owners, evidence, or review rhythm.
- Writers mark unimplemented controls Proposed and never claim Verified without audit or test evidence.
- Security engineer reviews this plan after incidents, major releases, and threat changes.

## Traceability and status note

Writers trace each control to assets in Section 3, threats in Section 4, risk rows in [risk-register.md](../02-planning/risk-register.md), and requirements in [srs.md](../01-requirements/srs.md). Writers mark unknown exposure Unknown and conflicting guidance Contradictory. Writers record approval (approver and date) here at the adoption review; no approval exists yet.
