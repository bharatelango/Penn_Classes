# Question 1

model1 <- lm(Sepal.Length ~ Sepal.Width + Petal.Length + Petal.Width, data = iris)

# a 
summary(model1)

model1_red <- lm(Sepal.Length ~ Petal.Length, data = iris)

summary(model1_red)

# F test for checking whether if Septal Length and Width are important predictors
# b 
anova(model1, model1_red)

#====================================================================================

# Question 2

# a 
data2 <- read.table("http://www1.aucegypt.edu/faculty/hadi/RABE5/Data5/P088.txt", header = TRUE)

model2 <- lm(Sales ~ Age + HS + Income + Black + Female + Price, data = data2)

summary(model2)

coef(model2)

# b 
model2_red1 <- lm(Sales ~ HS + Income + Black + Female + Price, data = data2)

anova(model2, model2_red1)

# c
model2_red2 <- lm(Sales ~ Income + Black + Female + Price, data = data2)

anova(model2, model2_red2)

# d
confint(model2, "Price", level = 0.95)

#====================================================================================

# Question 3

2 * pt(c(3.441, 3.646, 3.55, 1.675), df = 62, lower.tail = FALSE)

#====================================================================================

# Question 4

car <- read.csv("STAT_4310/Files/Car89.csv")

# a
model4 <- lm(GP1000M.City ~ Weight + Horsepower, data = car)

summary(model4)

# b 
vif1 <- lm(Weight ~ Horsepower, data = car)
vif2 <- lm(Horsepower ~ Weight, data = car)

summary(vif1)
summary(vif2)

# c
car$"HP/Pound" <- car$Horsepower/car$Weight

pairs(car[c(2:3, 5)])

cor_matrix <- cor(car[c(2:3, 5)])
cor_matrix

# d
model4_new <- lm(GP1000M.City ~ Weight + `HP/Pound`, data = car)

summary(model4_new)

vif3 <- lm(Weight ~ `HP/Pound`, data = car)
vif4 <- lm(`HP/Pound` ~ Weight, data = car)

summary(vif3)
summary(vif4)


