# ============================================================
# MSC-IT Big Data Analytics
# Practical No. 8: Classification Model using Naive Bayes
# ============================================================

# ------------------------------------------------------------
# Aim:
# a. To install relevant package for classification.
# b. To choose classifier for classification problem.
# c. To evaluate the performance of classifier.
# ------------------------------------------------------------

# ------------------------------------------------------------
# Software Used:
# 1. R Programming
# 2. RStudio
# 3. e1071 package
# 4. caTools package
# 5. caret package
# ------------------------------------------------------------

# ------------------------------------------------------------
# Installation:
# Run these commands only one time if packages are not installed.
# ------------------------------------------------------------

# install.packages("e1071")
# install.packages("caTools")
# install.packages("caret")

# ------------------------------------------------------------
# Step 1: Install and Load Required Packages
# ------------------------------------------------------------
library(e1071)
library(caTools)
library(caret)

data(iris)

print("First 6 records of iris dataset:")
print(head(iris))

print("Structure of iris dataset:")
str(iris)

set.seed(120)

split <- sample.split(iris$Species, SplitRatio = 0.7)

train_c1 <- subset(iris, split == TRUE)
test_c1 <- subset(iris, split == FALSE)

classifier_c1 <- naiveBayes(
  Species ~ .,
  data = train_c1
)

print("Naive Bayes Classifier Output:")
print(classifier_c1)

y_pred <- predict(
  classifier_c1,
  newdata = test_c1[, 1:4]
)

cm <- table(
  Actual = test_c1$Species,
  Predicted = y_pred
)

print("Confusion Matrix:")
print(cm)

print("Model Performance:")
print(confusionMatrix(cm))

accuracy <- sum(diag(cm)) / sum(cm)

print("Model Accuracy:")
print(accuracy)

output_folder <- "D:/practical/bigDatapractical/practical8_Naive_Bayes"

if (!dir.exists(output_folder)) {
  dir.create(output_folder, recursive = TRUE)
}

mosaicplot(
  cm,
  main = "Naive Bayes Confusion Matrix",
  xlab = "Actual Species",
  ylab = "Predicted Species",
  color = TRUE
)

png(
  filename = file.path(output_folder, "Naive_Bayes_Confusion_Matrix.png"),
  width = 900,
  height = 700
)

mosaicplot(
  cm,
  main = "Naive Bayes Confusion Matrix",
  xlab = "Actual Species",
  ylab = "Predicted Species",
  color = TRUE
)

dev.off()

print("Naive Bayes confusion matrix diagram saved successfully.")