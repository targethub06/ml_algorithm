import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score

# Load dataset
data = pd.read_csv(r"C:\Users\ruthr\Downloads\ra.csv")

print("Dataset:\n")
print(data)

# Features
X = data[['TransactionAmount',
          'TransactionTime',
          'LocationChange']]

# Target
y = data['Fraud']

# Split dataset
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.25, random_state=42
)

# Create Random Forest model
model = RandomForestClassifier(
    n_estimators=10,
    random_state=42
)

# Train model
model.fit(X_train, y_train)

# Prediction
predictions = model.predict(X_test)

print("\nPredicted Fraud Values:")
print(predictions)

print("\nActual Fraud Values:")
print(list(y_test))

# Accuracy
accuracy = accuracy_score(y_test, predictions)

print("\nAccuracy:")
print(accuracy)