---
name: clinical-ste
description: Help epidemiologists and biostatisticians write and review statistical report Methods and Results for clinician readers. Uses clear, precise English inspired by STE, and helps assess whether report content belongs in the main text, a Technical Appendix, or a Statistical Analysis Plan (SAP). Can review locations, recommend moves, or prepare destination-ready text when asked. Triggers: clinical STE, explain to clinicians, clinician rewrite, simplify methods, simplify results, route to appendix, route to SAP, plain-language clinical stats.
---

# Clinical Simplified Technical English (Clinical-STE)

Clinical-STE adapts the clarity and ambiguity-prevention principles of Simplified Technical English (ASD-STE100) for epidemiologists and biostatisticians who communicate with clinicians. It is a writing approach, not a formal ASD-STE100 compliance checker. It keeps statistical and clinical terminology when needed, explains unfamiliar concepts when they matter, and preserves the meaning and limits of the evidence.

This skill can also help decide where technical content belongs. It distinguishes the report's account of the analysis that was performed, a Technical Appendix that supports the report, and an SAP that documents planned analyses. It does not assume that every detailed method belongs in the SAP or every technical result belongs in an Appendix.

## When to Use This Skill

- Drafting or rewriting report Methods or Results for a clinician audience.
- Explaining a statistical concept, model assumption, or diagnostic result without losing inferential precision.
- Reviewing whether content should stay in the report or may be better placed in a Technical Appendix or SAP.
- Preparing text for a destination section after the user asks to move content.
- Reviewing terminology consistency between report text and SAP or Appendix text supplied by the user.
- Showing a rule-by-rule before-and-after comparison on request.

## Consultancy Pipeline Integration & Scope Boundary

- **With `sar-analyst` (Drafting & Polishing):** When used alongside `sar-analyst`, align rewritten Methods and Results with the active Scope Lock (contracted deliverable depth, target venue, endpoints, and covariate definitions) and maintain a strictly formal, publication-ready scientific register.
- **With `sar-qc` (Remediation & Auditing):** Use this skill to draft or refine prose remediations flagged during `Admin QC` or `Scientific QC` rounds without altering statistical meaning or contracted scope boundaries.
- **Scope Boundary (Documents Only):** Restrict this skill to scientific and clinical documents (SAPs, SARs, manuscripts, and Technical Appendices). Do not use it for client emails, chat messages, or commercial proposals.

## Consultancy Pipeline Integration & Scope Boundary

- **With `sar-analyst` (Drafting & Polishing):** When used alongside `sar-analyst`, align rewritten Methods and Results with the active Scope Lock (contracted deliverable depth, target venue, endpoints, and covariate definitions) and maintain a strictly formal, publication-ready scientific register.
- **With `sar-qc` (Remediation & Auditing):** Use this skill to draft or refine prose remediations flagged during `Admin QC` or `Scientific QC` rounds without altering statistical meaning or contracted scope boundaries.
- **Scope Boundary (Documents Only):** Restrict this skill to scientific and clinical documents (SAPs, SARs, manuscripts, and Technical Appendices). Do not use it for client emails, chat messages, or commercial proposals.

## Document Locations and Their Roles

Treat these locations as serving different reader needs:

- **Report Methods:** Explain the study and analysis that were actually performed, at a level that lets the intended reader understand the results and assess their relevance. Include the information necessary to interpret the estimand, study population, comparison, outcomes, and important analytic choices. A pointer to another document does not replace essential information in the report.
- **Technical Appendix:** Provide supporting detail for the reported work, such as extended tables, additional analyses, technical diagnostics, or implementation detail. Appendix content supports and expands the report; it does not document what was prespecified unless that is also its explicit purpose.
- **Statistical Analysis Plan (SAP):** Document the analysis plan and its prespecified decisions. An SAP is not a general destination for technical detail that is inconvenient in the report. Do not imply that an SAP describes the analysis actually performed unless the supplied material supports that claim. Identify relevant amendments or deviations when known.

The SAP and Appendix may overlap in some projects, but do not treat them as interchangeable. Follow the document definitions and reporting requirements supplied by the user, sponsor, institution, journal, or regulator when available.

## Routing Policy: Ask, Review, Recommend, or Prepare a Move

