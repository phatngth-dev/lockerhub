
= Stakeholder Governance Model

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: GOV-STKGOV - owner: A3-product-business-analyst - status: draft - evidence status: proposed_]]

Status: Proposed. The A3 analyst owns this model for Phase 01. The model assigns each decision class to one accountable approver, names the forum that prepares each decision, and sets the path for decision entries into the canonical decision log. Named persons stay Unknown in this document. Roles carry accountability until the sponsor records a named person beside each role.

Authority: the project charter assigns scope to the product owner, architecture to the system architect, regulatory requirements to the compliance officer, quality gates to the QA lead, and infrastructure to the DevOps engineer. This model builds on the charter table and adds business, vendor, legal, operations, and tenant forums around the same decision classes.

== 1. Principles

=== Principle 1: One accountable approver owns each decision class

The accountable approver decides and signs the entry. Forum members advise with evidence. The approver records a name and a date in the canonical log. A forum holds discussion and preparatory review. The approver class map reads:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Decision class*], [*Accountable approver*]), [Scope and priority], [Sponsor / product owner], [Business rules and acceptance], [Product owner], [Architecture, stack, and patterns], [System architect], [Access policy and data protection], [Compliance officer with the privacy reviewer], [Hardware compatibility], [System architect with the hardware reviewer], [Emergency access, incident response, and release approval], [QA lead for release readiness; operations lead for incident response], [Infrastructure and deployment], [DevOps engineer])]]

One person may hold several roles. The entry records the person behind each role at decision time. A missing approver blocks the decision. The forum chair escalates the vacancy to the sponsor.

=== Principle 2: Delivery roles serve the build program. Runtime roles serve the running platform.

The builder team (backend, frontend, mobile/PWA, API, data, IoT integration, QA, SRE, DevSecOps, release engineering) plans and builds LockSys. Platform authorization roles (tenant administrator, site manager, operator, courier, technician, security staff, recipient, auditor) act inside a running tenant. The stakeholder register keeps the two sets in separate columns. Access policy decisions use runtime role names. Staffing decisions use delivery role names. A delivery title confers zero runtime rights.

=== Principle 3: Evidence decides. Claims wait for records.

The approver weighs a cited document, a test result, a vendor document with an exact model and version, or a recorded operational finding. The approver records the rationale and the alternatives considered. Writers mark a claim Proposed, Assumption, Unknown, or Contradictory while evidence falls short. Forums treat a generated document as a claim awaiting approval. Approval needs a record with a name and a date in the canonical log.

== 2. Stakeholder groups and engagement methods

The register at stakeholder-register.md holds the full per-stakeholder record: organization, role, decision authority, goals, concerns, influence, impact, and engagement need. This section summarizes the engagement method per group type. The A3 analyst maintains the register rows. Group owners confirm their rows at each phase gate.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Group type*], [*Membership at a glance*], [*Engagement method*], [*Evidence the engagement produces*]), [Executive], [Sponsor, steering committee, product owner, product manager, portfolio or program manager], [FORUM-01 product steering session per cadence in Section 3; sponsor signs decisions in the canonical log], [Signed decision entries; recorded scope and priority calls], [Business and domain], [Business analyst, process analyst, requirements engineer, domain experts, service designer, enterprise architect, locker domain consultants (parcel operations, facility operations, physical access control, maintenance, asset custody, evidence custody)], [Working sessions in Phase 02 and Phase 03; domain experts review workflow and lifecycle drafts; consultants answer written questions with cited sources], [Reviewed drafts; recorded business rules; consultant notes with model and document references], [Consultants and vendors], [Locker manufacturer and controller contacts, firmware and SDK providers, integration partners], [Hardware and vendor review in FORUM-04; A3 records each vendor claim with an exact model, document title, and version; the reviewer checks the claim against the cited document], [Vendor document register; compatibility findings per model and firmware version], [Legal and compliance], [Legal counsel, privacy officer or DPO, information security, risk and compliance, internal audit, procurement and vendor management], [FORUM-03 security and privacy review; counsel answers jurisdiction questions in writing; the privacy reviewer checks data protection items before release approval], [Written counsel opinions; privacy findings; audit notes], [Delivery engineering], [Backend, frontend, mobile and PWA, API and integration, data, IoT and embedded integration, QA, performance, SRE and operations, DevSecOps, release engineering], [FORUM-02 architecture review and FORUM-06 release approval; delivery leads bring estimates, risks, and test evidence to each forum], [Architecture records; test reports; release approvals], [Tenant operations], [Tenant administrators, site managers, operators, couriers, technicians, security staff], [FORUM-05 operational readiness sessions; site visits and operator interviews in Phase 02; technicians review maintenance access scenarios], [Operational findings; usability notes; readiness checklists], [End users and partners], [Recipients, facility partners, external service providers, auditors at tenant organizations], [Recipient research in Phase 02 and Phase 05; partner workshops on custody and handover flows; accessibility review with assistive technology users], [Research records; accessibility findings; partner sign-off notes])]]

