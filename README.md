# Big Data Analytics Practicals 2025-2026

# Practical 4 to 9B: R and RStudio Setup

All R practicals should be run in RStudio.

## Install All R Packages

Run this command one time in RStudio Console:

```r
install.packages(c(
  "party",
  "caTools",
  "e1071",
  "foreign",
  "MASS",
  "caret",
  "plyr",
  "ggplot2",
  "cluster",
  "lattice",
  "gridExtra",
  "arules",
  "arulesViz",
  "RColorBrewer"
))
```

Important:

```txt
Do not install grid package.
grid is built-in in R.
```

Use only:

```r
library(grid)
```

## Load Package Check

Run this in RStudio Console:

```r
library(party)
library(caTools)
library(e1071)
library(foreign)
library(MASS)
library(caret)
library(plyr)
library(ggplot2)
library(cluster)
library(lattice)
library(grid)
library(gridExtra)
library(arules)
library(arulesViz)
library(RColorBrewer)

print("All Big Data practical packages loaded successfully")
```

Expected output:

```txt
All Big Data practical packages loaded successfully
```

---

# R Practical Run Commands

This repository contains all Big Data Analytics practicals from Practical 1 to Practical 9A and 9B with proper installation, package setup, run commands, and software requirements.

## Practical List

| Practical    | Topic                        | Package / Software Install Kaha?      | Code Run Kaha?         |
| ------------ | ---------------------------- | ------------------------------------- | ---------------------- |
| Practical 1  | Hadoop + HDFS Installation   | Windows Setup / Environment Variables | CMD / PowerShell Admin |
| Practical 2  | MapReduce WordCount          | Hadoop Already Installed              | CMD / PowerShell Admin |
| Practical 3  | MongoDB + Python             | VS Code Terminal / PowerShell         | VS Code Terminal       |
| Practical 4  | Decision Tree Classification | RStudio Console                       | RStudio                |
| Practical 5  | SVM Classification           | RStudio Console                       | RStudio                |
| Practical 6  | Logistic Regression          | RStudio Console                       | RStudio                |
| Practical 7  | Multiple Regression          | RStudio Console                       | RStudio                |
| Practical 8  | Naive Bayes Classification   | RStudio Console                       | RStudio                |
| Practical 9A | K-Means Clustering           | RStudio Console                       | RStudio                |
| Practical 9B | Apriori Algorithm            | RStudio Console                       | RStudio                |

---

# Software Required

## For Practical 1 and 2

1. Java JDK 8
2. Hadoop 3.3.0
3. Hadoop Winutils
4. VC Redist x64
5. CMD / PowerShell Run as Administrator
6. Browser for Hadoop UI

## For Practical 3

1. Python 3
2. VS Code
3. MongoDB Community Server
4. MongoDB Compass
5. PyMongo package

## For Practical 4 to 9B

1. R Programming
2. RStudio
3. Required R packages

---

# Practical 1 and 2: Hadoop Setup

Practical 1 and Practical 2 are Hadoop based practicals. These practicals should be run in CMD or PowerShell as Administrator.

## Required Software

```txt
Java JDK 8
Hadoop 3.3.0
Winutils
VC Redist x64
```

## Environment Variables

Set these environment variables:

```txt
JAVA_HOME = C:\Java\jdk1.8.0_361
HADOOP_HOME = C:\hadoop-3.3.0
```

Add these paths in Path variable:

```txt
%JAVA_HOME%\bin
%HADOOP_HOME%\bin
%HADOOP_HOME%\sbin
```

## Check Installation

Run these commands in CMD or PowerShell:

```powershell
java -version
javac -version
hadoop version
hdfs version
```

## Start Hadoop Services

```powershell
cd C:\hadoop-3.3.0\sbin
start-dfs.cmd
start-yarn.cmd
jps
```

Expected services:

```txt
NameNode
DataNode
ResourceManager
NodeManager
Jps
```

## Hadoop Browser URL

Open browser:

```txt
http://localhost:9870
```

---

# Practical 2: MapReduce WordCount

## Create Input File

Create file:

```txt
C:\input_file.txt
```

Add this content:

```txt
Hadoop Window version is easy compared to Ubuntu version
```

## Run WordCount Commands

```powershell
hdfs dfsadmin -safemode leave

hdfs dfs -mkdir /input_dir

hdfs dfs -put C:\input_file.txt /input_dir

hdfs dfs -ls /input_dir

hdfs dfs -cat /input_dir/input_file.txt

hdfs dfs -rm -r /output_dir

hadoop jar C:\hadoop-3.3.0\share\hadoop\mapreduce\hadoop-mapreduce-examples-3.3.0.jar wordcount /input_dir /output_dir

hdfs dfs -cat /output_dir/*
```

Expected output:

```txt
Hadoop      1
Ubuntu      1
Window      1
compared    1
easy        1
is          1
to          1
version     2
```

---

# Practical 3: MongoDB with Python

Practical 3 is MongoDB and Python based practical. It should be run in VS Code Terminal or PowerShell.

