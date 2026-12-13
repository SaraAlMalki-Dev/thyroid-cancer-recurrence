
# ============================================================
# Project: Differentiated Thyroid Cancer Recurrence
# Course: Data Analytics (IS 6114)
# Purpose: Execute the complete analytical workflow
# ============================================================

# Run this script from the repository root.

if (!requireNamespace("rmarkdown", quietly = TRUE)) {
  stop("Please run install_packages.R first.")
}

project_files <- c(
  "02_data_wrangling.Rmd",
  "03_eda.Rmd",
  "04_statistical_analysis.Rmd",
  "05_machine_learning.Rmd"
)

# Verify that all required files exist
if (!all(file.exists(project_files))) {
  stop("Required files are missing. Check the working directory.")
}

# Render each analytical stage sequentially
for (file in project_files) {

  message("Rendering: ", file)

  rmarkdown::render(
    input = file,
    envir = new.env(parent = globalenv()),
    quiet = FALSE
  )

  message("Completed: ", file)
}

message("All analytical stages completed successfully.")

sessionInfo()
