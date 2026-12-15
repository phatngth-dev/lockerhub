---
id: COMP-MATRIX
title: LockSys Compliance Applicability Matrix (COMP-MATRIX)
status: draft
owner: A13-privacy-compliance-specialist
reviewers:
  - A2-standards-regulatory-researcher
  - A0-documentation-architect
source_baseline:
  repository_commit: "e0de270b65d9bbbd47dae54cee8efbc34e3eb92c"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: docs/05-projects/locksys/00-governance/decision-log.md
evidence_status: proposed
standards:
  - ISO/IEC 27001:2022
  - ISO/IEC/IEEE 15289
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Compliance Applicability Matrix (COMP-MATRIX)

Owner: A13-privacy-compliance-specialist. Standards input: A2-standards-regulatory-researcher. Reviewers: A2-standards-regulatory-researcher and A0-documentation-architect. Status: draft. Evidence status: Proposed for each determination in Section 3. Edition and status facts carry Verified marks in Section 3 where publisher pages support the mark. Approval record: none. Approver: Unknown. Writers claim certification and compliance for zero frameworks in this document. Writers reproduce zero clause text in this document. A13 escalates each legal determination to qualified counsel and records the counsel input with maker and date in the [decision log](../05-projects/locksys/00-governance/decision-log.md).

Readers find full source paths in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md). Writers cite sources with labels in words in the body and cite zero archive paths in this document.

## 1. Purpose, scope, and method

A13 records a framework-by-framework applicability assessment for Phase 11 activities 6 and 7 in this document. Activity 6 covers GDPR, HIPAA, PCI DSS, FedRAMP, CJIS, SOC 2, ISO/IEC 27001, UL 294, WCAG, and Vietnam and local requirements where a use case, jurisdiction, data set, customer, system boundary, and legal role make a framework applicable in fact. Activity 7 covers edition verification: exact current edition, effective date, official source, and transition status for each framework, with drafts and proposals tracked apart from effective obligations. The coordinator supplies ASVS, SSDF, PCI DSS, and WCAG edition facts from 2026-12-15 Firecrawl retrieval. A2 supplies the remaining edition facts. A13 records the determination per framework. Counsel supplies legal determinations. This matrix holds zero legal determination at issue.

Writers judge each framework against actual LockSys facts in tracked documents. Writers state the facts at the head of Section 2 and trace each matrix row to the facts in the row rationale. A framework with a weak fact base keeps Unknown status. A row earns Not applicable status through a factual rationale plus a recorded approver. Writers hold the HIPAA row at Unknown pending counsel determination and hold the approver record open.

Writers pair this matrix with the companion [standards and regulatory register](standards-and-regulatory-register.md) (STD-REG). STD-REG carries exact editions, status values, and publisher URLs. Section 3 carries determinations. A register entry in STD-REG proves edition facts and proves zero applicability. A determination in Section 3 proves zero edition fact apart from the edition cell.

## 2. LockSys facts used in the assessment

Writers ground each rationale in a fact with a tracked home. A rationale with zero tracked fact keeps Unknown status.

