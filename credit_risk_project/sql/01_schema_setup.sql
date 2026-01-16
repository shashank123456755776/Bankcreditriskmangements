-- CUSTOMER TABLE
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    age INTEGER NOT NULL,
    income INTEGER NOT NULL,
    credit_score INTEGER NOT NULL
);

-- LOAN TABLE
CREATE TABLE loans (
    loan_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    loan_amount INTEGER NOT NULL,
    paid INTEGER NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- INDEXES (Performance optimization)
CREATE INDEX idx_customer_id ON loans(customer_id);


-- table has been created of this file in database by below commnads
-- sqlite3 credit_risk.db ".read 01_schema_setup.sql"
-- here db name credit_risk.db is created if not exists
-- the sqlite ko bol rehe hai ki ye sql file read karle or isme commands ko executes karle 

-- 01_schema_setup.sql  (sirf code)
--         ↓
-- sqlite3 credit_risk.db ".read 01_schema_setup.sql"
--         ↓
-- SQLite SQL run karta hai
--         ↓
-- Tables & Index create hote hain
--         ↓
-- Automatically credit_risk.db me SAVE
-- python -c "import sqlite3; conn=sqlite3.connect('credit_risk.db'); conn.executescript(open('01_schema_setup.sql').read()); conn.commit(); conn.close()"---ye hai command run karne ke liye 

