# Data Model Template

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products
Owner role: ../01-roles/data-engineer.md
Reviewers: ../01-roles/system-architect.md, ../01-roles/backend-engineer.md, ../01-roles/security-engineer.md, ../01-roles/compliance-privacy.md, ../01-roles/qa-engineer.md
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

Instructions: Writer replaces every [bracketed placeholder] before review. Writer states this model inside the ISO/IEC/IEEE 12207 life cycle and documents it under ISO/IEC/IEEE 15289 practices, without stating unverified section numbers. Writer links architecture views in [SAD path].

## 1. Purpose and scope

Writer states the system name in [system name], the stores in scope in [store list], and the readers who rely on this model in [reader roles].

## 2. Conceptual model

Writer lists entities in [entity name, definition in one sentence, owner role] and relationships in [relationship, cardinality, optionality]. Writer draws or tables the entity relationships in [diagram or relationship table].

## 3. Logical model

| Entity | Attribute | Type | Required | Key or reference | Description |
|---|---|---|---|---|---|
| [entity name] | [attribute name] | [type and length] | [yes, no] | [primary key, foreign key, unique] | [meaning in plain words] |

Writer states constraints in [check rules, uniqueness rules] and indexes in [index list with columns and purpose].

## 4. Physical model and storage

Writer states storage technology in [database or store name and version], partitioning in [partition rule], and replication in [replication rule]. Writer justifies each denormalisation in [denormalisation rationale].

## 5. Data lifecycle

Writer states retention per entity in [retention period], archival rules in [archive rule], deletion rules in [deletion rule], and backup rules in [backup schedule]. Writer links privacy duties in [security-plan path].

## 6. Migrations and change policy

Writer states migration tooling in [tool name], naming rules in [naming rule], backward compatibility rules in [compatibility rule], and the rollback route in [rollback steps].

## Quality rules

- Writer defines every attribute in plain language and never reuses one name for two meanings.
- Writer states cardinality and optionality for every relationship.
- Reviewer rejects entities without owners or attributes without types.
- Writer updates this model in the same change that migrates a schema.
- Data engineer marks schema claims Implemented only with migration evidence in [migration path].

## Traceability and status note

Writer traces each entity to SRS requirements in [requirement IDs], ADRs in [ADR paths], API schemas in [api-contract path], and legacy code evidence in [evidence labels with lineage and snapshot dates in words; full paths live in the source freeze manifest]. Writer marks unbuilt schemas Proposed and modelling conflicts Contradictory. Writer records the model version in [version] here.
