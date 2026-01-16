SELECT
    c.customer_id,
    c.age,
    c.income,
    c.credit_score,
    l.loan_amount,
    l.paid AS target
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id;

-- python -c "import sqlite3; conn=sqlite3.connect('credit_risk.db'); conn.executescript(open('02_feature_engineering.sql').read()); conn.commit(); conn.close()"
