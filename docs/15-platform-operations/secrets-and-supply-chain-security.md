---
id: OPS-SECRETS
title: LockSys Secrets and Supply Chain Security
status: draft
owner: A16-cloud-devsecops-architect
reviewers:
  - A7-dotnet-backend-architect
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "d048e97d21b6993376faa212124a3eeaa33abc15"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Secrets and Supply Chain Security (OPS-SECRETS)

Owner: A16-cloud-devsecops-architect, with A7-dotnet-backend-architect input on build and dependency duties. Reviewers: A7-dotnet-backend-architect, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed. Approval record: none. Approver: Unknown.

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). This document cites zero archive paths in the body.

Checker note for parallel writers: Phase 13 writers produce sibling operations documents in the same run. Writers reference sibling Phase 13 documents by title in words and link no sibling Phase 13 file from this document until the Phase 13 gate confirms each sibling path, apart from the DevSecOps and CI/CD sibling named in Section 5. The coordinator reruns `python3 docs/tools/check_docs.py` at integration.

## 1. Purpose, scope, and current state

A16 uses this document for Phase 13 activity 3: secrets, certificates, software bill of materials (SBOM) duties, artifact signing, container hardening, dependency pinning, vulnerability scanning, and registry duties. Readers use this document to custody each named secret class with zero secret value in any record.

Writers state the current state first. The tracked repository holds zero secret stores, zero container registries, zero signing keys, and zero SBOM records at the baseline commit in the front matter. Writers claim zero implemented vault, zero signed artifact, and zero scanned dependency from this document. Every duty and value below carries Proposed status at issue unless a row states Unknown.

This document carries zero secret values. Section 2 names each secret class by name, holder, and consumer. A secret value enters zero document, zero log record, zero audit record, zero error response, and zero dry-run preview, per SEC-026 in the [identity, access, and credential security document](../12-security/identity-access-and-credential-security.md) (SEC-IDENTITY).

Scope in: the names-only secrets inventory, storage duties, rotation cadence placeholders, the certificate lifecycle pointer, SBOM duties, artifact signing duties, the container hardening checklist, dependency pinning and vulnerability scan duties with severity routing, and registry duties. Scope out: device certificate enrolment and rotation rules (the [device identity and key management document](../09-hardware/device-identity-and-key-management.md) (HW-IDENTITY) owns those rules), pipeline stage wiring (the [DevSecOps and CI/CD document](devsecops-and-ci-cd.md) (OPS-CICD) owns stage placement), and identity lifecycle rules (SEC-IDENTITY owns those rules).

Writers take secret custody rules, encryption targets, and lifetime placeholders from SEC-IDENTITY Sections 4.3, 6, and 7. Writers take severity assignment and release effects from the [quality gates and release criteria document](../14-quality/quality-gates-and-release-criteria.md) (QA-GATES) Section 5. Writers take device certificate lifecycle duties from HW-IDENTITY Sections 2 to 5. Writers take the runtime support horizon from [ADR-016](../05-architecture/architecture-decisions/ADR-016-runtime-lifecycle.md). Writers take approval evidence rules from [approval and change control](../00-governance/approval-and-change-control.md) (GOV-CHG).

## 2. Secrets inventory by name

Table 1 names each secret class. Column two states the holder duty. Column three states the consumer. Column four states the rotation cadence status. Writers record zero secret value in this table or in a record that cites this table.

