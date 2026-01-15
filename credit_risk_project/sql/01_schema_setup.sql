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

-- INDEXES (Performance)
CREATE INDEX idx_customer_id ON loans(customer_id);
