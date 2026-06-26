# ============================================================
# MSC-IT Big Data Analytics
# Practical No. 4: Decision Tree Classification
# ============================================================

# ------------------------------------------------------------
# Aim:
# To implement Decision Tree Classification technique using R.
# ------------------------------------------------------------

# ------------------------------------------------------------
# Software Used:
# 1. R Programming
# 2. RStudio
# 3. party package
# ------------------------------------------------------------

# ------------------------------------------------------------
# Installation:
# Run this command only one time if party package is not installed.
# ------------------------------------------------------------

# install.packages("party")
# ------------------------------------------------------------

#code:--


library(party)

data(iris)

print("First 6 records of readingSkills dataset:")
print(head(readingSkills))

print("Structure of iris dataset:")
str(iris)

iris_ctree <- ctree(
Species ~ Sepal.Width + Sepal.Length + Petal.Length + Petal.Width,
data = iris
)

print("Decision Tree Model Output:")
print(iris_ctree)

plot(iris_ctree)
