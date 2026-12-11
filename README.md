# Generalized Linear Models in R

**Logistic regression, Poisson regression, negative-binomial regression, and rate modeling**

This repository contains practical R examples for fitting and interpreting generalized linear models (GLMs). It brings together a binary-outcome analysis of a student health survey, count models for yearly shark-attack totals, and an exposure-adjusted rate model using the `ships` dataset included with `MASS`.

**Author:** [Stephen Austine](https://github.com/Stephen-Austine) | **Language:** R and R Markdown | **License:** MIT

> The survey and shark-attack source data are not included. The ROC image in this repository is a reproducible demonstration using R's built-in `mtcars` data; it is not a result from the health-survey model.

## Contents

- [Project goals](#project-goals)
- [Analysis overview](#analysis-overview)
- [Repository layout](#repository-layout)
- [Data and privacy](#data-and-privacy)
- [Requirements](#requirements)
- [Installation](#installation)
- [Reproducing the analyses](#reproducing-the-analyses)
- [Understanding the outputs](#understanding-the-outputs)
- [Modeling notes and limitations](#modeling-notes-and-limitations)
- [Troubleshooting](#troubleshooting)
- [Author and attribution](#author-and-attribution)
- [License](#license)

## Project goals

The examples are intended to make common GLM workflows easier to inspect and reproduce:

1. Define an outcome and predictors appropriate to the question.
2. Prepare and inspect the analysis data.
3. Fit a model with a suitable response distribution and link.
4. Evaluate model fit and interpret coefficients on a useful scale.
5. Compare model predictions with observed outcomes where appropriate.

The code is a set of worked examples, not a general-purpose R package. It can be adapted to other datasets after checking variable definitions, data quality, model assumptions, and the suitability of the analysis for the intended use.

## Analysis overview

### Binary outcome: logistic regression

The health-survey scripts model a binary medication outcome using a binomial GLM with a logit link. Candidate predictors include age, sex, monthly income, housing and other expenses, fruit and vegetable intake, height, and weight.

The basic script fits the model to the supplied data and prints the model summary. The second script adds data inspection and preparation, a reproducible 70/30 training/test split, predicted probabilities, a 0.5 classification threshold, a confusion matrix, accuracy, and ROC/AUC evaluation.

The model formula used in the scripts is:

```r
medication ~ age + sex + incmnth + homecost + mobilecost +
  transport + food + entertain + veg + fruit + height + weight
```

In the basic script, values coded as `2` are changed to `1`, and all other values become `0`. The evaluation script has a separate conversion for values that are not already `0` or `1`. Confirm the meaning and coding of the original outcome before using either conversion; different datasets may use different labels.

### Count outcome: Poisson and negative-binomial models

The shark-attack notebook aggregates incident records into annual counts, restricts the analysis to years from 1960 onward, and models the annual count as a function of year. It demonstrates:

- Fitting a Poisson regression with `glm(..., family = poisson)`.
- Interpreting a log-link coefficient as a multiplicative change in expected count.
- Plotting observed annual counts against model predictions.
- Checking for overdispersion with `AER::dispersiontest()` and residual diagnostics.
- Fitting a negative-binomial model with `MASS::glm.nb()` and comparing predictions.

The negative-binomial model is included as an alternative when the Poisson variance assumption is not adequate. A model choice should be based on diagnostics and the data-generating context, not on the appearance of a single plot alone.

### Exposure-adjusted rates: the `ships` example

The rate-modeling notebook uses the `ships` dataset provided by `MASS`. It removes rows with zero service exposure and fits a Poisson model with ship type as a predictor and `offset(log(service))` as the exposure adjustment:

```r
glm(incidents ~ type + offset(log(service)),
    data = ships,
    family = poisson)
```

With the log link and exposure offset, the model describes incident rates per unit of service rather than comparing raw incident totals alone. Exponentiated coefficients are rate ratios relative to the reference ship type.

## Repository layout

```text
.
├── data/
│   └── README.md
├── figures/
│   └── make_figures.R
├── images/
│   └── logistic_regression_roc_curve.png
├── notebooks/
│   ├── Assignment_Modelling_Rates_MASS.Rmd
│   └── Poisson_and_Negative_Binomial_Shark_Attacks.Rmd
├── scripts/
│   ├── Logistic_Regression_Student_Health_Survey_caret_ROC.R
│   └── Logistic_Regression_Student_Health_Survey_glm.R
├── install_packages.R
├── LICENSE
└── README.md
```

### File guide

| Path | Purpose |
|---|---|
| `scripts/Logistic_Regression_Student_Health_Survey_glm.R` | Fits a binomial GLM to the health-survey data and prints the model summary. |
| `scripts/Logistic_Regression_Student_Health_Survey_caret_ROC.R` | Prepares the survey data, splits it into training and test sets, evaluates classification, and plots an ROC curve. |
| `notebooks/Poisson_and_Negative_Binomial_Shark_Attacks.Rmd` | Aggregates shark incidents by year and demonstrates Poisson and negative-binomial count models. |
| `notebooks/Assignment_Modelling_Rates_MASS.Rmd` | Fits and interprets an exposure-adjusted Poisson model using `MASS::ships`. |
| `figures/make_figures.R` | Generates the example ROC figure from the built-in `mtcars` dataset. |
| `images/logistic_regression_roc_curve.png` | Generated ROC-curve illustration. |
| `install_packages.R` | Installs the CRAN packages used by the analyses when they are missing. |
| `data/README.md` | Explains which external data files are needed and why they are not included. |

## Data and privacy

This repository does not distribute the student health survey files or `sharks.csv`. The `data/` directory contains instructions only. Obtain data from an authorized source and make sure its terms permit your intended use before analyzing or sharing it.

The scripts and notebook currently refer to data paths from the original authoring environment. Before running the health-survey scripts, update the `read.csv()` or `read_excel()` path to the location of your own copy of the survey data. Before rendering the shark-attack notebook, update its `read.csv()` path to the location of `sharks.csv`. Do not publish private, identifiable, or restricted data in this repository.

The rate-modeling notebook uses `MASS::ships`, which is available with the `MASS` package, so it does not require an external CSV file.

## Requirements

- R 4.2 or newer is recommended.
- RStudio is optional; the scripts can also be run from an R console.
- The notebooks use R Markdown and need `rmarkdown` and `knitr` to render.
- The analysis scripts use CRAN packages including `AER`, `MASS`, `ROCR`, `arm`, `caTools`, `caret`, `ggplot2`, `pROC`, `readr`, and `readxl`.

## Installation

Clone the repository, open an R session in its root directory, and install the listed packages:

```sh
git clone https://github.com/Stephen-Austine/Logistic-and-Count-Regression-GLMs-Poisson-Negative-Binomial-Student-Health-Survey-in-R.git
cd Logistic-and-Count-Regression-GLMs-Poisson-Negative-Binomial-Student-Health-Survey-in-R
```

Then run in R:

```r
source("install_packages.R")
```

For notebook rendering, install the document tools if they are not already available:

```r
install.packages(c("rmarkdown", "knitr"))
```

Package installation requires access to a CRAN mirror. `install_packages.R` checks which of its listed packages are missing before installing them.

## Reproducing the analyses

### Health-survey logistic regression

1. Obtain the survey data and place it in a location you are authorized to use.
2. Edit the input path in the chosen script so it points to your local CSV or Excel file.
3. Check the column names and the documented coding of `medication`, `sex`, and the numeric predictors.
4. Run either script from the repository root:

   ```r
   source("scripts/Logistic_Regression_Student_Health_Survey_glm.R")
   ```

   or:

   ```r
   source("scripts/Logistic_Regression_Student_Health_Survey_caret_ROC.R")
   ```

The evaluation script uses `set.seed(123)` before creating its 70/30 split. Reusing the same R version, data, and preprocessing should therefore reproduce the same partition.

### Shark-attack count models

1. Obtain `sharks.csv` from a source whose terms permit your use.
2. Edit the data path in `notebooks/Poisson_and_Negative_Binomial_Shark_Attacks.Rmd`.
3. Render the notebook from R:

   ```r
   rmarkdown::render(
     "notebooks/Poisson_and_Negative_Binomial_Shark_Attacks.Rmd"
   )
   ```

The notebook uses `ggplot2`, `arm`, `AER`, and `MASS` in addition to the base R modeling functions.

### Ship incident-rate model

Render the notebook from the repository root:

```r
rmarkdown::render("notebooks/Assignment_Modelling_Rates_MASS.Rmd")
```

It uses the `ships` data included with `MASS`; no external data path needs to be configured.

### ROC illustration

Regenerate the checked-in figure from the repository root with:

```sh
Rscript figures/make_figures.R
```

The script writes `images/logistic_regression_roc_curve.png` by default. To choose another output directory, set the `OUT` environment variable:

```sh
OUT=output Rscript figures/make_figures.R
```

This figure uses `mtcars`, with transmission type (`am`) modeled from vehicle weight (`wt`) and horsepower (`hp`). It demonstrates ROC plotting only; it is not a fitted result from the health-survey analysis.

## Understanding the outputs

- **Coefficient estimates** are on the model's link scale. In a logit model, exponentiating a coefficient gives an odds ratio; in a log-link count model, exponentiating it gives a multiplicative count or rate ratio.
- **Predicted probabilities** from the logistic model are continuous values between zero and one. The evaluation script converts them to predicted classes using a 0.5 threshold; changing the threshold changes the confusion matrix and accuracy.
- **Confusion matrix and accuracy** summarize classifications at that chosen threshold and should be interpreted alongside class balance and other performance measures.
- **ROC curve and AUC** summarize discrimination across possible thresholds. An AUC value does not establish calibration, causality, or usefulness in a particular decision setting.
- **Overdispersion checks** assess whether a Poisson model's variance assumptions may be unsuitable. Consider data context, model specification, diagnostics, and alternative distributions together.
- **Rate ratios** in the ships example compare incident rates while accounting for the `service` exposure offset.

No single metric or coefficient should be interpreted without considering sample size, uncertainty, missingness, measurement quality, model assumptions, and the analysis question.

## Modeling notes and limitations

- External data are intentionally not committed; results depend on the data version and preprocessing used locally.
- The original input paths are machine-specific and must be updated before running the affected scripts or notebook.
- Outcome recoding is written for the values anticipated in the example. Inspect and validate labels before applying it to other data.
- The scripts use a fixed 0.5 threshold for classification and do not tune a threshold for a particular cost or clinical use case.
- The ROC image is generated from `mtcars` and must not be presented as a survey-model result.
- The notebooks are illustrative analyses. Their statistical assumptions and code should be reviewed before adapting them for research, policy, or operational decisions.

## Troubleshooting

### Cannot find a data file

Check the `read.csv()` or `read_excel()` path near the start of the corresponding script or notebook. The survey and shark-attack files are not included in this repository.

### A required R package is missing

Run `source("install_packages.R")` from an R session with a working CRAN mirror. For notebook rendering, also make sure `rmarkdown` and `knitr` are installed.

### A column or value is not found

Compare the column names and value coding in your local dataset with the model formula and conversion logic. Adapt the analysis deliberately rather than silently renaming or recoding unexpected values.

### Notebook rendering fails

Render from the repository root, confirm `rmarkdown` and `knitr` are installed, and check that all external data paths referenced in the notebook are valid.

## Author and attribution

Created and maintained by **Stephen Austine**.

If you build on this work, a repository reference can use:

> Stephen Austine, *Generalized Linear Models in R: Logistic Regression, Poisson and Negative-Binomial Count Models*, GitHub repository: [Logistic-and-Count-Regression-GLMs-Poisson-Negative-Binomial-Student-Health-Survey-in-R](https://github.com/Stephen-Austine/Logistic-and-Count-Regression-GLMs-Poisson-Negative-Binomial-Student-Health-Survey-in-R).

If this project is useful, please consider starring the repository and referencing it in derivative work. These are appreciated forms of attribution, not additional license conditions.

## License

This project is released under the [MIT License](LICENSE). The license permits use, copying, modification, distribution, sublicensing, and sale subject to its stated conditions, including preservation of the copyright and license notice.

Please consider starring the project and referencing this repository when you use or adapt the code. That request is a courtesy only: a star or repository reference is not required by the MIT License.