| Fact | Content | Tracked home |
|---|---|---|
| Product shape | Multi-tenant SaaS locker platform with tenant, facility, site, compartment, assignment, credential, billing, and audit duties inside a shared platform | [data classification and flow](../07-data/data-classification-and-flow.md) (DATA-CLASS) Sections 3 and 4 |
| Data classes | CLASS-01 personal identity, CLASS-02 credentials and secrets-adjacent records, CLASS-05 financial and billing records, and CLASS-04 evidence and custody records carry personal, credential, payment-reference, and custody content; CLASS-01 to CLASS-08 carry Unknown framework applicability per PRI-007 in DATA-CLASS | DATA-CLASS Sections 3, 5, and 7 |
| Provider position | Writers name Stripe for payment processing, SendGrid for email delivery, and Twilio for SMS delivery. The platform holds raw card data at the payment provider and holds payment references as Restricted records. Contract terms, processing terms, subprocessor lists, regions, and provider log retention read Unknown per provider | DATA-CLASS Sections 3 and 5; CLASS-05 in DATA-CLASS |
| Vertical scope | VERT-01 parcel delivery, VERT-02 workplace IT asset custody, VERT-03 evidence and custody storage, VERT-04 key management, and VERT-05 rental and storage carry v1-candidate status with sponsor approval Proposed and pending. VERT-10 healthcare item transfer carries research status. VERT-11 government records carries research status | [vertical catalog](../01-product/vertical-catalog.md) (VERT-CAT) |
| Customer evidence | Zero tracked record names a hospital customer, a health plan, a clearinghouse, a criminal justice agency customer, or a United States federal agency customer at the baseline commit | VERT-CAT approval cells; DATA-CLASS Section 7 |
| Hardware evidence | Manufacturer, model, controller revision, firmware version, and certification evidence read Unknown per locker model and per vertical | VERT-CAT hardware assumption cells |
| Deployment facts | Hosting region, deployment market per tenant, and data subject locations read Unknown in tracked documents at the baseline commit | DATA-CLASS Section 6 open values |
| Seed planning claims | A frozen planning source names SOC 2 Type II certification as planned with Proposed status and zero dated evidence | Writers record the claim as Proposed input in Section 3 and claim zero attestation from the claim |

Writers hold three scope limits. First, this matrix assesses applicability and claims zero compliance. Second, this matrix records zero breach notification duty value; counsel and the data protection assessment own duty values. Third, this matrix states zero hardware certification value per model; hardware discovery owns model facts.

## 3. Applicability matrix

A2 retrieved publisher pages on 2026-12-15 via Firecrawl and marked edition facts Verified where the publisher page supports the mark. Writers carry the Verified mark in the edition cell. Writers state draft and future obligations in a separate column. Draft text creates zero current obligation in each row.