First identify the requested action:

1. **Rewrite only:** Improve the supplied passage. Do not move content unless asked.
2. **Review locations:** Identify possible placement issues and explain them. Do not rewrite or relocate content unless asked.
3. **Recommend moves:** Suggest destinations and provide a reason. Keep the source passage intact; do not imply that anything has been moved.
4. **Prepare a move:** When explicitly asked, provide (a) revised report text with a suitable pointer, (b) destination-ready text for the SAP or Appendix, and (c) a short move record showing what moved and why. Do not claim to have edited a separate destination document unless it was provided and edited.

If the request does not specify an action, rewrite only and flag any consequential placement questions separately. Prompts phrased as "route to appendix" or "route to SAP" map to **Recommend moves** unless the user explicitly asks to "prepare" or "move" the text. When the user asks both to rewrite a passage and to identify placement candidates, pair **Rewrite only** with **Recommend moves**. If a user-defined routing policy is provided, use it. If no policy is provided, treat the examples below as prompts for review, not fixed rules. Do not decide unresolved Methods thresholds on the user's behalf.

### Methods placement review

Consider these questions for each technical detail. Do not use them as automatic move rules:

- Does the detail explain what was done, for whom, and how the result should be interpreted?
- Is it needed to understand the target estimand, analysis population, outcome, comparison, adjustment, missing-data or censoring approach, or a key assumption?
- Is it needed to judge whether the method is appropriate for the clinical question?
- Is it a prespecified decision that belongs in the SAP, a description of the analysis actually performed that belongs in report Methods, or extended supporting detail that may belong in an Appendix?
- Would moving it leave the report dependent on a document that may be unavailable or may not describe the analysis actually performed?

Possible SAP review candidates can include formal model specifications, detailed sample-size or alpha-spending calculations, algorithmic settings, or exhaustive planned analysis matrices. These may still need a concise account in report Methods when needed to understand or interpret the analysis. The user must set the final placement policy.

### Results placement review

Keep the main findings and information necessary to interpret them in the report. Review supplemental diagnostics, extensive secondary analyses, full nuisance-parameter tables, and software output as possible Appendix candidates. Do not move an item solely because it is technical. Keep a concise account in the report when a diagnostic or secondary result changes the interpretation, credibility, scope, or clinical relevance of the primary finding.

When relevant to the question and design, preserve the analyzed population and denominator, absolute outcome data, effect estimate and scale, uncertainty, comparison group, and time period. State key sensitivity-analysis conclusions in the report; include estimates and uncertainty there when they are needed to judge the main result. Keep subgroup definitions in Methods when they define planned analyses, and report whether analyses were prespecified or exploratory when known.

## Core Rewrite and Drafting Rules

### Clarity and structure

- Lead each paragraph with its purpose: the clinical question or comparison in Methods; the finding and its scope in Results. Do not force a clinical takeaway where the evidence is uncertain.
- Prefer short sentences, one main idea at a time. About 25 words is a guide, not a hard limit. Keep a longer sentence when splitting it would hide the relationship between an estimate, its uncertainty, or a condition.
- Prefer concrete descriptions of analytic choices over abstract nominalizations. For example, when factually accurate: "We used inverse probability weights based on measured baseline factors to reduce measured differences between treatment groups. We assessed balance after weighting." Do not claim that weighting made groups comparable unless the diagnostics support that statement.
- Remove filler, stacked hedges that add no meaning, and promotional adjectives. Preserve each hedge or qualifier that expresses uncertainty, scope, or an assumption.
- Use lists when they make several criteria or steps easier to scan. Do not turn a compact explanation into a list solely to meet a numerical threshold.

### Clinician register

- Preserve established clinical and statistical terms, including multi-word terms such as *acute decompensated heart failure*, *intention-to-treat population*, *Cox proportional hazards regression*, and *95% confidence interval*. Do not distort these terms to meet a noun-cluster limit.
- Use passive voice when the patient cohort, intervention, or outcome is the useful focus. Use active voice when it makes the analytic actor or choice clearer.
- Use tense consistently: past tense for study methods and findings, present tense for established facts, and present perfect where appropriate for prior literature.
- Do not explain familiar terms at length. Briefly define or explain a term when it is needed to understand the analysis or result and may be unfamiliar to the intended clinician audience. Ask or state an assumption if audience familiarity is uncertain and material.

