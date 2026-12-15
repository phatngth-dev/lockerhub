---
id: ADR-023
title: Identity and Authentication with OIDC Target and Legacy Header Contradiction
status: draft
owner: A12-security-architect
reviewers:
  - A5-enterprise-system-architect
  - A7-dotnet-backend-architect
  - A9-data-multitenancy-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "b341c1945f045db05c16d6ffea3c5e2a60d840ca"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 42010:2022
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# ADR-023: Identity and Authentication with OIDC Target and Legacy Header Contradiction

## 1. Context

Baseline ADR-010 in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md) states JWT + MFA Authentication at Proposed (source: Accepted). Baseline ADR-011 states RBAC Authorization at Proposed (source: Accepted). The v2 index records an open question on ADR-010: MFA policy per persona lacks specification.

Section 11 of [sad.md](../../05-projects/locksys/03-architecture/sad.md) records prior-code auth behaviour in words. A header-key filter reads header values by header name, including terminal_id and sibling names from an enum, and checks the named caller record in the database. Middleware reads api_token and user_token headers, decrypts JWT values through a JWT service, and attaches the caller to request context. Operator controllers carry permission attributes on classes and actions. Kiosk controllers carry the header-key filter with no permission attributes in the hub snapshot survey (snapshot 2025-06-15). Architects mark equivalence between the header-key plus permission-attribute shape and ADR-010 or ADR-011 behaviour Contradictory. Token format behind the attributes reads Unknown pending service inspection.

Writers need one target identity rule for new code, plus a stated position on retained prior-code auth surfaces. Invariants INV-18, INV-19, and INV-20 in [business-invariants.md](../../03-domain/business-invariants.md) govern credential issuance, revocation effect, and failure lockout for locker credentials; this record governs human and machine identity at platform interfaces, which issues those credentials.

Checker note: parallel Phase 06 writers produce sibling architecture documents in the same run. Writers link no sibling file from this record. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

## 2. Decision drivers

- Target clarity: new surfaces need one authentication rule: OIDC sign-in with JWT access tokens and MFA per persona policy.
- Legacy honesty: writers hold equivalence between header-key filters and the target rule as Contradictory until service inspection lands.
- Machine identity: kiosk and device callers need a stated credential rule apart from human sign-in, with caller records checked per request in the retained shape.
- Tenant claim flow: ADR-021 carries tenant identity from the authenticated claim into row-level security policies. The claim source needs one rule.
- Revocation: INV-19 needs session termination on credential revocation; token lifetime and refresh rules affect that effect.

## 3. Options considered

| Option | Pros | Cons |
|---|---|---|
| A. OIDC with JWT access tokens and MFA as the target for human sign-in; machine callers on checked caller credentials; legacy header surfaces held Contradictory until inspected | New surfaces get one stated rule with short-lived tokens, per the ADR-010 source rationale. Writers keep the legacy contradiction visible with an inspection path. Tenant claims flow from one token source into ADR-021 policies | Writers carry a migration path for retained header-key surfaces. MFA policy per persona still needs specification. Token refresh complexity stays, per the ADR-010 source consequence |
| B. Adopt the legacy header-key plus permission-attribute shape as the target | Retained prior code needs no auth rewrite. Kiosk caller checks already match the shape in words | Human sign-in gets no stated MFA rule. Writers hold token format Unknown behind the attributes. The shape conflicts with the ADR-010 and ADR-011 source positions with no inspection record to settle the mapping |
| C. Session-based authentication for human sign-in | Server-side session control simplifies revocation handling for INV-19 | The ADR-010 source position rejects session auth for scalability requirements. Multi-instance surfaces need shared session state. Writers gain no MFA rule from the switch alone |
| D. OIDC target with a claim that legacy surfaces already comply | Writers state one rule with no migration scope | The claim contradicts Section 11 evidence in [sad.md](../../05-projects/locksys/03-architecture/sad.md). Writers hold equivalence Contradictory on evidence; option D invents compliance with no inspection |

## 4. Decision

PROPOSED recommendation: writers adopt option A. Writers set OIDC sign-in with JWT access tokens and MFA as the target for human authentication on new surfaces. Writers specify MFA per persona in a follow-on security record; writers set no persona policy in this record. Writers keep machine caller authentication for kiosk and device surfaces as checked caller credentials at the gateway. Writers record legacy header-key and permission-attribute equivalence as Contradictory until service inspection produces a mapping record per surface.

Writers record this decision as Proposed. Approver: System Architect role (A5-enterprise-system-architect), with A12-security-architect input. Approval evidence: Unknown. Approval date: Unknown. This record approves no identity provider selection and no migration start.

## 5. Consequences

### Positive consequences

- Writers give new surfaces one authentication rule with a tenant claim source for ADR-021.
- The legacy contradiction stays visible with a named inspection path, per Section 11 of [sad.md](../../05-projects/locksys/03-architecture/sad.md).
- RBAC from baseline ADR-011 layers onto the target rule for human roles, with permission attributes treated as a legacy surface fact.

### Negative consequences

- Writers carry dual auth shapes during migration: target OIDC plus retained header-key surfaces with no equivalence claim.
- MFA enrollment overhead lands per persona, per the ADR-010 source consequence.
- Token format and refresh behaviour stay Unknown for legacy surfaces until inspection lands.

### Follow-ups

- A12-security-architect records MFA policy per persona, token lifetimes, refresh rules, and revocation propagation for INV-19.
- A7-dotnet-backend-architect records a per-surface inspection list for retained header-key and permission-attribute surfaces, with a mapping verdict per surface: matches target, diverges, or Unknown.
- A9-data-multitenancy-architect records claim names for tenant identity and role, with no tenant value carried in client-supplied headers on new surfaces.

## 6. Supersedes and relates

- Supersedes-by-proposal: baseline ADR-010 (JWT + MFA Authentication, Proposed source: Accepted) in transport detail only: writers propose OIDC sign-in fronting JWT access tokens, with MFA per persona. Writers hold ADR-010 at baseline status until approval and renumber no baseline record.
- Relates: baseline ADR-011 (RBAC Authorization, Proposed source: Accepted) for role checks, baseline ADR-005 (Redis for Caching and Session Management) for session state, and ADR-021 in this set for tenant claim consumption.
- Relates: the legacy auth contradiction recorded in Section 11 of [sad.md](../../05-projects/locksys/03-architecture/sad.md), status Contradictory, token format Unknown. Baseline titles and statuses stand in [adr-index.md](../../05-projects/locksys/03-architecture/adr-index.md).

## 7. Status line

Status: Proposed. Evidence status: proposed. Approval evidence: Unknown. Date: 2026-12-15.
