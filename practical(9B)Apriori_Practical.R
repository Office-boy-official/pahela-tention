# ============================================================

# MSC-IT Big Data Analytics

# Extra Practical: Apriori Algorithm

# ============================================================

# Aim:

# To implement Apriori algorithm for market basket analysis

# and generate frequent itemsets and association rules.

# Software Used:

# 1. R Programming

# 2. RStudio

# 3. arules package

# 4. arulesViz package

# 5. RColorBrewer package

# 6. Groceries dataset

# Installation:

# Run only one time if packages are not installed.

# install.packages("arules")

# install.packages("arulesViz")

# install.packages("RColorBrewer")

# ============================================================

# Step 1: Load Required Packages
library(arules)
library(arulesViz)
library(RColorBrewer)

data(Groceries)

print("Groceries Dataset:")
print(Groceries)

print("Summary of Groceries Dataset:")
summary(Groceries)

print("Class of Groceries Dataset:")
print(class(Groceries))

rules <- apriori(
  Groceries,
  parameter = list(
    supp = 0.02,
    conf = 0.2
  )
)

print("Summary of Association Rules:")
summary(rules)

print("First 10 Association Rules:")
inspect(rules[1:10])

arules::itemFrequencyPlot(
  Groceries,
  topN = 20,
  col = brewer.pal(8, "Pastel2"),
  main = "Relative Item Frequency Plot",
  type = "relative",
  ylab = "Item Frequency (Relative)"
)

itemsets <- apriori(
  Groceries,
  parameter = list(
    minlen = 2,
    maxlen = 2,
    support = 0.02,
    target = "frequent itemsets"
  )
)

print("Summary of 2-Itemsets:")
summary(itemsets)

print("Frequent 2-Itemsets:")
inspect(itemsets)

itemsets_3 <- apriori(
  Groceries,
  parameter = list(
    minlen = 3,
    maxlen = 3,
    support = 0.02,
    target = "frequent itemsets"
  )
)

print("Summary of 3-Itemsets:")
summary(itemsets_3)

print("Frequent 3-Itemsets:")
inspect(itemsets_3)
