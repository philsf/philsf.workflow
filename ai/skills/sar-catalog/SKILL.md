---
name: sar-catalog
description: Declarative single source of truth for consultancy service definitions, package tiers, custom extras, storefront FAQs, intake requirements, and internal methodological scope rules. Loaded automatically by task skills (sar-pm, sar-analyst, sar-qc-prompt) whenever matching inquiries to services, calculating baseline prices, verifying tier method and diagnostic boundaries, or calibrating deliverable depth.
---

# SAR Service Catalog (`sar-catalog`)

Declarative reference skill holding all active service definitions for the biostatistics and clinical epidemiology consultancy. Functions as a background dependency expanded by task skills (`sar-pm`, `sar-analyst`, `sar-qc-prompt`) so pricing, intake requirements, and tier method boundaries propagate from a single source of truth.

## Owned Reference Attachments

- **Service Specification Files:** All service catalog Markdown documents attached to this skill (covering core offerings such as study design and methods planning, univariate analysis, multivariate analysis, and any specialized services added over time).
- **Dynamic Discovery:** List (`skills:list_skill_resources`) and fetch (`skills:get_skill_resources`) this skill's attached files dynamically so newly added or date-versioned service files are discovered automatically.

## Anatomy of a Service Specification File

Attached service Markdown files follow a standardized multi-section structure. Task skills read the sections relevant to their role:

- **`Title`, `Packages`, and `Custom Extras`:** Define the package tier hierarchy, baseline prices, turnaround durations, and add-on extras (consumed by `sar-pm` for tier matching and baseline quote calculation).
- **`Description` and `FAQs`:** Define public storefront commitments, deliverable depth (such as Simplified vs. Full reports or SAPs), included calls, and reporting conventions (consumed by `sar-pm` to align proposals with storefront promises and by `sar-qc-prompt` when calibrating deliverable depth for platform-originated clients).
- **`Requirements`:** Define mandatory and optional client intake questions and required file attachments (consumed by `sar-pm` to audit incoming inquiries and normalize silent orders).
- **`Internal notes: Scope`:** Define approved statistical methods, required diagnostic checks, and anomaly-fixing strategies per tier (consumed by `sar-analyst` during execution and `sar-qc-prompt` during quality control prompt construction). If `Internal notes: Scope` is TBD or absent for a service, do not infer method or diagnostic boundaries; ask the user.

## When to Load This Skill

Task skills expand `sar-catalog` and fetch its attached files whenever performing any of the following operations:

- **`sar-pm`:** Triaging prospect inquiries, matching requests to an existing service and package tier (or selecting a pricing baseline for custom engagements), verifying intake completeness, or calculating catalog baselines and custom extras.
- **`sar-analyst`:** Initializing execution from a locked Scope Lock agreement, verifying whether candidate models and diagnostics fall within contracted tier boundaries, or checking tier-approved anomaly-fixing strategies before flagging a Scope Amendment Request.
- **`sar-qc-prompt`:** Extracting deliverable definitions, tier-specific diagnostic expectations, and storefront FAQ commitments to construct Internal or External QC audit prompts.

## Operational Rules & Channel Gating

- **Extensible Service Roster:** Inspect all attached resource files when matching an inquiry so newly added services (such as sample size estimation, instrument or eCRF design, or tutoring) are discovered automatically.
- **Channel Gating:** When Acquisition Source is Fiverr, the storefront Description and FAQs are binding deliverable definitions. When it is Direct, the Scope Lock governs, and Packages and Internal notes: Scope serve only as baseline capability and pricing references.
- **Template Separation:** Client communication templates are owned exclusively by acquisition channel skills; read service definitions, pricing, requirements, and internal scope notes from attached service files.
- **Cross-Service References:** When a custom extra or FAQ points to another service ("see X service"), resolve the definition in that service's attached file instead of restating it. If the referenced service file is not attached, say so and ask the user instead of guessing its scope or price.

