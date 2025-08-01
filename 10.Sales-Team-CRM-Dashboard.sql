-- Step 1: Create Database
CREATE DATABASE sales_crm_db;
USE sales_crm_db;

-- Step 2: Create Tables

-- Sales Representatives
CREATE TABLE sales_reps (
    rep_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    region VARCHAR(50)
);

-- Leads
CREATE TABLE leads (
    lead_id INT PRIMARY KEY AUTO_INCREMENT,
    rep_id INT,
    client_name VARCHAR(100),
    status VARCHAR(20), -- 'open', 'closed', 'lost'
    created_date DATE,
    closed_date DATE,
    FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

-- Clients
CREATE TABLE clients (
    client_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    rep_id INT,
    FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

-- Meetings
CREATE TABLE meetings (
    meeting_id INT PRIMARY KEY AUTO_INCREMENT,
    client_id INT,
    rep_id INT,
    meeting_date DATE,
    notes TEXT,
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

-- Step 3: Insert Sample Data

INSERT INTO sales_reps (name, region) VALUES
('Amit', 'North'),
('Priya', 'South'),
('Ravi', 'North'),
('Divya', 'East');

INSERT INTO clients (name, rep_id) VALUES
('Tata Motors', 1),
('Reliance Retail', 2),
('Infosys', 1),
('Wipro', 3);

INSERT INTO leads (rep_id, client_name, status, created_date, closed_date) VALUES
(1, 'Tata Motors', 'closed', '2025-06-01', '2025-06-05'),
(1, 'Infosys', 'closed', '2025-06-03', '2025-06-10'),
(2, 'Reliance Retail', 'open', '2025-07-01', NULL),
(2, 'Flipkart', 'closed', '2025-06-15', '2025-07-01'),
(3, 'Wipro', 'closed', '2025-06-20', '2025-07-02'),
(1, 'ICICI', 'closed', '2025-07-01', '2025-07-04'),
(1, 'Axis Bank', 'closed', '2025-07-05', '2025-07-10'),
(1, 'HDFC', 'closed', '2025-07-07', '2025-07-12'),
(1, 'Tech Mahindra', 'closed', '2025-07-08', '2025-07-15');

INSERT INTO meetings (client_id, rep_id, meeting_date, notes) VALUES
(1, 1, '2025-07-01', 'Intro Meeting'),
(2, 2, '2025-07-02', 'Pitch Presentation'),
(3, 1, '2025-07-03', 'Proposal Discussion'),
(4, 3, '2025-07-05', 'Follow-up');

-- Step 4: Required Queries

-- 1. Count leads per sales rep
SELECT 
    r.rep_id,
    r.name AS rep_name,
    COUNT(l.lead_id) AS lead_count
FROM sales_reps r
LEFT JOIN leads l ON r.rep_id = l.rep_id
GROUP BY r.rep_id, r.name;

-- 2. Average conversion time (in days) for closed leads
SELECT 
    AVG(DATEDIFF(closed_date, created_date)) AS avg_conversion_days
FROM leads
WHERE status = 'closed';

-- 3. Reps who closed more than 5 deals
SELECT 
    r.rep_id,
    r.name,
    COUNT(l.lead_id) AS closed_deals
FROM sales_reps r
JOIN leads l ON r.rep_id = l.rep_id
WHERE l.status = 'closed'  
GROUP BY r.rep_id, r.name
HAVING COUNT(l.lead_id) > 5;

-- 4. INNER JOIN reps and leads
SELECT 
    r.rep_id,
    r.name AS rep_name,
    l.lead_id,
    l.client_name,
    l.status
FROM sales_reps r
INNER JOIN leads l ON r.rep_id = l.rep_id;

-- 5. RIGHT JOIN reps and clients
SELECT 
    c.client_id,
    c.name AS client_name,
    r.rep_id,
    r.name AS rep_name
FROM clients c
RIGHT JOIN sales_reps r ON c.rep_id = r.rep_id;

-- 6. SELF JOIN reps from same region
SELECT 
    r1.name AS rep1,
    r2.name AS rep2,
    r1.region
FROM sales_reps r1
JOIN sales_reps r2 ON r1.region = r2.region AND r1.rep_id < r2.rep_id;
