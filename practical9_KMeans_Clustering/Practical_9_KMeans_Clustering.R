required_packages <- c("plyr", "ggplot2", "cluster", "lattice", "gridExtra")

for (pkg in required_packages) {
  if (!require(pkg, character.only = TRUE)) {
    install.packages(pkg)
    library(pkg, character.only = TRUE)
  }
}

library(grid)

output_folder <- "D:/practical/bigDatapractical/practical9_KMeans_Clustering"

if (!dir.exists(output_folder)) {
  dir.create(output_folder, recursive = TRUE)
}

csv_path <- file.path(output_folder, "grades_km_input.csv")

if (!file.exists(csv_path)) {
  grade_input <- data.frame(
    Student = paste0("S", 1:15),
    English = c(45, 48, 50, 85, 88, 90, 60, 62, 65, 30, 35, 40, 78, 82, 86),
    Math = c(40, 42, 45, 90, 92, 95, 58, 60, 63, 35, 38, 40, 80, 85, 88),
    Science = c(43, 45, 47, 88, 91, 94, 55, 59, 62, 32, 36, 39, 82, 84, 89)
  )
  
  write.csv(grade_input, csv_path, row.names = FALSE)
}

grade_input <- as.data.frame(read.csv(csv_path))

print("Student Marks Dataset:")
print(grade_input)

kmdata_orig <- as.matrix(
  grade_input[, c("Student", "English", "Math", "Science")]
)

kmdata <- kmdata_orig[, 2:4]

kmdata <- apply(kmdata, 2, as.numeric)

print("First 10 records used for clustering:")
print(kmdata[1:10, ])

max_k <- min(10, nrow(kmdata) - 1)

wss <- numeric(max_k)

for (k in 1:max_k) {
  wss[k] <- sum(kmeans(kmdata, centers = k, nstart = 25)$withinss)
}

print("Within Sum of Squares:")
print(wss)

plot(
  1:max_k,
  wss,
  type = "b",
  xlab = "Number of Clusters",
  ylab = "Within Sum of Square",
  main = "Elbow Method for Finding Number of Clusters"
)

png(
  filename = file.path(output_folder, "KMeans_Elbow_Method.png"),
  width = 900,
  height = 700
)

plot(
  1:max_k,
  wss,
  type = "b",
  xlab = "Number of Clusters",
  ylab = "Within Sum of Square",
  main = "Elbow Method for Finding Number of Clusters"
)

dev.off()

set.seed(123)

km <- kmeans(kmdata, centers = 3, nstart = 25)

print("K-Means Clustering Output:")
print(km)

print("WSS value for 3 clusters:")
print(c(wss[3], sum(km$withinss)))

df <- as.data.frame(kmdata)

df$cluster <- factor(km$cluster)

print("Dataset with Cluster Numbers:")
print(df)

centers <- as.data.frame(km$centers)

print("Cluster Centers:")
print(centers)

g1 <- ggplot(data = df, aes(x = English, y = Math, color = cluster)) +
  geom_point(size = 3) +
  theme(legend.position = "right") +
  geom_point(
    data = centers,
    aes(x = English, y = Math, color = as.factor(c(1, 2, 3))),
    size = 10,
    alpha = 0.3,
    show.legend = FALSE
  ) +
  ggtitle("English vs Math")

g2 <- ggplot(data = df, aes(x = English, y = Science, color = cluster)) +
  geom_point(size = 3) +
  geom_point(
    data = centers,
    aes(x = English, y = Science, color = as.factor(c(1, 2, 3))),
    size = 10,
    alpha = 0.3,
    show.legend = FALSE
  ) +
  ggtitle("English vs Science")

g3 <- ggplot(data = df, aes(x = Math, y = Science, color = cluster)) +
  geom_point(size = 3) +
  geom_point(
    data = centers,
    aes(x = Math, y = Science, color = as.factor(c(1, 2, 3))),
    size = 10,
    alpha = 0.3,
    show.legend = FALSE
  ) +
  ggtitle("Math vs Science")

cluster_plot <- arrangeGrob(
  g1 + theme(legend.position = "none"),
  g2 + theme(legend.position = "none"),
  g3 + theme(legend.position = "none"),
  top = "High School Student Cluster Analysis",
  ncol = 1
)

grid.arrange(cluster_plot)

png(
  filename = file.path(output_folder, "KMeans_Cluster_Analysis.png"),
  width = 900,
  height = 1200
)

grid.arrange(cluster_plot)

dev.off()

print("K-Means clustering diagrams saved successfully.")
