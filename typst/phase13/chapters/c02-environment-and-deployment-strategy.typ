
= LockSys Environment and Deployment Strategy (OPS-ENV)

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: OPS-ENV - owner: A16-cloud-devsecops-architect - status: draft - evidence status: proposed_]]

Owner: A16-cloud-devsecops-architect. Reviewers: A15-performance-sre-engineer, A12-security-architect, and A0-documentation-architect. Status: draft. Evidence status: Proposed for each target rule in this document. Person names stay Unknown. Approval record: none.

== 1. Purpose, scope, and alignment rule

The Cloud and DevSecOps Architect (A16) writes this document for Phase 13. Readers use this document to assign each deployment target to one QA-ENV rung or to production, to promote a candidate artifact through the ladder, and to assign per-environment identity, secret, and configuration duties.

Writers take the rung ladder ENV-1 to ENV-6, the rung promotion rule, synthetic data rules, simulator duties, and test credential classes from the test environment and data document (QA-ENV). Writers take the deployment node set, the secrets logical names, and the backup duty split from the deployment architecture (ARCH-DEPLOY) Sections 2, 6, 7, and 8. Writers take release waves, standing gates E1, E2, X1, and X2, and wave entry and exit criteria from the product strategy and roadmap Section 4. Readers find full source paths in the source freeze manifest. Writers cite QA-ENV, ARCH-DEPLOY, ENV, and MOD labels as trace anchors and claim zero implementation from a citation.

Writers state one alignment rule for this document: QA-ENV governs each test rung. This document maps deployment environments onto the QA-ENV ladder and adds a production deployment target past ENV-6. This document creates zero rival ladder and renumbers zero QA-ENV rung. ARCH-DEPLOY Section 6 proposes a four-environment ladder with a hardware test bench beside the test environment. Table 1 reconciles the ARCH-DEPLOY ladder with QA-ENV rungs. QA-ENV text governs a conflict on rung purpose, rung data, and rung exit records.

Writers state the current state in one sentence: the tracked tree holds zero deployed environment. A16 claims zero environment, zero account, zero project, and zero pipeline in the tracked tree at the front matter commit. Table 1 in the infrastructure architecture document (OPS-INFRA) records the verified absence search. Writers create zero cloud resource under this document.

Checker note: parallel Phase 13 writers produce sibling operations documents in the same run, including a CI/CD document and a secrets and supply chain document. Writers refer to each sibling document in words and link no sibling file from this document. The coordinator reruns `python3 docs/tools/check_docs.py` at integration before any commit claim.

== 2. Mapping QA-ENV rungs to deployment environments

Writers mark each mapping rule Proposed. Writers state each host size, replica count, data volume, and cadence value as Unknown.

\_Table 1. QA-ENV rung to deployment environment map.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*QA-ENV rung*], [*Deployment environment (Proposed)*], [*Boundary rule (Proposed)*], [*Data rule pointer*]), [ENV-1 Local developer environment], [Developer workstation with a local container profile. Zero shared deployed service], [Workstation secret store with a local reference name per QA-ENV Section 6. Zero cloud account duty], [Synthetic fixture data with a deterministic seed per QA-ENV Section 3. Zero production record and zero production credential value], [ENV-2 Simulator environment], [Simulator service in a non-production boundary. The simulator endpoint serves device-leg contract cases], [One non-production account or project for simulator and integration duties, apart from the staging boundary in Table 1 ENV-5 row], [Synthetic device identities bound to a synthetic tenant per QA-ENV Sections 2 and 4. The simulator actuates zero physical door], [ENV-3 Integration environment], [Integration deployment of platform services, broker, and simulator endpoint together], [Same non-production boundary as ENV-2 or a distinct account or project inside the non-production estate. Appendix record names the choice with a dated record before first evidence use], [Synthetic tenant sets with a second synthetic tenant for cross-tenant negative cases per QA-ENV Section 2. Zero production personal data], [ENV-4 HIL bench environment], [Hardware test bench in an attended lab. Zero cloud deployment environment serves this rung], [Bench network holds zero connection to the production device gateway per ARCH-DEPLOY Section 6 invariant 3], [Test tenant with a bound facility and locker set per QA-ENV Section 2. Bench devices hold zero production tenant assignment], [ENV-5 Staging environment], [Staging deployment with production-like topology in the selected mode per ARCH-DEPLOY Section 6], [One staging account or project apart from production and apart from ENV-2 and ENV-3 boundaries], [Synthetic tenant fixtures at release scale per QA-ENV Section 2. Zero production data copy absent an A9 and A13 record with a named approver], [ENV-6 Field pilot environment], [Pilot deployment at a commissioned pilot site in the selected mode for the pilot tenant segment], [Pilot site boundary apart from fleet production. Cloud-managed pilots sit in a pilot account or project. Self-hosted pilots sit on tenant site hosts], [Pilot tenant records for the pilot configuration per QA-ENV Section 2. A pilot PASS carries zero fleet-wide claim], [Production (past ENV-6, zero QA-ENV rung)], [Production deployment for live tenant operation], [One production account or project per deployment mode segment per OPS-INFRA Section 6.1. Zero shared boundary with a non-production environment], [Production tenant records with tenant scope per IFR-003 on each tier per ARCH-DEPLOY Section 6])]]