## Install Python Package

```powershell
python -m pip install pymongo
```

If python command does not work:

```powershell
py -m pip install pymongo
```

## Start MongoDB Service

Run PowerShell as Administrator:

```powershell
net start MongoDB
```

If service already started, it is okay.

## Run Practical 3

Go to project folder:

```powershell
cd D:\practical\bigDatapractical
```

Run Python file:

```powershell
python .\Practical_3_MongoDB_PyMongo.py
```

If python command does not work:

```powershell
py .\Practical_3_MongoDB_PyMongo.py
```

## View Data in MongoDB Compass

Open MongoDB Compass and use this connection string:

```txt
mongodb://localhost:27017
```

Database name:

```txt
bigdata_practical
```

Collection name:

```txt
students
```

## MongoDB Shell Commands

```javascript
show dbs
use bigdata_practical
show collections
db.students.find().pretty()
```

---

## Practical 4: Decision Tree

```r
source("D:/practical/bigDatapractical/Practical4_Decision Tree Classification/Practical_4_Decision_Tree.R")
```

## Practical 5: SVM Classification

```r
source("D:/practical/bigDatapractical/practical5_SVM_Classification/Practical_5_SVM_Classification.R")
```

## Practical 6: Logistic Regression

```r
source("D:/practical/bigDatapractical/practical6_Logistic_Regression/Practical_6_Logistic_Regression.R")
```

## Practical 7: Multiple Regression

```r
source("D:/practical/bigDatapractical/practical7_Multiple_Regression/Practical_7_Multiple_Regression.R")
```

## Practical 8: Naive Bayes Classification

```r
source("D:/practical/bigDatapractical/practical8_Naive_Bayes/practical8.R")
```

## Practical 9A: K-Means Clustering

```r
source("D:/practical/bigDatapractical/practical9_KMeans_Clustering/Practical_9_KMeans_Clustering.R")
```

## Practical 9B: Apriori Algorithm

```r
source("D:/practical/bigDatapractical/practical(9B)Apriori_Practical.R")
```

---

# Practical Wise Package Details

## Practical 4: Decision Tree

Package:

```r
party
```

Run in:

```txt
RStudio
```

## Practical 5: SVM Classification

Packages:

```r
caTools
e1071
```

Run in:

```txt
RStudio
```

## Practical 6: Logistic Regression

Packages:

```r
caTools
foreign
MASS
```

Run in:

```txt
RStudio
```

## Practical 7: Multiple Regression

Package:

```r
caTools
```

Run in:

```txt
RStudio
```

## Practical 8: Naive Bayes

Packages:

```r
e1071
caTools
caret
```

Run in:

```txt
RStudio
```

## Practical 9A: K-Means Clustering

Packages:

```r
plyr
ggplot2
cluster
lattice
grid
gridExtra
```

Note:

```txt
grid package install nahi karna hai.
grid R ke andar built-in hota hai.
```

Run in:

```txt
RStudio
```

## Practical 9B: Apriori

Packages:

```r
arules
arulesViz
RColorBrewer
```

Run in:

```txt
RStudio
```

---

# Common Errors and Solutions

## Error: Python was not found

Solution:

Install Python again and select:

```txt
Add python.exe to PATH
```

Then check:

```powershell
python --version
```

## Error: No module named pymongo

Solution:

```powershell
python -m pip install pymongo
```

## Error: MongoDB connection refused

Solution:

```powershell
net start MongoDB
```

## Error: hadoop is not recognized

Solution:

Check environment variables:

```txt
HADOOP_HOME = C:\hadoop-3.3.0
Path = %HADOOP_HOME%\bin
Path = %HADOOP_HOME%\sbin
```

## Error: java is not recognized

Solution:

Check environment variables:

```txt
JAVA_HOME = C:\Java\jdk1.8.0_361
Path = %JAVA_HOME%\bin
```

## Error: R package grid not available

Solution:

Do not install grid.

Use:

```r
library(grid)
```

## Error: output_dir already exists in Hadoop

Solution:

```powershell
hdfs dfs -rm -r /output_dir
```

Then run WordCount command again.

## Error: Safe mode is ON

Solution:

```powershell
hdfs dfsadmin -safemode leave
```

---

# Final Shortcut

```txt
Practical 1-2 = CMD / PowerShell Admin
Practical 3 = VS Code Terminal + MongoDB Compass
Practical 4-9B = RStudio
```

```txt
Hadoop commands = CMD Admin
Python pymongo install = VS Code Terminal / PowerShell
MongoDB data view = MongoDB Compass
R packages install = RStudio Console
R practical code run = RStudio Source / Run
```

Important:

```txt
cd command sirf folder ke liye hota hai.
.py file ke andar cd nahi karna.
.R file ke andar cd nahi karna.
Python file run karne ke liye python file.py use karo.
R file run karne ke liye RStudio me source("file.R") use karo.
```

---

# Result

All Big Data Analytics practicals were successfully configured and executed using Hadoop, Python, MongoDB, R, and RStudio.
