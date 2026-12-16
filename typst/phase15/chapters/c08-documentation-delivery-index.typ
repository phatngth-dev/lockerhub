
= LockSys Documentation Delivery Index

#block(above: 2pt, below: 10pt)[#text(size: 8.5pt, fill: luma(80))[_id: AUDIT-INDEX - owner: A0-documentation-architect - status: draft - evidence status: verified_]]

Owner: A0-documentation-architect. Status: draft. Evidence status: Verified for paths, hashes, and tool versions recorded here. This index lists every delivered artifact family with its rebuild command. Hashes were computed 2026-12-15 over the files named; regenerated files change hashes and writers recompute this table at each rebuild.

== 1. Repository and tools

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Item*], [*Value*]), [Branch], [`feat/mockup-business-logic` (ahead of `main` at Phase 05)], [Audit baseline commit], [`c9e5d003cea4b3e12cd278bb30b3757a0a7ac954`], [Remote], [`github.com/phatngth-dev/lockerhub` (private)], [OpenCode], [v2.5.1 (`opencode --version`)], [OpenPencil CLI], [0.18.0 (`openpencil --version`)], [Typst], [0.15.1 (`typst --version`)], [Python], [3.15.2 system; venv `/tmp/opencode/pdfvenv` (reportlab 4.5.1, pypdf 7.4.0)], [Firecrawl CLI], [1.30.0 (`firecrawl --status`, authenticated)], [Gate checker], [`python3 docs/tools/check_docs.py` ending OVERALL PASS])]]

== 2. Phase books and hashes

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Artifact*], [*Pages*], [*SHA-256 (first 16 hex)*], [*Rebuild*]), [typst/phase00/Phase00-Repository-Discovery.pdf], [56], [5ae3e48db3900905], [`python3 typst/phase00/convert_phase00.py && typst compile typst/phase00/main.typ typst/phase00/Phase00-Repository-Discovery.pdf`], [typst/phase01/Phase01-Stakeholders-Governance.pdf], [36], [c1715f42ff197c42], [converter + compile in folder], [typst/phase02/Phase02-Product-Business-Analysis.pdf], [81], [24969d6985d6933d], [converter + compile in folder], [typst/phase03/Phase03-Domain-Modeling.pdf], [124], [a576ad5723483880], [converter + compile in folder], [typst/phase04/Phase04-Requirements-Traceability.pdf], [120], [0d231815bae37289], [converter + compile in folder], [typst/phase05/LockSys-Design-Pack.pdf], [98 (at last build)], [e52bca2f355e61ae], [`python3 typst/phase05/convert_design.py && typst compile typst/phase05/main.typ typst/phase05/LockSys-Design-Pack.pdf`], [typst/phase06/Phase06-Architecture-ADRs.pdf], [75], [539652b174fa59af], [converter + compile in folder], [typst/phase07/Phase07-Application-Engineering.pdf], [70], [e06e7c07ff097804], [converter + compile in folder], [typst/phase08/Phase08-Data-Multitenancy.pdf], [78], [4ad1be800b988fa5], [converter + compile in folder], [typst/phase09/Phase09-API-CLI-Events.pdf], [56], [c1061b330eb9083e], [converter + compile in folder], [typst/phase10/Phase10-Hardware-IoT-Offline.pdf], [75], [9c81875215bd59ca], [converter + compile in folder], [typst/phase11/Phase11-Security-Privacy-Compliance.pdf], [104], [fd59c215bcdb13c9], [converter + compile in folder], [typst/phase12/Phase12-Quality-Testing-Performance.pdf], [109], [f7e89050f664f2a1], [converter + compile in folder], [typst/phase13/Phase13-Cloud-Operations-DevSecOps.pdf], [95], [b8538a7fafb04101], [converter + compile in folder], [typst/phase14/Phase14-Commercial-Support-Release.pdf], [108], [3b9e42f3e876063c], [converter + compile in folder])]]

The Phase 15 book (`typst/phase15/Phase15-Independent-Audit.pdf`) builds after this index at integration; writers append its hash in the Phase 15 handoff record rather than rewriting this table.

== 3. Final package PDFs

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Artifact*], [*Pages*], [*SHA-256 (first 16 hex)*], [*Rebuild*]), [docs/17-visual-delivery/pdf/LockSys-Documentation-Set.pdf], [1244], [56577756aa5ade52], [`/tmp/opencode/pdfvenv/bin/python typst/phase15/build_master_pdf.py`], [docs/17-visual-delivery/pdf/LockSys-UX-Mockups.pdf], [24], [cd4171cf43faf3ad], [same build (copy of design pack PDF)], [design/mockups/locksys-design-pack.pdf], [24], [cd4171cf43faf3ad], [`bash design/source/build.sh`], [docs/pdf/LockSys-Communication-Pack.pdf], [80], [3caeb86e6153e88b], [`/tmp/opencode/pdfvenv/bin/python docs/pdf/build_pdf.py`])]]

Page counts were verified by pypdf reads. Writers inspect rendered pages after every rebuild.

== 4. Source trees

#block(above: 6pt, below: 6pt)[#text(size: 8pt)[#table(columns: (1fr, 1fr, 1fr), align: (left,) * 1, stroke: 0.4pt + luma(190), inset: 4pt, table.header([*Tree*], [*Contents*], [*Rebuild entry*]), [`docs/00-framework/` to `docs/20-release-maintenance/`], [Phase 00-14 Markdown deliverables plus framework, roles, templates, prompts], [Converters under `typst/phaseXX/`], [`docs/_discovery/`], [Phase 00 evidence baseline (10 documents)], [Phase 00 book], [`docs/_audit/`], [Phase 15 audit reports (8 documents incl. this index)], [Phase 15 book], [`design/`], [Rebuilt design pack: docs, source builders, mockups (24 frames), presentations, prototype boards], [`bash design/source/build.sh`], [`_handoffs/`], [PHASE-00 to PHASE-15 handoffs], [none (records)], [`typst/phase00` to `typst/phase15`, `typst/phase05`], [Book converters, mains, chapters, PDFs], [per-folder converter + typst compile])]]

== 5. Known limitations

- Documentation acceptance covers documents only. Zero product code, hardware, test execution, or provider contract exists.
- The master PDF merges phase books as built; source fixes after a book build need a book rebuild before a re-merge.
- Generated per-folder `README.typ` files come from `docs/tools/build_typst_readmes.py`; its folder-data table lags new folders (generator FAIL list at Phase 15 integration), so writers hand-check Typst links after regeneration.
- Hashes in Section 2-3 go stale on any rebuild. Writers recompute with `sha256sum` and update this index in the same commit.