| Secret class (name) | Holder and custody duty (Proposed) | Consumer | Rotation cadence |
|---|---|---|---|
| Database credentials | Platform secret store under the Section 3 duties. One credential set per environment scope. | Application services at data tier connection | Unknown. Owner: Security Engineer function with A12 review. |
| Broker certificates | Platform secret store under the Section 3 duties. One certificate per service identity. Certificate lifecycle rules sit in HW-IDENTITY for the controller leg. | Device gateway and broker clients | Unknown. Owner: A10-iot-hardware-architect proposes for device leg values; Security Engineer function approves with A12 review. |
| Device CA trust anchor | Platform key custody under the key management design. Anchor issuer and chain format read Unknown per HW-IDENTITY Section 9. | Enrolment validation at the gateway | Unknown. Owner: A12-security-architect with A10 input. |
| Controller private key | Per HW-IDENTITY Section 3. Generation location and storage location read Unknown per model. | Locker controller mTLS session | Unknown per HW-IDENTITY Section 3.2. Period values Unknown. |
| Controller provisioning token | One-time token presented at enrolment. The platform burns the token at issue. Token issue records actor, tenant, facility, device identity, and time with zero token value. | Enrolment flow only | One-time use. A second enrolment under one token fails. |
| Artifact signing keys | Platform key custody under the key management design. Signing scheme reads Unknown in Section 6. | Pipeline Stage 6 in OPS-CICD | Unknown. Owner: A12-security-architect with A16 input. |
| Token signing keys (access tokens, QR credentials) | Platform key custody under the key management design. | Platform token issue and validation | Unknown under SEC-010. Owner: Security Consultant function proposes; Security Engineer function approves with A12 review. |
| Webhook signing secret, one per subscription | Platform store under encryption. Each delivery signs with HMAC-SHA256 over timestamp and raw body. Shown once at registration. Zero return to callers after registration. | Webhook delivery signing | Rotation through the integrations API. Period Unknown under SEC-010. |
| Partner client secret | Integrator custody at the partner side. Value format reads Unknown pending the SEC-IDENTITY Section 10 ruling. | Partner integration calls | Unknown under SEC-010. |
| CI service secret | CI secret store. The pipeline reads the value from the environment at run time. Zero value in code, logs, or terminal output. | Pipeline authentication under a client credentials grant | Unknown under SEC-010. Owner: Security Consultant function proposes; Security Engineer function approves with A12 review. |
| Provider keys (payment, notification, metering providers) | Platform secret store under the Section 3 duties. One key set per provider per environment. Provider names, endpoints, and key formats read Unknown pending the integration contracts. | Provider client calls per module contract | Unknown per provider. Owner: A11-messaging-integration-architect with A12 review. |
| Password hashing parameters | Parameter set held under the key management design. Zero password value in any record. | Credential storage and validation | Unknown under SEC-010. |
| CLI access and refresh tokens | Operating system keychain keyed by profile, base URL, and subject. Keychain absence fails closed with zero plaintext fallback. | CLI operator calls | Refresh rotation and reuse detection Unknown under SEC-010. |

Writers state three rotation duties from SEC-IDENTITY Section 6. Each rotation issues a successor under the same scope and records predecessor and successor references with zero secret values. A rotation expands zero tenant scope and zero role rights. A rotation failure leaves the predecessor in force until the successor activates, or access denies under the expiry rule for the class.

## 3. Storage duties

Writers propose a central secret store (a vault). The vault product, hosting mode, and access protocol each read Unknown. Placeholder owner: A16-cloud-devsecops-architect with A12-security-architect review. Writers record the Proposed duty shape below and zero product claim.

| Duty | Rule (Proposed) | Status |
|---|---|---|
| Storage location | Each secret class in Table 1 rests in the vault under the class scope. A secret value enters zero source file, zero commit, zero build artifact, and zero container image layer. | Proposed; product Unknown |
| Encryption at rest | Secret values rest under AES-256 as a Proposed target, pending the SEC-010 key management decision in SEC-IDENTITY Section 7. | Proposed target; design Unknown |
| Access control | A named service identity reads one secret class per consumer row in Table 1. A read outside the consumer row denies and writes a security log entry. | Proposed |
| Read audit | Each vault read writes an audit record with service identity, secret class name, time, and outcome with zero secret value. An audit record gap at a release candidate records Blocked at QG-08 scope. | Proposed |
| Environment separation | Each environment scope holds a distinct secret set per class. A staging consumer reads zero production secret value. | Proposed |
| Backup and recovery | Vault backup and key recovery duties sit with the backup and disaster recovery sibling document. Writers state zero recovery value in this document. Recovery point and recovery time values read Unknown in the [data migration and export document](../07-data/data-migration-and-export.md) (DATA-MIGRATION) Section 4.1. | Unknown |

A vault outage follows the fail-closed rule per consumer. A service with zero secret read at startup denies startup and writes a startup failure record with zero secret value. Writers grant zero plaintext fallback path.

## 4. Certificate lifecycle pointer

HW-IDENTITY owns the device certificate lifecycle: enrolment under a trust anchor, one certificate per controller, rotation with predecessor and successor fingerprints, renewal before expiry, suspension, revocation, replacement, ownership transfer, and decommission with secure reset evidence (HW-IDENTITY Sections 2 to 5). This document owns zero device certificate rule. OPS-SECRETS carries the custody duty from Table 1: the platform records each key operation by device identity, certificate fingerprint, actor, tenant, and trace identifier with zero key value.

Writers hold five certificate values Unknown per HW-IDENTITY Section 9 and SEC-IDENTITY Table 5: anchor issuer and chain format, expiry period, rotation window and predecessor overlap rule, revocation latency target, and generation and storage location per model. Owners: A10-iot-hardware-architect proposes values per model; the Security Engineer function approves with A12 review. A custody record with an Unknown value supports zero lifecycle pass claim.

Broker certificates for service identities outside the controller leg follow the Table 1 custody rows. Writers state zero broker identity model in this document. The infrastructure architecture sibling owns service identity topology.

## 5. SBOM duty