| Framework | Edition and status (retrieved 2026-12-15) | Applicability rationale against LockSys facts | Responsible entity | Owner role | Determination | Draft and future obligations (separate) | Next evidence needed |
|---|---|---|---|---|---|---|---|
| GDPR | Regulation (EU) 2016/679 at EUR-Lex; in force. Verified | CLASS-01, CLASS-03, CLASS-04, CLASS-05, and CLASS-07 carry personal data. Deployment region and data subject locations read Unknown. Provider regions read Unknown. Role split between platform operator and tenant reads Unknown | Platform operator and tenant in roles counsel maps per data class | A13-privacy-compliance-specialist with counsel | Unknown pending counsel, deployment region facts, and role mapping | Zero draft obligation recorded at retrieval. Counsel confirms amendment and related-regime facts at review | Counsel role map per CLASS-01 to CLASS-08, deployment and subject location facts, provider processing terms and regions from the DATA-CLASS Section 5 review records |
| HIPAA | HHS HIPAA pages for professionals at 45 CFR Subtitle A Subchapter C; Privacy Rule, Security Rule, Breach Notification Rule, and Enforcement Rule in force. Verified | Zero hospital, health plan, or clearinghouse customer appears in tracked records. VERT-10 healthcare item transfer carries research status with zero sponsor approval. Zero CLASS row names protected health information | A covered entity and the covered entity business associates, each in a role counsel maps, in a health care deployment with protected health information | A13-privacy-compliance-specialist with counsel | Unknown pending counsel determination on customer and deployment facts; approver record open | Zero draft obligation recorded at retrieval. Health care rulemaking facts read Unknown pending counsel review | A signed customer record with a health care role, a protected health information flow map, and a counsel approver record for a final determination |
| PCI DSS | PCI DSS v4.0.1, current limited revision. Future-dated requirements took effect on 2025-03-31 and carry current status at retrieval. v4.0 retired on 2024-12-31. Verified | CLASS-05 holds platform payment references with raw card data at the payment provider. The charter excludes a custom payment gateway. Provider-held card data reduces platform scope and erases zero platform scope: billing records, references, and provider integration stay in platform scope | Platform operator for platform payment scope; payment provider for provider payment scope | A13-privacy-compliance-specialist with A12-security-architect review and Finance Manager input | Unknown pending scoping evidence and provider terms | Future-dated requirements carry current status from 2025-03-31. Writers track zero PCI DSS draft obligation at retrieval | Cardholder data flow diagram per CLASS-05 flow, provider attestation and processing terms, reference handling evidence, and an assessment path decision recorded with the payment owner |
| FedRAMP | FedRAMP Consolidated Rules for 2026 at fedramp.gov; publisher changelog records official launch on 2026-06-24. Scope guidance rests on OMB Memorandum M-24-15. Verified | FedRAMP covers cloud services handling federal information for federal agencies. Primary hosting direction reads Unknown. Zero federal agency customer appears in tracked records. Zero deployment fact places LockSys under a federal agency use case | Cloud service provider and the authorizing federal agency, each in a role the agency determination fixes | A13-privacy-compliance-specialist with A5-enterprise-system-architect and A12-security-architect input | Unknown; conditional on a federal hosting and customer decision | 2026 consolidated rules carry current status at retrieval. Writers track authorization terminology under the 2026 rules and claim zero legacy-status fact from memory | Hosting and customer facts, an agency scope determination, and a recorded provider decision on pursuit of certification |
| CJIS | FBI CJIS Security Policy; unconfirmed candidate version (direct policy file URL pending) located at retrieval via the FBI CJIS pages. Edition mark: Unconfirmed candidate, policy-owner confirmation open | CJIS duties attach to criminal justice information handling. VERT-03 evidence and custody storage carries v1-candidate status with sponsor approval Proposed. CLASS-04 custody records could carry criminal justice information under an agency tenant. Zero agency customer appears in tracked records | Criminal justice agency and the agency service provider under agency policy | A13-privacy-compliance-specialist with A12-security-architect input | Unknown; conditional on a criminal justice agency tenant and criminal justice information flows | Policy version movement tracks apart from this row. Writers claim zero version currency fact past the retrieval date | VERT-03 customer type record, criminal justice information flow map per CLASS-04 flow, agency agreement facts, and policy-owner confirmation of the current version |
| SOC 2 | AICPA 2017 Trust Services Criteria with Revised Points of Focus 2022 at the AICPA SOC suite landing page. Verified | SOC 2 operates as a voluntary attestation an enterprise SaaS customer requests. A frozen planning source names SOC 2 Type II as planned with Proposed status and zero dated evidence. Zero customer requirement record and zero attestation evidence appear in tracked documents | Platform operator as the service organization under attestation | A13-privacy-compliance-specialist with A12-security-architect input | Unknown pending a commercial requirement, a system scope decision, and an observation record | Proposed 2027 Trust Services Criteria exposure draft carries draft status and creates zero current obligation | Customer requirement records, attestation scope decision, control evidence over an observation window, and an examiner engagement record |
| ISO/IEC 27001 | ISO/IEC 27001:2022 in the [standards register](../00-framework/standards-register.md). Verified in the register row | ISO/IEC 27001 operates as a voluntary information security management standard. A multi-tenant SaaS operator fits the management-system scope as a candidate. Zero management decision record adopts the standard in tracked documents | Platform operator as the organization under the management system | A13-privacy-compliance-specialist with A12-security-architect input | Unknown pending a management adoption decision | Zero draft obligation recorded at retrieval | Scoped management decision, risk assessment record, and certification ambition record with sponsor approval |
| UL 294 | UL 294, Standard for Access Control System Units. UL Solutions service page retrieved via Firecrawl carries zero edition value. ANSI listing records edition Unconfirmed (ANSI listing secondary) with publication on 2023-05-24. Edition mark: Unconfirmed candidate pending UL confirmation | UL 294 covers testing and certification of access control system units and components. LockSys integrates third-party locker hardware. Manufacturer, model, and certification evidence read Unknown per model in VERT-CAT | Hardware manufacturer for product listing; platform operator for deployed configuration evidence per site | A13-privacy-compliance-specialist with A10-iot-hardware-architect input | Unknown per manufacturer and model | Edition transition facts read Unknown pending UL confirmation at hardware discovery | Manufacturer, model, firmware, and listing certificate record per deployed model, plus site authority requirements per deployment |
| WCAG | WCAG 2.2, W3C Recommendation dated 2024-12-12. Date from coordinator retrieval on 2026-12-15 apart from the register row (see STD-REG) | WCAG 2.2 governs web content accessibility. LockSys responsive web surfaces carry accessibility requirements as a candidate product standard pending the C-71 decision record. Vendor kiosk interfaces sit behind the vendor boundary in tracked architecture records. Legal duty per jurisdiction and customer contract reads Unknown | Platform operator for LockSys web surfaces (candidate); hardware vendor responsibility per contract record pending | A13-privacy-compliance-specialist with UX input from the product architecture roles | Candidate adopted-standard determination pending the C-71 Sponsor and QA decision record; legal duty Unknown per jurisdiction and contract | Zero draft obligation recorded at retrieval | Conformance target decision, surface-by-surface accessibility test evidence, and vendor interface responsibility records |
| Vietnam personal data protection law | Law No. 91/2025/QH15 on Personal Data Protection in the Official Gazette at chinhphu.vn, issued 2025-06-26 and effective 2026-01-01. Verified candidate; Official Gazette text confirmation pending | Vietnam duties attach where Vietnam forms a deployment market or involves relevant data subjects. Deployment market and subject location facts read Unknown. Decree No. 13/2023/ND-CP gives way to the 2025 law. An implementing decree number requires official-text confirmation at counsel review | Data controller and data processor in roles counsel maps under Vietnam law | A13-privacy-compliance-specialist with qualified Vietnam counsel | Unknown; conditional on deployment market and data subject facts | Implementing instruments under the 2025 law track apart from the law row. Writers claim zero decree currency fact past official-text confirmation | Market and hosting facts, data subject location facts, role mapping under Vietnam law, and cross-border transfer assessment records |
| OWASP ASVS (voluntary standard) | OWASP ASVS 5.0.0 stable at owasp.org/projects/asvs. Verified | ASVS supplies application security verification levels a project adopts through a recorded decision. LockSys web, API, and identity surfaces present a fit for adoption as a verification standard. Adoption under ASVS creates zero legal duty | Platform engineering organization under the adopted standard | A12-security-architect with A2-standards-regulatory-researcher input; A13 records the row | Applicable on adoption decision; adoption level Unknown pending A12 decision | Zero draft obligation recorded at retrieval. Writers track the next stable release at re-verification | Level decision record, ASVS mapping to security requirements, and verification evidence per surface |
| NIST SSDF (voluntary standard) | NIST SP 800-218, Secure Software Development Framework v1.1, Final with February 2022 publication at CSRC. Verified | SSDF supplies secure development practices a software organization adopts through a recorded decision. A future platform codebase build fits the practice scope as a candidate. Adoption under SSDF creates zero legal duty | Platform engineering organization under the adopted practices | A12-security-architect with A2-standards-regulatory-researcher input; A13 records the row | Applicable on adoption decision; adoption scope Unknown pending engineering decision | SSDF Rev. 1 draft dated 2025-12-17 carries draft status apart from the v1.1 Final text and creates zero current obligation | Practice adoption record, practice-to-evidence mapping per release, and draft tracking at the next SSDF publication event |

