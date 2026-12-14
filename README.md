
# Predicting Differentiated Thyroid Cancer Recurrence

### Statistical Analysis and Machine Learning

**Course:** Data Analytics (IS 6114)  
**Program:** Master of Science in Information Systems  
**University:** Imam Mohammad Ibn Saud Islamic University  
**Academic Year:** 2026/2027 – First Semester

---

## 1. Project Overview

This project investigates differentiated thyroid cancer recurrence using an integrated data analytics framework encompassing data preparation, exploratory data analysis, statistical inference, and machine learning.

The objectives are to identify demographic, clinical, and pathological characteristics associated with recurrence and develop predictive classification models while addressing class imbalance, sparse categorical levels, identical predictor profiles, and potential information leakage.

The project was implemented using R and RStudio, with analytical workflows documented in R Markdown.

## 2. Research Question

Can demographic, clinical, and pathological characteristics available at initial clinical and pathological assessment predict subsequent recurrence of differentiated thyroid cancer?

The problem is formulated as a supervised binary classification task:

- **No:** No observed cancer recurrence.
- **Yes:** Observed cancer recurrence.

## 3. Dataset Description

**Source:** UCI Machine Learning Repository  
**Dataset:** Differentiated Thyroid Cancer Recurrence  
**Dataset ID:** 915  
**Domain:** Healthcare and Oncology