Finance, billing, sales, customer success, support, and training roles join FORUM-01 and FORUM-05 for commercial and readiness items. The register assigns each such role an engagement method at row level.

== 3. Governance forums

FORUM-01 to FORUM-06 prepare decisions and record outcomes. Cadences carry Proposed status. The sponsor confirms cadence values at the first FORUM-01 session and records the confirmation in the canonical log. Each forum writes its outputs into the canonical decision log at decision-log.md. The decision request pointer in this folder holds open requests until an approver records an outcome.

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Forum*], [*Purpose*], [*Chair*], [*Members*], [*Cadence (Proposed)*], [*Inputs*], [*Outputs recorded to the canonical log*], [*Escalation path*]), [FORUM-01 Product steering], [Sets scope, priority, channel scope, and phase gates], [Sponsor (product owner)], [Product manager, program manager, business analyst (A3), compliance officer, system architect], [Each month], [Decision requests, phase handoffs, risk register, register changes], [Signed scope and priority entries; DEC-P00-01 outcome], [Sponsor escalates a blocked item to the executive sponsor], [FORUM-02 Architecture review], [Reviews module boundaries, patterns, ADRs, and integration contracts], [System architect], [Enterprise architect, data lead, API lead, IoT integration lead, DevSecOps lead], [Each two weeks], [ADR drafts, dependency map, stack proposals], [Approved ADR references; architecture entries naming the system architect], [System architect escalates trade-offs to FORUM-01], [FORUM-03 Security and privacy review], [Reviews access policy, data protection, tenancy isolation, audit and compliance items], [Compliance officer], [Privacy reviewer (A13), information security, legal counsel, internal audit, system architect], [Each month], [Data inventory, access policy drafts, counsel opinions, audit findings], [Access policy approvals; privacy findings with owners], [Compliance officer escalates exposure items to FORUM-01 and the sponsor], [FORUM-04 Hardware and vendor review], [Reviews locker models, controllers, firmware, and vendor claims], [Hardware reviewer (A10)], [System architect, IoT integration lead, tenant operations representative, maintenance consultant], [Each month, plus a session per new vendor model], [Vendor documents with model and version, test bench results, field findings], [Compatibility entries per model and firmware version], [Hardware reviewer escalates gaps to FORUM-02 and FORUM-01], [FORUM-05 Operational readiness], [Checks tenant onboarding, support, training, and incident readiness], [Operations lead], [Site manager representative, support lead, training lead, SRE lead, QA lead], [Each month in release quarters], [Readiness checklists, support plans, incident scenarios], [Readiness approvals; incident response assignments], [Operations lead escalates readiness gaps to FORUM-06 and FORUM-01], [FORUM-06 Release and change approval], [Approves releases and change requests against quality gates], [QA lead], [Release engineer, DevOps engineer, product owner, security reviewer], [Each release, plus a change window each week], [Test evidence, gate results, change requests, rollback plans], [Release approvals; change approvals and rejections with rationale], [QA lead withholds release approval and escalates to FORUM-01])]]

== 4. Decision intake

=== Intake steps

+ The request owner writes a decision request in the decision request pointer: decision needed, options, recommendation, accountable approver, evidence links, and status Proposed.
+ The forum chair places the request on a forum agenda. Members add evidence and record dissent in the request.
+ The accountable approver records the outcome in the canonical log at decision-log.md in the log entry format: date and short title, Decision, Rationale with alternatives considered, Made by, Supersedes, Status.
+ Writers append entries and preserve past entries. A later entry supersedes an earlier entry and references the earlier entry. Writers delete zero entries and rewrite zero past entries.
+ Forum chairs link each outcome back to the request ID. The A3 analyst closes the pointer request with a reference to the canonical entry.

