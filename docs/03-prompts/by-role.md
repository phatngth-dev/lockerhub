# Prompt phrases by role

This file holds the one canonical copy of every prompt phrase block. `by-document.md` and `by-mcp-skill.md` link here and never copy block text. Count unique `NPR-` IDs in this file: the set holds 60 to 75 phrases, at least 3 phrases per role across all 18 roles, and at least 1 draft phrase per template in `docs/02-templates/`.

Copy one fenced block into a session to run the phrase. Each block names the role and agent, the exact input paths, the governing standard, the exact output path and template, the shared constraints, and the verification gate the result must pass.

## Governance

### NPR-SP-001 — Draft the LockSys charter approval meeting record

**Role and agent:** Sponsor / Product Owner (SP), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `docs/05-projects/locksys/00-governance/`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/00-governance/charter-approval-record.md` from the template at `docs/02-templates/meeting-record.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Sponsor / Product Owner (SP) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `docs/05-projects/locksys/00-governance/`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Record sponsor decisions, acceptance criteria, budget guardrails, and the final approval for the LockSys charter, so a new sponsor reads the decision and its date in one file.
Write the result to `docs/05-projects/locksys/00-governance/charter-approval-record.md` using the template `docs/02-templates/meeting-record.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-SP-002 — Review the charter approval record against its standard and template

**Role and agent:** Sponsor / Product Owner (SP), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/00-governance/charter-approval-record.md`; `docs/02-templates/meeting-record.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `docs/05-projects/locksys/00-governance/`.
**Standards:** ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/00-governance/charter-approval-record.md` from the template at `docs/02-templates/meeting-record.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Sponsor / Product Owner (SP) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/00-governance/charter-approval-record.md`; `docs/02-templates/meeting-record.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `docs/05-projects/locksys/00-governance/`.
Apply ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the charter approval record section by section against `docs/02-templates/meeting-record.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/00-governance/charter-approval-record.md` using the template `docs/02-templates/meeting-record.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-SP-003 — Revise the charter approval record from review findings

**Role and agent:** Sponsor / Product Owner (SP), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/00-governance/charter-approval-record.md`; `docs/05-projects/locksys/00-governance/review-findings-sp.md`; `docs/02-templates/meeting-record.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/00-governance/charter-approval-record.md` from the template at `docs/02-templates/meeting-record.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Sponsor / Product Owner (SP) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/00-governance/charter-approval-record.md`; `docs/05-projects/locksys/00-governance/review-findings-sp.md`; `docs/02-templates/meeting-record.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/00-governance/review-findings-sp.md` to the charter approval record, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/00-governance/charter-approval-record.md` using the template `docs/02-templates/meeting-record.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-SP-004 — Draft a LockSys change request for a Contradictory requirement

**Role and agent:** Sponsor / Product Owner (SP), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/10-maintenance/contradiction-log.md`; `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`; `docs/05-projects/locksys/01-requirements/srs.md`.
**Standards:** ISO/IEC/IEEE 15289:2019 and ISO/IEC/IEEE 12207:2017. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/00-governance/change-requests/CR-001-contradictory-requirement.md` from the template at `docs/02-templates/change-request.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Sponsor / Product Owner (SP) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/10-maintenance/contradiction-log.md`; `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`; `docs/05-projects/locksys/01-requirements/srs.md`.
Apply ISO/IEC/IEEE 15289:2019 and ISO/IEC/IEEE 12207:2017; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Take the oldest unresolved Contradictory item from the contradiction log, state both source positions with paths, and draft the change request that asks the sponsor to settle the frozen baseline.
Governance rule: propose the edit through the change request only. Never edit a frozen ideals file, and keep both positions visible in the request until the sponsor records a decision.
Write the result to `docs/05-projects/locksys/00-governance/change-requests/CR-001-contradictory-requirement.md` using the template `docs/02-templates/change-request.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-DM-001 — Draft the LockSys risk register

