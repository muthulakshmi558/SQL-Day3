CREATE DATABASE car_rental;
USE car_rental;

-- Customers Table
CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  phone VARCHAR(20),
  email VARCHAR(100)
);

-- Vehicles Table
CREATE TABLE vehicles (
  vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
  model VARCHAR(100),
  type VARCHAR(50), -- e.g., SUV, Sedan
  license_plate VARCHAR(20) UNIQUE
);

-- Rentals Table
CREATE TABLE rentals (
  rental_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  vehicle_id INT,
  rental_date DATE,
  return_date DATE,
  total_cost DECIMAL(10,2),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);

-- Payments Table
CREATE TABLE payments (
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  rental_id INT,
  payment_date DATE,
  amount DECIMAL(10,2),
  method VARCHAR(50),
  FOREIGN KEY (rental_id) REFERENCES rentals(rental_id)
);

-- Customers
INSERT INTO customers (name, phone, email) VALUES
('Arun', '9999999999', 'arun@mail.com'),
('Divya', '8888888888', 'divya@mail.com'),
('Suraj', '7777777777', 'suraj@mail.com');

-- Vehicles
INSERT INTO vehicles (model, type, license_plate) VALUES
('Honda City', 'Sedan', 'TN01AB1234'),
('Hyundai Creta', 'SUV', 'TN01XY5678'),
('Honda City', 'Sedan', 'TN02CD3456');

-- Rentals
INSERT INTO rentals (customer_id, vehicle_id, rental_date, return_date, total_cost) VALUES
(1, 1, '2025-07-01', '2025-07-05', 5000.00),
(2, 1, '2025-07-10', '2025-07-12', 2000.00),
(3, 2, '2025-07-15', '2025-07-18', 6000.00),
(1, 3, '2025-07-20', '2025-07-25', 5500.00);

-- Payments
INSERT INTO payments (rental_id, payment_date, amount, method) VALUES
(1, '2025-07-01', 5000.00, 'Credit Card'),
(2, '2025-07-10', 2000.00, 'UPI'),
(3, '2025-07-15', 6000.00, 'Cash');

-- 1. Total rentals per vehicle
SELECT v.vehicle_id, v.model, v.type, COUNT(r.rental_id) AS total_rentals
FROM vehicles v
LEFT JOIN rentals r ON v.vehicle_id = r.vehicle_id
GROUP BY v.vehicle_id, v.model, v.type;

-- 2. Vehicles rented more than 10 times
SELECT v.vehicle_id, v.model, v.type, COUNT(r.rental_id) AS rental_count
FROM vehicles v
JOIN rentals r ON v.vehicle_id = r.vehicle_id
GROUP BY v.vehicle_id, v.model, v.type
HAVING COUNT(r.rental_id) > 10;

-- 3. Average rental cost per car type
SELECT v.type, AVG(r.total_cost) AS avg_rental_cost
FROM vehicles v
JOIN rentals r ON v.vehicle_id = r.vehicle_id
GROUP BY v.type;

-- 4. INNER JOIN rentals and vehicles
SELECT r.rental_id, c.name AS customer_name, v.model, v.type, r.rental_date, r.total_cost
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN vehicles v ON r.vehicle_id = v.vehicle_id;

-- 5. LEFT JOIN: vehicles and payments via rentals
SELECT v.vehicle_id, v.model, v.license_plate, p.amount, p.payment_date
FROM vehicles v
LEFT JOIN rentals r ON v.vehicle_id = r.vehicle_id
LEFT JOIN payments p ON r.rental_id = p.rental_id;

-- 6. SELF JOIN: cars of the same model and type
SELECT v1.vehicle_id AS car1_id, v2.vehicle_id AS car2_id, v1.model, v1.type
FROM vehicles v1
JOIN vehicles v2 ON v1.model = v2.model AND v1.type = v2.type AND v1.vehicle_id < v2.vehicle_id;