=== Status vocabulary

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Status*], [*Meaning*]), [Proposed], [A request awaits an accountable approver. The request records options and a recommendation.], [Approved], [The accountable approver records a decision with a name, a date, and a rationale.], [Rejected], [The accountable approver records a rejection with a rationale.], [Superseded], [A later entry replaces the entry and references the prior entry.])]]

=== Open requests at Phase 01 entry

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Request*], [*Topic*], [*Accountable approver*], [*Status*]), [DEC-P00-01], [Application channel scope for v1], [Sponsor / product owner], [Proposed], [DEC-P00-02], [Prompt pack installation path], [Project owner], [Proposed], [DEC-P00-03], [Deployment mode and runtime lifecycle], [Sponsor / product owner with system architect], [Proposed])]]

Section 5 assigns DEC-P00-01 an owner, inputs, and an interim default.

== 5. DEC-P00-01: Application channel scope for v1

Decision owner: sponsor / product owner. Named person: Unknown. The A3 analyst prepares Phase 01 inputs. FORUM-01 records the decision.

The planning sources conflict. The constitution and SPEC describe a responsive web product with native mobile as a v1 non-goal. The current request asks for an application beside the office web portal. Contradiction C-07 in the contradiction log preserves both positions. Writers keep C-07 open until the sponsor records an outcome.

=== Options before the owner

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Option*], [*Channel set*]), [(a)], [Responsive web and PWA], [(b)], [Responsive web plus native operator app], [(c)], [Responsive web plus native recipient app], [(d)], [Responsive web plus native operator and recipient apps], [(e)], [Kiosk or device UI counted as the application])]]

=== Inputs the decision needs

- Phase 01 (this phase): the stakeholder register and role inventory model tenant administrators, site managers, operators, couriers, technicians, security staff, recipients, and partners, with device, connectivity, and custody needs per role.
- Phase 02: product and business analysis records recipient and operator jobs, offline needs, store policy impact, and channel cost drivers.
- Phase 05: UX and mockup work compares channels with accessibility evidence, prototype findings, and build cost estimates per channel.

=== Interim default

Responsive web and PWA form the v1 planning default. Writers treat each native option as Proposed. Forums scope native work after the sponsor records an Approved entry for option (b), (c), or (d). Silence resolves zero items in this conflict. The default holds until FORUM-01 records a signed entry or supersedes the default with a dated entry.

== 6. Cadence and review triggers

FORUM-01 meets each month. FORUM-02 meets each two weeks. FORUM-03, FORUM-04, and FORUM-05 meet each month. FORUM-06 meets at each release and each week for change intake. The sponsor confirms the cadence table at the first FORUM-01 session.

Review triggers for this model and for open decision requests:

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Trigger*], [*Action owner*], [*Action*]), [New decision request enters intake], [A3 analyst], [Logs the request in the pointer file and routes the request to the forum chair], [Phase gate completes], [A0 documentation architect], [Checks forum membership and approver assignments against the phase handoff], [Vendor ships a new model or firmware version], [Hardware reviewer (A10)], [Opens a FORUM-04 compatibility review; records findings per model], [Incident or emergency access event occurs], [Operations lead], [Convenes FORUM-05 and records the incident response assignment], [Regulation or jurisdiction guidance changes], [Compliance officer], [Opens a FORUM-03 review and updates the data inventory], [Accessibility finding lands in Phase 05], [UX lead], [Brings channel evidence to FORUM-01 for DEC-P00-01], [Approver vacancy or role change occurs], [Sponsor], [Records a replacement approver in the canonical log], [Quarter closes], [A3 analyst], [Reviews this model, the register, and open requests; records amendments through FORUM-01])]]

The A3 analyst reviews this document at each phase gate and each quarter close. Amendments follow the intake path in Section 4: a request, a forum review, and an Approved entry from the accountable approver.

== Traceability and status note

This model traces decision authority to the project charter, decision intake to the decision request pointer and the canonical log at decision-log.md, and contradiction C-07 to the contradiction log. The full stakeholder register sits at stakeholder-register.md. Evidence status: Proposed. Named persons: Unknown. The sponsor confirms approver names and cadence values at the first FORUM-01 session.
