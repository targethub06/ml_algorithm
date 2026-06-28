import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.feature_extraction.text import CountVectorizer
from sklearn.naive_bayes import MultinomialNB
from sklearn.metrics import accuracy_score

# Load dataset
data = pd.read_csv(r"C:\Users\ruthr\Downloads\dc.csv")

print("Dataset:\n")
print(data)

# Features and target
X = data['Article']
y = data['Category']

# Convert text to vectors
vectorizer = CountVectorizer()

X_vector = vectorizer.fit_transform(X)

# Split dataset
X_train, X_test, y_train, y_test = train_test_split(
    X_vector, y, test_size=0.25, random_state=42
)

# Train Naïve Bayes model
model = MultinomialNB()

model.fit(X_train, y_train)

# Predict categories
predictions = model.predict(X_test)

print("\nPredicted Categories:")
print(predictions)

print("\nActual Categories:")
print(list(y_test))

# Accuracy
accuracy = accuracy_score(y_test, predictions)

print("\nAccuracy:")
print(accuracy)