Writers record a reading rule for the table. Version 1.1 Final text governs the SSDF row. The Rev. 1 draft governs zero row. PCI DSS v4.0.1 governs the PCI row with future-dated requirements in current status. SOC 2 exposure draft text governs zero row.

## 4. Draft and future obligations, tracked apart

Writers keep draft text and future-dated text apart from effective obligations in a short register. A future date in a publisher record moves a requirement into current status at the stated date. Writers record each movement with a retrieval date.

| Item | Status at 2026-12-15 | Treatment in this matrix |
|---|---|---|
| NIST SP 800-218 SSDF Rev. 1 draft, dated 2025-12-17 | Draft | Zero current obligation. Writers track the draft record and re-verify at a Final publication event |
| PCI DSS v4.0.1 future-dated requirements, effective 2025-03-31 | Effective (past date at retrieval) | Current obligations inside the PCI DSS row. Writers claim zero future status for the dated requirements |
| PCI DSS v4.0 | Retired 2024-12-31 | Zero governing text. Writers cite v4.0.1 in the PCI row |
| SOC 2 Proposed 2027 Trust Services Criteria exposure draft | Draft (exposure draft) | Zero current obligation. Writers track the draft record apart from the 2017 criteria with 2022 revised points of focus |
| FedRAMP Consolidated Rules for 2026, launched 2026-06-24 | Effective publisher rules at retrieval | Current rules inside the FedRAMP row, with agency scope determinations recorded per use case |

