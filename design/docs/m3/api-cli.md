---
id: DS-M3-API
title: Material 3 API Docs and CLI Screen Details
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A0-documentation-architect
  - A3-product-business-analyst
source_baseline:
  repository_commit: "93cfea0"
  constitution: "docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - WCAG 2.2
  - ISO 9241-210:2019
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# Material 3 API Docs and CLI Screen Details

Owner: A8-frontend-accessibility-architect. Status: Proposed. The API documentation surface uses Material 3 web components and tokens so integrators see the same action hierarchy, focus treatment, and status language as office users. CLI commands keep terminal conventions and consume no GUI component. Every API or command statement stays Proposed until an endpoint or command exists in the tracked repository.

## 1. API documentation surface (SURF-API)

| Area | Material 3 treatment |
|---|---|
| Navigation | Expanded or collapsed navigation rail on Medium and larger windows with Endpoint groups, Auth, Events, Webhooks, and Health; navigation bar or modal rail on Compact |
| Page structure | Top app bar with version chip; left rail; main card on `surface-container-low`; code blocks on `surface-container-lowest` with monospaced text and copy button with text label |
| Endpoint block | Method and path chips paired with text, required scope chip, request and response cards, parameter table, error table using `error-container` for failure examples |
| Callouts | Info, warning, and error containers with icon plus text heading; never colour alone |
| Status chips | Proposed, Assumption, Unknown, and Contradictory labels reuse text labels and defined role pairs |
| States | Loading skeleton for schema fetch; empty state when no example exists; error container on fetch failure; offline warning when local preview fails |

## 2. CLI screens (SCR-CLI-001 to SCR-CLI-004)

The CLI uses plain text output, documented exit codes, and a machine-readable mode. Status words carry meaning with no colour dependence. Progress and errors go to standard error, and no credential value prints to standard output.

| Screen ID and name | Frame | Terminal treatment | States and rules |
|---|---|---|---|
| SCR-CLI-001 CLI sign-in and session status | C1 legacy terminal frame | Device grant help text; status line with session identity; `--json` mode prints the same facts as fields | ERR exit 3 with zero plaintext fallback; DEN message names the reason |
| SCR-CLI-002 Tenant provisioning commands | C1 legacy terminal frame | Step list with completed and failed steps; rerun hint; text summary of tenant identity | ERR; PART failed step listed for rerun; DEN |
| SCR-CLI-003 Facility and controller provisioning commands | C1 legacy terminal frame | Registration result per node; test command issue line; hardware confirmation line kept separate from command submission | ERR; PART; OFF device pending message |
| SCR-CLI-004 Read-back verification and export commands | C1 legacy terminal frame | Record identity, export path and format, hash or signature field where present; text status word per row | ERR; DEN; EXP; no credential value in output |

## Traceability

Screen IDs and requirements match [screen-inventory.md](../screen-inventory.md). Material 3 web surface rules match [design-system.md](../design-system.md). CLI rows trace to SCR-CLI-001 to SCR-CLI-004 and the terminal conventions in the end-to-end CLI design. Writers mark every row Proposed and claim no built interface.
