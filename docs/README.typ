#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: ("DejaVu Serif", "DejaVu Sans"), size: 10pt, lang: "en")
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#show heading.where(level: 1): it => block(above: 14pt, below: 8pt)[#text(size: 16pt, weight: "bold")[#it.body]]
#show heading.where(level: 2): it => block(above: 14pt, below: 6pt)[#text(size: 13pt, weight: "bold")[#it.body]]
#show heading.where(level: 3): it => block(above: 10pt, below: 4pt)[#text(size: 11pt, weight: "bold")[#it.body]]
#show heading.where(level: 4): it => block(above: 8pt, below: 4pt)[#text(size: 10pt, weight: "bold")[#it.body]]

= Documentation Framework Entry Point

Status: Proposed. Owner: Technical Writer role coordinates the set; the sponsor approves.

Readers start with the framework files, then follow the role group order, then open the linked folders. Teams label every factual claim with one evidence status. See the vocabulary summary at the end of this file and the full rules in #link("00-framework/evidence-and-traceability.md")[evidence-and-traceability.md].

== Framework files

- #link("00-framework/standards-register.md")[Standards register]: publisher URL, retrieval date, source type, claims used, and governing templates per standard.
- #link("00-framework/lifecycle-and-roles.md")[Lifecycle and roles]: 12207 process groups mapped to roles and gates.
- #link("00-framework/evidence-and-traceability.md")[Evidence and traceability]: status vocabulary, trace chain, snapshot rule, freeze rule, contradiction handling.
- #link("00-framework/document-control.md")[Document control]: naming, versioning, review, approval, and change log rules.

== Framework folders

- #link("01-roles/")[01-roles/]: role guides and the RACI summary. Entry file: #link("01-roles/README.md")[README.md].
- #link("02-templates/")[02-templates/]: fill-in templates for SRS, SAD and related deliverables.
- #link("03-prompts/")[03-prompts/]: prompt phrase library, indexed by role, document, and MCP or skill. Entry files: #link("03-prompts/README.md")[README.md], #link("03-prompts/by-role.md")[by-role.md], #link("03-prompts/by-document.md")[by-document.md], #link("03-prompts/by-mcp-skill.md")[by-mcp-skill.md].
- #link("04-agents-mcp-skills/")[04-agents-mcp-skills/]: agent orchestration, MCP map, skill map, and verification gates. Entry files: #link("04-agents-mcp-skills/orchestration.md")[orchestration.md], #link("04-agents-mcp-skills/mcp-map.md")[mcp-map.md], #link("04-agents-mcp-skills/skill-map.md")[skill-map.md], #link("04-agents-mcp-skills/verification-gates.md")[verification-gates.md].
- #link("05-projects/locksys/")[05-projects/locksys/]: the LockSys example project built with this framework. Entry file: #link("05-projects/locksys/README.md")[README.md].
- #link("mockup/")[mockup/]: OpenPencil screen exports land here after the mockup phase (see the entry file for current status). Entry file: #link("mockup/README.md")[README.md].
- #link("pdf/")[pdf/]: the team PDF pack and the build script. Entry file: #link("pdf/README.md")[README.md].

== Reading order per role group

=== Sponsor and Product Owner

+ #link("00-framework/lifecycle-and-roles.md")[Lifecycle and roles]: gates and approval duties.
+ #link("00-framework/document-control.md")[Document control]: approval records and change log rules.
+ #link("00-framework/standards-register.md")[Standards register]: governing standard per document type.
+ #link("01-roles/sponsor-product-owner.md")[sponsor-product-owner.md] and #link("01-roles/product-manager.md")[product-manager.md]: charter, PRD, roadmap, and release scope duties.
+ #link("05-projects/locksys/")[05-projects/locksys/]: LockSys governance, requirements, and release documents.

=== Business Analyst

+ #link("00-framework/evidence-and-traceability.md")[Evidence and traceability]: status vocabulary and the trace chain `legacy lineage label -> module file -> requirement ID -> story ID -> test hook`.
+ #link("00-framework/standards-register.md")[Standards register]: 29148 governs requirements; 25010 supplies quality characteristics.
+ #link("01-roles/business-analyst.md")[business-analyst.md] and #link("01-roles/product-manager.md")[product-manager.md]: SRS, use cases, and priorities.
+ #link("02-templates/srs.md")[srs.md], #link("02-templates/prd.md")[prd.md], and #link("02-templates/traceability-matrix.md")[traceability-matrix.md]: templates teams fill first.
+ #link("03-prompts/by-role.md")[by-role.md]: draft, review, and revise phrases for the role.

