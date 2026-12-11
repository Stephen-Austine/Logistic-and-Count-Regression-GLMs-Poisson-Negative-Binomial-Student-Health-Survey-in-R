# Installs the CRAN packages used in this repository.
pkgs <- c("AER", "MASS", "ROCR", "arm", "caTools", "caret", "ggplot2", "pROC", "readr", "readxl")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)