Writers propose one SBOM per build output. Writers hold two candidate formats: SPDX and CycloneDX. Format selection reads Unknown. Placeholder owner: A16-cloud-devsecops-architect with A12-security-architect review.

| Element | Duty (Proposed) |
|---|---|
| Generation point | The pipeline generates the SBOM at OPS-CICD Stage 6, after the build stage exit record and before artifact signing. A build output with zero SBOM record stops promotion. |
| Content | Component name, version, supplier identifier where the source records one, license identifier where the source records one, and dependency relationship per component. Writers record zero secret value in the SBOM. |
| Storage | The pipeline stores the SBOM with the signed artifact set under one candidate identifier. Retention period reads Unknown. Owner: A16 with A12 review. |
| Audit use | A vulnerability scan failure record cites the SBOM identifier and component version. A scan record with zero SBOM reference records Blocked at the scan gate. |

## 6. Artifact signing

Writers propose signed artifacts. The signing scheme, key format, key storage product, and verification tool each read Unknown. Placeholder owner: A12-security-architect with A16-cloud-devsecops-architect input.

| Element | Duty (Proposed) |
|---|---|
| Signing point | The pipeline signs each artifact at OPS-CICD Stage 6 after SBOM generation. A deploy of an unsigned artifact records Fail at the OPS-CICD staging deploy stage. |
| Signature record | The pipeline stores one signature record per artifact with artifact identifier, signer identity, signing time in UTC, and algorithm identifier. Zero private key value and zero signature value enter a log line. |
| Verification | The deploy stage verifies each signature before artifact placement and records the verification outcome in the deploy record. A verification failure stops the deploy and retains the prior signed artifact set in the scope. |
| Key custody | Signing keys rest under the Table 1 artifact signing keys row. Key rotation cadence reads Unknown in Table 1. |

Writers claim zero signing maturity level. A scheme value in an A12 decision record replaces the Unknown rows in this section through a GOV-CHG change record.

## 7. Container hardening checklist

Writers propose five hardening duties per container image. Each duty carries Proposed status. Writers state zero base image selection in this document.

| Duty | Rule (Proposed) | Verification record |
|---|---|---|
| Minimal base | Each image builds on a minimal base with zero shell tooling where the service needs zero shell at runtime. Base image support dates align to the .NET 10 LTS horizon to 2028-11-14 under ADR-016. A16 records base image support dates against that horizon per the ADR-016 follow-up duty. | Image build record with base image identifier and support end date |
| Non-root runtime | Each container process runs under a non-root user identity. A root runtime record blocks promotion at the OPS-CICD staging deploy stage. | Runtime identity line in the deploy record |
| Read-only filesystem | Each container mounts a read-only root filesystem with named writable scopes per service need. A writable scope with zero named need records a defect at SEV-3 or higher per QA-GATES Section 5 on the observed risk. | Filesystem scope line in the image record |
| Pinned digest | Each image reference pins by digest. A tag-only reference blocks promotion. | Digest value in the artifact record |
| Zero embedded secrets | Each image carries zero secret value in layers, labels, or build arguments. A scan finding of an embedded secret value records Fail and raises a defect at SEV-1 per QA-GATES Section 5 (credential secret disclosure outcome). | Scan record per image with zero finding lines |

## 8. Dependency pinning and vulnerability scanning

Writers state four supply chain duties. Writers route each finding to the severity model in QA-GATES Section 5. Severity assignment follows observed outcomes in run records. Impact adjectives assign zero severity.

| Duty | Rule (Proposed) | Severity routing |
|---|---|---|
| Dependency pinning | Each dependency version pins to an exact version in the build definition. A floating version range blocks the build stage exit record. A version change writes a change record with prior version, new version, and reason. | A floating range at a release candidate records Blocked at the build stage until A16 records a pinning decision. |
| Vulnerability scan at build | The pipeline scans each build output and each SBOM at the OPS-CICD isolation and security scans stage. The scan record names scanner identifier, scan time in UTC, SBOM identifier, component, version, and finding identifier per finding. | Per QA-GATES Section 5 rows below. |
| Secret scan | The pipeline scans source, artifacts, and container images for secret values by name pattern. Zero secret value enters the scan record. | A secret value finding records SEV-1. Release stops. A waiver grants zero release with an open SEV-1 defect. |
| Fix and retest | A fix closes on a linked retest record on a named candidate with the same scan scope, per QA-GATES Section 6. A version bump claim and a commit reference each close zero finding. | A retest that reproduces the finding keeps the severity and reopens the gate effect line. |

