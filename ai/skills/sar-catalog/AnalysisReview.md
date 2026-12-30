# Analysis Review Service

## Title

(I will) review your AI or draft statistical analysis for clinical research

## Packages

### BASIC
- Title: Plausibility & Methods Review
- Description: Design, assumptions, and results review with minimal R checks. Simplified Technical Report.
- $200 / 7d

### STANDARD
- Title: Code & Output Review
- Description: Upgrades BASIC: Read-only script and log review, Technical Report, and 60-min debrief call.
- $300 / 10d

### PREMIUM
- Title: Manuscript & Reviewer 2 Review
- Description: Upgrades STANDARD: Manuscript draft & Reviewer 2 triage, rebuild blueprint, Full Report + call.
- $450 / 14d

## Custom Extras (max 6)

Note: Fiverr forces all custom extras to start with "I will...", except for "Extra Fast Delivery" which is hard coded.
The mandatory "I will" prefix will be suppressed below, and only the field text will be shown here.

### Extra Fast Delivery ("I will deliver in .. for an extra ..")
- BASIC: disabled
- STANDARD: 7d / $150
- PREMIUM: 10d / $250

### Complexity Upgrade
- evaluate a complex study design (repeated measures, clustered or longitudinal data, multiple raters per case, or complex survey weights).
- $125 / +4d

### Additional Analysis
- review one additional statistical analysis or regression model beyond the scope of the base package (per extra ordered).
- $75 / +2d

### Live Debrief Call
- add a 60-minute Zoom debrief call to the BASIC package to walk through the report findings and discuss next steps.
- $100 / +2d

### Manuscript Check
- add a consistency check of your manuscript Methods and Results text against your supplied tables (already included in PREMIUM).
- $125 / +2d

## Description

**Used AI for your statistics, or drafted an analysis yourself, and want to know if you can trust it before Reviewer 2 sees it?**

Generating plausible tables and code is fast today. Knowing whether those numbers will survive peer review still takes a biostatistician.

Modern AI tools handle simple, textbook-clean analyses well. Where manuscripts break is silent design flaws: wrong clustering, small-sample separation, missing survey weights, or post-hoc framing. Agreeable tools work fast and rarely say no. You are renting my experience to keep your study honest.

How we work (written Technical Report in PDF/DOCX):

- BASIC: Review of study design, assumptions, and output tables with minimal R sanity checks.
- STANDARD: Adds read-only review of your R, Python, or SPSS/Stata script and logs, plus a 60-min debrief call.
- PREMIUM: Adds manuscript draft and Reviewer 2 comment triage, plus a prioritized rebuild plan.

This service evaluates validity and plausibility; it does not rerun full models.

*PS: If your draft needs a fresh R analysis, we can book it as a separate follow-on order with a returning-client bundle discount.*

## FAQs (always rendered as a single paragraph; max 10)

### Should I chat with you before placing an order?

Yes, please! I love seeing your research question and sample outputs before you order. That lets me confirm whether a review is worth your budget, point you to the right package, or send a Custom Offer if a fresh R analysis makes more sense.

### What is the deliverable for this service?

Every tier delivers a formal Technical Evaluation Report (PDF/DOCX) with a clear verdict (Go, Revise, or Rebuild), prioritized findings, and minimal R sanity checks. STANDARD and PREMIUM also include a 60-minute recorded Zoom debrief call.

### Will you rerun my models or verify that every number is exact?

No. This service evaluates methodological validity and output plausibility, not full replication. I run minimal R sanity checks (counts, missingness, separation, simple bounds), not full regressions. If your draft needs a fresh analysis, we book it separately.

### Can you review code written in Python, SPSS, Stata, or R?

I run my own sanity checks exclusively in R. In STANDARD and PREMIUM, I perform a read-only inspection of Python, SPSS, Stata, or R scripts to check model formulas, function calls, and parameter choices. I do not debug, execute, or edit non-R code.

### What if ChatGPT generated my tables without any script or raw logs?

Without code and raw software logs, no one can trace how individual numbers were computed. I can still check your tables and manuscript for obvious red flags in BASIC or PREMIUM, though a clean fresh R analysis is usually the faster and safer path.

### What if your review concludes my analysis is invalid and must be redone?

You are paying for an honest, independent verdict before peer review. The review order is fulfilled once the Technical Report documents what failed and why. If you then book a fresh analysis in my Univariate or Multivariate service, I offer a returning-client bundle discount.

### Can you review a draft I ran myself without using AI?

Yes! Pricing is based on the artifacts reviewed and study complexity, not on whether a person or an AI tool generated the draft. Whether you ran preliminary models in R or SPSS, or tried an AI assistant, you receive the same rigorous methodological check.

### Will you preserve inaccurate software claims or endorse questionable data?

No. I follow strict scientific integrity standards. I will not endorse fabricated data or preserve inaccurate software claims (such as listing SPSS when an AI chat generated the results). Any clean rebuild or revision must report the true software and methods used.

### Do you use AI tools in your own consulting workflow?

All sanity checks and statistical calculations run locally in deterministic R scripts, never inside an LLM. I may use commercial AI strictly for editorial wording or brainstorming, never on raw data. Written raw-data AI exclusion terms are available on request.

## Requirements

### How were the preliminary results you want reviewed generated?
(Required/Single choice)

