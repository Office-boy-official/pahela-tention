# ============================================================
# MSC-IT Big Data Analytics
# Practical No. 7: Multiple Regression Model
# ============================================================

# ------------------------------------------------------------
# Aim:
# To apply multiple regression on the admission dataset using
# GRE score, GPA and Rank as independent variables.
# ------------------------------------------------------------

# ------------------------------------------------------------
# Software Used:
# 1. R Programming
# 2. RStudio
# 3. caTools package
# ------------------------------------------------------------

# ------------------------------------------------------------
# Installation:
# Run this command only one time if caTools is not installed.
# ------------------------------------------------------------

# install.packages("caTools")

# ------------------------------------------------------------
# Step 1: Install and Load Required Package
# ------------------------------------------------------------
  

library(caTools)

college <- read.csv(
  "https://raw.githubusercontent.com/csquared/udacity-dlnd/master/nn/binary.csv"
)

print("First 6 records of dataset:")
print(head(college))

print("Total number of records:")
print(nrow(college))

print("Structure of dataset:")
str(college)

set.seed(123)

split <- sample.split(college$admit, SplitRatio = 0.75)

training_reg <- subset(college, split == TRUE)
test_reg <- subset(college, split == FALSE)

print("Training data rows:")
print(nrow(training_reg))

print("Testing data rows:")
print(nrow(test_reg))

fit_MRegressor_model <- glm(
  formula = admit ~ gre + gpa + rank,
  data = training_reg,
  family = binomial
)

print("Multiple Regression Model Summary:")
print(summary(fit_MRegressor_model))

print("Coefficient of GRE:")
print(coef(fit_MRegressor_model)["gre"])

print("Coefficient of GPA:")
print(coef(fit_MRegressor_model)["gpa"])

print("Coefficient of Rank:")
print(coef(fit_MRegressor_model)["rank"])

predict_reg <- predict(
  fit_MRegressor_model,
  newdata = test_reg,
  type = "response"
)

print("First 6 Predicted Probabilities:")
print(head(predict_reg))

predict_class <- ifelse(predict_reg > 0.5, 1, 0)

print("First 6 Predicted Classes:")
print(head(predict_class))

cm <- table(
  Actual = test_reg$admit,
  Predicted = predict_class
)

print("Confusion Matrix:")
print(cm)

accuracy <- sum(diag(cm)) / sum(cm)

print("Model Accuracy:")
print(accuracy)

output_folder <- "D:/practical/bigDatapractical/practical7_Multiple_Regression"

if (!dir.exists(output_folder)) {
  dir.create(output_folder, recursive = TRUE)
}

cdplot(
  as.factor(admit) ~ gpa,
  data = college,
  main = "Admission vs GPA",
  xlab = "GPA",
  ylab = "Admission"
)

cdplot(
  as.factor(admit) ~ gre,
  data = college,
  main = "Admission vs GRE",
  xlab = "GRE Score",
  ylab = "Admission"
)

cdplot(
  as.factor(admit) ~ rank,
  data = college,
  main = "Admission vs Rank",
  xlab = "Rank",
  ylab = "Admission"
)

png(
  filename = file.path(output_folder, "Multiple_Regression_Admission_vs_GPA.png"),
  width = 900,
  height = 700
)

cdplot(
  as.factor(admit) ~ gpa,
  data = college,
  main = "Admission vs GPA",
  xlab = "GPA",
  ylab = "Admission"
)

dev.off()

png(
  filename = file.path(output_folder, "Multiple_Regression_Admission_vs_GRE.png"),
  width = 900,
  height = 700
)

cdplot(
  as.factor(admit) ~ gre,
  data = college,
  main = "Admission vs GRE",
  xlab = "GRE Score",
  ylab = "Admission"
)

dev.off()

png(
  filename = file.path(output_folder, "Multiple_Regression_Admission_vs_Rank.png"),
  width = 900,
  height = 700
)

cdplot(
  as.factor(admit) ~ rank,
  data = college,
  main = "Admission vs Rank",
  xlab = "Rank",
  ylab = "Admission"
)

dev.off()

print("All Multiple Regression diagrams saved successfully.")
