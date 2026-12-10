# Univariate Service

## Title

(I will) do descriptive statistics and comparisons for your clinical research project

## Packages

### BASIC
- Title: 5 variables + Simplified Report
- Description: Group comparisons in cross-sectional data + Simplified Report
- $200 / 7d

### STANDARD
- Title: BASIC + 10 variables
- Description: Upgrades BASIC with up to 10 group comparisons
- $300 / 14d

### PREMIUM
- Title: STANDARD + Survival Analysis
- Description: Upgrades STANDARD with Kaplan-Meier plots and group comparisons in time-to-event data
- $450 / 21d

## Custom Extras (max 6)

Note: Fiverr forces all custom extras to start with "I will...", except for "Extra Fast Delivery" which is hard coded.
The mandatory "I will" prefix will be suppressed below, and only the field text will be shown here.

### Extra Fast Delivery ("I will deliver in .. for an extra ..")
- BASIC 3d / $50
- STANDARD 7d / $100
- PREMIUM 10d / $150

### Extra Variables
- include 2 extra variables, per extra ordered.
- $25 / 1d

### Extra Figures+Graphs
- create 1 custom figure beyond standard order plots, per extra ordered
- $25 / 1d

### Expand Report
- upgrade the Simplified Report to a Full Report, see FAQ for more details.
- $100 / 7d

### Simplified SAP
- develop a Statistical Analysis Plan. See Methods service for more details.
- $200 / 14d

<!-- ### Reproducible code -->
<!-- - provide the reproducible R scripts in the deliverable. -->
<!-- - $100 / 3d -->

## Description

**Need to know if your study results are more than just noise? Wondering if the difference between your groups is statistically significant?**

Every breakthrough starts with a solid foundation.
This service focuses on the fundamental building blocks of medical statistics: comparing groups, assessing correlations, and describing your study population with professional clarity.

What we'll build together:

- Publication-Ready Tables: Formatted to medical journal standards.
- Clear Interpretation: A report in plain language ready for your manuscript or thesis.
- The "Grand Finale": Every delivery includes a call to walk through the results. I want you 100% confident explaining these findings to your committee or peers.

Our tools for that:

- Student's t-test (paired / unpaired)
- Difference in proportions test (unpaired)
- Chi-square test of independence or Fisher's exact test (unpaired)
- McNemar test of proportions (paired)
- One-way ANOVA + post-hoc tests
- Standardized effect size: Cohen's D and h
- Odds ratios (OR)
- Risk ratios (RR)
- Kaplan-Meier + log-rank tests

*PS: I offer progressive discounts for bundling services so I can assist you with all phases (Study Design, e-CRF setup, and Final Analysis).*

## FAQs (always rendered as a single paragraph; max 10)

### Should I chat with you before placing an order?

I would be delighted to chat with you before taking your order!
Whenever possible I like to present past work from my portfolio.
I can then direct you to a stock package or I can provide a Custom Offer that fits your exact needs and budget.

### What is the deliverable for this service?

All reports start describing the STUDY POPULATION, with Table 1 and Figure 1 ("Outcome").
The PRIMARY ANALYSIS includes Table 2 and Fig. 2 ("Effects"), with an "Age by Sex" Fig. in the Appendix.
Per STROBE/CONSORT guidelines, Table 1 does not include p-values to avoid misleading interpretations.

### What is the difference between the Simplified Report and the Full Report?

The SIMPLIFIED REPORT mimics a journal paper: significant results are highlighted and described, with technical information in parentheses (estimate, 95% CI and p-value).
The FULL REPORT expands that with a deeper interpretation, connecting the dots between data and its clinical relevance.

### Will you do the job in SPSS/Stata/SAS/Graphpad/etc?

Probably not, since I use R for all my work.
By specializing in one tool I can focus on providing high-quality content, written clearly and understandably, with professional-looking tables and figures.
The Final Report is delivered in DOCX/PDF with content ready to copy to your document.

### I need you to use a particular set of methods

I will give you my methodological recommendations, based on professional and teaching experience in the field, while also observing international reporting guidelines (like STROBE and CONSORT).
You can consider my advice and still feel free to reject it.

