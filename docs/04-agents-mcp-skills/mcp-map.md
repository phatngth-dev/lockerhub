# MCP map: Context7, Firecrawl, and OpenPencil

This map states the purpose, trigger, inputs, outputs, and failure rule for each MCP tool the build uses. The main session calls every MCP tool. Subagents request a lookup from the main session and receive the retrieved result with its source.

| MCP | Purpose | Trigger | Inputs | Outputs | Failure rule |
|---|---|---|---|---|---|
| Context7 | Supplies current library, framework, and CLI documentation | A draft states a library, framework, or CLI fact. Examples: .NET API guidance, MQTT client docs, PDF toolchain docs | Library name and lookup question for `resolve-library-id`, then resolved library ID and one concept per query for `query-docs` | Dated documentation excerpts recorded with library ID and query, ready to cite in the owning document | A quota or sign-in error stops the lookup: report the blocker to the owner and never guess the API from memory. No match: retry once with the official name or a narrower query, then stop and report. |
| Firecrawl CLI and developer search | Retrieves standards publisher pages, market facts, and upstream issue evidence | A draft cites a standard scope or contents page, a market figure, or an upstream library issue. Examples: ISO standard scope checks, GitHub issue checks for library bugs | Search query for `firecrawl search`, then the official URL for `firecrawl scrape` | Retrieved page content recorded with publisher URL, retrieval date, and source type in the standards register or working notes | An auth or credit error is terminal: run `firecrawl --status` once, report the blocker, and stop. Never cite a clause number or market fact from memory. No official page: mark the source secondary or the claim Unknown and state the limit. |
| OpenPencil | Builds LockSys mockup frames and exports PNG and vector PDF proof | Phase 4 frame build for frames M1 to M12, design token application, and PNG or PDF export | Frame inventory, token source from frozen archive `DESIGN.md` where it exists, and target page and frame names | 36 PNG exports in `design/mockups/screens/`, `design/mockups/locksys-design-pack.pdf`, optional source exports in `design/mockups/source/`, and the document identity recorded in `docs/mockup/README.md` | Call `list_documents` first and `get_authoring_reference` before the first render. No document or a failed reference call stops the build: report the blocker and claim no frames done. File export unavailable: treat the committed PNG and PDF exports as canonical and state so in the README. |

## Context7 sequence

1. Run `resolve-library-id` with the official library name and the lookup question.
2. Pick the best match by name, description relevance, and source reputation.
3. Run `query-docs` with the resolved ID and one concept per query.
4. Record the claim, the library ID, the query, and the retrieval date in the owning working notes or register row.

## Firecrawl sequence

1. Run `firecrawl search "<query>"` and prefer official publisher domains and upstream issue trackers in the results.
2. Run `firecrawl scrape "<official URL>"` on the publisher page, contents page, preview, market source, or issue page.
3. Record the URL, retrieval date, source type, and the exact claim the page supports. Flag a secondary summary as secondary.
4. Use Firecrawl developer search for upstream library issues and record the issue URL and status.

## OpenPencil sequence

1. Call `list_documents` and find or confirm the target document.
2. Record the document name and document ID in `docs/mockup/README.md`.
3. Call `get_authoring_reference` before the first `render` call and follow the returned authoring rules.
4. Render each screen as a top-level frame, M1 to M12, with tokens from the recorded token source.
5. Export PNG proof per screen with `export_image` to `design/mockups/screens/` (36 frame PNGs).
6. Export the vector pack with `export_pdf` in frames mode to `design/mockups/locksys-design-pack.pdf`.
7. Save JSX or code exports under `docs/mockup/source/` where the tool supports file export. Where file export fails or stays unavailable, state in `docs/mockup/README.md` that the committed PNG and PDF exports are canonical.
8. Update `docs/mockup/README.md` with page names, frame names, token decisions, and export dates.
