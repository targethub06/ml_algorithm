import pandas as pd
from sklearn.cluster import KMeans

# Load dataset
data = pd.read_csv(r"C:\Users\ruthr\Downloads\cluster.csv")

print("Dataset:\n")
print(data)

# Features
X = data[
['RechargeAmount', 'InternetUsage', 'CallDuration']
]

# Apply k-Means
kmeans = KMeans(n_clusters=2, random_state=0)

# Train model
kmeans.fit(X)

# Add cluster labels
data['Cluster'] = kmeans.labels_

# Centroids
centroids = pd.DataFrame(
    kmeans.cluster_centers_,
    columns=['RechargeAmount', 'InternetUsage', 'CallDuration']
)

print("\nCluster Classification Table:\n")
print(data)

print("\nCentroid Table:\n")
print(centroids)