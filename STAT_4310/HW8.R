# Question 1

df1 <- read.csv("STAT_4310/Files/multi_meas.csv")

View(df1)

Y_star  <- sqrt(df1$ni) * df1$Y
X0_star <- sqrt(df1$ni)
X1_star <- sqrt(df1$ni) * df1$X

fit <- lm(Y_star ~ X0_star + X1_star - 1)

confint(fit, "X1_star", level = 0.95)

#============================================================
# Question 2

df2 <- read.csv("STAT_4310/Files/clinical_trial.csv")

View(df2)

df2$I <- as.numeric(df2$X == "A")

fit <- lm(Y ~ Z + I + Z:I, data = df2)
summary(fit)

#============================================================
# Question 3

# Part A
set.seed(67)
n <- 100; p <- 30
df3 <- data.frame(y = rnorm(n), matrix(rnorm(n * p), nrow = n, ncol = p))

null_mod <- lm(y ~ 1, data = df3)
full_mod <- lm(y ~ ., data = df3)

fwd_mod <- step(null_mod, scope = formula(full_mod), direction = "forward", trace = 0)
summary(fwd_mod)

# Part B
set.seed(67)
n <- 100; p <- 30; B <- 100
wrong_model <- logical(B)

for (b in 1:B) {
  df3 <- data.frame(y = rnorm(n), matrix(rnorm(n * p), nrow = n, ncol = p))
  null_mod <- lm(y ~ 1, data = df3)
  full_mod <- lm(y ~ ., data = df3)
  fwd_mod <- step(null_mod, scope = formula(full_mod), direction = "forward", trace = 0)
  
  # Model differs from true model if any predictor is selected (> 1 coefficient)
  wrong_model[b] <- length(coef(fwd_mod)) > 1
}

mean(wrong_model)
