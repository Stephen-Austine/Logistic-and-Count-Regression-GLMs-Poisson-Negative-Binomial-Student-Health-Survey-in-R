# Figure generator -- run from the repository root:  Rscript figures/make_figures.R
# Output PNGs are written to ./images (override with the OUT environment variable).
out <- Sys.getenv("OUT", unset = "images"); dir.create(out, showWarnings = FALSE, recursive = TRUE)
suppressMessages({library(pROC)})
png2 <- function(f, w=1100, h=750) png(file.path(out, f), width=w, height=h, res=120)
## ---- Logistic regression ROC demo (mtcars, transmission type) ----
fit <- glm(am ~ wt + hp, data=mtcars, family=binomial); ro <- roc(mtcars$am, fitted(fit), quiet=TRUE)
png2("logistic_regression_roc_curve.png", 900, 700)
plot(ro, print.auc=TRUE, col="#2c7fb8", lwd=3, main="Logistic regression ROC curve (mtcars demo: am ~ wt + hp)"); dev.off()

