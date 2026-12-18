# Question 1

hitters <- read.csv("STAT_4310/Files/Hitters.csv")

# Install leaps if you haven't already:
# install.packages("leaps")
library(leaps)

hitters <- hitters[, c("Salary", "AtBat", "Hits", "HmRun", "Runs", "RBI", "Walks", "Years")]
hitters <- na.omit(hitters)

# Part (1): Run all-subsets regression
reg_fit <- regsubsets(Salary ~ ., data = hitters, nvmax = 7)
reg_summary <- summary(reg_fit)
print(reg_summary)

# Part (2): Compute AIC and BIC for the best model of each size (p = 1..7)
n <- nrow(hitters)
p <- 1:7

aic_vals <- n * log(reg_summary$rss / n) + 2 * (p + 1)
bic_vals <- n * log(reg_summary$rss / n) + log(n) * (p + 1)

results <- data.frame(
  Predictors = p,
  AIC = round(aic_vals, 1),
  BIC = round(bic_vals, 1)
)
print(results, row.names = FALSE)

# Identify the best models according to AIC and BIC
best_aic <- which.min(aic_vals)
best_bic <- which.min(bic_vals)

cat("\nBest AIC model (", best_aic, " predictors, AIC =", round(aic_vals[best_aic], 1), "):\n", sep = "")
print(names(coef(reg_fit, best_aic))[-1])

cat("\nBest BIC model (", best_bic, " predictors, BIC =", round(bic_vals[best_bic], 1), "):\n", sep = "")
print(names(coef(reg_fit, best_bic))[-1])
