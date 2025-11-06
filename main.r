# Load dataset
data(iris)
print(iris)

# Set a seed for reproducibility
set.seed(123)

# Perform K-Means clustering with 3 clusters
kmeans_result <- kmeans(iris[, -5], centers = 3, nstart = 25)

# Add cluster assignment to original data
iris$ClusterAssignment <- as.factor(kmeans_result$cluster)

# Output Settings 
output_dir <- "C:/Users/elott/OneDrive/Desktop/Coding Projects/K-Means_Clustering_Demo"
output_file <- file.path(output_dir, "kmeans_cluster_plot.pdf")

# Create folder if it does not exist
if (!dir.exists(output_dir)) {
  dir.create(output_dir, recursive = TRUE)
  cat("Created folder:", output_dir, "\n")
}

# Save the Cluster Plot to PDF
pdf(output_file)

plot(
  iris$Sepal.Length,
  iris$Petal.Length,
  col = iris$ClusterAssignment,
  pch = 19,
  xlab = "Sepal Length",
  ylab = "Petal Length",   # corrected label
  main = "K-Means Clustering of Iris Dataset"
)

legend(
  "topright",
  legend = levels(iris$ClusterAssignment),
  col = 1:3,
  pch = 19
)

dev.off()

cat("K-Means clustering plot saved successfully at:", output_file, "\n")

# Compare cluster assignments to actual species
cat("\nCluster-to-Species Comparison:\n")
print(table(iris$ClusterAssignment, iris$Species))