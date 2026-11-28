# Team Member Thread Hand-off

Generate a migration summary for the new thread containing ONLY ground-truth artifacts:

1. **Project Metadata & State:**
   * **Chat Name:** Standardized chat label (e.g., `@SAR-1905-042-AE: Albert Einstein` or `@SAR-CONSULT: Charles Darwin`)
   * **Client Name:** Full client name
   * **Contracted Service & Tier:** Service level, tier, and explicit scope boundaries (e.g., `Multivariate BASIC`, max 10 variables, interaction terms excluded, custom extras added, discounts applied)
   * **Current Stage:** Active pipeline stage gate (`Stage 1` through `Stage 6`, or `Consultation`)
   * **Overall Status:** `Active` | `Completed` | `On Hold` | `Aborted`

2. **Locked Formula Registry:** Exact R model formulas, variable roles (Exposure, Outcome, Covariates), and label mappings from `00-setup.R`.

3. **Data ADS Summary:** Final column names, factor reference levels, missingness strategy, and explicit `drop_na()` rules. List of specific ADS required (Master ADS, Baseline, Primary, Secondaries, etc.)

4. **Active Stage Code State:** Clean, verified R code blocks up to the active script band (e.g., `10_data_prep.R` or `31_analysis_primary1_model.R`).

5. **Pending Stage Checklist Items:** Unchecked items remaining in the active stage checklist (`QC-Checklist-N`).

*Do not summarize past conversation history or rejected statistical attempts. Output only active code, formulas, scope parameters, and checklist states.*