| Finding outcome in a run record | Severity | Release effect |
|---|---|---|
| A credential value, signing key value, or embedded secret appears in a source file, artifact, image, log, or scan record | SEV-1 | Blocking. Release stops. Zero waiver covers an open SEV-1 defect. |
| A known vulnerability with an exploit path to a core journey, contract, or audit failure, or a required scan record missing at the candidate gate | SEV-2 | Blocking unless an unexpired sponsor waiver covers the defect or a sponsor decision removes the affected claim from scope. |
| A vulnerability in a component with a recorded alternate path or a recorded compensating control, with zero core journey outcome | SEV-3 | Non-blocking with an open defect record, a named owner role, and a target wave or candidate in the triage record. |
| A documentation or version label defect with zero task, contract, or evidence effect | SEV-4 | Non-blocking. The triage record names an owner role and a fix candidate or a deferral reason. |

A14 owns triage under QA-GATES Section 6. A12 consults on security outcomes. A16 records scan evidence locations in the pipeline run record. Scan tool product, finding database source, and rescan cadence each read Unknown. Placeholder owners: A16 with A12 review for tool and database values; A14 for rescan cadence in the triage record.

## 9. Registry duties

Writers state zero registry selection. Registry product, hosting scope, retention period, and access model each read Unknown. Placeholder owner: A16-cloud-devsecops-architect with A12-security-architect review.

| Duty | Rule (Proposed) | Status |
|---|---|---|
| Artifact registry | The pipeline pushes each signed artifact with its SBOM and signature record to one registry scope per environment. A push with zero signature record denies at the registry gate. | Proposed; product Unknown |
| Access control | A named service identity pushes artifacts. A named deploy identity pulls artifacts. Shared push and pull identity records a defect at SEV-2 or higher per QA-GATES Section 5 on the observed access outcome. | Proposed; identity model Unknown |
| Retention | Registry retention period and garbage collection duties read Unknown. Owner: A16 with A12 review. Writers set zero retention value in this document. | Unknown |
| Promotion | Promotion from staging to production scope copies the signed artifact digest with zero rebuild. A rebuild at promotion invalidates the Stage 6 signature record and records Fail at the deploy stage. | Proposed |

## 10. Open values register

| ID | Value | Missing element | Placeholder owner |
|---|---|---|---|
| UK-OPS-01 | Vault product, hosting mode, and access protocol | Product selection record | A16 with A12 review |
| UK-OPS-02 | Rotation cadence per secret class in Table 1 | Approved period value per class | Security Engineer function approves with A12 review; A10 proposes device leg values |
| UK-OPS-03 | Key management design (SEC-010) | Recorded design with generation, storage, rotation, and revocation duties | Security Consultant function proposes with A16 input; Security Engineer function approves with A12 review |
| UK-OPS-04 | SBOM format (SPDX or CycloneDX candidate) | Format selection record | A16 with A12 review |
| UK-OPS-05 | Artifact signing scheme, key format, and verification tool | Scheme selection record | A12 with A16 input |
| UK-OPS-06 | Registry product, retention period, and access model | Selection and retention records | A16 with A12 review |
| UK-OPS-07 | Scanner product, finding database source, and SBOM retention period | Tool and retention records | A16 with A12 review |
| UK-OPS-08 | Broker certificate identity model per service | Identity topology record in the infrastructure sibling | A16 with A12 review |

Approval record: none. Approver: Unknown. Date: 2026-12-15. Writers mark each duty Proposed at issue. Writers hold each register value Unknown. Execution evidence for this document: none. Product implementation evidence in the tracked repository: none.

## 11. Traceability and status note

Writers trace Table 1 to SEC-IDENTITY Section 6, SEC-004, SEC-005, SEC-010, SEC-020, and SEC-026. Writers trace Section 3 to SEC-IDENTITY Section 7 (AES-256 Proposed target) and DATA-MIGRATION Section 4.1 (recovery values Unknown). Writers trace Section 4 to HW-IDENTITY Sections 2 to 5 and Section 9. Writers trace Sections 5 and 6 to OPS-CICD Stage 6. Writers trace Section 7 to ADR-016 (base image support dates, .NET 10 LTS horizon to 2028-11-14). Writers trace Section 8 to QA-GATES Sections 5 and 6 and QG-08. Writers trace Section 9 to OPS-CICD Stage 7.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A16-cloud-devsecops-architect with A7-dotnet-backend-architect input | Initial Phase 13 draft: names-only secrets inventory (13 classes, zero values), Proposed vault storage duties with Unknown rotation cadences, HW-IDENTITY certificate lifecycle pointer, SBOM duty with SPDX/CycloneDX candidate held Unknown, Proposed artifact signing with Unknown scheme, container hardening checklist, dependency pinning and vulnerability scan duties routed to the QA-GATES severity model, registry duties held Unknown, and open values register UK-OPS-01 to UK-OPS-08 | Pending A7, A12, and A0 review |
