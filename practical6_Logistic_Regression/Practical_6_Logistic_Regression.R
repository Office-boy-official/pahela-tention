# ============================================================
# MSC-IT Big Data Analytics
# Practical No. 6: Logistic Regression Model
# ============================================================

# ------------------------------------------------------------
# Aim:
# To import data from web storage and perform Logistic
# Regression to find the relationship between variables
# affecting student admission based on GRE score, GPA,
# and rank of the student.
# ------------------------------------------------------------

# ------------------------------------------------------------
# Software Used:
# 1. R Programming
# 2. RStudio
# 3. caTools package
# 4. foreign package
# 5. MASS package
# 6. Internet connection
# ------------------------------------------------------------

# ------------------------------------------------------------
# Installation:
# Run these commands only one time if packages are not installed.
# ------------------------------------------------------------

# install.packages("caTools")
# install.packages("foreign")
# install.packages("MASS")

#oneshort
#install.packages(c("caTools", "foreign", "MASS"))
# ------------------------------------------------------------
# Step 1: Load Required Packages
# ------------------------------------------------------------


required_packages <- c("caTools", "foreign", "MASS")

for (pkg in required_packages) {
  if (!require(pkg, character.only = TRUE)) {
    install.packages(pkg)
    library(pkg, character.only = TRUE)
  }
}

college <- read.csv(
  "https://raw.githubusercontent.com/ropensci/datapack/main/inst/extdata/pkg-example/binary.csv"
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

fit_logistic_model <- glm(
  admit ~ gre + gpa + rank,
  data = training_reg,
  family = "binomial"
)

print("Logistic Regression Model Summary:")
print(summary(fit_logistic_model))

print("Coefficient of GRE:")
print(coef(fit_logistic_model)["gre"])

print("Coefficient of GPA:")
print(coef(fit_logistic_model)["gpa"])

print("Coefficient of Rank:")
print(coef(fit_logistic_model)["rank"])

predict_reg <- predict(
  fit_logistic_model,
  newdata = test_reg,
  type = "response"
)

print("First 6 Predicted Probabilities:")
print(head(predict_reg))

predict_binary <- ifelse(predict_reg > 0.5, 1, 0)

print("First 6 Binary Predictions:")
print(head(predict_binary))

cm <- table(
  Actual = test_reg$admit,
  Predicted = predict_binary
)

print("Confusion Matrix:")
print(cm)

accuracy <- sum(diag(cm)) / sum(cm)

print("Model Accuracy:")
print(accuracy)

output_folder <- "D:/practical/bigDatapractical/practical6_Logistic_Regression"

if (!dir.exists(output_folder)) {
  dir.create(output_folder, recursive = TRUE)
}

cdplot(as.factor(admit) ~ gpa, data = college, main = "Admission vs GPA")
cdplot(as.factor(admit) ~ gre, data = college, main = "Admission vs GRE")
cdplot(as.factor(admit) ~ rank, data = college, main = "Admission vs Rank")

png(
  filename = file.path(output_folder, "Admission_vs_GPA.png"),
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
  filename = file.path(output_folder, "Admission_vs_GRE.png"),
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
  filename = file.path(output_folder, "Admission_vs_Rank.png"),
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

print("All Logistic Regression diagrams saved successfully.")