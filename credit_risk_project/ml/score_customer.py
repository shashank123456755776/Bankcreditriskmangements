import joblib
import pandas as pd

model = joblib.load("credit_risk_model.pkl")

sample = pd.DataFrame([{
    "age": 30,
    "income": 50000,
    "credit_score": 650,
    "loan_amount": 20000
}])

result = model.predict(sample)
print("Risk:", "LOW" if result[0] == 1 else "HIGH")
