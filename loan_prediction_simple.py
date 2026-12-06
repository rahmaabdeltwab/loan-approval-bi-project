import os
import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import accuracy_score

path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "loan_cleaned_data.csv")
df = pd.read_csv(path, sep=";")

df = df.drop("Loan_ID", axis=1)

df["Loan_Status"] = df["Loan_Status"].map({"Y": 1, "N": 0})

df = pd.get_dummies(df, drop_first=True)

X = df.drop("Loan_Status", axis=1)
y = df["Loan_Status"]

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

model = LogisticRegression(max_iter=10000)

model.fit(X_train, y_train)

y_pred = model.predict(X_test)


y_pred = model.predict(X_test)

print("\nSample Predictions:")

results = pd.DataFrame({
    "Actual": y_test.values,
    "Predicted": y_pred
})

print(results.head(10).to_string(index=False))

acc = accuracy_score(y_test, y_pred)

print("Accuracy:", acc)
print("Accuracy %:", round(acc * 100, 2), "%")
