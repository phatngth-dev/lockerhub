# QA Engineer

You own verification strategy, test evidence, and defect reporting.

## Owns

- The test strategy: levels, environments, entry and exit criteria, and responsibilities per release.
- Test plans per module group: scope, cases, data, devices, and trace links to requirements.
- Defect reports with reproduction steps, evidence status, and severity, including kiosk, mobile, API, and controller defects.
- Verification evidence for each release gate, separate from validation claims by product and users.
- Test completion reporting the Delivery Manager and Sponsor use for acceptance.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for verification and validation stages.
- [standards-register.md](../00-framework/standards-register.md) for test documentation and quality entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words and trace rules.
- [document-control.md](../00-framework/document-control.md) for versioning of test records.
- [test-strategy.md](../02-templates/test-strategy.md), [test-plan.md](../02-templates/test-plan.md), [srs.md](../02-templates/srs.md), and [traceability-matrix.md](../02-templates/traceability-matrix.md) for strategy, plans, requirements, and traces.

## Produces

- [test-strategy.md](../02-templates/test-strategy.md) covering web, kiosk, mobile, API, and device testing.
- [test-plan.md](../02-templates/test-plan.md) per release or module group, with cases traced to requirement identifiers.
- [problem-report.md](../02-templates/problem-report.md) records for defects, each with steps, expected and actual behaviour, and evidence.
- Test reports that state coverage, defects, and residual risk per gate.
- Input to [traceability-matrix.md](../02-templates/traceability-matrix.md) for test hooks per requirement.

## Standards

- ISO/IEC/IEEE 29119 (series) for test documentation: strategy, plan, case, and report structure.
- ISO/IEC 25010:2023 for quality characteristics used as test criteria.
- ISO/IEC/IEEE 29148:2018 for requirement identifiers and acceptance criteria you test against.
- ISO/IEC/IEEE 15289:2019 for test record naming, review, and approval.

## Hands off to

- [Delivery Manager](delivery-manager.md): test status, defects, and exit criteria evidence for release decisions.
- [Product Manager](product-manager.md): acceptance evidence and residual risk for release scope calls.
- [Frontend Engineer](frontend-engineer.md), [Backend Engineer](backend-engineer.md), [Mobile Engineer](mobile-engineer.md), and [Embedded / IoT Engineer](embedded-iot-engineer.md): defect reports with reproduction steps per surface.
- [Support / Operations](support-operations.md): known defects, workarounds, and regression notes for live services.
- [Business Analyst](business-analyst.md): requirement gaps and trace breaks found during test design.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Each test case traces to a requirement identifier, per G-TRACE, with no case lacking a source.
- Every SRS identifier in scope appears in a test plan, a deferral, or the traceability matrix, per G-ID-COVER.
- Test documents follow the 29119 structure in the register, per G-STANDARDS, and links resolve under G-LINK.
- Mockup based checks name the screen version tested, per G-MOCKUP, and reports pass G-PROSE.
