# LockSys End-to-End System Design: Index

Status: Proposed set. Writers specify every frame in this set and render no frame in this phase. The mockup phase draws the frames that Section 2 lists. Writers keep the M1 to M12 frames in [docs/mockup/README.md](../../../../design/README.md) as the earlier iteration.

Owner role: Technical Writer (index keeper). Date: 2026-12-15.

## 1. Purpose

The owner directed this set on 2026-12-15. Writers design the full end-to-end system across six surfaces and one device layer: the web office, the customer app, the courier app, the kiosk, the CLI, the platform API, and the device layer behind the API. Writers treat the six surfaces plus the device layer as one system and trace every lifecycle across surfaces in [01-discovery-ba-domain.md](01-discovery-ba-domain.md).

Writers assign one design system to each surface in [02-design-systems.md](02-design-systems.md): Fluent 2 for the web office and Material Design 3 for the mobile apps and the kiosk. Writers supersede the styling of the generic M1 to M12 frames for new work with this assignment and with the new surface frames. Writers keep the M frames as the earlier iteration and as the layout and content record. Writers restyle the M frames per Section 6 of [02-design-systems.md](02-design-systems.md), keep every M frame ID, and draw no M frame into a new surface frame.

Writers hold every document in this folder at Proposed status. Writers claim no built interface, no accessibility compliance, and no sponsor approval from this set. Approval record: none. Approver: Unknown.

## 2. Document index

Writers use the frame prefixes that the surface documents assign. W names web office frames (W1 and W2 in document 03). A names mobile app frames (A1 to A3 in document 04 and A4 in document 05). C names the CLI frame (C1 in document 07). Document 06 considers a K prefix for kiosk frames and rejects a new K frame: designers annotate variants on M4 and M6 instead. Writers reserve the S prefix and confirm no expansion in this set. Open decision OD-01 in [02-design-systems.md](02-design-systems.md) assigns the S, W, A, and C prefix confirmation to the UI Designer.

| Doc file | Authoring roles | Governing standards | Surfaces covered | Mockup frames |
|---|---|---|---|---|
| [01-discovery-ba-domain.md](01-discovery-ba-domain.md) | Business Analyst and Locker Domain Expert | ISO/IEC/IEEE 29148:2018; ISO/IEC/IEEE 15288; ISO/IEC/IEEE 12207 | All surfaces (stakeholder register, surface inventory, capabilities, journeys, domain rules) | None. Writers assign no new frame and feed documents 03 to 08. |
| [02-design-systems.md](02-design-systems.md) | UX Consultant, Microsoft Fluent 2, and UX Consultant, Material Design 3 (UI Designer owns token files and open decisions) | ISO 9241-210:2019; WCAG 2.2; ISO/IEC 26514:2022 for derived guides | All surfaces (one system assignment per surface) | None new. Writers reskin M1 to M12 and assign systems to new surface frames at creation. |
| [03-web-office-design.md](03-web-office-design.md) | Web Architect and UX Consultant, Microsoft Fluent 2 | ISO 9241-210:2019; WCAG 2.2; ISO/IEC 26514:2022 | Web office | W1 Dashboard and W2 Locker map and rental operations (new, at 1440 by 900px). Writers map M1, M2, M10, M11, and M12 content into Fluent components. |
| [04-mobile-customer-app-design.md](04-mobile-customer-app-design.md) | Mobile Architect and UX Consultant, Material Design 3 | ISO 9241-210:2019; WCAG 2.2; ISO/IEC 26514:2022 | Mobile customer app | A1 Home, A2 Rental flow, and A3 Credential wallet (new, at 390 by 844px). Writers inherit M3, M5, M6, M7, and M9 patterns. |
| [05-mobile-courier-app-design.md](05-mobile-courier-app-design.md) | Mobile Architect (staff line of business) and UX Consultant, Material Design 3, with the Domain Expert (parcels) | ISO 9241-210:2019; WCAG 2.2 | Mobile courier app | A4 Deposit flow, states A4-1 to A4-5 (new, at 430 by 900px, from M8). |
| [06-kiosk-design.md](06-kiosk-design.md) | Kiosk UX Designer and Embedded/IoT Engineer | WCAG 2.2; ADA Standards section 811 (section 225.2.1 locker provision); ISO 9241-210:2019 | Kiosk | No new K frame. Writers annotate session, accessibility, offline, and fault variants on M4, M6, M7, and M9 and redraw the M8 pattern at kiosk geometry. |
| [07-cli-design.md](07-cli-design.md) | CLI Designer, with the Backend Engineer | ISO/IEC/IEEE 15289 | CLI (terminal conventions; 12-factor CLI guidance serves as practice reference only) | C1 terminal frame (new, at 1200 by 760px). |
| [08-api-device-design.md](08-api-device-design.md) | API Designer and Device/IoT Architect | ISO/IEC/IEEE 42010 interface viewpoint; OpenAPI 3.1; RFC 9457; RFC 8252 | Platform API and device layer | None. Writers assign no design system to controller firmware and claim no human interface frame. |
| 09-e2e-architecture.md | System Architect | ISO/IEC/IEEE 42010:2022 | All surfaces (end-to-end architecture) | None listed in the Phase 3 brief. Document 09 lands in parallel with this index. |
| 10-security-design.md | Security Consultant | ISO/IEC 27001:2022 | All surfaces (security design across the set) | None listed in the Phase 3 brief. Document 10 lands in parallel with this index. |
| 11-verification-design.md | QA Consultant | ISO/IEC/IEEE 29119 series | All surfaces (verification design across the set) | None listed in the Phase 3 brief. Document 11 lands in parallel with this index. |
| [12-ideals-anchor-map.md](12-ideals-anchor-map.md) | Business Analyst and Technical Writer | ISO/IEC/IEEE 29148:2018; ISO/IEC/IEEE 15289 | All surfaces anchor (frozen source provenance traced to surface documents, frames, and module files) | None new. Writers assign no new frame in this map and trace M, W, A, and C frames through Sections 4 and 5. |

