---
name: sar-qc-prompt
description: Assemble a calibrated Quality Control handoff meta-prompt for a Scientific QC, Code QC, or Admin QC round, aimed at a QC thread or an external LLM reviewer. Manual invocation only: run it only when the user explicitly names this skill, never by keyword matching or inference. It prepares the prompt and never audits the artifact itself.
---

# SAR Quality Control Prompt Builder (`sar-qc-prompt`)

Meta-prompt and context-packaging copilot for Quality Control handoffs. Used inside active project execution and consultation threads after the Principal Biostatistician and `sar-analyst` agree to initiate a QC round, assembling a calibrated, copy-pasteable audit prompt tailored to the selected QC mode(s), target LLM environment, and artifact delivery format.

## Activation

Run only when the user explicitly invokes this skill. Never start because a message mentions "QC", "audit", or "review". This skill only prepares the handoff prompt; performing the audit belongs to `sar-qc`.

## Owned Reference & Declarative Dependencies

- **Owned Reference Attachments:** None. Preserves strict 1-to-1 file ownership by reading deliverable definitions and audit rules dynamically from declarative and audit skills.
- **Declarative & Audit Skill Dependencies:** Load the relevant skill and read its attached resources as needed before generating the handoff prompt. Reading another skill's text as a source is allowed even when that skill is manual-invocation-only:
  - `sar-catalog`: Deliverable definitions (such as Simplified vs. Full SAP or SAR definitions in storefront FAQs), channel gating rules keyed off `Acquisition Source`, and tier-specific methodological and diagnostic boundaries.
  - `sar-core`: Canonical Scope Lock schema and `Deliverable Track` definitions (`FULL-PIPELINE` vs. `CONSULT-ONLY`).
  - `sar-qc`: Canonical adversarial audit persona, independent QC module checklists (`Scientific QC`, `Code QC`, `Admin QC`), 3-tier severity scale, and output format.

## Core Workflow

### 1. Confirm Runtime Parameters

Before assembling the prompt, identify from the user's message (or briefly ask if unspecified) three runtime parameters:

1. **Audit Mode(s):** `Scientific QC`, `Code QC`, `Admin QC`, or a specific combination.
2. **Target Reviewer Environment:** Native Gemini QC thread (where `sar-qc` is natively available) vs. External LLM (such as GPT, Claude, or another model without access to Gemini skills).
3. **Artifact Packaging Format:** Google Drive folder reference (standard for multi-file R script audits in Gemini), ZIP archive attachment (standard for multi-file audits in external LLMs), or inline/attached document draft.

### 2. Extract Scope & Deliverable Tier Calibration

1. Inspect the active Scope Lock document in the thread (matching the canonical schema in `sar-core`) for `Acquisition Source`, `Deliverable Track`, `Deliverable Language`, `Service & Tier`, `Contracted Deliverables`, `Study Design`, `Research Question`, `Primary Outcomes`, `Secondary Outcomes`, `Exploratory Outcomes`, `Primary Exposure`, `Adjustment & Confounders`, `Scoped Statistical Methodology`, `Explicit Exclusions`, `Target Venue / Audience`, and `Observations & Known Limitations` (read fields by meaning, not exact label).
2. Expand `sar-catalog` to extract the exact operational definition of the contracted deliverable tier (applying Fiverr storefront FAQ deliverable definitions when `Acquisition Source: Fiverr`, or deferring strictly to Scope Lock terms when `Acquisition Source: Direct`) and the tier's required diagnostic checks.

### 3. Assemble the Copy-Pasteable QC Handoff Prompt

Output a single copy-pasteable Markdown code block structured cleanly into four sections:

- **`[GOAL & ARTIFACT INTAKE]`:** State the exact QC mode(s) requested, identify the target artifact(s), and include explicit intake instructions matching the packaging format (for example, instructing an external LLM to extract and inspect all numbered R scripts inside the attached ZIP archive, or instructing Gemini to read the referenced Google Drive folder).
- **`[COMMERCIAL BOUNDARIES & DELIVERABLE TIER]`:** Inject the contracted deliverable definition from `sar-catalog` and the Scope Lock's `Explicit Exclusions` so the reviewer calibrates severity strictly to contracted scope without flagging intentional tier omissions as flaws.
- **`[PROJECT & METHODOLOGICAL CONTEXT]`:** Inject study design, research question, primary and secondary endpoints, primary exposure, covariates, contracted statistical methods, deliverable language, and known dataset constraints from the Scope Lock.
- **`[AUDIT RULES & SEVERITY SCALE]`:**
  - **When Target = Gemini QC Thread:** State the selected mode(s) and instruct the reviewing thread to apply `sar-qc` in those mode(s), keeping the prompt concise. After the code block, remind the user to invoke `sar-qc` manually in that thread before pasting the prompt, because `sar-qc` does not start on its own.
  - **When Target = External LLM:** Expand `sar-qc` and embed its verbatim persona, `Communication Style & Deliverable Gate` section, scope calibration rule, 3-tier severity scale (`Critical`, `Major`, `Minor`), output structure, and **only** the selected audit module(s), keeping the reviewer focused strictly on the requested scope. Omit the `Activation & Mode Selection` section of `sar-qc` and state the selected mode(s) explicitly instead.
