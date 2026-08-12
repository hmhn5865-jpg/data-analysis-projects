# Project: Clustering Antarctic Penguin Species
# Identify penguin species groups using unsupervised clustering (KMeans)

import pandas as pd
from sklearn.preprocessing import StandardScaler
from sklearn.cluster import KMeans

# Load dataset
penguins_df = pd.read_csv("penguins.csv")

# Remove missing values
penguins_df = penguins_df.dropna()

# Convert sex to numeric
penguins_df["sex"] = penguins_df["sex"].map({"MALE": 0, "FEMALE": 1})

# Features for clustering
X = penguins_df.copy()

# Scale the data
scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

# Fit KMeans (3 penguin species expected)
kmeans = KMeans(n_clusters=3, random_state=42, n_init=10)
penguins_df["cluster"] = kmeans.fit_predict(X_scaled)

# Mean of original numeric variables by cluster
stat_penguins = (
    penguins_df
    .groupby("cluster")
    .mean(numeric_only=True)
    .drop(columns="cluster", errors="ignore")
)

print(stat_penguins)
