
# ============================================================
# Project: Differentiated Thyroid Cancer Recurrence
# Course: Data Analytics (IS 6114)
# Purpose: Install required R packages
# ============================================================

required_packages <- c(
  "readxl",
  "dplyr",
  "tidyr",
  "ggplot2",
  "scales",
  "logistf",
  "randomForest",
  "pROC",
  "knitr",
  "rmarkdown"
)

# Identify missing packages
missing_packages <- required_packages[
  !required_packages %in% rownames(installed.packages())
]

# Install missing packages only
if (length(missing_packages) > 0) {
  install.packages(
    missing_packages,
    repos = "https://cloud.r-project.org",
    dependencies = TRUE
  )
} else {
  message("All required packages are already installed.")
}

# Verify package availability
package_status <- sapply(
  required_packages,
  requireNamespace,
  quietly = TRUE
)

print(data.frame(
  Package = required_packages,
  Available = unname(package_status)
))

if (all(package_status)) {
  message("Project dependencies are ready.")
} else {
  stop("Some required packages are unavailable.")
}

# Display environment information
sessionInfo()
