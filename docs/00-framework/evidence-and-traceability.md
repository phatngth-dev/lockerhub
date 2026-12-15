# Evidence and Traceability

Governing standards: ISO/IEC/IEEE 29148:2018 for requirements traceability and ISO/IEC/IEEE 15289 for documentation records. See [standards-register.md](standards-register.md) for publisher URLs and retrieval dates.

## Evidence vocabulary

Teams label every factual claim with one status from the v2 vocabulary in the frozen source archive. Teams use the narrowest status the evidence supports and name the evidence in the document. Teams never upgrade a claim by repeating a plan in a new document.

| Status | Meaning |
|---|---|
| Implemented | Teams locate the claim in application or infrastructure artifacts. Legacy source code supports Implemented. Presence of code supports existence only; behaviour still needs verification evidence |
| Verified | Teams support the claim with identifiable evidence such as a source symbol, configuration, approved requirement, or reproducible observation |
| Tested | Teams cite a verification result by command, test, report, and result. A proposed test strategy never counts as a test result |
| Approved | An authorized stakeholder formally accepts the claim and the record names the approver and the acceptance date |
| Proposed | Teams recommend or design the claim; no approval record and no implementation evidence support the claim. Frozen source specs support Proposed |
| Assumption | Teams use the claim provisionally and still need confirmation |
| Unknown | The repository and supplied evidence do not establish the claim |
| Contradictory | Relevant sources disagree and the conflict stays unresolved. Teams keep the claim Contradictory until evidence resolves the conflict |

## Applying the vocabulary

- Teams cite a repository path for project facts and a publisher page for standards facts.
- Teams mark legacy code facts Implemented and memo facts about current behaviour Verified only with a reproducible observation.
- Teams mark frozen source spec facts Proposed unless an approval record supports Approved.
- Teams mark conflicted facts Contradictory and record both positions (see Contradiction handling).
- Teams keep personal files and credentials out of evidence. The exclusion list in Task 1 recon covers `Leave/`, `.vs/`, `bin/`, `obj/`, and `.git/`.

## Trace chain

Teams trace every requirement with one chain:

```text
Legacy code path (lineage and date in words) -> module file -> requirement ID -> story ID -> test hook
```

Each segment carries evidence:

| Segment | Content rule |
|---|---|
| Legacy code path | Teams record the locker-relevant lineage and snapshot date in words. Teams keep the full path in the [source freeze manifest](../05-projects/locksys/10-maintenance/source-freeze-manifest.md) |
| Module file | Teams name the replacement module document under `docs/05-projects/locksys/modules/` (see `05-projects/locksys/`) |
| Requirement ID | Teams keep the source FR or NFR ID unchanged so traces survive restatement |
| Story ID | Teams record the story ID from the requirement inventory; teams record `Unknown` with a reason where no story exists |
| Test hook | Teams name the test, test case, or verification command that exercises the requirement; teams record `Unknown` until a test exists |

Example format (angle-bracket parts stay as fill-in values; IDs come from the Task 1 requirement inventory):

```text
Legacy code lineage 2025-06-15 locker hub APIs, <controller file> -> docs/05-projects/locksys/modules/<module>.md -> FR-003 -> story 1.3 -> <test hook>
```

Teams record the full chain in the traceability matrix (`02-templates/traceability-matrix.md`) and repeat the chain in each module file.

## Snapshot rule

Legacy code forms dated snapshots. Each dated snapshot counts as Implemented at its own date, with its lineage and date recorded in words. A claim about current behaviour needs the newest snapshot for that lineage. Older snapshots support historical statements only, and module files label them dated. Teams mark trees outside the locker lineages named in the design spec as Unknown with a reason where a module needs them. Teams never merge two snapshots silently.

## Freeze rule

Phase 0 records the source inventory in `docs/05-projects/locksys/10-maintenance/source-freeze-manifest.md`: path, size, modified date, and a SHA-256 hash for the key specification files. Teams treat the frozen source archive and the legacy code archives as read-only inputs and quote the frozen baseline in later documents. Teams cite lineage and date in words in later documents. Teams keep full paths in the manifest. New source material enters through a change request that updates the manifest.

## Contradiction handling

Teams preserve both positions with paths, mark the claim Contradictory, and log the conflict in `docs/05-projects/locksys/10-maintenance/contradiction-log.md` with the evidence needed for resolution. Teams name the stakeholder who resolves the conflict. Teams never silently select the newer-looking or more detailed statement, and teams never delete a losing position from the log; teams record the resolution evidence and the resolver beside the entry.
