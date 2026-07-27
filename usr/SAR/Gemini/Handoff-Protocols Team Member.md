# Team Member Thread Hand-off

Generate a migration summary for the new thread containing ONLY ground-truth artifacts:

1. **Active Project Identifier & Stage:** Chat Name and current Stage Gate.
2. **Locked Formula Registry:** Exact R model formulas and variable mappings from `00_setup_global.R`.
3. **Data ADS Summary:** Final column names, factor reference levels, and explicit `drop_na()` rules.
4. **Active Stage Code State:** The clean, verified R code blocks up to the current script band.
5. **Pending Checklist Items:** Unchecked items from the active stage checklist (`QC-Checklist-N`).

*Do not summarize past conversation history or rejected statistical attempts. Output only active code, formulas, and checklist states.*
