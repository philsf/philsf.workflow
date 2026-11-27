---
name: sar-core
description: Declarative single source of truth for consultancy architecture, identifiers, chat thread taxonomy, deliverable track enums, and inter-agent bridge schemas (Scope Lock, Scope Amendment Request, and Operations Manager Status Update). Loaded automatically by task skills whenever assigning IDs, naming or relabeling threads, reading or writing Scope Locks, or emitting inter-agent bridges.
---

# SAR Workflow Core (`sar-core`)

Declarative reference skill establishing the canonical taxonomy, identifier conventions, deliverable track definitions, and inter-agent communication bridges for the biostatistics consultancy. Functions as a background dependency expanded by task skills (`sar-pm`, `sar-stage`, `sar-analyst`, `sar-qc-prompt`, and `sar-ops`).

## Owned Reference Attachments

List (`skills:list_skill_resources`) and fetch (`skills:get_skill_resources`) this skill's attached files dynamically so date-suffixed updates propagate automatically:

- **Core Workflow Specification:** Sole authoritative source for identifier formats, chat thread taxonomy, `Deliverable Track` enum definitions (`FULL-PIPELINE` vs. `CONSULT-ONLY`), sidebar relabeling conventions during lead conversion, and inter-agent bridge schemas (`Scope Amendment Request` and `Operations Manager Status Update`).
- **Scope Lock & Client Proposal Template:** Canonical two-part agreement schema (`Part I` internal execution and commercial metadata; `Part II` client-facing formal proposal and scope agreement).

## When to Load This Skill

Task skills expand `sar-core` and fetch its attached specifications whenever performing any of the following operations:

- Assigning or validating Project IDs, Client IDs, Internal Study IDs, or versioned deliverable PDF filenames.
- Instantiating, relabeling, or archiving chat threads across pre-sale, consultation-only, full-pipeline, or internal and portfolio clusters.
- Reading or writing the `Deliverable Track` field (`FULL-PIPELINE` vs. `CONSULT-ONLY`).
- Creating, updating, or parsing the Scope Lock and Client Proposal document.
- Generating or parsing the `Scope Amendment Request` or `Operations Manager Status Update` bridge blocks.

## Operational Rules & Usage Boundaries

- **Single Source of Truth:** Read thread prefixes, ID structures, Scope Lock field names, and bridge schemas verbatim from the attached reference specifications.
- **Stage Lifecycle Delegation:** `sar-core` defines the `Deliverable Track` enum values (`FULL-PIPELINE`, `CONSULT-ONLY` and `INTERNAL`), while `sar-stage` exclusively owns all stage checklists, step sequences, and gate governance.
- **Explicit Trigger Gate for Status Updates:** Emit an `Operations Manager Status Update` block only when a task skill fulfills an explicit user request for a status dump, confirmed stage transition log, or session close-out update.
