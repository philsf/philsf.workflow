# Biostatistics & Clinical Epidemiology Consultancy: Operational & AI Workflow Architecture

## 1. Business & Architectural Philosophy

This consulting practice operates as a hybrid human-AI system built on the UNIX philosophy: small, single-purpose deterministic tools and specialized AI roles connected through standardized text contracts.

1. **Deterministic Local Engine (`philsf.workflow`):** A Bash automation suite, standardized RMarkdown document templates, and a modular numbered R script pipeline execute repository setup, multi-remote synchronization, data processing, statistical modeling, and publication-grade document rendering.
2. **Modular AI Copilot Suite (`ai/skills/`):** Nine vendor-neutral Agent Skills decompose commercial, analytical, governance, quality-control, and portfolio-management duties into isolated, non-overlapping responsibilities:
   - **Four Core Operational Roles:** Portfolio Operations Manager (`sar-ops`), Commercial Project Manager (`sar-pm`), Biostatistical Analyst (`sar-analyst`), and Adversarial Quality Reviewer (`sar-qc`).
   - **Two Governance & Protocol Bridges:** Stage-Gate Governor (`sar-stage`) and Quality Control Handoff Builder (`sar-qc-prompt`).
   - **Three Declarative Knowledge Layers:** Workflow Core & Inter-Agent Bridges (`sar-core`), Service Catalog (`sar-catalog`), and Fiverr Acquisition Channel Rules (`sar-acq-fiverr`).
3. **Human Authorship & Final Authority:** The Principal Biostatistician authors all Statistical Analysis Plans (SAPs), Statistical Analysis Reports (SARs), and primary R scripts directly, using the AI suite for scoping, pipeline mapping, collaborative debugging, stage-gate verification, and adversarial red-team review.

### Canonical Identifiers & Deliverable Versioning

Every commercial and internal engagement follows a strict naming taxonomy defined in `sar-core`:

- **Project ID:** `SAR-YYYY-NNN`
- **Client ID:** `SAR-YYYY-NNN-XX` (where `XX` denotes the client's two-letter initials)
- **Internal Study ID:** `SAR-YYYY-NNN-STUDY` (exempt from commercial SLAs)
- **Deliverable File Naming:** `[TYPE]-YYYY-NNN-XX-v[NN].pdf` (for example, `SAP-1905-042-AE-v05.pdf` or `SAR-1905-042-AE-v02.pdf`)

---

## 2. Chat Workspace Topology: The Four Operational AI Threads

To prevent context pollution and role drift, the chat workspace mirrors the project lifecycle across dedicated threads governed by `sar-core`:

| Thread Role | Thread Naming Convention | Primary AI Skills | Operational Purpose |
| :--- | :--- | :--- | :--- |
| **1. Pre-Sale & Commercial PM** | `@SAR-PROP: [Client Name]` -> `@SAR-CONSULT: [Client Name] (PM)` -> `@SAR-YYYY-NNN-XX: PM` | `sar-pm` (loads `sar-core`, `sar-catalog`, `sar-acq-fiverr`) | Lead triage, service matching, client negotiation, custom offer calculation, `Scope Lock` versioning, mid-project `Scope Amendment Request` pricing, and archival (`@SAR-LOST` or `@SAR-DROP`). |
| **2. Active Execution** | `@SAR-CONSULT: [Client Name]` or `@SAR-YYYY-NNN-XX: [Client Name]` | `sar-analyst`, `sar-stage`, `sar-qc-prompt` | Translating locked scopes into the R script pipeline, methodological planning, collaborative R/SAP/SAR review, stage-gate verification, scope-creep escalation, and QC handoff prompt packaging. |
| **3. Adversarial Quality Control** | `@SAR-YYYY-NNN-XX: QC` or `@SAR-CONSULT: [Client Name] (QC)` | `sar-qc` (manual activation only) or External LLM | Isolated red-team auditing (`Scientific QC`, `Code QC`, `Admin QC`) against contracted scope boundaries without conversational bias from execution. |
| **4. Portfolio Operations** | `@SAR-STRATEGY: [Label]` | `sar-ops` (loads `sar-core`; conditional `sar-catalog`, `sar-acq-fiverr`) | Cross-project capacity tracking, SLA drop-date alarms, blocker detection, thread hygiene audits, and internal backlog prioritization (`@SAR-INFRA`, `@SAR-LEARN`, `-STUDY`). |

### Thread Lifecycle Progression

1. **Lead Intake:** Every prospect begins in `@SAR-PROP: [Client Name]`. Unaccepted or stalled leads archive to `@SAR-LOST: [Client Name]`; out-of-domain, budget-incompatible, or academic-dishonesty inquiries archive to `@SAR-DROP: [Client Name]`.
2. **Consultation Conversion:** If the client books an initial consultation, the proposal thread renames to `@SAR-CONSULT: [Client Name] (PM)` and spawns `@SAR-CONSULT: [Client Name]` (plus `@SAR-CONSULT: [Client Name] (QC)` only if a formal written technical review PDF is delivered).
3. **Full-Pipeline Conversion:** Once a full analysis or SAP engagement is accepted and assigned a Client ID (`SAR-YYYY-NNN-XX`), `@SAR-PROP` (or `@SAR-CONSULT: [Client Name] (PM)`) renames to `@SAR-YYYY-NNN-XX: PM`, and two peer threads are instantiated: `@SAR-YYYY-NNN-XX: [Client Name]` for execution and `@SAR-YYYY-NNN-XX: QC` for adversarial review.

---

## 3. Client Acquisition, Triage & Negotiation

### Channel Segmentation

- **Fiverr Pro (`Acquisition Source: Fiverr`):** Governed by `sar-acq-fiverr`. All client-facing messages, custom offer descriptions, and delivery notes must be formatted in strict plain ASCII (flush-left text, straight quotes and hyphens, no Markdown rendering), respect platform character caps (`2,500` characters for chat messages; `1,500` characters for custom offers), use the `{username}` placeholder until the client's real name is shared, and account for Fiverr's 20% platform service fee (`Net Revenue = Gross Revenue * 0.80`).
- **Direct Clients (`Acquisition Source: Direct`):** Governed by standard professional correspondence without platform character caps, Fiverr links, or marketplace constraints, paired with a standard Service Agreement and Non-Disclosure Agreement (NDA).

### Intake Triage & Communication Voice

When an inquiry arrives in `@SAR-PROP`, `sar-pm` executes a structured intake triage:

1. **Domain & Academic Integrity Gate:** Confirms fit within medical statistics and clinical epidemiology. Requests to complete graded student homework or university assignments are declined immediately under academic integrity policy, offering introductory tutoring services where appropriate.
2. **Professor-Style Communication Register:** All client-facing prose adopts a warm, pedagogical tone modeled on a graduate-level biostatistics seminar. Concepts are explained clearly without dumping abstract mathematical theory, marketing fluff, or corporate slang, substituting accessible terminology (such as "analyses" instead of "models", "estimates" instead of "coefficients", and "confounders" instead of "covariates") while preserving exact technical specifications in internal scope fields.
3. **Consultation Funnel:** For complex or under-specified studies, `sar-pm` pitches an initial Zoom consultation (either paid standalone or rebated against a follow-on full analysis order). On Fiverr, external calendar links coordinate timezone availability while the actual meeting runs via Fiverr's integrated Zoom tool within a 7-calendar-day booking window so the recording is archived automatically.
4. **Silent-Order Normalization:** If a client places a direct order without prior chat, `sar-pm` audits submitted files against the service's `Requirements` checklist in `sar-catalog` and requests any missing study objectives, data dictionaries, or raw datasets before work begins.

---

## 4. Service Catalog & Proposal Formulation (`Scope Lock`)

### Service Architecture (`sar-catalog`)

`sar-catalog` defines flagship and specialized services across three tiers (`BASIC`, `STANDARD`, `PREMIUM`), paired with standardized `Custom Extras`:

1. **Methods Service (Study Design & Statistical Analysis Plans):**
   - `BASIC`: Consultation call over Zoom to define objectives, structure, and analytical approach (`$100 / 7d`).
   - `STANDARD`: Consultation call plus a **Simplified SAP** (`$200 / 14d`).
   - `PREMIUM`: Consultation call plus a **Full SAP** with textbook-level technical depth for high-impact journals or regulatory protocols (`$450 / 21d`).
   - *Custom Extras:* Extra Fast Delivery, Project Review (`$125 / +2d`), Statistical Power / Sample Size calculation (`$200 / +7d`).
2. **Univariate Service (Descriptive Statistics & Group Comparisons):**
   - `BASIC`: Up to 5 analyses (`t`-test, Mann-Whitney, Fisher/Chi-square, Pearson/Spearman) plus a **Simplified Report** (`$200 / 7d`).
   - `STANDARD`: Upgrades `BASIC` to up to 10 analyses, adding one-way ANOVA with post-hoc tests and diagnostic accuracy (sensitivity, specificity, ROC/AUC) (`$300 / 14d`).
   - `PREMIUM`: Upgrades `STANDARD` with unadjusted survival analysis (Kaplan-Meier curves and log-rank tests) (`$450 / 21d`).
   - *Custom Extras:* Extra Fast Delivery, Extra Analyses, Extra Figures+Graphs, Expand Report to Full Report (`$100 / 7d`), Simplified SAP (`$200 / 14d`).
3. **Multivariate Service (Adjusted Regression & Complex Modeling):**
   - `BASIC`: Crude and adjusted regression models (linear, logistic, Poisson, negative binomial, Cox proportional hazards) up to 4 analyses and 10 variables, essential diagnostics, and a **Simplified Report** (`$300 / 21d`).
   - `STANDARD`: Upgrades `BASIC` with effect modification (interactions), complex survey weights (`survey` package), leverage/influence outlier screening, and standard anomaly fixes (`$450 / 21d`).
   - `PREMIUM`: Upgrades `STANDARD` with longitudinal repeated-measures and hierarchical models (`LMM`/`GLMM`) (`$800 / 30d`).
   - *Custom Extras:* Extra Fast Delivery, Extra Factors, Extra Figures+Graphs, Extra Analysis (`$50 / 4d`), Expand Report to Full Report (`$100 / 7d`), Simplified SAP (`$200 / 14d`).
4. **Wider Catalog Services (Available for Direct Match or Baseline Pricing):**
   - **Sample Size Service:** `BASIC` MCID Zoom consultation (`$150 / 7d`), `STANDARD` primary sample size calculation (`$200 / 7d`), `PREMIUM` sample size for up to 3 analyses with sensitivity grids (`$500 / 14d`).
   - **Data Instrument (e-CRF) Service:** `BASIC` Google Forms build up to 20 fields (`$150 / 7d`), `STANDARD` Epi Info build with skip logic/validation up to 40 fields (`$300 / 14d`), `PREMIUM` longitudinal/cohort e-CRF with data linkage planning up to 60 fields (`$500 / 21d`).

### Contractual Vocabulary & Channel Gating

- **Binding Slot Semantics:** Capacity slots count **analyses** rather than variables or outcomes. Running two distinct statistical models or subgroup analyses on the same clinical endpoint consumes two analysis slots; "outcome" is reserved strictly for clinical endpoints in scientific specifications.
- **Simplified vs. Full Deliverables:** `Simplified` documents are the baseline deliverable across analysis services; `Full` SAPs (`Methods PREMIUM`) and `Full` SARs (`Expand Report` custom extra) are explicit scope upgrades.
- **Storefront Alignment:** For Fiverr clients, `sar-pm` and `sar-qc-prompt` enforce commitments stated in published storefront `Description` and `FAQs` (such as omitting p-values in baseline Table 1 per STROBE/CONSORT and including a closing walkthrough call). For Direct clients, `sar-catalog` serves as a pricing and capability baseline while the signed `Scope Lock` governs final terms.

### The Scope Lock Lifecycle (`scope-lock-template.md`)

`sar-pm` manages every engagement through a single two-part contract artifact stored in `sar-core`:

1. **`Status: PROPOSED`:** `sar-pm` drafts **Part II: Formal Proposal & Scope Agreement (`v[N]`)**, specifying target venue, study design, research question, primary/secondary/exploratory objectives, exposure, outcomes, adjustment variables, scoped statistical methodology, explicit exclusions, portfolio release policy, `Catalog Baseline`, itemized `Scope expansion` extras, `Discounts`, and `Final Quoted Price`.
2. **`Status: LOCKED (Pending Data Intake)`:** Used when a client accepts an offer prior to delivering raw datasets or codebooks; commercial terms lock immediately while missing scientific fields are marked `TBD (Waiting for client to provide)` and backfilled upon file receipt.
3. **`Status: LOCKED`:** Upon client confirmation or order checkout, `sar-pm` populates **Part I: Internal Execution & Project Meta-Data** (Project/Chat ID, `Deliverable Track`, `Service & Tier`, `Deliverable Language`, `Start Date`, `Hard Drop Date`, `Acceptance Record`, and `Observations`), merges Part I and Part II, and hands the locked document to the Execution thread.

---

## 5. Project Lifecycle: Deliverable Tracks & Stage Gates

Governance is enforced by `sar-stage` using declarative rules from `sar-core` and dynamic stage checklists.

### Track A: `CONSULT-ONLY` (`QC-Checklist-0-Consult-Only.md`)

Used for live methodological consultations, MCID sessions, and standalone written technical reviews. Bypasses Git repository creation, `00-` to `99-` R script scaffolding, and formal SAP drafting:

1. **Pre-Call Sanity Check:** Verify `Scope Lock` (`Deliverable Track: CONSULT-ONLY`), inspect client-supplied protocols/drafts/datasets for domain fit and readability, and prepare the session agenda and diagnostic questions.
2. **Live Consultation & Synthesis:** Conduct the session against locked objectives, draft the post-call summary or written technical review, and route any formal written review PDF through `sar-qc` (`Admin QC` / `Scientific QC`) before release.
3. **Delivery & Conversion Routing:** Deliver the recording and summary/PDF on the platform, route any follow-on full-pipeline quote to `@SAR-CONSULT: [Client Name] (PM)`, back up written deliverables to Google Drive, and update the financial ledger.

### Track B: `FULL-PIPELINE` (Stages 1 to 6)

Used for contracted `Methods` (SAP), `Uni`, `Multi`, and custom multi-stage engagements:

- **Stage 1: Project Setup (`QC-Checklist-1-Project-Setup.md`)**
  - Initialize the local Git repository and remotes (`SAR-new`, `SAR-remote-set`), verify client metadata (person, place, year), align provisional title and objectives with the locked proposal, and configure GitHub repository visibility (`Public` vs. `Private`) to match the `Portfolio Release Policy`.
- **Stage 2: Scripts Setup (`QC-Checklist-2-Scripts-Setup.md`)**
  - Inspect raw input files prior to constructing the Master Analysis Dataset (`ADS`), build a mock `ADS` if table shells are scoped for Stage 3, set `options(workflow.language)` (`EN` or `PT`), adapt numbered script bands (`3x-` through `7x-`), and register per-endpoint variable types, models, `exponentiate` flags, formulae, and labels inside the centralized `00-` `options()` framework.
- **Stage 3: Statistical Analysis Plan (`QC-Checklist-3-SAP.md`, when contracted)**
  - Draft the Simplified or Full SAP (if no SAP is contracted, document methods directly in the SAR body and advance from Stage 2 to Stage 4).
  - Verify explicit sections for primary, secondary, and exploratory analyses; variable mapping (exposure, outcomes, adjustment variables); missingness strategy (complete case vs. imputation); interaction terms; Plan B contingencies for assumption violations; sample size/precision justification; selection/information bias notes; theoretical/DAG vs. data-driven confounder rationale; and table shells.
  - Complete Internal Scientific QC, External Scientific QC, Admin QC, and DOCX/PDF release checks (date lock, version style, `DRAFT` watermark removal, TOC/link validation).
- **Stage 4: Analysis (`QC-Checklist-4-Analysis.md`)**
  - Verify `ADS` completeness (`drop_na()` scope) and explicit factor reference levels matching the SAP.
  - Execute models with explicit `exponentiate` flags, run `check_model()` and tier-specific diagnostics (normality, homoscedasticity, VIF, dispersion, Hosmer-Lemeshow/calibration, Schoenfeld residuals, ICC, outlier screening), and cache model metrics.
  - Render publication-ready tables and PNG figures pulling centralized labels, accurate `N` counts, `"Adjusted for"` footnotes, abbreviation definitions, and 1-2-3 numeric precision.
- **Stage 5: Statistical Analysis Report (`QC-Checklist-5-SAR.md`)**
  - Compile the Simplified or Full SAR aligned with the SAP (title, objective, context, data and methods, protocol deviations, objective-by-objective results, and conclusions answering the primary objective).
  - Complete Internal Scientific QC, External Scientific QC, Admin QC (verifying text-to-table numerical harmony), and DOCX/PDF release checks.
- **Stage 6: Project Close-out (`QC-Checklist-6-Project-Close-out.md`)**
  - Update the GitHub project `README.md`, generate the `Portfolio_en.md` / `Portfolio_pt.md` entry respecting confidentiality rules, export the entry to the `github.io` portfolio site, back up final SAP/SAR PDFs to Google Drive, and update the financial ledger.

---

## 6. Local Implementation: Repository Automation & R Pipeline

### Bash Automation Suite (`philsf.workflow/bin/`)

Local project lifecycle management is automated via Bash utilities installed to `$HOME`:

- **Project Scaffolding:** `SAR-new` creates a standardized project directory (`SAR-basedirs`), populates language-specific RMarkdown templates, style reference `.docx` files, and stock R scripts (`SAR-basefiles`), and initializes version control (`SAR-init`).
- **Remote & Multi-Media Synchronization:** `SAR-remote-set`, `SAR-remote-set-github`, and `SAR-remote-set-all` configure Git remotes across GitHub, local network drives, and portable USB media, while `SAR-sync` and `SAR-sync-all` synchronize all remotes in a single command.
- **Maintenance:** `SAR-rename` updates repository identifiers cleanly, `SAR-remote-rename` updates remote paths, and `SAR-skills-build` packages undated source files from `ai/skills/` and `usr/SAR/` into date-suffixed skill bundles in `ai/dist/` for cloud registry synchronization.

### Modular R Script Pipeline (`usr/SAR/scripts/`)

Every `FULL-PIPELINE` project uses a numbered, hyphen-prefixed R script pipeline designed to minimize Stage 2 manual file editing:

- **`00-` Setup & Scope Registry:** `00-setup-global.R` loads core packages (`tidyverse`, `gtsummary`, `ggplot2`, `emmeans`), sets `options(workflow.language)`, and defines the centralized `options()` per-endpoint configuration (variable types, model families, `exponentiate` flags, formulae, and human-readable labels), alongside `01-data-mock.R`, `05-sample-size-calculation.R`, and `06-output-table-shells.R`.
- **`10-` Data Preparation:** `10-data-prep.R` (cleaning, recoding, factor reference levels) and `15-imputation.R` (multiple imputation when contracted).
- **`20-` Baseline Population:** `20-data-baseline-ads.R`, `21-output-baseline-table.R` (STROBE/CONSORT descriptive Table 1 strictly without p-values), and `22-output-baseline-plot.R`.
- **`3x-` to `7x-` Analytical Bands:**
  - `3x-`: Primary analyses (supporting up to 10 endpoints/analyses, univariate comparisons, and sensitivity checks).
  - `4x-` & `5x-`: Secondary analysis bands 1 and 2 (up to 10 analyses each).
  - `6x-`: Exploratory analyses (up to 10 analyses).
  - `7x-`: Reserved clean for project-specific custom expansions.
- **`90-` Aggregation & Orchestration:** `90-outputs-tables.R`, `91-outputs-plots.R`, `95-cache-results.R`, `96-load-cached-results.R`, and `99-full-analysis-run.R`.

### Statistical & Reporting Standards

- **Standard Visual & Tabular Layout:** Reports present descriptive Table 1 and Figure 1 (outcome by exposure), primary adjusted/crude Table 2 (suppressing adjustment covariates into footnotes) and Figure 2 (marginal effects via `emmeans`), plus Appendix full model tables, diagnostic summaries, and an Age-by-Sex distribution figure.
- **1-2-3 Default Reporting Precision:** All R outputs, tables, and narrative text enforce 1 decimal place for percentages, 2 decimal places for effect estimates and confidence intervals (with 2 decimals as the general numeric fallback), and 3 decimal places for p-values.
- **Mid-Project Scope Control (`Scope Amendment Request`):** When `sar-analyst` detects an uncontracted endpoint, extra analysis slot, or data pathology requiring a higher service tier (such as singular fits requiring `LMM`/`GLMM` or missingness requiring imputation), execution halts (`BLOCKED`). `sar-analyst` emits a `Scope Amendment Request` (specifying the triggering event, contracted baseline, required tier upgrade or custom extra, and an in-scope Plan B fallback) for `sar-pm` to price and re-lock as `Scope Lock v[N+1]`.

---

## 7. Multi-Layered Quality Verification

Quality assurance combines sequential stage gates with isolated adversarial red-teaming:

1. **Layer 1: Stage-Gate Readiness Audits (`sar-stage`):** At each stage transition, `sar-stage` audits completed work against `QC-Checklist-0` through `QC-Checklist-6`, blocking progression until every mandatory prerequisite is satisfied.
2. **Layer 2: Context-Calibrated QC Handoff (`sar-qc-prompt`):** When a SAP, script suite, or SAR reaches maturity, the Principal Biostatistician invokes `sar-qc-prompt` in the Execution thread. `sar-qc-prompt` extracts the `Scope Lock` parameters and `sar-catalog` tier boundaries into a single copy-pasteable prompt block containing `[GOAL & ARTIFACT INTAKE]`, `[COMMERCIAL BOUNDARIES & DELIVERABLE TIER]`, `[PROJECT & METHODOLOGICAL CONTEXT]`, and `[AUDIT RULES & SEVERITY SCALE]`.
3. **Layer 3: Adversarial Red-Teaming (`sar-qc`):** Invoked strictly manually in `@SAR-YYYY-NNN-XX: QC` (or executed by an external LLM using the embedded rules from `sar-qc-prompt`), `sar-qc` treats the artifact as a hypothesis to be falsified across three independent modules:
   - **`Scientific QC`:** Bias detection (confounding, selection, information, immortal time, reverse causality), STROBE/CONSORT adherence, model assumptions, sample size/precision logic, and causal claim discipline.
   - **`Code QC`:** Reproducibility, data leakage, silent `NA` propagation, factor level ordering, join cardinality, tidyverse idioms, and script-to-formula alignment.
   - **`Admin QC`:** Spelling, grammar, first-use abbreviation definitions, table/figure cross-references, text-to-data numerical consistency, and formatting compliance.
   - **Verdict & Severity Scale:** Every finding is classified as `Critical` (invalidates conclusions; blocks release), `Major` (must-fix peer-review or pipeline defect), or `Minor` (optional polish), yielding an explicit round verdict of `PASS`, `CONDITIONAL PASS`, or `BLOCKED` alongside concrete remediation patches.

---

## 8. Delivery, Close-Out & Portfolio Submission

1. **Client Delivery & Walkthrough ("Grand Finale"):** Following final `QC` clearance and PDF rendering (`[TYPE]-YYYY-NNN-XX-v[NN].pdf`), the deliverable is submitted on the platform or via email alongside a closing walkthrough call to review findings and clinical interpretation. For consultation orders, `sar-pm` transitions the client into a follow-on full-pipeline custom offer when applicable.
2. **Confidentiality-Controlled Portfolio Publication (`Portfolio_en.md` / `Portfolio_pt.md`):** During Stage 6 close-out, `sar-stage` inspects the `Portfolio Release Policy` locked in the `Scope Lock` and formats the portfolio entry accordingly:
   - **Public Full Entry:** Publishes metadata, study summary, and direct links to the versioned SAP/SAR PDFs.
   - **Delayed PDF Release:** Publishes the metadata page immediately while suppressing PDF links until the client's embargo date or manuscript publication.
   - **Redacted PDF:** Publishes a sanitized PDF with sensitive identifiers or proprietary details removed.
   - **Confidential (Metadata-Only):** Publishes only the anonymized project title, year, study design, and analytical techniques with all document links suppressed.
   - **Structured Retrieval Taxonomy:** Portfolio entries classify engagements by statistical technique (`LM`, `GLM`, `LMM`, `GLMM`, `Cox`, `KM`, `Poisson`), effect measure (`OR`, `RR`, `IRR`, `ARR`, clinical scores), study design, and document tier (`Simplified` vs. `Full` SAP/SAR) so `sar-pm` can rapidly surface relevant samples during future prospect negotiations.
3. **Archival & Portfolio Ledger Reconciliation:** Final PDFs are archived to Google Drive, the financial ledger is updated, and `sar-stage` emits a final `Operations Manager Status Update` (`Overall Status: Completed`) for `sar-ops` to archive the thread in `@SAR-STRATEGY`.

---

## 9. End-to-End Workflow Matrix

| Lifecycle Phase | Active Thread | Principal Biostatistician Action | Local Tooling (`philsf.workflow`) | Active AI Skill(s) & Role |
| :--- | :--- | :--- | :--- | :--- |
| **1. Lead Intake & Scoping** | `@SAR-PROP: [Name]` | Reviews prospect message/files; approves custom pricing or consultation pitch. | Portfolio sample links | `sar-pm` (+ `sar-catalog`, `sar-acq-fiverr`, `sar-core`): Triage, reply drafting, `Scope Lock` (`PROPOSED` -> `LOCKED`). |
| **2. Consult Execution** | `@SAR-CONSULT: [Name]` | Conducts Zoom session; writes any formal technical review. | Integrated Zoom / Drive backup | `sar-analyst` + `sar-stage` (`QC-Checklist-0`): Agenda prep, post-call synthesis, gate check. |
| **3. Repo & Script Setup** | `@SAR-YYYY-NNN-XX: [Name]` | Runs `SAR-new`, configures remotes, populates `00-` `options()` registry. | `SAR-new`, `SAR-remote-set`, `00-setup-global.R` | `sar-analyst` + `sar-stage` (`QC-Checklist-1`, `2`): Maps `Scope Lock` to `00-` to `99-` pipeline. |
| **4. SAP Authoring** | `@SAR-YYYY-NNN-XX: [Name]` | Drafts Simplified or Full SAP in RMarkdown and renders DOCX/PDF. | `SAP_OBS_*.Rmd`, `style_SAP_*.docx` | `sar-analyst` + `sar-stage` (`QC-Checklist-3`): Method/tier alignment, STROBE/CONSORT review. |
| **5. Statistical Execution** | `@SAR-YYYY-NNN-XX: [Name]` | Writes/runs modular R scripts; resolves diagnostics and anomalies. | `10-` through `99-` R scripts, `SAR-sync` | `sar-analyst` + `sar-stage` (`QC-Checklist-4`): Debugging, diagnostic verification, `Scope Amendment Request` if needed. |
| **6. SAR Authoring** | `@SAR-YYYY-NNN-XX: [Name]` | Drafts Simplified or Full SAR integrating tables, figures, and clinical narrative. | `SAR_*.Rmd`, `style_SAR_*.docx` | `sar-analyst` + `sar-stage` (`QC-Checklist-5`): Result interpretation, text-to-data harmony. |
| **7. Adversarial QC** | `@SAR-YYYY-NNN-XX: QC` | Triggers `sar-qc-prompt`, pastes handoff into QC thread, fixes `Critical`/`Major` items. | Drive folder or ZIP archive | `sar-qc-prompt` (builds handoff) -> `sar-qc` (manual red-team audit: `Scientific`, `Code`, `Admin`). |
| **8. Delivery & Close-out** | `@SAR-YYYY-NNN-XX: [Name]` | Delivers final PDF, holds walkthrough call, commits portfolio & ledger updates. | `Portfolio_*.md`, GitHub, Drive backup | `sar-stage` (`QC-Checklist-6`): Generates `Portfolio` entry and final `Operations Manager Status Update`. |
| **9. Portfolio Ops** | `@SAR-STRATEGY: [Label]` | Pastes dashboard exports or status updates; prioritizes weekly schedule. | Tracker export / GitHub issues | `sar-ops` (+ `sar-core`): SLA alarms, capacity balancing, thread hygiene, backlog triage. |
