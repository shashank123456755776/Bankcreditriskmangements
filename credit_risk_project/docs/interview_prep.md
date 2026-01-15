# Interview Preparation – Credit Risk ML Project

## Resume Bullet Points
- Designed an end-to-end Credit Risk Assessment system using Python and SQL
- Built ML pipeline with feature engineering and XGBoost model
- Used advanced SQL concepts including joins and aggregations
- Implemented local SQLite simulator for Oracle-based design

---

## Interview Questions & Answers

Q1. Why XGBoost?
Answer:
XGBoost provides high accuracy, handles non-linear data well,
and performs efficiently on structured tabular data.

Q2. Why SMOTE?
Answer:
Credit risk data is imbalanced. SMOTE helps balance classes
to improve model performance.

Q3. Why SQLite locally?
Answer:
Oracle is heavy for local setup.
SQLite allows fast local testing while maintaining Oracle-compatible design.

Q4. How will this work in production?
Answer:
SQLite will be replaced by Oracle DB
and Python will connect using cx_Oracle.

---

## Impressive Lines
- "Converted raw transactional data into ML-ready features using SQL"
- "Designed scalable ML architecture aligned with enterprise databases"
