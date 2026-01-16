import sqlite3
import random
#yeha ni file banegi
conn = sqlite3.connect("credit_risk.db")
cur = conn.cursor()

cur.execute("""
CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    age INTEGER,
    income INTEGER,
    credit_score INTEGER
)
""")

cur.execute("""
CREATE TABLE IF NOT EXISTS loans (
    loan_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    loan_amount INTEGER,
    paid INTEGER,
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
)
""")

for i in range(1, 1001):
    cur.execute(
        "INSERT INTO customers VALUES (?, ?, ?, ?)",
        (i, random.randint(21,60), random.randint(20000,100000),
         random.randint(300,850))
    )

    cur.execute(
        "INSERT INTO loans VALUES (?, ?, ?, ?)",
        (i, i, random.randint(5000,50000),
         random.choice([0,1]))
    )

conn.commit()
conn.close()
print("✅ Dummy database created")

#run by command python local_demo_setup.py

#yeha python cur.execute ko run karga automatically ni hota