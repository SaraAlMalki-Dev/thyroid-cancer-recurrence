# Differentiated Thyroid Cancer Recurrence – Data Analytics Project

**Course:** IS 6114 – Data Analytics · Information Systems Department, Al Imam Mohammad ibn Saud Islamic University · First Semester 2026/2027

## Problem
Can we predict whether a patient with differentiated thyroid cancer will experience **recurrence**, using the demographic, clinical and pathological information recorded at diagnosis and after initial treatment?

This is a supervised **binary classification** task. The target is `Recurred` (Yes / No).

## Dataset
| | |
|---|---|
| Source | [UCI Machine Learning Repository – Differentiated Thyroid Cancer Recurrence (ID 915)](https://archive.ics.uci.edu/dataset/915/differentiated+thyroid+cancer+recurrence) |
| Creators | Borzooei, S. & Tarokhian, A. (2023). DOI: [10.24432/C5632J](https://doi.org/10.24432/C5632J) |
| Size | 383 patients × 17 columns (16 features + 1 target) |
| Types | 1 numeric (Age), 16 categorical (binary, nominal, ordinal) |
| Missing values | None |
| Target | No: 275 (71.8%) · Yes: 108 (28.2%) |

## Repository structure
```
thyroid-cancer-recurrence/
├── data/
│   ├── raw/Thyroid_Diff.xlsx          # original dataset (unchanged)
│   └── processed/
│       ├── thyroid_clean.rds          # clean data, keeps factor types (used by later steps)
│       └── thyroid_clean.csv          # same clean data as CSV
├── figures/                           # plots produced by 03_eda.Rmd
├── 02_data_wrangling.Rmd / .html      # cleaning and transformation
├── 03_eda.Rmd / .html                 # summary statistics and visualizations
└── README.md
```
The `.html` files are the knitted outputs – open them in a browser to read the code together with its results.

## Analysis steps
1. **Data wrangling** (`02_data_wrangling.Rmd`) – missing-value and duplicate checks (19 duplicates kept: no patient ID, mostly categorical data), clean column names, spelling fixes, factor / ordered-factor conversion, filtering, subsetting, merging (`left_join`) and reshaping (`gather` / `spread`).
2. **Exploratory data analysis** (`03_eda.Rmd`) – summary statistics and five plots (target balance, age histogram, age box plot, recurrence by gender, age × gender scatter).
3. **Statistical analysis** – Shapiro-Wilk, Wilcoxon rank-sum, Chi-square / Fisher's exact tests and logistic regression (`recurred ~ age + gender + smoking + lymph_node_spread`).
4. **Machine learning** – classification model with train/test split, cross-validation and hyperparameter tuning.

## Key findings
- Recurrence is much more common in men (59.2%) than women (21.2%), in current smokers (67.3% vs 22.5%) and in patients aged 55+ (55.1% vs ~20%).
- In the logistic regression, **lymph-node spread** is the strongest predictor (odds ratio ≈ 13 for N1a and ≈ 40 for N1b vs N0); age (OR ≈ 1.05 per year) and smoking (OR ≈ 3.2) remain significant, while gender is no longer significant once these are controlled for.

## How to reproduce
Requirements: **R** (≥ 4.2) and **RStudio**.

```r
install.packages(c("readxl", "dplyr", "tidyr", "ggplot2", "rmarkdown"))
```

1. Clone the repository:
   ```bash
   git clone https://github.com/SaraAlMalki-Dev/thyroid-cancer-recurrence.git
   ```
2. Open the folder in RStudio and set it as the working directory (all paths in the code are relative to the repository root).
3. Knit the files **in order**: `02_data_wrangling.Rmd` (creates `data/processed/`), then `03_eda.Rmd` (creates `figures/`), then the following steps.

## References
- Borzooei, S., & Tarokhian, A. (2023). *Differentiated thyroid cancer recurrence* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5632J
- Borzooei, S., Briganti, G., Golparian, M., Lechien, J. R., & Tarokhian, A. (2023). Machine learning for risk stratification of thyroid cancer patients: A 15-year cohort study. *Head and Neck*.
- Amin, M. B., et al. (Eds.). (2017). *AJCC cancer staging manual* (8th ed.). Springer.
