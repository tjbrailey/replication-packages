# Replication Package - "Conceptualizing Private Military and Security Companies"

Author: Thomas Brailey
Email: thomasjbrailey@gmail.com
Last update: 2026-05-14

## Overview

This package contains the code and data needed to reproduce all figures and statistical analyses reported in the manuscript. Running the scripts in order (via `run_all.R`) populates `exhibits/figures/` with every figure and `data/ready_for_analysis/` with the model objects referenced in the paper.

---

## Directory structure

```
replication_package/
├── run_all.R                        # master script - run this to reproduce everything
├── .here                            # marks the project root for here::here()
│
├── code/
│   ├── 01_clean_data.qmd            # cleans the CMAD/A&R conflict panel dataset
│   ├── 02_cluster_analysis.qmd      # PCA + k-means clustering; produces fig-kmeans
│   ├── 03_mse.qmd                   # multiple-systems estimation; produces fig-mse-prob
│   ├── 04_reanalysis.qmd            # Cox regressions; produces tbl-reanalysis
│   ├── 05_visualise_psa.qmd         # descriptive figures and dataset coverage stats
│   └── functions/
│       ├── fxn_get_mode.R           # helper: statistical mode
│       ├── fxn_plot_kmeans.R        # helper: k-means plot wrapper
│       ├── fxn_data_diagnostic.R    # helper: variable diagnostics
│       ├── fxn_cox.r                # Cox proportional-hazards model wrapper
│       └── fxn_cox_imp.r            # Cox model wrapper for multiply-imputed data
│
├── data/
│   ├── existing_data/               # third-party datasets (see sources below)
│   │   ├── Petersohn_et.al_CMA_Dataset_Version2.xlsx
│   │   ├── Petersohn_et.al._CMA Company List.xlsx
│   │   └── Petersohn_et.al_CMAD_A&R.xlsx
│   │
│   ├── original_data/               # author-collected data
│   │   ├── df_psa_clean.rds         # main PMSC dataset (with cat_* coverage indicators)
│   │   ├── psa_cmad_merge_sheet.xlsx
│   │   └── typology of paramilitaries.xlsx
│   │
│   └── ready_for_analysis/          # populated by the scripts at run time
│
└── exhibits/
    └── figures/                     # populated by the scripts at run time
```

---

## How to run

1. Open R (or preferred IDE) with `replication_package/` as the working directory.
2. Install missing packages - the commented `install.packages()` call at the top of `run_all.R` lists everything required.
3. Run `source("run_all.R")`.

Each script is a self-contained Quarto document rendered via `quarto::quarto_render()`. All file paths use `here::here()`, anchored by the `.here` file in this directory.

### Script execution order and outputs

| Script | Key outputs |
|---|---|
| `01_clean_data.qmd` | `data/ready_for_analysis/df_cma_ar.rds` (conflict panel for Cox models) |
| `02_cluster_analysis.qmd` | `exhibits/figures/vis_kmeans_simple.pdf` (**Figure 1**), `data/ready_for_analysis/df_cma_full.rds` (with cluster assignments), `df_cma_companies.rds`, appendix figures |
| `03_mse.qmd` | `exhibits/figures/vis_mse_prob.pdf` (**Figure 5**), `data/original_data/mse_values.rds` |
| `04_reanalysis.qmd` | `data/ready_for_analysis/cmad_reestimation_models.rds` (**Table in §4**), `exhibits/figures/vis_cmad_reest_imp.pdf`, `vis_survival_pscs.pdf` |
| `05_visualise_psa.qmd` | `data/original_data/dataset_cluster_coverage.rds`, descriptive figures |

---

## Data sources

| File | Citation |
|---|---|
| `Petersohn_et.al_CMA_Dataset_Version2.xlsx` | Petersohn, Ulrich, Vanessa Gottwick, Charlotte Penel, and Leila Kellgren-Parker. 2022. ‘The Commercial Military Actor Database’. Journal of Conflict Resolution 66(4–5): 899–923. doi:10.1177/00220027211072528 - actor-level CMAD panel |
| `Petersohn_et.al._CMA Company List.xlsx` | Ibid. - company names and metadata |
| `Petersohn_et.al_CMAD_A&R.xlsx` | Ibid. - conflict-level replication data for Cox models |

---

## Software

- R ≥ 4.3
- Quarto ≥ 1.4
- Key R packages: `tidyverse`, `survival`, `modelsummary`, `kableExtra`, `factoextra`, `mclust`, `Rcapture`, `dga`, `LCMCR`, `Amelia`, `sf`, `rnaturalearth`