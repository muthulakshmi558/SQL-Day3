-- 1️⃣ Create Database
CREATE DATABASE loan_approval;
USE loan_approval;

-- 2️⃣ Create Tables

-- Clients Table
CREATE TABLE clients (
    client_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(100)
);

-- Officers Table
CREATE TABLE officers (
    officer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    branch VARCHAR(100)
);

-- Loans Table
CREATE TABLE loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    client_id INT,
    officer_id INT,
    loan_amount DECIMAL(15,2),
    loan_date DATE,
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (officer_id) REFERENCES officers(officer_id)
);

-- Repayments Table
CREATE TABLE repayments (
    repayment_id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT,
    repayment_amount DECIMAL(15,2),
    repayment_date DATE,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

-- 3️⃣ Sample Data Insertion

-- Clients
INSERT INTO clients (name, email, city) VALUES
('Arun', 'arun@mail.com', 'Chennai'),
('Priya', 'priya@mail.com', 'Delhi'),
('Vikram', 'vikram@mail.com', 'Chennai'),
('Meena', 'meena@mail.com', 'Mumbai'),
('Ravi', 'ravi@mail.com', 'Delhi');

-- Officers
INSERT INTO officers (name, branch) VALUES
('Kumar', 'Central'),
('Lakshmi', 'North'),
('Aravind', 'East');

-- Loans
INSERT INTO loans (client_id, officer_id, loan_amount, loan_date) VALUES
(1, 1, 500000, '2025-01-10'),
(2, 1, 300000, '2025-02-12'),
(3, 2, 200000, '2025-03-15'),
(4, 2, 400000, '2025-04-20'),
(5, 3, 150000, '2025-05-25'),
(1, 1, 250000, '2025-06-01'),
(2, 1, 350000, '2025-06-10'),
(3, 2, 100000, '2025-06-15'),
(4, 2, 180000, '2025-07-05'),
(5, 3, 300000, '2025-07-10'),
(1, 1, 100000, '2025-07-15');

-- Repayments
INSERT INTO repayments (loan_id, repayment_amount, repayment_date) VALUES
(1, 120000, '2025-03-01'),
(2, 150000, '2025-04-01'),
(3, 200000, '2025-05-01'),
(4, 400000, '2025-06-01'),
(5, 130000, '2025-06-20'),
(6, 80000,  '2025-07-01'),
(7, 180000, '2025-07-05');

-- 4️⃣ Queries

-- ✅ Total loans issued per officer
SELECT 
  o.officer_id,
  o.name,
  COUNT(l.loan_id) AS total_loans_issued
FROM officers o
JOIN loans l ON o.officer_id = l.officer_id
GROUP BY o.officer_id;

-- ✅ Clients with total repayment > ₹1,00,000
SELECT 
  c.client_id,
  c.name,
  SUM(r.repayment_amount) AS total_repaid
FROM clients c
JOIN loans l ON c.client_id = l.client_id
JOIN repayments r ON l.loan_id = r.loan_id
GROUP BY c.client_id
HAVING SUM(r.repayment_amount) > 100000;

-- ✅ Officers approving more than 10 loans
SELECT 
  o.officer_id,
  o.name,
  COUNT(l.loan_id) AS loans_approved
FROM officers o
JOIN loans l ON o.officer_id = l.officer_id
GROUP BY o.officer_id
HAVING COUNT(l.loan_id) > 10;

-- ✅ INNER JOIN: clients ↔ loans ↔ officers
SELECT 
  c.client_id,
  c.name AS client_name,
  o.name AS officer_name,
  l.loan_amount
FROM clients c
JOIN loans l ON c.client_id = l.client_id
JOIN officers o ON l.officer_id = o.officer_id;

-- ✅ FULL OUTER JOIN: loans ↔ repayments (Simulated using UNION)
SELECT 
  l.loan_id,
  l.loan_amount,
  r.repayment_amount,
  r.repayment_date
FROM loans l
LEFT JOIN repayments r ON l.loan_id = r.loan_id

UNION

SELECT 
  l.loan_id,
  l.loan_amount,
  r.repayment_amount,
  r.repayment_date
FROM repayments r
RIGHT JOIN loans l ON l.loan_id = r.loan_id;

-- ✅ SELF JOIN: clients from same city
SELECT 
  c1.client_id AS client_1,
  c1.name AS name_1,
  c2.client_id AS client_2,
  c2.name AS name_2,
  c1.city
FROM clients c1
JOIN clients c2 
  ON c1.city = c2.city AND c1.client_id < c2.client_id;
