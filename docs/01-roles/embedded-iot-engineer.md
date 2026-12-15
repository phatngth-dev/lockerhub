# Embedded / IoT Engineer

You own lock controllers, device firmware notes, telemetry, and protocols.

## Owns

- Controller behaviour: lock and unlock commands, door and tamper sensing, status reporting, and safe fallback when the network drops.
- MQTT topic design and payload rules for commands, acknowledgements, telemetry, and alarms per locker bank.
- Hardware notes: controller variants, firmware versions, wiring constraints, and locker bank commissioning steps.
- Device security: credential handling on the controller, signed updates, and key rotation procedures.
- Offline locker behaviour under the fail-closed Proposed default (zero offline door authority pending the SEC-009 ruling) with queued event recording for later sync.

## Reads first

- [lifecycle-and-roles.md](../00-framework/lifecycle-and-roles.md) for system and software life cycle stages.
- [standards-register.md](../00-framework/standards-register.md) for system life cycle, quality, and security entries.
- [evidence-and-traceability.md](../00-framework/evidence-and-traceability.md) for status words on device claims and dated snapshot evidence.
- [document-control.md](../00-framework/document-control.md) for naming, versioning, and hardware note rules.
- [sad.md](../02-templates/sad.md), [api-contract.md](../02-templates/api-contract.md), [devops-runbook.md](../02-templates/devops-runbook.md), and [security-plan.md](../02-templates/security-plan.md) for structure, messages, operations, and controls.

## Produces

- Device guides per controller variant: commands, states, error codes, and commissioning checks.
- MQTT topic and payload specifications, versioned with the gateway contract.
- Hardware and firmware notes tied to locker bank models in the field.
- Input to [sad.md](../02-templates/sad.md) and [adr.md](../02-templates/adr.md) for protocol and offline decisions.
- [problem-report.md](../02-templates/problem-report.md) evidence for device defects: firmware version, bank, logs, and reproduction steps.

## Standards

- ISO/IEC/IEEE 15288:2023 for system life cycle: device context, stakeholder needs, and verification split.
- ISO/IEC/IEEE 12207:2017 for software life cycle processes on firmware and gateway software.
- ISO/IEC 25010:2023 for reliability, safety-related quality characteristics, and maintainability criteria.
- ISO/IEC 27001:2022 for information security controls on devices, keys, and update paths.

## Hands off to

- [Backend Engineer](backend-engineer.md): gateway contracts, command payloads, and telemetry shapes for services.
- [System Architect](system-architect.md): protocol constraints, offline limits, and hardware variants for the SAD and ADRs.
- [QA Engineer](qa-engineer.md): device test rigs, firmware versions, and hardware-in-the-loop cases for test plans.
- [DevOps / SRE](devops-sre.md): firmware rollout, staged updates, and rollback steps for the runbook.
- [Support / Operations](support-operations.md): field diagnostics, bank recovery steps, and spare part rules.

## Done when

Gate names follow [verification-gates.md](../04-agents-mcp-skills/verification-gates.md).

- Each device guide traces commands and states to SRS or hardware requirements, per G-TRACE.
- MQTT topics and payloads carry version numbers, and links resolve under G-LINK.
- Firmware versions in notes match test evidence, per G-ID-COVER for device and requirement identifiers.
- Security controls for keys and updates match the security plan, per G-STANDARDS, and prose passes G-PROSE.
