import pandas as pd
import numpy as np

# Load dataset from CSV file
data = pd.read_csv(r"C:\Users\ruthr\Downloads\irrigation.csv")

print("Dataset:\n")
print(data)

# Separate features and target
concepts = np.array(data.iloc[:, :-1])
target = np.array(data.iloc[:, -1])

# Find-S Algorithm
specific_h = concepts[0].copy()

print("\nInitial Most Specific Hypothesis:")
print(specific_h)

for i, h in enumerate(concepts):

    if target[i] == "Yes":

        for x in range(len(specific_h)):

            if h[x] != specific_h[x]:
                specific_h[x] = '?'

            else:
                specific_h[x] = h[x]

print("\nFinal Most Specific Hypothesis:")
print(specific_h)

# Most General Hypothesis
general_h = ['?' for i in range(len(specific_h))]

print("\nMost General Hypothesis:")
print(general_h)