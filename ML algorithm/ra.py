import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score

# Load CSV dataset
data = pd.read_csv("fraud_data.csv")

print("Dataset:\n")
print(data)

# Features
X = data[["TransactionAmount",
          "TransactionTime",
          "LocationChange"]]

# Target
y = data["Fraud"]

# Split data
X_train, X_test, y_train, y_test = train_test_split(
    X,
    y,
    test_size=0.25,
    random_state=42
)

# Create model
model = RandomForestClassifier(
    n_estimators=10,
    random_state=42
)

# Train model
model.fit(X_train, y_train)

# Predict
predictions = model.predict(X_test)

print("\nPredictions:")
print(predictions)

print("\nActual Values:")
print(y_test.values)

# Accuracy
accuracy = accuracy_score(y_test, predictions)

print("\nAccuracy:")
print(accuracy)