=== System Architect

+ #link("00-framework/standards-register.md")[Standards register]: 42010 governs architecture description; 1016-2009 governs formal SDD structure where teams need one.
+ #link("00-framework/lifecycle-and-roles.md")[Lifecycle and roles]: architecture baseline gate and the verification and validation split.
+ #link("01-roles/system-architect.md")[system-architect.md]: SAD, ADR, and data model duties.
+ #link("02-templates/sad.md")[sad.md], #link("02-templates/adr.md")[adr.md], and #link("02-templates/data-model.md")[data-model.md]: structure templates.
+ #link("05-projects/locksys/")[05-projects/locksys/]: LockSys architecture and module documents.

=== Engineer (frontend, backend, mobile, embedded / IoT, data)

+ #link("00-framework/evidence-and-traceability.md")[Evidence and traceability]: snapshot rule, freeze rule, and claim statuses for code facts.
+ #link("01-roles/frontend-engineer.md")[frontend-engineer.md], #link("01-roles/backend-engineer.md")[backend-engineer.md], #link("01-roles/mobile-engineer.md")[mobile-engineer.md], #link("01-roles/embedded-iot-engineer.md")[embedded-iot-engineer.md], and #link("01-roles/data-engineer.md")[data-engineer.md]: pick the guide for the stack in hand.
+ #link("02-templates/api-contract.md")[api-contract.md] and #link("02-templates/data-model.md")[data-model.md]: contract and model shapes.
+ #link("03-prompts/by-role.md")[by-role.md] and #link("04-agents-mcp-skills/mcp-map.md")[mcp-map.md]: phrases and MCP triggers for drafting implementation guides.
+ #link("05-projects/locksys/")[05-projects/locksys/]: module implementation guides and legacy evidence lineage labels.

=== QA Engineer

+ #link("00-framework/standards-register.md")[Standards register]: the 29119 series governs test documents; 25010 supplies quality characteristics.
+ #link("00-framework/lifecycle-and-roles.md")[Lifecycle and roles]: verification entry and exit gates.
+ #link("01-roles/qa-engineer.md")[qa-engineer.md]: test strategy, test plans, and defect duties.
+ #link("02-templates/test-strategy.md")[test-strategy.md], #link("02-templates/test-plan.md")[test-plan.md], and #link("02-templates/problem-report.md")[problem-report.md]: verification templates.
+ #link("00-framework/evidence-and-traceability.md")[Evidence and traceability]: the test hook segment closes each trace chain.

=== Operations (DevOps / SRE, Support / Operations, Delivery Manager)

+ #link("00-framework/lifecycle-and-roles.md")[Lifecycle and roles]: transition, operation, and maintenance duties.
+ #link("01-roles/devops-sre.md")[devops-sre.md], #link("01-roles/support-operations.md")[support-operations.md], and #link("01-roles/delivery-manager.md")[delivery-manager.md]: runbook, support, and plan duties.
+ #link("02-templates/devops-runbook.md")[devops-runbook.md], #link("02-templates/release-notes.md")[release-notes.md], and #link("02-templates/handover.md")[handover.md]: operating templates.
+ #link("00-framework/document-control.md")[Document control]: release and handover approval records.
+ #link("05-projects/locksys/")[05-projects/locksys/]: LockSys release, operations, and maintenance documents.

=== UX Researcher and UI Designer

+ #link("00-framework/standards-register.md")[Standards register]: 9241-210 governs human-centred design; WCAG 2.2 governs interface accessibility.
+ #link("01-roles/ux-researcher.md")[ux-researcher.md] and #link("01-roles/ui-designer.md")[ui-designer.md]: research findings, visual system, screens, and tokens.
+ #link("02-templates/ux-research-plan.md")[ux-research-plan.md]: research plan template.
+ #link("05-projects/locksys/04-design/screens-reference.md")[screens-reference.md] and #link("05-projects/locksys/04-design/design-tokens.md")[design-tokens.md]: LockSys frame inventory M1 to M12 and token tables for the mockup phase.

=== Security Engineer

