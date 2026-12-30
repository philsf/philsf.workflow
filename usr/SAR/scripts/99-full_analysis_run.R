# ************************************************************
# Script:   99_full_analysis_run.R
# Purpose:  Run all scripts for the current project scope and refresh the cache.
#
# Note:     This is the ONLY script you should manually run for a fresh analysis.
#
# Version:  0.xx.x
# Author:   Felipe Figueiredo
# Created:  2025-10-20
#
# ************************************************************
# QC Date:  YYYY-MM-DD
# ************************************************************

# Setup and Data Prep -----------------------------------------------------

source(here::here("02 scripts/00-setup_global.R"))
# source(here("02 scripts/01-data_mock.R"))
# source(here("02 scripts/05-sample_size_calculation.R"))  # Optional: if contracted
source(here("02 scripts/10-data_prep.R"))
# source(here("02 scripts/06-output_table_shells.R"))      # Optional: if contracted
# source(here("02 scripts/15-imputation.R"))               # Optional: if contracted

# Primary Analysis (3x- Series) -------------------------------------------

# DESCRIPTIVE ANALYSIS
source(here("02 scripts/20-data_baseline_ads.R"))
source(here("02 scripts/21-output_baseline_table.R")) # Table 1 Baseline Characteristics
source(here("02 scripts/22-output_baseline_plot.R"))

# MULTIVARIATE ANALYSIS GIG (Full Regression) - ACTIVE
source(here("02 scripts/30-data_primary1_ads.R"))
source(here("02 scripts/31-analysis_primary1_model.R")) # Fits the models
source(here("02 scripts/32-output_primary1_table.R"))   # Tables from the models
source(here("02 scripts/33-output_primary1_plot.R"))    # Plots from the models

# # Sensitivity Analysis
source(here("02 scripts/35-analysis_primary1_sensitivity.R"))
source(here("02 scripts/36-output_primary1_sens_table.R"))
source(here("02 scripts/37-output_primary1_sens_plot.R"))

# UNIVARIATE ANALYSIS GIG (Group Comparisons) - COMMENTED (Choose one gig)
# source(here("02 scripts/34-output_primary_table_univar.R"))

# Secondary Analyses (4x- to 6x- Series) ----------------------------------

# Secondaries - Optional: if contracted

source(here("02 scripts/40-data_secondary1_ads.R"))
source(here("02 scripts/41-analysis_secondary1_model.R"))
source(here("02 scripts/42-output_secondary1_table.R"))
source(here("02 scripts/43-output_secondary1_plot.R"))

source(here("02 scripts/50-data_secondary2_ads.R"))
source(here("02 scripts/51-analysis_secondary2_model.R"))
source(here("02 scripts/52-output_secondary2_table.R"))
source(here("02 scripts/53-output_secondary2_plot.R"))

source(here("02 scripts/60-data_secondary3_ads.R"))
source(here("02 scripts/61-analysis_secondary3_model.R"))
source(here("02 scripts/62-output_secondary3_table.R"))
source(here("02 scripts/63-output_secondary3_plot.R"))

# Exploratory Analyses (7x- Series) ---------------------------------------

source(here("02 scripts/70-data_exploratory1_ads.R"))
source(here("02 scripts/71-analysis_exploratory1_model.R"))
source(here("02 scripts/72-output_exploratory1_table.R"))
source(here("02 scripts/73-output_exploratory1_plot.R"))

# Pipeline (9x- Series) ---------------------------------------------------

# Caching (Always run last analysis step)
source(here("02 scripts/95-cache_results.R")) # Run last to save all objects

# Output Rendering
# Excel files have dated metadata that change at every execution, even when no content changes, making git sad
# restrict execution of 90- to final delivery only
# source(here("02 scripts/90-outputs_tables.R")) # Renders final tables to Excel
source(here("02 scripts/91-outputs_plots.R"))  # Renders final plots to PNGs

message("Full pipeline executed. All results cached and final outputs saved.")
