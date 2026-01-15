# Project Design – Credit Risk Assessment System

## 1. System Architecture
The system follows a three-layer architecture:

1. Database Layer
   - Stores customer, loan, and payment data
   - Designed for Oracle Database in production

2. Machine Learning Layer
   - Python based ML pipeline
   - Feature engineering + model training
   - XGBoost used for classification

3. Integration Layer
   - Python cx_Oracle or Java JDBC
   - Used to fetch data and score customers

---

## 2. Database Design (ER Concept)

### Tables
CUSTOMERS
- customer_id (PK)
- age
- income
- credit_score

LOANS
- loan_id (PK)
- customer_id (FK)
- loan_amount
- paid (target variable)

### Relationship
- One Customer → Many Loans

---

## 3. Feature Engineering (SQL)
Features created using SQL:
- Age
- Income
- Credit Score
- Loan Amount
- Payment Status

Advanced SQL concepts:
- Joins
- Views
- Aggregations
- Window functions (Oracle)

---

## 4. Machine Learning Model
Problem Type: Binary Classification

Target:
- 1 → Low Risk
- 0 → High Risk

Model Selection:
- XGBoost chosen for high accuracy and performance

Training Pipeline:
1. Fetch data from DB
2. Clean and preprocess
3. Handle imbalance using SMOTE
4. Train model
5. Save trained model

---

## 5. Integration Design
- Python connects to Oracle using cx_Oracle
- Java applications can use JDBC
- ML model exposed via script or API