Writers state three mapping invariants:

+ Each deployed environment holds separate data tier instances. Zero environments share a PostgreSQL, TimescaleDB, Redis, or RabbitMQ instance, per ARCH-DEPLOY Section 6 invariant 2.
+ Each environment holds separate secret material under separate logical names per ARCH-DEPLOY Section 7. Zero secrets cross environments, per ARCH-DEPLOY Section 6 invariant 1.
+ The hardware test bench connects zero bench controllers to the production device gateway, per ARCH-DEPLOY Section 6 invariant 3 and Table 1 ENV-4 row.

== 3. Promotion rules

Writers state four promotion rules Proposed. A14 owns rung exit records per QA-ENV Section 8. A16 owns artifact promotion between deployment environments.

+ \_Evidence carries upward.\_ A rung PASS records evidence at the rung level and carries zero weight at a higher rung, per QA-ENV Section 2. An ENV-2 simulator PASS proves software behaviour and proves zero hardware behaviour. An ENV-4 bench PASS proves behaviour for the exact unit in the run record. An ENV-6 pilot PASS proves behaviour at the pilot site and proves zero fleet claim.
+ \_Artifact carries upward.\_ A candidate artifact promotes from one deployment environment to the next with the same image digest and the same configuration record identifier. A rebuild inside a higher environment breaks the promotion chain. The higher environment receives a fresh candidate and restarts promotion evidence at the lower rung for the changed surface.
+ \_Data promotes zero.\_ Synthetic tenant records, simulator identities, and bench bindings stay inside the rung that owns the record. A promotion moves zero data record upward. A staging load with a production source needs an A9 and A13 record with a named approver per QA-ENV Section 2 ENV-5 row. The approver record reads Unknown at issue.
+ \_Secrets promote zero.\_ Each environment receives secret material through a per-environment secret reference. A promotion record names the logical secret name and the destination environment. A promotion record records zero secret value.

Writers state the promotion sequence in Table 2. Each arrow needs the exit record named in the final column.

\_Table 2. Promotion sequence.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Step*], [*Promotion*], [*Exit record needed before promotion*]), [1], [ENV-1 to ENV-2], [Local run record with fixture version, code version, and outcome per check per QA-ENV Section 2], [2], [ENV-2 to ENV-3], [Simulator run record with simulator version, configuration identifier, synthetic tenant identifier, and outcome per case per QA-ENV Section 2], [3], [ENV-3 to ENV-4 for a hardware claim], [Integration run record with service and broker versions, fixture version, and outcome per case per QA-ENV Section 2. Gate E-03 in QA-ENV Section 8 needs an ENV-2 and ENV-3 baseline for the same payload and correlation cases], [4], [ENV-3 to ENV-5], [Integration run record per QA-ENV Section 8. A green contract and isolation sweep gates the ARCH-DEPLOY Section 6 test-to-staging step], [5], [ENV-4 record into the device profile], [Bench run record per HIL row with unit identity, firmware and protocol versions, procedure version, and witness role per QA-ENV Section 2], [6], [ENV-5 to ENV-6], [Staging run record with deployment topology identifier, fixture version, service versions, and outcome per check per QA-ENV Section 2. Pilot site record names site, power, and network conditions], [7], [ENV-6 to production for the pilot tenant segment], [Pilot acceptance record per unit with ACT-03 acceptance and the open defect list per QA-ENV Section 2], [8], [Staging artifact to fleet production], [Release approval by role per ARCH-DEPLOY Section 6, plus wave gate evidence per Section 7 of this document. Warm rollback criteria stay Unknown pending the Phase 13 CI/CD document])]]

Writers state one exception rule: a skipped step records Blocked with the missing rung as the cause. A16 counts zero skipped-step promotion as evidence.

== 4. Per-environment identity and secrets duties

Writers point identity and secret duties at the governing documents. Writers state each per-environment duty in Table 3 as a pointer with a duty holder role. Writers create zero second secret table in this document.