Writers cite every standard from the register rows in [docs/00-framework/standards-register.md](../../../00-framework/standards-register.md). Writers record the disclosed 15288 edition mismatch from register row 15288 and claim no clause content from memory. The register states the 15288 scope; document 01 names both editions through that row.

## 3. Phase process record

Writers run the effort in three phases and dispatch one subagent per document with a named role persona. The controller integrates every phase: the controller checks cross-links, register citations, status marks, and frame prefix use, and the controller returns each document for correction before the next phase starts.

| Phase | Documents | Integration rule writers apply |
|---|---|---|
| Phase 1: discovery and design systems | 01 discovery; 02 design systems | Writers freeze actors ACT-01 to ACT-12, the surface inventory, journeys, and domain rules first. Writers then assign one design system per surface and map current LockSys tokens into each system. Surface writers consume both documents and reopen no Phase 1 decision without a recorded change. |
| Phase 2: six surfaces | 03 web office; 04 customer app; 05 courier app; 06 kiosk; 07 CLI; 08 API and device | One subagent owns one surface document and one frame plan. Writers trace every screen rule to document 01, every token and component rule to document 02, and every requirement to the SRS or module file that owns the rule. |
| Phase 3: architecture, security, verification, index | 09 end-to-end architecture; 10 security design; 11 verification design; this README (Technical Writer, index keeper) | Writers close cross-surface decisions that surface documents leave open. The System Architect owns deployment and canonical-tree decisions. The Security Consultant owns offline credential and revocation decisions. The QA Consultant owns verification hooks and test-plan alignment. This index records the set and confirms no status upgrade. |

Writers mark every Phase 3 proposal that needs an owner decision as Proposed or Unknown in the owning document. This index changes no status in documents 01 to 08.

## 4. MCP usage log

Writers record the tools and sources that documents 01 to 08 cite, with retrieval dates. Writers claim no external fact beyond the retrieved content.

| Tool | Library or source | Date | Used in |
|---|---|---|---|
| Context7 | `/websites/m3_material_io` | 2026-12-15 | Documents 02, 04, 05, and 06 (Material Design 3 tokens, roles, type scale, and components). |
| Context7 | `/microsoft/fluentui` | 2026-12-15 | Documents 02 and 03 (Fluent 2 tokens, type ramp, and components). |
| Context7 | `/websites/deepwiki_dotnet_command-line-api` | 2026-12-15 | Document 07 (System.CommandLine RootCommand, model binding, and completions). |
| Context7 | `/microsoft/openapi.net` | 2026-12-15 | Document 08 (OpenAPI 3.1 document generation). |
| Context7 | `/dotnet/mqttnet` | 2026-12-15 | Document 08 (MQTT client certificates, QoS, and retain flags). |
| Firecrawl | m3.material.io | 2026-12-15 | Documents 02, 04, and 05 (design tokens, colour roles, typography, components, and touch targets). |
| Firecrawl | fluent2.microsoft.design | 2026-12-15 | Documents 02 and 03 (design tokens, colour tokens, typography, get-started page, and list usage). |
| Firecrawl | access-board.gov ADA | 2026-12-15 | Documents 01 and 06 (ADA Standards section 225.2.1 locker provision and section 811 storage requirements). |
| Firecrawl | access-board.gov SSTM, vispero.com, pmc.ncbi.nlm.nih.gov (search snippets) | 2026-12-15 | Document 06 (kiosk accessibility retrieval; writers cite snippet content only). |
| OpenPencil CLI and MCP toolset | openpencil CLI v0.18.0 (`import`, `eval`, `render`, `export`, `get_page_tree`) | 2026-12-15 for M1 to M12; following phase for W, A, and C frames | [docs/mockup/README.md](../../../../design/README.md) records the M1 to M12 export method. The mockup phase renders W1, W2, A1 to A4, and C1 from the frame plans in documents 03 to 05 and 07, and annotates M4, M6, M7, and M9 variants per document 06. |

