# Problem Report Template

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products
Owner role: ../01-roles/qa-engineer.md
Reviewers: ../01-roles/support-operations.md, ../01-roles/backend-engineer.md, ../01-roles/system-architect.md, ../01-roles/delivery-manager.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before triage. Writer states this report inside the ISO/IEC/IEEE 12207 maintenance and testing activities and documents it under ISO/IEC/IEEE 15289 practices, without stating unverified section numbers. Reporter writes facts and evidence, not suspected causes, in sections 1 to 4.

## 1. Identification

Writer states the report ID in [PRB-001], the date in [YYYY-MM-DD], the reporter role in [role], the product and version in [product and build], and the environment in [environment].

## 2. Summary

Writer states the defect in one sentence in [symptom sentence naming actor, action, and wrong result]. Writer sets severity in [SEV-1, SEV-2, SEV-3, SEV-4 per QA-GATES §5] and priority in [priority with business reason].

## 3. Steps to reproduce

Writer numbers the steps: 1. [action with exact values], 2. [action], 3. [action]. Writer states the expected result in [expected result from SRS] and the actual result in [actual result with error text].

Writer records reproduction rate in [always, sometimes with frequency] and test data in [data set identifier]. Writer attaches evidence in [screenshot, log, or recording paths].

## 4. Impact

Writer states affected users in [user groups], affected requirements in [requirement IDs], workaround availability in [workaround steps or none], and business impact in [impact text].

## 5. Investigation and root cause

Investigator records findings in [investigation notes], root cause in [cause statement with evidence], and owning team in [owner role].

## 6. Fix and verification

| Field | Entry |
|---|---|
| Fix version | [version identifier] |
| Fix evidence | [commit, build, or change path] |
| Retest result | [pass or fail with test path] |
| Regression check | [suite name and result] |

Writer marks the problem Verified only after retest passes on the fix build.

## Quality rules

- Writer gives exact steps, values, and error text so any engineer reproduces the defect.
- Writer links one requirement per report and splits reports that mix defects.
- Reviewer rejects reports without expected-versus-actual results.
- Triage owner sets severity and priority within [triage window].
- QA engineer closes reports only with retest evidence in section 6.

## Traceability and status note

Writer traces the problem to SRS requirements in [requirement IDs], stories in [story IDs], test cases in [test paths], and release notes in [release-notes path]. Writer marks unreproduced reports Unknown and disputed expectations Contradictory. Writer records closure approval in [name and date] here.