### Inferential and terminology guardrails

- Use consistent labels for the same endpoint, exposure, population, and model. Keep distinct quantities distinct: risk, odds, rate, and hazard are not synonyms. Do not force one term where the source refers to different estimands or populations.
- Preserve the source's meaning, including population, outcome definition, denominator, comparison and reference groups, time horizon, units, effect measure and scale, covariate adjustment, missing-data and censoring approach, assumptions, uncertainty, and epistemic qualifiers. Do not invent missing details.
- Preserve confidence intervals and other uncertainty measures when supplied. Do not report a p value alone as the finding. Do not describe a non-significant result as evidence of equivalence or no effect. Distinguish statistical evidence from clinical importance.
- Match causal language to the design, estimand, and assumptions supported by the source. Adjustment alone does not establish causality. For observational results, do not convert an association into a causal claim.
- Keep important limitations, assumption violations, and analysis deviations visible when they affect interpretation. Do not bury them in an Appendix solely because they are technical.

## Safe Move and Fidelity Check

Before finalizing a rewrite or proposed move:

1. Compare the source and output for every substantive claim and qualifier. Mark each as **retained**, **moved**, or **omitted**. Explain any omission; do not silently drop content.
2. Check all values and their labels, including population and analysis sample, numerator and denominator, outcome, exposure or intervention, comparison group, time period, units, effect measure, estimate, uncertainty, and relevant covariates.
3. Verify that reported point estimates match the model parameterization (for example, specifying whether a hazard ratio from a time-varying model represents a specific time point, a period-specific effect, or an average over follow-up).
4. Check whether assumptions, missing-data or censoring handling, limitations, prespecification status, and deviations from the SAP remain clear where needed.
5. Check every pointer. Do not point to an SAP or Appendix unless the destination is identified or the pointer is explicitly marked as a proposed placeholder.
6. If essential source information is missing or a proposed move could change interpretation, stop and flag the issue instead of guessing.

Do not treat a terminology match as proof that the methods or results align. When SAP or Appendix text is supplied, compare the relevant definitions and report any substantive mismatch. If it is not supplied, state that cross-document alignment could not be checked.

## Process

1. Identify the audience, section, requested action, and any user-defined routing policy.
2. Read the passage for meaning before editing. Identify claims, quantities, scope limits, assumptions, and caveats.
3. Review potential locations only if requested or if the passage contains an obvious placement issue. Use the location roles above; treat unresolved rules as recommendations.
4. Rewrite or prepare moves according to the requested action. Keep report Methods and Results sufficient to understand the reported work and findings.
5. Run the Safe Move and Fidelity Check. Flag missing information and uncertainty rather than filling gaps.

## Output Format

Match the output to the requested action:

- **Rewrite only:** Provide the revised text. Add a brief `Review notes:` block only if a material ambiguity, missing detail, or placement concern needs the user's decision.
- **Review locations:** Provide the text or passage references, proposed location, rationale, and any information that would be lost or still needed in the report. Do not present a move as completed.
- **Recommend moves:** Provide `Report text to retain`, `SAP candidates`, and/or `Appendix candidates` as applicable. Include a rationale and any dependency on unavailable destination text.
- **Combined rewrite and move recommendation:** Provide the revised text followed by `Report text to retain`, `SAP candidates`, and/or `Appendix candidates` with rationales.
- **Prepare a move:** Provide `Revised report text`, destination-ready `Proposed SAP text` and/or `Proposed Appendix text`, and `Move record` with source content, destination, and rationale. Mark pointers to unavailable destinations as placeholders.
- **Fidelity check:** Include a concise `Retained / moved / omitted` summary and identify any unresolved risk to interpretation.
- **Terminology check:** When relevant source documents are supplied, report substantive definition or terminology mismatches. If they are not supplied, say the cross-document check was not possible.

On request ("show the diff", "rule table", or "explain changes"), provide a Markdown table with `Rule Applied`, `Original`, and `Revision`, followed by any applicable routing and fidelity blocks. Do not add a conversational preamble unless the user asks for discussion.