\_Table 3. Identity and secrets pointers per environment.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Duty*], [*Governing record*], [*Per-environment rule (Proposed)*], [*Duty holder role*]), [Logical secret names], [ARCH-DEPLOY Section 7 secret class table], [Each environment uses the same logical names with distinct secret material per environment. Environment-specific variable names stay Unknown pending secret store selection], [A16 with A12 review], [Test credential classes and lifetimes], [QA-ENV Section 6 Table 4 and duties 1 to 5], [Each rung uses the credential class for the rung. Each run record names a vault reference and records zero credential value. Expiry values stay Unknown per class], [A12 with A14], [Workload identity per environment], [OPS-INFRA Section 6.3], [Each environment holds distinct workload identities per tier. A non-production credential authenticates zero production workload], [A16 with A12 review], [Human administration per environment], [OPS-INFRA Section 6.3 rule 2 and ARCH-TRUST BC-01 to BC-03], [Named accounts per environment. Break-glass access records approver, UTC date, and reason in the canonical decision log], [Platform operations role per mode], [Controller and broker credentials], [ARCH-DEPLOY Section 7 and QA-ENV Section 6 broker and bench rows], [One credential binds one tenant, one facility, and an enumerated locker set. Revocation writes a record per QA-ENV Section 6 duty 5], [Device gateway operations role with A10 and A14 input for bench credentials], [Rotation and revocation schedules], [Phase 13 secrets and supply chain document, in words at integration], [Rotation schedules, certificate periods, and revocation windows stay Unknown at issue in this document], [A12 with A16])]]

Writers state one secrets invariant for this document: a deployment record, a promotion record, a run record, and a log artifact each carry a secret reference name and carry zero secret value.

== 5. Deployment cadence (Proposed)

Writers propose deployment cadence principles. Writers state each cadence value as Unknown. A15 owns cadence evidence with A16 after the first recorded baseline runs.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Cadence item*], [*Proposed principle*], [*Value status*]), [ENV-3 integration deploy], [Deploy each candidate that passes ENV-2 simulator cases. A candidate with a simulator defect stays at ENV-2], [Frequency Unknown], [ENV-5 staging deploy], [Deploy each release candidate that passes the ENV-3 contract and isolation sweep. Staging rehearses deployment configuration and upgrade behaviour per QA-ENV Section 2], [Frequency Unknown], [ENV-6 pilot deploy], [Deploy to a pilot site on a pilot acceptance record with site conditions named. Zero cadence rule creates a fleet claim], [Frequency Unknown], [Production deploy], [Deploy from staging artifacts on release approval by role per ARCH-DEPLOY Section 6. Release trains in Section 7 govern wave scope for each production change], [Frequency Unknown], [Patch and hotfix deploy], [A hotfix enters at ENV-3, rehearses at ENV-5, and reaches production on an expedited release approval record. The expedited path skips zero rung exit record], [Threshold values Unknown])]]

Writers state one cadence rule: a cadence claim needs a dated deployment record with candidate identifier, environment, UTC date, and operator role. A calendar statement with zero deployment record creates zero cadence evidence.

== 6. Configuration management

Writers propose configuration duties per environment. A16 owns configuration records. A12 reviews each config change that touches identity, secret references, network egress, or tenant scope.

\_Table 4. Configuration duties.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Config class*], [*Proposed rule*], [*Record*]), [Non-secret environment config], [Versioned config per environment. The config record names environment, candidate identifier, image digest, and config version identifier. A config change inside a higher environment breaks artifact promotion per Section 3 rule 2], [Config version record per deploy], [Secret references], [Config records hold a secret reference by logical name from ARCH-DEPLOY Section 7 and hold zero secret value. Environment-specific variable names stay Unknown pending secret store selection], [Reference name per secret class per deploy], [Feature and policy config], [Tenant-affecting policy values ride in versioned config records with an approver role. Zero policy value rides in a secret value], [Policy change record with approver role and UTC date], [Topology config], [Staging holds a topology identifier per QA-ENV Section 8. Production topology values stay Unknown pending DEC-P00-03 and capacity evidence], [Topology identifier per deploy], [Drift check], [A16 runs a config drift check per environment on a cadence with value Unknown. A drift record names expected config version, found config version, and duty holder role], [Drift record per check])]]

Writers state one configuration invariant: each environment resolves config from the per-environment config record and secret references for the candidate. Zero environments share a config record instance. Zero config records hold a secret value.

== 7. Release trains and waves

Writers point release train scope at the product strategy and roadmap Section 4. Writers create zero second wave table in this document. Table 5 restates train duties as deployment pointers.

