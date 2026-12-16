# Verification gates

This document defines the eight verification gates for the documentation framework and the LockSys example project. Every later verification step cites a gate name from this table. The main session runs each gate, records the command or tool, the output, the date, and the scope, and blocks the completion claim until the owning gates pass.

| Gate | Check | Command or tool | Pass condition |
|---|---|---|---|
| G-LINK | Internal markdown links resolve across `docs/` | `python3 docs/tools/check_docs.py` | The command exits with no broken internal links reported |
| G-TRACE | Sample 10 traceability rows end to end in `docs/05-projects/locksys/01-requirements/traceability-matrix.md` | Manual row check in the main session; confirm each legacy code label, requirement ID, and test hook in its owning document or the source freeze manifest on disk | All 10 sampled rows pass all three elements: legacy code label resolves in the manifest or its owning document, requirement ID exists, test hook exists; one missing element fails the gate |
| G-ID-COVER | Every requirement ID in `docs/05-projects/locksys/10-maintenance/requirement-inventory.md` appears in the SRS, a module file, or the contradiction log | Per-ID search in the main session across the SRS under `docs/05-projects/locksys/01-requirements/`, module files under `docs/05-projects/locksys/modules/`, and `docs/05-projects/locksys/10-maintenance/contradiction-log.md` | Zero inventory IDs lack a match in one of the three locations; the record lists every miss by ID |
| G-PHRASE | Canonical phrase count and index integrity in `docs/03-prompts/` | Count unique NPR IDs in `docs/03-prompts/by-role.md`; count ID rows in `docs/03-prompts/by-document.md` and `docs/03-prompts/by-mcp-skill.md`; scan both indexes for copied phrase block text | Canonical count sits between 60 and 75 inclusive; both index counts equal the canonical count; indexes contain IDs and links only and carry no block text |
| G-STANDARDS | Standards register completeness and citation discipline | Inspect `docs/00-framework/standards-register.md` against every standard cited across `docs/` | The register lists 13 standards, each with a publisher URL and a retrieval date; every cited standard has a register row; no document states a clause number without an official cited claim |
| G-PROSE | Stop-slop prose pass on each document | `stop-slop` skill run by the main session on the document text | The main session records the pass with date and file scope; prose uses active voice, carries no filler, and avoids em dash crutches |
| G-MOCKUP | Mockup PNG set and vector PDF present and non-blank | File and image check in the main session over `design/mockups/screens/` | All 36 PNGs exist in `design/mockups/screens/` and show non-blank content; `design/mockups/locksys-design-pack.pdf` exists |
| G-PDF | PDF pack builds, extracts headings, and embeds all mockup images | `python3 docs/pdf/build_pdf.py --check` | The command prints PASS for pages, headings, and images, and prints `images=12` |

The main session reruns a failed gate after the owning batch fixes the finding. A fix that touches prose reruns the prose pass. A fix that touches links, IDs, phrases, standards, images, or the PDF reruns every gate that reads the changed files.

## Mapping notes: Security and Operations gates (AG-07)

Writers map the two specv2 Section 8 gates that carry no standalone G gate in the table above to the owning design sections. Writers renumber no gate and rename no gate in this section.

| specv2 Section 8 gate | Owning sections now | Evidence posture writers apply |
|---|---|---|
| Security | [10-security-design.md](../05-projects/locksys/11-end-to-end-system-design/10-security-design.md) Section 2 (Authentication per surface), Section 3 (Authorization matrix), Section 4 (Offline credential risk assessment), Section 5 (Device and MQTT security), Section 6 (Data protection per surface), and Section 7 (Threat table per surface), verified through [11-verification-design.md](../05-projects/locksys/11-end-to-end-system-design/11-verification-design.md) Section 2.5 (Role-view authorization matrix tests) and Section 7.4 (Idempotency, concurrency, and tenant isolation tests) | Writers mark every control Proposed and Untested until a test or audit record exists. A gate runner follows the owning sections and records the same pass evidence the runner records for the table gates. |
| Operations | [11-verification-design.md](../05-projects/locksys/11-end-to-end-system-design/11-verification-design.md) Section 9 (Evidence and reporting) for the record fields, and Section 9.2 (Gate dashboard fields) for the dashboard pass view, with incident and recovery procedure detail in [runbook.md](../05-projects/locksys/08-operations/runbook.md) | Writers compute every dashboard figure only from executed runs with five-part records. Writers show Unknown items as Unknown and never convert an Unknown into a pass. |