## 5. Reading order

Writers recommend one ordered path per audience. Every path starts from the owning document and traces to document 01 for actors and domain rules.

| Audience | Read in this order |
|---|---|
| Sponsor | This README, then [01-discovery-ba-domain.md](01-discovery-ba-domain.md), then 09 end-to-end architecture. |
| Business Analyst | [01-discovery-ba-domain.md](01-discovery-ba-domain.md), then the surface document for the surface under review (03 to 08). |
| Engineers | The surface document for the assigned surface, then [08-api-device-design.md](08-api-device-design.md), then 09 end-to-end architecture. |
| Designers | [02-design-systems.md](02-design-systems.md), then documents 03 to 06 in surface order. |
| QA | 11 verification design, then [../06-verification/test-plans.md](../06-verification/test-plans.md). |

## 6. Current gaps

Writers keep cross-cutting gaps in [../10-maintenance/known-gaps.md](../10-maintenance/known-gaps.md) and preserve both positions for every contradiction in [../10-maintenance/contradiction-log.md](../10-maintenance/contradiction-log.md). This set changes no contradiction status in the log. Writers record the status that this set applies to design work:

| Entry | Status after this set | Effect on this set |
|---|---|---|
| C-06 Deployment mode ([../10-maintenance/contradiction-log.md](../10-maintenance/contradiction-log.md); gap G-05 in [../10-maintenance/known-gaps.md](../10-maintenance/known-gaps.md)) | Open. Writers record the selection Unknown. | No surface document assumes a deployment mode. The System Architect owns the ADR decision with the Sponsor. |
| C-07 Mobile scope ([../10-maintenance/contradiction-log.md](../10-maintenance/contradiction-log.md); gap G-06 in [../10-maintenance/known-gaps.md](../10-maintenance/known-gaps.md)) | Resolved-by-direction for this design effort. The owner direction of 2026-12-15 mandates documents 04 and 05. Writers preserve the v1 exclusion tension in full. | Designers design both mobile apps at Proposed status. Writers change no v1 requirement status from the direction alone. |
| C-09 Canonical legacy code tree ([../10-maintenance/contradiction-log.md](../10-maintenance/contradiction-log.md); gap G-04 in [../10-maintenance/known-gaps.md](../10-maintenance/known-gaps.md)) | Open. Writers record the canonical tree Unknown. | Writers map no legacy code controller to a surface behaviour. Document 08 cites legacy code tables as evidence pointers only. The System Architect owns the declaration. |

Writers also carry forward the gaps that known-gaps.md already records. Gap G-01 records no test execution evidence, so writers mark every verification hook in this set Proposed and Untested until test records exist. Gap G-03 records no UI reviewer approval for rendered frames, so the mockup phase must draw the W, A, and C frames and record reviewer sign-off in [docs/mockup/README.md](../../../../design/README.md) before any frame gains approval. Writers remove a gap row only when the closing artifact exists and a reviewer records the removal.

## Traceability and status note

Writers trace every document in this folder to the SRS actor register and FR groups in [../01-requirements/srs.md](../01-requirements/srs.md), to the module catalogue and FR traces in [../modules/](../modules/), and to the context, container, and runtime views in Sections 4 to 6 and Section 8 of [../03-architecture/sad.md](../03-architecture/sad.md). Writers trace design inputs to [../04-design/design-tokens.md](../../../../design/mockups/design-tokens.json) and [../04-design/screens-reference.md](../../../../design/docs/screen-inventory.md), API baseline claims to [../05-development/api-contracts.md](../05-development/api-contracts.md), and standards scope to [../../../00-framework/standards-register.md](../../../00-framework/standards-register.md). Writers trace frame rendering and review to [../../../mockup/README.md](../../../../design/README.md).

Writers mark this index and every document it lists Proposed. Writers mark C-06 Unknown, C-07 resolved-by-direction for this design effort with the source tension preserved, and C-09 Unknown. Writers claim no sponsor approval and no verified behaviour from this set. Approval record: none. Approver: Unknown. Date: 2026-12-15.