[Access the original dataset](https://archive.ics.uci.edu/dataset/915/differentiated+thyroid+cancer+recurrence)

| Characteristic | Value |
|---|---:|
| Observations | 383 |
| Total variables | 17 |
| Original predictors | 16 |
| Target variables | 1 |
| Numerical variables | 1 |
| Categorical variables | 16 |
| Missing values | 0 |
| Non-recurrence cases | 275 (71.8%) |
| Recurrence cases | 108 (28.2%) |

The dataset includes demographic characteristics, medical history, thyroid function, pathological findings, TNM classifications, clinical risk categories, treatment response, and recurrence outcomes.

## 4. Project Objectives

- Prepare and validate a structured analytical dataset.
- Explore distributions, relationships, and recurrence patterns.
- Identify statistically significant associations with recurrence.
- Estimate adjusted associations using penalized logistic regression.
- Develop and compare predictive classification models.
- Evaluate model performance using group-aware validation.
- Identify influential predictors of recurrence.
- Document methodological limitations and support reproducibility.

## 5. Analytical Workflow

### 5.1 Dataset Selection and Problem Definition

The dataset was selected for its clinical relevance, clearly defined binary outcome, diverse explanatory variables, and suitability for descriptive, inferential, and predictive analytics.

[Dataset and Problem Definition](01_dataset_and_problem.docx)

### 5.2 Data Wrangling

Data preparation included:

- Missing-value assessment and duplicate-record evaluation.
- Variable name standardization and spelling correction.
- Data type conversion, filtering, and subsetting.
- Data merging using a supplementary lookup table.
- Wide-to-long and long-to-wide reshaping.
- Final data quality validation and export of processed datasets.

All 383 observations were retained because identical records could not be confirmed as duplicate patients without unique patient identifiers.

[Source Code](02_data_wrangling.Rmd) | [HTML Report](02_data_wrangling.html)

### 5.3 Exploratory Data Analysis

Exploratory analysis examined target distribution, age, gender, clinical risk, cancer stage, tumor classification, regional lymph node involvement, adenopathy, sparse categories, and potential anomalies.

#### Target Distribution

![Target Distribution](figures/eda-plot1-target-1.png)

#### Age and Recurrence

![Age by Recurrence](figures/eda-plot3-age-box-1.png)

#### Clinical Risk and Recurrence

![Risk and Recurrence](figures/eda-plot6-risk-1.png)

[Source Code](03_eda.Rmd) | [HTML Report](03_eda.html)

### 5.4 Statistical Analysis

The statistical analysis combined hypothesis testing and multivariable regression using:

- Mann–Whitney U test.
- Chi-square test.
- Fisher's exact test.
- Effect size estimation.
- Holm correction for multiple comparisons.
- Firth penalized logistic regression.
- Adjusted odds ratios and 95% confidence intervals.

All six selected variables demonstrated statistically significant univariate associations with recurrence after Holm correction.

| Variable | Test | Holm-adjusted p-value |
|---|---|---:|
| Age | Mann–Whitney U | 3.553e-05 |
| Gender | Chi-square | 6.918e-10 |
| Risk | Chi-square | 2.254e-45 |
| Stage | Fisher's exact | 2.102e-19 |
| Adenopathy | Fisher's exact | 4.689e-32 |
| Response | Chi-square | 5.318e-66 |

Firth penalization was used to address separation and estimation instability associated with sparse clinical categories. Risk, stage, and adenopathy were excluded from the multivariable statistical model to reduce predictor redundancy. Treatment response was excluded because it may not be available at the intended prediction time.

#### Adjusted Odds Ratios

![Statistical Forest Plot](figures/statistical_forest_plot.png)

[Source Code](04_statistical_analysis.Rmd) | [HTML Report](04_statistical_analysis.html) | [Statistical Results](outputs/statistical_tests.csv)

### 5.5 Machine Learning

Two classification algorithms were developed and compared:

- **Firth Logistic Regression:** An interpretable comparator suitable for sparse categorical data.
- **Random Forest:** A nonlinear classifier capable of capturing complex relationships and interactions.

#### Experimental Design

- Training dataset: 306 observations.
- Testing dataset: 77 observations.
- Group-aware 80:20 train-test split.
- Five-fold group-aware cross-validation.
- Random Forest hyperparameter tuning.
- Model selection based on mean cross-validation F1-score.
- Held-out test evaluation.
- Fixed random seed for reproducibility.

Identical predictor profiles were assigned to the same partition to reduce information leakage. Response was excluded from predictive modeling to reduce potential post-treatment leakage. Risk and stage were excluded to reduce redundancy with other clinical predictors.

## 6. Model Performance

### 6.1 Cross-Validation Results

| Metric | Firth Logistic Regression | Random Forest |
|---|---:|---:|
| Mean Accuracy | 0.8499 | 0.8857 |
| Mean Precision | 0.7614 | 0.8478 |
| Mean Recall | 0.6748 | 0.7192 |
| Mean Specificity | 0.9182 | 0.9501 |
| Mean F1-score | 0.7143 | **0.7773** |
| F1-score SD | 0.0667 | 0.0697 |
| Mean Balanced Accuracy | 0.7965 | 0.8346 |
| Mean ROC-AUC | 0.8681 | 0.9173 |
| ROC-AUC SD | 0.0596 | 0.0249 |

Random Forest was selected based on its superior mean cross-validation F1-score.

![Cross-Validation Comparison](figures/ml_cv_model_comparison.png)

[Cross-Validation Results](outputs/ml_cv_model_comparison.csv)

### 6.2 Selected Hyperparameters

| Parameter | Selected Value |
|---|---:|
| ntree | 200 |
| mtry | 3 |
| nodesize | 3 |

[Hyperparameter Results](outputs/ml_best_rf_parameters.csv)

### 6.3 Held-Out Test Results

| Metric | Firth Logistic Regression | Random Forest |
|---|---:|---:|
| Accuracy | 92.21% | **93.51%** |
| Precision | 90.00% | 90.48% |
| Recall | 81.82% | 86.36% |
| Specificity | 96.36% | 96.36% |
| F1-score | 0.8571 | **0.8837** |
| Balanced Accuracy | 89.09% | 91.36% |
| ROC-AUC | 0.9702 | 0.9678 |
| Error Rate | 7.79% | 6.49% |

Although Firth Logistic Regression achieved a slightly higher test ROC-AUC, Random Forest remained the selected model according to the predefined cross-validation F1-score criterion.

[Final Test Comparison](outputs/ml_final_test_comparison.csv) | [Selected Model](outputs/ml_final_selected_model.csv)

### 6.4 Random Forest Confusion Matrix

| Actual / Predicted | No | Yes |
|---|---:|---:|
| No | 53 | 2 |
| Yes | 3 | 19 |

The selected model correctly classified 72 of 77 test observations.

![Random Forest Confusion Matrix](figures/ml-rf-cm-plot-1.png)

### 6.5 ROC Curve Comparison

![ROC Comparison](figures/ml-combined-roc-1.png)

### 6.6 Variable Importance

The leading predictors according to Random Forest mean decrease accuracy were:

| Rank | Predictor | Mean Decrease Accuracy |
|---:|---|---:|
| 1 | Tumor classification | 17.49 |
| 2 | Regional lymph node involvement | 16.58 |
| 3 | Adenopathy | 11.46 |
| 4 | Metastasis | 8.16 |
| 5 | Gender | 7.16 |
| 6 | Smoking | 6.38 |

Variable importance represents predictive contribution and should not be interpreted as evidence of causality.

![Random Forest Variable Importance](figures/ml-rf-variable-importance-1.png)

[Source Code](05_machine_learning.Rmd) | [HTML Report](05_machine_learning.html) | [Variable Importance Results](outputs/ml_rf_variable_importance.csv)

## 7. Key Findings

- Recurrence was associated with several demographic and clinical characteristics.
- Clinical risk categories and cancer stage demonstrated strong univariate associations with recurrence.
- Firth logistic regression provided adjusted association estimates while addressing separation.
- Random Forest achieved a held-out test accuracy of 93.51% and an F1-score of 0.8837.
- Tumor classification, lymph node involvement, and adenopathy were the leading predictors in the selected model.

## 8. Repository Structure

```text
thyroid-cancer-recurrence/
├── README.md
├── .gitignore
├── install_packages.R
├── run_project.R
├── 01_dataset_and_problem.docx
├── 02_data_wrangling.Rmd
├── 02_data_wrangling.html
├── 03_eda.Rmd
├── 03_eda.html
├── 04_statistical_analysis.Rmd
├── 04_statistical_analysis.html
├── 05_machine_learning.Rmd
├── 05_machine_learning.html
├── data/
│   ├── raw/
│   └── processed/
├── figures/
├── outputs/
└── docs/
    └── Thyroid-Cancer-Recurrence-Report.pdf
```

| Directory | Description |
|---|---|
| [data/raw](data/raw/) | Original clinical dataset |
| [data/processed](data/processed/) | Cleaned analytical datasets |
| [figures](figures/) | EDA, statistical, and machine learning visualizations |
| [outputs](outputs/) | Statistical results, model metrics, and exported outputs |
| [docs](docs/) | Final academic project report (PDF) |

## 9. Reproducibility

### Software Requirements

- R
- RStudio (recommended)
- Pandoc, as required for R Markdown rendering

### Clone the Repository

```bash
git clone https://github.com/SaraAlMalki-Dev/thyroid-cancer-recurrence.git
cd thyroid-cancer-recurrence
```

### Required R Packages

`readxl`, `dplyr`, `tidyr`, `ggplot2`, `scales`, `logistf`, `randomForest`, `pROC`, `knitr`, and `rmarkdown`.

### Automated Project Execution

| Script | Purpose |
|---|---|
| [install_packages.R](install_packages.R) | Installs missing R packages and verifies package availability. |
| [run_project.R](run_project.R) | Executes all four analytical R Markdown stages sequentially. |

Open RStudio and set the working directory to the repository root. Then execute the following commands in the R console:

```r
source("install_packages.R")
source("run_project.R")
```

The automated workflow regenerates processed datasets, HTML reports, visualizations, statistical results, and machine learning outputs. Existing generated files may be overwritten.

### Manual Execution (Alternative)

After installing the required packages, render the R Markdown files in the following order:

```r
rmarkdown::render("02_data_wrangling.Rmd")
rmarkdown::render("03_eda.Rmd")
rmarkdown::render("04_statistical_analysis.Rmd")
rmarkdown::render("05_machine_learning.Rmd")
```

Alternatively, open each R Markdown file in RStudio and select **Knit** in the same order.

### Reproducibility Verification

The complete analytical workflow was successfully executed in the local RStudio environment. Verification confirmed:

- All 10 required R packages were available.
- All four analytical stages completed successfully.
- The processed dataset contained 383 observations and 17 variables.
- The target distribution remained 275 non-recurrence and 108 recurrence cases.
- Cross-validation and held-out test metrics matched the documented results.
- All 17 analytical output files were present.
- The selected model and hyperparameters were reproduced successfully.
- Statistical test results and variable importance rankings matched the documented findings.

Reproducibility was verified in the local environment. Independent execution on a different system has not yet been tested. Package versions are not locked, and minor numerical differences may occur across software environments.

## 10. Study Limitations

- Relatively small sample size.
- Retrospective clinical dataset.
- Moderate target class imbalance.
- Sparse categorical levels.
- Absence of unique patient identifiers.
- Potential overlap among clinical predictors.
- Uncertainty regarding the availability timing of all clinical predictors.
- Absence of external validation.
- Potential optimism in cross-validation estimates following hyperparameter selection.

The findings should be interpreted as exploratory academic evidence rather than clinically validated predictions.

## 11. Conclusion

This project demonstrates the integration of data wrangling, exploratory analysis, statistical inference, and machine learning within a comprehensive healthcare analytics framework.

Random Forest achieved the strongest cross-validation F1-score and demonstrated promising performance on the held-out test dataset. Further research using larger, independent clinical datasets is necessary to establish generalizability and potential clinical applicability.

## 12. Project Team

- Sara Aldosari
- Sara Almalki
- Ghaida Alhusaini

Master of Science in Information Systems  
Imam Mohammad Ibn Saud Islamic University

## 13. References and Resources

- [UCI Machine Learning Repository – Differentiated Thyroid Cancer Recurrence](https://archive.ics.uci.edu/dataset/915/differentiated+thyroid+cancer+recurrence)
- [R Project for Statistical Computing](https://www.r-project.org/)
- [logistf Package](https://cran.r-project.org/package=logistf)
- [randomForest Package](https://cran.r-project.org/package=randomForest)
- [pROC Package](https://cran.r-project.org/package=pROC)
- [R Markdown Documentation](https://rmarkdown.rstudio.com/)

## 14. Final Project Report

The final academic report provides a comprehensive overview of the project, including:

- Research background and problem definition.
- Dataset description and data preparation.
- Exploratory data analysis and visualizations.
- Statistical hypothesis testing and adjusted regression analysis.
- Machine learning methodology and model evaluation.
- Results, discussion, and methodological limitations.
- Conclusions, recommendations, and future research.
- Reproducibility documentation and supplementary appendices.

**[Download the Final Project Report (PDF)](docs/Thyroid-Cancer-Recurrence-Report.pdf)**

---

**Academic Disclaimer:** This repository was developed for educational and research purposes as part of the IS 6114 Data Analytics course. The models are not intended for clinical diagnosis or medical decision-making.