**Role and agent:** Delivery Manager (DM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `docs/05-projects/locksys/01-requirements/prd.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 16085:2021 and ISO/IEC/IEEE 12207:2017. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/02-planning/risk-register.md` from the template at `docs/02-templates/risk-register.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Delivery Manager (DM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `docs/05-projects/locksys/01-requirements/prd.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 16085:2021 and ISO/IEC/IEEE 12207:2017; cite `docs/00-framework/standards-register.md` entries for every standards claim.
List each delivery, adoption, and source-freeze risk with an owner, a trigger, a mitigation, and a review date, and tie each risk to the module or phase it threatens.
Write the result to `docs/05-projects/locksys/02-planning/risk-register.md` using the template `docs/02-templates/risk-register.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-DM-002 — Review the risk register against its standard and template

**Role and agent:** Delivery Manager (DM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/02-planning/risk-register.md`; `docs/02-templates/risk-register.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `docs/05-projects/locksys/01-requirements/prd.md`.
**Standards:** ISO/IEC/IEEE 16085:2021 and ISO/IEC/IEEE 12207:2017. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/02-planning/risk-register.md` from the template at `docs/02-templates/risk-register.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Delivery Manager (DM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/02-planning/risk-register.md`; `docs/02-templates/risk-register.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `docs/05-projects/locksys/01-requirements/prd.md`.
Apply ISO/IEC/IEEE 16085:2021 and ISO/IEC/IEEE 12207:2017; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the risk register section by section against `docs/02-templates/risk-register.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/02-planning/risk-register.md` using the template `docs/02-templates/risk-register.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-DM-003 — Revise the risk register from review findings

**Role and agent:** Delivery Manager (DM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/02-planning/risk-register.md`; `docs/05-projects/locksys/02-planning/review-findings-dm.md`; `docs/02-templates/risk-register.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 16085:2021 and ISO/IEC/IEEE 12207:2017. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/02-planning/risk-register.md` from the template at `docs/02-templates/risk-register.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Delivery Manager (DM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/02-planning/risk-register.md`; `docs/05-projects/locksys/02-planning/review-findings-dm.md`; `docs/02-templates/risk-register.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 16085:2021 and ISO/IEC/IEEE 12207:2017; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/02-planning/review-findings-dm.md` to the risk register, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/02-planning/risk-register.md` using the template `docs/02-templates/risk-register.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-CP-001 — Draft privacy and accessibility notes for the LockSys security plan

**Role and agent:** Compliance / Privacy Analyst (CP), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/security-plan.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 27001:2022 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md` from the template at `docs/02-templates/security-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Compliance / Privacy Analyst (CP) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/security-plan.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 27001:2022 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Name the personal data LockSys stores per module, state the retention rule for each data set, and list the WCAG 2.2 checks each user interface must pass.
Write the result to `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md` using the template `docs/02-templates/security-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-CP-002 — Review the privacy and accessibility notes against its standard and template

**Role and agent:** Compliance / Privacy Analyst (CP), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md`; `docs/02-templates/security-plan.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/security-plan.md`.
**Standards:** ISO/IEC 27001:2022 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md` from the template at `docs/02-templates/security-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Compliance / Privacy Analyst (CP) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md`; `docs/02-templates/security-plan.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/security-plan.md`.
Apply ISO/IEC 27001:2022 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the privacy and accessibility notes section by section against `docs/02-templates/security-plan.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md` using the template `docs/02-templates/security-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-CP-003 — Revise the privacy and accessibility notes from review findings

**Role and agent:** Compliance / Privacy Analyst (CP), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md`; `docs/05-projects/locksys/10-maintenance/review-findings-cp.md`; `docs/02-templates/security-plan.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 27001:2022 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md` from the template at `docs/02-templates/security-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Compliance / Privacy Analyst (CP) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md`; `docs/05-projects/locksys/10-maintenance/review-findings-cp.md`; `docs/02-templates/security-plan.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 27001:2022 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/10-maintenance/review-findings-cp.md` to the privacy and accessibility notes, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md` using the template `docs/02-templates/security-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-CP-004 — Draft compliance evidence notes from Firecrawl standards retrieval

**Role and agent:** Compliance / Privacy Analyst (CP), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/03-architecture/security-plan.md`; `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md`.
**Standards:** ISO/IEC 27001:2022 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/10-maintenance/compliance-evidence-notes.md` from the template at `docs/02-templates/security-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Compliance / Privacy Analyst (CP) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/03-architecture/security-plan.md`; `docs/05-projects/locksys/10-maintenance/privacy-accessibility-notes.md`.
Apply ISO/IEC 27001:2022 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Scrape the official ISO and W3C publisher pages for the standards the security plan cites, record each retrieved URL and retrieval date, and write the compliance evidence note from the retrieved pages only.
MCP steps: run firecrawl scrape on the official publisher page for each standard and firecrawl search for the official scope page when a direct URL fails. Record URL and retrieval date per claim in the register pattern and never state a clause number from a search snippet alone.
Write the result to `docs/05-projects/locksys/10-maintenance/compliance-evidence-notes.md` using the template `docs/02-templates/security-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

## Product and design

### NPR-PM-001 — Draft the LockSys product requirements document (PRD)

**Role and agent:** Product Manager (PM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `ideals/ReSys.AnyLock/bmad-output/`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/01-requirements/prd.md` from the template at `docs/02-templates/prd.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Product Manager (PM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `ideals/ReSys.AnyLock/bmad-output/`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Restate product goals, tenant and facility scope, release priorities, and success measures from the ideals epic and BMAD PRD, and keep every restated item traceable to its origin path.
Write the result to `docs/05-projects/locksys/01-requirements/prd.md` using the template `docs/02-templates/prd.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-PM-002 — Review the PRD against its standard and template

**Role and agent:** Product Manager (PM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/prd.md`; `docs/02-templates/prd.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `ideals/ReSys.AnyLock/bmad-output/`.
**Standards:** ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/01-requirements/prd.md` from the template at `docs/02-templates/prd.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Product Manager (PM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/prd.md`; `docs/02-templates/prd.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/epic.md`; `ideals/ReSys.AnyLock/bmad-output/`.
Apply ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the PRD section by section against `docs/02-templates/prd.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/01-requirements/prd.md` using the template `docs/02-templates/prd.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-PM-003 — Revise the PRD from review findings

**Role and agent:** Product Manager (PM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/prd.md`; `docs/05-projects/locksys/01-requirements/review-findings-pm.md`; `docs/02-templates/prd.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/01-requirements/prd.md` from the template at `docs/02-templates/prd.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Product Manager (PM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/prd.md`; `docs/05-projects/locksys/01-requirements/review-findings-pm.md`; `docs/02-templates/prd.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 12207:2017 and ISO/IEC/IEEE 15288:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/01-requirements/review-findings-pm.md` to the PRD, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/01-requirements/prd.md` using the template `docs/02-templates/prd.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-PM-004 — Draft LockSys release notes for the communication pack

**Role and agent:** Product Manager (PM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/prd.md`; `docs/05-projects/locksys/02-planning/risk-register.md`; `docs/05-projects/locksys/08-operations/handover-notes.md`; `docs/pdf/README.md`.
**Standards:** ISO/IEC/IEEE 12207:2017. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/07-release/release-notes.md` from the template at `docs/02-templates/release-notes.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PDF from `docs/04-agents-mcp-skills/verification-gates.md`: build the pack with the command in `docs/pdf/README.md`, confirm page count stays above zero, confirm text extraction returns the headings, and confirm all 12 mockup images appear.

```text
Act as the Product Manager (PM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/prd.md`; `docs/05-projects/locksys/02-planning/risk-register.md`; `docs/05-projects/locksys/08-operations/handover-notes.md`; `docs/pdf/README.md`.
Apply ISO/IEC/IEEE 12207:2017; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Write release notes a tenant admin can act on: new module capabilities, changed credential rules, migration steps from the SSSS snapshots, and known gaps with their Contradictory or Unknown labels.
Pack rule: name `docs/pdf/LockSys-Communication-Pack.pdf` as the distribution file and confirm the release notes section builds into the pack through `docs/pdf/build_pdf.py` before you claim the notes ready.
Write the result to `docs/05-projects/locksys/07-release/release-notes.md` using the template `docs/02-templates/release-notes.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PDF in `docs/04-agents-mcp-skills/verification-gates.md`: build the pack with the command in `docs/pdf/README.md`, confirm page count stays above zero, confirm text extraction returns the headings, and confirm all 12 mockup images appear.
```

### NPR-BA-001 — Draft the LockSys software requirements specification (SRS)

**Role and agent:** Business Analyst (BA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `ideals/ReSys.AnyLock/bmad-output/`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
**Standards:** ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/01-requirements/srs.md` from the template at `docs/02-templates/srs.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-ID-COVER from `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.

```text
Act as the Business Analyst (BA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `ideals/ReSys.AnyLock/bmad-output/`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
Apply ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Restate every in-scope functional and non-functional requirement with its original FR or NFR ID, its ideals origin path, its SSSS evidence path or Assumption label, and its module owner.
Write the result to `docs/05-projects/locksys/01-requirements/srs.md` using the template `docs/02-templates/srs.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-ID-COVER in `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.
```

### NPR-BA-002 — Review the SRS against its standard and template

**Role and agent:** Business Analyst (BA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/srs.md`; `docs/02-templates/srs.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`.
**Standards:** ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/01-requirements/srs.md` from the template at `docs/02-templates/srs.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Business Analyst (BA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/srs.md`; `docs/02-templates/srs.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`.
Apply ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the SRS section by section against `docs/02-templates/srs.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/01-requirements/srs.md` using the template `docs/02-templates/srs.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-BA-003 — Revise the SRS from review findings

**Role and agent:** Business Analyst (BA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/01-requirements/review-findings-ba.md`; `docs/02-templates/srs.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/01-requirements/srs.md` from the template at `docs/02-templates/srs.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-ID-COVER from `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.

```text
Act as the Business Analyst (BA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/01-requirements/review-findings-ba.md`; `docs/02-templates/srs.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/01-requirements/review-findings-ba.md` to the SRS, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/01-requirements/srs.md` using the template `docs/02-templates/srs.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-ID-COVER in `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.
```

### NPR-BA-004 — Recon the ideals source area for LockSys restatement

**Role and agent:** Business Analyst (BA), run with a explore subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `ideals/ReSys.AnyLock/bmad-output/`; `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/`; `ideals/ReSys.AnyLock/spe.md`; `ideals/ReSys.AnyLock/specv2.md`.
**Standards:** ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` from the template at `docs/02-templates/traceability-matrix.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-ID-COVER from `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.

```text
Act as the Business Analyst (BA) and run this task with a explore subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `ideals/ReSys.AnyLock/bmad-output/`; `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/`; `ideals/ReSys.AnyLock/spe.md`; `ideals/ReSys.AnyLock/specv2.md`.
Apply ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Catalog every ideals source file the LockSys restatement draws from, grouped by the 15 module folders under the platform plan, the BMAD output, and the v2 project docs. Record path, size, modified date, and a SHA-256 hash for each key specification file.
Recon limits: search only under `ideals/ReSys.AnyLock/`, skip `.git/`, `bin/`, and `obj/` folders, and return path and line citations instead of bulk file text. Apply the precedence table in the design spec Section 10 and flag superseded generations instead of merging them silently.
Write the result to `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` using the template `docs/02-templates/traceability-matrix.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-ID-COVER in `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.
```

### NPR-BA-005 — Draft the LockSys traceability matrix and module-group restatement

**Role and agent:** Business Analyst (BA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
**Standards:** ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/01-requirements/traceability-matrix.md` from the template at `docs/02-templates/traceability-matrix.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-ID-COVER from `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.

```text
Act as the Business Analyst (BA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
Apply ISO/IEC/IEEE 29148:2018 and ISO/IEC/IEEE 15289:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Restate the requirements for the first module group (tenants, facilities, assignment-engine) into `docs/05-projects/locksys/modules/`, keep every original FR and story ID unchanged, and build the traceability matrix rows that link SSSS path to module file to requirement ID to story ID to test hook.
Restatement rule: write full replacement text in `docs/`, never copy an ideals file verbatim, and name the ideals origin path plus the SSSS evidence path or Assumption label on every restated item.
Write the result to `docs/05-projects/locksys/01-requirements/traceability-matrix.md` using the template `docs/02-templates/traceability-matrix.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-ID-COVER in `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.
```

### NPR-BA-006 — Review restated requirements for contradictions per phase

**Role and agent:** Business Analyst (BA), run with a explore subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/modules/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `ideals/ReSys.AnyLock/bmad-output/`.
**Standards:** ISO/IEC/IEEE 29148:2018. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/10-maintenance/contradiction-log.md` from the template at `docs/02-templates/srs.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-ID-COVER from `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.

```text
Act as the Business Analyst (BA) and run this task with a explore subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/modules/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `ideals/ReSys.AnyLock/bmad-output/`.
Apply ISO/IEC/IEEE 29148:2018; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Compare each restated requirement in the SRS and the module files against its ideals origin, list every drift, dropped ID, and silent wording change, and record each unresolved drift in the contradiction log.
Hunt rule: a source counts as superseded only when a newer source states that it supersedes it or the v2 set references it as replaced. Preserve both positions for every other disagreement and mark the item Contradictory.
Write the result to `docs/05-projects/locksys/10-maintenance/contradiction-log.md` using the template `docs/02-templates/srs.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-ID-COVER in `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.
```

### NPR-UX-001 — Draft the LockSys UX research plan

**Role and agent:** UX Researcher (UX), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `docs/00-framework/standards-register.md`.
**Standards:** ISO 9241-210:2019 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/04-design/ux-research-plan.md` from the template at `docs/02-templates/ux-research-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the UX Researcher (UX) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `docs/00-framework/standards-register.md`.
Apply ISO 9241-210:2019 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Plan research questions for tenant admins, facility staff, couriers, and locker users, name the recruit and test method for each question, and tie each finding to the screen or flow it informs.
Write the result to `docs/05-projects/locksys/04-design/ux-research-plan.md` using the template `docs/02-templates/ux-research-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-UX-002 — Review the UX research plan against its standard and template

**Role and agent:** UX Researcher (UX), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/04-design/ux-research-plan.md`; `docs/02-templates/ux-research-plan.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`.
**Standards:** ISO 9241-210:2019 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/04-design/ux-research-plan.md` from the template at `docs/02-templates/ux-research-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the UX Researcher (UX) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/04-design/ux-research-plan.md`; `docs/02-templates/ux-research-plan.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`.
Apply ISO 9241-210:2019 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the UX research plan section by section against `docs/02-templates/ux-research-plan.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/04-design/ux-research-plan.md` using the template `docs/02-templates/ux-research-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-UX-003 — Revise the UX research plan from review findings

**Role and agent:** UX Researcher (UX), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/04-design/ux-research-plan.md`; `docs/05-projects/locksys/04-design/review-findings-ux.md`; `docs/02-templates/ux-research-plan.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO 9241-210:2019 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/04-design/ux-research-plan.md` from the template at `docs/02-templates/ux-research-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the UX Researcher (UX) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/04-design/ux-research-plan.md`; `docs/05-projects/locksys/04-design/review-findings-ux.md`; `docs/02-templates/ux-research-plan.md`; `docs/00-framework/standards-register.md`.
Apply ISO 9241-210:2019 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/04-design/review-findings-ux.md` to the UX research plan, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/04-design/ux-research-plan.md` using the template `docs/02-templates/ux-research-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-UI-001 — Draft UI screen annotations for the LockSys user guide

**Role and agent:** UI Designer (UI), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/bmad-output/DESIGN.md`; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`; `docs/mockup/README.md`.
**Standards:** ISO 9241-210:2019 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/09-user/user-guide.md` from the template at `docs/02-templates/user-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-MOCKUP from `docs/04-agents-mcp-skills/verification-gates.md`: confirm `docs/mockup/README.md` records the OpenPencil document name and ID, the page names, every exported frame M1 to M12, and the export dates.

```text
Act as the UI Designer (UI) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/bmad-output/DESIGN.md`; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`; `docs/mockup/README.md`.
Apply ISO 9241-210:2019 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Annotate each LockSys screen with its task steps, states, and error text, and match the annotation vocabulary to the frames in `docs/mockup/` and the tokens in the ideals DESIGN.md baseline.
Write the result to `docs/05-projects/locksys/09-user/user-guide.md` using the template `docs/02-templates/user-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-MOCKUP in `docs/04-agents-mcp-skills/verification-gates.md`: confirm `docs/mockup/README.md` records the OpenPencil document name and ID, the page names, every exported frame M1 to M12, and the export dates.
```

### NPR-UI-002 — Review the user guide screen annotations against its standard and template

**Role and agent:** UI Designer (UI), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/09-user/user-guide.md`; `docs/02-templates/user-guide.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/bmad-output/DESIGN.md`; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`.
**Standards:** ISO 9241-210:2019 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/09-user/user-guide.md` from the template at `docs/02-templates/user-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-MOCKUP from `docs/04-agents-mcp-skills/verification-gates.md`: confirm `docs/mockup/README.md` records the OpenPencil document name and ID, the page names, every exported frame M1 to M12, and the export dates.

```text
Act as the UI Designer (UI) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/09-user/user-guide.md`; `docs/02-templates/user-guide.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/bmad-output/DESIGN.md`; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`.
Apply ISO 9241-210:2019 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the user guide screen annotations section by section against `docs/02-templates/user-guide.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/09-user/user-guide.md` using the template `docs/02-templates/user-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-MOCKUP in `docs/04-agents-mcp-skills/verification-gates.md`: confirm `docs/mockup/README.md` records the OpenPencil document name and ID, the page names, every exported frame M1 to M12, and the export dates.
```

### NPR-UI-003 — Revise the user guide screen annotations from review findings

**Role and agent:** UI Designer (UI), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/09-user/user-guide.md`; `docs/05-projects/locksys/09-user/review-findings-ui.md`; `docs/02-templates/user-guide.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO 9241-210:2019 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/09-user/user-guide.md` from the template at `docs/02-templates/user-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the UI Designer (UI) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/09-user/user-guide.md`; `docs/05-projects/locksys/09-user/review-findings-ui.md`; `docs/02-templates/user-guide.md`; `docs/00-framework/standards-register.md`.
Apply ISO 9241-210:2019 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/09-user/review-findings-ui.md` to the user guide screen annotations, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/09-user/user-guide.md` using the template `docs/02-templates/user-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-UI-004 — Draft LockSys mockup frames through the OpenPencil export sequence

**Role and agent:** UI Designer (UI), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/mockup/README.md`; `ideals/ReSys.AnyLock/bmad-output/DESIGN.md`; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`; `docs/05-projects/locksys/04-design/ux-research-plan.md`.
**Standards:** ISO 9241-210:2019 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/mockup/locksys-mockup.pdf` from the template at `docs/02-templates/user-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-MOCKUP from `docs/04-agents-mcp-skills/verification-gates.md`: confirm `docs/mockup/README.md` records the OpenPencil document name and ID, the page names, every exported frame M1 to M12, and the export dates.

```text
Act as the UI Designer (UI) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/mockup/README.md`; `ideals/ReSys.AnyLock/bmad-output/DESIGN.md`; `ideals/ReSys.AnyLock/bmad-output/EXPERIENCE.md`; `docs/05-projects/locksys/04-design/ux-research-plan.md`.
Apply ISO 9241-210:2019 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Build the 12 mandatory LockSys frames M1 to M12 in OpenPencil, from the tenant admin dashboard to the evidence chain-of-custody admin view, and export proof images plus the vector pack.
MCP steps: call list_documents first and record the target document name and ID in `docs/mockup/README.md`. Call get_authoring_reference before the first render. Render each frame as a top-level frame. Export one PNG per frame with export_image and export the vector pack with export_pdf in frames mode.
Write the result to `docs/mockup/locksys-mockup.pdf` using the template `docs/02-templates/user-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-MOCKUP in `docs/04-agents-mcp-skills/verification-gates.md`: confirm `docs/mockup/README.md` records the OpenPencil document name and ID, the page names, every exported frame M1 to M12, and the export dates.
```

## Engineering

### NPR-SA-001 — Draft the LockSys system architecture description (SAD)

**Role and agent:** System Architect (SA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `docs/05-projects/locksys/01-requirements/srs.md`.
**Standards:** ISO/IEC/IEEE 42010:2022, ISO/IEC/IEEE 15288:2023, and IEEE 1016-2009. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/sad.md` from the template at `docs/02-templates/sad.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the System Architect (SA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `docs/05-projects/locksys/01-requirements/srs.md`.
Apply ISO/IEC/IEEE 42010:2022, ISO/IEC/IEEE 15288:2023, and IEEE 1016-2009; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Describe the LockSys system context, container view, module boundaries for the 15 modules, data ownership per module, and the trade-offs behind each boundary decision.
Write the result to `docs/05-projects/locksys/03-architecture/sad.md` using the template `docs/02-templates/sad.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-SA-002 — Review the SAD against its standard and template

**Role and agent:** System Architect (SA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/sad.md`; `docs/02-templates/sad.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`.
**Standards:** ISO/IEC/IEEE 42010:2022, ISO/IEC/IEEE 15288:2023, and IEEE 1016-2009. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/sad.md` from the template at `docs/02-templates/sad.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the System Architect (SA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/sad.md`; `docs/02-templates/sad.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`.
Apply ISO/IEC/IEEE 42010:2022, ISO/IEC/IEEE 15288:2023, and IEEE 1016-2009; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the SAD section by section against `docs/02-templates/sad.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/03-architecture/sad.md` using the template `docs/02-templates/sad.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-SA-003 — Revise the SAD from review findings

**Role and agent:** System Architect (SA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/03-architecture/review-findings-sa.md`; `docs/02-templates/sad.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 42010:2022, ISO/IEC/IEEE 15288:2023, and IEEE 1016-2009. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/sad.md` from the template at `docs/02-templates/sad.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the System Architect (SA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/03-architecture/review-findings-sa.md`; `docs/02-templates/sad.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 42010:2022, ISO/IEC/IEEE 15288:2023, and IEEE 1016-2009; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/03-architecture/review-findings-sa.md` to the SAD, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/03-architecture/sad.md` using the template `docs/02-templates/sad.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-SA-004 — Draft LockSys architecture decision records for the module groups

**Role and agent:** System Architect (SA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/sad.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md`; `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`.
**Standards:** ISO/IEC/IEEE 42010:2022 and IEEE 1016-2009. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/adr/ADR-001-tenancy-isolation.md` from the template at `docs/02-templates/adr.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the System Architect (SA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/sad.md`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/arch.md`; `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`.
Apply ISO/IEC/IEEE 42010:2022 and IEEE 1016-2009; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Write ADR-001 for the tenancy isolation boundary decision, state the alternatives ADR-001 rejects, name the module files ADR-001 constrains, and list the follow-on records ADR-002 credential issuance, ADR-003 parcel evidence storage, and ADR-004 billing metering as the next files in the same folder.
Restatement rule: derive each ADR from the frozen ideals architecture sources and the SAD, cite the origin path per decision, and mark any decision the sources leave open Assumption with an open question for the sponsor.
Write the result to `docs/05-projects/locksys/03-architecture/adr/ADR-001-tenancy-isolation.md` using the template `docs/02-templates/adr.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-FE-001 — Draft frontend client notes for the LockSys API contract

**Role and agent:** Frontend Engineer (FE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/05-development/api-contract.md`; `ideals/ReSys.AnyLock/bmad-output/`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
**Standards:** ISO/IEC 25010:2023 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/frontend-client-notes.md` from the template at `docs/02-templates/api-contract.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Frontend Engineer (FE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/05-development/api-contract.md`; `ideals/ReSys.AnyLock/bmad-output/`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
Apply ISO/IEC 25010:2023 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Map each web and kiosk screen to the API endpoints, request fields, and error codes it calls, and name the shared component each screen reuses.
Write the result to `docs/05-projects/locksys/05-development/frontend-client-notes.md` using the template `docs/02-templates/api-contract.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-FE-002 — Review the frontend client notes against its standard and template

**Role and agent:** Frontend Engineer (FE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/05-development/frontend-client-notes.md`; `docs/02-templates/api-contract.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/05-development/api-contract.md`; `ideals/ReSys.AnyLock/bmad-output/`.
**Standards:** ISO/IEC 25010:2023 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/frontend-client-notes.md` from the template at `docs/02-templates/api-contract.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-LINK from `docs/04-agents-mcp-skills/verification-gates.md`: run the internal link check over `docs/` and fix every broken link this phrase creates or touches.

```text
Act as the Frontend Engineer (FE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/05-development/frontend-client-notes.md`; `docs/02-templates/api-contract.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/05-development/api-contract.md`; `ideals/ReSys.AnyLock/bmad-output/`.
Apply ISO/IEC 25010:2023 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the frontend client notes section by section against `docs/02-templates/api-contract.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/05-development/frontend-client-notes.md` using the template `docs/02-templates/api-contract.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-LINK in `docs/04-agents-mcp-skills/verification-gates.md`: run the internal link check over `docs/` and fix every broken link this phrase creates or touches.
```

### NPR-FE-003 — Revise the frontend client notes from review findings

**Role and agent:** Frontend Engineer (FE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/05-development/frontend-client-notes.md`; `docs/05-projects/locksys/05-development/review-findings-fe.md`; `docs/02-templates/api-contract.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 25010:2023 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/frontend-client-notes.md` from the template at `docs/02-templates/api-contract.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Frontend Engineer (FE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/05-development/frontend-client-notes.md`; `docs/05-projects/locksys/05-development/review-findings-fe.md`; `docs/02-templates/api-contract.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 25010:2023 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/05-development/review-findings-fe.md` to the frontend client notes, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/05-development/frontend-client-notes.md` using the template `docs/02-templates/api-contract.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-FE-004 — Draft frontend component notes from Context7 library documentation

**Role and agent:** Frontend Engineer (FE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/05-development/api-contract.md`; `docs/05-projects/locksys/05-development/frontend-client-notes.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 25010:2023 and WCAG 2.2. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/frontend-component-notes.md` from the template at `docs/02-templates/api-contract.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Frontend Engineer (FE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/05-development/api-contract.md`; `docs/05-projects/locksys/05-development/frontend-client-notes.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 25010:2023 and WCAG 2.2; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Resolve the exact frontend library the kiosk and web clients use, query its current docs for the component and accessibility APIs the screens call, and write the component map from the retrieved documentation.
MCP steps: call Context7 resolve_library_id for the named frontend library first, then call Context7 query_docs with the resolved ID and one query per component API. Cite the retrieved documentation URL or result title beside each API claim and mark any claim you cannot retrieve Unknown.
Write the result to `docs/05-projects/locksys/05-development/frontend-component-notes.md` using the template `docs/02-templates/api-contract.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-BE-001 — Draft the LockSys API contract

**Role and agent:** Backend Engineer (BE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`; `SSSS/Intern/Mar-24-2025/api-server-locker-hub/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/api-contract.md` from the template at `docs/02-templates/api-contract.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Backend Engineer (BE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`; `SSSS/Intern/Mar-24-2025/api-server-locker-hub/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`.
Apply ISO/IEC 25010:2023 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Specify each LockSys endpoint with method, path, request and response fields, authentication rule, error codes, and the module that owns the endpoint, and cite the SSSS controller path behind each Implemented endpoint.
Write the result to `docs/05-projects/locksys/05-development/api-contract.md` using the template `docs/02-templates/api-contract.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-BE-002 — Review the API contract against its standard and template

**Role and agent:** Backend Engineer (BE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/05-development/api-contract.md`; `docs/02-templates/api-contract.md`; `docs/00-framework/standards-register.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/api-contract.md` from the template at `docs/02-templates/api-contract.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Backend Engineer (BE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/05-development/api-contract.md`; `docs/02-templates/api-contract.md`; `docs/00-framework/standards-register.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`.
Apply ISO/IEC 25010:2023 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the API contract section by section against `docs/02-templates/api-contract.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/05-development/api-contract.md` using the template `docs/02-templates/api-contract.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-BE-003 — Revise the API contract from review findings

**Role and agent:** Backend Engineer (BE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/05-development/api-contract.md`; `docs/05-projects/locksys/05-development/review-findings-be.md`; `docs/02-templates/api-contract.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/api-contract.md` from the template at `docs/02-templates/api-contract.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Backend Engineer (BE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/05-development/api-contract.md`; `docs/05-projects/locksys/05-development/review-findings-be.md`; `docs/02-templates/api-contract.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 25010:2023 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/05-development/review-findings-be.md` to the API contract, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/05-development/api-contract.md` using the template `docs/02-templates/api-contract.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-BE-004 — Draft backend service notes from Context7 library documentation

**Role and agent:** Backend Engineer (BE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `SSSS/Intern/June-15-2025/locker-hub-apis/`; `docs/05-projects/locksys/05-development/api-contract.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/backend-service-notes.md` from the template at `docs/02-templates/api-contract.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Backend Engineer (BE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `SSSS/Intern/June-15-2025/locker-hub-apis/`; `docs/05-projects/locksys/05-development/api-contract.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 25010:2023 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Resolve the exact .NET and MQTT client libraries the LockSys services use, query their current docs for the hosting, messaging, and retry APIs the services call, and write the service notes from the retrieved documentation.
MCP steps: call Context7 resolve_library_id for each named library first, then call Context7 query_docs with the resolved ID and one query per API. Cite the retrieved documentation beside each API claim and mark any claim you cannot retrieve Unknown.
Write the result to `docs/05-projects/locksys/05-development/backend-service-notes.md` using the template `docs/02-templates/api-contract.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-BE-005 — Draft an upstream issue problem report from Firecrawl developer search

**Role and agent:** Backend Engineer (BE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/05-development/backend-service-notes.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 25010:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/10-maintenance/upstream-issue-problem-report.md` from the template at `docs/02-templates/problem-report.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Backend Engineer (BE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/05-development/backend-service-notes.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 25010:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Search the upstream repository of the library behind the failing LockSys behaviour, confirm whether maintainers already track the defect, and draft the problem report from the retrieved issue evidence.
MCP steps: run firecrawl developer search with the library name, the failing API name, and the observed error text. Cite each matching issue URL, its status, and its last activity date. State Unknown when no matching issue exists and write the new-issue text a maintainer can act on without inventing version numbers.
Write the result to `docs/05-projects/locksys/10-maintenance/upstream-issue-problem-report.md` using the template `docs/02-templates/problem-report.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-BE-006 — Recon the SSSS locker source area for LockSys evidence

**Role and agent:** Backend Engineer (BE), run with a explore subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`; `SSSS/Intern/Mar-24-2025/api-server-locker-hub/`; `SSSS/Intern/June-15-2025/locker-rental-apis/`.
**Standards:** ISO/IEC 25010:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` from the template at `docs/02-templates/traceability-matrix.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Backend Engineer (BE) and run this task with a explore subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`; `SSSS/Intern/Mar-24-2025/api-server-locker-hub/`; `SSSS/Intern/June-15-2025/locker-rental-apis/`.
Apply ISO/IEC 25010:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Catalog the locker-relevant SSSS code trees per lineage date, name the controllers, entities, and data code per module area, and record the snapshot date beside every path the module files cite.
Recon limits: search only the four named locker trees, exclude `Leave/`, `.git/`, `.vs/`, `bin/`, and `obj/`, and return path and line citations instead of bulk file text. Treat each dated snapshot as Implemented at its own date and name the newest snapshot per lineage for current behaviour claims.
Write the result to `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md` using the template `docs/02-templates/traceability-matrix.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-MO-001 — Draft mobile client notes for the LockSys user guide

**Role and agent:** Mobile Engineer (MO), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/bmad-output/`; `docs/05-projects/locksys/05-development/api-contract.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
**Standards:** ISO/IEC 25010:2023 and ISO 9241-210:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/mobile-client-notes.md` from the template at `docs/02-templates/user-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Mobile Engineer (MO) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/bmad-output/`; `docs/05-projects/locksys/05-development/api-contract.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
Apply ISO/IEC 25010:2023 and ISO 9241-210:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Describe the mobile rental, credential, and pickup flows, the offline queue rule for each write, and the sync conflict rule a phone applies when the server state moves first.
Write the result to `docs/05-projects/locksys/05-development/mobile-client-notes.md` using the template `docs/02-templates/user-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-MO-002 — Review the mobile client notes against its standard and template

**Role and agent:** Mobile Engineer (MO), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/05-development/mobile-client-notes.md`; `docs/02-templates/user-guide.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/bmad-output/`; `docs/05-projects/locksys/05-development/api-contract.md`.
**Standards:** ISO/IEC 25010:2023 and ISO 9241-210:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/mobile-client-notes.md` from the template at `docs/02-templates/user-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Mobile Engineer (MO) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/05-development/mobile-client-notes.md`; `docs/02-templates/user-guide.md`; `docs/00-framework/standards-register.md`; `ideals/ReSys.AnyLock/bmad-output/`; `docs/05-projects/locksys/05-development/api-contract.md`.
Apply ISO/IEC 25010:2023 and ISO 9241-210:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the mobile client notes section by section against `docs/02-templates/user-guide.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/05-development/mobile-client-notes.md` using the template `docs/02-templates/user-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-MO-003 — Revise the mobile client notes from review findings

**Role and agent:** Mobile Engineer (MO), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/05-development/mobile-client-notes.md`; `docs/05-projects/locksys/05-development/review-findings-mo.md`; `docs/02-templates/user-guide.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 25010:2023 and ISO 9241-210:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/05-development/mobile-client-notes.md` from the template at `docs/02-templates/user-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Mobile Engineer (MO) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/05-development/mobile-client-notes.md`; `docs/05-projects/locksys/05-development/review-findings-mo.md`; `docs/02-templates/user-guide.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 25010:2023 and ISO 9241-210:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/05-development/review-findings-mo.md` to the mobile client notes, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/05-development/mobile-client-notes.md` using the template `docs/02-templates/user-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-EM-001 — Draft the device telemetry data model for LockSys lock controllers

**Role and agent:** Embedded / IoT Engineer (EM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC/IEEE 15288:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md` from the template at `docs/02-templates/data-model.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Embedded / IoT Engineer (EM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`; `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/evidence/`.
Apply ISO/IEC 25010:2023 and ISO/IEC/IEEE 15288:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Model lock controller telemetry, MQTT topic names, message fields, heartbeat cadence, and offline buffering, and cite the SSSS device code path behind each Implemented field.
Write the result to `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md` using the template `docs/02-templates/data-model.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-EM-002 — Review the device telemetry data model against its standard and template

**Role and agent:** Embedded / IoT Engineer (EM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md`; `docs/02-templates/data-model.md`; `docs/00-framework/standards-register.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC/IEEE 15288:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md` from the template at `docs/02-templates/data-model.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Embedded / IoT Engineer (EM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md`; `docs/02-templates/data-model.md`; `docs/00-framework/standards-register.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`.
Apply ISO/IEC 25010:2023 and ISO/IEC/IEEE 15288:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the device telemetry data model section by section against `docs/02-templates/data-model.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md` using the template `docs/02-templates/data-model.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-EM-003 — Revise the device telemetry data model from review findings

**Role and agent:** Embedded / IoT Engineer (EM), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md`; `docs/05-projects/locksys/03-architecture/review-findings-em.md`; `docs/02-templates/data-model.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC/IEEE 15288:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md` from the template at `docs/02-templates/data-model.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Embedded / IoT Engineer (EM) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md`; `docs/05-projects/locksys/03-architecture/review-findings-em.md`; `docs/02-templates/data-model.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 25010:2023 and ISO/IEC/IEEE 15288:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/03-architecture/review-findings-em.md` to the device telemetry data model, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/03-architecture/device-telemetry-data-model.md` using the template `docs/02-templates/data-model.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-DE-001 — Draft the LockSys data model

**Role and agent:** Data Engineer (DE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/data-model.md` from the template at `docs/02-templates/data-model.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Data Engineer (DE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`; `SSSS/Intern/June-29th-2024/lockerrental/`.
Apply ISO/IEC 25010:2023 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Model tenant, facility, locker bank, assignment, credential, parcel, rental, and billing entities with keys, retention rules, and the module that owns each entity.
Write the result to `docs/05-projects/locksys/03-architecture/data-model.md` using the template `docs/02-templates/data-model.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-DE-002 — Review the data model against its standard and template

**Role and agent:** Data Engineer (DE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/data-model.md`; `docs/02-templates/data-model.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/data-model.md` from the template at `docs/02-templates/data-model.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-ID-COVER from `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.

```text
Act as the Data Engineer (DE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/data-model.md`; `docs/02-templates/data-model.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`.
Apply ISO/IEC 25010:2023 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the data model section by section against `docs/02-templates/data-model.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/03-architecture/data-model.md` using the template `docs/02-templates/data-model.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-ID-COVER in `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.
```

### NPR-DE-003 — Revise the data model from review findings

**Role and agent:** Data Engineer (DE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/data-model.md`; `docs/05-projects/locksys/03-architecture/review-findings-de.md`; `docs/02-templates/data-model.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 25010:2023 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/data-model.md` from the template at `docs/02-templates/data-model.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Data Engineer (DE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/data-model.md`; `docs/05-projects/locksys/03-architecture/review-findings-de.md`; `docs/02-templates/data-model.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 25010:2023 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/03-architecture/review-findings-de.md` to the data model, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/03-architecture/data-model.md` using the template `docs/02-templates/data-model.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

## Quality and operations

### NPR-QA-001 — Draft the LockSys test plan

**Role and agent:** QA Engineer (QA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/01-requirements/traceability-matrix.md`.
**Standards:** ISO/IEC/IEEE 29119 series and ISO/IEC 25010:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/06-verification/test-plan.md` from the template at `docs/02-templates/test-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-ID-COVER from `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.

```text
Act as the QA Engineer (QA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/01-requirements/traceability-matrix.md`.
Apply ISO/IEC/IEEE 29119 series and ISO/IEC 25010:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Map each restated requirement ID to a test hook, name the entry and exit gate for each module group, and state the evidence a tester records per claim.
Write the result to `docs/05-projects/locksys/06-verification/test-plan.md` using the template `docs/02-templates/test-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-ID-COVER in `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.
```

### NPR-QA-002 — Review the test plan against its standard and template

**Role and agent:** QA Engineer (QA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/06-verification/test-plan.md`; `docs/02-templates/test-plan.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`.
**Standards:** ISO/IEC/IEEE 29119 series and ISO/IEC 25010:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/06-verification/test-plan.md` from the template at `docs/02-templates/test-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the QA Engineer (QA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/06-verification/test-plan.md`; `docs/02-templates/test-plan.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`.
Apply ISO/IEC/IEEE 29119 series and ISO/IEC 25010:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the test plan section by section against `docs/02-templates/test-plan.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/06-verification/test-plan.md` using the template `docs/02-templates/test-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-QA-003 — Revise the test plan from review findings

**Role and agent:** QA Engineer (QA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/06-verification/test-plan.md`; `docs/05-projects/locksys/06-verification/review-findings-qa.md`; `docs/02-templates/test-plan.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 29119 series and ISO/IEC 25010:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/06-verification/test-plan.md` from the template at `docs/02-templates/test-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-ID-COVER from `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.

```text
Act as the QA Engineer (QA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/06-verification/test-plan.md`; `docs/05-projects/locksys/06-verification/review-findings-qa.md`; `docs/02-templates/test-plan.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 29119 series and ISO/IEC 25010:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/06-verification/review-findings-qa.md` to the test plan, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/06-verification/test-plan.md` using the template `docs/02-templates/test-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-ID-COVER in `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.
```

### NPR-QA-004 — Draft a contradiction hunt report for the verification phase

**Role and agent:** QA Engineer (QA), run with a explore subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/06-verification/test-plan.md`; `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`; `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/`.
**Standards:** ISO/IEC/IEEE 29119 series. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/10-maintenance/contradiction-log.md` from the template at `docs/02-templates/problem-report.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the QA Engineer (QA) and run this task with a explore subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/06-verification/test-plan.md`; `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`; `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/`.
Apply ISO/IEC/IEEE 29119 series; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Compare the restated SRS, the test plan hooks, and the v2 functional requirements line by line, list every pair of sources that disagree on a requirement, a status, or a test expectation, and draft the hunt report from the mismatches.
Hunt rule: preserve both positions with source paths, mark each unresolved pair Contradictory, and never pick a winner the precedence table does not settle.
Write the result to `docs/05-projects/locksys/10-maintenance/contradiction-log.md` using the template `docs/02-templates/problem-report.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-QA-005 — Draft the LockSys test strategy restatement

**Role and agent:** QA Engineer (QA), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`.
**Standards:** ISO/IEC/IEEE 29119 series and ISO/IEC 25010:2023. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/06-verification/test-strategy.md` from the template at `docs/02-templates/test-strategy.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-ID-COVER from `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.

```text
Act as the QA Engineer (QA) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`.
Apply ISO/IEC/IEEE 29119 series and ISO/IEC 25010:2023; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Restate the verification strategy per module group, name the test levels, entry and exit gates, environments, and evidence records per level, and tie each strategy section to the requirement IDs it verifies.
Restatement rule: restate the strategy in `docs/` from the frozen ideals test sources, keep original test IDs unchanged, and cite the origin path per restated section.
Write the result to `docs/05-projects/locksys/06-verification/test-strategy.md` using the template `docs/02-templates/test-strategy.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-ID-COVER in `docs/04-agents-mcp-skills/verification-gates.md`: list every source requirement ID in scope and confirm each ID appears in the output or sits in the contradiction log with a reason, so coverage reaches 100 percent of the in-scope list.
```

### NPR-SE-001 — Draft the LockSys security plan

**Role and agent:** Security Engineer (SE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/05-development/api-contract.md`.
**Standards:** ISO/IEC 27001:2022 and ISO/IEC/IEEE 16085:2021. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/security-plan.md` from the template at `docs/02-templates/security-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Security Engineer (SE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/05-development/api-contract.md`.
Apply ISO/IEC 27001:2022 and ISO/IEC/IEEE 16085:2021; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Name each threat to tenant isolation, credential handling, parcel evidence, and billing data, assign a control owner per threat, and state the audit evidence each control produces.
Write the result to `docs/05-projects/locksys/03-architecture/security-plan.md` using the template `docs/02-templates/security-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-SE-002 — Review the security plan against its standard and template

**Role and agent:** Security Engineer (SE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/security-plan.md`; `docs/02-templates/security-plan.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`.
**Standards:** ISO/IEC 27001:2022 and ISO/IEC/IEEE 16085:2021. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/security-plan.md` from the template at `docs/02-templates/security-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the Security Engineer (SE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/security-plan.md`; `docs/02-templates/security-plan.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `docs/05-projects/locksys/03-architecture/sad.md`.
Apply ISO/IEC 27001:2022 and ISO/IEC/IEEE 16085:2021; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the security plan section by section against `docs/02-templates/security-plan.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/03-architecture/security-plan.md` using the template `docs/02-templates/security-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-SE-003 — Revise the security plan from review findings

**Role and agent:** Security Engineer (SE), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/security-plan.md`; `docs/05-projects/locksys/03-architecture/review-findings-se.md`; `docs/02-templates/security-plan.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC 27001:2022 and ISO/IEC/IEEE 16085:2021. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/03-architecture/security-plan.md` from the template at `docs/02-templates/security-plan.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Security Engineer (SE) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/security-plan.md`; `docs/05-projects/locksys/03-architecture/review-findings-se.md`; `docs/02-templates/security-plan.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC 27001:2022 and ISO/IEC/IEEE 16085:2021; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/03-architecture/review-findings-se.md` to the security plan, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/03-architecture/security-plan.md` using the template `docs/02-templates/security-plan.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-DO-001 — Draft the LockSys DevOps runbook

**Role and agent:** DevOps / SRE Engineer (DO), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/05-development/api-contract.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
**Standards:** ISO/IEC/IEEE 12207:2017 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/08-operations/devops-runbook.md` from the template at `docs/02-templates/devops-runbook.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-STANDARDS from `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.

```text
Act as the DevOps / SRE Engineer (DO) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/05-development/api-contract.md`; `SSSS/Intern/June-15-2025/locker-hub-apis/`.
Apply ISO/IEC/IEEE 12207:2017 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Write the build, deploy, rollback, monitoring, alert, and recovery steps a responder runs at 02:00, and name the exact service, host class, and data store each step touches.
Write the result to `docs/05-projects/locksys/08-operations/devops-runbook.md` using the template `docs/02-templates/devops-runbook.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-STANDARDS in `docs/04-agents-mcp-skills/verification-gates.md`: confirm every standard claim cites an entry in `docs/00-framework/standards-register.md` with publisher URL and retrieval date, and confirm no clause number appears without a retrieved official source.
```

### NPR-DO-002 — Review the DevOps runbook against its standard and template

**Role and agent:** DevOps / SRE Engineer (DO), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/08-operations/devops-runbook.md`; `docs/02-templates/devops-runbook.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/05-development/api-contract.md`.
**Standards:** ISO/IEC/IEEE 12207:2017 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/08-operations/devops-runbook.md` from the template at `docs/02-templates/devops-runbook.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-LINK from `docs/04-agents-mcp-skills/verification-gates.md`: run the internal link check over `docs/` and fix every broken link this phrase creates or touches.

```text
Act as the DevOps / SRE Engineer (DO) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/08-operations/devops-runbook.md`; `docs/02-templates/devops-runbook.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/03-architecture/sad.md`; `docs/05-projects/locksys/05-development/api-contract.md`.
Apply ISO/IEC/IEEE 12207:2017 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the DevOps runbook section by section against `docs/02-templates/devops-runbook.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/08-operations/devops-runbook.md` using the template `docs/02-templates/devops-runbook.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-LINK in `docs/04-agents-mcp-skills/verification-gates.md`: run the internal link check over `docs/` and fix every broken link this phrase creates or touches.
```

### NPR-DO-003 — Revise the DevOps runbook from review findings

**Role and agent:** DevOps / SRE Engineer (DO), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/08-operations/devops-runbook.md`; `docs/05-projects/locksys/08-operations/review-findings-do.md`; `docs/02-templates/devops-runbook.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 12207:2017 and ISO/IEC 27001:2022. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/08-operations/devops-runbook.md` from the template at `docs/02-templates/devops-runbook.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the DevOps / SRE Engineer (DO) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/08-operations/devops-runbook.md`; `docs/05-projects/locksys/08-operations/review-findings-do.md`; `docs/02-templates/devops-runbook.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 12207:2017 and ISO/IEC 27001:2022; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/08-operations/review-findings-do.md` to the DevOps runbook, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/08-operations/devops-runbook.md` using the template `docs/02-templates/devops-runbook.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-TW-001 — Draft the LockSys tenant admin guide

**Role and agent:** Technical Writer (TW), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/09-user/user-guide.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `ideals/ReSys.AnyLock/bmad-output/`.
**Standards:** ISO/IEC/IEEE 26514:2022 and ISO/IEC/IEEE 15289:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/09-user/admin-guide.md` from the template at `docs/02-templates/admin-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-LINK from `docs/04-agents-mcp-skills/verification-gates.md`: run the internal link check over `docs/` and fix every broken link this phrase creates or touches.

```text
Act as the Technical Writer (TW) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/09-user/user-guide.md`; `docs/05-projects/locksys/01-requirements/srs.md`; `ideals/ReSys.AnyLock/bmad-output/`.
Apply ISO/IEC/IEEE 26514:2022 and ISO/IEC/IEEE 15289:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Write tenant admin tasks for facility setup, locker bank configuration, user invites, and billing review in active voice, and link each task to the screen frame that shows it.
Write the result to `docs/05-projects/locksys/09-user/admin-guide.md` using the template `docs/02-templates/admin-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-LINK in `docs/04-agents-mcp-skills/verification-gates.md`: run the internal link check over `docs/` and fix every broken link this phrase creates or touches.
```

### NPR-TW-002 — Review the admin guide and the prompt library indexes for link and ID integrity

**Role and agent:** Technical Writer (TW), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/09-user/admin-guide.md`; `docs/02-templates/admin-guide.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/09-user/user-guide.md`; `docs/05-projects/locksys/01-requirements/srs.md`.
**Standards:** ISO/IEC/IEEE 26514:2022 and ISO/IEC/IEEE 15289:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/09-user/admin-guide.md` from the template at `docs/02-templates/admin-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PHRASE from `docs/04-agents-mcp-skills/verification-gates.md`: count unique `NPR-` IDs, confirm the total stays within 60 to 75, confirm at least 3 phrases per role, and confirm each index row links to exactly one canonical block.

```text
Act as the Technical Writer (TW) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/09-user/admin-guide.md`; `docs/02-templates/admin-guide.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/09-user/user-guide.md`; `docs/05-projects/locksys/01-requirements/srs.md`.
Apply ISO/IEC/IEEE 26514:2022 and ISO/IEC/IEEE 15289:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the admin guide against `docs/02-templates/admin-guide.md`, then count unique `NPR-` IDs in `docs/03-prompts/by-role.md`, confirm at least 3 phrases per role and a 60 to 75 total, and confirm every row in `docs/03-prompts/by-document.md` and `docs/03-prompts/by-mcp-skill.md` links to one canonical block. List each broken link and each count miss as a finding.
Write the result to `docs/05-projects/locksys/09-user/admin-guide.md` using the template `docs/02-templates/admin-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PHRASE in `docs/04-agents-mcp-skills/verification-gates.md`: count unique `NPR-` IDs, confirm the total stays within 60 to 75, confirm at least 3 phrases per role, and confirm each index row links to exactly one canonical block.
```

### NPR-TW-003 — Revise the admin guide from review findings

**Role and agent:** Technical Writer (TW), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/09-user/admin-guide.md`; `docs/05-projects/locksys/09-user/review-findings-tw.md`; `docs/02-templates/admin-guide.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 26514:2022 and ISO/IEC/IEEE 15289:2019. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/09-user/admin-guide.md` from the template at `docs/02-templates/admin-guide.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Technical Writer (TW) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/09-user/admin-guide.md`; `docs/05-projects/locksys/09-user/review-findings-tw.md`; `docs/02-templates/admin-guide.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 26514:2022 and ISO/IEC/IEEE 15289:2019; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/09-user/review-findings-tw.md` to the admin guide, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/09-user/admin-guide.md` using the template `docs/02-templates/admin-guide.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```

### NPR-SU-001 — Draft LockSys support handover notes

**Role and agent:** Support / Operations Specialist (SU), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/08-operations/devops-runbook.md`; `docs/05-projects/locksys/09-user/admin-guide.md`; `docs/05-projects/locksys/02-planning/risk-register.md`.
**Standards:** ISO/IEC/IEEE 15289:2019 and ISO/IEC/IEEE 12207:2017. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/08-operations/handover-notes.md` from the template at `docs/02-templates/handover.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-LINK from `docs/04-agents-mcp-skills/verification-gates.md`: run the internal link check over `docs/` and fix every broken link this phrase creates or touches.

```text
Act as the Support / Operations Specialist (SU) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/08-operations/devops-runbook.md`; `docs/05-projects/locksys/09-user/admin-guide.md`; `docs/05-projects/locksys/02-planning/risk-register.md`.
Apply ISO/IEC/IEEE 15289:2019 and ISO/IEC/IEEE 12207:2017; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Hand support staff the known issues list, the escalation path per severity, the customer reply templates, and the exact runbook section each issue type opens.
Write the result to `docs/05-projects/locksys/08-operations/handover-notes.md` using the template `docs/02-templates/handover.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-LINK in `docs/04-agents-mcp-skills/verification-gates.md`: run the internal link check over `docs/` and fix every broken link this phrase creates or touches.
```

### NPR-SU-002 — Review the handover notes against its standard and template

**Role and agent:** Support / Operations Specialist (SU), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/08-operations/handover-notes.md`; `docs/02-templates/handover.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/08-operations/devops-runbook.md`; `docs/05-projects/locksys/09-user/admin-guide.md`.
**Standards:** ISO/IEC/IEEE 15289:2019 and ISO/IEC/IEEE 12207:2017. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/08-operations/handover-notes.md` from the template at `docs/02-templates/handover.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-TRACE from `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.

```text
Act as the Support / Operations Specialist (SU) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/08-operations/handover-notes.md`; `docs/02-templates/handover.md`; `docs/00-framework/standards-register.md`; `docs/05-projects/locksys/08-operations/devops-runbook.md`; `docs/05-projects/locksys/09-user/admin-guide.md`.
Apply ISO/IEC/IEEE 15289:2019 and ISO/IEC/IEEE 12207:2017; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Check the handover notes section by section against `docs/02-templates/handover.md` and `docs/00-framework/standards-register.md`. Flag each missing section, each claim without an evidence status, each invented fact, and each unresolved conflict the draft fails to mark Contradictory.
Write the result to `docs/05-projects/locksys/08-operations/handover-notes.md` using the template `docs/02-templates/handover.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-TRACE in `docs/04-agents-mcp-skills/verification-gates.md`: trace every restated requirement ID back to its ideals origin path and its SSSS evidence path, or state Assumption with a reason.
```

### NPR-SU-003 — Revise the handover notes from review findings

**Role and agent:** Support / Operations Specialist (SU), run with a general subagent.
**Context:** Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
**Inputs:** `docs/05-projects/locksys/08-operations/handover-notes.md`; `docs/05-projects/locksys/08-operations/review-findings-su.md`; `docs/02-templates/handover.md`; `docs/00-framework/standards-register.md`.
**Standards:** ISO/IEC/IEEE 15289:2019 and ISO/IEC/IEEE 12207:2017. Cite the matching entries in `docs/00-framework/standards-register.md` and open `docs/00-framework/evidence-and-traceability.md` for status and trace rules.
**Output:** Write `docs/05-projects/locksys/08-operations/handover-notes.md` from the template at `docs/02-templates/handover.md`.
**Constraints:** Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
**Verification:** Pass G-PROSE from `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.

```text
Act as the Support / Operations Specialist (SU) and run this task with a general subagent.
Project: the LockSys full smart-locker platform documented under `docs/05-projects/locksys/` inside the reusable framework under `docs/`. `ideals/` stays a frozen source and `SSSS/Intern/` supplies code evidence. Read `docs/README.md` and `docs/00-framework/evidence-and-traceability.md` before you write.
Read exactly these inputs: `docs/05-projects/locksys/08-operations/handover-notes.md`; `docs/05-projects/locksys/08-operations/review-findings-su.md`; `docs/02-templates/handover.md`; `docs/00-framework/standards-register.md`.
Apply ISO/IEC/IEEE 15289:2019 and ISO/IEC/IEEE 12207:2017; cite `docs/00-framework/standards-register.md` entries for every standards claim.
Apply every finding in `docs/05-projects/locksys/08-operations/review-findings-su.md` to the handover notes, keep approved requirement IDs unchanged, and move each finding you cannot close into the contradiction log with both positions preserved.
Write the result to `docs/05-projects/locksys/08-operations/handover-notes.md` using the template `docs/02-templates/handover.md`.
Constraints: Assign every factual claim one evidence status (Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory). Cite the exact SSSS path for Implemented claims and the exact ideals path for Proposed claims. Never invent clause numbers: cite only entries in `docs/00-framework/standards-register.md` that name a retrieved official page, and mark any unsupported standard claim Unknown. Mark unresolved conflicts Contradictory, preserve both positions with their source paths, and add them to `docs/05-projects/locksys/10-maintenance/contradiction-log.md`. Write active-voice stop-slop prose: name a human subject where the language allows it, cut filler openers and throat-clearing, and use no em dash crutches in prose.
Verify the result against G-PROSE in `docs/04-agents-mcp-skills/verification-gates.md`: run the stop-slop pass on the output file and confirm active voice, concrete subjects, and no filler openers remain.
```