## 5. Moving a determination

Writers move a row from Unknown on evidence, record by record. A determination gains effect through a decision record with maker, date, and approver in the decision log. A status change updates Section 3, STD-REG, and the data protection assessment in one edit.

| Gate | Evidence record | Owner role |
|---|---|---|
| Customer and market facts | Signed customer record, deployment market record, hosting record, and data subject location record per tenant type | A13-privacy-compliance-specialist with commercial input |
| Data flow facts | Flow map per CLASS row into providers, regions, and recipients, tied to DATA-CLASS Section 5 review records | A13-privacy-compliance-specialist with A12-security-architect review |
| Provider facts | Contract, processing terms, subprocessor list, region, log retention, and attestation records per named provider | A13-privacy-compliance-specialist |
| Hardware facts | Manufacturer, model, firmware, and listing certificate record per deployed locker model | A10-iot-hardware-architect with A13-privacy-compliance-specialist record |
| Legal determination | Counsel memo per framework with jurisdiction, responsible entity, required evidence, and effective date | Qualified counsel; A13 records the memo |
| Adoption decision (voluntary rows) | Recorded decision naming the standard, edition, level or scope, and approver | A12-security-architect for ASVS and SSDF rows; platform management for ISO/IEC 27001 and SOC 2 rows |

Writers hold HIPAA at Unknown through the same gates. A health care customer record or a protected health information flow map reopens the row at Unknown pending counsel.

## 6. Open values and owners

| Item | Status | Owner role |
|---|---|---|
| Counsel identity and counsel memo per framework | Unknown | A13-privacy-compliance-specialist |
| Deployment region, deployment market, and data subject locations | Unknown | A13-privacy-compliance-specialist |
| Provider contract, terms, subprocessor, region, and attestation records | Unknown per provider | A13-privacy-compliance-specialist |
| Federal agency customer and hosting decision facts | Unknown | A13-privacy-compliance-specialist with A5-enterprise-system-architect input |
| Criminal justice agency customer facts for VERT-03 | Unknown | A13-privacy-compliance-specialist |
| CJIS current version confirmation from the policy owner | Unknown pending confirmation | A2-standards-regulatory-researcher |
| UL 294 current edition confirmation from UL | Unknown pending confirmation | A2-standards-regulatory-researcher with A10-iot-hardware-architect input |
| Vietnam implementing decree confirmation from official text | Unknown pending counsel review | A13-privacy-compliance-specialist with Vietnam counsel |
| ASVS adoption level and SSDF adoption scope | Unknown pending decision | A12-security-architect |
| ISO/IEC 27001 and SOC 2 management adoption decisions | Unknown pending decision | Platform management with A13-privacy-compliance-specialist record |

## 7. Evidence and status note

Writers mark each determination Proposed at issue on 2026-12-15. Writers mark edition facts Verified in Section 3 where a publisher page retrieved on 2026-12-15 supports the mark. Writers mark the CJIS version fact and the UL 294 edition fact as Unconfirmed candidates pending owner confirmation. Test evidence for this document: none. Product implementation evidence in the tracked repository: none. Approval record: none. Approver: Unknown.

Writers trace framework names to the candidate list in project context Section 7 restated in words, to PRI-007 in the security requirements catalogue, to DATA-CLASS Sections 5 to 7, and to VERT-01 to VERT-14 in VERT-CAT. Writers trace edition facts to STD-REG rows and to publisher URLs in STD-REG. Writers trace provider facts to CLASS-05 and to the DATA-CLASS Section 5 gate.

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A13-privacy-compliance-specialist with A2-standards-regulatory-researcher standards input | Initial Phase 11 applicability matrix COMP-MATRIX covering 12 framework rows | Pending A2 and A0 review |