- An AI tool generated the results directly in chat (no script or logs).
- An AI tool wrote and/or ran code (e.g., Python or R script available).
- I (or a colleague) ran the analysis in statistical software (e.g., R, SPSS, Stata, SAS).
- A mix of manual software work and AI assistance.

### What stage is your manuscript or project currently in?
(Required/Single choice)

- Draft stage (preparing for first submission or thesis defense).
- Post-submission revision (responding to Reviewer 2 / journal comments).
- Exploratory / internal review before writing the manuscript.

### What is the main research question, study design, and target journal or committee? (Please copy your study objectives verbatim if available.)
(Required/Free text)

### What are your primary and secondary outcomes, primary exposure, and key covariates? Please note any repeated measures, clustered data, multiple raters, or complex survey weights.
(Required/Free text)

### Please attach the results tables, summary outputs, and (if ordered in PREMIUM or Manuscript Check) your manuscript draft and reviewer comments.
(Required/Attachment)

### If you ordered STANDARD or PREMIUM, please attach the full analysis scripts (R, Python, SPSS, Stata) and raw console output logs, plus any statistical parameters specified.
(Optional/Attachment)

### Please attach your de-identified raw dataset (Excel/CSV) and data dictionary / codebook if available. Without raw data, minimal R sanity checks cannot be run and the review will rely strictly on supplied scripts and outputs.
(Optional/Attachment)

### Acknowledgement: I understand this service evaluates methodological validity and output plausibility (not full model refitting), and that the order is fulfilled even if the honest recommendation is to rebuild the analysis from scratch.
(Required/Single choice)

- Yes, I understand and agree.

## Internal notes: Scope

### Applies to all tiers

- Deliverable Track: `CONSULT-ONLY` (delivers a standalone non-SAR Technical Evaluation Report in PDF/DOCX; bypasses `FULL-PIPELINE` Stages 1 to 6 and `00-` to `99-` script scaffolding; verified via lightweight checks in `QC-Checklist-0-Consult-Only.md`).
- Coding boundary: Minimal R sanity checks only (sample N summation, missingness audit, separation/zero-cell screening, exact binomial or 2x2 plausibility bounds). Full dataset cleaning, regression refitting, and exact CI replication are strictly out of scope.
- Non-R code boundary: Read-only specification inspection only (model formulas, link functions, clustering/weight parameters, silent complete-case drops). Never execute, debug, or edit Python, SPSS, Stata, SAS, or GraphPad scripts.
- Pre-order integrity gate: Apply `SAR-INTEGRITY-v1` 5-point screen (N summation, coefficient-variable anchor, scale-population fit, p-value plausibility, design-data congruency). Route suspected fabricated/synthetic datasets or clients demanding preservation of false software claims directly to `@SAR-DROP`.
- Follow-on conversion rule: Any fresh R re-analysis ships as a **separate `FULL-PIPELINE` order** under `Uni` or `Multi` (preserving the Mandatory Order Requirements Gate in `#270`). Returning-client bundle discount guideline: 30% to 40% baseline margin (up to 50% in exceptional cases based on client behavior, never advertised as an automatic flat rate).
- Silent orders bypassing complexity scoping: Handle via `Complexity Upgrade` custom extra top-up or scoped down-shift before starting work.

### BASIC ($200 / 7d)

- Baseline complexity: Single-level or standard multivariable analysis (equivalent to `Uni` or `Multi BASIC/STANDARD`, excluding complex surveys and repeated/clustered structures unless `Complexity Upgrade` is added); covers 1 primary analysis + baseline/descriptive tables (additional models billed via `Additional Analysis`).
- Artifacts reviewed: Study objectives, design summary, results tables/outputs, and optional raw data + codebook for minimal R sanity checks.
- Exclusions: No script/code review, no full manuscript draft review, no live debrief call (available via `Live Debrief Call` extra).
- Deliverable: Simplified Technical Evaluation Report (Go / Revise / Rebuild verdict + prioritized findings).

### STANDARD ($300 / 10d)

- Upgrades BASIC with read-only inspection of supplied scripts (R, Python, SPSS, Stata) and raw console logs, checking specification adequacy and console-to-table parity.
- Includes 60-minute recorded Zoom debrief call at delivery.
- Exclusions: Full manuscript draft check (available via `Manuscript Check` extra) and Reviewer 2 comment triage.

### PREMIUM ($450 / 14d)

- Upgrades STANDARD with full manuscript draft review (Methods and Results text-vs-table consistency), Reviewer 2 statistical comment triage, and a prioritized variable-dictionary + modeling blueprint bridging to a fresh R rebuild.
- Includes 60-minute recorded Zoom debrief call at delivery.
- Guardrail: Extreme post-submission disasters (e.g., 100+ reviewer comments or severe integrity conflicts like Arianna Grilli) require bespoke custom scoping or `@SAR-DROP`, not a stock PREMIUM checkout.

### Custom Extras calibration

- `Complexity Upgrade` ($125 / +4d, tunable $100 to $150): Adds `Multi PREMIUM` design structures (LMM/GLMM, GEE, crossed MRMC, longitudinal repeated measures) and complex survey designs (e.g., NEISS, NHANES, BRFSS).
- `Additional Analysis` ($75 / +2d): Per extra distinct analysis/model slot (`#228`).
- `Manuscript Check` ($125 / +2d): Anchored directly to `Methods` `Project Review` extra.
