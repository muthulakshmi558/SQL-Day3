-- Step 1: Create Database
CREATE DATABASE real_estate_db;
USE real_estate_db;

-- Step 2: Create Tables

-- Agents table
CREATE TABLE agents (
    agent_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    area VARCHAR(100)
);

-- Clients table
CREATE TABLE clients (
    client_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    contact_info VARCHAR(100)
);

-- Properties table
CREATE TABLE properties (
    property_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    location VARCHAR(100),
    price DECIMAL(12, 2),
    agent_id INT,
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

-- Inquiries table
CREATE TABLE inquiries (
    inquiry_id INT PRIMARY KEY AUTO_INCREMENT,
    property_id INT,
    client_id INT,
    inquiry_date DATE,
    FOREIGN KEY (property_id) REFERENCES properties(property_id),
    FOREIGN KEY (client_id) REFERENCES clients(client_id)
);

-- Step 3: Insert Sample Data

-- Agents
INSERT INTO agents (name, area) VALUES
('Ravi Sharma', 'Downtown'),
('Neha Kapoor', 'Uptown'),
('Amit Rao', 'Downtown'),
('Sneha Iyer', 'Suburbs');

-- Clients
INSERT INTO clients (name, contact_info) VALUES
('Arjun', 'arjun@example.com'),
('Sita', 'sita@example.com'),
('Karan', 'karan@example.com'),
('Lakshmi', 'lakshmi@example.com');

-- Properties
INSERT INTO properties (title, location, price, agent_id) VALUES
('Luxury Apartment', 'Downtown', 9500000.00, 1),
('Budget Home', 'Suburbs', 3500000.00, 4),
('Villa', 'Uptown', 12500000.00, 2),
('Studio Flat', 'Downtown', 4200000.00, 3),
('Townhouse', 'Uptown', 7700000.00, 2);

-- Inquiries
INSERT INTO inquiries (property_id, client_id, inquiry_date) VALUES
(1, 1, '2025-07-01'),
(2, 2, '2025-07-02'),
(3, 3, '2025-07-03'),
(1, 4, '2025-07-04'),
(4, 1, '2025-07-05'),
(5, 2, '2025-07-06'),
(3, 4, '2025-07-07'),
(3, 2, '2025-07-08'),
(3, 1, '2025-07-09'),
(5, 1, '2025-07-10');

-- Step 4: Required Queries

-- 1. Count properties listed per agent
SELECT 
    a.agent_id,
    a.name AS agent_name,
    COUNT(p.property_id) AS total_properties
FROM agents a
LEFT JOIN properties p ON a.agent_id = p.agent_id
GROUP BY a.agent_id, a.name;

-- 2. Average property price per location
SELECT 
    location,
    AVG(price) AS avg_price
FROM properties
GROUP BY location;

-- 3. Agents with > 20 inquiries
SELECT 
    a.agent_id,
    a.name AS agent_name,
    COUNT(i.inquiry_id) AS total_inquiries
FROM agents a
JOIN properties p ON a.agent_id = p.agent_id
JOIN inquiries i ON p.property_id = i.property_id
GROUP BY a.agent_id, a.name
HAVING COUNT(i.inquiry_id) > 20;

-- 4. INNER JOIN: properties ↔ agents ↔ inquiries
SELECT 
    p.property_id,
    p.title AS property_title,
    a.name AS agent_name,
    i.inquiry_id,
    i.inquiry_date
FROM properties p
INNER JOIN agents a ON p.agent_id = a.agent_id
INNER JOIN inquiries i ON p.property_id = i.property_id;

-- 5. LEFT JOIN: properties ↔ inquiries
SELECT 
    p.property_id,
    p.title,
    i.inquiry_id,
    i.client_id
FROM properties p
LEFT JOIN inquiries i ON p.property_id = i.property_id;

-- 6. SELF JOIN: agents working in the same area
SELECT 
    a1.name AS agent1,
    a2.name AS agent2,
    a1.area
FROM agents a1
JOIN agents a2 ON a1.area = a2.area AND a1.agent_id < a2.agent_id;
