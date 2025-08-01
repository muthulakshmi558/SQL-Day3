CREATE DATABASE bank_tracker;
USE bank_tracker;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    account_type VARCHAR(50),
    balance DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    transaction_type ENUM('deposit', 'withdrawal'),
    amount DECIMAL(12,2),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

-- Insert customers
INSERT INTO customers (name, email, city) VALUES 
('Arjun', 'arjun@mail.com', 'Chennai'),
('Meera', 'meera@mail.com', 'Mumbai'),
('Raj', 'raj@mail.com', 'Chennai'),
('Divya', 'divya@mail.com', 'Delhi');

-- Insert accounts
INSERT INTO accounts (customer_id, account_type, balance) VALUES 
(1, 'savings', 50000.00),
(2, 'current', 75000.00),
(3, 'savings', 30000.00),
(4, 'current', 45000.00);

-- Insert transactions
INSERT INTO transactions (account_id, transaction_type, amount, transaction_date) VALUES
(1, 'deposit', 10000.00, '2025-07-20'),
(1, 'withdrawal', 5000.00, '2025-07-21'),
(2, 'deposit', 20000.00, '2025-07-20'),
(2, 'withdrawal', 15000.00, '2025-07-22'),
(3, 'withdrawal', 12000.00, '2025-07-25'),
(3, 'deposit', 5000.00, '2025-07-23');

-- 1. Total deposits and withdrawals per account
SELECT 
  a.account_id,
  SUM(CASE WHEN t.transaction_type = 'deposit' THEN t.amount ELSE 0 END) AS total_deposits,
  SUM(CASE WHEN t.transaction_type = 'withdrawal' THEN t.amount ELSE 0 END) AS total_withdrawals
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
GROUP BY a.account_id;

-- 2. Highest and lowest transaction amounts
SELECT 
  MAX(amount) AS highest_transaction,
  MIN(amount) AS lowest_transaction
FROM transactions;

-- 3. Filter accounts with total withdrawals > ₹10,000
SELECT 
  a.account_id,
  SUM(CASE WHEN t.transaction_type = 'withdrawal' THEN t.amount ELSE 0 END) AS total_withdrawals
FROM accounts a
JOIN transactions t ON a.account_id = t.account_id
GROUP BY a.account_id
HAVING SUM(CASE WHEN t.transaction_type = 'withdrawal' THEN t.amount ELSE 0 END) > 10000;

-- 4. INNER JOIN customers and accounts
SELECT 
  c.customer_id,
  c.name,
  a.account_id,
  a.account_type
FROM customers c
INNER JOIN accounts a ON c.customer_id = a.customer_id;

-- 5. LEFT JOIN to show accounts with no transactions
SELECT 
  a.account_id,
  a.account_type,
  t.transaction_id
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
WHERE t.transaction_id IS NULL;

-- 6. SELF JOIN to find customers from the same city
SELECT 
  c1.customer_id AS customer_1,
  c2.customer_id AS customer_2,
  c1.city
FROM customers c1
JOIN customers c2 
  ON c1.city = c2.city AND c1.customer_id <> c2.customer_id;
