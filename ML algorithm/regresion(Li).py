import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_squared_error

# Load dataset
data = pd.read_csv(r"C:\Users\ruthr\Downloads\Book1.csv")

print("Dataset:\n")
print(data)

# Features
X = data[['Area', 'Bedrooms', 'Age']]

# Target
y = data['Price']

# Split dataset
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

# Create model
model = LinearRegression()

# Train model
model.fit(X_train, y_train)

# Predict prices
predictions = model.predict(X_test)

print("\nPredicted Prices:")
print(predictions)

print("\nActual Prices:")
print(np.array(y_test))

# Evaluate model
mse = mean_squared_error(y_test, predictions)

print("\nMean Squared Error:")
print(mse)