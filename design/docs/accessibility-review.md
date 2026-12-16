---
id: DS-A11Y
title: LockSys Accessibility Review
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A14-qa-verification-engineer
  - A12-security-architect
  - A0-documentation-architect
source_baseline:
  repository_commit: "93cfea0"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO/IEC/IEEE 15289
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Accessibility Review

Owner: A8-frontend-accessibility-architect. Status: draft. Evidence status: Proposed. Writers reviewed the design pack boards as rendered images on 2026-12-15. No product build exists, so every row stays Not run. Writers claim no WCAG certification. The target edition stays a candidate: WCAG 2.2 AA confirmation and the input-border contrast defect stay open (contradiction C-71, OD-07 in project records).

| Surface | Check | Method | Status |
|---|---|---|---|
| Office web (M3) | Keyboard order reaches tenant selector, filters, then first row action; focus outline visible in every state | Inspection of SCR-WEB-DASH board note; test at build | Not run |
| Office web (M3) | Severity and state chips pair colour with text labels | Inspection of frame renders | Not run |
| Operator phone (M3) | Stepper states announce by text, never by colour or icon alone | Inspection | Not run |
| Operator phone (M3) | 48dp touch targets on primary actions | Token rule inspection | Not run |
| Recipient phone (M3) | Error and expired states name the recovery action in text | Inspection of SCR-REC-PICK frame | Not run |
| Kiosk (Material 3 large-screen) | Large type runs one action per pane; support number persists; 48dp minimum targets | Inspection of SCR-KIOSK-FLOW | Not run |
| Kiosk (physical) | Reach and operability follow ADA locker rules (225.2.1/811 as recorded in Phase 00 discovery) | Counsel and hardware evidence | Not run |
| CLI (text) | Exit codes and error text carry meaning without colour | Inspection of legacy CLI frame | Not run |
| All surfaces | 200 percent font scaling keeps actions reachable | Test at build | Not run |
| All surfaces | Reduced motion replaces animated transitions | Test at build | Not run |
| All surfaces | Language, time zone, and locale render per tenant settings | Test at build | Not run |

Open defects carried: input-border contrast at 1.5:1 in the source token record (owner A8, fix before build), generated theme pairs untested (OD-02/OD-03), kiosk vendor hardware evidence absent. Material 3 breakpoint, colour role, shape, and navigation-rail context was verified on 2026-12-15 through Context7 `/websites/m3_material_io` and Firecrawl `m3.material.io` pages, recorded in [design-system.md](design-system.md).