+ #link("00-framework/standards-register.md")[Standards register]: ISO/IEC 27001 governs the security plan structure and control ownership.
+ #link("01-roles/security-engineer.md")[security-engineer.md]: threat model and control duties.
+ #link("02-templates/security-plan.md")[security-plan.md]: security plan template.
+ #link("05-projects/locksys/")[05-projects/locksys/]: credential, identity, and evidence module documents carry the security-relevant requirements.

=== Compliance and Privacy

+ #link("00-framework/standards-register.md")[Standards register]: WCAG 2.2 for accessibility duties; 27001 for information security governance.
+ #link("01-roles/compliance-privacy.md")[compliance-privacy.md]: personal data, retention, and accessibility duties.
+ #link("00-framework/evidence-and-traceability.md")[Evidence and traceability]: evidence handling rules for personal data claims.
+ #link("05-projects/locksys/10-maintenance/known-gaps.md")[known-gaps.md]: open compliance gaps and the artifacts that close them.

=== Technical Writer

+ #link("00-framework/document-control.md")[Document control]: naming, versioning, review, approval, and change log rules for the whole set.
+ #link("00-framework/standards-register.md")[Standards register]: 15289 governs document management; 26514 governs user and admin guides.
+ #link("01-roles/technical-writer.md")[technical-writer.md]: documentation quality duties.
+ #link("02-templates/user-guide.md")[user-guide.md] and #link("02-templates/admin-guide.md")[admin-guide.md]: guide templates.
+ #link("03-prompts/README.md")[README.md] and #link("04-agents-mcp-skills/verification-gates.md")[verification-gates.md]: phrase anatomy and the checks a document passes before teams count the document as done.

== Evidence vocabulary summary

Teams assign one status per factual claim. Full definitions live in #link("00-framework/evidence-and-traceability.md")[evidence-and-traceability.md].

#text(size: 8.5pt)[
#table(columns: 2, table.header([*Status*], [*Short meaning*]), [Implemented], [Teams locate the claim in code or infrastructure artifacts; legacy lineage records support this status], [Verified], [Identifiable evidence supports the claim, such as a source symbol, configuration, or reproducible observation], [Tested], [A verification result exists and teams cite command, test, report, and result], [Approved], [An authorized stakeholder accepts the claim with a record], [Proposed], [Teams design or recommend the claim; frozen planning specs support this status], [Assumption], [Teams use the claim provisionally pending confirmation], [Unknown], [Evidence does not establish the claim], [Contradictory], [Sources disagree and teams keep both positions until evidence resolves the conflict])
]

== Trace chain in one line

Teams trace each requirement as `legacy lineage label -> module file -> requirement ID -> story ID -> test hook`. Teams record the newest legacy snapshot for current behaviour claims and quote the frozen baseline from `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`.

// === GENERATED:NUMBERING:START ===
== Canonical folder numbering (correct numbering register)

Canonical display numbering. Folder paths on disk are unchanged, so every existing Markdown link and tool path keeps resolving; the numbers in this register are the correct numbering to cite. Duplicate and missing numbers are resolved here (tier-00 foundations 00.1/00.2; unnumbered asset folders take canonical 06-09; LockSys modules take 05.12).

#text(size: 8.5pt)[
#table(columns: 3, table.header([*Canonical*], [*Folder*], [*Role*]), [00.0], [\_discovery/], [Phase 00 evidence baseline (read first; frozen evidence)], [00.1], [00-framework/], [Framework rules (tier-00 foundation 1; original number 00 kept)], [00.2], [00-governance/], [Program registers (tier-00 foundation 2; resolves the duplicate 00)], [01], [01-roles/], [Role guides (18 roles)], [02], [02-templates/], [Fill-in templates (20)], [03], [03-prompts/], [Prompt phrases NPR (68 canonical)], [04], [04-agents-mcp-skills/], [Orchestration, MCP map, skill map, verification gates], [05], [05-projects/], [Project instances; LockSys example project under 05-projects/locksys/], [06], [mockup/], [Visual assets: OpenPencil frames M1-M12 and S/W/A/C surfaces (canonical 06; path unnumbered)], [07], [pdf/], [PDF communication pack build (canonical 07; path unnumbered)], [08], [superpowers/], [Planning records: specs/ and plans/ (canonical 08; path unnumbered)], [09], [tools/], [Documentation tooling: gate checker and Typst builder (canonical 09; path unnumbered)])
]

// === GENERATED:NUMBERING:END ===
