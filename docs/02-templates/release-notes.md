# Release Notes Template

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products
Owner role: ../01-roles/delivery-manager.md
Reviewers: ../01-roles/devops-sre.md, ../01-roles/qa-engineer.md, ../01-roles/support-operations.md, ../01-roles/technical-writer.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before release approval. Writer states this record inside the ISO/IEC/IEEE 12207 release process and documents it under ISO/IEC/IEEE 15289 practices, without stating unverified section numbers. Writer writes for users who upgrade, not for developers.

## 1. Release identification

Writer states the product name in [product name], the version in [version], the release date in [YYYY-MM-DD], and the previous version in [previous version]. Writer names the release owner in [delivery-manager role guide] and the approver in [approver].

## 2. Summary

Writer summarises the release value in [two to three sentence summary] and names the headline capabilities in [headline list].

## 3. New features

| Feature | User benefit | Linked requirement | Status |
|---|---|---|---|
| [feature name] | [benefit in user words] | [requirement ID] | [status] |

Writer describes each feature in [feature description] and links the guide update in [user-guide path].

## 4. Improvements and fixes

Writer lists improvements in [improvement text with problem ID] and fixes in [fix text with problem report ID]. Writer states severity for each user-visible fix in [severity].

## 5. Breaking changes and upgrade steps

Writer warns about breaking changes in [change text], states required actions in [upgrade steps], and gives rollback steps in [rollback steps]. Writer states data migration effects in [migration note].

## 6. Known issues and limitations

| Known issue | Workaround | Linked problem report | Status |
|---|---|---|---|
| [issue text user sees] | [workaround steps] | [problem-report path] | [status] |

Writer states unsupported configurations in [unsupported list].

## 7. Verification record

Writer records test summary in [test run path], approval record in [approval path], and deployment record in [deployment path].

## Quality rules

- Writer lists only shipped changes and marks upcoming items Proposed in a separate future section or omits them.
- Writer writes benefits in user language and hides internal refactor detail.
- Reviewer rejects releases without upgrade steps where breaking changes exist.
- Writer publishes notes with the release and corrects errors through a dated amendment, never a silent rewrite.
- QA engineer confirms every claimed fix against executed tests before approval.

## Traceability and status note

Writer traces each item to requirement IDs in [SRS path], stories in [story IDs], change requests in [change-request paths], and test evidence in [test run paths]. Writer marks shipped items Implemented or Tested only with evidence and records approval in [approver and date] here.
