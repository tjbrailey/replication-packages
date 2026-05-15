# run_all.R
# master script: renders each analysis script in sequence.
# run this from the replication_package/ directory (or open the folder as an
# rstudio project -- the .here file marks the root).
# alternatively, each .qmd can be run/knitted individually and sequentially.

# dependencies
# install any missing packages before rendering:
# packages <- c(
#     "quarto", "here", "readr", "readxl", "dplyr", "tidyr", "ggplot2",
#     "ggrepel", "ggConvexHull", "ggalluvial", "ggupset", "ggforce",
#     "patchwork", "factoextra", "e1071", "clustlearn", "fpc", "mclust",
#     "cluster", "aricode", "vegan", "stringr", "data.table", "purrr",
#     "tibble", "fastDummies", "fixest", "survival", "modelsummary",
#     "kableExtra", "flextable", "Amelia", "broom", "generics",
#     "Rcapture", "dga", "LCMCR", "latex2exp", "haven",
#     "sf", "rnaturalearth", "countrycode"
#   )
# install.packages(packages)
# most packages are called inline (e.g. dplyr::mutate(xxxx)), but you can 
# instead run library(packages) if preferred. 

library(quarto)

scripts <- c(
  "code/01_clean_data.qmd",        # clean all existing datasets
  "code/02_cluster_analysis.qmd",  # k-means clustering + key figure (fig-kmeans)
  "code/03_mse.qmd",               # multiple-systems estimation (fig-mse-prob)
  "code/04_reanalysis.qmd",        # Cox regressions (tbl-reanalysis)
  "code/05_visualise_psa.qmd"      # descriptive figures + dataset_cluster_coverage
)

# render all scripts
for (s in scripts) {
  message("\n=== Rendering: ", s, " ===")
  quarto_render(s, quiet = FALSE)
}

message("\nAll scripts complete.")
message("Figures are in exhibits/figures/")
message("Model objects are in data/ready_for_analysis/")
