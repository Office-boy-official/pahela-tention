library(caTools)
library(e1071)

csv_path <- "D:/practical/bigDatapractical/practical5_SVM_Classification/social.csv"

if (!file.exists(csv_path)) {
  csv_path <- "D:/practical/bigDatapractical/practical5_SVM_Classification/social.csv"
}

dataset <- read.csv(csv_path)

dataset <- dataset[3:5]

print("First 6 records of dataset:")
print(head(dataset))

print("Structure of dataset:")
str(dataset)

dataset$Purchased <- factor(dataset$Purchased, levels = c(0, 1))

set.seed(123)

split <- sample.split(dataset$Purchased, SplitRatio = 0.75)

training_set <- subset(dataset, split == TRUE)
test_set <- subset(dataset, split == FALSE)

training_set[, 1:2] <- scale(training_set[, 1:2])
test_set[, 1:2] <- scale(test_set[, 1:2])

classifier <- svm(
  formula = Purchased ~ .,
  data = training_set,
  type = "C-classification",
  kernel = "linear"
)

print("SVM Classifier Model:")
print(classifier)

y_pred <- predict(classifier, newdata = test_set[, 1:2])

cm <- table(
  Actual = test_set$Purchased,
  Predicted = y_pred
)

print("Confusion Matrix:")
print(cm)

accuracy <- sum(diag(cm)) / sum(cm)

print("Model Accuracy:")
print(accuracy)

plot_svm <- function(set, title) {
  X1 <- seq(min(set[, 1]) - 1, max(set[, 1]) + 1, by = 0.05)
  X2 <- seq(min(set[, 2]) - 1, max(set[, 2]) + 1, by = 0.05)
  
  grid_set <- expand.grid(X1, X2)
  colnames(grid_set) <- c("Age", "EstimatedSalary")
  
  y_grid <- predict(classifier, newdata = grid_set)
  
  plot(
    set[, 1:2],
    main = title,
    xlab = "Age",
    ylab = "Estimated Salary",
    xlim = range(X1),
    ylim = range(X2)
  )
  
  contour(
    X1,
    X2,
    matrix(as.numeric(y_grid), length(X1), length(X2)),
    add = TRUE
  )
  
  points(
    grid_set,
    pch = ".",
    col = ifelse(y_grid == 1, "springgreen3", "tomato")
  )
  
  points(
    set[, 1:2],
    pch = 21,
    bg = ifelse(set[, 3] == 1, "green4", "red3")
  )
}

par(mfrow = c(1, 2))

plot_svm(training_set, "SVM Classification - Training Set")
plot_svm(test_set, "SVM Classification - Test Set")

par(mfrow = c(1, 1))

output_folder <- "D:/practical/bigDatapractical/practical5_SVM_Classification"

if (!dir.exists(output_folder)) {
  dir.create(output_folder, recursive = TRUE)
}

png(
  filename = file.path(output_folder, "SVM_Training_Set.png"),
  width = 900,
  height = 700
)

plot_svm(training_set, "SVM Classification - Training Set")

dev.off()

png(
  filename = file.path(output_folder, "SVM_Test_Set.png"),
  width = 900,
  height = 700
)

plot_svm(test_set, "SVM Classification - Test Set")

dev.off()

print("SVM diagram images saved successfully.")