I will deliver whatever we agree upon.

### Are ANOVA and Survival Analysis within the scope of this service?

Tough question, it depends on complexity.
I will do one-way ANOVA and Kaplan-Meier plots in my Univariate Analysis service.
Two-way or Factorial ANOVA and Survival Analysis adjusting for confounders (age, sex, comorbidities) will require the Multivariate Analysis service.

### Will you do p-value adjustments for multiple comparisons?

Doing solid research is hard, and a large enough study sample is even harder to acquire.
Even though this is not usual practice in the biomedical research literature, I strongly recommend it.

No extra fee will be charged for doing solid research, but the time for delivery might need adjustment.

<!-- ### Will you check assumptions like normality and switch methods? -->

<!-- I understand you are used to the simple "normality test -> t-test OR non-parametric test" framework, but scientific rigor is rarely that simple. -->
<!-- I will check all assumptions, including diagnostic and residual checks where relevant. -->
<!-- I will use the most appropriate method for your objective based on international Best Practices and Real-World data constraints. -->

<!-- ### I need my p-values to be significant -->
<!-- I would love to please all my clients, but unfortunately there are no guarantees in science, as in life. -->

<!-- What I can assure you, though, is that your results will be accurate and follow your study protocol. -->

## Requirements

### Have you completed the Methods Consultation call for this project?
(Required/single choice) 

- Yes, I have already completed the consultation.
- No, I am aware that this may require a custom consultation if the scope is complex.

### Which journal or committee are you submitting to? (Optional - helps me tailor the reporting style)
(Optional/Free text)

### Please attach your raw data file (e.g., Excel, CSV, SPSS).
(Required/Attachment)

### Please attach the data dictionary / codebook of the variables that will be used in the analysis. This must match variable names to their description and unit of measurement. My analysis cannot begin without this.
(Required/Attachment)

### What is the main question or objective of your study? (Please copy from your project document).
(Required/Free text)

### What is your study hypothesis? (If exploratory, please state that).
(Required/Free text)

### What is the primary outcome and up to 3 secondary outcomes (dependent variables or response variables) and their types? (e.g., continuous, binary, count, time-to-event).
(Required/Free text)

### What is the primary exposure (independent variable or comparator groups) and its type? (e.g., continuous, binary, categorical). If this is a single-arm study, please state that.
(Required/Free text)

### Variable Inventory: Please list all other variables that will be considered in the analysis that weren't mentioned above.
(Required/Free text)

### Critical Confirmation: Has your data file been pre-checked for missing values, outliers, and duplicates?
(Required/single choice)

- Yes, the data has been checked.
- No, I acknowledge that data quality may affect the final analysis time.

## Internal notes: Scope

### Applies to all analyses

- Simplified Report (slightly better than an executive summary, should match the deliverables from non-Pro competitors)

### BASIC

#### Methods

- t-test (Welch by default)
- Mann-Whitney
- Fisher test to avoid Chi-square expected cell count limitation
- simple Correlation (Pearson/Spearman).

#### diagnostics

- Shapiro-Wilk for normality
- Levene's for homogeneity

Fixing strategies

- Data Transformation: Log-transformation if normality fails but variance is homogeneous.
- The Switch: Immediate fallback to Mann-Whitney or Kruskal-Wallis if transformations fail.
- The Switch: Immediate fallback to Chi-square if large cell counts prevent Fisher calculations

### STANDARD

#### Standard methods

- Adds One-way ANOVA + Post-hoc (Tukey/Bonferroni)
- Diagnostic Accuracy (Sens/Spec/ROC/AUC)

#### Diagnostics

- Residual analysis for ANOVA
- Outlier screening (Boxplot methods)

Fixing strategies

- Outlier Management: Identifying leverage points via boxplots; offering a "Sensitivity Check" (results with and without the outlier) to the client in the report.
- ANOVA Adjustments: Use of Welch's ANOVA if Levene's test fails (homogeneity of variance).

### PREMIUM

#### Methods

- Adds Simple Survival Analysis (Kaplan-Meier + Log-rank).

#### Diagnostics

- Proportional Hazards assumption check (Schoenfeld test) even for KM to ensure validity.