\_Table 5. Release train pointers.\_

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Release train*], [*Wave scope pointer*], [*Deployment duty (Proposed)*]), [Foundation train], [Wave 1: Foundation, MOD-01 to MOD-04, in the roadmap Section 4 table], [Deploy the platform core through ENV-3, ENV-5, and ENV-6 pilot records. Wave entry gate E1 needs deployment mode under DEC-P00-03 and contradiction C-06 recorded before a release candidate counts as releasable], [MVP verticals train], [Wave 2: MVP verticals, MOD-05 to MOD-08, in the roadmap Section 4 table], [Deploy each vertical on the foundation core. Pilot readiness records for deposit, pickup, custody, and return flows gate pilot site deployment per the roadmap exit criteria], [Enterprise train], [Wave 3: Enterprise, MOD-09 to MOD-12, in the roadmap Section 4 table], [Deploy rentals, billing, maintenance, and notifications on recorded Wave 2 exit evidence. Payment and notification provider sandbox records precede production provider config per QA-ENV credential duties], [Monetization train], [Wave 4: Monetization, MOD-13, MOD-15, and MOD-14, in the roadmap Section 4 table], [Deploy identity depth, pricing plans, and integrations on recorded Wave 3 exit evidence. Identity and API access policy records precede production identity config])]]

Writers state three train rules:

+ A release train promotes wave scope. A train carries zero module from a later wave into an earlier wave production deploy absent a recorded wave gate exception in the canonical decision log.
+ Standing gates E1 and E2 govern train entry. Standing gates X1 and X2 govern train exit. Writers take gate text from the roadmap Section 4 standing gates paragraph. A chat message and a draft document satisfy zero gate, per the roadmap.
+ Each train deploy records candidate identifier, image digest, config version identifier, wave identifier, and gate evidence pointers. A train record with zero wave identifier fails review.

== 8. Rollback posture

Writers point rollback procedure to the Phase 13 CI/CD and DevSecOps document. Writers state posture principles in this section and create zero rollback procedure in this document.

+ \_Artifact rollback posture.\_ A failed production deploy rolls back to the prior candidate image digest with the prior config version identifier. The rollback deploy records candidate identifier, rollback reason in words, UTC date, and operator role.
+ \_Data posture.\_ A rollback that follows a data migration needs a roll-forward or a paired data restore record per the migration safety duties in the CI/CD document. Writers claim zero reversible migration at issue. Migration reversibility values stay Unknown.
+ \_Pilot posture.\_ A pilot rollback returns pilot tenant records to the pilot boundary state in the pilot acceptance record. A pilot rollback creates zero fleet claim and closes zero production defect.
+ \_Warm rollback criteria.\_ ARCH-DEPLOY Section 6 records warm rollback criteria as Unknown pending Phase 13. Writers carry the Unknown value in this section. A15 with A16 owns the value after first staging rehearsal records exist.

Writers state one posture rule: a rollback record names the environment, the prior candidate, the failed candidate, and the evidence record for the failure. A rollback with zero evidence record fails review.

== 9. Open values

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Value*], [*Status*], [*Owner role*]), [Deployment cadence frequencies per environment in Section 5], [Unknown], [A16 with A15], [Warm rollback criteria and rollback thresholds in Section 8], [Unknown], [A16 with A15], [Environment-specific variable names and secret store product], [Unknown], [A16 with A12], [Credential lifetime per QA-ENV class], [Unknown], [A12 with A14], [Host sizing, replica counts, and data volumes per environment], [Unknown], [A16 with A15], [Drift check cadence in Section 6], [Unknown], [A16 with A15], [Production-sourced staging data approver record], [Unknown], [A9 and A13], [Expedited hotfix thresholds in Section 5], [Unknown], [A16 with A12 and A14])]]

== 10. Traceability and status note

Writers trace each rung mapping to QA-ENV Section 2 and Section 8. Writers trace ladder invariants to ARCH-DEPLOY Section 6. Writers trace secret logical names to ARCH-DEPLOY Section 7 and credential duties to QA-ENV Section 6. Writers trace release trains and gates E1, E2, X1, and X2 to the product strategy and roadmap Section 4. Writers trace identity boundaries to OPS-INFRA Section 6.3 in words and to ARCH-TRUST BC-01 to BC-13 in the trust document. Writers claim zero test execution, zero deployment, and zero rollback operation from a citation.

Writers mark this document Proposed at issue on 2026-12-15. Test evidence for this document: none. Approval record: none. Approver: Unknown.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Version*], [*Date*], [*Author role*], [*Change*], [*Approver*]), [0.1], [2026-12-15], [A16-cloud-devsecops-architect], [Initial Phase 13 draft OPS-ENV: QA-ENV ENV-1 to ENV-6 mapping to deployment environments, promotion rules, identity and secrets pointers, Proposed cadence, configuration management, release train pointers, and rollback posture pointer], [])]]
