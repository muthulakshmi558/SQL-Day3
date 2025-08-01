CREATE DATABASE it_support;
USE it_support;

-- Clients Table
CREATE TABLE clients (
  client_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  company VARCHAR(100),
  email VARCHAR(100)
);

-- Technicians Table
CREATE TABLE technicians (
  technician_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  specialization VARCHAR(100)
);

-- Tickets Table
CREATE TABLE tickets (
  ticket_id INT AUTO_INCREMENT PRIMARY KEY,
  client_id INT,
  technician_id INT,
  issue_type VARCHAR(100),
  created_at DATE,
  resolved_at DATE,
  status VARCHAR(50),
  FOREIGN KEY (client_id) REFERENCES clients(client_id),
  FOREIGN KEY (technician_id) REFERENCES technicians(technician_id)
);

-- Clients
INSERT INTO clients (name, company, email) VALUES
('Akash', 'TechCorp', 'akash@techcorp.com'),
('Meera', 'DataWorks', 'meera@dataworks.com'),
('Vivek', 'CloudNet', 'vivek@cloudnet.com');

-- Technicians
INSERT INTO technicians (name, specialization) VALUES
('Rohit', 'Networking'),
('Anjali', 'Software'),
('Deepak', 'Hardware');

-- Tickets
INSERT INTO tickets (client_id, technician_id, issue_type, created_at, resolved_at, status) VALUES
(1, 1, 'Network Down', '2025-07-01', '2025-07-02', 'Resolved'),
(2, 2, 'App Crash', '2025-07-03', '2025-07-05', 'Resolved'),
(3, 1, 'Router Issue', '2025-07-04', '2025-07-05', 'Resolved'),
(1, 2, 'Login Failure', '2025-07-06', NULL, 'Open'),
(2, 3, 'Hard Drive Error', '2025-07-07', '2025-07-09', 'Resolved');

-- 1. Count of tickets per technician
SELECT t.technician_id, tech.name, COUNT(t.ticket_id) AS ticket_count
FROM tickets t
JOIN technicians tech ON t.technician_id = tech.technician_id
GROUP BY t.technician_id, tech.name;

-- 2. Average resolution time (in days)
SELECT AVG(DATEDIFF(resolved_at, created_at)) AS avg_resolution_days
FROM tickets
WHERE resolved_at IS NOT NULL;

-- 3. Technicians handling more than 10 tickets
SELECT tech.technician_id, tech.name, COUNT(t.ticket_id) AS ticket_count
FROM tickets t
JOIN technicians tech ON t.technician_id = tech.technician_id
GROUP BY tech.technician_id, tech.name
HAVING COUNT(t.ticket_id) > 10;

-- 4. INNER JOIN tickets and technicians
SELECT t.ticket_id, t.issue_type, tech.name AS technician, t.created_at, t.status
FROM tickets t
INNER JOIN technicians tech ON t.technician_id = tech.technician_id;

-- 5. LEFT JOIN clients and tickets
SELECT c.name AS client_name, c.company, t.ticket_id, t.issue_type, t.status
FROM clients c
LEFT JOIN tickets t ON c.client_id = t.client_id;

-- 6. SELF JOIN: tickets with same issue types
SELECT t1.ticket_id AS ticket_1, t2.ticket_id AS ticket_2, t1.issue_type
FROM tickets t1
JOIN tickets t2 ON t1.issue_type = t2.issue_type AND t1.ticket_id < t2.ticket_id;
