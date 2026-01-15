import sqlite3
import pandas as pd
from sklearn.model_selection import train_test_split
from xgboost import XGBClassifier
from imblearn.over_sampling import SMOTE
import joblib

conn = sqlite3.connect("credit_risk.db")

df = pd.read_sql("""
SELECT 
    c.age,
    c.income,
    c.credit_score,
    l.loan_amount,
    l.paid AS target
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
""", conn)

X = df.drop("target", axis=1)
y = df["target"]

X, y = SMOTE().fit_resample(X, y)

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2)

model = XGBClassifier()
model.fit(X_train, y_train)

joblib.dump(model, "credit_risk_model.pkl")
print("✅ Model trained & saved")
