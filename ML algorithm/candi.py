import pandas as pd
import numpy as np

# Load dataset
data = pd.read_csv(r"C:\Users\ruthr\Downloads\loan_data.csv")

print("Dataset:\n")
print(data)

# Separate features and target
concepts = np.array(data.iloc[:, :-1])
target = np.array(data.iloc[:, -1])

# Initialize Specific Hypothesis
specific_h = concepts[0].copy()

# Initialize General Hypothesis
general_h = [["?" for i in range(len(specific_h))]
             for i in range(len(specific_h))]

print("\nInitial Specific Hypothesis:")
print(specific_h)

print("\nInitial General Hypothesis:")
print(general_h)

# Candidate Elimination Algorithm
for i, h in enumerate(concepts):

    if target[i] == "Yes":

        for x in range(len(specific_h)):

            if h[x] != specific_h[x]:
                specific_h[x] = '?'
                general_h[x][x] = '?'

    if target[i] == "No":

        for x in range(len(specific_h)):

            if h[x] != specific_h[x]:
                general_h[x][x] = specific_h[x]

            else:
                general_h[x][x] = '?'

# Remove overly general hypotheses
general_h = [g for g in general_h if g != ['?', '?', '?', '?']]

print("\nFinal Specific Hypothesis:")
print(specific_h)

print("\nFinal General Hypothesis:")
for g in general_h:
    print(g)